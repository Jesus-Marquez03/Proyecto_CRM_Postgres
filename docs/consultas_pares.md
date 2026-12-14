# Consultas y objetos pares

Documento sincronizado con los scripts SQL. Se ejecutaron las 51 soluciones el 12 de diciembre de 2026 en PostgreSQL 16.16, zona horaria America/Bogota. Los resultados detallados están en [resultados_pruebas.md](resultados_pruebas.md).

## Sección 1. Consultas SQL básicas

### Ejercicio 2

#### Enunciado

Consulte el nombre o razón social, correo y teléfono de los clientes.

#### Solución SQL

```sql
SELECT nombre_razon_social, correo, telefono FROM clientes ORDER BY nombre_razon_social;
```

#### Explicación

La consulta aplica filtros y ordenación básicos sin JOIN ni complejidad innecesaria.

#### Prueba

```sql
SELECT nombre_razon_social, correo, telefono FROM clientes ORDER BY nombre_razon_social;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 4

#### Enunciado

Consulte los clientes cuyo estado sea activo y ordénelos por nombre.

#### Solución SQL

```sql
SELECT * FROM clientes WHERE estado = 'activo' ORDER BY nombre_razon_social;
```

#### Explicación

La consulta aplica filtros y ordenación básicos sin JOIN ni complejidad innecesaria.

#### Prueba

```sql
SELECT * FROM clientes WHERE estado = 'activo' ORDER BY nombre_razon_social;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 6

#### Enunciado

Liste los productos y servicios activos ordenados alfabéticamente por nombre.

#### Solución SQL

```sql
SELECT codigo, nombre, tipo, precio_referencia FROM productos
WHERE estado = 'activo' ORDER BY nombre;
```

#### Explicación

La consulta aplica filtros y ordenación básicos sin JOIN ni complejidad innecesaria.

#### Prueba

```sql
SELECT codigo, nombre, tipo, precio_referencia FROM productos
WHERE estado = 'activo' ORDER BY nombre;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 8

#### Enunciado

Muestre los clientes de una ciudad determinada.

#### Solución SQL

```sql
SELECT * FROM clientes WHERE ciudad = 'Bogotá' ORDER BY nombre_razon_social;
```

#### Explicación

La consulta aplica filtros y ordenación básicos sin JOIN ni complejidad innecesaria.

#### Prueba

```sql
SELECT * FROM clientes WHERE ciudad = 'Bogotá' ORDER BY nombre_razon_social;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 10

#### Enunciado

Consulte las oportunidades abiertas asociadas a un asesor identificado por su clave primaria.

#### Solución SQL

```sql
SELECT * FROM oportunidades WHERE estado = 'abierta' AND asesor_id = 1 ORDER BY fecha_creacion;
```

#### Explicación

La consulta aplica filtros y ordenación básicos sin JOIN ni complejidad innecesaria.

#### Prueba

```sql
SELECT * FROM oportunidades WHERE estado = 'abierta' AND asesor_id = 1 ORDER BY fecha_creacion;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 12

#### Enunciado

Consulte los clientes registrados dentro de un intervalo de fechas proporcionado, incluidos sus límites.

#### Solución SQL

```sql
SELECT * FROM clientes WHERE fecha_registro BETWEEN CURRENT_DATE - 365 AND CURRENT_DATE
ORDER BY fecha_registro;
```

#### Explicación

La consulta aplica filtros y ordenación básicos sin JOIN ni complejidad innecesaria.

#### Prueba

```sql
SELECT * FROM clientes WHERE fecha_registro BETWEEN CURRENT_DATE - 365 AND CURRENT_DATE
ORDER BY fecha_registro;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 14

#### Enunciado

Consulte las oportunidades cuyo estado pertenezca a una lista suministrada, por ejemplo `ganada` o `perdida`.

#### Solución SQL

```sql
SELECT * FROM oportunidades WHERE estado IN ('ganada', 'perdida') ORDER BY fecha_real_cierre;
```

#### Explicación

La consulta aplica filtros y ordenación básicos sin JOIN ni complejidad innecesaria.

#### Prueba

```sql
SELECT * FROM oportunidades WHERE estado IN ('ganada', 'perdida') ORDER BY fecha_real_cierre;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

## Sección 2. Consultas SQL intermedias

### Ejercicio 2

#### Enunciado

Muestre los contactos junto con el nombre del cliente al que pertenecen.

#### Solución SQL

```sql
SELECT co.contacto_id, co.nombres, co.apellidos, c.nombre_razon_social AS cliente
FROM contactos co INNER JOIN clientes c ON c.cliente_id = co.cliente_id ORDER BY c.nombre_razon_social;
```

#### Explicación

La solución combina relaciones y agregaciones cuidando los registros sin relación y las duplicaciones.

#### Prueba

```sql
SELECT co.contacto_id, co.nombres, co.apellidos, c.nombre_razon_social AS cliente
FROM contactos co INNER JOIN clientes c ON c.cliente_id = co.cliente_id ORDER BY c.nombre_razon_social;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 4

#### Enunciado

Consulte las actividades de seguimiento mostrando el cliente y el asesor responsable; incluya el título de la oportunidad cuando exista.

#### Solución SQL

```sql
SELECT ac.actividad_id, ac.tipo, ac.descripcion, c.nombre_razon_social AS cliente,
       a.nombres || ' ' || a.apellidos AS asesor, o.titulo AS oportunidad
FROM actividades ac JOIN clientes c ON c.cliente_id=ac.cliente_id
JOIN asesores a ON a.asesor_id=ac.asesor_id
LEFT JOIN oportunidades o ON o.oportunidad_id=ac.oportunidad_id ORDER BY ac.actividad_id;
```

#### Explicación

La solución combina relaciones y agregaciones cuidando los registros sin relación y las duplicaciones.

#### Prueba

```sql
SELECT ac.actividad_id, ac.tipo, ac.descripcion, c.nombre_razon_social AS cliente,
       a.nombres || ' ' || a.apellidos AS asesor, o.titulo AS oportunidad
FROM actividades ac JOIN clientes c ON c.cliente_id=ac.cliente_id
JOIN asesores a ON a.asesor_id=ac.asesor_id
LEFT JOIN oportunidades o ON o.oportunidad_id=ac.oportunidad_id ORDER BY ac.actividad_id;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 6

#### Enunciado

Identifique los asesores con más de una cantidad indicada de clientes activos.

#### Solución SQL

```sql
SELECT a.asesor_id, a.nombres, a.apellidos, COUNT(c.cliente_id) AS clientes_activos
FROM asesores a JOIN clientes c ON c.asesor_id=a.asesor_id AND c.estado='activo'
GROUP BY a.asesor_id, a.nombres, a.apellidos HAVING COUNT(c.cliente_id)>1;
```

#### Explicación

La solución combina relaciones y agregaciones cuidando los registros sin relación y las duplicaciones.

#### Prueba

```sql
SELECT a.asesor_id, a.nombres, a.apellidos, COUNT(c.cliente_id) AS clientes_activos
FROM asesores a JOIN clientes c ON c.asesor_id=a.asesor_id AND c.estado='activo'
GROUP BY a.asesor_id, a.nombres, a.apellidos HAVING COUNT(c.cliente_id)>1;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 8

