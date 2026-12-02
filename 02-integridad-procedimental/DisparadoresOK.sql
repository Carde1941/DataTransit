-- =====================================================
-- PRUEBAS DE DISPARADORES — BLOQUE UNICO
-- =====================================================
begin

   -- -----------------------------------------------
   -- EMPRESA BASE
   -- -----------------------------------------------
   insert into empresas_operadoras (
      nit_empresa,
      nombre_empresa
   ) values ( '111111111-1',
              'Empresa Test OK' );
   dbms_output.put_line('[OK] Empresa base registrada');

   -- -----------------------------------------------
   -- VEHICULOS
   -- -----------------------------------------------

   -- TR_VEHICULOS_MODELO_BI: modelo 2022 -> valido
   insert into vehiculos (
      id_vehiculo,
      placa_vehiculo,
      modelo_vehiculo,
      capacidad_max,
      estado_vehiculo,
      kilometraje,
      nit_empresa
   ) values ( 101,
              'TST001',
              2022,
              60,
              'Disponible',
              0,
              '111111111-1' );
   dbms_output.put_line('[OK] Vehiculo 101 insertado (modelo valido)');

   -- TR_VEHICULOS_MODELO_BI: modelo exactamente 2000 -> valido
   insert into vehiculos (
      id_vehiculo,
      placa_vehiculo,
      modelo_vehiculo,
      capacidad_max,
      estado_vehiculo,
      kilometraje,
      nit_empresa
   ) values ( 102,
              'TST002',
              2000,
              45,
              'Disponible',
              0,
              '111111111-1' );
   dbms_output.put_line('[OK] Vehiculo 102 insertado (modelo = 2000, limite valido)');

   -- TR_VEHICULOS_MODELO_BI: modelo 1999 -> DEBE FALLAR
   begin
      insert into vehiculos (
         id_vehiculo,
         placa_vehiculo,
         modelo_vehiculo,
         capacidad_max,
         estado_vehiculo,
         kilometraje,
         nit_empresa
      ) values ( 103,
                 'TST003',
                 1999,
                 45,
                 'Disponible',
                 0,
                 '111111111-1' );
      dbms_output.put_line('[ERROR] Debio rechazar modelo 1999');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Modelo 1999 rechazado: ' || sqlerrm);
   end;

   -- TR_VEHICULOS_BU: modificar estado y kilometraje -> valido
   update vehiculos
      set estado_vehiculo = 'En Mantenimiento',
          kilometraje = 5000
    where id_vehiculo = 101;
   dbms_output.put_line('[OK] Vehiculo 101 actualizado (estado y km)');

   -- TR_VEHICULOS_BU: cambiar placa -> DEBE FALLAR
   begin
      update vehiculos
         set
         placa_vehiculo = 'NUEVA01'
       where id_vehiculo = 101;
      dbms_output.put_line('[ERROR] Debio rechazar cambio de placa');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Cambio de placa rechazado: ' || sqlerrm);
   end;

   -- TR_VEHICULOS_KILOMETRAJE_BU: kilometraje menor al actual -> DEBE FALLAR
   begin
      update vehiculos
         set
         kilometraje = 100
       where id_vehiculo = 101;
      dbms_output.put_line('[ERROR] Debio rechazar km menor');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Km menor rechazado: ' || sqlerrm);
   end;

   -- -----------------------------------------------
   -- TARJETAS Y RECARGAS
   -- -----------------------------------------------

   -- TR_TARJETAS_BI: usuario 4, tipo nuevo -> valido
   insert into tarjetas (
      id_tarjeta,
      saldo,
      tipo_tarjeta,
      id_usuario
   ) values ( 101,
              5000,
              'Plus',
              4 );
   dbms_output.put_line('[OK] Tarjeta 101 registrada para usuario 4');

   -- TR_TARJETAS_BI: mismo usuario, mismo tipo -> DEBE FALLAR
   begin
      insert into tarjetas (
         id_tarjeta,
         saldo,
         tipo_tarjeta,
         id_usuario
      ) values ( 102,
                 3000,
                 'Plus',
                 4 );
      dbms_output.put_line('[ERROR] Debio rechazar tarjeta duplicada');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Tarjeta duplicada rechazada: ' || sqlerrm);
   end;

   -- TR_RECARGAS_BI + TR_RECARGAS_AI: monto valido, saldo debe aumentar
   insert into recargas (
      id_recarga,
      id_tarjeta,
      monto
   ) values ( 101,
              1,
              15000 );
   dbms_output.put_line('[OK] Recarga 101 registrada');
   declare
      v_saldo tarjetas.saldo%type;
   begin
      select saldo
        into v_saldo
        from tarjetas
       where id_tarjeta = 1;
      dbms_output.put_line('[OK] Saldo actualizado en tarjeta 1: ' || v_saldo);
   end;

   -- TR_RECARGAS_BI: monto negativo -> DEBE FALLAR
   begin
      insert into recargas (
         id_recarga,
         id_tarjeta,
         monto
      ) values ( 102,
                 1,
                 - 500 );
      dbms_output.put_line('[ERROR] Debio rechazar monto negativo');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Monto negativo rechazado: ' || sqlerrm);
   end;

   -- TRG_USUARIOS_BU: modificar nombre -> valido
   update usuarios
      set nombre = 'Carolina',
          apellido = 'Mendez'
    where id_usuario = 4;
   dbms_output.put_line('[OK] Usuario 4 modificado');

   -- TRG_USUARIOS_BU: cambiar id_usuario -> DEBE FALLAR
   begin
      update usuarios
         set
         id_usuario = 9999
       where id_usuario = 4;
      dbms_output.put_line('[ERROR] Debio rechazar cambio de ID usuario');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Cambio de ID usuario rechazado: ' || sqlerrm);
   end;

   -- -----------------------------------------------
   -- LINEAS, ESTACIONES, MANTENIMIENTOS, TARIFAS
   -- -----------------------------------------------

   insert into lineas (
      id_linea,
      nombre_linea,
      estacion_linea
   ) values ( 1,
              'Linea A',
              'S' );
   dbms_output.put_line('[OK] Linea base registrada');

   -- TR_ESTACIONES_BI: linea existente -> valido
   insert into estaciones (
      id_estacion,
      nombre_estacion,
      estado_estacion,
      id_linea,
      tipo_estacion
   ) values ( 101,
              'Portal Norte',
              'Activa',
              1,
              'Portal' );
   dbms_output.put_line('[OK] Estacion 101 registrada');

   -- TR_ESTACIONES_BI: linea inexistente -> DEBE FALLAR
   begin
      insert into estaciones (
         id_estacion,
         nombre_estacion,
         estado_estacion,
         id_linea,
         tipo_estacion
      ) values ( 102,
                 'Estacion X',
                 'Activa',
                 9999,
                 'Intermedia' );
      dbms_output.put_line('[ERROR] Debio rechazar linea inexistente');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Linea inexistente rechazada: ' || sqlerrm);
   end;

   -- TR_ESTACIONES_BU: modificar nombre y estado -> valido
   update estaciones
      set nombre_estacion = 'Portal Norte Nuevo',
          estado_estacion = 'Mantenimiento'
    where id_estacion = 101;
   dbms_output.put_line('[OK] Estacion 101 modificada');

   -- TR_ESTACIONES_BU: cambiar tipo -> DEBE FALLAR
   begin
      update estaciones
         set
         tipo_estacion = 'Intermedia'
       where id_estacion = 101;
      dbms_output.put_line('[ERROR] Debio rechazar cambio de tipo');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Cambio de tipo rechazado: ' || sqlerrm);
   end;

   -- TR_MANTENIMIENTOS_BI: fecha automatica -> valido
   insert into mantenimientos (
      id_mantenimiento,
      periodo_mantenimiento,
      descripcion_mantenimiento,
      costo_mantenimiento
   ) values ( 101,
              'Mensual',
              'Cambio de aceite',
              200000 );
   dbms_output.put_line('[OK] Mantenimiento 101 registrado');

   -- TR_MANTENIMIENTOS_BU: modificar descripcion -> valido
   update mantenimientos
      set
      descripcion_mantenimiento = 'Cambio de aceite y filtros'
    where id_mantenimiento = 101;
   dbms_output.put_line('[OK] Mantenimiento 101 descripcion actualizada');

   -- TR_MANTENIMIENTOS_BU: modificar costo -> DEBE FALLAR
   begin
      update mantenimientos
         set
         costo_mantenimiento = 999999
       where id_mantenimiento = 101;
      dbms_output.put_line('[ERROR] Debio rechazar cambio de costo');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Cambio de costo rechazado: ' || sqlerrm);
   end;

   -- TR_TARIFAS_BI: valor valido -> valido
   insert into tarifas (
      id_tarifa,
      valor_tarjeta
   ) values ( 101,
              3200 );
   dbms_output.put_line('[OK] Tarifa 101 registrada');

   -- TR_TARIFAS_BI: valor = 0 -> DEBE FALLAR
   begin
      insert into tarifas (
         id_tarifa,
         valor_tarjeta
      ) values ( 102,
                 0 );
      dbms_output.put_line('[ERROR] Debio rechazar valor cero');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Valor cero rechazado: ' || sqlerrm);
   end;

   -- TR_TARIFAS_BU: modificar valor -> valido
   update tarifas
      set
      valor_tarjeta = 3500
    where id_tarifa = 101;
   dbms_output.put_line('[OK] Tarifa 101 valor actualizado');

   -- TR_TARIFAS_BD: tarifa en uso -> DEBE FALLAR
   begin
      delete from tarifas
       where id_tarifa = 1;
      dbms_output.put_line('[ERROR] Debio rechazar eliminar tarifa en uso');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Eliminar tarifa en uso rechazado: ' || sqlerrm);
   end;

   -- -----------------------------------------------
   -- CONDUCTORES
   -- -----------------------------------------------

   insert into vehiculos (
      id_vehiculo,
      placa_vehiculo,
      modelo_vehiculo,
      capacidad_max,
      estado_vehiculo,
      kilometraje,
      nit_empresa
   ) values ( 301,
              'VEH301',
              2020,
              50,
              'Disponible',
              1000,
              '111111111-1' );

   -- TR_CONDUCTORES_BI: datos completos -> valido
   insert into conductores (
      id_conductor,
      nombre_conductor,
      apellido_conductor,
      correo,
      id_vehiculo,
      nit_empresa
   ) values ( 101,
              'Carlos',
              'Perez',
              'carlos@test.com',
              301,
              '111111111-1' );
   dbms_output.put_line('[OK] Conductor 101 registrado');

   -- TR_CONDUCTORES_UNICO_BI: vehiculo ya asignado -> DEBE FALLAR
   begin
      insert into conductores (
         id_conductor,
         nombre_conductor,
         apellido_conductor,
         correo,
         id_vehiculo,
         nit_empresa
      ) values ( 102,
                 'Juan',
                 'Lopez',
                 'juan@test.com',
                 301,
                 '111111111-1' );
      dbms_output.put_line('[ERROR] Debio rechazar vehiculo duplicado');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Vehiculo ya asignado rechazado: ' || sqlerrm);
   end;

   -- TR_CONDUCTORES_BU: modificar nombre -> valido
   update conductores
      set
      nombre_conductor = 'Carlos Andres'
    where id_conductor = 101;
   dbms_output.put_line('[OK] Conductor 101 modificado');

   -- TR_CONDUCTORES_BU: cambiar id -> DEBE FALLAR
   begin
      update conductores
         set
         id_conductor = 9999
       where id_conductor = 101;
      dbms_output.put_line('[ERROR] Debio rechazar cambio de ID conductor');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Cambio de ID conductor rechazado: ' || sqlerrm);
   end;

   -- -----------------------------------------------
   -- FUNCIONARIOS Y RUTAS
   -- -----------------------------------------------

   insert into departamentos (
      id_departamento,
      nombre_departamento,
      funcion,
      id_funcionario
   ) values ( 1,
              'Operaciones',
              'Control operativo',
              null );

   -- TR_FUNCIONARIOS_BI: departamento existente -> valido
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
   ) values ( 101,
              'Luis',
              sysdate,
              300123456,
              'Portal Norte',
              '06:00',
              '14:00',
              'Supervisor',
              1 );
   dbms_output.put_line('[OK] Funcionario 101 registrado');

   -- TR_FUNCIONARIOS_BI: departamento inexistente -> DEBE FALLAR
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
      ) values ( 102,
                 'Pedro',
                 sysdate,
                 300999888,
                 'Portal Sur',
                 '14:00',
                 '22:00',
                 'Operador',
                 9999 );
      dbms_output.put_line('[ERROR] Debio rechazar departamento inexistente');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Departamento inexistente rechazado: ' || sqlerrm);
   end;

   -- TR_FUNCIONARIOS_BU: modificar tipo -> valido
   update funcionarios
      set
      tipo_funcionario = 'Administrador'
    where id_funcionario = 101;
   dbms_output.put_line('[OK] Funcionario 101 tipo actualizado');

   -- TR_FUNCIONARIOS_BU: cambiar fecha_ingreso -> DEBE FALLAR
   begin
      update funcionarios
         set
         fecha_ingreso = sysdate - 365
       where id_funcionario = 101;
      dbms_output.put_line('[ERROR] Debio rechazar cambio de fecha ingreso');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Cambio de fecha ingreso rechazado: ' || sqlerrm);
   end;

   -- TR_RUTAS_BI: linea existente -> valido
   insert into rutas (
      id_ruta,
      nemonico,
      horario,
      dias_operacion,
      id_linea
   ) values ( 101,
              'B74',
              '05:00 - 22:00',
              'Lunes-Sabado',
              1 );
   dbms_output.put_line('[OK] Ruta 101 registrada');

   -- TR_RUTAS_BI: linea inexistente -> DEBE FALLAR
   begin
      insert into rutas (
         id_ruta,
         nemonico,
         horario,
         dias_operacion,
         id_linea
      ) values ( 102,
                 'C99',
                 '06:00 - 23:00',
                 'Todos',
                 9999 );
      dbms_output.put_line('[ERROR] Debio rechazar linea inexistente en ruta');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Linea inexistente en ruta rechazada: ' || sqlerrm);
   end;

   -- TR_RUTAS_BU: modificar horario -> valido
   update rutas
      set horario = '05:00 - 23:00',
          dias_operacion = 'Todos'
    where id_ruta = 101;
   dbms_output.put_line('[OK] Ruta 101 horario actualizado');

   -- TR_RUTAS_BU: cambiar nemonico -> DEBE FALLAR
   begin
      update rutas
         set
         nemonico = 'Z99'
       where id_ruta = 101;
      dbms_output.put_line('[ERROR] Debio rechazar cambio de nemonico');
   exception
      when others then
         dbms_output.put_line('[PROTECCION OK] Cambio de nemonico rechazado: ' || sqlerrm);
   end;

   commit;
   dbms_output.put_line('========================================');
   dbms_output.put_line('[RESUMEN] Todas las pruebas completadas.');
   dbms_output.put_line('========================================');
exception
   when others then
      rollback;
      dbms_output.put_line('========================================');
      dbms_output.put_line('[ERROR INESPERADO] ' || sqlerrm);
      dbms_output.put_line('[RESUMEN] ROLLBACK total.');
      dbms_output.put_line('========================================');
end;
/