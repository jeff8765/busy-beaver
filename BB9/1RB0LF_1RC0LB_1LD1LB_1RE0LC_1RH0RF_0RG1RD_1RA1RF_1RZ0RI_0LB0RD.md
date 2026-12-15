# G12-9 | A nine-state countdown from G12

    1RB0LF_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_1RZ0RI_0LB0RD

This machine writes a long row of identical five-bit blocks and later consumes two at a time.
Each ordinary round consumes a pair and grows the leading counter at least as fast as the diagonal $f_\omega$.
The machine halts from the blank tape. The final twelve digits of its score are **152938062305**.

For the integer $b$ defined below, the time $t$ and final score $\sigma$ satisfy

$$
f_{\omega+1}(b)<\sigma<t<f_{\omega+1}(b+1),\qquad
g_{b+1}<\sigma<t<g_{b+2}.
$$

Here $g_0=4$ and $g_{i+1}=3\uparrow^{g_i}3$, so $g_{64}$ is Graham's number.
The [`exact_countdown` theorem](verify_g12/G12/ZNine.v) proves the halt, both pairs of bounds,
the score residue and uniqueness of the result. The time includes the final `1RZ`, which writes a one over a zero.

## Main facts

| | |
|---|---|
| Start | A on a blank tape |
| Halt | H reading zero, so $\sigma=N+1$ for $N$ ones before the final write |
| Time | $t$ counts every step through entry into Z |
| Explicit lower bound | $f_{\omega+1}(f_9(f_9(100)))<\sigma$ by [`explicit_nine`](verify_g12/G12/ZCeiling.v) |
| Score modulo $10^{12}$ | 152938062305 |
| Verification | [Eleven closed Coq theorems](verify_g12/Probe/Statements.v) and [rebuild instructions](verify_g12/) |

| State | 0 | 1 | Changes from G12 |
|---|---|---|---|
| A | 1RB | 0LF | A1 goes left to F |
| B | 1RC | 0LB |  |
| C | 1LD | 1LB |  |
| D | 1RE | 0LC |  |
| E | 1RH | 0RF | E0 enters H |
| F | 0RG | 1RD |  |
| G | 1RA | 1RF |  |
| H | 1RZ | 0RI | New state. H0 halts. |
| I | 0LB | 0RD | New state |

## 1. Size of the countdown

The hierarchy convention is

$$
f_0(x)=x+1,\quad f_{j+1}(x)=f_j^{(x)}(x),\quad
f_\omega(x)=f_x(x),\quad f_{\omega+1}(x)=f_\omega^{(x)}(x),
$$

with parentheses in superscripts denoting iteration. An explicit bound requiring no machine-specific constants is

$$
f_{\omega+1}(f_9(f_9(100)))<\sigma.
$$

A tighter placement uses the finite composition

$$
S(x)=f_9^{(2)}\bigl(f_6^{(2)}(f_4(f_3^{(2)}(x)))\bigr).
$$

The countdown length satisfies $S(7)<b<S(8)$ and $f_{10}(2)<b<f_{10}(3)$.
These are [`countdown_scale` and `level_ten`](verify_g12/G12/ZCeiling.v).
The same file's `explicit_nine` states the simpler lower bound directly for the machine.

## 2. The changes to G12

Start with the [seven-state G12 table](../BB7/verify_g12/).
Redirect E0 from `1RZ` to `1RH` and change A1 from `1RG` to `0LF`. The new rows are H = `1RZ0RI`
and I = `0LB0RD`. This keeps 12 of the 13 running transitions.
The [eight-state extension](../BB8/1RB1RG_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_0LD1RZ.md) keeps all 13.

Reflect the tape and relabel the printed states A through I as E, G, F, D, A, B, C, H, I.
The working table in [`GMachine.v`](verify_g12/G12/GMachine.v) starts in E.

    1LH0LB_0LC1LD_1LE1LB_1LA0RF_1LG0RB_1RD1RG_1LF0RG_---0LI_0RG0LD

Use $X=10$, $Y=00$, $Z=110$, $W=ZZ$ and $P=XZ$. The symbol $Z$ inside a word denotes three bits.
At a return to F on the first blank to the right, the tape is

    L X^h W X^s₁ W ... X^sⱼ W X^r F.

A positive tail has odd $r$ and stores $v=[s_1,\ldots,s_j,r+1]$.
A zero tail has $r=0$ and stores $v=[s_1,\ldots,s_j]$.
All entries are even. When $h=0$ and the vector has more than one entry, take the head of $v$ as the new $h$,
drop it from $v$ and append $W$ to $L$. This change of representation is a fold.

The machine repeatedly sweeps left over the counters, changes the prefix and returns right.
An odd pass can call the [recursive vector evaluator](../BB7/verify_g12/G12/GEval.v).
Below, `F(j,v)` means the function `f j v` on lists in
[`GData.v`](verify_g12/G12/GData.v). Lower-case $f_j$ denotes the numerical hierarchy above.

## 3. The eleven-turn cycle

Let $K(n,h,v)$ be the position with prefix $P^n X1Z$, positive tail and even $h$.
For $n\ge2$ and $h\ge4$, the machine returns to the same prefix with $h$ reduced by two.
The level $j=|v|-1$ increases by three. The vector becomes

    pump(j,v) = F(j+3, ·) iterated four times on (F(j+1, v ++ [4]) ++ [4,4]).

