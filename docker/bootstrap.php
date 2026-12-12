<?php
/**
 * Arranque de FrontAccounting (recorte de ventas) sin instalador web.
 *
 * Lo ejecuta docker/entrypoint.sh cada vez que arranca el contenedor:
 *   1. Escribe config.php, config_db.php, installed_extensions.php e idiomas
 *      a partir de variables de entorno (Railway o docker compose).
 *   2. Espera a que MySQL responda.
 *   3. Si la base esta vacia, importa db/comercial-andina.sql.
 *   4. Pone las claves de admin y alumno, y abre el ejercicio fiscal del anio en curso.
 *
 * Variables (se aceptan las de Railway MySQL como respaldo):
 *   DB_HOST | MYSQLHOST, DB_PORT | MYSQLPORT, DB_NAME | MYSQLDATABASE,
 *   DB_USER | MYSQLUSER, DB_PASSWORD | MYSQLPASSWORD,
 *   FA_ADMIN_PASSWORD (obligatoria la primera vez), FA_ALUMNO_PASSWORD (opcional),
 *   FA_DEBUG (0 por defecto), FA_SEED_FILE (por defecto /opt/fa/db/comercial-andina.sql),
 *   FA_REINICIAR_DATOS=si (borra y recarga los datos de ejemplo en ese arranque).
 */

$appRoot  = getenv('FA_APP_ROOT') ?: '/var/www/html';
$seedFile = getenv('FA_SEED_FILE') ?: '/opt/fa/db/comercial-andina.sql';

function env_first(array $names, $default = null)
{
	foreach ($names as $n) {
		$v = getenv($n);
		if ($v !== false && $v !== '')
			return $v;
	}
	return $default;
}

function log_msg($msg)
{
	fwrite(STDERR, '[bootstrap] ' . $msg . PHP_EOL);
}

function fail($msg)
{
	log_msg('ERROR: ' . $msg);
	exit(1);
}

function write_php($path, $code)
{
	if (file_put_contents($path, $code) === false)
		fail("No se pudo escribir $path");
}

$db = array(
	'host' => env_first(array('DB_HOST', 'MYSQLHOST'), '127.0.0.1'),
	'port' => (int)env_first(array('DB_PORT', 'MYSQLPORT'), '3306'),
	'name' => env_first(array('DB_NAME', 'MYSQLDATABASE', 'MYSQL_DATABASE'), 'fa'),
	'user' => env_first(array('DB_USER', 'MYSQLUSER'), 'root'),
	'pass' => env_first(array('DB_PASSWORD', 'MYSQLPASSWORD', 'MYSQL_ROOT_PASSWORD'), ''),
);

// 1. Archivos de configuracion -------------------------------------------------
$connections = array(0 => array(
	'name' => 'Comercial Andina S.A.',
	'host' => $db['host'],
	'port' => (string)$db['port'],
	'dbuser' => $db['user'],
	'dbpassword' => $db['pass'],
	'dbname' => $db['name'],
	'collation' => 'utf8_xx',
	'tbpref' => '0_',
));
write_php("$appRoot/config_db.php", "<?php\n// Generado por docker/bootstrap.php: no editar a mano.\n\n"
	. "\$def_coy = 0;\n\n\$tb_pref_counter = 1;\n\n"
	. "\$db_connections = " . var_export($connections, true) . ";\n");

$debug = (int)env_first(array('FA_DEBUG'), '0');
$config = file_get_contents("$appRoot/config.default.php");
$config = preg_replace('/\?>\s*$/', '', $config);
$config .= "\n// --- Ajustes del taller (docker/bootstrap.php) ---\n"
	. "\$debug = $debug;\n"
	. "\$go_debug = 0;\n"
	. "\$show_sql = 0;\n"
	. "\$dflt_date_fmt = 1; // DDMMYYYY\n"
	. "\$dflt_date_sep = 0; // /\n"
	. "\$allow_password_reset = false;\n"
	. "\$app_title = 'Comercial Andina - legado de ventas';\n"
	. "date_default_timezone_set(" . var_export(env_first(array('TZ'), 'America/Guayaquil'), true) . ");\n";
write_php("$appRoot/config.php", $config);

$noExtensions = "<?php\n\n\$next_extension_id = 1;\n\n\$installed_extensions = array ();\n";
write_php("$appRoot/installed_extensions.php", $noExtensions);
if (!is_dir("$appRoot/company/0"))
	mkdir("$appRoot/company/0", 0775, true);
write_php("$appRoot/company/0/installed_extensions.php", "<?php\n\n\$installed_extensions = array ();\n");

$languages = array(
	0 => array('code' => 'C', 'name' => 'English', 'encoding' => 'iso-8859-1'),
	1 => array('code' => 'es_CL', 'name' => "Espa\xf1ol", 'encoding' => 'iso-8859-1', 'version' => '2.4.1-2', 'path' => 'lang/es_CL'),
);
write_php("$appRoot/lang/installed_languages.inc", "<?php\n\n\$installed_languages = "
	. var_export($languages, true) . ";\n\n\$dflt_lang = 'es_CL';\n");

