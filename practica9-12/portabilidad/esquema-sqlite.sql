-- Generated adaptation: PostgreSQL schema + 001. Use portar.py (registers regexp).

PRAGMA foreign_keys=ON;

CREATE TABLE zona (
id_zona INT NOT NULL,
    colonia TEXT NOT NULL,
    municipio TEXT NOT NULL,
    entidad TEXT NOT NULL,
    CONSTRAINT pk_zona PRIMARY KEY (id_zona),
    CONSTRAINT uq_zona_ubicacion
    UNIQUE (colonia, municipio, entidad),
    CHECK (colonia IS NULL OR length(colonia) <= 80),
    CHECK (municipio IS NULL OR length(municipio) <= 80),
    CHECK (entidad IS NULL OR length(entidad) <= 50)
) STRICT;

CREATE TABLE persona (
id_persona INT NOT NULL,
    nombres TEXT NOT NULL,
    ap_paterno TEXT NOT NULL,
    ap_materno TEXT,
    telefono TEXT NOT NULL,
    correo TEXT,
    fecha_registro TEXT NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT pk_persona PRIMARY KEY (id_persona),
    CONSTRAINT uq_persona_correo UNIQUE (correo),
    CONSTRAINT ck_persona_correo_formato
    CHECK (regexp('(?i)^[^@\s]+@[^@\s]+\.[^@\s]+$', correo)),
    CONSTRAINT ck_persona_correo_minusculas
    CHECK (correo = lower(correo)),
    CONSTRAINT ck_persona_nombre_no_vacio
    CHECK (length(trim(nombres)) > 0 AND length(trim(ap_paterno)) > 0),
    CONSTRAINT ck_persona_fecha_registro
    CHECK (fecha_registro <= CURRENT_DATE),
    CHECK (nombres IS NULL OR length(nombres) <= 60),
    CHECK (ap_paterno IS NULL OR length(ap_paterno) <= 50),
    CHECK (ap_materno IS NULL OR length(ap_materno) <= 50),
    CHECK (telefono IS NULL OR length(telefono) <= 15),
    CHECK (regexp('^[0-9]{10}$', telefono)),
    CHECK (correo IS NULL OR length(correo) <= 100),
    CHECK (fecha_registro IS NULL OR (strftime('%Y-%m-%d', fecha_registro) IS NOT NULL AND strftime('%Y-%m-%d', fecha_registro) = fecha_registro))
) STRICT;

CREATE TABLE rescatista (
id_persona INT NOT NULL,
    vehiculo_propio INT NOT NULL,
    disponibilidad TEXT,
    CONSTRAINT pk_rescatista PRIMARY KEY (id_persona),
    CONSTRAINT fk_rescatista_persona FOREIGN KEY (id_persona)
        REFERENCES persona (id_persona) ON DELETE CASCADE ON UPDATE CASCADE,
    CHECK (vehiculo_propio IN (0,1)),
    CHECK (disponibilidad IS NULL OR length(disponibilidad) <= 50)
) STRICT;

CREATE TABLE adoptante (
id_persona INT NOT NULL,
    tipo_vivienda TEXT NOT NULL,
    tiene_patio INT NOT NULL,
    otras_mascotas INT NOT NULL,
    CONSTRAINT pk_adoptante PRIMARY KEY (id_persona),
    CONSTRAINT fk_adoptante_persona FOREIGN KEY (id_persona)
        REFERENCES persona (id_persona) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT ck_adoptante_tipo_vivienda
    CHECK (tipo_vivienda IN ('casa', 'departamento', 'vecindad', 'otro')),
    CHECK (tipo_vivienda IS NULL OR length(tipo_vivienda) <= 30),
    CHECK (tiene_patio IN (0,1)),
    CHECK (otras_mascotas IN (0,1))
) STRICT;

CREATE TABLE veterinario (
id_persona INT NOT NULL,
    cedula TEXT NOT NULL,
    especialidad TEXT,
    CONSTRAINT pk_veterinario PRIMARY KEY (id_persona),
    CONSTRAINT uq_veterinario_cedula UNIQUE (cedula),
    CONSTRAINT fk_veterinario_persona FOREIGN KEY (id_persona)
        REFERENCES persona (id_persona) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT ck_veterinario_cedula_formato
    CHECK (regexp('^[0-9]{7,8}$', cedula)),
    CHECK (cedula IS NULL OR length(cedula) <= 20),
    CHECK (especialidad IS NULL OR length(especialidad) <= 50)
) STRICT;

