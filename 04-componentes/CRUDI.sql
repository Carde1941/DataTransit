-- =====================================================
-- PC_VEHICULO
-- =====================================================
create or replace package body pc_vehiculo as

   procedure ad (
      p_id_vehiculo      in vehiculos.id_vehiculo%type,
      p_placa_vehiculo   in vehiculos.placa_vehiculo%type,
      p_modelo_vehiculo  in vehiculos.modelo_vehiculo%type,
      p_capacidad_max    in vehiculos.capacidad_max%type,
      p_estado_vehiculo  in vehiculos.estado_vehiculo%type,
      p_kilometraje      in vehiculos.kilometraje%type,
      p_nit_empresa      in vehiculos.nit_empresa%type,
      p_id_mantenimiento in vehiculos.id_mantenimiento%type
   ) is
   begin
      insert into vehiculos (
         id_vehiculo,
         placa_vehiculo,
         modelo_vehiculo,
         capacidad_max,
         estado_vehiculo,
         kilometraje,
         nit_empresa,
         id_mantenimiento
      ) values ( p_id_vehiculo,
                 p_placa_vehiculo,
                 p_modelo_vehiculo,
                 p_capacidad_max,
                 p_estado_vehiculo,
                 p_kilometraje,
                 p_nit_empresa,
                 p_id_mantenimiento );
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20001,
            'pc_vehiculo.ad: no se pudo registrar el vehiculo. ' || sqlerrm
         );
   end ad;

   procedure mo (
      p_id_vehiculo     in vehiculos.id_vehiculo%type,
      p_estado_vehiculo in vehiculos.estado_vehiculo%type,
      p_kilometraje     in vehiculos.kilometraje%type,
      p_nit_empresa     in vehiculos.nit_empresa%type
   ) is
   begin
      update vehiculos
         set estado_vehiculo = p_estado_vehiculo,
             kilometraje = p_kilometraje,
             nit_empresa = p_nit_empresa
       where id_vehiculo = p_id_vehiculo;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20002,
            'pc_vehiculo.mo: no se pudo modificar el vehiculo. ' || sqlerrm
         );
   end mo;

   procedure el (
      p_id_vehiculo in vehiculos.id_vehiculo%type
   ) is
   begin
      delete from vehiculos
       where id_vehiculo = p_id_vehiculo;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20003,
            'pc_vehiculo.el: no se pudo eliminar el vehiculo. ' || sqlerrm
         );
   end el;

   function co return sys_refcursor is
      v_cursor sys_refcursor;
   begin
      open v_cursor for select id_vehiculo,
                               placa_vehiculo,
                               modelo_vehiculo,
                               estado_vehiculo,
                               kilometraje
                                            from vehiculos
                         order by id_vehiculo;
      return v_cursor;
   end co;

end pc_vehiculo;
/


-- =====================================================
-- PC_USUARIO
-- =====================================================
create or replace package body pc_usuario as

   procedure ad (
      p_id_usuario in usuarios.id_usuario%type,
      p_nombre     in usuarios.nombre%type,
      p_apellido   in usuarios.apellido%type
   ) is
   begin
      insert into usuarios (
         id_usuario,
         nombre,
         apellido
      ) values ( p_id_usuario,
                 p_nombre,
                 p_apellido );
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20001,
            'pc_usuario.ad: no se pudo registrar el usuario. ' || sqlerrm
         );
   end ad;

   procedure mo (
      p_id_usuario in usuarios.id_usuario%type,
      p_nombre     in usuarios.nombre%type,
      p_apellido   in usuarios.apellido%type
   ) is
   begin
      update usuarios
         set nombre = p_nombre,
             apellido = p_apellido
       where id_usuario = p_id_usuario;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20002,
            'pc_usuario.mo: no se pudo modificar el usuario. ' || sqlerrm
         );
   end mo;

   procedure el (
      p_id_usuario in usuarios.id_usuario%type
   ) is
   begin
      delete from usuarios
       where id_usuario = p_id_usuario;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20003,
            'pc_usuario.el: no se pudo eliminar el usuario. ' || sqlerrm
         );
   end el;

   function co return sys_refcursor is
      v_cursor sys_refcursor;
   begin
      open v_cursor for select id_usuario,
                               nombre,
                               apellido
                                            from usuarios
                         order by id_usuario;
      return v_cursor;
   end co;

end pc_usuario;
/


