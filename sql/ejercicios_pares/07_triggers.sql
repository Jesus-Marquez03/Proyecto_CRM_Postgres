\set ON_ERROR_STOP on
SET search_path TO crm, public;

-- Fuente única: sql/init/03_integridad.sql. Este archivo documenta los objetos pares
-- sin volver a crearlos (evita triggers y auditorías duplicados).
SELECT trigger_name,event_object_table,action_timing,event_manipulation
FROM information_schema.triggers
WHERE trigger_schema='crm' AND trigger_name IN (
 'trg_clientes_auditoria','trg_clientes_asesor_activo','trg_oportunidades_asesor_activo',
 'trg_actividades_validar','trg_detalles_proteger','trg_oportunidades_validar',
 'trg_oportunidades_auditar_asesor','trg_clientes_proteger_delete')
ORDER BY event_object_table,trigger_name,event_manipulation;
