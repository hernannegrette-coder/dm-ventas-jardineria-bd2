-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
-- Host: localhost    Database: DM_Jardineria
-- ------------------------------------------------------
-- Server version	8.0.36

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `DM_Jardineria` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `DM_Jardineria`;

DROP TABLE IF EXISTS `Dim_Tiempo`;
CREATE TABLE `Dim_Tiempo` (
  `sk_tiempo` int NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `anio` int NOT NULL,
  `trimestre` int NOT NULL,
  `mes` int NOT NULL,
  `nombre_mes` varchar(20) NOT NULL,
  `dia` int NOT NULL,
  PRIMARY KEY (`sk_tiempo`),
  UNIQUE KEY `fecha` (`fecha`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `Dim_Tiempo` WRITE;
INSERT INTO `Dim_Tiempo` VALUES
(1,'2025-01-15',2025,1,1,'January',15),
(2,'2025-02-10',2025,1,2,'February',10),
(3,'2025-03-05',2025,1,3,'March',5),
(4,'2025-04-18',2025,2,4,'April',18),
(5,'2025-05-02',2025,2,5,'May',2);
UNLOCK TABLES;

DROP TABLE IF EXISTS `Dim_Cliente`;
CREATE TABLE `Dim_Cliente` (
  `sk_cliente` int NOT NULL AUTO_INCREMENT,
  `codigo_cliente` int NOT NULL,
  `nombre_cliente` varchar(50) NOT NULL,
  `ciudad` varchar(50) NOT NULL,
  `pais` varchar(50) NOT NULL,
  `limite_credito` decimal(15,2) NOT NULL,
  PRIMARY KEY (`sk_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `Dim_Cliente` WRITE;
INSERT INTO `Dim_Cliente` VALUES
(1,1,'Viveros El Bosque','Bogotá','Colombia',15000.00),
(2,2,'Jardines del Valle','Medellín','Colombia',22000.00),
(3,3,'Paisajismo Urbano SAS','Bogotá','Colombia',30000.00),
(4,4,'Verde Hogar Ltda','Medellín','Colombia',12000.00);
UNLOCK TABLES;

DROP TABLE IF EXISTS `Dim_Producto`;
CREATE TABLE `Dim_Producto` (
  `sk_producto` int NOT NULL AUTO_INCREMENT,
  `codigo_producto` varchar(15) NOT NULL,
  `nombre_producto` varchar(70) NOT NULL,
  `categoria` varchar(50) NOT NULL,
  `proveedor` varchar(50) NOT NULL,
  `precio_venta` decimal(15,2) NOT NULL,
  `precio_proveedor` decimal(15,2) NOT NULL,
  PRIMARY KEY (`sk_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `Dim_Producto` WRITE;
INSERT INTO `Dim_Producto` VALUES
(1,'AR-301','Lavanda Inglesa','Aromáticas','Aromas del Campo',18.00,8.50),
(2,'FR-401','Limonero Tahití Enano','Frutales','Frutales del Sur',75.00,42.00),
(3,'HB-101','Helecho Boston','Herbáceas','Viveros Sabana',25.00,12.00),
(4,'HR-201','Tijera de Podar Acero','Herramientas','AgroTools',40.00,21.00),
(5,'HR-202','Pala de Mano Reforzada','Herramientas','AgroTools',22.00,10.00);
UNLOCK TABLES;

DROP TABLE IF EXISTS `Dim_Empleado`;
CREATE TABLE `Dim_Empleado` (
  `sk_empleado` int NOT NULL AUTO_INCREMENT,
  `codigo_empleado` int NOT NULL,
  `nombre_completo` varchar(150) NOT NULL,
  `puesto` varchar(50) NOT NULL,
  `ciudad_oficina` varchar(50) NOT NULL,
  `pais_oficina` varchar(50) NOT NULL,
  PRIMARY KEY (`sk_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `Dim_Empleado` WRITE;
INSERT INTO `Dim_Empleado` VALUES
(1,1,'Marcos Magaña Pérez','Director General','Madrid','España'),
(2,2,'Rubén López Martínez','Subdirector Ventas','Bogotá','Colombia'),
(3,3,'Alberto Soria Carrasco','Representante Ventas','Bogotá','Colombia'),
(4,4,'María Solís Jerez','Representante Ventas','Medellín','Colombia');
UNLOCK TABLES;

DROP TABLE IF EXISTS `Hechos_Ventas`;
CREATE TABLE `Hechos_Ventas` (
  `sk_venta` int NOT NULL AUTO_INCREMENT,
  `sk_tiempo` int NOT NULL,
  `sk_cliente` int NOT NULL,
  `sk_producto` int NOT NULL,
  `sk_empleado` int NOT NULL,
  `codigo_pedido` int NOT NULL,
  `estado_pedido` varchar(15) NOT NULL,
  `cantidad` int NOT NULL,
  `precio_unidad` decimal(15,2) NOT NULL,
  `total_venta` decimal(15,2) NOT NULL,
  `costo_total` decimal(15,2) NOT NULL,
  `margen_ganancia` decimal(15,2) NOT NULL,
  PRIMARY KEY (`sk_venta`),
  KEY `sk_tiempo` (`sk_tiempo`),
  KEY `sk_cliente` (`sk_cliente`),
  KEY `sk_producto` (`sk_producto`),
  KEY `sk_empleado` (`sk_empleado`),
  CONSTRAINT `Hechos_Ventas_ibfk_1` FOREIGN KEY (`sk_tiempo`) REFERENCES `Dim_Tiempo` (`sk_tiempo`),
  CONSTRAINT `Hechos_Ventas_ibfk_2` FOREIGN KEY (`sk_cliente`) REFERENCES `Dim_Cliente` (`sk_cliente`),
  CONSTRAINT `Hechos_Ventas_ibfk_3` FOREIGN KEY (`sk_producto`) REFERENCES `Dim_Producto` (`sk_producto`),
  CONSTRAINT `Hechos_Ventas_ibfk_4` FOREIGN KEY (`sk_empleado`) REFERENCES `Dim_Empleado` (`sk_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `Hechos_Ventas` WRITE;
INSERT INTO `Hechos_Ventas` VALUES
(1,1,1,3,3,1,'Entregado',10,25.00,250.00,120.00,130.00),
(2,1,1,4,3,1,'Entregado',5,40.00,200.00,105.00,95.00),
(3,2,2,1,4,2,'Entregado',15,18.00,270.00,127.50,142.50),
(4,2,2,2,4,2,'Entregado',6,75.00,450.00,252.00,198.00),
(5,3,3,3,3,3,'Entregado',20,25.00,500.00,240.00,260.00),
(6,3,3,5,3,3,'Entregado',12,22.00,264.00,120.00,144.00),
(7,4,1,2,3,4,'Entregado',4,75.00,300.00,168.00,132.00),
(8,5,4,1,4,5,'Pendiente',25,18.00,450.00,212.50,237.50);
UNLOCK TABLES;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
