"""Adapta el esquema operativo heredado a SQLite STRICT, carga y compara ambos gestores."""
import csv, json, re, sqlite3
from collections import Counter
from psycopg import sql
from datetime import date, datetime
from decimal import Decimal
from ejecutar import ROOT,P,OUT,connect,read,statements

def regexp(pattern,value):
    if value is None: return None
    return int(re.search(pattern,value) is not None)

def rewrite(s):
    s=s.replace('[[:space:]]',r'\s').replace('[:space:]',r'\s')
    s=re.sub(r"(\w+)\s+~\*\s+'([^']*)'",lambda m:f"regexp('(?i){m[2]}', {m[1]})",s)
    s=re.sub(r"(\w+)\s+~\s+'([^']*)'",lambda m:f"regexp('{m[2]}', {m[1]})",s)
    return re.sub(r'\bLOCALTIMESTAMP\b','CURRENT_TIMESTAMP',s).replace('btrim(', 'trim(')

def schema():
    original=re.sub(r'--[^\n]*','',read('base/huellared/esquema.sql'))
    mig=re.sub(r'--[^\n]*','',read('base/huellared/migraciones/001-dominios.sql'))
    additions={}
    for table,body in re.findall(r'ALTER TABLE\s+(\w+)\s+ADD CONSTRAINT\s+(.*?);',mig,re.S): additions.setdefault(table,[]).append('CONSTRAINT '+rewrite(body.strip()))
    defaults={(t,c):v.strip() for t,c,v in re.findall(r'ALTER TABLE\s+(\w+)\s+ALTER COLUMN\s+(\w+)\s+SET DEFAULT\s+([^;]+);',mig)}
    enums={('animal','especie'),('hogar_especie','especie'),('vacuna','especie_destino')}
    chunks=['-- Generated adaptation: PostgreSQL schema + 001. Use portar.py (registers regexp).','PRAGMA foreign_keys=ON;']
    tables=[]
    for table,body in re.findall(r'CREATE TABLE\s+(\w+)\s*\((.*?)\);',original,re.S):
        extra=additions.get(table,[])[:]
        def column(m):
            col,typ,tail=m[1],m[2],m[3]; upper=typ.upper()
            if upper.startswith(('VARCHAR','CHAR')):
                n=int(re.search(r'\d+',typ)[0]); extra.append(f'CHECK ({col} IS NULL OR length({col}) <= {n})'); new='TEXT'
            elif upper in ('DATE','TIMESTAMP'):
                new='TEXT'
                fmt='%Y-%m-%d' if upper=='DATE' else '%Y-%m-%d %H:%M:%S'
                extra.append(f"CHECK ({col} IS NULL OR (strftime('{fmt}', {col}) IS NOT NULL AND strftime('{fmt}', {col}) = {col}))")
            elif upper=='BOOLEAN': new='INT'; extra.append(f'CHECK ({col} IN (0,1))')
            else: new='INT'
            if (table,col) in enums: extra.append(f"CHECK ({col} IN ('perro','gato','otro'))")
            if col=='telefono' and table in ('persona','clinica'): extra.append(f"CHECK (regexp('^[0-9]{{10}}$', {col}))")
            default=defaults.get((table,col))
            return '\n    '+col+' '+new+tail+((' DEFAULT '+default) if default else '')+','
        body=re.sub(r'\n\s*(\w+)\s+(VARCHAR\(\d+\)|CHAR\(\d+\)|INT|BOOLEAN|DATE|TIMESTAMP)([^,\n]*),',column,body,flags=re.I)
        body=rewrite(body).strip()
        if extra: body+=',\n    '+',\n    '.join(extra)
        chunks.append(f'CREATE TABLE {table} (\n{body}\n) STRICT;'); tables.append(table)
    for idx in re.findall(r'CREATE UNIQUE INDEX\s+.*?;',mig,re.S): chunks.append(idx)
    # Preserve the inherited normalized teaching snapshot under flat SQLite names.
    chunks += ['CREATE TABLE normalizacion_zona (id_zona INT NOT NULL PRIMARY KEY, colonia TEXT NOT NULL, municipio TEXT NOT NULL, entidad TEXT NOT NULL, UNIQUE(colonia,municipio,entidad)) STRICT;',
    'CREATE TABLE normalizacion_rescate (id_rescate INT NOT NULL PRIMARY KEY, descripcion_lugar TEXT NOT NULL, fecha_hora TEXT NOT NULL, condicion_inicial TEXT NOT NULL, tipo_ingreso TEXT NOT NULL, id_zona INT NOT NULL REFERENCES normalizacion_zona(id_zona) ON DELETE RESTRICT ON UPDATE CASCADE) STRICT;',
    'CREATE VIEW normalizacion_rescate_zona AS SELECT r.*,z.colonia,z.municipio,z.entidad FROM normalizacion_rescate r JOIN normalizacion_zona z USING(id_zona);']
    return '\n\n'.join(chunks)+'\n',tables

