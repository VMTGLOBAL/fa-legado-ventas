#!/bin/sh
# Arranque del contenedor: Apache en el puerto de Railway, configuracion y datos.
set -e

PORT="${PORT:-80}"

# Railway asigna el puerto en $PORT: Apache debe escuchar ahi.
sed -ri "s/^Listen .*/Listen ${PORT}/" /etc/apache2/ports.conf
sed -ri "s/<VirtualHost \*:[0-9]+>/<VirtualHost *:${PORT}>/" /etc/apache2/sites-available/000-default.conf

# mod_php solo funciona con prefork. Algunas imagenes php:*-apache recientes
# activan mpm_event y Apache muere con "More than one MPM loaded".
rm -f /etc/apache2/mods-enabled/mpm_event.* /etc/apache2/mods-enabled/mpm_worker.*
[ -e /etc/apache2/mods-enabled/mpm_prefork.load ] || a2enmod -q mpm_prefork >/dev/null

php /opt/fa/bootstrap.php

chown -R www-data:www-data /var/www/html/company /var/www/html/tmp /var/www/html/lang

exec apache2-foreground
