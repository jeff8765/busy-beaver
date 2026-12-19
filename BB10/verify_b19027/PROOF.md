# How an extra round separates the two runs

[The U18 development](source_notes/U-PROOF.md) and [the B19027 development](source_notes/B19027-PROOF.md) give two halting runs with large lower bounds. To compare actual step counts, we also need an upper bound on the earlier run. The proof bounds the size of U18's final tape, works backwards to bound all earlier tape widths, and finally counts configurations.

## One changed transition

Both machines start with the same 2,019-step entrance. Each then executes an opening and repeatedly uses the same program of 140 folds. In a round, that program runs many times before an exceptional passage changes the next input. In B19027 the two-step test on the word 10 at state E returns to C. In U18 it returns to B. The three-step test on 000 still returns to C in both machines.

The opening gives 363 distinguished growth points. The first ordinary round then reaches a size at least $\Delta^2(362)$. B19027 takes seven rounds in all. The first two exceptional passages put it in the family of counter configurations that U18 enters after its first. Each later round provides another application of $\Delta$. The checks on words, repetition counts, inequalities and the final move are separate for the two machines.

## U18's last tape

The hierarchy uses $f_0(x)=x+1$, $f_{i+1}(x)=f_i^x(x)$, $\Omega(x)=f_x(x)$ and $\Delta(x)=\Omega^x(x)$. Powers on functions denote iteration.

1. [The opening partition](UBudget/Itinerary.v) groups 16,276 plans into 536 consecutive lists. [Scale](UBudget/Scale.v) starts with an allowance of $\Omega^7(600)$. [Group](UBudget/Group.v) proves that one list fits within one further application of $\Omega$. Since $7+536\le600$, the opening fits within $\Delta(600)$.
2. [Stage](UBudget/Stage.v) bounds the number of repetitions by the pivot of a round. Together the repetitions and exceptional passage contain at most $x$ plans at incoming bound $x$. [Blocks](UBudget/Blocks.v) allows each plan one application of $\Omega$, so the round fits within $\Delta(x)$.
3. [Account](UBudget/Account.v) and [Path](UBudget/Path.v) connect those estimates to the six actual counts and terminal registers. Put $M=\Delta^7(600)$. [Tape](USize/Tape.v) and [End](UMeter/End.v) bound the two finite tape sides at the start of the terminal sequence by $M$ in total. The scanned symbol is counted separately.

## How much tape could have disappeared?

A hop is one internal core move or a successful test, which uses at most three literal steps. [Guard](UMeter/Guard.v) bounds how much width can disappear in a hop. [Entry](UMeter/Entry.v) includes the initial 2,019 steps. [Sweep](UMeter/Sweep.v), [Loads](UMeter/Loads.v) and [Rounds](UMeter/Rounds.v) propagate these bounds through the evaluator, word operations, and repeated plans. [Itinerary](UMeter/Itinerary.v) sums the allowances for the same path as the counter proof. Including the last crossing gives $k=\mathrm{toll}(M)$ in [End](UMeter/End.v). Working backwards, every configuration on the prefix fits within width $M+k$.

## Converting width into steps

[Clock](UMeter/Clock.v) shows that the hop relation is deterministic. From the counted endpoint, 16 more hops lead to a configuration with no outgoing hop. This rules out a repeat anywhere in the prefix. The proof counts at most $2^{2w+7}$ configurations of width at most $w$, allowing both tape sides, the scanned symbol and the state. The entire literal ending, including those 16 hops, takes 19 steps. Thus
$$
T_{\rm U18}\le 19+3\cdot 2^{2(M+k)+7}.
$$

[Envelope](UMeter/Envelope.v) places that number below $\Omega^6(M)$. Increasing the starting argument from 600 to 606 covers these six extra applications, yielding $T_{\rm U18}<\Delta^7(606)$. Since $606\le\Delta(362)$, the same argument gives $T_{\rm U18}<\Delta^8(362)$.

## The comparison from blank

[Ranking](Evidence/Ranking.v) identifies the two diagonal functions by definitional equality and invokes the [B19027 score theorem](Cross/Complete.v). Determinism makes the count for any run of this literal table agree with its verified run. Therefore U18 takes fewer steps than the number of ones B19027 leaves. The final theorem also supplies both runs and the other two strict inequalities.
