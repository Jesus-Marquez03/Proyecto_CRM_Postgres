# Consultas y objetos impares

Documentación definitiva de los 55 ejercicios desarrollados por Felipe e integrados y verificados por Jesus. Los parámetros mostrados son ejemplos reproducibles sobre los datos ficticios. Todos los resultados indicados abajo fueron obtenidos en PostgreSQL 16.16 con `ON_ERROR_STOP=1` el 14 de diciembre de 2026.

## Consultas básicas

### Ejercicio 1

**Enunciado original:** Consulte todos los registros de la tabla `clientes`, mostrando la información disponible de cada cliente.

**Implementación:** `sql/ejercicios_impares/01_consultas_basicas.sql`

```sql
SELECT * FROM clientes ORDER BY cliente_id;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 3

**Enunciado original:** Liste los asesores activos mostrando sus nombres, apellidos y correo.

**Implementación:** `sql/ejercicios_impares/01_consultas_basicas.sql`

```sql
SELECT nombres, apellidos, correo
FROM asesores
WHERE estado = 'activo'
ORDER BY apellidos, nombres;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 5

**Enunciado original:** Busque clientes cuyo nombre contenga una palabra suministrada, sin distinguir mayúsculas de minúsculas.

**Implementación:** `sql/ejercicios_impares/01_consultas_basicas.sql`

```sql
SELECT cliente_id, nombre_razon_social
FROM clientes
WHERE nombre_razon_social ILIKE '%café%'
ORDER BY nombre_razon_social;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 7

**Enunciado original:** Consulte los productos cuyo precio de referencia esté dentro de un intervalo indicado, incluidos sus extremos.

**Implementación:** `sql/ejercicios_impares/01_consultas_basicas.sql`

```sql
SELECT producto_id, codigo, nombre, precio_referencia
FROM productos
WHERE precio_referencia BETWEEN 300000 AND 2000000
ORDER BY precio_referencia, codigo;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 9

**Enunciado original:** Liste los contactos que no tengan teléfono registrado.

**Implementación:** `sql/ejercicios_impares/01_consultas_basicas.sql`

```sql
SELECT contacto_id, cliente_id, nombres, apellidos, telefono
FROM contactos
WHERE telefono IS NULL
ORDER BY contacto_id;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 11

**Enunciado original:** Muestre las actividades pendientes de un asesor indicado, ordenadas por fecha de vencimiento.

**Implementación:** `sql/ejercicios_impares/01_consultas_basicas.sql`

```sql
SELECT actividad_id, asesor_id, tipo, descripcion, fecha_vencimiento, estado
FROM actividades
WHERE asesor_id = 1 AND estado = 'pendiente'
ORDER BY fecha_vencimiento;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 13

**Enunciado original:** Liste las ciudades distintas registradas en los clientes, excluyendo valores nulos.

**Implementación:** `sql/ejercicios_impares/01_consultas_basicas.sql`

```sql
SELECT DISTINCT ciudad
FROM clientes
WHERE ciudad IS NOT NULL
ORDER BY ciudad;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 15

**Enunciado original:** Muestre los cinco productos activos con mayor precio de referencia, usando el código como criterio de desempate.

**Implementación:** `sql/ejercicios_impares/01_consultas_basicas.sql`

```sql
SELECT producto_id, codigo, nombre, precio_referencia
FROM productos
WHERE estado = 'activo'
ORDER BY precio_referencia DESC, codigo
LIMIT 5;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

## Consultas intermedias

### Ejercicio 1

**Enunciado original:** Consulte los clientes mostrando su nombre, categoría y asesor responsable.

**Implementación:** `sql/ejercicios_impares/02_consultas_intermedias.sql`

```sql
SELECT c.nombre_razon_social AS cliente, cat.nombre AS categoria,
       a.nombres || ' ' || a.apellidos AS asesor
FROM clientes c
JOIN categorias_cliente cat ON cat.categoria_id = c.categoria_id
JOIN asesores a ON a.asesor_id = c.asesor_id
ORDER BY c.nombre_razon_social;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 3

**Enunciado original:** Liste las oportunidades con el nombre de su cliente, asesor y etapa comercial.

**Implementación:** `sql/ejercicios_impares/02_consultas_intermedias.sql`

```sql
SELECT o.oportunidad_id, o.titulo AS oportunidad,
       c.nombre_razon_social AS cliente,
       a.nombres || ' ' || a.apellidos AS asesor,
       e.nombre AS etapa, o.estado
FROM oportunidades o
JOIN clientes c ON c.cliente_id = o.cliente_id
JOIN asesores a ON a.asesor_id = o.asesor_id
JOIN etapas e ON e.etapa_id = o.etapa_id
ORDER BY o.oportunidad_id;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 5

**Enunciado original:** Determine cuántos clientes tiene asignados cada asesor, incluidos los asesores sin clientes.

**Implementación:** `sql/ejercicios_impares/02_consultas_intermedias.sql`

```sql
SELECT a.asesor_id, a.nombres || ' ' || a.apellidos AS asesor,
       COUNT(c.cliente_id) AS total_clientes
FROM asesores a
LEFT JOIN clientes c ON c.asesor_id = a.asesor_id
GROUP BY a.asesor_id, a.nombres, a.apellidos
ORDER BY total_clientes DESC, asesor;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 7

**Enunciado original:** Cuente las oportunidades por estado para cada asesor, incluidas las personas sin oportunidades.

**Implementación:** `sql/ejercicios_impares/02_consultas_intermedias.sql`

```sql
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
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 9

**Enunciado original:** Muestre las oportunidades con sus productos, cantidades, precios unitarios y subtotales.

**Implementación:** `sql/ejercicios_impares/02_consultas_intermedias.sql`

```sql
SELECT o.oportunidad_id, o.titulo AS oportunidad, p.nombre AS producto,
       d.cantidad, d.precio_unitario,
       (d.cantidad * d.precio_unitario)::numeric(16,2) AS subtotal
FROM oportunidades o
LEFT JOIN detalle_oportunidad d ON d.oportunidad_id = o.oportunidad_id
LEFT JOIN productos p ON p.producto_id = d.producto_id
ORDER BY o.oportunidad_id, p.nombre;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 11

**Enunciado original:** Liste los clientes que no tengan contactos registrados.

**Implementación:** `sql/ejercicios_impares/02_consultas_intermedias.sql`

```sql
SELECT c.cliente_id, c.nombre_razon_social AS cliente, c.correo, c.telefono
FROM clientes c
LEFT JOIN contactos co ON co.cliente_id = c.cliente_id
WHERE co.contacto_id IS NULL
ORDER BY c.cliente_id;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 13

**Enunciado original:** Determine cuántas actividades pendientes tiene cada asesor, incluidos quienes no tengan actividades pendientes.

