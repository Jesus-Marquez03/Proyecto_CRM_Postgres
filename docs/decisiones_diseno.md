# Decisiones de diseño e integración

- Se conserva el esquema `crm` y el modelo normalizado de diez tablas. El valor comercial
  se calcula desde `detalle_oportunidad`; no se guarda duplicado en `oportunidades`.
- Los estados, cantidades, precios y cierres se protegen con `CHECK`, claves foráneas,
  restricciones únicas y triggers. Esta combinación hace visibles las reglas en un nivel
  académico sencillo.
- Las soluciones impares respetan las tablas y nombres reales. Solo se ajustaron
  incompatibilidades necesarias, como `fecha_real_cierre` y `fecha_vencimiento`.
- Los triggers impares 1, 3, 5, 7, 9, 11 y 15 reutilizan las funciones de integridad ya
  compartidas. Crear copias produciría validaciones y auditorías duplicadas.
- El trigger impar 13 es la única regla nueva: registra el cambio real de etapa con `OLD`,
  `NEW`, JSONB, `CURRENT_USER` y fecha. Un `UPDATE` que conserva la etapa no audita.
- Los ejercicios par 6 e impar 15 comparten `sp_agregar_producto_oportunidad`. Mantiene
  bloqueo de la oportunidad, estado abierto, producto activo, cantidad, precio y ausencia
  de duplicados; además conserva SQLSTATE `23505` y `23503` sin capturar otros errores.
- El ejercicio impar 7 de vistas reutiliza `mv_oportunidades_asesor_estado_mes`. La prueba
  compara el contenido antes de `REFRESH`, después del refresco y revierte todo.
- La consulta avanzada 25 y su vista tienen una sola definición. Las agregaciones se hacen
  en CTE independientes para no multiplicar contactos, oportunidades y actividades.
- El cierre y los cambios de detalles bloquean la misma fila de oportunidad con
  `FOR UPDATE`. Así, cualquiera que llegue segundo espera y vuelve a validar el estado.
- Docker instala únicamente definiciones y datos ficticios. Las demostraciones y pruebas
  que modifican datos se mantienen fuera de `docker-entrypoint-initdb.d`.