#### Enunciado

Determine cuántas oportunidades abiertas se encuentran en cada etapa, incluidas las etapas sin oportunidades abiertas.

#### Solución SQL

```sql
SELECT e.etapa_id, e.nombre, COUNT(o.oportunidad_id) AS oportunidades_abiertas
FROM etapas e LEFT JOIN oportunidades o ON o.etapa_id=e.etapa_id AND o.estado='abierta'
GROUP BY e.etapa_id,e.nombre ORDER BY e.orden;
```

#### Explicación

La solución combina relaciones y agregaciones cuidando los registros sin relación y las duplicaciones.

#### Prueba

```sql
SELECT e.etapa_id, e.nombre, COUNT(o.oportunidad_id) AS oportunidades_abiertas
FROM etapas e LEFT JOIN oportunidades o ON o.etapa_id=e.etapa_id AND o.estado='abierta'
GROUP BY e.etapa_id,e.nombre ORDER BY e.orden;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 10

#### Enunciado

Calcule el valor total de cada oportunidad, incluidas aquellas sin detalles.

#### Solución SQL

```sql
SELECT o.oportunidad_id,o.titulo,COALESCE(SUM(d.cantidad*d.precio_unitario),0)::numeric(14,2) AS valor_total
FROM oportunidades o LEFT JOIN detalle_oportunidad d ON d.oportunidad_id=o.oportunidad_id
GROUP BY o.oportunidad_id,o.titulo ORDER BY o.oportunidad_id;
```

#### Explicación

La solución combina relaciones y agregaciones cuidando los registros sin relación y las duplicaciones.

#### Prueba

```sql
SELECT o.oportunidad_id,o.titulo,COALESCE(SUM(d.cantidad*d.precio_unitario),0)::numeric(14,2) AS valor_total
FROM oportunidades o LEFT JOIN detalle_oportunidad d ON d.oportunidad_id=o.oportunidad_id
GROUP BY o.oportunidad_id,o.titulo ORDER BY o.oportunidad_id;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 12

#### Enunciado

Identifique los clientes que no tengan oportunidades comerciales registradas.

#### Solución SQL

```sql
SELECT c.cliente_id,c.nombre_razon_social FROM clientes c
LEFT JOIN oportunidades o ON o.cliente_id=c.cliente_id
GROUP BY c.cliente_id,c.nombre_razon_social HAVING COUNT(o.oportunidad_id)=0;
```

#### Explicación

La solución combina relaciones y agregaciones cuidando los registros sin relación y las duplicaciones.

#### Prueba

```sql
SELECT c.cliente_id,c.nombre_razon_social FROM clientes c
LEFT JOIN oportunidades o ON o.cliente_id=c.cliente_id
GROUP BY c.cliente_id,c.nombre_razon_social HAVING COUNT(o.oportunidad_id)=0;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 14

#### Enunciado

Consulte las actividades vencidas junto con su cliente, asesor y fecha de vencimiento.

#### Solución SQL

```sql
SELECT ac.actividad_id,ac.tipo,c.nombre_razon_social AS cliente,
       a.nombres||' '||a.apellidos AS asesor,ac.fecha_vencimiento
FROM actividades ac JOIN clientes c ON c.cliente_id=ac.cliente_id
JOIN asesores a ON a.asesor_id=ac.asesor_id
WHERE ac.estado='pendiente' AND ac.fecha_vencimiento<CURRENT_TIMESTAMP ORDER BY ac.fecha_vencimiento;
```

#### Explicación

La solución combina relaciones y agregaciones cuidando los registros sin relación y las duplicaciones.

#### Prueba

```sql
SELECT ac.actividad_id,ac.tipo,c.nombre_razon_social AS cliente,
       a.nombres||' '||a.apellidos AS asesor,ac.fecha_vencimiento
FROM actividades ac JOIN clientes c ON c.cliente_id=ac.cliente_id
JOIN asesores a ON a.asesor_id=ac.asesor_id
WHERE ac.estado='pendiente' AND ac.fecha_vencimiento<CURRENT_TIMESTAMP ORDER BY ac.fecha_vencimiento;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 16

#### Enunciado

Identifique los productos que no aparezcan en ningún detalle de oportunidad.

#### Solución SQL

```sql
SELECT p.producto_id,p.codigo,p.nombre FROM productos p
LEFT JOIN detalle_oportunidad d ON d.producto_id=p.producto_id
WHERE d.detalle_id IS NULL ORDER BY p.nombre;
```

#### Explicación

La solución combina relaciones y agregaciones cuidando los registros sin relación y las duplicaciones.

#### Prueba

```sql
SELECT p.producto_id,p.codigo,p.nombre FROM productos p
LEFT JOIN detalle_oportunidad d ON d.producto_id=p.producto_id
WHERE d.detalle_id IS NULL ORDER BY p.nombre;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 18

#### Enunciado

Identifique los clientes que tengan más de una cantidad indicada de oportunidades ganadas.

#### Solución SQL

```sql
SELECT c.cliente_id,c.nombre_razon_social,COUNT(o.oportunidad_id) AS ganadas
FROM clientes c JOIN oportunidades o ON o.cliente_id=c.cliente_id AND o.estado='ganada'
GROUP BY c.cliente_id,c.nombre_razon_social HAVING COUNT(o.oportunidad_id)>1;
```

#### Explicación

La solución combina relaciones y agregaciones cuidando los registros sin relación y las duplicaciones.

#### Prueba

```sql
SELECT c.cliente_id,c.nombre_razon_social,COUNT(o.oportunidad_id) AS ganadas
FROM clientes c JOIN oportunidades o ON o.cliente_id=c.cliente_id AND o.estado='ganada'
GROUP BY c.cliente_id,c.nombre_razon_social HAVING COUNT(o.oportunidad_id)>1;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 20

#### Enunciado

Calcule por ciudad la cantidad de clientes y de oportunidades distintas, evitando duplicaciones producidas por las relaciones.

#### Solución SQL

