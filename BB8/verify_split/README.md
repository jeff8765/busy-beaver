# G12-8S | An eight-state lower bound in Rocq

    1RB1RG_1RC0LB_1LD1LB_1RE0LC_0LC0RF_0RG1RH_1RA1RF_1RE1RZ

The machine halts on the blank tape with score $\sigma$ and time $t$ satisfying

$$
f_{\omega+1}(172)<\sigma<t<f_{\omega+1}(173),\qquad
g_{173}<\sigma<t<g_{174},\qquad
\sigma\equiv297662721693\pmod{10^{12}}.
$$

See the [write-up](../1RB1RG_1RC0LB_1LD1LB_1RE0LC_0LC0RF_0RG1RH_1RA1RF_1RE1RZ.md) for the state split, the 321 folds and the final tape calculation.

## What to check first

[`GNorm.v`](Split/GNorm.v) defines the literal string. It reuses the [parser](../verify_g12/G12/GNorm.v)
and [`run_Z` semantics](../verify_g12/G12/GEndpoint.v) of the direct extension G12-8.
[`literal_end`](Split/GEndpoint.v) takes the run through `1RZ` with the head on a one.
This adds a step and leaves the score unchanged.

[`fin_fgh` and `omega`](../../BB7/verify_g12/GCert/Fgh.v) use
$f_0(x)=x+1$, $f_{j+1}(x)=f_j^{(x)}(x)$ and $f_\omega(x)=f_x(x)$.
We write $f_{\omega+1}(x)=f_\omega^{(x)}(x)$, where a superscript in parentheses denotes iteration.
[Graham.v](../verify_g12/GCert/Graham.v) defines $g_0=4$ and $g_{i+1}=3\uparrow^{g_i}3$.

| Theorem in the [main assumptions check](Probe/Statements.v) | Conclusion |
|---|---|
| [`champion_table`](Split/GNorm.v) | Every slot parses. Only H1 can halt, and it is `1RZ`. |
| [`exact_split`](Split/UResult.v) | The machine halts with unique time and score. They satisfy both intervals above and $f_\omega^{(172)}(f_5(6)+8)<\sigma<t<f_\omega^{(172)}(f_{20}(100))$. |
| [`BB8_lower172`](Split/UResult.v) | Every bound on blank-tape halting times for eight states and two symbols exceeds $f_{\omega+1}(172)$. |
| [`split_digits`](Split/Digits.v) | The last twelve digits of the final score are 297662721693. |

The [comparison check](comparison/Probe/Statements.v) separately tests [`compare_direct`](comparison/Split/Compare.v).
It uses the [upper bound for G12-8](../verify_g12/G12/UResult.v) and the new lower bound
to put the score of G12-8S above the entire time of G12-8.

## Rebuild from source

Use Coq 8.20.1, Python 3.11 or later and a checkout of this repository. Put `coqc` and `coqchk` on PATH
or set `COQBIN` to the directory containing both. From `BB8/verify_split` run

```sh
work=$(mktemp -d)
git clone https://github.com/meithecatte/busycoq.git "$work/busycoq"
git -C "$work/busycoq" checkout --detach bd2e36f6aa204eb011742d2ca6c8741102b2e59e
python3 -I -B check.py --busy "$work/busycoq/verify" --out "$work/build"
```

The main result can be checked without rebuilding the direct machine's 183-fold certificate.
For an independent check of the comparison as well, run

```sh
python3 -I -B check.py --comparison --busy "$work/busycoq/verify" --out "$work/build"
```

If [BusyCoq at this revision](https://github.com/meithecatte/busycoq/tree/bd2e36f6aa204eb011742d2ca6c8741102b2e59e/verify)
is already available, set `BUSYCOQ` to its `verify` directory. The commands then reduce to `python3 -I -B check.py`
and `python3 -I -B check.py --comparison`. The checker runs offline using only the Python standard library.

[check.py](check.py) calls the [shared checker](../verify_g12/replay.py).
It verifies source hashes, copies the listed sources into a fresh directory, clears `COQPATH`, compiles with `coqc`
and checks the printed table and every `Print Assumptions` result. The default final pass runs `coqchk` on
`Probe.Statements` and its dependencies. It uses `-bytecode-compiler yes`, so both `coqc` and `coqchk`
trust the virtual machine used for `vm_compute`. The two commands finish with lines beginning

```
PASS 118 sources, 4 closed checks, coqchk Probe.Statements
PASS 180 sources, 1 closed checks, coqchk Probe.Statements
```

The default build parent is `recheck/`. The checker prints the location of `report.txt`, `logs/Probe.Statements.log`
and, for a full replay, `logs/coqchk.log`. During the kernel pass it prints elapsed time every two minutes
and the most recent library or constant visible in the log. Use `--hashes-only` to stop before compilation.
Use `--no-kernel` to skip the separate `coqchk` pass. In CI, `bb8-split` and `bb8-g12` check the two machine
proofs with `coqchk`. The `bb8-split-compare` job compiles the joint proof and checks closed assumptions
with `--comparison --no-kernel`.

## Sources and dependencies

The [main manifest](sources.sha256) has 80 files here and 38 shared inputs.
The [comparison manifest](comparison/sources.sha256) includes both machine proofs in one build.
The two checks share source files. Each manifest lists logical library paths in compilation order.

- `Split` and `SplitCert` contain the new machine and arithmetic. Only the comparison uses
  [`Split/Compare.v`](comparison/Split/Compare.v).
- `BB8`, `G12` and `GCert` come from the [direct extension](../verify_g12/) and the
  [seven-state proof](../../BB7/verify_g12/). Seven files come from BusyCoq.
- Each manifest ends with its own `Probe/Statements.v`. Separate fresh directories keep these checks independent.
