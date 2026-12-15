# BB7/: 7 states, 2 symbols

## Iterated Ackermann halters

These **13 BB(7) machines** are the $\omega+1$-level halters documented
in this project. Each row gives a strict lower bound on **both** the final
number of ones $\sigma$ and the running time $N$ from a blank tape.

$
f_{\omega+1}(k) = f_\omega^{(k)}(k) < \sigma \le N.
$

The [comparison](LEVELS.md) explains the common scale, including the
on-paper conversions of Kropitz’s and Hokanson’s bounds. The last
column links to the Rocq theorem for the underlying result where available.
**On paper** for 0LE means a mathematical argument with executable
checks. The rows are ordered by score, with ties kept together.

| Machine | $k$ | Standard table | Write-up | Rocq proof |
|---|---:|---|---|---|
| G12 E | 30 | `1RB1RG_1RC0LB_1LD1LB_1RE0LC_1RZ0RF_0RG1RD_1RA1RF` | [G12](verify_g12/README.md#how-the-four-long-runs-reach-the-halt) | [four_starts](verify_g12/G12/GFour.v) |
| G12 B | 30 | `0RB1RC_1RD1RA_1RE0LF_1RG1RB_1RZ0RA_1LC1LG_1RF0LG` | [G12](verify_g12/README.md#how-the-four-long-runs-reach-the-halt) | [four_starts](verify_g12/G12/GFour.v) |
| G12 C | 30 | `1RB1RG_1RC1RA_1RD0LC_1LE1LC_1RF0LD_1RZ0RG_0RA1RE` | [G12](verify_g12/README.md#how-the-four-long-runs-reach-the-halt) | [four_starts](verify_g12/G12/GFour.v) |
| G12 F | 30 | `1RB1RG_1LC0RA_1RZ0LD_0LE1LB_1LF1LD_1LG1LE_1LA0RG` | [G12](verify_g12/README.md#how-the-four-long-runs-reach-the-halt) | [four_starts](verify_g12/G12/GFour.v) |
| 0LE E | 7 | `1RB0RA_1RC0LB_1LD1LB_1RE0LC_1RZ0RF_0RG1RD_1RA1RF` | [0LE](0LE/README.md) · [checks](0LE/le.py) | On paper |
| 0LE B | 7 | `0RB1RC_1RD1RA_1RE0LF_1RG0RD_1RZ0RA_1LC1LG_1RF0LG` | [0LE](0LE/README.md) · [checks](0LE/le.py) | On paper |
| 0LE C | 7 | `1RB1RG_1RC0RB_1RD0LC_1LE1LC_1RF0LD_1RZ0RG_0RA1RE` | [0LE](0LE/README.md) · [checks](0LE/le.py) | On paper |
| 0LE F | 5 | `1RB1RG_1LC0RA_1RZ0LD_0LE1LB_1LF1LD_1LG0LF_1LA0RG` | [0LE](0LE/README.md) · [checks](0LE/le.py) | On paper |
| Hokanson G | 4 | `0RB0LB_1RC0LE_1RD1RF_1LB1LE_1RA0LD_1RG1RZ_1RE1RF` | [Hokanson](hokanson/README.md) | [stronger](hokanson/coq/HBoost.v) |
| Hokanson A | 4 | `1RB0LD_1RC1RE_1LA1LD_1RG0LC_1RF1RZ_1RD1RE_0RA0LA` | [Hokanson](hokanson/README.md) | [stronger](hokanson/coq/HBoost.v) |
| K1 | 3 | `1RB0LC_1LC1RA_1RE0LD_0RB0LG_1RF0RC_1LG1RZ_0LC1RB` | [Kropitz](1RB0LC_1LC1RA_1RE0LD_0RB0LG_1RF0RC_1LG1RZ_0LC1RB.md) | [k1_fgh](kropitz/KStatement.v) |
| K3 | 3 | `1RB0LC_1LC1RA_1RE0LD_0RB0LG_1RF0RC_1RA1RZ_0LC1RB` | [Kropitz](1RB0LC_1LC1RA_1RE0LD_0RB0LG_1RF0RC_1LG1RZ_0LC1RB.md) | [k3_fgh](kropitz/KStatement3.v) |
| K2 | 3 | `1RB0LC_1LC1RA_1RE0LD_0RB0LG_0RF0RC_1LA1RZ_0LC1RB` | [Kropitz](1RB0LC_1LC1RA_1RE0LD_0RB0LG_1RF0RC_1LG1RZ_0LC1RB.md) | [k2_fgh](kropitz/KStatement2.v) |

The letter after a family name is the starting state on the graph in
its write-up. Every displayed string has already been renamed to start
in A. The strings use `1RZ` for the final write. Stopping just before
it removes one step and, for G12 and 0LE, one final one. All strict
lower bounds hold either way.

* **G12** and **0LE** each have a tie in time and score between E and B.
  In each family C takes one fewer step for the same score. G12 F
  leaves three fewer ones. [0LE F](0LE/README.md#the-f-entry)
  is a full two integer inputs lower than the other 0LE starts.
* **Hokanson** G takes one extra step and leaves the same score as A.
  The [other three halters](hokanson/README.md#other-starts-and-their-proofs)
  on this graph finish without a large rebuild.
* **Kropitz** K1 and K3 tie in score. K2 leaves one fewer one.
  [Theorem `eight`](hokanson/coq/HBridge.v) compares all five
  Hokanson halters with all three Kropitz machines.

The [BB(7) history](https://wiki.bbchallenge.org/wiki/BB%287%29#Top_Halters)
credits Jeff Ketchersid for G12, Silas Hokanson for the two December
predecessors and Pavel Kropitz for K1–K3. The four 0LE starts came
from the follow-up search around G12. This is an index of the results
covered here. Whether a larger seven-state machine exists remains open.

## G12 and the seven choices of starting state

    1RB1RG_1RC0LB_1LD1LB_1RE0LC_1RZ0RF_0RG1RD_1RA1RF

This machine halts from the blank tape. Both its running time and its final number of ones exceed
**30 iterations of f_ω starting at 2↑↑(2↑↑5)**. In particular, **BB(7) > f_(ω+1)(30)**.

The [Rocq proof and replay instructions](verify_g12/README.md) cover the final `1RZ` under both counting conventions.
See [`time30` and `BB7_lower30`](verify_g12/G12/GThirty.v) for the bound and
[`seven_starts`](verify_g12/G12/GSeven.v) for the complete classification of the graph's seven blank starts.

## Kropitz's K1 and its siblings K2, K3

    1RB0LC_1LC1RA_1RE0LD_0RB0LG_1RF0RC_1LG1RZ_0LC1RB      (K1)
    1RB0LC_1LC1RA_1RE0LD_0RB0LG_0RF0RC_1LA1RZ_0LC1RB      (K2, E0 = 0RF, F0 = 1LA)
    1RB0LC_1LC1RA_1RE0LD_0RB0LG_1RF0RC_1RA1RZ_0LC1RB      (K3, F0 = 1RA)

A list machine whose rebuilds turn each round's result into the depth of the next round (Pavel Kropitz, November 2026,
bbchallenge wiki). Machine-checked, with no axioms, for all three machines: the machine halts from the blank tape
(`k1_halts`), every halting configuration reached from the blank tape holds exactly σ = 28 + 8·Xh + 2·A2 ones, where
Xh and A2 are explicit numbers (`k1_score`; K3 the same, K2 one fewer), and

    f_ω(f_ω(2↑↑↑4)) < σ                          (k1_fgh)
    2·W 20 5 + 7 < σ                             (k1_beats_champ231: champ_231's exact score)

The wiki lists the three machines as tied; the proof gives σ(K2) = σ(K1) − 1. Not yet reviewed by the bbchallenge
community.

- [`1RB0LC_1LC1RA_1RE0LD_0RB0LG_1RF0RC_1LG1RZ_0LC1RB.md`](1RB0LC_1LC1RA_1RE0LD_0RB0LG_1RF0RC_1LG1RZ_0LC1RB.md): the
  write-up (the list configurations and rules, the run with its two rebuilds, the exact score, the bounds, the
  relation to champ_231, the Coq proof, verification, credit).
- [`kropitz/`](kropitz/README.md): the Coq proofs (busycoq `bd2e36f`, Coq 8.20.1; logical root `BB7`, with
  `verify/`'s `Defs.v` and `Uniq.v`). Read `KStatement.v`. About 2.5 minutes in CI (four files at a time) and 9 minutes on a local Windows machine at three;
  built and probed in CI (job `bb7-kropitz`), which requires 18 closed `Print Assumptions` reports.
- [`tools/k1_list_chk.py`](tools/k1_list_chk.py): an independent literal simulator that re-checks the list rules on
  random lists, the halting ones count and the start-up, for all three machines.

The machines were found by Pavel Kropitz; the analysis, the Coq proof and the write-up are this project's
(2026-11-29).

## Previous entry: champ_231 and its twin champ_232 (beaten by K1)

    1RB0RG_1RC1RB_0RD---_0LE0LD_0LF1LE_1RA1LF_0LD0RB      (champ_231)
    1RB0RG_1RC1RB_0RD---_0LE0LD_0LF1LE_1RA1LF_1LC0RB      (champ_232, G0 = 1LC)

A digit-list counter of the same family as the May 2025 BB(7) champion `1RB0RA_1LC1LF_1RD0LB_1RA1LE_1RZ0LC_1RG1LD_0RG0RF`
(Pavel Kropitz, May 2025; analysis by Shawn Ligocki), with 20 digits instead of 12 and an accumulator that triples
instead of doubling. Machine-checked, with no axioms, for both machines: the machine halts from the blank tape
(`c231_halts`), every halting configuration reached from the blank tape holds exactly σ = 2·W 20 5 + 7 ones, where W is
an explicit recursion (`c231_score`), and

    3↑^20 3 < σ                                   (c231_lower)
    3·(2↑^13 3) + 22 < σ,  2↑^11 (2↑^11 3) < σ   (c231_beats_bb7_champion)

The two numbers on the second line are the May 2025 champion's score by our analysis and the bbchallenge wiki's lower
bound for it. Not yet reviewed by the bbchallenge community. K1's score is above 2·W 20 5 + 7 (`k1_beats_champ231`).

- [`1RB0RG_1RC1RB_0RD---_0LE0LD_0LF1LE_1RA1LF_0LD0RB.md`](1RB0RG_1RC1RB_0RD---_0LE0LD_0LF1LE_1RA1LF_0LD0RB.md): the
  write-up (the configurations and rules, the run, the exact score, the bounds, a side-by-side comparison with
  Ligocki's analysis of the champion, champ_232, the Coq proof, verification status, credit).
- [`verify/`](verify/): the Coq proofs (busycoq `bd2e36f`, Coq 8.20.1). Read `Defs.v` and `Statement.v`. About 25
  minutes to compile (two start-up files take most of it); built and probed in CI (job `bb7`), which requires six
  closed `Print Assumptions` reports from each of `probe231.v` and `probe232.v`.
- [`tools/c231_chk.py`](tools/c231_chk.py): an independent literal simulator that re-checks the start, the rules
  D / Bk / E with their exact step counts on a grid, the halting ones count and the preconditions, for both machines.

The machines were found by Argon (a Google Gemini model run by the repository owner) in this project's scan of the
bbchallenge BB(7) holdout list; the checks, the Coq proof and the write-up are this project's (2026-10-22).

## Decided holdouts

[`holdouts/`](holdouts/README.md): 131 machines from the bbchallenge BB(7) holdout list proved in Coq never to halt
(`~ halts tm c0`, no axioms). Seven have individual arguments: `1RB1LD_1RC0RF_0LA0RA_0LA0LE_1LA0LG_0LA---_1RD1LG`,
`1RB0RC_1RC0RA_1LD0LB_1LE0LA_0LF---_1RC0LG_1LF1LA`, `1RB1RE_1LC0RA_1RF0RD_1LC0LE_1LD0LC_1RG0RE_0RB---`,
`1RB1RE_1RC1RA_0LD1LE_1RE1LE_0RG0RF_---0LG_1LC1RA`, `1RB1RF_0LC1LD_1RD1LD_0RE0RG_1LB1RF_1RA1RD_---0LE`,
`1RB---_0RC0RA_0RD1LG_0LE1RC_1RF0LF_1LE1LD_0LD0LB` and `1RB---_0RC0RA_0RD1LG_0LE1RC_1RF0LF_1LE1LD_0RD0LB`. The other
124 are digit-list machines with one shared proof scheme (count-down, borrow and rebuild rules plus an inductive
invariant). The README explains the arguments; `holdouts/verify/check.py` checks every proof (CI job `bb7-holdouts`).

Superseded: champ_231 / champ_232 (above), now beaten by K1.
