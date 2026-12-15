# G12-9R | A nine-state machine with two countdowns

    1RB1RG_1LC0RA_0LI0LD_0LE1LB_1LF1LD_1LG1LH_1LA0RG_0RB0RC_1RZ1RH

This machine halts from the blank tape. Its score $\sigma$ and running time $t$ satisfy

$$
f_{\omega+1}\bigl(f_{\omega+1}(36)\bigr)<\sigma<t.
$$

The first countdown builds the counter for the second. The reason it halts is a single bit of
that second counter. An odd number of blocks brings the head to the halt. An even number would
let the machine reload again.

| | |
|---|---|
| Start | A on a blank tape |
| Halt | I reading zero. The final `1RZ` adds one step and one to the score. |
| Lower bound | [`relay_result` and `relay_explicit`](verify_relay/Relay/RResult.v) |
| Comparison | [The entire time of G12-9B is below the new score](verify_relay/Meter/Compare.v) |
| Verification | [Eight statements](verify_relay/Probe/Statements.v) and [rebuild instructions](verify_relay/) |

## 1. From G12 to G12-9R

| State | 0 | 1 |
|---|---|---|
| A | 1RB | 1RG |
| B | 1LC | 0RA |
| C | 0LI | 0LD |
| D | 0LE | 1LB |
| E | 1LF | 1LD |
| F | 1LG | 1LH |
| G | 1LA | 0RG |
| H | 0RB | 0RC |
| I | 1RZ | 1RH |

Reflect [Jeff Ketchersid’s G12](../BB7/verify_g12/) and use the labels from its
[sweep proof](../BB7/verify_g12/G12/GMachine.v). G12 has a proved lower bound of
[$f_{\omega+1}(30)$](../BB7/verify_g12/G12/GThirty.v). With the halting slot shown as `---`,
the working tables are

    G12     ---0LB_0LC1LD_1LE1LB_1LA0RF_1LG1LC_1RD1RG_1LF0RG
    G12-9R  0LI0LB_0LC1LD_1LE1LB_1LA0RF_1LG1LH_1RD1RG_1LF0RG_0RD0RA_---1RH

Twelve of the thirteen running instructions survive. E1 changes from `1LC` to `1LH`.
The old halt A0 becomes `0LI`. Add H = `0RD0RA` and I = `1RZ1RH` and start in F.
The [permutation](verify_relay/Relay/GNorm.v) sends working states A through I to
C, D, E, B, F, A, G, H, I in the printed table.

## 2. How a row of blocks counts down

Write $X=10$, $Y=00$, $W=110110$, $P=10110$ and $Q=0110$.
After [4,794 ordinary steps](verify_relay/Relay/GBlank.v), F scans the blank just right of

$$
X^3Y(X^4Y)^9YX^{12}.
$$

The sweeps act on words of the form $lX^hW$ followed by a vector $v$ of blocks $X^{v_i}W$.
A bit $z$ tells how the word ends. At $z=1$ all the blocks are present. At $z=0$ the last
block is just $X^{v_{\rm last}-1}$. All entries are even. The first is at least 2 and the
others are at least 4. At height $h=0$ the first entry becomes the new height and the
prefix $l$ gains a $W$. Call this a **fold**.

The left end normally has one of two forms, a bare row $P^k$ or a row with a cap $P^kQ$.
Here is what the [turns](verify_relay/Relay/RTurns.v) and
[passes](verify_relay/Relay/RPaths.v) do, starting at height zero.

| Prefix | Result |
|---|---|
| $P^k$, $k\ge 2$ | The first fold spends one block, leaving $P^{k-1}Q$. |
| $P^kQ$, $k\ge 3$ | A regular fold spends two blocks, leaving $P^{k-2}Q$. |
| $P^2Q$ | The fold exposes $Q$ at the left edge. On the next outward sweep the machine halts. |
| $PQ$ | The fold starts building a new bare row. |

For example, six bare blocks give capped rows of lengths five, three and one, then a reload.
Seven give six, four and two, then a halt. At the exposed cap the leading zero is immaterial.
Reading `110` from the right in B takes [five steps to I0](verify_relay/Relay/RTerminal.v).

To see how the reload works, write the vector as $(a,b,\ldots)$. The first four turns of the
single-cap fold leave `100` and height $a-2$. With $z=0$ the next turn clears the prefix.
With $z=1$ the machine instead reaches a bare $P$ at height $b-2$. Each subsequent pass
spends two units of height and adds one $P$. The [new length](verify_relay/Relay/RReload.v)
is therefore $(a-2)/2$ or $b/2$, respectively.

## 3. Predicting the last reload

