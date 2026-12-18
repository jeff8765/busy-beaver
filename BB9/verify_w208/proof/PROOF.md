# Five long returns in nine states

Let $f_0(x)=x+1$, $f_{i+1}(x)=f_i^x(x)$, $\Omega(x)=f_x(x)$ and
$\Delta(x)=\Omega^x(x)$. Superscripts count iterations. These are the
[repository conventions](../../../BB7/verify_g12/GCert/Fgh.v).
The [Coq theorem](../Cross/Complete.v) gives $\Delta^6(273)<\sigma<t$ for each of the four
[nine-state machines](../../1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RI0LB_0LB1RZ.md).
Here $t$ counts all transitions through the move into Z and $\sigma$ counts
ones after the final write.

The [shared four-round argument](../../../BB8/verify_u166/proof/PROOF.md)
is used through Section 6 with the changes below. It supplies the definitions
of the counter representation, epochs, frames, producer levels, pure pulses,
and the proof that the finite tests lift to repeated returns. We need only the
finite part of the W208 orbit through its fifth switch.

## 1. Inspecting the probe

Use the eight-state reference table

~~~text
1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_0LB1RZ
~~~

The [finite replay](six.py) checks the literal opening from blank to the
counter entry at 2,019 steps. At every E0 on a completed turn it also checks
the two cells on the right in machine coordinates, hence on the left in the
reflected word. Both must be explicit zeros. The first is read by H and the
next by I in W208-I. The three transitions H0, I0, B1 in W208-I have the
same effect as H0 in W208. The first time the two cells read **01**, I1 halts.

In **sense** the left edge can be extended by blank cells. The markers
**p**, **x**, **y** represent arbitrary powers of $P,XX,YY$ respectively.
As in the [turn checker](../../../BB8/verify_u166/proof/replay.py), the
literal substitutions on a single unit can be iterated because the head exits
the far edge, in the same state and direction. No such crossing uses E0.
A probe cannot read through a marker. The interior passes use the seven-state
rules with the exceptional step disabled. Consequently the extra test on the
turns accounts for every probe, independently of all opaque multiplicities.

There is also a direct Coq check. [Route.v](../Return/Route.v) factors out
each of the four kinds of counter turn. [Word.v](../Return/Word.v) checks
turns on symbolic bit strings and counts the exceptional steps in reflected
A0. A successful test is allowed only when the local pattern is **000**.
A repeated body must have zero tests. Its output must agree with the input
at the shifted multiplicities. The agreement is checked on arbitrary marker
valuations after materializing the necessary differences and sliding the cuts
through runs of identical words. Each join must also agree with its proposed
target. [Join.v](../Return/Join.v) composes the proof for any number of
copies satisfying the counter equations and the endpoint nonnegativity
conditions. The Coq representation reserves fifteen explicit units for
each marker. The finite replay reserves six when reading an opaque block.

## 2. Boundaries and finite calculations

Keep $X,Y,Z,P,W$, the leading independent excess in the $P$ count, and the
counter notation of Section 1 of the shared argument. The boundary after the
opening or a completed return has height and flag zero. Its two descriptors
are $(a,6),(a,4)$ at the new epoch. All earlier exposures precede that epoch.
The coordinates $u$, counted after the leading $P$ run, and the reference
vector $b(Q)$ are

| Round | Remaining word | $u$ | $b(Q)$ |
|---|---|---|---|
| 1 | $1000000010101\,(XX)^x\,110$ | $x,j,a$ | $1,Q/2-4,Q/2-4$ |
| 2, 3, 4 | $100000001010110$ | $j,a$ | $Q/2-1,Q/2-3$ |
| 5 | $1000000010101\,(XX)^x\,110$ | $x,j,a$ | $1,Q/2-1,Q/2-1$ |

The finite driver starts each new calculation with a leading count of 120.
It checks that arbitrary excesses survive, and that the count at the next
boundary is at least 120. All other coordinates exceed 161 and $j>a$.
For an ordinary path it checks both the incoming boundary and the translated
output boundary, with identical operations, tested residues, epochs and word
shapes. It checks a switch from a separate copy of that same output boundary
using the exceptional reference of Section 3 below.

