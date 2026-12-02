-- =============================================================
-- PRUEBAS DE PAQUETES CRUD - SISTEMA TRANSMISIÓN / TRANSMILENIO
-- =============================================================
begin
   dbms_output.put_line('=== INICIO DE PRUEBAS ===');
end;
/


-- =============================================================
-- 1. PC_EMPRESA_OPERADORA
-- =============================================================

begin
   pc_empresa_operadora.ad(
      '800111222-9',
      'Transporte Prueba'
   );
   dbms_output.put_line('[OK] Empresa insertada: 800111222-9');
end;
/

begin
   pc_empresa_operadora.mo(
      '800111222-9',
      'Transporte Prueba Editado'
   );
   dbms_output.put_line('[OK] Empresa modificada');
end;
/

declare
   v_cur    sys_refcursor;
   v_nit    empresas_operadoras.nit_empresa%type;
   v_nombre empresas_operadoras.nombre_empresa%type;
begin
   v_cur := pc_empresa_operadora.co();
   loop
      fetch v_cur into
         v_nit,
         v_nombre;
      exit when v_cur%notfound;
      dbms_output.put_line('[CO] '
                           || v_nit
                           || ' - ' || v_nombre);
   end loop;
   close v_cur;
end;
/

begin
   pc_empresa_operadora.el('800111222-9');
   dbms_output.put_line('[OK] Empresa eliminada');
end;
/


-- =============================================================
-- 2. PC_VEHICULO
-- Usamos mantenimiento existente (id=1) para evitar crear/eliminar
-- mantenimientos que causan tabla mutante.
-- =============================================================

begin
   pc_vehiculo.ad(
      p_id_vehiculo      => 900,
      p_placa_vehiculo   => 'XYZ999',
      p_modelo_vehiculo  => 2020,
      p_capacidad_max    => 40,
      p_estado_vehiculo  => 'Disponible',
      p_kilometraje      => 0,
      p_nit_empresa      => '111111111-1',
      p_id_mantenimiento => 1          -- mantenimiento preexistente en BD
   );
   dbms_output.put_line('[OK] Vehículo 900 insertado');
end;
/

begin
   pc_vehiculo.mo(
      p_id_vehiculo     => 900,
      p_estado_vehiculo => 'Operando',
      p_kilometraje     => 5000,
      p_nit_empresa     => '111111111-1'
   );
   dbms_output.put_line('[OK] Vehículo 900 modificado');
end;
/

declare
   v_cur    sys_refcursor;
   v_id     vehiculos.id_vehiculo%type;
   v_placa  vehiculos.placa_vehiculo%type;
   v_modelo vehiculos.modelo_vehiculo%type;
   v_estado vehiculos.estado_vehiculo%type;
   v_km     vehiculos.kilometraje%type;
begin
   v_cur := pc_vehiculo.co();
   loop
      fetch v_cur into
         v_id,
         v_placa,
         v_modelo,
         v_estado,
         v_km;
      exit when v_cur%notfound;
      dbms_output.put_line('[CO] '
                           || v_id
                           || ' - '
                           || v_placa
                           || ' - '
                           || v_estado
                           || ' - '
                           || v_km || ' km');
   end loop;
   close v_cur;
end;
/

begin
   pc_vehiculo.el(900);
   dbms_output.put_line('[OK] Vehículo 900 eliminado');
end;
/


-- =============================================================
-- 3. PC_MANTENIMIENTO
-- Para la prueba de el(), usar un ID nuevo sin vehículo asociado
-- en ningún momento (ni presente ni pasado en esta sesión).
-- =============================================================

begin
   pc_mantenimiento.ad(
      p_id_mantenimiento          => 300,
      p_fecha_mantemiento         => sysdate,
      p_periodo_mantenimiento     => 'Mensual',
      p_descripcion_mantenimiento => 'Revisión general',
      p_costo_mantenimiento       => 250000,
      p_id_vehiculo               => null
   );
   dbms_output.put_line('[OK] Mantenimiento 300 insertado');
end;
/

begin
   pc_mantenimiento.mo(
      p_id_mantenimiento          => 300,
      p_descripcion_mantenimiento => 'Cambio de aceite y frenos',
      p_costo_mantenimiento       => 250000
   );
   dbms_output.put_line('[OK] Mantenimiento 300 modificado');
end;
/

