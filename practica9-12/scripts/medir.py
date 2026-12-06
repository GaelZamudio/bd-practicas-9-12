"""Mediciones reales; no cambia opciones del optimizador ni tablas operativas."""
import json, statistics
from ejecutar import connect, P, OUT

def main():
    dest=OUT/'rendimiento'; dest.mkdir(exist_ok=True)
    (dest/'resultado.json').unlink(missing_ok=True)
    def script(name): return (P/'rendimiento'/name).read_text(encoding='utf-8')
    with connect() as c:
        c.execute('DROP SCHEMA IF EXISTS rendimiento CASCADE')
        c.execute(script('060-tabla-experimental.sql')); c.commit()
        c.execute('ANALYZE rendimiento.rescate'); c.commit()
        def explain(label,query):
            result=c.execute('EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON) '+query).fetchone()[0][0]
            (dest/(label+'.json')).write_text(json.dumps(result,indent=2),encoding='utf-8')
            return result
        q=script('01-filtro.sql')
        before=[explain(f'antes-{i}',q) for i in range(1,6)]
        c.execute(script('061-indice-zona.sql')); c.execute('ANALYZE rendimiento.rescate'); c.commit()
        after=[explain(f'despues-{i}',q) for i in range(1,6)]
        noindex=explain('sin-aprovechar',script('02-sin-indice.sql'))
        size=c.execute("SELECT pg_relation_size('rendimiento.ix_rendimiento_rescate_zona')").fetchone()[0]
        # Same 100000 input rows, same PK, empty targets. Only the zone index differs.
        c.execute('CREATE TABLE rendimiento.insercion_sin (LIKE rendimiento.rescate INCLUDING ALL)')
        # INCLUDING ALL copies both indexes. Drop the copied secondary index only.
        idx=c.execute("SELECT indexname FROM pg_indexes WHERE schemaname='rendimiento' AND tablename='insercion_sin' AND indexdef LIKE '%(id_zona)%'").fetchone()[0]
        from psycopg import sql
        c.execute(sql.SQL('DROP INDEX rendimiento.{}').format(sql.Identifier(idx)))
        c.execute('CREATE TABLE rendimiento.insercion_con (LIKE rendimiento.rescate INCLUDING ALL)'); c.commit()
        timings={'sin':[],'con':[]}
        for n in range(3):
            for tag in (['sin','con'] if n%2==0 else ['con','sin']):
                c.execute('TRUNCATE rendimiento.insercion_'+tag)
                plan=explain(f'insert-{tag}-{n+1}','INSERT INTO rendimiento.insercion_'+tag+' SELECT * FROM rendimiento.rescate ORDER BY id_rescate')
                timings[tag].append(plan['Execution Time']); c.commit()
        a=statistics.median(x['Execution Time'] for x in before); b=statistics.median(x['Execution Time'] for x in after)
        def nodes(p): return [p['Node Type']]+[n for child in p.get('Plans',[]) for n in nodes(child)]
        result={'version':c.execute('SELECT version()').fetchone()[0], 'filas':c.execute('SELECT count(*) FROM rendimiento.rescate').fetchone()[0],
                'antes_ms':a,'despues_ms':b,'factor_antes_sobre_despues':a/b,'operadores_antes':nodes(before[2]['Plan']),
                'operadores_despues':nodes(after[2]['Plan']),'operadores_sin_aprovechar':nodes(noindex['Plan']),
                'indice_bytes':size,'insercion_ms':timings,'insercion_mediana_ms':{k:statistics.median(v) for k,v in timings.items()}}
        (dest/'resultado.json').write_text(json.dumps(result,indent=2),encoding='utf-8')
        print('RENDIMIENTO:',json.dumps(result,ensure_ascii=False))
        c.execute('DROP TABLE rendimiento.insercion_sin, rendimiento.insercion_con')
