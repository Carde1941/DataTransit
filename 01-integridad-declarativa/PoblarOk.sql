-- USUARIOS
insert into usuarios values ( 10,
                              'Carlos',
                              'Ramirez' );
insert into usuarios values ( 20,
                              'Maria',
                              'Lopez' );
insert into usuarios values ( 30,
                              'Juan',
                              'Perez' );
insert into usuarios values ( 40,
                              'Ana',
                              'Torres' );
insert into usuarios values ( 50,
                              'Luis',
                              'Gomez' );

select *
  from usuarios;

-- TARIFAS
insert into tarifas values ( 1,
                             2950 );
insert into tarifas values ( 2,
                             2950 );
insert into tarifas values ( 3,
                             2200 );
insert into tarifas values ( 4,
                             1000 );
insert into tarifas values ( 5,
                             2950 );

select *
  from tarifas;

-- LINEAS
insert into lineas values ( 1,
                            'Troncal AutoNorte',
                            'S' );
insert into lineas values ( 2,
                            'Troncal AutoSur',
                            'S' );
insert into lineas values ( 3,
                            'Troncal Calle 80',
                            'S' );
insert into lineas values ( 4,
                            'Troncal Av Caracas',
                            'S' );
insert into lineas values ( 5,
                            'Troncal Calle 26',
                            'S' );
select *
  from lineas;

-- RUTAS
insert into rutas values ( 1,
                           'B01-TM',
                           '05:00-23:00',
                           'Lunes-Viernes',
                           1 );
insert into rutas values ( 2,
                           'B02-TM',
                           '06:00-22:00',
                           'Lunes-Sabado',
                           2 );
insert into rutas values ( 3,
                           'C01-SI',
                           '05:30-22:30',
                           'Todos los dias',
                           3 );
insert into rutas values ( 4,
                           'C02-SI',
                           '06:00-21:00',
                           'Lunes-Viernes',
                           4 );
insert into rutas values ( 5,
                           'D01-AL',
                           '05:00-22:00',
                           'Todos los dias',
                           5 );

select *
  from rutas;
-- DEPARTAMENTOS
insert into departamentos values ( 1,
                                   'Operaciones',
                                   'Gestionar rutas y vehiculos',
                                   1 );
insert into departamentos values ( 2,
                                   'Mantenimiento',
                                   'Mantenimiento de flota',
                                   2 );
insert into departamentos values ( 3,
                                   'Seguridad',
                                   'Control de acceso',
                                   3 );
insert into departamentos values ( 4,
                                   'Atencion usuario',
                                   'Servicio al cliente',
                                   4 );
insert into departamentos values ( 5,
                                   'Sistemas',
                                   'Gestion tecnologica',
                                   5 );
select *
  from departamentos;

-- FUNCIONARIOS
insert into funcionarios values ( 1,
                                  'Roberto',
                                  to_date('2020-01-15','YYYY-MM-DD'),
                                  3101234567,
                                  'Portal Norte',
                                  '06:00',
                                  '14:00',
                                  'Operativo Estacion',
                                  1 );
insert into funcionarios values ( 2,
                                  'Claudia',
                                  to_date('2019-03-10','YYYY-MM-DD'),
                                  3207654321,
                                  'Portal Sur',
                                  '14:00',
                                  '22:00',
                                  'Técnico',
                                  2 );
insert into funcionarios values ( 3,
                                  'Miguel',
                                  to_date('2021-06-01','YYYY-MM-DD'),
                                  null,
                                  'Calle 100',
                                  '06:00',
                                  '14:00',
                                  'Administrativo',
                                  3 );
insert into funcionarios values ( 4,
                                  'Patricia',
                                  to_date('2018-09-20','YYYY-MM-DD'),
                                  3154443322,
                                  'Calle 72',
                                  '17:00',
                                  '23:00',
                                  'Control y Trafico',
                                  4 );
insert into funcionarios values ( 5,
                                  'Hector',
                                  to_date('2022-02-28','YYYY-MM-DD'),
                                  3001112233,
                                  'Av Jimenez',
                                  '06:00',
                                  '14:00',
                                  'Mantenimiento Infraestructura',
                                  5 );

