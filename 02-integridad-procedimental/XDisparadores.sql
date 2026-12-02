-- CRUD: REGISTRAR VEHICULO
drop trigger tr_vehiculos_modelo_bi;
drop trigger tr_vehiculos_bu;
drop trigger tr_vehiculos_kilometraje_bu;
drop trigger tr_vehiculos_mantenimiento_au;

-- CRUD: REGISTRAR SALDO
drop trigger tr_recargas_bi;
drop trigger tr_recargas_ai;

-- CRUD: MANTENER TARJETA
drop trigger tr_tarjetas_bi;

-- CRUD: MANTENER USUARIO
drop trigger trg_usuarios_tarjeta_obligatoria;
drop trigger trg_usuarios_bu;
drop trigger tr_usuarios_bd;

-- CRUD: MANTENER ESTACION
drop trigger tr_estaciones_bi;
drop trigger tr_estaciones_bu;
drop trigger tr_estaciones_bd;

-- CRUD: MANTENER MANTENIMIENTO
drop trigger tr_mantenimientos_bi;
drop trigger tr_mantenimientos_bu;
drop trigger tr_mantenimientos_bd;

-- CRUD: MANTENER TARIFA
drop trigger tr_tarifas_bi;
drop trigger tr_tarifas_bu;
drop trigger tr_tarifas_bd;

-- CRUD: MANTENER CONDUCTOR
drop trigger tr_conductores_bi;
drop trigger tr_conductores_bu;
drop trigger tr_conductores_bd;
drop trigger tr_conductores_empresa_bi;
drop trigger tr_conductores_unico_bi;

-- CRUD: MANTENER EMPRESA OPERADORA
drop trigger tr_empresas_operadoras_bu;
drop trigger tr_empresas_operadoras_bd;

-- CRUD: MANTENER FUNCIONARIO
drop trigger tr_funcionarios_bi;
drop trigger tr_funcionarios_bu;
drop trigger tr_funcionarios_bd;

-- CRUD: MANTENER RUTA
drop trigger tr_realiza_estado_bi;
drop trigger tr_rutas_bi;
drop trigger tr_rutas_bu;
drop trigger tr_rutas_bd;

-- SECUENCIAS
drop sequence sq_vehiculos;
drop sequence sq_usuarios;
drop sequence sq_tarjetas;
drop sequence sq_tarifas;
drop sequence sq_estaciones;
drop sequence sq_rutas;
drop sequence sq_conductores;
drop sequence sq_funcionarios;
drop sequence sq_mantenimientos;