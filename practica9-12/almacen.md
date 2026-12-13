# Consultas del almacén — 3.4

Responsable: Alejandro.

Usar base/sismos sin modificar sus datos. Referencias en referencias/almacen-asignado.md.

Cómo se unen las dimensiones: `dim_sismos` y `dim_tiempo` tienen las mismas 319,592 filas y en la tabla de hechos `fact_impacto_sismos_imputed` las 196,576 filas cumplen `id_sismo = id_tiempo`; por eso cada sismo se une con su fecha mediante `t.id_tiempo = s.id_sismo`. Se usan las dimensiones y no la tabla de hechos, porque la de hechos solo conserva los sismos que tienen datos económicos imputados (por ejemplo, en 2018 tiene 25,250 sismos y no 30,407) y las cifras no se podrían comparar con las del SSN.

Comando: `docker compose run --rm tareas consultas --grupo 3.4`.

## 1 — Pregunta, dimensiones, SQL, resultado, fuente, comparación y diferencias

Pregunta: ¿Cuántos sismos registró el catálogo cada año de 2015 a 2024, cuál fue la magnitud máxima y cuánto cambió frente al año anterior?

Dimensiones: tiempo (`dim_tiempo.anio`) y medida de `dim_sismos` (conteo y magnitud máxima). Ventana: `LAG` para comparar contra el año anterior.

SQL: [almacen/01-analitica.sql](almacen/01-analitica.sql)

```sql
SELECT t.anio,
       COUNT(*) AS sismos,
       MAX(s.magnitud) AS magnitud_maxima,
       COUNT(*) - LAG(COUNT(*)) OVER (ORDER BY t.anio) AS cambio_vs_anio_anterior
FROM dim_sismos s
JOIN dim_tiempo t ON t.id_tiempo = s.id_sismo
WHERE t.anio BETWEEN 2015 AND 2024
GROUP BY t.anio
ORDER BY t.anio;
```

Resultado: **10 filas**.

| anio | sismos | magnitud_maxima | cambio_vs_anio_anterior |
| --- | --- | --- | --- |
| 2015 | 10945 | 6.6 | NULL |
| 2016 | 15547 | 6.6 | 4602 |
| 2017 | 26563 | 8.2 | 11016 |
| 2018 | 30407 | 7.2 | 3844 |
| 2019 | 26442 | 6.5 | -3965 |
| 2020 | 30130 | 7.4 | 3688 |
| 2021 | 29030 | 7.1 | -1100 |
| 2022 | 29872 | 7.7 | 842 |
| 2023 | 24117 | 6.5 | -5755 |
| 2024 | 33334 | 6.3 | 9217 |

Fuente y comparación: según notas que citan al Servicio Sismológico Nacional (SSN), 2018 fue el año con más sismos desde 2017, con **30,407**, seguido de 2020 con **30,130**. El almacén da exactamente esos dos números. Otra nota del SSN reportó para 2015 y 2016 unos 10,946 y 15,460 sismos, y para 2017 unos 26,413; el almacén da 10,945, 15,547 y 26,563.

Diferencias: en 2015–2017 hay diferencias pequeñas (1 a 150 sismos), porque esas notas se publicaron poco después de terminar el año y el SSN sigue revisando su catálogo, agregando o reubicando eventos. 2024 sale como el año más alto (33,334), pero eso no aparece en las notas, que son anteriores. El salto de 2017 (+11,016) coincide con las réplicas del sismo de magnitud 8.2 del 7 de septiembre.

## 2 — Pregunta, dimensiones, SQL, resultado, fuente, comparación y diferencias

Pregunta: ¿Qué estados concentraron más epicentros en 2017 y qué porcentaje del total del año representa cada uno?

Dimensiones: lugar (`dim_sismos.nombre_estado`) filtrado por tiempo (`dim_tiempo.anio = 2017`). Ventanas: `RANK()` para el lugar y `SUM(COUNT(*)) OVER ()` para el total del año.

SQL: [almacen/02-analitica.sql](almacen/02-analitica.sql)

```sql
SELECT RANK() OVER (ORDER BY COUNT(*) DESC) AS lugar,
       COALESCE(NULLIF(s.nombre_estado, ''), '(sin estado: mar o frontera)') AS estado,
       COUNT(*) AS sismos,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS porcentaje
FROM dim_sismos s
JOIN dim_tiempo t ON t.id_tiempo = s.id_sismo
WHERE t.anio = 2017
GROUP BY COALESCE(NULLIF(s.nombre_estado, ''), '(sin estado: mar o frontera)')
ORDER BY lugar, estado
LIMIT 8;
```

Resultado: **8 filas**.

| lugar | estado | sismos | porcentaje |
| --- | --- | --- | --- |
| 1 | Oaxaca | 13213 | 49.7 |
| 2 | (sin estado: mar o frontera) | 7467 | 28.1 |
| 3 | Guerrero | 3392 | 12.8 |
| 4 | Jalisco | 670 | 2.5 |
| 5 | Colima | 617 | 2.3 |
| 6 | Veracruz | 432 | 1.6 |
| 7 | Baja California Sur | 185 | 0.7 |
| 8 | Sinaloa | 122 | 0.5 |

