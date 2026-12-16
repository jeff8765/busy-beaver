# Adapted from maxilism, g12-return/fast.py, CC BY 4.0. See ../CREDITS.md.
"""Sparse affine forms for the four-stage return.

Positive indices represent (raw power - Q)/B. Negative indices carry
derivatives with respect to the entry coordinates. Frame.attach
installs all sign operations before the first comparison.
"""
from math import gcd

if not __debug__:
    raise RuntimeError("Run the checker without Python optimization.")

modulus = 2**1800 * 3**351 * 5**1050
# This representative is verified directly below.
q = 0x3bafedac5236a509f60f66f4f690338a56276c153ef7ada79cf2ccd7a72682bba852f5fece2ea1aa100dd9d803f605171b74f3bae9b5e22bb59b3525f15c2e296ded3d0bda194e0d09f16f3ed793c66e5a05fb6d09ebd00a9eed02b043bb7be72075b874cb41138fab471a791868862fdfcc994f9a4a7fd3f753954f6013abd68ba7463aaa53a92b967caf9afec896f05dc52982cd9f445f1b8fa484cb8d25755876a26d39b7f7602e31f7dba40ea9c3e3160d8e1a8d9fcdb70595fcc12fd29b287a22257529143303b99fc11c14348d39ad46695a0844e4d04654e4f95097f8cfb620c74e6ff0689228a3db62a5b9954da6c6dc2cfaef209ee572fd68721ef33e860f82a787211a4d29ad8a41042d568ffdec4556d596d9c65167c9152c67f5989a2d3a5045e1ee1188256c0c42fb541d6fd895c02c69ca8b52a2b8fef95bcda8abf9e7ee6d2735a5860d82c020d4c00673763ffdd48e28b0d44f1cd0b473595fe6fb3a6e980d5e7f1cfaff81e1f40c9c1317dfdf49c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
assert 0 < q < modulus
assert q == pow(2, 40*q - 8, modulus)
B, Q = 40*modulus, 40*q


class Terms:
    """Shared by all translates of the same variable part."""

    __slots__ = 'd', 'top', 'sign', 'div'

    def __init__(self, d):
        self.d = d
        self.top = max(d)
        self.sign = 1 if d[self.top] > 0 else -1
        self.div = None

    def divisible(self, n):
        if self.div is None:
            self.div = gcd(*self.d.values())
        return self.div % n == 0


def make(c, d):
    return Lin(c, Terms(d)) if d else c


class Lin:
    __slots__ = 'c', 't'

    def __init__(self, c, t):
        self.c = c
        self.t = t

    def combine(self, other, k):
        c = self.c + k*other.c
        if self.t is other.t and k == -1:
            return c
        d = self.t.d.copy()
        for i, b in other.t.d.items():
            u = d.get(i, 0) + k*b
            if u:
                d[i] = u
            elif i in d:
                del d[i]
        return make(c, d)

    def __add__(self, other):
        if type(other) is Lin:
            return self.combine(other, 1)
        if not other:
            return self
        return Lin(self.c + other, self.t)

    __radd__ = __add__

    def __sub__(self, other):
        if type(other) is Lin:
            return self.combine(other, -1)
        return self + (-other)

    def __rsub__(self, other):
        return -self + other

    def __neg__(self):
        return self * (-1)

    def __mul__(self, k):
        assert type(k) in (int, bool)
        if not k:
            return 0
        if k == 1:
            return self
        return make(self.c*k, {i: b*k for i, b in self.t.d.items()})

    __rmul__ = __mul__

    def __mod__(self, n):
        assert n > 0 and self.t.divisible(n)
        return self.c % n

    def __divmod__(self, n):
        rem = self % n
        if n == 1:
            return self, rem
        return make(self.c//n, {i: b//n for i, b in self.t.d.items()}), rem

    def __floordiv__(self, n):
        return divmod(self, n)[0]

    def __le__(self, other):
        return not self > other

    def __ge__(self, other):
        return not self < other

    def __index__(self):
        raise AssertionError("A nonconstant affine form cannot be an index.")
