\set ON_ERROR_STOP on
SET search_path TO crm, public;

SELECT fn_clientes_activos_por_asesor_impar(1);
SELECT fn_cliente_tiene_oportunidad_abierta_impar(1);
SELECT fn_tasa_conversion_asesor_impar(1,CURRENT_DATE-365,CURRENT_DATE);
SELECT * FROM fn_actividades_pendientes_cliente_impar(1);

DO $$ BEGIN
    IF fn_clientes_activos_por_asesor_impar(1) <> 2 THEN
        RAISE EXCEPTION 'Conteo inesperado de clientes activos';
    END IF;
    IF fn_cliente_tiene_oportunidad_abierta_impar(1) IS NOT TRUE THEN
        RAISE EXCEPTION 'No se identifico la oportunidad abierta del cliente 1';
    END IF;
    IF fn_tasa_conversion_asesor_impar(5,CURRENT_DATE-365,CURRENT_DATE) IS NOT NULL THEN
        RAISE EXCEPTION 'La tasa sin cierres debe ser NULL';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM fn_actividades_pendientes_cliente_impar(1)) THEN
        RAISE EXCEPTION 'No se retornaron actividades pendientes';
    END IF;
END $$;

SELECT 'funciones_impares_ok' AS resultado;
