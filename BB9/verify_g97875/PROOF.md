# How the comparison works

## The gap that needs an upper bound

The two lower bounds $\Delta^6(273)$ and $\Delta^6(538)$ alone cannot compare the machines. The extra argument here puts a ceiling of $\Delta^6(450)$ on the final number of ones left by W208-I and its three relatives. This leaves a gap of 88 in the argument. The time argument below controls the steps before that last write and includes the move into Z.

All runs use [run_Z](G12/GEndpoint.v), whose last counted tick writes, moves and enters Z. The finite hierarchy starts with $f_0(x)=x+1$ and sets $f_{i+1}(x)=f_i^x(x)$. The two developments use the same [finite hierarchy](GCert/Fgh.v). Coq can convert one definition of $\Delta$ to the other directly.

## Bounding W208-I

1. **Start with the certified executions.** The [account](Budget/Account.v) describes an opening and five rounds. Their repeating bodies have 55, 46, 46, 46 and 95 folds. Each round repeats its body an arithmetic number of times, then follows one exceptional passage to the next boundary. The [circuit lemmas](Budget/Circuit.v) use the same pivots and residue checks as [the lower bound](Cross/Complete.v).
2. **Keep two size estimates.** A plan may repeat a short list of actions an enormous number of times. [Trace](Budget/Trace.v) bounds every vector entry on one scale. On a smaller scale it tracks the vector length and selected counters. The smaller estimate controls the levels of the recursive evaluator. [Counts](Budget/Counts.v) bounds repetitions by a decreasing counter or field. [Repeat](Budget/Repeat.v) and [Shifts](Budget/Shifts.v) propagate these estimates through the body and the adjustment of the word exponents. [Plan](Budget/Plan.v) combines them.
3. **Group the opening.** The invariant in [Group](Budget/Group.v) uses an internal size $b$ with $f_4(b)\le x$. This reserve absorbs the increase in the finite levels needed by a whole group, so applying $\Omega$ once suffices. [Scale](Budget/Scale.v) establishes the initial estimate at $\Omega^7(450)$. [Itinerary](Budget/Itinerary.v) verifies a partition into 407 groups by computation. Since $7+407\le450$, the [opening](Budget/Stage.v) fits below $\Delta(450)$.
4. **Allow one composition per round.** The second live entry bounds the pivot, which bounds the repetition count $q$. [Stage](Budget/Stage.v) proves that $q$ times the number of plans in the body plus the number in the exceptional passage is at most the incoming bound $x$. [Blocks](Budget/Blocks.v) gives one application of $\Omega$ per plan. Thus $\Delta(x)$ suffices for the whole round. Five rounds after the opening give $\Delta^6(450)$.
5. **Return to the actual tape.** [Path](Budget/Path.v) connects these estimates and the tape runs at the same terminal registers. [Tape](Size/Tape.v) bounds the two short symbolic stacks after the last turn by a total of $160\cdot 5(b+9)$ cells and the preserved suffix by $2b+10+(2b+8)b$. In [Score](Size/Score.v) the resulting population, including the last write for each variant, fits in the $f_4(b)$ reserve. Determinism gives this upper bound for every run of the displayed table.

## Bounding the time through the halting transition

For each W208-I variant we prove $T_W < \Delta^6(456)$. Two issues arise. The tape can be wider before the last write, and the computation spends an enormous time between consecutive checkpoints. The proof handles width first and then uses determinism to bound time.

### From width to time

[Guard](Meter/Guard.v) counts a single ordinary transition or a whole successful probe as one **hop**. The probe is available only in the missing slot of the ordinary transition table, with the required tape pattern. The first unsuccessful test admits no hop. Hence the hop relation is deterministic and no configuration can repeat on the way to that test.

A configuration is covered at width $w$ when its two tape sides have finite prefixes of total length at most $w$ followed by blank padding. The scanned cell is treated separately. If the head moves left and leaves a nonblank right side, the move does not reduce this width. An invariant on the states A and B ensures precisely that. A right move is also free when a one remains on the left. Other moves receive an explicit allowance for how much smaller the tape could have become.

