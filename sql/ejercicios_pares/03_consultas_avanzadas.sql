\set ON_ERROR_STOP on
SET search_path TO crm, public;

-- Ejercicio 2
WITH conteos AS (
 SELECT c.cliente_id,c.nombre_razon_social,COUNT(o.oportunidad_id) AS abiertas
 FROM clientes c LEFT JOIN oportunidades o ON o.cliente_id=c.cliente_id AND o.estado='abierta'
 GROUP BY c.cliente_id,c.nombre_razon_social
)
SELECT * FROM conteos WHERE abiertas>(SELECT AVG(abiertas) FROM conteos) ORDER BY abiertas DESC;

-- Ejercicio 4
SELECT c.cliente_id,c.nombre_razon_social FROM clientes c
WHERE EXISTS (SELECT 1 FROM oportunidades o WHERE o.cliente_id=c.cliente_id AND o.estado='ganada')
AND EXISTS (SELECT 1 FROM oportunidades o WHERE o.cliente_id=c.cliente_id AND o.estado='perdida');

-- Ejercicio 6
SELECT a.asesor_id,a.nombres||' '||a.apellidos AS asesor,e.etapa_id,e.nombre AS etapa,
 COUNT(o.oportunidad_id) AS cantidad,
 COALESCE(SUM(d.valor),0)::numeric(14,2) AS valor
FROM asesores a CROSS JOIN etapas e
LEFT JOIN oportunidades o ON o.asesor_id=a.asesor_id AND o.etapa_id=e.etapa_id AND o.estado='abierta'
LEFT JOIN (SELECT oportunidad_id,SUM(cantidad*precio_unitario) AS valor
           FROM detalle_oportunidad GROUP BY oportunidad_id) d ON d.oportunidad_id=o.oportunidad_id
GROUP BY a.asesor_id,a.nombres,a.apellidos,e.etapa_id,e.nombre,e.orden ORDER BY a.asesor_id,e.orden;

-- Ejercicio 8
WITH valores AS (
 SELECT o.oportunidad_id,o.titulo,o.asesor_id,
        COALESCE(SUM(d.cantidad*d.precio_unitario),0) AS valor
 FROM oportunidades o LEFT JOIN detalle_oportunidad d ON d.oportunidad_id=o.oportunidad_id
 WHERE o.estado='abierta' GROUP BY o.oportunidad_id,o.titulo,o.asesor_id
)
SELECT oportunidad_id,titulo,asesor_id,valor,
 ROUND(valor*100.0/NULLIF(SUM(valor) OVER(PARTITION BY asesor_id),0),2) AS porcentaje_asesor
FROM valores ORDER BY asesor_id,oportunidad_id;

-- Ejercicio 10 (período de ejemplo: últimos 365 días)
SELECT a.asesor_id,a.nombres||' '||a.apellidos AS asesor,
 ROUND(COUNT(o.oportunidad_id) FILTER(WHERE o.estado='ganada')*100.0/
 NULLIF(COUNT(o.oportunidad_id),0),2) AS tasa_conversion
FROM asesores a LEFT JOIN oportunidades o ON o.asesor_id=a.asesor_id
 AND o.estado IN('ganada','perdida') AND o.fecha_real_cierre BETWEEN CURRENT_DATE-365 AND CURRENT_DATE
GROUP BY a.asesor_id,a.nombres,a.apellidos ORDER BY a.asesor_id;

-- Ejercicio 12
WITH tasas AS (
 SELECT a.asesor_id,a.nombres,a.apellidos,
 COUNT(o.oportunidad_id) FILTER(WHERE o.estado='ganada')*100.0/NULLIF(COUNT(o.oportunidad_id),0) AS tasa
 FROM asesores a LEFT JOIN oportunidades o ON o.asesor_id=a.asesor_id AND o.estado IN('ganada','perdida')
 GROUP BY a.asesor_id,a.nombres,a.apellidos
)
SELECT *,CASE WHEN tasa IS NULL THEN 'Sin información' WHEN tasa<40 THEN 'Baja'
 WHEN tasa<70 THEN 'Media' ELSE 'Alta' END AS clasificacion FROM tasas ORDER BY asesor_id;

