# Comparing seven nine-state Busy Beaver machines

**Each of g97875 and g101474 leaves more ones than the total number of steps taken by any W208-I variant.** Each W208-I variant in turn leaves more ones than the total number of steps taken by G12-9B. All seven machines run from a blank binary tape with A as the initial state.

| Machine | Literal transition table |
|---|---|
| G12-9B | `1RB1LF_0LC1LI_1LD1LB_1LE1LA_1LF0RE_1RG1RE_1LH0RF_1RZ0LB_1LH1RF` |
| W208-I | `1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RI0LB_0LB1RZ` |
| Ones | `1RB0LE_1RC0RG_1RD0RA_1LC1RZ_1LA1LF_1RE0LF_0RH1RA_1RI1RG_1RF1RH` |
| Equal | `1RB0LF_0RC0RG_1LB1RD_0LE1RZ_1RF0LE_1LA1LE_0RH1RA_1RI1RG_1RE1RH` |
| Time | `1RB0LG_0RC0RH_1LB0RD_1LE1RZ_1RF1RI_1RG0LF_1LA1LF_0RI1RA_1RE1RH` |
| g97875 | `1RB1RG_1RC0LB_1LD1LB_1RE0LC_1LH0RF_0RG1RD_1RA1RF_1RG0LI_1RZ1LH` |
| g101474 | `1RB1RG_1RC0LB_1LD1LB_1RE0LC_1LH0RF_0RG1RD_1RA1RF_1RG1LI_1RZ0LH` |

Write $S$ for the number of ones after the last write and $T$ for the number of transitions including the one into Z. Write $\Omega(x)=f_x(x)$ and $\Delta(x)=\Omega^x(x)=f_{\omega+1}(x)$, with powers for iteration. Let $W$ be any of the four W208-I variants and $P$ either member of the new pair. The bounds are

$$
S_{\rm bank}<T_{\rm bank}<\Delta^2(273)<\Delta^6(273)<S_W
<T_W<\Delta^6(456)<\Delta^6(538)<S_P<T_P.
$$

There is a separate, slightly stronger ceiling for the W208-I scores, $S_W\le\Delta^6(450)$. Within the new pair g97875 runs $2k$ steps longer, where $k\ge\Delta^5(538)$, and g101474 leaves one extra one.

* [**seven_runs**](Meter/Compare.v) constructs the seven blank-tape runs. **compare_any** in the same file proves the ordering for arbitrary runs of these tables.
* [**W208_time_upper**](Meter/Envelope.v) bounds the time through the last move. The [configuration count](Meter/Clock.v) uses determinism and a bound on the occupied width throughout each run.
* [**ordered_runs** and **all_scores**](Size/Order.v) compare the actual machines using one definition of a run.
* [**W208_score_upper**](Size/Score.v) limits the final population for every W208-I variant. [**six_gap**](Size/Separation.v) separates the two thresholds.
* [**actual_comparison**](Link/Runs.v) handles G12-9B. [**nine_state_bound**](Cross/Complete.v) gives the W208-I lower bound.
* [**pair_runs**, **order_of_runs** and **BB9_lower**](PairCross/Complete.v) give the joint runs, the exact comparison and the lower bound under the BusyCoq time convention.

See the [proof guide](PROOF.md) and [source credits](CREDITS.md).

[How the two machines work](PAIR.md) · [Comparison with W208-I and G12-9B](PROOF.md)

## Replay

Use Python 3.10 or later with Coq 8.20.1. Put coqc, coqdep and coqchk on PATH. From this directory, supply a new or empty build directory.

~~~sh
python -B examples.py
python -B check.py --hashes-only
python -B check.py --jobs 2 --out build
~~~

The examples check the local tape transformations, counter calculations and joins. The second command checks the sources. The last command performs the full replay.

The checker regenerates 169 modules from 17 local compressed inputs, verifies all 528 source digests in [sources.sha256](sources.sha256) and compiles the proofs. The five assumption reports must show **105 closed statements** in total.

| Report | Closed checks |
| --- | ---: |
| [W208-I](Probe/Statements.v) | 35 |
| [G12-9B comparison](Link/Report.v) | 7 |
| [g97875 and g101474](PairProbe/Statements.v) | 41 |
| [Score comparison](Size/Report.v) | 7 |
| [Time and score comparison](Meter/Report.v) | 15 |

The final kernel audit runs **coqchk -bytecode-compiler yes** on **Meter.Report**, which imports all five reports.

Omit the jobs option for a serial build in manifest order. The optional flag `--hashes-only` stops after checking the inputs. The `--no-kernel` option skips the separate kernel audit. A full replay needs neither network access nor files from the search.

The kernel check uses `coqchk -bytecode-compiler yes`. It trusts the same `vm_compute` evaluator as `coqc`
for the large finite computations. Each assumption query must report “Closed under the global context”.
The source tree includes the pinned BusyCoq files and compressed tape plans. No network access or
precompiled objects are needed. Use a fresh output directory for each build.