// 2. Esperar a MySQL --------------------------------------------------------------
mysqli_report(MYSQLI_REPORT_OFF);
$conn = null;
for ($i = 1; $i <= 60; $i++) {
	$conn = @mysqli_connect($db['host'], $db['user'], $db['pass'], '', $db['port']);
	if ($conn)
		break;
	log_msg("MySQL aun no responde en {$db['host']}:{$db['port']} (intento $i/60): " . mysqli_connect_error());
	sleep(2);
}
if (!$conn)
	fail('No hubo conexion con MySQL. Revisa las variables DB_* o MYSQL*.');
// En XAMPP o en un MySQL local la base puede no existir todavia: se intenta crearla.
// En Railway ya existe y el usuario quizas no tiene permiso de crear bases; no importa.
if (!@mysqli_select_db($conn, $db['name'])) {
	@mysqli_query($conn, "CREATE DATABASE IF NOT EXISTS `" . str_replace('`', '', $db['name']) . "` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci");
	if (!@mysqli_select_db($conn, $db['name']))
		fail("No existe la base {$db['name']} y no se pudo crear: " . mysqli_error($conn));
	log_msg("Base {$db['name']} creada.");
}
mysqli_set_charset($conn, 'utf8mb4');
mysqli_query($conn, "SET sql_mode = ''");

function q($conn, $sql)
{
	$r = mysqli_query($conn, $sql);
	if ($r === false)
		fail(mysqli_error($conn) . "\n  SQL: " . substr($sql, 0, 300));
	return $r;
}

// 3. Importar datos si la base esta vacia -----------------------------------------
// FA_REINICIAR_DATOS=si borra las tablas 0_* y vuelve a cargar los datos de ejemplo.
// Sirve para dejar la demo limpia antes de una clase; hay que quitar la variable despues.
if (strtolower((string)env_first(array('FA_REINICIAR_DATOS'), '')) === 'si') {
	log_msg('FA_REINICIAR_DATOS=si: se borran las tablas 0_* para recargar los datos de ejemplo.');
	q($conn, 'SET FOREIGN_KEY_CHECKS = 0');
	$res = q($conn, "SHOW TABLES LIKE '0\\_%'");
	while ($t = mysqli_fetch_row($res))
		q($conn, 'DROP TABLE `' . $t[0] . '`');
	q($conn, 'SET FOREIGN_KEY_CHECKS = 1');
}

$hasUsers = mysqli_num_rows(q($conn, "SHOW TABLES LIKE '0\\_users'")) > 0;
if (!$hasUsers) {
	if (!is_readable($seedFile))
		fail("La base esta vacia y no encuentro $seedFile");
	log_msg("Base vacia: importando " . basename($seedFile));
	q($conn, 'SET FOREIGN_KEY_CHECKS = 0');
	if (!mysqli_multi_query($conn, file_get_contents($seedFile)))
		fail('Importacion: ' . mysqli_error($conn));
	$n = 0;
	do {
		$n++;
		if ($res = mysqli_store_result($conn))
			mysqli_free_result($res);
		if (mysqli_errno($conn))
			fail("Importacion (sentencia $n): " . mysqli_error($conn));
	} while (mysqli_more_results($conn) && mysqli_next_result($conn));
	if (mysqli_errno($conn))
		fail("Importacion (sentencia $n): " . mysqli_error($conn));
	q($conn, 'SET FOREIGN_KEY_CHECKS = 1');
	q($conn, "SET sql_mode = ''");
	log_msg("Importacion terminada ($n sentencias).");
} else {
	log_msg('La base ya tiene datos: no se importa nada.');
}

// 4. Claves y ejercicio fiscal --------------------------------------------------------
// FrontAccounting 2.4 guarda las claves en MD5 sin sal. Es parte del legado que se migra.
$adminPass = env_first(array('FA_ADMIN_PASSWORD'));
if ($adminPass) {
	q($conn, "UPDATE 0_users SET password = '" . md5($adminPass) . "' WHERE user_id = 'admin'");
	log_msg('Clave de admin actualizada desde FA_ADMIN_PASSWORD.');
} elseif (!$hasUsers) {
	fail('Define FA_ADMIN_PASSWORD: sin ella el admin quedaria con una clave conocida.');
}

$alumnoPass = env_first(array('FA_ALUMNO_PASSWORD'));
if ($alumnoPass) {
	q($conn, "UPDATE 0_users SET password = '" . md5($alumnoPass) . "', inactive = 0 WHERE user_id = 'alumno'");
	log_msg('Usuario alumno activo.');
} else {
	q($conn, "UPDATE 0_users SET inactive = 1 WHERE user_id = 'alumno'");
}

$tz = env_first(array('TZ'), 'America/Guayaquil');
date_default_timezone_set($tz);
$year = (int)date('Y');
$row = mysqli_fetch_assoc(q($conn, "SELECT id FROM 0_fiscal_year WHERE '$year-06-30' BETWEEN `begin` AND `end`"));
if (!$row) {
	q($conn, "INSERT INTO 0_fiscal_year (`begin`, `end`, closed) VALUES ('$year-01-01', '$year-12-31', 0)");
	$fy = mysqli_insert_id($conn);
	log_msg("Se creo el ejercicio fiscal $year.");
} else {
	$fy = (int)$row['id'];
}
q($conn, "UPDATE 0_sys_prefs SET value = '$fy' WHERE name = 'f_year'");

mysqli_close($conn);
log_msg('Listo.');
