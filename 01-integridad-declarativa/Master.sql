-- Master.sql
-- Ejecuta todos los scripts en orden

-- 1. Eliminar todo lo que exista antes
@@XTablas.sql

-- 2. Crear estructura
@@Tablas.sql
@@Unicas.sql
@@Primarias.sql
@@Foraneas.sql
@@Atributos.sql

-- 3. Poblar datos
@@PoblarOk.sql

--4. Pruebas
@@Consultas.sql