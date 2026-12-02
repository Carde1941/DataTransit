-- Acciones de la herencia
alter table zonales drop constraint fk_zonales_vehiculos;
alter table zonales
   add constraint fk_zonales_vehiculos
      foreign key ( id_vehiculo )
         references vehiculos ( id_vehiculo )
            on delete cascade;

alter table alimentadores drop constraint fk_alimentadores_vehiculos;
alter table alimentadores
   add constraint fk_alimentadores_vehiculos
      foreign key ( id_vehiculo )
         references vehiculos ( id_vehiculo )
            on delete cascade;

alter table troncales drop constraint fk_troncales_vehiculos;
alter table troncales
   add constraint fk_troncales_vehiculos
      foreign key ( id_vehiculo )
         references vehiculos ( id_vehiculo )
            on delete cascade;

-- Historial de mantenimiento pertenece al vehículo
alter table vehiculos drop constraint fk_vehiculos_mantenimiento;
alter table vehiculos
   add constraint fk_vehiculos_mantenimiento
      foreign key ( id_mantenimiento )
         references mantenimientos ( id_mantenimiento )
            on delete cascade;

-- Registros de ingreso dependen de su estación y usuario
alter table ingresa drop constraint fk_ingresa_estaciones;
alter table ingresa
   add constraint fk_ingresa_estaciones
      foreign key ( id_estacion )
         references estaciones ( id_estacion )
            on delete cascade;

alter table ingresa drop constraint fk_ingresa_usuarios;
alter table ingresa
   add constraint fk_ingresa_usuarios
      foreign key ( id_usuario )
         references usuarios ( id_usuario )
            on delete cascade;

-- El conductor puede seguir existiendo sin vehículo asignado
alter table conductores drop constraint fk_conductores_vehiculos;
alter table conductores
   add constraint fk_conductores_vehiculos
      foreign key ( id_vehiculo )
         references vehiculos ( id_vehiculo )
            on delete set null;

-- La estación sigue existiendo aunque se elimine su línea
alter table estaciones drop constraint fk_estaciones_lineas;
alter table estaciones
   add constraint fk_estaciones_lineas
      foreign key ( id_linea )
         references lineas ( id_linea )
            on delete set null;

-- Si se elimina el usuario se elimina su tarjeta
alter table tarjetas drop constraint fk_tarjetas_usuarios;
alter table tarjetas
   add constraint fk_tarjetas_usuarios
      foreign key ( id_usuario )
         references usuarios ( id_usuario )
            on delete cascade;

-- Si se elimina la linea, la ruta queda sin recorrido → SET NULL
alter table rutas drop constraint fk_rutas_lineas;
alter table rutas
   add constraint fk_rutas_lineas
      foreign key ( id_linea )
         references lineas ( id_linea )
            on delete set null;

-- si se elimina la tarjeta se elimina la recarga
alter table recargas drop constraint fk_recargas_tarjetas;
alter table recargas
   add constraint fk_recargas_tarjetas
      foreign key ( id_tarjeta )
         references tarjetas ( id_tarjeta )
            on delete cascade;