declare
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
      dbms_output.put_line('[CO] '
                           || v_id
                           || ' - '
                           || v_periodo
                           || ' - ' || v_costo);
   end loop;
   close v_cur;
end;
/

-- Nunca tuvo vehículo → trigger no muta
begin
   pc_mantenimiento.el(300);
   dbms_output.put_line('[OK] Mantenimiento 300 eliminado');
end;
/


-- =============================================================
-- 4. PC_USUARIO
-- =============================================================

begin
   pc_usuario.mo(
      10,
      'NombreEditado',
      'ApellidoEditado'
   );
   dbms_output.put_line('[OK] Usuario 10 modificado');
end;
/

declare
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
      dbms_output.put_line('[CO] '
                           || v_id
                           || ' - '
                           || v_nombre
                           || ' ' || v_apellido);
   end loop;
   close v_cur;
end;
/


-- =============================================================
-- 5. PC_TARJETA
-- =============================================================

begin
   pc_tarjeta.ad(
      p_id_tarjeta   => 100,
      p_saldo        => 5000,
      p_tipo_tarjeta => 'Plus',
      p_id_usuario   => 10,
      p_id_tarifa    => 1
   );
   dbms_output.put_line('[OK] Tarjeta 100 insertada');
end;
/

begin
   pc_tarjeta.mo(
      100,
      10000,
      'Plus Especial'
   );
   dbms_output.put_line('[OK] Tarjeta 100 modificada');
end;
/

declare
   v_cur     sys_refcursor;
   v_id      tarjetas.id_tarjeta%type;
   v_saldo   tarjetas.saldo%type;
   v_tipo    tarjetas.tipo_tarjeta%type;
   v_usuario tarjetas.id_usuario%type;
   v_tarifa  tarjetas.id_tarifa%type;
begin
   v_cur := pc_tarjeta.co();
   loop
      fetch v_cur into
         v_id,
         v_saldo,
         v_tipo,
         v_usuario,
         v_tarifa;
      exit when v_cur%notfound;
      dbms_output.put_line('[CO] '
                           || v_id
                           || ' - '
                           || v_tipo
                           || ' - ' || v_saldo);
   end loop;
   close v_cur;
end;
/

begin
   pc_tarjeta.el(100);
   dbms_output.put_line('[OK] Tarjeta 100 eliminada');
end;
/


-- =============================================================
-- 6. PC_ESTACION
-- =============================================================

begin
   pc_estacion.ad(
      p_id_estacion     => 100,
      p_nombre_estacion => 'Estacion Prueba Central',
      p_estado_estacion => 'Abierta',
      p_id_linea        => 1,
      p_tipo_estacion   => 'Portal'
   );
   dbms_output.put_line('[OK] Estación 100 insertada');
end;
/

begin
   pc_estacion.mo(
      100,
      'Estacion Prueba Actualizada',
      'En Mantenimiento'
   );
   dbms_output.put_line('[OK] Estación 100 modificada');
end;
/

declare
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
      dbms_output.put_line('[CO] '
                           || v_id
                           || ' - '
                           || v_nombre
                           || ' - ' || v_estado);
   end loop;
   close v_cur;
end;
/

begin
   pc_estacion.el(100);
   dbms_output.put_line('[OK] Estación 100 eliminada');
end;
/


-- =============================================================
-- 7. PC_RUTA
-- =============================================================

begin
   pc_ruta.ad(
      p_id_ruta        => 100,
      p_nemonico       => 'B12',
      p_horario        => '06:00-22:00',
      p_dias_operacion => 'Lunes-Viernes',
      p_id_linea       => 1
   );
   dbms_output.put_line('[OK] Ruta 100 insertada');
end;
/

begin
   pc_ruta.mo(
      100,
      '05:00-23:00',
      'Todos los días'
   );
   dbms_output.put_line('[OK] Ruta 100 modificada');
end;
/

declare
   v_cur      sys_refcursor;
   v_id       rutas.id_ruta%type;
   v_nemonico rutas.nemonico%type;
   v_horario  rutas.horario%type;
   v_dias     rutas.dias_operacion%type;
   v_linea    rutas.id_linea%type;
begin
   v_cur := pc_ruta.co();
   loop
      fetch v_cur into
         v_id,
         v_nemonico,
         v_horario,
         v_dias,
         v_linea;
      exit when v_cur%notfound;
      dbms_output.put_line('[CO] '
                           || v_id
                           || ' - '
                           || v_nemonico
                           || ' - ' || v_horario);
   end loop;
   close v_cur;
