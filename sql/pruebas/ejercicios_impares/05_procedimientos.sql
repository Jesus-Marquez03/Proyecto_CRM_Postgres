\set ON_ERROR_STOP on
SET search_path TO crm, public;

BEGIN;
CALL sp_registrar_cliente_impar('persona','CC','PRUEBA-IMPAR','Cliente temporal',
    'temporal@test',NULL,'Bogota',3,1);
CALL sp_cambiar_estado_cliente_impar(1,'inactivo');
CALL sp_cambiar_estado_cliente_impar(1,'activo');
CALL sp_crear_oportunidad_impar('Oportunidad temporal',1,1,1,CURRENT_DATE + 30);
CALL sp_cambiar_etapa_oportunidad_impar(1,3);
CALL sp_registrar_actividad_impar(1,1,1,'tarea','Actividad temporal',CURRENT_TIMESTAMP + INTERVAL '1 day');
CALL sp_resumen_oportunidades_abiertas_impar(1);
CALL sp_mostrar_conversion_impar(1,CURRENT_DATE - 365,CURRENT_DATE);

-- Ejercicio impar 15: la implementacion compartida debe rechazar duplicados y FK.
DO $$
DECLARE v_ok boolean := false;
BEGIN
    BEGIN
        CALL sp_agregar_producto_oportunidad(1,1,1,1000);
    EXCEPTION WHEN unique_violation THEN
        v_ok := true;
    END;
    IF NOT v_ok THEN RAISE EXCEPTION 'Se acepto un detalle duplicado'; END IF;
END $$;

DO $$
DECLARE v_ok boolean := false;
BEGIN
    BEGIN
        CALL sp_agregar_producto_oportunidad(1,99999,1,1000);
    EXCEPTION WHEN foreign_key_violation THEN
        IF SQLERRM LIKE '%no existe%' THEN v_ok := true; ELSE RAISE; END IF;
    END;
    IF NOT v_ok THEN RAISE EXCEPTION 'Se acepto un producto inexistente'; END IF;
END $$;
ROLLBACK;

SELECT 'procedimientos_impares_ok' AS resultado;
