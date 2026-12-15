# Hokanson’s two BB(7) machines

Silas Hokanson’s [two machines](https://wiki.bbchallenge.org/wiki/BB%287%29#Top_Halters)
halt with **the same number of ones**. The version beginning `0RB0LB`
first writes a blank, moves right and enters the other computation
up to a renaming of the states. It takes one more step.

| Start | Standard machine | Origin |
|:---:|---|---|
| G | `0RB0LB_1RC0LE_1RD1RF_1LB1LE_1RA0LD_1RG1RZ_1RE1RF` | One-step extension |
| A | `1RB0LD_1RC1RE_1LA1LD_1RG0LC_1RF1RZ_1RD1RE_0RA0LA` | June line 3,613,892 |

The A and G labels refer to the graph in the second row. Each displayed
string starts in its own A on blank tape. Write $B_j(x)=2\uparrow^j x$ in
Knuth notation. With the [BB7 hierarchy convention](../LEVELS.md), both scores satisfy

$$
\sigma \ge 4 f_\omega^{(3)}\!\left(B_5(2\cdot B_3(15))\right)+4.
$$

The [theorem `stronger`](coq/HBoost.v) gives this bound for both parsed
tables. It improves the earlier argument $B_5(B_3(9))$ inside three
applications of $f_\omega$. Both machines halt on a one, so the
`1RZ` instruction leaves the score unchanged. The score bounds also
give time lower bounds since the initial tape is blank.

[All BB(7) machines at this level](../README.md#iterated-ackermann-halters) ·
[Tape calculation](PROOF.md) · [Bounds and residues](BOUNDS.md) ·
[Running time upper bound on paper](../LEVELS.md#hokanson-running-time)

## Why there are three rebuilds

The tape encodes a list and a terminal counter. A large terminal
counter lets the list gain one entry every time the counter drops
by two. At three, the machine takes a value it has just computed
and uses that as the new terminal. At four, it heads for a halt.
Consequently the parity of each rebuilt number controls whether
the machine gets another round.

Start A reaches a two-entry list and terminal 13 at step 1,174.
Five growths bring the dimension to seven and the terminal to three.
The [residue calculation](BOUNDS.md#residue-of-the-rebuilt-terminal)
makes the next three terminals odd, odd and even, respectively.
The last round therefore reaches four and [halts](PROOF.md#reading-the-terminal).
The same argument works for G after its extra move.

## Other starts and their proofs

The other three halting starts reach an even terminal from the outset.
They are included here to make the distinction between changing the
starting state and merely renaming the states explicit.

| Start | June line | Standard machine | Result |
|:---:|---:|---|---|
| B | 16,095,633 | `1RB1RF_1LC1LD_1RA0LD_1RE0LB_0RC0LC_1RG1RZ_1RD1RF` | `bscore` |
| F | 16,820,555 | `1RB1RG_1RC0LF_0RD0LD_1RE0LB_1RF1RG_1LD1LB_1RA1RZ` | `bscore` |
| C | 16,050,775 | `1RB1RF_1LC0RF_1LA1LD_1LE1RZ_1LF1LD_1LG0RA_0LB0RB` | `cscore` |
| D, E | — | Same graph as A with a different start | Run forever |

* [HOriginal.v](coq/HOriginal.v) lists the five strings with the
  halting slot written as `---`. [HStatement.v](coq/HStatement.v)
  proves the exact scores for all five and the earlier bound for A and G.
* [HSeven.v](coq/HSeven.v) covers all seven starts. The proof uses a
  27-step repeating shift for D and E.
* [HBridge.v](coq/HBridge.v) checks the five halters and the
  [three Kropitz machines](../kropitz/README.md) through the same parser.
  The theorem `eight` orders their scores as
  **B = F < C < K2 < K1 = K3 < A = G** with K2 one below K1.
  [HComparison.v](coq/HComparison.v) supplies the inequalities.
* In the Rocq sources vectors run in reverse order from those in
  the [calculation](PROOF.md). Index k is the dimension minus one.
  The Rocq results concern halting and scores. The upper bound on
  elapsed time is a separate mathematical argument.

## Rebuild from source

Use Coq 8.20.1, Python 3.11 or newer and
[BusyCoq at the pinned revision](https://github.com/meithecatte/busycoq/tree/bd2e36f6aa204eb011742d2ca6c8741102b2e59e/verify).
Put `coqc` and `coqchk` together on PATH or set `COQBIN` to their directory.
From `BB7/hokanson` run

```sh
python3 -B check.py
work=$(mktemp -d)
git clone https://github.com/meithecatte/busycoq.git "$work/busycoq"
git -C "$work/busycoq" checkout --detach bd2e36f6aa204eb011742d2ca6c8741102b2e59e
python3 -B verify.py --busy "$work/busycoq/verify" --out "$work/build"
```

If you have the pinned checkout, pass its `verify` directory to
`--busy` or set `BUSYCOQ`. The scripts use only the standard library.

[check.py](check.py) independently checks the blank entries, elementary
moves and 180 finite carry examples. [verify.py](verify.py) builds
the full proofs from source in a fresh directory, including the shared
[BB7 library](../verify/) and [Kropitz modules](../kropitz/).
It checks the assumption reports and calls the kernel checker on
three roots. That pass uses `-bytecode-compiler yes`, so like `coqc`
it trusts the `vm_compute` machine. The expected last line is

```text
PASS 82 sources, 12 closed checks, coqchk H7.HBridge H7.HBoost H7.HSeven
```
