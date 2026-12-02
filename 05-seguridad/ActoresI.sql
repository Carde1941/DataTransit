-- =====================================================
-- PC_ACTOR_CONDUCTOR
-- =====================================================
create or replace package body pc_actor_conductor as

   procedure co_vehiculo is
      v_cur         sys_refcursor;
      v_id          vehiculos.id_vehiculo%type;
      v_placa       vehiculos.placa_vehiculo%type;
      v_modelo      vehiculos.modelo_vehiculo%type;
      v_estado      vehiculos.estado_vehiculo%type;
      v_kilometraje vehiculos.kilometraje%type;
   begin
      v_cur := pc_vehiculo.co();
      loop
         fetch v_cur into
            v_id,
            v_placa,
            v_modelo,
            v_estado,
            v_kilometraje;
         exit when v_cur%notfound;
         dbms_output.put_line(v_id
                              || ' - '
                              || v_placa
                              || ' - ' || v_estado);
      end loop;
      close v_cur;
   end;

   procedure ad_vehiculo (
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
      pc_vehiculo.ad(
         p_id_vehiculo,
         p_placa_vehiculo,
         p_modelo_vehiculo,
         p_capacidad_max,
         p_estado_vehiculo,
         p_kilometraje,
         p_nit_empresa,
         p_id_mantenimiento
      );
   end;

end pc_actor_conductor;
/

-- =====================================================
-- PC_ACTOR_FUNCIONARIO
-- =====================================================
create or replace package body pc_actor_funcionario as

   procedure ad_estacion (
      p_id_estacion     in estaciones.id_estacion%type,
      p_nombre_estacion in estaciones.nombre_estacion%type,
      p_estado_estacion in estaciones.estado_estacion%type,
      p_id_linea        in estaciones.id_linea%type,
      p_tipo_estacion   in estaciones.tipo_estacion%type
   ) is
   begin
      pc_estacion.ad(
         p_id_estacion,
         p_nombre_estacion,
         p_estado_estacion,
         p_id_linea,
         p_tipo_estacion
      );
   end;

   procedure co_estacion is
      v_cur    sys_refcursor;
      v_id     estaciones.id_estacion%type;
      v_nombre estaciones.nombre_estacion%type;
      v_estado estaciones.estado_estacion%type;
      v_linea  estaciones.id_linea%type;
      v_tipo   estaciones.tipo_estacion%type;
   begin
      v_cur := pc_estacion.co();
      loop
         fetch v_cur into
            v_id,
            v_nombre,
            v_estado,
            v_linea,
            v_tipo;
         exit when v_cur%notfound;
         dbms_output.put_line(v_id
                              || ' - '
                              || v_nombre
                              || ' - ' || v_estado);
      end loop;
      close v_cur;
   end;

   procedure mo_estacion (
      p_id_estacion     in estaciones.id_estacion%type,
      p_nombre_estacion in estaciones.nombre_estacion%type,
      p_estado_estacion in estaciones.estado_estacion%type
   ) is
   begin
      pc_estacion.mo(
         p_id_estacion,
         p_nombre_estacion,
         p_estado_estacion
      );
   end;

   procedure ad_mantenimiento (
      p_id_mantenimiento          in mantenimientos.id_mantenimiento%type,
      p_fecha_mantenimiento       in mantenimientos.fecha_mantenimiento%type,
      p_periodo_mantenimiento     in mantenimientos.periodo_mantenimiento%type,
      p_descripcion_mantenimiento in mantenimientos.descripcion_mantenimiento%type,
      p_costo_mantenimiento       in mantenimientos.costo_mantenimiento%type,
      p_id_vehiculo               in vehiculos.id_vehiculo%type
   ) is
   begin
      pc_mantenimiento.ad(
         p_id_mantenimiento,
         p_fecha_mantenimiento,
         p_periodo_mantenimiento,
         p_descripcion_mantenimiento,
         p_costo_mantenimiento,
         p_id_vehiculo
      );
   end;

   procedure co_mantenimiento is
      v_cur     sys_refcursor;
      v_id      mantenimientos.id_mantenimiento%type;
      v_fecha   mantenimientos.fecha_mantenimiento%type;
      v_periodo mantenimientos.periodo_mantenimiento%type;
      v_desc    mantenimientos.descripcion_mantenimiento%type;
      v_costo   mantenimientos.costo_mantenimiento%type;
   begin
      v_cur := pc_mantenimiento.co();
      loop
         fetch v_cur into
            v_id,
            v_fecha,
            v_periodo,
            v_desc,
            v_costo;
         exit when v_cur%notfound;
         dbms_output.put_line(v_id
                              || ' - '
                              || v_periodo
                              || ' - ' || v_costo);
      end loop;
      close v_cur;
   end;

   procedure mo_mantenimiento (
      p_id_mantenimiento          in mantenimientos.id_mantenimiento%type,
      p_descripcion_mantenimiento in mantenimientos.descripcion_mantenimiento%type,
      p_costo_mantenimiento       in mantenimientos.costo_mantenimiento%type
   ) is
   begin
      pc_mantenimiento.mo(
         p_id_mantenimiento,
         p_descripcion_mantenimiento,
         p_costo_mantenimiento
      );
   end;

   procedure el_mantenimiento (
      p_id_mantenimiento in mantenimientos.id_mantenimiento%type
   ) is
   begin
      pc_mantenimiento.el(p_id_mantenimiento);
   end;

   procedure ad_usuario (
      p_id_usuario in usuarios.id_usuario%type,
      p_nombre     in usuarios.nombre%type,
      p_apellido   in usuarios.apellido%type
   ) is
   begin
      pc_usuario.ad(
         p_id_usuario,
         p_nombre,
         p_apellido
      );
   end;

   procedure co_usuario is
      v_cur      sys_refcursor;
      v_id       usuarios.id_usuario%type;
      v_nombre   usuarios.nombre%type;
      v_apellido usuarios.apellido%type;
   begin
      v_cur := pc_usuario.co();
      loop
         fetch v_cur into
            v_id,
            v_nombre,
            v_apellido;
         exit when v_cur%notfound;
         dbms_output.put_line(v_id
                              || ' - '
                              || v_nombre
                              || ' - ' || v_apellido);
      end loop;
      close v_cur;
   end;

   procedure mo_usuario (
      p_id_usuario in usuarios.id_usuario%type,
      p_nombre     in usuarios.nombre%type,
      p_apellido   in usuarios.apellido%type
   ) is
   begin
      pc_usuario.mo(
         p_id_usuario,
         p_nombre,
         p_apellido
      );
   end;

end pc_actor_funcionario;
/

-- =====================================================
-- PC_ACTOR_USUARIO
-- =====================================================
create or replace package body pc_actor_usuario as

   procedure ad_tarjeta (
      p_id_tarjeta   in tarjetas.id_tarjeta%type,
      p_saldo        in tarjetas.saldo%type,
      p_tipo_tarjeta in tarjetas.tipo_tarjeta%type,
      p_id_usuario   in tarjetas.id_usuario%type,
      p_id_tarifa    in tarjetas.id_tarifa%type
   ) is
   begin
      pc_tarjeta.ad(
         p_id_tarjeta,
         p_saldo,
         p_tipo_tarjeta,
         p_id_usuario,
         p_id_tarifa
      );
   end;

   procedure co_tarjeta is
      v_cur        sys_refcursor;
      v_id         tarjetas.id_tarjeta%type;
      v_saldo      tarjetas.saldo%type;
      v_tipo       tarjetas.tipo_tarjeta%type;
      v_id_usuario tarjetas.id_usuario%type;
      v_id_tarifa  tarjetas.id_tarifa%type;
   begin
      v_cur := pc_tarjeta.co();
      loop
         fetch v_cur into
            v_id,
            v_saldo,
            v_tipo,
            v_id_usuario,
            v_id_tarifa;
         exit when v_cur%notfound;
         dbms_output.put_line(v_id
                              || ' - '
                              || v_tipo
                              || ' - Saldo: ' || v_saldo);
      end loop;
      close v_cur;
   end;

end pc_actor_usuario;
/

-- =====================================================
-- PC_ACTOR_GERENTE
-- =====================================================
create or replace package body pc_actor_gerente as

   procedure ad_ruta (
      p_id_ruta        in rutas.id_ruta%type,
      p_nemonico       in rutas.nemonico%type,
      p_horario        in rutas.horario%type,
      p_dias_operacion in rutas.dias_operacion%type,
      p_id_linea       in rutas.id_linea%type
   ) is
   begin
      pc_ruta.ad(
         p_id_ruta,
         p_nemonico,
         p_horario,
         p_dias_operacion,
         p_id_linea
      );
   end;

   procedure co_ruta is
      v_cur  sys_refcursor;
      v_id   rutas.id_ruta%type;
      v_nem  rutas.nemonico%type;
      v_hor  rutas.horario%type;
      v_dias rutas.dias_operacion%type;
      v_lin  rutas.id_linea%type;
   begin
      v_cur := pc_ruta.co();
      loop
         fetch v_cur into
            v_id,
            v_nem,
            v_hor,
            v_dias,
            v_lin;
         exit when v_cur%notfound;
         dbms_output.put_line(v_id
                              || ' - '
                              || v_nem
                              || ' - ' || v_hor);
      end loop;      close v_cur;
   end;

   procedure mo_ruta (
      p_id_ruta        in rutas.id_ruta%type,
      p_horario        in rutas.horario%type,
      p_dias_operacion in rutas.dias_operacion%type
   ) is
   begin
      pc_ruta.mo(
         p_id_ruta,
         p_horario,
         p_dias_operacion
      );
   end;

   procedure el_ruta (
      p_id_ruta in rutas.id_ruta%type
   ) is
   begin
      pc_ruta.el(p_id_ruta);
   end;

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
   ) is
   begin
      pc_funcionario.ad(
         p_id_funcionario,
         p_nombre_funcionario,
         p_fecha_ingreso,
         p_telefono_funcionario,
         p_lugar_asignado,
         p_horario_entrada,
         p_horario_salida,
         p_tipo_funcionario,
         p_id_departamento
      );
   end;

   procedure co_funcionario is
      v_cur sys_refcursor;
      v_id  funcionarios.id_funcionario%type;
      v_nom funcionarios.nombre_funcionario%type;
      v_fec funcionarios.fecha_ingreso%type;
      v_tel funcionarios.telefono_funcionario%type;
      v_tip funcionarios.tipo_funcionario%type;
      v_dep funcionarios.id_departamento%type;
   begin
      v_cur := pc_funcionario.co();
      loop
         fetch v_cur into
            v_id,
            v_nom,
            v_fec,
            v_tel,
            v_tip,
            v_dep;
         exit when v_cur%notfound;
         dbms_output.put_line(v_id
                              || ' - '
                              || v_nom
                              || ' - ' || v_tip);
      end loop;      close v_cur;
   end;

   procedure mo_funcionario (
      p_id_funcionario       in funcionarios.id_funcionario%type,
      p_nombre_funcionario   in funcionarios.nombre_funcionario%type,
      p_telefono_funcionario in funcionarios.telefono_funcionario%type,
      p_tipo_funcionario     in funcionarios.tipo_funcionario%type
   ) is
   begin
      pc_funcionario.mo(
         p_id_funcionario,
         p_nombre_funcionario,
         p_telefono_funcionario,
         p_tipo_funcionario
      );
   end;

   procedure el_funcionario (
      p_id_funcionario in funcionarios.id_funcionario%type
   ) is
   begin
      pc_funcionario.el(p_id_funcionario);
   end;

   procedure ad_empresa (
      p_nit_empresa    in empresas_operadoras.nit_empresa%type,
      p_nombre_empresa in empresas_operadoras.nombre_empresa%type
   ) is
   begin
      pc_empresa_operadora.ad(
         p_nit_empresa,
         p_nombre_empresa
      );
   end;

   procedure co_empresa is
      v_cur sys_refcursor;
      v_nit empresas_operadoras.nit_empresa%type;
      v_nom empresas_operadoras.nombre_empresa%type;
   begin
      v_cur := pc_empresa_operadora.co();
      loop
         fetch v_cur into
            v_nit,
            v_nom;
         exit when v_cur%notfound;
         dbms_output.put_line(v_nit
                              || ' - ' || v_nom);
      end loop;      close v_cur;
   end;

   procedure mo_empresa (
      p_nit_empresa    in empresas_operadoras.nit_empresa%type,
      p_nombre_empresa in empresas_operadoras.nombre_empresa%type
   ) is
   begin
      pc_empresa_operadora.mo(
         p_nit_empresa,
         p_nombre_empresa
      );
   end;

   procedure el_empresa (
      p_nit_empresa in empresas_operadoras.nit_empresa%type
   ) is
   begin
      pc_empresa_operadora.el(p_nit_empresa);
   end;

   procedure ad_conductor (
      p_id_conductor       in conductores.id_conductor%type,
      p_nombre_conductor   in conductores.nombre_conductor%type,
      p_apellido_conductor in conductores.apellido_conductor%type,
      p_correo             in conductores.correo%type,
      p_id_vehiculo        in conductores.id_vehiculo%type,
      p_nit_empresa        in conductores.nit_empresa%type
   ) is
   begin
      pc_conductor.ad(
         p_id_conductor,
         p_nombre_conductor,
         p_apellido_conductor,
         p_correo,
         p_id_vehiculo,
         p_nit_empresa
      );
   end;

   procedure co_conductor is
      v_cur sys_refcursor;
      v_id  conductores.id_conductor%type;
      v_nom conductores.nombre_conductor%type;
      v_ape conductores.apellido_conductor%type;
      v_cor conductores.correo%type;
      v_veh conductores.id_vehiculo%type;
      v_emp conductores.nit_empresa%type;
   begin
      v_cur := pc_conductor.co();
      loop
         fetch v_cur into
            v_id,
            v_nom,
            v_ape,
            v_cor,
            v_veh,
            v_emp;
         exit when v_cur%notfound;
         dbms_output.put_line(v_id
                              || ' - '
                              || v_nom
                              || ' - ' || v_cor);
      end loop;      close v_cur;
   end;

   procedure mo_conductor (
      p_id_conductor       in conductores.id_conductor%type,
      p_nombre_conductor   in conductores.nombre_conductor%type,
      p_apellido_conductor in conductores.apellido_conductor%type,
      p_correo             in conductores.correo%type
   ) is
   begin
      pc_conductor.mo(
         p_id_conductor,
         p_nombre_conductor,
         p_apellido_conductor,
         p_correo
      );
   end;

   procedure el_conductor (
      p_id_conductor in conductores.id_conductor%type
   ) is
   begin
      pc_conductor.el(p_id_conductor);
   end;

   procedure ad_vehiculo (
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
      pc_vehiculo.ad(
         p_id_vehiculo,
         p_placa_vehiculo,
         p_modelo_vehiculo,
         p_capacidad_max,
         p_estado_vehiculo,
         p_kilometraje,
         p_nit_empresa,
         p_id_mantenimiento
      );
   end;

   procedure co_vehiculo is
      v_cur sys_refcursor;
      v_id  vehiculos.id_vehiculo%type;
      v_pla vehiculos.placa_vehiculo%type;
      v_mod vehiculos.modelo_vehiculo%type;
      v_est vehiculos.estado_vehiculo%type;
      v_km  vehiculos.kilometraje%type;
   begin
      v_cur := pc_vehiculo.co();
      loop
         fetch v_cur into
            v_id,
            v_pla,
            v_mod,
            v_est,
            v_km;
         exit when v_cur%notfound;
         dbms_output.put_line(v_id
                              || ' - '
                              || v_pla
                              || ' - ' || v_est);
      end loop;      close v_cur;
   end;

   procedure mo_vehiculo (
      p_id_vehiculo     in vehiculos.id_vehiculo%type,
      p_estado_vehiculo in vehiculos.estado_vehiculo%type,
      p_kilometraje     in vehiculos.kilometraje%type,
      p_nit_empresa     in vehiculos.nit_empresa%type
   ) is
   begin
      pc_vehiculo.mo(
         p_id_vehiculo,
         p_estado_vehiculo,
         p_kilometraje,
         p_nit_empresa
      );
   end;

   procedure el_vehiculo (
      p_id_vehiculo in vehiculos.id_vehiculo%type
   ) is
   begin
      pc_vehiculo.el(p_id_vehiculo);
   end;

end pc_actor_gerente;
/