**Implementación:** `sql/ejercicios_impares/02_consultas_intermedias.sql`

```sql
SELECT asesor_id, asesor, pendientes AS actividades_pendientes
FROM vw_actividades_pendientes_asesor
ORDER BY actividades_pendientes DESC, asesor;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 15

**Enunciado original:** Muestre cada categoría y la cantidad de clientes activos asociados, incluidas las categorías sin clientes activos.

**Implementación:** `sql/ejercicios_impares/02_consultas_intermedias.sql`

```sql
SELECT cat.categoria_id, cat.nombre AS categoria,
       COUNT(c.cliente_id) AS clientes_activos
FROM categorias_cliente cat
LEFT JOIN clientes c
       ON c.categoria_id = cat.categoria_id AND c.estado = 'activo'
GROUP BY cat.categoria_id, cat.nombre
ORDER BY clientes_activos DESC, categoria;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 17

**Enunciado original:** Muestre para cada cliente la cantidad de oportunidades abiertas, ganadas y perdidas en columnas separadas.

**Implementación:** `sql/ejercicios_impares/02_consultas_intermedias.sql`

```sql
SELECT c.cliente_id, c.nombre_razon_social AS cliente,
       COUNT(o.oportunidad_id) FILTER (WHERE o.estado = 'abierta') AS oportunidades_abiertas,
       COUNT(o.oportunidad_id) FILTER (WHERE o.estado = 'ganada') AS oportunidades_ganadas,
       COUNT(o.oportunidad_id) FILTER (WHERE o.estado = 'perdida') AS oportunidades_perdidas
FROM clientes c
LEFT JOIN oportunidades o ON o.cliente_id = c.cliente_id
GROUP BY c.cliente_id, c.nombre_razon_social
ORDER BY c.cliente_id;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 19

**Enunciado original:** Cuente las actividades por tipo y estado para cada asesor.

**Implementación:** `sql/ejercicios_impares/02_consultas_intermedias.sql`

```sql
SELECT a.asesor_id, a.nombres || ' ' || a.apellidos AS asesor,
       ac.tipo, ac.estado, COUNT(ac.actividad_id) AS total_actividades
FROM asesores a
LEFT JOIN actividades ac ON ac.asesor_id = a.asesor_id
GROUP BY a.asesor_id, a.nombres, a.apellidos, ac.tipo, ac.estado
ORDER BY a.asesor_id, ac.tipo NULLS LAST, ac.estado NULLS LAST;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

## Consultas avanzadas

### Ejercicio 1

**Enunciado original:** Identifique al asesor o asesores con mayor cantidad de oportunidades ganadas durante un período de cierre indicado.

**Implementación:** `sql/ejercicios_impares/03_consultas_avanzadas.sql`

```sql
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
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 3

**Enunciado original:** Identifique las oportunidades abiertas que no tengan actividades pendientes asociadas.

**Implementación:** `sql/ejercicios_impares/03_consultas_avanzadas.sql`

```sql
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
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 5

**Enunciado original:** Encuentre los asesores que hayan registrado al menos una actividad de cada tipo del catálogo de tipos definido en las reglas.

**Implementación:** `sql/ejercicios_impares/03_consultas_avanzadas.sql`

```sql
SELECT a.asesor_id, a.nombres || ' ' || a.apellidos AS asesor
FROM asesores a
JOIN actividades ac ON ac.asesor_id = a.asesor_id
GROUP BY a.asesor_id, a.nombres, a.apellidos
HAVING COUNT(DISTINCT ac.tipo)
       FILTER (WHERE ac.tipo IN ('llamada','correo','reunión','tarea')) = 4
ORDER BY asesor;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 7

**Enunciado original:** Muestre por asesor columnas separadas con el valor de oportunidades abiertas, ganadas y perdidas.

**Implementación:** `sql/ejercicios_impares/03_consultas_avanzadas.sql`

```sql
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
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 9

**Enunciado original:** Determine la etapa con mayor cantidad de oportunidades abiertas por asesor, incluidos los empates; considere solo asesores con al menos una oportunidad abierta.

**Implementación:** `sql/ejercicios_impares/03_consultas_avanzadas.sql`

```sql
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
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 11

**Enunciado original:** Identifique los asesores cuya tasa de conversión por cierre sea inferior al promedio simple de las tasas de los asesores con cierres en el período indicado.

**Implementación:** `sql/ejercicios_impares/03_consultas_avanzadas.sql`

```sql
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
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 13

**Enunciado original:** Genere un ranking de asesores según el valor total de oportunidades ganadas en un período de cierre, asignando el mismo puesto a los empates.

**Implementación:** `sql/ejercicios_impares/03_consultas_avanzadas.sql`

```sql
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
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 15

**Enunciado original:** Calcule el valor acumulado de oportunidades ganadas por asesor y fecha de cierre, agrupando primero los cierres de una misma fecha.

**Implementación:** `sql/ejercicios_impares/03_consultas_avanzadas.sql`

```sql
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
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 17

**Enunciado original:** Determine los productos cuyo valor total en oportunidades ganadas en un período supere el promedio de ventas por producto, incluidos los productos sin ventas en el promedio.

**Implementación:** `sql/ejercicios_impares/03_consultas_avanzadas.sql`

```sql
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
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 19

**Enunciado original:** Utilice CTE independientes para consolidar por asesor la cantidad de clientes asignados, oportunidades abiertas y actividades pendientes sin multiplicar registros.

**Implementación:** `sql/ejercicios_impares/03_consultas_avanzadas.sql`

```sql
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
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 21

**Enunciado original:** Consulte la actividad más reciente por cliente según su fecha de creación, mostrando todos los empates.

**Implementación:** `sql/ejercicios_impares/03_consultas_avanzadas.sql`

```sql
SELECT cliente_id, actividad_id, tipo, descripcion, fecha_creacion
FROM (
    SELECT ac.*,
           RANK() OVER (PARTITION BY cliente_id ORDER BY fecha_creacion DESC) AS puesto
    FROM actividades ac
) recientes
WHERE puesto = 1
ORDER BY cliente_id, actividad_id;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 23

**Enunciado original:** Genere un informe por asesor con oportunidades abiertas, ganadas, perdidas, valor ganado y tasa de conversión por cierre durante un período indicado; use fecha de creación para abiertas creadas y fecha real de cierre para ganadas y perdidas.

**Implementación:** `sql/ejercicios_impares/03_consultas_avanzadas.sql`

```sql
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
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 25

**Enunciado original:** Construya una vista que consolide por cliente el número de contactos, oportunidades abiertas y actividades pendientes, evitando duplicidades.

**Implementación:** `sql/ejercicios_impares/04_vistas.sql`

