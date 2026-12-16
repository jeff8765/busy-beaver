# Checking U166

~~~text
0RB0RC_0LC1RZ_0RD1RH_1RE1RC_1RF1RD_1RG0LF_1LH1LF_1RA0LG
~~~

See the [machine write-up](../0RB0RC_0LC1RZ_0RD1RH_1RE1RC_1RF1RD_1RG0LF_1LH1LF_1RA0LG.md) for the two-step comparison.
The score bound $f_{\omega+1}^{\,5}(273)<\sigma<t$ is **on paper**.
The time includes the final B1 instruction and the score includes its write.

## Coq 8.20.1

From this directory, with Coq on PATH and a checkout of
[BusyCoq at bd2e36f](https://github.com/meithecatte/busycoq/tree/bd2e36f6aa204eb011742d2ca6c8741102b2e59e), run

~~~sh
python3 -I -B check.py --busy /path/to/busycoq/verify
~~~

[check.py](check.py) stages just the sources in [sources.sha256](sources.sha256).
Shared files come from [BB8](../verify_g12/) and [BB7](../../BB7/verify_g12/).
Use **--hashes-only** for a quick input check and **--out DIR** to put the build and logs outside the default **recheck** directory.
The [shared driver](../verify_g12/replay.py) requires all 15 reports in [Probe/Statements.v](Probe/Statements.v)
to say “Closed under the global context”. It runs **coqchk -bytecode-compiler yes** on that module and its dependencies.
This trusts Coq's fast evaluator for vm_compute, just as coqc does. CI runs these checks in **bb8-u166**.

| File | What Coq checks |
| --- | --- |
| [More.v](Four/More.v) | **u166_slots** checks the unique halt. **visits_all** reaches every state from blank by step seven. **same_tape** and **exact_transfer** prove the equivalence with W205 and exact two-step difference on all halts. |
| [Finish.v](Four/Finish.v) | **detour_score** transfers any W211 halt to W205 with the same score and two extra steps per H0. **middle** specifies the remaining computation and the four growth witnesses. |
| [Opening.v](Four/Opening.v) and [GEntry.v](FourTM/GEntry.v) | The actual W211 run from blank to the counter checkpoint. [Seven](Seven/) rechecks interior transfers with the exceptional instructions disabled. |
| [Columns.v](Four/Columns.v), [Stable.v](Four/Stable.v) and [Pulses.v](Return/Pulses.v) | Arithmetic lemmas about successive producing calls, long iterations and divisibility. |
| [Growth4.v](Four/Growth4.v) and [Terminal.v](Four/Terminal.v) | The growth implication and the last sweep through H1 of W211. |

**four_stage_u166** in More.v combines these implications and displays all five iterations.
Its type begins with **middle →**. Closing the assumptions of this implication leaves the premise to be established separately.
No unconditional Coq theorem of halting is claimed here.

## Finite replay and written proof

Use Python 3.10 or newer with assertions enabled. These commands use the standard library.

~~~sh
python3 -B state_names.py
python3 -B proof/u166.py
python3 -B -u proof/verify.py
~~~

The first two checks compare the literal tables and the join at eight versus six steps.
The last command runs the [finite calculations](proof/verify.py) in the [paper proof](proof/PROOF.md).
It checks the opening, the four affine maps, their renewal conditions, the changes of remainder,
the counts of E0 visits, and the final word. It also verifies the [alternate starts](proof/STARTS.md).
A local replay took about 80 minutes. CI runs **bb8-u166-replay** separately so the two checks can run concurrently.

The inductive passage from the finite calculations to arbitrarily many returns is in Sections 2–6 of the paper proof.
Section 7 supplies the four witnesses, the exit and the comparison with W205.
The exact transfer to U166 then gives the bound in the write-up.

[Sources, attribution and license terms](CREDITS.md)
