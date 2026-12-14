\set ON_ERROR_STOP on
SET search_path TO crm, public;

-- Ejercicio 1 (período de ejemplo: últimos 365 días)
WITH ganadas AS (
    SELECT o.asesor_id, COUNT(*) AS total_ganadas
    FROM oportunidades o
    WHERE o.estado = 'ganada'
      AND o.fecha_real_cierre BETWEEN CURRENT_DATE - 365 AND CURRENT_DATE
    GROUP BY o.asesor_id
), ranking AS (
    SELECT g.*, DENSE_RANK() OVER (ORDER BY total_ganadas DESC) AS puesto
    FROM ganadas g
)
SELECT a.asesor_id, a.nombres || ' ' || a.apellidos AS asesor, r.total_ganadas
FROM ranking r
JOIN asesores a ON a.asesor_id = r.asesor_id
WHERE r.puesto = 1
ORDER BY asesor;

-- Ejercicio 3
SELECT o.oportunidad_id, o.titulo, o.cliente_id, o.asesor_id,
       o.fecha_esperada_cierre
FROM oportunidades o
WHERE o.estado = 'abierta'
  AND NOT EXISTS (
      SELECT 1 FROM actividades ac
      WHERE ac.oportunidad_id = o.oportunidad_id
        AND ac.estado = 'pendiente'
  )
ORDER BY o.oportunidad_id;

-- Ejercicio 5
SELECT a.asesor_id, a.nombres || ' ' || a.apellidos AS asesor
FROM asesores a
JOIN actividades ac ON ac.asesor_id = a.asesor_id
GROUP BY a.asesor_id, a.nombres, a.apellidos
HAVING COUNT(DISTINCT ac.tipo)
       FILTER (WHERE ac.tipo IN ('llamada','correo','reunión','tarea')) = 4
ORDER BY asesor;

-- Ejercicio 7
WITH valor_oportunidad AS (
    SELECT o.oportunidad_id, o.asesor_id, o.estado,
           COALESCE(SUM(d.cantidad * d.precio_unitario), 0)::numeric(16,2) AS valor
    FROM oportunidades o
    LEFT JOIN detalle_oportunidad d ON d.oportunidad_id = o.oportunidad_id
    GROUP BY o.oportunidad_id, o.asesor_id, o.estado
)
SELECT a.asesor_id, a.nombres || ' ' || a.apellidos AS asesor,
       COALESCE(SUM(v.valor) FILTER (WHERE v.estado = 'abierta'), 0)::numeric(16,2) AS valor_abierto,
       COALESCE(SUM(v.valor) FILTER (WHERE v.estado = 'ganada'), 0)::numeric(16,2) AS valor_ganado,
       COALESCE(SUM(v.valor) FILTER (WHERE v.estado = 'perdida'), 0)::numeric(16,2) AS valor_perdido
FROM asesores a
LEFT JOIN valor_oportunidad v ON v.asesor_id = a.asesor_id
GROUP BY a.asesor_id, a.nombres, a.apellidos
ORDER BY asesor;

-- Ejercicio 9
WITH conteo AS (
    SELECT o.asesor_id, o.etapa_id, COUNT(*) AS total_abiertas,
           RANK() OVER (PARTITION BY o.asesor_id ORDER BY COUNT(*) DESC) AS puesto
    FROM oportunidades o
    WHERE o.estado = 'abierta'
    GROUP BY o.asesor_id, o.etapa_id
)
SELECT a.asesor_id, a.nombres || ' ' || a.apellidos AS asesor,
       e.etapa_id, e.nombre AS etapa, c.total_abiertas
FROM conteo c
JOIN asesores a ON a.asesor_id = c.asesor_id
JOIN etapas e ON e.etapa_id = c.etapa_id
WHERE c.puesto = 1
ORDER BY asesor, etapa;

