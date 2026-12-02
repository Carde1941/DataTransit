-- ── CK_FUNCIONARIOS (horario_salida > horario_entrada) ──────────────────────
-- Turno diurno normal: salida posterior a entrada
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
) values ( 12,
           'Carlos Perez',
           date '2022-03-15',
           3131234567,
           'Portal Norte',
           '06:00',
           '18:00',
           'Operativo Estacion',
           1 );


-- ── CK_VEHICULOS (capacidad_max >= 0 AND kilometraje >= 0) ──────────────────
-- Vehículo con valores positivos normales
insert into vehiculos (
   id_vehiculo,
   placa_vehiculo,
   modelo_vehiculo,
   capacidad_max,
   estado_vehiculo,
   kilometraje,
   nit_empresa,
   id_mantenimiento
) values ( 10,
           'ABC823',
           2019,
           80,
           'Disponible',
           15000,
           '900999000-5',
           1 );

-- ── CK_VEHICULOS_KM_ESTADO (si activo entonces kilometraje > 0) ─────────────
-- Vehículo 'Fuera de Servicio' puede tener kilometraje = 0 sin problema
insert into vehiculos (
   id_vehiculo,
   placa_vehiculo,
   modelo_vehiculo,
   capacidad_max,
   estado_vehiculo,
   kilometraje,
   nit_empresa,
   id_mantenimiento
) values ( 19,
           'KD001',
           2021,
           80,
           'Fuera de Servicio',
           0,
           '900999000-5',
           1 );


-- Vehículo activo con kilometraje > 0
insert into vehiculos (
   id_vehiculo,
   placa_vehiculo,
   modelo_vehiculo,
   capacidad_max,
   estado_vehiculo,
   kilometraje,
   nit_empresa,
   id_mantenimiento
) values ( 42,
           'ZM002',
           2021,
           80,
           'Operando',
           5000,
           '900999000-5',
           1 );


-- ── CK_MANTENIMIENTOS (descripcion IS NULL OR costo > 0) ────────────────────
-- Con descripción y costo mayor a cero
insert into mantenimientos (
   id_mantenimiento,
   fecha_mantenimiento,
   periodo_mantenimiento,
   descripcion_mantenimiento,
   costo_mantenimiento
) values ( 27,
           date '2026-11-04',
           'mensual',
           'Cambio de aceite y filtros',
           350000 );

-- Sin descripción, costo puede ser 0
insert into mantenimientos (
   id_mantenimiento,
   fecha_mantenimiento,
   periodo_mantenimiento,
   descripcion_mantenimiento,
   costo_mantenimiento
) values ( 21,
           date '2026-11-04',
           'semestral',
           null,
           0 );


-- ── CK_MANT_PERIODO_COSTO (si anual entonces costo >= 1000000) ──────────────
-- Mantenimiento mensual con costo bajo: la restricción no aplica
insert into mantenimientos (
   id_mantenimiento,
   fecha_mantenimiento,
   periodo_mantenimiento,
   descripcion_mantenimiento,
   costo_mantenimiento
) values ( 31,
           date '2026-12-01',
           'mensual',
           'Revision de frenos',
           200000 );

-- Mantenimiento anual con costo >= 1000000
insert into mantenimientos (
   id_mantenimiento,
   fecha_mantenimiento,
   periodo_mantenimiento,
   descripcion_mantenimiento,
   costo_mantenimiento
) values ( 41,
           date '2026-12-01',
           'anual',
           'Revision general completa',
           1500000 );


-- ── CK_TARJETAS (si anonima entonces saldo > 0) ──────────────────────────────
-- Tarjeta anónima con saldo positivo
insert into tarjetas (
   id_tarjeta,
   saldo,
   tipo_tarjeta,
   id_usuario,
   id_tarifa
) values ( 6,
           5000,
           'anonima',
           20,
           1 );


-- ── CK_TARJETAS_SALDO_TIPO (si personalizada entonces saldo >= 0) ────────────
-- Tarjeta personalizada con saldo en cero: permitido
insert into tarjetas (
   id_tarjeta,
   saldo,
   tipo_tarjeta,
   id_usuario,
   id_tarifa
) values ( 7,
           0,
           'personalizada',
           30,
           2 );

-- Tarjeta personalizada con saldo positivo
insert into tarjetas (
   id_tarjeta,
   saldo,
   tipo_tarjeta,
   id_usuario,
   id_tarifa
) values ( 8,
           10000,
           'personalizada',
           40,
           3 );


-- ── CK_INGRESA_COBRO (valor_cobrado > 0 AND fecha_ingreso IS NOT NULL) ───────
-- Ingreso válido con cobro positivo y fecha presente
insert into ingresa (
   id_estacion,
   id_usuario,
   fecha_ingreso,
   valor_cobrado
) values ( 4,
           10,
           date '2026-05-01',
           2950 );