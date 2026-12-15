# 0LE · Four halters one instruction away from G12

On the blank tape the **B, C and E** starts each leave more than
$f_{\omega+1}(7)$ ones. **F** leaves more than $f_{\omega+1}(5)$.
In each case even the running time is below the next integer input.
These are computer-assisted mathematical results. This family has
no Rocq proof in the repository.

[All BB(7) machines at this level](../README.md#iterated-ackermann-halters) ·
[Common entry](#the-common-c-e-and-b-entry) · [F entry](#the-f-entry) ·
[Halt](#the-halt) · [Bounds](#score-lower-bounds)

The simplest way to see what changes is to use the same state names
and tape orientation for both graphs. Only E on a one differs.

```text
G12   ---0LB_0LC1LD_1LE1LB_1LA0RF_1LG1LC_1RD1RG_1LF0RG
0LE   ---0LB_0LC1LD_1LE1LB_1LA0RF_1LG0LE_1RD1RG_1LF0RG
```

Every string below starts in its own A. The start column gives the
corresponding state on the common graph above. Three starts came
from the June 2026 BB(7) holdout file. B comes from choosing another
initial state. Its first move writes a blank and enters C. The
[checker](le.py) verifies the renamings and reflections.

| Start | June line | Standard machine |
|:---:|---:|---|
| E | 6,130,760 | `1RB0RA_1RC0LB_1LD1LB_1RE0LC_1RZ0RF_0RG1RD_1RA1RF` |
| B | — | `0RB1RC_1RD1RA_1RE0LF_1RG0RD_1RZ0RA_1LC1LG_1RF0LG` |
| C | 16,848,987 | `1RB1RG_1RC0RB_1RD0LC_1LE1LC_1RF0LD_1RZ0RG_0RA1RE` |
| F | 16,588,252 | `1RB1RG_1LC0RA_1RZ0LD_0LE1LB_1LF1LD_1LG0LF_1LA0RG` |

Write $t_0=2\uparrow\uparrow(2\uparrow\uparrow 5)$ and
$t_{i+1}=f_\omega(t_i)$ with the [hierarchy used throughout BB7](../LEVELS.md).
In the calculation below we write these functions with an uppercase F.
For score S and elapsed steps N the bounds are

| Starts | Score and time | Result |
|---|---|---|
| B, C, E | t₇ < S ≤ N < t₈ | Equal scores. B and E tie in time. C finishes one step earlier. |
| F | t₅ < S ≤ N < t₆ | Halts on a different path. |

These inequalities hold with or without the last `1RZ` write,
which adds one to both time and score. Even the F score exceeds the
[running time of both Hokanson machines](../LEVELS.md#hokanson-running-time).
[G12](../verify_g12/README.md) exceeds t₃₀ in score. The remaining starts on 0LE
are short or infinite. A and D reach the missing rule after zero or
one move. [G runs forever](#the-g-start).

## How to check the result

From this directory, with Python 3.11 and Node.js 22 on PATH, run

```sh
python3 -B le.py
```

No packages, network access or holdout files are needed. Keep Python
assertions enabled. [le.py](le.py) checks the seven blank starts and
elementary paths. [le_front.js](le_front.js) checks the symbolic
runs, including the families of moves used for arbitrary lengths.
Each run is done twice, using different loop choices and keeping
different portions of long words explicit. The two replays must agree
on every represented run of bits, including the portions restored
from compressed intervals.

| Starts | Last call | Folds after entry | Powers exposed | Doubling sequences |
|---|---:|---:|---:|---:|
| B, C, E | 104 | 27 | 47 | 3 |
| F | 52 | 16 | 26 | 2 |

The last line should be

```text
Both replays agree, including all represented runs and the final active suffix.
```

The transfer inductions, power spacing, summation of the repeating
patterns and growth estimates in this note are mathematical arguments
for review. No shortened-tape experiment is used to infer a halt.

## Coordinates

Use the symbols and functions in [TRANSFERS](../TRANSFERS.md),
including Bⱼ, fⱼ and R. The finite paths on which those inductions
depend are checked on this exact graph by `core(t)`. Here X = 10,
Y = 00, Z = 110, P = XZ, W = ZZ, U = XX0. Write

    L D(h,S,r) = L X^h W (X^s₁ W) … (X^sⱼ W) X^r F.

There are blanks outside, and F scans the first blank on the right.
In local formulas B scans the bit immediately to its left.
Use z = 1 if r = 0, and z = 0 if r is positive odd. When z = 0,
let V be S followed by r+1. When z = 1, let V be S. Thus j always
counts interior entries. The proof uses even positive exponents
for the entries, all at least four except where an initial two
is explicitly allowed.

Let one left move take L B to M F. The transfer rules give the
following ways of changing the other part of the tape.

* With positive even h use h−2. If z = 0, add one to j, leave V
  alone and take z = 1. If z = 1, append 4 to V, keep j fixed
  and take z = 0.
* With odd h and z = 0 use h−1 and V ← fⱼ(V).
* With odd h and z = 1 use a−1 where a is the first entry, append Y
  to M, and use f_(j−1) iterated h+1 times on the remaining entries
  followed by 4. Decrease j by one and use z = 0.

One can absorb trailing X's into h. A fold moves X^h W to the left
word and uses the next entry as h, decreasing j by one. This is
simply a different parsing of the tape.

Two useful consequences are used repeatedly. First, if h is odd
and at least three, borrow one X from it and use UX B → 0 XXX F.
The even transfer restores h and replaces U by 0. This may be used
floor(m/2) times on X^m 0. Second, with h odd and positive tail,
each XY B → YX F consumes one X on the left while restoring h.
For z = 1, h at least three, and a suffix of at least five zeros,
use 00000 B → P F, giving an odd reset, then PY B → UX F, then
the borrowed X move on U. The net effect consumes four zeros,
preserves j and z, sets h to a−1 and replaces V by f_(j−1) iterated
h_old+2 times on the old tail of V followed by 4. This is the R4
group used in the checker. After many groups the exposed h is the
first output of the penultimate group minus one.

## Two boundary calculations

Writing Oᵢ = 0 Z^(i−1) 1110 gives P Z^(i−1) B → B Oᵢ. The
individual cases used are checked literally. X B → B X, and on
a blank left end B returns P F. An even run of X or any number
of P's is restored in F. Consequently a word of XX's and P's
gains one P on the left per complete move.

If such a word ends in P and h = 0, fold W into it. The terminal PW
maps to O₃ on the way left, and F O₃ gives U XXX F. If the first
entry was a, the even transfer leaves U with exponent a+1. The
borrowed X move on U restores the old j and z. The left word now
has an extra leading P and a terminal 0 in place of its last P.

For the other calculation, the three literal paths

    P 0 B → (01)^3 D       D X → 01 D       1 D 0 → B 01

give, for p≥1,

    P^p 0 B X^k 0 → 0 B X^(k+2p) 0 1^p.

Indeed (01)^m 0 equals 0 X^m. Bring B back across those X's and
repeat for each P. The prefix 0 B on a blank left side gives P F.
For h odd, first send B across X^h W to get B X^(h−1) O₂. Then
apply the displayed identity. On the return use F 01 → X F and

    F 1^m 0 → 1 0^(m−2) X F     (m≥2),

which follows from F 1 → 1 G, G 1 → 0 G, G X → X F. The two
possible images of P^p 0 X^h W are

    p = 1    P X^(h+1) P XX
    p ≥ 2    P X^(h+2p+1) 0^(p−2) XXX.

Fold before using the image. With next entry a the new head count is
a for the first case and a+1 for the second. The tail toggles
and j decreases by the old z. We call this the P0 calculation.

## The common C, E and B entry

C reaches the following at step 4,550. B and E reach it at 4,551.
Here T on the tape denotes the evaluator of TRANSFERS.

    P X^13 Y X^6 Y T(4,[(4,4),(4,4),(4,4)],12)

The initial evaluation gives h = 3 and f₃(4,4,4,4). Six XY moves
and one XYY → W give P X^12 W with h = 2 and vector

    (B,C,D,E) = f₃^[8](4,4,4,4).

Here B through E are numbers. Reparse at the first W, giving
P with h = 12 and vector (2,B,C,D,E). Six even moves give P^7
with h = 0, j = 7, z = 0, vector (2,B,C,D,E,4,4,4). Fold and
borrow on U as above. Now P^7 0 has h = 3, z = 0. The P0
calculation gives P X^18 0^5 with h = B+1, z = 1, j = 7. The
five-zero reset and PY move leave P X^18 U with h = C−1, z = 0,
j = 6 and

    (a,b,c,d,e,f,g) = f₆^[B+3](D,E,4,4,4,4,4).

Ten borrowed X moves leave P 0 at h = C−1, j = 11, z = 0.
The P0 calculation now gives P X^C P with h = a, j = 11, z = 1.
The a/2 even passes are odd in number. Fold at the terminal P,
then use C/2+1 borrowed X moves including the one on U. This last
count is even. The result is P^p 0 with h = b+1 and z = 1. Apply
the P0 calculation once more. At the entry to `init("CE")` we have

    p = a/2 + 2
    L = P X^(b+2p+2) 0^(p−2)
    h = c+1,   j = 10 + (a−2)/4 + (C+2)/4,   z = 0.

The front of V is (d,e,f). A single f call copies e minus two
to the front. This is the only one of those powers later exposed.
The initial power names H₁ through H₄ give
C = H₁−10, a = H₂−18, b = H₃−16 and c = H₄−14. These offsets
are justified below.

## The F entry

For this paragraph use fresh variables. The entry at step 4,584 is

    P X^26 000 P X^5 Y T(4,[(4,4),(4,4)],12).

Evaluate, do five XY moves, then one PY move. This leaves
P X^26 000 U, h = 3, z = 0 and (A,B,C) = f₂^\[7](4,4,4).
Borrow X. Now z = 1 and j = 3. Use XYY → W for a reset and
XWY → P X0 X for the next positive transfer. This gives
P X^24 P X0 with h = A−1 and

    (D,E,F) = f₂^[5](B,C,4).

Use P X0 B → X^4 G followed by G X → X F. The borrowed X,
even pass and absorption of all trailing X's give a single P
with h = A+25 and z = 1, j = 3. The reset and a PY move give
P U with h = D−1, j = 2, z = 0 and

    (g,e,f) = f₂^[A+27](E,F,4).

Borrow on U and use the P0 calculation on the resulting P 0.
Now P X^D P has h = g, j = 2 and z = 0. Do g/2 even moves.
Fold at the last P and do D/2+1 borrowed X moves in total.
The resulting P^p 0 has h = e+1, z = 0 with

    p = g/2 + 2,    J = (g+2)/4 + (D+2)/4,    j = J+1.

The P0 calculation gives P X^N 0^(g/2) at h = f+1, j = J+1,
z = 1, with all remaining entries four and N = e+g+6. Here
D = H₁−10, g = H₂−10 and e = H₃−8. In particular J is even,
N divisible by four and g/2 congruent to three modulo four.

Run the four-zero groups until three zeros remain. There are
more than five groups. Say the resulting h is a−1 and b is
the first vector entry. X000 → X0X gives a reset to b−1.
Apply XY → YX and X000 → X0X as positive transfers. Each
restores b−1, and we now have P X^N 0 and j = J with z = 0.
Call the current first entry c. Both b and c are first outputs
of repeated f_J calls. They have the form

    b = H₄−2J−6,     c = H₅−2J−6.

After N/2 borrowed X moves and the P0 calculation the word
is P X^b P with h = c and z = 1. Do c/2 even moves. That
count is odd. This gives the entry to `init("F")`.

    L = P^(1+c/2) X^b P
    h = 0,   j = J + N/4 + (c−2)/4,   z = 0.

The inherited entries still at the front begin at the second
coordinate of the vector from which c came.

## Why the powers can be compared

The following facts allow exact arithmetic on unevaluated counters.

Index entries from zero. Put E₀(t) = 40·2^t−8. The evaluator in
TRANSFERS gives

    f₂(a,b,c) = (b−2, E₀^[a/2+1](c), E₀^[a/2+1](2)+2).

For j≥3 the first output of fⱼ is x₁−2. The remaining outputs
are the result of at least three f_(j−1) calls, an odd number,
on the lower R. The second output of fⱼ is therefore the
previous second output at the lower level minus two. Following
this down to level two shows that the second output at level j is

    H − 2j − 4,    H = 40·2^v.

Going down one level and one coordinate at a time gives
H−2j−6+2i for the later coordinates i used here. For i = 0
it holds after at least two applications. A single application
instead copies the preceding second entry minus two, with its
original level. The checker keeps this distinction. The first
entry used by a fold or reset is deleted from the stored list.
Padding with 4 on the far right cannot change that list. The
checker fails if an unstored coordinate is needed. At j≥10 only
the first seven output positions are represented.

The powers used have exponents ending in at least 205 iterations
of E₀. At level three the underlying f₂ for the second output
is at least the second f₂ in its group. The first coordinate of
its input is a previous second minus two. Even the initial lower
R₂ has second coordinate E₀^\[x₂/2+1](4), with x₂≥4. So the
iteration count in that f₂ exceeds 206. This argument also applies
whenever we descend from a later coordinate to a second coordinate
at level three or higher. The last exposed coordinate of the initial
f₆ vector is the fifth, descending to the second at level three.
For D, g and e in the F calculation use the displayed f₂ formula
directly. Their iterations all start with an enormous first input.
In more detail, in the initial seven calls from (4,4,4), after two
calls the first is E₀^\[3](4)−2 and all three coordinates exceed
1,000. The lower margin from TRANSFERS ensures they stay large.
When (B,C,4) or (E,F,4) is used next, the first two inputs exceed
1,000 and this property is preserved.

Consequently every H has the same residue modulo 2^480 · 3^160 · 5^200.
A few E₀ calls give exponents larger than 480 and divisible by four.
Each subsequent iteration stabilizes at least one more digit
modulo three and five by Euler's theorem. In detail, to raise two
to a power modulo 3^k or 5^k, use the exponent modulo
2·3^(k−1) or 4·5^(k−1). The multiple of 2^480 in H is automatic.
The function `stable` computes this common residue by iteration
and checks it is fixed. At every division and remainder the code
checks that the requested modulus times the current denominator
divides the available modulus.

### Why terms cannot change order

We use a stronger separation than the linear calculations alone need.
Write Hᵢ = 40·2^eᵢ. Then

    e₁ > 10^1000,     e_(i+1) > 2^(10^9 eᵢ).

Here are details. In the inequalities below, being separated means
that the larger entry is greater than E₀ iterated four times on the
smaller. One more spare iteration can be used throughout the initial
comparisons. It suffices to order the positions that may be exposed.

* For f₂ the second output exceeds the third whenever the third
  input is at least four. After two f₂ calls on (a,b,c) with
  b≥c≥4 and b≥1000, put k=a/2+1. The first is E₀^\[k](c)−2
  and the second is E₀^\[b/2](E₀^\[k](2)+2). The latter exceeds
  E₀^\[k](E₀^\[b/2](2)). Even E₀^\[b/2−5](2) exceeds b, since
  E₀ at least doubles its argument. This proves separation of
  the first two outputs. These hypotheses hold on the initial
  lower R₂ and are preserved. On the initial (4,4,4) they hold
  after one call.
* At j≥3 the second output from x is at least B_(j−1)(x₂).
  Indeed the lower R has second coordinate at least that value
  plus two. Its first f_(j−1) call puts that bound at the front,
  and every two more calls raise the first by at least an
  application of B_(j−1), by TRANSFERS.
* Induct on j. For one call, positions 1 through j−1 are
  separated in increasing order. These are positions 0 through
  j−2 of the lower vector after at least three calls. This uses
  the preceding f₂ calculation for the base j=3. For two or
  more calls, add position 0 to the ordering. The new first is
  x₁−2 and the new second dominates x₂, already separated from
  x₁ by the preceding call. This closes the induction.

For a single call at a high level with an inherited separated
triple the same comparison works immediately. The new first is
the old second minus two. The second is at least B_(j−1)(x₂),
larger than x₂. A deletion preserves separation. At a reset there
are at least three inherited positions by the check on the front
list. If the deleted first was a, the next two exceed a by the
stated margin. Any group of at least two calls on this tail has
first entry at least Bⱼ of its input first for even count, or
at least Bⱼ of its input second minus two for odd count ≥3.
This follows by applying the two-call bound to the first entry.
In particular the new front exceeds E₀^\[4](a). The argument
also works successively inside the four-zero groups, where
suppressed heads are never needed for a residue. In a multiple
XY group there is no deletion and the first after two calls is
at least Bⱼ of the original first. The unused padding on the
right never replaces any of the three front entries in these tests.

For the initial exposures, the common entry has D separated
above C by the f₃ calculation. Two f₆ calls give first at least
B₆(D). After three it is at least B₆(E−2). Further pairs
preserve these bounds. In F, E is separated above D and the same
argument for f₂ on (E,F,4) applies to even counts. For odd counts
the first after three is the second after two minus two, separated
above E by the explicit f₂ formula or the third coordinate of the
first output. More explicitly, after three the first equals
E₀^\[F/2](E₀^\[E/2+1](2)+2)−2. The next power e in the F entry
comes from the same vector as g and is separated above g.

To start the groups at level J in F, write (a,b,c) for the last
input producing (g,e,f). Then b=g+2 is separated above a, and
c≤b. Hence e=E₀^\[a/2+1](c)&lt;B₂(g)=E₀^\[g/2](6)−2. The first
floor(g/4) iterations from six already exceed g+2, leaving more
than a/2+2. As J≥g/4, the first of the three iterations in
B_J(2)=B_(J−2)^\[3](6)−4 already exceeds g. The next exceeds
B₂(g). The third gives the required separation. This uses
Bᵢ(6)≥8i and monotonicity in i for even arguments ≥6, proved
from Bᵢ(t)≥8t in [the transfer proof](../TRANSFERS.md). The first
all-four inputs cause no difficulty, since two calls at J already
give a first entry ≥B_J(2).

Every exposed coordinate with generating level j is at least
Bⱼ(2)−2, including a first produced by copying the preceding
second minus two. Its H differs by at most 2j+6 and is less
than twice the coordinate. These observations, the initial size
bounds and the four exponential iterations between exposed entries
give the displayed inequalities on the eᵢ. For example, if x≥1000
then E₀^\[3](x) exceeds (2x)^1,000,000,000. The last iteration
still has that much room in the exponent. In the copied-first
case H is the same power as for the second before copying.
Only one of the two positions is exposed. No additional power is
inserted between such entries.

### The sign and divisibility tests

Counters are integer sums over a positive common denominator,
with monomials

    2^(Σ mᵢ eᵢ) · ∏ eᵢ^dᵢ .

The exponent coefficients may be negative. A nonempty exponent
has positive last coefficient. The total polynomial degree is
at most 12 and each |mᵢ| < 100,000, with indices at most 50.
An exponent or a product of powers with degree zero is allowed.
All terms can be reduced modulo the common modulus above, since
eᵢ is congruent to the common H residue minus eight. A nonzero
exponential term has exponent above 480, so its 2-primary part
is zero. The odd parts follow by Euler's theorem as before.

Compare the monomials lexicographically from large indices down,
first comparing mᵢ, then dᵢ. At a first difference i, lower
indices can change the ratio by less than 2^(10^8 e_(i−1)),
by the bounds on degree and coefficients. For i=1 their factor is
one. A unit discrepancy in dᵢ therefore decides the comparison,
and a unit in mᵢ even covers the factor eᵢ^12. In either case
the larger monomial exceeds 10^400 times the smaller. In each
sign test the code requires the sum of the absolute coefficients
before the last to be less than 10^400 times the last coefficient
in absolute value. This proves the sign, including the criterion
that exact equality requires coefficient equality.

## Checking the long left moves

The JS program only records powers of the bit words X, P, Z, 0 and 1.
Reading the word backwards in state B, it removes X's and blocks
P Z^(i−1), leaving X's and Oᵢ for the return trip. For the P0
calculation it uses the derived rule above and continues in B on
the resulting shorter left word. Other turns use a direct execution
on at most the last 16 bits. This calculation must stay in the
known region, unless the remainder to the left is actually blank.
The return across the saved part uses the F and G paths checked
by `primitive` and `band`. If the left word ends its computation
in G one may borrow X from the front of D. When necessary the
checker folds W and tries again from the original configuration.
An interior stretch made from XX and P beginning and ending with P
can be left intact in a B traversal followed by its F traversal.
For any incompatible traversal the necessary end is unpacked first.

More precisely the P0 rule above leaves X^k 0 1^p Z^(i−1) 1110
on the right, with the 2p extra X's included in k. If the left
part exits in G, use one X and decrement k. With even k, traverse
X^k 01 and then the remaining initial run of ones. With odd k,
traverse X^(k−1), then X0 giving Z and then the initial run of
ones. Use F Z → Z F and F 1110 → XX F for the rest. The identity
F 1^m 0 above supplies the arbitrarily long part. These are the
branches in `move`. A D return when the next symbol is unknown is
only a request to fold more of the original tape and retry.
An actual G exit needs one X on the right. If this would leave
a zero head the code folds first, so the transfer is always
applied to a positive head.

The code tries to speed up blocks of even transfers. A repeated
shape is only a proposal. The checker requires every run length
to change over a period by an even constant, then obtains the
proposed count by exact division with remainder. It checks all
the proposed copies of the period together. Run lengths inside
one move are affine in the index of the copy. Their parity
is fixed and all tests of positivity, equality or comparison
with a constant must be uniform over the two endpoints. If a
branch needs a literal run length the length must be fixed or
only the required fixed number of bits is taken. No division
is performed on the varying index. The final word has to match
the claimed shifted word at both endpoints. This proves the
period by induction. A completely passive prefix just acquires
as many P's as the number of remaining even moves.

The computation runs with two different shape cutoffs. The fixed
cutoff determines which proposed loops are tried. Each accepted
loop is checked independently. Before the main replay a separate
differential test checks all 9,840 nonempty words of up to eight
letters over X, P and 0 against the literal machine.

## The two simultaneous changes

Ordinary even passes can make a prefix grow repeatedly while other
parts of the same word shrink. The crossing matters. Replacing
powers by finite numbers with the correct last few digits can make
these changes meet at the wrong point.

### One doubling

Use the abbreviations

    H(Q) = P X^(20Q−34) 0^(5Q−38)
    A(Q) = X^6 P X^20 P^(Q−15).

Here H(Q) denotes a word, distinct from a numbered power Hᵢ.
Assume Q≥100. On a blank left side, 31Q−7 ordinary left moves
send H(Q) to H(2Q) A(Q). If preceded by a run of zeros they
consume 50Q−18 zeros instead, assuming at least five remain.

1. Set M=20Q−34. After Q−8 moves the trailing zeros have become
   00 P^(Q−8). Each group of five gives one P. In M further
   moves, the M X's cross the 00 in pairs. In two passes
   XX 00 P X^(2v) becomes 00 P X^(2v+2). This is checked in
   `growingChecks` including v=0 and the small left runs.
   The result is P 00 P X^M P^(Q−9).
2. Ten moves give P X^(M+15) P^(Q−10). In the version with
   leading zeros this also takes 18 of them.
3. Put d=10Q−10 so M+15=2d+1. An odd X-run of length m≥3
   followed by P X^r with r even, possibly zero, loses two X's
   to that right run in one pass. Indeed on the way back F on
   X^(m−1) is restored, X O₁ becomes Z XX, and the preceding
   X and Z give P. The same calculation works on several such
   disjoint portions on each pass. The left end adds one P on
   each move, from the blank end or by using five preceding zeros.
   After d moves the word is P^(d+1) X P X^(2d) P^(Q−11).
4. Another 35 moves finish the doubling, taking 14 more preceding
   zeros when present. The total debit is 18+5d+14.

The ten and 35 move claims are checked on affine words for both
parities of Q by `growingChecks`. The last block of 35 starts
with at least 19 zeros in the anchored case. When it starts with
19 through 23 this is the final doubling of many, so Q is even.
The verifier treats these small supplies separately. For all
these checks the fixed left marker is a fence. A traversal that
would need to cross it fails the check. Every affine branch
must work for all nonnegative parameters by coefficient signs
and fixed parity.

### How many doublings fit

For K doublings let Q′=2^K Q. Sum the costs exactly.

    Ordinary passes         31(Q′−Q) − 7K
    Leading zeros if used   50(Q′−Q) − 18K

On the right we allow passive words and the disjoint shifts
X^m P X^r above. An odd m provides (m−1)/2 passes. Take the
minimum over these budgets and the remaining even passes. Also
respect the separate zero budget when present. The top powers of
the counters suggest K=Σ mᵢ eᵢ + c. Multiplication by 2^K is
exact on the monomials. The program checks both the inequality
for K and the opposite inequality for K+1 on the limiting budget.
It also verifies all remaining lengths.

The crossings used by the runs are as follows. The first entry
in each run is on the blank end. All subsequent entries use zeros.

| Run | Call | K | Odd runs on right |
|---|---:|---|---:|
| F | 15 | e₁₀ − e₉ − 3 | 1 |
| F | 52 | e₉ − 144 | 5 |
| C and E | 86 | e₃₉ − e₃₆ − 3 | 1 |
| C and E | 104 | e₈ − 72 | 3 |
| C and E | 104 | e₈ − 69 | 4 |

The resulting word includes A(2^(K−1)Q) through A(Q) in descending
order. Each is passive. The two replays keep different numbers at
the ends explicit and set aside a middle stretch of length 4b.
The first X^6 of that stretch stays visible so that the hidden
word begins and ends with P.

### When a hidden stretch is reached from the right

The result just described eventually needs to interact with a
zero on its right. This is a second calculation, progressing
through A(Q), A(2Q), … at increasing Q. At an individual step write
p=floor(Q/5), v=u+2Q. Use four possible words to the right of
A(Q), before a further word R.

    a(u)    = 0 X^u P X P X^24
    b(u,r)  = 0 X^u P X^4 P^r
    c(u,r)  = 0 X^u P X^26 P^r
    d(u,r)  = 0 X^u P^r

Here u≥100 and even except in d, where it is odd. Use p≥420,
r≥50. The next word is followed by the indicated addition, then
R after its independent shifts. The digit in the first column
is the remainder of Q modulo five.

| Input | Passes | Next word | Addition |
|---|---:|---|---|
| a4 | p+11 | a(v−28) | P^(p−2) X^26 |
| a3 | p+12 | b(v,p−4) | X^26 |
| b1 | p+23 | b(v,p−10) | X^24 P^(r−3) |
| b2 | p+22 | a(v−28) | P^(p−8) X^24 P^(r−3) |
| c2 | p+148 | d(v+3,p−53) | X^170 P^(r−8) |
| d4 | p+v−8 | b(v+1,p−7) | X^2 P X^6 P^(r−3) |
| b3 | p+23 | c(v−26,p−8) | X^24 P^(r−3) |
| c1 | p+147 | c(v−26,p−53) | X^170 P^(r−8) |
| a0 | p+11 | c(v−26,p−3) | X^26 |
| c0 | p+146 | a(v−28) | P^(p−53) X^170 P^(r−8) |

`caseSweep` proves every row for the four parity choices of p
and r with independent nonnegative affine parameters. It follows
200 moves, consumes p−300 groups of five zeros before a passive
part, and follows the fixed remaining moves. In d4 there are also
113 moves and v−101 X crossings after the zero groups. These
crossings have even count and use the two-pass rule above. The
final word and the total number of passes in these formulas are
coefficient identities. R may contain passive words and the
independent odd shifts with sufficient length. Each traversal of
the prefix exits in F, so a decomposition at this boundary is
valid even when neighboring X runs are later combined.

Let q be the first hidden Q, q′=16^b q, and Δ=q′−q. The four
possible repeating sequences are

| Start | Rows in order | Total passes | Increase in u |
|---|---|---|---|
| a4 | a4, a3, b1, b2 | Δ/5 + 66b | 2Δ − 56b |
| c2 | c2, d4, b3, c1 | b(u−2q+311) + 11Δ/15 − 24b(b−1) | 2Δ − 48b |
| a0 | (a0, c0) twice | Δ/5 + 314b | 2Δ − 108b |
| c0 | (c0, a0) twice | Δ/5 + 314b | 2Δ − 108b |

For example, one cycle starting at c2 takes u+9Q+311 passes,
increases u by 30Q−48 and replaces Q by 16Q. At cycle i this
gives uᵢ=u+2(16^i q−q)−48i. Summing produces the second row.
For the zero residue the pair takes 3Q/5+157 passes, increases u
by 6Q−54 and multiplies Q by four. All new parameters meet the
same lower bounds and parity conditions. The program verifies
there are enough remaining passes, and `passSuffix` verifies
that the odd shifts in R can be continued for the entire sum.

To check the words remaining after all these moves, prepend
the additions in chronological order. In the c cases leave
eight P's in the active word and charge the rest of that run
to the newly created passive part. Leave P^(r−8) at the old
right end. Thus, putting pᵢ=floor(2^i Q/5), a single four-row
cycle leaves the following passive portion, or a single pair
for the last two cases.

    a4  P^(p₃−8) X^24 P^(p₂−13) X^24 P^(p₁−7) X^26 P^(p₀−2) X^26
    c2  P^(p₃−61) X^170 P^(p₂−16) X^24 P^(p₁−10) X² P X⁶ P^(p₀−56) X^170
    a0  P^(p₁−53) X^170 P^(p₀−11) X^26
    c0  P^(p₁−11) X^26 P^(p₀−53) X^170

These are `fbar`, `cbar`, `abar`, and `zbar`. The cycles go on
the tape in decreasing order of Q. The last X-run remains
explicit at the right boundary. The still hidden middle begins
and ends with P. If this middle is approached again, `closer`
restores one more group on demand. At the right edge that means
inserting the terminal X-run of the preceding group, then the
restored group minus its own last X-run. There are always many
more groups left than the verifier has opened. It checks the
count before each expansion. The two final replays align their
remaining hidden intervals by expanding to the intersection and
compare every represented run and boundary.

## The halt

Counting calls of `next` after the two entries above, F halts
on call 52, after 16 further folds. The shared run halts on
call 104, after 27 further folds. Both occur during even passes.
Immediately after stripping X and P blocks from the right in B,
the active end in F is X^967570367 0 Z, and in the shared run
it is X 0 Z. In either case the final five bits are 00110 with
B scanning the rightmost zero. The successive states are

    B0 → C1 → B1 → D0 → A0.

The missing transition is reached after four further moves.
In particular this does not use a prediction about the behavior
of a later group. The last positive transfer is at call 51 or
103, respectively. Its second output remains in the tape. Even
passes leave those entries undiminished and the final sweep in
B changes X^s W to X^(s−1) O₂. This still contains at least s
ones. No erasure late in the run invalidates the score bound.

## Score lower bounds

Use F₀(x) = x+1, F_(i+1)(x) = Fᵢ^\[x](x), Fω(x) = Fₓ(x).
Let t₀ = 2 ↑↑ (2 ↑↑ 5) and t_(i+1) = Fω(tᵢ). In each run H₂
exceeds 100 t₀.

* In the common entry the first coordinate a after multiple
  applications of f₆ exceeds B₆(2)−2. From TRANSFERS,
  B₆(2) > 4 F₄(4). Since F₂(n) = n·2^n we have F₃(4) >
  2 ↑↑ 6 and F₃(F₃(4)) > 2 ↑↑ (2 ↑↑ 6). This is more
  than enough for the claim.
* In F, the margin after seven f₂ applications from (4,4,4)
  gives A≥B₂^\[3](2) > 4·(2 ↑↑ 5). For example B₂(2)=2550
  and B₂(2550)=E₀^\[1275](6)−2. Thus the (A+27) applications
  giving g raise the initial margin of at least two by more
  than 2·(2 ↑↑ 5) iterations of B₂. Each iteration more than
  exponentiates its input in base two.

The checker uses the following chains. Indices refer to the
powers introduced at initialization and then in exposure order,
including exposures caused by a reset.

| Starts | Power indices | Last checked positive transfer |
|---|---|---:|
| C, E, B | 2, 6, 10, 13, 20, 31, 39 | 103 |
| F | 2, 5, 9, 16, 22 | 51 |

For each successive index the checker verifies that its generating
level j is greater than one eighth of the preceding power. It also
verifies that the last positive transfer is above one eighth of
the final power in the chain. If the preceding power is above
100 tᵢ then j−2 > tᵢ+1. The second-output bound and
Bⱼ(2) > 4 Fω(j−2) give a power above 100 t_(i+1).
Here Fω(n+1) exceeds 100 Fω(n) at these inputs since two
iterations of Fₙ from n+1 already suffice. The final positive
transfer produces a second entry above the target. Each X
contributes a one to the actual tape. The terminal calculation
shows these lower bounds hold at halt. They give S>t₅ on F and
S>t₇ on C, E and B. Since t₁>F₉(100), even t₄ exceeds the
[upper bound on both Hokanson running times](../LEVELS.md#hokanson-running-time).

## Time upper bounds

Only a few increases of the **level of an evaluator** matter here.
An even pass can increase j each time, but if no evaluator uses
the larger j then this growth incurs no additional Fω in the
bound. Some apparently new levels come from entries stored several
calls earlier.

### An upper bound for one stage

Suppose at the start of a stage x≥t₀, with elapsed time, visited
span, all stored entries and counters each below x/1000. Suppose
all f and R calls in this stage have level at most L≤x/2. A stage
consists of fewer than 1000 of the following operations.

* A single ordinary transfer or reparse, one group of borrowed X
  moves or the even passes of one call of `next`.
* One positive transfer, one group of XY transfers, one reset or
  one R4 group repeated up to exhaustion of the indicated zeros.
* One of the initial T evaluations or a string of f calls in the
  two entry calculations, with count bounded by a current counter
  plus 100.

Then the corresponding bounds hold with Fω(x) in place of x.
Here are details including a time allowance, since output size
alone would not bound time.

Use an auxiliary budget M≥10^10 that is at least 16 times each
input size, including elapsed time and represented word length.
One R or f call at level j, with its numerical inputs below M/8,
has all its recursively computed numbers below F_(j+3)(M)/8.
At zero this covers the linear formulas. At a positive level,
the recursive definition uses the lower R and at most u+1
f calls one level down, with u≤M/8. Iterate the preceding
budget bound after each. Fewer than M iterations suffice. Copying
an old entry, subtracting two, or inserting a 4 respects the
budget. This proves the estimate also for intermediate arguments.

Now one string of at most M/8+100 calls at levels ≤L fits
F_(L+4)(M). A reset uses just such a string. An R4 calculation
can use an updated counter to set the length of the next string,
but the number of strings is bounded by the original zero count.
Apply the string estimate with the new budget each time.
Thus Z=F_(L+5)(M) bounds every numerical argument and repetition
count of one operation. The unused margin between 1/16 and 1/8
covers the initial small offsets. The total number of even passes
or borrowed X moves in a single operation is bounded by the
incoming word length plus its head count. For this bound each
even pass in a compressed doubling or sweep counts separately.

For a loose transition count, expand one operation into its tree
of R and f evaluations with the outer repetitions. There are at
most Z² top-level calls, at most Z+2 children per call and at
most Z+2 levels, thus fewer than (4Z)^(Z+8) nodes including the
outer operations. At each node the moves outside its child
evaluations are just the sweeps in TRANSFERS and the local turns.
In the odd positive transformation each reduction of the pair
count uses two sweeps, then the empty case uses at most 2Z+10
to cross its last Y. During evaluation there is one such
transformation per lower f call and a bounded number of boundary
moves per child. The reset and R4 descriptions add at most three
ordinary moves per outer group. Even allowing Z² repetitions at
the root, fewer than 1000(Z+10)^4 sweeps per node suffice.

Each level has at most 2Z+10 blocks or pairs of exponents at
most 4Z+20, including the temporary tail 2r+6. The pending levels
therefore need less than 10^4(Z+10)^3 bits in total. The left
word entering the operation is covered by M. A left move can
extend it past its left boundary only in its single base turn,
by at most 4000 bits. Outside the evaluator there are at most
Z²+10 such turns and each can also supply at most a bounded
number of bits at the right blank end. Inside a T evaluation
nothing left of its input is touched. In particular 10^6(Z+10)^4
bits more than cover the word in a sweep, with all saved pieces.
A sweep on length w costs less than 10^6(w+10)^4 steps. The
literal arcs have bounded cost, and in the P0 formula each P can
require a return across the remaining X's. Even counting a
whole traversal per P, including recursive uses on shorter
prefixes, gives this allowance.

Multiplying these upper estimates, then allowing for the incoming
time and span, still gives less than 2^(Z^4) steps and cells.
Since F₃(Z)>2^(Z^4) with a large spare factor, F_(L+6)(M) is
a new auxiliary budget including the factor 16. It has M
iterations available and only two are needed. This also covers
the named H powers, which are less than twice the represented
coordinate. Each fixed prelude split or short transfer can also be
treated as its own operation. Start with M=x and use this estimate once per
operation. The whole stage, including the factor 1000 for the
next stage, fits F_(L+7)(x)≤Fω(x).

### Which caps apply

The prelude through f₆ in the common entry, or through the
formation of (g,e,f) and the word with head f+1 in F, costs one
stage at level at most six. The initial few thousand steps are
already covered by t₀/1000. In the F run the remaining entry
calculation costs one more stage at level J&lt;t₁/2. Its R4 groups
keep that same evaluator level. These are exactly the operations
listed above, with fewer than 100 even if all short fixed groups
in each entry are counted individually.

In the subsequent calculation the final even passes through the
halt belong to the last stage. For each row of the following
table, all evaluator levels through the indicated call and after
the preceding row for that run are less than the displayed H.
The last column gives the call that produced the underlying
entry. A copy retains its original production time.

| Run | Last evaluator call | Level cap | Produced at |
|---|---:|---:|---:|
| F | 9 | H₇ | entry |
| F | 26 | H₁₁ | 9 |
| F | 41 | H₁₆ | 21 |
| F | 51 | H₂₄ | 41 |
| C and E | 6 | H₄ | entry |
| C and E | 16 | H₈ | 6 |
| C and E | 32 | H₁₀ | 11 |
| C and E | 55 | H₁₇ | 27 |
| C and E | 76 | H₂₉ | 55 |
| C and E | 85 | H₃₆ | 71 |
| C and E | 103 | H₄₂ | 85 |

`bounds` checks the actual level of every positive transfer, reset,
R4 and XY group against its row. It also checks that the entry
used for the cap already existed at the start of the stage.
Thus the cap is at most twice an earlier coordinate, hence less
than x/2. Fold and even-pass calls between two rows need no such
cap. There are 52 or 104 calls, with at most one compressed pass,
one fold and one subsequent transfer needed per call on these
traces. All stages are well within the operation bound. Adding
the entry stages gives six stages for F and eight for C and E.
This proves the time bounds in the first table.

### Consecutive integer bounds

It is also possible to place the two runs between consecutive
integer inputs to F_(ω+1)(r) = Fω^\[r](r). The only refinement
needed is to the prelude, before the first variable-level group.

Use M≥10^8. With the same one-eighth input convention as above
a single R or f call at a fixed level j≥1 fits F_(j+1)(M) for
the **numerical arguments alone**. A level zero operation uses at
most three applications of F₁, since the largest formula is
2x+6. At j=1 even 3(M/8+2) applications of F₁ fit within M,
so the claim holds at j=1. At higher levels use M/8+2 calls of
the bound for the previous level. A whole string of at most
M/8+100 calls at level j thus fits F_(j+2)(M). This argument
keeps all resulting numerical values within one eighth of the
new budget, leaving room to add 4 or to reserve extra factors
between strings. One further F₄ iteration after each string is
more than enough for the elapsed time and tape bound, by the
elementary estimate above with the improved numerical budget
as Z. The same F₄ allowance covers each elementary operation
or group of ordinary even moves.

In F all prelude levels are at most two. Starting at 10^8 the
whole prelude therefore needs fewer than 1000 F₄ iterations,
below F₅(10^8). Since F₅(6)>10^8, F₆(6) gives the stage bound
with more than the required factor 1000. In the shared entry
all levels before the f₆ string are at most three, requiring
fewer than 1000 F₅ iterations from 10^8. This fits F₇(8) as
F₆(8)>10^8. The single string of f₆ calls fits the next F₇
iteration. Only the time allowance and elementary operations
remain. A third F₇ iteration suffices, leaving five more in
F₈(8). Both initial bounds exceed t₀.

Consequently one can start the remaining five stages at Fω(6)
or the remaining seven at Fω(8). This gives

    F_(ω+1)(5) < S_F ≤ N_F < F_(ω+1)(6)
    F_(ω+1)(7) < S_C ≤ N_C < F_(ω+1)(8)

and the second pair also holds for E and B.

## The G start

At step 1,921 the literal check gives P X^13 Y T(6,[(4,4)],12).
Evaluate this one pair by the rule in [TRANSFERS](../TRANSFERS.md).

The entry has prefix P X^13 Y, exponent 5, one interior entry and positive tail. Thirteen XY moves and one PY move give U with exponent 5. The original vector is (2,634) and the f₁ rule sends (a,b) to (b−2,40·2^a−6). After fourteen moves the first entry is at least 4.

Take U on a blank left side with positive tail, j=1, odd h≥3 and vector (a,b) with a,b≥4. Borrow X. The return on UX gives 0 XXX, so we have a bare odd exponent h, j=2 and zero tail. The odd reset on the blank prefix gives PY with exponent a−1, j=1, positive tail. One PY move restores U with that odd exponent. This uses h+1 applications of f₁ to (b,4) followed by one more. Two or more calls suffice for the first entry to be at least 4 and the second at least 154. Thus the return repeats forever.
