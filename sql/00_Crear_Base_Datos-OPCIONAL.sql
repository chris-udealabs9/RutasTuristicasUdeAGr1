-- ================================================================
-- PROYECTO: API Rutas Turísticas - Universidad de Antioquia
-- ARCHIVO: 00_Crear_Base_Datos.sql
-- OBJETIVO: crear la base de datos que utiliza application.properties.
-- EJECUCIÓN: conectado a la base de datos postgres en pgAdmin.
-- IMPORTANTE: ejecutar este archivo por separado. CREATE DATABASE no
--             se puede ejecutar dentro de un bloque transaccional.
-- ================================================================

CREATE DATABASE rutasturisticas
    WITH
    ENCODING = 'UTF8';

-- Después de ejecutar este archivo:
-- 1. Actualice (Refresh) la lista Databases en pgAdmin.
-- 2. Conéctese a la base de datos rutasturisticas.
-- 3. Ejecute 01_DDL_Rutas_Turisticas.sql.