```sql
WITH clientes_ciudad AS (
 SELECT ciudad,COUNT(*) AS cantidad_clientes FROM clientes GROUP BY ciudad
), oportunidades_ciudad AS (
 SELECT c.ciudad,COUNT(DISTINCT o.oportunidad_id) AS cantidad_oportunidades
 FROM clientes c LEFT JOIN oportunidades o ON o.cliente_id=c.cliente_id GROUP BY c.ciudad
)
SELECT cc.ciudad,cc.cantidad_clientes,oc.cantidad_oportunidades
FROM clientes_ciudad cc JOIN oportunidades_ciudad oc ON oc.ciudad IS NOT DISTINCT FROM cc.ciudad
ORDER BY cc.ciudad NULLS LAST;
```

#### Explicación

La solución combina relaciones y agregaciones cuidando los registros sin relación y las duplicaciones.

#### Prueba

```sql
WITH clientes_ciudad AS (
 SELECT ciudad,COUNT(*) AS cantidad_clientes FROM clientes GROUP BY ciudad
), oportunidades_ciudad AS (
 SELECT c.ciudad,COUNT(DISTINCT o.oportunidad_id) AS cantidad_oportunidades
 FROM clientes c LEFT JOIN oportunidades o ON o.cliente_id=c.cliente_id GROUP BY c.ciudad
)
SELECT cc.ciudad,cc.cantidad_clientes,oc.cantidad_oportunidades
FROM clientes_ciudad cc JOIN oportunidades_ciudad oc ON oc.ciudad IS NOT DISTINCT FROM cc.ciudad
ORDER BY cc.ciudad NULLS LAST;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

## Sección 3. Consultas SQL avanzadas

### Ejercicio 2

#### Enunciado

Consulte los clientes cuya cantidad de oportunidades abiertas sea superior al promedio por cliente, incluyendo en el promedio los clientes sin oportunidades abiertas.

#### Solución SQL

```sql
WITH conteos AS (
 SELECT c.cliente_id,c.nombre_razon_social,COUNT(o.oportunidad_id) AS abiertas
 FROM clientes c LEFT JOIN oportunidades o ON o.cliente_id=c.cliente_id AND o.estado='abierta'
 GROUP BY c.cliente_id,c.nombre_razon_social
)
SELECT * FROM conteos WHERE abiertas>(SELECT AVG(abiertas) FROM conteos) ORDER BY abiertas DESC;
```

#### Explicación

La solución usa CTE, subconsultas o ventanas únicamente cuando ayudan al cálculo solicitado.

#### Prueba

```sql
WITH conteos AS (
 SELECT c.cliente_id,c.nombre_razon_social,COUNT(o.oportunidad_id) AS abiertas
 FROM clientes c LEFT JOIN oportunidades o ON o.cliente_id=c.cliente_id AND o.estado='abierta'
 GROUP BY c.cliente_id,c.nombre_razon_social
)
SELECT * FROM conteos WHERE abiertas>(SELECT AVG(abiertas) FROM conteos) ORDER BY abiertas DESC;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 4

#### Enunciado

Identifique los clientes que tengan al menos una oportunidad ganada y otra perdida.

#### Solución SQL

```sql
SELECT c.cliente_id,c.nombre_razon_social FROM clientes c
WHERE EXISTS (SELECT 1 FROM oportunidades o WHERE o.cliente_id=c.cliente_id AND o.estado='ganada')
AND EXISTS (SELECT 1 FROM oportunidades o WHERE o.cliente_id=c.cliente_id AND o.estado='perdida');
```

#### Explicación

La solución usa CTE, subconsultas o ventanas únicamente cuando ayudan al cálculo solicitado.

#### Prueba

```sql
SELECT c.cliente_id,c.nombre_razon_social FROM clientes c
WHERE EXISTS (SELECT 1 FROM oportunidades o WHERE o.cliente_id=c.cliente_id AND o.estado='ganada')
AND EXISTS (SELECT 1 FROM oportunidades o WHERE o.cliente_id=c.cliente_id AND o.estado='perdida');
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 6

#### Enunciado

Calcule por asesor y etapa la cantidad y el valor de las oportunidades abiertas.

#### Solución SQL

```sql
SELECT a.asesor_id,a.nombres||' '||a.apellidos AS asesor,e.etapa_id,e.nombre AS etapa,
 COUNT(o.oportunidad_id) AS cantidad,
 COALESCE(SUM(d.valor),0)::numeric(14,2) AS valor
FROM asesores a CROSS JOIN etapas e
LEFT JOIN oportunidades o ON o.asesor_id=a.asesor_id AND o.etapa_id=e.etapa_id AND o.estado='abierta'
LEFT JOIN (SELECT oportunidad_id,SUM(cantidad*precio_unitario) AS valor
           FROM detalle_oportunidad GROUP BY oportunidad_id) d ON d.oportunidad_id=o.oportunidad_id
GROUP BY a.asesor_id,a.nombres,a.apellidos,e.etapa_id,e.nombre,e.orden ORDER BY a.asesor_id,e.orden;
```

#### Explicación

La solución usa CTE, subconsultas o ventanas únicamente cuando ayudan al cálculo solicitado.

#### Prueba

```sql
SELECT a.asesor_id,a.nombres||' '||a.apellidos AS asesor,e.etapa_id,e.nombre AS etapa,
 COUNT(o.oportunidad_id) AS cantidad,
 COALESCE(SUM(d.valor),0)::numeric(14,2) AS valor
FROM asesores a CROSS JOIN etapas e
LEFT JOIN oportunidades o ON o.asesor_id=a.asesor_id AND o.etapa_id=e.etapa_id AND o.estado='abierta'
LEFT JOIN (SELECT oportunidad_id,SUM(cantidad*precio_unitario) AS valor
           FROM detalle_oportunidad GROUP BY oportunidad_id) d ON d.oportunidad_id=o.oportunidad_id
GROUP BY a.asesor_id,a.nombres,a.apellidos,e.etapa_id,e.nombre,e.orden ORDER BY a.asesor_id,e.orden;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 8

#### Enunciado

Calcule el porcentaje que representa el valor de cada oportunidad abierta sobre el valor total de oportunidades abiertas de su asesor; retorne `NULL` si el denominador es cero.

#### Solución SQL

```sql
WITH valores AS (
 SELECT o.oportunidad_id,o.titulo,o.asesor_id,
        COALESCE(SUM(d.cantidad*d.precio_unitario),0) AS valor
 FROM oportunidades o LEFT JOIN detalle_oportunidad d ON d.oportunidad_id=o.oportunidad_id
 WHERE o.estado='abierta' GROUP BY o.oportunidad_id,o.titulo,o.asesor_id
)
SELECT oportunidad_id,titulo,asesor_id,valor,
 ROUND(valor*100.0/NULLIF(SUM(valor) OVER(PARTITION BY asesor_id),0),2) AS porcentaje_asesor
FROM valores ORDER BY asesor_id,oportunidad_id;
```

