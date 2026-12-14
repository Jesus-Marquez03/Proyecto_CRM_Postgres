\set ON_ERROR_STOP on
SET search_path TO crm, public;

-- Ejercicio 2
CREATE OR REPLACE VIEW vw_oportunidades_abiertas AS
SELECT o.oportunidad_id,o.titulo,c.cliente_id,c.nombre_razon_social AS cliente,
 a.asesor_id,a.nombres||' '||a.apellidos AS asesor,e.etapa_id,e.nombre AS etapa,
 o.fecha_creacion,o.fecha_esperada_cierre
FROM oportunidades o JOIN clientes c ON c.cliente_id=o.cliente_id
JOIN asesores a ON a.asesor_id=o.asesor_id JOIN etapas e ON e.etapa_id=o.etapa_id
WHERE o.estado='abierta';

-- Ejercicio 4
CREATE OR REPLACE VIEW vw_actividades_pendientes_asesor AS
SELECT a.asesor_id,a.nombres||' '||a.apellidos AS asesor,
 COUNT(ac.actividad_id) AS pendientes,
 COUNT(ac.actividad_id) FILTER(WHERE ac.fecha_vencimiento<CURRENT_TIMESTAMP) AS vencidas
FROM asesores a LEFT JOIN actividades ac ON ac.asesor_id=a.asesor_id AND ac.estado='pendiente'
GROUP BY a.asesor_id,a.nombres,a.apellidos;

-- Ejercicio 6
DROP MATERIALIZED VIEW IF EXISTS mv_oportunidades_asesor_estado_mes;
CREATE MATERIALIZED VIEW mv_oportunidades_asesor_estado_mes AS
SELECT o.asesor_id,o.estado,
 date_trunc('month',CASE WHEN o.estado='abierta' THEN o.fecha_creacion ELSE o.fecha_real_cierre END)::date AS mes,
 CASE WHEN o.estado='abierta' THEN 'fecha_creacion' ELSE 'fecha_real_cierre' END AS criterio_temporal,
 COUNT(*) AS cantidad_oportunidades,COALESCE(SUM(v.valor),0)::numeric(16,2) AS valor_oportunidades
FROM oportunidades o LEFT JOIN (
 SELECT oportunidad_id,SUM(cantidad*precio_unitario) AS valor
 FROM detalle_oportunidad GROUP BY oportunidad_id
) v ON v.oportunidad_id=o.oportunidad_id
GROUP BY o.asesor_id,o.estado,mes,criterio_temporal;

-- Ejercicio 8
CREATE UNIQUE INDEX uq_mv_oportunidades_grupo
 ON mv_oportunidades_asesor_estado_mes(asesor_id,estado,mes,criterio_temporal);
CREATE INDEX idx_mv_oportunidades_asesor_mes
 ON mv_oportunidades_asesor_estado_mes(asesor_id,mes);