| Path | Actions | Folds | Repeated bodies | Successful probes |
|---|---:|---:|---:|---:|
| Opening | 287088 | 589 | 2904 | 36 |
| Ordinary 1 | 28654 | 55 | 284 | 4 |
| Switch 1 | 320998 | 606 | 3174 | 39 |
| Ordinary 2, 3, 4 | 22650 | 46 | 226 | 2 |
| Switch 2 | 47387 | 100 | 479 | 5 |
| Switch 3 | 393173 | 805 | 3990 | 34 |
| Switch 4 | 172460 | 349 | 1745 | 11 |
| Ordinary 5 | 47777 | 95 | 485 | 1 |
| Switch 5 before the final turn | 322753 | 632 | 3261 | 23 |

Here each repeated body counts as one action, however many copies the scalar
calculation requires. No row counts literal Turing-machine transitions.
The three 46-fold ordinary paths use the same certified program. The other
six programs are distinct. [Verified.v](../Five/Verified.v) joins their
word endpoints and verifies the probe counts.

The shared epoch proof applies to these calculations. Each exposure is a raw
power $R_i$ with a producing level and epoch. Apart from the first height, a
raw power is the second entry supplied by the producer plus $2j+4$.
For each direct step and each batch, the frame checks bound the producing
level between the current floor and the available ceiling. Within a batch
with resets the last two groups supply the retained descriptors. At most two
descriptors can come from before a switch. The frame comparisons and
coefficient bounds of Section 2 of the shared proof determine the signs of
the affine forms. Thus each chosen limit is valid for its entire repeated
body, and every form used at an endpoint has the required sign. The replay
checks these conditions on the actual templates, including the new second
switch.

## 3. The five exceptional residues

For the return map write $A=\alpha\lambda s$ with $s$ a primitive row and
$s\alpha=1$. The replay recovers $A$ from the formal input coordinates,
checks every entry of this factorization and verifies the identity for
every translated coefficient after clearing denominators. In the notation
of Section 3 of the shared proof the projected recurrence is

$$
C_m=s(u_m-b(Q)),\qquad
C_0=sF(R-Q),\qquad
C_{m+1}=\lambda C_m+sG(R^{(m)}-Q).
$$

The vector $R$ contains the incoming raw powers, and $R^{(m)}$ contains the
new powers of return $m$. The coefficients in $sF,sG$ have valuations at
least $-256$ at 2, 3 and 5. The first supported slot $i_*$ of $sF$ has
coefficient $c_*$. Slot numbers are local to the finite replay.

| Round | $i_*$ | Terms in $sF$ | $(v_2,v_3,v_5)(c_*)$ | $(v_2,v_3,v_5)(\lambda)$ |
|---|---:|---:|---|---|
| 1 | 2006 | 88 | $(-116,-5,-66)$ | $(-56,-2,-41)$ |
| 2 | 4758 | 73 | $(-100,1,-53)$ | $(-67,2,-40)$ |
| 3 | 5356 | 24 | $(-32,4,-19)$ | $(-67,2,-40)$ |
| 4 | 8277 | 47 | $(-73,4,-33)$ | $(-67,2,-40)$ |
| 5 | 9064 | 190 | $(-212,16,-163)$ | $(-104,8,-82)$ |

At the exposure of $i_*$ let $K$ be its pulse depth and take the recorded
ceiling. The replay checks that every other supported producer is above
that ceiling, and that the entering level exceeds it by more than two.
The same holds for all later contributing producers. By the depth estimate
of Section 4 of the shared proof, those powers have depths at least
$2^{2048}(K+1)+2$. The decisive defect has 5-adic valuation $K+1$,
2-adic valuation at least $3+50K$ and 3-adic valuation at least $K/2$.
The depth gap covers all the coefficient losses for the remaining columns.

Write $L=-v_5(\lambda)$ and let $K=LN+c$ define the number of ordinary
returns. The pulse congruences give $K\equiv-10\pmod{32}$,
$K\equiv35\pmod{41}$ and $K\equiv Q_0-10\pmod{5^{1051}}$.
Here $Q_0$ is the common raw residue modulo $M=2^{1803}3^{351}5^{1051}$.
The selected offsets give positive integral $N$.
Put $\eta=c+1+v_5(c_*)$. At every reached boundary $m\le N$ the leading
term $\lambda^m c_* (R_{i_*}-Q)$ gives
$v_5(C_m)=\eta+L(N-m)$. At 2 and 3 the same termwise estimates as in the
shared proof give at least 1803 and 351 digits respectively.