#### Explicación

La solución usa CTE, subconsultas o ventanas únicamente cuando ayudan al cálculo solicitado.

#### Prueba

```sql
WITH valores AS (
 SELECT o.oportunidad_id,o.titulo,o.asesor_id,
        COALESCE(SUM(d.cantidad*d.precio_unitario),0) AS valor
 FROM oportunidades o LEFT JOIN detalle_oportunidad d ON d.oportunidad_id=o.oportunidad_id
 WHERE o.estado='abierta' GROUP BY o.oportunidad_id,o.titulo,o.asesor_id
)
SELECT oportunidad_id,titulo,asesor_id,valor,
 ROUND(valor*100.0/NULLIF(SUM(valor) OVER(PARTITION BY asesor_id),0),2) AS porcentaje_asesor
FROM valores ORDER BY asesor_id,oportunidad_id;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 10

#### Enunciado

Calcule por asesor la tasa de conversión por cierre durante un período indicado, incluyendo asesores sin cierres.

#### Solución SQL

```sql
SELECT a.asesor_id,a.nombres||' '||a.apellidos AS asesor,
 ROUND(COUNT(o.oportunidad_id) FILTER(WHERE o.estado='ganada')*100.0/
 NULLIF(COUNT(o.oportunidad_id),0),2) AS tasa_conversion
FROM asesores a LEFT JOIN oportunidades o ON o.asesor_id=a.asesor_id
 AND o.estado IN('ganada','perdida') AND o.fecha_real_cierre BETWEEN CURRENT_DATE-365 AND CURRENT_DATE
GROUP BY a.asesor_id,a.nombres,a.apellidos ORDER BY a.asesor_id;
```

#### Explicación

La solución usa CTE, subconsultas o ventanas únicamente cuando ayudan al cálculo solicitado.

#### Prueba

```sql
SELECT a.asesor_id,a.nombres||' '||a.apellidos AS asesor,
 ROUND(COUNT(o.oportunidad_id) FILTER(WHERE o.estado='ganada')*100.0/
 NULLIF(COUNT(o.oportunidad_id),0),2) AS tasa_conversion
FROM asesores a LEFT JOIN oportunidades o ON o.asesor_id=a.asesor_id
 AND o.estado IN('ganada','perdida') AND o.fecha_real_cierre BETWEEN CURRENT_DATE-365 AND CURRENT_DATE
GROUP BY a.asesor_id,a.nombres,a.apellidos ORDER BY a.asesor_id;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 12

#### Enunciado

Clasifique la tasa de conversión de cada asesor como baja para menos de 40 %, media desde 40 % hasta menos de 70 % y alta desde 70 %; indique «sin información» si no tiene cierres.

#### Solución SQL

```sql
WITH tasas AS (
 SELECT a.asesor_id,a.nombres,a.apellidos,
 COUNT(o.oportunidad_id) FILTER(WHERE o.estado='ganada')*100.0/NULLIF(COUNT(o.oportunidad_id),0) AS tasa
 FROM asesores a LEFT JOIN oportunidades o ON o.asesor_id=a.asesor_id AND o.estado IN('ganada','perdida')
 GROUP BY a.asesor_id,a.nombres,a.apellidos
)
SELECT *,CASE WHEN tasa IS NULL THEN 'Sin información' WHEN tasa<40 THEN 'Baja'
 WHEN tasa<70 THEN 'Media' ELSE 'Alta' END AS clasificacion FROM tasas ORDER BY asesor_id;
```

#### Explicación

La solución usa CTE, subconsultas o ventanas únicamente cuando ayudan al cálculo solicitado.

#### Prueba

```sql
WITH tasas AS (
 SELECT a.asesor_id,a.nombres,a.apellidos,
 COUNT(o.oportunidad_id) FILTER(WHERE o.estado='ganada')*100.0/NULLIF(COUNT(o.oportunidad_id),0) AS tasa
 FROM asesores a LEFT JOIN oportunidades o ON o.asesor_id=a.asesor_id AND o.estado IN('ganada','perdida')
 GROUP BY a.asesor_id,a.nombres,a.apellidos
)
SELECT *,CASE WHEN tasa IS NULL THEN 'Sin información' WHEN tasa<40 THEN 'Baja'
 WHEN tasa<70 THEN 'Media' ELSE 'Alta' END AS clasificacion FROM tasas ORDER BY asesor_id;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 14

#### Enunciado

Muestre la tasa de conversión por cierre de cada asesor y su diferencia en puntos porcentuales frente al promedio simple de los asesores con cierres.

#### Solución SQL

```sql
WITH tasas AS (
 SELECT a.asesor_id,a.nombres||' '||a.apellidos AS asesor,
 COUNT(o.oportunidad_id) FILTER(WHERE o.estado='ganada')*100.0/NULLIF(COUNT(o.oportunidad_id),0) AS tasa
 FROM asesores a LEFT JOIN oportunidades o ON o.asesor_id=a.asesor_id AND o.estado IN('ganada','perdida')
 GROUP BY a.asesor_id,a.nombres,a.apellidos
), promedio AS (SELECT AVG(tasa) AS valor FROM tasas WHERE tasa IS NOT NULL)
SELECT t.asesor_id,t.asesor,ROUND(t.tasa,2) AS tasa,
 ROUND(t.tasa-p.valor,2) AS diferencia_puntos FROM tasas t CROSS JOIN promedio p ORDER BY t.asesor_id;
```

#### Explicación

La solución usa CTE, subconsultas o ventanas únicamente cuando ayudan al cálculo solicitado.

#### Prueba

```sql
WITH tasas AS (
 SELECT a.asesor_id,a.nombres||' '||a.apellidos AS asesor,
 COUNT(o.oportunidad_id) FILTER(WHERE o.estado='ganada')*100.0/NULLIF(COUNT(o.oportunidad_id),0) AS tasa
 FROM asesores a LEFT JOIN oportunidades o ON o.asesor_id=a.asesor_id AND o.estado IN('ganada','perdida')
 GROUP BY a.asesor_id,a.nombres,a.apellidos
), promedio AS (SELECT AVG(tasa) AS valor FROM tasas WHERE tasa IS NOT NULL)
SELECT t.asesor_id,t.asesor,ROUND(t.tasa,2) AS tasa,
 ROUND(t.tasa-p.valor,2) AS diferencia_puntos FROM tasas t CROSS JOIN promedio p ORDER BY t.asesor_id;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 16

#### Enunciado

Identifique pares de clientes distintos de la misma ciudad y categoría, sin repetir pares.

#### Solución SQL

