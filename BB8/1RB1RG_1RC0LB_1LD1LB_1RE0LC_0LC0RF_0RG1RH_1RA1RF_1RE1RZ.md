# G12-8S | An eight-state machine with 172 diagonal iterations

    1RB1RG_1RC0LB_1LD1LB_1RE0LC_0LC0RF_0RG1RH_1RA1RF_1RE1RZ

On the blank tape this machine halts with final score $\sigma$ and time $t$ satisfying

$$
f_{\omega+1}(172)<\sigma<t<f_{\omega+1}(173),\qquad
g_{173}<\sigma<t<g_{174}.
$$

The last twelve digits of $\sigma$ are **297662721693**. Graham's number is $g_{64}$.
The machine leaves more ones on the tape than the [direct extension G12-8](1RB1RG_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_0LD1RZ.md)
takes steps from start to halt. The [comparison proof](verify_split/comparison/Split/Compare.v) uses both literal transition tables.

## Main facts

| | |
|---|---|
| Start | A on a blank tape |
| Halt | H reading one. The final `1RZ` leaves the number of ones unchanged and adds one to the time. |
| Score | $\sigma=N$ for $N$ ones before the final write |
| Score modulo $10^{12}$ | 297662721693 |
| Main results | [`exact_split` and `BB8_lower172`](verify_split/Split/UResult.v), [`split_digits`](verify_split/Split/Digits.v) |
| Verification | [Coq proofs, statements and rebuild instructions](verify_split/) |

| State | 0 | 1 | Changes from G12 |
|---|---|---|---|
| A | 1RB | 1RG | |
| B | 1RC | 0LB | |
| C | 1LD | 1LB | |
| D | 1RE | 0LC | |
| E | 0LC | 0RF | E0 replaces the original halt |
| F | 0RG | 1RH | F1 now enters H |
| G | 1RA | 1RF | |
| H | 1RE | 1RZ | New state. H1 halts. |

## 1. Splitting the return to D

Start with the [seven-state G12 machine](../BB7/verify_g12/). At F reading one, G12 writes a one,
moves right and enters D. For this particular entrance into D, split off a new state H.
When H reads zero, it does exactly what D would have done, `1RE`. When H reads one, it halts.
All other entrances to D still use both old transitions. Change G12's former halt E0 to `0LC`.