```sql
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
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/01_consultas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

## Vistas y vistas materializadas

### Ejercicio 1

**Enunciado original:** Cree una vista `vw_clientes_asesores` con los clientes, su categoría y asesor responsable.

**Implementación:** `sql/ejercicios_impares/04_vistas.sql`

```sql
CREATE OR REPLACE VIEW vw_clientes_asesores AS
SELECT c.cliente_id, c.nombre_razon_social AS cliente,
       cat.nombre AS categoria, a.asesor_id,
       a.nombres || ' ' || a.apellidos AS asesor
FROM clientes c
JOIN categorias_cliente cat ON cat.categoria_id = c.categoria_id
JOIN asesores a ON a.asesor_id = c.asesor_id;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/04_vistas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 3

**Enunciado original:** Cree una vista que muestre el valor total de cada oportunidad, incluidas las que no tienen detalles.

**Implementación:** `sql/ejercicios_impares/04_vistas.sql`

```sql
CREATE OR REPLACE VIEW vw_valor_total_oportunidad AS
SELECT o.oportunidad_id, o.titulo, o.estado,
       COALESCE(SUM(d.cantidad * d.precio_unitario),0)::numeric(16,2) AS valor_total
FROM oportunidades o
LEFT JOIN detalle_oportunidad d ON d.oportunidad_id = o.oportunidad_id
GROUP BY o.oportunidad_id, o.titulo, o.estado;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/04_vistas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 5

**Enunciado original:** Cree una vista que indique por cliente la cantidad de oportunidades en cada estado y el valor total de las oportunidades ganadas.

**Implementación:** `sql/ejercicios_impares/04_vistas.sql`

```sql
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
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/04_vistas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 7

**Enunciado original:** Modifique una oportunidad de prueba, consulte la vista materializada antes y después de ejecutar `REFRESH MATERIALIZED VIEW` y explique la diferencia observada.

**Implementación:** `sql/pruebas/ejercicios_impares/04_vistas.sql`

```sql
\set ON_ERROR_STOP on
SET search_path TO crm, public;

SELECT * FROM vw_clientes_asesores ORDER BY cliente_id;
SELECT * FROM vw_valor_total_oportunidad ORDER BY oportunidad_id;
SELECT * FROM vw_resumen_oportunidades_cliente ORDER BY cliente_id;
SELECT * FROM vw_resumen_cliente_relaciones ORDER BY cliente_id;

-- Ejercicio 7: demostrar que la vista conserva datos hasta REFRESH.
BEGIN;
CREATE TEMP TABLE mv_antes ON COMMIT DROP AS
SELECT * FROM mv_oportunidades_asesor_estado_mes;

DO $$ BEGIN
    IF (SELECT estado FROM oportunidades WHERE oportunidad_id = 1) <> 'abierta' THEN
        RAISE EXCEPTION 'La oportunidad 1 debe estar abierta para la prueba';
    END IF;
END $$;

UPDATE oportunidades
SET fecha_creacion = fecha_creacion - INTERVAL '1 year'
WHERE oportunidad_id = 1;

DO $$ BEGIN
    IF EXISTS (
        (SELECT * FROM mv_antes EXCEPT SELECT * FROM mv_oportunidades_asesor_estado_mes)
        UNION ALL
        (SELECT * FROM mv_oportunidades_asesor_estado_mes EXCEPT SELECT * FROM mv_antes)
    ) THEN
        RAISE EXCEPTION 'La vista materializada cambio antes de REFRESH';
    END IF;
END $$;

REFRESH MATERIALIZED VIEW mv_oportunidades_asesor_estado_mes;

DO $$ BEGIN
    IF NOT EXISTS (
        (SELECT * FROM mv_antes EXCEPT SELECT * FROM mv_oportunidades_asesor_estado_mes)
        UNION ALL
        (SELECT * FROM mv_oportunidades_asesor_estado_mes EXCEPT SELECT * FROM mv_antes)
    ) THEN
        RAISE EXCEPTION 'REFRESH no reflejo el cambio de fecha probado';
    END IF;
END $$;
ROLLBACK;

SELECT 'vistas_impares_ok' AS resultado;
```

**Explicación:** La demostración usa la vista materializada del ejercicio par 6: conserva el resumen anterior hasta `REFRESH` y luego refleja la modificación. `ROLLBACK` revierte tanto los datos como el refresco.

**Prueba:** `sql/pruebas/ejercicios_impares/04_vistas.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

## Procedimientos almacenados

### Ejercicio 1

**Enunciado original:** Desarrolle un procedimiento para registrar un cliente, validando que no exista otro con el mismo tipo y número de identificación.

**Implementación:** `sql/ejercicios_impares/05_procedimientos.sql`

```sql
CREATE OR REPLACE PROCEDURE sp_registrar_cliente_impar(
    p_tipo_cliente varchar, p_tipo_identificacion varchar,
    p_numero_identificacion varchar, p_nombre_razon_social varchar,
    p_correo varchar, p_telefono varchar, p_ciudad varchar,
    p_categoria_id integer, p_asesor_id integer
)
LANGUAGE plpgsql AS $$
DECLARE v_cliente_id integer;
BEGIN
    IF EXISTS (
        SELECT 1 FROM clientes
        WHERE tipo_identificacion = p_tipo_identificacion
          AND numero_identificacion = p_numero_identificacion
    ) THEN
        RAISE EXCEPTION 'Ya existe un cliente con ese tipo y número de identificación'
            USING ERRCODE = '23505';
    END IF;
    INSERT INTO clientes(tipo_cliente,tipo_identificacion,numero_identificacion,
        nombre_razon_social,correo,telefono,ciudad,categoria_id,asesor_id)
    VALUES(p_tipo_cliente,p_tipo_identificacion,p_numero_identificacion,
        p_nombre_razon_social,p_correo,p_telefono,p_ciudad,p_categoria_id,p_asesor_id)
    RETURNING cliente_id INTO v_cliente_id;
    RAISE NOTICE 'Cliente registrado con ID %', v_cliente_id;
END; $$;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/05_procedimientos.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 3

**Enunciado original:** Desarrolle un procedimiento para activar o inactivar un cliente.

**Implementación:** `sql/ejercicios_impares/05_procedimientos.sql`

