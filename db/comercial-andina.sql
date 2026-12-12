-- Comercial Andina S.A. (datos ficticios) sobre FrontAccounting 2.4.20
-- Generado por herramientas/construir_base.sh. No editar a mano: editar la semilla y regenerar.
SET NAMES utf8mb4;
SET sql_mode = '';

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
DROP TABLE IF EXISTS `0_areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_areas` (
  `area_code` int NOT NULL AUTO_INCREMENT,
  `description` varchar(60) NOT NULL DEFAULT '',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`area_code`),
  UNIQUE KEY `description` (`description`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_areas` DISABLE KEYS */;
INSERT INTO `0_areas` VALUES (1,'Costa',0);
INSERT INTO `0_areas` VALUES (2,'Sierra',0);
INSERT INTO `0_areas` VALUES (3,'Austro',0);
/*!40000 ALTER TABLE `0_areas` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_attachments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_attachments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `description` varchar(60) NOT NULL DEFAULT '',
  `type_no` int NOT NULL DEFAULT '0',
  `trans_no` int NOT NULL DEFAULT '0',
  `unique_name` varchar(60) NOT NULL DEFAULT '',
  `tran_date` date NOT NULL DEFAULT '0000-00-00',
  `filename` varchar(60) NOT NULL DEFAULT '',
  `filesize` int NOT NULL DEFAULT '0',
  `filetype` varchar(60) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `type_no` (`type_no`,`trans_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_attachments` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_attachments` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_audit_trail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_audit_trail` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` smallint unsigned NOT NULL DEFAULT '0',
  `trans_no` int unsigned NOT NULL DEFAULT '0',
  `user` smallint unsigned NOT NULL DEFAULT '0',
  `stamp` timestamp NOT NULL,
  `description` varchar(60) DEFAULT NULL,
  `fiscal_year` int NOT NULL DEFAULT '0',
  `gl_date` date NOT NULL DEFAULT '0000-00-00',
  `gl_seq` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Seq` (`fiscal_year`,`gl_date`,`gl_seq`),
  KEY `Type_and_Number` (`type`,`trans_no`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_audit_trail` DISABLE KEYS */;
INSERT INTO `0_audit_trail` VALUES (1,17,1,1,'2026-12-06 21:28:30','',2,'2026-11-03',0);
INSERT INTO `0_audit_trail` VALUES (2,32,1,1,'2026-12-06 21:28:35','',2,'2026-11-05',0);
INSERT INTO `0_audit_trail` VALUES (3,30,1,1,'2026-12-06 21:28:37','',2,'2026-11-09',0);
INSERT INTO `0_audit_trail` VALUES (4,13,1,1,'2026-12-06 21:28:38','',2,'2026-11-10',0);
INSERT INTO `0_audit_trail` VALUES (5,10,1,1,'2026-12-06 21:28:40','',2,'2026-11-10',0);
INSERT INTO `0_audit_trail` VALUES (6,30,2,1,'2026-12-06 21:28:45','',2,'2026-11-12',0);
INSERT INTO `0_audit_trail` VALUES (7,13,2,1,'2026-12-06 21:28:47','',2,'2026-11-13',0);
INSERT INTO `0_audit_trail` VALUES (8,10,2,1,'2026-12-06 21:28:49','',2,'2026-11-13',0);
INSERT INTO `0_audit_trail` VALUES (9,30,3,1,'2026-12-06 21:28:54','',2,'2026-11-18',0);
INSERT INTO `0_audit_trail` VALUES (10,13,3,1,'2026-12-06 21:28:54','',2,'2026-11-18',0);
INSERT INTO `0_audit_trail` VALUES (11,10,3,1,'2026-12-06 21:28:54','',2,'2026-11-18',0);
INSERT INTO `0_audit_trail` VALUES (12,12,1,1,'2026-12-06 21:28:54','',2,'2026-11-18',0);
INSERT INTO `0_audit_trail` VALUES (13,30,4,1,'2026-12-06 21:28:58','',2,'2026-11-20',0);
INSERT INTO `0_audit_trail` VALUES (14,13,4,1,'2026-12-06 21:28:58','',2,'2026-11-20',0);
INSERT INTO `0_audit_trail` VALUES (15,10,4,1,'2026-12-06 21:28:58','',2,'2026-11-20',0);
INSERT INTO `0_audit_trail` VALUES (16,12,2,1,'2026-12-06 21:28:58','',2,'2026-11-20',0);
INSERT INTO `0_audit_trail` VALUES (17,32,2,1,'2026-12-06 21:29:03','',2,'2026-11-25',0);
INSERT INTO `0_audit_trail` VALUES (18,30,5,1,'2026-12-06 21:29:08','',2,'2026-11-27',0);
INSERT INTO `0_audit_trail` VALUES (19,12,3,1,'2026-12-06 21:29:10','',2,'2026-11-30',0);
/*!40000 ALTER TABLE `0_audit_trail` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_bank_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_bank_accounts` (
  `account_code` varchar(15) NOT NULL DEFAULT '',
  `account_type` smallint NOT NULL DEFAULT '0',
  `bank_account_name` varchar(60) NOT NULL DEFAULT '',
  `bank_account_number` varchar(100) NOT NULL DEFAULT '',
  `bank_name` varchar(60) NOT NULL DEFAULT '',
  `bank_address` tinytext,
  `bank_curr_code` char(3) NOT NULL DEFAULT '',
  `dflt_curr_act` tinyint(1) NOT NULL DEFAULT '0',
  `id` smallint NOT NULL AUTO_INCREMENT,
  `bank_charge_act` varchar(15) NOT NULL DEFAULT '',
  `last_reconciled_date` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `ending_reconcile_balance` double NOT NULL DEFAULT '0',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `bank_account_name` (`bank_account_name`),
  KEY `bank_account_number` (`bank_account_number`),
  KEY `account_code` (`account_code`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_bank_accounts` DISABLE KEYS */;
INSERT INTO `0_bank_accounts` VALUES ('1060',0,'Cuenta corriente Banco Ficticio','N/A','Banco Ficticio',NULL,'USD',1,1,'5690','0000-00-00 00:00:00',0,0);
INSERT INTO `0_bank_accounts` VALUES ('1065',3,'Caja chica','N/A','Efectivo',NULL,'USD',0,2,'5690','0000-00-00 00:00:00',0,0);
/*!40000 ALTER TABLE `0_bank_accounts` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_bank_trans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_bank_trans` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` smallint DEFAULT NULL,
  `trans_no` int DEFAULT NULL,
  `bank_act` varchar(15) NOT NULL DEFAULT '',
  `ref` varchar(40) DEFAULT NULL,
  `trans_date` date NOT NULL DEFAULT '0000-00-00',
  `amount` double DEFAULT NULL,
  `dimension_id` int NOT NULL DEFAULT '0',
  `dimension2_id` int NOT NULL DEFAULT '0',
  `person_type_id` int NOT NULL DEFAULT '0',
  `person_id` tinyblob,
  `reconciled` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bank_act` (`bank_act`,`ref`),
  KEY `type` (`type`,`trans_no`),
  KEY `bank_act_2` (`bank_act`,`reconciled`),
  KEY `bank_act_3` (`bank_act`,`trans_date`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_bank_trans` DISABLE KEYS */;
INSERT INTO `0_bank_trans` VALUES (1,12,1,'2','COB-00001','2026-11-18',67.32,0,0,2,_binary '8',NULL);
INSERT INTO `0_bank_trans` VALUES (2,12,2,'2','COB-00002','2026-11-20',275.89,0,0,2,_binary '4',NULL);
INSERT INTO `0_bank_trans` VALUES (3,12,3,'1','COB-00003','2026-11-30',500,0,0,2,_binary '1',NULL);
/*!40000 ALTER TABLE `0_bank_trans` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_bom`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_bom` (
  `id` int NOT NULL AUTO_INCREMENT,
  `parent` char(20) NOT NULL DEFAULT '',
  `component` char(20) NOT NULL DEFAULT '',
  `workcentre_added` int NOT NULL DEFAULT '0',
  `loc_code` char(5) NOT NULL DEFAULT '',
  `quantity` double NOT NULL DEFAULT '1',
  PRIMARY KEY (`parent`,`component`,`workcentre_added`,`loc_code`),
  KEY `component` (`component`),
  KEY `id` (`id`),
  KEY `loc_code` (`loc_code`),
  KEY `parent` (`parent`,`loc_code`),
  KEY `workcentre_added` (`workcentre_added`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_bom` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_bom` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_budget_trans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_budget_trans` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tran_date` date NOT NULL DEFAULT '0000-00-00',
  `account` varchar(15) NOT NULL DEFAULT '',
  `memo_` tinytext NOT NULL,
  `amount` double NOT NULL DEFAULT '0',
  `dimension_id` int DEFAULT '0',
  `dimension2_id` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `Account` (`account`,`tran_date`,`dimension_id`,`dimension2_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_budget_trans` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_budget_trans` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_chart_class`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_chart_class` (
  `cid` varchar(3) NOT NULL,
  `class_name` varchar(60) NOT NULL DEFAULT '',
  `ctype` tinyint(1) NOT NULL DEFAULT '0',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`cid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_chart_class` DISABLE KEYS */;
INSERT INTO `0_chart_class` VALUES ('1','Assets',1,0);
INSERT INTO `0_chart_class` VALUES ('2','Liabilities',2,0);
INSERT INTO `0_chart_class` VALUES ('3','Income',4,0);
INSERT INTO `0_chart_class` VALUES ('4','Costs',6,0);
/*!40000 ALTER TABLE `0_chart_class` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_chart_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_chart_master` (
  `account_code` varchar(15) NOT NULL DEFAULT '',
  `account_code2` varchar(15) NOT NULL DEFAULT '',
  `account_name` varchar(60) NOT NULL DEFAULT '',
  `account_type` varchar(10) NOT NULL DEFAULT '0',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`account_code`),
  KEY `account_name` (`account_name`),
  KEY `accounts_by_type` (`account_type`,`account_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_chart_master` DISABLE KEYS */;
INSERT INTO `0_chart_master` VALUES ('1060','','Banco (cuenta corriente)','1',0);
INSERT INTO `0_chart_master` VALUES ('1065','','Caja chica','1',0);
INSERT INTO `0_chart_master` VALUES ('1200','','Cuentas por cobrar clientes','1',0);
INSERT INTO `0_chart_master` VALUES ('1205','','Allowance for doubtful accounts','1',0);
INSERT INTO `0_chart_master` VALUES ('1510','','Inventario de mercaderia','2',0);
INSERT INTO `0_chart_master` VALUES ('1520','','Stocks of Raw Materials','2',0);
INSERT INTO `0_chart_master` VALUES ('1530','','Stocks of Work In Progress','2',0);
INSERT INTO `0_chart_master` VALUES ('1540','','Stocks of Finished Goods','2',0);
INSERT INTO `0_chart_master` VALUES ('1550','','Goods Received Clearing account','2',0);
INSERT INTO `0_chart_master` VALUES ('1820','','Office Furniture &amp; Equipment','3',0);
INSERT INTO `0_chart_master` VALUES ('1825','','Accum. Amort. -Furn. &amp; Equip.','3',0);
INSERT INTO `0_chart_master` VALUES ('1840','','Vehicle','3',0);
INSERT INTO `0_chart_master` VALUES ('1845','','Accum. Amort. -Vehicle','3',0);
INSERT INTO `0_chart_master` VALUES ('2100','','Accounts Payable','4',0);
INSERT INTO `0_chart_master` VALUES ('2105','','Deferred Income','4',0);
INSERT INTO `0_chart_master` VALUES ('2110','','Accrued Income Tax - Federal','4',0);
INSERT INTO `0_chart_master` VALUES ('2120','','Accrued Income Tax - State','4',0);
INSERT INTO `0_chart_master` VALUES ('2130','','Accrued Franchise Tax','4',0);
INSERT INTO `0_chart_master` VALUES ('2140','','Accrued Real &amp; Personal Prop Tax','4',0);
INSERT INTO `0_chart_master` VALUES ('2150','','IVA en ventas por pagar','4',0);
INSERT INTO `0_chart_master` VALUES ('2160','','Accrued Use Tax Payable','4',0);
INSERT INTO `0_chart_master` VALUES ('2210','','Accrued Wages','4',0);
INSERT INTO `0_chart_master` VALUES ('2220','','Accrued Comp Time','4',0);
INSERT INTO `0_chart_master` VALUES ('2230','','Accrued Holiday Pay','4',0);
INSERT INTO `0_chart_master` VALUES ('2240','','Accrued Vacation Pay','4',0);
INSERT INTO `0_chart_master` VALUES ('2310','','Accr. Benefits - 401K','4',0);
INSERT INTO `0_chart_master` VALUES ('2320','','Accr. Benefits - Stock Purchase','4',0);
INSERT INTO `0_chart_master` VALUES ('2330','','Accr. Benefits - Med, Den','4',0);
INSERT INTO `0_chart_master` VALUES ('2340','','Accr. Benefits - Payroll Taxes','4',0);
INSERT INTO `0_chart_master` VALUES ('2350','','Accr. Benefits - Credit Union','4',0);
INSERT INTO `0_chart_master` VALUES ('2360','','Accr. Benefits - Savings Bond','4',0);
INSERT INTO `0_chart_master` VALUES ('2370','','Accr. Benefits - Garnish','4',0);
INSERT INTO `0_chart_master` VALUES ('2380','','Accr. Benefits - Charity Cont.','4',0);
INSERT INTO `0_chart_master` VALUES ('2620','','Bank Loans','5',0);
INSERT INTO `0_chart_master` VALUES ('2680','','Loans from Shareholders','5',0);
INSERT INTO `0_chart_master` VALUES ('3350','','Common Shares','6',0);
INSERT INTO `0_chart_master` VALUES ('3590','','Retained Earnings - prior years','7',0);
INSERT INTO `0_chart_master` VALUES ('4010','','Ventas','8',0);
INSERT INTO `0_chart_master` VALUES ('4430','','Shipping &amp; Handling','9',0);
INSERT INTO `0_chart_master` VALUES ('4440','','Interest','9',0);
INSERT INTO `0_chart_master` VALUES ('4450','','Foreign Exchange Gain','9',0);
INSERT INTO `0_chart_master` VALUES ('4500','','Descuento por pronto pago','9',0);
INSERT INTO `0_chart_master` VALUES ('4510','','Descuentos en ventas','9',0);
INSERT INTO `0_chart_master` VALUES ('5010','','Costo de ventas','10',0);
INSERT INTO `0_chart_master` VALUES ('5020','','Material Usage Varaiance','10',0);
INSERT INTO `0_chart_master` VALUES ('5030','','Consumable Materials','10',0);
INSERT INTO `0_chart_master` VALUES ('5040','','Ajustes de inventario','10',0);
INSERT INTO `0_chart_master` VALUES ('5050','','Purchases of materials','10',0);
INSERT INTO `0_chart_master` VALUES ('5060','','Discounts Received','10',0);
INSERT INTO `0_chart_master` VALUES ('5100','','Freight','10',0);
INSERT INTO `0_chart_master` VALUES ('5410','','Wages &amp; Salaries','11',0);
INSERT INTO `0_chart_master` VALUES ('5420','','Wages - Overtime','11',0);
INSERT INTO `0_chart_master` VALUES ('5430','','Benefits - Comp Time','11',0);
INSERT INTO `0_chart_master` VALUES ('5440','','Benefits - Payroll Taxes','11',0);
INSERT INTO `0_chart_master` VALUES ('5450','','Benefits - Workers Comp','11',0);
INSERT INTO `0_chart_master` VALUES ('5460','','Benefits - Pension','11',0);
INSERT INTO `0_chart_master` VALUES ('5470','','Benefits - General Benefits','11',0);
INSERT INTO `0_chart_master` VALUES ('5510','','Inc Tax Exp - Federal','11',0);
INSERT INTO `0_chart_master` VALUES ('5520','','Inc Tax Exp - State','11',0);
INSERT INTO `0_chart_master` VALUES ('5530','','Taxes - Real Estate','11',0);
INSERT INTO `0_chart_master` VALUES ('5540','','Taxes - Personal Property','11',0);
INSERT INTO `0_chart_master` VALUES ('5550','','Taxes - Franchise','11',0);
INSERT INTO `0_chart_master` VALUES ('5560','','Taxes - Foreign Withholding','11',0);
INSERT INTO `0_chart_master` VALUES ('5610','','Accounting &amp; Legal','12',0);
INSERT INTO `0_chart_master` VALUES ('5615','','Advertising &amp; Promotions','12',0);
INSERT INTO `0_chart_master` VALUES ('5620','','Bad Debts','12',0);
INSERT INTO `0_chart_master` VALUES ('5660','','Amortization Expense','12',0);
INSERT INTO `0_chart_master` VALUES ('5685','','Insurance','12',0);
INSERT INTO `0_chart_master` VALUES ('5690','','Interest &amp; Bank Charges','12',0);
INSERT INTO `0_chart_master` VALUES ('5700','','Office Supplies','12',0);
INSERT INTO `0_chart_master` VALUES ('5760','','Rent','12',0);
INSERT INTO `0_chart_master` VALUES ('5765','','Repair &amp; Maintenance','12',0);
INSERT INTO `0_chart_master` VALUES ('5780','','Telephone','12',0);
INSERT INTO `0_chart_master` VALUES ('5785','','Travel &amp; Entertainment','12',0);
INSERT INTO `0_chart_master` VALUES ('5790','','Utilities','12',0);
INSERT INTO `0_chart_master` VALUES ('5795','','Registrations','12',0);
INSERT INTO `0_chart_master` VALUES ('5800','','Licenses','12',0);
INSERT INTO `0_chart_master` VALUES ('5810','','Foreign Exchange Loss','12',0);
INSERT INTO `0_chart_master` VALUES ('9990','','Year Profit/Loss','12',0);
/*!40000 ALTER TABLE `0_chart_master` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_chart_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_chart_types` (
  `id` varchar(10) NOT NULL,
  `name` varchar(60) NOT NULL DEFAULT '',
  `class_id` varchar(3) NOT NULL DEFAULT '',
  `parent` varchar(10) NOT NULL DEFAULT '-1',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `name` (`name`),
  KEY `class_id` (`class_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_chart_types` DISABLE KEYS */;
INSERT INTO `0_chart_types` VALUES ('1','Current Assets','1','',0);
INSERT INTO `0_chart_types` VALUES ('10','Cost of Goods Sold','4','',0);
INSERT INTO `0_chart_types` VALUES ('11','Payroll Expenses','4','',0);
INSERT INTO `0_chart_types` VALUES ('12','General &amp; Administrative expenses','4','',0);
INSERT INTO `0_chart_types` VALUES ('2','Inventory Assets','1','',0);
INSERT INTO `0_chart_types` VALUES ('3','Capital Assets','1','',0);
INSERT INTO `0_chart_types` VALUES ('4','Current Liabilities','2','',0);
INSERT INTO `0_chart_types` VALUES ('5','Long Term Liabilities','2','',0);
INSERT INTO `0_chart_types` VALUES ('6','Share Capital','2','',0);
INSERT INTO `0_chart_types` VALUES ('7','Retained Earnings','2','',0);
INSERT INTO `0_chart_types` VALUES ('8','Sales Revenue','3','',0);
INSERT INTO `0_chart_types` VALUES ('9','Other Revenue','3','',0);
/*!40000 ALTER TABLE `0_chart_types` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_comments` (
  `type` int NOT NULL DEFAULT '0',
  `id` int NOT NULL DEFAULT '0',
  `date_` date DEFAULT '0000-00-00',
  `memo_` tinytext,
  KEY `type_and_id` (`type`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_comments` DISABLE KEYS */;
INSERT INTO `0_comments` VALUES (17,1,'2026-11-03','Inventario inicial (datos ficticios)');
INSERT INTO `0_comments` VALUES (13,1,'2026-11-10','Cotizaciones de Ventas # 1');
INSERT INTO `0_comments` VALUES (10,1,'2026-11-10','Cotizaciones de Ventas # 1');
INSERT INTO `0_comments` VALUES (13,2,'2026-11-13','Reposición mensual');
INSERT INTO `0_comments` VALUES (10,2,'2026-11-13','Reposición mensual');
INSERT INTO `0_comments` VALUES (12,1,'2026-11-18','Default #3');
INSERT INTO `0_comments` VALUES (13,4,'2026-11-20','Instalación en sede Cuenca');
INSERT INTO `0_comments` VALUES (10,4,'2026-11-20','Instalación en sede Cuenca');
INSERT INTO `0_comments` VALUES (12,2,'2026-11-20','Default #4');
/*!40000 ALTER TABLE `0_comments` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_credit_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_credit_status` (
  `id` int NOT NULL AUTO_INCREMENT,
  `reason_description` char(100) NOT NULL DEFAULT '',
  `dissallow_invoices` tinyint(1) NOT NULL DEFAULT '0',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `reason_description` (`reason_description`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_credit_status` DISABLE KEYS */;
INSERT INTO `0_credit_status` VALUES (1,'Buen historial',0,0);
INSERT INTO `0_credit_status` VALUES (3,'Sin despachos hasta que pague',1,0);
INSERT INTO `0_credit_status` VALUES (4,'En liquidación',1,0);
/*!40000 ALTER TABLE `0_credit_status` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_crm_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_crm_categories` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'pure technical key',
  `type` varchar(20) NOT NULL COMMENT 'contact type e.g. customer',
  `action` varchar(20) NOT NULL COMMENT 'detailed usage e.g. department',
  `name` varchar(30) NOT NULL COMMENT 'for category selector',
  `description` tinytext NOT NULL COMMENT 'usage description',
  `system` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'nonzero for core system usage',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `type` (`type`,`action`),
  UNIQUE KEY `type_2` (`type`,`name`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_crm_categories` DISABLE KEYS */;
INSERT INTO `0_crm_categories` VALUES (1,'cust_branch','general','General','General contact data for customer branch (overrides company setting)',1,0);
INSERT INTO `0_crm_categories` VALUES (2,'cust_branch','invoice','Invoices','Invoice posting (overrides company setting)',1,0);
INSERT INTO `0_crm_categories` VALUES (3,'cust_branch','order','Orders','Order confirmation (overrides company setting)',1,0);
INSERT INTO `0_crm_categories` VALUES (4,'cust_branch','delivery','Deliveries','Delivery coordination (overrides company setting)',1,0);
INSERT INTO `0_crm_categories` VALUES (5,'customer','general','General','General contact data for customer',1,0);
INSERT INTO `0_crm_categories` VALUES (6,'customer','order','Orders','Order confirmation',1,0);
INSERT INTO `0_crm_categories` VALUES (7,'customer','delivery','Deliveries','Delivery coordination',1,0);
INSERT INTO `0_crm_categories` VALUES (8,'customer','invoice','Invoices','Invoice posting',1,0);
INSERT INTO `0_crm_categories` VALUES (9,'supplier','general','General','General contact data for supplier',1,0);
INSERT INTO `0_crm_categories` VALUES (10,'supplier','order','Orders','Order confirmation',1,0);
INSERT INTO `0_crm_categories` VALUES (11,'supplier','delivery','Deliveries','Delivery coordination',1,0);
INSERT INTO `0_crm_categories` VALUES (12,'supplier','invoice','Invoices','Invoice posting',1,0);
/*!40000 ALTER TABLE `0_crm_categories` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_crm_contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_crm_contacts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `person_id` int NOT NULL DEFAULT '0' COMMENT 'foreign key to crm_persons',
  `type` varchar(20) NOT NULL COMMENT 'foreign key to crm_categories',
  `action` varchar(20) NOT NULL COMMENT 'foreign key to crm_categories',
  `entity_id` varchar(11) DEFAULT NULL COMMENT 'entity id in related class table',
  PRIMARY KEY (`id`),
  KEY `type` (`type`,`action`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_crm_contacts` DISABLE KEYS */;
INSERT INTO `0_crm_contacts` VALUES (1,6,'cust_branch','general','6');
INSERT INTO `0_crm_contacts` VALUES (2,2,'cust_branch','general','2');
INSERT INTO `0_crm_contacts` VALUES (3,4,'cust_branch','general','4');
INSERT INTO `0_crm_contacts` VALUES (4,3,'cust_branch','general','3');
INSERT INTO `0_crm_contacts` VALUES (5,8,'cust_branch','general','8');
INSERT INTO `0_crm_contacts` VALUES (6,5,'cust_branch','general','5');
INSERT INTO `0_crm_contacts` VALUES (7,1,'cust_branch','general','1');
INSERT INTO `0_crm_contacts` VALUES (8,7,'cust_branch','general','7');
INSERT INTO `0_crm_contacts` VALUES (16,6,'customer','general','6');
INSERT INTO `0_crm_contacts` VALUES (17,2,'customer','general','2');
INSERT INTO `0_crm_contacts` VALUES (18,4,'customer','general','4');
INSERT INTO `0_crm_contacts` VALUES (19,3,'customer','general','3');
INSERT INTO `0_crm_contacts` VALUES (20,8,'customer','general','8');
INSERT INTO `0_crm_contacts` VALUES (21,5,'customer','general','5');
INSERT INTO `0_crm_contacts` VALUES (22,1,'customer','general','1');
INSERT INTO `0_crm_contacts` VALUES (23,7,'customer','general','7');
/*!40000 ALTER TABLE `0_crm_contacts` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_crm_persons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_crm_persons` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ref` varchar(30) NOT NULL,
  `name` varchar(60) NOT NULL,
  `name2` varchar(60) DEFAULT NULL,
  `address` tinytext,
  `phone` varchar(30) DEFAULT NULL,
  `phone2` varchar(30) DEFAULT NULL,
  `fax` varchar(30) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `lang` char(5) DEFAULT NULL,
  `notes` tinytext NOT NULL,
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `ref` (`ref`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_crm_persons` DISABLE KEYS */;
INSERT INTO `0_crm_persons` VALUES (1,'TORNILLO','Ferretería El Tornillo Feliz Cía. Ltda.','','Av. Siempre Viva 742\nGuayaquil','04-001-0000','','','tornillo@cliente.example','','',0);
INSERT INTO `0_crm_persons` VALUES (2,'LOSANDES','Distribuidora Los Andes S.A.','','Calle Ficticia N12-34\nQuito','04-002-0000','','','losandes@cliente.example','','',0);
INSERT INTO `0_crm_persons` VALUES (3,'MIRADOR','Hotel Mirador del Pacífico','','Malecón s/n\nSalinas','04-003-0000','','','mirador@cliente.example','','',0);
INSERT INTO `0_crm_persons` VALUES (4,'MANOS','Fundación Manos Unidas','','Calle Larga 10-20\nCuenca','04-004-0000','','','manos@cliente.example','','',0);
INSERT INTO `0_crm_persons` VALUES (5,'PEREZ','Consultora Pérez &amp; Asociados','','Edificio Inventado, piso 4\nGuayaquil','04-005-0000','','','perez@cliente.example','','',0);
INSERT INTO `0_crm_persons` VALUES (6,'ESPIGA','Panadería La Espiga Dorada','','Av. del Pan 55\nManta','04-006-0000','','','espiga@cliente.example','','',0);
INSERT INTO `0_crm_persons` VALUES (7,'VOLCAN','Constructora Volcán Alto S.A.','','Av. Los Volcanes 900\nQuito','04-007-0000','','','volcan@cliente.example','','',0);
INSERT INTO `0_crm_persons` VALUES (8,'NAUPARI','María José Ñaupari','','Ciudadela Ficticia, Mz. 3 V. 7\nGuayaquil','04-008-0000','','','naupari@cliente.example','','',0);
/*!40000 ALTER TABLE `0_crm_persons` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_currencies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_currencies` (
  `currency` varchar(60) NOT NULL DEFAULT '',
  `curr_abrev` char(3) NOT NULL DEFAULT '',
  `curr_symbol` varchar(10) NOT NULL DEFAULT '',
  `country` varchar(100) NOT NULL DEFAULT '',
  `hundreds_name` varchar(15) NOT NULL DEFAULT '',
  `auto_update` tinyint(1) NOT NULL DEFAULT '1',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`curr_abrev`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_currencies` DISABLE KEYS */;
INSERT INTO `0_currencies` VALUES ('CA Dollars','CAD','$','Canada','Cents',1,1);
INSERT INTO `0_currencies` VALUES ('Euro','EUR','â‚¬','Europe','Cents',1,0);
INSERT INTO `0_currencies` VALUES ('Pounds','GBP','Â£','England','Pence',1,1);
INSERT INTO `0_currencies` VALUES ('Dólares','USD','$','Ecuador','centavos',1,0);
/*!40000 ALTER TABLE `0_currencies` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_cust_allocations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_cust_allocations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `person_id` int DEFAULT NULL,
  `amt` double unsigned DEFAULT NULL,
  `date_alloc` date NOT NULL DEFAULT '0000-00-00',
  `trans_no_from` int DEFAULT NULL,
  `trans_type_from` int DEFAULT NULL,
  `trans_no_to` int DEFAULT NULL,
  `trans_type_to` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `trans_type_from` (`person_id`,`trans_type_from`,`trans_no_from`,`trans_type_to`,`trans_no_to`),
  KEY `From` (`trans_type_from`,`trans_no_from`),
  KEY `To` (`trans_type_to`,`trans_no_to`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_cust_allocations` DISABLE KEYS */;
INSERT INTO `0_cust_allocations` VALUES (1,8,67.32,'2026-11-18',1,12,3,10);
INSERT INTO `0_cust_allocations` VALUES (2,4,275.89,'2026-11-20',2,12,4,10);
/*!40000 ALTER TABLE `0_cust_allocations` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_cust_branch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_cust_branch` (
  `branch_code` int NOT NULL AUTO_INCREMENT,
  `debtor_no` int NOT NULL DEFAULT '0',
  `br_name` varchar(60) NOT NULL DEFAULT '',
  `branch_ref` varchar(30) NOT NULL DEFAULT '',
  `br_address` tinytext NOT NULL,
  `area` int DEFAULT NULL,
  `salesman` int NOT NULL DEFAULT '0',
  `default_location` varchar(5) NOT NULL DEFAULT '',
  `tax_group_id` int DEFAULT NULL,
  `sales_account` varchar(15) NOT NULL DEFAULT '',
  `sales_discount_account` varchar(15) NOT NULL DEFAULT '',
  `receivables_account` varchar(15) NOT NULL DEFAULT '',
  `payment_discount_account` varchar(15) NOT NULL DEFAULT '',
  `default_ship_via` int NOT NULL DEFAULT '1',
  `br_post_address` tinytext NOT NULL,
  `group_no` int NOT NULL DEFAULT '0',
  `notes` tinytext NOT NULL,
  `bank_account` varchar(60) DEFAULT NULL,
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`branch_code`,`debtor_no`),
  KEY `branch_ref` (`branch_ref`),
  KEY `group_no` (`group_no`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_cust_branch` DISABLE KEYS */;
INSERT INTO `0_cust_branch` VALUES (1,1,'Ferretería El Tornillo Feliz Cía. Ltda.','TORNILLO','Av. Siempre Viva 742\nGuayaquil',1,1,'DEF',1,'','4510','1200','4500',2,'Av. Siempre Viva 742\nGuayaquil',0,'',NULL,0);
INSERT INTO `0_cust_branch` VALUES (2,2,'Distribuidora Los Andes S.A.','LOSANDES','Calle Ficticia N12-34\nQuito',2,2,'DEF',1,'','4510','1200','4500',3,'Calle Ficticia N12-34\nQuito',0,'',NULL,0);
INSERT INTO `0_cust_branch` VALUES (3,3,'Hotel Mirador del Pacífico','MIRADOR','Malecón s/n\nSalinas',1,1,'DEF',1,'','4510','1200','4500',1,'Malecón s/n\nSalinas',0,'',NULL,0);
INSERT INTO `0_cust_branch` VALUES (4,4,'Fundación Manos Unidas','MANOS','Calle Larga 10-20\nCuenca',3,2,'DEF',2,'','4510','1200','4500',1,'Calle Larga 10-20\nCuenca',0,'',NULL,0);
INSERT INTO `0_cust_branch` VALUES (5,5,'Consultora Pérez &amp; Asociados','PEREZ','Edificio Inventado, piso 4\nGuayaquil',1,1,'DEF',1,'','4510','1200','4500',1,'Edificio Inventado, piso 4\nGuayaquil',0,'',NULL,0);
INSERT INTO `0_cust_branch` VALUES (6,6,'Panadería La Espiga Dorada','ESPIGA','Av. del Pan 55\nManta',1,2,'DEF',1,'','4510','1200','4500',1,'Av. del Pan 55\nManta',0,'',NULL,0);
INSERT INTO `0_cust_branch` VALUES (7,7,'Constructora Volcán Alto S.A.','VOLCAN','Av. Los Volcanes 900\nQuito',2,1,'DEF',1,'','4510','1200','4500',3,'Av. Los Volcanes 900\nQuito',0,'',NULL,0);
INSERT INTO `0_cust_branch` VALUES (8,8,'María José Ñaupari','NAUPARI','Ciudadela Ficticia, Mz. 3 V. 7\nGuayaquil',1,2,'DEF',1,'','4510','1200','4500',1,'Ciudadela Ficticia, Mz. 3 V. 7\nGuayaquil',0,'',NULL,0);
/*!40000 ALTER TABLE `0_cust_branch` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_debtor_trans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_debtor_trans` (
  `trans_no` int unsigned NOT NULL DEFAULT '0',
  `type` smallint unsigned NOT NULL DEFAULT '0',
  `version` tinyint unsigned NOT NULL DEFAULT '0',
  `debtor_no` int unsigned NOT NULL,
  `branch_code` int NOT NULL DEFAULT '-1',
  `tran_date` date NOT NULL DEFAULT '0000-00-00',
  `due_date` date NOT NULL DEFAULT '0000-00-00',
  `reference` varchar(60) NOT NULL DEFAULT '',
  `tpe` int NOT NULL DEFAULT '0',
  `order_` int NOT NULL DEFAULT '0',
  `ov_amount` double NOT NULL DEFAULT '0',
  `ov_gst` double NOT NULL DEFAULT '0',
  `ov_freight` double NOT NULL DEFAULT '0',
  `ov_freight_tax` double NOT NULL DEFAULT '0',
  `ov_discount` double NOT NULL DEFAULT '0',
  `alloc` double NOT NULL DEFAULT '0',
  `prep_amount` double NOT NULL DEFAULT '0',
  `rate` double NOT NULL DEFAULT '1',
  `ship_via` int DEFAULT NULL,
  `dimension_id` int NOT NULL DEFAULT '0',
  `dimension2_id` int NOT NULL DEFAULT '0',
  `payment_terms` int DEFAULT NULL,
  `tax_included` tinyint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`type`,`trans_no`,`debtor_no`),
  KEY `debtor_no` (`debtor_no`,`branch_code`),
  KEY `tran_date` (`tran_date`),
  KEY `order_` (`order_`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_debtor_trans` DISABLE KEYS */;
INSERT INTO `0_debtor_trans` VALUES (1,10,0,1,1,'2026-11-10','2026-12-10','001-001-000000001',2,1,2180.76,327.11,0,0,0,0,0,1,2,0,0,2,0);
INSERT INTO `0_debtor_trans` VALUES (2,10,0,2,2,'2026-11-13','2026-12-13','001-001-000000002',2,2,1278.46,191.77,0,0,0,0,0,1,3,0,0,2,0);
INSERT INTO `0_debtor_trans` VALUES (3,10,0,8,8,'2026-11-18','2026-11-18','001-001-000000003',1,3,67.32,0,0,0,0,67.32,0,1,1,0,0,4,1);
INSERT INTO `0_debtor_trans` VALUES (4,10,0,4,4,'2026-11-20','2026-11-20','001-001-000000004',1,4,275.89,0,0,0,0,275.89,0,1,1,0,0,4,1);
INSERT INTO `0_debtor_trans` VALUES (1,12,0,8,8,'2026-11-18','0000-00-00','COB-00001',0,0,67.32,0,0,0,0,67.32,0,1,0,0,0,NULL,0);
INSERT INTO `0_debtor_trans` VALUES (2,12,0,4,4,'2026-11-20','0000-00-00','COB-00002',0,0,275.89,0,0,0,0,275.89,0,1,0,0,0,NULL,0);
INSERT INTO `0_debtor_trans` VALUES (3,12,0,1,1,'2026-11-30','0000-00-00','COB-00003',0,0,500,0,0,0,0,0,0,1,0,0,0,NULL,0);
INSERT INTO `0_debtor_trans` VALUES (1,13,1,1,1,'2026-11-10','2026-11-10','NE-000001',2,1,2180.76,327.11,0,0,0,0,0,1,2,0,0,2,0);
INSERT INTO `0_debtor_trans` VALUES (2,13,1,2,2,'2026-11-13','2026-11-13','NE-000002',2,2,1278.46,191.77,0,0,0,0,0,1,3,0,0,2,0);
INSERT INTO `0_debtor_trans` VALUES (3,13,1,8,8,'2026-11-18','2026-11-18','auto',1,3,67.32,0,0,0,0,0,0,1,1,0,0,4,1);
INSERT INTO `0_debtor_trans` VALUES (4,13,1,4,4,'2026-11-20','2026-11-20','auto',1,4,275.89,0,0,0,0,0,0,1,1,0,0,4,1);
/*!40000 ALTER TABLE `0_debtor_trans` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_debtor_trans_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_debtor_trans_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `debtor_trans_no` int DEFAULT NULL,
  `debtor_trans_type` int DEFAULT NULL,
  `stock_id` varchar(20) NOT NULL DEFAULT '',
  `description` tinytext,
  `unit_price` double NOT NULL DEFAULT '0',
  `unit_tax` double NOT NULL DEFAULT '0',
  `quantity` double NOT NULL DEFAULT '0',
  `discount_percent` double NOT NULL DEFAULT '0',
  `standard_cost` double NOT NULL DEFAULT '0',
  `qty_done` double NOT NULL DEFAULT '0',
  `src_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Transaction` (`debtor_trans_type`,`debtor_trans_no`),
  KEY `src_id` (`src_id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_debtor_trans_details` DISABLE KEYS */;
INSERT INTO `0_debtor_trans_details` VALUES (1,1,13,'LAP-14','Laptop 14&quot; Core i5 16GB',879.75,131.965,2,0,620,2,4);
INSERT INTO `0_debtor_trans_details` VALUES (2,1,13,'MON-24','Monitor 24&quot; IPS',196.55,29.485,2,0,120,2,5);
INSERT INTO `0_debtor_trans_details` VALUES (3,1,13,'CAB-HDMI','Cable HDMI 2 m',7.04,1.055,4,0,2.4,4,6);
INSERT INTO `0_debtor_trans_details` VALUES (4,1,10,'LAP-14','Laptop 14&quot; Core i5 16GB',879.75,131.965,2,0,620,0,1);
INSERT INTO `0_debtor_trans_details` VALUES (5,1,10,'MON-24','Monitor 24&quot; IPS',196.55,29.485,2,0,120,0,2);
INSERT INTO `0_debtor_trans_details` VALUES (6,1,10,'CAB-HDMI','Cable HDMI 2 m',7.04,1.055,4,0,2.4,0,3);
INSERT INTO `0_debtor_trans_details` VALUES (7,2,13,'TON-85A','Tóner compatible 85A',41.3,6.195,20,0.05,18,20,7);
INSERT INTO `0_debtor_trans_details` VALUES (8,2,13,'PAP-A4','Papel bond A4 75 g',4.91,0.7365,60,0.05,3.1,60,8);
INSERT INTO `0_debtor_trans_details` VALUES (9,2,13,'TEC-USB','Teclado USB en español',15.01,2.2513333333333,15,0.05,7,15,9);
INSERT INTO `0_debtor_trans_details` VALUES (10,2,10,'TON-85A','Tóner compatible 85A',41.3,6.195,20,0.05,18,0,7);
INSERT INTO `0_debtor_trans_details` VALUES (11,2,10,'PAP-A4','Papel bond A4 75 g',4.91,0.7365,60,0.05,3.1,0,8);
INSERT INTO `0_debtor_trans_details` VALUES (12,2,10,'TEC-USB','Teclado USB en español',15.01,2.2513333333333,15,0.05,7,0,9);
INSERT INTO `0_debtor_trans_details` VALUES (13,3,13,'LIB-CONT','Libro: Contabilidad básica',18,0,2,0,11,2,10);
INSERT INTO `0_debtor_trans_details` VALUES (14,3,13,'PAP-A4','Papel bond A4 75 g',5.46,0.71333333333333,3,0,3.1,3,11);
INSERT INTO `0_debtor_trans_details` VALUES (15,3,13,'MOU-INAL','Mouse inalámbrico',14.94,1.95,1,0,5.5,1,12);
INSERT INTO `0_debtor_trans_details` VALUES (16,3,10,'LIB-CONT','Libro: Contabilidad básica',18,0,2,0,11,0,13);
INSERT INTO `0_debtor_trans_details` VALUES (17,3,10,'PAP-A4','Papel bond A4 75 g',5.46,0.71333333333333,3,0,3.1,0,14);
INSERT INTO `0_debtor_trans_details` VALUES (18,3,10,'MOU-INAL','Mouse inalámbrico',14.94,1.95,1,0,5.5,0,15);
INSERT INTO `0_debtor_trans_details` VALUES (19,4,13,'MON-24','Monitor 24&quot; IPS',218.39,0,1,0,120,1,13);
INSERT INTO `0_debtor_trans_details` VALUES (20,4,13,'SRV-INST','Servicio de instalación',28.75,0,2,0,0,2,14);
INSERT INTO `0_debtor_trans_details` VALUES (21,4,10,'MON-24','Monitor 24&quot; IPS',218.39,0,1,0,120,0,19);
INSERT INTO `0_debtor_trans_details` VALUES (22,4,10,'SRV-INST','Servicio de instalación',28.75,0,2,0,0,0,20);
/*!40000 ALTER TABLE `0_debtor_trans_details` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_debtors_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_debtors_master` (
  `debtor_no` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL DEFAULT '',
  `debtor_ref` varchar(30) NOT NULL,
  `address` tinytext,
  `tax_id` varchar(55) NOT NULL DEFAULT '',
  `curr_code` char(3) NOT NULL DEFAULT '',
  `sales_type` int NOT NULL DEFAULT '1',
  `dimension_id` int NOT NULL DEFAULT '0',
  `dimension2_id` int NOT NULL DEFAULT '0',
  `credit_status` int NOT NULL DEFAULT '0',
  `payment_terms` int DEFAULT NULL,
  `discount` double NOT NULL DEFAULT '0',
  `pymt_discount` double NOT NULL DEFAULT '0',
  `credit_limit` float NOT NULL DEFAULT '1000',
  `notes` tinytext NOT NULL,
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`debtor_no`),
  UNIQUE KEY `debtor_ref` (`debtor_ref`),
  KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_debtors_master` DISABLE KEYS */;
INSERT INTO `0_debtors_master` VALUES (1,'Ferretería El Tornillo Feliz Cía. Ltda.','TORNILLO','Av. Siempre Viva 742\nGuayaquil','0990000001001','USD',2,0,0,1,2,0,0,8000,'',0);
INSERT INTO `0_debtors_master` VALUES (2,'Distribuidora Los Andes S.A.','LOSANDES','Calle Ficticia N12-34\nQuito','1790000002001','USD',2,0,0,1,2,0.05,0.02,15000,'Descuento comercial del 5%',0);
INSERT INTO `0_debtors_master` VALUES (3,'Hotel Mirador del Pacífico','MIRADOR','Malecón s/n\nSalinas','0990000003001','USD',1,0,0,1,1,0,0,3000,'',0);
INSERT INTO `0_debtors_master` VALUES (4,'Fundación Manos Unidas','MANOS','Calle Larga 10-20\nCuenca','0190000004001','USD',1,0,0,1,4,0,0,2000,'Exenta de IVA por convenio (ficticio)',0);
INSERT INTO `0_debtors_master` VALUES (5,'Consultora Pérez &amp; Asociados','PEREZ','Edificio Inventado, piso 4\nGuayaquil','0990000005001','USD',1,0,0,1,2,0,0,5000,'',0);
INSERT INTO `0_debtors_master` VALUES (6,'Panadería La Espiga Dorada','ESPIGA','Av. del Pan 55\nManta','1390000006001','USD',1,0,0,1,4,0,0,500,'Cupo bajo a propósito',0);
INSERT INTO `0_debtors_master` VALUES (7,'Constructora Volcán Alto S.A.','VOLCAN','Av. Los Volcanes 900\nQuito','1790000007001','USD',2,0,0,3,2,0,0,20000,'Bloqueada por mora',0);
INSERT INTO `0_debtors_master` VALUES (8,'María José Ñaupari','NAUPARI','Ciudadela Ficticia, Mz. 3 V. 7\nGuayaquil','0900000008','USD',1,0,0,1,4,0,0,1000,'Persona natural (cédula ficticia)',0);
/*!40000 ALTER TABLE `0_debtors_master` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_dimensions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_dimensions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `reference` varchar(60) NOT NULL DEFAULT '',
  `name` varchar(60) NOT NULL DEFAULT '',
  `type_` tinyint(1) NOT NULL DEFAULT '1',
  `closed` tinyint(1) NOT NULL DEFAULT '0',
  `date_` date NOT NULL DEFAULT '0000-00-00',
  `due_date` date NOT NULL DEFAULT '0000-00-00',
  PRIMARY KEY (`id`),
  UNIQUE KEY `reference` (`reference`),
  KEY `date_` (`date_`),
  KEY `due_date` (`due_date`),
  KEY `type_` (`type_`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_dimensions` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_dimensions` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_exchange_rates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_exchange_rates` (
  `id` int NOT NULL AUTO_INCREMENT,
  `curr_code` char(3) NOT NULL DEFAULT '',
  `rate_buy` double NOT NULL DEFAULT '0',
  `rate_sell` double NOT NULL DEFAULT '0',
  `date_` date NOT NULL DEFAULT '0000-00-00',
  PRIMARY KEY (`id`),
  UNIQUE KEY `curr_code` (`curr_code`,`date_`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_exchange_rates` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_exchange_rates` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_fiscal_year`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_fiscal_year` (
  `id` int NOT NULL AUTO_INCREMENT,
  `begin` date DEFAULT '0000-00-00',
  `end` date DEFAULT '0000-00-00',
  `closed` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `begin` (`begin`),
  UNIQUE KEY `end` (`end`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_fiscal_year` DISABLE KEYS */;
INSERT INTO `0_fiscal_year` VALUES (1,'2025-01-01','2025-12-31',0);
INSERT INTO `0_fiscal_year` VALUES (2,'2026-01-01','2026-12-31',0);
INSERT INTO `0_fiscal_year` VALUES (3,'2027-01-01','2027-12-31',0);
/*!40000 ALTER TABLE `0_fiscal_year` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_gl_trans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_gl_trans` (
  `counter` int NOT NULL AUTO_INCREMENT,
  `type` smallint NOT NULL DEFAULT '0',
  `type_no` int NOT NULL DEFAULT '0',
  `tran_date` date NOT NULL DEFAULT '0000-00-00',
  `account` varchar(15) NOT NULL DEFAULT '',
  `memo_` tinytext NOT NULL,
  `amount` double NOT NULL DEFAULT '0',
  `dimension_id` int NOT NULL DEFAULT '0',
  `dimension2_id` int NOT NULL DEFAULT '0',
  `person_type_id` int DEFAULT NULL,
  `person_id` tinyblob,
  PRIMARY KEY (`counter`),
  KEY `Type_and_Number` (`type`,`type_no`),
  KEY `dimension_id` (`dimension_id`),
  KEY `dimension2_id` (`dimension2_id`),
  KEY `tran_date` (`tran_date`),
  KEY `account_and_tran_date` (`account`,`tran_date`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_gl_trans` DISABLE KEYS */;
INSERT INTO `0_gl_trans` VALUES (1,17,1,'2026-11-03','5040','Inventario inicial (datos ficticios)',-12400,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (2,17,1,'2026-11-03','1510','Inventario inicial (datos ficticios)',12400,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (3,17,1,'2026-11-03','5040','Inventario inicial (datos ficticios)',-3600,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (4,17,1,'2026-11-03','1510','Inventario inicial (datos ficticios)',3600,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (5,17,1,'2026-11-03','5040','Inventario inicial (datos ficticios)',-680,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (6,17,1,'2026-11-03','1510','Inventario inicial (datos ficticios)',680,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (7,17,1,'2026-11-03','5040','Inventario inicial (datos ficticios)',-700,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (8,17,1,'2026-11-03','1510','Inventario inicial (datos ficticios)',700,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (9,17,1,'2026-11-03','5040','Inventario inicial (datos ficticios)',-550,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (10,17,1,'2026-11-03','1510','Inventario inicial (datos ficticios)',550,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (11,17,1,'2026-11-03','5040','Inventario inicial (datos ficticios)',-1080,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (12,17,1,'2026-11-03','1510','Inventario inicial (datos ficticios)',1080,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (13,17,1,'2026-11-03','5040','Inventario inicial (datos ficticios)',-1550,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (14,17,1,'2026-11-03','1510','Inventario inicial (datos ficticios)',1550,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (15,17,1,'2026-11-03','5040','Inventario inicial (datos ficticios)',-192,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (16,17,1,'2026-11-03','1510','Inventario inicial (datos ficticios)',192,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (17,17,1,'2026-11-03','5040','Inventario inicial (datos ficticios)',-440,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (18,17,1,'2026-11-03','1510','Inventario inicial (datos ficticios)',440,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (19,13,1,'2026-11-10','5010','',1240,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (20,13,1,'2026-11-10','1510','',-1240,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (21,13,1,'2026-11-10','5010','',240,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (22,13,1,'2026-11-10','1510','',-240,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (23,13,1,'2026-11-10','5010','',9.6,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (24,13,1,'2026-11-10','1510','',-9.6,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (25,10,1,'2026-11-10','4010','',-1759.5,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (26,10,1,'2026-11-10','4010','',-393.1,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (27,10,1,'2026-11-10','4010','',-28.16,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (28,10,1,'2026-11-10','1200','',2507.87,0,0,2,_binary '1');
INSERT INTO `0_gl_trans` VALUES (29,10,1,'2026-11-10','2150','',-327.11,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (30,13,2,'2026-11-13','5010','',360,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (31,13,2,'2026-11-13','1510','',-360,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (32,13,2,'2026-11-13','5010','',186,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (33,13,2,'2026-11-13','1510','',-186,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (34,13,2,'2026-11-13','5010','',105,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (35,13,2,'2026-11-13','1510','',-105,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (36,10,2,'2026-11-13','4010','',-826,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (37,10,2,'2026-11-13','4510','',41.3,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (38,10,2,'2026-11-13','4010','',-294.6,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (39,10,2,'2026-11-13','4510','',14.73,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (40,10,2,'2026-11-13','4010','',-225.15,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (41,10,2,'2026-11-13','4510','',11.26,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (42,10,2,'2026-11-13','1200','',1470.23,0,0,2,_binary '2');
INSERT INTO `0_gl_trans` VALUES (43,10,2,'2026-11-13','2150','',-191.77,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (44,13,3,'2026-11-18','5010','',22,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (45,13,3,'2026-11-18','1510','',-22,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (46,13,3,'2026-11-18','5010','',9.3,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (47,13,3,'2026-11-18','1510','',-9.3,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (48,13,3,'2026-11-18','5010','',5.5,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (49,13,3,'2026-11-18','1510','',-5.5,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (50,10,3,'2026-11-18','4010','',-36,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (51,10,3,'2026-11-18','4010','',-14.24,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (52,10,3,'2026-11-18','4010','',-12.99,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (53,10,3,'2026-11-18','1200','',67.32,0,0,2,_binary '8');
INSERT INTO `0_gl_trans` VALUES (54,10,3,'2026-11-18','2150','',-4.08,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (55,10,3,'2026-11-18','4450','',-0.01,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (56,12,1,'2026-11-18','1065','',67.32,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (57,12,1,'2026-11-18','1200','',-67.32,0,0,2,_binary '8');
INSERT INTO `0_gl_trans` VALUES (58,13,4,'2026-11-20','5010','',120,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (59,13,4,'2026-11-20','1510','',-120,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (60,10,4,'2026-11-20','4010','',-218.39,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (61,10,4,'2026-11-20','4010','',-57.5,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (62,10,4,'2026-11-20','1200','',275.89,0,0,2,_binary '4');
INSERT INTO `0_gl_trans` VALUES (63,12,2,'2026-11-20','1065','',275.89,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (64,12,2,'2026-11-20','1200','',-275.89,0,0,2,_binary '4');
INSERT INTO `0_gl_trans` VALUES (65,12,3,'2026-11-30','1060','',500,0,0,NULL,NULL);
INSERT INTO `0_gl_trans` VALUES (66,12,3,'2026-11-30','1200','',-500,0,0,2,_binary '1');
/*!40000 ALTER TABLE `0_gl_trans` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_grn_batch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_grn_batch` (
  `id` int NOT NULL AUTO_INCREMENT,
  `supplier_id` int NOT NULL DEFAULT '0',
  `purch_order_no` int DEFAULT NULL,
  `reference` varchar(60) NOT NULL DEFAULT '',
  `delivery_date` date NOT NULL DEFAULT '0000-00-00',
  `loc_code` varchar(5) DEFAULT NULL,
  `rate` double DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `delivery_date` (`delivery_date`),
  KEY `purch_order_no` (`purch_order_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_grn_batch` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_grn_batch` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_grn_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_grn_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `grn_batch_id` int DEFAULT NULL,
  `po_detail_item` int NOT NULL DEFAULT '0',
  `item_code` varchar(20) NOT NULL DEFAULT '',
  `description` tinytext,
  `qty_recd` double NOT NULL DEFAULT '0',
  `quantity_inv` double NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `grn_batch_id` (`grn_batch_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_grn_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_grn_items` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_groups` (
  `id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `description` varchar(60) NOT NULL DEFAULT '',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `description` (`description`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_groups` DISABLE KEYS */;
INSERT INTO `0_groups` VALUES (1,'Small',0);
INSERT INTO `0_groups` VALUES (2,'Medium',0);
INSERT INTO `0_groups` VALUES (3,'Large',0);
/*!40000 ALTER TABLE `0_groups` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_item_codes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_item_codes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `item_code` varchar(20) NOT NULL,
  `stock_id` varchar(20) NOT NULL,
  `description` varchar(200) NOT NULL DEFAULT '',
  `category_id` smallint unsigned NOT NULL,
  `quantity` double NOT NULL DEFAULT '1',
  `is_foreign` tinyint(1) NOT NULL DEFAULT '0',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `stock_id` (`stock_id`,`item_code`),
  KEY `item_code` (`item_code`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_item_codes` DISABLE KEYS */;
INSERT INTO `0_item_codes` VALUES (1,'CAB-HDMI','CAB-HDMI','Cable HDMI 2 m',2,1,0,0);
INSERT INTO `0_item_codes` VALUES (2,'IMP-LAS','IMP-LAS','Impresora láser monocromática',1,1,0,0);
INSERT INTO `0_item_codes` VALUES (3,'LAP-14','LAP-14','Laptop 14&quot; Core i5 16GB',1,1,0,0);
INSERT INTO `0_item_codes` VALUES (4,'LIB-CONT','LIB-CONT','Libro: Contabilidad básica',3,1,0,0);
INSERT INTO `0_item_codes` VALUES (5,'MON-24','MON-24','Monitor 24&quot; IPS',1,1,0,0);
INSERT INTO `0_item_codes` VALUES (6,'MOU-INAL','MOU-INAL','Mouse inalámbrico',2,1,0,0);
INSERT INTO `0_item_codes` VALUES (7,'PAP-A4','PAP-A4','Papel bond A4 75 g',2,1,0,0);
INSERT INTO `0_item_codes` VALUES (8,'SRV-INST','SRV-INST','Servicio de instalación',4,1,0,0);
INSERT INTO `0_item_codes` VALUES (9,'TEC-USB','TEC-USB','Teclado USB en español',2,1,0,0);
INSERT INTO `0_item_codes` VALUES (10,'TON-85A','TON-85A','Tóner compatible 85A',2,1,0,0);
/*!40000 ALTER TABLE `0_item_codes` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_item_tax_type_exemptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_item_tax_type_exemptions` (
  `item_tax_type_id` int NOT NULL DEFAULT '0',
  `tax_type_id` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`item_tax_type_id`,`tax_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_item_tax_type_exemptions` DISABLE KEYS */;
INSERT INTO `0_item_tax_type_exemptions` VALUES (2,1);
/*!40000 ALTER TABLE `0_item_tax_type_exemptions` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_item_tax_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_item_tax_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(60) NOT NULL DEFAULT '',
  `exempt` tinyint(1) NOT NULL DEFAULT '0',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_item_tax_types` DISABLE KEYS */;
INSERT INTO `0_item_tax_types` VALUES (1,'Gravado con IVA',0,0);
INSERT INTO `0_item_tax_types` VALUES (2,'Tarifa 0%',1,0);
/*!40000 ALTER TABLE `0_item_tax_types` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_item_units`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_item_units` (
  `abbr` varchar(20) NOT NULL,
  `name` varchar(40) NOT NULL,
  `decimals` tinyint NOT NULL,
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`abbr`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_item_units` DISABLE KEYS */;
INSERT INTO `0_item_units` VALUES ('each','Each',0,0);
INSERT INTO `0_item_units` VALUES ('hr','Hora',0,0);
INSERT INTO `0_item_units` VALUES ('resma','Resma',0,0);
INSERT INTO `0_item_units` VALUES ('und','Unidad',0,0);
/*!40000 ALTER TABLE `0_item_units` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_journal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_journal` (
  `type` smallint NOT NULL DEFAULT '0',
  `trans_no` int NOT NULL DEFAULT '0',
  `tran_date` date DEFAULT '0000-00-00',
  `reference` varchar(60) NOT NULL DEFAULT '',
  `source_ref` varchar(60) NOT NULL DEFAULT '',
  `event_date` date DEFAULT '0000-00-00',
  `doc_date` date NOT NULL DEFAULT '0000-00-00',
  `currency` char(3) NOT NULL DEFAULT '',
  `amount` double NOT NULL DEFAULT '0',
  `rate` double NOT NULL DEFAULT '1',
  PRIMARY KEY (`type`,`trans_no`),
  KEY `tran_date` (`tran_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_journal` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_journal` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_loc_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_loc_stock` (
  `loc_code` char(5) NOT NULL DEFAULT '',
  `stock_id` char(20) NOT NULL DEFAULT '',
  `reorder_level` double NOT NULL DEFAULT '0',
  PRIMARY KEY (`loc_code`,`stock_id`),
  KEY `stock_id` (`stock_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_loc_stock` DISABLE KEYS */;
INSERT INTO `0_loc_stock` VALUES ('DEF','CAB-HDMI',0);
INSERT INTO `0_loc_stock` VALUES ('DEF','IMP-LAS',0);
INSERT INTO `0_loc_stock` VALUES ('DEF','LAP-14',0);
INSERT INTO `0_loc_stock` VALUES ('DEF','LIB-CONT',0);
INSERT INTO `0_loc_stock` VALUES ('DEF','MON-24',0);
INSERT INTO `0_loc_stock` VALUES ('DEF','MOU-INAL',0);
INSERT INTO `0_loc_stock` VALUES ('DEF','PAP-A4',0);
INSERT INTO `0_loc_stock` VALUES ('DEF','SRV-INST',0);
INSERT INTO `0_loc_stock` VALUES ('DEF','TEC-USB',0);
INSERT INTO `0_loc_stock` VALUES ('DEF','TON-85A',0);
/*!40000 ALTER TABLE `0_loc_stock` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_locations` (
  `loc_code` varchar(5) NOT NULL DEFAULT '',
  `location_name` varchar(60) NOT NULL DEFAULT '',
  `delivery_address` tinytext NOT NULL,
  `phone` varchar(30) NOT NULL DEFAULT '',
  `phone2` varchar(30) NOT NULL DEFAULT '',
  `fax` varchar(30) NOT NULL DEFAULT '',
  `email` varchar(100) NOT NULL DEFAULT '',
  `contact` varchar(30) NOT NULL DEFAULT '',
  `fixed_asset` tinyint(1) NOT NULL DEFAULT '0',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`loc_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_locations` DISABLE KEYS */;
INSERT INTO `0_locations` VALUES ('DEF','Bodega Guayaquil','Km 10 vía a Daule (ficticio)\nGuayaquil','','','','','Jefe de bodega',0,0);
/*!40000 ALTER TABLE `0_locations` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_payment_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_payment_terms` (
  `terms_indicator` int NOT NULL AUTO_INCREMENT,
  `terms` char(80) NOT NULL DEFAULT '',
  `days_before_due` smallint NOT NULL DEFAULT '0',
  `day_in_following_month` smallint NOT NULL DEFAULT '0',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`terms_indicator`),
  UNIQUE KEY `terms` (`terms`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_payment_terms` DISABLE KEYS */;
INSERT INTO `0_payment_terms` VALUES (1,'15 días',15,0,0);
INSERT INTO `0_payment_terms` VALUES (2,'30 días',30,0,0);
INSERT INTO `0_payment_terms` VALUES (3,'Día 10 del mes siguiente',0,10,0);
INSERT INTO `0_payment_terms` VALUES (4,'Contado',0,0,0);
INSERT INTO `0_payment_terms` VALUES (5,'Prepago',-1,0,0);
/*!40000 ALTER TABLE `0_payment_terms` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_prices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_prices` (
  `id` int NOT NULL AUTO_INCREMENT,
  `stock_id` varchar(20) NOT NULL DEFAULT '',
  `sales_type_id` int NOT NULL DEFAULT '0',
  `curr_abrev` char(3) NOT NULL DEFAULT '',
  `price` double NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `price` (`stock_id`,`sales_type_id`,`curr_abrev`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_prices` DISABLE KEYS */;
INSERT INTO `0_prices` VALUES (1,'LAP-14',1,'USD',977.5);
INSERT INTO `0_prices` VALUES (2,'MON-24',1,'USD',218.39);
INSERT INTO `0_prices` VALUES (3,'IMP-LAS',1,'USD',281.75);
INSERT INTO `0_prices` VALUES (4,'TEC-USB',1,'USD',16.68);
INSERT INTO `0_prices` VALUES (5,'MOU-INAL',1,'USD',14.94);
INSERT INTO `0_prices` VALUES (6,'TON-85A',1,'USD',45.89);
INSERT INTO `0_prices` VALUES (7,'PAP-A4',1,'USD',5.46);
INSERT INTO `0_prices` VALUES (8,'CAB-HDMI',1,'USD',7.82);
INSERT INTO `0_prices` VALUES (9,'LIB-CONT',1,'USD',18);
INSERT INTO `0_prices` VALUES (10,'SRV-INST',1,'USD',28.75);
/*!40000 ALTER TABLE `0_prices` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_print_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_print_profiles` (
  `id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `profile` varchar(30) NOT NULL,
  `report` varchar(5) DEFAULT NULL,
  `printer` tinyint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `profile` (`profile`,`report`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_print_profiles` DISABLE KEYS */;
INSERT INTO `0_print_profiles` VALUES (1,'Out of office',NULL,0);
INSERT INTO `0_print_profiles` VALUES (2,'Sales Department',NULL,0);
INSERT INTO `0_print_profiles` VALUES (3,'Central',NULL,2);
INSERT INTO `0_print_profiles` VALUES (4,'Sales Department','104',2);
INSERT INTO `0_print_profiles` VALUES (5,'Sales Department','105',2);
INSERT INTO `0_print_profiles` VALUES (6,'Sales Department','107',2);
INSERT INTO `0_print_profiles` VALUES (7,'Sales Department','109',2);
INSERT INTO `0_print_profiles` VALUES (8,'Sales Department','110',2);
INSERT INTO `0_print_profiles` VALUES (9,'Sales Department','201',2);
/*!40000 ALTER TABLE `0_print_profiles` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_printers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_printers` (
  `id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(20) NOT NULL,
  `description` varchar(60) NOT NULL,
  `queue` varchar(20) NOT NULL,
  `host` varchar(40) NOT NULL,
  `port` smallint unsigned NOT NULL,
  `timeout` tinyint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_printers` DISABLE KEYS */;
INSERT INTO `0_printers` VALUES (1,'QL500','Label printer','QL500','server',127,20);
INSERT INTO `0_printers` VALUES (2,'Samsung','Main network printer','scx4521F','server',515,5);
INSERT INTO `0_printers` VALUES (3,'Local','Local print server at user IP','lp','',515,10);
/*!40000 ALTER TABLE `0_printers` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_purch_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_purch_data` (
  `supplier_id` int NOT NULL DEFAULT '0',
  `stock_id` char(20) NOT NULL DEFAULT '',
  `price` double NOT NULL DEFAULT '0',
  `suppliers_uom` char(50) NOT NULL DEFAULT '',
  `conversion_factor` double NOT NULL DEFAULT '1',
  `supplier_description` char(50) NOT NULL DEFAULT '',
  PRIMARY KEY (`supplier_id`,`stock_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_purch_data` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_purch_data` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_purch_order_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_purch_order_details` (
  `po_detail_item` int NOT NULL AUTO_INCREMENT,
  `order_no` int NOT NULL DEFAULT '0',
  `item_code` varchar(20) NOT NULL DEFAULT '',
  `description` tinytext,
  `delivery_date` date NOT NULL DEFAULT '0000-00-00',
  `qty_invoiced` double NOT NULL DEFAULT '0',
  `unit_price` double NOT NULL DEFAULT '0',
  `act_price` double NOT NULL DEFAULT '0',
  `std_cost_unit` double NOT NULL DEFAULT '0',
  `quantity_ordered` double NOT NULL DEFAULT '0',
  `quantity_received` double NOT NULL DEFAULT '0',
  PRIMARY KEY (`po_detail_item`),
  KEY `order` (`order_no`,`po_detail_item`),
  KEY `itemcode` (`item_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_purch_order_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_purch_order_details` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_purch_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_purch_orders` (
  `order_no` int NOT NULL AUTO_INCREMENT,
  `supplier_id` int NOT NULL DEFAULT '0',
  `comments` tinytext,
  `ord_date` date NOT NULL DEFAULT '0000-00-00',
  `reference` tinytext NOT NULL,
  `requisition_no` tinytext,
  `into_stock_location` varchar(5) NOT NULL DEFAULT '',
  `delivery_address` tinytext NOT NULL,
  `total` double NOT NULL DEFAULT '0',
  `prep_amount` double NOT NULL DEFAULT '0',
  `alloc` double NOT NULL DEFAULT '0',
  `tax_included` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`order_no`),
  KEY `ord_date` (`ord_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_purch_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_purch_orders` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_quick_entries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_quick_entries` (
  `id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `type` tinyint(1) NOT NULL DEFAULT '0',
  `description` varchar(60) NOT NULL,
  `usage` varchar(120) DEFAULT NULL,
  `base_amount` double NOT NULL DEFAULT '0',
  `base_desc` varchar(60) DEFAULT NULL,
  `bal_type` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `description` (`description`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_quick_entries` DISABLE KEYS */;
INSERT INTO `0_quick_entries` VALUES (1,1,'Maintenance',NULL,0,'Amount',0);
INSERT INTO `0_quick_entries` VALUES (2,4,'Phone',NULL,0,'Amount',0);
INSERT INTO `0_quick_entries` VALUES (3,2,'Cash Sales','Retail sales without invoice',0,'Amount',0);
/*!40000 ALTER TABLE `0_quick_entries` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_quick_entry_lines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_quick_entry_lines` (
  `id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `qid` smallint unsigned NOT NULL,
  `amount` double DEFAULT '0',
  `memo` tinytext NOT NULL,
  `action` varchar(2) NOT NULL,
  `dest_id` varchar(15) NOT NULL DEFAULT '',
  `dimension_id` smallint unsigned DEFAULT NULL,
  `dimension2_id` smallint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `qid` (`qid`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_quick_entry_lines` DISABLE KEYS */;
INSERT INTO `0_quick_entry_lines` VALUES (1,1,0,'','t-','1',0,0);
INSERT INTO `0_quick_entry_lines` VALUES (2,2,0,'','t-','1',0,0);
INSERT INTO `0_quick_entry_lines` VALUES (3,3,0,'','t-','1',0,0);
INSERT INTO `0_quick_entry_lines` VALUES (4,3,0,'','=','4010',0,0);
INSERT INTO `0_quick_entry_lines` VALUES (5,1,0,'','=','5765',0,0);
INSERT INTO `0_quick_entry_lines` VALUES (6,2,0,'','=','5780',0,0);
/*!40000 ALTER TABLE `0_quick_entry_lines` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_recurrent_invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_recurrent_invoices` (
  `id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `description` varchar(60) NOT NULL DEFAULT '',
  `order_no` int unsigned NOT NULL,
  `debtor_no` int unsigned DEFAULT NULL,
  `group_no` smallint unsigned DEFAULT NULL,
  `days` int NOT NULL DEFAULT '0',
  `monthly` int NOT NULL DEFAULT '0',
  `begin` date NOT NULL DEFAULT '0000-00-00',
  `end` date NOT NULL DEFAULT '0000-00-00',
  `last_sent` date NOT NULL DEFAULT '0000-00-00',
  PRIMARY KEY (`id`),
  UNIQUE KEY `description` (`description`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_recurrent_invoices` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_recurrent_invoices` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_reflines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_reflines` (
  `id` int NOT NULL AUTO_INCREMENT,
  `trans_type` int NOT NULL,
  `prefix` char(5) NOT NULL DEFAULT '',
  `pattern` varchar(35) NOT NULL DEFAULT '1',
  `description` varchar(60) NOT NULL DEFAULT '',
  `default` tinyint(1) NOT NULL DEFAULT '0',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `prefix` (`trans_type`,`prefix`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_reflines` DISABLE KEYS */;
INSERT INTO `0_reflines` VALUES (1,0,'','{001}/{YYYY}','',1,0);
INSERT INTO `0_reflines` VALUES (2,1,'','{001}/{YYYY}','',1,0);
INSERT INTO `0_reflines` VALUES (3,2,'','{001}/{YYYY}','',1,0);
INSERT INTO `0_reflines` VALUES (4,4,'','{001}/{YYYY}','',1,0);
INSERT INTO `0_reflines` VALUES (5,10,'','001-001-{000000001}','',1,0);
INSERT INTO `0_reflines` VALUES (6,11,'','NC-{00001}','',1,0);
INSERT INTO `0_reflines` VALUES (7,12,'','COB-{00001}','',1,0);
INSERT INTO `0_reflines` VALUES (8,13,'','NE-{000001}','',1,0);
INSERT INTO `0_reflines` VALUES (9,16,'','{001}/{YYYY}','',1,0);
INSERT INTO `0_reflines` VALUES (10,17,'','AJ-{00001}','',1,0);
INSERT INTO `0_reflines` VALUES (11,18,'','{001}/{YYYY}','',1,0);
INSERT INTO `0_reflines` VALUES (12,20,'','{001}/{YYYY}','',1,0);
INSERT INTO `0_reflines` VALUES (13,21,'','{001}/{YYYY}','',1,0);
INSERT INTO `0_reflines` VALUES (14,22,'','{001}/{YYYY}','',1,0);
INSERT INTO `0_reflines` VALUES (15,25,'','{001}/{YYYY}','',1,0);
INSERT INTO `0_reflines` VALUES (16,26,'','{001}/{YYYY}','',1,0);
INSERT INTO `0_reflines` VALUES (17,28,'','{001}/{YYYY}','',1,0);
INSERT INTO `0_reflines` VALUES (18,29,'','{001}/{YYYY}','',1,0);
INSERT INTO `0_reflines` VALUES (19,30,'','PED-{00001}','',1,0);
INSERT INTO `0_reflines` VALUES (20,32,'','COT-{00001}','',1,0);
INSERT INTO `0_reflines` VALUES (21,35,'','{001}/{YYYY}','',1,0);
INSERT INTO `0_reflines` VALUES (22,40,'','{001}/{YYYY}','',1,0);
/*!40000 ALTER TABLE `0_reflines` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_refs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_refs` (
  `id` int NOT NULL DEFAULT '0',
  `type` int NOT NULL DEFAULT '0',
  `reference` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`,`type`),
  KEY `Type_and_Reference` (`type`,`reference`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_refs` DISABLE KEYS */;
INSERT INTO `0_refs` VALUES (1,10,'001-001-000000001');
INSERT INTO `0_refs` VALUES (2,10,'001-001-000000002');
INSERT INTO `0_refs` VALUES (3,10,'001-001-000000003');
INSERT INTO `0_refs` VALUES (4,10,'001-001-000000004');
INSERT INTO `0_refs` VALUES (1,12,'COB-00001');
INSERT INTO `0_refs` VALUES (2,12,'COB-00002');
INSERT INTO `0_refs` VALUES (3,12,'COB-00003');
INSERT INTO `0_refs` VALUES (1,13,'NE-000001');
INSERT INTO `0_refs` VALUES (2,13,'NE-000002');
INSERT INTO `0_refs` VALUES (1,17,'AJ-00001');
INSERT INTO `0_refs` VALUES (1,30,'PED-00001');
INSERT INTO `0_refs` VALUES (2,30,'PED-00002');
INSERT INTO `0_refs` VALUES (5,30,'PED-00003');
INSERT INTO `0_refs` VALUES (1,32,'COT-00001');
INSERT INTO `0_refs` VALUES (2,32,'COT-00002');
/*!40000 ALTER TABLE `0_refs` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_sales_order_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_sales_order_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_no` int NOT NULL DEFAULT '0',
  `trans_type` smallint NOT NULL DEFAULT '30',
  `stk_code` varchar(20) NOT NULL DEFAULT '',
  `description` tinytext,
  `qty_sent` double NOT NULL DEFAULT '0',
  `unit_price` double NOT NULL DEFAULT '0',
  `quantity` double NOT NULL DEFAULT '0',
  `invoiced` double NOT NULL DEFAULT '0',
  `discount_percent` double NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `sorder` (`trans_type`,`order_no`),
  KEY `stkcode` (`stk_code`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_sales_order_details` DISABLE KEYS */;
INSERT INTO `0_sales_order_details` VALUES (1,1,32,'LAP-14','Laptop 14&quot; Core i5 16GB',2,879.75,2,0,0);
INSERT INTO `0_sales_order_details` VALUES (2,1,32,'MON-24','Monitor 24&quot; IPS',2,196.55,2,0,0);
INSERT INTO `0_sales_order_details` VALUES (3,1,32,'CAB-HDMI','Cable HDMI 2 m',4,7.04,4,0,0);
INSERT INTO `0_sales_order_details` VALUES (4,1,30,'LAP-14','Laptop 14&quot; Core i5 16GB',2,879.75,2,0,0);
INSERT INTO `0_sales_order_details` VALUES (5,1,30,'MON-24','Monitor 24&quot; IPS',2,196.55,2,0,0);
INSERT INTO `0_sales_order_details` VALUES (6,1,30,'CAB-HDMI','Cable HDMI 2 m',4,7.04,4,0,0);
INSERT INTO `0_sales_order_details` VALUES (7,2,30,'TON-85A','Tóner compatible 85A',20,41.3,20,0,0.05);
INSERT INTO `0_sales_order_details` VALUES (8,2,30,'PAP-A4','Papel bond A4 75 g',60,4.91,100,0,0.05);
INSERT INTO `0_sales_order_details` VALUES (9,2,30,'TEC-USB','Teclado USB en español',15,15.01,15,0,0.05);
INSERT INTO `0_sales_order_details` VALUES (10,3,30,'LIB-CONT','Libro: Contabilidad básica',2,18,2,0,0);
INSERT INTO `0_sales_order_details` VALUES (11,3,30,'PAP-A4','Papel bond A4 75 g',3,5.46,3,0,0);
INSERT INTO `0_sales_order_details` VALUES (12,3,30,'MOU-INAL','Mouse inalámbrico',1,14.94,1,0,0);
INSERT INTO `0_sales_order_details` VALUES (13,4,30,'MON-24','Monitor 24&quot; IPS',1,218.39,1,0,0);
INSERT INTO `0_sales_order_details` VALUES (14,4,30,'SRV-INST','Servicio de instalación',2,28.75,2,0,0);
INSERT INTO `0_sales_order_details` VALUES (15,2,32,'LAP-14','Laptop 14&quot; Core i5 16GB',0,977.5,3,0,0);
INSERT INTO `0_sales_order_details` VALUES (16,2,32,'IMP-LAS','Impresora láser monocromática',0,281.75,1,0,0);
INSERT INTO `0_sales_order_details` VALUES (17,2,32,'TON-85A','Tóner compatible 85A',0,45.89,4,0,0);
INSERT INTO `0_sales_order_details` VALUES (18,5,30,'MON-24','Monitor 24&quot; IPS',0,218.39,4,0,0);
INSERT INTO `0_sales_order_details` VALUES (19,5,30,'CAB-HDMI','Cable HDMI 2 m',0,7.82,4,0,0);
INSERT INTO `0_sales_order_details` VALUES (20,5,30,'SRV-INST','Servicio de instalación',0,28.75,3,0,0);
/*!40000 ALTER TABLE `0_sales_order_details` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_sales_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_sales_orders` (
  `order_no` int NOT NULL,
  `trans_type` smallint NOT NULL DEFAULT '30',
  `version` tinyint unsigned NOT NULL DEFAULT '0',
  `type` tinyint(1) NOT NULL DEFAULT '0',
  `debtor_no` int NOT NULL DEFAULT '0',
  `branch_code` int NOT NULL DEFAULT '0',
  `reference` varchar(100) NOT NULL DEFAULT '',
  `customer_ref` tinytext NOT NULL,
  `comments` tinytext,
  `ord_date` date NOT NULL DEFAULT '0000-00-00',
  `order_type` int NOT NULL DEFAULT '0',
  `ship_via` int NOT NULL DEFAULT '0',
  `delivery_address` tinytext NOT NULL,
  `contact_phone` varchar(30) DEFAULT NULL,
  `contact_email` varchar(100) DEFAULT NULL,
  `deliver_to` tinytext NOT NULL,
  `freight_cost` double NOT NULL DEFAULT '0',
  `from_stk_loc` varchar(5) NOT NULL DEFAULT '',
  `delivery_date` date NOT NULL DEFAULT '0000-00-00',
  `payment_terms` int DEFAULT NULL,
  `total` double NOT NULL DEFAULT '0',
  `prep_amount` double NOT NULL DEFAULT '0',
  `alloc` double NOT NULL DEFAULT '0',
  PRIMARY KEY (`trans_type`,`order_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_sales_orders` DISABLE KEYS */;
INSERT INTO `0_sales_orders` VALUES (1,30,1,0,1,1,'PED-00001','','Cotizaciones de Ventas # 1','2026-11-09',2,2,'Av. Siempre Viva 742\nGuayaquil','04-001-0000',NULL,'Ferretería El Tornillo Feliz Cía. Ltda.',0,'DEF','2026-11-10',2,2507.87,0,0);
INSERT INTO `0_sales_orders` VALUES (2,30,1,0,2,2,'PED-00002','','Reposición mensual','2026-11-12',2,3,'Calle Ficticia N12-34\nQuito','04-002-0000',NULL,'Distribuidora Los Andes S.A.',0,'DEF','2026-11-13',2,1684.8,0,0);
INSERT INTO `0_sales_orders` VALUES (3,30,1,0,8,8,'auto','','','2026-11-18',1,1,'Ciudadela Ficticia, Mz. 3 V. 7\nGuayaquil','04-008-0000',NULL,'María José Ñaupari',0,'DEF','2026-11-18',4,67.32,0,0);
INSERT INTO `0_sales_orders` VALUES (4,30,1,0,4,4,'auto','','Instalación en sede Cuenca','2026-11-20',1,1,'Calle Larga 10-20\nCuenca','04-004-0000',NULL,'Fundación Manos Unidas',0,'DEF','2026-11-20',4,275.89,0,0);
INSERT INTO `0_sales_orders` VALUES (5,30,0,0,3,3,'PED-00003','','Entregar antes de temporada','2026-11-27',1,1,'Malecón s/n\nSalinas','04-003-0000',NULL,'Hotel Mirador del Pacífico',0,'DEF','2026-11-28',1,991.09,0,0);
INSERT INTO `0_sales_orders` VALUES (1,32,0,0,1,1,'COT-00001','','Equipos para oficina de bodega','2026-11-05',2,2,'Av. Siempre Viva 742\nGuayaquil','04-001-0000',NULL,'Ferretería El Tornillo Feliz Cía. Ltda.',0,'DEF','2026-11-06',2,2507.87,0,0);
INSERT INTO `0_sales_orders` VALUES (2,32,0,0,5,5,'COT-00002','','Válida 15 días','2026-11-25',1,1,'Edificio Inventado, piso 4\nGuayaquil','04-005-0000',NULL,'Consultora Pérez &amp; Asociados',0,'DEF','2026-11-26',2,3397.81,0,0);
/*!40000 ALTER TABLE `0_sales_orders` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_sales_pos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_sales_pos` (
  `id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `pos_name` varchar(30) NOT NULL,
  `cash_sale` tinyint(1) NOT NULL,
  `credit_sale` tinyint(1) NOT NULL,
  `pos_location` varchar(5) NOT NULL,
  `pos_account` smallint unsigned NOT NULL,
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `pos_name` (`pos_name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_sales_pos` DISABLE KEYS */;
INSERT INTO `0_sales_pos` VALUES (1,'Default',1,1,'DEF',2,0);
/*!40000 ALTER TABLE `0_sales_pos` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_sales_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_sales_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sales_type` char(50) NOT NULL DEFAULT '',
  `tax_included` int NOT NULL DEFAULT '0',
  `factor` double NOT NULL DEFAULT '1',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `sales_type` (`sales_type`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_sales_types` DISABLE KEYS */;
INSERT INTO `0_sales_types` VALUES (1,'Minorista',1,1,0);
INSERT INTO `0_sales_types` VALUES (2,'Mayorista',0,0.9,0);
/*!40000 ALTER TABLE `0_sales_types` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_salesman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_salesman` (
  `salesman_code` int NOT NULL AUTO_INCREMENT,
  `salesman_name` char(60) NOT NULL DEFAULT '',
  `salesman_phone` char(30) NOT NULL DEFAULT '',
  `salesman_fax` char(30) NOT NULL DEFAULT '',
  `salesman_email` varchar(100) NOT NULL DEFAULT '',
  `provision` double NOT NULL DEFAULT '0',
  `break_pt` double NOT NULL DEFAULT '0',
  `provision2` double NOT NULL DEFAULT '0',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`salesman_code`),
  UNIQUE KEY `salesman_name` (`salesman_name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_salesman` DISABLE KEYS */;
INSERT INTO `0_salesman` VALUES (1,'Lucía Paredes','099-000-0001','','lparedes@comercial-andina.example',3,5000,4,0);
INSERT INTO `0_salesman` VALUES (2,'Andrés Salinas','099-000-0002','','asalinas@comercial-andina.example',3,5000,4,0);
/*!40000 ALTER TABLE `0_salesman` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_security_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_security_roles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role` varchar(30) NOT NULL,
  `description` varchar(50) DEFAULT NULL,
  `sections` text,
  `areas` text,
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `role` (`role`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_security_roles` DISABLE KEYS */;
INSERT INTO `0_security_roles` VALUES (1,'Inquiries','Inquiries','768;2816;3072;3328;5632;5888;8192;8448;10752;11008;13312;15872;16128','257;258;259;260;513;514;515;516;517;518;519;520;521;522;523;524;525;773;774;2822;3073;3075;3076;3077;3329;3330;3331;3332;3333;3334;3335;5377;5633;5640;5889;5890;5891;7937;7938;7939;7940;8193;8194;8450;8451;10497;10753;11009;11010;11012;13313;13315;15617;15618;15619;15620;15621;15622;15623;15624;15625;15626;15873;15882;16129;16130;16131;16132;775',0);
INSERT INTO `0_security_roles` VALUES (2,'System Administrator','System Administrator','256;512;768;2816;3072;3328;5376;5632;5888;7936;8192;8448;9472;9728;10496;10752;11008;13056;13312;15616;15872;16128','257;258;259;260;513;514;515;516;517;518;519;520;521;522;523;524;525;526;769;770;771;772;773;774;2817;2818;2819;2820;2821;2822;2823;3073;3074;3082;3075;3076;3077;3078;3079;3080;3081;3329;3330;3331;3332;3333;3334;3335;5377;5633;5634;5635;5636;5637;5641;5638;5639;5640;5889;5890;5891;7937;7938;7939;7940;8193;8194;8195;8196;8197;8449;8450;8451;9217;9218;9220;9473;9474;9475;9476;9729;10497;10753;10754;10755;10756;10757;11009;11010;11011;11012;13057;13313;13314;13315;15617;15618;15619;15620;15621;15622;15623;15624;15628;15625;15626;15627;15873;15874;15875;15876;15877;15878;15879;15880;15883;15881;15882;16129;16130;16131;16132;775',0);
INSERT INTO `0_security_roles` VALUES (3,'Salesman','Salesman','768;3072;5632;8192;15872','773;774;3073;3075;3081;5633;8194;15873;775',0);
INSERT INTO `0_security_roles` VALUES (4,'Stock Manager','Stock Manager','768;2816;3072;3328;5632;5888;8192;8448;10752;11008;13312;15872;16128','2818;2822;3073;3076;3077;3329;3330;3330;3330;3331;3331;3332;3333;3334;3335;5633;5640;5889;5890;5891;8193;8194;8450;8451;10753;11009;11010;11012;13313;13315;15882;16129;16130;16131;16132;775',0);
INSERT INTO `0_security_roles` VALUES (5,'Production Manager','Production Manager','512;768;2816;3072;3328;5632;5888;8192;8448;10752;11008;13312;15616;15872;16128','521;523;524;2818;2819;2820;2821;2822;2823;3073;3074;3076;3077;3078;3079;3080;3081;3329;3330;3330;3330;3331;3331;3332;3333;3334;3335;5633;5640;5640;5889;5890;5891;8193;8194;8196;8197;8450;8451;10753;10755;11009;11010;11012;13313;13315;15617;15619;15620;15621;15624;15624;15876;15877;15880;15882;16129;16130;16131;16132;775',0);
INSERT INTO `0_security_roles` VALUES (6,'Purchase Officer','Purchase Officer','512;768;2816;3072;3328;5376;5632;5888;8192;8448;10752;11008;13312;15616;15872;16128','521;523;524;2818;2819;2820;2821;2822;2823;3073;3074;3076;3077;3078;3079;3080;3081;3329;3330;3330;3330;3331;3331;3332;3333;3334;3335;5377;5633;5635;5640;5640;5889;5890;5891;8193;8194;8196;8197;8449;8450;8451;10753;10755;11009;11010;11012;13313;13315;15617;15619;15620;15621;15624;15624;15876;15877;15880;15882;16129;16130;16131;16132;775',0);
INSERT INTO `0_security_roles` VALUES (7,'AR Officer','AR Officer','512;768;2816;3072;3328;5632;5888;8192;8448;10752;11008;13312;15616;15872;16128','521;523;524;771;773;774;2818;2819;2820;2821;2822;2823;3073;3073;3074;3075;3076;3077;3078;3079;3080;3081;3081;3329;3330;3330;3330;3331;3331;3332;3333;3334;3335;5633;5633;5634;5637;5638;5639;5640;5640;5889;5890;5891;8193;8194;8194;8196;8197;8450;8451;10753;10755;11009;11010;11012;13313;13315;15617;15619;15620;15621;15624;15624;15873;15876;15877;15878;15880;15882;16129;16130;16131;16132;775',0);
INSERT INTO `0_security_roles` VALUES (8,'AP Officer','AP Officer','512;768;2816;3072;3328;5376;5632;5888;8192;8448;10752;11008;13312;15616;15872;16128','257;258;259;260;521;523;524;769;770;771;772;773;774;2818;2819;2820;2821;2822;2823;3073;3074;3082;3076;3077;3078;3079;3080;3081;3329;3330;3331;3332;3333;3334;3335;5377;5633;5635;5640;5889;5890;5891;7937;7938;7939;7940;8193;8194;8196;8197;8449;8450;8451;10497;10753;10755;11009;11010;11012;13057;13313;13315;15617;15619;15620;15621;15624;15876;15877;15880;15882;16129;16130;16131;16132;775',0);
INSERT INTO `0_security_roles` VALUES (9,'Accountant','New Accountant','512;768;2816;3072;3328;5376;5632;5888;8192;8448;10752;11008;13312;15616;15872;16128','257;258;259;260;521;523;524;771;772;773;774;2818;2819;2820;2821;2822;2823;3073;3074;3075;3076;3077;3078;3079;3080;3081;3329;3330;3331;3332;3333;3334;3335;5377;5633;5634;5635;5637;5638;5639;5640;5889;5890;5891;7937;7938;7939;7940;8193;8194;8196;8197;8449;8450;8451;10497;10753;10755;11009;11010;11012;13313;13315;15617;15618;15619;15620;15621;15624;15873;15876;15877;15878;15880;15882;16129;16130;16131;16132;775',0);
INSERT INTO `0_security_roles` VALUES (10,'Sub Admin','Sub Admin','512;768;2816;3072;3328;5376;5632;5888;8192;8448;10752;11008;13312;15616;15872;16128','257;258;259;260;521;523;524;771;772;773;774;2818;2819;2820;2821;2822;2823;3073;3074;3082;3075;3076;3077;3078;3079;3080;3081;3329;3330;3331;3332;3333;3334;3335;5377;5633;5634;5635;5637;5638;5639;5640;5889;5890;5891;7937;7938;7939;7940;8193;8194;8196;8197;8449;8450;8451;10497;10753;10755;11009;11010;11012;13057;13313;13315;15617;15619;15620;15621;15624;15873;15874;15876;15877;15878;15879;15880;15882;16129;16130;16131;16132;775',0);
INSERT INTO `0_security_roles` VALUES (11,'Ventas (taller)','Cotizaciones, pedidos, notas de entrega, facturas ','512;768;2816;3072;3328;5632;5888;8192;8448;10752;11008;13312;15616;15872;16128','521;523;524;771;773;774;2818;2819;2820;2821;2822;2823;3073;3073;3074;3075;3076;3077;3078;3079;3080;3081;3081;3329;3330;3330;3330;3331;3331;3332;3333;3334;3335;5633;5633;5634;5637;5638;5639;5640;5640;5889;5890;5891;8193;8194;8194;8196;8197;8450;8451;10753;10755;11009;11010;11012;13313;13315;15617;15619;15620;15621;15624;15624;15873;15876;15877;15878;15880;15882;16129;16130;16131;16132;775;3082',0);
/*!40000 ALTER TABLE `0_security_roles` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_shippers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_shippers` (
  `shipper_id` int NOT NULL AUTO_INCREMENT,
  `shipper_name` varchar(60) NOT NULL DEFAULT '',
  `phone` varchar(30) NOT NULL DEFAULT '',
  `phone2` varchar(30) NOT NULL DEFAULT '',
  `contact` tinytext NOT NULL,
  `address` tinytext NOT NULL,
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`shipper_id`),
  UNIQUE KEY `name` (`shipper_name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_shippers` DISABLE KEYS */;
INSERT INTO `0_shippers` VALUES (1,'Retiro en bodega','','','','',0);
INSERT INTO `0_shippers` VALUES (2,'Transporte propio','','','','',0);
INSERT INTO `0_shippers` VALUES (3,'Courier externo','','','','',0);
/*!40000 ALTER TABLE `0_shippers` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_sql_trail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_sql_trail` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `sql` text NOT NULL,
  `result` tinyint(1) NOT NULL,
  `msg` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_sql_trail` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_sql_trail` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_stock_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_stock_category` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `description` varchar(60) NOT NULL DEFAULT '',
  `dflt_tax_type` int NOT NULL DEFAULT '1',
  `dflt_units` varchar(20) NOT NULL DEFAULT 'each',
  `dflt_mb_flag` char(1) NOT NULL DEFAULT 'B',
  `dflt_sales_act` varchar(15) NOT NULL DEFAULT '',
  `dflt_cogs_act` varchar(15) NOT NULL DEFAULT '',
  `dflt_inventory_act` varchar(15) NOT NULL DEFAULT '',
  `dflt_adjustment_act` varchar(15) NOT NULL DEFAULT '',
  `dflt_wip_act` varchar(15) NOT NULL DEFAULT '',
  `dflt_dim1` int DEFAULT NULL,
  `dflt_dim2` int DEFAULT NULL,
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  `dflt_no_sale` tinyint(1) NOT NULL DEFAULT '0',
  `dflt_no_purchase` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `description` (`description`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_stock_category` DISABLE KEYS */;
INSERT INTO `0_stock_category` VALUES (1,'Equipos',1,'und','B','4010','5010','1510','5040','1530',0,0,0,0,0);
INSERT INTO `0_stock_category` VALUES (2,'Suministros',1,'und','B','4010','5010','1510','5040','1530',0,0,0,0,0);
INSERT INTO `0_stock_category` VALUES (3,'Libros',2,'und','B','4010','5010','1510','5040','1530',0,0,0,0,0);
INSERT INTO `0_stock_category` VALUES (4,'Servicios',1,'hr','D','4010','5010','1510','5040','1530',0,0,0,0,0);
/*!40000 ALTER TABLE `0_stock_category` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_stock_fa_class`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_stock_fa_class` (
  `fa_class_id` varchar(20) NOT NULL DEFAULT '',
  `parent_id` varchar(20) NOT NULL DEFAULT '',
  `description` varchar(200) NOT NULL DEFAULT '',
  `long_description` tinytext NOT NULL,
  `depreciation_rate` double NOT NULL DEFAULT '0',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`fa_class_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_stock_fa_class` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_stock_fa_class` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_stock_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_stock_master` (
  `stock_id` varchar(20) NOT NULL DEFAULT '',
  `category_id` int NOT NULL DEFAULT '0',
  `tax_type_id` int NOT NULL DEFAULT '0',
  `description` varchar(200) NOT NULL DEFAULT '',
  `long_description` tinytext NOT NULL,
  `units` varchar(20) NOT NULL DEFAULT 'each',
  `mb_flag` char(1) NOT NULL DEFAULT 'B',
  `sales_account` varchar(15) NOT NULL DEFAULT '',
  `cogs_account` varchar(15) NOT NULL DEFAULT '',
  `inventory_account` varchar(15) NOT NULL DEFAULT '',
  `adjustment_account` varchar(15) NOT NULL DEFAULT '',
  `wip_account` varchar(15) NOT NULL DEFAULT '',
  `dimension_id` int DEFAULT NULL,
  `dimension2_id` int DEFAULT NULL,
  `purchase_cost` double NOT NULL DEFAULT '0',
  `material_cost` double NOT NULL DEFAULT '0',
  `labour_cost` double NOT NULL DEFAULT '0',
  `overhead_cost` double NOT NULL DEFAULT '0',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  `no_sale` tinyint(1) NOT NULL DEFAULT '0',
  `no_purchase` tinyint(1) NOT NULL DEFAULT '0',
  `editable` tinyint(1) NOT NULL DEFAULT '0',
  `depreciation_method` char(1) NOT NULL DEFAULT 'S',
  `depreciation_rate` double NOT NULL DEFAULT '0',
  `depreciation_factor` double NOT NULL DEFAULT '1',
  `depreciation_start` date NOT NULL DEFAULT '0000-00-00',
  `depreciation_date` date NOT NULL DEFAULT '0000-00-00',
  `fa_class_id` varchar(20) NOT NULL DEFAULT '',
  PRIMARY KEY (`stock_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_stock_master` DISABLE KEYS */;
INSERT INTO `0_stock_master` VALUES ('CAB-HDMI',2,1,'Cable HDMI 2 m','','und','B','4010','5010','1510','5040','1530',0,0,2.4,2.4,0,0,0,0,0,0,'S',0,1,'0000-00-00','0000-00-00','');
INSERT INTO `0_stock_master` VALUES ('IMP-LAS',1,1,'Impresora láser monocromática','','und','B','4010','5010','1510','5040','1530',0,0,170,170,0,0,0,0,0,0,'S',0,1,'0000-00-00','0000-00-00','');
INSERT INTO `0_stock_master` VALUES ('LAP-14',1,1,'Laptop 14&quot; Core i5 16GB','','und','B','4010','5010','1510','5040','1530',0,0,620,620,0,0,0,0,0,0,'S',0,1,'0000-00-00','0000-00-00','');
INSERT INTO `0_stock_master` VALUES ('LIB-CONT',3,2,'Libro: Contabilidad básica','','und','B','4010','5010','1510','5040','1530',0,0,11,11,0,0,0,0,0,0,'S',0,1,'0000-00-00','0000-00-00','');
INSERT INTO `0_stock_master` VALUES ('MON-24',1,1,'Monitor 24&quot; IPS','','und','B','4010','5010','1510','5040','1530',0,0,120,120,0,0,0,0,0,0,'S',0,1,'0000-00-00','0000-00-00','');
INSERT INTO `0_stock_master` VALUES ('MOU-INAL',2,1,'Mouse inalámbrico','','und','B','4010','5010','1510','5040','1530',0,0,5.5,5.5,0,0,0,0,0,0,'S',0,1,'0000-00-00','0000-00-00','');
INSERT INTO `0_stock_master` VALUES ('PAP-A4',2,1,'Papel bond A4 75 g','','resma','B','4010','5010','1510','5040','1530',0,0,3.1,3.1,0,0,0,0,0,0,'S',0,1,'0000-00-00','0000-00-00','');
INSERT INTO `0_stock_master` VALUES ('SRV-INST',4,1,'Servicio de instalación','','hr','D','4010','5010','1510','5040','1530',0,0,0,0,0,0,0,0,0,0,'S',0,1,'0000-00-00','0000-00-00','');
INSERT INTO `0_stock_master` VALUES ('TEC-USB',2,1,'Teclado USB en español','','und','B','4010','5010','1510','5040','1530',0,0,7,7,0,0,0,0,0,0,'S',0,1,'0000-00-00','0000-00-00','');
INSERT INTO `0_stock_master` VALUES ('TON-85A',2,1,'Tóner compatible 85A','','und','B','4010','5010','1510','5040','1530',0,0,18,18,0,0,0,0,0,0,'S',0,1,'0000-00-00','0000-00-00','');
/*!40000 ALTER TABLE `0_stock_master` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_stock_moves`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_stock_moves` (
  `trans_id` int NOT NULL AUTO_INCREMENT,
  `trans_no` int NOT NULL DEFAULT '0',
  `stock_id` char(20) NOT NULL DEFAULT '',
  `type` smallint NOT NULL DEFAULT '0',
  `loc_code` char(5) NOT NULL DEFAULT '',
  `tran_date` date NOT NULL DEFAULT '0000-00-00',
  `price` double NOT NULL DEFAULT '0',
  `reference` char(40) NOT NULL DEFAULT '',
  `qty` double NOT NULL DEFAULT '1',
  `standard_cost` double NOT NULL DEFAULT '0',
  PRIMARY KEY (`trans_id`),
  KEY `type` (`type`,`trans_no`),
  KEY `Move` (`stock_id`,`loc_code`,`tran_date`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_stock_moves` DISABLE KEYS */;
INSERT INTO `0_stock_moves` VALUES (1,1,'LAP-14',17,'DEF','2026-11-03',0,'AJ-00001',20,620);
INSERT INTO `0_stock_moves` VALUES (2,1,'MON-24',17,'DEF','2026-11-03',0,'AJ-00001',30,120);
INSERT INTO `0_stock_moves` VALUES (3,1,'IMP-LAS',17,'DEF','2026-11-03',0,'AJ-00001',4,170);
INSERT INTO `0_stock_moves` VALUES (4,1,'TEC-USB',17,'DEF','2026-11-03',0,'AJ-00001',100,7);
INSERT INTO `0_stock_moves` VALUES (5,1,'MOU-INAL',17,'DEF','2026-11-03',0,'AJ-00001',100,5.5);
INSERT INTO `0_stock_moves` VALUES (6,1,'TON-85A',17,'DEF','2026-11-03',0,'AJ-00001',60,18);
INSERT INTO `0_stock_moves` VALUES (7,1,'PAP-A4',17,'DEF','2026-11-03',0,'AJ-00001',500,3.1);
INSERT INTO `0_stock_moves` VALUES (8,1,'CAB-HDMI',17,'DEF','2026-11-03',0,'AJ-00001',80,2.4);
INSERT INTO `0_stock_moves` VALUES (9,1,'LIB-CONT',17,'DEF','2026-11-03',0,'AJ-00001',40,11);
INSERT INTO `0_stock_moves` VALUES (10,1,'LAP-14',13,'DEF','2026-11-10',879.75,'NE-000001',-2,620);
INSERT INTO `0_stock_moves` VALUES (11,1,'MON-24',13,'DEF','2026-11-10',196.55,'NE-000001',-2,120);
INSERT INTO `0_stock_moves` VALUES (12,1,'CAB-HDMI',13,'DEF','2026-11-10',7.04,'NE-000001',-4,2.4);
INSERT INTO `0_stock_moves` VALUES (13,2,'TON-85A',13,'DEF','2026-11-13',39.235,'NE-000002',-20,18);
INSERT INTO `0_stock_moves` VALUES (14,2,'PAP-A4',13,'DEF','2026-11-13',4.6645,'NE-000002',-60,3.1);
INSERT INTO `0_stock_moves` VALUES (15,2,'TEC-USB',13,'DEF','2026-11-13',14.2595,'NE-000002',-15,7);
INSERT INTO `0_stock_moves` VALUES (16,3,'LIB-CONT',13,'DEF','2026-11-18',18,'auto',-2,11);
INSERT INTO `0_stock_moves` VALUES (17,3,'PAP-A4',13,'DEF','2026-11-18',5.46,'auto',-3,3.1);
INSERT INTO `0_stock_moves` VALUES (18,3,'MOU-INAL',13,'DEF','2026-11-18',14.94,'auto',-1,5.5);
INSERT INTO `0_stock_moves` VALUES (19,4,'MON-24',13,'DEF','2026-11-20',218.39,'auto',-1,120);
INSERT INTO `0_stock_moves` VALUES (20,4,'SRV-INST',13,'DEF','2026-11-20',28.75,'auto',-2,0);
/*!40000 ALTER TABLE `0_stock_moves` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_supp_allocations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_supp_allocations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `person_id` int DEFAULT NULL,
  `amt` double unsigned DEFAULT NULL,
  `date_alloc` date NOT NULL DEFAULT '0000-00-00',
  `trans_no_from` int DEFAULT NULL,
  `trans_type_from` int DEFAULT NULL,
  `trans_no_to` int DEFAULT NULL,
  `trans_type_to` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `trans_type_from` (`person_id`,`trans_type_from`,`trans_no_from`,`trans_type_to`,`trans_no_to`),
  KEY `From` (`trans_type_from`,`trans_no_from`),
  KEY `To` (`trans_type_to`,`trans_no_to`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_supp_allocations` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_supp_allocations` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_supp_invoice_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_supp_invoice_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `supp_trans_no` int DEFAULT NULL,
  `supp_trans_type` int DEFAULT NULL,
  `gl_code` varchar(15) NOT NULL DEFAULT '',
  `grn_item_id` int DEFAULT NULL,
  `po_detail_item_id` int DEFAULT NULL,
  `stock_id` varchar(20) NOT NULL DEFAULT '',
  `description` tinytext,
  `quantity` double NOT NULL DEFAULT '0',
  `unit_price` double NOT NULL DEFAULT '0',
  `unit_tax` double NOT NULL DEFAULT '0',
  `memo_` tinytext,
  `dimension_id` int NOT NULL DEFAULT '0',
  `dimension2_id` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `Transaction` (`supp_trans_type`,`supp_trans_no`,`stock_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_supp_invoice_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_supp_invoice_items` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_supp_trans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_supp_trans` (
  `trans_no` int unsigned NOT NULL DEFAULT '0',
  `type` smallint unsigned NOT NULL DEFAULT '0',
  `supplier_id` int unsigned NOT NULL,
  `reference` tinytext NOT NULL,
  `supp_reference` varchar(60) NOT NULL DEFAULT '',
  `tran_date` date NOT NULL DEFAULT '0000-00-00',
  `due_date` date NOT NULL DEFAULT '0000-00-00',
  `ov_amount` double NOT NULL DEFAULT '0',
  `ov_discount` double NOT NULL DEFAULT '0',
  `ov_gst` double NOT NULL DEFAULT '0',
  `rate` double NOT NULL DEFAULT '1',
  `alloc` double NOT NULL DEFAULT '0',
  `tax_included` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`type`,`trans_no`,`supplier_id`),
  KEY `supplier_id` (`supplier_id`),
  KEY `tran_date` (`tran_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_supp_trans` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_supp_trans` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_suppliers` (
  `supplier_id` int NOT NULL AUTO_INCREMENT,
  `supp_name` varchar(60) NOT NULL DEFAULT '',
  `supp_ref` varchar(30) NOT NULL DEFAULT '',
  `address` tinytext NOT NULL,
  `supp_address` tinytext NOT NULL,
  `gst_no` varchar(25) NOT NULL DEFAULT '',
  `contact` varchar(60) NOT NULL DEFAULT '',
  `supp_account_no` varchar(40) NOT NULL DEFAULT '',
  `website` varchar(100) NOT NULL DEFAULT '',
  `bank_account` varchar(60) NOT NULL DEFAULT '',
  `curr_code` char(3) DEFAULT NULL,
  `payment_terms` int DEFAULT NULL,
  `tax_included` tinyint(1) NOT NULL DEFAULT '0',
  `dimension_id` int DEFAULT '0',
  `dimension2_id` int DEFAULT '0',
  `tax_group_id` int DEFAULT NULL,
  `credit_limit` double NOT NULL DEFAULT '0',
  `purchase_account` varchar(15) NOT NULL DEFAULT '',
  `payable_account` varchar(15) NOT NULL DEFAULT '',
  `payment_discount_account` varchar(15) NOT NULL DEFAULT '',
  `notes` tinytext NOT NULL,
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`supplier_id`),
  KEY `supp_ref` (`supp_ref`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_suppliers` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_suppliers` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_sys_prefs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_sys_prefs` (
  `name` varchar(35) NOT NULL DEFAULT '',
  `category` varchar(30) DEFAULT NULL,
  `type` varchar(20) NOT NULL DEFAULT '',
  `length` smallint DEFAULT NULL,
  `value` text NOT NULL,
  PRIMARY KEY (`name`),
  KEY `category` (`category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_sys_prefs` DISABLE KEYS */;
INSERT INTO `0_sys_prefs` VALUES ('accounts_alpha','glsetup.general','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('accumulate_shipping','glsetup.customer','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('add_pct','setup.company','int',5,'-1');
INSERT INTO `0_sys_prefs` VALUES ('allow_negative_prices','glsetup.inventory','tinyint',1,'1');
INSERT INTO `0_sys_prefs` VALUES ('allow_negative_stock','glsetup.inventory','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('alternative_tax_include_on_docs','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('auto_curr_reval','setup.company','smallint',6,'1');
INSERT INTO `0_sys_prefs` VALUES ('bank_charge_act','glsetup.general','varchar',15,'5690');
INSERT INTO `0_sys_prefs` VALUES ('barcodes_on_stock','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('base_sales','setup.company','int',11,'1');
INSERT INTO `0_sys_prefs` VALUES ('bcc_email','setup.company','varchar',100,'');
INSERT INTO `0_sys_prefs` VALUES ('company_logo_on_views','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('company_logo_report','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('coy_logo','setup.company','varchar',100,'');
INSERT INTO `0_sys_prefs` VALUES ('coy_name','setup.company','varchar',60,'Comercial Andina S.A. (datos ficticios)');
INSERT INTO `0_sys_prefs` VALUES ('coy_no','setup.company','varchar',25,'0999999999001');
INSERT INTO `0_sys_prefs` VALUES ('creditors_act','glsetup.purchase','varchar',15,'2100');
INSERT INTO `0_sys_prefs` VALUES ('curr_default','setup.company','char',3,'USD');
INSERT INTO `0_sys_prefs` VALUES ('debtors_act','glsetup.sales','varchar',15,'1200');
INSERT INTO `0_sys_prefs` VALUES ('default_adj_act','glsetup.items','varchar',15,'5040');
INSERT INTO `0_sys_prefs` VALUES ('default_cogs_act','glsetup.items','varchar',15,'5010');
INSERT INTO `0_sys_prefs` VALUES ('default_credit_limit','glsetup.customer','int',11,'1000');
INSERT INTO `0_sys_prefs` VALUES ('default_delivery_required','glsetup.sales','smallint',6,'1');
INSERT INTO `0_sys_prefs` VALUES ('default_dim_required','glsetup.dims','int',11,'20');
INSERT INTO `0_sys_prefs` VALUES ('default_inv_sales_act','glsetup.items','varchar',15,'4010');
INSERT INTO `0_sys_prefs` VALUES ('default_inventory_act','glsetup.items','varchar',15,'1510');
INSERT INTO `0_sys_prefs` VALUES ('default_loss_on_asset_disposal_act','glsetup.items','varchar',15,'5660');
INSERT INTO `0_sys_prefs` VALUES ('default_prompt_payment_act','glsetup.sales','varchar',15,'4500');
INSERT INTO `0_sys_prefs` VALUES ('default_quote_valid_days','glsetup.sales','smallint',6,'15');
INSERT INTO `0_sys_prefs` VALUES ('default_receival_required','glsetup.purchase','smallint',6,'10');
INSERT INTO `0_sys_prefs` VALUES ('default_sales_act','glsetup.sales','varchar',15,'4010');
INSERT INTO `0_sys_prefs` VALUES ('default_sales_discount_act','glsetup.sales','varchar',15,'4510');
INSERT INTO `0_sys_prefs` VALUES ('default_wip_act','glsetup.items','varchar',15,'1530');
INSERT INTO `0_sys_prefs` VALUES ('default_workorder_required','glsetup.manuf','int',11,'20');
INSERT INTO `0_sys_prefs` VALUES ('deferred_income_act','glsetup.sales','varchar',15,'2105');
INSERT INTO `0_sys_prefs` VALUES ('depreciation_period','glsetup.company','tinyint',1,'1');
INSERT INTO `0_sys_prefs` VALUES ('dim_on_recurrent_invoice','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('domicile','setup.company','varchar',55,'Guayaquil');
INSERT INTO `0_sys_prefs` VALUES ('email','setup.company','varchar',100,'ventas@comercial-andina.example');
INSERT INTO `0_sys_prefs` VALUES ('exchange_diff_act','glsetup.general','varchar',15,'4450');
INSERT INTO `0_sys_prefs` VALUES ('f_year','setup.company','int',11,'2');
INSERT INTO `0_sys_prefs` VALUES ('fax','setup.company','varchar',30,'');
INSERT INTO `0_sys_prefs` VALUES ('freight_act','glsetup.customer','varchar',15,'4430');
INSERT INTO `0_sys_prefs` VALUES ('gl_closing_date','setup.closing_date','date',8,'');
INSERT INTO `0_sys_prefs` VALUES ('grn_clearing_act','glsetup.purchase','varchar',15,'1550');
INSERT INTO `0_sys_prefs` VALUES ('gst_no','setup.company','varchar',25,'0999999999001');
INSERT INTO `0_sys_prefs` VALUES ('legal_text','glsetup.customer','tinytext',0,'');
INSERT INTO `0_sys_prefs` VALUES ('loc_notification','glsetup.inventory','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('login_tout','setup.company','smallint',6,'600');
INSERT INTO `0_sys_prefs` VALUES ('long_description_invoice','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('max_days_in_docs','setup.company','smallint',5,'180');
INSERT INTO `0_sys_prefs` VALUES ('no_customer_list','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('no_item_list','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('no_supplier_list','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('no_zero_lines_amount','glsetup.sales','tinyint',1,'1');
INSERT INTO `0_sys_prefs` VALUES ('past_due_days','glsetup.general','int',11,'30');
INSERT INTO `0_sys_prefs` VALUES ('phone','setup.company','varchar',30,'04-000-0000');
INSERT INTO `0_sys_prefs` VALUES ('po_over_charge','glsetup.purchase','int',11,'10');
INSERT INTO `0_sys_prefs` VALUES ('po_over_receive','glsetup.purchase','int',11,'10');
INSERT INTO `0_sys_prefs` VALUES ('postal_address','setup.company','tinytext',0,'Av. de los Ficticios 123 y Calle Inventada\nGuayaquil, Ecuador');
INSERT INTO `0_sys_prefs` VALUES ('print_dialog_direct','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('print_invoice_no','glsetup.sales','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('print_item_images_on_quote','glsetup.inventory','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('profit_loss_year_act','glsetup.general','varchar',15,'9990');
INSERT INTO `0_sys_prefs` VALUES ('pyt_discount_act','glsetup.purchase','varchar',15,'5060');
INSERT INTO `0_sys_prefs` VALUES ('ref_no_auto_increase','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('retained_earnings_act','glsetup.general','varchar',15,'3590');
INSERT INTO `0_sys_prefs` VALUES ('round_to','setup.company','int',5,'1');
INSERT INTO `0_sys_prefs` VALUES ('shortname_name_in_list','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('show_po_item_codes','glsetup.purchase','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('suppress_tax_rates','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('tax_algorithm','glsetup.customer','tinyint',1,'1');
INSERT INTO `0_sys_prefs` VALUES ('tax_last','setup.company','int',11,'1');
INSERT INTO `0_sys_prefs` VALUES ('tax_prd','setup.company','int',11,'1');
INSERT INTO `0_sys_prefs` VALUES ('time_zone','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('use_dimension','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('use_fixed_assets','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('use_manufacturing','setup.company','tinyint',1,'0');
INSERT INTO `0_sys_prefs` VALUES ('version_id','system','varchar',11,'2.4.1');
/*!40000 ALTER TABLE `0_sys_prefs` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_tag_associations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_tag_associations` (
  `record_id` varchar(15) NOT NULL,
  `tag_id` int NOT NULL,
  PRIMARY KEY (`record_id`,`tag_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_tag_associations` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_tag_associations` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_tags` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` smallint NOT NULL,
  `name` varchar(30) NOT NULL,
  `description` varchar(60) DEFAULT NULL,
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `type` (`type`,`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_tags` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_tags` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_tax_group_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_tax_group_items` (
  `tax_group_id` int NOT NULL DEFAULT '0',
  `tax_type_id` int NOT NULL DEFAULT '0',
  `tax_shipping` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`tax_group_id`,`tax_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_tax_group_items` DISABLE KEYS */;
INSERT INTO `0_tax_group_items` VALUES (1,1,1);
/*!40000 ALTER TABLE `0_tax_group_items` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_tax_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_tax_groups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(60) NOT NULL DEFAULT '',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_tax_groups` DISABLE KEYS */;
INSERT INTO `0_tax_groups` VALUES (1,'IVA 15%',0);
INSERT INTO `0_tax_groups` VALUES (2,'IVA 0% (exento)',0);
/*!40000 ALTER TABLE `0_tax_groups` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_tax_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_tax_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rate` double NOT NULL DEFAULT '0',
  `sales_gl_code` varchar(15) NOT NULL DEFAULT '',
  `purchasing_gl_code` varchar(15) NOT NULL DEFAULT '',
  `name` varchar(60) NOT NULL DEFAULT '',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_tax_types` DISABLE KEYS */;
INSERT INTO `0_tax_types` VALUES (1,15,'2150','2150','IVA 15%',0);
/*!40000 ALTER TABLE `0_tax_types` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_trans_tax_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_trans_tax_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `trans_type` smallint DEFAULT NULL,
  `trans_no` int DEFAULT NULL,
  `tran_date` date NOT NULL,
  `tax_type_id` int NOT NULL DEFAULT '0',
  `rate` double NOT NULL DEFAULT '0',
  `ex_rate` double NOT NULL DEFAULT '1',
  `included_in_price` tinyint(1) NOT NULL DEFAULT '0',
  `net_amount` double NOT NULL DEFAULT '0',
  `amount` double NOT NULL DEFAULT '0',
  `memo` tinytext,
  `reg_type` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Type_and_Number` (`trans_type`,`trans_no`),
  KEY `tran_date` (`tran_date`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_trans_tax_details` DISABLE KEYS */;
INSERT INTO `0_trans_tax_details` VALUES (1,13,1,'2026-11-10',1,15,1,0,2180.76,327.11,'NE-000001',NULL);
INSERT INTO `0_trans_tax_details` VALUES (2,10,1,'2026-11-10',1,15,1,0,2180.76,327.11,'001-001-000000001',0);
INSERT INTO `0_trans_tax_details` VALUES (3,13,2,'2026-11-13',1,15,1,0,1278.46,191.77,'NE-000002',NULL);
INSERT INTO `0_trans_tax_details` VALUES (4,10,2,'2026-11-13',1,15,1,0,1278.46,191.77,'001-001-000000002',0);
INSERT INTO `0_trans_tax_details` VALUES (5,13,3,'2026-11-18',1,15,1,1,27.23,4.08,'auto',NULL);
INSERT INTO `0_trans_tax_details` VALUES (6,13,3,'2026-11-18',0,0,1,1,36,0,'auto',NULL);
INSERT INTO `0_trans_tax_details` VALUES (7,10,3,'2026-11-18',1,15,1,1,27.23,4.08,'001-001-000000003',0);
INSERT INTO `0_trans_tax_details` VALUES (8,10,3,'2026-11-18',0,0,1,1,36,0,'001-001-000000003',0);
INSERT INTO `0_trans_tax_details` VALUES (9,13,4,'2026-11-20',0,0,1,1,275.89,0,'auto',NULL);
INSERT INTO `0_trans_tax_details` VALUES (10,10,4,'2026-11-20',0,0,1,1,275.89,0,'001-001-000000004',0);
/*!40000 ALTER TABLE `0_trans_tax_details` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_useronline`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_useronline` (
  `id` int NOT NULL AUTO_INCREMENT,
  `timestamp` int NOT NULL DEFAULT '0',
  `ip` varchar(40) NOT NULL DEFAULT '',
  `file` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `timestamp` (`timestamp`),
  KEY `ip` (`ip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_useronline` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_useronline` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_users` (
  `id` smallint NOT NULL AUTO_INCREMENT,
  `user_id` varchar(60) NOT NULL DEFAULT '',
  `password` varchar(100) NOT NULL DEFAULT '',
  `real_name` varchar(100) NOT NULL DEFAULT '',
  `role_id` int NOT NULL DEFAULT '1',
  `phone` varchar(30) NOT NULL DEFAULT '',
  `email` varchar(100) DEFAULT NULL,
  `language` varchar(20) DEFAULT NULL,
  `date_format` tinyint(1) NOT NULL DEFAULT '0',
  `date_sep` tinyint(1) NOT NULL DEFAULT '0',
  `tho_sep` tinyint(1) NOT NULL DEFAULT '0',
  `dec_sep` tinyint(1) NOT NULL DEFAULT '0',
  `theme` varchar(20) NOT NULL DEFAULT 'default',
  `page_size` varchar(20) NOT NULL DEFAULT 'A4',
  `prices_dec` smallint NOT NULL DEFAULT '2',
  `qty_dec` smallint NOT NULL DEFAULT '2',
  `rates_dec` smallint NOT NULL DEFAULT '4',
  `percent_dec` smallint NOT NULL DEFAULT '1',
  `show_gl` tinyint(1) NOT NULL DEFAULT '1',
  `show_codes` tinyint(1) NOT NULL DEFAULT '0',
  `show_hints` tinyint(1) NOT NULL DEFAULT '0',
  `last_visit_date` datetime DEFAULT NULL,
  `query_size` tinyint unsigned NOT NULL DEFAULT '10',
  `graphic_links` tinyint(1) DEFAULT '1',
  `pos` smallint DEFAULT '1',
  `print_profile` varchar(30) NOT NULL DEFAULT '',
  `rep_popup` tinyint(1) DEFAULT '1',
  `sticky_doc_date` tinyint(1) DEFAULT '0',
  `startup_tab` varchar(20) NOT NULL DEFAULT '',
  `transaction_days` smallint NOT NULL DEFAULT '30',
  `save_report_selections` smallint NOT NULL DEFAULT '0',
  `use_date_picker` tinyint(1) NOT NULL DEFAULT '1',
  `def_print_destination` tinyint(1) NOT NULL DEFAULT '0',
  `def_print_orientation` tinyint(1) NOT NULL DEFAULT '0',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_users` DISABLE KEYS */;
INSERT INTO `0_users` VALUES (1,'admin','','Administrador',2,'','admin@comercial-andina.example','es_CL',1,0,0,0,'default','A4',2,2,4,1,1,0,0,NULL,10,1,1,'1',1,0,'orders',30,0,1,0,0,0);
INSERT INTO `0_users` VALUES (2,'alumno','','Alumno del taller',11,'','alumno@comercial-andina.example','es_CL',1,0,0,0,'default','A4',2,2,4,1,1,0,0,NULL,10,1,1,'',1,0,'orders',30,0,1,0,0,1);
/*!40000 ALTER TABLE `0_users` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_voided`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_voided` (
  `type` int NOT NULL DEFAULT '0',
  `id` int NOT NULL DEFAULT '0',
  `date_` date NOT NULL DEFAULT '0000-00-00',
  `memo_` tinytext NOT NULL,
  UNIQUE KEY `id` (`type`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_voided` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_voided` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_wo_costing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_wo_costing` (
  `id` int NOT NULL AUTO_INCREMENT,
  `workorder_id` int NOT NULL DEFAULT '0',
  `cost_type` tinyint(1) NOT NULL DEFAULT '0',
  `trans_type` int NOT NULL DEFAULT '0',
  `trans_no` int NOT NULL DEFAULT '0',
  `factor` double NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_wo_costing` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_wo_costing` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_wo_issue_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_wo_issue_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `stock_id` varchar(40) DEFAULT NULL,
  `issue_id` int DEFAULT NULL,
  `qty_issued` double DEFAULT NULL,
  `unit_cost` double NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_wo_issue_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_wo_issue_items` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_wo_issues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_wo_issues` (
  `issue_no` int NOT NULL AUTO_INCREMENT,
  `workorder_id` int NOT NULL DEFAULT '0',
  `reference` varchar(100) DEFAULT NULL,
  `issue_date` date DEFAULT NULL,
  `loc_code` varchar(5) DEFAULT NULL,
  `workcentre_id` int DEFAULT NULL,
  PRIMARY KEY (`issue_no`),
  KEY `workorder_id` (`workorder_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_wo_issues` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_wo_issues` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_wo_manufacture`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_wo_manufacture` (
  `id` int NOT NULL AUTO_INCREMENT,
  `reference` varchar(100) DEFAULT NULL,
  `workorder_id` int NOT NULL DEFAULT '0',
  `quantity` double NOT NULL DEFAULT '0',
  `date_` date NOT NULL DEFAULT '0000-00-00',
  PRIMARY KEY (`id`),
  KEY `workorder_id` (`workorder_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_wo_manufacture` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_wo_manufacture` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_wo_requirements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_wo_requirements` (
  `id` int NOT NULL AUTO_INCREMENT,
  `workorder_id` int NOT NULL DEFAULT '0',
  `stock_id` char(20) NOT NULL DEFAULT '',
  `workcentre` int NOT NULL DEFAULT '0',
  `units_req` double NOT NULL DEFAULT '1',
  `unit_cost` double NOT NULL DEFAULT '0',
  `loc_code` char(5) NOT NULL DEFAULT '',
  `units_issued` double NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `workorder_id` (`workorder_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_wo_requirements` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_wo_requirements` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_workcentres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_workcentres` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` char(40) NOT NULL DEFAULT '',
  `description` char(50) NOT NULL DEFAULT '',
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_workcentres` DISABLE KEYS */;
INSERT INTO `0_workcentres` VALUES (1,'Work Centre','',0);
/*!40000 ALTER TABLE `0_workcentres` ENABLE KEYS */;
DROP TABLE IF EXISTS `0_workorders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `0_workorders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `wo_ref` varchar(60) NOT NULL DEFAULT '',
  `loc_code` varchar(5) NOT NULL DEFAULT '',
  `units_reqd` double NOT NULL DEFAULT '1',
  `stock_id` varchar(20) NOT NULL DEFAULT '',
  `date_` date NOT NULL DEFAULT '0000-00-00',
  `type` tinyint NOT NULL DEFAULT '0',
  `required_by` date NOT NULL DEFAULT '0000-00-00',
  `released_date` date NOT NULL DEFAULT '0000-00-00',
  `units_issued` double NOT NULL DEFAULT '0',
  `closed` tinyint(1) NOT NULL DEFAULT '0',
  `released` tinyint(1) NOT NULL DEFAULT '0',
  `additional_costs` double NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `wo_ref` (`wo_ref`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `0_workorders` DISABLE KEYS */;
/*!40000 ALTER TABLE `0_workorders` ENABLE KEYS */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

