# Colaboración — Prácticas 9, 10, 11 y 12

## Empezar desde cero

Requisitos: Git y Docker Desktop con contenedores Linux; pgAdmin es opcional.
Todos los comandos se ejecutan desde la raíz y funcionan en PowerShell, Linux y macOS.

```sh
git clone https://github.com/GaelZamudio/bd-practicas-9-12.git
cd bd-practicas-9-12
git fetch origin
git switch feat/practica9-12-alejandro
git pull --ff-only origin feat/practica9-12-alejandro
docker compose run --build --rm tareas desarrollo
```

El ejemplo corresponde a Alejandro. José sustituye `feat/practica9-12-alejandro` por
`feat/practica9-12-jose` en los comandos `git switch` y `git pull`.
La rama de Gael es `feat/practica9-12-gael`.
Docker instala automáticamente requirements.txt. No instalar paquetes en el equipo para trabajar.
`.env.example` contiene valores públicos de demostración; no es obligatorio copiarlo. Para cambiar
puerto/contraseñas, copiarlo a `.env` y editarlo antes del primer arranque. El puerto externo es
5435; dentro de Docker siempre se utiliza postgres:5432. Una contraseña nueva no cambia
automáticamente la contraseña del superusuario de un volumen ya inicializado.

El modo desarrollo **reconstruye los datos**. No usarlo para continuar una sesión con cambios
manuales que se quieran conservar. Las consultas y pruebas puntuales no reconstruyen la base operativa.
Cada plantilla pendiente se anuncia expresamente. El modo entrega exige todas las implementaciones.

```sh
docker compose up -d postgres
docker compose down
docker compose logs postgres
```

## Reparto y archivos

| Persona | Ejercicios | Editar |
|---|---|---|
| Gael | 2.1, 2.3, 3.3, Parte 5, integración | scripts/, portabilidad/, rendimiento/, documentación correspondiente, Compose, Dockerfile y workflow |
| Alejandro | 1.1–1.3, 3.1, 3.2 (21–30), 3.4 | calculo.md y calculo/, consultas.md y consultas/01–27, cuestionario/21-30.*, almacen.md y almacen/ |
| José | 2.2, 2.4, 3.2 (31–40), 4.1–4.4 | vistas.md, transacciones.md, cuestionario/31-40.*, disparadores.md, procedimientos.md, permisos.md, migraciones/ y pruebas/ asignadas |
| Cada integrante | Individual | integrantes/<nombre>.md, integrantes/<nombre>/01–03 y evidencias/<nombre>/ |

Todo está dentro de practica9-12 salvo infraestructura. Leer la guía personal:
[Gael](practica9-12/instrucciones/gael.md), [Alejandro](practica9-12/instrucciones/alejandro.md),
[José](practica9-12/instrucciones/jose.md).

No modificar base/, el grupo RelaX, scripts compartidos, manifest.json, README o CONTRIBUTING
sin coordinación. No editar los documentos finales cuestionario-21-40.*: son generados.
Las referencias del esquema contienen tipos, PK, FK, restricciones y procedencia:
[HuellaRed](practica9-12/referencias/huellared.md), [sismos](practica9-12/referencias/almacen-asignado.md),
[universidad](practica9-12/referencias/universidad_avanzada.md). Deben acompañar cualquier revisión técnica.

## Conexiones y datos

pgAdmin: 127.0.0.1:5435. Bases huellared_p912, sismos_p912 y universidad_p912.
Usuarios/contraseñas de demostración en README y .env.example. Usar huellared_admin para DDL
(SET ROLE hr_admin cuando se requiera propiedad compartida), huellared_consulta para demostrar
lectura y huellared_app para probar procedimientos restringidos. No demostrar permisos con postgres.
La matriz heredada concede SELECT sobre todas las tablas a hr_consulta: la vista de seguridad
exige retirar primero ese permiso sobre la tabla original y comprobar que no subsista otra concesión.

HuellaRed usa los 7,205 registros sintéticos de la semilla 20261105. Parte 3 usa la base completa.
Para comparaciones con RelaX usar siempre grupo.txt y muestra.sql de la misma versión.
Universidad espera esquema.sql/datos.sql oficiales revisados 2027-1 en base/universidad/;
no ejecutar scripts con CREATE/DROP DATABASE, comandos de psql o cambios de servidor dentro
de esos archivos. Cuando lleguen, revisar dialecto y rutas antes de integrarlos.
La copia universidad_pruebas_p912 es para 4.1; grupos.inscritos de universidad_p912 se conserva
como cifra oficial para la pregunta 36. El experimento d requiere su enunciado original.

## Comandos disponibles

