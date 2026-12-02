-- Viola CK_funcionarios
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
) values ( 99,
           'Ana Torres',
           date '2023-07-01',
           3209876543,
           'Portal Sur',
           timestamp '2024-01-01 18:00:00',
           timestamp '2024-01-01 06:00:00',
           'Administrativo',
           1 );

-- Viola CK_vehiculos
insert into vehiculos (
   id_vehiculo,
   placa_vehiculo,
   modelo_vehiculo,
   capacidad_max,
   estado_vehiculo,
   kilometraje,
   nit_empresa
) values ( 99,
           'XYZ999',
           2020,
           80,
           'Disponible',
           - 500,
           '900333444-2' );

-- Viola CK_vehiculos
insert into vehiculos (
   id_vehiculo,
   placa_vehiculo,
   modelo_vehiculo,
   capacidad_max,
   estado_vehiculo,
   kilometraje,
   nit_empresa
) values ( 100,
           'DEF456',
           2021,
           - 1,
           'Disponible',
           0,
           '900333444-2' );

-- Viola CK_mantenimientos
insert into mantenimientos (
   id_mantenimiento,
   fecha_mantenimiento,
   periodo_mantenimiento,
   descripcion_mantenimiento,
   costo_mantenimiento,
   id_vehiculo
) values ( 99,
           date '2026-11-05',
           'mensual',
           'Revision de frenos',
           0,
           1 );

-- Viola CK_tarjetas
insert into tarjetas (
   id_tarjeta,
   saldo,
   tipo_tarjeta,
   id_usuario
) values ( 99,
           0,
           'anonima',
           1 );