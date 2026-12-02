-- ============================================================
-- PRUEBAS: ÍNDICES Y VISTAS - PROYECTO TRANSMILENIO
-- ============================================================


-- ============================================================
-- SECCIÓN 1: ÍNDICES DE CLAVES FORÁNEAS
-- ============================================================

-- idx_conductores_vehiculo
select id_conductor,
       nombre_conductor,
       apellido_conductor
  from conductores
 where id_vehiculo = 1;

-- idx_conductores_empresa
select id_conductor,
       nombre_conductor
  from conductores
 where nit_empresa = '900123456-1';

-- idx_vehiculos_empresa
select id_vehiculo,
       placa_vehiculo,
       estado_vehiculo
  from vehiculos
 where nit_empresa = '900123456-1';

-- idx_vehiculos_mant
select id_vehiculo,
       placa_vehiculo,
       kilometraje
  from vehiculos
 where id_mantenimiento = 5;

-- idx_rutas_linea
select id_ruta,
       nemonico,
       dias_operacion
  from rutas
 where id_linea = 2;

-- idx_estaciones_linea
select id_estacion,
       nombre_estacion,
       tipo_estacion
  from estaciones
 where id_linea = 2;

-- idx_funcionarios_depto
select id_funcionario,
       nombre_funcionario,
       tipo_funcionario
  from funcionarios
 where id_departamento = 3;

-- idx_departamentos_jefe
select id_departamento,
       nombre_departamento,
       funcion
  from departamentos
 where id_funcionario = 7;

-- idx_tarjetas_usuario
select id_tarjeta,
       tipo_tarjeta,
       saldo
  from tarjetas
 where id_usuario = 10;

-- idx_tarjetas_tarifa
select id_tarjeta,
       tipo_tarjeta,
       saldo
  from tarjetas
 where id_tarifa = 2;

-- idx_vagones_funcionario
select id_estacion,
       vehiculo_parada,
       tiempo_llegada_vehiculo
  from vagones
 where id_funcionario = 4;


-- ============================================================
-- SECCIÓN 2: ÍNDICES DE TABLAS DE ASOCIACIÓN (N:M)
-- ============================================================

-- idx_realiza_ruta
select id_vehiculo
  from realiza
 where id_ruta = 3;

-- idx_realiza_vehiculo
select id_ruta
  from realiza
 where id_vehiculo = 8;

-- idx_llega_estacion
select id_vehiculo
  from llega
 where id_estacion = 5;

-- idx_llega_vehiculo
select id_estacion
  from llega
 where id_vehiculo = 12;

-- idx_tiene_estacion
select id_ruta
  from tiene
 where id_estacion = 7;

-- idx_tiene_ruta
select id_estacion
  from tiene
 where id_ruta = 2;

-- idx_ingresa_usuario
select count(*)
  from ingresa
 where id_usuario = 15;

-- idx_ingresa_fecha
select id_estacion,
       id_usuario,
       valor_cobrado
  from ingresa
 where fecha_ingreso = trunc(sysdate);


-- ============================================================
-- SECCIÓN 3: ÍNDICES DE BÚSQUEDAS FRECUENTES
-- ============================================================

-- idx_vehiculos_estado
select id_vehiculo,
       placa_vehiculo,
       kilometraje
  from vehiculos
 where estado_vehiculo = 'Activo';

select id_vehiculo,
       placa_vehiculo
  from vehiculos
 where estado_vehiculo = 'En Mantenimiento';

-- idx_estaciones_tipo
select id_estacion,
       nombre_estacion,
       estado_estacion
  from estaciones
 where tipo_estacion = 'Portal';

-- idx_estaciones_estado
select id_estacion,
       nombre_estacion
  from estaciones
 where estado_estacion = 'Activa';

-- idx_funcionarios_tipo
select id_funcionario,
       nombre_funcionario,
       lugar_asignado
  from funcionarios
 where tipo_funcionario = 'Operador';

-- idx_tarjetas_tipo
select id_tarjeta,
       id_usuario,
       saldo
  from tarjetas
 where tipo_tarjeta = 'Estudiante';


-- ============================================================
-- SECCIÓN 4: ÍNDICE COMPUESTO
-- idx_ingresa_usuario_fecha (id_usuario, fecha_ingreso)
-- Oracle puede usar este índice en tres casos:
--   1. Solo el primer campo (id_usuario)
--   2. Ambos campos juntos
--   3. Rango sobre fecha_ingreso dado id_usuario
-- ============================================================

-- Caso 1: filtro solo por id_usuario (columna líder)
select id_estacion,
       fecha_ingreso,
       valor_cobrado
  from ingresa
 where id_usuario = 20;

-- Caso 2: ambas columnas (uso óptimo del índice)
select id_estacion,
       valor_cobrado
  from ingresa
 where id_usuario = 20
   and fecha_ingreso = date '2024-03-15';

-- Caso 3: rango de fechas para un usuario
select id_estacion,
       fecha_ingreso,
       valor_cobrado
  from ingresa
 where id_usuario = 20
   and fecha_ingreso between date '2024-01-01' and date '2024-03-31'
 order by fecha_ingreso;


-- ============================================================
-- SECCIÓN 5: VISTAS
-- ============================================================

-- v_asignaciones_conductor
-- CAMBIO: eliminado horario (no existe en rutas)
select id_ruta,
       nemonico,
       dias_operacion
  from v_asignaciones_conductor
 where id_conductor = 3;

-- v_tarifas_usuario
select nombre,
       apellido,
       tipo_tarjeta,
       valor_tarjeta
  from v_tarifas_usuario
 where id_usuario = 10;

-- v_saldo_usuario
select nombre,
       apellido,
       id_tarjeta,
       tipo_tarjeta,
       saldo
  from v_saldo_usuario
 where id_usuario = 10;

-- v_tarjetas_usuarios
select nombre,
       apellido,
       id_tarjeta,
       tipo_tarjeta,
       saldo,
       valor_tarjeta
  from v_tarjetas_usuarios
 where saldo < 2000
 order by saldo asc;

-- v_estado_flota
-- CAMBIO: capacidad_max reemplaza a capacidad
select placa_vehiculo,
       capacidad_max,
       estado_vehiculo,
       kilometraje,
       fecha_mantenimiento,
       costo_mantenimiento
  from v_estado_flota
 where nombre_empresa = 'Empresa Bogotá SA';

-- v_estaciones_por_linea
select id_estacion,
       nombre_estacion,
       tipo_estacion,
       estado_estacion
  from v_estaciones_por_linea
 where id_linea = 1;

-- v_historial_viajes
select nombre_estacion,
       fecha_ingreso,
       valor_cobrado
  from v_historial_viajes
 where id_usuario = 10
   and rownum <= 10;