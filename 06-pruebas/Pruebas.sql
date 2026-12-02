-- =====================================================
-- HISTORIA 1: Incorporación de una nueva empresa operadora
-- Actores: pc_actor_gerente, pc_actor_conductor
-- =====================================================
begin

   -- Paso 1: El gerente registra la nueva empresa operadora
   -- "MetroBus Norte ingresa al sistema con su NIT oficial"
   pc_actor_gerente.ad_empresa(
      p_nit_empresa    => '555555555-5',
      p_nombre_empresa => 'MetroBus Norte'
   );
   dbms_output.put_line('[OK] Paso 1: Empresa MetroBus Norte registrada');

   -- Paso 2: El gerente consulta las empresas para confirmar el registro
   -- "Se verifica que MetroBus Norte aparece en el listado del sistema"
   dbms_output.put_line('--- Empresas registradas ---');
   pc_actor_gerente.co_empresa;

   -- Paso 3: El gerente registra el primer vehiculo de la empresa
   -- "Se incorpora un bus de alta capacidad modelo 2024"
   pc_actor_gerente.ad_vehiculo(
      p_id_vehiculo      => 501,
      p_placa_vehiculo   => 'MBN501',
      p_modelo_vehiculo  => 2024,
      p_capacidad_max    => 90,
      p_estado_vehiculo  => 'Disponible',
      p_kilometraje      => 0,
      p_nit_empresa      => '555555555-5',
      p_id_mantenimiento => null
   );
   dbms_output.put_line('[OK] Paso 3: Vehiculo 501 registrado');

   -- Paso 4: El gerente registra un conductor y lo asigna al vehiculo 501
   -- "Carlos Ramirez es contratado como conductor titular del bus 501"
   pc_actor_gerente.ad_conductor(
      p_id_conductor       => 401,
      p_nombre_conductor   => 'Carlos',
      p_apellido_conductor => 'Ramirez',
      p_correo             => 'carlos401@metrobus.com',
      p_id_vehiculo        => 501,
      p_nit_empresa        => '555555555-5'
   );
   dbms_output.put_line('[OK] Paso 4: Conductor 401 registrado');

   -- Paso 5: El gerente consulta conductores para confirmar
   -- "Se verifica que Carlos Ramirez aparece vinculado a la empresa"
   dbms_output.put_line('--- Conductores registrados ---');
   pc_actor_gerente.co_conductor;

   -- Paso 6: El conductor registra un segundo vehiculo para su empresa
   -- "El conductor, con permisos para ello, incorpora un bus adicional"
   pc_actor_conductor.ad_vehiculo(
      p_id_vehiculo      => 502,
      p_placa_vehiculo   => 'MBN502',
      p_modelo_vehiculo  => 2022,
      p_capacidad_max    => 60,
      p_estado_vehiculo  => 'Disponible',
      p_kilometraje      => 5000,
      p_nit_empresa      => '555555555-5',
      p_id_mantenimiento => null
   );
   dbms_output.put_line('[OK] Paso 6: Vehiculo 502 registrado por conductor');

   -- Paso 7: El conductor consulta los vehiculos disponibles en el sistema
   -- "El conductor verifica que ambos buses de la empresa aparecen"
   dbms_output.put_line('--- Vehiculos en el sistema ---');
   pc_actor_conductor.co_vehiculo;

   -- Paso 8: El gerente actualiza el correo del conductor
   -- "Carlos cambia su correo a uno corporativo"
   pc_actor_gerente.mo_conductor(
      p_id_conductor       => 401,
      p_nombre_conductor   => 'Carlos',
      p_apellido_conductor => 'Ramirez',
      p_correo             => 'c.ramirez@metrobus.com'
   );
   dbms_output.put_line('[OK] Paso 8: Correo del conductor 401 actualizado');

   -- Paso 9: El gerente actualiza el estado del vehiculo 502 a Operando
   -- "El bus 502 entra en servicio activo tras superar revision tecnica"
   pc_actor_gerente.mo_vehiculo(
      p_id_vehiculo     => 502,
      p_estado_vehiculo => 'Operando',
      p_kilometraje     => 5000,
      p_nit_empresa     => '555555555-5'
   );
   dbms_output.put_line('[OK] Paso 9: Vehiculo 502 puesto en Operando');

   -- Paso 10: El gerente intenta registrar un vehiculo con ID duplicado
   -- "Se intenta registrar el bus 501 de nuevo — el sistema debe rechazarlo"
   begin
      pc_actor_gerente.ad_vehiculo(
         p_id_vehiculo      => 501,
         p_placa_vehiculo   => 'MBN501',
         p_modelo_vehiculo  => 2024,
         p_capacidad_max    => 90,
         p_estado_vehiculo  => 'Disponible',
         p_kilometraje      => 0,
         p_nit_empresa      => '555555555-5',
         p_id_mantenimiento => null
      );
   exception
      when others then
         dbms_output.put_line('[PROTECCION] Paso 10: ' || sqlerrm);
   end;

   -- Paso 11: El gerente consulta vehiculos para confirmar el estado final
   -- "Se verifica que solo existen los dos buses correctos sin duplicados"
   dbms_output.put_line('--- Estado final de vehiculos ---');
   pc_actor_gerente.co_vehiculo;
   commit;
   dbms_output.put_line('========================================');
   dbms_output.put_line('[RESUMEN] Historia 1 completada exitosamente.');
   dbms_output.put_line('========================================');