end;
/

begin
   pc_ruta.el(100);
   dbms_output.put_line('[OK] Ruta 100 eliminada');
end;
/

-- =============================================================
-- 8. PC_CONDUCTOR
-- =============================================================

-- 1. Insertar conductor (vehículo 999 debe estar libre)
begin
   pc_conductor.ad(
      p_id_conductor       => 154,
      p_nombre_conductor   => 'Carlos',
      p_apellido_conductor => 'Perez',
      p_correo             => 'carlos89@gmail.com',
      p_id_vehiculo        => 999,
      p_nit_empresa        => '111111111-1'
   );
   dbms_output.put_line('[OK] Conductor 154 insertado');
end;
/

-- 2. Modificar (correo distinto al de conductor 100)
begin
   pc_conductor.mo(
      154,
      'Juan',
      'Perez',
      'juan154@gmail.com'   -- juan@gmail.com ya existe en conductor 100
   );
   dbms_output.put_line('[OK] Conductor 154 modificado');
end;
/

-- 3. Consultar
declare
   v_cur      sys_refcursor;
   v_id       conductores.id_conductor%type;
   v_nombre   conductores.nombre_conductor%type;
   v_apellido conductores.apellido_conductor%type;
   v_correo   conductores.correo%type;
   v_vehiculo conductores.id_vehiculo%type;
   v_empresa  conductores.nit_empresa%type;
begin
   v_cur := pc_conductor.co();
   loop
      fetch v_cur into
         v_id,
         v_nombre,
         v_apellido,
         v_correo,
         v_vehiculo,
         v_empresa;
      exit when v_cur%notfound;
      dbms_output.put_line('[CO] '
                           || v_id
                           || ' - '
                           || v_nombre
                           || ' - ' || v_correo);
   end loop;
   close v_cur;
end;
/

-- 4. Liberar rutas del vehículo del conductor 154
declare
   v_id_vehiculo conductores.id_vehiculo%type;
begin
   select id_vehiculo
     into v_id_vehiculo
     from conductores
    where id_conductor = 154;

   delete from realiza
    where id_vehiculo = v_id_vehiculo;
   commit;
   dbms_output.put_line('[OK] Rutas liberadas del conductor 154');
end;
/

-- 5. Eliminar conductor 154
begin
   pc_conductor.el(154);
   dbms_output.put_line('[OK] Conductor 154 eliminado');
end;
/


-- =============================================================
-- 9. PC_FUNCIONARIO
-- =============================================================

begin
   pc_funcionario.ad(
      p_id_funcionario       => 100,
      p_nombre_funcionario   => 'Carlos Ramirez',
      p_fecha_ingreso        => sysdate,
      p_telefono_funcionario => 300123456,
      p_lugar_asignado       => 'Portal Norte',
      p_horario_entrada      => '06:00',
      p_horario_salida       => '14:00',
      p_tipo_funcionario     => 'Operativo Estacion',
      p_id_departamento      => 1
   );
   dbms_output.put_line('[OK] Funcionario 100 insertado');
end;
/

begin
   pc_funcionario.mo(
      100,
      'Carlos Rojas',
      311222333,
      'Administrativo'
   );
   dbms_output.put_line('[OK] Funcionario 100 modificado');
end;
/

declare
   v_cur      sys_refcursor;
   v_id       funcionarios.id_funcionario%type;
   v_nombre   funcionarios.nombre_funcionario%type;
   v_fecha    funcionarios.fecha_ingreso%type;
   v_telefono funcionarios.telefono_funcionario%type;
   v_tipo     funcionarios.tipo_funcionario%type;
   v_dpto     funcionarios.id_departamento%type;
begin
   v_cur := pc_funcionario.co();
   loop
      fetch v_cur into
         v_id,
         v_nombre,
         v_fecha,
         v_telefono,
         v_tipo,
         v_dpto;
      exit when v_cur%notfound;
      dbms_output.put_line('[CO] '
                           || v_id
                           || ' - '
                           || v_nombre
                           || ' - ' || v_tipo);
   end loop;
   close v_cur;
end;
/

begin
   pc_funcionario.el(100);
   dbms_output.put_line('[OK] Funcionario 100 eliminado');
end;
/


-- =============================================================
-- FIN DE PRUEBAS
-- =============================================================
begin
   dbms_output.put_line('=== FIN DE PRUEBAS ===');
end;
/