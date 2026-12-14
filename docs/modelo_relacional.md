# Modelo relacional

El modelo físico contiene las diez tablas exigidas y está en tercera forma normal. Las
relaciones muchos a muchos entre oportunidades y productos se resuelven mediante
`detalle_oportunidad`. El valor de una oportunidad no se almacena: se calcula sumando
`cantidad * precio_unitario`, evitando datos derivados desactualizados.

Las claves de todas las tablas usan `GENERATED ALWAYS AS IDENTITY`. Los importes usan
`NUMERIC`, y las fechas con hora usan `TIMESTAMPTZ` bajo `America/Bogota`. La relación
de una actividad con una oportunidad es opcional; las demás claves foráneas mostradas
como obligatorias son `NOT NULL`.

El código editable se encuentra en [modelo_relacional.mmd](modelo_relacional.mmd). Puede
visualizarse con la extensión Mermaid de VS Code o pegándolo en Mermaid Live Editor.
También se incluyen las exportaciones [SVG](modelo_relacional.svg) y
[PNG](modelo_relacional.png), generadas a partir del mismo diagrama Mermaid.
