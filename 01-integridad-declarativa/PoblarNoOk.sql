-- VIOLACION PK (id duplicado)
insert into usuarios values ( 10,
                              'Pedro',
                              'Gil' ); -- id_usuario 10 ya existe

-- VIOLACION FK (usuario inexistente)
insert into tarjetas values ( 6,
                              15000,
                              'Personalizada',
                              99 ); -- id_usuario 99 no existe

-- VIOLACION CHECK correo invalido
insert into conductores values ( 6,
                                 'Mario',
                                 'Diaz',
                                 'correo-sin-arroba',
                                 1 );

-- VIOLACION CHECK nit formato invalido
insert into empresas_operadoras values ( '123',
                                         'BusCorp',
                                         1 ); -- no cumple ^\d{9}-\d{1}$

-- VIOLACION CHECK estado vehiculo invalido
insert into vehiculos values ( 6,
                               'ZZZ999',
                               2020,
                               50,
                               'Dañado',
                               10000,
                               '900111222-1' ); -- 'Dañado' no esta en el CHECK

-- VIOLACION CHECK tipo zonal invalido
insert into zonales values ( 'Periférico',
                             2 ); -- 'Periférico' no esta en el CHECK

-- VIOLACION CHECK portal alimentador invalido
insert into alimentadores values ( 'Portal Fantasma',
                                   3 ); -- no esta en el CHECK

-- VIOLACION CHECK tipo troncal invalido
insert into troncales values ( 'Minibus',
                               4 ); -- 'Minibus' no esta en el CHECK

-- VIOLACION CHECK estado estacion invalido
insert into estaciones values ( 6,
                                'Calle 26',
                                'Demolida',
                                1 ); -- 'Demolida' no esta en el CHECK

-- VIOLACION UNIQUE nombre empresa duplicado
insert into empresas_operadoras values ( '811222333-1',
                                         'TransMilenio SA',
                                         3 ); -- nombre ya existe

-- VIOLACION UNIQUE placa duplicada
insert into vehiculos values ( 6,
                               'ABC123',
                               2022,
                               60,
                               'Operando',
                               5000,
                               '900333444-2' ); -- placa ya existe

-- VIOLACION UNIQUE correo conductor duplicado
insert into conductores values ( 6,
                                 'Rosa',
                                 'Nieto',
                                 'pedro@mail.com',
                                 2 ); -- correo ya existe

-- VIOLACION NOT NULL
insert into vehiculos values ( 7,
                               'QQQ111',
                               2021,
                               null,
                               'Operando',
                               8000,
                               '900111222-1' ); -- capacidad_max NOT NULL

-- VIOLACION FK estacion inexistente en ingresa
insert into ingresa values ( 99,
                             1,
                             to_date('2024-07-01','YYYY-MM-DD'),
                             2950 ); -- id_estacion 99 no existe

-- VIOLACION PK compuesta duplicada en realiza
insert into realiza values ( 1,
                             1 ); -- combinacion (1,1) ya existe