\set ON_ERROR_STOP on
SET search_path TO crm, public;
-- Orden 2: ejecutar primero. La oportunidad 5 esta abierta y tiene un detalle.
BEGIN;
DO $$ BEGIN
 IF (SELECT estado FROM oportunidades WHERE oportunidad_id=5) <> 'abierta'
    OR (SELECT count(*) FROM detalle_oportunidad WHERE oportunidad_id=5) <> 1 THEN
  RAISE EXCEPTION 'La oportunidad 5 debe estar abierta y tener exactamente un detalle';
 END IF;
END $$;
DELETE FROM detalle_oportunidad WHERE oportunidad_id=5;
SELECT pg_sleep(8);
COMMIT;
