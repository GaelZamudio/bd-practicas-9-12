"""Entradas reproducibles de prácticas 9–12. No modifica bases ajenas al clúster marcado."""
import argparse, csv, hashlib, io, json, os, re, runpy, subprocess, sys
from contextlib import redirect_stdout
from pathlib import Path
from datetime import datetime, timezone
import psycopg
from psycopg import sql
import sqlparse

ROOT=Path(__file__).resolve().parents[2]
P=ROOT/'practica9-12'
OUT=ROOT/'salida'; OUT.mkdir(exist_ok=True)
sys.path[:0]=[str(ROOT/'docker'),str(P/'scripts')]
MANIFEST=json.loads((P/'manifest.json').read_text(encoding='utf-8'))
DBS={'huellared':'huellared_p912','sismos':'sismos_p912','universidad':'universidad_p912',
     'universidad_pruebas':'universidad_pruebas_p912','pruebas':'huellared_pruebas_p912'}
os.environ.setdefault('POSTGRES_DB',DBS['huellared'])
os.environ.setdefault('SISMOS_DB',DBS['sismos'])

def connect(base='huellared',rol='owner',autocommit=False):
    users={'owner':(os.environ.get('POSTGRES_USER','postgres'),'POSTGRES_PASSWORD'),
           'admin':('huellared_admin','HUELLARED_ADMIN_PASSWORD'),
           'app':('huellared_app','HUELLARED_APP_PASSWORD'),
           'consulta':('huellared_consulta','HUELLARED_CONSULTA_PASSWORD')}
    user,key=users[rol]
    return psycopg.connect(host=os.environ.get('PGHOST','postgres'),port=os.environ.get('POSTGRES_PORT','5432'),
        dbname=DBS.get(base,base),user=user,password=os.environ[key],autocommit=autocommit,connect_timeout=10)

def guard():
    if os.environ['POSTGRES_DB'] != DBS['huellared'] or os.environ['SISMOS_DB'] != DBS['sismos']:
        raise ValueError('Los nombres autorizados son huellared_p912 y sismos_p912')
    with connect('postgres') as c:
        if not c.execute("SELECT to_regclass('public.p912_cluster')").fetchone()[0]:
            raise ValueError('Servidor sin marca p912: se rechaza toda reconstrucción')
        if c.execute('SELECT identidad FROM public.p912_cluster').fetchall()!=[('bd-practicas-9-12',)]:
            raise ValueError('Identidad de clúster incorrecta')

def recreate(base,template=None):
    guard(); target=DBS[base]
    with connect('postgres',autocommit=True) as c:
        if template and c.execute('SELECT count(*) FROM pg_stat_activity WHERE datname=%s',(DBS[template],)).fetchone()[0]:
            raise ValueError('Para copiar '+DBS[template]+', cerrar sus sesiones de pgAdmin y esperar otros comandos activos; no se desconectan sesiones de la base fuente automáticamente')
        c.execute(sql.SQL('DROP DATABASE IF EXISTS {} WITH (FORCE)').format(sql.Identifier(target)))
        print('DROP DATABASE',target,flush=True)
        cmd=sql.SQL('CREATE DATABASE {}').format(sql.Identifier(target))
        if template: cmd+=sql.SQL(' TEMPLATE {}').format(sql.Identifier(DBS[template]))
        c.execute(cmd); print('CREATE DATABASE',target,flush=True)

def read(path): return (ROOT/path).read_text(encoding='utf-8-sig')
def statements(text):
    return [x.strip() for x in sqlparse.split(sqlparse.format(text,strip_comments=True)) if x.strip().strip(';')]
def pending(path):
    p=ROOT/path
    return not p.exists() or 'TODO' in read(path) or not statements(read(path))
def tx_sql(text):
    # These inherited migrations explicitly wrap BEGIN/COMMIT; the caller owns this transaction.
    return re.sub(r'(?m)^\s*(BEGIN|COMMIT);\s*$','',text)

def migrate(base='huellared',strict=False):
    entries=[m for m in MANIFEST['migraciones'] if m['base']==base]
    with connect(base) as c:
        c.execute('CREATE SCHEMA IF NOT EXISTS practica_control')
        c.execute('CREATE TABLE IF NOT EXISTS practica_control.migraciones(path text PRIMARY KEY, sha256 text NOT NULL)')
        for m in entries:
            path=m['path']
            if pending(path):
                if strict: raise ValueError('Migración sin implementar: '+path)
                print('PENDIENTE:',path); continue
            content=read(path); digest=hashlib.sha256(content.replace('\r\n','\n').encode()).hexdigest()
            old=c.execute('SELECT sha256 FROM practica_control.migraciones WHERE path=%s',(path,)).fetchone()
            if old:
                if old[0]!=digest: raise ValueError('Migración aplicada modificada: '+path+'; reconstruir durante desarrollo o crear otra migración')
                continue
            for st in statements(content):
                if st.split()[0].upper() in ('BEGIN','COMMIT','ROLLBACK'): raise ValueError('Migración nueva sin control transaccional manual: '+path)
                c.execute(st)
            c.execute('INSERT INTO practica_control.migraciones VALUES (%s,%s)',(path,digest)); print('Aplicada:',path)

