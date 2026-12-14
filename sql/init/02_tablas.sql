\set ON_ERROR_STOP on
SET search_path TO crm, public;

CREATE TABLE categorias_cliente (
    categoria_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre varchar(60) NOT NULL UNIQUE,
    estado varchar(10) NOT NULL DEFAULT 'activo' CHECK (estado IN ('activo', 'inactivo'))
);
CREATE TABLE asesores (
    asesor_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    documento varchar(30) NOT NULL UNIQUE, nombres varchar(80) NOT NULL,
    apellidos varchar(80) NOT NULL, correo varchar(120) NOT NULL UNIQUE,
    estado varchar(10) NOT NULL DEFAULT 'activo' CHECK (estado IN ('activo', 'inactivo')),
    fecha_vinculacion date NOT NULL DEFAULT CURRENT_DATE
);
CREATE TABLE clientes (
    cliente_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tipo_cliente varchar(12) NOT NULL CHECK (tipo_cliente IN ('empresa', 'persona')),
    tipo_identificacion varchar(10) NOT NULL, numero_identificacion varchar(30) NOT NULL,
    nombre_razon_social varchar(150) NOT NULL, correo varchar(120), telefono varchar(30),
    ciudad varchar(80), fecha_registro date NOT NULL DEFAULT CURRENT_DATE,
    estado varchar(10) NOT NULL DEFAULT 'activo' CHECK (estado IN ('activo', 'inactivo')),
    categoria_id integer NOT NULL REFERENCES categorias_cliente (categoria_id) ON DELETE RESTRICT,
    asesor_id integer NOT NULL REFERENCES asesores (asesor_id) ON DELETE RESTRICT,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_clientes_identificacion UNIQUE (tipo_identificacion, numero_identificacion)
);
CREATE TABLE contactos (
    contacto_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cliente_id integer NOT NULL REFERENCES clientes (cliente_id) ON DELETE CASCADE,
    nombres varchar(80) NOT NULL, apellidos varchar(80) NOT NULL, cargo varchar(80),
    correo varchar(120), telefono varchar(30),
    estado varchar(10) NOT NULL DEFAULT 'activo' CHECK (estado IN ('activo', 'inactivo'))
);
CREATE TABLE productos (
    producto_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo varchar(30) NOT NULL UNIQUE, nombre varchar(120) NOT NULL,
    tipo varchar(10) NOT NULL CHECK (tipo IN ('producto', 'servicio')),
    precio_referencia numeric(14,2) NOT NULL DEFAULT 0 CHECK (precio_referencia >= 0),
    estado varchar(10) NOT NULL DEFAULT 'activo' CHECK (estado IN ('activo', 'inactivo'))
);
CREATE TABLE etapas (
    etapa_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre varchar(60) NOT NULL UNIQUE, orden smallint NOT NULL UNIQUE CHECK (orden > 0),
    estado varchar(10) NOT NULL DEFAULT 'activo' CHECK (estado IN ('activo', 'inactivo'))
);
CREATE TABLE oportunidades (
    oportunidad_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titulo varchar(150) NOT NULL,
    cliente_id integer NOT NULL REFERENCES clientes (cliente_id) ON DELETE RESTRICT,
    asesor_id integer NOT NULL REFERENCES asesores (asesor_id) ON DELETE RESTRICT,
    etapa_id integer NOT NULL REFERENCES etapas (etapa_id) ON DELETE RESTRICT,
    estado varchar(10) NOT NULL DEFAULT 'abierta' CHECK (estado IN ('abierta', 'ganada', 'perdida')),
    fecha_creacion date NOT NULL DEFAULT CURRENT_DATE,
    fecha_esperada_cierre date NOT NULL, fecha_real_cierre date, motivo_perdida text,
    CONSTRAINT ck_oportunidades_cierre CHECK (
        (estado = 'abierta' AND fecha_real_cierre IS NULL AND motivo_perdida IS NULL) OR
        (estado = 'ganada' AND fecha_real_cierre IS NOT NULL AND motivo_perdida IS NULL) OR
        (estado = 'perdida' AND fecha_real_cierre IS NOT NULL AND motivo_perdida IS NOT NULL
            AND btrim(motivo_perdida) <> ''))
);
CREATE TABLE detalle_oportunidad (
    detalle_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    oportunidad_id integer NOT NULL REFERENCES oportunidades (oportunidad_id) ON DELETE CASCADE,
    producto_id integer NOT NULL REFERENCES productos (producto_id) ON DELETE RESTRICT,
    cantidad integer NOT NULL CHECK (cantidad > 0),
    precio_unitario numeric(14,2) NOT NULL CHECK (precio_unitario >= 0),
    CONSTRAINT uq_detalle_oportunidad_producto UNIQUE (oportunidad_id, producto_id)
);
CREATE TABLE actividades (
    actividad_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cliente_id integer NOT NULL REFERENCES clientes (cliente_id) ON DELETE RESTRICT,
    oportunidad_id integer REFERENCES oportunidades (oportunidad_id) ON DELETE RESTRICT,
    asesor_id integer NOT NULL REFERENCES asesores (asesor_id) ON DELETE RESTRICT,
    tipo varchar(10) NOT NULL CHECK (tipo IN ('llamada', 'correo', 'reunión', 'tarea')),
    descripcion text NOT NULL, fecha_vencimiento timestamptz NOT NULL,
    estado varchar(10) NOT NULL DEFAULT 'pendiente'
        CHECK (estado IN ('pendiente', 'completada', 'cancelada')),
    fecha_finalizacion timestamptz, fecha_creacion timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT ck_actividades_finalizacion CHECK (
        (estado = 'completada' AND fecha_finalizacion IS NOT NULL) OR
        (estado <> 'completada' AND fecha_finalizacion IS NULL))
);
CREATE TABLE auditoria (
    auditoria_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tabla varchar(60) NOT NULL, operacion varchar(20) NOT NULL,
    registro_id integer NOT NULL, valores_anteriores jsonb, valores_nuevos jsonb,
    usuario_bd text NOT NULL DEFAULT CURRENT_USER,
    fecha timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CHECK (operacion IN ('INSERT', 'UPDATE', 'DELETE', 'CAMBIO_ASESOR'))
);

CREATE INDEX idx_clientes_asesor ON clientes (asesor_id);
CREATE INDEX idx_oportunidades_cliente ON oportunidades (cliente_id);
CREATE INDEX idx_oportunidades_asesor_estado ON oportunidades (asesor_id, estado);
CREATE INDEX idx_oportunidades_cierre ON oportunidades (fecha_real_cierre) WHERE estado <> 'abierta';
CREATE INDEX idx_detalle_oportunidad ON detalle_oportunidad (oportunidad_id);
CREATE INDEX idx_actividades_asesor_estado_vencimiento
    ON actividades (asesor_id, estado, fecha_vencimiento);