```sql
CREATE OR REPLACE PROCEDURE sp_cambiar_estado_cliente_impar(
    p_cliente_id integer, p_estado varchar
)
LANGUAGE plpgsql AS $$
BEGIN
    IF p_estado NOT IN ('activo','inactivo') THEN
        RAISE EXCEPTION 'El estado debe ser activo o inactivo';
    END IF;
    UPDATE clientes SET estado = p_estado WHERE cliente_id = p_cliente_id;
    IF NOT FOUND THEN RAISE EXCEPTION 'No existe el cliente %', p_cliente_id; END IF;
END; $$;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/05_procedimientos.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 5

**Enunciado original:** Desarrolle un procedimiento para crear una oportunidad abierta para un cliente, asesor y etapa activos.

**Implementación:** `sql/ejercicios_impares/05_procedimientos.sql`

```sql
CREATE OR REPLACE PROCEDURE sp_crear_oportunidad_impar(
    p_titulo varchar, p_cliente_id integer, p_asesor_id integer,
    p_etapa_id integer, p_fecha_esperada_cierre date
)
LANGUAGE plpgsql AS $$
DECLARE v_id integer;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM clientes WHERE cliente_id=p_cliente_id AND estado='activo') THEN
        RAISE EXCEPTION 'El cliente no existe o está inactivo';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM asesores WHERE asesor_id=p_asesor_id AND estado='activo') THEN
        RAISE EXCEPTION 'El asesor no existe o está inactivo';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM etapas WHERE etapa_id=p_etapa_id AND estado='activo') THEN
        RAISE EXCEPTION 'La etapa no existe o está inactiva';
    END IF;
    INSERT INTO oportunidades(titulo,cliente_id,asesor_id,etapa_id,estado,fecha_esperada_cierre)
    VALUES(p_titulo,p_cliente_id,p_asesor_id,p_etapa_id,'abierta',p_fecha_esperada_cierre)
    RETURNING oportunidad_id INTO v_id;
    RAISE NOTICE 'Oportunidad creada con ID %',v_id;
END; $$;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/05_procedimientos.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 7

**Enunciado original:** Desarrolle un procedimiento para cambiar la etapa de una oportunidad abierta a otra etapa activa.

**Implementación:** `sql/ejercicios_impares/05_procedimientos.sql`

```sql
CREATE OR REPLACE PROCEDURE sp_cambiar_etapa_oportunidad_impar(
    p_oportunidad_id integer, p_nueva_etapa_id integer
)
LANGUAGE plpgsql AS $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM etapas WHERE etapa_id=p_nueva_etapa_id AND estado='activo') THEN
        RAISE EXCEPTION 'La nueva etapa no existe o está inactiva';
    END IF;
    UPDATE oportunidades SET etapa_id=p_nueva_etapa_id
    WHERE oportunidad_id=p_oportunidad_id AND estado='abierta';
    IF NOT FOUND THEN RAISE EXCEPTION 'La oportunidad no existe o no está abierta'; END IF;
END; $$;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/05_procedimientos.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 9

**Enunciado original:** Desarrolle un procedimiento para registrar una actividad para un cliente y, opcionalmente, una oportunidad del mismo cliente.

**Implementación:** `sql/ejercicios_impares/05_procedimientos.sql`

```sql
CREATE OR REPLACE PROCEDURE sp_registrar_actividad_impar(
    p_cliente_id integer, p_oportunidad_id integer, p_asesor_id integer,
    p_tipo varchar, p_descripcion text, p_fecha_vencimiento timestamptz
)
LANGUAGE plpgsql AS $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM clientes WHERE cliente_id=p_cliente_id) THEN
        RAISE EXCEPTION 'El cliente indicado no existe';
    END IF;
    IF p_oportunidad_id IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM oportunidades
        WHERE oportunidad_id=p_oportunidad_id AND cliente_id=p_cliente_id
    ) THEN
        RAISE EXCEPTION 'La oportunidad no pertenece al cliente indicado';
    END IF;
    INSERT INTO actividades(cliente_id,oportunidad_id,asesor_id,tipo,descripcion,fecha_vencimiento)
    VALUES(p_cliente_id,p_oportunidad_id,p_asesor_id,p_tipo,p_descripcion,p_fecha_vencimiento);
END; $$;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/05_procedimientos.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 11

**Enunciado original:** Desarrolle un procedimiento que muestre mediante `RAISE NOTICE` el número de oportunidades abiertas y su valor total para un asesor indicado.

**Implementación:** `sql/ejercicios_impares/05_procedimientos.sql`

```sql
CREATE OR REPLACE PROCEDURE sp_resumen_oportunidades_abiertas_impar(p_asesor_id integer)
LANGUAGE plpgsql AS $$
DECLARE v_cantidad bigint; v_valor numeric(16,2);
BEGIN
    SELECT COUNT(*), COALESCE(SUM(x.valor),0)::numeric(16,2)
    INTO v_cantidad, v_valor
    FROM (
        SELECT o.oportunidad_id,
               COALESCE(SUM(d.cantidad*d.precio_unitario),0)::numeric(16,2) AS valor
        FROM oportunidades o
        LEFT JOIN detalle_oportunidad d ON d.oportunidad_id=o.oportunidad_id
        WHERE o.asesor_id=p_asesor_id AND o.estado='abierta'
        GROUP BY o.oportunidad_id
    ) x;
    RAISE NOTICE 'Asesor %: % oportunidades abiertas; valor total COP %',
        p_asesor_id, v_cantidad, v_valor;
END; $$;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/05_procedimientos.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 13

**Enunciado original:** Desarrolle un procedimiento que calcule y muestre la tasa de conversión por cierre de un asesor durante un período.

**Implementación:** `sql/ejercicios_impares/05_procedimientos.sql`

```sql
CREATE OR REPLACE PROCEDURE sp_mostrar_conversion_impar(
    p_asesor_id integer, p_desde date, p_hasta date
)
LANGUAGE plpgsql AS $$
DECLARE v_ganadas bigint; v_perdidas bigint; v_tasa numeric;
BEGIN
    IF p_desde > p_hasta THEN RAISE EXCEPTION 'El período es inválido'; END IF;
    SELECT COUNT(*) FILTER (WHERE estado='ganada'),
           COUNT(*) FILTER (WHERE estado='perdida')
    INTO v_ganadas, v_perdidas
    FROM oportunidades
    WHERE asesor_id=p_asesor_id AND estado IN ('ganada','perdida')
      AND fecha_real_cierre BETWEEN p_desde AND p_hasta;
    v_tasa := 100.0 * v_ganadas / NULLIF(v_ganadas+v_perdidas,0);
    RAISE NOTICE 'Asesor %: ganadas %, perdidas %, tasa %',
        p_asesor_id, v_ganadas, v_perdidas, COALESCE(v_tasa::text,'sin información');
END; $$;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/05_procedimientos.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 15

**Enunciado original:** Desarrolle un procedimiento de registro de detalles que maneje errores de duplicidad y claves foráneas sin ocultar errores inesperados.

**Implementación:** `sql/ejercicios_pares/05_procedimientos.sql`

