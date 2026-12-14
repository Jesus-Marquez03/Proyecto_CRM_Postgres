\set ON_ERROR_STOP on
SET search_path TO crm, public;
-- Orden 1: ejecutar durante pg_sleep de la sesion 1. Debe esperar y ser rechazado.
BEGIN;
DO $$ DECLARE v_ok boolean:=false; BEGIN
 BEGIN
  DELETE FROM detalle_oportunidad WHERE oportunidad_id=14;
 EXCEPTION WHEN raise_exception THEN
  IF SQLERRM LIKE '%cerrada%' THEN v_ok:=true; ELSE RAISE; END IF;
 END;
 IF NOT v_ok THEN RAISE EXCEPTION 'Se elimino el ultimo detalle mientras se cerraba'; END IF;
END $$;
ROLLBACK;
SELECT 'concurrencia_orden_cierre_primero_ok' AS resultado;
