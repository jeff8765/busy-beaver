# U18 | A ten-state machine with six rounds

    1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RI0RF_0RG1RH_1RA1RF_1RE0RA_0RJ1LB_0LC1RZ

U18 halts from a blank tape. Its final score $\sigma$ and running time $t$ satisfy

$$
\boxed{f_{\omega+1}^{\,7}(362) < \sigma < t-1}.
$$

The superscript means seven iterations. The key to the extra growth is **what controls the length of a round**.
Each return makes the tape much larger. When the machine switches paths, the size it has reached
determines how many returns it can make in the following round.

## The test at E0

Start in A on a two-way tape of zeros. The [literal table](verify_u18/Five/Tables.v) is

| Read | A | B | C | D | E | F | G | H | I | J |
|---|---|---|---|---|---|---|---|---|---|---|
| 0 | 1RB | 1RC | 1LD | 1RE | 0RI | 0RG | 1RA | 1RE | 0RJ | 0LC |
| 1 | 1RG | 0LB | 1LB | 0LC | 0RF | 1RH | 1RF | 0RA | 1LB | 1RZ |

In state E on zero, call the scanned cell 0 and number cells to its right 1, 2, 3.
The next two cells decide what happens. All three paths preserve the tape.

| Cells 1 and 2 | Instructions | Result |
|---|---|---|
| 1 and either bit | `0RI`, `1LB` | B on cell 0 after two steps |
| 0 and 0 | `0RI`, `0RJ`, `0LC` | C on cell 1 after three steps |
| 0 and 1 | `0RI`, `0RJ`, `1RZ` | Halt on cell 3 after three steps |

In particular, J1 writes a one on a one. Counting the last write gives the same score as stopping just
before it. Here $t$ includes the move into Z. [BusyCoq counts $t-1$ steps](verify_u18/Cross/Conventions.v).

## Why it stops

The proof splits a run into an opening, six rounds and the final turn. Each round repeats **the same**
program, called Base1, until the next pass takes a different path. Base1 makes 140 folds of the encoded
tape and passes the E0 test six times. The six exceptional paths are called Bridge1 through Bridge6.

There are two things to prove about a round. The tape operations must work at every repetition, and
the exceptional path must occur at the claimed count. The [word checks](verify_u18/Five/Verified.v)
address the first problem. For the second, the proof tracks a particular integer combination of two
counters. The linear part of a regular return removes 109 factors of five from that component.
The low digits of the remaining terms determine which path the machine takes.

More precisely, if $K_i$ is the incoming pulse depth and $N_i$ is the number of ordinary returns, then

$$
K_i=109N_i+b_i,\qquad b_i=
\begin{cases}
311 & i=1,3,5,\\
202 & i=2,4,6.
\end{cases}
$$

The [six switch calculations](verify_u18/PROOF.md#4-why-the-path-changes-six-times) show that the
machine follows the regular path up to that count and then takes the appropriate bridge. The first
five bridges prepare a new round. Bridge6 leaves a tape with a variable number of identical blocks.
After crossing those blocks the machine takes just [19 more steps](verify_u18/Five/Final.v) to halt.

## Why the bound has seven iterations

Write $f_0(x)=x+1$ and $f_{i+1}(x)=f_i^x(x)$. Put $\Omega(x)=f_x(x)$ and
$\Delta(x)=\Omega^x(x)=f_{\omega+1}(x)$. Each ordinary return gives enough growth for an application
of $\Omega$. To obtain $\Delta(x)$ one needs enough such returns to apply $\Omega$ at least $x$ times,
starting from at least $x$.

The [opening calculation](verify_u18/Repair/Rise.v) selects 363 exposures of new powers.
Together with [round one](verify_u18/Four/Growth4.v), they give a size of at least $\Delta^2(362)$.
At every restart, the next initial level and the new return count suffice for another application of
$\Delta$. The [five restarts](verify_u18/Five/Six.v) take the lower bound from $\Delta^2(362)$ to
$\Delta^7(362)$. The last tape contains strictly more ones than that bound.

The [main Coq file](verify_u18/Cross/Complete.v) combines the arithmetic and the tape checks.
`ten_state_bound` gives a halting run of this exact table. `every_run` gives the inequalities for any such run.
`BB10_lower` gives the same strict lower bound on any common upper bound for ten-state BusyCoq halting times.
The [proof guide](verify_u18/PROOF.md) gives the intermediate calculations and [verification instructions](verify_u18/)
explain how to reproduce them.

## Related tables and credit

Jeff Ketchersid found [G12](../BB7/README.md) and directed the search. OpenAI Codex (GPT-6) found U18,
analysed the return and wrote the proof. The search used configurations from nine-state runs to test
changes to rarely visited instructions. The proof starts from blank and needs none of those search runs.

- [G12 E](../BB7/verify_g12/) has a proved lower bound of $\Delta(30)$. In U18, E0 changes from `1RZ` to
  `0RI` and F1 from `1RD` to `1RH`. States H, I and J are new.
- [G12-8S](../BB8/1RB1RG_1RC0LB_1LD1LB_1RE0LC_0LC0RF_0RG1RH_1RA1RF_1RE1RZ.md) already redirects F1
  to H and has $\Delta(172)<\sigma<t<\Delta(173)$. Relative to that table U18 replaces E0 `0LC` by `0RI`
  and H1 `1RZ` by `0RA`, then adds I and J. The G12-8S write-up credits ctpoyo and GPT 6.3 Astra
  for the earlier F1 redirect.
- [W208-I](../BB9/README.md) has $\Delta^6(273)<\sigma<t$. Rename its H and I to I and J respectively.
  U18 adds H and changes four instructions in the renamed table. F1 goes from `1RD` to `1RH`,
  I0 from `1RJ` to `0RJ`, I1 from `0LB` to `1LB` and J0 from `0LB` to `0LC`.

See [credits and licenses](verify_u18/CREDITS.md) for maxilism’s analysis and the earlier formal proofs.
The [previous ten-state entry, n1](README.md), retains its exact score and comparison proofs.
This development makes no comparison of the two actual running times.
