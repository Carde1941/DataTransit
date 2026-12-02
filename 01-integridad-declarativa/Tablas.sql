-- Tablas
create table mantenimientos (
   id_mantenimiento          integer not null,
   fecha_mantenimiento       date not null,
   periodo_mantenimiento     varchar2(50) not null,
   descripcion_mantenimiento varchar2(500),
   costo_mantenimiento       integer not null
);

create table empresas_operadoras (
   nit_empresa    varchar2(12) not null,
   nombre_empresa varchar2(100) not null
);

create table conductores (
   id_conductor       integer not null,
   nombre_conductor   char(25) not null,
   apellido_conductor char(25) not null,
   correo             varchar2(100),
   id_vehiculo        integer null,
   nit_empresa        varchar2(12) not null
);

create table vehiculos (
   id_vehiculo      integer not null,
   placa_vehiculo   varchar2(6) not null,
   modelo_vehiculo  number(4) not null,
   capacidad_max    number(3) not null,
   estado_vehiculo  varchar2(30) not null,
   kilometraje      integer not null,
   nit_empresa      varchar2(12) not null,
   id_mantenimiento integer null
);

create table realiza (
   id_vehiculo integer not null,
   id_ruta     integer not null
);

create table zonales (
   tipo_zonal  char(15) not null,
   id_vehiculo integer not null
);

create table alimentadores (
   portal_asociado char(20) not null,
   id_vehiculo     integer not null
);

create table troncales (
   tipo_troncal char(20) not null,
   id_vehiculo  integer not null
);

create table funcionarios (
   id_funcionario       integer not null,
   nombre_funcionario   char(25) not null,
   fecha_ingreso        date not null,
   telefono_funcionario integer,
   lugar_asignado       char(25) not null,
   horario_entrada      char(25) not null,
   horario_salida       char(25) not null,
   tipo_funcionario     char(30) not null,
   id_departamento      integer not null
);

create table departamentos (
   id_departamento     integer not null,
   nombre_departamento char(50) not null,
   funcion             char(100) not null,
   id_funcionario      integer null
);

create table vagones (
   id_estacion             integer not null,
   vehiculo_parada         char not null,
   tiempo_llegada_vehiculo integer not null,
   id_funcionario          integer not null
);

create table estaciones (
   id_estacion     integer not null,
   nombre_estacion varchar2(30) not null,
   estado_estacion char(20) not null,
   id_linea        integer not null,
   tipo_estacion   char(50) not null
);

create table lineas (
   id_linea       integer not null,
   nombre_linea   char(20) not null,
   estacion_linea char not null
);

create table rutas (
   id_ruta        integer not null,
   nemonico       varchar(7) not null,
   horario        varchar2(25) not null,
   dias_operacion char(20) not null,
   id_linea       integer not null
);

create table llega (
   id_vehiculo integer not null,
   id_estacion integer not null
);

create table tiene (
   id_ruta     integer not null,
   id_estacion integer not null
);

create table ingresa (
   id_estacion   integer not null,
   id_usuario    integer not null,
   fecha_ingreso date not null,
   valor_cobrado integer not null
);

create table usuarios (
   id_usuario integer not null,
   nombre     char(25) not null,
   apellido   char(25) not null
);

create table tarjetas (
   id_tarjeta   integer not null,
   saldo        integer not null,
   tipo_tarjeta char(20) not null,
   id_usuario   integer not null,
   id_tarifa    integer not null
);

create table tarifas (
   id_tarifa     integer not null,
   valor_tarjeta integer not null
);

create table recargas (
   id_recarga    number not null,
   id_tarjeta    number,
   monto         number,
   fecha_recarga timestamp(6)
);