```sh
# Reconstruir HuellaRed dos veces y mostrar conteos
docker compose run --rm tareas reconstruir --veces 2
# Reconstruir otras bases dedicadas
docker compose run --rm tareas reconstruir --base sismos
docker compose run --rm tareas reconstruir --base universidad
# Aplicar migraciones nuevas implementadas
docker compose run --rm tareas migrar
# Una consulta, todas las de 3.1 o todo lo implementado
docker compose run --rm tareas consulta --archivo practica9-12/consultas/01-proyeccion.sql
docker compose run --rm tareas consultas --grupo 3.1
docker compose run --rm tareas consultas --categoria reuniones
docker compose run --rm tareas consultas
# Almacén y cuestionario
docker compose run --rm tareas consultas --grupo 3.4
docker compose run --rm tareas consultas --grupo 3.2
# Cálculo, usando la muestra temporal idéntica a RelaX
docker compose run --rm tareas consulta --archivo practica9-12/calculo/01-tuplas.sql --muestra
# Prueba puntual y todas las implementadas
docker compose run --rm tareas pruebas --archivo practica9-12/pruebas/03-validacion.sql
docker compose run --rm tareas pruebas
# Experimentos y exportaciones
docker compose run --rm tareas portabilidad
docker compose run --rm tareas rendimiento
docker compose run --rm tareas relax
docker compose run --rm tareas referencias
docker compose run --rm tareas documentar
docker compose run --rm tareas duplicados
# Comprobación previa sin reconstruir; fallará mientras haya entregables incompletos
docker compose run --rm tareas validar
# Ejecución estricta final
docker compose run --build --rm tareas entrega
```

Para guardar la consola en PowerShell: añadir `2>&1 | Tee-Object -FilePath salida/ejecucion.txt`
después de crear salida con `New-Item -ItemType Directory -Force salida`. Revisar también
`$LASTEXITCODE`: una tubería de texto no convierte un error en una prueba aprobada.
Los CSV y Markdown por consulta se generan en salida/consultas/. `documentar` incorpora los
reportes existentes en consultas.md y concatena el cuestionario; no inventa resultados ni
sustituye la explicación manual de por qué cada consulta es correcta.

Categorías de 3.1: proyeccion, condiciones, agregados, agrupacion, reuniones, conjuntos,
where, from, correlacionadas y analiticas. `--grupo` selecciona un ejercicio; `--categoria`
selecciona únicamente los archivos de esa categoría dentro de 3.1.

## SQL, migraciones y pruebas

Usar snake_case sin acentos en identificadores, PK/FK del esquema real y columnas explícitas.
Conservar `-- Pregunta:` en cada consulta. Un archivo por consulta, salvo las diez preguntas
numeradas de cada mitad del cuestionario. Borrar TODO solo después de implementar y comprobar.
Consultas en transacciones de solo lectura. No incluir órdenes de psql ni control transaccional
de nivel superior en nuevos SQL: Python controla la transacción.

| Rango | Responsable | Orden y dependencia |
|---|---|---|
| 001–003 heredadas | Conservadas | Esquema, 001, roles, carga, luego 002 y 003 |
| 010–012 HuellaRed | José | Tres vistas tras la carga |
| 020 HuellaRed | José | Objetos para el ejercicio de lote |
| 030–032 HuellaRed | José | Disparadores y tablas auxiliares |
| 040–041 HuellaRed | José | Procedimientos; depender de tablas/disparadores necesarios |
| 050 HuellaRed | José | Permisos después de los procedimientos |
| 060–061 rendimiento/ | Gael | Solo medir.py: tabla, medición sin índice, índice, ANALYZE y medición |
| 010 universidad/ | José | Solo en universidad_pruebas_p912 |

No editar migraciones heredadas. Una migración nueva aplicada tiene huella: si cambia durante
el desarrollo, reconstruir la base de prácticas; para cambios posteriores, crear otra numerada.
El ejecutor no registra plantillas como migraciones completadas. Todos los cambios nuevos al
modelo deben estar en archivos numerados, no solo hechos manualmente en pgAdmin.

Las pruebas de José corren en una copia recién creada de la base y terminan con rollback.
Antes de copiarlas, cerrar sesiones de pgAdmin sobre la base fuente y esperar que terminen
otros comandos de exportación/consulta. CREATE DATABASE TEMPLATE requiere que no tenga
sesiones activas; el ejecutor informa el conflicto sin desconectarlas automáticamente.
No usar COMMIT/ROLLBACK externo; sí bloques PL/pgSQL con EXCEPTION para errores esperados.
Una prueba debe verificar condiciones y usar RAISE EXCEPTION cuando no se cumplan; imprimir
un SELECT no es suficiente. Un error inesperado debe salir con código distinto de cero.
Para 4.4, el ejecutor conecta como huellared_app. Para 2.2, dentro de la prueba usar
SET LOCAL ROLE hr_consulta en el bloque de permisos, y restablecer el rol antes del siguiente caso.
No modificar roles globales en pruebas: sus cambios no quedan aislados por copiar una base.
SECURITY DEFINER: propietario con mínimos permisos, nombres de tabla calificados,
search_path fijo sin esquemas escribibles por la aplicación y revocar EXECUTE de PUBLIC.

## RelaX y evidencias