CREATE TABLE hogar_temporal (
id_hogar INT NOT NULL,
    alias TEXT,
    calle TEXT NOT NULL,
    numero TEXT NOT NULL,
    cp TEXT NOT NULL,
    capacidad_max INT NOT NULL,
    activo INT NOT NULL DEFAULT TRUE,
    id_persona INT NOT NULL,
    id_zona INT NOT NULL,
    CONSTRAINT pk_hogar_temporal PRIMARY KEY (id_hogar),
    CONSTRAINT ck_hogar_capacidad CHECK (capacidad_max > 0),
    CONSTRAINT fk_hogar_persona FOREIGN KEY (id_persona)
        REFERENCES persona (id_persona) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_hogar_zona FOREIGN KEY (id_zona)
        REFERENCES zona (id_zona) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_hogar_cp_formato
    CHECK (regexp('^[0-9]{5}$', cp)),
    CHECK (alias IS NULL OR length(alias) <= 50),
    CHECK (calle IS NULL OR length(calle) <= 100),
    CHECK (numero IS NULL OR length(numero) <= 10),
    CHECK (cp IS NULL OR length(cp) <= 5),
    CHECK (activo IN (0,1))
) STRICT;

CREATE TABLE hogar_especie (
id_hogar INT NOT NULL,
    especie TEXT NOT NULL,
    CONSTRAINT pk_hogar_especie PRIMARY KEY (id_hogar, especie),
    CONSTRAINT fk_hogar_especie_hogar FOREIGN KEY (id_hogar)
        REFERENCES hogar_temporal (id_hogar) ON DELETE CASCADE ON UPDATE CASCADE,
    CHECK (especie IS NULL OR length(especie) <= 30),
    CHECK (especie IN ('perro','gato','otro'))
) STRICT;

CREATE TABLE rescate (
id_rescate INT NOT NULL,
    descripcion_lugar TEXT NOT NULL,
    fecha_hora TEXT NOT NULL,
    condicion_inicial TEXT NOT NULL,
    tipo_ingreso TEXT NOT NULL,
    id_zona INT NOT NULL,
    CONSTRAINT pk_rescate PRIMARY KEY (id_rescate),
    CONSTRAINT fk_rescate_zona FOREIGN KEY (id_zona)
        REFERENCES zona (id_zona) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_rescate_tipo_ingreso
    CHECK (tipo_ingreso IN ('rescate_en_calle', 'reporte_ciudadano', 'entrega_voluntaria')),
    CONSTRAINT ck_rescate_fecha_hora
    CHECK (fecha_hora <= CURRENT_TIMESTAMP),
    CHECK (descripcion_lugar IS NULL OR length(descripcion_lugar) <= 200),
    CHECK (fecha_hora IS NULL OR (strftime('%Y-%m-%d %H:%M:%S', fecha_hora) IS NOT NULL AND strftime('%Y-%m-%d %H:%M:%S', fecha_hora) = fecha_hora)),
    CHECK (condicion_inicial IS NULL OR length(condicion_inicial) <= 200),
    CHECK (tipo_ingreso IS NULL OR length(tipo_ingreso) <= 30)
) STRICT;