```sql
SELECT c1.cliente_id AS cliente_1,c1.nombre_razon_social AS nombre_1,
 c2.cliente_id AS cliente_2,c2.nombre_razon_social AS nombre_2,c1.ciudad,c1.categoria_id
FROM clientes c1 JOIN clientes c2 ON c1.cliente_id<c2.cliente_id
 AND c1.ciudad IS NOT DISTINCT FROM c2.ciudad AND c1.categoria_id=c2.categoria_id;
```

#### Explicación

La solución usa CTE, subconsultas o ventanas únicamente cuando ayudan al cálculo solicitado.

#### Prueba

```sql
SELECT c1.cliente_id AS cliente_1,c1.nombre_razon_social AS nombre_1,
 c2.cliente_id AS cliente_2,c2.nombre_razon_social AS nombre_2,c1.ciudad,c1.categoria_id
FROM clientes c1 JOIN clientes c2 ON c1.cliente_id<c2.cliente_id
 AND c1.ciudad IS NOT DISTINCT FROM c2.ciudad AND c1.categoria_id=c2.categoria_id;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 18

#### Enunciado

Utilice un CTE para calcular el número de clientes por asesor y seleccionar los asesores que superen el promedio general, incluidos los asesores sin clientes.

#### Solución SQL

```sql
WITH conteos AS (
 SELECT a.asesor_id,a.nombres,a.apellidos,COUNT(c.cliente_id) AS clientes
 FROM asesores a LEFT JOIN clientes c ON c.asesor_id=a.asesor_id
 GROUP BY a.asesor_id,a.nombres,a.apellidos
)
SELECT * FROM conteos WHERE clientes>(SELECT AVG(clientes) FROM conteos) ORDER BY clientes DESC;
```

#### Explicación

La solución usa CTE, subconsultas o ventanas únicamente cuando ayudan al cálculo solicitado.

#### Prueba

```sql
WITH conteos AS (
 SELECT a.asesor_id,a.nombres,a.apellidos,COUNT(c.cliente_id) AS clientes
 FROM asesores a LEFT JOIN clientes c ON c.asesor_id=a.asesor_id
 GROUP BY a.asesor_id,a.nombres,a.apellidos
)
SELECT * FROM conteos WHERE clientes>(SELECT AVG(clientes) FROM conteos) ORDER BY clientes DESC;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 20

#### Enunciado

Identifique los clientes que tengan oportunidades abiertas en todas las etapas activas; si no existen etapas activas, no devuelva clientes.

#### Solución SQL

```sql
SELECT c.cliente_id,c.nombre_razon_social FROM clientes c
WHERE EXISTS(SELECT 1 FROM etapas WHERE estado='activo')
AND NOT EXISTS(
 SELECT 1 FROM etapas e WHERE e.estado='activo' AND NOT EXISTS(
  SELECT 1 FROM oportunidades o WHERE o.cliente_id=c.cliente_id
  AND o.etapa_id=e.etapa_id AND o.estado='abierta'));
```

#### Explicación

La solución usa CTE, subconsultas o ventanas únicamente cuando ayudan al cálculo solicitado.

#### Prueba

```sql
SELECT c.cliente_id,c.nombre_razon_social FROM clientes c
WHERE EXISTS(SELECT 1 FROM etapas WHERE estado='activo')
AND NOT EXISTS(
 SELECT 1 FROM etapas e WHERE e.estado='activo' AND NOT EXISTS(
  SELECT 1 FROM oportunidades o WHERE o.cliente_id=c.cliente_id
  AND o.etapa_id=e.etapa_id AND o.estado='abierta'));
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 22

#### Enunciado

Identifique las oportunidades abiertas cuya fecha esperada de cierre sea anterior a la fecha actual y que no tengan una actividad pendiente asociada.

#### Solución SQL

```sql
SELECT o.oportunidad_id,o.titulo,o.fecha_esperada_cierre FROM oportunidades o
WHERE o.estado='abierta' AND o.fecha_esperada_cierre<CURRENT_DATE
AND NOT EXISTS(SELECT 1 FROM actividades a WHERE a.oportunidad_id=o.oportunidad_id AND a.estado='pendiente');
```

#### Explicación

La solución usa CTE, subconsultas o ventanas únicamente cuando ayudan al cálculo solicitado.

#### Prueba

```sql
SELECT o.oportunidad_id,o.titulo,o.fecha_esperada_cierre FROM oportunidades o
WHERE o.estado='abierta' AND o.fecha_esperada_cierre<CURRENT_DATE
AND NOT EXISTS(SELECT 1 FROM actividades a WHERE a.oportunidad_id=o.oportunidad_id AND a.estado='pendiente');
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 24

#### Enunciado

Compare para cada asesor el valor de oportunidades ganadas en dos períodos de cierre indicados; muestre la diferencia absoluta y, cuando el primer valor sea mayor que cero, la variación porcentual.

#### Solución SQL

```sql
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
```

#### Explicación

La solución usa CTE, subconsultas o ventanas únicamente cuando ayudan al cálculo solicitado.

#### Prueba

```sql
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
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

## Sección 4. Vistas y vistas materializadas

### Ejercicio 2

#### Enunciado

Cree una vista que presente las oportunidades abiertas junto con su cliente, asesor y etapa.

#### Solución SQL

```sql
CREATE OR REPLACE VIEW vw_oportunidades_abiertas AS
SELECT o.oportunidad_id,o.titulo,c.cliente_id,c.nombre_razon_social AS cliente,
 a.asesor_id,a.nombres||' '||a.apellidos AS asesor,e.etapa_id,e.nombre AS etapa,
 o.fecha_creacion,o.fecha_esperada_cierre
FROM oportunidades o JOIN clientes c ON c.cliente_id=o.cliente_id
JOIN asesores a ON a.asesor_id=o.asesor_id JOIN etapas e ON e.etapa_id=o.etapa_id
WHERE o.estado='abierta';
```

#### Explicación

El objeto encapsula el reporte solicitado; la vista materializada requiere REFRESH para actualizarse.

#### Prueba

```sql
CREATE OR REPLACE VIEW vw_oportunidades_abiertas AS
SELECT o.oportunidad_id,o.titulo,c.cliente_id,c.nombre_razon_social AS cliente,
 a.asesor_id,a.nombres||' '||a.apellidos AS asesor,e.etapa_id,e.nombre AS etapa,
 o.fecha_creacion,o.fecha_esperada_cierre
FROM oportunidades o JOIN clientes c ON c.cliente_id=o.cliente_id
JOIN asesores a ON a.asesor_id=o.asesor_id JOIN etapas e ON e.etapa_id=o.etapa_id
WHERE o.estado='abierta';
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 4

#### Enunciado

Cree una vista que muestre por asesor la cantidad de actividades pendientes y vencidas, incluidos los asesores sin actividades.

#### Solución SQL

