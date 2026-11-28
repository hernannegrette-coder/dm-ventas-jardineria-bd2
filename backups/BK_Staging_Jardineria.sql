-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
-- Host: localhost    Database: Staging_Jardineria
-- ------------------------------------------------------
-- Server version	8.0.36

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `Staging_Jardineria` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `Staging_Jardineria`;

DROP TABLE IF EXISTS `stg_oficina`;
CREATE TABLE `stg_oficina` (
  `codigo_oficina` varchar(10) NOT NULL,
  `ciudad` varchar(30) NOT NULL,
  `pais` varchar(50) NOT NULL,
  `region` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `stg_oficina` WRITE;
INSERT INTO `stg_oficina` VALUES
('BOG-CO','Bogotá','Colombia','Cundinamarca'),
('MAD-ES','Madrid','España','Madrid'),
('MED-CO','Medellín','Colombia','Antioquia');
UNLOCK TABLES;

DROP TABLE IF EXISTS `stg_empleado`;
CREATE TABLE `stg_empleado` (
  `codigo_empleado` int NOT NULL,
  `nombre_completo` varchar(152) NOT NULL,
  `puesto` varchar(50) NOT NULL,
  `codigo_oficina` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `stg_empleado` WRITE;
INSERT INTO `stg_empleado` VALUES
(1,'Marcos Magaña Pérez','Director General','MAD-ES'),
(2,'Rubén López Martínez','Subdirector Ventas','BOG-CO'),
(3,'Alberto Soria Carrasco','Representante Ventas','BOG-CO'),
(4,'María Solís Jerez','Representante Ventas','MED-CO');
UNLOCK TABLES;

DROP TABLE IF EXISTS `stg_categoria`;
CREATE TABLE `stg_categoria` (
  `Id_Categoria` int NOT NULL,
  `categoria` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `stg_categoria` WRITE;
INSERT INTO `stg_categoria` VALUES
(1,'Herbáceas'),
(2,'Herramientas'),
(3,'Aromáticas'),
(4,'Frutales');
UNLOCK TABLES;

DROP TABLE IF EXISTS `stg_cliente`;
CREATE TABLE `stg_cliente` (
  `codigo_cliente` int NOT NULL,
  `nombre_cliente` varchar(50) NOT NULL,
  `ciudad` varchar(50) NOT NULL,
  `pais` varchar(50) NOT NULL,
  `limite_credito` decimal(15,2) NOT NULL,
  `codigo_empleado_rep_ventas` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `stg_cliente` WRITE;
INSERT INTO `stg_cliente` VALUES
(1,'Viveros El Bosque','Bogotá','Colombia',15000.00,3),
(2,'Jardines del Valle','Medellín','Colombia',22000.00,4),
(3,'Paisajismo Urbano SAS','Bogotá','Colombia',30000.00,3),
(4,'Verde Hogar Ltda','Medellín','Colombia',12000.00,4);
UNLOCK TABLES;

DROP TABLE IF EXISTS `stg_producto`;
CREATE TABLE `stg_producto` (
  `codigo_producto` varchar(15) NOT NULL,
  `nombre_producto` varchar(70) NOT NULL,
  `Id_Categoria` int NOT NULL,
  `proveedor` varchar(50) NOT NULL,
  `precio_venta` decimal(15,2) NOT NULL,
  `precio_proveedor` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `stg_producto` WRITE;
INSERT INTO `stg_producto` VALUES
('AR-301','Lavanda Inglesa',3,'Aromas del Campo',18.00,8.50),
('FR-401','Limonero Tahití Enano',4,'Frutales del Sur',75.00,42.00),
('HB-101','Helecho Boston',1,'Viveros Sabana',25.00,12.00),
('HR-201','Tijera de Podar Acero',2,'AgroTools',40.00,21.00),
('HR-202','Pala de Mano Reforzada',2,'AgroTools',22.00,10.00);
UNLOCK TABLES;

DROP TABLE IF EXISTS `stg_pedido`;
CREATE TABLE `stg_pedido` (
  `codigo_pedido` int NOT NULL,
  `fecha_pedido` date NOT NULL,
  `fecha_entrega` date DEFAULT NULL,
  `estado` varchar(15) NOT NULL,
  `codigo_cliente` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `stg_pedido` WRITE;
INSERT INTO `stg_pedido` VALUES
(1,'2025-01-15','2025-01-19','Entregado',1),
(2,'2025-02-10','2025-02-14','Entregado',2),
(3,'2025-03-05','2025-03-10','Entregado',3),
(4,'2025-04-18','2025-04-22','Entregado',1),
(5,'2025-05-02',NULL,'Pendiente',4);
UNLOCK TABLES;

DROP TABLE IF EXISTS `stg_detalle_pedido`;
CREATE TABLE `stg_detalle_pedido` (
  `codigo_pedido` int NOT NULL,
  `codigo_producto` varchar(15) NOT NULL,
  `cantidad` int NOT NULL,
  `precio_unidad` decimal(15,2) NOT NULL,
  `subtotal_linea` decimal(25,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `stg_detalle_pedido` WRITE;
INSERT INTO `stg_detalle_pedido` VALUES
(1,'HB-101',10,25.00,250.00),
(1,'HR-201',5,40.00,200.00),
(2,'AR-301',15,18.00,270.00),
(2,'FR-401',6,75.00,450.00),
(3,'HB-101',20,25.00,500.00),
(3,'HR-202',12,22.00,264.00),
(4,'FR-401',4,75.00,300.00),
(5,'AR-301',25,18.00,450.00);
UNLOCK TABLES;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
