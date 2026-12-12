-- ---------------------------------------------------------------------------
-- Comercial Andina S.A. · datos maestros ficticios para el taller
-- Se aplica despues de app/sql/en_US-new.sql (esquema y catalogo de cuentas).
-- Todo es inventado: RUC, cedulas, nombres, direcciones y correos.
-- Los textos se guardan con entidades HTML (&amp;) porque asi los guarda
-- FrontAccounting al recibir un formulario: es parte del legado.
-- ---------------------------------------------------------------------------
SET NAMES utf8mb4;
SET sql_mode = '';

-- Empresa ------------------------------------------------------------------
UPDATE `0_sys_prefs` SET value = 'Comercial Andina S.A. (datos ficticios)' WHERE name = 'coy_name';
UPDATE `0_sys_prefs` SET value = '0999999999001' WHERE name = 'gst_no';
UPDATE `0_sys_prefs` SET value = '0999999999001' WHERE name = 'coy_no';
UPDATE `0_sys_prefs` SET value = 'Av. de los Ficticios 123 y Calle Inventada\nGuayaquil, Ecuador' WHERE name = 'postal_address';
UPDATE `0_sys_prefs` SET value = '04-000-0000' WHERE name = 'phone';
UPDATE `0_sys_prefs` SET value = 'ventas@comercial-andina.example' WHERE name = 'email';
UPDATE `0_sys_prefs` SET value = 'Guayaquil' WHERE name = 'domicile';
UPDATE `0_sys_prefs` SET value = 'USD' WHERE name = 'curr_default';
UPDATE `0_sys_prefs` SET value = '0' WHERE name IN ('use_dimension', 'use_manufacturing', 'use_fixed_assets');
UPDATE `0_sys_prefs` SET value = '2' WHERE name = 'f_year';
UPDATE `0_sys_prefs` SET value = '15' WHERE name = 'default_quote_valid_days';
UPDATE `0_sys_prefs` SET value = '1000' WHERE name = 'default_credit_limit';

-- Ejercicios fiscales: el bootstrap agrega el del anio en curso si falta ----
DELETE FROM `0_fiscal_year`;
INSERT INTO `0_fiscal_year` (id, `begin`, `end`, closed) VALUES
(1, '2025-01-01', '2025-12-31', 0),
(2, '2026-01-01', '2026-12-31', 0),
(3, '2027-01-01', '2027-12-31', 0);

-- Numeracion de documentos con sabor ecuatoriano ----------------------------
-- 32 cotizacion, 30 pedido, 13 nota de entrega, 10 factura, 12 cobro, 11 nota de credito
UPDATE `0_reflines` SET pattern = 'COT-{00001}'          WHERE trans_type = 32;
UPDATE `0_reflines` SET pattern = 'PED-{00001}'          WHERE trans_type = 30;
UPDATE `0_reflines` SET pattern = 'NE-{000001}'          WHERE trans_type = 13;
UPDATE `0_reflines` SET pattern = '001-001-{000000001}'  WHERE trans_type = 10;
UPDATE `0_reflines` SET pattern = 'COB-{00001}'          WHERE trans_type = 12;
UPDATE `0_reflines` SET pattern = 'NC-{00001}'           WHERE trans_type = 11;
UPDATE `0_reflines` SET pattern = 'AJ-{00001}'           WHERE trans_type = 17;

-- Monedas: el negocio trabaja en dolares -----------------------------------
UPDATE `0_currencies` SET currency = 'Dólares', country = 'Ecuador', hundreds_name = 'centavos' WHERE curr_abrev = 'USD';
UPDATE `0_currencies` SET inactive = 1 WHERE curr_abrev IN ('CAD', 'GBP');

