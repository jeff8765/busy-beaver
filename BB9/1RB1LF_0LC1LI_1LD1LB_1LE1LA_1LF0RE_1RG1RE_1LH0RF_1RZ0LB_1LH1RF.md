# G12-9B | A nine-state countdown that spends one block per round

    1RB1LF_0LC1LI_1LD1LB_1LE1LA_1LF0RE_1RG1RE_1LH0RF_1RZ0LB_1LH1RF

The machine halts on a blank tape. Its final score $\sigma$ and running time $t$ satisfy

$$
f_{\omega+1}\bigl(f_\omega(f_\omega(f_\omega(36)))\bigr)<\sigma<t.
$$

The time includes the final `1RZ`. It writes a one over a zero, so the score includes one more one
than the configuration at which BusyCoq stops. The [proof](verify_bank/Bank/BFinish.v) gives
$\sigma+2\le t$ and uniqueness of both counts.

The machine first builds a string of five-bit blocks. Each round removes one of them and raises a
lower bound on a counter from $x$ to $f_\omega(x)$. The key to the bound is **how many blocks the
machine builds before the first round**. Six preparatory folds suffice to give it more than
$f_\omega(f_\omega(f_\omega(36)))$ blocks.

| | |
|---|---|
| Start | A on a blank tape |
| Halt | H reading zero |
| Comparison with the previous entry | [G12-9B's score exceeds G12-9's entire running time](verify_bank/Bank/BCompare.v) |
| Comparison with maxilism's December R4_1 | [G12-9B's score exceeds both the score and time of R4_1](verify_bank/R4/RLink.v) |
| Verification | [Statements](verify_bank/Probe/Statements.v) and [rebuild instructions](verify_bank/) |

## 1. From G12 to G12-9B

| State | 0 | 1 |
|---|---|---|
| A | 1RB | 1LF |
| B | 0LC | 1LI |
| C | 1LD | 1LB |
| D | 1LE | 1LA |
| E | 1LF | 0RE |
| F | 1RG | 1RE |
| G | 1LH | 0RF |
| H | 1RZ | 0LB |
| I | 1LH | 1RF |

