# Qué se recortó y por qué

Punto de partida: FrontAccounting 2.4.20, commit `9464a3ff` del espejo oficial (`github.com/FrontAccountingERP/FA`), guardado sin cambios en el primer commit de este repositorio. El segundo, «Recorte del modulo de ventas», contiene el recorte: `git log --oneline` lo ubica y `git show <commit> --stat` lista cada archivo tocado.

| | Original | Recorte |
|---|---:|---:|
| Archivos | 721 | 467 |
| Líneas PHP | 123.095 | 106.402 |
| De esas, librerías de terceros (TCPDF, FPDI, Excel, gráficos) | — | 28.287 |
| Pestañas del menú | 8 | 4 |

## Se quitó

- **Pantallas de compras, manufactura, activos fijos y dimensiones**, con sus pestañas. Se conservan sus carpetas `includes/` porque el núcleo las carga siempre (`includes/types.inc:93-96`); sacarlas rompe hasta el login. Esa dependencia es parte de lo que el taller analiza.
- **Reportes ajenos a ventas** (proveedores, inventario, manufactura, activos, dimensiones y bancos). Quedan los de clientes (`rep101` a `rep115`) y los contables (`rep701` a `rep710`).
- **Instalador web** (`install/`), scripts de actualización de base (`sql/alter*`) y los datos de demostración en inglés.
- **Pantallas de administración riesgosas en una demo pública**: respaldo y restauración (ejecuta SQL subido por el usuario), creación de empresas (reescribe `config_db.php`) e instalación de extensiones, idiomas, temas y planes de cuentas desde internet.
- **Temas** `canvas` y `dropdown`; queda `default`.

## Se cambió

- `frontaccounting.php`: registra solo Ventas, Inventario, Contabilidad y Configuración.
- `applications/*.php`: menús sin enlaces a lo eliminado.
- `sales/sales_order_entry.php` y `sales/customer_payments.php`: sin los atajos a órdenes de trabajo y pagos a proveedores.
- `index.php`: sin `config_db.php` muestra un aviso en lugar de abrir el instalador.

## Se agregó

- `lang/es_CL`: traducción al español del repositorio de extensiones de FrontAccounting (mezcla de 2.3 y 2.4, con huecos y algún error, como «Ingresa otro pago a proveedor» en el cobro a clientes). Se pasó a ISO-8859-1, igual que los paquetes oficiales en español, para que los PDF salgan con las fuentes incluidas. Va como `.po` (lo lee FrontAccounting cuando PHP no tiene la extensión gettext, como en Docker) y como `.mo` compilado desde ese `.po` (lo usa la extensión gettext, como en XAMPP).

## Se mantuvo a propósito

Inventario, contabilidad y bancos siguen completos: la entrega mueve stock y la factura genera asientos, y sin esos módulos el flujo de ventas no se puede observar de punta a punta.
