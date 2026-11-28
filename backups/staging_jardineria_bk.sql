-- MariaDB dump 10.19  Distrib 10.11.14-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: staging_jardineria
-- ------------------------------------------------------
-- Server version	10.11.14-MariaDB-0ubuntu0.24.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `staging_jardineria`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `staging_jardineria` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `staging_jardineria`;

--
-- Table structure for table `stg_categoria_producto`
--

DROP TABLE IF EXISTS `stg_categoria_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_categoria_producto` (
  `id_categoria` int(11) DEFAULT NULL,
  `desc_categoria` varchar(50) DEFAULT NULL,
  `fecha_carga` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_categoria_producto`
--

LOCK TABLES `stg_categoria_producto` WRITE;
/*!40000 ALTER TABLE `stg_categoria_producto` DISABLE KEYS */;
INSERT INTO `stg_categoria_producto` VALUES
(1,'Herbaceas','2026-11-10 15:36:07'),
(2,'Herramientas','2026-11-10 15:36:07'),
(3,'Aromáticas','2026-11-10 15:36:07'),
(4,'Frutales','2026-11-10 15:36:07'),
(5,'Ornamentales','2026-11-10 15:36:07');
/*!40000 ALTER TABLE `stg_categoria_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_cliente`
--

DROP TABLE IF EXISTS `stg_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_cliente` (
  `id_cliente` int(11) DEFAULT NULL,
  `nombre_cliente` varchar(50) DEFAULT NULL,
  `nombre_contacto` varchar(30) DEFAULT NULL,
  `apellido_contacto` varchar(30) DEFAULT NULL,
  `linea_direccion1` varchar(50) DEFAULT NULL,
  `linea_direccion2` varchar(50) DEFAULT NULL,
  `ciudad` varchar(50) DEFAULT NULL,
  `region` varchar(50) DEFAULT NULL,
  `pais` varchar(50) DEFAULT NULL,
  `id_empleado_rep_ventas` int(11) DEFAULT NULL,
  `limite_credito` decimal(15,2) DEFAULT NULL,
  `fecha_carga` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_cliente`
--

LOCK TABLES `stg_cliente` WRITE;
/*!40000 ALTER TABLE `stg_cliente` DISABLE KEYS */;
INSERT INTO `stg_cliente` VALUES
(1,'GoldFish Garden','Daniel G','GoldFish','False Street 52 2 A',NULL,'San Francisco',NULL,'USA',19,3000.00,'2026-11-10 15:36:07'),
(2,'Gardening Associates','Anne','Wright','Wall-e Avenue',NULL,'Miami','Miami','USA',19,6000.00,'2026-11-10 15:36:07'),
(3,'Gerudo Valley','Link','Flaute','Oaks Avenue nº22',NULL,'New York',NULL,'USA',22,12000.00,'2026-11-10 15:36:07'),
(4,'Tendo Garden','Akane','Tendo','Null Street nº69',NULL,'Miami',NULL,'USA',22,600000.00,'2026-11-10 15:36:07'),
(5,'Lasas S.A.','Antonio','Lasas','C/Leganes 15',NULL,'Fuenlabrada','Madrid','Spain',8,154310.00,'2026-11-10 15:36:07'),
(6,'Beragua','Jose','Bermejo','C/pintor segundo','Getafe','Madrid','Madrid','Spain',11,20000.00,'2026-11-10 15:36:07'),
(7,'Club Golf Puerta del hierro','Paco','Lopez','C/sinesio delgado','Madrid','Madrid','Madrid','Spain',11,40000.00,'2026-11-10 15:36:07'),
(8,'Naturagua','Guillermo','Rengifo','C/majadahonda','Boadilla','Madrid','Madrid','Spain',11,32000.00,'2026-11-10 15:36:07'),
(9,'DaraDistribuciones','David','Serrano','C/azores','Fuenlabrada','Madrid','Madrid','Spain',11,50000.00,'2026-11-10 15:36:07'),
(10,'Madrileña de riegos','Jose','Tacaño','C/Lagañas','Fuenlabrada','Madrid','Madrid','Spain',11,20000.00,'2026-11-10 15:36:07'),
(11,'Lasas S.A.','Antonio','Lasas','C/Leganes 15',NULL,'Fuenlabrada','Madrid','Spain',8,154310.00,'2026-11-10 15:36:07'),
(12,'Camunas Jardines S.L.','Pedro','Camunas','C/Virgenes 45','C/Princesas 2 1ºB','San Lorenzo del Escorial','Madrid','Spain',8,16481.00,'2026-11-10 15:36:07'),
(13,'Dardena S.A.','Juan','Rodriguez','C/Nueva York 74',NULL,'Madrid','Madrid','Spain',8,321000.00,'2026-11-10 15:36:07'),
(14,'Jardin de Flores','Javier','Villar','C/ Oña 34',NULL,'Madrid','Madrid','Spain',30,40000.00,'2026-11-10 15:36:07'),
(15,'Flores Marivi','Maria','Rodriguez','C/Leganes24',NULL,'Fuenlabrada','Madrid','Spain',5,1500.00,'2026-11-10 15:36:07'),
(16,'Flowers, S.A','Beatriz','Fernandez','C/Luis Salquillo4',NULL,'Montornes del valles','Barcelona','Spain',5,3500.00,'2026-11-10 15:36:07'),
(17,'Naturajardin','Victoria','Cruz','Plaza Magallón 15',NULL,'Madrid','Madrid','Spain',30,5050.00,'2026-11-10 15:36:07'),
(18,'Golf S.A.','Luis','Martinez','C/Estancado',NULL,'Santa cruz de Tenerife','Islas Canarias','Spain',12,30000.00,'2026-11-10 15:36:07'),
(19,'Americh Golf Management SL','Mario','Suarez','C/Letardo',NULL,'Barcelona','Cataluña','Spain',12,20000.00,'2026-11-10 15:36:07'),
(20,'Aloha','Cristian','Rodrigez','C/Roman 3',NULL,'Canarias','Canarias','Spain',12,50000.00,'2026-11-10 15:36:07'),
(21,'El Prat','Francisco','Camacho','Avenida Tibidabo',NULL,'Barcelona','Cataluña','Spain',12,30000.00,'2026-11-10 15:36:07'),
(22,'Sotogrande','Maria','Santillana','C/Paseo del Parque',NULL,'Sotogrande','Cadiz','Spain',12,60000.00,'2026-11-10 15:36:07'),
(23,'Vivero Humanes','Federico','Gomez','C/Miguel Echegaray 54',NULL,'Humanes','Madrid','Spain',30,7430.00,'2026-11-10 15:36:07'),
(24,'Fuenla City','Tony','Muñoz Mena','C/Callo 52',NULL,'Fuenlabrada','Madrid','Spain',5,4500.00,'2026-11-10 15:36:07'),
(25,'Jardines y Mansiones Cactus SL','Eva María','Sánchez','Polígono Industrial Maspalomas, Nº52','Móstoles','Madrid','Madrid','Spain',9,76000.00,'2026-11-10 15:36:07'),
(26,'Jardinerías Matías SL','Matías','San Martín','C/Francisco Arce, Nº44','Bustarviejo','Madrid','Madrid','Spain',9,100500.00,'2026-11-10 15:36:07'),
(27,'Agrojardin','Benito','Lopez','C/Mar Caspio 43',NULL,'Getafe','Madrid','Spain',30,8040.00,'2026-11-10 15:36:07'),
(28,'Top Campo','Joseluis','Sanchez','C/Ibiza 32',NULL,'Humanes','Madrid','Spain',5,5500.00,'2026-11-10 15:36:07'),
(29,'Jardineria Sara','Sara','Marquez','C/Lima 1',NULL,'Fuenlabrada','Madrid','Spain',5,7500.00,'2026-11-10 15:36:07'),
(30,'Campohermoso','Luis','Jimenez','C/Peru 78',NULL,'Fuenlabrada','Madrid','Spain',30,3250.00,'2026-11-10 15:36:07'),
(31,'france telecom','Fraçois','Toulou','6 place d Alleray 15ème',NULL,'Paris',NULL,'France',16,10000.00,'2026-11-10 15:36:07'),
(32,'Musée du Louvre','Pierre','Delacroux','Quai du Louvre',NULL,'Paris',NULL,'France',16,30000.00,'2026-11-10 15:36:07'),
(33,'Tutifruti S.A','Jacob','Jones','level 24, St. Martins Tower.-31 Market St.',NULL,'Sydney','Nueva Gales del Sur','Australia',31,10000.00,'2026-11-10 15:36:07'),
(34,'Flores S.L.','Antonio','Romero','Avenida España',NULL,'Madrid','Fuenlabrada','Spain',18,6000.00,'2026-11-10 15:36:07'),
(35,'The Magic Garden','Richard','Mcain','Lihgting Park',NULL,'London','London','United Kingdom',18,10000.00,'2026-11-10 15:36:07'),
(36,'El Jardin Viviente S.L','Justin','Smith','176 Cumberland Street The rocks',NULL,'Sydney','Nueva Gales del Sur','Australia',31,8000.00,'2026-11-10 15:36:07');
/*!40000 ALTER TABLE `stg_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_detalle_pedido`
--

DROP TABLE IF EXISTS `stg_detalle_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_detalle_pedido` (
  `id_pedido` int(11) DEFAULT NULL,
  `id_producto` varchar(15) DEFAULT NULL,
  `cantidad` int(11) DEFAULT NULL,
  `precio_unidad` decimal(15,2) DEFAULT NULL,
  `numero_linea` smallint(6) DEFAULT NULL,
  `fecha_carga` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_detalle_pedido`
--

LOCK TABLES `stg_detalle_pedido` WRITE;
/*!40000 ALTER TABLE `stg_detalle_pedido` DISABLE KEYS */;
INSERT INTO `stg_detalle_pedido` VALUES
(1,'FR-67',10,70.00,3,'2026-11-10 15:36:07'),
(1,'OR-127',40,4.00,1,'2026-11-10 15:36:07'),
(1,'OR-141',25,4.00,2,'2026-11-10 15:36:07'),
(1,'OR-241',15,19.00,4,'2026-11-10 15:36:07'),
(1,'OR-99',23,14.00,5,'2026-11-10 15:36:07'),
(2,'FR-4',3,29.00,6,'2026-11-10 15:36:07'),
(2,'FR-40',7,8.00,7,'2026-11-10 15:36:07'),
(2,'OR-140',50,4.00,3,'2026-11-10 15:36:07'),
(2,'OR-141',20,5.00,2,'2026-11-10 15:36:07'),
(2,'OR-159',12,6.00,5,'2026-11-10 15:36:07'),
(2,'OR-227',67,64.00,1,'2026-11-10 15:36:07'),
(2,'OR-247',5,462.00,4,'2026-11-10 15:36:07'),
(3,'FR-48',120,9.00,6,'2026-11-10 15:36:07'),
(3,'OR-122',32,5.00,4,'2026-11-10 15:36:07'),
(3,'OR-123',11,5.00,5,'2026-11-10 15:36:07'),
(3,'OR-213',30,266.00,1,'2026-11-10 15:36:07'),
(3,'OR-217',15,65.00,2,'2026-11-10 15:36:07'),
(3,'OR-218',24,25.00,3,'2026-11-10 15:36:07'),
(4,'FR-31',12,8.00,7,'2026-11-10 15:36:07'),
(4,'FR-34',42,8.00,6,'2026-11-10 15:36:07'),
(4,'FR-40',42,9.00,8,'2026-11-10 15:36:07'),
(4,'OR-152',3,6.00,5,'2026-11-10 15:36:07'),
(4,'OR-155',4,6.00,3,'2026-11-10 15:36:07'),
(4,'OR-156',17,9.00,4,'2026-11-10 15:36:07'),
(4,'OR-157',38,10.00,2,'2026-11-10 15:36:07'),
(4,'OR-222',21,59.00,1,'2026-11-10 15:36:07'),
(8,'FR-106',3,11.00,1,'2026-11-10 15:36:07'),
(8,'FR-108',1,32.00,2,'2026-11-10 15:36:07'),
(8,'FR-11',10,100.00,3,'2026-11-10 15:36:07'),
(9,'AR-001',80,1.00,3,'2026-11-10 15:36:07'),
(9,'AR-008',450,1.00,2,'2026-11-10 15:36:07'),
(9,'FR-106',80,8.00,1,'2026-11-10 15:36:07'),
(9,'FR-69',15,91.00,2,'2026-11-10 15:36:07'),
(10,'FR-82',5,70.00,2,'2026-11-10 15:36:07'),
(10,'FR-91',30,75.00,1,'2026-11-10 15:36:07'),
(10,'OR-234',5,64.00,3,'2026-11-10 15:36:07'),
(11,'AR-006',180,1.00,3,'2026-11-10 15:36:07'),
(11,'OR-247',80,8.00,1,'2026-11-10 15:36:07'),
(12,'AR-009',290,1.00,1,'2026-11-10 15:36:07'),
(13,'11679',5,14.00,1,'2026-11-10 15:36:07'),
(13,'21636',12,14.00,2,'2026-11-10 15:36:07'),
(13,'FR-11',5,100.00,3,'2026-11-10 15:36:07'),
(14,'FR-100',8,11.00,2,'2026-11-10 15:36:07'),
(14,'FR-13',13,57.00,1,'2026-11-10 15:36:07'),
(15,'FR-84',4,13.00,3,'2026-11-10 15:36:07'),
(15,'OR-101',2,6.00,2,'2026-11-10 15:36:07'),
(15,'OR-156',6,10.00,1,'2026-11-10 15:36:07'),
(15,'OR-203',9,10.00,4,'2026-11-10 15:36:07'),
(16,'30310',12,12.00,1,'2026-11-10 15:36:07'),
(16,'FR-36',10,9.00,2,'2026-11-10 15:36:07'),
(17,'11679',5,14.00,1,'2026-11-10 15:36:07'),
(17,'22225',5,12.00,3,'2026-11-10 15:36:07'),
(17,'FR-37',5,9.00,2,'2026-11-10 15:36:07'),
(17,'FR-64',5,22.00,4,'2026-11-10 15:36:07'),
(17,'OR-136',5,18.00,5,'2026-11-10 15:36:07'),
(18,'22225',4,12.00,2,'2026-11-10 15:36:07'),
(18,'FR-22',2,4.00,1,'2026-11-10 15:36:07'),
(18,'OR-159',10,6.00,3,'2026-11-10 15:36:07'),
(19,'30310',9,12.00,5,'2026-11-10 15:36:07'),
(19,'FR-23',6,8.00,4,'2026-11-10 15:36:07'),
(19,'FR-75',1,32.00,2,'2026-11-10 15:36:07'),
(19,'FR-84',5,13.00,1,'2026-11-10 15:36:07'),
(19,'OR-208',20,4.00,3,'2026-11-10 15:36:07'),
(20,'11679',14,14.00,1,'2026-11-10 15:36:07'),
(20,'30310',8,12.00,2,'2026-11-10 15:36:07'),
(21,'21636',5,14.00,3,'2026-11-10 15:36:07'),
(21,'FR-18',22,4.00,1,'2026-11-10 15:36:07'),
(21,'FR-53',3,8.00,2,'2026-11-10 15:36:07'),
(22,'OR-240',1,6.00,1,'2026-11-10 15:36:07'),
(23,'AR-002',110,1.00,4,'2026-11-10 15:36:07'),
(23,'FR-107',50,22.00,3,'2026-11-10 15:36:07'),
(23,'FR-85',4,70.00,2,'2026-11-10 15:36:07'),
(23,'OR-249',30,5.00,1,'2026-11-10 15:36:07'),
(24,'22225',3,15.00,1,'2026-11-10 15:36:07'),
(24,'FR-1',4,7.00,4,'2026-11-10 15:36:07'),
(24,'FR-23',2,7.00,2,'2026-11-10 15:36:07'),
(24,'OR-241',10,20.00,3,'2026-11-10 15:36:07'),
(25,'FR-77',15,69.00,1,'2026-11-10 15:36:07'),
(25,'FR-9',4,30.00,3,'2026-11-10 15:36:07'),
(25,'FR-94',10,30.00,2,'2026-11-10 15:36:07'),
(26,'FR-15',9,25.00,3,'2026-11-10 15:36:07'),
(26,'OR-188',4,25.00,1,'2026-11-10 15:36:07'),
(26,'OR-218',14,25.00,2,'2026-11-10 15:36:07'),
(27,'OR-101',22,6.00,2,'2026-11-10 15:36:07'),
(27,'OR-102',22,6.00,3,'2026-11-10 15:36:07'),
(27,'OR-186',40,6.00,1,'2026-11-10 15:36:07'),
(28,'FR-11',8,99.00,3,'2026-11-10 15:36:07'),
(28,'OR-213',3,266.00,2,'2026-11-10 15:36:07'),
(28,'OR-247',1,462.00,1,'2026-11-10 15:36:07'),
(29,'FR-82',4,70.00,4,'2026-11-10 15:36:07'),
(29,'FR-9',4,28.00,1,'2026-11-10 15:36:07'),
(29,'FR-94',20,31.00,5,'2026-11-10 15:36:07'),
(29,'OR-129',2,111.00,2,'2026-11-10 15:36:07'),
(29,'OR-160',10,9.00,3,'2026-11-10 15:36:07'),
(30,'AR-004',10,1.00,6,'2026-11-10 15:36:07'),
(30,'FR-108',2,32.00,2,'2026-11-10 15:36:07'),
(30,'FR-12',2,19.00,3,'2026-11-10 15:36:07'),
(30,'FR-72',4,31.00,5,'2026-11-10 15:36:07'),
(30,'FR-89',10,45.00,1,'2026-11-10 15:36:07'),
(30,'OR-120',5,5.00,4,'2026-11-10 15:36:07'),
(31,'AR-009',25,2.00,3,'2026-11-10 15:36:07'),
(31,'FR-102',1,20.00,1,'2026-11-10 15:36:07'),
(31,'FR-4',6,29.00,2,'2026-11-10 15:36:07'),
(32,'11679',1,14.00,4,'2026-11-10 15:36:07'),
(32,'21636',4,15.00,5,'2026-11-10 15:36:07'),
(32,'22225',1,15.00,3,'2026-11-10 15:36:07'),
(32,'OR-128',29,100.00,2,'2026-11-10 15:36:07'),
(32,'OR-193',5,20.00,1,'2026-11-10 15:36:07'),
(33,'FR-17',423,2.00,4,'2026-11-10 15:36:07'),
(33,'FR-29',120,8.00,3,'2026-11-10 15:36:07'),
(33,'OR-214',212,10.00,2,'2026-11-10 15:36:07'),
(33,'OR-247',150,462.00,1,'2026-11-10 15:36:07'),
(34,'FR-3',56,7.00,4,'2026-11-10 15:36:07'),
(34,'FR-7',12,29.00,3,'2026-11-10 15:36:07'),
(34,'OR-172',20,18.00,1,'2026-11-10 15:36:07'),
(34,'OR-174',24,18.00,2,'2026-11-10 15:36:07'),
(35,'21636',12,14.00,4,'2026-11-10 15:36:07'),
(35,'FR-47',55,8.00,3,'2026-11-10 15:36:07'),
(35,'OR-165',3,10.00,2,'2026-11-10 15:36:07'),
(35,'OR-181',36,10.00,1,'2026-11-10 15:36:07'),
(35,'OR-225',72,10.00,5,'2026-11-10 15:36:07'),
(36,'30310',4,12.00,2,'2026-11-10 15:36:07'),
(36,'FR-1',2,7.00,3,'2026-11-10 15:36:07'),
(36,'OR-147',6,7.00,4,'2026-11-10 15:36:07'),
(36,'OR-203',1,12.00,5,'2026-11-10 15:36:07'),
(36,'OR-99',15,13.00,1,'2026-11-10 15:36:07'),
(37,'FR-105',4,70.00,1,'2026-11-10 15:36:07'),
(37,'FR-57',203,8.00,2,'2026-11-10 15:36:07'),
(37,'OR-176',38,10.00,3,'2026-11-10 15:36:07'),
(38,'11679',5,14.00,1,'2026-11-10 15:36:07'),
(38,'21636',2,14.00,2,'2026-11-10 15:36:07'),
(39,'22225',3,12.00,1,'2026-11-10 15:36:07'),
(39,'30310',6,12.00,2,'2026-11-10 15:36:07'),
(40,'AR-001',4,1.00,1,'2026-11-10 15:36:07'),
(40,'AR-002',8,1.00,2,'2026-11-10 15:36:07'),
(41,'AR-003',5,1.00,1,'2026-11-10 15:36:07'),
(41,'AR-004',5,1.00,2,'2026-11-10 15:36:07'),
(42,'AR-005',3,1.00,1,'2026-11-10 15:36:07'),
(42,'AR-006',1,1.00,2,'2026-11-10 15:36:07'),
(43,'AR-007',9,1.00,1,'2026-11-10 15:36:07'),
(44,'AR-008',5,1.00,1,'2026-11-10 15:36:07'),
(45,'AR-009',6,1.00,1,'2026-11-10 15:36:07'),
(45,'AR-010',4,1.00,2,'2026-11-10 15:36:07'),
(46,'FR-1',4,7.00,1,'2026-11-10 15:36:07'),
(46,'FR-10',8,7.00,2,'2026-11-10 15:36:07'),
(47,'FR-100',9,11.00,1,'2026-11-10 15:36:07'),
(47,'FR-101',5,13.00,2,'2026-11-10 15:36:07'),
(48,'FR-102',1,18.00,1,'2026-11-10 15:36:07'),
(48,'FR-103',1,25.00,2,'2026-11-10 15:36:07'),
(48,'OR-234',50,64.00,1,'2026-11-10 15:36:07'),
(48,'OR-236',45,49.00,2,'2026-11-10 15:36:07'),
(48,'OR-237',50,19.00,3,'2026-11-10 15:36:07'),
(49,'OR-204',50,10.00,1,'2026-11-10 15:36:07'),
(49,'OR-205',10,10.00,2,'2026-11-10 15:36:07'),
(49,'OR-206',5,5.00,3,'2026-11-10 15:36:07'),
(50,'OR-225',12,10.00,1,'2026-11-10 15:36:07'),
(50,'OR-226',15,38.00,2,'2026-11-10 15:36:07'),
(50,'OR-227',44,64.00,3,'2026-11-10 15:36:07'),
(51,'OR-209',50,10.00,1,'2026-11-10 15:36:07'),
(51,'OR-210',80,39.00,2,'2026-11-10 15:36:07'),
(51,'OR-211',70,59.00,3,'2026-11-10 15:36:07'),
(52,'FR-67',10,70.00,1,'2026-11-10 15:36:07'),
(53,'FR-2',1,7.00,1,'2026-11-10 15:36:07'),
(53,'FR-85',1,70.00,3,'2026-11-10 15:36:07'),
(53,'FR-86',2,11.00,2,'2026-11-10 15:36:07'),
(53,'OR-116',6,7.00,4,'2026-11-10 15:36:07'),
(54,'11679',3,14.00,3,'2026-11-10 15:36:07'),
(54,'FR-100',45,10.00,2,'2026-11-10 15:36:07'),
(54,'FR-18',5,4.00,1,'2026-11-10 15:36:07'),
(54,'FR-79',3,22.00,4,'2026-11-10 15:36:07'),
(54,'OR-116',8,7.00,6,'2026-11-10 15:36:07'),
(54,'OR-123',3,5.00,5,'2026-11-10 15:36:07'),
(54,'OR-168',2,10.00,7,'2026-11-10 15:36:07'),
(55,'OR-115',9,7.00,1,'2026-11-10 15:36:07'),
(55,'OR-213',2,266.00,2,'2026-11-10 15:36:07'),
(55,'OR-227',6,64.00,5,'2026-11-10 15:36:07'),
(55,'OR-243',2,64.00,4,'2026-11-10 15:36:07'),
(55,'OR-247',1,462.00,3,'2026-11-10 15:36:07'),
(56,'OR-129',1,115.00,5,'2026-11-10 15:36:07'),
(56,'OR-130',10,18.00,6,'2026-11-10 15:36:07'),
(56,'OR-179',1,6.00,3,'2026-11-10 15:36:07'),
(56,'OR-196',3,10.00,4,'2026-11-10 15:36:07'),
(56,'OR-207',4,4.00,2,'2026-11-10 15:36:07'),
(56,'OR-250',3,10.00,1,'2026-11-10 15:36:07'),
(57,'FR-69',6,91.00,4,'2026-11-10 15:36:07'),
(57,'FR-81',3,49.00,3,'2026-11-10 15:36:07'),
(57,'FR-84',2,13.00,1,'2026-11-10 15:36:07'),
(57,'FR-94',6,9.00,2,'2026-11-10 15:36:07'),
(58,'OR-102',65,18.00,3,'2026-11-10 15:36:07'),
(58,'OR-139',80,4.00,1,'2026-11-10 15:36:07'),
(58,'OR-172',69,15.00,2,'2026-11-10 15:36:07'),
(58,'OR-177',150,15.00,4,'2026-11-10 15:36:07'),
(59,'FR-67',10,70.00,1,'2026-11-10 15:36:07'),
(60,'FR-67',10,70.00,1,'2026-11-10 15:36:07'),
(61,'FR-67',10,70.00,1,'2026-11-10 15:36:07'),
(62,'FR-67',10,70.00,1,'2026-11-10 15:36:07'),
(63,'FR-67',10,70.00,1,'2026-11-10 15:36:07'),
(64,'FR-67',10,70.00,1,'2026-11-10 15:36:07'),
(65,'FR-67',10,70.00,1,'2026-11-10 15:36:07'),
(66,'FR-67',10,70.00,1,'2026-11-10 15:36:07'),
(67,'FR-67',10,70.00,1,'2026-11-10 15:36:07'),
(68,'FR-67',10,70.00,1,'2026-11-10 15:36:07'),
(74,'FR-67',15,70.00,1,'2026-11-10 15:36:07'),
(74,'OR-227',34,64.00,2,'2026-11-10 15:36:07'),
(74,'OR-247',42,8.00,3,'2026-11-10 15:36:07'),
(75,'AR-006',60,1.00,2,'2026-11-10 15:36:07'),
(75,'FR-87',24,22.00,3,'2026-11-10 15:36:07'),
(75,'OR-157',46,10.00,1,'2026-11-10 15:36:07'),
(76,'AR-009',250,1.00,5,'2026-11-10 15:36:07'),
(76,'FR-79',40,22.00,3,'2026-11-10 15:36:07'),
(76,'FR-87',24,22.00,4,'2026-11-10 15:36:07'),
(76,'FR-94',35,9.00,1,'2026-11-10 15:36:07'),
(76,'OR-196',25,10.00,2,'2026-11-10 15:36:07'),
(77,'22225',34,12.00,2,'2026-11-10 15:36:07'),
(77,'30310',15,12.00,1,'2026-11-10 15:36:07'),
(78,'FR-53',25,8.00,2,'2026-11-10 15:36:07'),
(78,'FR-85',56,70.00,3,'2026-11-10 15:36:07'),
(78,'OR-157',42,10.00,4,'2026-11-10 15:36:07'),
(78,'OR-208',30,4.00,1,'2026-11-10 15:36:07'),
(79,'OR-240',50,6.00,1,'2026-11-10 15:36:07'),
(80,'FR-11',40,100.00,3,'2026-11-10 15:36:07'),
(80,'FR-36',47,9.00,2,'2026-11-10 15:36:07'),
(80,'OR-136',75,18.00,1,'2026-11-10 15:36:07'),
(81,'OR-208',30,4.00,1,'2026-11-10 15:36:07'),
(82,'OR-227',34,64.00,1,'2026-11-10 15:36:07'),
(83,'OR-208',30,4.00,1,'2026-11-10 15:36:07'),
(89,'FR-108',3,32.00,2,'2026-11-10 15:36:07'),
(89,'FR-3',15,7.00,6,'2026-11-10 15:36:07'),
(89,'FR-42',12,8.00,4,'2026-11-10 15:36:07'),
(89,'FR-66',5,49.00,1,'2026-11-10 15:36:07'),
(89,'FR-87',4,22.00,3,'2026-11-10 15:36:07'),
(89,'OR-157',8,10.00,5,'2026-11-10 15:36:07'),
(90,'AR-001',19,1.00,1,'2026-11-10 15:36:07'),
(90,'AR-002',10,1.00,2,'2026-11-10 15:36:07'),
(90,'AR-003',12,1.00,3,'2026-11-10 15:36:07'),
(91,'FR-100',52,11.00,1,'2026-11-10 15:36:07'),
(91,'FR-101',14,13.00,2,'2026-11-10 15:36:07'),
(91,'FR-102',35,18.00,3,'2026-11-10 15:36:07'),
(92,'FR-108',12,23.00,1,'2026-11-10 15:36:07'),
(92,'FR-11',20,100.00,2,'2026-11-10 15:36:07'),
(92,'FR-12',30,21.00,3,'2026-11-10 15:36:07'),
(93,'FR-54',25,9.00,1,'2026-11-10 15:36:07'),
(93,'FR-58',51,11.00,2,'2026-11-10 15:36:07'),
(93,'FR-60',3,32.00,3,'2026-11-10 15:36:07'),
(94,'11679',12,14.00,1,'2026-11-10 15:36:07'),
(94,'FR-11',33,100.00,3,'2026-11-10 15:36:07'),
(94,'FR-4',79,29.00,2,'2026-11-10 15:36:07'),
(95,'FR-10',9,7.00,2,'2026-11-10 15:36:07'),
(95,'FR-75',6,32.00,1,'2026-11-10 15:36:07'),
(95,'FR-82',5,70.00,3,'2026-11-10 15:36:07'),
(98,'FR-33',14,8.00,4,'2026-11-10 15:36:07'),
(98,'FR-56',16,8.00,3,'2026-11-10 15:36:07'),
(98,'FR-60',8,32.00,1,'2026-11-10 15:36:07'),
(98,'FR-8',18,6.00,5,'2026-11-10 15:36:07'),
(98,'FR-85',6,70.00,2,'2026-11-10 15:36:07'),
(99,'OR-157',15,10.00,2,'2026-11-10 15:36:07'),
(99,'OR-227',30,64.00,1,'2026-11-10 15:36:07'),
(100,'FR-87',20,22.00,1,'2026-11-10 15:36:07'),
(100,'FR-94',40,9.00,2,'2026-11-10 15:36:07'),
(101,'AR-006',50,1.00,1,'2026-11-10 15:36:07'),
(101,'AR-009',159,1.00,2,'2026-11-10 15:36:07'),
(102,'22225',32,12.00,2,'2026-11-10 15:36:07'),
(102,'30310',23,12.00,1,'2026-11-10 15:36:07'),
(105,'OR-227',21,64.00,2,'2026-11-10 15:36:07'),
(105,'OR-240',27,6.00,1,'2026-11-10 15:36:07'),
(106,'AR-009',231,1.00,1,'2026-11-10 15:36:07'),
(106,'OR-136',47,18.00,2,'2026-11-10 15:36:07'),
(107,'30310',143,12.00,2,'2026-11-10 15:36:07'),
(107,'FR-11',15,100.00,1,'2026-11-10 15:36:07'),
(108,'FR-53',53,8.00,1,'2026-11-10 15:36:07'),
(108,'OR-208',59,4.00,2,'2026-11-10 15:36:07'),
(109,'FR-22',8,4.00,5,'2026-11-10 15:36:07'),
(109,'FR-36',12,9.00,3,'2026-11-10 15:36:07'),
(109,'FR-45',14,8.00,4,'2026-11-10 15:36:07'),
(109,'OR-104',20,10.00,1,'2026-11-10 15:36:07'),
(109,'OR-119',10,5.00,2,'2026-11-10 15:36:07'),
(109,'OR-125',3,5.00,6,'2026-11-10 15:36:07'),
(109,'OR-130',2,18.00,7,'2026-11-10 15:36:07'),
(110,'AR-010',6,1.00,3,'2026-11-10 15:36:07'),
(110,'FR-1',14,7.00,1,'2026-11-10 15:36:07'),
(110,'FR-16',1,45.00,2,'2026-11-10 15:36:07'),
(111,'FR-67',10,70.00,1,'2026-11-10 15:36:07'),
(112,'FR-67',10,70.00,1,'2026-11-10 15:36:07'),
(113,'FR-67',10,70.00,1,'2026-11-10 15:36:07'),
(114,'FR-67',10,70.00,1,'2026-11-10 15:36:07');
/*!40000 ALTER TABLE `stg_detalle_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_empleado`
--

DROP TABLE IF EXISTS `stg_empleado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_empleado` (
  `id_empleado` int(11) DEFAULT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `apellido1` varchar(50) DEFAULT NULL,
  `apellido2` varchar(50) DEFAULT NULL,
  `puesto` varchar(50) DEFAULT NULL,
  `id_oficina` int(11) DEFAULT NULL,
  `id_jefe` int(11) DEFAULT NULL,
  `fecha_carga` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_empleado`
--

LOCK TABLES `stg_empleado` WRITE;
/*!40000 ALTER TABLE `stg_empleado` DISABLE KEYS */;
INSERT INTO `stg_empleado` VALUES
(1,'Marcos','Magaña','Perez','Director General',8,NULL,'2026-11-10 15:36:07'),
(2,'Ruben','López','Martinez','Subdirector Marketing',8,1,'2026-11-10 15:36:07'),
(3,'Alberto','Soria','Carrasco','Subdirector Ventas',8,2,'2026-11-10 15:36:07'),
(4,'Maria','Solís','Jerez','Secretaria',8,2,'2026-11-10 15:36:07'),
(5,'Felipe','Rosas','Marquez','Representante Ventas',8,3,'2026-11-10 15:36:07'),
(6,'Juan Carlos','Ortiz','Serrano','Representante Ventas',8,3,'2026-11-10 15:36:07'),
(7,'Carlos','Soria','Jimenez','Director Oficina',4,3,'2026-11-10 15:36:07'),
(8,'Mariano','López','Murcia','Representante Ventas',4,7,'2026-11-10 15:36:07'),
(9,'Lucio','Campoamor','Martín','Representante Ventas',4,7,'2026-11-10 15:36:07'),
(10,'Hilario','Rodriguez','Huertas','Representante Ventas',4,7,'2026-11-10 15:36:07'),
(11,'Emmanuel','Magaña','Perez','Director Oficina',1,3,'2026-11-10 15:36:07'),
(12,'José Manuel','Martinez','De la Osa','Representante Ventas',1,11,'2026-11-10 15:36:07'),
(13,'David','Palma','Aceituno','Representante Ventas',1,11,'2026-11-10 15:36:07'),
(14,'Oscar','Palma','Aceituno','Representante Ventas',1,11,'2026-11-10 15:36:07'),
(15,'Francois','Fignon','','Director Oficina',5,3,'2026-11-10 15:36:07'),
(16,'Lionel','Narvaez','','Representante Ventas',5,15,'2026-11-10 15:36:07'),
(17,'Laurent','Serra','','Representante Ventas',5,15,'2026-11-10 15:36:07'),
(18,'Michael','Bolton','','Director Oficina',6,3,'2026-11-10 15:36:07'),
(19,'Walter Santiago','Sanchez','Lopez','Representante Ventas',6,18,'2026-11-10 15:36:07'),
(20,'Hilary','Washington','','Director Oficina',2,3,'2026-11-10 15:36:07'),
(21,'Marcus','Paxton','','Representante Ventas',2,20,'2026-11-10 15:36:07'),
(22,'Lorena','Paxton','','Representante Ventas',2,20,'2026-11-10 15:36:07'),
(23,'Nei','Nishikori','','Director Oficina',9,3,'2026-11-10 15:36:07'),
(24,'Narumi','Riko','','Representante Ventas',9,23,'2026-11-10 15:36:07'),
(25,'Takuma','Nomura','','Representante Ventas',9,23,'2026-11-10 15:36:07'),
(26,'Amy','Johnson','','Director Oficina',3,3,'2026-11-10 15:36:07'),
(27,'Larry','Westfalls','','Representante Ventas',3,26,'2026-11-10 15:36:07'),
(28,'John','Walton','','Representante Ventas',3,26,'2026-11-10 15:36:07'),
(29,'Kevin','Fallmer','','Director Oficina',7,3,'2026-11-10 15:36:07'),
(30,'Julian','Bellinelli','','Representante Ventas',7,29,'2026-11-10 15:36:07'),
(31,'Mariko','Kishi','','Representante Ventas',7,29,'2026-11-10 15:36:07');
/*!40000 ALTER TABLE `stg_empleado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_oficina`
--

DROP TABLE IF EXISTS `stg_oficina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_oficina` (
  `id_oficina` int(11) DEFAULT NULL,
  `ciudad` varchar(30) DEFAULT NULL,
  `pais` varchar(50) DEFAULT NULL,
  `fecha_carga` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_oficina`
--

LOCK TABLES `stg_oficina` WRITE;
/*!40000 ALTER TABLE `stg_oficina` DISABLE KEYS */;
INSERT INTO `stg_oficina` VALUES
(1,'Barcelona','España','2026-11-10 15:36:07'),
(2,'Boston','EEUU','2026-11-10 15:36:07'),
(3,'Londres','Inglaterra','2026-11-10 15:36:07'),
(4,'Madrid','España','2026-11-10 15:36:07'),
(5,'Paris','Francia','2026-11-10 15:36:07'),
(6,'San Francisco','EEUU','2026-11-10 15:36:07'),
(7,'Sydney','Australia','2026-11-10 15:36:07'),
(8,'Talavera de la Reina','España','2026-11-10 15:36:07'),
(9,'Tokyo','Japón','2026-11-10 15:36:07');
/*!40000 ALTER TABLE `stg_oficina` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_pedido`
--

DROP TABLE IF EXISTS `stg_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_pedido` (
  `id_pedido` int(11) DEFAULT NULL,
  `fecha_pedido` date DEFAULT NULL,
  `estado` varchar(15) DEFAULT NULL,
  `id_cliente` int(11) DEFAULT NULL,
  `fecha_carga` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_pedido`
--

LOCK TABLES `stg_pedido` WRITE;
/*!40000 ALTER TABLE `stg_pedido` DISABLE KEYS */;
INSERT INTO `stg_pedido` VALUES
(1,'2006-01-17','Entregado',5,'2026-11-10 15:36:07'),
(2,'2007-10-23','Entregado',5,'2026-11-10 15:36:07'),
(3,'2008-06-20','Rechazado',5,'2026-11-10 15:36:07'),
(4,'2009-01-20','Pendiente',5,'2026-11-10 15:36:07'),
(5,'2008-11-09','Entregado',1,'2026-11-10 15:36:07'),
(6,'2008-12-22','Entregado',1,'2026-11-10 15:36:07'),
(7,'2009-01-15','Pendiente',3,'2026-11-10 15:36:07'),
(8,'2009-01-20','Pendiente',1,'2026-11-10 15:36:07'),
(9,'2009-01-22','Pendiente',1,'2026-11-10 15:36:07'),
(10,'2009-01-12','Entregado',7,'2026-11-10 15:36:07'),
(11,'2009-01-02','Rechazado',7,'2026-11-10 15:36:07'),
(12,'2009-01-09','Entregado',7,'2026-11-10 15:36:07'),
(13,'2009-01-06','Entregado',7,'2026-11-10 15:36:07'),
(14,'2009-01-08','Entregado',7,'2026-11-10 15:36:07'),
(15,'2009-01-05','Entregado',9,'2026-11-10 15:36:07'),
(16,'2009-01-18','Pendiente',9,'2026-11-10 15:36:07'),
(17,'2009-01-20','Pendiente',9,'2026-11-10 15:36:07'),
(18,'2009-01-09','Rechazado',9,'2026-11-10 15:36:07'),
(19,'2009-01-11','Entregado',9,'2026-11-10 15:36:07'),
(20,'2008-12-30','Rechazado',5,'2026-11-10 15:36:07'),
(21,'2008-07-14','Entregado',14,'2026-11-10 15:36:07'),
(22,'2009-02-02','Rechazado',1,'2026-11-10 15:36:07'),
(23,'2009-02-06','Rechazado',3,'2026-11-10 15:36:07'),
(24,'2009-02-07','Entregado',3,'2026-11-10 15:36:07'),
(25,'2009-02-10','Entregado',3,'2026-11-10 15:36:07'),
(26,'2008-08-01','Rechazado',14,'2026-11-10 15:36:07'),
(27,'2008-08-03','Entregado',13,'2026-11-10 15:36:07'),
(28,'2008-09-04','Rechazado',13,'2026-11-10 15:36:07'),
(29,'2007-01-07','Entregado',4,'2026-11-10 15:36:07'),
(30,'2007-05-20','Rechazado',4,'2026-11-10 15:36:07'),
(31,'2007-06-20','Entregado',4,'2026-11-10 15:36:07'),
(32,'2008-03-10','Rechazado',4,'2026-11-10 15:36:07'),
(33,'2008-10-15','Entregado',14,'2026-11-10 15:36:07'),
(34,'2008-11-03','Pendiente',4,'2026-11-10 15:36:07'),
(35,'2009-03-05','Entregado',19,'2026-11-10 15:36:07'),
(36,'2009-03-06','Pendiente',19,'2026-11-10 15:36:07'),
(37,'2009-03-09','Rechazado',19,'2026-11-10 15:36:07'),
(38,'2009-03-12','Entregado',19,'2026-11-10 15:36:07'),
(39,'2009-03-22','Entregado',19,'2026-11-10 15:36:07'),
(40,'2009-03-25','Pendiente',23,'2026-11-10 15:36:07'),
(41,'2009-03-26','Pendiente',23,'2026-11-10 15:36:07'),
(42,'2009-04-01','Entregado',23,'2026-11-10 15:36:07'),
(43,'2009-04-03','Rechazado',23,'2026-11-10 15:36:07'),
(44,'2009-04-15','Entregado',23,'2026-11-10 15:36:07'),
(45,'2008-03-17','Entregado',26,'2026-11-10 15:36:07'),
(46,'2008-07-12','Entregado',26,'2026-11-10 15:36:07'),
(47,'2008-03-17','Pendiente',26,'2026-11-10 15:36:07'),
(48,'2008-10-01','Entregado',26,'2026-11-10 15:36:07'),
(49,'2008-12-07','Pendiente',26,'2026-11-10 15:36:07'),
(50,'2008-10-15','Entregado',13,'2026-11-10 15:36:07'),
(51,'2009-01-11','Pendiente',14,'2026-11-10 15:36:07'),
(52,'2008-12-10','Entregado',14,'2026-11-10 15:36:07'),
(53,'2008-12-19','Rechazado',13,'2026-11-10 15:36:07'),
(54,'2009-01-05','Pendiente',13,'2026-11-10 15:36:07'),
(55,'2009-01-24','Entregado',3,'2026-11-10 15:36:07'),
(56,'2008-11-09','Entregado',1,'2026-11-10 15:36:07'),
(57,'2008-12-22','Entregado',1,'2026-11-10 15:36:07'),
(58,'2009-01-15','Pendiente',3,'2026-11-10 15:36:07'),
(59,'2009-01-20','Pendiente',1,'2026-11-10 15:36:07'),
(60,'2009-01-22','Pendiente',1,'2026-11-10 15:36:07'),
(61,'2009-01-24','Entregado',1,'2026-11-10 15:36:07'),
(62,'2009-02-02','Rechazado',1,'2026-11-10 15:36:07'),
(63,'2009-02-06','Rechazado',3,'2026-11-10 15:36:07'),
(64,'2009-02-07','Entregado',3,'2026-11-10 15:36:07'),
(65,'2009-02-10','Entregado',3,'2026-11-10 15:36:07'),
(66,'2009-01-14','Rechazado',15,'2026-11-10 15:36:07'),
(67,'2009-01-11','Entregado',15,'2026-11-10 15:36:07'),
(68,'2008-11-15','Entregado',15,'2026-11-10 15:36:07'),
(69,'2009-01-03','Pendiente',15,'2026-11-10 15:36:07'),
(70,'2008-12-15','Entregado',15,'2026-11-10 15:36:07'),
(71,'2009-01-12','Entregado',28,'2026-11-10 15:36:07'),
(72,'2009-01-25','Pendiente',28,'2026-11-10 15:36:07'),
(73,'2009-01-18','Rechazado',28,'2026-11-10 15:36:07'),
(74,'2009-01-20','Entregado',28,'2026-11-10 15:36:07'),
(75,'2009-01-24','Entregado',28,'2026-11-10 15:36:07'),
(76,'2007-10-05','Entregado',35,'2026-11-10 15:36:07'),
(77,'2009-02-07','Pendiente',27,'2026-11-10 15:36:07'),
(78,'2009-03-18','Entregado',27,'2026-11-10 15:36:07'),
(79,'2009-04-19','Entregado',27,'2026-11-10 15:36:07'),
(80,'2009-05-03','Entregado',27,'2026-11-10 15:36:07'),
(81,'2009-10-18','Pendiente',27,'2026-11-10 15:36:07'),
(82,'2008-01-04','Entregado',35,'2026-11-10 15:36:07'),
(83,'2008-03-20','Entregado',35,'2026-11-10 15:36:07'),
(84,'2008-10-08','Entregado',35,'2026-11-10 15:36:07'),
(85,'2009-01-08','Pendiente',35,'2026-11-10 15:36:07'),
(86,'2009-02-15','Pendiente',16,'2026-11-10 15:36:07'),
(87,'2009-01-10','Entregado',16,'2026-11-10 15:36:07'),
(88,'2009-03-07','Rechazado',16,'2026-11-10 15:36:07'),
(89,'2008-12-28','Entregado',16,'2026-11-10 15:36:07'),
(90,'2009-01-15','Pendiente',30,'2026-11-10 15:36:07'),
(91,'2009-03-02','Entregado',30,'2026-11-10 15:36:07'),
(92,'2009-02-14','Rechazado',30,'2026-11-10 15:36:07'),
(93,'2009-05-13','Pendiente',30,'2026-11-10 15:36:07'),
(94,'2009-04-06','Entregado',30,'2026-11-10 15:36:07'),
(95,'2009-04-09','Entregado',16,'2026-11-10 15:36:07'),
(98,'2008-03-05','Entregado',36,'2026-11-10 15:36:07'),
(99,'2009-03-05','Pendiente',36,'2026-11-10 15:36:07'),
(100,'2008-10-28','Rechazado',36,'2026-11-10 15:36:07'),
(101,'2009-01-15','Entregado',36,'2026-11-10 15:36:07'),
(102,'2008-11-29','Pendiente',36,'2026-11-10 15:36:07'),
(105,'2009-02-15','Pendiente',16,'2026-11-10 15:36:07'),
(106,'2009-01-10','Entregado',16,'2026-11-10 15:36:07'),
(107,'2009-03-07','Rechazado',16,'2026-11-10 15:36:07'),
(108,'2008-12-28','Entregado',16,'2026-11-10 15:36:07'),
(109,'2009-04-09','Entregado',16,'2026-11-10 15:36:07'),
(110,'2009-01-15','Pendiente',30,'2026-11-10 15:36:07'),
(111,'2009-03-02','Entregado',30,'2026-11-10 15:36:07'),
(112,'2009-02-14','Rechazado',30,'2026-11-10 15:36:07'),
(113,'2009-05-13','Pendiente',30,'2026-11-10 15:36:07'),
(114,'2009-04-06','Entregado',30,'2026-11-10 15:36:07');
/*!40000 ALTER TABLE `stg_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_producto`
--

DROP TABLE IF EXISTS `stg_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_producto` (
  `id_producto` varchar(15) DEFAULT NULL,
  `nombre` varchar(70) DEFAULT NULL,
  `id_categoria` int(11) DEFAULT NULL,
  `proveedor` varchar(50) DEFAULT NULL,
  `cantidad_en_stock` smallint(6) DEFAULT NULL,
  `precio_venta` decimal(15,2) DEFAULT NULL,
  `precio_proveedor` decimal(15,2) DEFAULT NULL,
  `fecha_carga` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_producto`
--

LOCK TABLES `stg_producto` WRITE;
/*!40000 ALTER TABLE `stg_producto` DISABLE KEYS */;
INSERT INTO `stg_producto` VALUES
('11679','Sierra de Poda 400MM',2,'HiperGarden Tools',15,14.00,11.00,'2026-11-10 15:36:07'),
('21636','Pala',2,'HiperGarden Tools',15,14.00,13.00,'2026-11-10 15:36:07'),
('22225','Rastrillo de Jardín',2,'HiperGarden Tools',15,12.00,11.00,'2026-11-10 15:36:07'),
('30310','Azadón',2,'HiperGarden Tools',15,12.00,11.00,'2026-11-10 15:36:07'),
('AR-001','Ajedrea',3,'Murcia Seasons',140,1.00,0.00,'2026-11-10 15:36:07'),
('AR-002','Lavándula Dentata',3,'Murcia Seasons',140,1.00,0.00,'2026-11-10 15:36:07'),
('AR-003','Mejorana',3,'Murcia Seasons',140,1.00,0.00,'2026-11-10 15:36:07'),
('AR-004','Melissa ',3,'Murcia Seasons',140,1.00,0.00,'2026-11-10 15:36:07'),
('AR-005','Mentha Sativa',3,'Murcia Seasons',140,1.00,0.00,'2026-11-10 15:36:07'),
('AR-006','Petrosilium Hortense (Peregil)',3,'Murcia Seasons',140,1.00,0.00,'2026-11-10 15:36:07'),
('AR-007','Salvia Mix',3,'Murcia Seasons',140,1.00,0.00,'2026-11-10 15:36:07'),
('AR-008','Thymus Citriodra (Tomillo limón)',3,'Murcia Seasons',140,1.00,0.00,'2026-11-10 15:36:07'),
('AR-009','Thymus Vulgaris',3,'Murcia Seasons',140,1.00,0.00,'2026-11-10 15:36:07'),
('AR-010','Santolina Chamaecyparys',3,'Murcia Seasons',140,1.00,0.00,'2026-11-10 15:36:07'),
('FR-1','Expositor Cítricos Mix',4,'Frutales Talavera S.A',15,7.00,5.00,'2026-11-10 15:36:07'),
('FR-10','Limonero 2 años injerto',4,'NaranjasValencianas.com',15,7.00,5.00,'2026-11-10 15:36:07'),
('FR-100','Nectarina',4,'Frutales Talavera S.A',50,11.00,8.00,'2026-11-10 15:36:07'),
('FR-101','Nogal',4,'Frutales Talavera S.A',50,13.00,10.00,'2026-11-10 15:36:07'),
('FR-102','Olea-Olivos',4,'Frutales Talavera S.A',50,18.00,14.00,'2026-11-10 15:36:07'),
('FR-103','Olea-Olivos',4,'Frutales Talavera S.A',50,25.00,20.00,'2026-11-10 15:36:07'),
('FR-104','Olea-Olivos',4,'Frutales Talavera S.A',50,49.00,39.00,'2026-11-10 15:36:07'),
('FR-105','Olea-Olivos',4,'Frutales Talavera S.A',50,70.00,56.00,'2026-11-10 15:36:07'),
('FR-106','Peral',4,'Frutales Talavera S.A',50,11.00,8.00,'2026-11-10 15:36:07'),
('FR-107','Peral',4,'Frutales Talavera S.A',50,22.00,17.00,'2026-11-10 15:36:07'),
('FR-108','Peral',4,'Frutales Talavera S.A',50,32.00,25.00,'2026-11-10 15:36:07'),
('FR-11','Limonero 30/40',4,'NaranjasValencianas.com',15,100.00,80.00,'2026-11-10 15:36:07'),
('FR-12','Kunquat ',4,'NaranjasValencianas.com',15,21.00,16.00,'2026-11-10 15:36:07'),
('FR-13','Kunquat  EXTRA con FRUTA',4,'NaranjasValencianas.com',15,57.00,45.00,'2026-11-10 15:36:07'),
('FR-14','Calamondin Mini',4,'Frutales Talavera S.A',15,10.00,8.00,'2026-11-10 15:36:07'),
('FR-15','Calamondin Copa ',4,'Frutales Talavera S.A',15,25.00,20.00,'2026-11-10 15:36:07'),
('FR-16','Calamondin Copa EXTRA Con FRUTA',4,'Frutales Talavera S.A',15,45.00,36.00,'2026-11-10 15:36:07'),
('FR-17','Rosal bajo 1Âª -En maceta-inicio brotación',4,'Frutales Talavera S.A',15,2.00,1.00,'2026-11-10 15:36:07'),
('FR-18','ROSAL TREPADOR',4,'Frutales Talavera S.A',350,4.00,3.00,'2026-11-10 15:36:07'),
('FR-19','Camelia Blanco, Chrysler Rojo, Soraya Naranja, ',4,'NaranjasValencianas.com',350,4.00,3.00,'2026-11-10 15:36:07'),
('FR-2','Naranjo -Plantón joven 1 año injerto',4,'NaranjasValencianas.com',15,6.00,4.00,'2026-11-10 15:36:07'),
('FR-20','Landora Amarillo, Rose Gaujard bicolor blanco-rojo',4,'Frutales Talavera S.A',350,4.00,3.00,'2026-11-10 15:36:07'),
('FR-21','Kordes Perfect bicolor rojo-amarillo, Roundelay rojo fuerte',4,'Frutales Talavera S.A',350,4.00,3.00,'2026-11-10 15:36:07'),
('FR-22','Pitimini rojo',4,'Frutales Talavera S.A',350,4.00,3.00,'2026-11-10 15:36:07'),
('FR-23','Rosal copa ',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-24','Albaricoquero Corbato',4,'Melocotones de Cieza S.A.',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-25','Albaricoquero Moniqui',4,'Melocotones de Cieza S.A.',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-26','Albaricoquero Kurrot',4,'Melocotones de Cieza S.A.',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-27','Cerezo Burlat',4,'Jerte Distribuciones S.L.',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-28','Cerezo Picota',4,'Jerte Distribuciones S.L.',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-29','Cerezo Napoleón',4,'Jerte Distribuciones S.L.',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-3','Naranjo 2 años injerto',4,'NaranjasValencianas.com',15,7.00,5.00,'2026-11-10 15:36:07'),
('FR-30','Ciruelo R. Claudia Verde   ',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-31','Ciruelo Santa Rosa',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-32','Ciruelo Golden Japan',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-33','Ciruelo Friar',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-34','Ciruelo Reina C. De Ollins',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-35','Ciruelo Claudia Negra',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-36','Granado Mollar de Elche',4,'Frutales Talavera S.A',400,9.00,7.00,'2026-11-10 15:36:07'),
('FR-37','Higuera Napolitana',4,'Frutales Talavera S.A',400,9.00,7.00,'2026-11-10 15:36:07'),
('FR-38','Higuera Verdal',4,'Frutales Talavera S.A',400,9.00,7.00,'2026-11-10 15:36:07'),
('FR-39','Higuera Breva',4,'Frutales Talavera S.A',400,9.00,7.00,'2026-11-10 15:36:07'),
('FR-4','Naranjo calibre 8/10',4,'NaranjasValencianas.com',15,29.00,23.00,'2026-11-10 15:36:07'),
('FR-40','Manzano Starking Delicious',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-41','Manzano Reineta',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-42','Manzano Golden Delicious',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-43','Membrillero Gigante de Wranja',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-44','Melocotonero Spring Crest',4,'Melocotones de Cieza S.A.',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-45','Melocotonero Amarillo de Agosto',4,'Melocotones de Cieza S.A.',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-46','Melocotonero Federica',4,'Melocotones de Cieza S.A.',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-47','Melocotonero Paraguayo',4,'Melocotones de Cieza S.A.',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-48','Nogal Común',4,'Frutales Talavera S.A',400,9.00,7.00,'2026-11-10 15:36:07'),
('FR-49','Parra Uva de Mesa',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-5','Mandarino -Plantón joven',4,'Frutales Talavera S.A',15,6.00,4.00,'2026-11-10 15:36:07'),
('FR-50','Peral Castell',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-51','Peral Williams',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-52','Peral Conference',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-53','Peral Blanq. de Aranjuez',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-54','Níspero Tanaca',4,'Frutales Talavera S.A',400,9.00,7.00,'2026-11-10 15:36:07'),
('FR-55','Olivo Cipresino',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-56','Nectarina',4,'Frutales Talavera S.A',400,8.00,6.00,'2026-11-10 15:36:07'),
('FR-57','Kaki Rojo Brillante',4,'NaranjasValencianas.com',400,9.00,7.00,'2026-11-10 15:36:07'),
('FR-58','Albaricoquero',4,'Melocotones de Cieza S.A.',200,11.00,8.00,'2026-11-10 15:36:07'),
('FR-59','Albaricoquero',4,'Melocotones de Cieza S.A.',200,22.00,17.00,'2026-11-10 15:36:07'),
('FR-6','Mandarino 2 años injerto',4,'Frutales Talavera S.A',15,7.00,5.00,'2026-11-10 15:36:07'),
('FR-60','Albaricoquero',4,'Melocotones de Cieza S.A.',200,32.00,25.00,'2026-11-10 15:36:07'),
('FR-61','Albaricoquero',4,'Melocotones de Cieza S.A.',200,49.00,39.00,'2026-11-10 15:36:07'),
('FR-62','Albaricoquero',4,'Melocotones de Cieza S.A.',200,70.00,56.00,'2026-11-10 15:36:07'),
('FR-63','Cerezo',4,'Jerte Distribuciones S.L.',300,11.00,8.00,'2026-11-10 15:36:07'),
('FR-64','Cerezo',4,'Jerte Distribuciones S.L.',15,22.00,17.00,'2026-11-10 15:36:07'),
('FR-65','Cerezo',4,'Jerte Distribuciones S.L.',200,32.00,25.00,'2026-11-10 15:36:07'),
('FR-66','Cerezo',4,'Jerte Distribuciones S.L.',50,49.00,39.00,'2026-11-10 15:36:07'),
('FR-67','Cerezo',4,'Jerte Distribuciones S.L.',50,70.00,56.00,'2026-11-10 15:36:07'),
('FR-68','Cerezo',4,'Jerte Distribuciones S.L.',50,80.00,64.00,'2026-11-10 15:36:07'),
('FR-69','Cerezo',4,'Jerte Distribuciones S.L.',50,91.00,72.00,'2026-11-10 15:36:07'),
('FR-7','Mandarino calibre 8/10',4,'Frutales Talavera S.A',15,29.00,23.00,'2026-11-10 15:36:07'),
('FR-70','Ciruelo',4,'Frutales Talavera S.A',50,11.00,8.00,'2026-11-10 15:36:07'),
('FR-71','Ciruelo',4,'Frutales Talavera S.A',50,22.00,17.00,'2026-11-10 15:36:07'),
('FR-72','Ciruelo',4,'Frutales Talavera S.A',50,32.00,25.00,'2026-11-10 15:36:07'),
('FR-73','Granado',4,'Frutales Talavera S.A',50,13.00,10.00,'2026-11-10 15:36:07'),
('FR-74','Granado',4,'Frutales Talavera S.A',50,22.00,17.00,'2026-11-10 15:36:07'),
('FR-75','Granado',4,'Frutales Talavera S.A',50,32.00,25.00,'2026-11-10 15:36:07'),
('FR-76','Granado',4,'Frutales Talavera S.A',50,49.00,39.00,'2026-11-10 15:36:07'),
('FR-77','Granado',4,'Frutales Talavera S.A',50,70.00,56.00,'2026-11-10 15:36:07'),
('FR-78','Higuera',4,'Frutales Talavera S.A',50,15.00,12.00,'2026-11-10 15:36:07'),
('FR-79','Higuera',4,'Frutales Talavera S.A',50,22.00,17.00,'2026-11-10 15:36:07'),
('FR-8','Limonero -Plantón joven',4,'NaranjasValencianas.com',15,6.00,4.00,'2026-11-10 15:36:07'),
('FR-80','Higuera',4,'Frutales Talavera S.A',50,32.00,25.00,'2026-11-10 15:36:07'),
('FR-81','Higuera',4,'Frutales Talavera S.A',50,49.00,39.00,'2026-11-10 15:36:07'),
('FR-82','Higuera',4,'Frutales Talavera S.A',50,70.00,56.00,'2026-11-10 15:36:07'),
('FR-83','Higuera',4,'Frutales Talavera S.A',50,80.00,64.00,'2026-11-10 15:36:07'),
('FR-84','Kaki',4,'NaranjasValencianas.com',50,13.00,10.00,'2026-11-10 15:36:07'),
('FR-85','Kaki',4,'NaranjasValencianas.com',50,70.00,56.00,'2026-11-10 15:36:07'),
('FR-86','Manzano',4,'Frutales Talavera S.A',50,11.00,8.00,'2026-11-10 15:36:07'),
('FR-87','Manzano',4,'Frutales Talavera S.A',50,22.00,17.00,'2026-11-10 15:36:07'),
('FR-88','Manzano',4,'Frutales Talavera S.A',50,32.00,25.00,'2026-11-10 15:36:07'),
('FR-89','Manzano',4,'Frutales Talavera S.A',50,49.00,39.00,'2026-11-10 15:36:07'),
('FR-9','Limonero calibre 8/10',4,'NaranjasValencianas.com',15,29.00,23.00,'2026-11-10 15:36:07'),
('FR-90','Níspero',4,'Frutales Talavera S.A',50,70.00,56.00,'2026-11-10 15:36:07'),
('FR-91','Níspero',4,'Frutales Talavera S.A',50,80.00,64.00,'2026-11-10 15:36:07'),
('FR-92','Melocotonero',4,'Melocotones de Cieza S.A.',50,11.00,8.00,'2026-11-10 15:36:07'),
('FR-93','Melocotonero',4,'Melocotones de Cieza S.A.',50,22.00,17.00,'2026-11-10 15:36:07'),
('FR-94','Melocotonero',4,'Melocotones de Cieza S.A.',50,32.00,25.00,'2026-11-10 15:36:07'),
('FR-95','Melocotonero',4,'Melocotones de Cieza S.A.',50,49.00,39.00,'2026-11-10 15:36:07'),
('FR-96','Membrillero',4,'Frutales Talavera S.A',50,11.00,8.00,'2026-11-10 15:36:07'),
('FR-97','Membrillero',4,'Frutales Talavera S.A',50,22.00,17.00,'2026-11-10 15:36:07'),
('FR-98','Membrillero',4,'Frutales Talavera S.A',50,32.00,25.00,'2026-11-10 15:36:07'),
('FR-99','Membrillero',4,'Frutales Talavera S.A',50,49.00,39.00,'2026-11-10 15:36:07'),
('OR-001','Arbustos Mix Maceta',5,'Valencia Garden Service',25,5.00,4.00,'2026-11-10 15:36:07'),
('OR-100','Mimosa Injerto CLASICA Dealbata ',5,'Viveros EL OASIS',100,12.00,9.00,'2026-11-10 15:36:07'),
('OR-101','Expositor Mimosa Semilla Mix',5,'Viveros EL OASIS',100,6.00,4.00,'2026-11-10 15:36:07'),
('OR-102','Mimosa Semilla Bayleyana  ',5,'Viveros EL OASIS',100,6.00,4.00,'2026-11-10 15:36:07'),
('OR-103','Mimosa Semilla Bayleyana   ',5,'Viveros EL OASIS',100,10.00,8.00,'2026-11-10 15:36:07'),
('OR-104','Mimosa Semilla Cyanophylla    ',5,'Viveros EL OASIS',100,10.00,8.00,'2026-11-10 15:36:07'),
('OR-105','Mimosa Semilla Espectabilis  ',5,'Viveros EL OASIS',100,6.00,4.00,'2026-11-10 15:36:07'),
('OR-106','Mimosa Semilla Longifolia   ',5,'Viveros EL OASIS',100,10.00,8.00,'2026-11-10 15:36:07'),
('OR-107','Mimosa Semilla Floribunda 4 estaciones',5,'Viveros EL OASIS',100,6.00,4.00,'2026-11-10 15:36:07'),
('OR-108','Abelia Floribunda',5,'Viveros EL OASIS',100,5.00,4.00,'2026-11-10 15:36:07'),
('OR-109','Callistemom (Mix)',5,'Viveros EL OASIS',100,5.00,4.00,'2026-11-10 15:36:07'),
('OR-110','Callistemom (Mix)',5,'Viveros EL OASIS',100,2.00,1.00,'2026-11-10 15:36:07'),
('OR-111','Corylus Avellana \"Contorta\"',5,'Viveros EL OASIS',100,5.00,4.00,'2026-11-10 15:36:07'),
('OR-112','Escallonia (Mix)',5,'Viveros EL OASIS',120,5.00,4.00,'2026-11-10 15:36:07'),
('OR-113','Evonimus Emerald Gayeti',5,'Viveros EL OASIS',120,5.00,4.00,'2026-11-10 15:36:07'),
('OR-114','Evonimus Pulchellus',5,'Viveros EL OASIS',120,5.00,4.00,'2026-11-10 15:36:07'),
('OR-115','Forsytia Intermedia \"Lynwood\"',5,'Viveros EL OASIS',120,7.00,5.00,'2026-11-10 15:36:07'),
('OR-116','Hibiscus Syriacus  \"Diana\" -Blanco Puro',5,'Viveros EL OASIS',120,7.00,5.00,'2026-11-10 15:36:07'),
('OR-117','Hibiscus Syriacus  \"Helene\" -Blanco-C.rojo',5,'Viveros EL OASIS',120,7.00,5.00,'2026-11-10 15:36:07'),
('OR-118','Hibiscus Syriacus \"Pink Giant\" Rosa',5,'Viveros EL OASIS',120,7.00,5.00,'2026-11-10 15:36:07'),
('OR-119','Laurus Nobilis Arbusto - Ramificado Bajo',5,'Viveros EL OASIS',120,5.00,4.00,'2026-11-10 15:36:07'),
('OR-120','Lonicera Nitida ',5,'Viveros EL OASIS',120,5.00,4.00,'2026-11-10 15:36:07'),
('OR-121','Lonicera Nitida \"Maigrum\"',5,'Viveros EL OASIS',120,5.00,4.00,'2026-11-10 15:36:07'),
('OR-122','Lonicera Pileata',5,'Viveros EL OASIS',120,5.00,4.00,'2026-11-10 15:36:07'),
('OR-123','Philadelphus \"Virginal\"',5,'Viveros EL OASIS',120,5.00,4.00,'2026-11-10 15:36:07'),
('OR-124','Prunus pisardii  ',5,'Viveros EL OASIS',120,5.00,4.00,'2026-11-10 15:36:07'),
('OR-125','Viburnum Tinus \"Eve Price\"',5,'Viveros EL OASIS',120,5.00,4.00,'2026-11-10 15:36:07'),
('OR-126','Weigelia \"Bristol Ruby\"',5,'Viveros EL OASIS',120,5.00,4.00,'2026-11-10 15:36:07'),
('OR-127','Camelia japonica',5,'Viveros EL OASIS',50,7.00,5.00,'2026-11-10 15:36:07'),
('OR-128','Camelia japonica ejemplar',5,'Viveros EL OASIS',50,98.00,78.00,'2026-11-10 15:36:07'),
('OR-129','Camelia japonica ejemplar',5,'Viveros EL OASIS',50,110.00,88.00,'2026-11-10 15:36:07'),
('OR-130','Callistemom COPA',5,'Viveros EL OASIS',50,18.00,14.00,'2026-11-10 15:36:07'),
('OR-131','Leptospermum formado PIRAMIDE',5,'Viveros EL OASIS',50,18.00,14.00,'2026-11-10 15:36:07'),
('OR-132','Leptospermum COPA',5,'Viveros EL OASIS',50,18.00,14.00,'2026-11-10 15:36:07'),
('OR-133','Nerium oleander-CALIDAD \"GARDEN\"',5,'Viveros EL OASIS',50,2.00,1.00,'2026-11-10 15:36:07'),
('OR-134','Nerium Oleander Arbusto GRANDE',5,'Viveros EL OASIS',100,38.00,30.00,'2026-11-10 15:36:07'),
('OR-135','Nerium oleander COPA  Calibre 6/8',5,'Viveros EL OASIS',100,5.00,4.00,'2026-11-10 15:36:07'),
('OR-136','Nerium oleander ARBOL Calibre 8/10',5,'Viveros EL OASIS',100,18.00,14.00,'2026-11-10 15:36:07'),
('OR-137','ROSAL TREPADOR',5,'Viveros EL OASIS',100,4.00,3.00,'2026-11-10 15:36:07'),
('OR-138','Camelia Blanco, Chrysler Rojo, Soraya Naranja, ',5,'Viveros EL OASIS',100,4.00,3.00,'2026-11-10 15:36:07'),
('OR-139','Landora Amarillo, Rose Gaujard bicolor blanco-rojo',5,'Viveros EL OASIS',100,4.00,3.00,'2026-11-10 15:36:07'),
('OR-140','Kordes Perfect bicolor rojo-amarillo, Roundelay rojo fuerte',5,'Viveros EL OASIS',100,4.00,3.00,'2026-11-10 15:36:07'),
('OR-141','Pitimini rojo',5,'Viveros EL OASIS',100,4.00,3.00,'2026-11-10 15:36:07'),
('OR-142','Solanum Jazminoide',5,'Viveros EL OASIS',100,2.00,1.00,'2026-11-10 15:36:07'),
('OR-143','Wisteria Sinensis  azul, rosa, blanca',5,'Viveros EL OASIS',100,9.00,7.00,'2026-11-10 15:36:07'),
('OR-144','Wisteria Sinensis INJERTADAS DECÓ',5,'Viveros EL OASIS',100,12.00,9.00,'2026-11-10 15:36:07'),
('OR-145','Bougamvillea Sanderiana Tutor',5,'Viveros EL OASIS',100,2.00,1.00,'2026-11-10 15:36:07'),
('OR-146','Bougamvillea Sanderiana Tutor',5,'Viveros EL OASIS',100,4.00,3.00,'2026-11-10 15:36:07'),
('OR-147','Bougamvillea Sanderiana Tutor',5,'Viveros EL OASIS',100,7.00,5.00,'2026-11-10 15:36:07'),
('OR-148','Bougamvillea Sanderiana Espaldera',5,'Viveros EL OASIS',100,7.00,5.00,'2026-11-10 15:36:07'),
('OR-149','Bougamvillea Sanderiana Espaldera',5,'Viveros EL OASIS',100,17.00,13.00,'2026-11-10 15:36:07'),
('OR-150','Bougamvillea roja, naranja',5,'Viveros EL OASIS',100,2.00,1.00,'2026-11-10 15:36:07'),
('OR-151','Bougamvillea Sanderiana, 3 tut. piramide',5,'Viveros EL OASIS',100,6.00,4.00,'2026-11-10 15:36:07'),
('OR-152','Expositor Árboles clima continental',5,'Viveros EL OASIS',100,6.00,4.00,'2026-11-10 15:36:07'),
('OR-153','Expositor Árboles clima mediterráneo',5,'Viveros EL OASIS',100,6.00,4.00,'2026-11-10 15:36:07'),
('OR-154','Expositor Árboles borde del mar',5,'Viveros EL OASIS',100,6.00,4.00,'2026-11-10 15:36:07'),
('OR-155','Acer Negundo  ',5,'Viveros EL OASIS',100,6.00,4.00,'2026-11-10 15:36:07'),
('OR-156','Acer platanoides  ',5,'Viveros EL OASIS',100,10.00,8.00,'2026-11-10 15:36:07'),
('OR-157','Acer Pseudoplatanus ',5,'Viveros EL OASIS',100,10.00,8.00,'2026-11-10 15:36:07'),
('OR-158','Brachychiton Acerifolius  ',5,'Viveros EL OASIS',100,6.00,4.00,'2026-11-10 15:36:07'),
('OR-159','Brachychiton Discolor  ',5,'Viveros EL OASIS',100,6.00,4.00,'2026-11-10 15:36:07'),
('OR-160','Brachychiton Rupestris',5,'Viveros EL OASIS',100,10.00,8.00,'2026-11-10 15:36:07'),
('OR-161','Cassia Corimbosa  ',5,'Viveros EL OASIS',100,6.00,4.00,'2026-11-10 15:36:07'),
('OR-162','Cassia Corimbosa ',5,'Viveros EL OASIS',100,10.00,8.00,'2026-11-10 15:36:07'),
('OR-163','Chitalpa Summer Bells   ',5,'Viveros EL OASIS',80,10.00,8.00,'2026-11-10 15:36:07'),
('OR-164','Erytrina Kafra',5,'Viveros EL OASIS',80,6.00,4.00,'2026-11-10 15:36:07'),
('OR-165','Erytrina Kafra',5,'Viveros EL OASIS',80,10.00,8.00,'2026-11-10 15:36:07'),
('OR-166','Eucalyptus Citriodora  ',5,'Viveros EL OASIS',80,6.00,4.00,'2026-11-10 15:36:07'),
('OR-167','Eucalyptus Ficifolia  ',5,'Viveros EL OASIS',80,6.00,4.00,'2026-11-10 15:36:07'),
('OR-168','Eucalyptus Ficifolia   ',5,'Viveros EL OASIS',80,10.00,8.00,'2026-11-10 15:36:07'),
('OR-169','Hibiscus Syriacus  Var. Injertadas 1 Tallo ',5,'Viveros EL OASIS',80,12.00,9.00,'2026-11-10 15:36:07'),
('OR-170','Lagunaria Patersonii  ',5,'Viveros EL OASIS',80,6.00,4.00,'2026-11-10 15:36:07'),
('OR-171','Lagunaria Patersonii   ',5,'Viveros EL OASIS',80,10.00,8.00,'2026-11-10 15:36:07'),
('OR-172','Lagunaria patersonii  calibre 8/10',5,'Viveros EL OASIS',80,18.00,14.00,'2026-11-10 15:36:07'),
('OR-173','Morus Alba  ',5,'Viveros EL OASIS',80,6.00,4.00,'2026-11-10 15:36:07'),
('OR-174','Morus Alba  calibre 8/10',5,'Viveros EL OASIS',80,18.00,14.00,'2026-11-10 15:36:07'),
('OR-175','Platanus Acerifolia   ',5,'Viveros EL OASIS',80,10.00,8.00,'2026-11-10 15:36:07'),
('OR-176','Prunus pisardii  ',5,'Viveros EL OASIS',80,10.00,8.00,'2026-11-10 15:36:07'),
('OR-177','Robinia Pseudoacacia Casque Rouge   ',5,'Viveros EL OASIS',80,15.00,12.00,'2026-11-10 15:36:07'),
('OR-178','Salix Babylonica  Pendula  ',5,'Viveros EL OASIS',80,6.00,4.00,'2026-11-10 15:36:07'),
('OR-179','Sesbania Punicea   ',5,'Viveros EL OASIS',80,6.00,4.00,'2026-11-10 15:36:07'),
('OR-180','Tamarix  Ramosissima Pink Cascade   ',5,'Viveros EL OASIS',80,6.00,4.00,'2026-11-10 15:36:07'),
('OR-181','Tamarix  Ramosissima Pink Cascade   ',5,'Viveros EL OASIS',80,10.00,8.00,'2026-11-10 15:36:07'),
('OR-182','Tecoma Stands   ',5,'Viveros EL OASIS',80,6.00,4.00,'2026-11-10 15:36:07'),
('OR-183','Tecoma Stands  ',5,'Viveros EL OASIS',80,10.00,8.00,'2026-11-10 15:36:07'),
('OR-184','Tipuana Tipu  ',5,'Viveros EL OASIS',80,6.00,4.00,'2026-11-10 15:36:07'),
('OR-185','Pleioblastus distichus-Bambú enano',5,'Viveros EL OASIS',80,6.00,4.00,'2026-11-10 15:36:07'),
('OR-186','Sasa palmata ',5,'Viveros EL OASIS',80,6.00,4.00,'2026-11-10 15:36:07'),
('OR-187','Sasa palmata ',5,'Viveros EL OASIS',80,10.00,8.00,'2026-11-10 15:36:07'),
('OR-188','Sasa palmata ',5,'Viveros EL OASIS',80,25.00,20.00,'2026-11-10 15:36:07'),
('OR-189','Phylostachys aurea',5,'Viveros EL OASIS',80,22.00,17.00,'2026-11-10 15:36:07'),
('OR-190','Phylostachys aurea',5,'Viveros EL OASIS',80,32.00,25.00,'2026-11-10 15:36:07'),
('OR-191','Phylostachys Bambusa Spectabilis',5,'Viveros EL OASIS',80,24.00,19.00,'2026-11-10 15:36:07'),
('OR-192','Phylostachys biseti',5,'Viveros EL OASIS',80,22.00,17.00,'2026-11-10 15:36:07'),
('OR-193','Phylostachys biseti',5,'Viveros EL OASIS',80,20.00,16.00,'2026-11-10 15:36:07'),
('OR-194','Pseudosasa japonica (Metake)',5,'Viveros EL OASIS',80,20.00,16.00,'2026-11-10 15:36:07'),
('OR-195','Pseudosasa japonica (Metake) ',5,'Viveros EL OASIS',80,6.00,4.00,'2026-11-10 15:36:07'),
('OR-196','Cedrus Deodara ',5,'Viveros EL OASIS',80,10.00,8.00,'2026-11-10 15:36:07'),
('OR-197','Cedrus Deodara \"Feeling Blue\" Novedad',5,'Viveros EL OASIS',80,12.00,9.00,'2026-11-10 15:36:07'),
('OR-198','Juniperus chinensis \"Blue Alps\"',5,'Viveros EL OASIS',80,4.00,3.00,'2026-11-10 15:36:07'),
('OR-199','Juniperus Chinensis Stricta',5,'Viveros EL OASIS',80,4.00,3.00,'2026-11-10 15:36:07'),
('OR-200','Juniperus horizontalis Wiltonii',5,'Viveros EL OASIS',80,4.00,3.00,'2026-11-10 15:36:07'),
('OR-201','Juniperus squamata \"Blue Star\"',5,'Viveros EL OASIS',80,4.00,3.00,'2026-11-10 15:36:07'),
('OR-202','Juniperus x media Phitzeriana verde',5,'Viveros EL OASIS',80,4.00,3.00,'2026-11-10 15:36:07'),
('OR-203','Pinus Canariensis',5,'Viveros EL OASIS',80,10.00,8.00,'2026-11-10 15:36:07'),
('OR-204','Pinus Halepensis',5,'Viveros EL OASIS',80,10.00,8.00,'2026-11-10 15:36:07'),
('OR-205','Pinus Pinea -Pino Piñonero',5,'Viveros EL OASIS',80,10.00,8.00,'2026-11-10 15:36:07'),
('OR-206','Thuja Esmeralda ',5,'Viveros EL OASIS',80,5.00,4.00,'2026-11-10 15:36:07'),
('OR-207','Tuja Occidentalis Woodwardii',5,'Viveros EL OASIS',80,4.00,3.00,'2026-11-10 15:36:07'),
('OR-208','Tuja orientalis \"Aurea nana\"',5,'Viveros EL OASIS',80,4.00,3.00,'2026-11-10 15:36:07'),
('OR-209','Archontophoenix Cunninghamiana',5,'Viveros EL OASIS',80,10.00,8.00,'2026-11-10 15:36:07'),
('OR-210','Beucarnea Recurvata',5,'Viveros EL OASIS',2,39.00,31.00,'2026-11-10 15:36:07'),
('OR-211','Beucarnea Recurvata',5,'Viveros EL OASIS',5,59.00,47.00,'2026-11-10 15:36:07'),
('OR-212','Bismarckia Nobilis',5,'Viveros EL OASIS',4,217.00,173.00,'2026-11-10 15:36:07'),
('OR-213','Bismarckia Nobilis',5,'Viveros EL OASIS',4,266.00,212.00,'2026-11-10 15:36:07'),
('OR-214','Brahea Armata',5,'Viveros EL OASIS',0,10.00,8.00,'2026-11-10 15:36:07'),
('OR-215','Brahea Armata',5,'Viveros EL OASIS',100,112.00,89.00,'2026-11-10 15:36:07'),
('OR-216','Brahea Edulis',5,'Viveros EL OASIS',100,19.00,15.00,'2026-11-10 15:36:07'),
('OR-217','Brahea Edulis',5,'Viveros EL OASIS',100,64.00,51.00,'2026-11-10 15:36:07'),
('OR-218','Butia Capitata',5,'Viveros EL OASIS',100,25.00,20.00,'2026-11-10 15:36:07'),
('OR-219','Butia Capitata',5,'Viveros EL OASIS',100,29.00,23.00,'2026-11-10 15:36:07'),
('OR-220','Butia Capitata',5,'Viveros EL OASIS',100,36.00,28.00,'2026-11-10 15:36:07'),
('OR-221','Butia Capitata',5,'Viveros EL OASIS',100,59.00,47.00,'2026-11-10 15:36:07'),
('OR-222','Butia Capitata',5,'Viveros EL OASIS',100,87.00,69.00,'2026-11-10 15:36:07'),
('OR-223','Chamaerops Humilis',5,'Viveros EL OASIS',100,4.00,3.00,'2026-11-10 15:36:07'),
('OR-224','Chamaerops Humilis',5,'Viveros EL OASIS',100,7.00,5.00,'2026-11-10 15:36:07'),
('OR-225','Chamaerops Humilis',5,'Viveros EL OASIS',100,10.00,8.00,'2026-11-10 15:36:07'),
('OR-226','Chamaerops Humilis',5,'Viveros EL OASIS',100,38.00,30.00,'2026-11-10 15:36:07'),
('OR-227','Chamaerops Humilis',5,'Viveros EL OASIS',100,64.00,51.00,'2026-11-10 15:36:07'),
('OR-228','Chamaerops Humilis \"Cerifera\"',5,'Viveros EL OASIS',100,32.00,25.00,'2026-11-10 15:36:07'),
('OR-229','Chrysalidocarpus Lutescens -ARECA',5,'Viveros EL OASIS',100,22.00,17.00,'2026-11-10 15:36:07'),
('OR-230','Cordyline Australis -DRACAENA',5,'Viveros EL OASIS',100,38.00,30.00,'2026-11-10 15:36:07'),
('OR-231','Cycas Revoluta',5,'Viveros EL OASIS',100,15.00,12.00,'2026-11-10 15:36:07'),
('OR-232','Cycas Revoluta',5,'Viveros EL OASIS',100,34.00,27.00,'2026-11-10 15:36:07'),
('OR-233','Dracaena Drago',5,'Viveros EL OASIS',1,13.00,10.00,'2026-11-10 15:36:07'),
('OR-234','Dracaena Drago',5,'Viveros EL OASIS',2,64.00,51.00,'2026-11-10 15:36:07'),
('OR-235','Dracaena Drago',5,'Viveros EL OASIS',2,92.00,73.00,'2026-11-10 15:36:07'),
('OR-236','Jubaea Chilensis',5,'Viveros EL OASIS',100,49.00,39.00,'2026-11-10 15:36:07'),
('OR-237','Livistonia Australis',5,'Viveros EL OASIS',50,19.00,15.00,'2026-11-10 15:36:07'),
('OR-238','Livistonia Decipiens',5,'Viveros EL OASIS',50,19.00,15.00,'2026-11-10 15:36:07'),
('OR-239','Livistonia Decipiens',5,'Viveros EL OASIS',50,49.00,39.00,'2026-11-10 15:36:07'),
('OR-240','Phoenix Canariensis',5,'Viveros EL OASIS',50,6.00,4.00,'2026-11-10 15:36:07'),
('OR-241','Phoenix Canariensis',5,'Viveros EL OASIS',50,19.00,15.00,'2026-11-10 15:36:07'),
('OR-242','Rhaphis Excelsa',5,'Viveros EL OASIS',50,21.00,16.00,'2026-11-10 15:36:07'),
('OR-243','Rhaphis Humilis',5,'Viveros EL OASIS',50,64.00,51.00,'2026-11-10 15:36:07'),
('OR-244','Sabal Minor',5,'Viveros EL OASIS',50,11.00,8.00,'2026-11-10 15:36:07'),
('OR-245','Sabal Minor',5,'Viveros EL OASIS',50,34.00,27.00,'2026-11-10 15:36:07'),
('OR-246','Trachycarpus Fortunei',5,'Viveros EL OASIS',50,18.00,14.00,'2026-11-10 15:36:07'),
('OR-247','Trachycarpus Fortunei',5,'Viveros EL OASIS',2,462.00,369.00,'2026-11-10 15:36:07'),
('OR-248','Washingtonia Robusta',5,'Viveros EL OASIS',15,3.00,2.00,'2026-11-10 15:36:07'),
('OR-249','Washingtonia Robusta',5,'Viveros EL OASIS',15,5.00,4.00,'2026-11-10 15:36:07'),
('OR-250','Yucca Jewel',5,'Viveros EL OASIS',15,10.00,8.00,'2026-11-10 15:36:07'),
('OR-251','Zamia Furfuracaea',5,'Viveros EL OASIS',15,168.00,134.00,'2026-11-10 15:36:07'),
('OR-99','Mimosa DEALBATA Gaulois Astier  ',5,'Viveros EL OASIS',100,14.00,11.00,'2026-11-10 15:36:07');
/*!40000 ALTER TABLE `stg_producto` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
