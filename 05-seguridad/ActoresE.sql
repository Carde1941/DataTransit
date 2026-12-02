-- =====================================================
-- PC_CONDUCTOR (actor)
-- =====================================================
create or replace package pc_actor_conductor as
   procedure co_vehiculo;
   procedure ad_vehiculo (
      p_id_vehiculo      in vehiculos.id_vehiculo%type,
      p_placa_vehiculo   in vehiculos.placa_vehiculo%type,
      p_modelo_vehiculo  in vehiculos.modelo_vehiculo%type,
      p_capacidad_max    in vehiculos.capacidad_max%type,
      p_estado_vehiculo  in vehiculos.estado_vehiculo%type,
      p_kilometraje      in vehiculos.kilometraje%type,
      p_nit_empresa      in vehiculos.nit_empresa%type,
      p_id_mantenimiento in vehiculos.id_mantenimiento%type
   );
end pc_actor_conductor;
/

-- =====================================================
-- PC_FUNCIONARIO (actor)
-- =====================================================
create or replace package pc_actor_funcionario as
   -- Mantener estacion (Ad, Co, Mo)
   procedure ad_estacion (
      p_id_estacion     in estaciones.id_estacion%type,
      p_nombre_estacion in estaciones.nombre_estacion%type,
      p_estado_estacion in estaciones.estado_estacion%type,
      p_id_linea        in estaciones.id_linea%type,
      p_tipo_estacion   in estaciones.tipo_estacion%type
   );
   procedure co_estacion;
   procedure mo_estacion (
      p_id_estacion     in estaciones.id_estacion%type,
      p_nombre_estacion in estaciones.nombre_estacion%type,
      p_estado_estacion in estaciones.estado_estacion%type
   );
   -- Mantener mantenimiento (Ad, Co, Mo, El)
   procedure ad_mantenimiento (
      p_id_mantenimiento          in mantenimientos.id_mantenimiento%type,
      p_fecha_mantenimiento       in mantenimientos.fecha_mantenimiento%type,
      p_periodo_mantenimiento     in mantenimientos.periodo_mantenimiento%type,
      p_descripcion_mantenimiento in mantenimientos.descripcion_mantenimiento%type,
      p_costo_mantenimiento       in mantenimientos.costo_mantenimiento%type,
      p_id_vehiculo               in vehiculos.id_vehiculo%type
   );
   procedure co_mantenimiento;
   procedure mo_mantenimiento (
      p_id_mantenimiento          in mantenimientos.id_mantenimiento%type,
      p_descripcion_mantenimiento in mantenimientos.descripcion_mantenimiento%type,
      p_costo_mantenimiento       in mantenimientos.costo_mantenimiento%type
   );
   procedure el_mantenimiento (
      p_id_mantenimiento in mantenimientos.id_mantenimiento%type
   );
   -- Mantener usuarios (Ad, Co, Mo)
   procedure ad_usuario (
      p_id_usuario in usuarios.id_usuario%type,
      p_nombre     in usuarios.nombre%type,
      p_apellido   in usuarios.apellido%type
   );
   procedure co_usuario;
   procedure mo_usuario (
      p_id_usuario in usuarios.id_usuario%type,
      p_nombre     in usuarios.nombre%type,
      p_apellido   in usuarios.apellido%type
   );
end pc_actor_funcionario;
/

-- =====================================================
-- PC_USUARIO (actor)
-- =====================================================
create or replace package pc_actor_usuario as
   procedure ad_tarjeta (
      p_id_tarjeta   in tarjetas.id_tarjeta%type,
      p_saldo        in tarjetas.saldo%type,
      p_tipo_tarjeta in tarjetas.tipo_tarjeta%type,
      p_id_usuario   in tarjetas.id_usuario%type,
      p_id_tarifa    in tarjetas.id_tarifa%type
   );
   procedure co_tarjeta;
end pc_actor_usuario;
/