-- =====================================================
-- PC_TARJETA
-- =====================================================
create or replace package body pc_tarjeta as

   procedure ad (
      p_id_tarjeta   in tarjetas.id_tarjeta%type,
      p_saldo        in tarjetas.saldo%type,
      p_tipo_tarjeta in tarjetas.tipo_tarjeta%type,
      p_id_usuario   in tarjetas.id_usuario%type,
      p_id_tarifa    in tarjetas.id_tarifa%type
   ) is
   begin
      insert into tarjetas (
         id_tarjeta,
         saldo,
         tipo_tarjeta,
         id_usuario,
         id_tarifa
      ) values ( p_id_tarjeta,
                 p_saldo,
                 p_tipo_tarjeta,
                 p_id_usuario,
                 p_id_tarifa );
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20001,
            'pc_tarjeta.ad: no se pudo registrar la tarjeta. ' || sqlerrm
         );
   end ad;

   procedure mo (
      p_id_tarjeta   in tarjetas.id_tarjeta%type,
      p_saldo        in tarjetas.saldo%type,
      p_tipo_tarjeta in tarjetas.tipo_tarjeta%type
   ) is
   begin
      update tarjetas
         set saldo = p_saldo,
             tipo_tarjeta = p_tipo_tarjeta
       where id_tarjeta = p_id_tarjeta;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20002,
            'pc_tarjeta.mo: no se pudo modificar la tarjeta. ' || sqlerrm
         );
   end mo;

   procedure el (
      p_id_tarjeta in tarjetas.id_tarjeta%type
   ) is
   begin
      delete from tarjetas
       where id_tarjeta = p_id_tarjeta;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20003,
            'pc_tarjeta.el: no se pudo eliminar la tarjeta. ' || sqlerrm
         );
   end el;

   function co return sys_refcursor is
      v_cursor sys_refcursor;
   begin
      open v_cursor for select id_tarjeta,
                               saldo,
                               tipo_tarjeta,
                               id_usuario,
                               id_tarifa
                                            from tarjetas
                         order by id_tarjeta;
      return v_cursor;
   end co;

end pc_tarjeta;
/


-- =====================================================
-- PC_ESTACION
-- =====================================================
create or replace package body pc_estacion as

   procedure ad (
      p_id_estacion     in estaciones.id_estacion%type,
      p_nombre_estacion in estaciones.nombre_estacion%type,
      p_estado_estacion in estaciones.estado_estacion%type,
      p_id_linea        in estaciones.id_linea%type,
      p_tipo_estacion   in estaciones.tipo_estacion%type
   ) is
   begin
      insert into estaciones (
         id_estacion,
         nombre_estacion,
         estado_estacion,
         id_linea,
         tipo_estacion
      ) values ( p_id_estacion,
                 p_nombre_estacion,
                 p_estado_estacion,
                 p_id_linea,
                 p_tipo_estacion );
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20001,
            'pc_estacion.ad: no se pudo registrar la estacion. ' || sqlerrm
         );
   end ad;

   procedure mo (
      p_id_estacion     in estaciones.id_estacion%type,
      p_nombre_estacion in estaciones.nombre_estacion%type,
      p_estado_estacion in estaciones.estado_estacion%type
   ) is
   begin
      update estaciones
         set nombre_estacion = p_nombre_estacion,
             estado_estacion = p_estado_estacion
       where id_estacion = p_id_estacion;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20002,
            'pc_estacion.mo: no se pudo modificar la estacion. ' || sqlerrm
         );
   end mo;

   procedure el (
      p_id_estacion in estaciones.id_estacion%type
   ) is
   begin
      delete from estaciones
       where id_estacion = p_id_estacion;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20003,
            'pc_estacion.el: no se pudo eliminar la estacion. ' || sqlerrm
         );
   end el;

   function co return sys_refcursor is
      v_cursor sys_refcursor;
   begin
      open v_cursor for select id_estacion,
                               nombre_estacion,
                               estado_estacion,
                               id_linea,
                               tipo_estacion
                                            from estaciones
                         order by id_estacion;
      return v_cursor;
   end co;

end pc_estacion;
/


-- =====================================================
-- PC_RUTA
-- =====================================================
create or replace package body pc_ruta as

   procedure ad (
      p_id_ruta        in rutas.id_ruta%type,
      p_nemonico       in rutas.nemonico%type,
      p_horario        in rutas.horario%type,
      p_dias_operacion in rutas.dias_operacion%type,
      p_id_linea       in rutas.id_linea%type
   ) is
   begin
      insert into rutas (
         id_ruta,
         nemonico,
         horario,
         dias_operacion,
         id_linea
      ) values ( p_id_ruta,
                 p_nemonico,
                 p_horario,
                 p_dias_operacion,
                 p_id_linea );
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20001,
            'pc_ruta.ad: no se pudo registrar la ruta. ' || sqlerrm
         );
   end ad;

   procedure mo (
      p_id_ruta        in rutas.id_ruta%type,
      p_horario        in rutas.horario%type,
      p_dias_operacion in rutas.dias_operacion%type
   ) is
   begin
      update rutas
         set horario = p_horario,
             dias_operacion = p_dias_operacion
       where id_ruta = p_id_ruta;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20002,
            'pc_ruta.mo: no se pudo modificar la ruta. ' || sqlerrm
         );
   end mo;

   procedure el (
      p_id_ruta in rutas.id_ruta%type
   ) is
   begin
      delete from rutas
       where id_ruta = p_id_ruta;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20003,
            'pc_ruta.el: no se pudo eliminar la ruta. ' || sqlerrm
         );
   end el;

   function co return sys_refcursor is
      v_cursor sys_refcursor;
   begin
      open v_cursor for select id_ruta,
                               nemonico,
                               horario,
                               dias_operacion,
                               id_linea
                                            from rutas
                         order by id_ruta;
      return v_cursor;
   end co;

