-- Unicas
ALTER TABLE empresas_operadoras
        ADD CONSTRAINT UK_empresas_operadoras_nombre_empresa UNIQUE (nombre_empresa);

ALTER TABLE conductores
        ADD CONSTRAINT UK_conductores_correo UNIQUE (correo);

ALTER TABLE vehiculos
        ADD CONSTRAINT UK_vehiculos_placa_vehiculo UNIQUE (placa_vehiculo);

ALTER TABLE funcionarios
        ADD CONSTRAINT UK_funcionarios_telefono_funcionario UNIQUE (telefono_funcionario);

ALTER TABLE departamentos
        ADD CONSTRAINT UK_departamentos_nombre_departamento UNIQUE (nombre_departamento);

ALTER TABLE estaciones
        ADD CONSTRAINT UK_estaciones_nombre_estacion UNIQUE (nombre_estacion);

ALTER TABLE lineas
        ADD CONSTRAINT UK_lineas_nombre_linea UNIQUE (nombre_linea);

ALTER TABLE rutas
        ADD CONSTRAINT UK_rutas_nemonico UNIQUE (nemonico);

ALTER TABLE troncales
ADD CONSTRAINT UK_troncales_vehiculo UNIQUE (id_vehiculo);
