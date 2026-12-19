# BB10/ | 10 states, 2 symbols

## Current entry | B19027

    1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RI0RF_0RG1RH_1RA1RF_1RE0RA_0RJ1LC_0LC1RZ

B19027 halts from a blank tape with **f_(ω+1)⁸(362) < σ < t − 1**. The superscript counts iterations.
The final J1 writes one on one. The score includes that write. Time includes the move into Z, so
BusyCoq counts t − 1 steps.

Changing U18's I1 from `1LB` to `1LC` gives B19027 a seventh round of the 140-fold return.
It leaves more ones than U18 takes steps. The [write-up](1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RI0RF_0RG1RH_1RA1RF_1RE0RA_0RJ1LC_0LC1RZ.md)
explains both the extra round and the comparison.

- [`ten_state_bound`, `every_run` and `BB10_lower`](verify_b19027/Cross/Complete.v) give the new bound.
- [`strict_improvement` and `from_blank`](verify_b19027/Evidence/Ranking.v) compare the runs using
  [`U18_time_upper`](verify_b19027/UMeter/Envelope.v).
- The guides explain [the seven rounds](verify_b19027/source_notes/B19027-PROOF.md) and
  [the upper bound on U18](verify_b19027/PROOF.md).
- [Verification](verify_b19027/) covers 539 Coq modules, 132 closed checks and `coqchk`.
  CI jobs `bb10-b19027` and `bb10-b19027-examples` check the proof and the examples.

Jeff Ketchersid found G12 and directed the search. OpenAI Codex (GPT-6) found B19027, analysed it
and wrote the proof. See [credits](verify_b19027/CREDITS.md) for maxilism’s return method and
the earlier developments. Added 2026-12-19.

## Superseded entry | U18

    1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RI0RF_0RG1RH_1RA1RF_1RE0RA_0RJ1LB_0LC1RZ

U18 halts from a blank tape with **f_(ω+1)⁷(362) < σ < t − 1**. The superscript means seven iterations.
The final instruction, J1, writes a one on a one and moves right into Z. The score σ includes that write.
The step count t includes that move. BusyCoq counts t − 1 steps.

The machine repeatedly tests the cells to the right of E0. The first five changes of path start new rounds.
The sixth leads to the halt. Each round uses the size accumulated so far to set its number of repetitions.

- The [write-up](1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RI0RF_0RG1RH_1RA1RF_1RE0RA_0RJ1LB_0LC1RZ.md) explains the table, the six rounds and the lower bound.
- [`ten_state_bound`, `every_run` and `BB10_lower`](verify_u18/Cross/Complete.v) give the Coq statements.
- The [proof guide](verify_u18/PROOF.md) works through the opening, the return and the six changes of path.
- The [rebuild instructions](verify_u18/) cover the 263 modules, 60 assumption checks and `coqchk`.
  CI jobs `bb10-u18` and `bb10-u18-examples` check the proof and the examples.

Jeff Ketchersid found [G12](../BB7/verify_g12/) and directed the search. OpenAI Codex (GPT-6) found U18,
analysed it and wrote the proof. See [credits](verify_u18/CREDITS.md) for maxilism’s return method and the
earlier Coq developments. Added 2026-12-18.

## Superseded entry | n1

U18 replaces n1 on the strength of the new lower bound. The proofs here leave the two running times uncompared.

    1RB0RA_1LC1LF_1RD0LB_1RA1LE_1LI0LC_0RG1LD_1RH1LG_1LC0RG_0LJ0LI_1RZ0LC

Halts from the blank tape; J0 (`1RZ` in the string) is the halt, so σ = N + 1, where N is the number of ones when J0
is read. Machine-checked, with the standard fast-growing hierarchy and no axioms:

    f_(ω+1)((3T − 13)/7 − 2) < N < f_(ω+1)(6T),      T = 2↑^37 3        (fgh_level)

so its level is exactly ω+1. Also machine-checked: the exact score as an explicit recursion of Knuth arrows
(`score_exact`, `score_closed_unfolded`), N > G^((6T−19)/7)(33) with G(x) = 2↑^(x+1) 3 (`sigma_lower_bound`),
σ > Graham's number (`beats_graham`), and that it beats the BB(10) champion of Racheline (2024) against that
machine's own Coq-proved exact score (`beats_champion`).

- [`1RB0RA_..._0LJ0LI_1RZ0LC.md`](1RB0RA_1LC1LF_1RD0LB_1RA1LE_1LI0LC_0RG1LD_1RH1LG_1LC0RG_0LJ0LI_1RZ0LC.md): the write-up
  (how it works, the rules, the run, the exact score, size, comparisons, verification status, credit).
- [`verify/`](verify/): the Coq proofs (busycoq `bd2e36f`, Coq 8.20.1). `verify/BB10_n1_selfcontained.v` is one file
  that needs only the Coq standard library (`coqc BB10_n1_selfcontained.v`, about 13 minutes); `verify/multifile/`
  is the same development on busycoq (`compile_clean.sh`, about 20 minutes, then a probe that re-checks the table
  entry by entry). Not built in CI; the recorded from-scratch builds are in `verify/VERIFICATION.txt`.
- [`tools/bb10_n1_writeup_chk.py`](tools/bb10_n1_writeup_chk.py): an independent literal simulator that re-checks
  every rule of the write-up on concrete instances.
- [`screen/`](screen/): the heuristic candidate screen that found n1, with its data. Its verdicts are not claims.

Found and proved in this project, 2026-10-08. n1 runs the computation of champ35 (the BB(8) entry of this repository
until 2026-10-18, [`../BB8/`](../BB8/)) and then a countdown of about 0.43·T periods, each one f_ω-sized step.
