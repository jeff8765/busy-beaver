# g101474 | Nine states, two symbols

    1RB1RG_1RC0LB_1LD1LB_1RE0LC_1LH0RF_0RG1RD_1RA1RF_1RG1LI_1RZ0LH

Starting in A on a blank tape, g101474 halts with **one more one** than [g97875](1RB1RG_1RC0LB_1LD1LB_1RE0LC_1LH0RF_0RG1RD_1RA1RF_1RG0LI_1RZ1LH.md).
Both scores exceed $f_{\omega+1}^{\,6}(538)$, with the superscript counting iterations.
The [joint proof](verify_g97875/PairCross/Complete.v) also shows that g97875 runs $2k$ steps longer,
where $k\ge f_{\omega+1}^{\,5}(538)$ is the number of successful tests.

| Read | A | B | C | D | E | F | G | H | I |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | 1RB | 1RC | 1LD | 1RE | 1LH | 0RG | 1RA | 1RG | 1RZ |
| 1 | 1RG | 0LB | 1LB | 0LC | 0RF | 1RD | 1RF | 1LI | 0LH |

Only H1 and I1 differ from g97875. The new instructions are `1LI` and `0LH`.
On each successful test these save two steps and leave the same tape. The last test takes five steps
and leaves `11011` in place of `10101` in the reflected coordinates of the proof.
The score includes the last write of one on zero at I0. Time includes that move into Z.

[Joint write-up and comparison with W208-I](1RB1RG_1RC0LB_1LD1LB_1RE0LC_1LH0RF_0RG1RD_1RA1RF_1RG0LI_1RZ1LH.md) · [Proof guide](verify_g97875/PAIR.md) · [Verification](verify_g97875/)

Jeff Ketchersid directed the search. OpenAI Codex (GPT-6) found both machines, analysed them
and wrote the proofs. See [credits](verify_g97875/CREDITS.md) for the earlier work.