CREATE TABLE animal (
id_animal INT NOT NULL,
    nombre TEXT,
    especie TEXT NOT NULL,
    sexo TEXT NOT NULL,
    fecha_nacimiento_aprox TEXT,
    color TEXT,
    senas TEXT,
    estado_actual TEXT NOT NULL DEFAULT 'rescatado',
    id_rescate INT NOT NULL,
    id_madre INT,
    CONSTRAINT pk_animal PRIMARY KEY (id_animal),
    CONSTRAINT ck_animal_especie CHECK (especie IN ('perro', 'gato', 'otro')),
    CONSTRAINT ck_animal_sexo CHECK (sexo IN ('macho', 'hembra')),
    CONSTRAINT ck_animal_no_es_su_madre CHECK (id_madre IS NULL OR id_madre <> id_animal),
    CONSTRAINT fk_animal_rescate FOREIGN KEY (id_rescate)
        REFERENCES rescate (id_rescate) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_animal_madre FOREIGN KEY (id_madre)
        REFERENCES animal (id_animal) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT ck_animal_estado_actual
    CHECK (estado_actual IN ('rescatado', 'en_atencion', 'en_hogar_temporal', 'disponible_adopcion', 'adoptado', 'fallecido')),
    CONSTRAINT ck_animal_fecha_nacimiento
    CHECK (fecha_nacimiento_aprox <= CURRENT_DATE),
    CHECK (nombre IS NULL OR length(nombre) <= 50),
    CHECK (especie IS NULL OR length(especie) <= 30),
    CHECK (especie IN ('perro','gato','otro')),
    CHECK (sexo IS NULL OR length(sexo) <= 10),
    CHECK (fecha_nacimiento_aprox IS NULL OR (strftime('%Y-%m-%d', fecha_nacimiento_aprox) IS NOT NULL AND strftime('%Y-%m-%d', fecha_nacimiento_aprox) = fecha_nacimiento_aprox)),
    CHECK (color IS NULL OR length(color) <= 50),
    CHECK (senas IS NULL OR length(senas) <= 200),
    CHECK (estado_actual IS NULL OR length(estado_actual) <= 30)
) STRICT;

CREATE TABLE perro (
id_animal INT NOT NULL,
    tamano TEXT NOT NULL,
    nivel_energia TEXT NOT NULL,
    apto_con_ninos INT NOT NULL,
    CONSTRAINT pk_perro PRIMARY KEY (id_animal),
    CONSTRAINT fk_perro_animal FOREIGN KEY (id_animal)
        REFERENCES animal (id_animal) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT ck_perro_tamano
    CHECK (tamano IN ('chico', 'mediano', 'grande')),
    CONSTRAINT ck_perro_nivel_energia
    CHECK (nivel_energia IN ('bajo', 'medio', 'alto')),
    CHECK (tamano IS NULL OR length(tamano) <= 20),
    CHECK (nivel_energia IS NULL OR length(nivel_energia) <= 20),
    CHECK (apto_con_ninos IN (0,1))
) STRICT;

CREATE TABLE gato (
id_animal INT NOT NULL,
    resultado_fiv INT,
    resultado_felv INT,
    CONSTRAINT pk_gato PRIMARY KEY (id_animal),
    CONSTRAINT fk_gato_animal FOREIGN KEY (id_animal)
        REFERENCES animal (id_animal) ON DELETE CASCADE ON UPDATE CASCADE,
    CHECK (resultado_fiv IN (0,1)),
    CHECK (resultado_felv IN (0,1))
) STRICT;

CREATE TABLE otro (
id_animal INT NOT NULL,
    descripcion_especie TEXT NOT NULL,
    cuidados_especiales TEXT,
    CONSTRAINT pk_otro PRIMARY KEY (id_animal),
    CONSTRAINT fk_otro_animal FOREIGN KEY (id_animal)
        REFERENCES animal (id_animal) ON DELETE CASCADE ON UPDATE CASCADE,
    CHECK (descripcion_especie IS NULL OR length(descripcion_especie) <= 100),
    CHECK (cuidados_especiales IS NULL OR length(cuidados_especiales) <= 200)
) STRICT;

CREATE TABLE rescate_rescatista (
id_rescate INT NOT NULL,
    id_persona INT NOT NULL,
    CONSTRAINT pk_rescate_rescatista PRIMARY KEY (id_rescate, id_persona),
    CONSTRAINT fk_rescate_rescatista_rescate FOREIGN KEY (id_rescate)
        REFERENCES rescate (id_rescate) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_rescate_rescatista_rescatista FOREIGN KEY (id_persona)
        REFERENCES rescatista (id_persona) ON DELETE RESTRICT ON UPDATE CASCADE
) STRICT;

