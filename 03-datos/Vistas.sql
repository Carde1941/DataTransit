-- ============================================================
-- VISTAS OPERATIVAS
-- ============================================================
create or replace view v_asignaciones_conductor as
   select c.id_conductor,
          c.nombre_conductor,
          c.apellido_conductor,
          v.id_vehiculo,
          v.placa_vehiculo,
          r.id_ruta,
          r.nemonico,
          r.dias_operacion
     from conductores c
     join vehiculos v
   on c.id_vehiculo = v.id_vehiculo
     join realiza rl
   on v.id_vehiculo = rl.id_vehiculo
     join rutas r
   on rl.id_ruta = r.id_ruta;

-- -------------------------------------------------------

-- USUARIO: Consultar tarifas correspondientes
create or replace view v_tarifas_usuario as
   select u.id_usuario,
          u.nombre,
          u.apellido,
          t.id_tarjeta,
          t.tipo_tarjeta,
          ta.id_tarifa,
          ta.valor_tarjeta
     from usuarios u
     join tarjetas t
   on u.id_usuario = t.id_usuario
     join tarifas ta
   on t.id_tarifa = ta.id_tarifa;
-- -------------------------------------------------------

-- USUARIO: Consultar saldo disponible
-- SIN CAMBIOS: todas las columnas y tablas existen en el DDL
create or replace view v_saldo_usuario as
   select u.id_usuario,
          u.nombre,
          u.apellido,
          t.id_tarjeta,
          t.tipo_tarjeta,
          t.saldo
     from usuarios u
     join tarjetas t
   on u.id_usuario = t.id_usuario;

-- -------------------------------------------------------

-- FUNCIONARIO: Consultar tarjetas de usuarios
-- SIN CAMBIOS: todas las columnas y tablas existen en el DDL
create or replace view v_tarjetas_usuarios as
   select u.id_usuario,
          u.nombre,
          u.apellido,
          t.id_tarjeta,
          t.tipo_tarjeta,
          t.saldo,
          ta.valor_tarjeta
     from usuarios u
     join tarjetas t
   on u.id_usuario = t.id_usuario
     join tarifas ta
   on t.id_tarifa = ta.id_tarifa;

-- -------------------------------------------------------

-- FUNCIONARIO: Consultar estado de vehículos y su último mantenimiento
-- CORRECCIONES:
--   - v.capacidad  →  v.capacidad_max  (nombre real en el DDL)
create or replace view v_estado_flota as
   select v.id_vehiculo,
          v.placa_vehiculo,
          v.modelo_vehiculo,
          v.capacidad_max,
          v.estado_vehiculo,
          v.kilometraje,
          e.nombre_empresa,
          m.fecha_mantenimiento,
          m.descripcion_mantenimiento,
          m.costo_mantenimiento
     from vehiculos v
     join empresas_operadoras e
   on v.nit_empresa = e.nit_empresa
     join mantenimientos m
   on v.id_mantenimiento = m.id_mantenimiento;

-- -------------------------------------------------------

-- USUARIO/FUNCIONARIO: Consultar estaciones que componen una línea
-- SIN CAMBIOS: todas las columnas y tablas existen en el DDL
create or replace view v_estaciones_por_linea as
   select l.id_linea,
          l.nombre_linea,
          e.id_estacion,
          e.nombre_estacion,
          e.tipo_estacion,
          e.estado_estacion
     from lineas l
     join estaciones e
   on l.id_linea = e.id_linea
    order by l.id_linea,
             e.id_estacion;

-- -------------------------------------------------------

-- USUARIO: Consultar historial de viajes
-- SIN CAMBIOS: la tabla se llama ingresa (correcto en DDL),
-- columnas fecha_ingreso y valor_cobrado existen
create or replace view v_historial_viajes as
   select u.id_usuario,
          u.nombre,
          u.apellido,
          e.id_estacion,
          e.nombre_estacion,
          i.fecha_ingreso,
          i.valor_cobrado
     from ingresa i
     join usuarios u
   on i.id_usuario = u.id_usuario
     join estaciones e
   on i.id_estacion = e.id_estacion
    order by i.fecha_ingreso desc;


-- ============================================================
-- VISTAS GERENCIALES
-- ============================================================

