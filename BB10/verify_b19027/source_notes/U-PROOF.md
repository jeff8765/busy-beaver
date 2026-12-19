# Six rounds with a common 140-fold return

Use the conventions of [Fgh.v](../GCert/Fgh.v) and [Growth.v](../UReturn/Growth.v).

$$
f_0(x)=x+1,\qquad f_{i+1}(x)=f_i^x(x),\qquad
\Omega(x)=f_x(x),\qquad \Delta(x)=\Omega^x(x)=f_{\omega+1}(x).
$$

Superscripts on functions denote iteration. For the ten-state machine U18 we prove

$$
\Delta^7(362)<\sigma<t-1.
$$

Here $\sigma$ denotes the final number of ones and $t$ includes the last write and move. The main ingredient is a long sequence of changes in the return time. An ordinary pass produces enough growth for one application of $\Omega$. When the path changes, the accumulated growth controls **how many ordinary passes occur in the next round**. Each such round yields a new application of $\Delta$. Six rounds follow the opening.

## 1. Literal steps

The machine in [Five/Tables.v](../UFive/Tables.v) starts on zeros in A. Reflect the tape and keep the printed state names. In this description an original L move increases the coordinate. Let the initial head position be 0. Write $X=10$, $Y=00$ and $P=10110$. After 2,019 steps the head is in state C at 61 and positions −42 through 60 contain

$$
P^3 X Y^2 X^2 (Y X^4)^5 Y^2 X^{12}.
$$

Word powers denote concatenation. The remaining cells are zero. [GBlank.v](../USeven/GBlank.v) and [GEntry.v](../USeven/GEntry.v) prove the entrance in internal coordinates. The internal names EGFDABC correspond to the printed ABCDEFG. The extra state H implements the path through F1. The later instruction E0 tests the neighbouring cells. Both successful tests leave the displayed word intact.

| Word | Starting state and position | Ending state and position | Steps |
|---|---|---|---:|
| 10 | E at 1 | B at 1 | 2 |
| 000 | E at 2 | C at 1 | 3 |

Positions in this table start at 0 on the left. [Route.v](../UReturn/Route.v) specifies the tests and [Tables.v](../UFive/Tables.v) proves them from the transition table. All cells outside each displayed block are unchanged. The only halting instruction is J1.

## 2. Programs for the eight finite pieces

Each plan acts both on a tape word and on a list of integer counters. A batch describes an entire repeated script, with the number of repetitions fixed by the counters. Each batch counts once under actions. A probe is a successful call to the test in Section 1. The return called Base1 is reused throughout all six rounds.

| Piece | Plans | Actions | Folds | Batches | Probes |
|---|---:|---:|---:|---:|---:|
| Prefix | 16,276 | 403,442 | 797 | 4,033 | 36 |
| Base1 | 2,836 | 69,997 | 140 | 707 | 6 |
| Bridge1 | 9,418 | 230,688 | 459 | 2,342 | 24 |
| Bridge2 | 11,591 | 280,207 | 563 | 2,841 | 28 |
| Bridge3 | 11,109 | 275,240 | 560 | 2,790 | 25 |
| Bridge4 | 9,172 | 227,818 | 460 | 2,307 | 23 |
| Bridge5 | 13,192 | 327,245 | 618 | 3,242 | 27 |
| Bridge6 | 7,987 | 197,989 | 439 | 2,049 | 30 |

Let $N_i$ be the number of repetitions of Base1 during round $i$. There are 81,581 stored plans and $193+6\sum_i N_i$ successful probes in the run. [Verified.v](../UFive/Verified.v) checks the word at every join. [Passage.v](../UFive/Passage.v) combines these tape computations with the actual counts and counter executions obtained below. After Bridge6 the remaining path takes the machine to J1.

## 3. Two checks specific to the opening

The counter arithmetic keeps low digits at 2, 3 and 5. The opening needs extra digits, including more than the 1,051 base-five digits used for the ordinary return. [Wide.v](../URound/Wide.v) establishes a common residue modulo $2^{4096}3^{351}5^{1536}$. The modular power in [PowerWide.v](../UReturn/PowerWide.v) certifies $y=2^x\bmod 5^{1536}$. Using $40y-8\equiv x\pmod{4\cdot5^{1536}}$ gives a fixed residue for the pulse recurrence. [examples.py](../u_examples.py) recomputes that power independently.

