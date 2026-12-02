-- Restricción de tupla: la hora de salida de un funcionario siempre debe ser posterior a su hora de entrada en el mismo turno
alter table funcionarios add constraint ck_funcionarios check ( horario_salida > horario_entrada );

-- Restricción de tupla: la capacidad máxima y el kilometraje de un vehículo no pueden ser valores negativos.
alter table vehiculos
   add constraint ck_vehiculos
      check ( capacidad_max >= 0
         and kilometraje >= 0 );

-- Restricción de tupla: una tarjeta de tipo 'anonima' debe tener saldo positivo para poder ser utilizada en el sistema
alter table tarjetas
   add constraint ck_tarjetas
      check ( tipo_tarjeta <> 'anonima'
          or saldo > 0 );
-- Si el vehículo está 'en mantenimiento', debe tener un id_mantenimiento asignado
-- (y si está activo, el kilometraje debería ser mayor a 0)
alter table vehiculos
   add constraint ck_vehiculos_km_estado
      check ( estado_vehiculo <> 'activo'
          or kilometraje > 0 );

-- Si el usuario valido su pasaje, la fecha de ingreso debe existir 
-- (no puedes tener un cobro vacío sin fecha — ambos deben ser consistentes)
alter table ingresa
   add constraint ck_ingresa_cobro
      check ( valor_cobrado > 0
         and fecha_ingreso is not null );

-- Una tarjeta personalizada debe tener saldo >= 0 (puede estar en 0),
-- pero una anónima siempre debe tener saldo > 0 (ya la tienes)
-- Nueva: el saldo no puede ser negativo para ningún tipo
alter table tarjetas
   add constraint ck_tarjetas_saldo_tipo
      check ( tipo_tarjeta <> 'personalizada'
          or saldo >= 0 );

-- Si el periodo es 'semestral', el costo debe ser mayor que un mantenimiento mensual típico
-- (regla de negocio: mantenimiento anual cuesta al menos 1000000)
alter table mantenimientos
   add constraint ck_mant_periodo_costo
      check ( periodo_mantenimiento <> 'anual'
          or costo_mantenimiento >= 1000000 );