If the test configuration is covered at $w$ and all the allowances total $k$, every earlier configuration is covered at $w+k$. [Clock](Meter/Clock.v) bounds the number of possible configurations by $2^{2(w+k)+7}$. A successful probe in the literal tables costs at most 11 steps. The largest initial and final costs sum to 17. The bound

$$
T_W\le 17+11\cdot2^{2(w+k)+7}
$$

therefore covers the entire run. The proof removes the four initial hops specific to the shared interpreter before inserting the entry for each printed table.

### Charging the repeated traversals

* [Fast](Meter/Fast.v), [Slim](Meter/Slim.v), [Nest](Meter/Nest.v) and [Compute](Meter/Compute.v) prove that the recursive evaluator needs no extra allowance in its internal traversals. At every right move that could erase an endpoint, a surviving one is known on the left. The [entry](Meter/Entry.v) checks the initial 2,019-step walk and the next seven turns.
* [Debit](Meter/Debit.v) gives each symbolic crossing at most $32(s+1)$ units when the multiplicities are bounded by $s$. [Sweep](Meter/Sweep.v) uses the fuel of the turn checker. It reserves an extra 32 units for the last XY reflection, where the entire prefix might be blank.
* [Loads](Meter/Loads.v) bounds the multiplicity assigned to every retained marker during every repetition. [Lists](Meter/Lists.v) proves the estimates for groups of plans. [Rounds](Meter/Rounds.v) uses the pivot of each actual return to count the plans paid for by that round.
* [Itinerary](Meter/Itinerary.v) gives the total allowance and the final registers on the same run. [End](Meter/End.v) includes the last 90 symbolic moves before the test. The final width is at most $M=\Delta^6(450)$.

### The last six applications of Ω

[Envelope](Meter/Envelope.v) shows that all the extra costs and the configuration bound fit strictly below $\Omega^6(M)$. The first five applications cover successive products and sums using $16x^2\le\Omega(x)$ for $x\ge100$. The sixth absorbs the exponential and the conversion to literal steps.

If $2\le x$ and $x+6\le y$, monotonicity gives both $\Delta(x)+6\le\Delta(y)$ and $\Omega^6(\Delta(x))\le\Delta(y)$. Apply the first inequality five times from $450,456$ and then the second once. This gives

$$
T_W<\Omega^6(\Delta^6(450))\le\Delta^6(456).
$$

## Joining the proofs

The [G12-9B ceiling](Ceiling/Time.v) bounds the width of the computation and counts possible configurations before halting. It includes the transition into Z. [Link](Link/Runs.v) compares this time with the four W208-I scores.

For the newer pair, [the literal tables](PairFive/Tables.v) reach the same counter interface after each successful probe. The [arithmetic proof](PairCross/Complete.v) supplies the hypotheses of [the tape calculation](PairFive/Verified.v). If g101474 takes $t$ steps and g97875 leaves $s$ ones, the two results are

| Machine | Steps | Ones |
|---|---:|---:|
| g97875 | $t+2k$ | $s$ |
| g101474 | $t$ | $s+1$ |

Here $\Delta^6(538)<s<s+1<t$ and $k\ge\Delta^5(538)$. The time advantage and the one-symbol difference are exact.

[Separation](Size/Separation.v) proves strict monotonicity through all six iterations. [Order](Size/Order.v) combines the bounds with uniqueness of the counts. The resulting comparison of scores quantifies over arbitrary runs, including all eight choices of one W208-I and one new machine.

[Compare](Meter/Compare.v) uses the time bound to strengthen the score comparison to $T_W<S_P$ for every choice of the programs. In particular, either of the two later machines wins on both time and score against each earlier machine.

## Audit trail

| Report | Checks |
|---|---:|
| [Probe](Probe/Statements.v) | 35 |
| [Link](Link/Report.v) | 7 |
| [PairProbe](PairProbe/Statements.v) | 41 |
| [Size](Size/Report.v) | 7 |
| [Meter](Meter/Report.v) | 15 |

Each report is a Coq source file. The checker looks for the closed global context for every listed statement and rejects reports with assumptions. The kernel audit starts at the Meter report, which imports the other four directly or transitively.