Start with [Jeff Ketchersid's G12](../BB7/verify_g12/), whose
[`champion30` theorem](../BB7/verify_g12/G12/GThirty.v) gives $f_{\omega+1}(30)$ as a lower bound.
Reflect G12 and use the working labels of its [sweep proof](../BB7/verify_g12/G12/GMachine.v).
Treat the halting slot as undefined for this comparison. The two tables in these labels are

    G12     ---0LB_0LC1LD_1LE1LB_1LA0RF_1LG1LC_1RD1RG_1LF0RG
    G12-9B  ---0LB_0LC1LH_1LE1LB_1LA0RF_1LG1LI_1RD1RG_1LF0RG_1LA1RF_1RB1LF

Eleven of the thirteen running instructions survive. B1 changes from `1LD` to `1LH` and E1 from
`1LC` to `1LI`. The new rows are H = `1LA1RF` and I = `1RB1LF`. Start the new machine in I.
The [permutation](verify_bank/Bank/GNorm.v) sends the working states A through I to
H, B, C, G, D, F, E, I, A in the printed table, with no further reflection. The working A0 becomes
the printed H0, whose instruction is `1RZ`.

## 2. The first six folds

Use $X=10$, $Y=00$, $W=110110$ and $P=10110$. At a return to F on the blank at the right, write the tape as

    L X^h W X^s₁ W ... X^sⱼ W X^r F.

The prefix $L$ controls the next turn. For a positive tail, $r$ is odd and the vector of even counters
is $v=[s_1,\ldots,s_j,r+1]$. For a zero tail, $r=0$ and $v=[s_1,\ldots,s_j]$.
At $h=0$ a **fold** puts the first entry of $v$ into $h$, removes that entry and appends $W$ to $L$.
This changes only the description of the tape. Write $J=|v|-1$ at each fold, for either kind of tail.

The [blank-tape entry](verify_bank/Bank/GBlank.v) reaches

    100 X^6 Y X^4 Y X^4 Y Y X^12 F

in 1,373 steps. The [evaluator](verify_bank/Bank/GEval.v) and three passes give $L=1110$, $h=0$,
a positive tail and $v=[632,154,4]$. Write S for `1110` and Lg for `11110` in the following table.

| Fold position | Prefix | Tail | Information carried forward |
|---|---|---|---|
| 0 | S | positive | $J=2$ |
| 1 | Lg | positive | $J=39$ |
| 2 | S | positive | The two leading entries were built at level 38. |
| 3 | Lg | zero | $J\ge f_\omega(36)+10$ |
| 4 | S | positive | The two leading entries were built at the preceding $J$. |
| 5 | Lg | zero | $J\ge f_\omega(f_\omega(36))+10$ |
| 6 | S | zero | The head $a$ is divisible by four and $a\ge64 f_\omega(f_\omega(f_\omega(36)))+64$. |

Here is how the table is checked. Write $v=[a,b,\ldots]$ before a fold. The
[turns](verify_bank/Bank/BTurns.v) and [pass rules](verify_bank/Bank/BTransfer.v)
give at least two successive calls of the vector function `f` in
[`GData.v`](verify_g12/G12/GData.v). If the tail was positive, the call level is $d=J-1$
and the new height is $H=b-2$. For the zero-tail turns at Lg, $d=J$ and $H=a$.
In both cases the resulting tail is positive.

Every pair of [even passes](verify_bank/Bank/BSweep.v) now removes four units of height and appends
one entry of value four. The next fold position therefore has $J'=d+\lfloor H/4\rfloor$.
The tail is positive if $H$ is a multiple of four and zero otherwise. For instance the first row uses
$d=1$, $H=152$, hence $J'=39$.

After the two calls the new leading entries $a',b'$ satisfy

$$
a'+2d+6\equiv b'+2d+4\equiv0\pmod{80}.
$$

[`BPower.v`](verify_bank/Bank/BPower.v) also proves that for $2\le x\le d-2$ both entries
are at least $64 f_\omega(x)+64$. The congruences determine the tail at the next fold and
the inequalities give the three increases in the table. [`BSeed.v`](verify_bank/Bank/BSeed.v)
checks all six rows.

## 3. Building and spending the blocks

Put $\Omega=f_\omega$ and $K=\Omega(\Omega(\Omega(36)))$. The zero tail at S takes a different turn.
It produces a single $P$ and height $a$. Each further even pass writes another $P$ while decreasing
the height by two. The next fold leaves

$$
k=1+a/2\ge K+3
$$

blocks followed by $W$. The proof uses this lower bound on $k$ and does not need its exact value.

For a positive tail with $v=[b]$ followed by $w$, [`ready k x`](verify_bank/Bank/BDown.v) records

- prefix $P^kW$ and positive even height,
- $|w|\ge x+3$ and $b\ge8\Omega(x)+32$.

[`BLoad.v`](verify_bank/Bank/BLoad.v) establishes this at $x=36$. With at least one block left,
the first group of turns changes $P^kW$ to $P^{k-1}$ followed by `10111110`. The height becomes
$b-2$. Sweeping that height down to zero produces a fold with

$$
J'=|w|+\lfloor(b-2)/4\rfloor\ge\Omega(x)+4.
$$

Both possible tails now lead back to $P^{k-1}W$. The next calls have level at least $J'-1$,
so the same inequalities hold with $\Omega(x)$ in place of $x$. This is [`one_block`](verify_bank/Bank/BDown.v).

With no blocks left, the last sweep reaches $W$ and [seven ordinary steps](verify_bank/Bank/BFinish.v)
reach A reading zero in the working labels. The tape already has more than $\Omega^{(k)}(36)$ ones.
The first three iterations take 36 to $K$, leaving at least $K$ iterations. Thus

$$
\sigma>\Omega^{(k)}(36)\ge\Omega^{(K)}(K)=f_{\omega+1}(K).
$$

The convention is $f_0(x)=x+1$, $f_{j+1}(x)=f_j^{(x)}(x)$ and $f_\omega(x)=f_x(x)$.
Parenthesized superscripts mean repeated application.

## 4. Comparing actual runs

The previous [G12-9](1RB0LF_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_1RZ0RI_0LB0RD.md) has a checked upper bound $f_{\omega+1}(b+1)$ on its time,
where $b<f_{10}(3)$. [`compare_countdowns`](verify_bank/Bank/BCompare.v) proves $b+1\le K$
and places that entire run below the new score.

The [Champions table](https://wiki.bbchallenge.org/wiki/Champions) lists maxilism's December machine R4_1

    1RC1RA_1LA0RG_0RD0LD_0LE0LI_0LF1LE_1RB1LF_0LD0RA_1LG0RF_1LH1RZ

R4_1 differs from [Q9](verify_q9/) at B0, C1, D1 and H1. The [comparison](verify_bank/R4/RResult.v)
follows both machines at block boundaries to a common halting configuration with $N$ ones.
R4_1 takes at most $2000N^2$ steps to get there. Its last `1RZ` preserves a one.
[`compare_r4`](verify_bank/R4/RLink.v) counts that step, checks the final tape and gives
the strict comparison with G12-9B.

## Credit

Jeff Ketchersid found G12 and directed the search for extensions. OpenAI Codex (GPT-6) found
G12-9B in that search on 2026-12-15, analysed its turns and wrote the Coq proof and comparisons.
The proofs build on the project's G12 and Q9 developments and on BusyCoq. The Q9 machine was found
by Teruhashisama and Gemini. The R4_1 table is due to maxilism.
