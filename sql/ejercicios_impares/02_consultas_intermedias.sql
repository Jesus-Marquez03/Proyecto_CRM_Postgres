\set ON_ERROR_STOP on
SET search_path TO crm, public;

-- Ejercicio 1
SELECT c.nombre_razon_social AS cliente, cat.nombre AS categoria,
       a.nombres || ' ' || a.apellidos AS asesor
FROM clientes c
JOIN categorias_cliente cat ON cat.categoria_id = c.categoria_id
JOIN asesores a ON a.asesor_id = c.asesor_id
ORDER BY c.nombre_razon_social;

-- Ejercicio 3
SELECT o.oportunidad_id, o.titulo AS oportunidad,
       c.nombre_razon_social AS cliente,
       a.nombres || ' ' || a.apellidos AS asesor,
       e.nombre AS etapa, o.estado
FROM oportunidades o
JOIN clientes c ON c.cliente_id = o.cliente_id
JOIN asesores a ON a.asesor_id = o.asesor_id
JOIN etapas e ON e.etapa_id = o.etapa_id
ORDER BY o.oportunidad_id;

-- Ejercicio 5
SELECT a.asesor_id, a.nombres || ' ' || a.apellidos AS asesor,
       COUNT(c.cliente_id) AS total_clientes
FROM asesores a
LEFT JOIN clientes c ON c.asesor_id = a.asesor_id
GROUP BY a.asesor_id, a.nombres, a.apellidos
ORDER BY total_clientes DESC, asesor;

-- Ejercicio 7: el catálogo de estados permite mostrar ceros y asesores sin oportunidades.
WITH estados(estado) AS (
    VALUES ('abierta'::varchar), ('ganada'::varchar), ('perdida'::varchar)
)
SELECT a.asesor_id, a.nombres || ' ' || a.apellidos AS asesor,
       e.estado, COUNT(o.oportunidad_id) AS total_oportunidades
FROM asesores a
CROSS JOIN estados e
LEFT JOIN oportunidades o
       ON o.asesor_id = a.asesor_id AND o.estado = e.estado
GROUP BY a.asesor_id, a.nombres, a.apellidos, e.estado
ORDER BY a.asesor_id, e.estado;

-- Ejercicio 9
SELECT o.oportunidad_id, o.titulo AS oportunidad, p.nombre AS producto,
       d.cantidad, d.precio_unitario,
       (d.cantidad * d.precio_unitario)::numeric(16,2) AS subtotal
FROM oportunidades o
LEFT JOIN detalle_oportunidad d ON d.oportunidad_id = o.oportunidad_id
LEFT JOIN productos p ON p.producto_id = d.producto_id
ORDER BY o.oportunidad_id, p.nombre;

-- Ejercicio 11
SELECT c.cliente_id, c.nombre_razon_social AS cliente, c.correo, c.telefono
FROM clientes c
LEFT JOIN contactos co ON co.cliente_id = c.cliente_id
WHERE co.contacto_id IS NULL
ORDER BY c.cliente_id;

-- Ejercicio 13: solución explícita del ejercicio impar previamente compartido.
SELECT asesor_id, asesor, pendientes AS actividades_pendientes
FROM vw_actividades_pendientes_asesor
ORDER BY actividades_pendientes DESC, asesor;

-- Ejercicio 15
SELECT cat.categoria_id, cat.nombre AS categoria,
       COUNT(c.cliente_id) AS clientes_activos
FROM categorias_cliente cat
LEFT JOIN clientes c
       ON c.categoria_id = cat.categoria_id AND c.estado = 'activo'
GROUP BY cat.categoria_id, cat.nombre
ORDER BY clientes_activos DESC, categoria;

-- Ejercicio 17
SELECT c.cliente_id, c.nombre_razon_social AS cliente,
       COUNT(o.oportunidad_id) FILTER (WHERE o.estado = 'abierta') AS oportunidades_abiertas,
       COUNT(o.oportunidad_id) FILTER (WHERE o.estado = 'ganada') AS oportunidades_ganadas,
       COUNT(o.oportunidad_id) FILTER (WHERE o.estado = 'perdida') AS oportunidades_perdidas
FROM clientes c
LEFT JOIN oportunidades o ON o.cliente_id = c.cliente_id
GROUP BY c.cliente_id, c.nombre_razon_social
ORDER BY c.cliente_id;

-- Ejercicio 19
SELECT a.asesor_id, a.nombres || ' ' || a.apellidos AS asesor,
       ac.tipo, ac.estado, COUNT(ac.actividad_id) AS total_actividades
FROM asesores a
LEFT JOIN actividades ac ON ac.asesor_id = a.asesor_id
GROUP BY a.asesor_id, a.nombres, a.apellidos, ac.tipo, ac.estado
ORDER BY a.asesor_id, ac.tipo NULLS LAST, ac.estado NULLS LAST;
