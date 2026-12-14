# CRM de gestión de clientes con PostgreSQL

Proyecto académico de base de datos relacional para administrar clientes, contactos,
asesores, oportunidades, productos y actividades comerciales. El objetivo es aplicar
modelado, integridad, consultas, vistas, rutinas almacenadas, triggers, auditoría e
integridad ante concurrencia en PostgreSQL.

El proyecto contiene los 106 ejercicios del examen: 51 pares desarrollados por Jesus y
55 impares desarrollados por Felipe e integrados al modelo definitivo. No se almacenan
contraseñas reales ni material de referencia local en el repositorio.

## Tecnologías

- PostgreSQL 16, SQL y PL/pgSQL.
- Docker Compose.
- Mermaid para el modelo relacional.
- Git y PowerShell.

## Instalación con Docker Compose

Requisitos: Docker Desktop con Compose, Git y un puerto disponible (por defecto `5432`).

```powershell
Copy-Item .env.example .env
# Edite .env y reemplace POSTGRES_PASSWORD por una clave local.
docker compose config
docker compose up -d
docker compose ps
docker compose logs postgres
```

En Docker Desktop para Windows, cada script se monta individualmente como solo lectura.
Esto evita superponer archivos sobre un directorio completo montado con `:ro`. El orden
de `01_esquema.sql` a `10_vistas_impares.sql` determina sus dependencias.

En un volumen nuevo, Compose instala automáticamente el esquema, las diez tablas,
restricciones, triggers, datos ficticios, funciones, procedimientos, vistas e índices en
el orden de sus dependencias. No ejecuta consultas demostrativas ni pruebas que cambien
datos.

La imagen oficial solo procesa `docker-entrypoint-initdb.d` la primera vez que inicializa
un volumen vacío. Para aplicar un objeto actualizado sin destruir datos, ejecute el script
concreto; por ejemplo:

```powershell
Get-Content .\sql\ejercicios_impares\06_funciones.sql -Raw |
  docker compose exec -T postgres psql -X -v ON_ERROR_STOP=1 -U crm_admin -d crm
```

Detenga sin borrar datos con `docker compose stop`. No use `docker compose down -v` salvo
que quiera eliminar deliberadamente el volumen.

Para comprobar una instalación nueva sin reutilizar ni eliminar el volumen habitual,
asigne temporalmente otro contenedor, volumen y puerto. Use nombres nuevos si ya existen:

```powershell
$env:POSTGRES_CONTAINER_NAME = 'crm_postgres_validacion_20261214'
$env:POSTGRES_VOLUME_NAME = 'crm_postgres_datos_validacion_20261214'
$env:POSTGRES_PORT = '55435'

docker compose -p crm_validacion config
docker compose -p crm_validacion up -d
docker compose -p crm_validacion ps
docker compose -p crm_validacion logs postgres
docker compose -p crm_validacion exec -T postgres sh -lc `
  'psql -v ON_ERROR_STOP=1 -U "$POSTGRES_USER" -d "$POSTGRES_DB" -c "SET search_path TO crm, public; SELECT count(*) AS tablas FROM information_schema.tables WHERE table_schema = ''crm'' AND table_type = ''BASE TABLE'';"'

# Elimina el contenedor y la red de validación, pero conserva su volumen.
docker compose -p crm_validacion down
Remove-Item Env:POSTGRES_CONTAINER_NAME, Env:POSTGRES_VOLUME_NAME, Env:POSTGRES_PORT
```

## Conexión y comprobación

```powershell
docker compose exec postgres psql -U crm_admin -d crm
```

Dentro de `psql`:

```sql
SET search_path TO crm, public;
\dt
SELECT count(*) FROM clientes;
SELECT count(*) FROM oportunidades;
```

La orden `\dt` debe mostrar diez tablas. Los datos iniciales contienen, entre otros, ocho
clientes, quince oportunidades y quince detalles.

## Ejecución de ejercicios

Ejemplo de consultas:

```powershell
Get-Content .\sql\ejercicios_impares\01_consultas_basicas.sql -Raw |
  docker compose exec -T postgres psql -X -v ON_ERROR_STOP=1 -U crm_admin -d crm
```

Los procedimientos se ejecutan con `CALL` y las funciones con `SELECT`:

```sql
SET search_path TO crm, public;
CALL sp_resumen_oportunidades_abiertas_impar(1);
SELECT fn_tasa_conversion_asesor_impar(1, CURRENT_DATE - 365, CURRENT_DATE);
```

Para comprobar triggers sin dejar cambios permanentes, use una transacción:

```sql
BEGIN;
UPDATE actividades SET estado='completada' WHERE actividad_id=1;
SELECT fecha_finalizacion FROM actividades WHERE actividad_id=1;
ROLLBACK;
```

## Pruebas

```powershell
$pruebas = @(
  '.\sql\pruebas\integridad.sql',
  '.\sql\pruebas\ejercicios_pares\objetos_pares.sql',
  '.\sql\pruebas\ejercicios_impares\01_consultas.sql',
  '.\sql\pruebas\ejercicios_impares\04_vistas.sql',
  '.\sql\pruebas\ejercicios_impares\05_procedimientos.sql',
  '.\sql\pruebas\ejercicios_impares\06_funciones.sql',
  '.\sql\pruebas\ejercicios_impares\07_triggers.sql'
)
foreach ($prueba in $pruebas) {
  Get-Content $prueba -Raw |
    docker compose exec -T postgres psql -X -v ON_ERROR_STOP=1 -U crm_admin -d crm
}
```

La concurrencia se demuestra en dos órdenes. Ejecute cada pareja en dos terminales,
iniciando la sesión 2 durante el `pg_sleep` de la sesión 1:

- `concurrencia_sesion_1.sql` y `concurrencia_sesion_2.sql`.
- `concurrencia_orden_inverso_sesion_1.sql` y
  `concurrencia_orden_inverso_sesion_2.sql`.

Estas pruebas hacen `COMMIT` en una base de demostración; ejecútelas en una instalación
aislada o reinstale los datos ficticios después.

## Estructura

- `sql/init/`: esquema, tablas, integridad y datos de prueba.
- `sql/ejercicios_pares/`: 51 ejercicios pares.
- `sql/ejercicios_impares/`: 55 ejercicios impares.
- `sql/pruebas/`: integridad, objetos y concurrencia.
- `docs/consultas_pares.md` y `docs/consultas_impares.md`: documentación académica.
- `docs/modelo_relacional.mmd`, `.svg` y `.png`: modelo de las diez tablas.
- `docs/matriz_cumplimiento.md`: trazabilidad de los 106 ejercicios.
- `docs/resultados_pruebas.md`: resultados reproducibles de validación.

## Estado final

La instalación completa fue validada con PostgreSQL 16 y `ON_ERROR_STOP`. El modelo
mantiene diez tablas, seis vistas normales, una vista materializada, catorce procedimientos
físicos para quince ejercicios (uno es compartido), ocho funciones académicas y nueve
triggers físicos que cubren los quince ejercicios de triggers mediante reglas compartidas.
