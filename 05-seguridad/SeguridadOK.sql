-- =====================================================
-- SEGURIDADOK: Bloque único — todo o nada
-- Si cualquier paso falla, se revierte TODO
-- =====================================================

begin

   -- -----------------------------------------------
   -- 1. Registrar empresa
   -- -----------------------------------------------
   pc_actor_gerente.ad_empresa(
      p_nit_empresa    => '444444444-4',
      p_nombre_empresa => 'UrbanBus Test'
   );
   dbms_output.put_line('[OK] Paso 1: Empresa registrada');

   -- -----------------------------------------------
   -- 2. Consultar empresas
   -- -----------------------------------------------
   pc_actor_gerente.co_empresa;

   -- -----------------------------------------------
   -- 3. Registrar vehiculo 400
   -- -----------------------------------------------
   pc_actor_gerente.ad_vehiculo(
      p_id_vehiculo      => 400,
      p_placa_vehiculo   => 'NVO400',
      p_modelo_vehiculo  => 2023,
      p_capacidad_max    => 80,
      p_estado_vehiculo  => 'Operando',
      p_kilometraje      => 0,
      p_nit_empresa      => '444444444-4',
      p_id_mantenimiento => null
   );
   dbms_output.put_line('[OK] Paso 3: Vehiculo 400 registrado');

   -- -----------------------------------------------
   -- 4. Consultar vehiculos
   -- -----------------------------------------------
   pc_actor_gerente.co_vehiculo;

   -- -----------------------------------------------
   -- 5. Registrar conductor 300
   -- -----------------------------------------------
   pc_actor_gerente.ad_conductor(
      p_id_conductor       => 300,
      p_nombre_conductor   => 'Luis',
      p_apellido_conductor => 'Garcia',
      p_correo             => 'luis300@gmail.com',
      p_id_vehiculo        => 400,
      p_nit_empresa        => '444444444-4'
   );
   dbms_output.put_line('[OK] Paso 5: Conductor 300 registrado');

   -- -----------------------------------------------
   -- 6. Consultar conductores
   -- -----------------------------------------------
   pc_actor_gerente.co_conductor;

   -- -----------------------------------------------
   -- 7. Modificar conductor 300
   -- -----------------------------------------------
   pc_actor_gerente.mo_conductor(
      p_id_conductor       => 300,
      p_nombre_conductor   => 'Luis Alberto',
      p_apellido_conductor => 'Garcia',
      p_correo             => 'luisalberto300@gmail.com'
   );
   dbms_output.put_line('[OK] Paso 7: Conductor 300 modificado');

   -- -----------------------------------------------
   -- 8. Conductor registra vehiculo 401
   -- -----------------------------------------------
   pc_actor_conductor.ad_vehiculo(
      p_id_vehiculo      => 401,
      p_placa_vehiculo   => 'NVO401',
      p_modelo_vehiculo  => 2021,
      p_capacidad_max    => 60,
      p_estado_vehiculo  => 'Disponible',
      p_kilometraje      => 0,
      p_nit_empresa      => '444444444-4',
      p_id_mantenimiento => null
   );
   dbms_output.put_line('[OK] Paso 8: Vehiculo 401 registrado por conductor');

   -- -----------------------------------------------
   -- 9. Consultar vehiculos
   -- -----------------------------------------------
   pc_actor_conductor.co_vehiculo;

   -- -----------------------------------------------
   -- 10. Funcionario registra usuario 70
   -- -----------------------------------------------
   pc_actor_funcionario.ad_usuario(
      p_id_usuario => 70,
      p_nombre     => 'Maria',
      p_apellido   => 'Lopez'
   );
   dbms_output.put_line('[OK] Paso 10: Usuario 70 registrado');

   -- -----------------------------------------------
   -- 11. Consultar usuarios
   -- -----------------------------------------------
   pc_actor_funcionario.co_usuario;

   -- -----------------------------------------------
   -- 12. Modificar usuario 70
   -- -----------------------------------------------
   pc_actor_funcionario.mo_usuario(
      p_id_usuario => 70,
      p_nombre     => 'Maria Fernanda',
      p_apellido   => 'Lopez'
   );
   dbms_output.put_line('[OK] Paso 12: Usuario 70 modificado');

   -- -----------------------------------------------
   -- 13. Usuario registra tarjeta 20
   -- -----------------------------------------------
   pc_actor_usuario.ad_tarjeta(
      p_id_tarjeta   => 20,
      p_saldo        => 5000,
      p_tipo_tarjeta => 'Personal',
      p_id_usuario   => 70,
      p_id_tarifa    => 1
   );
   dbms_output.put_line('[OK] Paso 13: Tarjeta 20 registrada');

   -- -----------------------------------------------
   -- 14. Consultar tarjetas
   -- -----------------------------------------------
   pc_actor_usuario.co_tarjeta;

   -- -----------------------------------------------
   -- 15. Gerente elimina conductor 300
   -- -----------------------------------------------
   pc_actor_gerente.el_conductor(300);
   dbms_output.put_line('[OK] Paso 15: Conductor 300 eliminado');

   -- -----------------------------------------------
   -- 16. Consultar conductores para confirmar eliminacion
   -- -----------------------------------------------
   pc_actor_gerente.co_conductor;

   -- -----------------------------------------------
   -- Todo exitoso: confirmar cambios
   -- -----------------------------------------------
   commit;
   dbms_output.put_line('========================================');
   dbms_output.put_line('[RESUMEN] Todos los pasos OK. COMMIT realizado.');
   dbms_output.put_line('========================================');
exception
   when others then
      -- Cualquier error en cualquier paso revierte TODO
      rollback;
      dbms_output.put_line('========================================');
      dbms_output.put_line('[ERROR] Fallo en la transaccion: ' || sqlerrm);
      dbms_output.put_line('[RESUMEN] ROLLBACK total. Ningun cambio fue guardado.');
      dbms_output.put_line('========================================');
end;
/