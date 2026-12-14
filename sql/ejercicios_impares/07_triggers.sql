\set ON_ERROR_STOP on
SET search_path TO crm, public;

-- Los triggers se instalan una sola vez desde sql/init/03_integridad.sql.
-- Este archivo documenta la correspondencia sin crear objetos duplicados.
--
-- Ejercicio 1:  trg_clientes_auditoria / fn_auditar_cliente (updated_at).
-- Ejercicio 3:  trg_oportunidades_validar / fn_validar_oportunidad (cliente activo).
-- Ejercicio 5:  trg_oportunidades_validar / fn_validar_oportunidad (etapa activa).
-- Ejercicio 7:  trg_detalles_proteger / fn_proteger_detalle_oportunidad.
-- Ejercicio 9:  trg_oportunidades_validar / fn_validar_oportunidad (cierre valido).
-- Ejercicio 11: trg_actividades_validar / fn_validar_actividad (fecha de finalizacion).
-- Ejercicio 13: trg_oportunidades_auditar_etapa / fn_auditar_cambio_etapa_oportunidad.
-- Ejercicio 15: trg_oportunidades_validar / fn_validar_oportunidad (cerradas inmutables).
