"""Short arithmetic and tape checks for PAIR.md. Use check.py for the theorem."""
import gzip
import json
import re
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
X, Y, Z = '10', '00', '110'
P = X + Z


def run(table, state, head, ones, steps, span=None):
    """Use conventional state names, with the tape reflected."""
    cells = set(ones)
    for _ in range(steps):
        if span is not None:
            assert 0 <= head < span
        i = 3 * (head in cells)
        write, direction, state = table[ord(state)-65][i:i+3]
        (cells.add if write == '1' else cells.discard)(head)
        head += 1 if direction == 'L' else -1
    return state, head, cells


def indices(word, start=0):
    return {i for i, bit in enumerate(word, start) if bit == '1'}


def literal():
    tables = re.findall(r'"([01A-Z_]{62})"', (HERE/'PairFive/Tables.v').read_text(encoding='utf8'))
    assert len(tables) == 2
    expected = P*3 + X + Y*2 + X*2 + (Y+X*4)*5 + Y*2 + X*12
    for machine, steps, last in zip(tables, (18, 16), ('10101', '11011')):
        table = machine.split('_')
        assert run(table, 'A', 0, set(), 2019) == ('C', 61, indices(expected, -42))
        assert run(table, 'E', 4, indices('10000110'), steps, 8) == ('C', 4, indices('00101111'))
        assert run(table, 'E', 0, indices('01110'), 5, 5) == ('Z', 3, indices(last))
        print(f'{machine}  probe {steps}, final {last}')


def pullback(rows):
    """Propagate 300 times the last marker back to the start of plan 14467."""
    weights, constant = [0]*6+[300], 0
    assert len(rows) == 158
    for _, _, _, repeat, joins, _ in rows[::-1]:
        def before(coef):
            terms, offset, it = [], constant, iter(weights)
            for kind, number in joins:
                if kind == 'm':
                    offset += next(it)*number
                elif kind == 's':
                    weight = next(it)
                    terms.append(weight)
                    offset += weight*number
                else:
                    assert kind == 'k'
                    terms.append(coef)
                    offset -= coef*number
            assert next(it, None) is None
            return terms, offset
        coefficient = 0
        if repeat:
            def slope(c):
                return sum(a*b for a, b in zip(before(c)[0], repeat[0], strict=True))
            if slope(0):
                coefficient, residue = divmod(-slope(0), slope(1)-slope(0))
                assert residue == 0
            assert slope(coefficient) == 0
        weights, constant = before(coefficient)
    assert weights == [0, 72, 0, 0, 0, 0] and constant == 5628
    print('Bridge5, plans 14467 through 14624, 300 y = 72 x + 5628')


def words():
    summaries = {}
    print('Section   plans   actions   folds   batches   probes')
    for phase in ('Prefix', 'Base1', 'Base2', 'Bridge1', 'Bridge2', 'Bridge3', 'Bridge4', 'Bridge5'):
        actions = folds = batches = probes = 0
        start = end = None
        part = []
        with gzip.open(HERE / 'pair_hints' / (phase+'.jsonl.gz'), 'rt') as source:
            for i, row in enumerate(map(json.loads, source)):
                left, ops, count, repeat, joins, right = row
                if start is None:
                    start = left
                else:
                    assert end == left
                end = right
                actions += 1 if repeat else len(ops)
                folds += ops.count('ow')
                batches += int(bool(repeat))
                probes += count
                if phase == 'Bridge5' and 14467 <= i <= 14624:
                    part.append(row)
        print(f'{phase:8} {i+1:6,d} {actions:9,d} {folds:7,d} {batches:9,d} {probes:8,d}')
        summaries[phase] = start, end, probes
    word = summaries['Prefix'][1]
    fixed = summaries['Prefix'][2]
    for i, base in enumerate((1, 2, 1, 1, 2), 1):
        a, b, _ = summaries['Base'+str(base)]
        u, v, k = summaries['Bridge'+str(i)]
        assert word == a == b == u
        word = v
        fixed += k
    assert fixed == 168
    # The finite walk consumes six explicit copies per token. The plans
    # have fifteen. The other nine can be absorbed into each opaque power.
    final = (HERE/'PairFive/Final.v').read_text(encoding='utf8')
    pattern = re.search(r'"([01]+p[01]+x[01]+)"', final).group(1)
    assert word == pattern.replace('p', 'p'+P*9).replace('x', 'x'+(X*2)*9)
    pullback(part)


def vp(value, p):
    if not value:
        raise ValueError('The valuation of zero is not finite.')
    def depth(x):
        n = 0
        while x % p == 0:
            x //= p
            n += 1
        return n
    return depth(value.numerator) - depth(value.denominator)


def numbers():
    data = (HERE/'PairRound/Data.v').read_text(encoding='utf8')
    rows = re.split(r'Definition m\d := Model fold', data)[1:]
    assert len(rows) == 5
    scale = 2**1803 * 3**351 * 5**1051
    for i, (row, offset) in enumerate(zip(rows, (106, 159, 238, 106, 159)), 1):
        nums = [int(x, 16) for x in re.findall(r'-?0x[0-9a-f]+', row)]
        assert len(nums) == 15
        inject, s, col, common, shift = [nums[j:j+3] for j in range(0, 15, 3)]
        def projection(v):
            return sum(a*b for a, b in zip(s, v))
        lam = Fraction(projection(col), scale)
        first = Fraction(projection(inject), scale)
        alpha = [Fraction(x, projection(col)) for x in col]
        assert projection(alpha) == 1
        assert all(2*t+x*(s[1]+s[2]) == b*scale for t, x, b in zip(common, col, (0, 1, 1)))
        loss = -vp(lam, 5)
        eta = offset + 1 + vp(first, 5)
        assert (loss, offset) in {(44, 106), (44, 238), (67, 159)}
        assert all((k-offset) % loss == 0 for k in range(293, 32*737*2, 737) if (k+10) % 32 == 0)
        assert vp(projection(shift), 5) == eta
        unit = projection(shift)//(5**eta) % (5**23)
        assert [x * projection(shift) for x in alpha] == shift
        print(f'Round {i}, {row[:2]} folds, lambda valuations {tuple(vp(lam,p) for p in (2,3,5))}, '
              f'first valuations {tuple(vp(first,p) for p in (2,3,5))}, eta {eta}, unit {unit}')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run examples.py without -O.')
    literal()
    numbers()
    words()
