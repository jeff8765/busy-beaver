# G12-8D | An eight-state time improvement

    1RB1RH_1RC0LB_1LD1LB_1RF0RE_1RZ1LF_0LC0RG_0RH1RD_1RA1RG

From the blank tape, G12-8D takes over 10.5% more steps than [G12-8S](1RB1RG_1RC0LB_1LD1LB_1RE0LC_0LC0RF_0RG1RH_1RA1RF_1RE1RZ.md)
and writes exactly as many ones. The two computations have a common score $\sigma$.
Write $t$ for the time of G12-8S and $u$ for the time of G12-8D. Both include the final step into Z.

$$
f_{\omega+1}(172)<\sigma<t<\frac{21}{19}t<u<f_{\omega+1}(173).
$$

The [Coq theorem](verify_detour/Detour/DResult.v) also gives $g_{173}<\sigma<u<g_{174}$
and $\sigma\equiv297662721693\pmod{10^{12}}$.
The [rebuild instructions](verify_detour/) cover seven closed assumption checks.

## 1. How to add two steps

It is easiest to compare the tables using the state names of G12-8S.
In the second line, rename ABCDEFGH to ABCDFGHE to get the printed G12-8D table above.
This puts the states in order of first use.

    G12-8S   1RB1RG_1RC0LB_1LD1LB_1RE0LC_0LC0RF_0RG1RH_1RA1RF_1RE1RZ
    G12-8D   1RB1RG_1RC0LB_1LD1LB_1RE0RH_0LC0RF_0RG1RD_1RA1RF_1RZ1LE

Only four slots differ in these labels.

| Slot | G12-8S | G12-8D | Effect |
|---|---|---|---|
| D1 | `0LC` | `0RH` | Start a detour to the right. |
| F1 | `1RH` | `1RD` | Let D take over the old work of H. |
| H0 | `1RE` | `1RZ` | Halt when the detour sees zero. |
| H1 | `1RZ` | `1LE` | Return to the cell just erased. |

At each simulated step the tapes and head positions agree. Match old H with new D
and keep all other states unchanged. There are three cases.

- **Old D1.** Only C0 enters old D. It has just written a one to the right of the head.
  New D1 erases the scanned one and moves right. H1 leaves the neighbouring one intact
  and brings the head back in E. E0 performs `0LC`. This gives the old endpoint in three
  steps instead of one.
- **Old H1.** This is the halt. The [old final tape](verify_split/Split/GTerminal.v)
  has a zero immediately to the right of the scanned one. New D1 erases that one.
  H0 then writes a one on the zero and halts. The old `1RZ` preserved the scanned one.
  Thus the two final scores agree, and the new machine takes one extra step here.
  In the printed G12-8D table this last instruction is **E0**.
- **All other slots.** The two instructions agree under the state matching, including old H0
  and new D0, both `1RE`.

If $k$ counts old D1 steps, this proves

$$
u=t+2k+1.
$$

For example, the first 2,019 steps of G12-8S include 224 visits to D1.
G12-8D reaches the same tape and head position after 2,467 steps.

## 2. Why the gain is at least 10.5%

The comparison above already proves a strict improvement. To see how often the
detour occurs, use the reflected working states of [G12-8S](verify_split/Split/GMachine.v).
In these labels both machines start at E. A dash marks the slot whose final write is
handled separately.

    G12-8S   0RF0LB_0LC1LH_1LE1LB_1LA0RF_1LG1LC_1RD1RG_1LF0RG_1LA---
    G12-8D   ---1RH_0LC1LD_1LE1LB_1LH0LA_1LG1LC_1RD1RG_1LF0RG_0RF0LB

Reflect the directions and send the new working states ABCDEFGH to EGHDACBF
to recover the printed table. The [simulation](verify_detour/Detour/DTable.v)
sends old A to new H and old H to new D. D1 is still the step being counted.

Let $L,R$ count ones strictly to the left and right of the old head. Let $l,r$ be
the neighbouring bits. Use the potential $\Phi=V-4L-R$ with the following local value $V$.

| Working state | Scans 0 | Scans 1 |
|---|---|---|
| A | $5r$ | $4r$ |
| B | $5-r$ | $1-r$ |
| C | 6 | 2 |
| D | 6 | 19 |
| E | $8r$ | $4r$ |
| F | 15 if $r=1$, otherwise $1-l$ | 8 if $r=1$, otherwise $5(1-l)$ |
| G | $13-3l$ | 12 |
| H | 3 | 0 |

Every entry into D has $l=1$ and every entry into H has $r=1$. For a move writing $w$,
the change in $4L+R$ is $w-4l$ on a left move and $4w-r$ on a right move.
Substitution of the table gives

$$
\Phi_{\rm after}-\Phi_{\rm before}\ \ge\ 1-19\mathbf{1}_{D1}.
$$

[DCredit.v](verify_detour/Detour/DCredit.v) checks each case for both possible values of
the newly exposed bit. The initial value of $V$ and the value at the old halt H1 are
both zero. Summing over the $t-1$ running steps gives $19k\ge t-1+4L+R$ at H1.
Since $\sigma=L+1+R$,

$$
19u\ge 21t+2\sigma+15.
$$

Also $k\le t-1$, so $u\le3t$. The old time estimate leaves room for that factor
of three below both upper bounds. [DTrace.v](verify_detour/Detour/DTrace.v)
extracts the required zero from the existing 321-fold proof, and
[DResult.v](verify_detour/Detour/DResult.v) combines the estimates and counts the two final writes.

## 3. Origin and credit

Jeff Ketchersid found [G12](../BB7/verify_g12/), with proved lower bound
[$f_{\omega+1}(30)$](../BB7/verify_g12/G12/GThirty.v), and directed the search.
The [Champions page](https://wiki.bbchallenge.org/wiki/Champions) credits ctpoyo and GPT 6.3 Astra
with the December machine reported above $f_{\omega+1}(71)$. G12-8S changes its E0 from `1LD`
to `0LC` and has score above $f_{\omega+1}(172)$. G12-8D keeps this score.
OpenAI Codex (GPT-6) found and analysed both variants and wrote their Coq proofs on 2026-12-15.
