# Comercial Andina · legado de ventas

Sistema legado en PHP para el taller «Programación con IA para Desarrolladores». Es [FrontAccounting](https://frontaccounting.com) 2.4.20, un ERP de código abierto que existe desde 2007, recortado a su módulo de ventas y cargado con datos ficticios de una distribuidora ecuatoriana.

El flujo que se observa y se migra a C# con Blazor:

**Cotización → Pedido → Nota de entrega → Factura → Cobro**

Para planificar la migración, empieza por [docs/MAPA-DEL-LEGADO.md](docs/MAPA-DEL-LEGADO.md). Lo que se quitó del original está en [docs/RECORTE.md](docs/RECORTE.md), y en [docs/capturas](docs/capturas) hay pantallas del sistema funcionando.

![Cotización en edición](docs/capturas/03-cotizacion-en-edicion.png)

## Estructura

```
app/                 FrontAccounting 2.4.20 recortado (el legado)
db/
  comercial-andina.sql      base completa que se carga en el primer arranque
  semilla/                  datos maestros ficticios con los que se construye
docker/
  bootstrap.php             escribe la configuracion y carga la base al arrancar
  entrypoint.sh             Apache en el puerto de Railway
  apache-fa.conf, php.ini
herramientas/
  flujo_ventas.py           recorre el flujo en el navegador (Playwright)
  construir_base.sh         regenera db/comercial-andina.sql
docs/                       mapa del legado y notas del recorte
Dockerfile, docker-compose.yml
```

No hay `CLAUDE.md` a propósito: generarlo con `/init` es parte de la práctica.

## Correrlo con Docker Desktop

Necesitas Docker Desktop encendido (en Windows, con el motor WSL 2) y unos 2 GB libres.

```powershell
cd C:\taller\fa-legado-ventas
docker compose up --build -d
docker compose logs -f app
```

La primera vez tarda unos minutos: descarga las imágenes `php:8.3-apache` y `mysql:8.4` y compila las extensiones de PHP. Cuando el log muestre `[bootstrap] Listo.` y la línea de Apache, sal con `Ctrl+C` (el contenedor sigue corriendo) y abre **http://localhost:8080**. Entra con `localhost`: FrontAccounting no deja iniciar sesión por HTTP con otro nombre.

| Usuario | Clave local | Rol |
|---|---|---|
| `admin` | `Admin-Local-2026` | Administrador del sistema |
| `alumno` | `Alumno-Local-2026` | Ventas (taller): cotiza, vende, despacha, factura y cobra |

La base, `fa_legado` (el mismo nombre que con XAMPP), queda expuesta en el puerto 3307 (usuario `root`, clave `root`) por si quieres explorarla con DBeaver, HeidiSQL o MySQL Workbench.

| Para | Comando |
|---|---|
| Ver si los dos contenedores están arriba | `docker compose ps` |
| Detener sin perder datos | `docker compose stop` |
| Volver a arrancar | `docker compose start` |
| Borrar todo y empezar de cero | `docker compose down -v` y luego `docker compose up -d` |
| Arranque con «No existe la base fa_legado» (el volumen es de cuando la base se llamaba `fa`) | `docker compose down -v` y luego `docker compose up --build -d`, una vez |
| Reconstruir después de cambiar código | `docker compose up --build -d` |

Para cambiar claves o puertos, crea un archivo `.env` junto a `docker-compose.yml`:

```
FA_ADMIN_PASSWORD=otra-clave
FA_ALUMNO_PASSWORD=otra-clave
FA_PUERTO=8081
FA_PUERTO_DB=3308
```

Si clonas el repositorio en Windows, `.gitattributes` mantiene `entrypoint.sh` con fin de línea LF y el `Dockerfile` además quita cualquier CR que se cuele: con CRLF el contenedor no arranca.

## Correrlo con XAMPP (Windows)

Sirve cualquier XAMPP con PHP 8. Lo probé con PHP 8.3 y MariaDB 10.11 sobre Linux, imitando XAMPP (carpeta dentro de `htdocs`, `root` sin clave, extensión gettext activa y zona horaria de Berlín); en Windows todavía no.

1. Abre el XAMPP Control Panel y arranca **Apache** y **MySQL**.
2. En PowerShell, desde la carpeta del repositorio, copia la app y prepara la base:

   ```powershell
   Copy-Item -Recurse app C:\xampp\htdocs\fa

   $env:FA_APP_ROOT        = "C:/xampp/htdocs/fa"
   $env:FA_SEED_FILE       = "$PWD/db/comercial-andina.sql"
   $env:DB_HOST            = "127.0.0.1"
   $env:DB_NAME            = "fa"
   $env:DB_USER            = "root"
   $env:FA_ADMIN_PASSWORD  = "Admin-Local-2026"
   $env:FA_ALUMNO_PASSWORD = "Alumno-Local-2026"
   C:\xampp\php\php.exe docker\bootstrap.php
   ```

   El script crea la base `fa` si no existe, carga los datos y escribe la configuración en `C:\xampp\htdocs\fa`. Debe terminar con `[bootstrap] Listo.`
3. Abre **http://localhost/fa** y entra con `admin` o `alumno`.

Si dejas el repositorio completo dentro de `htdocs`, también sirve `C:\xampp\php\php.exe xampp\preparar.php` desde su raíz: crea la base `fa_legado` con un usuario propio, carga los datos, escribe la configuración en `app\` y te dice la URL (`http://localhost/fa-legado-ventas/app/`). Con `--reiniciar` vuelve a cargar los datos desde cero.

Si algo no cuadra:

| Síntoma | Qué hacer |
|---|---|
| El login no aparece o dice que hace falta HTTPS | Entra con `localhost`, no con `127.0.0.1` ni con la IP del equipo |
| `Access denied for user 'root'` | Tu MySQL de XAMPP tiene clave: agrega `$env:DB_PASSWORD = "tu clave"` y vuelve a correr el script |
| La interfaz sale en inglés | En `C:\xampp\php\php.ini` comenta `extension=gettext` (ponle `;` delante) y reinicia Apache: FrontAccounting pasa a leer la traducción directamente del `.po` |
| El PDF no se genera | Revisa que `extension=gd` esté activa en el mismo `php.ini` |
| Quieres empezar de cero | Corre otra vez el script con `$env:FA_REINICIAR_DATOS = "si"` y luego `Remove-Item Env:FA_REINICIAR_DATOS` |

## Publicarlo en Railway

1. Sube este repositorio a GitHub.
2. En Railway: **New Project → Deploy from GitHub repo** y elige el repositorio. Railway detecta el `Dockerfile`.
3. En el mismo proyecto: **+ Create** (o **+ New**) **→ Database → MySQL**.
4. En el servicio de la app, pestaña **Variables**, agrega:

   | Variable | Valor |
   |---|---|
   | `MYSQLHOST` | `${{MySQL.MYSQLHOST}}` |
   | `MYSQLPORT` | `${{MySQL.MYSQLPORT}}` |
   | `MYSQLUSER` | `${{MySQL.MYSQLUSER}}` |
   | `MYSQLPASSWORD` | `${{MySQL.MYSQLPASSWORD}}` |
   | `MYSQLDATABASE` | `${{MySQL.MYSQLDATABASE}}` |
   | `FA_ADMIN_PASSWORD` | una clave larga, solo para ti |
   | `FA_ALUMNO_PASSWORD` | la clave que compartirás con el grupo |

   Si tu servicio de base no se llama `MySQL`, cambia ese nombre en las referencias.
5. **Settings → Networking → Generate Domain**. La app escucha en el puerto que Railway le asigna.
6. Abre el dominio. En el primer arranque se cargan los datos de ejemplo; en los siguientes, la base se respeta.

### Dejar la demo limpia antes de una clase

Agrega la variable `FA_REINICIAR_DATOS=si` y redespliega: el arranque borra las tablas y vuelve a cargar los datos de ejemplo. **Quítala después**, o se borrará todo en cada reinicio.

## Datos de ejemplo

Todo es inventado: empresa, RUC, cédulas, clientes, productos y correos.

- 8 clientes con casos distintos: mayorista con descuento, exento de IVA, cupo bajo, bloqueado por mora, persona natural y uno con `&` en el nombre.
- 10 productos, uno con tarifa 0 % y un servicio por horas.
- IVA 15 %, listas Minorista (IVA incluido) y Mayorista (sin IVA, factor 0,9).
- Numeración ecuatoriana: facturas `001-001-000000001`, notas de entrega `NE-000001`, cotizaciones `COT-00001`.
- Documentos ya creados por la propia app: 2 cotizaciones, 5 pedidos, 4 notas de entrega, 4 facturas y 3 cobros, del 3 al 30 de noviembre de 2026.

## Regenerar los datos

Si cambias `db/semilla/02-datos-comercial-andina.sql` o el flujo, regenera la base con la app corriendo:

```bash
pip install playwright && playwright install chromium
MYSQL="mysql -h127.0.0.1 -P3307 -uroot -proot" MYSQLDUMP="mysqldump -h127.0.0.1 -P3307 -uroot -proot" \
MYSQL_DB=fa APP_URL=http://localhost:8080 ADMIN_PASSWORD=Admin-Local-2026 \
sh herramientas/construir_base.sh
```

El script crea la base desde cero, carga la semilla, crea los documentos desde el navegador y vuelca el resultado sin claves.

## Seguridad

Es una demo pública de un sistema antiguo: las claves se guardan en MD5 sin sal y no hay límite de intentos. Usa claves que no uses en otro lado y no cargues datos reales.

## Licencia

FrontAccounting se distribuye bajo GPL v3, y este recorte también. Los scripts de `docker/` y `herramientas/` y los datos ficticios se publican bajo la misma licencia.
