<?php
/*
 * Prepara el legado de ventas (FrontAccounting 2.4.20 recortado) para correr con XAMPP.
 *
 * Hace en la máquina local lo mismo que docker/bootstrap.php hace en el contenedor:
 *   1. Revisa PHP y sus extensiones.
 *   2. Crea la base y un usuario propio en el MariaDB de XAMPP.
 *   3. Importa db/comercial-andina.sql (volcado de MySQL 8.4) adaptándolo a MariaDB.
 *   4. Pone las claves de admin y alumno, los activa y abre el ejercicio fiscal del año en curso.
 *   5. Escribe app/config_db.php, app/config.php, los idiomas y las extensiones.
 *
 * Uso, desde la raíz del repositorio y con MySQL encendido en el panel de XAMPP:
 *   C:\xampp\php\php.exe xampp\preparar.php
 *
 * Opciones (todas opcionales):
 *   --base=fa_legado              nombre de la base que se crea
 *   --root-clave=                 clave del root de MariaDB (en XAMPP viene vacía)
 *   --puerto=3306                 puerto de MariaDB
 *   --admin-clave=Admin-Local-2026
 *   --alumno-clave=Alumno-Local-2026
 *   --reiniciar                   borra la base y la vuelve a cargar desde cero
 */

error_reporting(E_ALL);
mysqli_report(MYSQLI_REPORT_OFF);

// La raíz es la carpeta donde estás parado si tiene app/; si no, la de arriba del script.
$raiz = getcwd();
if (!is_dir($raiz . DIRECTORY_SEPARATOR . 'app')) {
    foreach ([__DIR__, __DIR__ . '/..'] as $c) {
        if (is_dir($c . DIRECTORY_SEPARATOR . 'app')) { $raiz = realpath($c); break; }
    }
}
$app  = $raiz . DIRECTORY_SEPARATOR . 'app';
$sql  = $raiz . DIRECTORY_SEPARATOR . 'db' . DIRECTORY_SEPARATOR . 'comercial-andina.sql';

$op = getopt('', ['base::', 'root-clave::', 'puerto::', 'admin-clave::', 'alumno-clave::', 'reiniciar']);
$base        = $op['base'] ?? 'fa_legado';
$rootClave   = $op['root-clave'] ?? '';
$puerto      = (int)($op['puerto'] ?? 3306);
$claveAdmin  = $op['admin-clave'] ?? 'Admin-Local-2026';
$claveAlumno = $op['alumno-clave'] ?? 'Alumno-Local-2026';
$reiniciar   = array_key_exists('reiniciar', $op);
$usuarioDb   = 'fa_legado';
$claveDb     = 'fa-legado-local';

function paso($t)  { echo "\n== $t\n"; }
function ok($t)    { echo "   ok  $t\n"; }
function aviso($t) { echo "   !!  $t\n"; }
function falla($t) { fwrite(STDERR, "\nERROR: $t\n"); exit(1); }

if (!preg_match('/^[A-Za-z0-9_]+$/', $base)) falla("El nombre de la base solo puede tener letras, números y _.");

