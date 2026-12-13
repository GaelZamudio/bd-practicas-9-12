# Referencia del esquema — huellared

Generada desde el catálogo de PostgreSQL; no editar columnas a mano.

Gestor: PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit

Base: huellared_p912

## adopcion

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_animal | integer | False |  |
| id_persona | integer | False |  |
| fecha_adopcion | date | False |  |
| fecha_devolucion | date | True |  |
| motivo_devolucion | character varying(200) | True |  |

```sql
-- ck_adopcion_fecha_no_futura
CHECK ((fecha_adopcion <= CURRENT_DATE));
-- ck_adopcion_fechas
CHECK (((fecha_devolucion IS NULL) OR (fecha_devolucion >= fecha_adopcion)));
-- ck_adopcion_motivo_devolucion
CHECK (((motivo_devolucion IS NULL) OR (fecha_devolucion IS NOT NULL)));
-- fk_adopcion_adoptante
FOREIGN KEY (id_persona) REFERENCES adoptante(id_persona) ON UPDATE CASCADE ON DELETE RESTRICT;
-- fk_adopcion_animal
FOREIGN KEY (id_animal) REFERENCES animal(id_animal) ON UPDATE CASCADE ON DELETE RESTRICT;
-- pk_adopcion
PRIMARY KEY (id_animal, id_persona, fecha_adopcion);
```

```sql
CREATE UNIQUE INDEX pk_adopcion ON public.adopcion USING btree (id_animal, id_persona, fecha_adopcion);
CREATE UNIQUE INDEX ux_adopcion_vigente ON public.adopcion USING btree (id_animal) WHERE (fecha_devolucion IS NULL);
```

## adoptante

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_persona | integer | False |  |
| tipo_vivienda | character varying(30) | False |  |
| tiene_patio | boolean | False |  |
| otras_mascotas | boolean | False |  |

```sql
-- ck_adoptante_tipo_vivienda
CHECK (((tipo_vivienda)::text = ANY ((ARRAY['casa'::character varying, 'departamento'::character varying, 'vecindad'::character varying, 'otro'::character varying])::text[])));
-- fk_adoptante_persona
FOREIGN KEY (id_persona) REFERENCES persona(id_persona) ON UPDATE CASCADE ON DELETE CASCADE;
-- pk_adoptante
PRIMARY KEY (id_persona);
```

```sql
CREATE UNIQUE INDEX pk_adoptante ON public.adoptante USING btree (id_persona);
```

## animal

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_animal | integer | False |  |
| nombre | character varying(50) | True |  |
| especie | especie_t | False |  |
| sexo | character varying(10) | False |  |
| fecha_nacimiento_aprox | date | True |  |
| color | character varying(50) | True |  |
| senas | character varying(200) | True |  |
| estado_actual | character varying(30) | False | 'rescatado'::character varying |
| id_rescate | integer | False |  |
| id_madre | integer | True |  |

```sql
-- ck_animal_estado_actual
CHECK (((estado_actual)::text = ANY ((ARRAY['rescatado'::character varying, 'en_atencion'::character varying, 'en_hogar_temporal'::character varying, 'disponible_adopcion'::character varying, 'adoptado'::character varying, 'fallecido'::character varying])::text[])));
-- ck_animal_fecha_nacimiento
CHECK ((fecha_nacimiento_aprox <= CURRENT_DATE));
-- ck_animal_no_es_su_madre
CHECK (((id_madre IS NULL) OR (id_madre <> id_animal)));
-- ck_animal_sexo
CHECK (((sexo)::text = ANY ((ARRAY['macho'::character varying, 'hembra'::character varying])::text[])));
-- fk_animal_madre
FOREIGN KEY (id_madre) REFERENCES animal(id_animal) ON UPDATE CASCADE ON DELETE SET NULL;
-- fk_animal_rescate
FOREIGN KEY (id_rescate) REFERENCES rescate(id_rescate) ON UPDATE CASCADE ON DELETE RESTRICT;
-- pk_animal
PRIMARY KEY (id_animal);
```

```sql
CREATE UNIQUE INDEX pk_animal ON public.animal USING btree (id_animal);
```

## atencion_medica

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_animal | integer | False |  |
| num_atencion | integer | False |  |
| fecha | date | False | CURRENT_DATE |
| tipo | character varying(30) | False |  |
| observaciones | character varying(300) | True |  |
| id_persona | integer | True |  |
| id_clinica | integer | True |  |