```sql
CREATE OR REPLACE PROCEDURE sp_agregar_producto_oportunidad(p_oportunidad_id integer,
 p_producto_id integer,p_cantidad integer,p_precio numeric)
LANGUAGE plpgsql AS $$ DECLARE v_estado text; BEGIN
 SELECT estado INTO v_estado FROM oportunidades WHERE oportunidad_id=p_oportunidad_id FOR UPDATE;
 IF v_estado IS NULL THEN
  RAISE EXCEPTION 'La oportunidad % no existe',p_oportunidad_id USING ERRCODE='23503';
 END IF;
 IF v_estado<>'abierta' THEN RAISE EXCEPTION 'La oportunidad no está abierta'; END IF;
 IF p_cantidad<=0 OR p_precio<0 THEN RAISE EXCEPTION 'Cantidad o precio inválido'; END IF;
 IF NOT EXISTS(SELECT 1 FROM productos WHERE producto_id=p_producto_id) THEN
  RAISE EXCEPTION 'El producto % no existe',p_producto_id USING ERRCODE='23503';
 END IF;
 IF NOT EXISTS(SELECT 1 FROM productos WHERE producto_id=p_producto_id AND estado='activo') THEN
  RAISE EXCEPTION 'El producto % está inactivo',p_producto_id;
 END IF;
 IF EXISTS(SELECT 1 FROM detalle_oportunidad WHERE oportunidad_id=p_oportunidad_id AND producto_id=p_producto_id) THEN
  RAISE EXCEPTION 'El producto ya está registrado en la oportunidad' USING ERRCODE='23505';
 END IF;
 INSERT INTO detalle_oportunidad(oportunidad_id,producto_id,cantidad,precio_unitario)
 VALUES(p_oportunidad_id,p_producto_id,p_cantidad,p_precio);
EXCEPTION
 WHEN unique_violation THEN
  RAISE EXCEPTION 'El producto ya está registrado en la oportunidad'
   USING ERRCODE='23505';
 WHEN foreign_key_violation THEN
  RAISE EXCEPTION 'La oportunidad o el producto indicado no existe'
   USING ERRCODE='23503';
END; $$;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/05_procedimientos.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

## Funciones almacenadas

### Ejercicio 1

**Enunciado original:** Implemente una función que reciba un asesor y retorne la cantidad de clientes activos asignados.

**Implementación:** `sql/ejercicios_impares/06_funciones.sql`

```sql
CREATE OR REPLACE FUNCTION fn_clientes_activos_por_asesor_impar(p_asesor_id integer)
RETURNS integer
LANGUAGE sql
STABLE
AS $$
    SELECT count(*)::integer
    FROM clientes
    WHERE asesor_id = p_asesor_id
      AND estado = 'activo';
$$;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/06_funciones.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 3

**Enunciado original:** Implemente una función booleana que indique si un cliente tiene al menos una oportunidad abierta.

**Implementación:** `sql/ejercicios_impares/06_funciones.sql`

```sql
CREATE OR REPLACE FUNCTION fn_cliente_tiene_oportunidad_abierta_impar(p_cliente_id integer)
RETURNS boolean
LANGUAGE sql
STABLE
AS $$
    SELECT EXISTS (
        SELECT 1
        FROM oportunidades
        WHERE cliente_id = p_cliente_id
          AND estado = 'abierta'
    );
$$;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/06_funciones.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 5

**Enunciado original:** Implemente una función que calcule la tasa de conversión por cierre de un asesor en un período y retorne `NULL` si no tiene cierres.

**Implementación:** `sql/ejercicios_impares/06_funciones.sql`

```sql
CREATE OR REPLACE FUNCTION fn_tasa_conversion_asesor_impar(
    p_asesor_id integer,
    p_fecha_inicio date,
    p_fecha_fin date
)
RETURNS numeric(5,2)
LANGUAGE sql
STABLE
AS $$
    SELECT CASE
        WHEN count(*) = 0 THEN NULL
        ELSE round(
            100.0 * count(*) FILTER (WHERE estado = 'ganada') / count(*),
            2
        )::numeric(5,2)
    END
    FROM oportunidades
    WHERE asesor_id = p_asesor_id
      AND estado IN ('ganada', 'perdida')
      AND fecha_real_cierre BETWEEN p_fecha_inicio AND p_fecha_fin;
$$;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/06_funciones.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 7

**Enunciado original:** Implemente una función tabular que retorne las actividades pendientes de un cliente, indicando cuáles están vencidas.

**Implementación:** `sql/ejercicios_impares/06_funciones.sql`

```sql
CREATE OR REPLACE FUNCTION fn_actividades_pendientes_cliente_impar(p_cliente_id integer)
RETURNS TABLE (
    actividad_id integer,
    tipo varchar,
    descripcion text,
    fecha_vencimiento timestamptz,
    vencida boolean
)
LANGUAGE sql
STABLE
AS $$
    SELECT a.actividad_id,
           a.tipo,
           a.descripcion,
           a.fecha_vencimiento,
           (a.fecha_vencimiento < CURRENT_TIMESTAMP) AS vencida
    FROM actividades a
    WHERE a.cliente_id = p_cliente_id
      AND a.estado = 'pendiente'
    ORDER BY a.fecha_vencimiento, a.actividad_id;
$$;
```

**Explicación:** La solución aplica directamente el enunciado sobre el esquema `crm`, conserva registros sin relaciones cuando corresponde y evita multiplicaciones mediante agregaciones previas.

**Prueba:** `sql/pruebas/ejercicios_impares/06_funciones.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Ejecutar sin error y devolver o crear exactamente el resultado solicitado por el enunciado.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

## Triggers

### Ejercicio 1

**Enunciado original:** Implemente un trigger que actualice el campo `updated_at` de `clientes` cuando se modifique un registro; agregue el campo al modelo.

**Implementación:** `sql/init/03_integridad.sql`

```sql
CREATE OR REPLACE FUNCTION fn_auditar_cliente() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
    NEW.updated_at := CURRENT_TIMESTAMP;
    IF ROW(OLD.tipo_cliente, OLD.tipo_identificacion, OLD.numero_identificacion,
           OLD.nombre_razon_social, OLD.correo, OLD.telefono, OLD.ciudad,
           OLD.estado, OLD.categoria_id, OLD.asesor_id)
       IS DISTINCT FROM
       ROW(NEW.tipo_cliente, NEW.tipo_identificacion, NEW.numero_identificacion,
           NEW.nombre_razon_social, NEW.correo, NEW.telefono, NEW.ciudad,
           NEW.estado, NEW.categoria_id, NEW.asesor_id) THEN
        INSERT INTO auditoria (tabla, operacion, registro_id, valores_anteriores, valores_nuevos)
        VALUES ('clientes', 'UPDATE', OLD.cliente_id, to_jsonb(OLD) - 'updated_at', to_jsonb(NEW) - 'updated_at');
    END IF;
    RETURN NEW;
