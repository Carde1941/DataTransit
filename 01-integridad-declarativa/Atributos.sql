-- Atributos
alter table empresas_operadoras
   add constraint ck_tnit_empresas_operadoras check ( regexp_like ( nit_empresa,
                                                                    '^\d{9}-\d{1}$' ) );


alter table conductores
   add constraint ck_tcorreo_conductores check ( regexp_like ( correo,
                                                               '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$' ) );

alter table vehiculos
   add constraint ck_testado_vehiculos
      check ( estado_vehiculo in ( 'Operando',
                                   'Disponible',
                                   'Fuera de Servicio',
                                   'En Mantenimiento',
                                   'En Transito',
                                   'Retomando Servicio' ) );

alter table zonales
   add constraint ck_tzonal_zonales
      check ( tipo_zonal in ( 'Urbano',
                              'Complementario',
                              'Especial' ) );

alter table alimentadores
   add constraint ck_tportal_alimentadores
      check ( portal_asociado in ( 'Portal 80',
                                   'Portal Sur',
                                   'Portal Norte',
                                   'Portal El Dorado',
                                   'Portal Americas',
                                   'Portal Tunal',
                                   'Portal Usme',
                                   'Portal 20 de Julio',
                                   'Avenida Cali',
                                   'Granja-Carrera 77',
                                   'Banderas',
                                   'San Mateo',
                                   'General Santander',
                                   'Calle 40 Sur',
                                   'Molinos',
                                   'Avenida 1ra de Mayo',
                                   'Bicentenario' ) );

alter table troncales
   add constraint ck_ttroncal_troncales
      check ( tipo_troncal in ( 'Biarticulado',
                                'Articulado',
                                'Dual' ) );

alter table funcionarios
   add constraint ck_thorario_funcionarios
      check ( tipo_funcionario in ( 'Operativo Estacion',
                                    'Técnico',
                                    'Control y Trafico',
                                    'Mantenimiento Infraestructura',
                                    'Administrativo' ) );

alter table estaciones
   add constraint ck_testado_estaciones
      check ( estado_estacion in ( 'Abierta',
                                   'Cerrada',
                                   'Fuera de Servicio',
                                   'En Mantenimiento' ) );

alter table estaciones
   add constraint ck_testacion_estaciones
      check ( tipo_estacion in ( 'Portal',
                                 'Sencilla',
                                 'Intermedia',
                                 'Cabecera' ) );

alter table rutas
   add constraint ck_horario_formato check ( regexp_like ( horario,
                                                           '^([01][0-9]|2[0-3]):[0-5][0-9]\-([01][0-9]|2[0-3]):[0-5][0-9]$' )
                                                           );

alter table tarjetas
   add constraint ck_ttarjetas
      check ( tipo_tarjeta in ( 'Básica',
                                'Plus',
                                'Plus Especial',
                                'Sisben',
                                'Discapacidad',
                                'Hibrida' ) );