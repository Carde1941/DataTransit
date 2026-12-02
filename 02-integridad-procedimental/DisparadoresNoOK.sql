-- Insertamos empresa inactiva para las pruebas
insert into empresas_operadoras (
   nit_empresa,
   nombre_empresa,
   id_conductor,
   estado_empresa
) values ( '999999999-9',
           'Empresa Test NoOK',
           1,
           'Inactiva' );


-- Viola TR_VEHICULOS_EMPRESAS_OPERADORAS_BI: empresa inactiva → ORA-20002
insert into vehiculos (
   id_vehiculo,
   placa_vehiculo,
   modelo_vehiculo,
   capacidad_max,
   estado_vehiculo,
   kilometraje,
   nit_empresa
) values ( 201,
           'BAD001',
           2020,
           60,
           'Disponible',
           0,
           '999999999-9' );


-- Viola TR_VEHICULOS_MODELO_BI: modelo 1999 < 2000 → ORA-20008
insert into vehiculos (
   id_vehiculo,
   placa_vehiculo,
   modelo_vehiculo,
   capacidad_max,
   estado_vehiculo,
   kilometraje,
   nit_empresa
) values ( 202,
           'BAD002',
           1999,
           60,
           'Disponible',
           0,
           '111111111-1' );


-- Viola TR_VEHICULOS_BU: intento de modificar placa → ORA-20010
update vehiculos
   set
   placa_vehiculo = 'XXXYYY'
 where id_vehiculo = 101;


-- Viola TR_VEHICULOS_BU: intento de modificar modelo → ORA-20011
update vehiculos
   set
   modelo_vehiculo = 2010
 where id_vehiculo = 101;


-- Viola TR_RECARGAS_BI: monto = 0 → ORA-20003
insert into recargas (
   id_recarga,
   id_tarjeta,
   monto
) values ( 201,
           1,
           0 );


-- Viola TR_RECARGAS_BI: monto negativo → ORA-20003
insert into recargas (
   id_recarga,
   id_tarjeta,
   monto
) values ( 202,
           1,
           - 5000 );


-- Viola TR_TARJETAS_BI: usuario 4 ya tiene tarjeta 'personalizada' → ORA-20004
insert into tarjetas (
   id_tarjeta,
   saldo,
   tipo_tarjeta,
   id_usuario
) values ( 201,
           3000,
           'personalizada',
           4 );


-- Viola TR_USUARIOS_BU: intento de modificar ID → ORA-20006
update usuarios
   set
   id_usuario = 99
 where id_usuario = 4;


-- Viola TR_USUARIOS_BD: usuario 1 tiene ingresos en tabla ingresa → ORA-20007
delete from usuarios
 where id_usuario = 1;


-- Viola TRG_VEHICULOS_BD: vehiculo 101 tiene mantenimiento asociado
-- primero insertamos un mantenimiento para ese vehiculo
insert into mantenimientos (
   id_mantenimiento,
   fecha_mantenimiento,
   periodo_mantenimiento,
   descripcion_mantenimiento,
   costo_mantenimiento,
   id_vehiculo
) values ( 101,
           date '2024-01-01',
           'mensual',
           'Revision general',
           200000,
           101 );

-- Intento de eliminar → ORA-20013
delete from vehiculos
 where id_vehiculo = 101;


-- Viola TRG_VEHICULOS_BD: vehiculo 102 no esta en Fuera de Servicio → ORA-20014
delete from vehiculos
 where id_vehiculo = 102;


-- Viola TRG_VEHICULOS_BD: vehiculo con menos de 30 dias en Fuera de Servicio → ORA-20015
insert into vehiculos (
   id_vehiculo,
   placa_vehiculo,
   modelo_vehiculo,
   capacidad_max,
   estado_vehiculo,
   kilometraje,
   nit_empresa,
   fecha_registro
) values ( 104,
           'TST004',
           2019,
           60,
           'Fuera de Servicio',
           10000,
           '111111111-1',
           sysdate - 10 );

delete from vehiculos
 where id_vehiculo = 104;

 --daniel

-- =========================================================
-- ESTACIONES


-- Viola TR_ESTACIONES_BI: linea inexistente -> ORA-20020
insert into estaciones (
   id_estacion,
   nombre_estacion,
   estado_estacion,
   id_linea,
   tipo_estacion
) values (
   201,
   'Portal Sur',
   'Activa',
   99,
   'Portal'
);