-- Cuentas contables clave en espanol ---------------------------------------
UPDATE `0_chart_master` SET account_name = 'Banco (cuenta corriente)'   WHERE account_code = '1060';
UPDATE `0_chart_master` SET account_name = 'Caja chica'                 WHERE account_code = '1065';
UPDATE `0_chart_master` SET account_name = 'Cuentas por cobrar clientes' WHERE account_code = '1200';
UPDATE `0_chart_master` SET account_name = 'Inventario de mercaderia'   WHERE account_code = '1510';
UPDATE `0_chart_master` SET account_name = 'IVA en ventas por pagar'    WHERE account_code = '2150';
UPDATE `0_chart_master` SET account_name = 'Ventas'                     WHERE account_code = '4010';
UPDATE `0_chart_master` SET account_name = 'Descuento por pronto pago'  WHERE account_code = '4500';
UPDATE `0_chart_master` SET account_name = 'Descuentos en ventas'       WHERE account_code = '4510';
UPDATE `0_chart_master` SET account_name = 'Costo de ventas'            WHERE account_code = '5010';
UPDATE `0_chart_master` SET account_name = 'Ajustes de inventario'      WHERE account_code = '5040';

UPDATE `0_bank_accounts` SET bank_account_name = 'Cuenta corriente Banco Ficticio', bank_name = 'Banco Ficticio' WHERE account_code = '1060';
UPDATE `0_bank_accounts` SET bank_account_name = 'Caja chica', bank_name = 'Efectivo' WHERE account_code = '1065';

-- IVA ----------------------------------------------------------------------
DELETE FROM `0_tax_types`;
INSERT INTO `0_tax_types` (id, rate, sales_gl_code, purchasing_gl_code, name, inactive) VALUES
(1, 15, '2150', '2150', 'IVA 15%', 0);

DELETE FROM `0_tax_groups`;
INSERT INTO `0_tax_groups` (id, name, inactive) VALUES
(1, 'IVA 15%', 0),
(2, 'IVA 0% (exento)', 0);

DELETE FROM `0_tax_group_items`;
INSERT INTO `0_tax_group_items` (tax_group_id, tax_type_id, tax_shipping) VALUES (1, 1, 1);

DELETE FROM `0_item_tax_types`;
INSERT INTO `0_item_tax_types` (id, name, exempt, inactive) VALUES
(1, 'Gravado con IVA', 0, 0),
(2, 'Tarifa 0%', 1, 0);
DELETE FROM `0_item_tax_type_exemptions`;
INSERT INTO `0_item_tax_type_exemptions` (item_tax_type_id, tax_type_id) VALUES (2, 1);

-- Catalogos de venta -------------------------------------------------------
-- Minorista con IVA incluido en el precio; Mayorista sin IVA y factor 0,9 sobre la lista base.
DELETE FROM `0_sales_types`;
INSERT INTO `0_sales_types` (id, sales_type, tax_included, factor, inactive) VALUES
(1, 'Minorista', 1, 1, 0),
(2, 'Mayorista', 0, 0.9, 0);

DELETE FROM `0_payment_terms`;
INSERT INTO `0_payment_terms` (terms_indicator, terms, days_before_due, day_in_following_month, inactive) VALUES
(1, '15 días', 15, 0, 0),
(2, '30 días', 30, 0, 0),
(3, 'Día 10 del mes siguiente', 0, 10, 0),
(4, 'Contado', 0, 0, 0),
(5, 'Prepago', -1, 0, 0);

DELETE FROM `0_credit_status`;
INSERT INTO `0_credit_status` (id, reason_description, dissallow_invoices, inactive) VALUES
(1, 'Buen historial', 0, 0),
(3, 'Sin despachos hasta que pague', 1, 0),
(4, 'En liquidación', 1, 0);

DELETE FROM `0_shippers`;
INSERT INTO `0_shippers` (shipper_id, shipper_name, phone, phone2, contact, address, inactive) VALUES
(1, 'Retiro en bodega', '', '', '', '', 0),
(2, 'Transporte propio', '', '', '', '', 0),
(3, 'Courier externo', '', '', '', '', 0);

DELETE FROM `0_areas`;
INSERT INTO `0_areas` (area_code, description, inactive) VALUES
(1, 'Costa', 0),
(2, 'Sierra', 0),
(3, 'Austro', 0);

