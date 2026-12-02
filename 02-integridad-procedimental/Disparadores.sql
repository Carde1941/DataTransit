-- CRUD: REGISTRAR SALDO
create or replace trigger tr_recargas_bi before
   insert on recargas
   for each row
begin
   if :new.monto <= 0 then
      raise_application_error(
         -20003,
         'El monto de recarga debe ser mayor a cero.'
      );
   end if;
   :new.fecha_recarga := sysdate;
end;
/

create or replace trigger tr_recargas_ai after
   insert on recargas
   for each row
begin
   update tarjetas
      set
      saldo = saldo + :new.monto
    where id_tarjeta = :new.id_tarjeta;
end;
/

-- CRUD: MANTENER USUARIO
create or replace trigger trg_usuarios_bu before
   update on usuarios
   for each row
begin
   if :new.id_usuario <> :old.id_usuario then
      raise_application_error(
         -20006,
         'No esta permitido modificar el ID del usuario.'
      );
   end if;
end;
/

create or replace trigger tr_usuarios_bd before
   delete on usuarios
   for each row
declare
   contador_ingresos number;
begin
   select count(*)
     into contador_ingresos
     from ingresa
    where id_usuario = :old.id_usuario;

   if contador_ingresos > 0 then
      raise_application_error(
         -20007,
         'No se puede eliminar el usuario: tiene ingresos registrados en el sistema.'
      );
   end if;
end;
/

-- Secuencia y trigger de usuarios
create sequence sq_usuarios start with 1 increment by 1;

create or replace trigger tr_usuarios_bi before
   insert on usuarios
   for each row
begin
   if :new.id_usuario is null then
      :new.id_usuario := sq_usuarios.nextval;
   end if;
end;
/

-- CRUD: MANTENER VEHICULO
-- FUSIONADO: modelo_bi aparecía duplicado; se conserva una sola vez
create or replace trigger tr_vehiculos_modelo_bi before
   insert on vehiculos
   for each row
begin
   if :new.modelo_vehiculo < 2000 then
      raise_application_error(
         -20008,
         'No se puede registrar un vehiculo con modelo anterior al año 2000.'
      );
   end if;
end;
/

-- FUSIONADO: tr_vehiculos_bu aparecía duplicado; se conserva una sola vez
create or replace trigger tr_vehiculos_bu before
   update on vehiculos
   for each row
begin
   if :new.id_vehiculo <> :old.id_vehiculo then
      raise_application_error(
         -20009,
         'No esta permitido modificar el ID del vehiculo.'
      );
   end if;

   if :new.placa_vehiculo <> :old.placa_vehiculo then
      raise_application_error(
         -20010,
         'No esta permitido modificar la placa del vehiculo.'
      );
   end if;

   if :new.modelo_vehiculo <> :old.modelo_vehiculo then
      raise_application_error(
         -20011,
         'No esta permitido modificar el modelo del vehiculo.'
      );
   end if;

   if :new.capacidad_max <> :old.capacidad_max then
      raise_application_error(
         -20012,
         'No esta permitido modificar la capacidad maxima del vehiculo.'
      );
   end if;
end;
/

create or replace trigger tr_vehiculos_kilometraje_bu before
   update of kilometraje on vehiculos
   for each row
begin
   if :new.kilometraje < :old.kilometraje then
      raise_application_error(
         -20054,
         'El kilometraje no puede disminuir.'
      );
   end if;
end;
/

create or replace trigger tr_vehiculos_mantenimiento_au after
   update of estado_vehiculo on vehiculos
   for each row
begin
   if
      :new.estado_vehiculo = 'Mantenimiento'
      and :old.estado_vehiculo <> 'Mantenimiento'
   then
      delete from realiza
       where id_vehiculo = :new.id_vehiculo;
   end if;
end;
/

-- Secuencia y trigger de vehículos
create sequence sq_vehiculos start with 1 increment by 1;

create or replace trigger tr_vehiculos_bi before
   insert on vehiculos
   for each row
begin
   if :new.id_vehiculo is null then
      :new.id_vehiculo := sq_vehiculos.nextval;
   end if;
end;
/

-- CRUD: MANTENER MANTENIMIENTO
create sequence sq_mantenimientos start with 1 increment by 1;

