\set ON_ERROR_STOP on
SET search_path TO crm, public;

-- Ejercicio 1
SELECT * FROM clientes ORDER BY cliente_id;

-- Ejercicio 3
SELECT nombres, apellidos, correo
FROM asesores
WHERE estado = 'activo'
ORDER BY apellidos, nombres;

-- Ejercicio 5 (parámetro de ejemplo: café)
SELECT cliente_id, nombre_razon_social
FROM clientes
WHERE nombre_razon_social ILIKE '%café%'
ORDER BY nombre_razon_social;

-- Ejercicio 7 (intervalo de ejemplo inclusivo)
SELECT producto_id, codigo, nombre, precio_referencia
FROM productos
WHERE precio_referencia BETWEEN 300000 AND 2000000
ORDER BY precio_referencia, codigo;

-- Ejercicio 9
SELECT contacto_id, cliente_id, nombres, apellidos, telefono
FROM contactos
WHERE telefono IS NULL
ORDER BY contacto_id;

-- Ejercicio 11 (parámetro de ejemplo: asesor 1)
SELECT actividad_id, asesor_id, tipo, descripcion, fecha_vencimiento, estado
FROM actividades
WHERE asesor_id = 1 AND estado = 'pendiente'
ORDER BY fecha_vencimiento;

-- Ejercicio 13
SELECT DISTINCT ciudad
FROM clientes
WHERE ciudad IS NOT NULL
ORDER BY ciudad;

-- Ejercicio 15
SELECT producto_id, codigo, nombre, precio_referencia
FROM productos
WHERE estado = 'activo'
ORDER BY precio_referencia DESC, codigo
LIMIT 5;