Fuente y comparación: la nota del SSN sobre 2017 dice que Oaxaca concentró casi la mitad de los epicentros del año por las réplicas del sismo de 8.2. El almacén da **49.7 %** para Oaxaca, lo que coincide.

Diferencias: el 28.1 % de los sismos no tiene estado (`nombre_estado` vacío), sin que este campo permita determinar la causa; la consulta los muestra en una fila aparte en vez de ocultarlos. Si se quitaran, Oaxaca pasaría a ser cerca del 69 % de los sismos con estado, así que el porcentaje depende de qué se toma como total.

## 3 — Pregunta, dimensiones, SQL, resultado, fuente, comparación y diferencias

Pregunta: ¿Cuántos sismos hubo cada mes de 2017 y cuántos se habían acumulado en el año al cierre de cada mes?

Dimensiones: tiempo (`dim_tiempo.mes`) filtrado por `anio = 2017`. Ventana con marco explícito: `SUM(...) OVER (ORDER BY mes ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)`.

SQL: [almacen/03-analitica.sql](almacen/03-analitica.sql)

```sql
SELECT t.mes,
       COUNT(*) AS sismos,
       SUM(COUNT(*)) OVER (ORDER BY t.mes
                           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS acumulado,
       MAX(s.magnitud) AS magnitud_maxima
FROM dim_sismos s
JOIN dim_tiempo t ON t.id_tiempo = s.id_sismo
WHERE t.anio = 2017
GROUP BY t.mes
ORDER BY t.mes;
```

Resultado: **12 filas**.

| mes | sismos | acumulado | magnitud_maxima |
| --- | --- | --- | --- |
| 1 | 1247 | 1247 | 5.1 |
| 2 | 1164 | 2411 | 5 |
| 3 | 1370 | 3781 | 5.5 |
| 4 | 1043 | 4824 | 4.7 |
| 5 | 1361 | 6185 | 5.7 |
| 6 | 1426 | 7611 | 6.9 |
| 7 | 1429 | 9040 | 4.9 |
| 8 | 1561 | 10601 | 5.3 |
| 9 | 5845 | 16446 | 8.2 |
| 10 | 3804 | 20250 | 5.5 |
| 11 | 3241 | 23491 | 5.6 |
| 12 | 3072 | 26563 | 5.2 |

Fuente y comparación: una nota de octubre de 2017 informó que en septiembre de ese año hubo más de 5 mil sismos. El almacén da **5,845** en septiembre, con magnitud máxima 8.2 (sismo de Pijijiapan del 7 de septiembre). El acumulado de diciembre (26,563) es el mismo total de 2017 de la consulta 1, lo que comprueba la suma.

Diferencias: la nota da una cifra redondeada y se escribió antes del cierre del catálogo. También se ve que octubre a diciembre siguen altos (3,000–3,800 por mes, más del doble que enero a agosto) por las réplicas, algo que el total anual no muestra.

Fuentes consultadas para comparar:

- [ADN40 — ¿Cuál ha sido el año con más sismos en México desde 2017?](https://www.adn40.mx/ciencia/cual-ha-sido-el-ano-con-mas-sismos-en-mexico-desde-el-19-septiembre-de-2017-hasta-hoy/)
- [Eje Central — México registró más de 26 mil sismos en 2017](https://www.ejecentral.com.mx/mexico-registro-mas-de-26-mil-sismos-en-2017)
- [ADN40 — Se registraron más de 5 mil sismos en septiembre](https://www.adn40.mx/noticia/mexico/notas/2017-10-29-11-10/se-registraron-mas-de-5-mil-sismos-en-septiembre/)

## Contraste con el tablero del proyecto asignado

Se reprodujo en PostgreSQL la [consulta del tablero](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/blob/8569667cf4f46fab640dba3f82a7b324ca7efaf7/src/datos_sismicos.php#L207-L247) sin umbral de magnitud. Las tres consultas anteriores emparejan los identificadores de tiempo y sismo como supuesto del catálogo. La tabla de hechos confirma esa igualdad solo para sus propias filas. El tablero exige que exista un hecho asociado y usa su clave de tiempo.

| Indicador | Catálogo | Consulta del tablero |
|---|---:|---:|
| Eventos de 2017 | 26,563 | 18,595 |
| Oaxaca en 2017 | 13,213 (49.7 %) | 13,213 (71.1 %) |
| Septiembre de 2017 | 5,845 | 3,479 |

El total nacional se reduce en 7,968 eventos al exigir hechos. Oaxaca mantiene el mismo conteo y aumenta su proporción porque cambia el denominador. En septiembre quedan fuera 2,366 eventos. El tablero agrupa por la entidad de la dimensión de zonas, mientras el catálogo utiliza el nombre del estado del sismo.

```sql
SELECT t.anio, t.mes, z.nom_ent, count(*) AS eventos
FROM dim_sismos s JOIN fact_impacto_sismos_imputed f USING (id_sismo)
JOIN dim_tiempo t USING (id_tiempo) JOIN dim_zonas z USING (id_zonas)
WHERE t.anio = 2017
GROUP BY GROUPING SETS ((t.anio), (t.anio,t.mes), (t.anio,z.nom_ent));
```
