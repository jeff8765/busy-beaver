# G12-8 | An eight-state direct extension of G12

    1RB1RG_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_0LD1RZ

On the blank tape this machine halts with score $\sigma$ and time $t$ satisfying

$$
f_{\omega+1}(97)<\sigma<t<f_{\omega+1}(98).
$$

The final twelve digits of $\sigma$ are **950039047533**. The same run lies strictly between terms 98 and 99
of Graham's sequence. Graham's number is term 64.

The proof is in [`verify_g12/`](verify_g12/). Start with
[`exact_eight`](verify_g12/G12/UResult.v) for both bounds and
[`eight_digits`](verify_g12/Tail/TailDigits.v) for the residue. Both theorems use
[`run_Z`](verify_g12/G12/GEndpoint.v), which executes the last instruction. The machine reaches H reading one.
The final `1RZ` adds one step and leaves the score unchanged.

## Main facts

| | |
|---|---|
| Start | A on a blank tape |
| Halt | H reading one, so the score equals the number $N$ of ones before the final write |
| Time | $t$ counts every step through entry into Z |
| Bounds | $f_\omega^{(97)}(f_5(6)+8)<\sigma<t<f_\omega^{(97)}(f_{20}(100))$ |
| Score modulo $10^{12}$ | 950039047533 |
| Verification | [Eight closed Coq theorems](verify_g12/Probe/Statements.v) and [rebuild instructions](verify_g12/) |

| State | 0 | 1 | Changes from G12 |
|---|---|---|---|
| A | 1RB | 1RG |  |
| B | 1RC | 0LB |  |
| C | 1LD | 1LB |  |
| D | 1RE | 0LC |  |
| E | 1RH | 0RF | E0 enters H |
| F | 0RG | 1RD |  |
| G | 1RA | 1RF |  |
| H | 0LD | 1RZ | New state. H1 halts. |

## 1. The new state

The seven-state [G12 machine](../BB7/verify_g12/) has E0 = `1RZ`. Change E0 to `1RH` and add
H0 = `0LD`, H1 = `1RZ`. Every other old instruction stays the same.

The first time G12 would have halted, the new state sees a zero. The machine re-enters the old graph in D.
To see why this can happen repeatedly, it helps to reflect the tape and relabel the states.
In proof order A, B, C, D, E, F, G, H the printed names are E, F, G, D, A, C, B, H.
Start the following table in E. Here `---` marks the transition whose write is accounted for at the end.

    1LH0LB_0LC1LD_1LE1LB_1LA0RF_1LG1LC_1RD1RG_1LF0RG_0RD---

[`GNorm.v`](verify_g12/G12/GNorm.v) relates this orientation to the printed machine.
The entire branching change is on the left of the counter calculation. The
[right-hand evaluator](../BB7/verify_g12/G12/GEval.v) works unchanged.

## 2. From tape to a vector of counters

Use $X=10$, $Y=00$, $Z=110$, $W=ZZ$ and $P=XZ$. Here $Z$ denotes a word of bits.
At a return to F, with F scanning the first blank beyond the displayed word, the tape has the form

    L X^h W X^s₁ W ... X^sⱼ W X^r F.

For a positive odd $r$ the counter vector is $v=[s_1,\ldots,s_j,r+1]$.
For $r=0$ it is $[s_1,\ldots,s_j]$. The vector entries are even, with head at least 2 and later entries at least 4.
If $h=0$ and the vector has more than one entry, append $W$ to $L$ and take the first entry off $v$ as the new $h$.
This change of representation is called a fold. It costs no machine steps.

In a pass, the machine sweeps left over the counters. It processes $L$ and returns right.
For even positive $h$ the calculation can add a 4 to the vector. For odd $h$ it can invoke a recursive
function whose depth is set by the vector length. Its output supplies new counters.
See the [transition cases](../BB7/verify_g12/G12/GCounter.v) and
[vector definition](../BB7/verify_g12/G12/GData.v). Depth can keep increasing even though the machine has only eight states.

[`GBlank.v`](../BB7/verify_g12/G12/GBlank.v) takes the first 2,019 steps literally.
[`GEntry.v`](../BB7/verify_g12/G12/GEntry.v) then reaches a common starting configuration for the
certificate. The [1,759 plans](verify_g12/G12/GRouteData.v) contain 183 folds after that point.
Of the plans, 879 describe repeated blocks. None of the repeated blocks contains a fold.

