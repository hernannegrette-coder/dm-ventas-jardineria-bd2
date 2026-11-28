/* =====================================================================
   BASES DE DATOS II - Base de datos STAGING a partir de Jardineria
   Motor: MySQL (MySQL Workbench)
   Antes de ejecutar: correr jardineria_mysql.sql para crear y llenar
   la base jardineria.
   Tablas de staging: las siete que usa el modelo estrella (categoria,
   producto, pedido, detalle de pedido, cliente, empleado y oficina).
   La tabla pago no se traslada.
   Preguntas del data mart: producto mas vendido, categoria con mas
   productos y año con mas ventas.
   ===================================================================== */


/* ---------------------------------------------------------------------
   1. REVISION DE LOS DATOS DE ORIGEN (se ejecuta sobre jardineria)
   --------------------------------------------------------------------- */
USE jardineria;

-- 1.1 Volumen por tabla
SELECT 'oficina' AS tabla, COUNT(*) AS filas FROM oficina
UNION ALL SELECT 'empleado', COUNT(*) FROM empleado
UNION ALL SELECT 'Categoria_producto', COUNT(*) FROM Categoria_producto
UNION ALL SELECT 'cliente', COUNT(*) FROM cliente
UNION ALL SELECT 'pedido', COUNT(*) FROM pedido
UNION ALL SELECT 'producto', COUNT(*) FROM producto
UNION ALL SELECT 'detalle_pedido', COUNT(*) FROM detalle_pedido
UNION ALL SELECT 'pago', COUNT(*) FROM pago;

-- 1.2 Productos por categoria
SELECT c.Desc_Categoria, COUNT(p.ID_producto) AS productos
FROM Categoria_producto c
LEFT JOIN producto p ON p.Categoria = c.Id_Categoria
GROUP BY c.Desc_Categoria;

-- 1.3 Clientes duplicados (mismo nombre)
SELECT nombre_cliente, COUNT(*) AS veces
FROM cliente
GROUP BY nombre_cliente
HAVING COUNT(*) > 1;

-- 1.4 Pedidos duplicados (mismas fechas, estado y cliente)
SELECT fecha_pedido, fecha_esperada, fecha_entrega, estado, ID_cliente, COUNT(*) AS veces
FROM pedido
GROUP BY fecha_pedido, fecha_esperada, fecha_entrega, estado, ID_cliente
HAVING COUNT(*) > 1;

-- 1.5 Fechas incoherentes
SELECT ID_pedido, fecha_pedido, fecha_esperada, fecha_entrega, estado
FROM pedido
WHERE fecha_esperada < fecha_pedido
   OR fecha_entrega  < fecha_pedido;

-- 1.6 Estado que no cuadra con la fecha de entrega
SELECT ID_pedido, estado, fecha_entrega
FROM pedido
WHERE (estado = 'Entregado' AND fecha_entrega IS NULL)
   OR (estado IN ('Pendiente', 'Rechazado') AND fecha_entrega IS NOT NULL);

-- 1.7 Detalles huerfanos (sin pedido o sin producto)
SELECT d.ID_pedido, d.ID_producto
FROM detalle_pedido d
LEFT JOIN pedido   pe ON pe.ID_pedido   = d.ID_pedido
LEFT JOIN producto pr ON pr.ID_producto = d.ID_producto
WHERE pe.ID_pedido IS NULL OR pr.ID_producto IS NULL;

-- 1.8 Pedidos por estado (para decidir cuales cuentan como venta)
SELECT estado, COUNT(*) AS pedidos
FROM pedido
GROUP BY estado;

-- 1.9 Lineas con precio vendido distinto al precio de lista
SELECT COUNT(*) AS lineas_con_precio_distinto
FROM detalle_pedido d
JOIN producto p ON p.ID_producto = d.ID_producto
WHERE d.precio_unidad <> p.precio_venta;


/* ---------------------------------------------------------------------
   2. CREACION DE LA BASE STAGING
   --------------------------------------------------------------------- */
DROP DATABASE IF EXISTS staging_jardineria;
CREATE DATABASE staging_jardineria CHARACTER SET utf8mb4;
USE staging_jardineria;

-- Sin llaves primarias ni foraneas a proposito: el staging recibe los datos
-- tal como vienen, duplicados incluidos. La limpieza se hace en la etapa de
-- transformacion del ETL.

