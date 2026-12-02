-- ============================================================
-- DataTransit - full installation
-- Runs every module in order. From SQL*Plus or SQL Developer:
--   @install.sql
-- ============================================================

set serveroutput on

-- 1. Tables, keys, constraints and sample data
@@01-integridad-declarativa/Master.sql

-- 2. Referential actions, triggers and tuple rules
@@02-integridad-procedimental/Master.sql

-- 3. Indexes and views
@@03-datos/Master.sql

-- 4. CRUD packages
@@04-componentes/Master.sql

-- 5. Actor packages, roles and permissions
@@05-seguridad/Master.sql

-- 6. Acceptance tests (user stories)
@@06-pruebas/Pruebas.sql
