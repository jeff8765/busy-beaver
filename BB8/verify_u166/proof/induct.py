# Adapted from maxilism, g12-return/induct.py, CC BY 4.0. See ../CREDITS.md.
"""Finite obligations for entry, the ordinary return and the exceptional exit.

The joined driver extends Frame and Tap to verify the physical words and
residue bounds during this same execution.
"""
from collections import Counter
from fractions import Fraction as F
from math import lcm

import phase as P
from phase import fast, r, dc, const, lin

Lin = fast.Lin


def top(x):
    return x.t.top if lin(x) else 0


def raw(i):
    return fast.make(P.Q, {i: P.B})


class Tag(tuple):

    """A retained descriptor together with its producing epoch."""

    def __getnewargs__(self):
        return tuple(self), self.e

    def __new__(cls, obj, e):
        if obj is None:
            return None
        s = super().__new__(cls, obj)
        s.e = e
        return s


class Frame:
    def __init__(f):
        f.epoch = f.E = 0
        f.d = 3
        f.high = f.floor = 4
        f.lastoz = None
        f.ep = {}
        f.entry = f.cut = 0
        f.origins = {}
        f.low = None
        f.src = {}
        f.clear('prefix')

    def comp(f, x):
        """Check the dominant raw power, then bound every lower term."""
        if not lin(x):
            return (x > 0) - (x < 0)
        t = x.t
        f.s['sign'] += 1
        rec = f.memo.get(t)
        if rec is None:
            i = t.top
            if i < 0:
                # Markers on a first return stand for zero. For example,
                # on a 46-fold seed j-a=2 even with independent markers.
                assert not f.entry and f.stage == 'base'
                return (x.c > 0) - (x.c < 0)
            assert i > 0
            e = f.ep[i]
            if f.entry:
                assert i > f.cut and e >= f.entry
            for k in t.d:
                if k <= 0 or k == i or e > f.ep[k]:
                    continue
                # Four/Columns.v next_column. Calls between these two
                # exposures have at most two head pops between producers.
                assert f.stage in ('bridge','exit') and f.min_level >= 5
                assert i > k > f.fresh_start + 2 and e == f.ep[k]
                f.ties.add((k,i))
            # Before the first renewal, negative slots are zero variables.
            # Later slot -j denotes the jth older coordinate minus its
            # reference, scaled by 1/B. The references can be rational.
            corr = sum(v for k, v in t.d.items() if k > 0) * P.Q
            if f.entry:
                corr += sum(f.origins[k]*v for k, v in t.d.items() if k < 0)
                if type(corr) is F and corr.denominator == 1:
                    corr = int(corr)
            if len(f.memo)>900: f.memo.clear()
            rec = f.memo[t] = (corr, sum(map(abs, t.d.values())))
            f.s['forms'] += 1
        corr, norm = rec
        norm += abs(P.B*x.c - corr)
        if type(norm) is not int:
            norm = int(norm) + 1
        f.m['normbits'] = max(f.m['normbits'], norm.bit_length())
        assert norm < P.B*2**80 and norm < abs(t.d[t.top]) * 2**1460
        return t.sign

    def fresh(f, b):
        """Record a newly exposed power and its descriptor subtraction."""
        assert f.comp(b) > 0
        y = r.ledger.rated(b)
        i = top(y)
        f.ep[i], f.src[i] = f.E, b
        if f.entry:
            assert f.E >= f.entry
        if f.low is not None:
            assert b >= 2*f.low+4
        return y

    def do(f, k):
        """Record a producing call at level k."""
        assert f.floor <= k
        if f.high > k:
            f.s['dip'] += 1
            assert f.high == k+1 and k >= 4
        if f.high < k:
            f.floor = f.high+1
            f.high = k
            f.epoch += 1
        if f.low is not None:
            assert k >= f.low
        f.d = 3

    def one(f, st, fn):
        h, z, j, a, b = st
        if fn in ('oz', 'ow'):
            f.E = a.e
            f.d -= 1
            assert f.d >= 1
        if fn == 'oz' or fn.startswith('op1'):
            f.do(j - (fn == 'oz'))
        h0 = h
        h, z, j, x, y = r.ev.single(st, fn)
        # A surge uses exactly two positive calls between the two resets.
        if fn == 'oz':
            used = False
            if f.lastoz and f.lastoz[0] == 2 and f.high == st[2]-1:
                _, prev, old, tag = f.lastoz
                if all(k < 0 or f.ep[k] < tag for k in dc(prev)) and top(h0) == top(old):
                    assert old >= 8*(prev+1)
                    if 8*(h0+1) >= 7*old:
                        f.floor = 4
                        f.epoch += 1
                        used = True
                        f.s['surge'] += 1
            f.lastoz = None if used else (0, h0, h+1, f.E)
        elif fn.startswith('op1') and f.lastoz:
            f.lastoz = (f.lastoz[0]+1, *f.lastoz[1:])
        elif fn == 'ow':
            f.lastoz = None
        if fn == 'oz':
            a, b = Tag(x, f.epoch), Tag(y, f.epoch)
        elif fn == 'ow':
            a, b = b, None
        elif fn.startswith('op1'):
            a, b = Tag(x, b.e) if b else None, Tag(y, f.epoch)
        return h, z, j, a, b

    def batch(f, st, seq, n):
        """Use monotone call levels and the last two producing visits."""
        if n == 1:
            return r.ev.applyall(st, seq)
        f.lastoz = None
        h, z, j, a, b = st
        visits = []
        k = 0
        if 'oz' in seq:
            for c in seq:
                if c == 'ov 2':
                    k += 1
                if c == 'oz':
                    visits.append(k//2)
            k //= 2
            assert f.d >= 2 and f.floor <= j+visits[0]
            if f.low is not None:
                assert f.high <= j+visits[0]
            f.do(j+(n-1)*k+visits[-2])
            f.E = f.epoch
            f.do(j+(n-1)*k+visits[-1])
            h, z, j, a, b = r.v.repeat(st, seq, n)
            return h, z, j, Tag(a, f.epoch), Tag(b, f.epoch)
        for c in seq:
            if c.startswith('ov'):
                k += not z
                z = not z
            else:
                visits.append(k)
        h, z, j2, a, b = r.v.repeat(st, seq, n)
        if visits:
            assert f.floor <= j+visits[0]
            if f.low is not None:
                assert f.high <= j+visits[0]
            f.do(a[0])
            a = Tag(a, f.epoch)
            f.do(b[0])
            b = Tag(b, f.epoch)
        return h, z, j2, a, b

    def hit(f, i, jumps, w, ns, state):
        h, z, j = state[:3]
        assert h >= 0 and j >= 3 and all(v >= 0 for v in ns)
        if f.low is not None:
            assert w[0] == 'p' and ns[0] > 15
        small = tuple(n if n <= 15 else None for n in ns)
        f.path.append((i, jumps, w, small, h if h < 8 else 8+h % 2, z))

    def guard(f, i, jumps, w, ns, state, seq, repeat, k, d):
        source = ([state[0]]+ns)[k]
        stride = -d[k]
        val = (i, jumps, w, k, stride, source % stride, seq, d)
        assert jumps == len(f.packet)
        f.packet.append(val)
        if f.low is not None:
            assert d[1] >= 0 and k != 1
        assert repeat >= 2 and source+(repeat+1)*d[k] < 24
        for v, delta in zip([state[0]]+ns, d, strict=True):
            if delta < 0:
                assert v+repeat*delta >= 24
        for v, delta in zip(ns, d[1:], strict=True):
            assert min(v, v+(repeat-1)*delta) >= (24-delta if delta < 0 else 15)

    def attach(f):
        Lin.__lt__ = lambda x, y: f.comp(x-y) < 0
        Lin.__gt__ = lambda x, y: f.comp(x-y) > 0
        Lin.__eq__ = lambda x, y: f.comp(x-y) == 0
        Lin.__bool__ = lambda x: f.comp(x) != 0
        Lin.__abs__ = lambda x: x if f.comp(x) > 0 else -x
        r.ev.op = r.sym.op = f.one
        r.ev.runmany = f.batch
        r.ev.fresh = f.fresh

    def status(f):
        completed = len(f.path) - (f.stage == 'exit')
        print(f.stage, 'completed actions', completed, 'jumps', len(f.packet),
              'epoch', f.epoch, 'powers', r.ledger.nvar, 'signs', f.s['sign'],
              'norm bits', f.m['normbits'], 'dips', f.s['dip'], 'surges', f.s['surge'])

    def clear(f, stage):
        f.s, f.m, f.memo = Counter(), Counter(), {}
        f.stage = stage
        f.packet, f.path = [], []