end pc_ruta;
/


-- =====================================================
-- PC_CONDUCTOR
-- =====================================================
create or replace package body pc_conductor as

   procedure ad (
      p_id_conductor       in conductores.id_conductor%type,
      p_nombre_conductor   in conductores.nombre_conductor%type,
      p_apellido_conductor in conductores.apellido_conductor%type,
      p_correo             in conductores.correo%type,
      p_id_vehiculo        in conductores.id_vehiculo%type,
      p_nit_empresa        in conductores.nit_empresa%type
   ) is
   begin
      insert into conductores (
         id_conductor,
         nombre_conductor,
         apellido_conductor,
         correo,
         id_vehiculo,
         nit_empresa
      ) values ( p_id_conductor,
                 p_nombre_conductor,
                 p_apellido_conductor,
                 p_correo,
                 p_id_vehiculo,
                 p_nit_empresa );
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20001,
            'pc_conductor.ad: no se pudo registrar el conductor. ' || sqlerrm
         );
   end ad;

   procedure mo (
      p_id_conductor       in conductores.id_conductor%type,
      p_nombre_conductor   in conductores.nombre_conductor%type,
      p_apellido_conductor in conductores.apellido_conductor%type,
      p_correo             in conductores.correo%type
   ) is
   begin
      update conductores
         set nombre_conductor = p_nombre_conductor,
             apellido_conductor = p_apellido_conductor,
             correo = p_correo
       where id_conductor = p_id_conductor;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20002,
            'pc_conductor.mo: no se pudo modificar el conductor. ' || sqlerrm
         );
   end mo;

   procedure el (
      p_id_conductor in conductores.id_conductor%type
   ) is
   begin
      delete from conductores
       where id_conductor = p_id_conductor;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20003,
            'pc_conductor.el: no se pudo eliminar el conductor. ' || sqlerrm
         );
   end el;

   function co return sys_refcursor is
      v_cursor sys_refcursor;
   begin
      open v_cursor for select id_conductor,
                               nombre_conductor,
                               apellido_conductor,
                               correo,
                               id_vehiculo,
                               nit_empresa
                                            from conductores
                         order by id_conductor;
      return v_cursor;
   end co;

end pc_conductor;
/


-- =====================================================
-- PC_EMPRESA_OPERADORA
-- =====================================================
create or replace package body pc_empresa_operadora as

   procedure ad (
      p_nit_empresa    in empresas_operadoras.nit_empresa%type,
      p_nombre_empresa in empresas_operadoras.nombre_empresa%type
   ) is
   begin
      insert into empresas_operadoras (
         nit_empresa,
         nombre_empresa
      ) values ( p_nit_empresa,
                 p_nombre_empresa );
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20001,
            'pc_empresa_operadora.ad: no se pudo registrar la empresa. ' || sqlerrm
         );
   end ad;

   procedure mo (
      p_nit_empresa    in empresas_operadoras.nit_empresa%type,
      p_nombre_empresa in empresas_operadoras.nombre_empresa%type
   ) is
   begin
      update empresas_operadoras
         set
         nombre_empresa = p_nombre_empresa
       where nit_empresa = p_nit_empresa;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20002,
            'pc_empresa_operadora.mo: no se pudo modificar la empresa. ' || sqlerrm
         );
   end mo;

   procedure el (
      p_nit_empresa in empresas_operadoras.nit_empresa%type
   ) is
   begin
      delete from empresas_operadoras
       where nit_empresa = p_nit_empresa;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20003,
            'pc_empresa_operadora.el: no se pudo eliminar la empresa. ' || sqlerrm
         );
   end el;

   function co return sys_refcursor is
      v_cursor sys_refcursor;
   begin
      open v_cursor for select nit_empresa,
                               nombre_empresa
                                            from empresas_operadoras
                         order by nombre_empresa;
      return v_cursor;
   end co;

end pc_empresa_operadora;
/