/* 1. PHP ------------------------------------------------------------------ */
paso('Revisando PHP');
ok('PHP ' . PHP_VERSION . ' (' . php_ini_loaded_file() . ')');
if (version_compare(PHP_VERSION, '8.0', '<')) falla('Se necesita PHP 8.0 o superior. Instala XAMPP 8.3.');
if (version_compare(PHP_VERSION, '8.4', '>=')) aviso('El legado se probó con PHP 8.3. Con 8.4 o 8.5 pueden aparecer avisos de funciones obsoletas.');
if (!extension_loaded('mysqli')) falla('Falta la extensión mysqli. En php.ini quita el ; de la línea extension=mysqli.');
ok('mysqli');
if (extension_loaded('gd')) ok('gd (para los PDF)'); else aviso('Falta la extensión gd: los PDF no saldrán. En php.ini quita el ; de extension=gd.');
if (function_exists('gettext')) {
    ok('gettext activo: el español se lee del archivo .mo');
    aviso('Si la app sale en inglés, en el php.ini de Apache cambia extension=gettext por ;extension=gettext y reinicia Apache.');
} else {
    ok('gettext apagado: el español se lee de los archivos .po');
}
if (!is_dir($app)) falla("No encuentro la carpeta app/ en $raiz. Corre el script desde la raíz del repositorio.");
// Una copia incompleta del repositorio (ZIP a medias, carpetas sin copiar o archivos que un
// .gitignore dejo fuera al subirlo) produce errores raros en el navegador: mejor detectarlo aqui.
$clave = ['includes/session.inc', 'includes/main.inc', 'config.default.php', 'sales/sales_order_entry.php',
          'reporting/includes/tcpdf.php', 'lang/es_CL/LC_MESSAGES/es_CL-2.4.1-2.po'];
$faltan = array_values(array_filter($clave, function ($f) use ($app) { return !is_file("$app/$f"); }));
$cuantos = iterator_count(new RecursiveIteratorIterator(new RecursiveDirectoryIterator($app, FilesystemIterator::SKIP_DOTS)));
if ($faltan || $cuantos < 450)
    falla("La carpeta app\\ está incompleta: tiene $cuantos archivos (deberían ser unos 470)"
        . ($faltan ? " y faltan, entre otros:\n         app/" . implode("\n         app/", $faltan) : '') . "\n"
        . "       Descomprime de nuevo el ZIP completo de fa-legado-ventas. Si lo bajaste de GitHub, revisa que el\n"
        . "       .gitignore no haya dejado fuera archivos .inc o .sql al subirlo (git check-ignore -v app/includes/session.inc).");
ok("app\\ completa ($cuantos archivos)");
if (!is_file($sql)) falla("No encuentro $sql.\n       Copia comercial-andina.sql en la carpeta db\\ del repositorio (viene en el ZIP de fa-legado-ventas).");

/* 2. Base y usuario --------------------------------------------------------- */
paso('Conectando a MariaDB como root');
$db = @mysqli_connect('127.0.0.1', 'root', $rootClave, '', $puerto);
if (!$db) falla('No pude conectar a MariaDB en 127.0.0.1:' . $puerto . ' (' . mysqli_connect_error() . ').' .
    "\n       Enciende MySQL en el panel de XAMPP. Si le pusiste clave al root, usa --root-clave=TU_CLAVE.");
ok(mysqli_get_server_info($db));

// Los INSERT del volcado pueden pasar de 1 MB, el límite que trae XAMPP.
if (mysqli_query($db, 'SET GLOBAL max_allowed_packet = 67108864')) {
    mysqli_close($db);
    $db = mysqli_connect('127.0.0.1', 'root', $rootClave, '', $puerto);
    ok('max_allowed_packet en 64 MB');
}

$existe = mysqli_num_rows(mysqli_query($db, "SHOW DATABASES LIKE '$base'")) > 0;
if ($existe && $reiniciar) {
    mysqli_query($db, "DROP DATABASE `$base`");
    ok("Base $base borrada (--reiniciar)");
    $existe = false;
}
$tablas = 0;
if ($existe) {
    $r = mysqli_query($db, "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = '$base'");
    $tablas = (int)mysqli_fetch_row($r)[0];
}
if (!$existe) {
    if (!mysqli_query($db, "CREATE DATABASE `$base` CHARACTER SET utf8 COLLATE utf8_general_ci"))
        falla('No pude crear la base: ' . mysqli_error($db));
    ok("Base $base creada");
}
foreach ([
    "CREATE USER IF NOT EXISTS '$usuarioDb'@'localhost' IDENTIFIED BY '$claveDb'",
    "ALTER USER '$usuarioDb'@'localhost' IDENTIFIED BY '$claveDb'",
    "GRANT ALL PRIVILEGES ON `$base`.* TO '$usuarioDb'@'localhost'",
    "FLUSH PRIVILEGES",
] as $q) {
    if (!mysqli_query($db, $q)) falla("No pude crear el usuario de la base: " . mysqli_error($db));
}
ok("Usuario $usuarioDb con permisos sobre $base");

