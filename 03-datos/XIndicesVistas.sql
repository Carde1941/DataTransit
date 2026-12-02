-- DROP VISTAS
drop view v_asignaciones_conductor;
drop view v_tarifas_usuario;
drop view v_saldo_usuario;
drop view v_tarjetas_usuarios;
drop view v_estado_flota;
drop view v_vehiculos_en_mantenimiento;
drop view v_estaciones_por_linea;
drop view v_historial_viajes;

-- DROP INDICES
-- FKs conductores
drop index idx_conductores_vehiculo;
drop index idx_conductores_empresa;

-- FKs vehiculos
drop index idx_vehiculos_empresa;
drop index idx_vehiculos_mant;

-- FKs rutas / estaciones
drop index idx_rutas_linea;
drop index idx_estaciones_linea;

-- FKs funcionarios / departamentos
drop index idx_funcionarios_depto;
drop index idx_departamentos_jefe;

-- FKs tarjetas
drop index idx_tarjetas_usuario;
drop index idx_tarjetas_tarifa;

-- FKs vagones
drop index idx_vagones_funcionario;

-- Tablas de asociación
drop index idx_realiza_ruta;
drop index idx_realiza_vehiculo;
drop index idx_llega_estacion;
drop index idx_llega_vehiculo;
drop index idx_tiene_estacion;
drop index idx_tiene_ruta;
drop index idx_ingresa_usuario;
drop index idx_ingresa_fecha;

-- Búsquedas frecuentes
drop index idx_vehiculos_estado;
drop index idx_estaciones_tipo;
drop index idx_estaciones_estado;
drop index idx_funcionarios_tipo;
drop index idx_tarjetas_tipo;

-- Índice compuesto
drop index idx_ingresa_usuario_fecha;