CREATE TABLE estancia (
id_animal INT NOT NULL,
    id_hogar INT NOT NULL,
    id_persona INT NOT NULL,
    fecha_inicio TEXT NOT NULL,
    fecha_fin TEXT,
    motivo_salida TEXT,
    CONSTRAINT pk_estancia PRIMARY KEY (id_animal, id_hogar, id_persona, fecha_inicio),
    CONSTRAINT ck_estancia_fechas CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio),
    CONSTRAINT fk_estancia_animal FOREIGN KEY (id_animal)
        REFERENCES animal (id_animal) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_estancia_hogar FOREIGN KEY (id_hogar)
        REFERENCES hogar_temporal (id_hogar) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_estancia_rescatista FOREIGN KEY (id_persona)
        REFERENCES rescatista (id_persona) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_estancia_motivo_salida
    CHECK (motivo_salida IS NULL OR fecha_fin IS NOT NULL),
    CHECK (fecha_inicio IS NULL OR (strftime('%Y-%m-%d', fecha_inicio) IS NOT NULL AND strftime('%Y-%m-%d', fecha_inicio) = fecha_inicio)),
    CHECK (fecha_fin IS NULL OR (strftime('%Y-%m-%d', fecha_fin) IS NOT NULL AND strftime('%Y-%m-%d', fecha_fin) = fecha_fin)),
    CHECK (motivo_salida IS NULL OR length(motivo_salida) <= 100)
) STRICT;

CREATE TABLE solicitud_adopcion (
id_animal INT NOT NULL,
    id_persona INT NOT NULL,
    fecha_solicitud TEXT NOT NULL DEFAULT CURRENT_DATE,
    estado TEXT NOT NULL DEFAULT 'pendiente',
    observaciones TEXT,
    CONSTRAINT pk_solicitud_adopcion PRIMARY KEY (id_animal, id_persona, fecha_solicitud),
    CONSTRAINT fk_solicitud_animal FOREIGN KEY (id_animal)
        REFERENCES animal (id_animal) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_solicitud_adoptante FOREIGN KEY (id_persona)
        REFERENCES adoptante (id_persona) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT ck_solicitud_estado
    CHECK (estado IN ('pendiente', 'aprobada', 'rechazada', 'cancelada')),
    CONSTRAINT ck_solicitud_fecha
    CHECK (fecha_solicitud <= CURRENT_DATE),
    CHECK (fecha_solicitud IS NULL OR (strftime('%Y-%m-%d', fecha_solicitud) IS NOT NULL AND strftime('%Y-%m-%d', fecha_solicitud) = fecha_solicitud)),
    CHECK (estado IS NULL OR length(estado) <= 20),
    CHECK (observaciones IS NULL OR length(observaciones) <= 200)
) STRICT;

CREATE TABLE adopcion (
id_animal INT NOT NULL,
    id_persona INT NOT NULL,
    fecha_adopcion TEXT NOT NULL,
    fecha_devolucion TEXT,
    motivo_devolucion TEXT,
    CONSTRAINT pk_adopcion PRIMARY KEY (id_animal, id_persona, fecha_adopcion),
    CONSTRAINT ck_adopcion_fechas CHECK (fecha_devolucion IS NULL OR fecha_devolucion >= fecha_adopcion),
    CONSTRAINT fk_adopcion_animal FOREIGN KEY (id_animal)
        REFERENCES animal (id_animal) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_adopcion_adoptante FOREIGN KEY (id_persona)
        REFERENCES adoptante (id_persona) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_adopcion_fecha_no_futura
    CHECK (fecha_adopcion <= CURRENT_DATE),
    CONSTRAINT ck_adopcion_motivo_devolucion
    CHECK (motivo_devolucion IS NULL OR fecha_devolucion IS NOT NULL),
    CHECK (fecha_adopcion IS NULL OR (strftime('%Y-%m-%d', fecha_adopcion) IS NOT NULL AND strftime('%Y-%m-%d', fecha_adopcion) = fecha_adopcion)),
    CHECK (fecha_devolucion IS NULL OR (strftime('%Y-%m-%d', fecha_devolucion) IS NOT NULL AND strftime('%Y-%m-%d', fecha_devolucion) = fecha_devolucion)),
    CHECK (motivo_devolucion IS NULL OR length(motivo_devolucion) <= 200)
) STRICT;

