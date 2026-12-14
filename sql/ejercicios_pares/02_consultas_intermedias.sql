\set ON_ERROR_STOP on
SET search_path TO crm, public;

-- Ejercicio 2
SELECT co.contacto_id, co.nombres, co.apellidos, c.nombre_razon_social AS cliente
FROM contactos co INNER JOIN clientes c ON c.cliente_id = co.cliente_id ORDER BY c.nombre_razon_social;

-- Ejercicio 4
SELECT ac.actividad_id, ac.tipo, ac.descripcion, c.nombre_razon_social AS cliente,
       a.nombres || ' ' || a.apellidos AS asesor, o.titulo AS oportunidad
FROM actividades ac JOIN clientes c ON c.cliente_id=ac.cliente_id
JOIN asesores a ON a.asesor_id=ac.asesor_id
LEFT JOIN oportunidades o ON o.oportunidad_id=ac.oportunidad_id ORDER BY ac.actividad_id;

-- Ejercicio 6 (parámetro: más de 1 cliente activo)
SELECT a.asesor_id, a.nombres, a.apellidos, COUNT(c.cliente_id) AS clientes_activos
FROM asesores a JOIN clientes c ON c.asesor_id=a.asesor_id AND c.estado='activo'
GROUP BY a.asesor_id, a.nombres, a.apellidos HAVING COUNT(c.cliente_id)>1;

-- Ejercicio 8
SELECT e.etapa_id, e.nombre, COUNT(o.oportunidad_id) AS oportunidades_abiertas
FROM etapas e LEFT JOIN oportunidades o ON o.etapa_id=e.etapa_id AND o.estado='abierta'
GROUP BY e.etapa_id,e.nombre ORDER BY e.orden;

-- Ejercicio 10
SELECT o.oportunidad_id,o.titulo,COALESCE(SUM(d.cantidad*d.precio_unitario),0)::numeric(14,2) AS valor_total
FROM oportunidades o LEFT JOIN detalle_oportunidad d ON d.oportunidad_id=o.oportunidad_id
GROUP BY o.oportunidad_id,o.titulo ORDER BY o.oportunidad_id;

-- Ejercicio 12
SELECT c.cliente_id,c.nombre_razon_social FROM clientes c
LEFT JOIN oportunidades o ON o.cliente_id=c.cliente_id
GROUP BY c.cliente_id,c.nombre_razon_social HAVING COUNT(o.oportunidad_id)=0;

-- Ejercicio 14
SELECT ac.actividad_id,ac.tipo,c.nombre_razon_social AS cliente,
       a.nombres||' '||a.apellidos AS asesor,ac.fecha_vencimiento
FROM actividades ac JOIN clientes c ON c.cliente_id=ac.cliente_id
JOIN asesores a ON a.asesor_id=ac.asesor_id
WHERE ac.estado='pendiente' AND ac.fecha_vencimiento<CURRENT_TIMESTAMP ORDER BY ac.fecha_vencimiento;

-- Ejercicio 16
SELECT p.producto_id,p.codigo,p.nombre FROM productos p
LEFT JOIN detalle_oportunidad d ON d.producto_id=p.producto_id
WHERE d.detalle_id IS NULL ORDER BY p.nombre;

-- Ejercicio 18 (parámetro: más de 1 ganada)
SELECT c.cliente_id,c.nombre_razon_social,COUNT(o.oportunidad_id) AS ganadas
FROM clientes c JOIN oportunidades o ON o.cliente_id=c.cliente_id AND o.estado='ganada'
GROUP BY c.cliente_id,c.nombre_razon_social HAVING COUNT(o.oportunidad_id)>1;

-- Ejercicio 20: agregaciones separadas evitan multiplicar clientes por oportunidades.
WITH clientes_ciudad AS (
 SELECT ciudad,COUNT(*) AS cantidad_clientes FROM clientes GROUP BY ciudad
), oportunidades_ciudad AS (
 SELECT c.ciudad,COUNT(DISTINCT o.oportunidad_id) AS cantidad_oportunidades
 FROM clientes c LEFT JOIN oportunidades o ON o.cliente_id=c.cliente_id GROUP BY c.ciudad
)
SELECT cc.ciudad,cc.cantidad_clientes,oc.cantidad_oportunidades
FROM clientes_ciudad cc JOIN oportunidades_ciudad oc ON oc.ciudad IS NOT DISTINCT FROM cc.ciudad
ORDER BY cc.ciudad NULLS LAST;