-- Viola TR_ESTACIONES_BU: modificar ID -> ORA-20021
update estaciones
set id_estacion = 999
where id_estacion = 101;


-- Viola TR_ESTACIONES_BU: modificar tipo -> ORA-20023
update estaciones
set tipo_estacion = 'Intermedia'
where id_estacion = 101;


-- Viola TR_ESTACIONES_BD: estacion asociada a rutas
insert into tiene (
   id_ruta,
   id_estacion
) values (
   101,
   101
);

delete from estaciones
where id_estacion = 101;



-- =========================================================
-- MANTENIMIENTOS


-- Viola TR_MANTENIMIENTOS_BU: modificar fecha -> ORA-20026
update mantenimientos
set fecha_mantemiento = sysdate + 1
where id_mantenimiento = 101;


-- Viola TR_MANTENIMIENTOS_BU: modificar costo -> ORA-20027
update mantenimientos
set costo_mantenimiento = 999999
where id_mantenimiento = 101;


-- Viola TR_MANTENIMIENTOS_BD: mantenimiento asociado a vehiculo
update vehiculos
set id_mantenimiento = 101
where id_vehiculo = 301;

delete from mantenimientos
where id_mantenimiento = 101;

-- =========================================================
-- TARIFAS


-- Viola TR_TARIFAS_BI: valor <= 0 -> ORA-20029
insert into tarifas (
   id_tarifa,
   valor_tarjeta
) values (
   201,
   0
);


-- Viola TR_TARIFAS_BU: modificar ID -> ORA-20030
update tarifas
set id_tarifa = 999
where id_tarifa = 101;


-- Viola TR_TARIFAS_BD: tarifa en uso
insert into tarjetas (
   id_tarjeta,
   saldo,
   tipo_tarjeta,
   id_usuario,
   id_tarifa
) values (
   999,
   10000,
   'Personalizada',
   1,
   101
);

delete from tarifas
where id_tarifa = 101;


-- =========================================================
-- CONDUCTORES


-- Viola TR_CONDUCTORES_BI: nombre null -> ORA-20032
insert into conductores (
   id_conductor,
   nombre_conductor,
   apellido_conductor,
   correo,
   id_vehiculo,
   nit_empresa
) values (
   201,
   null,
   'Lopez',
   'test@test.com',
   301,
   '800111222-1'
);


-- Viola TR_CONDUCTORES_BU: modificar ID -> ORA-20034
update conductores
set id_conductor = 999
where id_conductor = 101;


-- Viola TR_CONDUCTORES_BD: tiene vehiculo asignado
delete from conductores
where id_conductor = 101;



-- =========================================================
-- FUNCIONARIOS


-- Viola TR_FUNCIONARIOS_BI: departamento inexistente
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
) values (
   201,
   'Mario',
   sysdate,
   300111222,
   'Portal Sur',
   '06:00',
   '14:00',
   'Supervisor',
   99
);


-- Viola TR_FUNCIONARIOS_BU: modificar ID
update funcionarios
set id_funcionario = 999
where id_funcionario = 101;


-- Viola TR_FUNCIONARIOS_BD: tiene operaciones registradas
insert into vagones (
   id_estacion,
   vehiculo_parada,
   tiempo_llegada_vehiculo,
   id_funcionario
) values (
   101,
   'B',
   10,
   101
);

delete from funcionarios
where id_funcionario = 101;


-- =========================================================
-- RUTAS


-- Viola TR_RUTAS_BI: linea inexistente
insert into rutas (
   id_ruta,
   nemonico,
   horario,
   dias_operacion,
   id_linea
) values (
   201,
   'C99',
   '06:00 - 20:00',
   'Todos',
   99
);


-- Viola TR_RUTAS_BU: modificar ID
update rutas
set id_ruta = 999
where id_ruta = 101;


-- Viola TR_RUTAS_BU: modificar nemonico
update rutas
set nemonico = 'XXX'
where id_ruta = 101;


-- Viola TR_RUTAS_BD: tiene vehiculos asociados
insert into realiza (
   id_vehiculo,
   id_ruta
) values (
   301,
   101
);

delete from rutas
where id_ruta = 101;