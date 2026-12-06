"""Pruebas del ejecutor: rechazos, permisos, aislamiento y propagación de errores."""
import os
import psycopg
import ejecutar as e


def main():
    original=os.environ['POSTGRES_DB']
    try:
        os.environ['POSTGRES_DB']='huellared'
        try: e.guard()
        except ValueError: print('OK: se rechaza reconstruir la base de prácticas anteriores')
        else: raise AssertionError('Protección de nombre ineficaz')
    finally: os.environ['POSTGRES_DB']=original
    temp=e.OUT/'autopruebas'; temp.mkdir(exist_ok=True)
    empty=temp/'vacio.sql'; empty.write_text('-- Solo comentario\n',encoding='utf-8')
    assert e.pending(str(empty)), 'Un SQL vacío debe ser pendiente'
    broken=temp/'escritura.sql'
    broken.write_text("-- Pregunta: Prueba interna de solo lectura\nUPDATE animal SET nombre='no guardar' WHERE id_animal=1;",encoding='utf-8')
    try: e.query({'path':str(broken),'base':'huellared'})
    except psycopg.errors.ReadOnlySqlTransaction: print('OK: las consultas rechazan escrituras')
    else: raise AssertionError('Consulta modificó datos')
    fail=temp/'falla.sql'
    fail.write_text("DO $$ BEGIN RAISE EXCEPTION 'Fallo deliberado de autoprueba'; END $$;",encoding='utf-8')
    old=e.MANIFEST['pruebas']
    try:
        e.MANIFEST['pruebas']=[{'path':str(fail),'base':'huellared','rol':'admin'}]
        try: e.tests(strict=True)
        except psycopg.errors.RaiseException: print('OK: una aserción fallida se propaga al llamador')
        else: raise AssertionError('Se ocultó el error de la prueba')
        good=temp/'aislamiento.sql'
        good.write_text("""DO $$ BEGIN
          IF session_user <> 'huellared_admin' THEN RAISE EXCEPTION 'Usuario incorrecto'; END IF;
          IF (SELECT count(*) FROM animal) <> 480 THEN RAISE EXCEPTION 'Copia incompleta'; END IF;
          UPDATE animal SET nombre='autoprueba_rollback' WHERE id_animal=1;
          IF NOT EXISTS (SELECT FROM animal WHERE id_animal=1 AND nombre='autoprueba_rollback') THEN
            RAISE EXCEPTION 'UPDATE no actuó';
          END IF;
        END $$;""",encoding='utf-8')
        e.MANIFEST['pruebas']=[{'path':str(good),'base':'huellared','rol':'admin'}]
        e.tests(strict=True)
        for db in ['huellared','pruebas']:
            with e.connect(db) as c:
                assert c.execute("SELECT count(*) FROM animal WHERE nombre='autoprueba_rollback'").fetchone()[0]==0
        print('OK: prueba ejecutada en copia, cambios revertidos y original intacto')
    finally: e.MANIFEST['pruebas']=old
    independent=[
      "SELECT DISTINCT h.id_madre FROM animal h JOIN adopcion a USING(id_animal) WHERE h.id_madre IS NOT NULL AND a.fecha_devolucion IS NULL",
      "SELECT id_persona FROM atencion_medica WHERE tipo='cirugia' AND id_persona IS NOT NULL INTERSECT SELECT id_persona FROM atencion_medica WHERE tipo='tratamiento' AND id_persona IS NOT NULL",
      "SELECT id_hogar FROM hogar_especie GROUP BY id_hogar HAVING bool_or(especie='perro') AND NOT bool_or(especie='gato')"]
    with e.connect() as c:
        for i,alternate in enumerate(independent,1):
            actual=c.execute(e.read(f'practica9-12/integrantes/gael/{i:02}-consulta.sql')).fetchall()
            expected=c.execute(alternate).fetchall()
            assert {r[0] for r in actual}=={r[0] for r in expected}, f'Consulta individual {i}'
            print(f'OK: consulta individual {i} coincide con comprobación independiente ({len(actual)} filas)')
    print('AUTOPRUEBAS DEL EJECUTOR: aprobadas (no sustituyen los ejercicios de José)')


if __name__=='__main__': main()
