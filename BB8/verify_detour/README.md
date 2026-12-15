# G12-8D | Checking the eight-state time improvement

    1RB1RH_1RC0LB_1LD1LB_1RF0RE_1RZ1LF_0LC0RG_0RH1RD_1RA1RG

[This machine](../1RB1RH_1RC0LB_1LD1LB_1RF0RE_1RZ1LF_0LC0RG_0RH1RD_1RA1RG.md)
takes over 10.5% more steps than [G12-8S](../verify_split/) and has the same score.
The proof reuses the verified run of G12-8S. Four files give the new argument.

| File | What to check |
|---|---|
| [DTable.v](Detour/DTable.v) | The printed string parses and has exactly one halt, E0 = `1RZ`. Each old running step takes one or three new steps. |
| [DCredit.v](Detour/DCredit.v) | A local inequality bounds the number of three-step cases. `counted_simulation` sums it over the old run. |
| [DTrace.v](Detour/DTrace.v) | `at_halt` recovers the bit next to the head from the G12-8S certificate. |
| [DResult.v](Detour/DResult.v) | `detour_link` counts both final transitions. `detour_result` gives the comparison, the two intervals and the common score residue. |

With $t$ the old time, $u$ the new time and $\sigma$ the common score,
[`detour_result`](Detour/DResult.v) proves

$$
f_{\omega+1}(172)<\sigma<t<u<f_{\omega+1}(173),\qquad
21t+2\sigma+15\le19u,\qquad u\le3t.
$$

G12-8S writes one over a one at its halt. G12-8D erases that one on the previous step,
then writes a one over a zero at its halt. The [literal parser](../verify_g12/G12/GNorm.v)
and [`run_Z`](../verify_g12/G12/GEndpoint.v) use the printed tables throughout the final statements.

The [assumptions check](Probe/Statements.v) prints both tables, the hierarchy definitions,
and seven statements with their dependencies. These include the G12-8S table check and
[`BB8_lower172`](../verify_split/Split/UResult.v). Each `Print Assumptions` must report
`Closed under the global context`.

## Rebuild

Use Coq 8.20.1 and Python 3.11 or later. Put `coqc` and `coqchk` on PATH or set `COQBIN`
to their directory. From `BB8/verify_detour` run

~~~sh
work=$(mktemp -d)
git clone https://github.com/meithecatte/busycoq.git "$work/busycoq"
git -C "$work/busycoq" checkout --detach bd2e36f6aa204eb011742d2ca6c8741102b2e59e
python3 -I -B check.py --busy "$work/busycoq/verify" --out "$work/build"
~~~

With [BusyCoq at the pinned revision](https://github.com/meithecatte/busycoq/tree/bd2e36f6aa204eb011742d2ca6c8741102b2e59e/verify)
already available, set `BUSYCOQ` to its `verify` directory and use `python3 -I -B check.py`.
The default build parent is `recheck/`. A successful full run ends with

~~~text
PASS 122 sources, 7 closed checks, coqchk Probe.Statements, seconds ...
~~~

[check.py](check.py) calls the [shared checker](../verify_g12/replay.py). It verifies the
[manifest](sources.sha256), copies the sources into a fresh directory, clears `COQPATH`,
compiles every file and checks the printed table and the assumption reports. It then runs
`coqchk -bytecode-compiler yes` on `Probe.Statements` and its dependencies. As in `coqc`,
this trusts the virtual machine used for `vm_compute`. Use `--hashes-only` to check just
the sources or `--no-kernel` to omit the separate `coqchk` pass. The CI job `bb8-detour`
runs the full check.

The manifest includes 117 existing sources from the [split proof](../verify_split/),
the [direct extension](../verify_g12/), [G12](../../BB7/verify_g12/) and BusyCoq.
The four new modules and the assumptions check complete the build.