exception
   when others then
      rollback;
      dbms_output.put_line('[ERROR] ' || sqlerrm);
end;
/

-- =====================================================
-- HISTORIA 2: Un ciudadano accede al sistema
-- Actores: pc_actor_funcionario, pc_actor_usuario
-- =====================================================
begin

   -- Paso 1: El funcionario registra una nueva estacion en la linea 1
   -- "La estacion Portal El Vinculo se incorpora al sistema"
   pc_actor_funcionario.ad_estacion(
      p_id_estacion     => 901,
      p_nombre_estacion => 'Portal EL Vinculo',
      p_estado_estacion => 'Abierta',
      p_id_linea        => 1,
      p_tipo_estacion   => 'Portal'
   );
   dbms_output.put_line('[OK] Paso 1: Estacion 901 registrada');

   -- Paso 2: El funcionario consulta estaciones para confirmar
   -- "Se verifica que Portal Sur Norte aparece en el listado"
   dbms_output.put_line('--- Estaciones registradas ---');
   pc_actor_funcionario.co_estacion;

   -- Paso 3: El funcionario registra un mantenimiento para el vehiculo 1
   -- "El bus 1 entra a revision preventiva programada"
   pc_actor_funcionario.ad_mantenimiento(
      p_id_mantenimiento          => 901,
      p_fecha_mantenimiento       => sysdate,
      p_periodo_mantenimiento     => 'Mensual',
      p_descripcion_mantenimiento => 'Revision preventiva de frenos y motor',
      p_costo_mantenimiento       => 850000,
      p_id_vehiculo               => 1
   );
   dbms_output.put_line('[OK] Paso 3: Mantenimiento 901 registrado para vehiculo 1');

   -- Paso 4: El funcionario consulta mantenimientos para confirmar
   -- "Se verifica el registro del mantenimiento en el sistema"
   dbms_output.put_line('--- Mantenimientos registrados ---');
   pc_actor_funcionario.co_mantenimiento;

   -- Paso 5: El funcionario registra un nuevo usuario ciudadano
   -- "Ana Torres se registra para obtener su tarjeta de transporte"
   pc_actor_funcionario.ad_usuario(
      p_id_usuario => 801,
      p_nombre     => 'Ana',
      p_apellido   => 'Torres'
   );
   dbms_output.put_line('[OK] Paso 5: Usuario 801 registrado');

   -- Paso 6: El funcionario intenta registrar el mismo usuario de nuevo
   -- "El sistema debe rechazar el ID duplicado"
   begin
      pc_actor_funcionario.ad_usuario(
         p_id_usuario => 801,
         p_nombre     => 'Ana',
         p_apellido   => 'Torres'
      );
   exception
      when others then
         dbms_output.put_line('[PROTECCION] Paso 6: ' || sqlerrm);
   end;

   -- Paso 7: El funcionario actualiza el nombre del usuario
   -- "Ana corrige su nombre completo en el sistema"
   pc_actor_funcionario.mo_usuario(
      p_id_usuario => 801,
      p_nombre     => 'Ana Maria',
      p_apellido   => 'Torres'
   );
   dbms_output.put_line('[OK] Paso 7: Usuario 801 modificado');

   -- Paso 8: El funcionario consulta usuarios para confirmar el cambio
   -- "Se verifica que el nombre actualizado aparece correctamente"
   dbms_output.put_line('--- Usuarios registrados ---');
   pc_actor_funcionario.co_usuario;

   -- Paso 9: El usuario registra su tarjeta personal con saldo inicial
   -- "Ana activa su tarjeta de tipo Personal con saldo de $10.000"
   pc_actor_usuario.ad_tarjeta(
      p_id_tarjeta   => 801,
      p_saldo        => 10000,
      p_tipo_tarjeta => 'Personal',
      p_id_usuario   => 801,
      p_id_tarifa    => 1
   );
   dbms_output.put_line('[OK] Paso 9: Tarjeta 801 registrada para usuario 801');

   -- Paso 10: El usuario consulta su tarjeta para verificar el saldo
   -- "Ana verifica que su tarjeta aparece con los datos correctos"
   dbms_output.put_line('--- Tarjetas registradas ---');
   pc_actor_usuario.co_tarjeta;
   commit;
   dbms_output.put_line('========================================');
   dbms_output.put_line('[RESUMEN] Historia 2 completada exitosamente.');
   dbms_output.put_line('========================================');
exception
   when others then
      rollback;
      dbms_output.put_line('[ERROR] ' || sqlerrm);
end;
/