-- Ejercicio 11 (período de ejemplo: últimos 365 días)
WITH cierres AS (
    SELECT o.asesor_id,
           COUNT(*) FILTER (WHERE o.estado = 'ganada') AS ganadas,
           COUNT(*) FILTER (WHERE o.estado = 'perdida') AS perdidas
    FROM oportunidades o
    WHERE o.estado IN ('ganada','perdida')
      AND o.fecha_real_cierre BETWEEN CURRENT_DATE - 365 AND CURRENT_DATE
    GROUP BY o.asesor_id
), tasas AS (
    SELECT asesor_id, 100.0 * ganadas / NULLIF(ganadas + perdidas, 0) AS tasa
    FROM cierres
), promedio AS (
    SELECT AVG(tasa) AS tasa_promedio FROM tasas WHERE tasa IS NOT NULL
)
SELECT a.asesor_id, a.nombres || ' ' || a.apellidos AS asesor,
       ROUND(t.tasa,2) AS tasa
FROM tasas t
JOIN asesores a ON a.asesor_id = t.asesor_id
CROSS JOIN promedio p
WHERE t.tasa < p.tasa_promedio
ORDER BY t.tasa, asesor;

-- Ejercicio 13 (período de ejemplo: últimos 365 días)
WITH ventas AS (
    SELECT a.asesor_id, a.nombres || ' ' || a.apellidos AS asesor,
           COALESCE(SUM(d.cantidad * d.precio_unitario)
               FILTER (WHERE o.estado = 'ganada'
                       AND o.fecha_real_cierre BETWEEN CURRENT_DATE - 365 AND CURRENT_DATE), 0
           )::numeric(16,2) AS valor_ganado
    FROM asesores a
    LEFT JOIN oportunidades o ON o.asesor_id = a.asesor_id
    LEFT JOIN detalle_oportunidad d ON d.oportunidad_id = o.oportunidad_id
    GROUP BY a.asesor_id, a.nombres, a.apellidos
)
SELECT asesor_id, asesor, valor_ganado,
       RANK() OVER (ORDER BY valor_ganado DESC) AS puesto
FROM ventas
ORDER BY puesto, asesor;

-- Ejercicio 15
WITH ventas_fecha AS (
    SELECT o.asesor_id, o.fecha_real_cierre,
           SUM(d.cantidad * d.precio_unitario)::numeric(16,2) AS valor_fecha
    FROM oportunidades o
    JOIN detalle_oportunidad d ON d.oportunidad_id = o.oportunidad_id
    WHERE o.estado = 'ganada'
    GROUP BY o.asesor_id, o.fecha_real_cierre
)
SELECT a.asesor_id, a.nombres || ' ' || a.apellidos AS asesor,
       v.fecha_real_cierre, v.valor_fecha,
       SUM(v.valor_fecha) OVER (
           PARTITION BY v.asesor_id ORDER BY v.fecha_real_cierre
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       )::numeric(16,2) AS valor_acumulado
FROM ventas_fecha v
JOIN asesores a ON a.asesor_id = v.asesor_id
ORDER BY asesor, v.fecha_real_cierre;

-- Ejercicio 17 (período de ejemplo: últimos 365 días)
WITH ventas AS (
    SELECT d.producto_id,
           SUM(d.cantidad * d.precio_unitario)::numeric(16,2) AS valor_vendido
    FROM detalle_oportunidad d
    JOIN oportunidades o ON o.oportunidad_id = d.oportunidad_id
    WHERE o.estado = 'ganada'
      AND o.fecha_real_cierre BETWEEN CURRENT_DATE - 365 AND CURRENT_DATE
    GROUP BY d.producto_id
), ventas_producto AS (
    SELECT p.producto_id, p.nombre,
           COALESCE(v.valor_vendido,0)::numeric(16,2) AS valor_vendido
    FROM productos p
    LEFT JOIN ventas v ON v.producto_id = p.producto_id
), promedio AS (
    SELECT AVG(valor_vendido) AS promedio_producto FROM ventas_producto
)
SELECT vp.producto_id, vp.nombre, vp.valor_vendido,
       ROUND(pr.promedio_producto,2) AS promedio_producto
FROM ventas_producto vp
CROSS JOIN promedio pr
WHERE vp.valor_vendido > pr.promedio_producto
ORDER BY vp.valor_vendido DESC;