select *
  from funcionarios;

-- EMPRESAS_OPERADORAS
insert into empresas_operadoras values ( '900111222-1',
                                         'TransMilenio SA' );
insert into empresas_operadoras values ( '900333444-2',
                                         'SITP Bogota' );
insert into empresas_operadoras values ( '900555666-3',
                                         'Conexion Movil' );
insert into empresas_operadoras values ( '900777888-4',
                                         'Express Bus' );
insert into empresas_operadoras values ( '900999000-5',
                                         'Urbano Trans' );

select *
  from empresas_operadoras;

-- MANTENIMIENTOS
insert into mantenimientos values ( 1,
                                    to_date('2024-01-10','YYYY-MM-DD'),
                                    'Mensual',
                                    'Cambio de aceite',
                                    150000 );
insert into mantenimientos values ( 2,
                                    to_date('2024-02-15','YYYY-MM-DD'),
                                    'Trimestral',
                                    'Revision de frenos',
                                    300000 );
insert into mantenimientos values ( 3,
                                    to_date('2024-03-20','YYYY-MM-DD'),
                                    'Mensual',
                                    'Cambio de llantas',
                                    800000 );
insert into mantenimientos values ( 4,
                                    to_date('2024-04-05','YYYY-MM-DD'),
                                    'Semestral',
                                    'Revision general',
                                    500000 );
insert into mantenimientos values ( 5,
                                    to_date('2024-05-12','YYYY-MM-DD'),
                                    'Mensual',
                                    'Cambio filtro aire',
                                    120000 );

select *
  from mantenimientos;

-- ESTACIONES
insert into estaciones values ( 1,
                                'Portal Norte',
                                'Abierta',
                                1,
                                'Portal' );
insert into estaciones values ( 2,
                                'Portal Sur',
                                'Abierta',
                                2,
                                'Sencilla' );
insert into estaciones values ( 3,
                                'Calle 100',
                                'Abierta',
                                3,
                                'Intermedia' );
insert into estaciones values ( 4,
                                'Calle 72',
                                'En Mantenimiento',
                                4,
                                'Cabecera' );
insert into estaciones values ( 5,
                                'Av Jimenez',
                                'Abierta',
                                5,
                                'Sencilla' );

select *
  from estaciones;

-- VEHICULOS
insert into vehiculos values ( 1,
                               'ABC123',
                               2018,
                               80,
                               'Disponible',
                               50000,
                               '900111222-1',
                               1 );
insert into vehiculos values ( 2,
                               'DEF456',
                               2019,
                               60,
                               'Operando',
                               30000,
                               '900333444-2',
                               2 );
insert into vehiculos values ( 3,
                               'GHI789',
                               2020,
                               45,
                               'Fuera de Servicio',
                               80000,
                               '900555666-3',
                               3 );
insert into vehiculos values ( 4,
                               'JKL012',
                               2017,
                               80,
                               'En Mantenimiento',
                               95000,
                               '900777888-4',
                               4 );
insert into vehiculos values ( 5,
                               'MNO345',
                               2021,
                               60,
                               'En Transito',
                               15000,
                               '900999000-5',
                               5 );
select *
  from vehiculos;

-- VAGONES
insert into vagones values ( 1,
                             'S',
                             5,
                             1 );
insert into vagones values ( 2,
                             'S',
                             3,
                             2 );
insert into vagones values ( 3,
                             'N',
                             7,
                             3 );
insert into vagones values ( 4,
                             'S',
                             4,
                             4 );
insert into vagones values ( 5,
                             'N',
                             6,
                             5 );

select *
  from vagones;

-- TRONCALES
insert into troncales values ( 'Articulado',
                               1 );
insert into troncales values ( 'Biarticulado',
                               2 );
insert into troncales values ( 'Dual',
                               3 );
insert into troncales values ( 'Articulado',
                               4 );
insert into troncales values ( 'Biarticulado',
                               5 );

select *
  from troncales;