```sql
-- ck_atencion_fecha_no_futura
CHECK ((fecha <= CURRENT_DATE));
-- ck_atencion_numero
CHECK ((num_atencion > 0));
-- ck_atencion_tipo
CHECK (((tipo)::text = ANY ((ARRAY['consulta'::character varying, 'vacunacion'::character varying, 'cirugia'::character varying, 'tratamiento'::character varying])::text[])));
-- fk_atencion_animal
FOREIGN KEY (id_animal) REFERENCES animal(id_animal) ON UPDATE CASCADE ON DELETE CASCADE;
-- fk_atencion_clinica
FOREIGN KEY (id_clinica) REFERENCES clinica(id_clinica) ON UPDATE CASCADE ON DELETE SET NULL;
-- fk_atencion_veterinario
FOREIGN KEY (id_persona) REFERENCES veterinario(id_persona) ON UPDATE CASCADE ON DELETE SET NULL;
-- pk_atencion_medica
PRIMARY KEY (id_animal, num_atencion);
```

```sql
CREATE UNIQUE INDEX pk_atencion_medica ON public.atencion_medica USING btree (id_animal, num_atencion);
```

## cirugia

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_animal | integer | False |  |
| num_atencion | integer | False |  |
| tipo_cirugia | character varying(50) | False |  |
| complicaciones | character varying(200) | True |  |

```sql
-- fk_cirugia_atencion
FOREIGN KEY (id_animal, num_atencion) REFERENCES atencion_medica(id_animal, num_atencion) ON UPDATE CASCADE ON DELETE CASCADE;
-- pk_cirugia
PRIMARY KEY (id_animal, num_atencion);
```

```sql
CREATE UNIQUE INDEX pk_cirugia ON public.cirugia USING btree (id_animal, num_atencion);
```

## clinica

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_clinica | integer | False |  |
| nombre | character varying(100) | False |  |
| direccion | character varying(200) | False |  |
| telefono | d_telefono | False |  |
| tipo | character varying(30) | False |  |

```sql
-- ck_clinica_tipo
CHECK (((tipo)::text = ANY ((ARRAY['publica'::character varying, 'privada'::character varying, 'universitaria'::character varying, 'asociacion_civil'::character varying])::text[])));
-- pk_clinica
PRIMARY KEY (id_clinica);
-- uq_clinica_nombre_direccion
UNIQUE (nombre, direccion);
```

```sql
CREATE UNIQUE INDEX pk_clinica ON public.clinica USING btree (id_clinica);
CREATE UNIQUE INDEX uq_clinica_nombre_direccion ON public.clinica USING btree (nombre, direccion);
```

## estancia

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_animal | integer | False |  |
| id_hogar | integer | False |  |
| id_persona | integer | False |  |
| fecha_inicio | date | False |  |
| fecha_fin | date | True |  |
| motivo_salida | character varying(100) | True |  |

```sql
-- ck_estancia_fechas
CHECK (((fecha_fin IS NULL) OR (fecha_fin >= fecha_inicio)));
-- ck_estancia_motivo_salida
CHECK (((motivo_salida IS NULL) OR (fecha_fin IS NOT NULL)));
-- fk_estancia_animal
FOREIGN KEY (id_animal) REFERENCES animal(id_animal) ON UPDATE CASCADE ON DELETE CASCADE;
-- fk_estancia_hogar
FOREIGN KEY (id_hogar) REFERENCES hogar_temporal(id_hogar) ON UPDATE CASCADE ON DELETE RESTRICT;
-- fk_estancia_rescatista
FOREIGN KEY (id_persona) REFERENCES rescatista(id_persona) ON UPDATE CASCADE ON DELETE RESTRICT;
-- pk_estancia
PRIMARY KEY (id_animal, id_hogar, id_persona, fecha_inicio);
```

```sql
CREATE UNIQUE INDEX pk_estancia ON public.estancia USING btree (id_animal, id_hogar, id_persona, fecha_inicio);
CREATE UNIQUE INDEX ux_estancia_abierta ON public.estancia USING btree (id_animal) WHERE (fecha_fin IS NULL);
```

## gato

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_animal | integer | False |  |
| resultado_fiv | boolean | True |  |
| resultado_felv | boolean | True |  |

```sql
-- fk_gato_animal
FOREIGN KEY (id_animal) REFERENCES animal(id_animal) ON UPDATE CASCADE ON DELETE CASCADE;
-- pk_gato
PRIMARY KEY (id_animal);
```

```sql
CREATE UNIQUE INDEX pk_gato ON public.gato USING btree (id_animal);
```

## hogar_especie

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_hogar | integer | False |  |
| especie | especie_t | False |  |