-- Ejercicio 19
WITH clientes_por_asesor AS (
    SELECT asesor_id, COUNT(*) AS total_clientes
    FROM clientes GROUP BY asesor_id
), abiertas_por_asesor AS (
    SELECT asesor_id, COUNT(*) AS total_abiertas
    FROM oportunidades WHERE estado = 'abierta' GROUP BY asesor_id
), pendientes_por_asesor AS (
    SELECT asesor_id, COUNT(*) AS total_pendientes
    FROM actividades WHERE estado = 'pendiente' GROUP BY asesor_id
)
SELECT a.asesor_id, a.nombres || ' ' || a.apellidos AS asesor,
       COALESCE(c.total_clientes,0) AS total_clientes,
       COALESCE(o.total_abiertas,0) AS oportunidades_abiertas,
       COALESCE(p.total_pendientes,0) AS actividades_pendientes
FROM asesores a
LEFT JOIN clientes_por_asesor c ON c.asesor_id = a.asesor_id
LEFT JOIN abiertas_por_asesor o ON o.asesor_id = a.asesor_id
LEFT JOIN pendientes_por_asesor p ON p.asesor_id = a.asesor_id
ORDER BY asesor;

-- Ejercicio 21: RANK conserva todos los empates en la fecha más reciente.
SELECT cliente_id, actividad_id, tipo, descripcion, fecha_creacion
FROM (
    SELECT ac.*,
           RANK() OVER (PARTITION BY cliente_id ORDER BY fecha_creacion DESC) AS puesto
    FROM actividades ac
) recientes
WHERE puesto = 1
ORDER BY cliente_id, actividad_id;

-- Ejercicio 23 (período de ejemplo: últimos 365 días)
WITH valor_por_oportunidad AS (
    SELECT o.oportunidad_id, o.asesor_id, o.estado,
           o.fecha_creacion, o.fecha_real_cierre,
           COALESCE(SUM(d.cantidad * d.precio_unitario),0)::numeric(16,2) AS valor
    FROM oportunidades o
    LEFT JOIN detalle_oportunidad d ON d.oportunidad_id = o.oportunidad_id
    GROUP BY o.oportunidad_id, o.asesor_id, o.estado,
             o.fecha_creacion, o.fecha_real_cierre
), abiertas AS (
    SELECT asesor_id, COUNT(*) AS total_abiertas
    FROM valor_por_oportunidad
    WHERE estado = 'abierta'
      AND fecha_creacion BETWEEN CURRENT_DATE - 365 AND CURRENT_DATE
    GROUP BY asesor_id
), cierres AS (
    SELECT asesor_id,
           COUNT(*) FILTER (WHERE estado = 'ganada') AS ganadas,
           COUNT(*) FILTER (WHERE estado = 'perdida') AS perdidas,
           COALESCE(SUM(valor) FILTER (WHERE estado = 'ganada'),0)::numeric(16,2) AS valor_ganado
    FROM valor_por_oportunidad
    WHERE estado IN ('ganada','perdida')
      AND fecha_real_cierre BETWEEN CURRENT_DATE - 365 AND CURRENT_DATE
    GROUP BY asesor_id
)
SELECT a.asesor_id, a.nombres || ' ' || a.apellidos AS asesor,
       COALESCE(ab.total_abiertas,0) AS oportunidades_abiertas,
       COALESCE(ci.ganadas,0) AS oportunidades_ganadas,
       COALESCE(ci.perdidas,0) AS oportunidades_perdidas,
       COALESCE(ci.valor_ganado,0)::numeric(16,2) AS valor_ganado,
       ROUND(100.0 * ci.ganadas / NULLIF(ci.ganadas + ci.perdidas,0),2) AS tasa_conversion
FROM asesores a
LEFT JOIN abiertas ab ON ab.asesor_id = a.asesor_id
LEFT JOIN cierres ci ON ci.asesor_id = a.asesor_id
ORDER BY asesor;

-- Ejercicio 25: definición única en 04_vistas.sql.
SELECT * FROM vw_resumen_cliente_relaciones ORDER BY cliente_id;