def counts(base):
    with connect(base) as c:
        tables=c.execute("SELECT schemaname,tablename FROM pg_tables WHERE schemaname IN ('public','normalizacion') ORDER BY 1,2").fetchall()
        result={s+'.'+t:c.execute(sql.SQL('SELECT count(*) FROM {}.{}').format(sql.Identifier(s),sql.Identifier(t))).fetchone()[0] for s,t in tables}
    for name,n in result.items(): print(f'{name:45} {n:8} filas')
    (OUT/(base+'-conteos.json')).write_text(json.dumps(result,indent=2),encoding='utf-8')
    return result

def rebuild(base='huellared',strict=False):
    if base=='huellared':
        recreate(base)
        from inicializar import preparar
        preparar()
        subprocess.run([sys.executable,str(ROOT/'base/huellared/poblar/poblar.py'),'--regenerar'],check=True)
        with connect() as c:
            c.add_notice_handler(lambda n:print(n.message_primary))
            for file in sorted((ROOT/'practica6-8/migraciones').glob('*.sql')): c.execute(tx_sql(file.read_text(encoding='utf-8-sig')))
        migrate(strict=strict)
    elif base=='sismos':
        recreate(base)
        from cargar_sismos import main
        main()
    elif base=='universidad':
        for f in ['esquema.sql','datos.sql']:
            if not (ROOT/'base/universidad'/f).exists(): raise ValueError('Falta recurso oficial: base/universidad/'+f)
        recreate(base)
        with connect(base) as c:
            for f in ['esquema.sql','datos.sql']: c.execute(tx_sql((ROOT/'base/universidad'/f).read_text(encoding='utf-8-sig')))
        recreate('universidad_pruebas','universidad'); migrate('universidad_pruebas',strict)
    else: raise ValueError('Base no reconstruible por esta orden')
    return counts(base)

def smoke():
    with connect() as c:
        n=c.execute("SELECT count(*) FROM pg_tables WHERE schemaname='public'").fetchone()[0]
        if n<23: raise AssertionError('Faltan tablas operativas')
        if c.execute('SELECT count(*) FROM animal').fetchone()[0]!=480: raise AssertionError('Carga base no corresponde a la semilla')
        for table in ['perro','gato','otro']:
            if c.execute(f'SELECT count(*) FROM {table} s LEFT JOIN animal a USING(id_animal) WHERE a.id_animal IS NULL').fetchone()[0]: raise AssertionError('Subtipo huérfano')
        rows=c.execute(read('practica6-8/consultas/huellared/13-division.sql')).fetchall()
        expected=c.execute("SELECT id_hogar FROM hogar_especie WHERE especie IN (SELECT especie FROM animal) GROUP BY id_hogar HAVING count(DISTINCT especie)=(SELECT count(DISTINCT especie) FROM animal)").fetchall()
        if not rows or set(rows)!=set(expected): raise AssertionError('División no coincide con comprobación por conteo')
    print('PRUEBA BASE: 480 animales; división coincide con comprobación independiente;',len(rows),'hogares')

def report(path,query,cols,rows,num=1):
    dest=OUT/'consultas'; dest.mkdir(exist_ok=True)
    name=path.replace('/','__').removesuffix('.sql')+f'-{num}'
    with (dest/(name+'.csv')).open('w',encoding='utf-8',newline='') as f:
        w=csv.writer(f); w.writerow(cols); w.writerows([['NULL' if x is None else str(x) for x in row] for row in rows])
    def cell(x): return ('NULL' if x is None else str(x)).replace('|','\\|').replace('\n',' ')
    questions=re.findall(r'(?m)^-- Pregunta[^:\n]*:[ \t]*(.+)$',read(path))
    question=questions[num-1] if len(questions)>=num else path
    lines=[f'# {path} / {num}',question,'```sql',query,'```',f'Filas: {len(rows)}','| '+' | '.join(cols)+' |','| '+' | '.join(['---']*len(cols))+' |']
    lines += ['| '+' | '.join(map(cell,row))+' |' for row in rows]
    (dest/(name+'.md')).write_text('\n\n'.join(lines[:6])+'\n'+'\n'.join(lines[6:])+'\n',encoding='utf-8')
    print(question or path)
    print(' | '.join(cols))
    for row in rows: print(' | '.join(map(cell,row)))
    print('Filas:',len(rows))

