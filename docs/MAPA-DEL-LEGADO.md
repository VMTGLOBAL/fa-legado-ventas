# Mapa del legado de ventas

Guía para planificar la migración de este sistema a C# con Blazor. Resume qué hace la rebanada de ventas, dónde vive cada cosa, qué reglas aplica y qué trampas tiene. Las referencias `archivo:línea` apuntan a `app/`.

## 1. El flujo que se migra

```
Cotización (32) ──► Pedido (30) ──► Nota de entrega (13) ──► Factura (10) ──► Cobro (12)
                       │                                         ▲
                       └──────── Factura directa ────────────────┘
                                  (crea pedido y entrega con referencia "auto")
```

Los números entre paréntesis son los tipos de transacción de FrontAccounting (`includes/types.inc:21-46`). Cotizaciones y pedidos viven en `0_sales_orders` (columna `trans_type`). Entregas, facturas y cobros viven en `0_debtor_trans` (columna `type`).

## 2. La rebanada: 12 archivos, unas 5.800 líneas

| Archivo | Líneas | Qué hace |
|---|---:|---|
| `sales/sales_order_entry.php` | 789 | Pantalla única para cotización, pedido, entrega directa y factura directa. Decide el modo por parámetros de la URL |
| `sales/includes/cart_class.inc` | 741 | El «carrito»: documento en edición guardado en `$_SESSION['Items']` |
| `sales/includes/db/sales_order_db.inc` | 655 | Alta, cambio y consulta de cotizaciones y pedidos |
| `sales/includes/ui/sales_order_ui.inc` | 652 | Cabecera, líneas y validaciones de la pantalla |
| `sales/customer_invoice.php` | 671 | Factura a partir de una o varias notas de entrega |
| `sales/customer_delivery.php` | 544 | Nota de entrega a partir de un pedido, total o parcial |
| `sales/includes/db/cust_trans_db.inc` | 464 | Cabecera común de entregas, facturas y cobros |
| `sales/includes/sales_db.inc` | 383 | Precios, costos y utilidades compartidas |
| `sales/includes/db/sales_invoice_db.inc` | 350 | Grabar la factura: líneas, impuestos y asiento |
| `sales/includes/db/sales_delivery_db.inc` | 256 | Grabar la entrega: inventario y costo de ventas |
| `taxes/tax_calc.inc` | 240 | IVA incluido y excluido |
| `sales/includes/db/cust_trans_details_db.inc` | 84 | Líneas de entregas y facturas |

Fuera de la rebanada pero tocadas por ella: contabilidad (`gl/includes/db/gl_db_trans.inc`), inventario (`includes/db/inventory_db.inc`), numeración (`includes/references.inc`) y sesión (`includes/session.inc`).

### Reparto sugerido para trabajar en paralelo

| Frente | Archivos | Depende de |
|---|---|---|
| Base común (primero, en secuencia) | `cart_class.inc`, `sales_db.inc`, `cust_trans_db.inc`, `tax_calc.inc` | — |
| Cotizaciones y pedidos | `sales_order_entry.php`, `sales_order_db.inc`, `sales_order_ui.inc` | Base común |
| Notas de entrega | `customer_delivery.php`, `sales_delivery_db.inc`, `cust_trans_details_db.inc` | Base común |
| Facturas | `customer_invoice.php`, `sales_invoice_db.inc` | Base común |

Los tres frentes chocan en el carrito, el cálculo de impuestos y la numeración. Si esas piezas no se migran antes, los merges de los worktrees se llenan de conflictos.

## 3. Tablas que usa

| Tabla | Para qué |
|---|---|
| `0_sales_orders`, `0_sales_order_details` | Cotizaciones y pedidos con sus líneas; `qty_sent` lleva lo ya despachado |
| `0_debtor_trans`, `0_debtor_trans_details` | Entregas, facturas, notas de crédito y cobros |
| `0_trans_tax_details` | IVA por documento, con la marca de si iba incluido en el precio |
| `0_stock_moves` | Salidas de inventario de cada entrega |
| `0_gl_trans` | Asientos: ventas, IVA, cuentas por cobrar, costo de ventas e inventario |
| `0_cust_allocations` | Qué cobro paga qué factura |
| `0_debtors_master`, `0_cust_branch` | Clientes y sucursales; el grupo de IVA y la bodega están en la sucursal |
| `0_stock_master`, `0_prices`, `0_sales_types` | Productos, listas de precios y factor de cada lista |
| `0_tax_types`, `0_tax_groups`, `0_item_tax_types` | Tarifas de IVA, grupos por cliente y exenciones por producto |
| `0_reflines` | Plantillas de numeración (`001-001-{000000001}` para facturas) |
| `0_audit_trail` | Quién hizo qué y cuándo |

## 4. Reglas de negocio que hay que conservar

1. **Precio por lista.** Si el producto no tiene precio en la lista del cliente, se toma la lista base y se multiplica por el factor de la lista (`sales/includes/sales_db.inc:104-111`).
2. **Descuento del cliente.** El descuento de la ficha del cliente entra como descuento de cada línea (Distribuidora Los Andes tiene 5 %).
3. **IVA incluido o agregado.** La lista Minorista tiene precios con IVA incluido; la Mayorista los tiene sin IVA y el impuesto se suma. El IVA incluido se extrae redondeando línea por línea (`taxes/tax_calc.inc:42-55`).
4. **Exención por producto.** Los productos con tipo de impuesto «Tarifa 0%» no pagan IVA aunque el cliente sí lo pague (el libro `LIB-CONT`).
5. **Cliente bloqueado.** Si el estado de crédito del cliente no permite facturar, la pantalla muestra el aviso y no deja agregar líneas (`sales/includes/ui/sales_order_ui.inc:82`). Constructora Volcán Alto está bloqueada.
6. **Sin stock negativo.** La entrega no procede si la bodega no tiene la cantidad (`sales/customer_delivery.php:205` y `:449`).
7. **Entrega parcial.** Un pedido puede despacharse en varias notas de entrega; lo pendiente queda en `qty_sent` frente a `quantity`.
8. **Ejercicio fiscal.** Entregas y facturas deben caer en un ejercicio abierto (`sales/sales_order_entry.php:390`).
9. **Asientos.** La entrega rebaja inventario y carga costo de ventas al costo promedio; la factura carga cuentas por cobrar contra ventas e IVA (`sales/includes/db/sales_delivery_db.inc:97-145`).
10. **Contado.** Una factura directa con plazo «Contado» genera su cobro automáticamente y queda pagada.

