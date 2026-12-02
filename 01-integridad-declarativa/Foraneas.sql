-- Foraneas

alter table conductores
   add constraint fk_conductores_vehiculos foreign key ( id_vehiculo )
      references vehiculos ( id_vehiculo );

alter table conductores
   add constraint fk_conductores_empresas_operadoras foreign key ( nit_empresa )
      references empresas_operadoras ( nit_empresa );

alter table vehiculos
   add constraint fk_vehiculos_empresas_operadoras foreign key ( nit_empresa )
      references empresas_operadoras ( nit_empresa );

alter table vehiculos
   add constraint fk_vehiculos_mantenimiento foreign key ( id_mantenimiento )
      references mantenimientos ( id_mantenimiento );

alter table realiza
   add constraint fk_realiza_vehiculos foreign key ( id_vehiculo )
      references vehiculos ( id_vehiculo );

alter table realiza
   add constraint fk_realiza_rutas foreign key ( id_ruta )
      references rutas ( id_ruta );

alter table zonales
   add constraint fk_zonales_vehiculos foreign key ( id_vehiculo )
      references vehiculos ( id_vehiculo );

alter table alimentadores
   add constraint fk_alimentadores_vehiculos foreign key ( id_vehiculo )
      references vehiculos ( id_vehiculo );

alter table troncales
   add constraint fk_troncales_vehiculos foreign key ( id_vehiculo )
      references vehiculos ( id_vehiculo );

alter table funcionarios
   add constraint fk_funcionarios_departamentos foreign key ( id_departamento )
      references departamentos ( id_departamento );

alter table vagones
   add constraint fk_vagones_estaciones foreign key ( id_estacion )
      references estaciones ( id_estacion );

alter table vagones
   add constraint fk_vagones_funcionarios foreign key ( id_funcionario )
      references funcionarios ( id_funcionario );

alter table estaciones
   add constraint fk_estaciones_lineas foreign key ( id_linea )
      references lineas ( id_linea );

alter table rutas
   add constraint fk_rutas_lineas foreign key ( id_linea )
      references lineas ( id_linea );

alter table ingresa
   add constraint fk_ingresa_estaciones foreign key ( id_estacion )
      references estaciones ( id_estacion );

alter table ingresa
   add constraint fk_ingresa_usuarios foreign key ( id_usuario )
      references usuarios ( id_usuario );

alter table tarjetas
   add constraint fk_tarjetas_usuarios foreign key ( id_usuario )
      references usuarios ( id_usuario );

alter table tarjetas
   add constraint fk_tarjetas_tarifas foreign key ( id_tarifa )
      references tarifas ( id_tarifa );

alter table llega
   add constraint fk_llega_troncales foreign key ( id_vehiculo )
      references troncales ( id_vehiculo );

alter table llega
   add constraint fk_llega_estaciones foreign key ( id_estacion )
      references estaciones ( id_estacion );

alter table tiene
   add constraint fk_tiene_estaciones foreign key ( id_estacion )
      references estaciones ( id_estacion );

alter table tiene
   add constraint fk_tiene_rutas foreign key ( id_ruta )
      references rutas ( id_ruta );

alter table recargas
   add constraint fk_recargas_tarjetas foreign key ( id_tarjeta )
      references tarjetas ( id_tarjeta );