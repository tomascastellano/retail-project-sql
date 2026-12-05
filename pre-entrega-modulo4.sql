-- =====================================================
-- PRE-ENTREGA MODULO 4
-- Consultas multicapa para analisis de negocio
-- Autor: Tomas Castellano
-- Curso: SQL - Coderhouse
-- Motor de base de datos: PostgreSQL
-- Esquema: practica_m4
-- =====================================================

-- Objetivo:
-- Analizar los ingresos por categoria, identificar
-- clientes sin compras y conocer las preferencias
-- de compra de cada cliente.

-- =====================================================
-- Consulta 1: Rentabilidad por categoria
-- =====================================================
-- Problema de negocio:
-- Identificar las categorias que generan mayores ingresos
-- para orientar las decisiones comerciales y de inventario.
-- Umbral definido en $500 porque permite identificar las
-- categorias con mayor volumen de ingresos en este dataset.
-- Se calculan ingresos, no rentabilidad neta, ya que
-- no contamos con informacion sobre los costos.

SELECT c.nombre_categoria,
       SUM(v.cantidad) AS unidades_vendidas,
       SUM(p.precio * v.cantidad) AS ingreso_total
FROM practica_m4.ventas AS v
INNER JOIN practica_m4.productos AS p
    ON v.producto_id = p.producto_id
INNER JOIN practica_m4.categorias AS c
    ON p.id_categoria = c.categoria_id
GROUP BY c.categoria_id,
         c.nombre_categoria
HAVING SUM(p.precio * v.cantidad) > 500
ORDER BY ingreso_total DESC;

-- =====================================================
-- Consulta 2: Clientes sin compras
-- =====================================================
-- Problema de negocio:
-- Identificar clientes registrados que aun no realizaron
-- compras para orientar campañas comerciales destinadas
-- a incentivar su primera compra.

SELECT c.cliente_id,
       c.nombre AS nombre_cliente,
       COALESCE(SUM(v.cantidad), 0) AS unidades_compradas
FROM practica_m4.clientes AS c
LEFT JOIN practica_m4.ventas AS v
    ON c.cliente_id = v.cliente_id
WHERE v.venta_id IS NULL
GROUP BY c.cliente_id,
         c.nombre
ORDER BY c.nombre ASC;

-- =====================================================
-- Consulta 3: Top de compras por cliente
-- =====================================================
-- Problema de negocio:
-- Identificar las preferencias de compra de cada cliente
-- y la fecha de su ultima transaccion para personalizar
-- promociones y desarrollar estrategias de fidelizacion.
-- El producto favorito se determina por la cantidad
-- de operaciones de compra, no por unidades compradas.
-- En caso de empate, se prioriza el orden alfabetico
-- del producto y luego su identificador.

SELECT c.nombre AS nombre_cliente,
       (
           SELECT p.nombre
           FROM practica_m4.ventas AS v2
           INNER JOIN practica_m4.productos AS p
               ON v2.producto_id = p.producto_id
           WHERE v2.cliente_id = c.cliente_id
           GROUP BY p.producto_id,
                    p.nombre
           ORDER BY COUNT(*) DESC,
                    p.nombre ASC,
                    p.producto_id ASC
           LIMIT 1
       ) AS producto_mas_comprado,
       MAX(v.fecha) AS fecha_ultima_transaccion
FROM practica_m4.clientes AS c
INNER JOIN practica_m4.ventas AS v
    ON c.cliente_id = v.cliente_id
GROUP BY c.cliente_id,
         c.nombre
ORDER BY c.nombre ASC;