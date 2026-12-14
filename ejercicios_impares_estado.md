# Estado final de los ejercicios impares

Los 55 ejercicios impares entregados por Felipe fueron integrados, documentados y
probados el 14 de diciembre de 2026.

| Sección | Cantidad | Estado | Implementación principal |
|---|---:|---|---|
| Consultas básicas | 8 | Completa | `sql/ejercicios_impares/01_consultas_basicas.sql` |
| Consultas intermedias | 10 | Completa | `sql/ejercicios_impares/02_consultas_intermedias.sql` |
| Consultas avanzadas | 13 | Completa | `sql/ejercicios_impares/03_consultas_avanzadas.sql` |
| Vistas y vistas materializadas | 4 | Completa | `sql/ejercicios_impares/04_vistas.sql` |
| Procedimientos | 8 | Completa | `sql/ejercicios_impares/05_procedimientos.sql` y procedimiento compartido |
| Funciones | 4 | Completa | `sql/ejercicios_impares/06_funciones.sql` |
| Triggers | 8 | Completa | `sql/init/03_integridad.sql` |
| **Total** | **55** | **Completa** | `docs/consultas_impares.md` |

No quedan ejercicios impares pendientes. Los triggers 1, 3, 5, 7, 9, 11 y 15 no se
duplicaron porque su comportamiento ya pertenecía a la integridad compartida. Se agregó
el trigger 13 de auditoría de etapa. El procedimiento impar 15 y el par 6 comparten una
sola rutina, y el ejercicio impar 7 de vistas reutiliza la vista materializada par.

Las correcciones de compatibilidad y la evidencia de prueba están detalladas en
`docs/consultas_impares.md` y `docs/resultados_pruebas.md`.
