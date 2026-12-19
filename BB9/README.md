# BB9/: 9 states, 2 symbols

## Current entries | g97875 for time and g101474 for score

~~~text
g97875   1RB1RG_1RC0LB_1LD1LB_1RE0LC_1LH0RF_0RG1RD_1RA1RF_1RG0LI_1RZ1LH
g101474  1RB1RG_1RC0LB_1LD1LB_1RE0LC_1LH0RF_0RG1RD_1RA1RF_1RG1LI_1RZ0LH
~~~

Both machines halt from a blank tape with **f_(ω+1)⁶(538) < σ < t**. The superscript counts iterations.
The score includes the last write of a one on zero at I0. Time includes the move into Z.

Let t be the time of g101474, s the score of g97875 and k the number of successful tests.
Then k ≥ f_(ω+1)⁵(538).

| Machine | Time | Score |
|---|---:|---:|
| [g97875](1RB1RG_1RC0LB_1LD1LB_1RE0LC_1LH0RF_0RG1RD_1RA1RF_1RG0LI_1RZ1LH.md) | t + 2k | s |
| [g101474](1RB1RG_1RC0LB_1LD1LB_1RE0LC_1LH0RF_0RG1RD_1RA1RF_1RG1LI_1RZ0LH.md) | t | s + 1 |

The machines differ on H1 and I1. Each successful test takes 18 steps in g97875 and 16 in g101474.
Both final tests take five steps. The second machine then has one more one on the tape.
Each machine leaves more ones than **any** W208-I variant takes steps.

- [The joint write-up](1RB1RG_1RC0LB_1LD1LB_1RE0LC_1LH0RF_0RG1RD_1RA1RF_1RG0LI_1RZ1LH.md) and [proof guide](verify_g97875/PAIR.md) explain the five rounds.
- [`pair_runs`, `order_of_runs`, `nine_state_bound` and `BB9_lower`](verify_g97875/PairCross/Complete.v)
  give the two runs, their differences and the lower bounds.
- [`seven_runs` and `compare_any`](verify_g97875/Meter/Compare.v) compare the runs with W208-I and G12-9B.
  The [upper bound](verify_g97875/Meter/Envelope.v) on all four W208-I times is f_(ω+1)⁶(456).
- [Verification](verify_g97875/) covers 528 Coq modules, 105 closed checks and `coqchk`.
  CI jobs `bb9-g97875` and `bb9-g97875-examples` check the proof and the examples.

Jeff Ketchersid found G12 and directed the search. OpenAI Codex (GPT-6) found both machines, analysed
them and wrote the proofs. See [credits](verify_g97875/CREDITS.md) for maxilism’s return method and
the earlier developments. Added 2026-12-19.

## Superseded entry | W208-I and three relatives

~~~text
W208-I  1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RI0LB_0LB1RZ
Ones    1RB0LE_1RC0RG_1RD0RA_1LC1RZ_1LA1LF_1RE0LF_0RH1RA_1RI1RG_1RF1RH
Equal   1RB0LF_0RC0RG_1LB1RD_0LE1RZ_1RF0LE_1LA1LE_0RH1RA_1RI1RG_1RE1RH
Time    1RB0LG_0RC0RH_1LB0RD_1LE1RZ_1RF1RI_1RG0LF_1LA1LF_0RI1RA_1RE1RH
~~~

All four halt from a blank tape with **f_(ω+1)⁶(273) < σ < t**, counting the final write and step.
W208-I replaces [G12](../BB7/verify_g12/)'s E0 halt with a test of the next two cells.
The first test of **01** after a sequence of **00** tests occurs on the fifth switch.
The final **1RZ** writes one on one for each machine.

Let T and S be the time and score of W208-I and k the number of successful tests.
Then k ≥ f_(ω+1)⁵(273).

| Machine | Time | Score |
| --- | ---: | ---: |
| W208-I | T | S |
| Ones | T + 4 | S + 1 |
| Equal | T + 2k + 8 | S |
| Time | T + 4k + 10 | S − 1 |