## 5. Trampas conocidas

Comportamientos reales del legado que conviene descubrir, decidir y escribir en la spec antes de migrar.

| Trampa | Dónde se ve | Qué pasa |
|---|---|---|
| El factor ignora si la lista base incluye IVA | Factura 001-001-000000001 | La lista Mayorista toma el precio Minorista (con IVA) × 0,9 y encima le suma IVA. La laptop sale a 879,75 + IVA en vez de 765,00 + IVA |
| El cliente exento paga el precio con IVA | Factura 001-001-000000004 | Con lista de IVA incluido y cliente exento, `tax_calc.inc:38-40` devuelve el precio tal cual: la fundación paga 218,39 por un monitor cuyo precio sin IVA es 189,90 |
| Redondeo de un centavo | Factura 001-001-000000003 | El IVA incluido se redondea por línea y el total no cuadra; FrontAccounting lo anota en `tmp/errors.log` como «error de redondeo -0.01» |
| Textos guardados con entidades HTML | `Consultora Pérez &amp; Asociados`, `Laptop 14&quot;` | Todo `$_POST` pasa por `htmlspecialchars` antes de llegar a la base (`includes/session.inc:332-345`) |
| Referencias «auto» | Notas de entrega de facturas directas | La entrega implícita no consume numeración y queda con referencia `auto` |
| La cotización marca cantidades despachadas | `0_sales_order_details`, `trans_type = 32` | Al convertirla en pedido, sus líneas quedan con `qty_sent` igual a la cantidad |

## 6. Olores del código

| Olor | Ejemplo |
|---|---|
| Estado en la sesión | El documento en edición vive en `$_SESSION['Items']` (`sales/sales_order_entry.php:272`) |
| SQL armado con concatenación | `sales/includes/db/sales_order_db.inc:24` construye el `INSERT` sumando cadenas con `db_escape()` |
| Claves en MD5 sin sal | `includes/current_user.inc:79` |
| Una pantalla, cuatro documentos | `sales_order_entry.php` cambia de comportamiento según `NewQuotation`, `NewOrder`, `NewDelivery` o `NewInvoice` |
| Variables globales | `$SysPrefs`, `$Refs`, `$path_to_root` y `TB_PREF` se usan desde cualquier función |
| El núcleo depende de módulos ajenos | `includes/types.inc:93-96` incluye manufactura, compras y dimensiones aunque no se usen |
| Latin-1 | La interfaz y la conexión trabajan en ISO-8859-1, como los paquetes de idioma oficiales |
| Solo HTTPS «a mano» | `SECURE_ONLY` en `includes/session.inc:14` bloquea el login por HTTP fuera de `localhost` |
| Lógica y HTML mezclados | Validaciones, consultas y `echo` de tablas en el mismo archivo |

## 7. Casos esperados (para pruebas de caracterización)

Valores reales que dejó el legado en `db/comercial-andina.sql`. La versión migrada debe reproducirlos o documentar por qué cambia.

| Factura | Cliente | Lista | Líneas | Base | IVA | Total |
|---|---|---|---|---:|---:|---:|
| 001-001-000000001 | TORNILLO | Mayorista | 2 LAP-14 a 879,75; 2 MON-24 a 196,55; 4 CAB-HDMI a 7,04 | 2.180,76 | 327,11 | 2.507,87 |
| 001-001-000000002 | LOSANDES | Mayorista, 5 % dto. | 20 TON-85A a 41,30; 60 PAP-A4 a 4,91; 15 TEC-USB a 15,01 | 1.278,46 | 191,77 | 1.470,23 |
| 001-001-000000003 | NAUPARI | Minorista (IVA incluido) | 2 LIB-CONT a 18,00 (0 %); 3 PAP-A4 a 5,46; 1 MOU-INAL a 14,94 | 63,23 | 4,08 | 67,32 |
| 001-001-000000004 | MANOS (exento) | Minorista (IVA incluido) | 1 MON-24 a 218,39; 2 SRV-INST a 28,75 | 275,89 | 0,00 | 275,89 |

En la factura 3 la base sale de 36,00 (tarifa 0 %) + 27,23 (gravado), y base más IVA da 67,31: es la trampa del centavo.

Documentos abiertos para practicar: la cotización COT-00002 de Consultora Pérez & Asociados, el pedido PED-00003 del Hotel Mirador (sin despachar) y el pedido PED-00002 de Los Andes, con 40 resmas pendientes de entrega.

## 8. Cómo verificar la migración

- **Mismo pedido, dos sistemas.** `herramientas/flujo_ventas.py` recorre el flujo en el legado con Playwright. Adaptado a la app nueva, sirve de prueba de punta a punta para comparar resultados.
- **Mismos datos.** Las pruebas de la versión nueva pueden partir de `db/comercial-andina.sql` o de los casos de la sección 7.
- **Mismo PDF.** El legado imprime cotización, pedido, nota de entrega y factura desde `reporting/rep107.php` a `rep111.php`.
