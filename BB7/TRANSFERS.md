# Counter transfers shared by G12 and 0LE

The calculations for [G12](verify_g12/README.md) and [0LE](0LE/README.md)
use the same sweeps across the counters. The two graphs differ at E on a one.
The rules below never use that instruction. The part of the tape to the left
of the counters can use it, so a left return must be proved on the graph
where it is used. [The literal checks](0LE/le.py) test the elementary
rules for 0LE. The [G12 formalization](verify_g12/G12/GEval.v) gives
the evaluator for G12.

Use `X=10, Y=00, Z=110, W=ZZ, V=01101110`. Write P = XZ. B scans the final bit to its left and F the first bit on its right. At a final F the remaining tape is blank.

```
D(h;[s1,...,sj];r) = X^h W (X^s1 W) ... (X^sj W) X^r F
T(d;[(u1,e1),...,(uj,ej)];n)
    = X^d (Y X^u1 Y X^e1) ... (Y X^uj Y X^ej) YY X^n F
```

A positive-tail D is described by the vector A = (s1,...,sj,r+1) of length j+1. Write D(h,A) for this notation. A is admissible if all its entries are even, the first at least 2 and every later one at least 4. For a vector of length one we require its sole entry to be at least 4. We treat r=0 separately.

## A single pass

Each pass starts with F on blank, using `F 000 → B 010`. The turn inspects a third blank and restores it. We omit this extra blank below. In B the identities are `X B → B X` and `X W B → B V`. In F they are

```
F XX  → XX F       F V  → XX Y X F       F X V  → W XX F
F 01  → X F        F 100 → Z F
```

Thus each block X^i W with i positive even is replaced by X^(i−2) W XX. A leading block with i odd produces X^(i+1) Y X. The tail X^r 01 with r odd becomes X^(r−1) W F by using two more zeros. For r zero the tail becomes X F. When preceded by the XX from the last even block, this amounts to the following update U on the remaining list and tail.

```
U(S,r) = (S followed by r+1, 0)     if r odd
         (S, 3)                     if r = 0
```

This update applies when the pass has crossed at least one even block, including the first one if the head exponent is even. When h is positive even and L B → M F, a full pass takes L D(h;S;r) to M D(h−2;U(S,r)). The notation after the semicolon inserts both components of U. Any trailing copies of X in M can be folded into h−2.

## Positive tail and odd h

Assume L B → M F and h is positive odd. For A admissible and j ≥ 1, append j−1 copies of 4 to A. Group the resulting 2j terms in order into pairs J(A). Then

```
L D(h,A) → M T(h;J(A);12).
```

For j=0 instead use the empty pair list and n=2r+6. To prove both statements, the first pass for j>0 gives M X^(h+1) Y D(s1−1;[s2,...,sj,r+1];0). A second pass uses `XY B → YX F`. With b the second entry of A, this gives

```
M X^h Y X^(s1+1) Y D(b−1;[remaining entries of A];3).
```

Apply induction to that D with the last XY preceding it. The new pair list begins with (s1,b) and continues with the remaining entries of A padded with 4s. For j=1, b=r+1 and the last call is the empty case with tail 3, giving n=12. In the empty case itself, two passes give M X^h Y X^(r+2) Y X² F. Repeatedly transfer the last block of Xs across Y by `X Y X^v F → Y X^(v+2) F` for even v. This gives n=2r+6.

## The evaluator and its size invariant

For d ≥ 1, even n ≥ 12 and a pair list with every u even ≥ 2 and every e even ≥ 4, the evaluation of T returns D(d−1,A) without reading to the left of that T. The resulting A is admissible. Call this vector R(pairs,n). For j>0, its first entry is e1−2 and **every later entry is at least B_j(u1)+2**, with the increasing functions below on even m ≥ 2. Exponents in square brackets mean iterates.

```
B_1(m) = 20 · 2^(m+1) − 8
B_j(m) = B_(j−1)^[m/2](6) − 2        for j ≥ 2
```

Define f_j(A) to be R(J(A),12). For the empty case set f_0(x) = 2x+6. The desired composite transfer is then

```
L D(h,A) → M D(h−1, f_j(A)).
```

The size proof is simultaneous with the existence of the evaluation. All B_j are even and strictly increasing on even arguments m ≥ 2. In fact B_j(m) ≥ 8m ≥ 4m+8. This is immediate for B_1. For larger j, the m/2 iterations each multiply by at least eight, giving 6·8^(m/2)−2 ≥ 8m.

For j=0 use `XYY B → W F` to get the vector (n+2). For j>0, evaluate the lower T in `X^d Y X^u Y T(e;tail;n)` and apply the positive-tail rule to the result. With u>0 the XY move uses up one copy of X and starts another lower T with leading e. At zero the XYY move starts the last lower T with leading e−1, preceded by X^(d−1) W. The lower computations use the inductive result at depth j−1. Consequently the vector produced is

```
(e−2) followed by f_(j−1)^[u+1]( R(tail,n) ).
```

The intermediate u values may be odd or zero. Only the lower T calls need new pairs, and these come from admissible lower outputs. For j=1 the last entry is (n+8)·2^(u+1)−6 as required.

For j≥2 define the margin of a lower vector z as the minimum of its first entry and each later entry minus 2. The lower R has margin at least 2, with all entries after the first at least B_(j−1)(2)+2. A single application of f_(j−1) sends its second entry minus 2 to the front and produces later entries at least B_(j−1)(z1)+2, with z1 denoting the **first** entry. Its margin is now at least 6. More generally a margin m is preserved and two applications raise it to at least B_(j−1)(m). The remaining u applications therefore give margin at least B_j(u)+2. This proves the claim at arbitrary finite depth, including admissibility for every recursive call. The same calculation works for n other than 12 in the initial call.

## Zero tail and odd h

For j ≥ 1 take S = [a] followed by S', with a even at least 2 and S' even at least 4 entrywise. If L B → M F and h is positive odd,

```
L D(h;[a]+S';0) → M Y D(a−1, f_(j−1)^[h+1](S' followed by 4)).
```

The first pass gives M X^(h+1) Y D(a−1;S';3). Each of the next h+1 composite transfers consumes one XY, inserts YX and reduces a−1 by one. The inserted X restores a−1. Thus the remaining h+1 copies are consumed exactly as stated.

## A quantitative consequence

Use F_0(x)=x+1, F_(k+1)(x)=F_k^\[x](x) and F_ω(x)=F_x(x), as in the [hierarchy comparison](LEVELS.md). For x≥2, B_j(4x) ≥ 4 F_j(x)+4. This follows for j=1 from the explicit formula. In the next level the first x iterations from 6 get beyond 4(x+1). The last x give at least 4 F_j^\[x](x+1)+4 by induction. Strict increase absorbs the subtraction of 2. Also B_j(6) grows by at least 8 with each j, since its definition uses three iterations. Hence for j≥4

```
B_j(2) = B_(j−2)^[3](6) − 4 > 4 F_ω(j−2).
```

Indeed the first of the three iterations already exceeds 4(j−2), and the next two apply the preceding bound and strict growth. A single positive-tail composite at depth j therefore reaches a configuration with more than F_ω(j−2) ones. This measures survival from blank tape. It says nothing by itself about halting.
