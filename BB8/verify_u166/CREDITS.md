# U166 sources and credit

Jeff Ketchersid's Busy Beaver project, December 2026. The search, analysis and proof files were developed
with OpenAI Codex (GPT-6). W205 and W211 were open cases from a search of G12 variants.
Checking other blank start states gave U166. The [machine write-up](../0RB0RC_0LC1RZ_0RD1RH_1RE1RC_1RF1RD_1RG0LF_1LH1LF_1RA0LG.md)
identifies the changed instructions and compares the bounds.

OpenAI Codex (GPT-6), working on the U166 and W208-I proofs in parallel, wrote the Coq return induction,
the tape and arithmetic certificate checkers, the modular calculations and the exact visit comparison.
The proofs share [the word, pulse and switch lemmas](../../BB9/verify_w208/Return/),
[the checker and induction](Round/), and [the growth and cancellation lemmas](Repair/).
The two certificates in [hints](hints/) describe the first change of return and the final exit.
Six more come from [W208-I](../../BB9/verify_w208/hints/).

## Earlier machines and proofs

* Jeff Ketchersid's [G12](../../BB7/verify_g12/) has seven states and score above f_(ω+1)(30).
  The [direct eight-state extension](../verify_g12/) has score above f_(ω+1)(97) and time below f_(ω+1)(98).
  The U166 analysis uses the same evaluator and fast-growing hierarchy.
* ctpoyo and GPT 6.3 Astra redirected F1 in an eight-state machine with E0 = 1LD and lower bound f_(ω+1)(71).
  [G12-8S](../verify_split/) changed E0 to 0LC and has score above f_(ω+1)(172).
  FourTM and Seven adapt the tape transfers. Here F1 stays 1RD and E0 enters H.
  The parser, step counting, terminal score and counter estimates use the G12 proofs in this repository.
  In the reflected table, ABCDEFGH in the W211 proof correspond to EGFDABCH, with H called stH.
* [BusyCoq](https://github.com/meithecatte/busycoq/tree/bd2e36f6aa204eb011742d2ca6c8741102b2e59e)
  supplies the simulation infrastructure. See its [license](https://github.com/meithecatte/busycoq/blob/bd2e36f6aa204eb011742d2ca6c8741102b2e59e/LICENSE)
  and the [LibTactics license](https://github.com/meithecatte/busycoq/blob/bd2e36f6aa204eb011742d2ca6c8741102b2e59e/LICENSE-LibTactics).

## Return argument and code

[maxilism's 1RB proof](https://github.com/maxilism/busy-beaver-research/tree/b7bb428532b01a91bcb054c0b6bf03d83a3b157b/support/verification/bb-x-2/g12-return)
gives the on-paper lower bound f_(ω+1)²(38) for a different eight-state table.
© 2026 maxilism, [Creative Commons Attribution 4.0 International](https://creativecommons.org/licenses/by/4.0/).
The U166 proof uses its epoch argument, pulse descent, 5-adic linearization, affine renewal and change of reference.

* [Pulses.v](Return/Pulses.v) comes from that source. [Growth.v](Return/Growth.v),
  [Stable.v](Four/Stable.v) and [Terminal.v](Four/Terminal.v) adapt arithmetic and tape arguments
  in Bound.v, Pulses.v and Tape.v to the new parameters and words.
* The files fast.py, induct.py, phase.py, replay.py, route2.py and scalar.py in [proof](proof/)
  adapt the corresponding 1RB programs. Some arithmetic routines are unchanged.
  The new calculation uses a different opening, a larger modulus, new marker and separation checks,
  and different dimensions for the return maps.
* verify.py adapts the joined calculation and induction checks. pulse.py uses four multipliers and
  higher precision. The written argument treats three changes of return before the exit,
  two comparisons within an epoch and the two extra steps from the E start.

The adapted material is available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
Attribution does not imply endorsement.