CREATE TABLE seguimiento (
id_animal INT NOT NULL,
    id_persona INT NOT NULL,
    fecha_adopcion TEXT NOT NULL,
    num_seguimiento INT NOT NULL,
    fecha TEXT NOT NULL,
    medio TEXT NOT NULL,
    estado_del_animal TEXT NOT NULL,
    observaciones TEXT,
    CONSTRAINT pk_seguimiento PRIMARY KEY
        (id_animal, id_persona, fecha_adopcion, num_seguimiento),
    CONSTRAINT ck_seguimiento_numero CHECK (num_seguimiento > 0),
    CONSTRAINT fk_seguimiento_adopcion FOREIGN KEY
        (id_animal, id_persona, fecha_adopcion)
        REFERENCES adopcion (id_animal, id_persona, fecha_adopcion)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT ck_seguimiento_medio
    CHECK (medio IN ('visita', 'llamada', 'mensaje', 'videollamada')),
    CONSTRAINT ck_seguimiento_fecha
    CHECK (fecha >= fecha_adopcion),
    CHECK (fecha_adopcion IS NULL OR (strftime('%Y-%m-%d', fecha_adopcion) IS NOT NULL AND strftime('%Y-%m-%d', fecha_adopcion) = fecha_adopcion)),
    CHECK (fecha IS NULL OR (strftime('%Y-%m-%d', fecha) IS NOT NULL AND strftime('%Y-%m-%d', fecha) = fecha)),
    CHECK (medio IS NULL OR length(medio) <= 30),
    CHECK (estado_del_animal IS NULL OR length(estado_del_animal) <= 200),
    CHECK (observaciones IS NULL OR length(observaciones) <= 200)
) STRICT;

CREATE TABLE clinica (
id_clinica INT NOT NULL,
    nombre TEXT NOT NULL,
    direccion TEXT NOT NULL,
    telefono TEXT NOT NULL,
    tipo TEXT NOT NULL,
    CONSTRAINT pk_clinica PRIMARY KEY (id_clinica),
    CONSTRAINT uq_clinica_nombre_direccion
    UNIQUE (nombre, direccion),
    CONSTRAINT ck_clinica_tipo
    CHECK (tipo IN ('publica', 'privada', 'universitaria', 'asociacion_civil')),
    CHECK (nombre IS NULL OR length(nombre) <= 100),
    CHECK (direccion IS NULL OR length(direccion) <= 200),
    CHECK (telefono IS NULL OR length(telefono) <= 15),
    CHECK (regexp('^[0-9]{10}$', telefono)),
    CHECK (tipo IS NULL OR length(tipo) <= 30)
) STRICT;

CREATE TABLE vacuna (
id_vacuna INT NOT NULL,
    nombre TEXT NOT NULL,
    especie_destino TEXT NOT NULL,
    intervalo_refuerzo_dias INT,
    CONSTRAINT pk_vacuna PRIMARY KEY (id_vacuna),
    CONSTRAINT ck_vacuna_intervalo CHECK
        (intervalo_refuerzo_dias IS NULL OR intervalo_refuerzo_dias > 0),
    CONSTRAINT uq_vacuna_nombre_especie
    UNIQUE (nombre, especie_destino),
    CHECK (nombre IS NULL OR length(nombre) <= 80),
    CHECK (especie_destino IS NULL OR length(especie_destino) <= 30),
    CHECK (especie_destino IN ('perro','gato','otro'))
) STRICT;

CREATE TABLE atencion_medica (
id_animal INT NOT NULL,
    num_atencion INT NOT NULL,
    fecha TEXT NOT NULL DEFAULT CURRENT_DATE,
    tipo TEXT NOT NULL,
    observaciones TEXT,
    id_persona INT,
    id_clinica INT,
    CONSTRAINT pk_atencion_medica PRIMARY KEY (id_animal, num_atencion),
    CONSTRAINT ck_atencion_numero CHECK (num_atencion > 0),
    CONSTRAINT fk_atencion_animal FOREIGN KEY (id_animal)
        REFERENCES animal (id_animal) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_atencion_veterinario FOREIGN KEY (id_persona)
        REFERENCES veterinario (id_persona) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_atencion_clinica FOREIGN KEY (id_clinica)
        REFERENCES clinica (id_clinica) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT ck_atencion_tipo
    CHECK (tipo IN ('consulta', 'vacunacion', 'cirugia', 'tratamiento')),
    CONSTRAINT ck_atencion_fecha_no_futura
    CHECK (fecha <= CURRENT_DATE),
    CHECK (fecha IS NULL OR (strftime('%Y-%m-%d', fecha) IS NOT NULL AND strftime('%Y-%m-%d', fecha) = fecha)),
    CHECK (tipo IS NULL OR length(tipo) <= 30),
    CHECK (observaciones IS NULL OR length(observaciones) <= 300)
) STRICT;

