-- CASO 1: ON DELETE CASCADE -> mantenimientos hacia vehiculos
-- Al eliminar el vehiculo 4, sus mantenimientos se eliminan automaticamente
-- Primero insertamos un mantenimiento para el vehiculo 4
insert into mantenimientos (
   id_mantenimiento,
   fecha_mantenimiento,
   periodo_mantenimiento,
   descripcion_mantenimiento,
   costo_mantenimiento,
   id_vehiculo
) values ( 10,
           date '2024-05-01',
           'mensual',
           'Cambio de llantas',
           500000,
           4 );

-- Verificamos que existe
select *
  from mantenimientos
 where id_vehiculo = 4;

-- Eliminamos el vehiculo padre
delete from vehiculos
 where id_vehiculo = 4;

-- El mantenimiento debe haber desaparecido automaticamente
select *
  from mantenimientos
 where id_vehiculo = 4;


-- CASO 2: ON DELETE CASCADE -> zonales/alimentadores/troncales hacia vehiculos
-- Al eliminar el vehiculo 3, su herencia se elimina automaticamente
-- Primero insertamos una herencia para el vehiculo 3
insert into zonales (
   id_vehiculo,
   tipo_zonal
) values ( 10,
           'Urbano' );

-- Verificamos que existe
select *
  from zonales
 where id_vehiculo = 10;

-- Eliminamos el vehiculo padre
delete from vehiculos
 where id_vehiculo = 10;

-- La herencia debe haber desaparecido automaticamente
select *
  from zonales
 where id_vehiculo = 10;


-- CASO 3: ON DELETE CASCADE → ingresa hacia usuarios
-- Al eliminar el usuario 2, sus registros de ingreso se eliminan automaticamente
-- Primero insertamos un registro de ingreso para el usuario 2
insert into ingresa (
   id_estacion,
   id_usuario,
   fecha_ingreso,
   valor_cobrado
) values ( 3,
           2,
           date '2024-06-15',
           2950 );

-- Verificamos que existe
select *
  from ingresa
 where id_usuario = 2;

-- Eliminamos el usuario padre
delete from usuarios
 where id_usuario = 2;

-- Los registros de ingreso deben haber desaparecido automaticamente
select *
  from ingresa
 where id_usuario = 2;


-- CASO 4: ON DELETE CASCADE → ingresa hacia estaciones
-- Al eliminar la estacion 1, sus registros de ingreso se eliminan automaticamente
-- Insertamos registro de ingreso para usuario 3
insert into ingresa (
   id_estacion,
   id_usuario,
   fecha_ingreso,
   valor_cobrado
) values ( 2,
           3,
           date '2024-06-15',
           2950 );

-- Verificamos que existe
select *
  from ingresa
 where id_usuario = 3;

-- Eliminamos el usuario padre
delete from usuarios
 where id_usuario = 3;

-- El registro de ingresa debe haber desaparecido automaticamente
select *
  from ingresa
 where id_usuario = 3;


-- CASO 5: ON DELETE SET NULL → conductores hacia vehiculos
-- Al eliminar el vehiculo 2, el conductor queda con id_vehiculo = NULL
-- Insertamos un vehiculo temporal
insert into vehiculos (
   id_vehiculo,
   placa_vehiculo,
   modelo_vehiculo,
   capacidad_max,
   estado_vehiculo,
   kilometraje,
   nit_empresa
) values ( 99,
           'TES001',
           2020,
           60,
           'Disponible',
           0,
           '900999000-5' );

-- Insertamos un conductor asociado a ese vehiculo
insert into conductores (
   id_conductor,
   nombre_conductor,
   apellido_conductor,
   correo,
   id_vehiculo
) values ( 99,
           'Test',
           'Conductor',
           'test@mail.com',
           99 );


-- Verificamos estado actual
select id_conductor,
       nombre_conductor,
       id_vehiculo
  from conductores
 where id_conductor = 99;

-- Eliminamos el vehiculo
delete from vehiculos
 where id_vehiculo = 99;

-- El conductor debe seguir existiendo con id_vehiculo = NULL
select id_conductor,
       nombre_conductor,
       id_vehiculo
  from conductores
 where id_conductor = 99;

-- CASO 6: ON DELETE SET NULL → estaciones hacia lineas
-- Insertamos una ruta temporal
insert into rutas (
   id_ruta,
   nemonico,
   horario,
   dias_operacion
) values ( 99,
           'RT-TEST',
           '05:00-22:00',
           'LMXJV' );

-- Insertamos la linea temporal asociada a esa ruta
insert into lineas (
   id_linea,
   nombre_linea,
   estacion_linea,
   id_ruta
) values ( 99,
           'Linea Test',
           'S',
           99 );

-- Insertamos la estacion asociada a esa linea
insert into estaciones (
   id_estacion,
   nombre_estacion,
   estado_estacion,
   id_linea,
   tipo_estacion
) values ( 99,
           'Estacion Test',
           'Abierta',
           99,
           'Intermedia' );

-- Verificamos estado actual
select id_estacion,
       nombre_estacion,
       id_linea
  from estaciones
 where id_estacion = 99;

-- Eliminamos la linea
delete from lineas
 where id_linea = 99;

-- La estacion debe seguir existiendo con id_linea = NULL
select id_estacion,
       nombre_estacion,
       id_linea
  from estaciones
 where id_estacion = 99;