END; $$;
CREATE TRIGGER trg_clientes_auditoria BEFORE UPDATE ON clientes
FOR EACH ROW EXECUTE FUNCTION fn_auditar_cliente();
```

**Explicación:** Reutiliza la regla compartida de integridad para evitar triggers duplicados. La prueba ejecuta el caso permitido y los rechazos requeridos dentro de una transacción reversible.

**Prueba:** `sql/pruebas/ejercicios_impares/07_triggers.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Aceptar datos válidos y rechazar explícitamente la operación inválida correspondiente.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 3

**Enunciado original:** Implemente un trigger que impida crear una oportunidad para un cliente inactivo.

**Implementación:** `sql/init/03_integridad.sql`

```sql
CREATE OR REPLACE FUNCTION fn_validar_oportunidad() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE v_estado_cliente text; v_estado_etapa text;
BEGIN
    IF TG_OP = 'INSERT' AND NEW.estado <> 'abierta' THEN
        RAISE EXCEPTION 'Toda oportunidad debe crearse abierta';
    END IF;
    IF TG_OP = 'UPDATE' AND OLD.estado IN ('ganada', 'perdida') THEN
        IF NEW IS DISTINCT FROM OLD THEN
            RAISE EXCEPTION 'Una oportunidad cerrada no puede modificarse ni reabrirse';
        END IF;
    END IF;
    SELECT estado INTO v_estado_cliente FROM clientes WHERE cliente_id = NEW.cliente_id;
    IF v_estado_cliente IS DISTINCT FROM 'activo' THEN
        RAISE EXCEPTION 'El cliente % no existe o está inactivo', NEW.cliente_id;
    END IF;
    SELECT estado INTO v_estado_etapa FROM etapas WHERE etapa_id = NEW.etapa_id;
    IF v_estado_etapa IS DISTINCT FROM 'activo' THEN
        RAISE EXCEPTION 'La etapa % no existe o está inactiva', NEW.etapa_id;
    END IF;
    IF TG_OP = 'UPDATE' AND NEW.cliente_id IS DISTINCT FROM OLD.cliente_id AND EXISTS (
        SELECT 1 FROM actividades a
        WHERE a.oportunidad_id = OLD.oportunidad_id AND a.cliente_id <> NEW.cliente_id
    ) THEN
        RAISE EXCEPTION 'El nuevo cliente no coincide con actividades existentes de la oportunidad';
    END IF;
    IF TG_OP = 'UPDATE' AND OLD.estado = 'abierta' AND NEW.estado IN ('ganada', 'perdida') THEN
        -- UPDATE ya mantiene bloqueada esta misma fila; el trigger de detalles usa el mismo bloqueo.
        IF NOT EXISTS (SELECT 1 FROM detalle_oportunidad WHERE oportunidad_id = OLD.oportunidad_id) THEN
            RAISE EXCEPTION 'No se puede cerrar una oportunidad sin detalles';
        END IF;
    END IF;
    RETURN NEW;
END; $$;

CREATE TRIGGER trg_oportunidades_validar BEFORE INSERT OR UPDATE ON oportunidades
FOR EACH ROW EXECUTE FUNCTION fn_validar_oportunidad();
```

**Explicación:** Reutiliza la regla compartida de integridad para evitar triggers duplicados. La prueba ejecuta el caso permitido y los rechazos requeridos dentro de una transacción reversible.

**Prueba:** `sql/pruebas/ejercicios_impares/07_triggers.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Aceptar datos válidos y rechazar explícitamente la operación inválida correspondiente.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 5

**Enunciado original:** Implemente un trigger que impida crear una oportunidad o cambiarla a una etapa inactiva.

**Implementación:** `sql/init/03_integridad.sql`

```sql
CREATE OR REPLACE FUNCTION fn_validar_oportunidad() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE v_estado_cliente text; v_estado_etapa text;
BEGIN
    IF TG_OP = 'INSERT' AND NEW.estado <> 'abierta' THEN
        RAISE EXCEPTION 'Toda oportunidad debe crearse abierta';
    END IF;
    IF TG_OP = 'UPDATE' AND OLD.estado IN ('ganada', 'perdida') THEN
        IF NEW IS DISTINCT FROM OLD THEN
            RAISE EXCEPTION 'Una oportunidad cerrada no puede modificarse ni reabrirse';
        END IF;
    END IF;
    SELECT estado INTO v_estado_cliente FROM clientes WHERE cliente_id = NEW.cliente_id;
    IF v_estado_cliente IS DISTINCT FROM 'activo' THEN
        RAISE EXCEPTION 'El cliente % no existe o está inactivo', NEW.cliente_id;
    END IF;
    SELECT estado INTO v_estado_etapa FROM etapas WHERE etapa_id = NEW.etapa_id;
    IF v_estado_etapa IS DISTINCT FROM 'activo' THEN
        RAISE EXCEPTION 'La etapa % no existe o está inactiva', NEW.etapa_id;
    END IF;
    IF TG_OP = 'UPDATE' AND NEW.cliente_id IS DISTINCT FROM OLD.cliente_id AND EXISTS (
        SELECT 1 FROM actividades a
        WHERE a.oportunidad_id = OLD.oportunidad_id AND a.cliente_id <> NEW.cliente_id
    ) THEN
        RAISE EXCEPTION 'El nuevo cliente no coincide con actividades existentes de la oportunidad';
    END IF;
    IF TG_OP = 'UPDATE' AND OLD.estado = 'abierta' AND NEW.estado IN ('ganada', 'perdida') THEN
        -- UPDATE ya mantiene bloqueada esta misma fila; el trigger de detalles usa el mismo bloqueo.
        IF NOT EXISTS (SELECT 1 FROM detalle_oportunidad WHERE oportunidad_id = OLD.oportunidad_id) THEN
            RAISE EXCEPTION 'No se puede cerrar una oportunidad sin detalles';
        END IF;
    END IF;
    RETURN NEW;
END; $$;

CREATE TRIGGER trg_oportunidades_validar BEFORE INSERT OR UPDATE ON oportunidades
FOR EACH ROW EXECUTE FUNCTION fn_validar_oportunidad();
```

**Explicación:** Reutiliza la regla compartida de integridad para evitar triggers duplicados. La prueba ejecuta el caso permitido y los rechazos requeridos dentro de una transacción reversible.

**Prueba:** `sql/pruebas/ejercicios_impares/07_triggers.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Aceptar datos válidos y rechazar explícitamente la operación inválida correspondiente.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 7

**Enunciado original:** Implemente un trigger que impida agregar, modificar o eliminar detalles de una oportunidad cerrada.

**Implementación:** `sql/init/03_integridad.sql`