```sql
CREATE OR REPLACE VIEW vw_actividades_pendientes_asesor AS
SELECT a.asesor_id,a.nombres||' '||a.apellidos AS asesor,
 COUNT(ac.actividad_id) AS pendientes,
 COUNT(ac.actividad_id) FILTER(WHERE ac.fecha_vencimiento<CURRENT_TIMESTAMP) AS vencidas
FROM asesores a LEFT JOIN actividades ac ON ac.asesor_id=a.asesor_id AND ac.estado='pendiente'
GROUP BY a.asesor_id,a.nombres,a.apellidos;
```

#### Explicación

El objeto encapsula el reporte solicitado; la vista materializada requiere REFRESH para actualizarse.

#### Prueba

```sql
CREATE OR REPLACE VIEW vw_actividades_pendientes_asesor AS
SELECT a.asesor_id,a.nombres||' '||a.apellidos AS asesor,
 COUNT(ac.actividad_id) AS pendientes,
 COUNT(ac.actividad_id) FILTER(WHERE ac.fecha_vencimiento<CURRENT_TIMESTAMP) AS vencidas
FROM asesores a LEFT JOIN actividades ac ON ac.asesor_id=a.asesor_id AND ac.estado='pendiente'
GROUP BY a.asesor_id,a.nombres,a.apellidos;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 6

#### Enunciado

Cree una vista materializada con el número y el valor de oportunidades por asesor, estado y mes; use el mes de creación para abiertas y el mes de cierre para ganadas y perdidas, y exponga el criterio en una columna.

#### Solución SQL

```sql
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
```

#### Explicación

El objeto encapsula el reporte solicitado; la vista materializada requiere REFRESH para actualizarse.

#### Prueba

```sql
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
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 8

#### Enunciado

Proponga índices para consultar la vista materializada por asesor y mes; analice con `EXPLAIN` si se utilizan con los datos de prueba.

#### Solución SQL

```sql
CREATE UNIQUE INDEX uq_mv_oportunidades_grupo
 ON mv_oportunidades_asesor_estado_mes(asesor_id,estado,mes,criterio_temporal);
CREATE INDEX idx_mv_oportunidades_asesor_mes
 ON mv_oportunidades_asesor_estado_mes(asesor_id,mes);
ANALYZE mv_oportunidades_asesor_estado_mes;
EXPLAIN SELECT * FROM mv_oportunidades_asesor_estado_mes
WHERE asesor_id=1 AND mes=date_trunc('month',CURRENT_DATE)::date;
```

#### Explicación

El objeto encapsula el reporte solicitado; la vista materializada requiere REFRESH para actualizarse.

#### Prueba

```sql
CREATE UNIQUE INDEX uq_mv_oportunidades_grupo
 ON mv_oportunidades_asesor_estado_mes(asesor_id,estado,mes,criterio_temporal);
CREATE INDEX idx_mv_oportunidades_asesor_mes
 ON mv_oportunidades_asesor_estado_mes(asesor_id,mes);
ANALYZE mv_oportunidades_asesor_estado_mes;
EXPLAIN SELECT * FROM mv_oportunidades_asesor_estado_mes
WHERE asesor_id=1 AND mes=date_trunc('month',CURRENT_DATE)::date;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

## Sección 5. Procedimientos almacenados

### Ejercicio 2

#### Enunciado

Desarrolle un procedimiento para registrar un contacto asociado a un cliente existente.

#### Solución SQL

```sql
CREATE OR REPLACE PROCEDURE sp_registrar_contacto(p_cliente_id integer,p_nombres varchar,
 p_apellidos varchar,p_cargo varchar,p_correo varchar,p_telefono varchar)
LANGUAGE plpgsql AS $$ BEGIN
 IF NOT EXISTS(SELECT 1 FROM clientes WHERE cliente_id=p_cliente_id) THEN
  RAISE EXCEPTION 'El cliente % no existe',p_cliente_id;
 END IF;
 INSERT INTO contactos(cliente_id,nombres,apellidos,cargo,correo,telefono)
 VALUES(p_cliente_id,p_nombres,p_apellidos,p_cargo,p_correo,p_telefono);
END; $$;
```

#### Explicación

El procedimiento valida precondiciones y se invoca mediante CALL; las pruebas usan ROLLBACK.

#### Prueba

```sql
BEGIN;
-- Ejecute CALL con los parámetros del ejemplo de objetos_pares.sql.
ROLLBACK;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 4

#### Enunciado

Desarrolle un procedimiento para asignar un asesor activo como responsable de un cliente.

#### Solución SQL

```sql
CREATE OR REPLACE PROCEDURE sp_asignar_asesor_cliente(p_cliente_id integer,p_asesor_id integer)
LANGUAGE plpgsql AS $$ BEGIN
 IF NOT EXISTS(SELECT 1 FROM asesores WHERE asesor_id=p_asesor_id AND estado='activo') THEN
  RAISE EXCEPTION 'El asesor % no existe o está inactivo',p_asesor_id;
 END IF;
 UPDATE clientes SET asesor_id=p_asesor_id WHERE cliente_id=p_cliente_id;
 IF NOT FOUND THEN RAISE EXCEPTION 'El cliente % no existe',p_cliente_id; END IF;
END; $$;
```

#### Explicación

El procedimiento valida precondiciones y se invoca mediante CALL; las pruebas usan ROLLBACK.

#### Prueba

```sql
BEGIN;
-- Ejecute CALL con los parámetros del ejemplo de objetos_pares.sql.
ROLLBACK;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 6

#### Enunciado

Desarrolle un procedimiento para agregar un producto activo a una oportunidad abierta, validando cantidad, precio y ausencia de duplicados.

#### Solución SQL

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
  RAISE EXCEPTION 'El producto ya está registrado en la oportunidad' USING ERRCODE='23505';
 WHEN foreign_key_violation THEN
  RAISE EXCEPTION 'La oportunidad o el producto indicado no existe' USING ERRCODE='23503';
END; $$;
```

#### Explicación

El procedimiento valida y bloquea la oportunidad, exige producto activo, cantidad y precio
válidos, y evita duplicados. También satisface el ejercicio impar 15 al conservar los
códigos `23505` y `23503` sin ocultar errores inesperados; las pruebas usan `ROLLBACK`.

#### Prueba

