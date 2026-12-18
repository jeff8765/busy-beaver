# W208-I and three other nine-state machines

~~~text
W208-I  1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RI0LB_0LB1RZ
Ones    1RB0LE_1RC0RG_1RD0RA_1LC1RZ_1LA1LF_1RE0LF_0RH1RA_1RI1RG_1RF1RH
Equal   1RB0LF_0RC0RG_1LB1RD_0LE1RZ_1RF0LE_1LA1LE_0RH1RA_1RI1RG_1RE1RH
Time    1RB0LG_0RC0RH_1LB0RD_1LE1RZ_1RF1RI_1RG0LF_1LA1LF_0RI1RA_1RE1RH
~~~

All four machines have the same **Coq lower bound** on the number of ones
and the number of steps from a blank tape in A. With $\Delta=f_{\omega+1}$,

$$\Delta^6(273)<\sigma<t.$$

The superscript denotes iteration. We include the transition to Z, with its write
and move. The last instruction is I1 for W208-I and D1 for the other three.
It writes one on one in all four cases.

## A longer test

[Jeff Ketchersid's G12](../BB7/verify_g12/) has a proved score above $\Delta(30)$.
Replace its E0 halt **1RZ** by **0RH** and add H with row **0LB1RZ**.
This gives the eight-state reference W208. At every visit to H used below,
the current cell is zero. W208 simply executes **0LB**.

For W208-I, change H to **1RI0LB** and add I with row **0LB1RZ**.
On the pair **00**, H0, I0 and B1 execute **1RI, 0LB, 0LB**.
B1 erases the one written in H. This rejoins the reference with the same
head position and tape, taking two more steps. On **01**, H0 and I1
execute **1RI, 1RZ** and halt.

The [five-round argument](verify_w208/proof/PROOF.md) locates the first **01**
on the fifth switch of the return map. Only the prefix of W208 up to this
event is used. Each successful test is counted once.

## Comparing the four runs

Let $T,S$ be the time and score of W208-I, and $k$ the number of successful
tests after the common opening. Then $k\ge\Delta^5(273)$.

| Machine | Steps | Final ones |
|---|---:|---:|
| W208-I | $T$ | $S$ |
| Ones | $T+4$ | $S+1$ |
| Equal | $T+2k+8$ | $S$ |
| Time | $T+4k+10$ | $S-1$ |

Thus Time runs longest among these four, and Ones leaves the most ones.
The larger lower bound alone gives no comparison with the actual scores or
times of the other nine-state entries.

To see why the four runs stay together, reflect the tape and rename states
as in [Tables.v](verify_w208/Five/Tables.v). The conventional states A through I
become EGFDABCHI, DAHIFGBCE, DAHIGFBCE and DAHIEGFBC respectively.
After 4, 8, 10 and 12 steps, the four tapes agree, the heads are on the initial
cell, and each machine is in reflected F. Two cells contain ones, the initial
cell and the cell two places to its left.

The machines now have the same transitions outside reflected A0, H and I.
The only way to enter the exceptional part is A0. Consider the three cells
ending under the head, in reflected left-to-right order.

| Machine | Steps on 000 | Result | Steps on 100 | Result at halt |
|---|---:|---|---:|---|
| W208-I | 7 | 010 | 3 | 110 |
| Ones | 7 | 010 | 3 | 111 |
| Equal | 9 | 010 | 5 | 110 |
| Time | 11 | 010 | 5 | 100 |

Every successful test exits immediately to the right in F. The final test
halts on the leftmost of the three cells. No other cell is changed. Interior
visits to A0 during one of these local paths count as part of that path.
The opening and final costs, plus the extra steps on each of the $k$ successful
tests, give the table of differences. [Compare.v](verify_w208/Five/Compare.v)
proves these formulas from a common route to the terminal test.

## Verification and credit

[Complete.v](verify_w208/Cross/Complete.v) proves the score and time bound for
every table in `nine_state_bound`. The theorem `w208_and_relatives` supplies
the exact formulas above. The proof of `order_of_runs` uses uniqueness of
each result, and `BB9_lower` also gives the time bound with BusyCoq's counting
convention. These statements have no replay or return hypotheses.

[Verification instructions](verify_w208/) cover the Coq build and a separate
finite replay. The [five-round argument](verify_w208/proof/PROOF.md) explains
the checks and points to the relevant Coq files.

Jeff Ketchersid directed the search. OpenAI Codex (GPT-6) found and analysed
the four machines and wrote the proofs. [Credits](verify_w208/CREDITS.md)
identify the proof bases, including maxilism's return method.
