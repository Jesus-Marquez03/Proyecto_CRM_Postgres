\set ON_ERROR_STOP on
SET search_path TO crm, public;

-- Ejercicio 2: NULL = no existe; 0 = existe sin detalles.
CREATE OR REPLACE FUNCTION fn_valor_oportunidad(p_oportunidad_id integer)
RETURNS numeric(16,2) LANGUAGE sql STABLE AS $$
 SELECT CASE WHEN o.oportunidad_id IS NULL THEN NULL
             ELSE COALESCE(SUM(d.cantidad*d.precio_unitario),0)::numeric(16,2) END
 FROM (SELECT oportunidad_id FROM oportunidades WHERE oportunidad_id=p_oportunidad_id) o
 LEFT JOIN detalle_oportunidad d ON d.oportunidad_id=o.oportunidad_id
 GROUP BY o.oportunidad_id;
$$;

-- Ejercicio 4: retorna NULL si el asesor no existe.
CREATE OR REPLACE FUNCTION fn_nombre_asesor(p_asesor_id integer)
RETURNS text LANGUAGE sql STABLE AS $$
 SELECT concat_ws(' ',nombres,apellidos) FROM asesores WHERE asesor_id=p_asesor_id;
$$;

-- Ejercicio 6
CREATE OR REPLACE FUNCTION fn_oportunidades_abiertas_asesor(p_asesor_id integer)
RETURNS TABLE(oportunidad_id integer,titulo varchar,cliente varchar,etapa varchar,valor numeric)
LANGUAGE sql STABLE AS $$
 SELECT o.oportunidad_id,o.titulo,c.nombre_razon_social,e.nombre,
        COALESCE(SUM(d.cantidad*d.precio_unitario),0)::numeric(16,2)
 FROM oportunidades o JOIN clientes c ON c.cliente_id=o.cliente_id
 JOIN etapas e ON e.etapa_id=o.etapa_id
 LEFT JOIN detalle_oportunidad d ON d.oportunidad_id=o.oportunidad_id
 WHERE o.asesor_id=p_asesor_id AND o.estado='abierta'
 GROUP BY o.oportunidad_id,o.titulo,c.nombre_razon_social,e.nombre ORDER BY o.oportunidad_id;
$$;

-- Ejercicio 8
CREATE OR REPLACE FUNCTION fn_clasificar_conversion(p_tasa numeric)
RETURNS text LANGUAGE sql IMMUTABLE AS $$
 SELECT CASE WHEN p_tasa IS NULL THEN 'Sin información' WHEN p_tasa<40 THEN 'Baja'
             WHEN p_tasa<70 THEN 'Media' ELSE 'Alta' END;
$$;