```sql
BEGIN;
-- Ejecute CALL con los parámetros del ejemplo de objetos_pares.sql.
ROLLBACK;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 8

#### Enunciado

Desarrolle un procedimiento para transferir una oportunidad abierta a otro asesor activo, conservando el asesor actual del cliente.

#### Solución SQL

```sql
CREATE OR REPLACE PROCEDURE sp_transferir_oportunidad(p_oportunidad_id integer,p_asesor_id integer)
LANGUAGE plpgsql AS $$ DECLARE v_estado text; BEGIN
 SELECT estado INTO v_estado FROM oportunidades WHERE oportunidad_id=p_oportunidad_id FOR UPDATE;
 IF v_estado IS NULL THEN RAISE EXCEPTION 'La oportunidad % no existe',p_oportunidad_id; END IF;
 IF v_estado<>'abierta' THEN RAISE EXCEPTION 'Solo se transfieren oportunidades abiertas'; END IF;
 IF NOT EXISTS(SELECT 1 FROM asesores WHERE asesor_id=p_asesor_id AND estado='activo') THEN
  RAISE EXCEPTION 'El asesor destino no existe o está inactivo';
 END IF;
 UPDATE oportunidades SET asesor_id=p_asesor_id WHERE oportunidad_id=p_oportunidad_id;
END; $$;
```

#### Explicación

El procedimiento valida precondiciones y se invoca mediante CALL; las pruebas usan ROLLBACK.

#### Prueba

```sql
BEGIN;
-- Ejecute CALL con los parámetros del ejemplo de objetos_pares.sql.
ROLLBACK;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 10

#### Enunciado

Desarrolle un procedimiento para completar una actividad pendiente y registrar su fecha de finalización.

#### Solución SQL

```sql
CREATE OR REPLACE PROCEDURE sp_completar_actividad(p_actividad_id integer)
LANGUAGE plpgsql AS $$ DECLARE v_estado text; BEGIN
 SELECT estado INTO v_estado FROM actividades WHERE actividad_id=p_actividad_id FOR UPDATE;
 IF v_estado IS NULL THEN RAISE EXCEPTION 'La actividad % no existe',p_actividad_id; END IF;
 IF v_estado<>'pendiente' THEN RAISE EXCEPTION 'La actividad no está pendiente'; END IF;
 UPDATE actividades SET estado='completada',fecha_finalizacion=CURRENT_TIMESTAMP
 WHERE actividad_id=p_actividad_id;
END; $$;
```

#### Explicación

El procedimiento valida precondiciones y se invoca mediante CALL; las pruebas usan ROLLBACK.

#### Prueba

```sql
BEGIN;
-- Ejecute CALL con los parámetros del ejemplo de objetos_pares.sql.
ROLLBACK;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 12

#### Enunciado

Desarrolle un procedimiento para cerrar una oportunidad abierta como ganada o perdida, validando detalles, fecha y motivo cuando corresponda.

#### Solución SQL

```sql
CREATE OR REPLACE PROCEDURE sp_cerrar_oportunidad(p_oportunidad_id integer,p_estado varchar,
 p_fecha_cierre date,p_motivo text DEFAULT NULL)
LANGUAGE plpgsql AS $$ DECLARE v_estado text; BEGIN
 SELECT estado INTO v_estado FROM oportunidades WHERE oportunidad_id=p_oportunidad_id FOR UPDATE;
 IF v_estado IS NULL THEN RAISE EXCEPTION 'La oportunidad % no existe',p_oportunidad_id; END IF;
 IF v_estado<>'abierta' THEN RAISE EXCEPTION 'La oportunidad ya está cerrada'; END IF;
 IF p_estado NOT IN('ganada','perdida') THEN RAISE EXCEPTION 'Estado de cierre inválido'; END IF;
 IF p_fecha_cierre IS NULL THEN RAISE EXCEPTION 'La fecha real de cierre es obligatoria'; END IF;
 IF p_estado='perdida' AND NULLIF(btrim(p_motivo),'') IS NULL THEN
  RAISE EXCEPTION 'El motivo de pérdida es obligatorio';
 END IF;
 IF NOT EXISTS(SELECT 1 FROM detalle_oportunidad WHERE oportunidad_id=p_oportunidad_id) THEN
  RAISE EXCEPTION 'No se puede cerrar una oportunidad sin detalles';
 END IF;
 UPDATE oportunidades SET estado=p_estado,fecha_real_cierre=p_fecha_cierre,
  motivo_perdida=CASE WHEN p_estado='perdida' THEN btrim(p_motivo) ELSE NULL END
 WHERE oportunidad_id=p_oportunidad_id;
END; $$;
```

#### Explicación

El procedimiento valida precondiciones y se invoca mediante CALL; las pruebas usan ROLLBACK.

#### Prueba

```sql
BEGIN;
-- Ejecute CALL con los parámetros del ejemplo de objetos_pares.sql.
ROLLBACK;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 14

#### Enunciado

Desarrolle un procedimiento que actualice los datos de contacto de un cliente y registre la modificación en auditoría dentro de la misma operación.

#### Solución SQL

```sql
CREATE OR REPLACE PROCEDURE sp_actualizar_contacto_cliente(p_cliente_id integer,
 p_correo varchar,p_telefono varchar,p_ciudad varchar)
LANGUAGE plpgsql AS $$ BEGIN
 UPDATE clientes SET correo=p_correo,telefono=p_telefono,ciudad=p_ciudad
 WHERE cliente_id=p_cliente_id;
 IF NOT FOUND THEN RAISE EXCEPTION 'El cliente % no existe',p_cliente_id; END IF;
END; $$;
```

#### Explicación

El procedimiento valida precondiciones y se invoca mediante CALL; las pruebas usan ROLLBACK.

#### Prueba

```sql
BEGIN;
-- Ejecute CALL con los parámetros del ejemplo de objetos_pares.sql.
ROLLBACK;
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

## Sección 6. Funciones almacenadas

### Ejercicio 2

#### Enunciado

Implemente una función que reciba una oportunidad y retorne su valor total; si existe y no tiene detalles, retorne cero.

#### Solución SQL

```sql
CREATE OR REPLACE FUNCTION fn_valor_oportunidad(p_oportunidad_id integer)
RETURNS numeric(16,2) LANGUAGE sql STABLE AS $$
 SELECT CASE WHEN o.oportunidad_id IS NULL THEN NULL
             ELSE COALESCE(SUM(d.cantidad*d.precio_unitario),0)::numeric(16,2) END
 FROM (SELECT oportunidad_id FROM oportunidades WHERE oportunidad_id=p_oportunidad_id) o
 LEFT JOIN detalle_oportunidad d ON d.oportunidad_id=o.oportunidad_id
 GROUP BY o.oportunidad_id;
$$;
```

#### Explicación

La función se invoca con SELECT y distingue resultados escalares de resultados tabulares.

#### Prueba

```sql
-- Ejemplos SELECT en sql/pruebas/ejercicios_pares/objetos_pares.sql.
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 4

#### Enunciado

Implemente una función que reciba un asesor y retorne su nombre completo.

#### Solución SQL