-- =====================================================
-- PC_GERENTE (actor)
-- =====================================================
create or replace package pc_actor_gerente as
   -- Mantener ruta
   procedure ad_ruta (
      p_id_ruta        in rutas.id_ruta%type,
      p_nemonico       in rutas.nemonico%type,
      p_horario        in rutas.horario%type,
      p_dias_operacion in rutas.dias_operacion%type,
      p_id_linea       in rutas.id_linea%type
   );
   procedure co_ruta;
   procedure mo_ruta (
      p_id_ruta        in rutas.id_ruta%type,
      p_horario        in rutas.horario%type,
      p_dias_operacion in rutas.dias_operacion%type
   );
   procedure el_ruta (
      p_id_ruta in rutas.id_ruta%type
   );
   -- Mantener funcionario
   procedure ad_funcionario (
      p_id_funcionario       in funcionarios.id_funcionario%type,
      p_nombre_funcionario   in funcionarios.nombre_funcionario%type,
      p_fecha_ingreso        in funcionarios.fecha_ingreso%type,
      p_telefono_funcionario in funcionarios.telefono_funcionario%type,
      p_lugar_asignado       in funcionarios.lugar_asignado%type,
      p_horario_entrada      in funcionarios.horario_entrada%type,
      p_horario_salida       in funcionarios.horario_salida%type,
      p_tipo_funcionario     in funcionarios.tipo_funcionario%type,
      p_id_departamento      in funcionarios.id_departamento%type
   );
   procedure co_funcionario;
   procedure mo_funcionario (
      p_id_funcionario       in funcionarios.id_funcionario%type,
      p_nombre_funcionario   in funcionarios.nombre_funcionario%type,
      p_telefono_funcionario in funcionarios.telefono_funcionario%type,
      p_tipo_funcionario     in funcionarios.tipo_funcionario%type
   );
   procedure el_funcionario (
      p_id_funcionario in funcionarios.id_funcionario%type
   );
   -- Mantener empresa operadora
   procedure ad_empresa (
      p_nit_empresa    in empresas_operadoras.nit_empresa%type,
      p_nombre_empresa in empresas_operadoras.nombre_empresa%type
   );
   procedure co_empresa;
   procedure mo_empresa (
      p_nit_empresa    in empresas_operadoras.nit_empresa%type,
      p_nombre_empresa in empresas_operadoras.nombre_empresa%type
   );
   procedure el_empresa (
      p_nit_empresa in empresas_operadoras.nit_empresa%type
   );
   -- Mantener conductor
   procedure ad_conductor (
      p_id_conductor       in conductores.id_conductor%type,
      p_nombre_conductor   in conductores.nombre_conductor%type,
      p_apellido_conductor in conductores.apellido_conductor%type,
      p_correo             in conductores.correo%type,
      p_id_vehiculo        in conductores.id_vehiculo%type,
      p_nit_empresa        in conductores.nit_empresa%type
   );
   procedure co_conductor;
   procedure mo_conductor (
      p_id_conductor       in conductores.id_conductor%type,
      p_nombre_conductor   in conductores.nombre_conductor%type,
      p_apellido_conductor in conductores.apellido_conductor%type,
      p_correo             in conductores.correo%type
   );
   procedure el_conductor (
      p_id_conductor in conductores.id_conductor%type
   );
   -- Mantener vehiculos
   procedure ad_vehiculo (
      p_id_vehiculo      in vehiculos.id_vehiculo%type,
      p_placa_vehiculo   in vehiculos.placa_vehiculo%type,
      p_modelo_vehiculo  in vehiculos.modelo_vehiculo%type,
      p_capacidad_max    in vehiculos.capacidad_max%type,
      p_estado_vehiculo  in vehiculos.estado_vehiculo%type,
      p_kilometraje      in vehiculos.kilometraje%type,
      p_nit_empresa      in vehiculos.nit_empresa%type,
      p_id_mantenimiento in vehiculos.id_mantenimiento%type
   );
   procedure co_vehiculo;
   procedure mo_vehiculo (
      p_id_vehiculo     in vehiculos.id_vehiculo%type,
      p_estado_vehiculo in vehiculos.estado_vehiculo%type,
      p_kilometraje     in vehiculos.kilometraje%type,
      p_nit_empresa     in vehiculos.nit_empresa%type
   );
   procedure el_vehiculo (
      p_id_vehiculo in vehiculos.id_vehiculo%type
   );
end pc_actor_gerente;
/