| Round | $L$ | $c$ | $\eta$ | $C_N/5^\eta$ modulo $5^{23}$ |
|---|---:|---:|---:|---:|
| 1 | 41 | 117 | 52 | 1751527301214242 |
| 2 | 40 | 110 | 58 | 361967101706932 |
| 3 | 40 | 70 | 52 | 5571292087455564 |
| 4 | 40 | 110 | 78 | 7459497142552676 |
| 5 | 82 | 322 | 160 | 6516377294882511 |

These short residues identify the calculations. The tests use **960**
base-five digits. The [pulse calculation](../../../BB8/verify_u166/proof/pulse.py)
computes the normalized defect after 481 pulses and its stable multiplier.
**variant** in [six.py](six.py) reduces the exponents using the three
classes of $K$ and multiplies by the unit parts of $c_*$ and $\lambda^N$.

The [Coq calculation](../Return/Switches.v) uses the same classes with
integer equations scaled by $M$. The [normalized defect](../Return/Pulse5.v)
is proved from the actual counter output. For each of the five choices,
**swing_run** checks the count and residue implication for a projected
sequence $Y_i$. With $H=5^{K+4000}$, its input equations modulo $H$ are
$M Y_0=(M c_*)(R_{i_*}-c_5(K+5000))$ and
$M Y_{i+1}=(M\lambda)Y_i$. The quantity $c_5$ is the finite approximation
to the common center. The conclusion gives divisibility by $5^{\eta+2L}$
before the last incoming value and the residue of $Y_{N-1}$ modulo
$5^{\eta+L+960}$. The three 46-fold cases use the same multiplier.
Changing the offset from 110 to 70 increases $N$ by one.

## 4. Lifting the finite tests

The division tests involve only divisors of $30^6$. For each test the replay
checks the integrality of the fixed and fresh contributions to the quotient.
On a translated boundary the row of older contributions to a quotient must
be a multiple $z s$. The replay checks this equality and records a common
divisor of all the multipliers. It requires $v_2(z)\ge-1750$,
$v_3(z)\ge-330$ and $v_5(z)\ge-1000$, as well as the sharper
$v_5(z)+\eta+2L\ge0$ on an ordinary return and
$v_5(z)+\eta+L+960\ge0$ on a switch.

At an ordinary boundary $1\le m<N$, the older projected term is
$C_{m-1}+s(b(Q)-b(Q_0))$. The first summand is divisible at five to
precision at least $\eta+2L$. The center correction has valuations at least
$(1802,351,1051)$. The other primes have sufficient precision by Section 3.

At boundary $N$, lift the checked unit to an integer $t_*$ with
$t_*\equiv C_N\bmod 5^{\eta+960}$, divisible by $2^{1803}3^{351}$
and with $\alpha t_*$ integral. As in Section 6 of the shared proof, increase
the fixed coordinates by $\alpha t_*$ and the old reference by
$\alpha t_*/\lambda$. These changes cancel by $A\alpha=\lambda\alpha$.
The remaining older error, apart from the center correction, is

$$
 C_{N-1}-t_*/\lambda =
 (C_N-t_*-sG(R^{(N-1)}-Q))/\lambda .
$$

It has at least $\eta+960+L$ digits at five, and at least 1803 and 343
digits at two and three. Thus each checked quotient is exact.

The induction is first on the finite actions of a template and the copies
of a repeated body, using the valid endpoint signs and remainders.
At the first boundary the ordinary calculation gives the renewed
representation. At each later boundary the recurrence already justified
up to that point supplies the precision for the next calculation.
For $m<N$ the translated ordinary itinerary applies and renews the same
hypothesis. At $m=N$ the adjusted reference gives the switch. At each of
the first four switch outputs every remaining coordinate depends only on
new powers. We can apply the next seed argument in the producing pass and
restart the induction. The fifth switch terminates at the last turn below.

## 5. Growth and the final turn

