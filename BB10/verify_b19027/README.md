# B19027 outruns U18

Both tables start in state A on a blank tape. Write $T$ for the number of steps including the move into Z and $S$ for the number of ones after that move.

$$
S_{\rm U18}<T_{\rm U18}<S_{\rm B19027}<T_{\rm B19027}.
$$

[Ranking.v](Evidence/Ranking.v) proves the chain in Coq. The middle inequality also implies strict improvement in elapsed time under the convention that omits the final move. For $\Omega(x)=f_x(x)$ and $\Delta(x)=\Omega^x(x)=f_{\omega+1}(x)$, the argument compares the **upper** bound $T_{\rm U18}<\Delta^7(606)$ with the **lower** bound $S_{\rm B19027}>\Delta^8(362)$. Function powers denote iteration.

| Run | Literal table |
| --- | --- |
| U18 | `1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RI0RF_0RG1RH_1RA1RF_1RE0RA_0RJ1LB_0LC1RZ` |
| B19027 | `1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RI0RF_0RG1RH_1RA1RF_1RE0RA_0RJ1LC_0LC1RZ` |

Only I1 changes. On reading a one, I still writes one and moves left. Its next state is C in B19027 and B in U18. [The proof guide](PROOF.md) explains why the extra round matters. [Credits](CREDITS.md) describe how the two source developments fit together.

[How B19027 works](source_notes/B19027-PROOF.md) · [Comparison with U18](PROOF.md)

## Replay

Use Python 3.10 or newer and Coq 8.20.1 with coqc, coqdep and coqchk on PATH. Run from this directory.

~~~sh
python -B examples.py
python -B u_examples.py
python -B check.py --hashes-only
python -B check.py --jobs 2 --out build
~~~

The first two commands check examples in the separate guides. The hash check reconstructs all 539 Coq modules. The last command repeats that check, compiles in a fresh or empty directory, verifies 64 closed statements for B19027, 60 for U18 and eight in the comparison, and invokes `coqchk -bytecode-compiler yes` on Evidence.Ranking. The last two commands can take considerable time, especially the full replay. For a serial build omit `--jobs 2`. The option `--no-kernel` skips the final kernel audit. Results from the proof search are unnecessary for replay.

The kernel check uses `coqchk -bytecode-compiler yes`. It trusts the same `vm_compute` evaluator as `coqc`
for the large finite computations. Each assumption query must report “Closed under the global context”.
The source tree includes the pinned BusyCoq files and compressed tape plans. No network access or
precompiled objects are needed. Use a fresh output directory for each build.