create or replace trigger tr_mantenimientos_bi before
   insert on mantenimientos
   for each row
begin
   if :new.id_mantenimiento is null then
      :new.id_mantenimiento := sq_mantenimientos.nextval;
   end if;
   :new.fecha_mantenimiento := sysdate;
end;
/

create or replace trigger tr_mantenimientos_bu before
   update on mantenimientos
   for each row
begin
   if :new.id_mantenimiento <> :old.id_mantenimiento then
      raise_application_error(
         -20025,
         'No esta permitido modificar el ID del mantenimiento.'
      );
   end if;

   if :new.fecha_mantenimiento <> :old.fecha_mantenimiento then
      raise_application_error(
         -20026,
         'No esta permitido modificar la fecha del mantenimiento.'
      );
   end if;

   if :new.costo_mantenimiento <> :old.costo_mantenimiento then
      raise_application_error(
         -20027,
         'No esta permitido modificar el costo del mantenimiento.'
      );
   end if;
end;
/

-- CORREGIDO: PRAGMA AUTONOMOUS_TRANSACTION para evitar ORA-04091
create or replace trigger tr_mantenimientos_bd before
   delete on mantenimientos
   for each row
declare
   pragma autonomous_transaction;
   v_count number;
begin
   select count(*)
     into v_count
     from vehiculos
    where id_mantenimiento = :old.id_mantenimiento;

   if v_count > 0 then
      raise_application_error(
         -20028,
         'No se puede eliminar el mantenimiento: esta asociado a vehiculos.'
      );
   end if;
end;
/

-- CRUD: MANTENER TARIFA
create or replace trigger tr_tarifas_bi before
   insert on tarifas
   for each row
begin
   if :new.valor_tarjeta <= 0 then
      raise_application_error(
         -20029,
         'El valor de la tarifa debe ser mayor a cero.'
      );
   end if;
end;
/

create or replace trigger tr_tarifas_bu before
   update on tarifas
   for each row
begin
   if :new.id_tarifa <> :old.id_tarifa then
      raise_application_error(
         -20030,
         'No esta permitido modificar el ID de la tarifa.'
      );
   end if;
end;
/

create or replace trigger tr_tarifas_bd before
   delete on tarifas
   for each row
declare
   contador_tarjetas number;
begin
   select count(*)
     into contador_tarjetas
     from tarjetas
    where id_tarifa = :old.id_tarifa;

   if contador_tarjetas > 0 then
      raise_application_error(
         -20031,
         'No se puede eliminar la tarifa: esta en uso.'
      );
   end if;
end;
/

-- Secuencia y trigger de tarifas
create sequence sq_tarifas start with 1 increment by 1;

create or replace trigger tr_tarifas_bi_seq before
   insert on tarifas
   for each row
begin
   if :new.id_tarifa is null then
      :new.id_tarifa := sq_tarifas.nextval;
   end if;
end;
/

-- CRUD: MANTENER TARJETA
create or replace trigger tr_tarjetas_bi before
   insert on tarjetas
   for each row
declare
   contador_tarjetas number;
begin
   select count(*)
     into contador_tarjetas
     from tarjetas
    where id_usuario = :new.id_usuario
      and tipo_tarjeta = :new.tipo_tarjeta;

   if contador_tarjetas > 0 then
      raise_application_error(
         -20004,
         'El usuario ya tiene una tarjeta activa de este tipo.'
      );
   end if;
end;
/

-- Secuencia y trigger de tarjetas
create sequence sq_tarjetas start with 1 increment by 1;

create or replace trigger tr_tarjetas_bi_seq before
   insert on tarjetas
   for each row
begin
   if :new.id_tarjeta is null then
      :new.id_tarjeta := sq_tarjetas.nextval;
   end if;
end;
/

-- CRUD: MANTENER ESTACION
create or replace trigger tr_estaciones_bi before
   insert on estaciones
   for each row
declare
   contador_linea number;
begin
   select count(*)
     into contador_linea
     from lineas
    where id_linea = :new.id_linea;

   if contador_linea = 0 then
      raise_application_error(
         -20020,
         'No se puede registrar la estacion: la linea no existe.'
      );
   end if;
end;
/

create or replace trigger tr_estaciones_bu before
   update on estaciones
   for each row
