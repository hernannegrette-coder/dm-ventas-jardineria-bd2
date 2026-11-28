-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
-- Host: localhost    Database: jardineria
-- ------------------------------------------------------
-- Server version	8.0.36

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `jardineria` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `jardineria`;

DROP TABLE IF EXISTS `oficina`;
CREATE TABLE `oficina` (
  `codigo_oficina` varchar(10) NOT NULL,
  `ciudad` varchar(30) NOT NULL,
  `pais` varchar(50) NOT NULL,
  `region` varchar(50) DEFAULT NULL,
  `codigo_postal` varchar(10) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `linea_direccion1` varchar(50) NOT NULL,
  `linea_direccion2` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`codigo_oficina`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `oficina` WRITE;
INSERT INTO `oficina` VALUES
('BOG-CO','Bogotá','Colombia','Cundinamarca','110111','+57 601 5550101','Calle 93 # 14-20','Oficina 402'),
('MAD-ES','Madrid','España','Madrid','28001','+34 91 5550303','Calle de Serrano 45',NULL),
('MED-CO','Medellín','Colombia','Antioquia','050021','+57 604 5550202','Carrera 43A # 1-50','Torre 2 Piso 8');
UNLOCK TABLES;

DROP TABLE IF EXISTS `empleado`;
CREATE TABLE `empleado` (
  `codigo_empleado` int NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido1` varchar(50) NOT NULL,
  `apellido2` varchar(50) DEFAULT NULL,
  `extension` varchar(10) NOT NULL,
  `email` varchar(100) NOT NULL,
  `codigo_oficina` varchar(10) NOT NULL,
  `codigo_jefe` int DEFAULT NULL,
  `puesto` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`codigo_empleado`),
  KEY `codigo_oficina` (`codigo_oficina`),
  KEY `codigo_jefe` (`codigo_jefe`),
  CONSTRAINT `empleado_ibfk_1` FOREIGN KEY (`codigo_oficina`) REFERENCES `oficina` (`codigo_oficina`),
  CONSTRAINT `empleado_ibfk_2` FOREIGN KEY (`codigo_jefe`) REFERENCES `empleado` (`codigo_empleado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `empleado` WRITE;
INSERT INTO `empleado` VALUES
(1,'Marcos','Magaña','Pérez','3897','mmagana@jardineria.com','MAD-ES',NULL,'Director General'),
(2,'Rubén','López','Martínez','2899','rlopez@jardineria.com','BOG-CO',1,'Subdirector Ventas'),
(3,'Alberto','Soria','Carrasco','2837','asoria@jardineria.com','BOG-CO',2,'Representante Ventas'),
(4,'María','Solís','Jerez','2847','msolis@jardineria.com','MED-CO',2,'Representante Ventas');
UNLOCK TABLES;

DROP TABLE IF EXISTS `Categoria_producto`;
CREATE TABLE `Categoria_producto` (
  `Id_Categoria` int NOT NULL,
  `Desc_Categoria` varchar(50) NOT NULL,
  `descripcion_texto` text,
  `descripcion_html` text,
  `imagen` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`Id_Categoria`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `Categoria_producto` WRITE;
INSERT INTO `Categoria_producto` VALUES
(1,'Herbáceas','Plantas ornamentales de exterior e interior',NULL,NULL),
(2,'Herramientas','Herramientas manuales y eléctricas de jardinería',NULL,NULL),
(3,'Aromáticas','Plantas aromáticas y medicinales',NULL,NULL),
(4,'Frutales','Árboles frutales de cultivo doméstico',NULL,NULL);
UNLOCK TABLES;

DROP TABLE IF EXISTS `cliente`;
CREATE TABLE `cliente` (
  `codigo_cliente` int NOT NULL,
  `nombre_cliente` varchar(50) NOT NULL,
  `nombre_contacto` varchar(30) DEFAULT NULL,
  `apellido_contacto` varchar(30) DEFAULT NULL,
  `telefono` varchar(15) NOT NULL,
  `fax` varchar(15) NOT NULL,
  `linea_direccion1` varchar(50) NOT NULL,
  `linea_direccion2` varchar(50) DEFAULT NULL,
  `ciudad` varchar(50) NOT NULL,
  `region` varchar(50) DEFAULT NULL,
  `pais` varchar(50) DEFAULT NULL,
  `codigo_postal` varchar(10) DEFAULT NULL,
  `codigo_empleado_rep_ventas` int DEFAULT NULL,
  `limite_credito` decimal(15,2) DEFAULT NULL,
  PRIMARY KEY (`codigo_cliente`),
  KEY `codigo_empleado_rep_ventas` (`codigo_empleado_rep_ventas`),
  CONSTRAINT `cliente_ibfk_1` FOREIGN KEY (`codigo_empleado_rep_ventas`) REFERENCES `empleado` (`codigo_empleado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `cliente` WRITE;
INSERT INTO `cliente` VALUES
(1,'Viveros El Bosque','Carlos','Gómez','3105551111','6015551112','Av. Suba # 115-30',NULL,'Bogotá','Cundinamarca','Colombia','111111',3,15000.00),
(2,'Jardines del Valle','Laura','Restrepo','3155552222','6045552223','Calle 10 # 32-18',NULL,'Medellín','Antioquia','Colombia','050022',4,22000.00),
(3,'Paisajismo Urbano SAS','Andrés','Mejía','3005553333','6015553334','Carrera 7 # 72-41','Local 3','Bogotá','Cundinamarca','Colombia','110221',3,30000.00),
(4,'Verde Hogar Ltda','Sofía','Navarro','3205554444','6045554445','Transversal Superior # 12-40',NULL,'Medellín','Antioquia','Colombia','050021',4,12000.00);
UNLOCK TABLES;

DROP TABLE IF EXISTS `producto`;
CREATE TABLE `producto` (
  `codigo_producto` varchar(15) NOT NULL,
  `nombre` varchar(70) NOT NULL,
  `Id_Categoria` int NOT NULL,
  `dimensiones` varchar(25) DEFAULT NULL,
  `proveedor` varchar(50) DEFAULT NULL,
  `descripcion` text,
  `cantidad_en_stock` smallint NOT NULL,
  `precio_venta` decimal(15,2) NOT NULL,
  `precio_proveedor` decimal(15,2) DEFAULT NULL,
  PRIMARY KEY (`codigo_producto`),
  KEY `Id_Categoria` (`Id_Categoria`),
  CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`Id_Categoria`) REFERENCES `Categoria_producto` (`Id_Categoria`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `producto` WRITE;
INSERT INTO `producto` VALUES
('AR-301','Lavanda Inglesa',3,'20x20 cm','Aromas del Campo','Planta aromática resistente al sol',200,18.00,8.50),
('FR-401','Limonero Tahití Enano',4,'90 cm','Frutales del Sur','Árbol cítrico apto para maceta',45,75.00,42.00),
('HB-101','Helecho Boston',1,'30x30 cm','Viveros Sabana','Helecho frondoso para sombra',120,25.00,12.00),
('HR-201','Tijera de Podar Acero',2,'22 cm','AgroTools','Tijera ergonómica de corte limpio',85,40.00,21.00),
('HR-202','Pala de Mano Reforzada',2,'30 cm','AgroTools','Pala metálica con mango antideslizante',150,22.00,10.00);
UNLOCK TABLES;

DROP TABLE IF EXISTS `pedido`;
CREATE TABLE `pedido` (
  `codigo_pedido` int NOT NULL,
  `fecha_pedido` date NOT NULL,
  `fecha_esperada` date NOT NULL,
  `fecha_entrega` date DEFAULT NULL,
  `estado` varchar(15) NOT NULL,
  `comentarios` text,
  `codigo_cliente` int NOT NULL,
  PRIMARY KEY (`codigo_pedido`),
  KEY `codigo_cliente` (`codigo_cliente`),
  CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`codigo_cliente`) REFERENCES `cliente` (`codigo_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `pedido` WRITE;
INSERT INTO `pedido` VALUES
(1,'2025-01-15','2025-01-20','2025-01-19','Entregado','Entrega completa sin novedades',1),
(2,'2025-02-10','2025-02-15','2025-02-14','Entregado','Cliente solicita factura electrónica',2),
(3,'2025-03-05','2025-03-10','2025-03-10','Entregado',NULL,3),
(4,'2025-04-18','2025-04-23','2025-04-22','Entregado','Pedido recurrente mensual',1),
(5,'2025-05-02','2025-05-08',NULL,'Pendiente','En preparación en bodega',4);
UNLOCK TABLES;

DROP TABLE IF EXISTS `detalle_pedido`;
CREATE TABLE `detalle_pedido` (
  `codigo_pedido` int NOT NULL,
  `codigo_producto` varchar(15) NOT NULL,
  `cantidad` int NOT NULL,
  `precio_unidad` decimal(15,2) NOT NULL,
  `numero_linea` smallint NOT NULL,
  PRIMARY KEY (`codigo_pedido`,`codigo_producto`),
  KEY `codigo_producto` (`codigo_producto`),
  CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`codigo_pedido`) REFERENCES `pedido` (`codigo_pedido`),
  CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`codigo_producto`) REFERENCES `producto` (`codigo_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `detalle_pedido` WRITE;
INSERT INTO `detalle_pedido` VALUES
(1,'HB-101',10,25.00,1),
(1,'HR-201',5,40.00,2),
(2,'AR-301',15,18.00,2),
(2,'FR-401',6,75.00,1),
(3,'HB-101',20,25.00,1),
(3,'HR-202',12,22.00,2),
(4,'FR-401',4,75.00,1),
(5,'AR-301',25,18.00,1);
UNLOCK TABLES;

DROP TABLE IF EXISTS `pago`;
CREATE TABLE `pago` (
  `codigo_cliente` int NOT NULL,
  `forma_pago` varchar(40) NOT NULL,
  `id_transaccion` varchar(50) NOT NULL,
  `fecha_pago` date NOT NULL,
  `total` decimal(15,2) NOT NULL,
  PRIMARY KEY (`codigo_cliente`,`id_transaccion`),
  CONSTRAINT `pago_ibfk_1` FOREIGN KEY (`codigo_cliente`) REFERENCES `cliente` (`codigo_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `pago` WRITE;
INSERT INTO `pago` VALUES
(1,'Transferencia','TRX-2025-001','2025-01-19',450.00),
(1,'Transferencia','TRX-2025-004','2025-04-22',300.00),
(2,'Transferencia','TRX-2025-002','2025-02-14',720.00),
(3,'Tarjeta Crédito','TRX-2025-003','2025-03-10',764.00);
UNLOCK TABLES;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
