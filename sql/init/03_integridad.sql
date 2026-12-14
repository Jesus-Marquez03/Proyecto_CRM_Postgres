\set ON_ERROR_STOP on
SET search_path TO crm, public;

-- Validación compartida: asesor activo en clientes y oportunidades (trigger par 4).
CREATE OR REPLACE FUNCTION fn_validar_asesor_activo() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM asesores WHERE asesor_id = NEW.asesor_id AND estado = 'activo') THEN
        RAISE EXCEPTION 'El asesor % no existe o está inactivo', NEW.asesor_id;
    END IF;
    RETURN NEW;
END; $$;

CREATE TRIGGER trg_clientes_asesor_activo BEFORE INSERT OR UPDATE OF asesor_id ON clientes
FOR EACH ROW EXECUTE FUNCTION fn_validar_asesor_activo();
CREATE TRIGGER trg_oportunidades_asesor_activo BEFORE INSERT OR UPDATE OF asesor_id ON oportunidades
FOR EACH ROW EXECUTE FUNCTION fn_validar_asesor_activo();

-- Integridad compartida con ejercicios impares 3, 5, 9 y 15.
CREATE OR REPLACE FUNCTION fn_validar_oportunidad() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE v_estado_cliente text; v_estado_etapa text;
BEGIN
    IF TG_OP = 'INSERT' AND NEW.estado <> 'abierta' THEN
        RAISE EXCEPTION 'Toda oportunidad debe crearse abierta';
    END IF;
    IF TG_OP = 'UPDATE' AND OLD.estado IN ('ganada', 'perdida') THEN
        IF NEW IS DISTINCT FROM OLD THEN
            RAISE EXCEPTION 'Una oportunidad cerrada no puede modificarse ni reabrirse';
        END IF;
    END IF;
    SELECT estado INTO v_estado_cliente FROM clientes WHERE cliente_id = NEW.cliente_id;
    IF v_estado_cliente IS DISTINCT FROM 'activo' THEN
        RAISE EXCEPTION 'El cliente % no existe o está inactivo', NEW.cliente_id;
    END IF;
    SELECT estado INTO v_estado_etapa FROM etapas WHERE etapa_id = NEW.etapa_id;
    IF v_estado_etapa IS DISTINCT FROM 'activo' THEN
        RAISE EXCEPTION 'La etapa % no existe o está inactiva', NEW.etapa_id;
    END IF;
    IF TG_OP = 'UPDATE' AND NEW.cliente_id IS DISTINCT FROM OLD.cliente_id AND EXISTS (
        SELECT 1 FROM actividades a
        WHERE a.oportunidad_id = OLD.oportunidad_id AND a.cliente_id <> NEW.cliente_id
    ) THEN
        RAISE EXCEPTION 'El nuevo cliente no coincide con actividades existentes de la oportunidad';
    END IF;
    IF TG_OP = 'UPDATE' AND OLD.estado = 'abierta' AND NEW.estado IN ('ganada', 'perdida') THEN
        -- UPDATE ya mantiene bloqueada esta misma fila; el trigger de detalles usa el mismo bloqueo.
        IF NOT EXISTS (SELECT 1 FROM detalle_oportunidad WHERE oportunidad_id = OLD.oportunidad_id) THEN
            RAISE EXCEPTION 'No se puede cerrar una oportunidad sin detalles';
        END IF;
    END IF;
    RETURN NEW;
END; $$;

CREATE TRIGGER trg_oportunidades_validar BEFORE INSERT OR UPDATE ON oportunidades
FOR EACH ROW EXECUTE FUNCTION fn_validar_oportunidad();

CREATE OR REPLACE FUNCTION fn_proteger_detalle_oportunidad() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE v_oportunidad_id integer; v_estado text; v_producto_activo boolean;
BEGIN
    v_oportunidad_id := CASE WHEN TG_OP = 'DELETE' THEN OLD.oportunidad_id ELSE NEW.oportunidad_id END;
    -- Protocolo de concurrencia: todo cambio bloquea la fila padre; un traslado
    -- bloquea ambas oportunidades en orden de ID para prevenir interbloqueos.
    IF TG_OP = 'UPDATE' AND NEW.oportunidad_id <> OLD.oportunidad_id THEN
        PERFORM 1 FROM oportunidades
        WHERE oportunidad_id IN (OLD.oportunidad_id, NEW.oportunidad_id)
        ORDER BY oportunidad_id FOR UPDATE;
    ELSE
        PERFORM 1 FROM oportunidades WHERE oportunidad_id = v_oportunidad_id FOR UPDATE;
    END IF;
    SELECT estado INTO v_estado FROM oportunidades WHERE oportunidad_id = v_oportunidad_id;
    IF v_estado IS NULL THEN RAISE EXCEPTION 'La oportunidad % no existe', v_oportunidad_id; END IF;
    IF v_estado <> 'abierta' THEN RAISE EXCEPTION 'No se modifican detalles de una oportunidad cerrada'; END IF;
    IF TG_OP = 'UPDATE' AND NEW.oportunidad_id <> OLD.oportunidad_id THEN
        IF (SELECT estado FROM oportunidades WHERE oportunidad_id = OLD.oportunidad_id) <> 'abierta' THEN
            RAISE EXCEPTION 'No se puede retirar un detalle de una oportunidad cerrada';
        END IF;
    END IF;
    IF TG_OP <> 'DELETE' THEN
        SELECT estado = 'activo' INTO v_producto_activo FROM productos WHERE producto_id = NEW.producto_id;
        IF v_producto_activo IS DISTINCT FROM true THEN
            RAISE EXCEPTION 'El producto % no existe o está inactivo', NEW.producto_id;
        END IF;
        IF NEW.cantidad <= 0 OR NEW.precio_unitario < 0 THEN
            RAISE EXCEPTION 'Cantidad debe ser positiva y precio no negativo';
        END IF;
    END IF;
    RETURN CASE WHEN TG_OP = 'DELETE' THEN OLD ELSE NEW END;
