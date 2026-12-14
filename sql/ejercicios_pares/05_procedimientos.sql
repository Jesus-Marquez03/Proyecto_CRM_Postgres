\set ON_ERROR_STOP on
SET search_path TO crm, public;

-- Ejercicio 2
CREATE OR REPLACE PROCEDURE sp_registrar_contacto(p_cliente_id integer,p_nombres varchar,
 p_apellidos varchar,p_cargo varchar,p_correo varchar,p_telefono varchar)
LANGUAGE plpgsql AS $$ BEGIN
 IF NOT EXISTS(SELECT 1 FROM clientes WHERE cliente_id=p_cliente_id) THEN
  RAISE EXCEPTION 'El cliente % no existe',p_cliente_id;
 END IF;
 INSERT INTO contactos(cliente_id,nombres,apellidos,cargo,correo,telefono)
 VALUES(p_cliente_id,p_nombres,p_apellidos,p_cargo,p_correo,p_telefono);
END; $$;

-- Ejercicio 4
CREATE OR REPLACE PROCEDURE sp_asignar_asesor_cliente(p_cliente_id integer,p_asesor_id integer)
LANGUAGE plpgsql AS $$ BEGIN
 IF NOT EXISTS(SELECT 1 FROM asesores WHERE asesor_id=p_asesor_id AND estado='activo') THEN
  RAISE EXCEPTION 'El asesor % no existe o está inactivo',p_asesor_id;
 END IF;
 UPDATE clientes SET asesor_id=p_asesor_id WHERE cliente_id=p_cliente_id;
 IF NOT FOUND THEN RAISE EXCEPTION 'El cliente % no existe',p_cliente_id; END IF;
END; $$;

-- Ejercicio 6
CREATE OR REPLACE PROCEDURE sp_agregar_producto_oportunidad(p_oportunidad_id integer,
 p_producto_id integer,p_cantidad integer,p_precio numeric)
LANGUAGE plpgsql AS $$ DECLARE v_estado text; BEGIN
 SELECT estado INTO v_estado FROM oportunidades WHERE oportunidad_id=p_oportunidad_id FOR UPDATE;
 IF v_estado IS NULL THEN
  RAISE EXCEPTION 'La oportunidad % no existe',p_oportunidad_id USING ERRCODE='23503';
 END IF;
 IF v_estado<>'abierta' THEN RAISE EXCEPTION 'La oportunidad no está abierta'; END IF;
 IF p_cantidad<=0 OR p_precio<0 THEN RAISE EXCEPTION 'Cantidad o precio inválido'; END IF;
 IF NOT EXISTS(SELECT 1 FROM productos WHERE producto_id=p_producto_id) THEN
  RAISE EXCEPTION 'El producto % no existe',p_producto_id USING ERRCODE='23503';
 END IF;
 IF NOT EXISTS(SELECT 1 FROM productos WHERE producto_id=p_producto_id AND estado='activo') THEN
  RAISE EXCEPTION 'El producto % está inactivo',p_producto_id;
 END IF;
 IF EXISTS(SELECT 1 FROM detalle_oportunidad WHERE oportunidad_id=p_oportunidad_id AND producto_id=p_producto_id) THEN
  RAISE EXCEPTION 'El producto ya está registrado en la oportunidad' USING ERRCODE='23505';
 END IF;
 INSERT INTO detalle_oportunidad(oportunidad_id,producto_id,cantidad,precio_unitario)
 VALUES(p_oportunidad_id,p_producto_id,p_cantidad,p_precio);
EXCEPTION
 WHEN unique_violation THEN
  RAISE EXCEPTION 'El producto ya está registrado en la oportunidad'
   USING ERRCODE='23505';
 WHEN foreign_key_violation THEN
  RAISE EXCEPTION 'La oportunidad o el producto indicado no existe'
   USING ERRCODE='23503';
END; $$;

