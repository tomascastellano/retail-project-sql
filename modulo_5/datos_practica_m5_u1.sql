-- Módulo 5 - Unidad 1
-- Preparación de los datos para el análisis con CTEs.
-- Autor: Tomas Castellano

-- Requisito previo:
-- Ejecutar el archivo datos-practica-modulo4.sql.

-- Crear un esquema independiente.
CREATE SCHEMA IF NOT EXISTS practica_m5_u1;

-- Crear la tabla de regiones.
CREATE TABLE practica_m5_u1.regiones (
    region_id SERIAL PRIMARY KEY,
    nombre_region VARCHAR(50) NOT NULL
);

-- Crear la tabla de productos.
CREATE TABLE practica_m5_u1.productos (
    producto_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio NUMERIC(10,2) NOT NULL
);

-- Crear la tabla de ventas.
CREATE TABLE practica_m5_u1.ventas (
    venta_id SERIAL PRIMARY KEY,
    region_id INT NOT NULL REFERENCES
        practica_m5_u1.regiones(region_id),
    producto_id INT NOT NULL REFERENCES
        practica_m5_u1.productos(producto_id),
    cantidad INT NOT NULL,
    monto NUMERIC(12,2) NOT NULL,
    fecha DATE NOT NULL
);

-- Insertar regiones ficticias.
INSERT INTO practica_m5_u1.regiones (nombre_region)
VALUES
    ('Norte'),
    ('Sur'),
    ('Este'),
    ('Oeste');

-- Copiar los productos del Módulo 4.
INSERT INTO practica_m5_u1.productos (
    producto_id,
    nombre,
    precio
)
SELECT
    producto_id,
    nombre,
    precio
FROM practica_m4.productos;

-- Actualizar la secuencia de productos.
SELECT setval(
    pg_get_serial_sequence(
        'practica_m5_u1.productos',
        'producto_id'
    ),
    (SELECT MAX(producto_id)
     FROM practica_m5_u1.productos)
);

-- Copiar las ventas del Módulo 4.
-- Se utilizan los identificadores de los clientes
-- para asignar regiones ficticias.
INSERT INTO practica_m5_u1.ventas (
    region_id,
    producto_id,
    cantidad,
    monto,
    fecha
)
SELECT
    v.cliente_id,
    v.producto_id,
    v.cantidad,
    p.precio * v.cantidad,
    v.fecha
FROM practica_m4.ventas AS v
INNER JOIN practica_m4.productos AS p
    ON v.producto_id = p.producto_id;