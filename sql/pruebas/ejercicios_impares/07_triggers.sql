\set ON_ERROR_STOP on
SET search_path TO crm, public;

BEGIN;

-- Ejercicio 1.
DO $$ DECLARE v_antes timestamptz; v_despues timestamptz; BEGIN
    SELECT updated_at INTO v_antes FROM clientes WHERE cliente_id=1;
    UPDATE clientes SET telefono=telefono WHERE cliente_id=1;
    SELECT updated_at INTO v_despues FROM clientes WHERE cliente_id=1;
    IF v_despues <= v_antes THEN RAISE EXCEPTION 'updated_at no fue actualizado'; END IF;
END $$;

-- Ejercicio 3: INSERT y UPDATE con cliente inactivo.
DO $$ DECLARE v_insert boolean:=false; v_update boolean:=false; BEGIN
    IF (SELECT estado FROM clientes WHERE cliente_id=6) <> 'inactivo' THEN
        RAISE EXCEPTION 'Falta el cliente inactivo de prueba';
    END IF;
    BEGIN
        INSERT INTO oportunidades(titulo,cliente_id,asesor_id,etapa_id,fecha_esperada_cierre)
        VALUES('Invalida cliente',6,3,1,CURRENT_DATE+1);
    EXCEPTION WHEN raise_exception THEN
        IF SQLERRM LIKE '%inactivo%' THEN v_insert:=true; ELSE RAISE; END IF;
    END;
    BEGIN
        UPDATE oportunidades SET cliente_id=6 WHERE oportunidad_id=6;
    EXCEPTION WHEN raise_exception THEN
        IF SQLERRM LIKE '%inactivo%' THEN v_update:=true; ELSE RAISE; END IF;
    END;
    IF NOT v_insert OR NOT v_update THEN RAISE EXCEPTION 'Cliente inactivo fue aceptado'; END IF;
END $$;

-- Ejercicio 5: INSERT y UPDATE con etapa inactiva.
DO $$ DECLARE v_insert boolean:=false; v_update boolean:=false; BEGIN
    IF (SELECT estado FROM etapas WHERE etapa_id=5) <> 'inactivo' THEN
        RAISE EXCEPTION 'Falta la etapa inactiva de prueba';
    END IF;
    BEGIN
        INSERT INTO oportunidades(titulo,cliente_id,asesor_id,etapa_id,fecha_esperada_cierre)
        VALUES('Invalida etapa',1,1,5,CURRENT_DATE+1);
    EXCEPTION WHEN raise_exception THEN
        IF SQLERRM LIKE '%inactiva%' THEN v_insert:=true; ELSE RAISE; END IF;
    END;
    BEGIN
        UPDATE oportunidades SET etapa_id=5 WHERE oportunidad_id=1;
    EXCEPTION WHEN raise_exception THEN
        IF SQLERRM LIKE '%inactiva%' THEN v_update:=true; ELSE RAISE; END IF;
    END;
    IF NOT v_insert OR NOT v_update THEN RAISE EXCEPTION 'Etapa inactiva fue aceptada'; END IF;
END $$;

-- Ejercicio 7: INSERT, UPDATE y DELETE sobre una oportunidad cerrada.
DO $$ DECLARE v_i boolean:=false; v_u boolean:=false; v_d boolean:=false; BEGIN
    IF (SELECT estado FROM oportunidades WHERE oportunidad_id=7) = 'abierta' THEN
        RAISE EXCEPTION 'La oportunidad 7 debe estar cerrada';
    END IF;
    BEGIN INSERT INTO detalle_oportunidad(oportunidad_id,producto_id,cantidad,precio_unitario)
        VALUES(7,2,1,1000);
    EXCEPTION WHEN raise_exception THEN
        IF SQLERRM LIKE '%cerrada%' THEN v_i:=true; ELSE RAISE; END IF;
    END;
    BEGIN UPDATE detalle_oportunidad SET cantidad=cantidad+1 WHERE oportunidad_id=7;
    EXCEPTION WHEN raise_exception THEN
        IF SQLERRM LIKE '%cerrada%' THEN v_u:=true; ELSE RAISE; END IF;
    END;
    BEGIN DELETE FROM detalle_oportunidad WHERE oportunidad_id=7;
    EXCEPTION WHEN raise_exception THEN
        IF SQLERRM LIKE '%cerrada%' THEN v_d:=true; ELSE RAISE; END IF;
    END;
    IF NOT v_i OR NOT v_u OR NOT v_d THEN RAISE EXCEPTION 'Se modifico un detalle cerrado'; END IF;
