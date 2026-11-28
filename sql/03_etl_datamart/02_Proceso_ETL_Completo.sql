-- ============================================================================
-- SCRIPT 02: PROCESO ETL COMPLETO (Staging_Jardineria -> DM_Jardineria)
-- Arquitectura: Esquema Estrella para Análisis Comercial de Jardinería
-- Motor: MySQL 8.0+
-- ============================================================================

-- ============================================================================
-- FASE 1: EXTRACCIÓN Y LIMPIEZA INICIAL EN CAPA STAGING (Staging_Jardineria)
-- ============================================================================
DROP DATABASE IF EXISTS Staging_Jardineria;
CREATE DATABASE Staging_Jardineria CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE Staging_Jardineria;

CREATE TABLE stg_oficina AS
SELECT
    TRIM(codigo_oficina) AS codigo_oficina,
    TRIM(ciudad) AS ciudad,
    TRIM(pais) AS pais,
    COALESCE(TRIM(region), 'Sin Región') AS region
FROM jardineria.oficina;

CREATE TABLE stg_empleado AS
SELECT
    codigo_empleado,
    TRIM(CONCAT(nombre, ' ', apellido1, ' ', COALESCE(apellido2, ''))) AS nombre_completo,
    COALESCE(TRIM(puesto), 'Sin Cargo') AS puesto,
    TRIM(codigo_oficina) AS codigo_oficina
FROM jardineria.empleado;

CREATE TABLE stg_categoria AS
SELECT
    Id_Categoria,
    TRIM(Desc_Categoria) AS categoria
FROM jardineria.Categoria_producto;

CREATE TABLE stg_cliente AS
SELECT
    codigo_cliente,
    TRIM(nombre_cliente) AS nombre_cliente,
    TRIM(ciudad) AS ciudad,
    TRIM(pais) AS pais,
    COALESCE(limite_credito, 0) AS limite_credito,
    codigo_empleado_rep_ventas
FROM jardineria.cliente;

CREATE TABLE stg_producto AS
SELECT
    TRIM(codigo_producto) AS codigo_producto,
    TRIM(nombre) AS nombre_producto,
    Id_Categoria,
    COALESCE(TRIM(proveedor), 'Sin Proveedor') AS proveedor,
    precio_venta,
    COALESCE(precio_proveedor, 0) AS precio_proveedor
FROM jardineria.producto;

CREATE TABLE stg_pedido AS
SELECT
    codigo_pedido,
    fecha_pedido,
    fecha_entrega,
    TRIM(estado) AS estado,
    codigo_cliente
FROM jardineria.pedido;

CREATE TABLE stg_detalle_pedido AS
SELECT
    codigo_pedido,
    TRIM(codigo_producto) AS codigo_producto,
    cantidad,
    precio_unidad,
    (cantidad * precio_unidad) AS subtotal_linea
FROM jardineria.detalle_pedido;

-- ============================================================================
-- FASE 2: AUDITORÍA DE INTEGRIDAD EN STAGING
-- ============================================================================
SELECT 'oficina' AS entidad, (SELECT COUNT(*) FROM jardineria.oficina) AS origen, (SELECT COUNT(*) FROM stg_oficina) AS staging
UNION ALL SELECT 'empleado', (SELECT COUNT(*) FROM jardineria.empleado), (SELECT COUNT(*) FROM stg_empleado)
UNION ALL SELECT 'cliente', (SELECT COUNT(*) FROM jardineria.cliente), (SELECT COUNT(*) FROM stg_cliente)
UNION ALL SELECT 'producto', (SELECT COUNT(*) FROM jardineria.producto), (SELECT COUNT(*) FROM stg_producto)
UNION ALL SELECT 'pedido', (SELECT COUNT(*) FROM jardineria.pedido), (SELECT COUNT(*) FROM stg_pedido)
UNION ALL SELECT 'detalle_pedido', (SELECT COUNT(*) FROM jardineria.detalle_pedido), (SELECT COUNT(*) FROM stg_detalle_pedido);

