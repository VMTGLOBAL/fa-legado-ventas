# FrontAccounting 2.4.20 (recorte de ventas) para Railway o docker compose.
FROM php:8.3-apache

# mysqli para la base y gd para los PDF. No se instala la extension gettext a
# proposito: sin ella FrontAccounting usa su lector de .po en PHP y el espanol
# funciona sin generar locales del sistema.
RUN apt-get update \
 && apt-get install -y --no-install-recommends libpng-dev libjpeg62-turbo-dev libfreetype-dev \
 && docker-php-ext-configure gd --with-freetype --with-jpeg \
 && docker-php-ext-install -j"$(nproc)" mysqli gd \
 && rm -rf /var/lib/apt/lists/*

RUN rm -f /etc/apache2/mods-enabled/mpm_event.* /etc/apache2/mods-enabled/mpm_worker.* \
 && a2enmod mpm_prefork rewrite headers >/dev/null

COPY docker/php.ini /usr/local/etc/php/conf.d/zz-fa.ini
COPY docker/apache-fa.conf /etc/apache2/conf-enabled/fa.conf
COPY app/ /var/www/html/
COPY db/comercial-andina.sql /opt/fa/db/comercial-andina.sql
COPY docker/bootstrap.php /opt/fa/bootstrap.php
COPY docker/entrypoint.sh /usr/local/bin/fa-entrypoint

# sed quita los CR por si el repositorio se clono en Windows con CRLF
RUN sed -i 's/\r$//' /usr/local/bin/fa-entrypoint \
 && chmod +x /usr/local/bin/fa-entrypoint \
 && chown -R www-data:www-data /var/www/html

ENV TZ=America/Guayaquil
EXPOSE 80
CMD ["fa-entrypoint"]