```sql
-- fk_hogar_especie_hogar
FOREIGN KEY (id_hogar) REFERENCES hogar_temporal(id_hogar) ON UPDATE CASCADE ON DELETE CASCADE;
-- pk_hogar_especie
PRIMARY KEY (id_hogar, especie);
```

```sql
CREATE UNIQUE INDEX pk_hogar_especie ON public.hogar_especie USING btree (id_hogar, especie);
```

## hogar_temporal

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_hogar | integer | False |  |
| alias | character varying(50) | True |  |
| calle | character varying(100) | False |  |
| numero | character varying(10) | False |  |
| cp | character(5) | False |  |
| capacidad_max | integer | False |  |
| activo | boolean | False | true |
| id_persona | integer | False |  |
| id_zona | integer | False |  |

```sql
-- ck_hogar_capacidad
CHECK ((capacidad_max > 0));
-- ck_hogar_cp_formato
CHECK ((cp ~ '^[0-9]{5}$'::text));
-- fk_hogar_persona
FOREIGN KEY (id_persona) REFERENCES persona(id_persona) ON UPDATE CASCADE ON DELETE RESTRICT;
-- fk_hogar_zona
FOREIGN KEY (id_zona) REFERENCES zona(id_zona) ON UPDATE CASCADE ON DELETE RESTRICT;
-- pk_hogar_temporal
PRIMARY KEY (id_hogar);
```

```sql
CREATE UNIQUE INDEX pk_hogar_temporal ON public.hogar_temporal USING btree (id_hogar);
```

## otro

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_animal | integer | False |  |
| descripcion_especie | character varying(100) | False |  |
| cuidados_especiales | character varying(200) | True |  |

```sql
-- fk_otro_animal
FOREIGN KEY (id_animal) REFERENCES animal(id_animal) ON UPDATE CASCADE ON DELETE CASCADE;
-- pk_otro
PRIMARY KEY (id_animal);
```

```sql
CREATE UNIQUE INDEX pk_otro ON public.otro USING btree (id_animal);
```

## perro

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_animal | integer | False |  |
| tamano | character varying(20) | False |  |
| nivel_energia | character varying(20) | False |  |
| apto_con_ninos | boolean | False |  |

```sql
-- ck_perro_nivel_energia
CHECK (((nivel_energia)::text = ANY ((ARRAY['bajo'::character varying, 'medio'::character varying, 'alto'::character varying])::text[])));
-- ck_perro_tamano
CHECK (((tamano)::text = ANY ((ARRAY['chico'::character varying, 'mediano'::character varying, 'grande'::character varying])::text[])));
-- fk_perro_animal
FOREIGN KEY (id_animal) REFERENCES animal(id_animal) ON UPDATE CASCADE ON DELETE CASCADE;
-- pk_perro
PRIMARY KEY (id_animal);
```

```sql
CREATE UNIQUE INDEX pk_perro ON public.perro USING btree (id_animal);
```

## persona

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_persona | integer | False |  |
| nombres | character varying(60) | False |  |
| ap_paterno | character varying(50) | False |  |
| ap_materno | character varying(50) | True |  |
| telefono | d_telefono | False |  |
| correo | character varying(100) | True |  |
| fecha_registro | date | False | CURRENT_DATE |

```sql
-- ck_persona_correo_formato
CHECK (((correo)::text ~* '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$'::text));
-- ck_persona_correo_minusculas
CHECK (((correo)::text = lower((correo)::text)));
-- ck_persona_fecha_registro
CHECK ((fecha_registro <= CURRENT_DATE));
-- ck_persona_nombre_no_vacio
CHECK (((length(btrim((nombres)::text)) > 0) AND (length(btrim((ap_paterno)::text)) > 0)));
-- pk_persona
PRIMARY KEY (id_persona);
-- uq_persona_correo
UNIQUE (correo);
```

```sql
CREATE UNIQUE INDEX pk_persona ON public.persona USING btree (id_persona);
CREATE UNIQUE INDEX uq_persona_correo ON public.persona USING btree (correo);
```

## rescate

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_rescate | integer | False |  |
| descripcion_lugar | character varying(200) | False |  |
| fecha_hora | timestamp without time zone | False |  |
| condicion_inicial | character varying(200) | False |  |
| tipo_ingreso | character varying(30) | False |  |
| id_zona | integer | False |  |

