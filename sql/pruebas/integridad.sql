\set ON_ERROR_STOP on
SET search_path TO crm, public;

DO $$ DECLARE v_total integer; BEGIN
 SELECT COUNT(*) INTO v_total FROM information_schema.tables
 WHERE table_schema='crm' AND table_type='BASE TABLE';
 IF v_total<>10 THEN RAISE EXCEPTION 'Se esperaban 10 tablas y existen %',v_total; END IF;
 IF EXISTS(SELECT 1 FROM oportunidades o WHERE o.estado<>'abierta'
  AND NOT EXISTS(SELECT 1 FROM detalle_oportunidad d WHERE d.oportunidad_id=o.oportunidad_id)) THEN
  RAISE EXCEPTION 'Existe una oportunidad cerrada sin detalles';
 END IF;
 IF EXISTS(SELECT 1 FROM actividades a JOIN oportunidades o ON o.oportunidad_id=a.oportunidad_id
           WHERE a.cliente_id<>o.cliente_id) THEN
  RAISE EXCEPTION 'Existe una actividad asociada a otro cliente';
 END IF;
 RAISE NOTICE 'Estructura y consistencia inicial verificadas';
END $$;

BEGIN;
DO $$ DECLARE v_rechazado boolean:=false; BEGIN
 BEGIN INSERT INTO productos(codigo,nombre,tipo,precio_referencia) VALUES('NEG','Inválido','producto',-1);
 EXCEPTION WHEN check_violation THEN v_rechazado:=true; END;
 IF NOT v_rechazado THEN RAISE EXCEPTION 'Falló CHECK de precio'; END IF;
END $$;
DO $$ DECLARE v_rechazado boolean:=false; BEGIN
 BEGIN INSERT INTO clientes(tipo_cliente,tipo_identificacion,numero_identificacion,nombre_razon_social,
 categoria_id,asesor_id) VALUES('empresa','NIT','NEG-FK','Inválido',99999,1);
 EXCEPTION WHEN foreign_key_violation THEN v_rechazado:=true; END;
 IF NOT v_rechazado THEN RAISE EXCEPTION 'Falló la FK de categoría'; END IF;
END $$;
DO $$ DECLARE v_rechazado boolean:=false; BEGIN
 BEGIN INSERT INTO clientes(tipo_cliente,tipo_identificacion,numero_identificacion,nombre_razon_social,
 categoria_id,asesor_id) SELECT tipo_cliente,tipo_identificacion,numero_identificacion,'Duplicado',categoria_id,asesor_id
 FROM clientes WHERE cliente_id=1;
 EXCEPTION WHEN unique_violation THEN v_rechazado:=true; END;
 IF NOT v_rechazado THEN RAISE EXCEPTION 'Falló UNIQUE de identificación'; END IF;
END $$;
DO $$ DECLARE v_rechazado boolean:=false; BEGIN
 BEGIN UPDATE detalle_oportunidad SET cantidad=2 WHERE oportunidad_id=7;
 EXCEPTION WHEN raise_exception THEN v_rechazado:=true; END;
 IF NOT v_rechazado THEN RAISE EXCEPTION 'Se modificó un detalle cerrado'; END IF;
END $$;
DO $$ DECLARE v_rechazado boolean:=false; BEGIN
 BEGIN UPDATE oportunidades SET estado='abierta',fecha_real_cierre=NULL WHERE oportunidad_id=7;
 EXCEPTION WHEN OTHERS THEN v_rechazado:=true; END;
 IF NOT v_rechazado THEN RAISE EXCEPTION 'Se reabrió una oportunidad'; END IF;
END $$;
DO $$ DECLARE v_rechazado boolean:=false; BEGIN
 BEGIN INSERT INTO actividades(cliente_id,oportunidad_id,asesor_id,tipo,descripcion,fecha_vencimiento)
 VALUES(2,1,1,'llamada','Cliente incorrecto',CURRENT_TIMESTAMP);
 EXCEPTION WHEN raise_exception THEN v_rechazado:=true; END;
 IF NOT v_rechazado THEN RAISE EXCEPTION 'Se aceptó una actividad de otro cliente'; END IF;
END $$;
UPDATE clientes SET telefono='3000000000' WHERE cliente_id=1;
DO $$ BEGIN
 IF NOT EXISTS(SELECT 1 FROM auditoria WHERE tabla='clientes' AND registro_id=1) THEN
  RAISE EXCEPTION 'No se generó auditoría de cliente'; END IF;
END $$;
ROLLBACK;

SELECT 'integridad_ok' AS resultado;