-- GERENTE: Demanda de pasajeros por ruta y estación
-- CORRECCIONES:
--   - ruta      →  rutas
--   - linea     →  lineas
--   - estacion  →  estaciones
--   - ingresa_a →  ingresa
--   - r.hora_salida, r.hora_llegada eliminados (no existen en rutas)
--   - r.mnemonico corregido a r.nemonico (nombre real en el DDL)
create or replace view vw_demanda_por_ruta as
   select r.id_ruta,
          r.nemonico as codigo_ruta,
          r.dias_operacion,
          l.id_linea,
          l.nombre_linea,
          e.id_estacion,
          e.nombre_estacion,
          count(i.id_usuario) as total_ingresos,
          sum(i.valor_cobrado) as ingresos_totales,
          round(
             avg(i.valor_cobrado),
             2
          ) as tarifa_promedio,
          trunc(i.fecha_ingreso) as fecha
     from rutas r
     join lineas l
   on l.id_linea = r.id_linea
     join estaciones e
   on e.id_linea = l.id_linea
     join ingresa i
   on i.id_estacion = e.id_estacion
    group by r.id_ruta,
             r.nemonico,
             r.dias_operacion,
             l.id_linea,
             l.nombre_linea,
             e.id_estacion,
             e.nombre_estacion,
             trunc(i.fecha_ingreso)
    order by fecha desc,
             total_ingresos desc;

-- -------------------------------------------------------

-- GERENTE: Rutas al límite de su capacidad (hoy)
-- CORRECCIONES:
--   - ruta      →  rutas
--   - vehiculo  →  vehiculos
--   - linea     →  lineas
--   - estacion  →  estaciones
--   - ingresa_a →  ingresa
--   - v.capacidad → v.capacidad_max
--   - r.mnemonico → r.nemonico
create or replace view vw_limite_capacidad as
   select r.nemonico as ruta,
          v.placa_vehiculo,
          v.capacidad_max,
          count(i.id_usuario) as pasajeros_hoy,
          round(
             count(i.id_usuario) / v.capacidad_max * 100,
             1
          ) as porcentaje_ocupacion
     from rutas r
     join vehiculos v
   on v.id_vehiculo = r.id_linea        -- vehiculo asignado via linea+realiza
     join lineas l
   on l.id_linea = r.id_linea
     join estaciones e
   on e.id_linea = l.id_linea
     join ingresa i
   on i.id_estacion = e.id_estacion
      and trunc(i.fecha_ingreso) = trunc(sysdate)
    group by r.nemonico,
             v.placa_vehiculo,
             v.capacidad_max
    order by porcentaje_ocupacion desc;

-- -------------------------------------------------------

-- GERENTE: Demanda por día de la semana
-- CORRECCIONES:
--   - ruta      →  rutas
--   - linea     →  lineas
--   - estacion  →  estaciones
--   - ingresa_a →  ingresa
--   - r.mnemonico → r.nemonico
create or replace view vw_demanda_por_dia as
   select r.nemonico as ruta,
          to_char(
             i.fecha_ingreso,
             'DY',
             'NLS_DATE_LANGUAGE=SPANISH'
          ) as dia_semana,
          count(i.id_usuario) as total_pasajeros
     from rutas r
     join lineas l
   on l.id_linea = r.id_linea
     join estaciones e
   on e.id_linea = l.id_linea
     join ingresa i
   on i.id_estacion = e.id_estacion
    group by r.nemonico,
             to_char(
                i.fecha_ingreso,
                'DY',
                'NLS_DATE_LANGUAGE=SPANISH'
             )
    order by r.nemonico,
             total_pasajeros desc;

-- -------------------------------------------------------

-- GERENTE: Tipo de tarjeta más usada por ruta
-- CORRECCIONES:
--   - ruta      →  rutas
--   - linea     →  lineas
--   - estacion  →  estaciones
--   - ingresa_a →  ingresa
--   - usuario   →  usuarios
--   - tarjeta   →  tarjetas
--   - r.mnemonico → r.nemonico
create or replace view vw_tarjeta_mas_usada as
   select r.nemonico as ruta,
          t.tipo_tarjeta,
          count(i.id_usuario) as cantidad_viajes,
          sum(i.valor_cobrado) as recaudo_total,
          round(
             avg(t.saldo),
             0
          ) as saldo_promedio_tarjeta
     from rutas r
     join lineas l
   on l.id_linea = r.id_linea
     join estaciones e
   on e.id_linea = l.id_linea
     join ingresa i
   on i.id_estacion = e.id_estacion
     join usuarios u
   on u.id_usuario = i.id_usuario
     join tarjetas t
   on t.id_usuario = u.id_usuario
    group by r.nemonico,
             t.tipo_tarjeta
    order by r.nemonico,
             cantidad_viajes desc;