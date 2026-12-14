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