/* 3. Importar el volcado ------------------------------------------------------ */
if ($tablas > 0) {
    paso("La base $base ya tiene $tablas tablas: no la toco (usa --reiniciar para cargarla de nuevo)");
} else {
    paso('Importando ' . basename($sql));
    mysqli_select_db($db, $base);
    mysqli_set_charset($db, 'utf8mb4');
    $texto = file_get_contents($sql);
    // Si el archivo trae BOM de UTF-8, se quita.
    if (substr($texto, 0, 3) === "\xEF\xBB\xBF") $texto = substr($texto, 3);

    // El volcado sale de MySQL 8.4 y XAMPP trae MariaDB. Se ajustan las diferencias:
    $texto = preg_replace('/utf8mb4_0900_\w+/', 'utf8mb4_general_ci', $texto);      // colación que MariaDB no conoce
    $texto = preg_replace('#/\*!8\d{4}\b.*?\*/#s', '', $texto);                      // comentarios que solo entiende MySQL 8
    $texto = preg_replace('/^\s*\/\*M!999999.*$/m', '', $texto);                      // línea de los volcados de MariaDB nuevos

    $n = 0; $omitidas = 0;
    foreach (sentencias($texto) as $s) {
        $s = trim($s);
        if ($s === '') continue;
        // Cosas del servidor de origen que no aplican aquí: base, replicación y GTID.
        if (preg_match('/^(USE\s|CREATE\s+DATABASE|SET\s+@@(GLOBAL\.GTID_PURGED|SESSION\.SQL_LOG_BIN)|SET\s+@MYSQLDUMP_TEMP_LOG_BIN)/i', $s)) {
            $omitidas++;
            continue;
        }
        if (!mysqli_query($db, $s)) {
            $error = mysqli_error($db);
            mysqli_query($db, "DROP DATABASE `$base`");   // para que el siguiente intento empiece limpio
            falla("La base quedó a medias y la borré. Falló esta sentencia del volcado:\n       " . $error . "\n       " . substr(preg_replace('/\s+/', ' ', $s), 0, 300));
        }
        $n++;
    }
    ok("$n sentencias ejecutadas ($omitidas omitidas por ser del servidor de origen)");
}

/* 4. Claves de los usuarios de la app --------------------------------------- */
paso('Poniendo las claves de admin y alumno');
mysqli_select_db($db, $base);
$prefijo = null;
$r = mysqli_query($db, "SHOW TABLES LIKE '%users'");
while ($fila = mysqli_fetch_row($r)) {
    $c = mysqli_query($db, "SHOW COLUMNS FROM `{$fila[0]}` LIKE 'password'");
    if ($c && mysqli_num_rows($c) > 0) { $prefijo = substr($fila[0], 0, -strlen('users')); break; }
}
if ($prefijo === null) falla('No encontré la tabla de usuarios en la base.');
ok("Prefijo de tablas: '$prefijo'");
// FrontAccounting 2.4 guarda las claves en MD5 sin sal. Es una de las trampas del legado.
foreach (['admin' => $claveAdmin, 'alumno' => $claveAlumno] as $u => $clave) {
    $st = mysqli_prepare($db, "UPDATE `{$prefijo}users` SET password = MD5(?) WHERE user_id = ?");
    mysqli_stmt_bind_param($st, 'ss', $clave, $u);
    mysqli_stmt_execute($st);
    $hay = mysqli_num_rows(mysqli_query($db, "SELECT 1 FROM `{$prefijo}users` WHERE user_id = '$u'")) > 0;
    if ($hay) ok("$u listo"); else aviso("No existe el usuario $u en la base.");
}
// El volcado deja al alumno inactivo y sin clave; aqui se activan los dos.
// rep_popup = 0: el PDF se abre en la misma pestaña. Con 1, FrontAccounting lo abre con window.open
// despues de una llamada AJAX y el navegador lo bloquea como ventana emergente: «no imprime».
mysqli_query($db, "UPDATE `{$prefijo}users` SET inactive = 0, rep_popup = 0 WHERE user_id IN ('admin', 'alumno')");
ok('Reportes en la misma pestaña (sin ventanas emergentes)');

