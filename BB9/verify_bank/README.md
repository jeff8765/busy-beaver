# G12-9B | Nine-state lower bound and comparisons

    1RB1LF_0LC1LI_1LD1LB_1LE1LA_1LF0RE_1RG1RE_1LH0RF_1RZ0LB_1LH1RF

For $K=f_\omega(f_\omega(f_\omega(36)))$, the machine halts on a blank tape with
$f_{\omega+1}(K)<\sigma$ and $\sigma+2\le t$. The [write-up](../1RB1LF_0LC1LI_1LD1LB_1LE1LA_1LF0RE_1RG1RE_1LH0RF_1RZ0LB_1LH1RF.md) explains
the six preparatory folds and the countdown that spends one five-bit block at a time.

## What to check

Start at [`bank_explicit`](Bank/BFinish.v). Its statement expands the diagonal and the three
applications of $f_\omega$. The functions [`fin_fgh` and `omega`](../verify_g12/GCert/Fgh.v)
use $f_0(x)=x+1$, $f_{i+1}(x)=f_i^{(x)}(x)$ and $f_\omega(x)=f_x(x)$.
[`diagonal`](Bank/BPower.v) is $f_{\omega+1}(x)=f_\omega^{(x)}(x)$.

[`champion`](Bank/GNorm.v) is the printed string. The proof uses the [same parser](../verify_g12/G12/GNorm.v)
and [`run_Z`](../../BB7/verify_g12/G12/GEndpoint.v) as G12-9. BusyCoq stops just before the H0 write.
The literal instruction `1RZ` adds one step and one to the score. In the comparison with R4_1,
its final instruction is on I1 and adds one step while preserving the score.

The [probe](Probe/Statements.v) checks these nine conclusions.

| Theorem | Statement |
|---|---|
| [`champion_table`](Bank/GNorm.v) | All 18 slots parse. H0 is the only halt and is `1RZ`. |
| [`bank_result`](Bank/BFinish.v) | The blank-tape run exists and has unique time and score, with the bounds above. |
| [`bank_explicit`](Bank/BFinish.v) | The explicit hierarchy bound, including the final write and step. |
| [`BB9_lower`](Bank/BFinish.v) | Even in the convention stopping before the final write, every bound on nine-state halting times exceeds $f_{\omega+1}(K)$. |
| [`compare_countdowns`](Bank/BCompare.v) | The running time of G12-9 is below the final score of G12-9B. |
| [`bank_graham`](Bank/BCompare.v) | $g_{K+1}< f_{\omega+1}(K)<\sigma<t$, with $g_0=4$ and $g_{i+1}=3\uparrow^{g_i}3$. |
| [`r4_table`](R4/RLink.v) | The [R4_1 table](R4/RTicks.v) agrees with the printed string and stops on I1. |
| [`r4_records`](R4/RResult.v) | R4_1 and Q9 reach the same halting configuration. R4_1's time through the last step is below G12-9's score. |
| [`compare_r4`](R4/RLink.v) | G12-9B leaves more ones than R4_1 leaves ones or takes steps, including each final `1RZ`. |

## Rebuild from source

Use Coq 8.20.1 and Python 3.11 or later. Put `coqc` and `coqchk` on PATH or set `COQBIN` to their directory.
From `BB9/verify_bank` in this checkout run

```sh
work=$(mktemp -d)
git clone https://github.com/meithecatte/busycoq.git "$work/busycoq"
git -C "$work/busycoq" checkout --detach bd2e36f6aa204eb011742d2ca6c8741102b2e59e
python3 -I -B check.py --busy "$work/busycoq/verify" --out "$work/build"
```

If the [pinned BusyCoq sources](https://github.com/meithecatte/busycoq/tree/bd2e36f6aa204eb011742d2ca6c8741102b2e59e/verify)
are already on disk, set `BUSYCOQ` to the `verify` directory and run `python3 -I -B check.py`.
The [checker](check.py) uses the Python standard library. It works offline.

The [shared replay script](../../BB8/verify_g12/replay.py) verifies the [ordered source hashes](sources.sha256)
after normalizing line endings. It builds fresh objects, checks the printed table and requires a closed
`Print Assumptions` report for each conclusion. Then it runs `coqchk -bytecode-compiler yes` on
`Probe.Statements` and all its dependencies. **This setting trusts Coq's virtual machine for `vm_compute`,
as `coqc` already does.** It keeps the computational checks fast. The script reports compilation and
`coqchk` times separately.

The default build parent is `recheck/`. Each build writes `report.txt`, `logs/Probe.Statements.log`
and `logs/coqchk.log`. Use `--hashes-only` to verify just the sources, or `--no-kernel` to skip the
additional `coqchk` pass. A full check ends with a line beginning

```
PASS 110 sources, 9 closed checks, coqchk Probe.Statements
```

## Proof structure

- [`GMachine.v`](Bank/GMachine.v) and [`GSteps.v`](Bank/GSteps.v) give the working table and the
  finite cursor used to check turns. The [sweep proof](Bank/GTurn.v) works for every value of a
  repeated-block count, including zero.
- [`GPass.v`](Bank/GPass.v), [`GExpand.v`](Bank/GExpand.v) and [`GEval.v`](Bank/GEval.v) reprove the
  vector evaluator against the new table. [`GBlank.v`](Bank/GBlank.v) checks the entry from blank tape.
- [`BTurns.v`](Bank/BTurns.v), [`BTransfer.v`](Bank/BTransfer.v) and [`BSweep.v`](Bank/BSweep.v)
  connect the literal turns to the calls and folds. [`BPower.v`](Bank/BPower.v) supplies the growth
  estimate and the two congruences used by [`BSeed.v`](Bank/BSeed.v).
- [`BLoad.v`](Bank/BLoad.v) gives at least $K+3$ blocks. [`BDown.v`](Bank/BDown.v) treats both
  possible intermediate tails and proves the descent to zero blocks. [`BFinish.v`](Bank/BFinish.v)
  follows the final sweep to the halt.
- [`BCompare.v`](Bank/BCompare.v) uses the upper bound on the previous entry from
  [`exact_countdown`](../verify_g12/G12/ZNine.v). [`R4/`](R4/) adapts the project's [Q9 block argument](../verify_q9/)
  and [time comparison](../verify_g12/Compare/) to maxilism's December machine. The original Q9 development
  calls its nine-state library `BB8`. The G12 proofs use `BB9`.

The manifest contains 19 `Bank` modules, six `R4` modules, the probe and 84 shared inputs.
The lower-bound theorem is independent of both comparisons. CI job `bb9-bank` checks the entire set.
