-- ================================================================
-- PROYECTO: API Rutas Turísticas - Universidad de Antioquia
-- ARCHIVO: 01_DDL_Rutas_Turisticas.sql
-- OBJETIVO: crear las tablas, secuencias, llaves e índices del modelo.
-- EJECUCIÓN: conectado a la base de datos rutasturisticas.
-- ================================================================

BEGIN;

-- ------------------------------------------------
-- 1. SECUENCIAS
-- Los nombres coinciden con @SequenceGenerator en las entidades Java.
-- ------------------------------------------------
CREATE SEQUENCE IF NOT EXISTS public.tipo_id_seq
    AS INTEGER START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS public.pais_id_seq
    AS INTEGER START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS public.ciudad_id_seq
    AS INTEGER START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS public.ruta_id_seq
    AS INTEGER START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS public.parada_id_seq
    AS INTEGER START WITH 1 INCREMENT BY 1;

-- ------------------------------------------------
-- 2. TABLA TIPO
-- ------------------------------------------------
CREATE TABLE IF NOT EXISTS public.tipo (
    id INTEGER NOT NULL DEFAULT nextval('public.tipo_id_seq'::regclass),
    nombre VARCHAR(50) NOT NULL,
    CONSTRAINT pk_tipo PRIMARY KEY (id),
    CONSTRAINT uq_tipo_nombre UNIQUE (nombre)
);

ALTER SEQUENCE public.tipo_id_seq OWNED BY public.tipo.id;

-- ------------------------------------------------
-- 3. TABLA PAIS
-- ------------------------------------------------
CREATE TABLE IF NOT EXISTS public.pais (
    id INTEGER NOT NULL DEFAULT nextval('public.pais_id_seq'::regclass),
    nombre VARCHAR(100) NOT NULL,
    codigoalfa2 VARCHAR(255),
    CONSTRAINT pk_pais PRIMARY KEY (id),
    CONSTRAINT uq_pais_nombre UNIQUE (nombre)
);

ALTER SEQUENCE public.pais_id_seq OWNED BY public.pais.id;

-- ------------------------------------------------
-- 4. TABLA CIUDAD
-- Una ciudad pertenece a un país.
-- ------------------------------------------------
CREATE TABLE IF NOT EXISTS public.ciudad (
    id INTEGER NOT NULL DEFAULT nextval('public.ciudad_id_seq'::regclass),
    nombre VARCHAR(50) NOT NULL,
    idpais INTEGER NOT NULL,
    longitud NUMERIC(10, 7) NOT NULL,
    latitud NUMERIC(10, 7) NOT NULL,
    CONSTRAINT pk_ciudad PRIMARY KEY (id),
    CONSTRAINT uq_ciudad_idpais_nombre UNIQUE (idpais, nombre),
    CONSTRAINT fkciudad_idpais
        FOREIGN KEY (idpais) REFERENCES public.pais (id)
);

ALTER SEQUENCE public.ciudad_id_seq OWNED BY public.ciudad.id;

-- ------------------------------------------------
-- 5. TABLA RUTA
-- Una ruta pertenece a una ciudad y tiene un tipo.
-- ------------------------------------------------
CREATE TABLE IF NOT EXISTS public.ruta (
    id INTEGER NOT NULL DEFAULT nextval('public.ruta_id_seq'::regclass),
    nombre VARCHAR(50) NOT NULL,
    idciudad INTEGER NOT NULL,
    idtipo INTEGER NOT NULL,
    descripcion TEXT,
    CONSTRAINT pk_ruta PRIMARY KEY (id),
    CONSTRAINT uq_ruta_idciudad_nombre UNIQUE (idciudad, nombre),
    CONSTRAINT fkruta_idciudad
        FOREIGN KEY (idciudad) REFERENCES public.ciudad (id),
    CONSTRAINT fkruta_idtipo
        FOREIGN KEY (idtipo) REFERENCES public.tipo (id)
);

ALTER SEQUENCE public.ruta_id_seq OWNED BY public.ruta.id;

-- ------------------------------------------------
-- 6. TABLA PARADA
-- Una parada pertenece a una ruta. El orden se usa para listar
-- las paradas en la secuencia del recorrido.
-- ------------------------------------------------
CREATE TABLE IF NOT EXISTS public.parada (
    id INTEGER NOT NULL DEFAULT nextval('public.parada_id_seq'::regclass),
    nombre VARCHAR(50) NOT NULL,
    orden INTEGER NOT NULL,
    idruta INTEGER NOT NULL,
    longitud NUMERIC(10, 7) NOT NULL,
    latitud NUMERIC(10, 7) NOT NULL,
    tiempo INTEGER,
    descripcion TEXT,
    CONSTRAINT pk_parada PRIMARY KEY (id),
    CONSTRAINT uq_parada_idruta_nombre UNIQUE (idruta, nombre),
    CONSTRAINT fkparada_idruta
        FOREIGN KEY (idruta) REFERENCES public.ruta (id)
);

ALTER SEQUENCE public.parada_id_seq OWNED BY public.parada.id;

-- ------------------------------------------------
-- 7. ÍNDICES PARA LAS CONSULTAS PRINCIPALES DEL APLICATIVO
-- La consulta de paradas se realiza por ruta y orden.
-- ------------------------------------------------
CREATE INDEX IF NOT EXISTS ix_parada_idruta_orden
    ON public.parada (idruta, orden);

COMMIT;

-- ------------------------------------------------
-- 8. VERIFICACIÓN (consultas de solo lectura)
-- ------------------------------------------------
-- SELECT current_database();
-- SELECT table_name
-- FROM information_schema.tables
-- WHERE table_schema = 'public'
-- ORDER BY table_name;
