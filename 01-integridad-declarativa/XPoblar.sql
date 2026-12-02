-- XPoblar
-- NIVEL 1: Hojas (nadie las referencia)
delete from alimentadores;
delete from zonales;
delete from ingresa;
delete from tarjetas;
delete from realiza;
delete from llega;
delete from tiene;

-- NIVEL 2
delete from conductores;
delete from troncales;

-- NIVEL 3
delete from vagones;

-- NIVEL 4
delete from vehiculos;
delete from estaciones;

-- NIVEL 5
delete from mantenimientos;
delete from empresas_operadoras;
delete from funcionarios;
delete from rutas;
delete from lineas;
delete from tarifas;

-- NIVEL 6: Raíces
delete from usuarios;