-- Ejercicio 14
WITH tasas AS (
 SELECT a.asesor_id,a.nombres||' '||a.apellidos AS asesor,
 COUNT(o.oportunidad_id) FILTER(WHERE o.estado='ganada')*100.0/NULLIF(COUNT(o.oportunidad_id),0) AS tasa
 FROM asesores a LEFT JOIN oportunidades o ON o.asesor_id=a.asesor_id AND o.estado IN('ganada','perdida')
 GROUP BY a.asesor_id,a.nombres,a.apellidos
), promedio AS (SELECT AVG(tasa) AS valor FROM tasas WHERE tasa IS NOT NULL)
SELECT t.asesor_id,t.asesor,ROUND(t.tasa,2) AS tasa,
 ROUND(t.tasa-p.valor,2) AS diferencia_puntos FROM tasas t CROSS JOIN promedio p ORDER BY t.asesor_id;

-- Ejercicio 16
SELECT c1.cliente_id AS cliente_1,c1.nombre_razon_social AS nombre_1,
 c2.cliente_id AS cliente_2,c2.nombre_razon_social AS nombre_2,c1.ciudad,c1.categoria_id
FROM clientes c1 JOIN clientes c2 ON c1.cliente_id<c2.cliente_id
 AND c1.ciudad IS NOT DISTINCT FROM c2.ciudad AND c1.categoria_id=c2.categoria_id;

-- Ejercicio 18
WITH conteos AS (
 SELECT a.asesor_id,a.nombres,a.apellidos,COUNT(c.cliente_id) AS clientes
 FROM asesores a LEFT JOIN clientes c ON c.asesor_id=a.asesor_id
 GROUP BY a.asesor_id,a.nombres,a.apellidos
)
SELECT * FROM conteos WHERE clientes>(SELECT AVG(clientes) FROM conteos) ORDER BY clientes DESC;

-- Ejercicio 20
SELECT c.cliente_id,c.nombre_razon_social FROM clientes c
WHERE EXISTS(SELECT 1 FROM etapas WHERE estado='activo')
AND NOT EXISTS(
 SELECT 1 FROM etapas e WHERE e.estado='activo' AND NOT EXISTS(
  SELECT 1 FROM oportunidades o WHERE o.cliente_id=c.cliente_id
  AND o.etapa_id=e.etapa_id AND o.estado='abierta'));

-- Ejercicio 22
SELECT o.oportunidad_id,o.titulo,o.fecha_esperada_cierre FROM oportunidades o
WHERE o.estado='abierta' AND o.fecha_esperada_cierre<CURRENT_DATE
AND NOT EXISTS(SELECT 1 FROM actividades a WHERE a.oportunidad_id=o.oportunidad_id AND a.estado='pendiente');

-- Ejercicio 24 (período 1: días 365..181; período 2: días 180..hoy)
WITH valores AS (
 SELECT a.asesor_id,a.nombres||' '||a.apellidos AS asesor,
 COALESCE(SUM(d.cantidad*d.precio_unitario) FILTER(WHERE o.fecha_real_cierre BETWEEN CURRENT_DATE-365 AND CURRENT_DATE-181),0) AS periodo_1,
 COALESCE(SUM(d.cantidad*d.precio_unitario) FILTER(WHERE o.fecha_real_cierre BETWEEN CURRENT_DATE-180 AND CURRENT_DATE),0) AS periodo_2
 FROM asesores a LEFT JOIN oportunidades o ON o.asesor_id=a.asesor_id AND o.estado='ganada'
 LEFT JOIN detalle_oportunidad d ON d.oportunidad_id=o.oportunidad_id
 GROUP BY a.asesor_id,a.nombres,a.apellidos
)
SELECT *,periodo_2-periodo_1 AS diferencia_absoluta,
 ROUND((periodo_2-periodo_1)*100.0/NULLIF(periodo_1,0),2) AS variacion_porcentual
FROM valores ORDER BY asesor_id;
