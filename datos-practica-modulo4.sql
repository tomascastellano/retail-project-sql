-- =====================================================
-- DATOS DE PRACTICA - MODULO 4
-- Autor: Tomas Castellano
-- Curso: SQL - Coderhouse
-- Motor de base de datos: PostgreSQL
-- =====================================================

-- Datos utilizados para reproducir las consultas
-- de la pre-entrega del modulo 4.
-- Ejecutar una sola vez sobre una base de datos
-- que no contenga las tablas del esquema practica_m4.

BEGIN;

CREATE SCHEMA IF NOT EXISTS practica_m4;

-- =====================================================
-- Creacion de tablas
-- =====================================================

CREATE TABLE practica_m4.categorias (
    categoria_id SERIAL PRIMARY KEY,
    nombre_categoria VARCHAR(50) NOT NULL
);

CREATE TABLE practica_m4.productos (
    producto_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio NUMERIC(10,2) NOT NULL,
    id_categoria INT REFERENCES
        practica_m4.categorias(categoria_id)
);

CREATE TABLE practica_m4.clientes (
    cliente_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE practica_m4.ventas (
    venta_id SERIAL PRIMARY KEY,
    cliente_id INT REFERENCES
        practica_m4.clientes(cliente_id),
    producto_id INT REFERENCES
        practica_m4.productos(producto_id),
    cantidad INT NOT NULL,
    fecha DATE NOT NULL
);

-- =====================================================
-- Carga de categorias
-- =====================================================

INSERT INTO practica_m4.categorias (nombre_categoria)
VALUES
    ('Tecnología'),
    ('Hogar'),
    ('Deportes');

-- =====================================================
-- Carga de clientes
-- =====================================================

INSERT INTO practica_m4.clientes (nombre)
VALUES
    ('Ana'),
    ('Bruno'),
    ('Carla'),
    ('Diego'),
    ('Elena');

-- =====================================================
-- Carga de productos
-- =====================================================

INSERT INTO practica_m4.productos
    (nombre, precio, id_categoria)
VALUES
    ('Notebook', 1200, 1),
    ('Mouse', 25, 1),
    ('Monitor', 300, 1),
    ('Licuadora', 80, 2),
    ('Sartén', 40, 2),
    ('Aspiradora', 150, 2),
    ('Pelota', 30, 3),
    ('Bicicleta', 500, 3),
    ('Mancuernas', 60, 3),
    ('Carpa', 200, 3);

-- =====================================================
-- Carga de ventas
-- =====================================================

INSERT INTO practica_m4.ventas
    (cliente_id, producto_id, cantidad, fecha)
VALUES
    (1, 2, 2, '2024-03-01'),
    (1, 1, 1, '2024-03-05'),
    (1, 2, 1, '2024-04-10'),
    (2, 4, 1, '2024-03-07'),
    (2, 8, 1, '2024-04-02'),
    (3, 7, 3, '2024-03-15'),
    (3, 7, 2, '2024-04-20'),
    (3, 10, 1, '2024-05-01'),
    (4, 3, 2, '2024-05-03'),
    (4, 5, 1, '2024-05-04');

COMMIT;