A plan specifies the left-word operations. In a repeated block it also gives how much each marker changes
and how the repetition count is computed. [`GRoute.v`](verify_g12/G12/GRoute.v)
checks the plans against [symbolic tape words](verify_g12/G12/GRouteWords.v). The
[driver](../BB7/verify_g12/GCert/Driver.v) requires the word and arithmetic proofs to realize the same operations.
Both data files are untrusted inputs to the checked computation.

## 3. Why the index is 97

For iteration write $f^{(k)}(x)$, with $k=0$ giving $x$. We use

$$
f_0(x)=x+1,\quad f_{j+1}(x)=f_j^{(x)}(x),\quad
f_\omega(x)=f_x(x),\quad f_{\omega+1}(x)=f_\omega^{(x)}(x).
$$

The proof gives the tighter interval

$$
f_\omega^{(97)}(f_5(6)+8)<\sigma<t<f_\omega^{(97)}(f_{20}(100)).
$$

**Lower bound.** An exhausted head is the exposed counter used up by the time the machine next folds.
The second such head was produced at level seven. This supplies the starting value $f_5(6)+8$
in [`Anchor.v`](verify_g12/GCert/Anchor.v). [`Wallet.v`](verify_g12/GCert/Wallet.v)
keeps a lower bound through later exposures. The last diagonal application is present in the first entry
of the surviving vector. [`FinalCall.v`](verify_g12/GCert/FinalCall.v) proves the bound on that entry.

**Upper bound.** A fold can expose another small entry. The upper estimate tracks two facts separately,
whether the current height is small and whether the whole vector is small. Its [flags](verify_g12/G12/UFlags.v)
determine when a repetition can require the next diagonal. The first plan uses only finite levels.
[`route_cost`](verify_g12/G12/UEnvelope.v) checks that the 1,758 remaining plans require 96 increases,
and [`total_budget`](verify_g12/G12/UBudget.v) accounts for the last segment.

Elapsed time needs a separate argument. [`UTravel.v`](verify_g12/G12/UTravel.v) bounds the extra tape
width needed for the left turns, while the recursive evaluator preserves the width estimate.
[`UCount.v`](verify_g12/G12/UCount.v) counts configurations in that width. No configuration of a deterministic
halting run can repeat. [`UAbsorb.v`](verify_g12/G12/UAbsorb.v) fits the resulting time bound
into the numerical estimate above.

## 4. The final word and the score

The terminal prefix is $P^{32}X0WX^uZ$, with $u>0$, $h>0$ and a zero tail.
The [last sweep](verify_g12/G12/GTerminal.v) gives

$$
\sigma=3\cdot32+u+h+14+4|v|+\sum_i v_i.
$$

The arithmetic tracks new powers of two modulo $2^{320}3^{20}5^{140}$.
[`FinalCall.v`](verify_g12/GCert/FinalCall.v) checks the residue of the final height and marker
together with the vector length and relevant levels. [`Vector.v`](verify_g12/Tail/Vector.v)
reduces the sum of the surviving vector to these data.

For a small numerical check, write $j=|v|$ and $u=2a+1$. Let $k,m$ be the two levels used by
[`pre_calc`](verify_g12/Tail/Vector.v), and let $Q$ be [`Qz`](verify_g12/G12/GMod.v).
The following values are all taken modulo $10^{12}$.

    h = 859116148050      j = 304643985921      a = 706439045972
    k = 127245575970      m = 127245575970      Q = 672032055296

    σ ≡ 3·32 + (2a+1) + h + 10 + 8j + 40Q − 2m − 6 + k(40Q − k − 9)
      ≡ 950039047533.

The two levels have the same residue. The calculation does not require them to be equal.

## 5. Comparison and verification

The previous entry [M8](1RB0RA_1LC1LF_1RD0LB_1RA1LE_1LH0LC_1RG1LD_0RG0RF_1RG---.md) has
$\sigma_{\mathrm{M8}}<f_{\omega+1}(4)$ by [`m8_coarse`](verify_m8/Statement.v).
The new lower bound exceeds this upper bound. There is also a direct comparison with the December machine
of roromachine14. [`december_records`](verify_g12/Roro/Compare.v) proves its entire time,
including its halt instruction, is smaller than the score of G12-8.

This extension was found in this project by trying continuations of the G12 halt. The Coq proofs
start from the literal table and the blank tape. [Rebuild instructions and sources](verify_g12/)
include the assumptions check and independent kernel replay. The result establishes lower bounds
on the eight-state time and score maxima. Their exact values remain open.
