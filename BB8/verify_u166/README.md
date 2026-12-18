# Checking U166

~~~text
0RB0RC_0LC1RZ_0RD1RH_1RE1RC_1RF1RD_1RG0LF_1LH1LF_1RA0LG
~~~

See the [machine write-up](../0RB0RC_0LC1RZ_0RD1RH_1RE1RC_1RF1RD_1RG0LF_1LH1LF_1RA0LG.md) for the two-step comparison.
[**five_iterates**](FourExtra/U166.v) proves $f_{\omega+1}^{\,5}(273)<\sigma<t$ in Coq from a blank tape.
The time includes the final B1 instruction and the score includes its write.

## Coq 8.20.1

From this directory, with Coq on PATH and a checkout of
[BusyCoq at bd2e36f](https://github.com/meithecatte/busycoq/tree/bd2e36f6aa204eb011742d2ca6c8741102b2e59e), run

~~~sh
python3 -I -B check.py --busy /path/to/busycoq/verify
~~~

[check.py](check.py) stages just the sources in [sources.sha256](sources.sha256).
The 259 inputs include 82 generated tape modules and the shared files from
[BB8 G12](../verify_g12/), [BB7 G12](../../BB7/verify_g12/) and [W208-I](../../BB9/verify_w208/).
Use **--hashes-only** for a quick input check and **--out DIR** to put the build and logs outside the default **recheck** directory.
The [shared driver](../verify_g12/replay.py) requires all 27 reports in [Probe/Statements.v](Probe/Statements.v)
to say “Closed under the global context”. It runs **coqchk -bytecode-compiler yes** on that module and its dependencies.
This trusts Coq's fast evaluator for vm_compute, just as coqc does. CI runs these checks in **bb8-u166**.

| File | What Coq checks |
| --- | --- |
| [More.v](Four/More.v) | **u166_slots** checks the unique halt. **visits_all** reaches every state from blank by step seven. **same_tape** and **exact_transfer** prove the equivalence with W205 and exact two-step difference on all halts. |
| [Finish.v](Four/Finish.v) | **detour_score** transfers any W211 halt to W205 with the same score and two extra steps per H0. **middle** specifies the machine path and the four growth witnesses. |
| [Opening.v](Four/Opening.v) and [GEntry.v](FourTM/GEntry.v) | The actual W211 run from blank to the counter checkpoint. [Seven](Seven/) rechecks interior transfers with the exceptional instructions disabled. |
| [Columns.v](Four/Columns.v), [Stable.v](Four/Stable.v) and [Pulses.v](Return/Pulses.v) | Arithmetic lemmas about successive producing calls, long iterations and divisibility. |
| [Growth4.v](Four/Growth4.v) and [Terminal.v](Four/Terminal.v) | The growth implication and the last sweep through H1 of W211. |

## How the middle of the run is proved

[**middle_closed**](FourExtra/U166.v) discharges the premise of **four_stage_u166**.
[**three_machines**](FourExtra/U166.v) gives the common score and strictly ordered running times.
[**exact_times**](FourExtra/U166.v) proves the [visit formula](FourExtra/Counts.v)
for the same four return counts that witness growth.

Each program is a finite description of a family of machine paths.
[The generator](../../BB9/verify_w208/certificates.py) reads compressed hints and writes Coq data and proofs.
The manifest pins the generated source. Coq checks both the tape and the arithmetic against the same plans.
The generator's compact arithmetic view reduces definitions with **cbv** before the expensive **vm_compute** calls.
The tape proof and the arithmetic proof still refer to definitionally equal lists.

| Program | Plans | Successful probes | Arithmetic | Hint source |
| --- | ---: | ---: | --- | --- |
| Prefix | 11,480 | 36 | [Opening](Results/Opening.v) | W208-I Prefix |
| Base1 | 1,173 | 4 | [Repeat1](Results/Repeat1.v) | W208-I Base1 |
| Bridge1 | 11,304 | 39 | [Switch1](Results/Switch1.v) | U166 Bridge1 |
| Base2 | 897 | 2 | [Repeat2](Results/Repeat2.v) | W208-I Base2 |
| Bridge2 | 15,837 | 34 | [Second](Results/Second.v) | W208-I Bridge3 |
| Bridge3 | 6,917 | 11 | [Switch3](Results/Switch3.v) | W208-I Bridge4 |
| Base4 | 1,924 | 1 | [Repeat4](Results/Repeat4.v) | W208-I Base5 |
| Exit | 22,345 | 55 | [Last](Results/Last.v) | U166 Exit |

The 71,877 plans are stored once. Base2 serves both 46-fold rounds.
The [U166 hints](hints/) and [shared hints](../../BB9/verify_w208/hints/) record proposed moves.
The proof makes no assumptions about their correctness.

1. [**four_programs**](FourExtra/Verified.v) checks the words and the number of successful H0 probes.
   [**checked_run** and **checked_many**](../../BB9/verify_w208/Return/Join.v) turn the word checks
   and the counter arithmetic into actual machine paths. The opening to the first checkpoint and the final sweep before the last 14 instructions
   use the seven-state core. Those 14 instructions halt on H1 without any H0 step.
2. [The arithmetic interpreter](Round/Execute.v) tracks marker sizes, the live counter levels and linear forms
   for the residues at 2, 3 and 5. Each accepted plan gives an execution for every state in the input bounds.
   The longer paths [recover precision](Round/Refresh.v) where errors from the same pulse are correlated.
   Near the end of Exit a marker loses its leading terms by cancellation. A
   [backwards calculation](Repair/Cancellation.v) through 27 plans proves the bound used for the next jump.
3. [The return matrix](Round/Model.v) has rank one, so a scalar recurrence suffices.
   [The switch lemmas](../../BB9/verify_w208/Return/Switches.v) and
   [the arithmetic checks](Round/Profiles.v) give the four equations below.
   For each round, $K$ is computed from its actual pivotal configuration, and $N$ counts ordinary returns.

   | Round | Folds | Profile | Equation |
   | --- | ---: | --- | --- |
   | 1 | 55 | m1 | $K=41N+117$ |
   | 2 | 46 | m3 | $K=40N+70$ |
   | 3 | 46 | m4 | $K=40N+110$ |
   | 4 | 95 | m5 | $K=82N+322$ |

   The profile numbering follows W208-I, which has one extra round.
   [**choose_policy**](Round/Policy.v) proves that all indices below $N$ admit the ordinary return,
   using the 2- and 3-adic precision budgets and the 5-adic recurrence.
   At $N$ the new 5-adic residue selects the exceptional program.
4. [The induction](Round/Thread.v) builds a sequence of genuine executions up to that index.
   [**first_round** and **next_round**](Round/RoundTrip.v) recover the growth witnesses.
   [**four_returns**](FourExtra/Combine.v) chains them through the exit.
   [**arithmetic_route**](FourExtra/Passage.v) joins the machine paths, recording 175 successful probes
   outside ordinary returns. [**visit_formula**](FourExtra/Counts.v) checks the corresponding time differences.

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
