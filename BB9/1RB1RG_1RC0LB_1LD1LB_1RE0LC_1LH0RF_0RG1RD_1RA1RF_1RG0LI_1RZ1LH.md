# g97875 and g101474 | Nine states, two symbols

~~~text
g97875   1RB1RG_1RC0LB_1LD1LB_1RE0LC_1LH0RF_0RG1RD_1RA1RF_1RG0LI_1RZ1LH
g101474  1RB1RG_1RC0LB_1LD1LB_1RE0LC_1LH0RF_0RG1RD_1RA1RF_1RG1LI_1RZ0LH
~~~

On a blank tape, **g97875 runs longer and g101474 leaves one more one**. Both runs halt.
With $\Delta=f_{\omega+1}$, their [joint theorem](verify_g97875/PairCross/Complete.v) gives

$$
\Delta^6(538)<\sigma_{97875}<\sigma_{101474}<t_{101474}<t_{97875}.
$$

Here a power of a function means iteration. We count the last write in $\sigma$ and the move into Z in $t$.
Both halt on I0, which changes a zero to one. BusyCoq counts the preceding $t-1$ steps.

## Why the two counts split

Start in A. This is the [literal table](verify_g97875/PairFive/Tables.v) of g97875.

| Read | A | B | C | D | E | F | G | H | I |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | 1RB | 1RC | 1LD | 1RE | 1LH | 0RG | 1RA | 1RG | 1RZ |
| 1 | 1RG | 0LB | 1LB | 0LC | 0RF | 1RD | 1RF | 0LI | 1LH |

For [g101474](1RB1RG_1RC0LB_1LD1LB_1RE0LC_1LH0RF_0RG1RD_1RA1RF_1RG1LI_1RZ0LH.md), change H1 from `0LI` to `1LI` and I1 from `1LH` to `0LH`.
Relative to [W208-I](1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RI0LB_0LB1RZ.md), both replace E0 and all four H and I instructions.
They test a block of tape when E reads zero. The following words are shown in the
**reflected** coordinates of the [proof](verify_g97875/PairReturn/Route.v), so a printed L moves right on the page.

| Input and start, counting from 1 | End | g97875 | g101474 |
|---|---|---|---|
| `10000110`, E at 5 | C at 5 | `00101111` in 18 steps | `00101111` in 16 steps |
| `01110`, E at 1 | Z at 4 | `10101` in 5 steps | `11011` in 5 steps |

The first row restores the same state, head position and tape in both runs. It costs g97875 two extra
steps each time. The second row occurs once, at the end. It costs the same time but gives g101474
one extra one. Thus for $k$ successful tests the [exact differences](verify_g97875/PairCross/Complete.v) are

$$
t_{97875}-t_{101474}=2k,\qquad k\ge\Delta^5(538),\qquad \sigma_{101474}-\sigma_{97875}=1.
$$

## Why the runs get so large

Put $f_0(x)=x+1$, $f_{i+1}(x)=f_i^x(x)$ and $\Omega(x)=f_x(x)$. Then $\Delta(x)=\Omega^x(x)$.
The opening makes the first round repeat at least $\Delta(538)$ times. Each ordinary passage raises
a tracked size from $a$ to at least $\Omega(a)$. The size reached in one round gives a lower bound on
the number of repetitions in the next. The [five rounds](verify_g97875/PairFive/Five.v) have ordinary
programs of 64, 75, 64, 64 and 75 folds. The opening and those rounds together give six applications of $\Delta$.

The [proof guide](verify_g97875/PAIR.md) explains which residues force each change of path.
After the fifth change, the [final tape](verify_g97875/PairFive/Final.v) retains the accumulated size
in its protected suffix. The machine then reaches the last row of the test.

## Comparing the previous entry

All four W208-I variants have the earlier lower bound $\Delta^6(273)<\sigma$.
The [upper bound](verify_g97875/Meter/Envelope.v) on their **running times** is what separates the runs.
For any W208-I variant $W$ and either new table $P$,

$$
t_W<\Delta^6(456)<\Delta^6(538)<\sigma_P.
$$

[The comparison](verify_g97875/Meter/Compare.v) covers G12-9B as well. The [comparison guide](verify_g97875/PROOF.md)
explains how a bound on tape width leads to a bound on steps.

[Rebuild the proof](verify_g97875/) · [Run the examples](verify_g97875/examples.py) · [Credits](verify_g97875/CREDITS.md)

Jeff Ketchersid found G12 and directed the search. OpenAI Codex (GPT-6) found these two tables,
analysed the runs and wrote the proofs, building on maxilism's return method.