-- ============================================================================
-- FASE 3: CONSTRUCCIÓN DEL DATA MART ESTRELLA (DM_Jardineria)
-- ============================================================================
DROP DATABASE IF EXISTS DM_Jardineria;
CREATE DATABASE DM_Jardineria CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE DM_Jardineria;

CREATE TABLE Dim_Tiempo (
    sk_tiempo INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL UNIQUE,
    anio INT NOT NULL,
    trimestre INT NOT NULL,
    mes INT NOT NULL,
    nombre_mes VARCHAR(20) NOT NULL,
    dia INT NOT NULL
);

CREATE TABLE Dim_Cliente (
    sk_cliente INT AUTO_INCREMENT PRIMARY KEY,
    codigo_cliente INT NOT NULL,
    nombre_cliente VARCHAR(50) NOT NULL,
    ciudad VARCHAR(50) NOT NULL,
    pais VARCHAR(50) NOT NULL,
    limite_credito DECIMAL(15,2) NOT NULL
);

CREATE TABLE Dim_Producto (
    sk_producto INT AUTO_INCREMENT PRIMARY KEY,
    codigo_producto VARCHAR(15) NOT NULL,
    nombre_producto VARCHAR(70) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    proveedor VARCHAR(50) NOT NULL,
    precio_venta DECIMAL(15,2) NOT NULL,
    precio_proveedor DECIMAL(15,2) NOT NULL
);

CREATE TABLE Dim_Empleado (
    sk_empleado INT AUTO_INCREMENT PRIMARY KEY,
    codigo_empleado INT NOT NULL,
    nombre_completo VARCHAR(150) NOT NULL,
    puesto VARCHAR(50) NOT NULL,
    ciudad_oficina VARCHAR(50) NOT NULL,
    pais_oficina VARCHAR(50) NOT NULL
);

CREATE TABLE Hechos_Ventas (
    sk_venta INT AUTO_INCREMENT PRIMARY KEY,
    sk_tiempo INT NOT NULL,
    sk_cliente INT NOT NULL,
    sk_producto INT NOT NULL,
    sk_empleado INT NOT NULL,
    codigo_pedido INT NOT NULL,
    estado_pedido VARCHAR(15) NOT NULL,
    cantidad INT NOT NULL,
    precio_unidad DECIMAL(15,2) NOT NULL,
    total_venta DECIMAL(15,2) NOT NULL,
    costo_total DECIMAL(15,2) NOT NULL,
    margen_ganancia DECIMAL(15,2) NOT NULL,
    FOREIGN KEY (sk_tiempo) REFERENCES Dim_Tiempo(sk_tiempo),
    FOREIGN KEY (sk_cliente) REFERENCES Dim_Cliente(sk_cliente),
    FOREIGN KEY (sk_producto) REFERENCES Dim_Producto(sk_producto),
    FOREIGN KEY (sk_empleado) REFERENCES Dim_Empleado(sk_empleado)
);

-- ============================================================================
-- FASE 4: TRANSFORMACIÓN Y CARGA DE DIMENSIONES Y HECHOS
-- ============================================================================
INSERT INTO Dim_Tiempo (fecha, anio, trimestre, mes, nombre_mes, dia)
SELECT DISTINCT
    fecha_pedido,
    YEAR(fecha_pedido),
    QUARTER(fecha_pedido),
    MONTH(fecha_pedido),
    MONTHNAME(fecha_pedido),
    DAY(fecha_pedido)
FROM Staging_Jardineria.stg_pedido
WHERE fecha_pedido IS NOT NULL;

INSERT INTO Dim_Cliente (codigo_cliente, nombre_cliente, ciudad, pais, limite_credito)
SELECT
    codigo_cliente,
    nombre_cliente,
    ciudad,
    pais,
    limite_credito