begin
   if :new.id_estacion <> :old.id_estacion then
      raise_application_error(
         -20021,
         'No esta permitido modificar el ID de la estacion.'
      );
   end if;

   if :new.id_linea <> :old.id_linea then
      raise_application_error(
         -20022,
         'No esta permitido modificar la linea de la estacion.'
      );
   end if;

   if :new.tipo_estacion <> :old.tipo_estacion then
      raise_application_error(
         -20023,
         'No esta permitido modificar el tipo de estacion.'
      );
   end if;
end;
/

create or replace trigger tr_estaciones_bd before
   delete on estaciones
   for each row
declare
   contador_rutas number;
begin
   select count(*)
     into contador_rutas
     from tiene
    where id_estacion = :old.id_estacion;

   if contador_rutas > 0 then
      raise_application_error(
         -20024,
         'No se puede eliminar la estacion: tiene rutas asociadas.'
      );
   end if;
end;
/

-- Secuencia y trigger de estaciones
create sequence sq_estaciones start with 1 increment by 1;

create or replace trigger tr_estaciones_bi_seq before
   insert on estaciones
   for each row
begin
   if :new.id_estacion is null then
      :new.id_estacion := sq_estaciones.nextval;
   end if;
end;
/

-- CRUD: MANTENER RUTA
create or replace trigger tr_rutas_bi before
   insert on rutas
   for each row
declare
   contador_linea number;
begin
   select count(*)
     into contador_linea
     from lineas
    where id_linea = :new.id_linea;

   if contador_linea = 0 then
      raise_application_error(
         -20045,
         'No se puede registrar la ruta: la linea no existe.'
      );
   end if;
end;
/

create or replace trigger tr_rutas_bu before
   update on rutas
   for each row
begin
   if :new.id_ruta <> :old.id_ruta then
      raise_application_error(
         -20046,
         'No esta permitido modificar el ID de la ruta.'
      );
   end if;

   if :new.nemonico <> :old.nemonico then
      raise_application_error(
         -20047,
         'No esta permitido modificar el nemonico de la ruta.'
      );
   end if;

   if :new.id_linea <> :old.id_linea then
      raise_application_error(
         -20048,
         'No esta permitido modificar la linea asociada a la ruta.'
      );
   end if;
end;
/

create or replace trigger tr_rutas_bd before
   delete on rutas
   for each row
declare
   contador_vehiculos number;
begin
   select count(*)
     into contador_vehiculos
     from realiza
    where id_ruta = :old.id_ruta;

   if contador_vehiculos > 0 then
      raise_application_error(
         -20049,
         'No se puede eliminar la ruta: tiene vehiculos asignados.'
      );
   end if;
end;
/

create or replace trigger tr_realiza_estado_bi before
   insert on realiza
   for each row
declare
   v_estado vehiculos.estado_vehiculo%type;
begin
   select estado_vehiculo
     into v_estado
     from vehiculos
    where id_vehiculo = :new.id_vehiculo;

   if v_estado = 'Mantenimiento' then
      raise_application_error(
         -20051,
         'No se puede asignar la ruta: el vehiculo esta en mantenimiento.'
      );
   end if;
end;
/

-- Secuencia y trigger de rutas
create sequence sq_rutas start with 1 increment by 1;

create or replace trigger tr_rutas_bi_seq before
   insert on rutas
   for each row
begin
   if :new.id_ruta is null then
      :new.id_ruta := sq_rutas.nextval;
   end if;
end;
/

-- CRUD: MANTENER CONDUCTOR
create or replace trigger tr_conductores_bi before
   insert on conductores
   for each row
begin
   if :new.nombre_conductor is null then
      raise_application_error(
         -20032,
         'El nombre del conductor es obligatorio.'
      );
   end if;

   if :new.apellido_conductor is null then
      raise_application_error(
         -20033,
         'El apellido del conductor es obligatorio.'
      );
   end if;
end;
/

create or replace trigger tr_conductores_empresa_bi before
   insert on conductores
   for each row
declare
   v_nit_vehiculo vehiculos.nit_empresa%type;
