# G12-9R | Two countdowns and the comparison with G12-9B

    1RB1RG_1LC0RA_0LI0LD_0LE1LB_1LF1LD_1LG1LH_1LA0RG_0RB0RC_1RZ1RH

The blank-tape run halts with $f_{\omega+1}(f_{\omega+1}(36))<\sigma$ and $\sigma+2\le t$.
The [write-up](../1RB1RG_1LC0RA_0LI0LD_0LE1LB_1LF1LD_1LG1LH_1LA0RG_0RB0RC_1RZ1RH.md) explains how the machine reloads once and why the next
countdown reaches the halt.

## What to check

The [probe](Probe/Statements.v) prints both machines and the hierarchy definitions.
Start with [`relay_explicit`](Relay/RResult.v), which writes the lower bound as two successive
applications of the diagonal function. The [finite hierarchy](../verify_g12/GCert/Fgh.v) uses
$f_0(x)=x+1$, $f_{i+1}(x)=f_i^{(x)}(x)$ and $f_\omega(x)=f_x(x)$.
[`diagonal`](../verify_bank/Bank/BPower.v) is $f_{\omega+1}(x)=f_\omega^{(x)}(x)$.

Both printed strings use the [same parser](../verify_g12/G12/GNorm.v) and
[`run_Z`](../../BB7/verify_g12/G12/GEndpoint.v). BusyCoq stops just before the final write.
The literal `1RZ` adds one step and one to the score for each machine.

| Theorem | Statement |
|---|---|
| [`Relay.GNorm.champion_table`](Relay/GNorm.v) | All 18 slots parse. I0 is the only halt and is `1RZ`. |
| [`first_countdown`](Relay/RPhases.v) | The integer recurrence with the three aligned powers gives odd terminal parity. |
| [`relay_result`](Relay/RResult.v) | Existence and uniqueness of the counted run with the bounds above. |
| [`relay_explicit`](Relay/RResult.v) | The same lower bound with both applications expanded. |
| [`BB9_lower`](Relay/RResult.v) | Every upper bound on nine-state halting times exceeds the new bound even before counting the final step. |
| [`Bank.GNorm.champion_table`](../verify_bank/Bank/GNorm.v) | G12-9B parses with H0 as its only halt, also `1RZ`. |
| [`bank_time`](Meter/BCeiling.v) | G12-9B halts in fewer than $f_{\omega+1}(f_{\omega+1}(36))$ steps. |
| [`compare_relay`](Meter/Compare.v) | G12-9B's full time is less than the score of G12-9R. |

## Rebuild from source

Use Coq 8.20.1 and Python 3.11 or later. Put `coqc` and `coqchk` on PATH or set `COQBIN` to their directory.
From `BB9/verify_relay` in this checkout run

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
PASS 98 sources, 8 closed checks, coqchk Probe.Statements
```

## Proof structure

- [`GBlank.v`](Relay/GBlank.v) checks the 4,794-step entry. [`GMachine.v`](Relay/GMachine.v),
  [`GTurn.v`](Relay/GTurn.v) and [`GEval.v`](Relay/GEval.v) establish the evaluator for this table.
  [`RTurns.v`](Relay/RTurns.v) checks the turns with a symbolic number of five-bit blocks.
- [`RPaths.v`](Relay/RPaths.v) and [`RSweep.v`](Relay/RSweep.v) give the two ways of spending
  blocks and the two ways of building a new row. [`RPower.v`](Relay/RPower.v) gives the shape
  of the first two entries after repeated calls and the alignment of the three seed exponents.
- [`RSeed.v`](Relay/RSeed.v) builds the first long row. [`RPhases.v`](Relay/RPhases.v) treats
  the integer recurrence separately. [`RLink.v`](Relay/RLink.v) proves it predicts the parity
  of the actual reload, accounting for the powers of two added on each round.
- [`RCount.v`](Relay/RCount.v) proves the growth estimate. [`RReload.v`](Relay/RReload.v)
  proves an odd reload suffices. [`RTerminal.v`](Relay/RTerminal.v) identifies the halt,
  and [`RResult.v`](Relay/RResult.v) connects all steps to the printed machine.
- [`Meter/`](Meter/) concerns G12-9B. It reuses the [published table](../verify_bank/Bank/GMachine.v)
  and strengthens the earlier reachability proof with a bound on tape width. [`BCount.v`](Meter/BCount.v)
  counts configurations, [`Budget.v`](Meter/Budget.v) bounds one fold, and
  [`BUpper.v`](Meter/BUpper.v) bounds time from the final vector.

CI job `bb9-relay` checks 21 `Relay` modules, 19 `Meter` modules, the probe and 57 shared inputs.
The new machine's lower bound does not depend on the upper bound for G12-9B.
