\set ON_ERROR_STOP on
SET search_path TO crm, public;

SELECT * FROM vw_oportunidades_abiertas ORDER BY oportunidad_id;
SELECT * FROM vw_actividades_pendientes_asesor ORDER BY asesor_id;
SELECT * FROM mv_oportunidades_asesor_estado_mes ORDER BY asesor_id,estado,mes;
EXPLAIN SELECT * FROM mv_oportunidades_asesor_estado_mes WHERE asesor_id=1 AND mes=date_trunc('month',CURRENT_DATE)::date;

SELECT fn_valor_oportunidad(1) AS valor_existente;
SELECT fn_valor_oportunidad(6) AS valor_sin_detalles;
SELECT fn_valor_oportunidad(99999) AS oportunidad_inexistente;
SELECT fn_nombre_asesor(1);
SELECT * FROM fn_oportunidades_abiertas_asesor(1);
SELECT fn_clasificar_conversion(NULL),fn_clasificar_conversion(39.99),
 fn_clasificar_conversion(40),fn_clasificar_conversion(69.99),fn_clasificar_conversion(70);

BEGIN;
CALL sp_registrar_contacto(1,'Prueba','Temporal','Analista','prueba@test',NULL);
CALL sp_asignar_asesor_cliente(1,2);
CALL sp_agregar_producto_oportunidad(6,1,1,100000);
CALL sp_transferir_oportunidad(6,3);
CALL sp_completar_actividad(1);
CALL sp_cerrar_oportunidad(6,'ganada',CURRENT_DATE,NULL);
CALL sp_actualizar_contacto_cliente(1,'nuevo@test','3001234567','Bogotá');
SELECT * FROM auditoria WHERE registro_id=1 ORDER BY auditoria_id DESC;
ROLLBACK;