FROM Staging_Jardineria.stg_cliente;

INSERT INTO Dim_Producto (codigo_producto, nombre_producto, categoria, proveedor, precio_venta, precio_proveedor)
SELECT
    p.codigo_producto,
    p.nombre_producto,
    COALESCE(c.categoria, 'Sin Categoría'),
    p.proveedor,
    p.precio_venta,
    p.precio_proveedor
FROM Staging_Jardineria.stg_producto p
LEFT JOIN Staging_Jardineria.stg_categoria c
    ON p.Id_Categoria = c.Id_Categoria;

INSERT INTO Dim_Empleado (codigo_empleado, nombre_completo, puesto, ciudad_oficina, pais_oficina)
SELECT
    e.codigo_empleado,
    e.nombre_completo,
    e.puesto,
    o.ciudad,
    o.pais
FROM Staging_Jardineria.stg_empleado e
INNER JOIN Staging_Jardineria.stg_oficina o
    ON e.codigo_oficina = o.codigo_oficina;

INSERT INTO Hechos_Ventas (
    sk_tiempo, sk_cliente, sk_producto, sk_empleado,
    codigo_pedido, estado_pedido, cantidad, precio_unidad,
    total_venta, costo_total, margen_ganancia
)
SELECT
    dt.sk_tiempo,
    dc.sk_cliente,
    dp.sk_producto,
    de.sk_empleado,
    ped.codigo_pedido,
    ped.estado,
    det.cantidad,
    det.precio_unidad,
    det.subtotal_linea AS total_venta,
    (det.cantidad * prod.precio_proveedor) AS costo_total,
    (det.subtotal_linea - (det.cantidad * prod.precio_proveedor)) AS margen_ganancia
FROM Staging_Jardineria.stg_detalle_pedido det
INNER JOIN Staging_Jardineria.stg_pedido ped
    ON det.codigo_pedido = ped.codigo_pedido
INNER JOIN Staging_Jardineria.stg_cliente cli
    ON ped.codigo_cliente = cli.codigo_cliente
INNER JOIN Staging_Jardineria.stg_producto prod
    ON det.codigo_producto = prod.codigo_producto
INNER JOIN Dim_Tiempo dt
    ON ped.fecha_pedido = dt.fecha
INNER JOIN Dim_Cliente dc
    ON cli.codigo_cliente = dc.codigo_cliente
INNER JOIN Dim_Producto dp
    ON prod.codigo_producto = dp.codigo_producto
INNER JOIN Dim_Empleado de
    ON cli.codigo_empleado_rep_ventas = de.codigo_empleado;

-- ============================================================================
-- FASE 5: VERIFICACIÓN Y CUADRATURA FINANCIERA DEL DATA MART
-- ============================================================================
SELECT
    (SELECT SUM(cantidad * precio_unidad) FROM jardineria.detalle_pedido) AS total_ventas_origen,
    (SELECT SUM(total_venta) FROM DM_Jardineria.Hechos_Ventas) AS total_ventas_datamart,
    (SELECT SUM(costo_total) FROM DM_Jardineria.Hechos_Ventas) AS costo_total_datamart,
    (SELECT SUM(margen_ganancia) FROM DM_Jardineria.Hechos_Ventas) AS margen_total_datamart;

SELECT
    t.fecha,
    c.nombre_cliente,
    p.categoria,
    p.nombre_producto,
    e.nombre_completo AS vendedor,
    h.cantidad,
    h.total_venta,
    h.margen_ganancia
FROM Hechos_Ventas h
JOIN Dim_Tiempo t ON h.sk_tiempo = t.sk_tiempo
JOIN Dim_Cliente c ON h.sk_cliente = c.sk_cliente
JOIN Dim_Producto p ON h.sk_producto = p.sk_producto
JOIN Dim_Empleado e ON h.sk_empleado = e.sk_empleado
ORDER BY t.fecha;