def query(entry,sample=False):
    path=entry['path']
    if pending(path): raise ValueError('Consulta sin implementar: '+path)
    with connect(entry['base'],'owner') as c:
        if sample:
            c.execute(read('practica6-8/relax/muestra.sql')); c.commit()
        c.execute('SET TRANSACTION READ ONLY')
        for i,st in enumerate(statements(read(path)),1):
            cur=c.execute(st)
            if cur.description is None: raise ValueError('Se esperaba una consulta con resultado: '+path)
            report(path,st,[x.name for x in cur.description],cur.fetchall(),i)

def queries(group=None,strict=False,category=None):
    done=missing=0
    categories={'proyeccion':range(1,3),'condiciones':range(3,6),'agregados':range(6,8),
                'agrupacion':range(8,11),'reuniones':range(11,15),'conjuntos':range(15,17),
                'where':range(17,20),'from':range(20,22),'correlacionadas':range(22,25),'analiticas':range(25,28)}
    if category and category not in categories: raise ValueError('Categorías: '+', '.join(categories))
    if group and group not in {e['grupo'] for e in MANIFEST['consultas']}: raise ValueError('Grupo desconocido: '+group)
    for e in MANIFEST['consultas']:
        if group and e['grupo']!=group: continue
        if category and (e['grupo']!='3.1' or e['numero'] not in categories[category]): continue
        if pending(e['path']):
            missing+=1
            if strict: raise ValueError('Falta '+e['path'])
            print('PENDIENTE:',e['path']); continue
        query(e); done+=1
    print(f'Consultas: {done} archivos ejecutados; {missing} pendientes')

def tests(strict=False,only=None):
    selected=[e for e in MANIFEST['pruebas'] if only is None or e['path']==only]
    if not selected: raise ValueError('Prueba no registrada en manifest.json')
    done=0
    for e in selected:
        path=e['path']
        if pending(path):
            if strict: raise ValueError('Prueba sin implementar: '+path)
            print('PENDIENTE:',path); continue
        content=read(path)
        if 'RAISE EXCEPTION' not in sqlparse.format(content,strip_comments=True).upper():
            raise ValueError('La prueba necesita aserciones RAISE EXCEPTION: '+path)
        target='pruebas' if e['base']=='huellared' else 'universidad_pruebas'
        recreate(target,'huellared' if target=='pruebas' else 'universidad')
        if target=='universidad_pruebas': migrate(target,strict)
        with connect(target,e['rol']) as c:
            c.add_notice_handler(lambda n:print(n.message_primary))
            print('Prueba:',path,'identidad:',c.execute('SELECT current_user,session_user').fetchone())
            for st in statements(content):
                if st.split()[0].upper() in ('BEGIN','COMMIT','ROLLBACK'): raise ValueError('La transacción la controla el ejecutor: '+path)
                cur=c.execute(st)
                if cur.description:
                    print([x.name for x in cur.description]); print(cur.fetchall())
            c.rollback()
        done+=1; print('PRUEBA APROBADA:',path)
    print('Pruebas implementadas ejecutadas:',done)

def strict_check():
    missing=[]
    for k in ['consultas','migraciones','pruebas']:
        missing += [e['path'] for e in MANIFEST[k] if pending(e['path'])]
    for d in MANIFEST['documentos']:
        if not (P/d).exists() or 'TODO' in (P/d).read_text(encoding='utf-8'): missing.append(str(P/d))
    for path in sorted((P/'calculo').glob('*.sql')):
        if pending(str(path.relative_to(ROOT))): missing.append(str(path))
    for file in ['esquema.sql','datos.sql','cuestionario-5.1.md','experimento-d.md']:
        if not (ROOT/'base/universidad'/file).exists(): missing.append('base/universidad/'+file)
    for e in MANIFEST['consultas']:
        if e['grupo']=='3.2' and not pending(e['path']) and len(statements(read(e['path'])))!=10: missing.append(e['path']+': deben ser 10 consultas')
    for i in range(1,6):
        if not list((P/'evidencias/alejandro').glob(f'1.1-consulta-{i:02}.*')): missing.append(f'Captura RelaX 1.1-consulta-{i:02}')
    for name in ['5-ci-fallo','5-ci-exito']:
        if not list((P/'evidencias/gael').glob(name+'.*')): missing.append('Evidencia '+name)
    if missing: raise ValueError('ENTREGA INCOMPLETA:\n'+'\n'.join(missing))
    duplicates(fail=True)