DELETE FROM `0_salesman`;
INSERT INTO `0_salesman` (salesman_code, salesman_name, salesman_phone, salesman_fax, salesman_email, provision, break_pt, provision2, inactive) VALUES
(1, 'Lucía Paredes', '099-000-0001', '', 'lparedes@comercial-andina.example', 3, 5000, 4, 0),
(2, 'Andrés Salinas', '099-000-0002', '', 'asalinas@comercial-andina.example', 3, 5000, 4, 0);

UPDATE `0_locations` SET location_name = 'Bodega Guayaquil', delivery_address = 'Km 10 vía a Daule (ficticio)\nGuayaquil', contact = 'Jefe de bodega' WHERE loc_code = 'DEF';

INSERT INTO `0_item_units` (abbr, name, decimals, inactive) VALUES
('und', 'Unidad', 0, 0),
('resma', 'Resma', 0, 0);
UPDATE `0_item_units` SET name = 'Hora' WHERE abbr = 'hr';

DELETE FROM `0_stock_category`;
INSERT INTO `0_stock_category` (category_id, description, dflt_tax_type, dflt_units, dflt_mb_flag, dflt_sales_act, dflt_cogs_act, dflt_inventory_act, dflt_adjustment_act, dflt_wip_act, dflt_dim1, dflt_dim2, inactive, dflt_no_sale, dflt_no_purchase) VALUES
(1, 'Equipos', 1, 'und', 'B', '4010', '5010', '1510', '5040', '1530', 0, 0, 0, 0, 0),
(2, 'Suministros', 1, 'und', 'B', '4010', '5010', '1510', '5040', '1530', 0, 0, 0, 0, 0),
(3, 'Libros', 2, 'und', 'B', '4010', '5010', '1510', '5040', '1530', 0, 0, 0, 0, 0),
(4, 'Servicios', 1, 'hr', 'D', '4010', '5010', '1510', '5040', '1530', 0, 0, 0, 0, 0);

-- Productos ----------------------------------------------------------------
-- material_cost es el costo promedio con el que FA calcula el costo de ventas.
INSERT INTO `0_stock_master` (stock_id, category_id, tax_type_id, description, long_description, units, mb_flag, sales_account, cogs_account, inventory_account, adjustment_account, wip_account, dimension_id, dimension2_id, purchase_cost, material_cost, labour_cost, overhead_cost, inactive, no_sale, no_purchase, editable, depreciation_method, depreciation_rate, depreciation_factor, depreciation_start, depreciation_date, fa_class_id) VALUES
('LAP-14',   1, 1, 'Laptop 14&quot; Core i5 16GB', '', 'und',   'B', '4010', '5010', '1510', '5040', '1530', 0, 0, 620,  620,  0, 0, 0, 0, 0, 0, 'S', 0, 1, '0000-00-00', '0000-00-00', ''),
('MON-24',   1, 1, 'Monitor 24&quot; IPS', '', 'und',           'B', '4010', '5010', '1510', '5040', '1530', 0, 0, 120,  120,  0, 0, 0, 0, 0, 0, 'S', 0, 1, '0000-00-00', '0000-00-00', ''),
('IMP-LAS',  1, 1, 'Impresora láser monocromática', '', 'und', 'B', '4010', '5010', '1510', '5040', '1530', 0, 0, 170, 170, 0, 0, 0, 0, 0, 0, 'S', 0, 1, '0000-00-00', '0000-00-00', ''),
('TEC-USB',  2, 1, 'Teclado USB en español', '', 'und',    'B', '4010', '5010', '1510', '5040', '1530', 0, 0, 7,    7,    0, 0, 0, 0, 0, 0, 'S', 0, 1, '0000-00-00', '0000-00-00', ''),
('MOU-INAL', 2, 1, 'Mouse inalámbrico', '', 'und',         'B', '4010', '5010', '1510', '5040', '1530', 0, 0, 5.5,  5.5,  0, 0, 0, 0, 0, 0, 'S', 0, 1, '0000-00-00', '0000-00-00', ''),
('TON-85A',  2, 1, 'Tóner compatible 85A', '', 'und',      'B', '4010', '5010', '1510', '5040', '1530', 0, 0, 18,   18,   0, 0, 0, 0, 0, 0, 'S', 0, 1, '0000-00-00', '0000-00-00', ''),
('PAP-A4',   2, 1, 'Papel bond A4 75 g', '', 'resma',      'B', '4010', '5010', '1510', '5040', '1530', 0, 0, 3.1,  3.1,  0, 0, 0, 0, 0, 0, 'S', 0, 1, '0000-00-00', '0000-00-00', ''),
('CAB-HDMI', 2, 1, 'Cable HDMI 2 m', '', 'und',            'B', '4010', '5010', '1510', '5040', '1530', 0, 0, 2.4,  2.4,  0, 0, 0, 0, 0, 0, 'S', 0, 1, '0000-00-00', '0000-00-00', ''),
('LIB-CONT', 3, 2, 'Libro: Contabilidad básica', '', 'und', 'B', '4010', '5010', '1510', '5040', '1530', 0, 0, 11,  11,   0, 0, 0, 0, 0, 0, 'S', 0, 1, '0000-00-00', '0000-00-00', ''),
('SRV-INST', 4, 1, 'Servicio de instalación', '', 'hr',    'D', '4010', '5010', '1510', '5040', '1530', 0, 0, 0,    0,    0, 0, 0, 0, 0, 0, 'S', 0, 1, '0000-00-00', '0000-00-00', '');

