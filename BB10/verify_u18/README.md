# U18 | Six rounds with a 140-fold return

~~~text
1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RI0RF_0RG1RH_1RA1RF_1RE0RA_0RJ1LB_0LC1RZ
~~~

Let $\Delta=f_{\omega+1}$ and let the superscript denote iteration. The claim in [ten_state_bound](Cross/Complete.v) is

$$
\Delta^7(362) < \sigma < t-1.
$$

The tape starts blank in state A. Here $\sigma$ counts the ones on the final tape. The step count $t$ includes the last write and move into Z. The BusyCoq convention assigns $t-1$ steps to this run. [BB10_lower](Cross/Complete.v) therefore implies the same strict lower bound for BB(10) with either convention. The name U18 is a search identifier.

The [proof guide](PROOF.md) describes the gate, the simultaneous stop of two counters, the common return map and the six changes of path. [Credits](CREDITS.md) identify the earlier work and the license terms.

## Checking the proof

Use Coq 8.20.1 and Python 3.10 or later. Run these commands from this directory (`BB10/verify_u18/`).

~~~sh
python -B examples.py
python -B check.py --jobs 3 --out build
~~~

The first command provides short, independent calculations for the examples in the proof guide. The second rebuilds all the Coq sources, runs the 60 assumption checks in [Probe/Statements.v](Probe/Statements.v) and calls `coqchk -bytecode-compiler yes`. With this flag, `coqchk` trusts the `vm_compute` evaluator, as `coqc` already does. Each theorem must close under the global context. A clean build needs substantial time, especially for the large modular powers. Pass a fresh or empty directory to `--out`. The logs have the same relative paths as the sources, with the extension `.log`. The final kernel audit writes `build/coqchk.log`.

The serial default needs no dependency scanner. With multiple jobs, the checker also uses coqdep. To check the manifest alone, run `python -B check.py --hashes-only`. For compilation and the assumption report alone, use `--no-kernel`.

## What the checker reconstructs

The [manifest](sources.sha256) covers 263 Coq modules. Of these, 173 are included as source. [certificates.py](certificates.py) regenerates 90 more in memory from eight compressed lists of proposed tape operations in [hints](hints). The checker compares their bytes to the manifest before compilation. Coq verifies that each tape operation and counter transition is valid. The generators supply no mathematical assumptions. No search executable, cached states, or network access is needed.

## Verification record

A clean Windows build with Coq 8.20.1 and three workers compiled all 263 modules in 3,685.5 seconds.
All 60 checks reported `Closed under the global context`, and the kernel audit passed.
Total time was 8,122.8 seconds. The manifest for that run has SHA-256
`d7afec706e6131d6216d399ffdd13bc3f7721406cff1d2656bee5631ed724002`.

In [CI](../../.github/workflows/coq.yml), `bb10-u18` repeats the full build and audit on Linux.
The separate `bb10-u18-examples` job checks the finite examples in the [guide](PROOF.md).
