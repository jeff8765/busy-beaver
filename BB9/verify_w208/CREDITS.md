# W208-I credits

Jeff Ketchersid found [G12](../../BB7/verify_g12/) and directed the search.
OpenAI Codex (GPT-6) found W208-I and its three relatives in this project, analysed them
and wrote the proof files. The [machine write-up](../1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RI0LB_0LB1RZ.md)
gives the changed transitions, the reference table and the comparison of the four runs.

## Proof bases

* G12 has seven states and proved score above f_(ω+1)(30).
  W208 redirects its E0 halt to a probe. W208-I extends that probe by one cell.
  The [U166 package](../../BB8/verify_u166/) uses the same counter representation
  and has a four-round Coq bound of f_(ω+1)⁵(273). W208-I uses five rounds.
* [BusyCoq](https://github.com/meithecatte/busycoq/tree/bd2e36f6aa204eb011742d2ca6c8741102b2e59e)
  supplies the machine semantics. See its [license](https://github.com/meithecatte/busycoq/blob/bd2e36f6aa204eb011742d2ca6c8741102b2e59e/LICENSE)
  and [LibTactics license](https://github.com/meithecatte/busycoq/blob/bd2e36f6aa204eb011742d2ca6c8741102b2e59e/LICENSE-LibTactics).
  The parser and time lemmas in [G12](G12/) and the reflected sweep in [Seven](Seven/)
  adapt the corresponding U166 files for the nine-state alphabet of machine states.
  Shared supporting sources are identified in [sources.sha256](sources.sha256).
* [maxilism's 1RB proof](https://github.com/maxilism/busy-beaver-research/tree/b7bb428532b01a91bcb054c0b6bf03d83a3b157b/support/verification/bb-x-2/g12-return)
  gives an on-paper bound of f_(ω+1)²(38) for a different eight-state machine.
  © 2026 maxilism, [Creative Commons Attribution 4.0 International](https://creativecommons.org/licenses/by/4.0/).
  The return argument uses the pulse descent, 5-adic linearization, affine renewal,
  separation by epoch and change of reference from that work.
  The [U166 credits](../../BB8/verify_u166/CREDITS.md) identify the adapted Coq and Python files.
  [six.py](proof/six.py) uses that engine with an extra return, different projected residues,
  an explicit three-cell test and a new terminal word.
  The [return proofs](Return/) develop the modular calculations and certified tape interpreter
  for these two probes. The [five-round proofs](Five/) treat the new parameters,
  the blank starts, the common computation and the exact times and scores.
  The [five-round execution](Cross/) uses the shared [return induction](../../BB8/verify_u166/Round/)
  and [growth and interval lemmas](../../BB8/verify_u166/Repair/).

Adapted material is available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
Attribution does not imply endorsement.
