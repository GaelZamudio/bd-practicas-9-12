"""Valida contratos de rutas y cantidades; no marca SQL pendiente como aprobado."""
from pathlib import Path
import json
R=Path(__file__).resolve().parents[2]
P=R/'practica9-12'
m=json.loads((P/'manifest.json').read_text(encoding='utf-8'))
assert len(list((P/'consultas').glob('*.sql')))==27, 'Deben existir exactamente 27 consultas colectivas'
for group in ['consultas','migraciones','pruebas']:
    entries=m[group]
    assert len({e['path'] for e in entries})==len(entries), 'Ruta duplicada en '+group
    for e in entries:
        p=(R/e['path']).resolve()
        assert p.is_relative_to(R.resolve()) and p.is_file(), e['path']
for e in m['documentos']: assert (P/e).is_file(), e
print('Estructura válida; esto no certifica implementaciones ni resultados')
