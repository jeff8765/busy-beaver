# U166 · eight states, two symbols

~~~text
0RB0RC_0LC1RZ_0RD1RH_1RE1RC_1RF1RD_1RG0LF_1LH1LF_1RA0LG
~~~

Start in A on zeros. The score $\sigma$ counts ones after the final write. The time $t$ includes the last move into Z.
U166 visits A through H in that order on steps 0 through 7. The first instruction writes a zero.
The only halt is **B1**, which writes a one on a one and moves right.

The Coq theorem [**five_iterates**](verify_u166/FourExtra/U166.v) gives
$$
  f_{\omega+1}^{\,5}(273) < \sigma < t .
$$
The exponent means five iterations. We use $f_0(x)=x+1$, $f_{i+1}(x)=f_i^x(x)$,
$f_\omega(x)=f_x(x)$ and $f_{\omega+1}(x)=f_\omega^x(x)$.

[**three_machines**](verify_u166/FourExtra/U166.v) proves that all three machines halt from blank,
with the same score and with $t_{211}<t_{205}<t_{166}$.
[**middle_closed**](verify_u166/FourExtra/U166.v) establishes the machine path and growth witnesses for the four rounds.
The [written induction and Python replay](verify_u166/proof/PROOF.md) give a second way to follow the calculation.

## Where the two steps come from

In the original state names the two auxiliary machines are

~~~text
W205  1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_0LF1RZ
W211  1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RA1RZ
~~~

Start W205 in E. Rename its states in order of first visit.

| W205 | E | H | F | G | A | B | C | D |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| U166 | A | B | C | D | E | F | G | H |

The first two steps are E0 = 0RH and H0 = 0LF. They leave F scanning the original cell on a blank tape.
The following six steps put the head in state C with ones exactly at offsets $-1,0,2$, counting right as positive.
The A start of W205 takes six steps to reach that same configuration up to translation.
In U166 the corresponding state is G. The rest of both runs agrees step for step under the permutation.
[Four/More.v](verify_u166/Four/More.v) checks the eight-step join, all sixteen slots, the permutation on every tape,
and both directions of the time comparison. The ordinary A start of W205 gives a machine beginning with
**1RB** and the same score bound.

## Why there are five iterations

We use W211 for the four-stage calculation. It differs from W205 only on H0.
The sole entry into H is E0 = 0RH. When H reads zero, the three instructions **0LF, 0RG, 1RA**
in W205 have the same net effect as **1RA** in W211. On H1 both halt.
[Four/Finish.v](verify_u166/Four/Finish.v) proves that W205 spends exactly two extra steps per H0 visit.

A fold is a change of description of the counter when its height reaches zero.
The ordinary returns in the four rounds contain **55, 46, 46 and 95 folds**. The two 46-fold rounds
start with different arithmetic data. Each ordinary return increases a level at least as fast as $f_\omega$
and removes a fixed number of factors of five from the decisive error. At the first exceptional return,
the changed remainder sends the machine to another round. The same happens twice more.
The fourth exceptional return ends with the fourteen transitions into the halt.

The initial number of ordinary returns is already at least $f_{\omega+1}(273)$.
Each new round has at least as many returns as the level reached in the preceding one.
This gives one further application of $f_{\omega+1}$ per round.
The last height is below the final score. See the [four-round argument](verify_u166/proof/PROOF.md)
for the arithmetic and the [verification guide](verify_u166/README.md) for the precise scope of the checks.

Write $N_i$ for the number of ordinary returns in round $i$.
[**exact_times**](verify_u166/FourExtra/U166.v) proves the [visit formula](verify_u166/FourExtra/Counts.v)
$$
 t_{166}=t_{205}+2=t_{211}+2(4N_1+2N_2+2N_3+N_4+176).
$$
The constant includes 175 H0 visits outside ordinary returns and the one extra pair of steps at the start.

## Origin and comparison

Jeff Ketchersid and OpenAI Codex (GPT-6), December 2026. The search varied the direct
[eight-state extension of G12](1RB1RG_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_0LD1RZ.md).
In that table change E0 from **1RH** to **0RH** and H0 from **0LD** to **0LF** to get W205.
Changing just the start gives U166. The earlier direct extension has a Coq upper bound of $f_{\omega+1}(98)$ on time.
The [G12-8S proof](verify_split/Split/UResult.v) gives $t_{8S}<f_{\omega+1}(173)$.
[**prior_ceiling**](verify_u166/FourExtra/U166.v) checks that $f_{\omega+1}(173)\le f_{\omega+1}^{\,5}(273)$.
U166 therefore finishes with more ones than either earlier machine takes steps.

The proof uses [maxilism's return method](https://github.com/maxilism/busy-beaver-research/tree/b7bb428532b01a91bcb054c0b6bf03d83a3b157b/support/verification/bb-x-2/g12-return).
See [credits and licenses](verify_u166/CREDITS.md) for the sources, including earlier G12 work.
