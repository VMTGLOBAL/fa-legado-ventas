#!/bin/sh
# Reconstruye db/comercial-andina.sql desde cero:
#   esquema de FrontAccounting + datos maestros ficticios + documentos creados por la propia app.
#
# Requisitos: cliente mysql y mysqldump, Python con Playwright, y el legado corriendo
# (docker compose up) contra la base indicada en MYSQL_DB.
#
# Uso (con docker compose levantado):
#   MYSQL="mysql -h127.0.0.1 -P3307 -uroot -proot" MYSQLDUMP="mysqldump -h127.0.0.1 -P3307 -uroot -proot" \
#   MYSQL_DB=fa APP_URL=http://localhost:8080 ADMIN_PASSWORD=<la de docker compose> \
#   sh herramientas/construir_base.sh
set -eu

: "${MYSQL:?define MYSQL, por ejemplo: mysql -h127.0.0.1 -uroot -proot}"
: "${MYSQLDUMP:?define MYSQLDUMP}"
: "${MYSQL_DB:=fa}"
: "${APP_URL:=http://localhost:8080}"
: "${ADMIN_PASSWORD:?define ADMIN_PASSWORD (la misma de FA_ADMIN_PASSWORD)}"

RAIZ="$(cd "$(dirname "$0")/.." && pwd)"

echo "1/4 Esquema y catalogo de cuentas de FrontAccounting"
$MYSQL -e "DROP DATABASE IF EXISTS \`$MYSQL_DB\`; CREATE DATABASE \`$MYSQL_DB\` CHARACTER SET utf8mb4;"
{ echo "SET sql_mode='';"; cat "$RAIZ/app/sql/en_US-new.sql"; } | $MYSQL "$MYSQL_DB"

echo "2/4 Datos maestros ficticios"
$MYSQL "$MYSQL_DB" < "$RAIZ/db/semilla/02-datos-comercial-andina.sql"
$MYSQL "$MYSQL_DB" -e "UPDATE 0_users SET password = MD5('$ADMIN_PASSWORD') WHERE user_id = 'admin';"

echo "3/4 Documentos de ejemplo a traves de la app ($APP_URL)"
python3 "$RAIZ/herramientas/flujo_ventas.py" --url "$APP_URL" --clave "$ADMIN_PASSWORD" ${CANAL:+--canal "$CANAL"}

echo "4/4 Volcado limpio"
# Sin claves: docker/bootstrap.php las pone desde variables de entorno al arrancar.
$MYSQL "$MYSQL_DB" -e "UPDATE 0_users SET password = '', last_visit_date = NULL; UPDATE 0_users SET inactive = 1 WHERE user_id = 'alumno'; DELETE FROM 0_useronline;"
{
  echo "-- Comercial Andina S.A. (datos ficticios) sobre FrontAccounting 2.4.20"
  echo "-- Generado por herramientas/construir_base.sh. No editar a mano: editar la semilla y regenerar."
  echo "SET NAMES utf8mb4;"
  echo "SET sql_mode = '';"
  $MYSQLDUMP --skip-comments --no-tablespaces --skip-add-locks --skip-lock-tables \
    --single-transaction --skip-extended-insert --default-character-set=utf8mb4 \
    --set-gtid-purged=OFF "$MYSQL_DB"
} | sed 's/utf8mb4_0900_ai_ci/utf8mb4_general_ci/g' > "$RAIZ/db/comercial-andina.sql"
# utf8mb4_0900_ai_ci solo existe en MySQL 8+; utf8mb4_general_ci tambien sirve en MariaDB (XAMPP).

echo "Listo: db/comercial-andina.sql ($(wc -l < "$RAIZ/db/comercial-andina.sql") lineas)"