```sql
-- ck_rescate_fecha_hora
CHECK ((fecha_hora <= LOCALTIMESTAMP));
-- ck_rescate_tipo_ingreso
CHECK (((tipo_ingreso)::text = ANY ((ARRAY['rescate_en_calle'::character varying, 'reporte_ciudadano'::character varying, 'entrega_voluntaria'::character varying])::text[])));
-- fk_rescate_zona
FOREIGN KEY (id_zona) REFERENCES zona(id_zona) ON UPDATE CASCADE ON DELETE RESTRICT;
-- pk_rescate
PRIMARY KEY (id_rescate);
```

```sql
CREATE UNIQUE INDEX pk_rescate ON public.rescate USING btree (id_rescate);
```

## rescate_rescatista

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_rescate | integer | False |  |
| id_persona | integer | False |  |

```sql
-- fk_rescate_rescatista_rescate
FOREIGN KEY (id_rescate) REFERENCES rescate(id_rescate) ON UPDATE CASCADE ON DELETE CASCADE;
-- fk_rescate_rescatista_rescatista
FOREIGN KEY (id_persona) REFERENCES rescatista(id_persona) ON UPDATE CASCADE ON DELETE RESTRICT;
-- pk_rescate_rescatista
PRIMARY KEY (id_rescate, id_persona);
```

```sql
CREATE UNIQUE INDEX pk_rescate_rescatista ON public.rescate_rescatista USING btree (id_rescate, id_persona);
```

## rescatista

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_persona | integer | False |  |
| vehiculo_propio | boolean | False |  |
| disponibilidad | character varying(50) | True |  |

```sql
-- fk_rescatista_persona
FOREIGN KEY (id_persona) REFERENCES persona(id_persona) ON UPDATE CASCADE ON DELETE CASCADE;
-- pk_rescatista
PRIMARY KEY (id_persona);
```

```sql
CREATE UNIQUE INDEX pk_rescatista ON public.rescatista USING btree (id_persona);
```

## seguimiento

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_animal | integer | False |  |
| id_persona | integer | False |  |
| fecha_adopcion | date | False |  |
| num_seguimiento | integer | False |  |
| fecha | date | False |  |
| medio | character varying(30) | False |  |
| estado_del_animal | character varying(200) | False |  |
| observaciones | character varying(200) | True |  |

```sql
-- ck_seguimiento_fecha
CHECK ((fecha >= fecha_adopcion));
-- ck_seguimiento_medio
CHECK (((medio)::text = ANY ((ARRAY['visita'::character varying, 'llamada'::character varying, 'mensaje'::character varying, 'videollamada'::character varying])::text[])));
-- ck_seguimiento_numero
CHECK ((num_seguimiento > 0));
-- fk_seguimiento_adopcion
FOREIGN KEY (id_animal, id_persona, fecha_adopcion) REFERENCES adopcion(id_animal, id_persona, fecha_adopcion) ON UPDATE CASCADE ON DELETE CASCADE;
-- pk_seguimiento
PRIMARY KEY (id_animal, id_persona, fecha_adopcion, num_seguimiento);
```

```sql
CREATE UNIQUE INDEX pk_seguimiento ON public.seguimiento USING btree (id_animal, id_persona, fecha_adopcion, num_seguimiento);
```

## solicitud_adopcion

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_animal | integer | False |  |
| id_persona | integer | False |  |
| fecha_solicitud | date | False | CURRENT_DATE |
| estado | character varying(20) | False | 'pendiente'::character varying |
| observaciones | character varying(200) | True |  |

```sql
-- ck_solicitud_estado
CHECK (((estado)::text = ANY ((ARRAY['pendiente'::character varying, 'aprobada'::character varying, 'rechazada'::character varying, 'cancelada'::character varying])::text[])));
-- ck_solicitud_fecha
CHECK ((fecha_solicitud <= CURRENT_DATE));
-- fk_solicitud_adoptante
FOREIGN KEY (id_persona) REFERENCES adoptante(id_persona) ON UPDATE CASCADE ON DELETE CASCADE;
-- fk_solicitud_animal
FOREIGN KEY (id_animal) REFERENCES animal(id_animal) ON UPDATE CASCADE ON DELETE CASCADE;
-- pk_solicitud_adopcion
PRIMARY KEY (id_animal, id_persona, fecha_solicitud);
```

```sql
CREATE UNIQUE INDEX pk_solicitud_adopcion ON public.solicitud_adopcion USING btree (id_animal, id_persona, fecha_solicitud);
```

## tratamiento

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_animal | integer | False |  |
| num_atencion | integer | False |  |
| diagnostico | character varying(200) | False |  |
| duracion_dias | integer | False |  |

```sql
-- ck_tratamiento_duracion
CHECK ((duracion_dias > 0));
-- fk_tratamiento_atencion
FOREIGN KEY (id_animal, num_atencion) REFERENCES atencion_medica(id_animal, num_atencion) ON UPDATE CASCADE ON DELETE CASCADE;
-- pk_tratamiento
PRIMARY KEY (id_animal, num_atencion);
```