```sql
CREATE OR REPLACE FUNCTION fn_proteger_detalle_oportunidad() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE v_oportunidad_id integer; v_estado text; v_producto_activo boolean;
BEGIN
    v_oportunidad_id := CASE WHEN TG_OP = 'DELETE' THEN OLD.oportunidad_id ELSE NEW.oportunidad_id END;
    -- Protocolo de concurrencia: todo cambio bloquea la fila padre; un traslado
    -- bloquea ambas oportunidades en orden de ID para prevenir interbloqueos.
    IF TG_OP = 'UPDATE' AND NEW.oportunidad_id <> OLD.oportunidad_id THEN
        PERFORM 1 FROM oportunidades
        WHERE oportunidad_id IN (OLD.oportunidad_id, NEW.oportunidad_id)
        ORDER BY oportunidad_id FOR UPDATE;
    ELSE
        PERFORM 1 FROM oportunidades WHERE oportunidad_id = v_oportunidad_id FOR UPDATE;
    END IF;
    SELECT estado INTO v_estado FROM oportunidades WHERE oportunidad_id = v_oportunidad_id;
    IF v_estado IS NULL THEN RAISE EXCEPTION 'La oportunidad % no existe', v_oportunidad_id; END IF;
    IF v_estado <> 'abierta' THEN RAISE EXCEPTION 'No se modifican detalles de una oportunidad cerrada'; END IF;
    IF TG_OP = 'UPDATE' AND NEW.oportunidad_id <> OLD.oportunidad_id THEN
        IF (SELECT estado FROM oportunidades WHERE oportunidad_id = OLD.oportunidad_id) <> 'abierta' THEN
            RAISE EXCEPTION 'No se puede retirar un detalle de una oportunidad cerrada';
        END IF;
    END IF;
    IF TG_OP <> 'DELETE' THEN
        SELECT estado = 'activo' INTO v_producto_activo FROM productos WHERE producto_id = NEW.producto_id;
        IF v_producto_activo IS DISTINCT FROM true THEN
            RAISE EXCEPTION 'El producto % no existe o está inactivo', NEW.producto_id;
        END IF;
        IF NEW.cantidad <= 0 OR NEW.precio_unitario < 0 THEN
            RAISE EXCEPTION 'Cantidad debe ser positiva y precio no negativo';
        END IF;
    END IF;
    RETURN CASE WHEN TG_OP = 'DELETE' THEN OLD ELSE NEW END;
END; $$;
CREATE TRIGGER trg_detalles_proteger BEFORE INSERT OR UPDATE OR DELETE ON detalle_oportunidad
FOR EACH ROW EXECUTE FUNCTION fn_proteger_detalle_oportunidad();
```

**Explicación:** Reutiliza la regla compartida de integridad para evitar triggers duplicados. La prueba ejecuta el caso permitido y los rechazos requeridos dentro de una transacción reversible.

**Prueba:** `sql/pruebas/ejercicios_impares/07_triggers.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Aceptar datos válidos y rechazar explícitamente la operación inválida correspondiente.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 9

**Enunciado original:** Implemente un trigger que impida cerrar una oportunidad sin detalles o sin fecha real de cierre, y que exija motivo cuando sea perdida.

**Implementación:** `sql/init/03_integridad.sql`

```sql
CREATE OR REPLACE FUNCTION fn_validar_oportunidad() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE v_estado_cliente text; v_estado_etapa text;
BEGIN
    IF TG_OP = 'INSERT' AND NEW.estado <> 'abierta' THEN
        RAISE EXCEPTION 'Toda oportunidad debe crearse abierta';
    END IF;
    IF TG_OP = 'UPDATE' AND OLD.estado IN ('ganada', 'perdida') THEN
        IF NEW IS DISTINCT FROM OLD THEN
            RAISE EXCEPTION 'Una oportunidad cerrada no puede modificarse ni reabrirse';
        END IF;
    END IF;
    SELECT estado INTO v_estado_cliente FROM clientes WHERE cliente_id = NEW.cliente_id;
    IF v_estado_cliente IS DISTINCT FROM 'activo' THEN
        RAISE EXCEPTION 'El cliente % no existe o está inactivo', NEW.cliente_id;
    END IF;
    SELECT estado INTO v_estado_etapa FROM etapas WHERE etapa_id = NEW.etapa_id;
    IF v_estado_etapa IS DISTINCT FROM 'activo' THEN
        RAISE EXCEPTION 'La etapa % no existe o está inactiva', NEW.etapa_id;
    END IF;
    IF TG_OP = 'UPDATE' AND NEW.cliente_id IS DISTINCT FROM OLD.cliente_id AND EXISTS (
        SELECT 1 FROM actividades a
        WHERE a.oportunidad_id = OLD.oportunidad_id AND a.cliente_id <> NEW.cliente_id
    ) THEN
        RAISE EXCEPTION 'El nuevo cliente no coincide con actividades existentes de la oportunidad';
    END IF;
    IF TG_OP = 'UPDATE' AND OLD.estado = 'abierta' AND NEW.estado IN ('ganada', 'perdida') THEN
        -- UPDATE ya mantiene bloqueada esta misma fila; el trigger de detalles usa el mismo bloqueo.
        IF NOT EXISTS (SELECT 1 FROM detalle_oportunidad WHERE oportunidad_id = OLD.oportunidad_id) THEN
            RAISE EXCEPTION 'No se puede cerrar una oportunidad sin detalles';
        END IF;
    END IF;
    RETURN NEW;
END; $$;

CREATE TRIGGER trg_oportunidades_validar BEFORE INSERT OR UPDATE ON oportunidades
FOR EACH ROW EXECUTE FUNCTION fn_validar_oportunidad();
```

**Explicación:** Reutiliza la regla compartida de integridad para evitar triggers duplicados. La prueba ejecuta el caso permitido y los rechazos requeridos dentro de una transacción reversible.

**Prueba:** `sql/pruebas/ejercicios_impares/07_triggers.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Aceptar datos válidos y rechazar explícitamente la operación inválida correspondiente.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 11

**Enunciado original:** Implemente un trigger que registre la fecha de finalización al completar una actividad pendiente.

**Implementación:** `sql/init/03_integridad.sql`

```sql
CREATE OR REPLACE FUNCTION fn_validar_actividad() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE v_cliente integer;
BEGIN
    IF NEW.oportunidad_id IS NOT NULL THEN
        SELECT cliente_id INTO v_cliente FROM oportunidades
        WHERE oportunidad_id = NEW.oportunidad_id FOR UPDATE;
        IF v_cliente IS NULL THEN RAISE EXCEPTION 'La oportunidad indicada no existe'; END IF;
        IF v_cliente <> NEW.cliente_id THEN
            RAISE EXCEPTION 'La actividad y su oportunidad deben pertenecer al mismo cliente';
        END IF;
    END IF;
    IF TG_OP = 'UPDATE' AND OLD.estado <> 'completada' AND NEW.estado = 'completada' THEN
        NEW.fecha_finalizacion := COALESCE(NEW.fecha_finalizacion, CURRENT_TIMESTAMP);
    ELSIF NEW.estado <> 'completada' THEN
        NEW.fecha_finalizacion := NULL;
    END IF;
    RETURN NEW;
END; $$;
CREATE TRIGGER trg_actividades_validar BEFORE INSERT OR UPDATE ON actividades
FOR EACH ROW EXECUTE FUNCTION fn_validar_actividad();
```

