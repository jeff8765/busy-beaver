# Checking W208-I

~~~text
1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RI0LB_0LB1RZ
~~~

The [machine write-up](../1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RI0LB_0LB1RZ.md)
gives all four tables and their exact comparisons.
The score bound $f_{\omega+1}^{\,6}(273)<\sigma<t$ is proved in [Complete.v](Cross/Complete.v) for all four.
Time and score include the final step and write.

## Coq 8.20.1

From this directory, with Coq on PATH and
[BusyCoq at bd2e36f](https://github.com/meithecatte/busycoq/tree/bd2e36f6aa204eb011742d2ca6c8741102b2e59e),
run

~~~sh
python3 -I -B check.py --busy /path/to/busycoq/verify
~~~

[check.py](check.py) stages just the sources in [sources.sha256](sources.sha256).
Shared files come from [U166](../../BB8/verify_u166/), [BB8 G12](../../BB8/verify_g12/),
[BB7 G12](../../BB7/verify_g12/) and [BB9 G12](../verify_g12/).
Use **--hashes-only** to check input and generated source digests and
**--out DIR** to save the build and logs outside the default **recheck** directory.

The [shared driver](../../BB8/verify_g12/replay.py) requires all 35 reports in
[Probe/Statements.v](Probe/Statements.v) to say “Closed under the global context”.
It also runs **coqchk -bytecode-compiler yes** on that module and its dependencies.
This trusts Coq's fast evaluator for vm_compute, just as coqc does.
CI runs these checks in **bb9-w208**. The manifest covers 244 input files.

| File | What Coq checks |
| --- | --- |
| [Tables.v](Five/Tables.v) and [Compare.v](Five/Compare.v) | The parsed machines, their blank starts, the successful and final probes, and the exact differences in time and score on the common route. |
| [Finish.v](Five/Finish.v) and [Final.v](Five/Final.v) | The initial checkpoint and last turn, including the protected ones on the final tape. |
| [Word.v](Return/Word.v), [Join.v](Return/Join.v) and [Verified.v](Five/Verified.v) | All nine tape programs, their endpoints, the counts of successful probes and the correspondence with counter executions. |
| [Pulse23.v](Return/Pulse23.v) and [Pulse5.v](Return/Pulse5.v) | The congruences at two and three, the initial residue and the normalized 5-adic defect of a producing call. |
| [Switches.v](Return/Switches.v) | The five counts of ordinary returns and projected switch residues under the specified scalar recurrence. |
| [Execute.v](../../BB8/verify_u166/Round/Execute.v) and [RoundTrip.v](../../BB8/verify_u166/Round/RoundTrip.v) | Actual executions from the certified return maps, including induction up to each switch. |
| [Opening.v](Cross/Opening.v), [Ordinary.v](Cross/Ordinary.v) and the [five switches](Cross/) | The counter checks at the entry, on the three recurring programs and at each exceptional return. |
| [Assembly.v](Cross/Assembly.v) and [Complete.v](Cross/Complete.v) | All five counter executions and their growth witnesses, then the unconditional bounds and comparisons for the literal tables. |
| [Five.v](Five/Five.v) and [Passage.v](Five/Passage.v) | Growth from five successive witnesses, and composition of counter executions with the tape programs. |

[certificates.py](certificates.py) expands the compressed [hints](hints/) into
Coq definitions and proofs. They describe 66,098 instructions, including
repeated bodies with symbolic counts. The three middle rounds share one
ordinary program. The generator can fail to produce an accepted certificate.
Coq checks the result, including the joins between batches.

[Complete.v](Cross/Complete.v) proves **w208_arithmetic**, discharging the
hypothesis of **six_iterates** in [Verified.v](Five/Verified.v). The main
theorems can be read directly in [Complete.v](Cross/Complete.v).

- **w208_and_relatives** gives one triple T, S, k describing all four runs.
- **nine_state_bound** proves the lower bound on time and score for each table.
- **BB9_lower** places the same bound below any common upper bound on the
  nine-state running times, even with the final step omitted.
- **order_of_runs** proves the strict time order and the score order, including
  the tie between W208-I and Equal.
- **stronger_than_bank_target** compares the lower bound expressions for this
  family and G12-9B.

## Finite replay and written proof

Use Python 3.10 or newer with assertions enabled. Only the standard library is required.

~~~sh
python3 -B -u proof/six.py
~~~

The [finite replay](proof/six.py) follows the eight-state reference machine
up to the first failed two-cell probe. It checks the opening, all five ordinary
maps, the residue changes on all five switches, growth witnesses, counts of
successful probes and final word. The Coq comparison carries that route to
the four nine-state tables. CI runs **bb9-w208-replay** separately so the two
checks can run concurrently.

The [written proof](proof/PROOF.md) explains the replay and the Coq proof,
using the [shared return argument](../../BB8/verify_u166/proof/PROOF.md)
through Section 6.

[Sources, attribution and license terms](CREDITS.md)
