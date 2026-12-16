"""Exact calculation of the four exceptional references.

See PROOF.md for the stabilization estimate, the finite exponent
reductions, and the valuation bounds used at every division.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import lcm
from fast import B, Q

DIGITS = 960
M = 5**DIGITS
# A certificate for the unique stable pulse center. Only the modular
# equation and the exponent class are used, regardless of its origin.
CENTER = 0xb471f99824083bf3333be58dbb02280fd7dae2a63e244528fe1fc0c40f7f5775b6b0d9afa76bd9517fa99ace0f761d25df798070bf796288119c5e1cd514764084738b569d23eb59e305526881368374f7df0f5edb6e9e72cc1bfe42fb041514a2576a01276ede9ab78bdfa7223baa264e959ffef0316c7ccfdeab6ba154f390cd0a5715100e241eeb4159890b06ab09729a04b52afcc0608da2495760e04bda8698fe74e401c4ddf559b2a71b0e24f9ef301c0849597db43fcbf42769748d0c6556686b52d54facadacc51988148bfa54550a4cddb0b560a6d7c8421835f2c33751ac5f563aa5102098c191cc3d507edc2ed6d08b80ebfc2a74c2dcf6c7fbaac5cbc4215f6288caa880e536f65b5ceb8deb5f99c45eeee237c30157dda9d1373eca1056764d29dbae791e00a427b4c9932515a557166d4543c9d195871011ff1e914f8aab2f6e3052f18528d4be7d9ad8c3c11d41e075b8d693f9c5f3e82161de12b666da5192b5b5280913b673dadffc057f3dad06b5d1f62a51b23813eaf7abb5308160e5b91733712be5f2696923baeaf8ee2109b411c7734032e54b16966e57b9b649f75af7f26262b40ae36eccf973e3f924d65d020e7779132c2c1d703716af1d6d2a90d7245dc1dbad5db42ce0c0bb280c61683ea44d98a835033dafdce5ad060c7cb68f5008ade85f65362ddc56aad46a5108469a4e069fb09f564b5b52bf376040b0e0eff592b592f8ca231cff3062c7b314dce8bc45c6472a27d65edbe6524c07d10c74fcc86fde3b30


def vp(x, p):
    assert x
    if isinstance(x, F):
        return vp(x.numerator,p) - vp(x.denominator,p)
    x = abs(x)
    if p == 2:
        return (x & -x).bit_length()-1
    i = 0
    while x % p == 0:
        i += 1
        x //= p
    return i


def vals(x):
    return tuple(vp(x,p) for p in (2,3,5))


def vmin(xs):
    xs = [x for x in xs if x]
    return tuple(min(vp(x,p) for x in xs) for p in (2,3,5))


def mod(x):
    assert x.denominator % 5
    return x.numerator * pow(x.denominator,-1,M) % M


@lru_cache(maxsize=1)
def pulse_unit():
    j = (DIGITS+3)//2
    ell = 2*j-1
    assert ell >= DIGITS and ell+2+DIGITS <= 1925
    modulus = 4*5**1925
    c = CENTER
    def step(x):
        return (40*pow(2,x,modulus)-8) % modulus
    assert 0 < c < modulus and c%4 == 0 and step(c) == c
    assert (c-Q+8) % (4*5**1051) == 0
    y = c+2
    for _ in range(j):
        y = step(y)
    u, r = divmod(y-c,5**ell)
    v, s = divmod(step(y)-c,5**(ell+2))
    assert r == s == 0 and u%5 == 4
    scale = 5**(ell+1)
    slope, r = divmod(pow(16,5**ell,scale*M)-1,scale)
    rate = (2*pow(2,c,M)*slope)%M
    assert r == 0 and rate%5 == 1 and (u*rate-v)%M == 0
    return j, u%M, rate


def deflection(round_no, lam, alpha, first):
    assert B == 2**1803*3**351*5**1051 and 4096 <= Q < B
    loss = -vp(lam,5)
    val = vp(first,5)
    ell, expected, offset, eta, check = (
        (41, -66, 117, 52, 1751527301214242),
        (40, -19, 70, 52, 5571292087455564),
        (40, -33, 110, 78, 7459497142552676),
        (82, -163, 322, 160, 6516377294882511),
    )[round_no-1]
    assert (loss, val) == (ell, expected) and eta == offset+1+val
    # K modulo 4*loss*5**DIGITS. The only extra odd prime needed is 41.
    assert pow(2,20,41) == 1 and (Q-8)%20 == 12
    assert (40*pow(2,12,41)-10)%41 == 35
    a = 4*loss
    b = M
    while a%5 == 0:
        a //= 5
        b *= 5
    low = 150 if loss == 40 else 158
    k = low+a*((Q-10-low)*pow(a,-1,b)%b)
    assert (k-Q+10)%b == 0
    if loss == 40:
        assert (k+10)%32 == 0
    else:
        assert k%41 == 35 and (k+10)%8 == 0
    assert k%(4*loss) == low
    n, r = divmod(k-offset,loss)
    assert r == 0 and n >= 0
    j,u,rate = pulse_unit()
    assert k%2 == 0 and k//2+1 >= j
    unit = u * pow(rate, k//2+1-j, M) % M
    unit = unit * mod(first/F(5)**val) % M
    unit = unit * pow(mod(lam*5**loss),n,M) % M
    assert unit%5**23 == check

    # The lift and the opposite change of reference cancel over Q.
    den = lcm(*(a.denominator for a in alpha))
    den //= 5**vp(den,5)
    scale = 2**1803 * 3**351 * den
    t = 5**eta * scale * (unit*pow(scale,-1,M)%M)
    assert (t//5**eta)%M == unit
    assert vp(t,2)>=1803 and vp(t,3)>=351 and vp(t,5)==eta
    direct = [a*t for a in alpha]
    assert all(x.denominator == 1 for x in direct)
    print("K =",loss,"N +",offset,"valuation",eta,"unit checksum",check,flush=True)
    return list(map(int,direct)), [x/lam for x in direct]
