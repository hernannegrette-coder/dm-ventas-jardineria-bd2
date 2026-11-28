-- ============================================================================
-- SCRIPT 01: CREACIÓN Y POBLADO DE LA BASE DE DATOS ORIGEN (jardineria)
-- Motor: MySQL 8.0+
-- ============================================================================

DROP DATABASE IF EXISTS jardineria;
CREATE DATABASE jardineria CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE jardineria;

-- 1. Creación de tablas transaccionales
CREATE TABLE oficina (
    codigo_oficina VARCHAR(10) PRIMARY KEY,
    ciudad VARCHAR(30) NOT NULL,
    pais VARCHAR(50) NOT NULL,
    region VARCHAR(50),
    codigo_postal VARCHAR(10) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    linea_direccion1 VARCHAR(50) NOT NULL,
    linea_direccion2 VARCHAR(50)
);

CREATE TABLE empleado (
    codigo_empleado INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido1 VARCHAR(50) NOT NULL,
    apellido2 VARCHAR(50),
    extension VARCHAR(10) NOT NULL,
    email VARCHAR(100) NOT NULL,
    codigo_oficina VARCHAR(10) NOT NULL,
    codigo_jefe INT,
    puesto VARCHAR(50),
    FOREIGN KEY (codigo_oficina) REFERENCES oficina(codigo_oficina),
    FOREIGN KEY (codigo_jefe) REFERENCES empleado(codigo_empleado)
);

CREATE TABLE Categoria_producto (
    Id_Categoria INT PRIMARY KEY,
    Desc_Categoria VARCHAR(50) NOT NULL,
    descripcion_texto TEXT,
    descripcion_html TEXT,
    imagen VARCHAR(256)
);

CREATE TABLE cliente (
    codigo_cliente INT PRIMARY KEY,
    nombre_cliente VARCHAR(50) NOT NULL,
    nombre_contacto VARCHAR(30),
    apellido_contacto VARCHAR(30),
    telefono VARCHAR(15) NOT NULL,
    fax VARCHAR(15) NOT NULL,
    linea_direccion1 VARCHAR(50) NOT NULL,
    linea_direccion2 VARCHAR(50),
    ciudad VARCHAR(50) NOT NULL,
    region VARCHAR(50),
    pais VARCHAR(50),
    codigo_postal VARCHAR(10),
    codigo_empleado_rep_ventas INT,
    limite_credito DECIMAL(15,2),
    FOREIGN KEY (codigo_empleado_rep_ventas) REFERENCES empleado(codigo_empleado)
);

CREATE TABLE producto (
    codigo_producto VARCHAR(15) PRIMARY KEY,
    nombre VARCHAR(70) NOT NULL,
    Id_Categoria INT NOT NULL,
    dimensiones VARCHAR(25),
    proveedor VARCHAR(50),
    descripcion TEXT,
    cantidad_en_stock SMALLINT NOT NULL,
    precio_venta DECIMAL(15,2) NOT NULL,
    precio_proveedor DECIMAL(15,2),
    FOREIGN KEY (Id_Categoria) REFERENCES Categoria_producto(Id_Categoria)
);

CREATE TABLE pedido (
    codigo_pedido INT PRIMARY KEY,
    fecha_pedido DATE NOT NULL,
    fecha_esperada DATE NOT NULL,
    fecha_entrega DATE,
    estado VARCHAR(15) NOT NULL,
    comentarios TEXT,
    codigo_cliente INT NOT NULL,
    FOREIGN KEY (codigo_cliente) REFERENCES cliente(codigo_cliente)
);

CREATE TABLE detalle_pedido (
    codigo_pedido INT NOT NULL,
    codigo_producto VARCHAR(15) NOT NULL,
    cantidad INT NOT NULL,
    precio_unidad DECIMAL(15,2) NOT NULL,
    numero_linea SMALLINT NOT NULL,
    PRIMARY KEY (codigo_pedido, codigo_producto),
    FOREIGN KEY (codigo_pedido) REFERENCES pedido(codigo_pedido),
    FOREIGN KEY (codigo_producto) REFERENCES producto(codigo_producto)
);

CREATE TABLE pago (
    codigo_cliente INT NOT NULL,
    forma_pago VARCHAR(40) NOT NULL,
    id_transaccion VARCHAR(50) NOT NULL,
    fecha_pago DATE NOT NULL,
    total DECIMAL(15,2) NOT NULL,
    PRIMARY KEY (codigo_cliente, id_transaccion),
    FOREIGN KEY (codigo_cliente) REFERENCES cliente(codigo_cliente)
);

-- 2. Inserción de registros iniciales
INSERT INTO oficina (codigo_oficina, ciudad, pais, region, codigo_postal, telefono, linea_direccion1, linea_direccion2) VALUES
('BOG-CO', 'Bogotá', 'Colombia', 'Cundinamarca', '110111', '+57 601 5550101', 'Calle 93 # 14-20', 'Oficina 402'),
('MED-CO', 'Medellín', 'Colombia', 'Antioquia', '050021', '+57 604 5550202', 'Carrera 43A # 1-50', 'Torre 2 Piso 8'),
('MAD-ES', 'Madrid', 'España', 'Madrid', '28001', '+34 91 5550303', 'Calle de Serrano 45', NULL);

