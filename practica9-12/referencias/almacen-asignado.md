# Referencia del esquema — almacen-asignado

Generada desde el catálogo de PostgreSQL; no editar columnas a mano.

Gestor: PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit

Base: sismos_p912

## dim_economia

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_economia | integer | False |  |
| nombre_entidad | character varying(100) | True |  |
| entidad | double precision | True |  |
| produccion_bruta_total | double precision | True |  |
| insumos_utilizados | double precision | True |  |
| consumo_intermedio | double precision | True |  |
| valor_agregado | double precision | True |  |
| formacion_capital | double precision | True |  |
| activos_fijos_adquiridos | double precision | True |  |

```sql
-- dim_economia_pkey
PRIMARY KEY (id_economia);
```

```sql
CREATE UNIQUE INDEX dim_economia_pkey ON public.dim_economia USING btree (id_economia);
```

## dim_sismos

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_sismo | integer | False |  |
| magnitud | double precision | True |  |
| latitud | double precision | True |  |
| longitud | double precision | True |  |
| profundidad | double precision | True |  |
| referencia_de_localizacion | character varying(100) | True |  |
| estado | character varying(100) | True |  |
| nombre_estado | character varying(100) | True |  |

```sql
-- dim_sismos_pkey
PRIMARY KEY (id_sismo);
```

```sql
CREATE UNIQUE INDEX dim_sismos_pkey ON public.dim_sismos USING btree (id_sismo);
```

## dim_tiempo

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_tiempo | integer | False |  |
| hora_utc | time without time zone | True |  |
| fecha | date | True |  |
| anio | integer | True |  |
| mes | integer | True |  |
| dia | integer | True |  |
| trimestre | integer | True |  |

```sql
-- dim_tiempo_pkey
PRIMARY KEY (id_tiempo);
```

```sql
CREATE UNIQUE INDEX dim_tiempo_pkey ON public.dim_tiempo USING btree (id_tiempo);
```

## dim_zonas

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_zonas | integer | False |  |
| entidad | integer | True |  |
| nom_ent | character varying(100) | True |  |
| pobtot | bigint | True |  |
| pobfem | bigint | True |  |
| pobmas | bigint | True |  |

```sql
-- dim_zonas_pkey
PRIMARY KEY (id_zonas);
```

```sql
CREATE UNIQUE INDEX dim_zonas_pkey ON public.dim_zonas USING btree (id_zonas);
```

## fact_impacto_sismos_imputed

| Columna | Tipo efectivo | NULL | Default |
|---|---|---|---|
| id_sismo | integer | True |  |
| id_zonas | integer | True |  |
| id_economia | integer | True |  |
| id_tiempo | integer | True |  |
| poblacion_afectada | bigint | True |  |
| impacto_economico | double precision | True |  |
| determinante_de_riesgo | double precision | True |  |
| riesgo_proporcional | double precision | True |  |
| indice_zscore | double precision | True |  |

```sql
-- fact_impacto_sismos_imputed_id_economia_fkey
FOREIGN KEY (id_economia) REFERENCES dim_economia(id_economia);
-- fact_impacto_sismos_imputed_id_sismo_fkey
FOREIGN KEY (id_sismo) REFERENCES dim_sismos(id_sismo);
-- fact_impacto_sismos_imputed_id_tiempo_fkey
FOREIGN KEY (id_tiempo) REFERENCES dim_tiempo(id_tiempo);
-- fact_impacto_sismos_imputed_id_zonas_fkey
FOREIGN KEY (id_zonas) REFERENCES dim_zonas(id_zonas);
```

```sql
```

## Procedencia y comparación
Cuatro dimensiones y fact_impacto_sismos_imputed. Esta tabla de hechos no tiene PK/UNIQUE: evitar asumir ausencia de duplicados.
[Referencias y consultas del tablero](../../base/sismos/referencias/consultas-origen.md). Fuente: https://github.com/GaelZamudio/Seismic-Data-Visualization-System, revisión heredada 8569667cf4f46fab640dba3f82a7b324ca7efaf7. Artículo citado por el proyecto: DOI 10.24275/AZC2026E1004. Conservar licencia MIT. Contrastar filtros, granularidad y faltantes; no inventar cifras del artículo.
