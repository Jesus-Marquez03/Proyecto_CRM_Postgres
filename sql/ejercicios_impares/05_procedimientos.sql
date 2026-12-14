\set ON_ERROR_STOP on
SET search_path TO crm, public;

-- Ejercicio 1
CREATE OR REPLACE PROCEDURE sp_registrar_cliente_impar(
    p_tipo_cliente varchar, p_tipo_identificacion varchar,
    p_numero_identificacion varchar, p_nombre_razon_social varchar,
    p_correo varchar, p_telefono varchar, p_ciudad varchar,
    p_categoria_id integer, p_asesor_id integer
)
LANGUAGE plpgsql AS $$
DECLARE v_cliente_id integer;
BEGIN
    IF EXISTS (
        SELECT 1 FROM clientes
        WHERE tipo_identificacion = p_tipo_identificacion
          AND numero_identificacion = p_numero_identificacion
    ) THEN
        RAISE EXCEPTION 'Ya existe un cliente con ese tipo y número de identificación'
            USING ERRCODE = '23505';
    END IF;
    INSERT INTO clientes(tipo_cliente,tipo_identificacion,numero_identificacion,
        nombre_razon_social,correo,telefono,ciudad,categoria_id,asesor_id)
    VALUES(p_tipo_cliente,p_tipo_identificacion,p_numero_identificacion,
        p_nombre_razon_social,p_correo,p_telefono,p_ciudad,p_categoria_id,p_asesor_id)
    RETURNING cliente_id INTO v_cliente_id;
    RAISE NOTICE 'Cliente registrado con ID %', v_cliente_id;
END; $$;

-- Ejercicio 3
CREATE OR REPLACE PROCEDURE sp_cambiar_estado_cliente_impar(
    p_cliente_id integer, p_estado varchar
)
LANGUAGE plpgsql AS $$
BEGIN
    IF p_estado NOT IN ('activo','inactivo') THEN
        RAISE EXCEPTION 'El estado debe ser activo o inactivo';
    END IF;
    UPDATE clientes SET estado = p_estado WHERE cliente_id = p_cliente_id;
    IF NOT FOUND THEN RAISE EXCEPTION 'No existe el cliente %', p_cliente_id; END IF;
END; $$;

-- Ejercicio 5
CREATE OR REPLACE PROCEDURE sp_crear_oportunidad_impar(
    p_titulo varchar, p_cliente_id integer, p_asesor_id integer,
    p_etapa_id integer, p_fecha_esperada_cierre date
)
LANGUAGE plpgsql AS $$
DECLARE v_id integer;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM clientes WHERE cliente_id=p_cliente_id AND estado='activo') THEN
        RAISE EXCEPTION 'El cliente no existe o está inactivo';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM asesores WHERE asesor_id=p_asesor_id AND estado='activo') THEN
        RAISE EXCEPTION 'El asesor no existe o está inactivo';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM etapas WHERE etapa_id=p_etapa_id AND estado='activo') THEN
        RAISE EXCEPTION 'La etapa no existe o está inactiva';
    END IF;
    INSERT INTO oportunidades(titulo,cliente_id,asesor_id,etapa_id,estado,fecha_esperada_cierre)
    VALUES(p_titulo,p_cliente_id,p_asesor_id,p_etapa_id,'abierta',p_fecha_esperada_cierre)
    RETURNING oportunidad_id INTO v_id;
    RAISE NOTICE 'Oportunidad creada con ID %',v_id;
END; $$;

-- Ejercicio 7
CREATE OR REPLACE PROCEDURE sp_cambiar_etapa_oportunidad_impar(
    p_oportunidad_id integer, p_nueva_etapa_id integer
)
LANGUAGE plpgsql AS $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM etapas WHERE etapa_id=p_nueva_etapa_id AND estado='activo') THEN
        RAISE EXCEPTION 'La nueva etapa no existe o está inactiva';
    END IF;
    UPDATE oportunidades SET etapa_id=p_nueva_etapa_id
    WHERE oportunidad_id=p_oportunidad_id AND estado='abierta';
    IF NOT FOUND THEN RAISE EXCEPTION 'La oportunidad no existe o no está abierta'; END IF;
END; $$;

-- Ejercicio 9
CREATE OR REPLACE PROCEDURE sp_registrar_actividad_impar(
    p_cliente_id integer, p_oportunidad_id integer, p_asesor_id integer,
    p_tipo varchar, p_descripcion text, p_fecha_vencimiento timestamptz
)
LANGUAGE plpgsql AS $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM clientes WHERE cliente_id=p_cliente_id) THEN
        RAISE EXCEPTION 'El cliente indicado no existe';
    END IF;
    IF p_oportunidad_id IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM oportunidades
        WHERE oportunidad_id=p_oportunidad_id AND cliente_id=p_cliente_id
    ) THEN
        RAISE EXCEPTION 'La oportunidad no pertenece al cliente indicado';
    END IF;
    INSERT INTO actividades(cliente_id,oportunidad_id,asesor_id,tipo,descripcion,fecha_vencimiento)
    VALUES(p_cliente_id,p_oportunidad_id,p_asesor_id,p_tipo,p_descripcion,p_fecha_vencimiento);
END; $$;

-- Ejercicio 11
CREATE OR REPLACE PROCEDURE sp_resumen_oportunidades_abiertas_impar(p_asesor_id integer)
LANGUAGE plpgsql AS $$
DECLARE v_cantidad bigint; v_valor numeric(16,2);
BEGIN
    SELECT COUNT(*), COALESCE(SUM(x.valor),0)::numeric(16,2)
    INTO v_cantidad, v_valor
    FROM (
        SELECT o.oportunidad_id,
               COALESCE(SUM(d.cantidad*d.precio_unitario),0)::numeric(16,2) AS valor
        FROM oportunidades o
        LEFT JOIN detalle_oportunidad d ON d.oportunidad_id=o.oportunidad_id
        WHERE o.asesor_id=p_asesor_id AND o.estado='abierta'
        GROUP BY o.oportunidad_id
    ) x;
    RAISE NOTICE 'Asesor %: % oportunidades abiertas; valor total COP %',
        p_asesor_id, v_cantidad, v_valor;
END; $$;

-- Ejercicio 13
CREATE OR REPLACE PROCEDURE sp_mostrar_conversion_impar(
    p_asesor_id integer, p_desde date, p_hasta date
)
LANGUAGE plpgsql AS $$
DECLARE v_ganadas bigint; v_perdidas bigint; v_tasa numeric;
BEGIN
    IF p_desde > p_hasta THEN RAISE EXCEPTION 'El período es inválido'; END IF;
    SELECT COUNT(*) FILTER (WHERE estado='ganada'),
           COUNT(*) FILTER (WHERE estado='perdida')
    INTO v_ganadas, v_perdidas
    FROM oportunidades
    WHERE asesor_id=p_asesor_id AND estado IN ('ganada','perdida')
      AND fecha_real_cierre BETWEEN p_desde AND p_hasta;
    v_tasa := 100.0 * v_ganadas / NULLIF(v_ganadas+v_perdidas,0);
    RAISE NOTICE 'Asesor %: ganadas %, perdidas %, tasa %',
        p_asesor_id, v_ganadas, v_perdidas, COALESCE(v_tasa::text,'sin información');
END; $$;

-- Ejercicio 15 comparte sp_agregar_producto_oportunidad con el ejercicio par 6.
-- Su definición única está en ejercicios_pares/05_procedimientos.sql e incluye
-- validaciones, bloqueo y manejo específico de unique_violation y foreign_key_violation.
