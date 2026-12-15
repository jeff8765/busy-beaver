"""Blank starts and elementary tape rules for BB(7) with E1 = 0LE.

Run python3 -B le.py. This also runs the two symbolic replays via Node.js.
"""
from pathlib import Path
import subprocess

HERE = Path(__file__).resolve().parent
STATES = 'ABCDEFG'
BASE = '---0LB_0LC1LD_1LE1LB_1LA0RF_1LG0LE_1RD1RG_1LF0RG'
# Standard table, the images of A..G, and whether to reflect the tape.
STARTS = {
    'E': ('1RB0RA_1RC0LB_1LD1LB_1RE0LC_1RZ0RF_0RG1RD_1RA1RF', 'EFGDACB', True),
    'B': ('0RB1RC_1RD1RA_1RE0LF_1RG0RD_1RZ0RA_1LC1LG_1RF0LG', 'EABCDFG', True),
    'C': ('1RB1RG_1RC0RB_1RD0LC_1LE1LC_1RF0LD_1RZ0RG_0RA1RE', 'FGAEBDC', True),
    'F': ('1RB1RG_1LC0RA_1RZ0LD_0LE1LB_1LF1LD_1LG0LF_1LA0RG', 'CDEBFAG', False),
}
X, Y, Z = '10', '00', '110'
P, W, U = X + Z, Z + Z, X*2 + '0'
O, V = '01110', '01101110'


def table(machine):
    rows = machine.split('_')
    assert len(rows) == 7 and all(len(row) == 6 for row in rows)
    return {(q, s): row[3*s:3*s+3] for q, row in zip(STATES, rows) for s in (0, 1)}


def check_alignment(base, start, machine, images, mirror):
    """Conjugate every defined transition and locate the halt on a zero."""
    assert ''.join(sorted(images)) == STATES
    labels = dict(zip(STATES, images))
    assert labels[start] == 'A'
    other = table(machine)
    for (q, bit), (write, direction, dest) in base.items():
        if dest == '-':
            assert (q, bit) == ('A', 0)
            expected = '1RZ'
        else:
            if mirror:
                direction = {'L': 'R', 'R': 'L'}[direction]
            expected = write + direction + labels[dest]
        assert other[labels[q], bit] == expected, (start, q, bit)


def bits(src):
    return {i for i, b in enumerate(src) if b == '1'}


def execute(t, src, x, q, limit=500, left=False, stop=True):
    """Start on a finite word with blank exterior. Report an exit before reading outside.

    left=True makes the left side an accessible half-line of blanks.
    stop=False makes both sides accessible for a blank-tape start.
    """
    ones = bits(src)
    for n in range(limit+1):
        if stop and (x >= len(src) or (not left and x < 0)):
            return x, q, ones, 'exit', n
        w, d, r = t[q, int(x in ones)]
        if r == '-':
            return x, q, ones, 'halt', n
        if n == limit:
            return x, q, ones, 'limit', n
        if w == '1':
            ones.add(x)
        else:
            ones.discard(x)
        x += 1 if d == 'R' else -1
        q = r
    raise AssertionError('bad limit')


def arc(t, src, q, dst, r, x=None, left=False):
    if x is None:
        x = len(src)-1 if q == 'B' else 0
    y, state, ones, kind, _ = execute(t, src, x, q, left=left)
    assert kind == 'exit' and (y, state) == (-1 if r == 'B' else len(src), r), (src, q)
    assert ones == {i+len(src)-len(dst) for i in bits(dst)}, (src, q, dst)


def entry_T(t, q, n, pre, d, pairs):
    """Match the whole tape relative to the head, including blank exterior."""
    s = P + pre + X*d + (Y + X*4)*(2*pairs) + Y*2 + X*12
    x, state, ones, kind, count = execute(t, '', 0, q, n, stop=False)
    assert (state, kind, count) == ('F', 'limit', n)
    assert ones == {x+i-len(s) for i in bits(s)}, (q, n)


def core(t):
    # The turn may inspect a third blank. It restores it.
    arc(t, '000', 'F', '010', 'B')
    for src, dst in [(X, X), (X+W, V), (P, O)]:
        arc(t, src, 'B', dst, 'B')
    for src, dst in [(X+Y, Y+X), (X+Y*2, W), (P+Y, U+X)]:
        arc(t, src, 'B', dst, 'F')
    for src, dst in [(X*2, X*2), ('01', X), ('100', Z),
                     (V, X*2+Y+X), (X+V, W+X*2), (O, P)]:
        arc(t, src, 'F', dst, 'F')
    arc(t, X, 'G', X, 'F')
    arc(t, '', 'B', P, 'F', left=True)
    for src, mid, dst in [(P+W, '0'+W+'1110', U+X*3),
                          (P+Z, V, X*2+Y+X),
                          (P+Z+W, '01101101101110', U+P+X*2)]:
        arc(t, src, 'B', mid, 'B')
        arc(t, mid, 'F', dst, 'F')
    for src, dst, q in [(U, '0'+X*2, 'G'), (U+X, '0'+X*3, 'F'),
                        (X+W+Y, P+X+'0'+X, 'F'), (P+X+'0', X*4, 'G'),
                        (X+'000', X+'0'+X, 'F'), ('00000', P, 'F'),
                        (P+'0', '01'*3, 'D')]:
        arc(t, src, 'B', dst, q)
    arc(t, X, 'D', '01', 'D')
    arc(t, '10', 'D', '01', 'B', 1)
    arc(t, '0', 'B', P, 'F', left=True)


def check():
    if not __debug__:
        raise RuntimeError('Enable Python assertions.')
    t = table(BASE)
    for q, info in STARTS.items():
        check_alignment(t, q, *info)
    core(t)
    assert execute(t, '', 0, 'A', stop=False)[3:] == ('halt', 0)
    assert execute(t, '', 0, 'D', stop=False)[3:] == ('halt', 1)
    assert execute(t, '00110', 4, 'B') == (0, 'A', {1, 2, 3}, 'halt', 4)
    for q, n in [('E', 4551), ('C', 4550), ('B', 4551)]:
        entry_T(t, q, n, X*13+Y+X*6+Y, 4, 3)
    entry_T(t, 'F', 4584, X*26+'000'+P+X*5+Y, 4, 2)
    entry_T(t, 'G', 1921, X*13+Y, 6, 1)
    print('All four long tables, seven blank entries and elementary rules matched.', flush=True)
    flags = (getattr(subprocess, 'IDLE_PRIORITY_CLASS', 0) |
             getattr(subprocess, 'CREATE_NO_WINDOW', 0))
    subprocess.run(['node', str(HERE / 'le_front.js')], check=True, creationflags=flags)


if __name__ == '__main__':
    check()
