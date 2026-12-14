# Resultados de pruebas finales

Fecha: 14 de diciembre de 2026. Motor: PostgreSQL 16.16. Zona horaria:
`America/Bogota`. Se utilizó un clúster temporal aislado en el puerto `55434` porque el
comando Docker no está disponible en este equipo.

## Instalación y catálogo

- Instalación completa con `psql -X -v ON_ERROR_STOP=1`: correcta.
- Tablas base: 10.
- Vistas normales: 6; vista materializada: 1.
- Procedimientos físicos: 14 para 15 ejercicios; los ejercicios 6 y 15 comparten uno.
- Funciones académicas: 8.
- Triggers físicos: 9 para 15 ejercicios mediante reglas compartidas.
- Índices del esquema: 26, incluidos los índices de claves y los dos de la vista materializada.
- Datos iniciales: 4 categorías, 6 asesores, 8 clientes, 5 contactos, 7 productos,
  5 etapas, 15 oportunidades, 15 detalles y 10 actividades.

## Ejercicios y comportamiento

- Las 15 consultas básicas, 20 intermedias y 25 avanzadas se ejecutaron sin errores.
- Los 8 ejercicios de vistas e índices quedaron instalados; `REFRESH MATERIALIZED VIEW`
  reflejó una modificación que antes del refresco no era visible y `ROLLBACK` la revirtió.
- Los 15 procedimientos se probaron mediante `CALL`. Duplicidad y clave foránea del
  procedimiento compartido produjeron respectivamente SQLSTATE `23505` y `23503`.
- Las 8 funciones se probaron con `SELECT`; la tasa sin cierres retornó `NULL` y la función
  tabular marcó correctamente actividades vencidas.
- Los 15 ejercicios de triggers se verificaron con casos positivos y negativos. Las
  pruebas fallan si una operación inválida es aceptada.
- El cambio real de etapa creó exactamente una auditoría con etapa anterior, nueva,
  usuario y fecha; conservar el mismo valor no creó auditoría.
- La finalización de una actividad asignó una fecha no nula.
- Las pruebas de integridad confirmaron diez tablas, cierres con detalles y actividades
  asociadas al cliente correcto.
- `EXPLAIN` sobre la vista materializada eligió `Seq Scan` con 12 filas. Los índices existen;
  el plan secuencial es razonable para un conjunto de prueba tan pequeño.

## Concurrencia

Se ejecutaron realmente dos pares de sesiones sobre una base aislada:

1. Cierre primero: la sesión 1 cerró la oportunidad 14 y mantuvo el bloqueo ocho segundos;
   la sesión 2 esperó y luego rechazó eliminar su único detalle.
2. Eliminación primero: la sesión 1 eliminó el único detalle de la oportunidad 5 y mantuvo
   el bloqueo ocho segundos; la sesión 2 esperó y luego rechazó el cierre sin detalles.

Ambas parejas finalizaron con los marcadores `concurrencia_orden_cierre_primero_ok` y
`concurrencia_orden_eliminacion_primero_ok`.

## Limitación del entorno

Docker Desktop y Docker Compose no pudieron ejecutarse porque `docker` no está instalado
o no está disponible en `PATH`. La composición fue revisada y la misma secuencia de
archivos fue instalada y probada con PostgreSQL 16 local aislado.
