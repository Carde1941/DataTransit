create or replace package pc_vehiculo as
   procedure ad (
      p_id_vehiculo      in vehiculos.id_vehiculo%type,
      p_placa_vehiculo   in vehiculos.placa_vehiculo%type,
      p_modelo_vehiculo  in vehiculos.modelo_vehiculo%type,
      p_capacidad_max    in vehiculos.capacidad_max%type,
      p_estado_vehiculo  in vehiculos.estado_vehiculo%type,
      p_kilometraje      in vehiculos.kilometraje%type,
      p_nit_empresa      in vehiculos.nit_empresa%type,
      p_id_mantenimiento in vehiculos.id_mantenimiento%type
   );

   procedure mo (
      p_id_vehiculo     in vehiculos.id_vehiculo%type,
      p_estado_vehiculo in vehiculos.estado_vehiculo%type,
      p_kilometraje     in vehiculos.kilometraje%type,
      p_nit_empresa     in vehiculos.nit_empresa%type
   );

   procedure el (
      p_id_vehiculo in vehiculos.id_vehiculo%type
   );

   function co return sys_refcursor;

end pc_vehiculo;
/

create or replace package pc_usuario as
   procedure ad (
      p_id_usuario in usuarios.id_usuario%type,
      p_nombre     in usuarios.nombre%type,
      p_apellido   in usuarios.apellido%type
   );

   procedure mo (
      p_id_usuario in usuarios.id_usuario%type,
      p_nombre     in usuarios.nombre%type,
      p_apellido   in usuarios.apellido%type
   );

   procedure el (
      p_id_usuario in usuarios.id_usuario%type
   );

   function co return sys_refcursor;

end pc_usuario;
/

create or replace package pc_tarjeta as
   procedure ad (
      p_id_tarjeta   in tarjetas.id_tarjeta%type,
      p_saldo        in tarjetas.saldo%type,
      p_tipo_tarjeta in tarjetas.tipo_tarjeta%type,
      p_id_usuario   in tarjetas.id_usuario%type,
      p_id_tarifa    in tarjetas.id_tarifa%type
   );

   procedure mo (
      p_id_tarjeta   in tarjetas.id_tarjeta%type,
      p_saldo        in tarjetas.saldo%type,
      p_tipo_tarjeta in tarjetas.tipo_tarjeta%type
   );

   procedure el (
      p_id_tarjeta in tarjetas.id_tarjeta%type
   );

   function co return sys_refcursor;

end pc_tarjeta;
/

create or replace package pc_tarifa as
   procedure ad (
      p_id_tarifa    in tarifas.id_tarifa%type,
      p_valor_tarifa in tarifas.valor_tarjeta%type   -- CORRECCIÓN 1: quitada doble r
   );

   procedure mo (
      p_id_tarifa    in tarifas.id_tarifa%type,
      p_valor_tarifa in tarifas.valor_tarjeta%type
   );

   procedure el (
      p_id_tarifa in tarifas.id_tarifa%type
   );

   function co return sys_refcursor;

end pc_tarifa;
/

create or replace package pc_estacion as
   procedure ad (
      p_id_estacion     in estaciones.id_estacion%type,
      p_nombre_estacion in estaciones.nombre_estacion%type,
      p_estado_estacion in estaciones.estado_estacion%type,
      p_id_linea        in estaciones.id_linea%type,
      p_tipo_estacion   in estaciones.tipo_estacion%type
   );

   procedure mo (
      p_id_estacion     in estaciones.id_estacion%type,
      p_nombre_estacion in estaciones.nombre_estacion%type,
      p_estado_estacion in estaciones.estado_estacion%type
   );

   procedure el (
      p_id_estacion in estaciones.id_estacion%type
   );

   function co return sys_refcursor;

end pc_estacion;
/

create or replace package pc_ruta as
   procedure ad (
      p_id_ruta        in rutas.id_ruta%type,
      p_nemonico       in rutas.nemonico%type,
      p_horario        in rutas.horario%type,
      p_dias_operacion in rutas.dias_operacion%type,
      p_id_linea       in rutas.id_linea%type
   );

   procedure mo (
      p_id_ruta        in rutas.id_ruta%type,
      p_horario        in rutas.horario%type,
      p_dias_operacion in rutas.dias_operacion%type
   );

   procedure el (
      p_id_ruta in rutas.id_ruta%type
   );

   function co return sys_refcursor;

end pc_ruta;
/

create or replace package pc_conductor as
   procedure ad (
      p_id_conductor       in conductores.id_conductor%type,
      p_nombre_conductor   in conductores.nombre_conductor%type,
      p_apellido_conductor in conductores.apellido_conductor%type,
      p_correo             in conductores.correo%type,
      p_id_vehiculo        in conductores.id_vehiculo%type,
      p_nit_empresa        in conductores.nit_empresa%type
   );

   procedure mo (
      p_id_conductor       in conductores.id_conductor%type,
      p_nombre_conductor   in conductores.nombre_conductor%type,
      p_apellido_conductor in conductores.apellido_conductor%type,
      p_correo             in conductores.correo%type
   );

   procedure el (
      p_id_conductor in conductores.id_conductor%type
   );

   function co return sys_refcursor;

end pc_conductor;
/

create or replace package pc_empresa_operadora as
   procedure ad (
      p_nit_empresa    in empresas_operadoras.nit_empresa%type,
      p_nombre_empresa in empresas_operadoras.nombre_empresa%type
   );

   procedure mo (
      p_nit_empresa    in empresas_operadoras.nit_empresa%type,
      p_nombre_empresa in empresas_operadoras.nombre_empresa%type
   );

   procedure el (
      p_nit_empresa in empresas_operadoras.nit_empresa%type
   );

   function co return sys_refcursor;

end pc_empresa_operadora;
/

create or replace package pc_funcionario as
   procedure ad (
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

   procedure mo (
      p_id_funcionario       in funcionarios.id_funcionario%type,
      p_nombre_funcionario   in funcionarios.nombre_funcionario%type,
      p_telefono_funcionario in funcionarios.telefono_funcionario%type,
      p_tipo_funcionario     in funcionarios.tipo_funcionario%type
   );

   procedure el (
      p_id_funcionario in funcionarios.id_funcionario%type
   );

   function co return sys_refcursor;

end pc_funcionario;
/

create or replace package pc_mantenimiento as
   procedure ad (
      p_id_mantenimiento          in mantenimientos.id_mantenimiento%type,
      p_fecha_mantemiento         in mantenimientos.fecha_mantenimiento%type,
      p_periodo_mantenimiento     in mantenimientos.periodo_mantenimiento%type,
      p_descripcion_mantenimiento in mantenimientos.descripcion_mantenimiento%type,
      p_costo_mantenimiento       in mantenimientos.costo_mantenimiento%type,
      p_id_vehiculo               in vehiculos.id_vehiculo%type
   );

   procedure mo (
      p_id_mantenimiento          in mantenimientos.id_mantenimiento%type,
      p_descripcion_mantenimiento in mantenimientos.descripcion_mantenimiento%type,
      p_costo_mantenimiento       in mantenimientos.costo_mantenimiento%type
   );

   procedure el (
      p_id_mantenimiento in mantenimientos.id_mantenimiento%type
   );

   function co return sys_refcursor;

end pc_mantenimiento;
/