// Las fechas de los documentos deben caer en un ejercicio fiscal abierto: se asegura el del año en curso.
date_default_timezone_set('America/Guayaquil');
$anio = (int)date('Y');
$r = mysqli_query($db, "SELECT id FROM `{$prefijo}fiscal_year` WHERE '$anio-06-30' BETWEEN `begin` AND `end`");
if ($r && ($f = mysqli_fetch_row($r))) {
    $fy = (int)$f[0];
} else {
    mysqli_query($db, "INSERT INTO `{$prefijo}fiscal_year` (`begin`, `end`, closed) VALUES ('$anio-01-01', '$anio-12-31', 0)");
    $fy = mysqli_insert_id($db);
    ok("Ejercicio fiscal $anio creado");
}
mysqli_query($db, "UPDATE `{$prefijo}sys_prefs` SET value = '$fy' WHERE name = 'f_year'");
ok("Ejercicio fiscal $anio activo");
$coy = 'Comercial Andina S.A.';
$r = mysqli_query($db, "SELECT value FROM `{$prefijo}sys_prefs` WHERE name = 'coy_name'");
if ($r && ($f = mysqli_fetch_row($r)) && trim($f[0]) !== '') $coy = $f[0];

/* 5. Configuración de FrontAccounting --------------------------------------- */
paso('Escribiendo la configuración de FrontAccounting');
$conexiones = [0 => [
    'name'       => $coy,
    'host'       => '127.0.0.1',
    'port'       => (string)$puerto,
    'dbuser'     => $usuarioDb,
    'dbpassword' => $claveDb,
    'dbname'     => $base,
    'collation'  => 'utf8_xx',
    'tbpref'     => $prefijo,
]];
$config = "<?php\n\n/* Generado por xampp/preparar.php para correr el legado con XAMPP. */\n\n"
        . "\$def_coy = 0;\n\n\$tb_pref_counter = 1;\n\n"
        . "\$db_connections = " . var_export($conexiones, true) . ";\n";
$archivo = $app . DIRECTORY_SEPARATOR . 'config_db.php';
if (is_file($archivo) && file_get_contents($archivo) !== $config) {
    copy($archivo, $archivo . '.antes-de-xampp');
    aviso('Había un config_db.php: lo guardé como config_db.php.antes-de-xampp');
}
if (file_put_contents($archivo, $config) === false) falla("No pude escribir $archivo.");
ok('app/config_db.php');
// config.php: la configuracion de fabrica mas los ajustes del taller (hora de Ecuador,
// fechas dd/mm/aaaa). XAMPP trae Europe/Berlin en php.ini y cambiaria la fecha de hoy.
$cfg = $app . DIRECTORY_SEPARATOR . 'config.php';
$config = preg_replace('/\?>\s*$/', '', file_get_contents($app . DIRECTORY_SEPARATOR . 'config.default.php'));
$config .= "\n// --- Ajustes del taller (xampp/preparar.php) ---\n"
         . "\$debug = 0;\n\$go_debug = 0;\n\$show_sql = 0;\n"
         . "\$dflt_date_fmt = 1;\n\$dflt_date_sep = 0;\n"
         . "\$allow_password_reset = false;\n"
         . "\$app_title = 'Comercial Andina - legado de ventas';\n"
         . "date_default_timezone_set('America/Guayaquil');\n";
