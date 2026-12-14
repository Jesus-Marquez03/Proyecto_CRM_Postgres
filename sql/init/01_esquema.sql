\set ON_ERROR_STOP on
SET TIME ZONE 'America/Bogota';
CREATE SCHEMA IF NOT EXISTS crm;
COMMENT ON SCHEMA crm IS 'Objetos de la base de datos académica del CRM.';
SET search_path TO crm, public;