This also describes a one-slot change to the December 2026 eight-state machine credited
to **ctpoyo and GPT 6.3 Astra** in the [Busy Beaver Wiki's Champions table](https://wiki.bbchallenge.org/wiki/Champions).
That machine, reported above $f_{\omega+1}(71)$, has `1LD` at E0. Every other slot agrees.
This project found G12-8S by starting from that machine and trying all 32 running transitions at E0.
The F1 redirect and the state H come from their machine. The change at E0 is ours.

To follow the proof, reflect the tape and rename the printed states A through H as E, G, F, D, A, B, C, H.
Start the following table in E. This is the orientation used in [`GMachine.v`](verify_split/Split/GMachine.v).

    0RF0LB_0LC1LH_1LE1LB_1LA0RF_1LG1LC_1RD1RG_1LF0RG_1LA---

The undefined transition marks H reading one. [`GNorm.v`](verify_split/Split/GNorm.v) links this table
to the printed machine. [`literal_end`](verify_split/Split/GEndpoint.v) executes the last write.

## 2. From sweeps to folds

Use the bit words $X=10$, $Y=00$, $Z=110$, $W=ZZ$ and $P=XZ$.
Here $Z$ inside a tape word is a block of three bits. At a return to F the tape has the form

    L X^h W X^s₁ W ... X^sⱼ W X^r F.

F scans the blank just to the right of the displayed bits. If $r$ is positive and odd,
store the vector $v=[s_1,\ldots,s_j,r+1]$. For $r=0$ store $[s_1,\ldots,s_j]$.
Its entries are even, the first at least two and the others at least four.
The machine sweeps left, processes the prefix $L$ and returns to F.

When $h=0$ and the vector has more than one entry, move $W$ into $L$ and take the first entry off
the vector as the new $h$. This change of representation, called a fold, costs no machine steps.
Odd $h$ can trigger a [recursive evaluation](verify_split/Split/GEval.v) whose depth depends on the vector length.

[`GBlank.v`](verify_split/Split/GBlank.v) checks the first 2,019 steps literally.
After [seven returns](verify_split/Split/GEntry.v), the certificate starts with a four-entry vector.
Its [3,173 plans](verify_split/Split/GRouteData.v) include 1,586 repeated blocks and 321 folds.
A plan gives the operations to perform. A repeated block also specifies how its marker counts change
and how to determine the number of repeats.

[`GRoute.v`](verify_split/Split/GRoute.v) checks each block against the proposed
[tape words](verify_split/Split/GRouteWords.v). The [driver](verify_split/SplitCert/Driver.v)
ties the word calculation to the counters, so both proofs follow the same transitions.
Neither the search program nor its input files are needed to verify the result.

## 3. Why the index is 172

The hierarchy convention is

$$
f_0(x)=x+1,\quad f_{j+1}(x)=f_j^{(x)}(x),\quad
f_\omega(x)=f_x(x),\quad f_{\omega+1}(x)=f_\omega^{(x)}(x).
$$

A superscript in parentheses denotes iteration. We use [Graham's sequence](verify_g12/GCert/Graham.v)
with $g_0=4$ and $g_{i+1}=3\uparrow^{g_i}3$.

The count of folds alone does not give the number of diagonal iterations. Some folds expose small
counters, and consecutive evaluations can take place at the same level. The proof obtains the tighter bounds

$$
f_\omega^{(172)}(f_5(6)+8)<\sigma<t<f_\omega^{(172)}(f_{20}(100)).
$$

**Lower bound.** The second exhausted head was formed at level seven. [`Anchor.v`](verify_split/SplitCert/Anchor.v)
uses it to establish a starting value of $f_5(6)+8$. The [lower-bound argument](verify_split/SplitCert/Wallet.v)
keeps track of which later levels suffice to apply $f_\omega$ again. It accounts for 171 iterations before the end.
The [first surviving counter](verify_split/SplitCert/FinalCall.v) supplies the 172nd.

**Upper bound.** The first plan has 50 passes. Its four recursive calls take place while the vector length
is at most twelve. [`route_cost`](verify_split/Split/UEnvelope.v) checks the 3,172 subsequent plans
and counts 171 increases in the budget. [`UBudget.v`](verify_split/Split/UBudget.v) also accounts for
the last segment. The time estimate fits below $f_\omega^{(172)}(f_{20}(100))$.

To control elapsed time, [`UTravel.v`](verify_split/Split/UTravel.v) bounds the tape width reached along the run.
[`UCount.v`](verify_split/Split/UCount.v) counts possible configurations in that width.
A deterministic halting run cannot repeat a configuration. [`UAbsorb.v`](verify_split/Split/UAbsorb.v)
fits the resulting time estimate inside the numerical bound.

## 4. The four repetitions in the last word

Let $a,b,c,d$ be the four repetition counts in [`finish_view`](verify_split/Split/GRoute.v).
Combining adjacent copies of the same block, the [terminal prefix](verify_split/Split/GEndWord.v) is

    P^(a+5) X 11 P X^(2b+8) P X^6 P^(c+5) X^(2d+10) P.

The last left sweep passes through the three rightmost variable runs. It crosses each $XX$ block unchanged
and converts crossed $P$ blocks into `01110`, which has the same number of ones as $P$.
The machine stops in H on the first one of the literal `11`. The leftmost variable run is untouched.

[`exact_preScore`](verify_split/Split/GTerminal.v) counts both sides of the tape and the scanned one.
For the terminal height $h$ and vector $v$, the result is

$$
\sigma=66+3a+2b+3c+2d+h+4|v|+\sum_i v_i.
$$

The [modulus](verify_split/Split/GMod.v) used to track powers of two is $2^{560}\cdot5^{272}\cdot3^{32}$.
It is divisible by $10^{12}$. At the last two positive evaluations the vector has the same evaluation level.
The resulting arithmetic progression of residues lets the proof sum the surviving counters without expanding the tape.

For a numerical check, let $j=|v|-1$, let $k$ be the last evaluation level and take $Q$ from
[`GMod.v`](verify_split/Split/GMod.v). In the final sum, the first $k+1$ entries contribute an
arithmetic progression modulo $10^{12}$ and the remaining $j-k$ contribute four each.
The [checked residues](verify_split/SplitCert/FinalCall.v)
give the following calculation modulo $10^{12}$.

    a = 429558074084     b =  47849697292     c =  25519838551     d = 786815643178
    h = 436648820926     j = 388719146945     k = 591796667366     Q = 672032055296

    σ ≡ 66 + 3a + 2b + 3c + 2d + h + 4(j+1) + 4(j−k) + (k+1)(40Q − k − 6)
      ≡ 297662721693.

Although the displayed residue of $j$ is smaller than that of $k$, their actual values satisfy $j\ge k$.
[`split_digits`](verify_split/Split/Digits.v) proves the residue for the run from the blank tape.

## 5. Comparison and verification

G12-8 keeps all thirteen nonhalting instructions of G12 and changes its halt to `1RH`.
G12-8S keeps twelve, since it also redirects F1. The same parser and the same definition of `run_Z`
apply to both machines. [`compare_direct`](verify_split/comparison/Split/Compare.v)
proves that the time of G12-8 is below the score of G12-8S.

The [rebuild instructions](verify_split/) give separate commands for the main result and the comparison.
The bounds apply to the displayed halting machine. The exact eight-state maxima remain open.
