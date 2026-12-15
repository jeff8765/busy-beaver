# BB8/: 8 states, 2 symbols

## Current time entry | G12-8D

    1RB1RH_1RC0LB_1LD1LB_1RF0RE_1RZ1LF_0LC0RG_0RH1RD_1RA1RG

G12-8D has the same score σ as G12-8S. Its running time u is over 10.5% longer
than the time t of G12-8S, including the final step in both cases.

    f_(ω+1)(172) < σ < t < u < f_(ω+1)(173)
    graham(173) < σ < t < u < graham(174)
    21t + 2σ + 15 ≤ 19u
    σ mod 10^12 = 297662721693

- The [write-up](1RB1RH_1RC0LB_1LD1LB_1RF0RE_1RZ1LF_0LC0RG_0RH1RD_1RA1RG.md) gives the four changed slots in common labels and explains how one old step becomes three.
- [`detour_link` and `detour_result`](verify_detour/Detour/DResult.v) compare the printed tables from a blank tape.
  G12-8D halts on E0. Its last `1RZ` restores the one erased on the preceding step.
- [`verify_detour/`](verify_detour/) gives the Coq proof and rebuild instructions. The CI job `bb8-detour`
  checks [seven statements](verify_detour/Probe/Statements.v).

Jeff Ketchersid found G12 and directed the search. OpenAI Codex (GPT-6) found and analysed
G12-8D and wrote its Coq proof on 2026-12-15.

## Joint score entry | G12-8S

    1RB1RG_1RC0LB_1LD1LB_1RE0LC_0LC0RF_0RG1RH_1RA1RF_1RE1RZ

This extension of [G12](../BB7/verify_g12/) redirects F1 to H and sets E0 to `0LC`.
It halts on a blank tape with H reading one. The running time t includes the final `1RZ`.

    f_(ω+1)(172) < σ < t < f_(ω+1)(173)
    graham(173) < σ < t < graham(174)
    σ mod 10^12 = 297662721693

- The [write-up](1RB1RG_1RC0LB_1LD1LB_1RE0LC_0LC0RF_0RG1RH_1RA1RF_1RE1RZ.md) explains the 321 folds and the four repetition counts in the last word.
- [`verify_split/`](verify_split/) gives the Coq proofs and rebuild instructions.
  Start with [`exact_split` and `BB8_lower172`](verify_split/Split/UResult.v)
  and [`split_digits`](verify_split/Split/Digits.v).
- [`compare_direct`](verify_split/comparison/Split/Compare.v) places the entire time of G12-8
  below the score of G12-8S, using the same parser and convention for the last step.

Found in this project, 2026-12-15, by changing one transition of the December 2026 machine of ctpoyo and
GPT 6.3 Astra. The [Champions table](https://wiki.bbchallenge.org/wiki/Champions) lists that machine with the bound f_(ω+1)(71).
It already has the F1 redirect and the state H, with `1LD` at E0. We tried all 32 running transitions at E0,
and `0LC` gave G12-8S. The bounds above are for G12-8S only.

## Direct extension | G12-8

    1RB1RG_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_0LD1RZ

A direct extension of [G12](../BB7/verify_g12/) with E0 redirected to a new state H.
It halts from the blank tape on H1. The last instruction `1RZ` counts as a step and preserves the score.

    f_(ω+1)(97) < σ < t < f_(ω+1)(98)             (exact_eight)
    graham(98) < σ < t < graham(99)               (exact_eight)
    σ mod 10^12 = 950039047533                    (eight_digits)

- The [write-up](1RB1RG_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_0LD1RZ.md) gives the tape encoding, 183 folds and final score formula.
- [`verify_g12/`](verify_g12/) has the proofs and rebuild instructions.
  Read [`exact_eight`](verify_g12/G12/UResult.v), [`eight_digits`](verify_g12/Tail/TailDigits.v)
  and [`BB8_lower97`](verify_g12/G12/GEight.v). The [assumptions check](verify_g12/Probe/Statements.v)
  covers eight theorems.
- The lower bound on σ exceeds M8's upper bound below. The December machine of roromachine14
  takes fewer steps than this machine writes ones ([`december_records`](verify_g12/Roro/Compare.v)).

Found in this project, 2026-12-15.

## Earlier entry | M8

    1RB0RA_1LC1LF_1RD0LB_1RA1LE_1LH0LC_1RG1LD_0RG0RF_1RG---

Halts from the blank tape (in state H reading 1, on the undefined transition H1) with score σ, where, machine-checked
with the standard fast-growing hierarchy and no axioms,

    f_ω(f_ω(f_ω(12))) < σ < f_ω(f_ω(f_ω(13)))        (m8_fgh3)

More precisely f_ω(f_ω(6·(2↑^13 3) + 2)) < σ < f_ω(f_ω(6·(2↑^13 3) + 3)) (`m8_bracket`), and
f_(ω+1)(3) < σ < f_(ω+1)(4) (`m8_coarse`); the exact score is an explicit recursion (`m8_score_exact`).

- [`1RB0RA_..._0RG0RF_1RG---.md`](1RB0RA_1LC1LF_1RD0LB_1RA1LE_1LH0LC_1RG1LD_0RG0RF_1RG---.md): the write-up (the
  reduction from C04, the run, the score, verification status, credit).
- [`verify_m8/`](verify_m8/): the Coq proofs (busycoq `bd2e36f`, Coq 8.20.1). To check the claims, read `Defs.v` and
  `Statement.v`: `m8_halts`, `m8_fgh3`, `m8_bracket`, `m8_coarse`, `m8_score_exact`, `m8_beats_bb8`,
  `m8_beats_champ35`, `m8_beats_fw2`, and `m8_table` (the table against the machine string). The proof is built on
  C04's ([`../BB9/verify_c04/`](../BB9/verify_c04/)). CI job `bb8-m8` builds C04's tree, `verify/` and this layer
  from scratch and requires twenty closed `Print Assumptions` reports.

M8 is the BB(7) champion of Kropitz (2025) with its halt E0 redirected to a new state H. It was obtained by reducing
the 9-state machine C04 (two states of C04 do what one transition of M8 does), in this project, 2026-10-18.

## Superseded

| machine | entry | superseded by | why its files remain |
|---|---|---|---|
| `1RB0RA_1LC1LF_1RD0LB_1RA1LE_1RZ0LC_1RG1LD_1LC0RH_1RG1LF` (champ35): σ = 12·(2↑^37 3) + 59 exactly (Coq) | 2026-10-04 to 2026-10-18 | M8 (`m8_beats_champ35`) | `verify_m8/Beats8.v` loads [`verify/`](verify/) to compare M8 with its exact count; CI job `bb8` builds it. The BB(10) and BB(12) entries begin by running its computation. |

- [`1RB0RA_..._1RG1LF.txt`](1RB0RA_1LC1LF_1RD0LB_1RA1LE_1RZ0LC_1RG1LD_1LC0RH_1RG1LF.txt): its analysis, in the
  notation of the BB(7) champion's wiki page.
- [`verify/`](verify/): its Coq proofs (`halt`, `score_exact`, `sigma_lower_bound`, `sigma_lower_bound_strong`; no
  axioms).

## Tools

- [`tools/ligocki_notation.py`](tools/ligocki_notation.py): a cell-by-cell simulator that extracts the
  `B(a; b, ..., z)` configurations and rules of champ35 and of the BB(7) champion.