-- CONDUCTORES
insert into conductores values ( 1,
                                 'Pedro',
                                 'Sanchez',
                                 'pedro@mail.com',
                                 1,
                                 '900111222-1' );
insert into conductores values ( 2,
                                 'Sofia',
                                 'Mora',
                                 'sofia@mail.com',
                                 2,
                                 '900333444-2' );
insert into conductores values ( 3,
                                 'Diego',
                                 'Castro',
                                 null,
                                 3,
                                 '900555666-3' );
insert into conductores values ( 4,
                                 'Laura',
                                 'Rios',
                                 'laura@mail.com',
                                 4,
                                 '900777888-4' );
insert into conductores values ( 5,
                                 'Andres',
                                 'Vega',
                                 null,
                                 5,
                                 '900999000-5' );

select *
  from conductores;

-- TIENE
insert into tiene values ( 1,
                           1 );
insert into tiene values ( 2,
                           2 );
insert into tiene values ( 3,
                           3 );
insert into tiene values ( 4,
                           4 );
insert into tiene values ( 5,
                           5 );

select *
  from tiene;

-- LLEGA
insert into llega values ( 1,
                           1 );
insert into llega values ( 2,
                           2 );
insert into llega values ( 3,
                           3 );
insert into llega values ( 4,
                           4 );
insert into llega values ( 5,
                           5 );

select *
  from llega;

-- REALIZA
insert into realiza values ( 1,
                             1 );
insert into realiza values ( 2,
                             2 );
insert into realiza values ( 3,
                             3 );
insert into realiza values ( 4,
                             4 );
insert into realiza values ( 5,
                             5 );

select *
  from realiza;

-- TARJETAS
insert into tarjetas values ( 1,
                              10000,
                              'Plus',
                              10,
                              1 );
insert into tarjetas values ( 2,
                              5000,
                              'Básica',
                              20,
                              2 );
insert into tarjetas values ( 3,
                              20000,
                              'Plus Especial',
                              30,
                              3 );
insert into tarjetas values ( 4,
                              0,
                              'Discapacidad',
                              40,
                              4 );
insert into tarjetas values ( 5,
                              8000,
                              'Plus',
                              50,
                              5 );

select *
  from tarjetas;

-- INGRESA
insert into ingresa values ( 1,
                             10,
                             to_date('2024-06-01','YYYY-MM-DD'),
                             2950 );
insert into ingresa values ( 2,
                             20,
                             to_date('2024-06-01','YYYY-MM-DD'),
                             2950 );
insert into ingresa values ( 3,
                             30,
                             to_date('2024-06-02','YYYY-MM-DD'),
                             2200 );
insert into ingresa values ( 4,
                             40,
                             to_date('2024-06-02','YYYY-MM-DD'),
                             1000 );
insert into ingresa values ( 5,
                             50,
                             to_date('2024-06-03','YYYY-MM-DD'),
                             2950 );

select *
  from ingresa;

-- ZONALES
insert into zonales values ( 'Urbano',
                             1 );
insert into zonales values ( 'Complementario',
                             2 );
insert into zonales values ( 'Urbano',
                             3 );
insert into zonales values ( 'Especial',
                             4 );
insert into zonales values ( 'Complementario',
                             5 );

select *
  from zonales;

-- ALIMENTADORES
insert into alimentadores values ( 'Portal Norte',
                                   1 );
insert into alimentadores values ( 'Portal Sur',
                                   2 );
insert into alimentadores values ( 'Portal 80',
                                   3 );
insert into alimentadores values ( 'Portal Americas',
                                   4 );
insert into alimentadores values ( 'Portal El Dorado',
                                   5 );

select *
  from alimentadores;

-- 1. Empresa primero
insert into empresas_operadoras values ( '111111111-1',
                                         'Empresa Uno' );
commit;

-- 2. Mantenimiento
insert into mantenimientos values ( 999,
                                    sysdate,
                                    'Mensual',
                                    'Mantenimiento inicial',
                                    0 );
commit;

-- 3. Vehiculo
insert into vehiculos values ( 999,
                               'TST999',
                               2020,
                               40,
                               'Operando',
                               0,
                               '111111111-1',
                               999 );
commit;