INSERT INTO `0_item_codes` (item_code, stock_id, description, category_id, quantity, is_foreign, inactive)
SELECT stock_id, stock_id, description, category_id, 1, 0, 0 FROM `0_stock_master`;

INSERT INTO `0_loc_stock` (loc_code, stock_id, reorder_level)
SELECT 'DEF', stock_id, 0 FROM `0_stock_master`;

-- Lista base: Minorista, precios con IVA incluido
INSERT INTO `0_prices` (stock_id, sales_type_id, curr_abrev, price) VALUES
('LAP-14',   1, 'USD', 977.50),
('MON-24',   1, 'USD', 218.39),
('IMP-LAS',  1, 'USD', 281.75),
('TEC-USB',  1, 'USD', 16.68),
('MOU-INAL', 1, 'USD', 14.94),
('TON-85A',  1, 'USD', 45.89),
('PAP-A4',   1, 'USD', 5.46),
('CAB-HDMI', 1, 'USD', 7.82),
('LIB-CONT', 1, 'USD', 18.00),
('SRV-INST', 1, 'USD', 28.75);

-- Clientes -----------------------------------------------------------------
INSERT INTO `0_debtors_master` (debtor_no, name, debtor_ref, address, tax_id, curr_code, sales_type, dimension_id, dimension2_id, credit_status, payment_terms, discount, pymt_discount, credit_limit, notes, inactive) VALUES
(1, 'Ferretería El Tornillo Feliz Cía. Ltda.', 'TORNILLO', 'Av. Siempre Viva 742\nGuayaquil', '0990000001001', 'USD', 2, 0, 0, 1, 2, 0, 0, 8000, '', 0),
(2, 'Distribuidora Los Andes S.A.', 'LOSANDES', 'Calle Ficticia N12-34\nQuito', '1790000002001', 'USD', 2, 0, 0, 1, 2, 0.05, 0.02, 15000, 'Descuento comercial del 5%', 0),
(3, 'Hotel Mirador del Pacífico', 'MIRADOR', 'Malecón s/n\nSalinas', '0990000003001', 'USD', 1, 0, 0, 1, 1, 0, 0, 3000, '', 0),
(4, 'Fundación Manos Unidas', 'MANOS', 'Calle Larga 10-20\nCuenca', '0190000004001', 'USD', 1, 0, 0, 1, 4, 0, 0, 2000, 'Exenta de IVA por convenio (ficticio)', 0),
(5, 'Consultora Pérez &amp; Asociados', 'PEREZ', 'Edificio Inventado, piso 4\nGuayaquil', '0990000005001', 'USD', 1, 0, 0, 1, 2, 0, 0, 5000, '', 0),
(6, 'Panadería La Espiga Dorada', 'ESPIGA', 'Av. del Pan 55\nManta', '1390000006001', 'USD', 1, 0, 0, 1, 4, 0, 0, 500, 'Cupo bajo a propósito', 0),
(7, 'Constructora Volcán Alto S.A.', 'VOLCAN', 'Av. Los Volcanes 900\nQuito', '1790000007001', 'USD', 2, 0, 0, 3, 2, 0, 0, 20000, 'Bloqueada por mora', 0),
(8, 'María José Ñaupari', 'NAUPARI', 'Ciudadela Ficticia, Mz. 3 V. 7\nGuayaquil', '0900000008', 'USD', 1, 0, 0, 1, 4, 0, 0, 1000, 'Persona natural (cédula ficticia)', 0);