```sql
CREATE OR REPLACE FUNCTION fn_nombre_asesor(p_asesor_id integer)
RETURNS text LANGUAGE sql STABLE AS $$
 SELECT concat_ws(' ',nombres,apellidos) FROM asesores WHERE asesor_id=p_asesor_id;
$$;
```

#### Explicación

La función se invoca con SELECT y distingue resultados escalares de resultados tabulares.

#### Prueba

```sql
-- Ejemplos SELECT en sql/pruebas/ejercicios_pares/objetos_pares.sql.
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 6

#### Enunciado

Implemente una función tabular que retorne las oportunidades abiertas de un asesor junto con cliente, etapa y valor.

#### Solución SQL

```sql
CREATE OR REPLACE FUNCTION fn_oportunidades_abiertas_asesor(p_asesor_id integer)
RETURNS TABLE(oportunidad_id integer,titulo varchar,cliente varchar,etapa varchar,valor numeric)
LANGUAGE sql STABLE AS $$
 SELECT o.oportunidad_id,o.titulo,c.nombre_razon_social,e.nombre,
        COALESCE(SUM(d.cantidad*d.precio_unitario),0)::numeric(16,2)
 FROM oportunidades o JOIN clientes c ON c.cliente_id=o.cliente_id
 JOIN etapas e ON e.etapa_id=o.etapa_id
 LEFT JOIN detalle_oportunidad d ON d.oportunidad_id=o.oportunidad_id
 WHERE o.asesor_id=p_asesor_id AND o.estado='abierta'
 GROUP BY o.oportunidad_id,o.titulo,c.nombre_razon_social,e.nombre ORDER BY o.oportunidad_id;
$$;
```

#### Explicación

La función se invoca con SELECT y distingue resultados escalares de resultados tabulares.

#### Prueba

```sql
-- Ejemplos SELECT en sql/pruebas/ejercicios_pares/objetos_pares.sql.
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 8

#### Enunciado

Implemente una función que clasifique una tasa de conversión como baja, media, alta o sin información, usando los umbrales del ejercicio avanzado 12.

#### Solución SQL

```sql
CREATE OR REPLACE FUNCTION fn_clasificar_conversion(p_tasa numeric)
RETURNS text LANGUAGE sql IMMUTABLE AS $$
 SELECT CASE WHEN p_tasa IS NULL THEN 'Sin información' WHEN p_tasa<40 THEN 'Baja'
             WHEN p_tasa<70 THEN 'Media' ELSE 'Alta' END;
$$;
```

#### Explicación

La función se invoca con SELECT y distingue resultados escalares de resultados tabulares.

#### Prueba

```sql
-- Ejemplos SELECT en sql/pruebas/ejercicios_pares/objetos_pares.sql.
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

## Sección 7. Triggers

### Ejercicio 2

#### Enunciado

Implemente un trigger que registre en auditoría los cambios de los datos principales de un cliente.

#### Solución SQL

```sql
-- Fuente única ejecutable: sql/init/03_integridad.sql
-- Catálogo de comprobación: sql/ejercicios_pares/07_triggers.sql
```

#### Explicación

La definición ejecutable está centralizada en sql/init/03_integridad.sql para impedir triggers duplicados.

#### Prueba

```sql
-- Pruebas negativas y auditoría en sql/pruebas/integridad.sql.
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 4

#### Enunciado

Implemente un trigger que impida asignar un asesor inactivo a un cliente u oportunidad.

#### Solución SQL

```sql
-- Fuente única ejecutable: sql/init/03_integridad.sql
-- Catálogo de comprobación: sql/ejercicios_pares/07_triggers.sql
```

#### Explicación

La definición ejecutable está centralizada en sql/init/03_integridad.sql para impedir triggers duplicados.

#### Prueba

```sql
-- Pruebas negativas y auditoría en sql/pruebas/integridad.sql.
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 6

#### Enunciado

Implemente un trigger que valide que una actividad asociada a una oportunidad pertenezca al mismo cliente de dicha oportunidad.

#### Solución SQL

```sql
-- Fuente única ejecutable: sql/init/03_integridad.sql
-- Catálogo de comprobación: sql/ejercicios_pares/07_triggers.sql
```

#### Explicación

La definición ejecutable está centralizada en sql/init/03_integridad.sql para impedir triggers duplicados.

#### Prueba

```sql
-- Pruebas negativas y auditoría en sql/pruebas/integridad.sql.
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 8

#### Enunciado

Implemente un trigger que valide cantidad positiva y precio no negativo en los detalles; compleméntelo con restricciones `CHECK`.

#### Solución SQL

```sql
-- Fuente única ejecutable: sql/init/03_integridad.sql
-- Catálogo de comprobación: sql/ejercicios_pares/07_triggers.sql
```

#### Explicación

La definición ejecutable está centralizada en sql/init/03_integridad.sql para impedir triggers duplicados.

#### Prueba

```sql
-- Pruebas negativas y auditoría en sql/pruebas/integridad.sql.
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 10

#### Enunciado

Implemente un trigger que impida reabrir o cambiar el estado de una oportunidad ganada o perdida.

#### Solución SQL

```sql
-- Fuente única ejecutable: sql/init/03_integridad.sql
-- Catálogo de comprobación: sql/ejercicios_pares/07_triggers.sql
```

#### Explicación

La definición ejecutable está centralizada en sql/init/03_integridad.sql para impedir triggers duplicados.

#### Prueba

```sql
-- Pruebas negativas y auditoría en sql/pruebas/integridad.sql.
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 12

#### Enunciado

Implemente un trigger de auditoría para registrar los cambios de asesor responsable de una oportunidad, con valor anterior y nuevo.

#### Solución SQL

```sql
-- Fuente única ejecutable: sql/init/03_integridad.sql
-- Catálogo de comprobación: sql/ejercicios_pares/07_triggers.sql
```

#### Explicación

La definición ejecutable está centralizada en sql/init/03_integridad.sql para impedir triggers duplicados.

#### Prueba

```sql
-- Pruebas negativas y auditoría en sql/pruebas/integridad.sql.
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.

### Ejercicio 14

#### Enunciado

Implemente un trigger que impida eliminar un cliente con oportunidades asociadas; complemente con una clave foránea adecuada.

#### Solución SQL

```sql
-- Fuente única ejecutable: sql/init/03_integridad.sql
-- Catálogo de comprobación: sql/ejercicios_pares/07_triggers.sql
```

#### Explicación

La definición ejecutable está centralizada en sql/init/03_integridad.sql para impedir triggers duplicados.

#### Prueba

```sql
-- Pruebas negativas y auditoría en sql/pruebas/integridad.sql.
```

#### Resultado obtenido

Ejecutado correctamente en PostgreSQL 16.16; terminó sin errores inesperados. Consulte `docs/resultados_pruebas.md`.