CREATE TABLE stg_categoria_producto (
    id_categoria    INT          NULL,
    desc_categoria  VARCHAR(50)  NULL,
    fecha_carga     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE stg_producto (
    id_producto        VARCHAR(15)   NULL,
    nombre             VARCHAR(70)   NULL,
    id_categoria       INT           NULL,
    proveedor          VARCHAR(50)   NULL,
    cantidad_en_stock  SMALLINT      NULL,
    precio_venta       NUMERIC(15,2) NULL,
    precio_proveedor   NUMERIC(15,2) NULL,
    fecha_carga        DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE stg_pedido (
    id_pedido     INT          NULL,
    fecha_pedido  DATE         NULL,
    estado        VARCHAR(15)  NULL,
    id_cliente    INT          NULL,
    fecha_carga   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE stg_detalle_pedido (
    id_pedido      INT           NULL,
    id_producto    VARCHAR(15)   NULL,
    cantidad       INT           NULL,
    precio_unidad  NUMERIC(15,2) NULL,
    numero_linea   SMALLINT      NULL,
    fecha_carga    DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE stg_cliente (
    id_cliente              INT           NULL,
    nombre_cliente          VARCHAR(50)   NULL,
    nombre_contacto         VARCHAR(30)   NULL,
    apellido_contacto       VARCHAR(30)   NULL,
    linea_direccion1        VARCHAR(50)   NULL,
    linea_direccion2        VARCHAR(50)   NULL,
    ciudad                  VARCHAR(50)   NULL,
    region                  VARCHAR(50)   NULL,
    pais                    VARCHAR(50)   NULL,
    id_empleado_rep_ventas  INT           NULL,
    limite_credito          NUMERIC(15,2) NULL,
    fecha_carga             DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE stg_empleado (
    id_empleado  INT          NULL,
    nombre       VARCHAR(50)  NULL,
    apellido1    VARCHAR(50)  NULL,
    apellido2    VARCHAR(50)  NULL,
    puesto       VARCHAR(50)  NULL,
    id_oficina   INT          NULL,
    id_jefe      INT          NULL,
    fecha_carga  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE stg_oficina (
    id_oficina   INT          NULL,
    ciudad       VARCHAR(30)  NULL,
    pais         VARCHAR(50)  NULL,
    fecha_carga  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP
);


/* ---------------------------------------------------------------------
   3. CARGA DESDE JARDINERIA (se puede volver a ejecutar: vacia y recarga)
   --------------------------------------------------------------------- */
TRUNCATE TABLE stg_categoria_producto;
TRUNCATE TABLE stg_producto;
TRUNCATE TABLE stg_pedido;
TRUNCATE TABLE stg_detalle_pedido;
TRUNCATE TABLE stg_cliente;
TRUNCATE TABLE stg_empleado;
TRUNCATE TABLE stg_oficina;

INSERT INTO stg_categoria_producto (id_categoria, desc_categoria)
SELECT Id_Categoria, Desc_Categoria
FROM jardineria.Categoria_producto;

INSERT INTO stg_producto
    (id_producto, nombre, id_categoria, proveedor,
     cantidad_en_stock, precio_venta, precio_proveedor)
SELECT ID_producto, nombre, Categoria, proveedor,
       cantidad_en_stock, precio_venta, precio_proveedor
FROM jardineria.producto;

INSERT INTO stg_pedido (id_pedido, fecha_pedido, estado, id_cliente)
SELECT ID_pedido, fecha_pedido, estado, ID_cliente
FROM jardineria.pedido;

INSERT INTO stg_detalle_pedido
    (id_pedido, id_producto, cantidad, precio_unidad, numero_linea)
SELECT ID_pedido, ID_producto, cantidad, precio_unidad, numero_linea
FROM jardineria.detalle_pedido;

INSERT INTO stg_cliente
    (id_cliente, nombre_cliente, nombre_contacto, apellido_contacto,
     linea_direccion1, linea_direccion2, ciudad, region, pais,
     id_empleado_rep_ventas, limite_credito)
SELECT ID_cliente, nombre_cliente, nombre_contacto, apellido_contacto,
       linea_direccion1, linea_direccion2, ciudad, region, pais,
       ID_empleado_rep_ventas, limite_credito
FROM jardineria.cliente;

INSERT INTO stg_empleado
    (id_empleado, nombre, apellido1, apellido2, puesto, id_oficina, id_jefe)
SELECT ID_empleado, nombre, apellido1, apellido2, puesto, ID_oficina, ID_jefe
FROM jardineria.empleado;

INSERT INTO stg_oficina (id_oficina, ciudad, pais)
SELECT ID_oficina, ciudad, pais
FROM jardineria.oficina;


/* ---------------------------------------------------------------------
   4. VERIFICACION DE LA CARGA
   --------------------------------------------------------------------- */
SELECT 'stg_categoria_producto' AS tabla, COUNT(*) AS filas FROM stg_categoria_producto
UNION ALL SELECT 'stg_producto', COUNT(*) FROM stg_producto
UNION ALL SELECT 'stg_pedido', COUNT(*) FROM stg_pedido
UNION ALL SELECT 'stg_detalle_pedido', COUNT(*) FROM stg_detalle_pedido
UNION ALL SELECT 'stg_cliente', COUNT(*) FROM stg_cliente
UNION ALL SELECT 'stg_empleado', COUNT(*) FROM stg_empleado
UNION ALL SELECT 'stg_oficina', COUNT(*) FROM stg_oficina;


/* ---------------------------------------------------------------------
   5. VALIDACION: ORIGEN VS STAGING
   --------------------------------------------------------------------- */
-- 5.1 Conteo de filas (la columna diferencia debe dar 0 en las cuatro)
SELECT 'categoria_producto' AS tabla,
       (SELECT COUNT(*) FROM jardineria.Categoria_producto) AS origen,
       (SELECT COUNT(*) FROM stg_categoria_producto)        AS staging,
       (SELECT COUNT(*) FROM jardineria.Categoria_producto)
     - (SELECT COUNT(*) FROM stg_categoria_producto)        AS diferencia
UNION ALL
SELECT 'producto',
       (SELECT COUNT(*) FROM jardineria.producto),
       (SELECT COUNT(*) FROM stg_producto),
       (SELECT COUNT(*) FROM jardineria.producto) - (SELECT COUNT(*) FROM stg_producto)
UNION ALL
SELECT 'pedido',
       (SELECT COUNT(*) FROM jardineria.pedido),
       (SELECT COUNT(*) FROM stg_pedido),
       (SELECT COUNT(*) FROM jardineria.pedido) - (SELECT COUNT(*) FROM stg_pedido)
UNION ALL
SELECT 'detalle_pedido',
       (SELECT COUNT(*) FROM jardineria.detalle_pedido),
       (SELECT COUNT(*) FROM stg_detalle_pedido),
       (SELECT COUNT(*) FROM jardineria.detalle_pedido) - (SELECT COUNT(*) FROM stg_detalle_pedido)
UNION ALL
SELECT 'cliente',
       (SELECT COUNT(*) FROM jardineria.cliente),
       (SELECT COUNT(*) FROM stg_cliente),
       (SELECT COUNT(*) FROM jardineria.cliente) - (SELECT COUNT(*) FROM stg_cliente)
UNION ALL
SELECT 'empleado',
       (SELECT COUNT(*) FROM jardineria.empleado),
       (SELECT COUNT(*) FROM stg_empleado),
       (SELECT COUNT(*) FROM jardineria.empleado) - (SELECT COUNT(*) FROM stg_empleado)
UNION ALL
SELECT 'oficina',
       (SELECT COUNT(*) FROM jardineria.oficina),
       (SELECT COUNT(*) FROM stg_oficina),
       (SELECT COUNT(*) FROM jardineria.oficina) - (SELECT COUNT(*) FROM stg_oficina);

-- 5.2 Totales de control (unidades y valor vendido deben coincidir)
SELECT 'origen' AS fuente, SUM(cantidad) AS unidades, SUM(cantidad * precio_unidad) AS valor
FROM jardineria.detalle_pedido
UNION ALL
SELECT 'staging', SUM(cantidad), SUM(cantidad * precio_unidad)
FROM stg_detalle_pedido;

-- 5.3 Llaves nulas (todo debe dar 0)
SELECT
  (SELECT COUNT(*) FROM stg_producto       WHERE id_producto IS NULL) AS producto_sin_id,
  (SELECT COUNT(*) FROM stg_pedido         WHERE id_pedido   IS NULL) AS pedido_sin_id,
  (SELECT COUNT(*) FROM stg_detalle_pedido WHERE id_pedido IS NULL OR id_producto IS NULL) AS detalle_sin_llave;

-- 5.4 Detalles sin pedido o sin producto dentro de staging (debe dar 0)
SELECT COUNT(*) AS detalles_huerfanos
FROM stg_detalle_pedido d
LEFT JOIN stg_producto p  ON p.id_producto = d.id_producto
LEFT JOIN stg_pedido   pe ON pe.id_pedido  = d.id_pedido
WHERE p.id_producto IS NULL OR pe.id_pedido IS NULL;

-- 5.5 Pedidos cuyo cliente no existe en staging (los 5 del cliente 38)
SELECT COUNT(*) AS pedidos_sin_cliente
FROM stg_pedido p
LEFT JOIN stg_cliente c ON c.id_cliente = p.id_cliente
WHERE c.id_cliente IS NULL;

-- 5.6 Muestra de los datos cargados
SELECT * FROM stg_producto LIMIT 5;
SELECT * FROM stg_pedido LIMIT 5;