END; $$;
CREATE TRIGGER trg_detalles_proteger BEFORE INSERT OR UPDATE OR DELETE ON detalle_oportunidad
FOR EACH ROW EXECUTE FUNCTION fn_proteger_detalle_oportunidad();

-- Trigger par 6 y coordinación con cambios de cliente en oportunidades.
CREATE OR REPLACE FUNCTION fn_validar_actividad() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE v_cliente integer;
BEGIN
    IF NEW.oportunidad_id IS NOT NULL THEN
        SELECT cliente_id INTO v_cliente FROM oportunidades
        WHERE oportunidad_id = NEW.oportunidad_id FOR UPDATE;
        IF v_cliente IS NULL THEN RAISE EXCEPTION 'La oportunidad indicada no existe'; END IF;
        IF v_cliente <> NEW.cliente_id THEN
            RAISE EXCEPTION 'La actividad y su oportunidad deben pertenecer al mismo cliente';
        END IF;
    END IF;
    IF TG_OP = 'UPDATE' AND OLD.estado <> 'completada' AND NEW.estado = 'completada' THEN
        NEW.fecha_finalizacion := COALESCE(NEW.fecha_finalizacion, CURRENT_TIMESTAMP);
    ELSIF NEW.estado <> 'completada' THEN
        NEW.fecha_finalizacion := NULL;
    END IF;
    RETURN NEW;
END; $$;
CREATE TRIGGER trg_actividades_validar BEFORE INSERT OR UPDATE ON actividades
FOR EACH ROW EXECUTE FUNCTION fn_validar_actividad();

-- Auditoría par 2; también mantiene updated_at sin presentar el ejercicio impar 1 como entregable.
CREATE OR REPLACE FUNCTION fn_auditar_cliente() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
    NEW.updated_at := CURRENT_TIMESTAMP;
    IF ROW(OLD.tipo_cliente, OLD.tipo_identificacion, OLD.numero_identificacion,
           OLD.nombre_razon_social, OLD.correo, OLD.telefono, OLD.ciudad,
           OLD.estado, OLD.categoria_id, OLD.asesor_id)
       IS DISTINCT FROM
       ROW(NEW.tipo_cliente, NEW.tipo_identificacion, NEW.numero_identificacion,
           NEW.nombre_razon_social, NEW.correo, NEW.telefono, NEW.ciudad,
           NEW.estado, NEW.categoria_id, NEW.asesor_id) THEN
        INSERT INTO auditoria (tabla, operacion, registro_id, valores_anteriores, valores_nuevos)
        VALUES ('clientes', 'UPDATE', OLD.cliente_id, to_jsonb(OLD) - 'updated_at', to_jsonb(NEW) - 'updated_at');
    END IF;
    RETURN NEW;
END; $$;
CREATE TRIGGER trg_clientes_auditoria BEFORE UPDATE ON clientes
FOR EACH ROW EXECUTE FUNCTION fn_auditar_cliente();

-- Trigger par 12.
CREATE OR REPLACE FUNCTION fn_auditar_asesor_oportunidad() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO auditoria (tabla, operacion, registro_id, valores_anteriores, valores_nuevos)
    VALUES ('oportunidades', 'CAMBIO_ASESOR', OLD.oportunidad_id,
            jsonb_build_object('asesor_id', OLD.asesor_id),
            jsonb_build_object('asesor_id', NEW.asesor_id));
    RETURN NEW;
END; $$;
CREATE TRIGGER trg_oportunidades_auditar_asesor AFTER UPDATE OF asesor_id ON oportunidades
FOR EACH ROW WHEN (OLD.asesor_id IS DISTINCT FROM NEW.asesor_id)
EXECUTE FUNCTION fn_auditar_asesor_oportunidad();

-- Trigger impar 13: auditoria exclusiva de cambios reales de etapa.
CREATE OR REPLACE FUNCTION fn_auditar_cambio_etapa_oportunidad() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO auditoria (
        tabla, operacion, registro_id, valores_anteriores, valores_nuevos,
        usuario_bd, fecha
    )
    VALUES (
        'oportunidades',
        'UPDATE',
        OLD.oportunidad_id,
        jsonb_build_object('etapa_id', OLD.etapa_id),
        jsonb_build_object('etapa_id', NEW.etapa_id),
        CURRENT_USER,
        CURRENT_TIMESTAMP
    );
    RETURN NEW;
END; $$;

CREATE TRIGGER trg_oportunidades_auditar_etapa
AFTER UPDATE OF etapa_id ON oportunidades
FOR EACH ROW
WHEN (OLD.etapa_id IS DISTINCT FROM NEW.etapa_id)
EXECUTE FUNCTION fn_auditar_cambio_etapa_oportunidad();

-- Trigger par 14; la FK RESTRICT es la segunda barrera declarativa.
CREATE OR REPLACE FUNCTION fn_impedir_eliminar_cliente_con_oportunidades() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM oportunidades WHERE cliente_id = OLD.cliente_id) THEN
        RAISE EXCEPTION 'No se puede eliminar el cliente %: tiene oportunidades', OLD.cliente_id;
    END IF;
    RETURN OLD;
END; $$;
CREATE TRIGGER trg_clientes_proteger_delete BEFORE DELETE ON clientes
FOR EACH ROW EXECUTE FUNCTION fn_impedir_eliminar_cliente_con_oportunidades();
