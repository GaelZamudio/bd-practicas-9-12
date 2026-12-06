"""Referencias obtenidas de catálogos PostgreSQL y DDL versionado, sin credenciales."""
from ejecutar import connect,P,ROOT

def main():
    for base,name in [('huellared','huellared'),('sismos','almacen-asignado')]:
        with connect(base) as c:
            lines=[f'# Referencia del esquema — {name}', '\nGenerada desde el catálogo de PostgreSQL; no editar columnas a mano.', '\nGestor: '+c.execute('SELECT version()').fetchone()[0], '\nBase: '+c.info.dbname]
            tables=c.execute("SELECT table_name FROM information_schema.tables WHERE table_schema='public' AND table_type='BASE TABLE' ORDER BY 1").fetchall()
            for (table,) in tables:
                lines += ['\n## '+table,'\n| Columna | Tipo efectivo | NULL | Default |','|---|---|---|---|']
                cols=c.execute("SELECT a.attname, format_type(a.atttypid,a.atttypmod), NOT a.attnotnull, coalesce(pg_get_expr(d.adbin,d.adrelid),'') FROM pg_attribute a LEFT JOIN pg_attrdef d ON d.adrelid=a.attrelid AND d.adnum=a.attnum WHERE a.attrelid=%s::regclass AND a.attnum>0 AND NOT a.attisdropped ORDER BY a.attnum",('public.'+table,)).fetchall()
                lines += ['| '+' | '.join(str(v).replace('|','\\|') for v in row)+' |' for row in cols]
                constraints=c.execute('SELECT conname,pg_get_constraintdef(oid) FROM pg_constraint WHERE conrelid=%s::regclass ORDER BY conname',('public.'+table,)).fetchall()
                lines += ['\n```sql']+[f'-- {n}\n{d};' for n,d in constraints]+['```']
                idx=c.execute("SELECT indexdef FROM pg_indexes WHERE schemaname='public' AND tablename=%s ORDER BY indexname",(table,)).fetchall()
                lines+=['\n```sql']+[x[0]+';' for x in idx]+['```']
            if base=='huellared':
                lines += ['\n## Dominio, datos y permisos','23 tablas operativas de rescate, hogares, adopciones y salud. Datos sintéticos semilla 20261105. Los IDs se asignan al insertar; nombres y otros atributos pueden ser NULL. No inferir claves desde unas pocas filas. Las FK son compuestas en seguimiento y subtipos médicos.',
                'Tipos especiales: especie_t = perro/gato/otro; d_telefono = diez dígitos. Ver restricciones de dominio en base/huellared/migraciones/001-dominios.sql y reglas adicionales por migración.',
                '[Matriz heredada](permisos-heredados.md). Para relaciones y datos de muestra: [grupo](../../practica6-8/relax/grupo.txt). Base completa para 3.1; muestra temporal únicamente para equivalencia con RelaX.',
                'Reglas no impuestas todavía: compatibilidad exhaustiva de subtipos, mínimos del lado padre de relaciones y reglas cruzadas deben justificarse; no asumir que una FK las verifica.']
            else:
                lines += ['\n## Procedencia y comparación','Cuatro dimensiones y fact_impacto_sismos_imputed. Esta tabla de hechos no tiene PK/UNIQUE: evitar asumir ausencia de duplicados.',
                '[Referencias y consultas del tablero](../../base/sismos/referencias/consultas-origen.md). Fuente: https://github.com/GaelZamudio/Seismic-Data-Visualization-System, revisión heredada 8569667cf4f46fab640dba3f82a7b324ca7efaf7. Artículo citado por el proyecto: DOI 10.24275/AZC2026E1004. Conservar licencia MIT. Contrastar filtros, granularidad y faltantes; no inventar cifras del artículo.']
        (P/'referencias'/f'{name}.md').write_text('\n'.join(lines)+'\n',encoding='utf-8')