CREATE TABLE vacunacion (
id_animal INT NOT NULL,
    num_atencion INT NOT NULL,
    dosis_num INT NOT NULL,
    fecha_proxima_dosis TEXT,
    id_vacuna INT NOT NULL,
    CONSTRAINT pk_vacunacion PRIMARY KEY (id_animal, num_atencion),
    CONSTRAINT ck_vacunacion_dosis CHECK (dosis_num > 0),
    CONSTRAINT fk_vacunacion_atencion FOREIGN KEY (id_animal, num_atencion)
        REFERENCES atencion_medica (id_animal, num_atencion)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_vacunacion_vacuna FOREIGN KEY (id_vacuna)
        REFERENCES vacuna (id_vacuna) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT uq_vacunacion_dosis
    UNIQUE (id_animal, id_vacuna, dosis_num),
    CHECK (fecha_proxima_dosis IS NULL OR (strftime('%Y-%m-%d', fecha_proxima_dosis) IS NOT NULL AND strftime('%Y-%m-%d', fecha_proxima_dosis) = fecha_proxima_dosis))
) STRICT;

CREATE TABLE cirugia (
id_animal INT NOT NULL,
    num_atencion INT NOT NULL,
    tipo_cirugia TEXT NOT NULL,
    complicaciones TEXT,
    CONSTRAINT pk_cirugia PRIMARY KEY (id_animal, num_atencion),
    CONSTRAINT fk_cirugia_atencion FOREIGN KEY (id_animal, num_atencion)
        REFERENCES atencion_medica (id_animal, num_atencion)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CHECK (tipo_cirugia IS NULL OR length(tipo_cirugia) <= 50),
    CHECK (complicaciones IS NULL OR length(complicaciones) <= 200)
) STRICT;

CREATE TABLE tratamiento (
id_animal INT NOT NULL,
    num_atencion INT NOT NULL,
    diagnostico TEXT NOT NULL,
    duracion_dias INT NOT NULL,
    CONSTRAINT pk_tratamiento PRIMARY KEY (id_animal, num_atencion),
    CONSTRAINT ck_tratamiento_duracion CHECK (duracion_dias > 0),
    CONSTRAINT fk_tratamiento_atencion FOREIGN KEY (id_animal, num_atencion)
        REFERENCES atencion_medica (id_animal, num_atencion)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CHECK (diagnostico IS NULL OR length(diagnostico) <= 200)
) STRICT;

CREATE UNIQUE INDEX ux_estancia_abierta
    ON estancia (id_animal) WHERE fecha_fin IS NULL;

CREATE UNIQUE INDEX ux_adopcion_vigente
    ON adopcion (id_animal) WHERE fecha_devolucion IS NULL;

CREATE TABLE normalizacion_zona (id_zona INT NOT NULL PRIMARY KEY, colonia TEXT NOT NULL, municipio TEXT NOT NULL, entidad TEXT NOT NULL, UNIQUE(colonia,municipio,entidad)) STRICT;

CREATE TABLE normalizacion_rescate (id_rescate INT NOT NULL PRIMARY KEY, descripcion_lugar TEXT NOT NULL, fecha_hora TEXT NOT NULL, condicion_inicial TEXT NOT NULL, tipo_ingreso TEXT NOT NULL, id_zona INT NOT NULL REFERENCES normalizacion_zona(id_zona) ON DELETE RESTRICT ON UPDATE CASCADE) STRICT;

CREATE VIEW normalizacion_rescate_zona AS SELECT r.*,z.colonia,z.municipio,z.entidad FROM normalizacion_rescate r JOIN normalizacion_zona z USING(id_zona);
