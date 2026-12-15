# G12 | A seven-state lower bound in Rocq

```
1RB1RG_1RC0LB_1LD1LB_1RE0LC_1RZ0RF_0RG1RD_1RA1RF
```

This machine **halts on a blank tape**. Both its running time and its final number of ones exceed
**30 iterations of $f_\omega$ starting at $2 \uparrow\uparrow (2 \uparrow\uparrow 5)$**.
In particular, $BB(7) > f_{\omega+1}(30)$. This is a lower bound. Whether any seven-state machine runs longer remains open.

## What to check first

Read [GThirty.v](G12/GThirty.v). The statement of `time30` includes both the existence of a halt and the bound on every halting time.

```coq
Theorem time30 :
  halts (parse champion) c0 /\
  forall n, halts_in (parse champion) c0 n -> F_omega_plus_one 30 < n.
```

[BB72.v](../verify/BB72.v) and [Individual72.v](../verify/Individual72.v) instantiate BusyCoq for seven states and two symbols.
[GNorm.v](G12/GNorm.v) defines the machine string and proves that its only halting slot is E reading zero.
[Defs.v](../verify/Defs.v) defines the count of ones on a finite tape segment surrounded by blanks.

The hierarchy uses the following [finite levels and diagonal](GCert/Fgh.v), with the [successor of the diagonal](G12/GResult.v) and [seed](G12/GSeed.v) defined separately.
Here a superscript in parentheses denotes iteration.

$$
f_0(x)=x+1,\quad f_{i+1}(x)=f_i^{(x)}(x),\quad
f_\omega(x)=f_x(x),\quad f_{\omega+1}(k)=f_\omega^{(k)}(k).
$$

We take $T(0)=1$ and $T(i+1)=2^{T(i)}$. The quantity `deeper_bound` is $f_\omega^{(30)}(T(T(5)))$.

| Theorem in [GThirty.v](G12/GThirty.v) | Result |
|---|---|
| `time30` | The displayed machine halts and every halting time exceeds $f_{\omega+1}(30)$. |
| `BB7_lower30` | Every upper bound on halting times for seven-state, two-symbol machines on a blank tape exceeds $f_{\omega+1}(30)$. |
| `champion_strong30` | Both time and score exceed `deeper_bound`. |
| `champion_Z30` | Executing the table through the last write gives a unique time and score. The time exceeds the score by at least two. |
| `three_starts30` | Another machine ties both results. A third has the same score and halts one step earlier. |

BusyCoq stops at the undefined transition. [GEndpoint.v](G12/GEndpoint.v) also executes the literal `1RZ` instruction,
which writes a one, moves right and enters Z. Counting it adds one to the time and one to the score.
The strict bounds hold with either convention.

## All seven starting states

[GMachine.v](G12/GMachine.v) uses a common orientation of the graph before renaming states or reflecting the tape.

```
---0LB_0LC1LD_1LE1LB_1LA0RF_1LG1LC_1RD1RG_1LF0RG
```

[Theorem `seven_starts`](G12/GSeven.v) gives this classification with the undefined transition taking zero steps.
The same $n$, $m$ and $N$ are used throughout, with $N$ greater than `deeper_bound`, $m \ge N$ and $n \ge N+3$.

| Start | Steps | Ones | Normalized table |
|---|---:|---:|---|
| A | 0 | 0 | |
| B | n+1 | N+3 | `0RB1RC_1RD1RA_1RE0LF_1RG1RB_1RZ0RA_1LC1LG_1RF0LG` |
| C | n | N+3 | `1RB1RG_1RC1RA_1RD0LC_1LE1LC_1RF0LD_1RZ0RG_0RA1RE` |
| D | 1 | 1 | |
| E | n+1 | N+3 | `1RB1RG_1RC0LB_1LD1LB_1RE0LC_1RZ0RF_0RG1RD_1RA1RF` |
| F | m | N | `1RB1RG_1LC0RA_1RZ0LD_0LE1LB_1LF1LD_1LG1LE_1LA0RG` |
| G | Runs forever | — | `1RB0LA_1LC1LA_1RD0LB_1RZ0RE_0RF1RC_1RG1RE_1RA1RF` |

[Theorem `four_starts`](G12/GFour.v) covers the four long halts under both conventions.
[The E, B and C runs](G12/GJoin.v) reach the same tape and corresponding states after six, six and five steps, respectively.
[Theorem `returning_forever`](G12/GForever.v) covers the normalized G table.

## How the four long runs reach the halt

In the common orientation, write `X = 10`, `Y = 00`, `Z = 110`,
`P = XZ` and `W = ZZ`. These letters stand for bit strings.
The first useful common tape has the following form, with the head in
state F on the blank immediately to the right.

```text
P^p X YY X² (Y X⁴)^5 YY X^12
```

| Start | Steps | p |
|:---:|---:|---:|
| E, B | 2,019 | 3 |
| C | 2,018 | 3 |
| F | 1,912 | 2 |