```sql
CREATE UNIQUE INDEX pk_tratamiento ON public.tratamiento USING btree (id_animal, num_atencion);
```

## vacuna

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_vacuna | integer | False |  |
| nombre | character varying(80) | False |  |
| especie_destino | especie_t | False |  |
| intervalo_refuerzo_dias | integer | True |  |

```sql
-- ck_vacuna_intervalo
CHECK (((intervalo_refuerzo_dias IS NULL) OR (intervalo_refuerzo_dias > 0)));
-- pk_vacuna
PRIMARY KEY (id_vacuna);
-- uq_vacuna_nombre_especie
UNIQUE (nombre, especie_destino);
```

```sql
CREATE UNIQUE INDEX pk_vacuna ON public.vacuna USING btree (id_vacuna);
CREATE UNIQUE INDEX uq_vacuna_nombre_especie ON public.vacuna USING btree (nombre, especie_destino);
```

## vacunacion

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_animal | integer | False |  |
| num_atencion | integer | False |  |
| dosis_num | integer | False |  |
| fecha_proxima_dosis | date | True |  |
| id_vacuna | integer | False |  |

```sql
-- ck_vacunacion_dosis
CHECK ((dosis_num > 0));
-- fk_vacunacion_atencion
FOREIGN KEY (id_animal, num_atencion) REFERENCES atencion_medica(id_animal, num_atencion) ON UPDATE CASCADE ON DELETE CASCADE;
-- fk_vacunacion_vacuna
FOREIGN KEY (id_vacuna) REFERENCES vacuna(id_vacuna) ON UPDATE CASCADE ON DELETE RESTRICT;
-- pk_vacunacion
PRIMARY KEY (id_animal, num_atencion);
-- uq_vacunacion_dosis
UNIQUE (id_animal, id_vacuna, dosis_num);
```

```sql
CREATE UNIQUE INDEX pk_vacunacion ON public.vacunacion USING btree (id_animal, num_atencion);
CREATE UNIQUE INDEX uq_vacunacion_dosis ON public.vacunacion USING btree (id_animal, id_vacuna, dosis_num);
```

## veterinario

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_persona | integer | False |  |
| cedula | character varying(20) | False |  |
| especialidad | character varying(50) | True |  |

```sql
-- ck_veterinario_cedula_formato
CHECK (((cedula)::text ~ '^[0-9]{7,8}$'::text));
-- fk_veterinario_persona
FOREIGN KEY (id_persona) REFERENCES persona(id_persona) ON UPDATE CASCADE ON DELETE CASCADE;
-- pk_veterinario
PRIMARY KEY (id_persona);
-- uq_veterinario_cedula
UNIQUE (cedula);
```

```sql
CREATE UNIQUE INDEX pk_veterinario ON public.veterinario USING btree (id_persona);
CREATE UNIQUE INDEX uq_veterinario_cedula ON public.veterinario USING btree (cedula);
```

## zona

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_zona | integer | False |  |
| colonia | character varying(80) | False |  |
| municipio | character varying(80) | False |  |
| entidad | character varying(50) | False |  |

```sql
-- pk_zona
PRIMARY KEY (id_zona);
-- uq_zona_ubicacion
UNIQUE (colonia, municipio, entidad);
```

```sql
CREATE UNIQUE INDEX pk_zona ON public.zona USING btree (id_zona);
CREATE UNIQUE INDEX uq_zona_ubicacion ON public.zona USING btree (colonia, municipio, entidad);
```

## Dominio, datos y permisos
23 tablas operativas de rescate, hogares, adopciones y salud. Datos sintéticos semilla 20261105. Los IDs se asignan al insertar; nombres y otros atributos pueden ser NULL. No inferir claves desde unas pocas filas. Las FK son compuestas en seguimiento y subtipos médicos.
Tipos especiales: especie_t = perro/gato/otro; d_telefono = diez dígitos. Ver restricciones de dominio en base/huellared/migraciones/001-dominios.sql y reglas adicionales por migración.
[Matriz heredada](permisos-heredados.md). Para relaciones y datos de muestra: [grupo](../../practica6-8/relax/grupo.txt). Base completa para 3.1; muestra temporal únicamente para equivalencia con RelaX.
Reglas no impuestas todavía: compatibilidad exhaustiva de subtipos, mínimos del lado padre de relaciones y reglas cruzadas deben justificarse; no asumir que una FK las verifica.