END $$;

-- Ejercicio 9: sin detalles, sin fecha y perdida sin motivo.
DO $$ DECLARE v_det boolean:=false; v_fecha boolean:=false; v_motivo boolean:=false; BEGIN
    IF EXISTS(SELECT 1 FROM detalle_oportunidad WHERE oportunidad_id=6) THEN
        RAISE EXCEPTION 'La oportunidad 6 debe estar sin detalles';
    END IF;
    BEGIN UPDATE oportunidades SET estado='ganada',fecha_real_cierre=CURRENT_DATE WHERE oportunidad_id=6;
    EXCEPTION WHEN raise_exception THEN
        IF SQLERRM LIKE '%sin detalles%' THEN v_det:=true; ELSE RAISE; END IF;
    END;
    BEGIN UPDATE oportunidades SET estado='ganada',fecha_real_cierre=NULL WHERE oportunidad_id=1;
    EXCEPTION WHEN check_violation THEN v_fecha:=true; END;
    BEGIN UPDATE oportunidades SET estado='perdida',fecha_real_cierre=CURRENT_DATE,motivo_perdida=NULL WHERE oportunidad_id=1;
    EXCEPTION WHEN check_violation THEN v_motivo:=true; END;
    IF NOT v_det OR NOT v_fecha OR NOT v_motivo THEN RAISE EXCEPTION 'Se acepto un cierre invalido'; END IF;
END $$;

-- Ejercicio 11.
UPDATE actividades SET estado='completada',fecha_finalizacion=NULL WHERE actividad_id=1;
DO $$ BEGIN
    IF (SELECT fecha_finalizacion FROM actividades WHERE actividad_id=1) IS NULL THEN
        RAISE EXCEPTION 'No se asigno fecha de finalizacion';
    END IF;
END $$;

-- Ejercicio 13: no audita el mismo valor; audita exactamente una vez el cambio real.
DO $$ DECLARE v_antes bigint; v_despues bigint; BEGIN
    SELECT count(*) INTO v_antes FROM auditoria
    WHERE tabla='oportunidades' AND registro_id=1 AND operacion='UPDATE'
      AND valores_anteriores ? 'etapa_id';
    UPDATE oportunidades SET etapa_id=etapa_id WHERE oportunidad_id=1;
    IF (SELECT count(*) FROM auditoria WHERE tabla='oportunidades' AND registro_id=1
        AND operacion='UPDATE' AND valores_anteriores ? 'etapa_id') <> v_antes THEN
        RAISE EXCEPTION 'Se audito una etapa sin cambio real';
    END IF;
    UPDATE oportunidades SET etapa_id=3 WHERE oportunidad_id=1;
    SELECT count(*) INTO v_despues FROM auditoria
    WHERE tabla='oportunidades' AND registro_id=1 AND operacion='UPDATE'
      AND valores_anteriores ? 'etapa_id';
    IF v_despues <> v_antes+1 THEN RAISE EXCEPTION 'Auditoria de etapa duplicada o ausente'; END IF;
    IF NOT EXISTS(SELECT 1 FROM auditoria WHERE tabla='oportunidades' AND registro_id=1
       AND valores_anteriores->>'etapa_id'='4' AND valores_nuevos->>'etapa_id'='3'
       AND usuario_bd=CURRENT_USER AND fecha IS NOT NULL) THEN
       RAISE EXCEPTION 'Auditoria de etapa incompleta';
    END IF;
END $$;

-- Ejercicio 15: una oportunidad cerrada no puede modificarse.
DO $$ DECLARE v_ok boolean:=false; BEGIN
    BEGIN UPDATE oportunidades SET titulo=titulo||'x' WHERE oportunidad_id=7;
    EXCEPTION WHEN raise_exception THEN
        IF SQLERRM LIKE '%cerrada%' THEN v_ok:=true; ELSE RAISE; END IF;
    END;
    IF NOT v_ok THEN RAISE EXCEPTION 'Se modifico una oportunidad cerrada'; END IF;
END $$;

ROLLBACK;
SELECT 'triggers_impares_ok' AS resultado;