Here `++` concatenates lists. The prefix changes during this cycle as follows.
Prepend $P^{n-2}$ to every input and output. After the indicated output, $x$ additional copies of $X$
are absorbed into the leading counter.

    input      output      x     pass
    P² X1Z     P² X0Z      0     even
    P² X0Z     P X1ZX0     1     even
    P X1ZX0    P² ZX0      4     odd
    P² ZX0     P² XXXP     0     even
    P² XXXP    P³ XP       2     even
    P³ XP      P⁴ Z        2     even
    P⁴ Z       P⁴ XXY      1     even
    P⁴ XXY     P⁴ XY       1     odd
    P⁴ XY      P⁴ Y        1     odd
    P⁴ Y       P³ XX0      1     odd
    P³ XX0     P² X1Z      2     odd

A left sweep in B turns $P$ into `01110` and a right sweep in F restores $P$.
This is why a whole run of leading blocks can be handled by one marker.
[`ZTurns.v`](verify_g12/G12/ZTurns.v) checks the identities for arbitrarily many prepended blocks.
[`ZLoop.v`](verify_g12/G12/ZLoop.v) combines them into the full cycle.

At $h=2$ only the first row runs. It leaves $P^n X0Z$, a zero tail and $h=0$.
Call this a fold position. Write $v=[a]$ followed by $w$. The fold and three more even passes
give $K(n-2,a+2,w')$, where $w'$ is $w$ with two 4s appended. They consume **two** blocks.
If $n\ge4$, the cycle then runs $a/2$ times to reach the next fold position.
For old vector length $j+1$ the new length is $j'+1$, where

$$
j'=j+1+3a/2.
$$

The last four calls at level $j'$ suffice to bring the new head to at least $f_\omega(a)$.
The [growth argument](verify_g12/G12/ZRise.v) uses the inequality $j'\ge a+2$
and the [comparison of finite levels with the diagonal](verify_g12/GCert/Fgh.v).

## 4. Creating the counter and reaching the halt

After [2,811 steps](verify_g12/G12/GBlank.v) from the blank tape, the machine enters a depth-two evaluation.
The exact integer $b$ can be specified by a short recursion. In the notation of [`ZStart.v`](verify_g12/G12/ZStart.v),

    initial = evalR 2 [14,4,4,4] 12
    loaded  = F(2, ·) iterated three times on initial
    source  = head(pump(5, pump(2, loaded)))
    b       = (source − 2) / 4.

The proof shows `source` is exactly $4b+2$.

1. **Setup.** The entry reaches $K(2,6,\mathrm{loaded})$. Two cycles and an even pass reach a fold
   with head $4b+2$. After that fold, the empty leading prefix changes the next turns.
   The result has a single $P$ block, $h=4b+2$, a positive tail and an eleven-entry vector.
2. **Build.** Each even turn appends one $P$. The $2b+1$ turns leave $2b+2$ blocks, $h=0$ and a zero tail.
3. **Restart.** The second fold and two turns consume one block. After the ensuing cycles there are
   $2b+1$ blocks and the next head is at least $f_\omega(b)$.
4. **Countdown.** Exactly $b-1$ ordinary reductions take $2b+1$ blocks to three.
   The head is now at least $f_\omega^{(b)}(b)$.
5. **Stop.** The last fold consumes two blocks and brings the total number of folds to $b+2$.
   With just one block left, the cycle breaks. Two even turns leave the prefix $X1ZX0$.
   The machine sweeps left and [takes 18 more steps](verify_g12/G12/ZFinish.v) to put H on zero.
   The final write adds one to the score.

## 5. Time and residue

The [upper-bound proof](verify_g12/G12/ZExact.v) gives each round a finite-level budget
within a single diagonal iteration. A separate [tape-width estimate](verify_g12/G12/ZWatch.v)
bounds the run length by $2^{1400\sigma}$. It uses the fact that a deterministic halting run
cannot repeat a configuration. The two estimates together yield the strict time bound in `exact_countdown`.

The score calculation uses $M=2^{16}15^{12}$ and $Q=5702330672032055296$.
After [two calls](verify_g12/G12/ZResidue.v) at the same level $j\ge3$ on a valid vector,
entry $i$ has residue $40Q-2j-6+2i$ modulo $M$, starting at $i=0$.
The [final level](verify_g12/G12/ZIndex.v) is congruent to 599315188392 modulo $10^{12}$.
[`ZDigits.v`](verify_g12/G12/ZDigits.v) sums the resulting vector and includes the final write.

    σ ≡ (j + 1)(40Q − j − 2) + 27 ≡ 152938062305   (mod 10^12).

## 6. Comparison with Q9 and credit

The previous entry [Q9](1RC1RA_1RA0RG_0RD0LH_0LE0LD_0LF1LE_1RB1LF_0LD0RA_1LG0LI_1LH1RZ.md) was found by Teruhashisama and Gemini.
[`both_records`](verify_g12/Compare/Faster.v) uses Q9's own transition rules
and gives its time, including the final instruction, the upper bound
$f_{\omega+1}(f_6(8)+1)$. Both Q9's score and its entire time are strictly below the score of G12-9.

This project found G12-9 by searching for changes to the left turns of G12 that could build and consume a counter.
The [Coq proof and rebuild instructions](verify_g12/) cover the displayed table from the blank tape.
The result gives lower bounds for the nine-state maxima and leaves their exact values open.
