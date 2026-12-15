# G12-9 | A nine-state lower bound in Rocq

    1RB0LF_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_1RZ0RI_0LB0RD

On the blank tape the machine halts with score $\sigma$ and running time $t$ satisfying

$$
f_{\omega+1}(f_9(f_9(100)))<\sigma<t,\qquad
\sigma\equiv152938062305\pmod{10^{12}}.
$$

The [write-up](../1RB0LF_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_1RZ0RI_0LB0RD.md) explains the counter built by the machine and gives the eleven turns of its main loop.

## What to check first

Start with [`exact_countdown`](G12/ZNine.v). Let $b$ be [`rounds`](G12/ZStart.v).
The theorem gives a unique result, the residue above and both strict intervals

$$
f_{\omega+1}(b)<\sigma<t<f_{\omega+1}(b+1),\qquad
g_{b+1}<\sigma<t<g_{b+2}.
$$

[`champion`](G12/GNorm.v) is the machine printed above. BusyCoq stops at H reading zero.
[`run_Z`](../../BB7/verify_g12/G12/GEndpoint.v) includes the final `1RZ`, adding one step and one to the score.

[`fin_fgh` and `omega`](GCert/Fgh.v) define
$f_0(x)=x+1$, $f_{j+1}(x)=f_j^{(x)}(x)$ and $f_\omega(x)=f_x(x)$.
[`diagonal`](G12/ZPower.v) is $f_{\omega+1}(x)=f_\omega^{(x)}(x)$.
[Graham.v](../../BB8/verify_g12/GCert/Graham.v) uses $g_0=4$ and $g_{i+1}=3\uparrow^{g_i}3$.
The [scale function](G12/ZBracket.v) is $S(x)=f_9^{(2)}(f_6^{(2)}(f_4(f_3^{(2)}(x))))$.

| Theorem in the [assumptions check](Probe/Statements.v) | Result |
|---|---|
| [`champion_table`](G12/GNorm.v) | Every slot parses. Only H0 can halt and it is `1RZ`. |
| [`countdown_halts`](G12/ZResult.v) | The machine halts. Both time and score exceed $f_{\omega+1}(f_8(f_8(100)))$ before the final write. |
| [`BB9_lower`](G12/ZResult.v) | Every bound on blank-tape halting times for nine states and two symbols exceeds the same quantity. |
| [`exact_rounds_Z`](G12/ZResult.v) | Unique result, $f_{\omega+1}(b)<\sigma$ and $\sigma+2\le t$. |
| [`countdown_scale`](G12/ZCeiling.v) | $S(7)<b<S(8)$ and $f_{\omega+1}(S(7))<\sigma$. |
| [`level_ten`](G12/ZCeiling.v) | $f_{10}(2)<b<f_{10}(3)$. |
| [`explicit_nine`](G12/ZCeiling.v) | The explicit lower bound at the top of this page. |
| [`exact_countdown`](G12/ZNine.v) | Both strict intervals, uniqueness and the last twelve digits of the score. |
| [`score_and_time`](G12/ZNine.v) | $f_{\omega+1}(S(7))<\sigma<t<f_{\omega+1}(S(8))$. |
| [`q9_upper`](Compare/Scores.v) | The score of Q9 is at most $f_{\omega+1}(f_6(8))$. |
| [`both_records`](Compare/Faster.v) | Even including Q9's final step, its time and score are below the score of G12-9. |

## Rebuild from source

Use Coq 8.20.1, Python 3.11 or later and a checkout of this repository. Put `coqc` and `coqchk` on PATH
or set `COQBIN` to the directory containing both. From `BB9/verify_g12` run

```sh
work=$(mktemp -d)
git clone https://github.com/meithecatte/busycoq.git "$work/busycoq"
git -C "$work/busycoq" checkout --detach bd2e36f6aa204eb011742d2ca6c8741102b2e59e
python3 -I -B check.py --busy "$work/busycoq/verify" --out "$work/build"
```

With [BusyCoq at the pinned revision](https://github.com/meithecatte/busycoq/tree/bd2e36f6aa204eb011742d2ca6c8741102b2e59e/verify)
already available, set `BUSYCOQ` to its `verify` directory and run `python3 -I -B check.py`.
The checker works offline and uses only the Python standard library.

[check.py](check.py) calls the [shared checker](../../BB8/verify_g12/replay.py).
It checks the SHA-256 hashes in [compilation order](sources.sha256) after normalizing line endings.
It copies just the listed sources to a new directory, clears `COQPATH`, runs `coqc` on each file,
checks the printed table and all `Print Assumptions` results, then runs `coqchk` on `Probe.Statements`
and its dependencies. The two extensions use separate build directories because they share some logical library names.

The program prints the location of `report.txt`, `logs/Probe.Statements.log` and `logs/coqchk.log`.
The default parent directory is `recheck/`. With `--hashes-only` the program stops before compilation.
The `coqchk` pass uses `-bytecode-compiler yes`, so like `coqc` it trusts the `vm_compute` machine.
With `--no-kernel` it skips the separate `coqchk` pass. A full check ends with a line beginning

```
PASS 90 sources, 11 closed checks, coqchk Probe.Statements
```

## Proof structure and shared files

The 90 inputs consist of 62 files here, eight from the [seven-state G12 proof](../../BB7/verify_g12/),
[Graham.v](../../BB8/verify_g12/GCert/Graham.v) from the eight-state extension, twelve from [Q9](../verify_q9/)
and seven from BusyCoq. The manifest uses logical library paths. The Q9 proof keeps its original library name
`BB8` for its [nine-state definitions](../verify_q9/lib/). This machine uses the library name `BB9`.

1. [BB92.v](BB9/BB92.v) and [Individual92.v](BB9/Individual92.v) instantiate BusyCoq.
   [GMachine.v](G12/GMachine.v) supplies the table used by the shared sweep and evaluation proofs.
2. [ZTurns.v](G12/ZTurns.v) and [ZLoop.v](G12/ZLoop.v) derive the repeated cycle from the transition rules.
   [ZStart.v](G12/ZStart.v) calculates the countdown length from the blank tape.
   [ZRoute.v](G12/ZRoute.v) and [ZFinish.v](G12/ZFinish.v) reach the halt.
3. [ZRise.v](G12/ZRise.v) proves the gain from a round. [ZExact.v](G12/ZExact.v) bounds the growth from above
   and [ZWatch.v](G12/ZWatch.v) bounds elapsed time.
4. [ZIndex.v](G12/ZIndex.v) calculates the final level modulo $10^{12}$.
   [ZDigits.v](G12/ZDigits.v) gives the score residue including the final write.
5. The [comparison](Compare/) uses the [original Coq proof of Q9](../verify_q9/q9/Q9Statement.v).
   The main result for G12-9 is independent of the comparison.