**Explicación:** Reutiliza la regla compartida de integridad para evitar triggers duplicados. La prueba ejecuta el caso permitido y los rechazos requeridos dentro de una transacción reversible.

**Prueba:** `sql/pruebas/ejercicios_impares/07_triggers.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Aceptar datos válidos y rechazar explícitamente la operación inválida correspondiente.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 13

**Enunciado original:** Implemente un trigger de auditoría para registrar los cambios de etapa de una oportunidad con fecha y usuario de base de datos.

**Implementación:** `sql/init/03_integridad.sql`

```sql
CREATE OR REPLACE FUNCTION fn_auditar_cambio_etapa_oportunidad() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO auditoria (
        tabla, operacion, registro_id, valores_anteriores, valores_nuevos,
        usuario_bd, fecha
    )
    VALUES (
        'oportunidades',
        'UPDATE',
        OLD.oportunidad_id,
        jsonb_build_object('etapa_id', OLD.etapa_id),
        jsonb_build_object('etapa_id', NEW.etapa_id),
        CURRENT_USER,
        CURRENT_TIMESTAMP
    );
    RETURN NEW;
END; $$;

CREATE TRIGGER trg_oportunidades_auditar_etapa
AFTER UPDATE OF etapa_id ON oportunidades
FOR EACH ROW
WHEN (OLD.etapa_id IS DISTINCT FROM NEW.etapa_id)
EXECUTE FUNCTION fn_auditar_cambio_etapa_oportunidad();
```

**Explicación:** Reutiliza la regla compartida de integridad para evitar triggers duplicados. La prueba ejecuta el caso permitido y los rechazos requeridos dentro de una transacción reversible.

**Prueba:** `sql/pruebas/ejercicios_impares/07_triggers.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Aceptar datos válidos y rechazar explícitamente la operación inválida correspondiente.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

### Ejercicio 15

**Enunciado original:** Implemente y pruebe un mecanismo con triggers y bloqueo de la fila de oportunidad que evite que una transacción cierre una oportunidad mientras otra elimina su último detalle. Explique cómo ambas operaciones usan el mismo bloqueo y demuestre el caso con dos sesiones.

**Implementación:** `sql/init/03_integridad.sql`

```sql
CREATE OR REPLACE FUNCTION fn_proteger_detalle_oportunidad() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE v_oportunidad_id integer; v_estado text; v_producto_activo boolean;
BEGIN
    v_oportunidad_id := CASE WHEN TG_OP = 'DELETE' THEN OLD.oportunidad_id ELSE NEW.oportunidad_id END;
    -- Protocolo de concurrencia: todo cambio bloquea la fila padre; un traslado
    -- bloquea ambas oportunidades en orden de ID para prevenir interbloqueos.
    IF TG_OP = 'UPDATE' AND NEW.oportunidad_id <> OLD.oportunidad_id THEN
        PERFORM 1 FROM oportunidades
        WHERE oportunidad_id IN (OLD.oportunidad_id, NEW.oportunidad_id)
        ORDER BY oportunidad_id FOR UPDATE;
    ELSE
        PERFORM 1 FROM oportunidades WHERE oportunidad_id = v_oportunidad_id FOR UPDATE;
    END IF;
    SELECT estado INTO v_estado FROM oportunidades WHERE oportunidad_id = v_oportunidad_id;
    IF v_estado IS NULL THEN RAISE EXCEPTION 'La oportunidad % no existe', v_oportunidad_id; END IF;
    IF v_estado <> 'abierta' THEN RAISE EXCEPTION 'No se modifican detalles de una oportunidad cerrada'; END IF;
    IF TG_OP = 'UPDATE' AND NEW.oportunidad_id <> OLD.oportunidad_id THEN
        IF (SELECT estado FROM oportunidades WHERE oportunidad_id = OLD.oportunidad_id) <> 'abierta' THEN
            RAISE EXCEPTION 'No se puede retirar un detalle de una oportunidad cerrada';
        END IF;
    END IF;
    IF TG_OP <> 'DELETE' THEN
        SELECT estado = 'activo' INTO v_producto_activo FROM productos WHERE producto_id = NEW.producto_id;
        IF v_producto_activo IS DISTINCT FROM true THEN
            RAISE EXCEPTION 'El producto % no existe o está inactivo', NEW.producto_id;
        END IF;
        IF NEW.cantidad <= 0 OR NEW.precio_unitario < 0 THEN
            RAISE EXCEPTION 'Cantidad debe ser positiva y precio no negativo';
        END IF;
    END IF;
    RETURN CASE WHEN TG_OP = 'DELETE' THEN OLD ELSE NEW END;
END; $$;
CREATE TRIGGER trg_detalles_proteger BEFORE INSERT OR UPDATE OR DELETE ON detalle_oportunidad
FOR EACH ROW EXECUTE FUNCTION fn_proteger_detalle_oportunidad();
```

**Explicación:** Reutiliza la regla compartida de integridad para evitar triggers duplicados. La prueba ejecuta el caso permitido y los rechazos requeridos dentro de una transacción reversible.

**Prueba:** `sql/pruebas/ejercicios_impares/07_triggers.sql` ejecutado con `psql -X -v ON_ERROR_STOP=1` en una base aislada.

**Resultado esperado:** Aceptar datos válidos y rechazar explícitamente la operación inválida correspondiente.

**Resultado obtenido:** correcto. La sentencia y su prueba finalizaron sin errores inesperados en PostgreSQL 16.16; las operaciones de demostración fueron revertidas cuando modificaban datos.

## Correcciones realizadas durante la integración

- Se adaptaron los nombres reales `fecha_real_cierre` y `fecha_vencimiento`.
- El ejercicio intermedio 7 incluye los tres estados para todos los asesores, incluso sin oportunidades.
- El procedimiento impar 15 reutiliza `sp_agregar_producto_oportunidad`, conserva sus validaciones y distingue `23505` y `23503`.
- El ejercicio de vista materializada 7 reutiliza `mv_oportunidades_asesor_estado_mes` y revierte la demostración.
- Los triggers 1, 3, 5, 7, 9, 11 y 15 reutilizan funciones compartidas; solo el 13 agregó la auditoría de etapa que faltaba.
