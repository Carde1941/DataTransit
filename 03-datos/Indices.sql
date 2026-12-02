-- Indices

-- Indices relacionados con FKs
-- conductores
create index idx_conductores_vehiculo on
   conductores (
      id_vehiculo
   );
create index idx_conductores_empresa on
   conductores (
      nit_empresa
   );

-- vehiculos
create index idx_vehiculos_empresa on
   vehiculos (
      nit_empresa
   );
create index idx_vehiculos_mant on
   vehiculos (
      id_mantenimiento
   );

-- rutas
create index idx_rutas_linea on
   rutas (
      id_linea
   );

-- estaciones
create index idx_estaciones_linea on
   estaciones (
      id_linea
   );

-- funcionarios
create index idx_funcionarios_depto on
   funcionarios (
      id_departamento
   );

-- departamentos
create index idx_departamentos_jefe on
   departamentos (
      id_funcionario
   );

-- tarjetas
create index idx_tarjetas_usuario on
   tarjetas (
      id_usuario
   );
create index idx_tarjetas_tarifa on
   tarjetas (
      id_tarifa
   );

-- vagones
create index idx_vagones_funcionario on
   vagones (
      id_funcionario
   );

-- ingresa es la más consultada (registros de viajes)
create index idx_ingresa_fecha on
   ingresa (
      fecha_ingreso
   );

--Indices de busquedas frecuentes
-- Buscar vehículos por estado ("activo", "en mantenimiento", etc.)
create index idx_vehiculos_estado on
   vehiculos (
      estado_vehiculo
   );

-- Buscar estaciones por tipo o estado
create index idx_estaciones_tipo on
   estaciones (
      tipo_estacion
   );
create index idx_estaciones_estado on
   estaciones (
      estado_estacion
   );

-- Buscar funcionarios por tipo
create index idx_funcionarios_tipo on
   funcionarios (
      tipo_funcionario
   );

-- Buscar tarjetas por tipo
create index idx_tarjetas_tipo on
   tarjetas (
      tipo_tarjeta
   );