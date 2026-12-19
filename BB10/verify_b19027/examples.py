"""Short arithmetic and tape checks for PROOF.md. Use check.py for the theorem."""
import re
import gzip
import json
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
    program = (HERE/'Five/Tables.v').read_text(encoding='utf8')
    table = re.search(r'"([A-JZLR01_]{69})"', program).group(1).split('_')
    assert len(table) == 10
    word = P*3 + X + Y*2 + X*2 + (Y + X*4)*5 + Y*2 + X*12
    assert run(table, 'A', 0, set(), 2019) == ('C', 61, indices(word, 61-len(word)))
    assert run(table, 'E', 1, {0}, 2, 2) == ('C', 1, {0})
    assert run(table, 'E', 2, set(), 3, 3) == ('C', 1, set())
    end = '1000110110101010110'
    assert run(table, 'F', 18, indices(end), 19, 19) == (
        'Z', -1, indices('1001101110101001110'))
    print('Passed the 2,019-step opening, both gate rules and the 19-step halt.')


def order(r, p):
    assert r
    def power(n):
        a = 0
        while n % p == 0:
            n //= p
            a += 1
        return a
    return power(r.numerator) - power(r.denominator)


def wide_power():
    source = (HERE/'Return/PowerWide.v').read_text(encoding='utf8')
    def constant(name):
        return int(re.search(r'Definition '+name+r' : Z := (\d+)\.', source).group(1))
    x, y = constant('inWideRoot'), constant('outWideRoot')
    assert y == pow(2, x, 5**1536)
    assert (40*y-8-x) % (4*5**1536) == 0
    print('Checked the wider fixed-point residue used before the first switch.')


def powers():
    data = {}
    for name in ('PulseConstants', 'SwingData'):
        source = (HERE/'Return'/(name+'.v')).read_text(encoding='utf8')
        data.update({n: int(x) for n, x in
                     re.findall(r'Definition (\w+) : Z := (-?\d+)\.', source)})
    B = 40*2**1800*3**351*5**1050
    M = 5**960
    Q = data['Q0']
    assert (40*pow(2, Q-8, B) - Q) % B == 0
    K = Q - 10 + 22*32*5**1051
    assert (K+10) % 32 == 0 and K % 436 == 202 and (K+10-Q) % 5**1051 == 0
    exp = (K//2-480) % (4*M)
    assert data['expRate'] == exp
    assert data['outRate'] == pow(data['rate'], exp, M)
    lam = Fraction(data['lam109'], B)
    assert [order(lam, p) for p in (2, 3, 5)] == [-154, 22, -109]
    def unit(r):
        f = r * Fraction(5)**(-order(r, 5))
        return f.numerator*pow(f.denominator, -1, M) % M
    for i, eta in enumerate((203, 169, 180, 207, 152, 204, 123), 1):
        tag = str(i)
        branch = 'AABABAB'[i-1]
        off = 311 if branch == 'A' else 202
        N, rem = divmod(K-off, 109)
        x = Fraction(data['first'+tag], B)
        assert not rem and 1 + off + order(x, 5) == eta
        b = unit(lam)
        assert b == data['base'+branch] and unit(x) == data['lead'+tag]
        assert data['exp'+branch] == (N-1) % (4*M)
        assert data['out'+branch] == pow(b, N-1, M)
        seed = data['U']*data['outRate']*unit(x) % M
        assert seed == data['seed'+tag]
        v = seed * data['out'+branch] % M
        assert 5**(eta+109)*v == data['back'+tag]
        print('Round', i, 'order', eta, 'final unit mod 5^23', v*b % (5**23))
    print('Checked the fixed-point congruence and all seven changes of path.')


def pullback(rows):
    """Undo the affine change in the two counters which stop together."""
    weights, constant = [0, 0, 0, -250, 0, 0, 100, 0], -1700
    assert len(rows) == 112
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
    assert weights == [0]*5 and constant == 0
    print('Opening, plans 11515 through 11626, 2 Z - 5 X = 34.')


def words():
    summaries = {}
    total_plans = total_actions = total_ops = 0
    part = []
    print('Section   plans   actions   folds   batches   probes')
    for phase in ('Prefix', 'Base1', 'Bridge1', 'Bridge2', 'Bridge3', 'Bridge4', 'Bridge5', 'Bridge6', 'Bridge7'):
        actions = folds = batches = probes = 0
        start = end = None
        with gzip.open(HERE / 'hints' / (phase+'.jsonl.gz'), 'rt') as source:
            for i, row in enumerate(map(json.loads, source)):
                left, ops, count, repeat, joins, right = row
                if start is None:
                    start = left
                else:
                    assert end == left
                end = right
                total_ops += len(ops)
                actions += 1 if repeat else len(ops)
                folds += ops.count('ow')
                batches += int(bool(repeat))
                probes += count
                if phase == 'Prefix' and 11515 <= i < 11627:
                    part.append(row)
        print(f'{phase:8} {i+1:6,d} {actions:9,d} {folds:7,d} {batches:9,d} {probes:8,d}')
        summaries[phase] = start, end, probes
        total_plans += i+1
        total_actions += actions
    print('Stored plans, compressed actions and individual operations', total_plans, total_actions, total_ops)
    assert total_plans == 103737 and total_actions == 2565913 and total_ops == 2945950
    word = summaries['Prefix'][1]
    fixed = summaries['Prefix'][2]
    for i, base in enumerate((1, 1, 1, 1, 1, 1, 1), 1):
        a, b, _ = summaries['Base'+str(base)]
        u, v, k = summaries['Bridge'+str(i)]
        assert word == a == b == u
        word = v
        fixed += k
    assert summaries['Base1'][2] == 6 and fixed == 252
    print('Probes outside the regular program', fixed)
    assert word.endswith('110') and word.count('x') == 1 and word.count('p') == 1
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
    data = (HERE/'Round/Data.v').read_text(encoding='utf8')
    rows = re.split(r'Definition m\d := Model fold', data)[1:]
    assert len(rows) == 7
    scale = 2**1803 * 3**351 * 5**1051
    for i, (row, offset) in enumerate(zip(rows, (311, 311, 202, 311, 202, 311, 202)), 1):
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
        assert loss == 109 and s == [0, 1364, -1003]
        assert tuple(vp(lam,p) for p in (2,3,5)) == (-154, 22, -109)
        assert (202-offset) % loss == 0 and 436 % loss == 0
        assert vp(projection(shift), 5) == eta
        unit = projection(shift)//(5**eta) % (5**23)
        assert [x * projection(shift) for x in alpha] == shift
        assert (eta, unit) == [(203, 7986326721590607), (169, 2896653652479391), (180, 2259663139173069),
                               (207, 5124896295806901), (152, 11559569984499281),
                               (204, 4436533859489018), (123, 21373761396983)][i-1]
        assert alpha == [0, Fraction(1, 361), Fraction(1, 361)]
    print('Checked the seven pairs of rows and their common projection.')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run examples.py without -O.')
    literal()
    wide_power()
    powers()
    numbers()
    words()