INSERT INTO empleado (codigo_empleado, nombre, apellido1, apellido2, extension, email, codigo_oficina, codigo_jefe, puesto) VALUES
(1, 'Marcos', 'Magaña', 'Pérez', '3897', 'mmagana@jardineria.com', 'MAD-ES', NULL, 'Director General'),
(2, 'Rubén', 'López', 'Martínez', '2899', 'rlopez@jardineria.com', 'BOG-CO', 1, 'Subdirector Ventas'),
(3, 'Alberto', 'Soria', 'Carrasco', '2837', 'asoria@jardineria.com', 'BOG-CO', 2, 'Representante Ventas'),
(4, 'María', 'Solís', 'Jerez', '2847', 'msolis@jardineria.com', 'MED-CO', 2, 'Representante Ventas');

INSERT INTO Categoria_producto (Id_Categoria, Desc_Categoria, descripcion_texto, descripcion_html, imagen) VALUES
(1, 'Herbáceas', 'Plantas ornamentales de exterior e interior', NULL, NULL),
(2, 'Herramientas', 'Herramientas manuales y eléctricas de jardinería', NULL, NULL),
(3, 'Aromáticas', 'Plantas aromáticas y medicinales', NULL, NULL),
(4, 'Frutales', 'Árboles frutales de cultivo doméstico', NULL, NULL);

INSERT INTO cliente (codigo_cliente, nombre_cliente, nombre_contacto, apellido_contacto, telefono, fax, linea_direccion1, linea_direccion2, ciudad, region, pais, codigo_postal, codigo_empleado_rep_ventas, limite_credito) VALUES
(1, 'Viveros El Bosque', 'Carlos', 'Gómez', '3105551111', '6015551112', 'Av. Suba # 115-30', NULL, 'Bogotá', 'Cundinamarca', 'Colombia', '111111', 3, 15000.00),
(2, 'Jardines del Valle', 'Laura', 'Restrepo', '3155552222', '6045552223', 'Calle 10 # 32-18', NULL, 'Medellín', 'Antioquia', 'Colombia', '050022', 4, 22000.00),
(3, 'Paisajismo Urbano SAS', 'Andrés', 'Mejía', '3005553333', '6015553334', 'Carrera 7 # 72-41', 'Local 3', 'Bogotá', 'Cundinamarca', 'Colombia', '110221', 3, 30000.00),
(4, 'Verde Hogar Ltda', 'Sofía', 'Navarro', '3205554444', '6045554445', 'Transversal Superior # 12-40', NULL, 'Medellín', 'Antioquia', 'Colombia', '050021', 4, 12000.00);

INSERT INTO producto (codigo_producto, nombre, Id_Categoria, dimensiones, proveedor, descripcion, cantidad_en_stock, precio_venta, precio_proveedor) VALUES
('HB-101', 'Helecho Boston', 1, '30x30 cm', 'Viveros Sabana', 'Helecho frondoso para sombra', 120, 25.00, 12.00),
('HR-201', 'Tijera de Podar Acero', 2, '22 cm', 'AgroTools', 'Tijera ergonómica de corte limpio', 85, 40.00, 21.00),
('AR-301', 'Lavanda Inglesa', 3, '20x20 cm', 'Aromas del Campo', 'Planta aromática resistente al sol', 200, 18.00, 8.50),
('FR-401', 'Limonero Tahití Enano', 4, '90 cm', 'Frutales del Sur', 'Árbol cítrico apto para maceta', 45, 75.00, 42.00),
('HR-202', 'Pala de Mano Reforzada', 2, '30 cm', 'AgroTools', 'Pala metálica con mango antideslizante', 150, 22.00, 10.00);

INSERT INTO pedido (codigo_pedido, fecha_pedido, fecha_esperada, fecha_entrega, estado, comentarios, codigo_cliente) VALUES
(1, '2025-01-15', '2025-01-20', '2025-01-19', 'Entregado', 'Entrega completa sin novedades', 1),
(2, '2025-02-10', '2025-02-15', '2025-02-14', 'Entregado', 'Cliente solicita factura electrónica', 2),
(3, '2025-03-05', '2025-03-10', '2025-03-10', 'Entregado', NULL, 3),
(4, '2025-04-18', '2025-04-23', '2025-04-22', 'Entregado', 'Pedido recurrente mensual', 1),
(5, '2025-05-02', '2025-05-08', NULL, 'Pendiente', 'En preparación en bodega', 4);

INSERT INTO detalle_pedido (codigo_pedido, codigo_producto, cantidad, precio_unidad, numero_linea) VALUES
(1, 'HB-101', 10, 25.00, 1),
(1, 'HR-201', 5, 40.00, 2),
(2, 'FR-401', 6, 75.00, 1),
(2, 'AR-301', 15, 18.00, 2),
(3, 'HB-101', 20, 25.00, 1),
(3, 'HR-202', 12, 22.00, 2),
(4, 'FR-401', 4, 75.00, 1),
(5, 'AR-301', 25, 18.00, 1);

INSERT INTO pago (codigo_cliente, forma_pago, id_transaccion, fecha_pago, total) VALUES
(1, 'Transferencia', 'TRX-2025-001', '2025-01-19', 450.00),
(2, 'Transferencia', 'TRX-2025-002', '2025-02-14', 720.00),
(3, 'Tarjeta Crédito', 'TRX-2025-003', '2025-03-10', 764.00),
(1, 'Transferencia', 'TRX-2025-004', '2025-04-22', 300.00);