-- =====================================================
-- PC_FUNCIONARIO
-- =====================================================
create or replace package body pc_funcionario as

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
   ) is
   begin
      insert into funcionarios (
         id_funcionario,
         nombre_funcionario,
         fecha_ingreso,
         telefono_funcionario,
         lugar_asignado,
         horario_entrada,
         horario_salida,
         tipo_funcionario,
         id_departamento
      ) values ( p_id_funcionario,
                 p_nombre_funcionario,
                 p_fecha_ingreso,
                 p_telefono_funcionario,
                 p_lugar_asignado,
                 p_horario_entrada,
                 p_horario_salida,
                 p_tipo_funcionario,
                 p_id_departamento );
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20001,
            'pc_funcionario.ad: no se pudo registrar el funcionario. ' || sqlerrm
         );
   end ad;

   procedure mo (
      p_id_funcionario       in funcionarios.id_funcionario%type,
      p_nombre_funcionario   in funcionarios.nombre_funcionario%type,
      p_telefono_funcionario in funcionarios.telefono_funcionario%type,
      p_tipo_funcionario     in funcionarios.tipo_funcionario%type
   ) is
   begin
      update funcionarios
         set nombre_funcionario = p_nombre_funcionario,
             telefono_funcionario = p_telefono_funcionario,
             tipo_funcionario = p_tipo_funcionario
       where id_funcionario = p_id_funcionario;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20002,
            'pc_funcionario.mo: no se pudo modificar el funcionario. ' || sqlerrm
         );
   end mo;

   procedure el (
      p_id_funcionario in funcionarios.id_funcionario%type
   ) is
   begin
      delete from funcionarios
       where id_funcionario = p_id_funcionario;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20003,
            'pc_funcionario.el: no se pudo eliminar el funcionario. ' || sqlerrm
         );
   end el;

   function co return sys_refcursor is
      v_cursor sys_refcursor;
   begin
      open v_cursor for select id_funcionario,
                               nombre_funcionario,
                               fecha_ingreso,
                               telefono_funcionario,
                               tipo_funcionario,
                               id_departamento
                                            from funcionarios
                         order by id_funcionario;
      return v_cursor;
   end co;

end pc_funcionario;
/


-- =====================================================
-- PC_MANTENIMIENTO
-- =====================================================
create or replace package body pc_mantenimiento as

   procedure ad (
      p_id_mantenimiento          in mantenimientos.id_mantenimiento%type,
      p_fecha_mantemiento         in mantenimientos.fecha_mantenimiento%type,
      p_periodo_mantenimiento     in mantenimientos.periodo_mantenimiento%type,
      p_descripcion_mantenimiento in mantenimientos.descripcion_mantenimiento%type,
      p_costo_mantenimiento       in mantenimientos.costo_mantenimiento%type,
      p_id_vehiculo               in vehiculos.id_vehiculo%type
   ) is
   begin
      insert into mantenimientos (
         id_mantenimiento,
         fecha_mantenimiento,
         periodo_mantenimiento,
         descripcion_mantenimiento,
         costo_mantenimiento
      ) values ( p_id_mantenimiento,
                 nvl(
                    p_fecha_mantemiento,
                    sysdate
                 ),
                 p_periodo_mantenimiento,
                 p_descripcion_mantenimiento,
                 p_costo_mantenimiento );

      update vehiculos
         set
         id_mantenimiento = p_id_mantenimiento
       where id_vehiculo = p_id_vehiculo;

      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20001,
            'pc_mantenimiento.ad: no se pudo registrar el mantenimiento. ' || sqlerrm
         );
   end ad;

   procedure mo (
      p_id_mantenimiento          in mantenimientos.id_mantenimiento%type,
      p_descripcion_mantenimiento in mantenimientos.descripcion_mantenimiento%type,
      p_costo_mantenimiento       in mantenimientos.costo_mantenimiento%type
   ) is
   begin
      update mantenimientos
         set descripcion_mantenimiento = p_descripcion_mantenimiento,
             costo_mantenimiento = p_costo_mantenimiento
       where id_mantenimiento = p_id_mantenimiento;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20002,
            'pc_mantenimiento.mo: no se pudo modificar el mantenimiento. ' || sqlerrm
         );
   end mo;

   procedure el (
      p_id_mantenimiento in mantenimientos.id_mantenimiento%type
   ) is
   begin
      delete from mantenimientos
       where id_mantenimiento = p_id_mantenimiento;
      commit;
   exception
      when others then
         rollback;
         raise_application_error(
            -20003,
            'pc_mantenimiento.el: no se pudo eliminar el mantenimiento. ' || sqlerrm
         );
   end el;

   function co return sys_refcursor is
      v_cursor sys_refcursor;
   begin
      open v_cursor for select id_mantenimiento,
                               fecha_mantenimiento,
                               periodo_mantenimiento,
                               descripcion_mantenimiento,
                               costo_mantenimiento
                                            from mantenimientos
                         order by id_mantenimiento;
      return v_cursor;
   end co;

end pc_mantenimiento;
/