def duplicates(fail=False):
    seen={}; dup=[]
    for e in MANIFEST['consultas']:
        if pending(e['path']): continue
        for st in statements(read(e['path'])):
            key=re.sub(r'\s+',' ',st).strip().lower()
            if key in seen: dup.append((seen[key],e['path']))
            seen[key]=e['path']
    print('Duplicados textuales:',dup,'; revisar además equivalencia de preguntas y alias')
    if dup and fail: raise ValueError('Consultas repetidas')

def assemble():
    for ext in ['sql','md']:
        header='-- Generado desde cuestionario/; editar los originales.\n' if ext=='sql' else '# Cuestionario 21–40\n\nGenerado desde las dos contribuciones.\n'
        (P/f'cuestionario-21-40.{ext}').write_text(header+'\n'.join((P/f'cuestionario/{x}.{ext}').read_text(encoding='utf-8') for x in ['21-30','31-40']),encoding='utf-8')
    doc=(P/'consultas.md').read_text(encoding='utf-8')
    for e in MANIFEST['consultas']:
        if e['grupo']!='3.1' or pending(e['path']): continue
        f=OUT/'consultas'/(e['path'].replace('/','__').removesuffix('.sql')+'-1.md')
        if f.exists():
            report_text=f.read_text(encoding='utf-8')
            # A changed query must be executed again before importing its report.
            if statements(read(e['path']))[0] not in report_text: raise ValueError('Reporte desactualizado: '+e['path'])
            n=e['numero']; pattern=rf'(<!-- resultado:{n:02}:inicio -->).*?(<!-- resultado:{n:02}:fin -->)'
            doc=re.sub(pattern,lambda m:m[1]+'\n'+report_text+'\n'+m[2],doc,flags=re.S)
    (P/'consultas.md').write_text(doc,encoding='utf-8')
    print('Documentos ensamblados sin inventar resultados')

def main():
    a=argparse.ArgumentParser(); a.add_argument('comando',choices=['desarrollo','entrega','reconstruir','consultas','consulta','pruebas','migrar','portabilidad','rendimiento','validar','documentar','duplicados','relax','referencias'])
    a.add_argument('--base',default='huellared',choices=['huellared','sismos','universidad']); a.add_argument('--archivo'); a.add_argument('--grupo'); a.add_argument('--categoria'); a.add_argument('--muestra',action='store_true'); a.add_argument('--veces',type=int,default=1); args=a.parse_args()
    cmd=args.comando
    if args.veces < 1: raise ValueError('--veces debe ser positivo')
    if cmd=='validar': strict_check(); return
    if cmd=='documentar': assemble(); return
    if cmd=='duplicados': duplicates(); return
    guard()
    if cmd=='reconstruir':
        for i in range(args.veces):
            # Capture the whole rebuild, including subprocess output, in the invoking terminal.
            print('RECONSTRUCCIÓN',i+1,datetime.now(timezone.utc).isoformat()); rebuild(args.base)
    elif cmd in ('desarrollo','entrega'):
        strict=cmd=='entrega'
        if strict: strict_check()
        rebuild(strict=strict); rebuild('sismos',strict)
        if (ROOT/'base/universidad/esquema.sql').exists(): rebuild('universidad',strict)
        else: print('PENDIENTE: recursos oficiales de universidad_avanzada')
        smoke()
        import portar, medir
        portar.main(); medir.main()
        queries(strict=strict); tests(strict=strict)
        import probar_infraestructura
        probar_infraestructura.main()
        print('FIN:',cmd,'(plantillas pendientes no cuentan como pruebas aprobadas)')
    elif cmd=='consultas': queries(args.grupo,category=args.categoria)
    elif cmd=='consulta':
        if not args.archivo: raise ValueError('Indicar --archivo ruta.sql')
        query({'path':args.archivo,'base':args.base},args.muestra)
    elif cmd=='pruebas': tests(only=args.archivo)
    elif cmd=='migrar': migrate()
    elif cmd=='portabilidad':
        import portar; portar.main()
    elif cmd=='rendimiento':
        import medir; medir.main()
    elif cmd=='referencias':
        import referencias; referencias.main()
    elif cmd=='relax':
        subprocess.run([sys.executable,str(ROOT/'practica6-8/relax/exportar-grupo.py'),'--destino',str(OUT/'relax')],check=True)

if __name__=='__main__':
    # Imported helpers share this module rather than constructing a second global configuration.
    sys.modules['ejecutar']=sys.modules[__name__]
    try: main()
    except (ValueError,AssertionError,psycopg.Error,subprocess.CalledProcessError) as exc:
        print('ERROR:',exc,file=sys.stderr); raise SystemExit(1)
