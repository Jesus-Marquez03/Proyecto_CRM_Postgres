\set ON_ERROR_STOP on
SET search_path TO crm, public;

-- Ejercicio 2
SELECT nombre_razon_social, correo, telefono FROM clientes ORDER BY nombre_razon_social;

-- Ejercicio 4
SELECT * FROM clientes WHERE estado = 'activo' ORDER BY nombre_razon_social;

-- Ejercicio 6
SELECT codigo, nombre, tipo, precio_referencia FROM productos
WHERE estado = 'activo' ORDER BY nombre;

-- Ejercicio 8 (parámetro de ejemplo: Bogotá)
SELECT * FROM clientes WHERE ciudad = 'Bogotá' ORDER BY nombre_razon_social;

-- Ejercicio 10 (parámetro de ejemplo: asesor 1)
SELECT * FROM oportunidades WHERE estado = 'abierta' AND asesor_id = 1 ORDER BY fecha_creacion;

-- Ejercicio 12 (intervalo de ejemplo inclusivo)
SELECT * FROM clientes WHERE fecha_registro BETWEEN CURRENT_DATE - 365 AND CURRENT_DATE
ORDER BY fecha_registro;

-- Ejercicio 14
SELECT * FROM oportunidades WHERE estado IN ('ganada', 'perdida') ORDER BY fecha_real_cierre;
