# Database Practices 9–12 — HuellaRed

```sh
docker compose run --build --rm tareas desarrollo
```

This command rebuilds HuellaRed and the seismic warehouse, runs the queries and checks the implemented tests. The optional university database requires the official inputs for exercise 4.1. The strict `entrega` command also requires those inputs and its completed migration and test.

Only Docker Desktop with Linux containers and Compose is required. No host Python,
database installation, manual package installation or `.env` is needed. Demo credentials
have Compose defaults; optional overrides are in [.env.example](.env.example). Never use
these public credentials for a deployed application. Development explicitly lists missing
exercises rather than counting them as passed tests. See [CONTRIBUTING](CONTRIBUTING.md).

![Practice checks](https://github.com/GaelZamudio/bd-practicas-9-12/actions/workflows/practica9-12.yml/badge.svg)

## Projects and continuity

HuellaRed models rescues, temporary homes, adoption and medical care in 23 operational
tables. Its 7,205 baseline rows are synthetic (seed 20261105), not observed animal data.
The assigned seismic warehouse retains the five original tables, original data and MIT
license under `base/sismos`. The university dataset is an independent official input for
the derived-count experiment; it must not be substituted with invented data.

The history and normalized schemas are inherited from
[Practices 6–8](https://github.com/GaelZamudio/practica-6-7-8-normalizacion).
The original checkout and its one-command workflow are preserved. See
[retained/removed files](practica9-12/referencias/continuidad.md).

## Environment

PostgreSQL 17 runs in a separate Compose project, network and named volume. No old volumes
are reused. SQLite is the second engine, embedded in the Python task container. SQL output,
plans and CSV reports go to `salida/` (ignored by Git). Copy selected verified evidence into
`practica9-12/evidencias/<author>/` before committing it.

| Database | Purpose |
|---|---|
| huellared_p912 | Complete HuellaRed baseline and new migrations |
| sismos_p912 | Assigned warehouse |
| universidad_p912 | Unchanged official questionnaire data |
| universidad_pruebas_p912 | Isolated university trigger experiment |
| huellared_pruebas_p912 | Disposable copy for mutation tests |

pgAdmin: host `127.0.0.1`, port `5435` (configurable), database from the table above.
Logins: `huellared_admin` / `p912_admin_demo`, `huellared_consulta` / `p912_consulta_demo`,
`huellared_app` / `p912_app_demo`. Cluster administrator: `postgres` / `p912_postgres_demo`.
The last account is for reconstruction, never evidence of restricted-user privileges.

`docker compose down` stops this project without removing data. Rebuild scripts only
accept fixed practice database names and require a server-side project marker. Rebuild
commands replace practice data; save any experimental results first.

## Structure and responsibilities

| Path | Contents |
|---|---|
| base/ | Reusable schemas, roles, generators and official sources |
| practica6-8/ | Required normalization, RelaX and division references |
| practica9-12/ | Current reports, queries, migrations, tests and individual work |
| docker/ | Shared initialization and dedicated-cluster marker |
| .github/workflows/ | Pull-request development checks and strict final checks |

Gael: reconstruction, portability, performance, automation and integration.
Alejandro: relational calculus, 27 HuellaRed queries, seismic analytics.
José: views, transactions, triggers, procedures and permissions.
Each member also submits three original queries and a personal trigger explanation.

[Exercise index](practica9-12/README.md) · [Gael](practica9-12/instrucciones/gael.md) ·
[Alejandro](practica9-12/instrucciones/alejandro.md) · [José](practica9-12/instrucciones/jose.md)

## Validation and provenance

Measured runs and remaining external inputs are recorded in
[verification](practica9-12/verificacion.md). [Failed PR](https://github.com/GaelZamudio/bd-practicas-9-12/pull/1) · [Passing PR](https://github.com/GaelZamudio/bd-practicas-9-12/pull/2).

Generative AI tools assisted with infrastructure and documentation preparation.