A second issue arises at plan 11,627, numbering plans from zero. Let $a$ and $b$ denote the fourth and seventh word counts. They satisfy

$$
2b-5a=34.
$$

To see why, multiply the equation by 50 and work backwards through the preceding 112 plans. At a deletion, one may use the deleted counter's known value to eliminate the unknown repeat count. The factor of 50 makes the intermediate coefficients integral. [Back.v](../URepair/Back.v) checks this calculation all the way back to the identity $0=0$ before plan 11,515.

Plan 11,627 changes these two counts by $-40q$ and $-100q$ for some $q$. This preserves the equation. When $a$ reaches its stopping value 12, $b$ is therefore exactly 47. [Tied.v](../UCross/Tied.v) proves both deletions are valid. [Joint.v](../UCross/Joint.v) joins this step to the rest of the opening.

## 4. Why the path changes six times

There are two independent coordinates, the level and the second stored entry. Relative to the pulse center $Q$ their reference values are $Q/2-6$ and $Q/2-8$. The first stored entry has the same return coefficients as the second. The linear part of the 140-fold return has rank one. Its projection row is $(1364,-1003)$ and its normalized column is $(1,1)^T/361$. Write $\lambda$ for the nonzero eigenvalue. The valuations are

$$
(v_2(\lambda),v_3(\lambda),v_5(\lambda))=(-154,22,-109).
$$

Every ordinary return exposes 704 further powers. [Ordinary.v](../UCross/Ordinary.v) checks the return and its dependence on those new powers. In particular the matrix alone would leave the choice of branch undetermined. The inputs have different shifts even though the regular program and the projection are shared.

Let $K_i$ be the pulse depth of the pivot entering round $i$. Its residue is $202$ modulo $436$ by [SwingMod.v](../UReturn/SwingMod.v). Each $N_i$ is specified by $K_i=109N_i+b_i$. If $v_i$ is the five-adic valuation of the projected coefficient of the pivot, the decisive order on leaving the regular path is $\eta_i=b_i+1+v_i$.

| Round | $b_i$ | $v_i$ | $\eta_i$ | Unit modulo $5^{23}$ |
|---|---:|---:|---:|---:|
| 1 | 311 | -109 | 203 | 7986326721590607 |
| 2 | 202 | -23 | 180 | 2259663139173069 |
| 3 | 311 | -105 | 207 | 5124896295806901 |
| 4 | 202 | -51 | 152 | 11559569984499281 |
| 5 | 311 | -108 | 204 | 4436533859489018 |
| 6 | 202 | -80 | 123 | 21373761396983 |

The short residues serve as checksums. [Switches.v](../UReturn/Switches.v) and [Profiles.v](../URound/Profiles.v) use higher precision and prove the six sets of conditions for [RoundTrip.v](../URound/RoundTrip.v). Until the specified count is reached, the current digits select the same ordinary script. At that count they select the exceptional script. Each of the first five exceptional passages establishes the input needed by the following round. The sixth reaches the terminal tape.

## 5. Growth and termination

The opening selects 363 exposures. [Rise.v](../URepair/Rise.v) starts the chain at rank 2, checks 361 links through rank 2,580 and connects the chain to the pivotal exposure at rank 2,583. [Growth4.v](../UFour/Growth4.v) gives a size at least $\Delta^2(362)$ at the end of the first round.

For consecutive sizes $a_j,a_{j+1}$ inside a round, an exposed level $k\ge a_j+2$ gives $\mathrm{big}(k,2)\le4a_{j+1}$. At the restart the new source level is at least two above the preceding certified size. The estimate on the restart count gives another application of $\Delta$. [Six.v](../UFive/Six.v) repeats the argument through round six, whose final size is at least $\Delta^7(362)$.

Bridge6 leaves a height strictly greater than that size. The terminal word contains a variable run of $X$ before the last $P$. The final turn traverses that run by induction. It then enters the block `1000110110101010110` at position 18 in F. The next 19 steps leave `1001101110101001110` and halt at position −1. [Final.v](../UFive/Final.v) checks the surrounding word and counts the ones, including those storing the height. [Complete.v](../UCross/Complete.v) proves the claimed score and time bounds on the literal blank-tape run.
