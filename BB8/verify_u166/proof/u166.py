"""Check the literal U166 table, relabeling and first eight transitions."""
from pathlib import Path
import re

import starts
import verify
from replay import decode

U166 = '0RB0RC_0LC1RZ_0RD1RH_1RE1RC_1RF1RD_1RG0LF_1LH1LF_1RA0LG'
STATES = 'ABCDEFGH'
ROOT = Path(__file__).resolve().parents[1]


def trace(machine, steps):
    rows = machine.split('_')
    assert len(rows) == 8 and all(len(row) == 6 for row in rows)
    rules = {(q, bit): decode(row[3*bit:3*bit+3])
             for q, row in zip(STATES, rows, strict=True) for bit in (0, 1)}
    tape = set()
    q, h = 'A', 0
    visits = {}
    for i in range(steps):
        visits.setdefault(q, i)
        q, value, delta = rules[q, int(h in tape)]
        (tape.add if value == '1' else tape.discard)(h)
        h -= delta  # decode uses reflected coordinates. Here R goes right.
    return q, {x - h for x in tape}, visits


def coq_table(filename, name):
    source = (ROOT / 'Four' / filename).read_text(encoding='utf-8')
    match = re.search(r'Definition\s+' + name + r'\s*:=\s*"([^"]+)"%string\.', source)
    assert match, name
    return match[1]


def check():
    if not __debug__:
        raise RuntimeError('Enable Python assertions.')
    assert U166 == coq_table('More.v', 'u166')
    assert verify.DETOUR == coq_table('Finish.v', 'table205')
    assert verify.MACHINE == coq_table('Opening.v', 'table211')
    assert next(starts.rename('EHFGABCD')) == U166
    assert trace(verify.DETOUR, 6)[:2] == ('C', {-1, 0, 2})
    assert trace(U166, 8)[:2] == ('G', {-1, 0, 2})
    visits = trace(U166, 2021)[2]
    assert ''.join(visits) == STATES
    print('First visits in U166', visits)
    print('All three Coq tables, the permutation and the 8 vs 6 join agree.')


if __name__ == '__main__':
    check()
