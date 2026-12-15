# G12-8 | An eight-state lower bound in Rocq

    1RB1RG_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_0LD1RZ

The machine halts from the blank tape with score $\sigma$ and running time $t$ satisfying

$$
f_{\omega+1}(97)<\sigma<t<f_{\omega+1}(98),\qquad
g_{98}<\sigma<t<g_{99},\qquad
\sigma\equiv950039047533\pmod{10^{12}}.
$$

See the [write-up](../1RB1RG_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_0LD1RZ.md) for the 183 folds and the estimate of 97 diagonal iterations.

## What to check first

Start with [`exact_eight`](G12/UResult.v) and [`eight_digits`](Tail/TailDigits.v).
Both concern `run_Z champion`, with the same [machine](G12/GNorm.v) and [halting convention](G12/GEndpoint.v).
BusyCoq stops at the undefined transition H1. Executing the final `1RZ` adds one step and leaves the score unchanged.

[`fin_fgh` and `omega`](../../BB7/verify_g12/GCert/Fgh.v) define
$f_0(x)=x+1$, $f_{j+1}(x)=f_j^{(x)}(x)$ and $f_\omega(x)=f_x(x)$.
[`F_omega_plus_one`](G12/GEight.v) iterates $f_\omega$ on its input as many times as that input.
[Graham.v](GCert/Graham.v) uses $g_0=4$ and $g_{i+1}=3\uparrow^{g_i}3$.

| Theorem in the [assumptions check](Probe/Statements.v) | Result |
|---|---|
| [`champion_table`](G12/GNorm.v) | Every slot parses. Only H1 can halt and it is `1RZ`. |
| [`champion_strong97`](G12/GEight.v) | The machine halts. Time and score exceed 97 iterations of $f_\omega$ on the seven-state seed. |
| [`BB8_lower97`](G12/GEight.v) | Every bound on blank-tape halting times for eight states and two symbols exceeds $f_{\omega+1}(97)$. |
| [`champion_Z_anchor`](G12/GEight.v) | The result is unique and $\sigma>f_\omega^{(97)}(f_5(6)+8)$. |
| [`exact_eight`](G12/UResult.v) | Both strict intervals above, the stronger lower bound and $t<f_\omega^{(97)}(f_{20}(100))$. |
| [`eight_digits`](Tail/TailDigits.v) | The last twelve digits of the score. |
| [`december_run`](Roro/RBound.v) | The December machine of roromachine14 halts in at most $f_\omega^{(45)}(97)$ steps. |
| [`december_records`](Roro/Compare.v) | Both its time and its score are below the score of G12-8. |

## Rebuild from source

Use Coq 8.20.1, Python 3.11 or later and a checkout of this repository. Put `coqc` and `coqchk` on PATH
or set `COQBIN` to the directory containing both. From `BB8/verify_g12` run

```sh
work=$(mktemp -d)
git clone https://github.com/meithecatte/busycoq.git "$work/busycoq"
git -C "$work/busycoq" checkout --detach bd2e36f6aa204eb011742d2ca6c8741102b2e59e
python3 -I -B check.py --busy "$work/busycoq/verify" --out "$work/build"
```

With [BusyCoq at the pinned revision](https://github.com/meithecatte/busycoq/tree/bd2e36f6aa204eb011742d2ca6c8741102b2e59e/verify)
already available, set `BUSYCOQ` to its `verify` directory and run `python3 -I -B check.py`.
The checker works offline and uses only the Python standard library.

[check.py](check.py) calls the [shared checker](replay.py).
It checks the SHA-256 hashes in [compilation order](sources.sha256) after normalizing line endings.
It copies just the listed sources to a new directory, clears `COQPATH`, runs `coqc` on each file,
checks the printed table and all `Print Assumptions` results, then runs `coqchk` on `Probe.Statements`
and its dependencies. The two extensions use separate build directories because they share some logical library names.

The program prints the location of `report.txt`, `logs/Probe.Statements.log` and `logs/coqchk.log`.
The default parent directory is `recheck/`. With `--hashes-only` the program stops before compilation.
The `coqchk` pass uses `-bytecode-compiler yes`, so like `coqc` it trusts the `vm_compute` machine.
With `--no-kernel` it skips the separate `coqchk` pass. A full check ends with a line beginning

```
PASS 131 sources, 8 closed checks, coqchk Probe.Statements
```

## Proof structure and shared files

The 131 inputs consist of 84 files here, 39 from the [seven-state G12 proof](../../BB7/verify_g12/),
[Q9AbsMath.v](../../BB9/verify_q9/q9/Q9AbsMath.v) from the Q9 comparison library and seven from BusyCoq.
The manifest uses logical library paths. In particular, `Roro/Q9AbsMath.v` comes from Q9.

1. [BB82.v](BB8/BB82.v) and [Individual82.v](BB8/Individual82.v) instantiate BusyCoq.
   [GMachine.v](G12/GMachine.v) supplies the table used by the shared sweep and evaluation proofs.
2. [GRoute.v](G12/GRoute.v) checks 1,759 plans. The [shared driver](../../BB7/verify_g12/GCert/Driver.v)
   joins the word and numerical calculations. [FinalCall.v](GCert/FinalCall.v) gets the last diagonal iteration.
3. [UEnvelope.v](G12/UEnvelope.v) checks how often the level budget must increase.
   [UFinish.v](G12/UFinish.v) and [UAbsorb.v](G12/UAbsorb.v) bound the computation through the final sweep.
4. [GTerminal.v](G12/GTerminal.v) counts the ones. [Vector.v](Tail/Vector.v) gives the sum of the terminal counters
   modulo $10^{12}$ for the [score calculation](Tail/TailDigits.v).
5. The [comparison proof](Roro/) has its own transition table and step counts.
   The main result for G12-8 is independent of the comparison.