- [`w208_and_relatives` and `order_of_runs`](verify_w208/Cross/Complete.v) give the exact formulas and order.
  Time runs longest, and Ones leaves the most ones.
- [`nine_state_bound`](verify_w208/Cross/Complete.v) gives the bound for every table.
  `BB9_lower` also proves it for any common upper bound on the BusyCoq step counts.
- The [write-up](1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RI0LB_0LB1RZ.md) describes the common computation.
  [Verification](verify_w208/) gives the Coq build and an independent Python replay.

[`stronger_than_bank_target`](verify_w208/Cross/Complete.v) proves that the new lower bound
exceeds G12-9B's f_(ω+1)(f_ω³(36)). The [later comparison](verify_g97875/Link/Runs.v) also proves that
every W208-I variant leaves more ones than G12-9B takes steps.

Jeff Ketchersid directed the search. OpenAI Codex (GPT-6) found and analysed the machines
and wrote the proofs. [Credits](verify_w208/CREDITS.md) include the proof bases.

## Superseded entry | G12-9B

    1RB1LF_0LC1LI_1LD1LB_1LE1LA_1LF0RE_1RG1RE_1LH0RF_1RZ0LB_1LH1RF

This machine writes a row of five-bit blocks and consumes one per round.
Each round takes a lower bound x to at least f_ω(x). With K = f_ω(f_ω(f_ω(36))),

    f_(ω+1)(K) < σ < t        (bank_result)
    graham(K + 1) < σ         (bank_graham)

The machine starts in A on a blank tape. H0 is `1RZ` and adds one step and one to the score.

- The [write-up](1RB1LF_0LC1LI_1LD1LB_1LE1LA_1LF0RE_1RG1RE_1LH0RF_1RZ0LB_1LH1RF.md) explains the six preparatory folds and the countdown.
  [`verify_bank/`](verify_bank/) has the Coq sources and rebuild commands.
- [`bank_explicit`](verify_bank/Bank/BFinish.v) expands the hierarchy bound.
  [`compare_countdowns`](verify_bank/Bank/BCompare.v) places G12-9's entire time below G12-9B's score.
