-- ============================================================
-- MASTER.SQL
-- Ejecuta todos los scripts del proyecto en orden
-- ============================================================

-- 1. Eliminar disparadores y tuplas existentes
@@XTuplas.sql


-- 2. Estructura de tablas y restricciones
@@Acciones.sql

-- 3. Disparadores
@@XDisparadores.sql -- correrlo siempre aunque dé error, para borrar las secuencias
@@Disparadores.sql

-- 4. Tuplas base
@@Tuplas.sql