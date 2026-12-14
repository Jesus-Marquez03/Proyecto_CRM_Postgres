\set ON_ERROR_STOP on
SET search_path TO crm, public;
-- Orden 1: ejecutar primero. La oportunidad 14 esta abierta y tiene un detalle.
BEGIN;
DO $$ BEGIN
 IF (SELECT estado FROM oportunidades WHERE oportunidad_id=14) <> 'abierta'
    OR (SELECT count(*) FROM detalle_oportunidad WHERE oportunidad_id=14) <> 1 THEN
  RAISE EXCEPTION 'La oportunidad 14 debe estar abierta y tener exactamente un detalle';
 END IF;
END $$;
UPDATE oportunidades SET estado='ganada',fecha_real_cierre=CURRENT_DATE
WHERE oportunidad_id=14;
SELECT pg_sleep(8);
COMMIT;
