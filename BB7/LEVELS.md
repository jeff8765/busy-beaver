# Comparing BB(7) scores on the same scale

The [table](README.md#iterated-ackermann-halters) uses a single integer
$k$ to compare bounds that were originally expressed with different
starting values and different numbers of iterations. Each row satisfies

$$
D(k) < \sigma \le N, \qquad D(k) = f_{\omega+1}(k) = f_\omega^{(k)}(k).
$$

Here $\sigma$ counts final ones and $N$ counts elapsed transitions.
Every one on a blank tape requires at least one write. Parenthesized
superscripts mean iteration. We use

$$
f_0(x)=x+1,\qquad f_{i+1}(x)=f_i^{(x)}(x),\qquad f_\omega(x)=f_x(x).
$$

For inputs at least two, these functions increase in their input
and the finite levels increase in their index, by induction.
Write $T(x)=2\uparrow\uparrow x$ and $P(x)=2\uparrow\uparrow\uparrow x$.
Then $T(0)=P(0)=1$, $T(x+1)=2^{T(x)}$ and $P(x+1)=T(P(x))$.
The bounds below are mathematical deductions. The links point
to the exact statements available in Rocq.

## G12

[Theorem `four_starts`](verify_g12/G12/GFour.v) gives a common strict
lower bound on the four scores, $f_\omega^{(30)}(T(T(5)))$.
Since $T(T(5))>30$, every score exceeds $D(30)$.
[Theorem `time30`](verify_g12/G12/GThirty.v) also states the time
bound directly for G12 E. We use 30 as a lower bound here.

## 0LE

[The two symbolic runs](0LE/README.md#the-halt) lead to different terminal
words. In the [lower bound](0LE/README.md#score-lower-bounds) a chain of
growing list lengths gives $f_\omega^{(k)}(T(T(5)))$ as a strict lower
bound on the surviving ones. An [independent count of the stages
needed for time](0LE/README.md#consecutive-integer-bounds) gives

$$
\begin{aligned}
 D(7)&<\sigma\le N<D(8) &&\text{for B, C and E},\\
 D(5)&<\sigma\le N<D(6) &&\text{for F}.
\end{aligned}
$$

These bounds rely on the unbounded inductions in the write-up and
the [executable checks](0LE/le.py). They hold on either convention
for counting the final write.

## Hokanson

[Theorem `stronger`](hokanson/coq/HBoost.v) gives both scores at least

$$
4f_\omega^{(3)}\!\left(2\uparrow^5(2\cdot P(15))\right)+4.
$$

To compare the seed with $f_\omega(4)$, observe that
$f_2(x)=x2^x \le 2^{2x}$ for $x\ge2$. From $x\le T(a)$ with $a\ge1$,
one application of $f_2$ thus gives at most $T(a+2)$.
Starting at $x\le T(x)$ gives $f_3(x)\le T(3x)$.
For $j\ge2$, $3P(j)<P(j+1)$, so $f_3(P(j))<P(j+2)$.
Apply this four times starting at $4=P(2)$ to obtain
$f_\omega(4)=f_4(4)<P(10)$. Three more diagonal applications
therefore put both scores above $D(4)$.

[The time estimate below](#hokanson-running-time) gives
$N<f_\omega^{(3)}(f_9(100))$. Since $f_\omega(5)>100$,
$f_9(100)<f_\omega^{(2)}(5)$. Thus $N<D(5)$.
In particular even the smallest 0LE score exceeds both Hokanson
running times.

## Kropitz

The [K1](kropitz/KStatement.v), [K2](kropitz/KStatement2.v)
and [K3](kropitz/KStatement3.v) proofs give
$\sigma>f_\omega^{(2)}(P(4))$. The preceding tower estimate gives
$f_\omega(3)=f_3(3)\le T(9)<T(65536)=P(4)$, so $\sigma>D(3)$.

For the upper bound on scores, [`k_short`](hokanson/coq/HComparison.v)
gives $\sigma(\mathrm{K1})<f_\omega^{(3)}(8)$.
[Theorem `eight`](hokanson/coq/HBridge.v) gives K3 the same score
and K2 one fewer. Since $f_\omega(4)>8$, all three scores are
below $D(4)$. This upper estimate concerns scores only.

## Hokanson running time

This section gives a loose upper bound on the number of transitions,
including the one-step extension and final write. It is a separate
paper argument. Use uppercase F for the hierarchy above and put

```text
b₀ = F₉(100),
b₁ = Fω(b₀),      b₂ = Fω(b₁),      b₃ = Fω(b₂).
```

Use [the tape calculation](hokanson/PROOF.md) and [its uniform upper estimate](hokanson/BOUNDS.md). A vector fits b when twice each entry plus two is at most b. An L_n call on a fitting vector gives a vector fitting F_(n+1)(b). This bound also covers every intermediate numerical argument in the recursive definition. In the proof by induction, at most q+3 lower calls are made with q+3≤b. Each insertion of 3, deletion or decrement is covered by the current bound.

Beginning at dimension 2 and terminal 13, there are five growths and the first rebuild, using seven L calls at dimensions at most 7. Starting with 100 suffices. This leaves the coordinates and the terminal fitting b₀, with dimension 7. The two remaining rebuilds and then the ending give three further stages.

At the start of any of these stages let x be b₀, b₁ or b₂ respectively. All coordinates and the terminal fit x, and the starting dimension is at most x/8. There are at most x/4 growths because the terminal decreases by two. The highest dimension is at most x/8+x/4+2. There are at most five additional L calls including the ending. Thus all dimensions plus one are below x−1, and fewer than x−1 top-level L calls are needed in that stage. All values fit F_(x−1)^\[x−1](x), and the next starting bound Fω(x) also easily covers eight times the resulting dimension. This closes the induction.

For clarity set U=F_(b₂−1)^\[b₂−1](b₂). All numerical arguments in the preparation trees and all dimensions are at most U. The operation counts below are very loose.

* There are fewer than U top-level calls. A preparation node has at most U+3 children, each at a smaller dimension. There are fewer than (2U)^(U+3) nodes altogether.
* Each node, outside its children, needs fewer than 100(U+5) uses of the elementary stack returns or bounded groups of moves in the tape calculation. Indeed in the base case the first stack rule repeats at most U times. In the recursive case each of q+1 children needs one of the two Q continuations, and the p=3 exception adds two more preparations and the displayed short links. The terminal stage uses only the fixed list of continuations per top-level call.
* Each such use costs less than 10^6 U³ literal transitions. In the displayed stack rules there are at most 2U+5 marked blocks, each of size at most 2U+10. A leftward return crosses them once, and a J return also goes right once. The individual identities cost at most 27 steps each. The elementary X stretches and the finitely many boundary moves are included in this estimate. The longer uninspected continuation is never crossed by those identities.

Including the initial 1,174 steps, the one-step extension and a final halt step if counted, total time is below
```
(2U)^(U+3) · 10^10 U^5 < 2^(U³) < F₃(U) ≤ F_(b₂−1)(U) = b₃.
```
The elementary estimates hold for U≥100. In particular already F₂(F₂(U)) exceeds 2^(U³).