-- Ejercicio 8
CREATE OR REPLACE PROCEDURE sp_transferir_oportunidad(p_oportunidad_id integer,p_asesor_id integer)
LANGUAGE plpgsql AS $$ DECLARE v_estado text; BEGIN
 SELECT estado INTO v_estado FROM oportunidades WHERE oportunidad_id=p_oportunidad_id FOR UPDATE;
 IF v_estado IS NULL THEN RAISE EXCEPTION 'La oportunidad % no existe',p_oportunidad_id; END IF;
 IF v_estado<>'abierta' THEN RAISE EXCEPTION 'Solo se transfieren oportunidades abiertas'; END IF;
 IF NOT EXISTS(SELECT 1 FROM asesores WHERE asesor_id=p_asesor_id AND estado='activo') THEN
  RAISE EXCEPTION 'El asesor destino no existe o está inactivo';
 END IF;
 UPDATE oportunidades SET asesor_id=p_asesor_id WHERE oportunidad_id=p_oportunidad_id;
END; $$;

-- Ejercicio 10
CREATE OR REPLACE PROCEDURE sp_completar_actividad(p_actividad_id integer)
LANGUAGE plpgsql AS $$ DECLARE v_estado text; BEGIN
 SELECT estado INTO v_estado FROM actividades WHERE actividad_id=p_actividad_id FOR UPDATE;
 IF v_estado IS NULL THEN RAISE EXCEPTION 'La actividad % no existe',p_actividad_id; END IF;
 IF v_estado<>'pendiente' THEN RAISE EXCEPTION 'La actividad no está pendiente'; END IF;
 UPDATE actividades SET estado='completada',fecha_finalizacion=CURRENT_TIMESTAMP
 WHERE actividad_id=p_actividad_id;
END; $$;

-- Ejercicio 12
CREATE OR REPLACE PROCEDURE sp_cerrar_oportunidad(p_oportunidad_id integer,p_estado varchar,
 p_fecha_cierre date,p_motivo text DEFAULT NULL)
LANGUAGE plpgsql AS $$ DECLARE v_estado text; BEGIN
 SELECT estado INTO v_estado FROM oportunidades WHERE oportunidad_id=p_oportunidad_id FOR UPDATE;
 IF v_estado IS NULL THEN RAISE EXCEPTION 'La oportunidad % no existe',p_oportunidad_id; END IF;
 IF v_estado<>'abierta' THEN RAISE EXCEPTION 'La oportunidad ya está cerrada'; END IF;
 IF p_estado NOT IN('ganada','perdida') THEN RAISE EXCEPTION 'Estado de cierre inválido'; END IF;
 IF p_fecha_cierre IS NULL THEN RAISE EXCEPTION 'La fecha real de cierre es obligatoria'; END IF;
 IF p_estado='perdida' AND NULLIF(btrim(p_motivo),'') IS NULL THEN
  RAISE EXCEPTION 'El motivo de pérdida es obligatorio';
 END IF;
 IF NOT EXISTS(SELECT 1 FROM detalle_oportunidad WHERE oportunidad_id=p_oportunidad_id) THEN
  RAISE EXCEPTION 'No se puede cerrar una oportunidad sin detalles';
 END IF;
 UPDATE oportunidades SET estado=p_estado,fecha_real_cierre=p_fecha_cierre,
  motivo_perdida=CASE WHEN p_estado='perdida' THEN btrim(p_motivo) ELSE NULL END
 WHERE oportunidad_id=p_oportunidad_id;
END; $$;

-- Ejercicio 14: el trigger de clientes crea exactamente un registro de auditoría.
CREATE OR REPLACE PROCEDURE sp_actualizar_contacto_cliente(p_cliente_id integer,
 p_correo varchar,p_telefono varchar,p_ciudad varchar)
LANGUAGE plpgsql AS $$ BEGIN
 UPDATE clientes SET correo=p_correo,telefono=p_telefono,ciudad=p_ciudad
 WHERE cliente_id=p_cliente_id;
 IF NOT FOUND THEN RAISE EXCEPTION 'El cliente % no existe',p_cliente_id; END IF;
END; $$;
