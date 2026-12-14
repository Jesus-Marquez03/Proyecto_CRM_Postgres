\set ON_ERROR_STOP on
SET search_path TO crm, public;

-- Ejercicio 1
CREATE OR REPLACE VIEW vw_clientes_asesores AS
SELECT c.cliente_id, c.nombre_razon_social AS cliente,
       cat.nombre AS categoria, a.asesor_id,
       a.nombres || ' ' || a.apellidos AS asesor
FROM clientes c
JOIN categorias_cliente cat ON cat.categoria_id = c.categoria_id
JOIN asesores a ON a.asesor_id = c.asesor_id;

-- Ejercicio 3
CREATE OR REPLACE VIEW vw_valor_total_oportunidad AS
SELECT o.oportunidad_id, o.titulo, o.estado,
       COALESCE(SUM(d.cantidad * d.precio_unitario),0)::numeric(16,2) AS valor_total
FROM oportunidades o
LEFT JOIN detalle_oportunidad d ON d.oportunidad_id = o.oportunidad_id
GROUP BY o.oportunidad_id, o.titulo, o.estado;

-- Ejercicio 5
CREATE OR REPLACE VIEW vw_resumen_oportunidades_cliente AS
WITH valor_por_oportunidad AS (
    SELECT o.oportunidad_id, o.cliente_id, o.estado,
           COALESCE(SUM(d.cantidad * d.precio_unitario),0)::numeric(16,2) AS valor
    FROM oportunidades o
    LEFT JOIN detalle_oportunidad d ON d.oportunidad_id = o.oportunidad_id
    GROUP BY o.oportunidad_id, o.cliente_id, o.estado
)
SELECT c.cliente_id, c.nombre_razon_social AS cliente,
       COUNT(v.oportunidad_id) FILTER (WHERE v.estado = 'abierta') AS oportunidades_abiertas,
       COUNT(v.oportunidad_id) FILTER (WHERE v.estado = 'ganada') AS oportunidades_ganadas,
       COUNT(v.oportunidad_id) FILTER (WHERE v.estado = 'perdida') AS oportunidades_perdidas,
       COALESCE(SUM(v.valor) FILTER (WHERE v.estado = 'ganada'),0)::numeric(16,2)
           AS valor_oportunidades_ganadas
FROM clientes c
LEFT JOIN valor_por_oportunidad v ON v.cliente_id = c.cliente_id
GROUP BY c.cliente_id, c.nombre_razon_social;

-- Ejercicio avanzado 25: fuente única de la vista compartida.
CREATE OR REPLACE VIEW vw_resumen_cliente_relaciones AS
WITH contactos_resumen AS (
    SELECT cliente_id, COUNT(*) AS total_contactos
    FROM contactos GROUP BY cliente_id
), oportunidades_resumen AS (
    SELECT cliente_id,
           COUNT(*) FILTER (WHERE estado = 'abierta') AS oportunidades_abiertas
    FROM oportunidades GROUP BY cliente_id
), actividades_resumen AS (
    SELECT cliente_id, COUNT(*) AS actividades_pendientes
    FROM actividades WHERE estado = 'pendiente' GROUP BY cliente_id
)
SELECT c.cliente_id, c.nombre_razon_social AS cliente,
       COALESCE(co.total_contactos,0) AS total_contactos,
       COALESCE(o.oportunidades_abiertas,0) AS oportunidades_abiertas,
       COALESCE(a.actividades_pendientes,0) AS actividades_pendientes
FROM clientes c
LEFT JOIN contactos_resumen co ON co.cliente_id = c.cliente_id
LEFT JOIN oportunidades_resumen o ON o.cliente_id = c.cliente_id
LEFT JOIN actividades_resumen a ON a.cliente_id = c.cliente_id;

-- Ejercicio 7 no crea otra vista materializada. Su prueba reversible utiliza
-- mv_oportunidades_asesor_estado_mes, definida en ejercicios_pares/04_vistas.sql.