- [`compare_r4`](verify_bank/R4/RLink.v) proves the same strict comparison for
  [maxilism's December R4_1](https://wiki.bbchallenge.org/wiki/Champions), including the last step.
  The [R4_1 table](verify_bank/R4/RTicks.v) differs from Q9 at B0, C1, D1 and H1.

Jeff Ketchersid found [G12](../BB7/verify_g12/), proved above f_(ω+1)(30), and directed this search.
In the working labels of G12's sweep proof, G12-9B changes B1 from `1LD` to `1LH` and E1 from `1LC` to `1LI`.
It adds H = `1LA1RF` and I = `1RB1LF` and starts in I. OpenAI Codex (GPT-6) found and analysed
the new machine and wrote the Coq proof and comparisons on 2026-12-15.

## Superseded entry | G12-9

    1RB0LF_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_1RZ0RI_0LB0RD

A [G12](../BB7/verify_g12/) extension that changes A1 and redirects E0 to a two-state countdown.
It halts from the blank tape on H0. The final `1RZ` adds one step and one to the score.

    f_(ω+1)(f_9(f_9(100))) < σ < t               (explicit_nine)
    f_(ω+1)(b) < σ < t < f_(ω+1)(b + 1)         (exact_countdown)
    graham(b + 1) < σ < t < graham(b + 2)        (exact_countdown)
    σ mod 10^12 = 152938062305                    (exact_countdown)

Here b is [`rounds`](verify_g12/G12/ZStart.v), with f_10(2) < b < f_10(3)
([`level_ten`](verify_g12/G12/ZCeiling.v)).

- The [write-up](1RB0LF_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_1RZ0RI_0LB0RD.md) explains how the machine builds and consumes the counter.
- [`verify_g12/`](verify_g12/) has the proofs and rebuild instructions.
  Read [`exact_countdown`](verify_g12/G12/ZNine.v) and [`explicit_nine`](verify_g12/G12/ZCeiling.v).
  The [assumptions check](verify_g12/Probe/Statements.v) covers eleven theorems.
- [`both_records`](verify_g12/Compare/Faster.v) proves that Q9's score and its time through the final step
  are both smaller than the score of G12-9.

Found in this project, 2026-12-15.

## Superseded entry | Q9

    1RC1RA_1RA0RG_0RD0LH_0LE0LD_0LF1LE_1RB1LF_0LD0RA_1LG0LI_1LH1RZ

Found by Teruhashisama and Gemini (November 2026; the bbchallenge wiki lists it as claimed, with a Lean proof in the
finders' repository that was not checked here). Halts from the blank tape in state I reading 1 (I1 = `1RZ`, undefined
in the Coq files), so σ = N, the number of ones at the halt. Machine-checked, with the standard fast-growing hierarchy
and no axioms:

    f_(ω+1)(f_4(f_3(f_2(8)))) < σ        (q9_score)
    f_(ω+1)(3↑↑↑3) < σ                  (q9_score_arrow)
    graham(64) < σ                      (q9_score_graham64: Graham's number)
    graham(3↑↑↑3) < σ                   (q9_score_graham333)

The [comparison with G12-9](verify_g12/Compare/Faster.v) gives upper bounds on Q9's score and time.
Q9's original lower bound exceeds h003's proved lower bound. There is no Coq comparison of the two scores,
since h003 has no proved upper bound.

- [`1RC1RA_..._1LG0LI_1LH1RZ.md`](1RC1RA_1RA0RG_0RD0LH_0LE0LD_0LF1LE_1RB1LF_0LD0RA_1LG0LI_1LH1RZ.md): the write-up
  (block encoding, local rules, epochs, the 3-adic descent that makes it halt after N1 + 3 rebuilds, the score,
  verification status, credit).
- [`verify_q9/`](verify_q9/): the Coq proofs (busycoq `bd2e36f`, Coq 8.20.1). To check the claims, read
  `q9/Q9Statement.v` and the definitions it names (`verify_q9/README.md`): `q9_table` (the table against a parse of
  the machine string), `q9_halts`, `q9_halting_config`, `q9_score`, `q9_score_arrow`, `q9_score_graham64`,
  `q9_score_graham333`. CI job `bb9-q9` builds it from scratch and requires seven closed `Print Assumptions` reports.

Q9's states A–G are the BB(7) entry before K1, champ_231 (`../BB7/`), with A and B exchanged; champ_231's halt C1 is
redirected (`0LH`) into two new states H and I.

## Superseded entries and proof bases

C7, f3_0RC and C04 are proof bases of h003. C04 also underlies M8, and its proof reuses files from fw2.

| machine | entry | superseded by | why its files remain |
|---|---|---|---|
| [`1RB0RA_..._0LI---_1RI1RC`](1RB0RA_1LC1LF_1RD0LB_1RA1LE_0LH0LC_1RG1LD_0RG0RF_0LI---_1RI1RC.md) (h003): f_ω⁷(12) < σ and f_ω⁶(6·(2↑^13 3) + 2) < σ (`h003_lower7_12`, `h003_lower`); above M8's Coq upper bound (`h003_beats_m8_bound`) | 2026-10-22 (pull request #36) to 2026-11-29 | Q9 (f_(ω+1) level; no Coq comparison, since h003 has no proved upper bound) | Kept as published. [`verify_h003/`](verify_h003/): the Coq proofs (66 files, on an auxiliary 11-state machine that reuses C04's cascade and endgame, with files of `verify_c04/`, `verify_f3/` and `verify_c7/`, checked by `port_check.sh`), built in CI (job `bb9-h003`). |
| [`1RB0RA_..._0LI---_1LC0RA`](1RB0RA_1LC1LF_1RD0LB_1RA1LE_1LH0LC_1RG1LD_0RG0RF_0LI---_1LC0RA.md) (C7): f_ω⁶(12) < σ and f_ω⁵(2·(2↑^13 3)) < σ (`c7_lower6_12`, `c7_lower5`) | 2026-10-22 (pull request #32) | h003 (one f_ω higher) | [`verify_h003/`](verify_h003/) (h003's proof) reuses five of its files (`Res.v`, `KStep.v`, `Ones.v`, `G_pbab.v`, `G_pbc.v`, checked) and ports its `dev/Base.v` (h003's table rows) and `c7/Sim.v`; [`verify_c7/`](verify_c7/) is built in CI (job `bb9-c7`). |
| [`1RB0RA_..._0LI---_0RC1RF`](1RB0RA_1LC1LF_1RD0LB_1RA1LE_1LH0LC_1RG1LD_0RG0RF_0LI---_0RC1RF.md) (f3_0RC): f_ω(f_ω(6·(2↑^13 3) + 3)) < σ (`f3_beats_m8_bound`) | 2026-10-22, pull request #30 to #32 | C7 | The first 9-state machine proved above M8's upper bound. [`verify_c7/`](verify_c7/) and [`verify_h003/`](verify_h003/) run on variants of its auxiliary 11-state machine; `verify_h003/` reuses 38 of its files (33 byte-identical, 5 with the halting tape changed) and `verify_c7/` its `lib/`, `score/Score.v` and (with one table row changed) `dev/Base.v`; [`verify_f3/`](verify_f3/) is built in CI (job `bb9-f3`). |
| [`1RB0RA_..._1RI---_0RI0RF`](1RB0RA_1LC1LF_1RD0LB_1RA1LE_1LH0LC_0RG1LD_0LH1LH_1RI---_0RI0RF.md) (C04): f_ω³(12) < σ < f_ω³(13) (`c04_fgh3`), exact score | 2026-10-18 (pull request #24) to 2026-10-19 | M8 (8 states, the same score; [`../BB8/`](../BB8/README.md)) | The proof base of M8 ([`../BB8/verify_m8/`](../BB8/verify_m8/) builds on [`verify_c04/`](verify_c04/)), and of f3_0RC, C7 and h003 (ported files, checked). CI job `bb9-c04`. |
| [`1RB0RD_..._1RD1RI_1RZ1RA`](1RB0RD_1LC1LC_0RA0LB_1RE1RD_0LG0LF_1LE1LF_0RH1LG_1RD1RI_1RZ1RA.md) (fw2): f_ω(f_ω(465009)) < σ, exact score | 2026-10-17 (pull request #21) to 2026-10-18 | C04 (`c04_beats_fw2`) | Four of its files are copied into `verify_c04/lib/` (CI checks them byte for byte). [`verify_fw2/`](verify_fw2/): stage 1 in CI (job `bb9-fw2`); stage 2, the comparisons, about 2 h, checked locally. |
| [`1RB0RA_..._0RG0RE_0LH1RZ`](1RB0RA_1LC1LF_1RD0LB_1RA1LE_1LI0LC_1RG1LD_0RH0RF_0RG0RE_0LH1RZ.txt) (the 2026-10-07 record): σ = 3·(2↑^(6T−33) 8) + (54T + 26)/5 exactly, T = 2↑^13 3 | 2026-10-07 to 2026-10-17 | fw2 (`fw2_beats_record`) | **Superseded**, kept as published. [`verify/`](verify/) has its Coq proofs (one self-contained file, and the multi-file development with its twin); fw2's stage-2 comparison uses copies of them. Not built in CI. |

## Tools

- [`tools/fw2_writeup_chk.py`](tools/fw2_writeup_chk.py): an independent literal simulator that re-checks the rules
  of fw2's write-up on concrete instances and follows the first 2·10⁸ steps of its run.