def normalized(v):
    if isinstance(v,(date,datetime)): return v.isoformat(sep=' ') if isinstance(v,datetime) else v.isoformat()
    if isinstance(v,Decimal): return float(v)
    if isinstance(v,bool): return int(v)
    return v

def main():
    target=OUT/'portabilidad'; target.mkdir(exist_ok=True)
    report=target/'resultado.json'; report.unlink(missing_ok=True)
    ddl,tables=schema(); (P/'portabilidad/esquema-sqlite.sql').write_text(ddl,encoding='utf-8')
    db=target/'huellared.sqlite'; db.unlink(missing_ok=True)
    s=sqlite3.connect(db); s.create_function('regexp',2,regexp,deterministic=True)
    s.executescript(ddl)
    with connect() as pg:
        pg.execute('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ READ ONLY')
        # Keep FK checks active; defer until all cyclic/self references have been loaded.
        s.execute('BEGIN'); s.execute('PRAGMA defer_foreign_keys=ON')
        sources=[(table,'public',table) for table in tables]
        sources += [('normalizacion_'+table,'normalizacion',table) for table in ['zona','rescate']]
        for target_table,source_schema,source_table in sources:
            # The target defines the inherited scope, independent of later additive migrations.
            cols=[row[1] for row in s.execute(f'PRAGMA table_info("{target_table}")')]
            cur=pg.execute(sql.SQL('SELECT {} FROM {}.{}').format(
                sql.SQL(', ').join(map(sql.Identifier,cols)),
                sql.Identifier(source_schema),sql.Identifier(source_table)))
            rows=[[normalized(v) for v in row] for row in cur.fetchall()]
            quoted=', '.join('"'+col+'"' for col in cols)
            s.executemany(f'INSERT INTO "{target_table}" ({quoted}) VALUES ({",".join("?" for _ in cols)})',rows)
            if s.execute(f'SELECT count(*) FROM "{target_table}"').fetchone()[0]!=len(rows):
                raise AssertionError(target_table)
        s.commit()
        if s.execute('PRAGMA foreign_key_check').fetchall(): raise AssertionError('FK inválidas en SQLite')
        if s.execute('PRAGMA integrity_check').fetchone()!=('ok',): raise AssertionError('Integridad SQLite')
        results=[]
        for path in sorted((P/'portabilidad').glob('[0-9][0-9]-*.sql')):
            st=statements(path.read_text(encoding='utf-8'))
            if len(st)!=1: raise ValueError('Una consulta por archivo: '+str(path))
            cur=pg.execute(st[0]); cols=[x.name for x in cur.description]
            a=[tuple(normalized(v) for v in row) for row in cur.fetchall()]; b=s.execute(st[0]).fetchall()
            if Counter(a)!=Counter(b): raise AssertionError('Resultados diferentes: '+path.name)
            results.append({'archivo':path.name,'filas':len(a),'coinciden':True})
            for label,rows in [('postgres',a),('sqlite',b)]:
                with (target/(path.stem+'-'+label+'.csv')).open('w',encoding='utf-8',newline='') as f:
                    w=csv.writer(f); w.writerow(cols); w.writerows(rows)
            print('PORTABILIDAD:',path.name,len(a),'filas; coinciden')
        version=pg.execute('SELECT version()').fetchone()[0]
    # Real rejection tests verify translated CHECK/UNIQUE/FK rules, not just successful loading.
    rejected=[]
    for name,q in [('telefono',"UPDATE persona SET telefono='abc' WHERE id_persona=(SELECT min(id_persona) FROM persona)"),('enum',"UPDATE animal SET especie='conejo' WHERE id_animal=(SELECT min(id_animal) FROM animal)"),('fk',"UPDATE animal SET id_rescate=-1 WHERE id_animal=(SELECT min(id_animal) FROM animal)"),('longitud',"UPDATE persona SET nombres='"+'x'*61+"' WHERE id_persona=(SELECT min(id_persona) FROM persona)")]:
        s.execute('SAVEPOINT prueba')
        try:
            s.execute(q)
        except sqlite3.IntegrityError: rejected.append(name)
        else: raise AssertionError('SQLite aceptó '+name)
        finally: s.execute('ROLLBACK TO prueba'); s.execute('RELEASE prueba')
    report.write_text(json.dumps({'postgres':version,'sqlite':sqlite3.sqlite_version,'tablas_operativas':len(tables),'consultas':results,'rechazos':rejected},ensure_ascii=False,indent=2),encoding='utf-8')
    s.close()