INSERT INTO `0_cust_branch` (branch_code, debtor_no, br_name, branch_ref, br_address, area, salesman, default_location, tax_group_id, sales_account, sales_discount_account, receivables_account, payment_discount_account, default_ship_via, br_post_address, group_no, notes, bank_account, inactive)
SELECT debtor_no, debtor_no, name, debtor_ref, address,
       CASE debtor_no WHEN 2 THEN 2 WHEN 7 THEN 2 WHEN 4 THEN 3 ELSE 1 END,
       CASE WHEN debtor_no % 2 = 0 THEN 2 ELSE 1 END,
       'DEF',
       CASE debtor_no WHEN 4 THEN 2 ELSE 1 END,
       '', '4510', '1200', '4500',
       CASE debtor_no WHEN 1 THEN 2 WHEN 2 THEN 3 WHEN 7 THEN 3 ELSE 1 END,
       address, 0, '', NULL, 0
FROM `0_debtors_master`;

INSERT INTO `0_crm_persons` (id, ref, name, name2, address, phone, phone2, fax, email, lang, notes, inactive)
SELECT debtor_no, debtor_ref, name, '', address,
       CONCAT('04-', LPAD(debtor_no, 3, '0'), '-0000'), '', '', CONCAT(LOWER(debtor_ref), '@cliente.example'), '', '', 0
FROM `0_debtors_master`;

INSERT INTO `0_crm_contacts` (person_id, type, action, entity_id)
SELECT debtor_no, 'cust_branch', 'general', debtor_no FROM `0_debtors_master`;
INSERT INTO `0_crm_contacts` (person_id, type, action, entity_id)
SELECT debtor_no, 'customer', 'general', debtor_no FROM `0_debtors_master`;

-- Usuarios -----------------------------------------------------------------
-- Rol para los alumnos: el de 'AR Officer' mas cotizaciones (SA_SALESQUOTE = 3082),
-- que FrontAccounting 2.4 agrego despues sin actualizar los roles de ejemplo.
INSERT INTO `0_security_roles` (id, role, description, sections, areas, inactive)
SELECT 11, 'Ventas (taller)', 'Cotizaciones, pedidos, notas de entrega, facturas y cobros', sections, CONCAT(areas, ';3082'), 0
FROM `0_security_roles` WHERE id = 7;

-- La clave real la pone docker/bootstrap.php desde variables de entorno.
UPDATE `0_users` SET real_name = 'Administrador', email = 'admin@comercial-andina.example', language = 'es_CL',
       date_format = 1, date_sep = 0, page_size = 'A4', startup_tab = 'orders', last_visit_date = NULL
 WHERE user_id = 'admin';

INSERT INTO `0_users` (user_id, password, real_name, role_id, phone, email, language, date_format, date_sep, tho_sep, dec_sep, theme, page_size, prices_dec, qty_dec, rates_dec, percent_dec, show_gl, show_codes, show_hints, last_visit_date, query_size, graphic_links, pos, print_profile, rep_popup, sticky_doc_date, startup_tab, transaction_days, save_report_selections, use_date_picker, def_print_destination, def_print_orientation, inactive)
VALUES ('alumno', '', 'Alumno del taller', 11, '', 'alumno@comercial-andina.example', 'es_CL', 1, 0, 0, 0, 'default', 'A4', 2, 2, 4, 1, 1, 0, 0, NULL, 10, 1, 1, '', 1, 0, 'orders', 30, 0, 1, 0, 0, 1);