The first three starts now share a computation. F has one fewer P.
The [counter transfers](../TRANSFERS.md) turn the alternating blocks at
the right into a list of exponents. Crossing that list can apply a
function whose level depends on the number of entries. A fold
moves a block from the front of this list to the left word, exposing
a previously computed exponent. Later passes turn that exponent
into a new list length. This is how one diagonal application can
supply the level for the next.

After 57 folds, the [two paths](G12/GShared.v) reach the same counters
and still differ by one P. The [terminal word](G12/GJointEnd.v) has the form

```text
P^p X YY ZZ X^u Z X^v Z P^k D(h,S,r)
D(h,S,r) = X^h W X^s₁ W … X^sⱼ W X^r
```

Here p is now 13 for E, B and C and 12 for F. The other parameters
agree. Turning on blank adds a one. The return in B crosses the
counter blocks without changing their number of ones. At `X YY ZZ`,
the last twelve bits to inspect are `100000110110`. Starting in B on
the last bit, [seven moves](G12/GTerminal.v) give `100001101110`
with A reading the zero at index four, counting from zero.
This is the missing rule. The final `1RZ` adds one more one.
The large counters survive, and the extra P contributes exactly
three ones.

Compare [0LE](../0LE/README.md), which changes only the instruction
at E reading one. The same counter transfers apply there, but the
left end changes the route to the halt.

## Rebuild from source

Use Coq 8.20.1 and Python 3.11 or later. Put `coqc` and `coqchk` on PATH in the same directory or set `COQBIN` to that directory.
From `BB7/verify_g12`, with a fresh checkout of [BusyCoq](https://github.com/meithecatte/busycoq/tree/bd2e36f6aa204eb011742d2ca6c8741102b2e59e/verify) in a temporary directory, run

```sh
work=$(mktemp -d)
git clone https://github.com/meithecatte/busycoq.git "$work/busycoq"
git -C "$work/busycoq" checkout --detach bd2e36f6aa204eb011742d2ca6c8741102b2e59e
python3 -B check.py --busy "$work/busycoq/verify" --out "$work/build"
```

If you already have this BusyCoq version, set `BUSYCOQ` to its `verify` directory and run `python3 -B check.py`.
The checker needs no network connection or third-party Python modules.

[check.py](check.py) checks [source hashes in compilation order](sources.sha256), allowing for line endings.
It copies only the source files into a fresh directory, clears `COQPATH`, compiles serially,
checks the output of each `Print Assumptions`, and runs `coqchk` on `G12.GSeven` and its dependencies.
The `coqchk` pass uses `-bytecode-compiler yes`, so like `coqc` it trusts the `vm_compute` machine.
The default build parent is `recheck/`. The checker prints the exact directory for the report, logs and generated files.

The expected last line begins with

```
PASS 90 sources, 43 closed checks, coqchk G12.GSeven
```

The 90 files consist of 51 in [G12](G12/), 28 in [GCert](GCert/), four from [the shared BB7 library](../verify/) and seven from BusyCoq.

## How the proof works

1. **From transitions to counters.** [GMachine](G12/GMachine.v), [GTurn](G12/GTurn.v), [GPass](G12/GPass.v),
   [GExpand](G12/GExpand.v) and [GEval](G12/GEval.v) derive the sweeps and the recursive counter transformation from individual machine steps.
   [GBlank](G12/GBlank.v) and [GEntry](G12/GEntry.v) reach the counter system from the blank tape.
   [GSeed](G12/GSeed.v) proves the initial size bound.
2. **Certifying the run.** [GWords](G12/GWords.v) proves symbolic tape transformations for arbitrary admissible marker counts.
   [GRoute](G12/GRoute.v) checks 481 blocks against [operation data](G12/GRouteData.v) and [word data](G12/GRouteWords.v).
   [GResidue](G12/GResidue.v) and [GRegular](G12/GRegular.v) track residues and repeated operations.
   The hints are checked inside the proof, so the program that discovered them is unnecessary for verification.
3. **Getting the thirtieth iteration.** [Driver](GCert/Driver.v) synchronizes the word proof with arithmetic on the counters.
   [Verify](GCert/Verify.v) checks the certificate by reduction. [Result](GCert/Result.v) shows that the level of the terminal vector
   exceeds the bound with 29 iterations. An additional application is already present in the first counter.
   [FinalCall](GCert/FinalCall.v) proves that this counter alone exceeds the bound with 30 iterations.
   [GTerminal](G12/GTerminal.v) executes the final sweep and counts surviving ones.
4. **The fourth long halt.** [GOtherRoute](G12/GOtherRoute.v) checks the blocks with one fewer prefix marker.
   [GShared](G12/GShared.v) certifies both word histories against one numerical computation.
   [GJointEnd](G12/GJointEnd.v) proves the relationship between the two terminal prefixes. This explains the gap of three ones.
5. **The infinite run.** [GPriming](G12/GPriming.v) handles the first alternating returns.
   [GStart](G12/GStart.v) and [GPrefix](G12/GPrefix.v) reach an invariant. [GReturn](G12/GReturn.v)
   constructs a nonempty path back to that invariant, and [GForever](G12/GForever.v) concludes nonhalting.
