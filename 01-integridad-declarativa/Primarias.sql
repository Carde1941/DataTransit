-- Primarias
alter table mantenimientos add constraint pk_mantenimientos primary key ( id_mantenimiento );

alter table empresas_operadoras add constraint pk_empresas_operadoras primary key ( nit_empresa );

alter table conductores add constraint pk_conductores primary key ( id_conductor );

alter table vehiculos add constraint pk_vehiculos primary key ( id_vehiculo );

alter table realiza add constraint pk_realiza primary key ( id_vehiculo,
                                                            id_ruta );

alter table zonales add constraint pk_zonales primary key ( tipo_zonal,
                                                            id_vehiculo );

alter table alimentadores add constraint pk_alimentadores primary key ( portal_asociado,
                                                                        id_vehiculo );

alter table troncales add constraint pk_troncales primary key ( tipo_troncal,
                                                                id_vehiculo );

alter table funcionarios add constraint pk_funcionarios primary key ( id_funcionario );

alter table departamentos add constraint pk_departamentos primary key ( id_departamento );

alter table vagones add constraint pk_vagones primary key ( id_estacion );

alter table estaciones add constraint pk_estaciones primary key ( id_estacion );


alter table lineas add constraint pk_lineas primary key ( id_linea );

alter table rutas add constraint pk_rutas primary key ( id_ruta );

alter table ingresa add constraint pk_ingresa primary key ( id_estacion,
                                                            id_usuario );

alter table usuarios add constraint pk_usuarios primary key ( id_usuario );

alter table tarjetas add constraint pk_tarjetas primary key ( id_tarjeta );

alter table tarifas add constraint pk_tarifas primary key ( id_tarifa );

alter table llega add constraint pk_llega primary key ( id_vehiculo,
                                                        id_estacion );

alter table tiene add constraint pk_tiene primary key ( id_ruta,
                                                        id_estacion );
alter table recargas add constraint pk_recargas primary key ( id_recarga );