The opening uses the same 274-slot chain from 3 to 2006 as U166. The
first 272 links give $R_{2001}\ge64\Omega^{272}(273)+64$.
The last link gives $K_1\ge128\Delta(273)+64$ by the depth estimate.
Hence $N_1\ge\Delta(273)$.

In each round the entering level exceeds the decisive raw value and hence
$N_i$. The replay checks a producing level $k\ge a+2$ with
$b_k(2)\le R\le4a'$ for the successor level $a'$. The hierarchy estimate
gives $a'\ge\Omega(a)$. At the end of the round the level $x_i$ therefore
satisfies $x_i\ge\Delta(N_i)$. On each of the first four switches the next
decisive producer is at level at least $x_i+2$. Thus
$K_{i+1}\ge128(x_i-1)+64$ and $N_{i+1}\ge x_i$ even for the largest loss
and offset. [Five.v](../Five/Five.v) proves the resulting
$N_5\ge\Delta^5(273)$ and $x_5\ge\Delta^6(273)$.

After 322753 actions on the fifth switch the left word, with four opaque
powers, is

~~~text
101101011010110p101101011010110001101101010101010x1010101010101101010101010x101010101010110101101011010110p101101011010110
~~~

The first failing probe occurs after 90 symbolic moves on this word.
The replay checks the exact word and that the remaining height $h$ exceeds
$x_5$. [Final.v](../Five/Final.v) checks the turn for arbitrary powers.
The suffix protected by the final sweep contains at least $h+4$ ones.
In particular the reference score $S$ satisfies $h+1<S<T$ for its running
time $T$. Even the variant with score $S-1$ exceeds $\Delta^6(273)$.
The total count of successful probes is

$$k=148+4N_1+2N_2+2N_3+2N_4+N_5.$$

[Compare.v](../Five/Compare.v) turns the common route into the four exact
time and score formulas.

## 6. From the finite programs to a proof in Coq

The Coq proof checks the nine programs for the four nine-state tables directly.
The Python replay provides a separate calculation with the eight-state reference table.
The following files connect the return argument to actual counter executions.

1. [Execute.v](../../../BB8/verify_u166/Round/Execute.v) interprets the same
   plans as the word checker. Each entry in the power table records an actual
   producing call. The bounds, residues and coefficients describe the same
   register values. A successful execution supplies the predicates on
   multiplicities required by [Join.v](../Return/Join.v).
2. [Opening.v](../Cross/Opening.v) checks the opening and
   [Ordinary.v](../Cross/Ordinary.v) checks the three ordinary programs.
   The 46-fold program works for three different incoming precisions.
   [Profiles.v](../../../BB8/verify_u166/Round/Profiles.v) checks the five
   sets of numerical hypotheses. [Policy.v](../../../BB8/verify_u166/Round/Policy.v)
   combines the scalar 5-adic calculation with the 2- and 3-adic bounds.
   [RoundTrip.v](../../../BB8/verify_u166/Round/RoundTrip.v) obtains the
   number of returns from the actual producing call and proves by induction
   that the program runs that many times and reaches the exceptional boundary.
3. The five separate switch checks are [First](../Cross/First.v),
   [Second](../Cross/Second.v), [Third](../Cross/Third.v),
   [Fourth](../Cross/Fourth.v) and [Last](../Cross/Last.v).
   On switch 1 the leading terms of a marker count cancel.
   [Cancellation.v](../../../BB8/verify_u166/Repair/Cancellation.v)
   computes a more precise bound for that marker at plan 5591, numbering
   plans from zero. On switch 3 the separate modular calculations lose
   too many digits. [Staged.v](../../../BB8/verify_u166/Round/Staged.v)
   checks the full coefficient rows up to plan 9999 to recover their
   joint congruence before continuing.
4. [Assembly.v](../Cross/Assembly.v) joins the five rounds and the last
   switch. The resulting theorem `w208_arithmetic` proves the hypothesis of
   [`six_iterates`](../Five/Verified.v). The [final theorems](../Cross/Complete.v)
   have no arithmetic or replay premise. [Conventions.v](../Cross/Conventions.v)
   proves uniqueness of the time and score and translates the time to BusyCoq's
   convention of stopping before the final write and move.
