\set ON_ERROR_STOP on
SET search_path TO crm, public;

-- Ejercicio 1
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

-- Ejercicio 3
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

-- Ejercicio 5: NULL cuando no existen oportunidades cerradas en el periodo.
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

-- Ejercicio 7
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