begin
   select nit_empresa
     into v_nit_vehiculo
     from vehiculos
    where id_vehiculo = :new.id_vehiculo;

   if v_nit_vehiculo <> :new.nit_empresa then
      raise_application_error(
         -20050,
         'No se puede asignar el conductor: el vehiculo pertenece a una empresa diferente.'
      );
   end if;
end;
/

create or replace trigger tr_conductores_unico_bi before
   insert on conductores
   for each row
declare
   contador number;
begin
   select count(*)
     into contador
     from conductores
    where id_vehiculo = :new.id_vehiculo;

   if contador > 0 then
      raise_application_error(
         -20055,
         'El vehiculo ya tiene un conductor asignado.'
      );
   end if;
end;
/

create or replace trigger tr_conductores_bu before
   update on conductores
   for each row
begin
   if :new.id_conductor <> :old.id_conductor then
      raise_application_error(
         -20034,
         'No esta permitido modificar el ID del conductor.'
      );
   end if;
end;
/

-- Corregir trigger de eliminación
create or replace trigger tr_conductores_bd before
   delete on conductores
   for each row
declare
   contador number;
begin
   select count(*)
     into contador
     from realiza
    where id_vehiculo = :old.id_vehiculo;

   if contador > 0 then
      raise_application_error(
         -20035,
         'No se puede eliminar el conductor: tiene asignaciones activas.'
      );
   end if;
end;
/

-- Secuencia y trigger de conductores
create sequence sq_conductores start with 1 increment by 1;

create or replace trigger tr_conductores_bi_seq before
   insert on conductores
   for each row
begin
   if :new.id_conductor is null then
      :new.id_conductor := sq_conductores.nextval;
   end if;
end;
/

-- CRUD: MANTENER EMPRESA OPERADORA
create or replace trigger tr_empresas_operadoras_bu before
   update on empresas_operadoras
   for each row
begin
   if :new.nit_empresa <> :old.nit_empresa then
      raise_application_error(
         -20036,
         'No esta permitido modificar el NIT de la empresa.'
      );
   end if;
end;
/

create or replace trigger tr_empresas_operadoras_bd before
   delete on empresas_operadoras
   for each row
declare
   contador_vehiculos number;
begin
   select count(*)
     into contador_vehiculos
     from vehiculos
    where nit_empresa = :old.nit_empresa;

   if contador_vehiculos > 0 then
      raise_application_error(
         -20037,
         'No se puede eliminar la empresa: tiene vehiculos asociados.'
      );
   end if;
end;
/

-- CRUD: MANTENER FUNCIONARIO
create or replace trigger tr_funcionarios_bi before
   insert on funcionarios
   for each row
declare
   contador_departamento number;
begin
   select count(*)
     into contador_departamento
     from departamentos
    where id_departamento = :new.id_departamento;

   if contador_departamento = 0 then
      raise_application_error(
         -20040,
         'No se puede registrar el funcionario: el departamento no existe.'
      );
   end if;
end;
/

create or replace trigger tr_funcionarios_bu before
   update on funcionarios
   for each row
begin
   if :new.id_funcionario <> :old.id_funcionario then
      raise_application_error(
         -20041,
         'No esta permitido modificar el ID del funcionario.'
      );
   end if;

   if :new.fecha_ingreso <> :old.fecha_ingreso then
      raise_application_error(
         -20042,
         'No esta permitido modificar la fecha de ingreso.'
      );
   end if;

   if :new.id_departamento <> :old.id_departamento then
      raise_application_error(
         -20043,
         'No esta permitido modificar el departamento del funcionario.'
      );
   end if;
end;
/

create or replace trigger tr_funcionarios_bd before
   delete on funcionarios
   for each row
declare
   contador_operaciones number;
begin
   select count(*)
     into contador_operaciones
     from vagones
    where id_funcionario = :old.id_funcionario;

   if contador_operaciones > 0 then
      raise_application_error(
         -20044,
         'No se puede eliminar el funcionario: tiene operaciones registradas.'
      );
   end if;
end;
/

-- Secuencia y trigger de funcionarios
create sequence sq_funcionarios start with 1 increment by 1;

create or replace trigger tr_funcionarios_bi_seq before
   insert on funcionarios
   for each row
begin
   if :new.id_funcionario is null then
      :new.id_funcionario := sq_funcionarios.nextval;
   end if;
end;
/