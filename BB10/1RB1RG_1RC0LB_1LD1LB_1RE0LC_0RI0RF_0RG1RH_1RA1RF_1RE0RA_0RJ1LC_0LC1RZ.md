# B19027 | One changed destination gives a seventh round

    1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RI0RF_0RG1RH_1RA1RF_1RE0RA_0RJ1LC_0LC1RZ

Start in A on a blank binary tape. B19027 halts with

$$
\boxed{f_{\omega+1}^{\,8}(362)<\sigma<t-1}.
$$

The superscript counts iterations. The score $\sigma$ includes the last write and $t$ includes the
move into Z. BusyCoq counts $t-1$ steps. The [comparison with U18](verify_b19027/Evidence/Ranking.v)
proves that B19027 leaves **more ones than U18 takes steps**.

## What changed

| Read | A | B | C | D | E | F | G | H | I | J |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | 1RB | 1RC | 1LD | 1RE | 0RI | 0RG | 1RA | 1RE | 0RJ | 0LC |
| 1 | 1RG | 0LB | 1LB | 0LC | 0RF | 1RH | 1RF | 0RA | 1LC | 1RZ |

Only I1 differs from [U18](1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RI0RF_0RG1RH_1RA1RF_1RE0RA_0RJ1LB_0LC1RZ.md). It changes from `1LB` to `1LC`.
When E reads zero, number the scanned cell 0 and the next cells to its right 1, 2 and 3.
The [table](verify_b19027/Five/Tables.v) gives three paths, all preserving the tape.

| Cells 1 and 2 | Instructions | Result |
|---|---|---|
| 1 and either bit | `0RI`, `1LC` | C on cell 0 after two steps |
| 0 and 0 | `0RI`, `0RJ`, `0LC` | C on cell 1 after three steps |
| 0 and 1 | `0RI`, `0RJ`, `1RZ` | Z on cell 3 after three steps |

U18 returns to B in the first row. The other two rows are unchanged. In particular, J1 still
writes one on one.

## How the extra round works

Both machines follow the same opening. Each round repeats a program of 140 folds until the
counter digits select an exceptional path. B19027 takes two such paths to reach the kind of
configuration that U18 reaches after one. The [second passage](verify_b19027/Cross/Second.v)
uses a relation between the counters to recover 330 base-five digits. In all, B19027 makes six
changes of path that start another round. The seventh leads to the halt.

Write $f_0(x)=x+1$, $f_{i+1}(x)=f_i^x(x)$, $\Omega(x)=f_x(x)$ and $\Delta(x)=\Omega^x(x)=f_{\omega+1}(x)$.
The opening and first round give a size at least $\Delta^2(362)$. In each later round the previous
size sets a lower bound on the number of repetitions. Each repetition raises the tracked size at least
as fast as $\Omega$. The [seven rounds](verify_b19027/Five/SevenStages.v) therefore reach at least
$\Delta^8(362)$. The [final tape](verify_b19027/Five/Final.v) contains more ones than this.
The [proof guide](verify_b19027/source_notes/B19027-PROOF.md) gives the counter calculation and the stopping test.

## Why this beats U18

The earlier [U18 theorem](verify_u18/Cross/Complete.v) proves $\Delta^7(362)<\sigma_U<t_U-1$.
To compare the runs, the new proof bounds U18's tape width throughout its computation.
A halting deterministic run cannot repeat a configuration, so counting configurations gives
an [upper bound on its time](verify_b19027/UMeter/Envelope.v). In particular,

$$
\sigma_U<t_U<\Delta^7(606)\le\Delta^8(362)<\sigma_B<t_B-1.
$$

The middle inequality uses $606\le\Delta(362)$. [The comparison guide](verify_b19027/PROOF.md)
explains the width estimate. [The final theorem](verify_b19027/Evidence/Ranking.v) constructs both runs
from their literal tables.

[Rebuild the proof](verify_b19027/) · [Lower bound](verify_b19027/Cross/Complete.v) · [Credits](verify_b19027/CREDITS.md)

Jeff Ketchersid found G12 and directed the search. OpenAI Codex (GPT-6) found B19027,
analysed it and wrote the proof, building on U18 and maxilism's return method.