Abrir el calculador RelaX, cargar practica6-8/relax/grupo.txt y elegir TRC.
Todas las variables deben estar ligadas a relaciones. La versión del enunciado no acepta forall:
escribir universal mediante `not exists ... not exists`. Cálculo de dominios se entrega escrito.
Para SQL manual: abrir nueva sesión pgAdmin, ejecutar muestra.sql, luego las consultas en esa
misma sesión sin prefijo public. No comparar la muestra con la base completa.
Regenerar exporta a salida/relax, no reemplaza la muestra acordada: un cambio exige actualizar
grupo y muestra juntos y repetir comparaciones/capturas. Nuevas tablas auxiliares no pertenecen
al grupo operativo original.

Nombres de evidencia: evidencias/alejandro/1.1-consulta-01.png … 05.png;
evidencias/jose/4.2-auditoria.txt; evidencias/gael/3.3-antes-1.json.
Enlazar con rutas relativas desde el documento. No crear imágenes vacías ni inventar cifras.
Si una captura ocupa parte-1/parte-2, incluir ambas juntas. Resultados de queries en CSV/Markdown;
capturas reales obligatorias de RelaX y CI.

## Git y entrega

Cada integrante debe hacer **commits propios en días distintos**. No modificar autoría ni fechas.
Fecha interna: miércoles 9 de diciembre de 2026 por la noche. Entrega oficial: jueves 10;
se considera la última confirmación de la rama principal.

```sh
git fetch origin
git merge origin/practica9-12
git status
git add practica9-12/consultas practica9-12/consultas.md
git commit -m "feat(3.1): implement domain queries"
git push -u origin feat/practica9-12-alejandro
```

Guardar/confirmar cambios antes de actualizar; añadir solo archivos propios. Los paths anteriores
son ejemplo de Alejandro; José añade únicamente sus migraciones, pruebas y documentos.
Formato: `tipo(alcance): descripción en inglés`, con feat, fix, docs, chore o test.
Ejemplos: `feat(4.2): enforce rescue business rules`, `docs(1.1): add verified calculus results`.
No usar push forzado ni publicar .env, volúmenes, entornos virtuales o resultados no revisados.

PR personal: **base practica9-12**, compare feat/practica9-12-<nombre>.
Incluir ejercicios, comandos ejecutados, evidencia y limitaciones. Revisar diff, resultados,
pruebas y permisos, no solo la marca verde. El PR final es practica9-12 → master y requiere
revisión de otro integrante. No fusionar trabajo incompleto como entrega final.

## GitHub Actions

El flujo usa PostgreSQL 17 y los mismos scripts. PR a practica9-12: modo desarrollo, pruebas
implementadas y estado explícito de pendientes. PR a master: validación estricta y ejecución completa.
Si falla, abrir Actions, identificar el primer error, reproducirlo con el comando local y corregirlo.
Los reportes quedan como artifacts incluso si hay fallo. No desactivar aserciones para obtener verde.
Para evidencia del profesor guardar una captura de un PR que realmente haya fallado y otra del
PR corregido o de otro PR que pase, junto con sus URLs. No fabricar ejecuciones ni historial.
Nombres: evidencias/gael/5-ci-fallo.png y 5-ci-exito.png. La captura verde de desarrollo no
equivale a una entrega completa; el PR final tiene que superar el modo estricto.

## Checklists

- Alejandro: cinco TRC seguras, un cálculo de dominios, división en tres lenguajes; 27 consultas
  con todos los requisitos; preguntas 21–30; tres analíticas de sismos con comparación externa;
  tres individuales, capturas y resultados comprobados.
- José: tres vistas y permisos efectivos; lote conservando datos; preguntas 31–40; trigger
  universitario con experimento d; tres triggers de HuellaRed y casos positivos/negativos;
  dos procedimientos con atomicidad; matriz de permisos y conexión real de app; individual.
- Gael: dos reconstrucciones, cinco comparaciones portables, índice y costo medidos,
  ejecutor, CI, referencias, integración y tres consultas individuales.
- Integración: ningún TODO entregable, recursos oficiales, preguntas/resultados en orden,
  pruebas no vacías, comparación de consultas individuales, enlaces válidos, README en inglés,
  declaración de IA, capturas CI, revisión ajena y commits propios en días distintos.

## Problemas comunes

- Puerto ocupado: cambiar POSTGRES_PORT en .env antes de levantar el proyecto.
- Docker no responde: abrir Docker Desktop y comprobar contenedores Linux.
- Error de transacción abortada en pgAdmin: ROLLBACK y corregir el primer error.
- Tabla no existe: revisar base, reconstrucción y si se está usando una sesión temporal de RelaX.
- Marca p912 ausente: no ejecutar el borrado contra ese servidor. Usar el servicio propio de este
  Compose con volumen nuevo; no insertar la marca en un servidor ajeno para saltarse la protección.
- Falta universidad: continuar ejercicios HuellaRed/sismos; incorporar únicamente archivos oficiales.
- No hay resultados/pruebas ejecutadas: una plantilla no equivale a éxito. Completarla y volver a ejecutar.