if (is_file($cfg) && file_get_contents($cfg) !== $config && !is_file($cfg . '.antes-de-xampp')) {
    copy($cfg, $cfg . '.antes-de-xampp');
    aviso('Había un config.php: lo guardé como config.php.antes-de-xampp');
}
if (file_put_contents($cfg, $config) === false) falla("No pude escribir $cfg.");
ok('app/config.php');

// Idiomas y extensiones: sin estos archivos FrontAccounting no deja iniciar sesion.
$idiomas = [
    0 => ['code' => 'C', 'name' => 'English', 'encoding' => 'iso-8859-1'],
    1 => ['code' => 'es_CL', 'name' => "Espa\xf1ol", 'encoding' => 'iso-8859-1', 'version' => '2.4.1-2', 'path' => 'lang/es_CL'],
];
if (file_put_contents("$app/lang/installed_languages.inc",
    "<?php\n\n\$installed_languages = " . var_export($idiomas, true) . ";\n\n\$dflt_lang = 'es_CL';\n") === false)
    falla('No pude escribir app/lang/installed_languages.inc.');
ok('app/lang/installed_languages.inc (español por defecto)');
foreach (['tmp', 'company/0'] as $d) {
    if (!is_dir("$app/$d")) @mkdir("$app/$d", 0775, true);
}
if (!is_file("$app/installed_extensions.php"))
    file_put_contents("$app/installed_extensions.php", "<?php\n\n\$next_extension_id = 1;\n\n\$installed_extensions = array ();\n");
if (!is_file("$app/company/0/installed_extensions.php"))
    file_put_contents("$app/company/0/installed_extensions.php", "<?php\n\n\$installed_extensions = array ();\n");
ok('installed_extensions.php');

$carpeta = basename($raiz);
echo "\nListo. Abre en el navegador:\n\n    http://localhost/$carpeta/app/\n\n";
echo "Escribe localhost (no 127.0.0.1): el legado solo deja iniciar sesión por HTTP con ese nombre.\n";
echo "Usuarios: admin / $claveAdmin   y   alumno / $claveAlumno\n";

/* ---------------------------------------------------------------------------
 * Separa un volcado SQL en sentencias. Respeta comillas, escapes con \ y
 * comentarios, para no cortar en un ; que esté dentro de un texto.
 * ------------------------------------------------------------------------- */
function sentencias($t)
{
    $out = []; $buf = ''; $n = strlen($t); $q = null;
    for ($i = 0; $i < $n; $i++) {
        $c = $t[$i];
        if ($q !== null) {                                   // dentro de '...', "..." o `...`
            $buf .= $c;
            if ($c === '\\' && $q !== '`' && $i + 1 < $n) { $buf .= $t[++$i]; continue; }
            if ($c === $q) {
                if ($i + 1 < $n && $t[$i + 1] === $q) { $buf .= $t[++$i]; continue; } // comilla doblada
                $q = null;
            }
            continue;
        }
        if ($c === "'" || $c === '"' || $c === '`') { $q = $c; $buf .= $c; continue; }
        if ($c === '-' && substr($t, $i, 3) === '-- ' || ($c === '-' && substr($t, $i, 2) === "--" && ($i + 2 >= $n || $t[$i + 2] === "\n" || $t[$i + 2] === "\r")) || $c === '#') {
            $fin = strpos($t, "\n", $i); $i = ($fin === false) ? $n : $fin; $buf .= "\n"; continue;
        }
        if ($c === '/' && substr($t, $i, 2) === '/*') {
            $fin = strpos($t, '*/', $i + 2); $fin = ($fin === false) ? $n : $fin + 2;
            if (substr($t, $i, 3) === '/*!') $buf .= substr($t, $i, $fin - $i);  // comentario ejecutable: se conserva
            $i = $fin - 1; continue;
        }
        if ($c === ';') { $out[] = $buf; $buf = ''; continue; }
        $buf .= $c;
    }
    if (trim($buf) !== '') $out[] = $buf;
    return $out;
}