Let $D$ be the length of the current vector and $d$ the level of the preceding evaluator calls.
The [G12 evaluator](verify_relay/Relay/GEval.v) at level $j$ returns $j+1$ entries.
After at least two consecutive calls at level $d$, the first two satisfy

$$
a+2d+6=40\cdot2^r,\qquad b+2d+4=40\cdot2^s.
$$

The [power lemma](verify_relay/Relay/RPower.v) also bounds both entries below by
`big d 2`. **Both reload formulas have the parity of $d$.** It remains to find that bit
after the first long countdown.

In a regular fold the new evaluator level is $D$. Each pass on the stationary cap
lowers height by two and increases $2D+z$ by one. Substituting the two power formulas in
the [sweep count](verify_relay/Relay/RSweep.v) gives a recurrence for

$$
(x,y,z)=(D+z+1,d+2,z).
$$

One regular round applies

$$
T(x,y,z)=(x-\lfloor y/2\rfloor,\ x+1-z,\ y\bmod 2)
$$

and adds $10\cdot2^e$ to the first coordinate. Here $e$ is the exponent for the branch taken.
With $n$ rounds still to run, [`enough_bits`](verify_relay/Relay/RPower.v) and
[`arithmetic`](verify_relay/Relay/RLink.v) give $e\ge n$. Each remaining application
of $T$ can lose at most one binary digit of precision. The addition occurs **after** this
round, so it cannot affect the final parity of $y$.

The [setup](verify_relay/Relay/RSeed.v) first makes two bare blocks, then a single cap.
That cap reloads $p=20\cdot2^r-8$ bare blocks. After the first bare fold there are
$N=(p-2)/2=10\cdot2^r-5$ regular rounds left before reaching a single cap again.
For three seed exponents $r,s,w$, all congruent to 8 modulo 16, the initial triple is

$$
\left(10(2^r+2^s+2^w)-3,\quad 10(2^r+2^s),\quad 0\right).
$$

The trick is to handle 32 rounds at a time. For any integers $u,v$ and any triple $q$,

$$
T^4(q+(4u,4v,0))=T^4(q)-(u,v,0).
$$

Eight such groups divide a perturbation by $65536=2^{16}$. Each of the three initial powers
contributes $2560$ times a power of $65536$. Thus in a group we need consider only which of
the three contributions are at their lowest digit. The [finite check](verify_relay/Relay/RPhases.v)
starts with $(-3,0,0)$ or $(0,0,1)$ and adds $2560(i+j,i,0)$ for $i=0,1,2$ and $j=0,1$.
Every case reaches $(0,0,1)$ in 32 rounds. Since $N$ is 27 modulo 32, the last group takes
only 27 rounds. All those cases give odd $y$ and the higher digits cannot change its parity.

The second reload is therefore odd. This proves termination even though the first countdown
is far too long to run directly.

## 4. Size of the result

Use $f_0(x)=x+1$, $f_{j+1}(x)=f_j^{(x)}(x)$, $\Omega(x)=f_\omega(x)=f_x(x)$ and
$\Delta(x)=f_{\omega+1}(x)=\Omega^{(x)}(x)$. Parenthesized exponents denote iteration.

If $d\ge x+2$ and $x\ge2$, the leading entries are at least $64\Omega(x)+64$.
The next vector is long enough to make the level two rounds later at least $\Omega(x)+2$.
The [countdown induction](verify_relay/Relay/RCount.v) uses just 36 pairs in the first
countdown. This gives $K=\Delta(36)$ as a lower estimate on the level minus two.
The second reload gives enough blocks for at least $K$ pairs, starting at a level of
at least $K+2$. The [final tape](verify_relay/Relay/RTerminal.v) therefore has more than
$\Delta(K)$ ones, even before the last write.

## 5. Comparison and credit

[`compare_relay`](verify_relay/Meter/Compare.v) proves

$$
\sigma_{\rm 9B}<t_{\rm 9B}<\Delta(\Delta(36))<\sigma_{\rm 9R}<t_{\rm 9R}.
$$

For [G12-9B](1RB1LF_0LC1LI_1LD1LB_1LE1LA_1LF0RE_1RG1RE_1LH0RF_1RZ0LB_1LH1RF.md) the [upper estimate](verify_relay/Meter/BCeiling.v)
allows one $\Omega$ per preparatory fold and two per block. A bound on the width
of every tape after entry bounds the number of possible configurations. A halting
run cannot repeat one. This gives an upper bound on the old running time, including its final step.

Jeff Ketchersid found G12 and directed the extension search. OpenAI Codex (GPT-6) found
G12-9R, derived the two countdowns, checked the parity argument independently and wrote
the Coq proof and comparison on 2026-12-15.
