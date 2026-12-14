\set ON_ERROR_STOP on
SET search_path TO crm, public;
-- Orden 2: ejecutar durante pg_sleep de la sesion 1. Debe esperar y ser rechazado.
BEGIN;
DO $$ DECLARE v_ok boolean:=false; BEGIN
 BEGIN
  UPDATE oportunidades SET estado='ganada',fecha_real_cierre=CURRENT_DATE
  WHERE oportunidad_id=5;
 EXCEPTION WHEN raise_exception THEN
  IF SQLERRM LIKE '%sin detalles%' THEN v_ok:=true; ELSE RAISE; END IF;
 END;
 IF NOT v_ok THEN RAISE EXCEPTION 'Se cerro una oportunidad despues de eliminar su ultimo detalle'; END IF;
END $$;
ROLLBACK;
SELECT 'concurrencia_orden_eliminacion_primero_ok' AS resultado;
