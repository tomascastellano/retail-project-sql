-- ============================================================
-- PROYECTO RETAIL - CODERHOUSE
-- Modulo 5: SQL Avanzado para Analisis de Datos
-- Pre-entrega: Analisis avanzado con Window Functions
-- Autor: Tomas Castellano
-- Motor de base de datos: PostgreSQL
-- ============================================================

-- OBJETIVO:
-- Generar un reporte mensual de ventas por categoria que incluya
-- el importe total, ranking mensual, acumulado historico y
-- clasificacion del rendimiento respecto de su promedio.

-- REQUISITOS DE EJECUCION:
-- Utilizar las tablas del esquema practica_m4, creadas mediante
-- el archivo datos-practica-modulo4.sql.

-- CRITERIOS DE NEGOCIO:
-- 1. Las ventas se miden por importe monetario, no por unidades.
-- 2. El importe se calcula con el precio registrado en productos,
--    ya que el dataset no almacena precios historicos de venta.
-- 3. Solo se incluyen meses y categorias con ventas registradas.
-- 4. El promedio historico incluye todos los meses registrados
--    de cada categoria, incluido el mes evaluado.
-- 5. Una venta igual o superior al promedio se considera exitosa.


-- ============================================================
-- CTE 1: ventas_mensuales
-- ============================================================

-- Relaciona las tres tablas mediante INNER JOIN.
-- DATE_TRUNC conserva el año y el mes, evitando mezclar
-- ventas de un mismo mes pertenecientes a distintos años.
-- SUM calcula el importe total de cada mes y categoria.
-- GROUP BY establece la granularidad mensual por categoria.

WITH ventas_mensuales AS (
    SELECT
        DATE_TRUNC('month', v.fecha)::DATE AS mes,
        c.nombre_categoria AS categoria,
        SUM(p.precio * v.cantidad) AS total_ventas
    FROM practica_m4.ventas AS v
    INNER JOIN practica_m4.productos AS p
        ON v.producto_id = p.producto_id
    INNER JOIN practica_m4.categorias AS c
        ON p.id_categoria = c.categoria_id
    GROUP BY
        DATE_TRUNC('month', v.fecha)::DATE,
        c.nombre_categoria
),


-- ============================================================
-- CTE 2: metricas_ventana
-- ============================================================

-- Utiliza los resultados de ventas_mensuales para calcular
-- indicadores mediante funciones de ventana, conservando
-- una fila por cada combinacion de mes y categoria.

metricas_ventana AS (
    SELECT
        mes,
        categoria,
        total_ventas,

        -- RANK reinicia las posiciones en cada mes.
        -- El orden descendente asigna el puesto 1 a la
        -- categoria con mayor importe de ventas.
        -- Los empates comparten posicion y generan saltos
        -- en las posiciones posteriores.

        RANK() OVER (
            PARTITION BY mes
            ORDER BY total_ventas DESC
        ) AS ranking_mensual,

        -- SUM OVER calcula un acumulado por categoria.
        -- ORDER BY mes garantiza el orden cronologico.
        -- El marco ROWS suma desde el primer registro
        -- de la categoria hasta el mes de la fila actual.
        -- El acumulado no se reinicia al cambiar de año.

        SUM(total_ventas) OVER (
            PARTITION BY categoria
            ORDER BY mes ASC
            ROWS BETWEEN UNBOUNDED PRECEDING
                AND CURRENT ROW
        ) AS ventas_acumuladas

    FROM ventas_mensuales
)


-- ============================================================
-- CONSULTA FINAL: clasificacion del rendimiento mensual
-- ============================================================

-- AVG OVER calcula el promedio mensual de cada categoria
-- sin reducir la cantidad de registros del reporte.
-- No se utiliza ORDER BY en esta ventana porque se busca
-- el promedio historico completo, no uno progresivo.
-- CASE WHEN compara cada importe mensual con ese promedio.
-- Se respetan exactamente las etiquetas de la consigna.
-- El orden final facilita la lectura cronologica del ranking.

SELECT
    mes,
    categoria,
    total_ventas,
    ranking_mensual,
    ventas_acumuladas,

    CASE
        WHEN total_ventas >= AVG(total_ventas) OVER (
            PARTITION BY categoria
        ) THEN 'Exitoso'
        ELSE 'Bajo el promedio'
    END AS clasificacion

FROM metricas_ventana
ORDER BY
    mes ASC,
    ranking_mensual ASC,
    categoria ASC;


-- ============================================================
-- VALIDACION DE RESULTADOS
-- ============================================================

-- Dataset original:
-- 10 ventas, 10 productos y 3 categorias.
-- Periodo analizado: marzo a mayo de 2024.
-- Registros esperados en el reporte: 8.

-- Importes acumulados finales:
-- Tecnologia: 1875.
-- Deportes:    850.
-- Hogar:       120.
-- Total:      2845.

-- Promedios historicos mensuales:
-- Tecnologia: 625.
-- Deportes:   283.3333 aproximadamente.
-- Hogar:       60.

-- Clasificacion esperada:
-- Exitoso: 3 registros.
-- Bajo el promedio: 5 registros.

-- Ejemplo de interpretacion:
-- Tecnologia lidera el ranking de mayo con ventas de 600,
-- pero queda Bajo el promedio porque su promedio es 625.
-- El ranking compara categorias dentro de un mes, mientras
-- que la clasificacion compara cada categoria con su historia.

-- Pruebas adicionales realizadas en DBeaver con datos ficticios:
-- Empates en RANK, igualdad con el promedio, cambio de año,
-- categorias con un unico mes y meses sin ventas registradas.
-- Los nueve registros de prueba coincidieron con lo esperado.

-- ============================================================
-- FIN DEL SCRIPT
 
