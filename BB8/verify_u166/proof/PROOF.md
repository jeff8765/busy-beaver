# Four long returns in eight states

Write $T$ for the number of transitions from an all-zero tape through the move into Z, and $S$ for the number of ones left on the tape. The machines start in A.

~~~text
W205  1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_0LF1RZ
W211  1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RA1RZ
~~~

Use superscripts for iteration and put
$$
 f_0(x)=x+1,\qquad f_{i+1}(x)=f_i^x(x),\qquad
 \Omega(x)=f_x(x),\quad \Delta(x)=\Omega^x(x)=f_{\omega+1}(x).
$$

The result of the computer-assisted proof is
$$
 \Delta^5(273)<S_{211}=S_{205}<T_{211}<T_{205}.
$$

Both machines have the same four rounds. In each, a repeating tape calculation makes a level grow at least as fast as $\Omega$ at every return. The numbers of folds in the four returns are **55, 46, 46, 95**. The first count of returns is already at least $\Delta(273)$. At the end of each of the first three rounds the machine restarts with a new count at least as large as the level reached in the previous round. Each count therefore provides one more iteration of $\Delta$. After the fourth round a different finite calculation reaches H1.

Run [verify.py](verify.py) with Python 3.10 or newer and with assertions enabled. Its finite claims are connected by the inductions below. The Coq theorem [**middle_closed**](../FourExtra/U166.v) proves the premise of [**conditional_pair**](../Four/Finish.v) from the machine steps and a symbolic induction on the number of returns. [**three_machines**](../FourExtra/U166.v) gives the score bound and the strict time comparisons, including the U166 start. The Python replay below is a separate check. The [credits](../CREDITS.md) describe the sources, particularly the original G12 analysis and maxilism’s return proof.

## 1. Entry and the counter representation

Reflect the tape, so that R in the table goes to the left on the page. The names ABCDEFGH in this proof correspond to EGFDABCH in [FourTM](../FourTM). There is just one halt, H1. We work with W211 until the last step of the proof.

Set $X=10,\ Y=00,\ Z_b=110,\ P=XZ_b,\ W=Z_b^2$. The word $D(\ell,h,z,v)$ begins with $\ell X^h W$. Append $X^u W$ for each entry $u$ of the vector $v$, except that the last entry when $z=0$ contributes $X^{u-1}$ only. C scans the blank immediately following the word. The level is $j=|v|-1+z$. All entries are even, the first at least 2, the rest at least 4.

For entries numbered from 1 and missing entries set to 4, let
$$
 U_{k+1}(v)=E_{k+1}(v)=[v_2-2]\,U_k^{v_1+1}(E_k(v_{>2})).
$$
Here $U_0$ returns the singleton with twice the head plus six, using zero for an absent head, and $E_0=[14]$. These are **f** and **evalR** at terminal parameter 12. The recursion terminates by induction on the level. A turn starts in F at the end of $\ell$ and returns in C just after the changed word without reading the suffix. When a turn gives $mX^b$ one may put the final $X$ blocks into the height.

| Action | Condition | New left word, height, flag, vector |
| --- | --- | --- |
| ow | $h=0,\ v=[u]w$ | $\ell W,\ u,\ z,\ w$ |
| ov $b$ | $h>0$ even, turn gives $mX^b$ | $m,\ h-2+b,\ 1-z,\ v[4]^z$ |
| op1 $b$ | $h$ odd, $z=0$, turn gives $mX^b$ | $m,\ h-1+b,\ 0,\ U_j(v)$ |
| oz | $h$ odd, $z=1,\ v=[u]w$, turn gives $m$ | $mY,\ u-1,\ 0,\ U_{j-1}^{h+1}(w[4])$ |

The fold **ow** moves the boundary without changing the tape. The internal transfers through **GEval** are rechecked with the actual table in FourTM and with E0 and H disabled in [Seven](../Seven). All uses of the exceptional instructions after the common opening must therefore occur on the external turns. The finite tape checks are described below.

**Start.** On the blank tape, states A through G are first visited at times 0, 1, 2, 3, 13, 14, 15. At step 2019 the head is in C at coordinate 61, the word starts at $-42$, and the full tape is
$$
 P^3XY^2X^2(YX^4)^5Y^2X^{12}
$$
with zeros elsewhere. The function **start** checks the entire set of ones. Theorem **common_path** in [GEntry.v](../FourTM/GEntry.v) takes the blank machine through the initial evaluation, the first fold and the next turns. Put
$$
 w=U_2^3(E_2([4]^4)),\qquad
 v=U_3^2(w_{>1}[4,4]).
$$
The resulting checkpoint is
$$
 D(P^3XYX^3 Z_b,\ w_1,\ 0,\ v).
$$
Here the level is 3. The Python calculation starts at this checkpoint. No vector head or second needs a descriptor until the checker establishes its origin by a subsequent producing call.

For $\Psi(x)=40\cdot 2^x-8$, write the initial height as $R_1-10$. Expanding the four level-two calls gives
$$
 R_1=\Psi^{\Psi^3(4)/2}\big(\Psi^2(2)+2\big)+8 .
$$
Indeed the first call produces $[2,\Psi^3(4),\Psi^3(2)+2]$. The second then has head $\Psi^3(4)-2$ and third entry $\Psi^2(2)+2$. The final head is the second entry of the third call less two. This supplies the initialization for the congruence calculations.


### Turns

The generator in [route2.py](route2.py) uses two stacks. [replay.py](replay.py) checks their result by an independent cursor on a word. A power token is a run of identical units of positive length. Lowercase p, x and y mean runs of $P,XX,YY$. The only opaque crossings that the checker accepts are

| Enter and leave | Direction on page | Input per unit | Output per unit |
| --- | --- | --- | --- |
| F | left | 1010 | 1010 |
| F | left | 10110 | 01110 |
| G | left | 1010 | 1111 |
| C | right | 1010 | 1010 |
| C | right | 01110 | 10110 |
| B | right | 1010 | 1010 |
| B | right | 1111 | 0000 |

For each row the literal run on one unit stops at its first exit, at the opposite side in the entering state. No row uses E0 or H1. Concatenation proves it for every positive power. Intermediate tokens distinguish identical bit strings with different crossing histories.

On a direct turn, counts up to 15 are expanded literally. Larger counts expose three units on either side of a residual token. Regrouping is verified by matching the constituent bits and the ordered residuals. At a return boundary the initial p count may be increased by any nonnegative integer. In every subsequent direct turn this excess is an independent variable carried unchanged by the leftmost p. Its baseline always exceeds 15 after the first return boundary. A fold does not change it.

For a repeated script with count changes $d_i$ per copy, the checker bounds the starting counts throughout by the minimum at the two endpoints. For $d_i<0$ the required floor is $24-d_i$, otherwise it is 15. The body is replayed on **independent** nonnegative excesses above those floors. The two final descriptions must spell the same word at the floors, with each excess insertable at a common position in the corresponding runs and in the same phase of the unit. Inserting all excesses therefore preserves equality. This proves the word translation for any copy. From the first return boundary onward the leftmost p has nonnegative change per copy. In some repetitions it increases by **two** on each copy. It never sets the repetition count and is never decremented by a repeated script. The direct-turn check uses a free leading count above 16. The actual count is maintained separately. The checker verifies a lower bound of 120 on entry to each pass, a strict lower bound of 15 through it, and at least 120 again at each return boundary. The count of a repetition is the least of the candidate quotients leaving 24 units on decreasing registers. All the comparisons and divisions in this selection, including those for unselected registers, pass through the arithmetic checks below.

### Retaining two entries

For a producing call at level $k$, define its raw value

$$
 R=\mathrm{second}(U_k(v))+2k+4.
$$

Attach a pair $(k,b)$ to stand for $R-2k-b$, initially with $b=4$ for the new second entry. Its first use as a vector head after a further call has $b=6$. A positive call takes the old second entry less two as its new head, and installs the new second. A reset has at least two calls, so its last two calls determine both pairs. A fold removes the head. No calculation reads an entry with unknown origin. An entry only receives a number $i$ when its raw value $R_i$ is **exposed** in a scalar. The producing call itself can be earlier.

For a repeated script without a reset or fold, the height change per copy is even, the flag returns to its original value, and the level increases by a constant. The endpoint test in [scalar.py](scalar.py) verifies the required height at every action. The last two positive visits determine the pairs if there were any such visits. With a single visit per copy take the penultimate one from the preceding copy.

A repeated script with resets consists of the groups

~~~text
ov 2, ov 2
ov 1, oz, op1 1, op1 0
~~~

It starts at even height at least 4 with flag 0 and has at least two groups of the second kind per copy. The first kind increases the level by 1, leaving height and flag alone. The second kind resets at the current level, makes two further calls at that level and leaves an even height equal to the old head less two. The pairs now come from the two further calls. Thus the last group uses the head from the penultimate group, and gives height $R-2k-8$ for the penultimate group’s level $k$. All call levels in a script are nondecreasing. The bounds below ensure the required height for the next reset. These formulas are checked along with the literal word calculation on each repeated script.

## 2. Comparing the values of different powers

Use [GCert](../../../BB7/verify_g12/GCert) for the upper and lower estimates on the vectors. Here $b$ is called **big** in Coq. Each $b_k$ increases weakly with the argument from two, increases weakly with the level at arguments at least six, and satisfies $b_k(x)\ge16x+64$ for $x\ge2$.

A producing call at level $k$ has raw value $R=\mathrm{second}(U_k(v))+2k+4$. A retained descriptor $(k,b)$ stands for $R-2k-b$, with $b=4$ for the second entry just produced and $b=6$ when the next call moves that entry to the head and subtracts two. Each retained descriptor has its producing epoch. A raw value gets a positive index only when its entry is exposed in scalar arithmetic. The stored pair suffices since every head used has a known origin. On a repeated script the checker derives the last two producing visits and, if there are reset groups, the penultimate group supplying the exposed height. For a reset the raw value consumed comes from before the reset. The two new descriptors come from its last two calls.

Write
$$
 b_1=\Psi,\quad b_{k+1}(x)=b_k^{\lfloor x/2\rfloor}(6)-2,\quad
 B(H,r)=b_H^r(6),\quad M_r=16r+8\cdot2048+128,\quad
 g(x)=2^{2048}(x+1).
$$
A frame keeps a ceiling $H$, a floor $L$, an allowance $r$, depth $d$ and epoch $e$. The head is at least $M_r$, the next $d$ entries at least $M_{r+2}+2$. Vector entries and recorded values are bounded by $B(H,r)$. Record the second of a producing call and that value less two. For records $x,y$ in strictly increasing epochs, $g(x)\le y$. For any record $x$ earlier than $e$, require $g(x)\le b_L(M_r)$. The retained descriptors refer to actual entries.

At the checkpoint take $H=L=4$, $r=100$, $d=3$ and epoch 0. The first recorded value is the height $R_1-10$. This is exactly **initial_frame** in [Origin.v](../../../BB7/verify_g12/GCert/Origin.v). In particular the first exposure is above $2^{4096}$. The checker verifies that every subsequent exposed value has strictly later epoch than the first. Every subsequent producing level for an exposure is at least 4.

The frame rules follow from [Frame.v](../../../BB7/verify_g12/GCert/Frame.v) and [Budget.v](../../../BB7/verify_g12/GCert/Budget.v). Appending a 4 preserves the depth, dropping a head costs one depth, and a call restores depth 3 while adding 2 to the allowance. A rise to $k>H$ increases the epoch and sets the floor to the former ceiling plus one. The increase is justified by **up_gap**, which gives $g(B(H,r))\le b_{H+1}(M_r)$. The explicit floor test covers visits one below the ceiling. In the absence of a rise, **f_cap**, **front_f** and **f_second** supply the upper bound, head bounds and the new lower bound at the floor, respectively. In a monotone batch it suffices to check the first level against the floor and the retained levels at the end. Calls omitted before a retained rise may use the old level until the first increase, then the higher ceiling with the new floor.

For a reset with $q$ calls at the ceiling one may make an additional epoch jump when
$$
 q-2\ge2r+2\cdot2048+32 .
$$
Apply **frame_jump** in [Surge.v](../../../BB7/verify_g12/GCert/Surge.v) to the first $q-2$ calls, increase the allowance to $r+2(q-2)+g(B(H,r))$, and use the remaining two calls normally. The added term permits the floor to return to 4. The checker ordinarily establishes this inequality using the head $u\ge M_{r_0}$ consumed at the preceding reset, its count $q_0$, exactly two intervening positive calls, $u\ge8q_0$ and $8q\ge7u$. Substitute $r=r_0+2q_0+4$. A successful jump clears the previous comparison. A fold or a batch clears it as well. Thus no earlier jump contributes an omitted allowance to this calculation.

### A direct estimate within an epoch

Two exposures can be in the same epoch even on a part of the run with a huge level. For these comparisons we use [Columns.v](../Four/Columns.v). Write $c_i(v)$ for the $i$-th vector entry, starting at one. The two useful statements are

$$
 c_2(U_k v)\le c_3(U_k v)\le c_4(U_k v)\le c_5(U_k v)\qquad(k\ge5)
$$

and
$$
 c_2(U_j w)\ge \Psi(c_2(U_k v))\qquad(j,k\ge5)
$$
when $w$ is obtained from $U_k v$ by removing at most two entries from the front and padding on the right. The calls have valid inputs and the earlier second entry is at least six.

To see the key step, **big_tail** gives the bound $b_k(x)+2$ for every output after the first if the input head is $x$. After an additional call its first entry is therefore at least $b_k(x)$. Iterating two more times can only improve this lower bound. Since heads are even, expanding $U_{k+1}$ now gives $c_2(U_{k+1} w)\ge b_k(c_3(w))$. For the initial ordering at level three, write $F_x(z)=\Psi^{x/2+1}(z)$. The level-two update is
$$
 [x,y,z]\longmapsto[y-2,F_x(z),F_x(2)+2].
$$
It makes the third entry at most the second. If $z\le y$ then $F_{y-2}(2)\ge z$, so two updates give first entry $F_x(z)-2$ at most the second $F_{y-2}(F_x(2)+2)$. Three level-two calls suffice. Expanding one level at a time proves the ordering of the first part of the tail. Its surviving third entry therefore supplies the lower bound for the next call.

The code applies **next_column** only when two positive slots of equal epoch were exposed after the first two exposures of a bridge or the exit. By that point both values must have been produced within the pass. Indeed each retained descriptor can be exposed only once. Calls replace the second, possibly transferring its descriptor to the head. A fold consumes a head and advances the second, and a reset consumes a head and replaces both. Thus the order of actual producers agrees with exposure order. The formulas for batches select the same producers as expansion. All producing levels throughout these passes are at least the entering $a>161$. The depth test requires at least one unit of depth to remain after a pop, so there are at most two pops between calls. Within batches the regular scripts have no pops, and a reset group has just one followed by calls restoring depth three.

For each such producer let $y$ be its second entry. We have $y\ge2^{4096}$ by **big_tail** and the margin on the head. Also $b_k(2)\ge2k+6$ by the defining iteration, using $b_{k+1}(2)=b_k(6)-2$ and the growth bound. Thus $R=y+2k+4\le2y$. The next second is at least $40\cdot2^y-8>2^{2048}(2y+1)$. This proves the required separation for all such ties. No ordering of equal-epoch powers in the opening or the repeating templates is assumed.

### Signs in the affine arithmetic

Use $M=2^{1803}3^{351}5^{1051}$ and the fixed representative $Q_0$ of Section 4. A stored number has the form
$$
 c_0+\sum_{i>0} t_i (R_i-Q_0)/M+
        \sum_{j=1}^3 t_{-j}(y_j-o_j)/M.
$$
There are two or three incoming coordinates, as applicable. The last sum is absent in the opening and is formally zero on the first return of a round. If only formal markers remain, the constant gives the exact sign. This occurs for $j-a=2$ in the 46-fold case. For the other templates $y$ is the previous input vector of coordinates and $o$ its reference. The reference need not be integral. Undo the centering after multiplying by $M$. Let $D$ be the sum of the absolute variable coefficients and the absolute constant. In a nonconstant sign test **Frame.comp** requires a leading positive-index slot which has strictly later epoch than every other positive slot, or satisfies the direct estimate above for any ties. The checker requires
$$
 D<M2^{80},\qquad D<|t_{\rm top}|2^{1460}.
$$
When the old coordinates are in use, the leading slot must come from at least the previous entry epoch. All powers exposed before that entry have earlier epochs. A boundary coordinate obeys the stronger first bound with 32 in place of 80.

For an actual recorded value $u$ the level estimates give $u\le R\le2u$. This includes the special height by its size. A raw value from a later epoch is larger by a factor at least $2^{2047}$. Inductively a boundary coordinate is at most $2^{34}$ times the previous maximum raw value, using the boundary norm and then the separation on the next pass. Thus even allowing this extra factor for all three old coordinates, $1460+34<2047$ ensures that the leading term fixes the sign. The constant is covered since the raw values exceed $2^{4096}$. Terms of coefficient zero are removed exactly. This also justifies the comparisons that choose the limiting repetition count.

## 3. Return maps

At a boundary $h=z=0$, the two descriptors are $(a,6),(a,4)$ of the current epoch. The ceiling is $a$, $d=3$, and there is no pending reset test. All exposed values have earlier epochs. We may set the floor to $a$ at entry because this only weakens the numerical lower bound required of earlier epochs. The checker verifies that all calls in the following pass are at least this high. We have $j>a>161$, and $x>161$ when present. The leading $P$ count is treated as in Section 1. The remaining coordinates and the reference vector $b(Q)$ are as follows, where $\ell$ denotes the left word.

| Round | $\ell$ following the leading $P$ run | Coordinates $u$ | $b(Q)$ |
| --- | --- | --- | --- |
| 1 | $1000000010101\,(XX)^x\,110$ | $x,j,a$ | $1,Q/2-4,Q/2-4$ |
| 2 and 3 | $100000001010110$ | $j,a$ | $Q/2-1,Q/2-3$ |
| 4 | $1000000010101\,(XX)^x\,110$ | $x,j,a$ | $1,Q/2-1,Q/2-1$ |

Here is the finite work. One repeated script counts as one jump, with its body verified separately. The direct count excludes folds and jumps. Each ordinary line is checked first with the incoming powers and then with an isolated copy of the output representation. The switch to the next round or the exit is checked on a separate copy of this representation. This convention allows a complete unchanged return at the beginning of a switch. Slot numbers are local to the finite verification.

| Calculation | Actions | Direct turns | Folds | Jumps | Last slot | Last epoch |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Opening after checkpoint | 287088 | 283595 | 589 | 2904 | 2390 | 5808 |
| Return 1 | 28654 | 28315 | 55 | 284 | 2628 | 6416 |
| Switch 1 | 279351 | 275994 | 549 | 2808 | 4712 | 11859 |
| Return 2 | 22650 | 22378 | 46 | 226 | 4856 | 12453 |
| Switch 2 | 393173 | 388378 | 805 | 3990 | 7742 | 20366 |
| Return 3 | 22650 | 22378 | 46 | 226 | 7886 | 20960 |
| Switch 3 | 172460 | 170366 | 349 | 1745 | 9256 | 24896 |
| Return 4 | 47777 | 47197 | 95 | 485 | 9701 | 25933 |
| Exit before H1 turn | 551118 | 544455 | 1076 | 5587 | 13620 | 36219 |

Fix one round. Index return boundaries by $m$ starting at zero, and let $F$ be the coefficient matrix of its seed. For each prime under consideration $Q$ is the center defined below. If $R$ lists the seed powers and $R^{(m)}$ lists the powers exposed on the next ordinary pass, the affine relations are
$$
 u_0-b(Q)=F(R-Q),\qquad
 u_{m+1}-b(Q)=A(u_m-b(Q))+G(R^{(m)}-Q).
$$
All powers in the current pass have the prescribed index order. A retained entry exposed on that pass can have been produced at the end of the preceding pass. In the argument about depth below we include those entries, using their actual producing levels.

Here are the finite checks behind these identities in [verify.py](verify.py).

1. **seed** examines the full starting coordinates. **base** in [phase.py](phase.py) checks both the literal constants and the row sums giving $b(Q)$ for any center. At the end of each switch, the new coordinates contain only positive indices strictly above the number at the start of the switch. No incoming coefficient remains. Earlier history can still affect the magnitudes of the freshly exposed powers.
2. On the first return, **mark** gives each coordinate an independent formal increment. For fixed residues the scalar operations are affine. Their output rows on those increments give $A$. The new power columns give $G$. **renew** subtracts $A$ applied to the input and verifies all coefficients and constants after clearing denominators. If $d$ is the coefficient of $Q$ in $b(Q)$, the check $Ad+G\mathbf{1}=d$ proves that the equation holds at all the required centers.
3. **rank_one** obtains a primitive integer row $s$ from the first row of $A$, fixing its sign by $s_1>0$. It uses the trace for $\lambda$ and checks $A=\lambda\alpha s$ and $s\alpha=1$ exactly. The full rational values are printed in the replay. Only the scalar $C_m=s(u_m-b(Q))$ needs to be followed for the remainders at later boundaries. Its update is
$$
 C_{m+1}=\lambda C_m+sG(R^{(m)}-Q).
$$
4. **isolate** drops the seed columns after the first return. The incoming negative slots now represent the preceding coordinates less their reference. Starting from this representation, the ordinary successor verifies every direct action, word, small count, height class, flag, jump, decreasing-register residue and relative exposure epoch against the first calculation. **renew** checks the same affine identity with translated indices. Thus the isolated output has precisely the form required to apply the calculation again. Absolute indices and absolute epochs play no role.
5. Each ordinary pass exposes a raw power $R$ produced at level $k\ge a_m+2$ with $4a_{m+1}\ge R$ and $a_{m+1}>a_m$. Its index relative to the starting slot count is 234, 144, 144 or 355 according to the round. Every call, including those for the two retained descriptors, respects the incoming level bound.

The following table gives componentwise minimum valuations at $2,3,5$ across nonzero coefficients. The first index $t_*$ is the least supported column in $sF$. The corresponding coefficient is denoted by $c_*$.

| Round | $t_*$ | Terms in $sF$ | $v(c_*)$ | Minimum on $sF$ | Minimum on $sG$ | $v(\lambda)$ |
| --- | ---: | ---: | --- | --- | --- | --- |
| 1 | 2006 | 88 | $(-116,-5,-66)$ | $(-116,-5,-66)$ | $(-57,-2,-41)$ | $(-56,-2,-41)$ |
| 2 | 4657 | 24 | $(-32,4,-19)$ | $(-32,0,-19)$ | $(-68,0,-40)$ | $(-67,2,-40)$ |
| 3 | 7578 | 47 | $(-73,4,-33)$ | $(-73,0,-33)$ | $(-68,0,-40)$ | $(-67,2,-40)$ |
| 4 | 8365 | 190 | $(-212,16,-163)$ | $(-212,-1,-164)$ | $(-105,-1,-82)$ | $(-104,8,-82)$ |

## 4. The four counts of ordinary returns

### Pulse depth

Here we use the pulse descent proved in [Pulses.v](../Return/Pulses.v). For the producing call $U_j(w)$, descend to level 2 by replacing the input at level $k+1$ by $U_k^{w_1-1}(E_k(w_{>2}))$ at level $k$. Let $K_t,Y_t$ be the head and third entry of the resulting level-two input for slot $t$. The second of the parent comes from the second of the lower call less two. The offsets in the raw values compensate at each descent. For $w_1=2h$ the level-two second and third are
$$
 \Psi^{h+1}(w_3),\quad \Psi^{h+1}(w_4-2)+2.
$$
Thus $R_t=\Psi^{K_t/2+1}(Y_t)+8$. By **stable_long** in [Stable.v](../Four/Stable.v) both $K_t+2$ and $Y_t-2$ are results of at least 1,200 pulse iterations on positive inputs at a producing level of at least 4. In particular $K_t>65536$. Slot 1 has the separate initialization in Section 1 and is absent from all four seeds.

Take the center $Q=0$ at 2. At 3 and 5 let $c=Q-8$ be the limit of the pulse iteration, keeping the exponent class 0 modulo 4. This is the compatible sequence of stable residues with $Q=40\cdot2^c$. After one pulse the exponents are multiples of four. Differences in this class gain at least one ternary digit per step and exactly two further factors of five when nonzero, using $v_5(16^a-1)=1+v_5(a)$. These are immediate from the binomial expansion of powers of 16.

The integer representative $Q_0$ in [fast.py](fast.py) satisfies
$$
 4096\le Q_0<M,\qquad Q_0=40q_0,\qquad q_0\equiv 2^{Q_0-8}\pmod{M/40}.
$$
In particular $Q_0\equiv Q\pmod M$ at all three primes, and $R_t\equiv Q_0\pmod M$ for every exposed slot, including the special first height after adding 10. For the odd primes there are far more than 1051 pulses to stabilize. At 2 the exponent is larger than 1803. Put $\delta_t=R_t-Q$.

### One decisive column in each round

Use $K=K_{t_*}$. At the exposure of $t_*$ denote the ceiling and allowance by $H_*,r_*$. **seed_ceiling** gives $K\le B(H_*,r_*)$. When the producer is part of a batch, use the upper bound at the end of the retained group. The seed checks take place while the producing pass has its original coordinate references.

Every other supported term of $sF$ was produced at a level strictly above $H_*$, and $a_0>H_*+2$. Thus all the powers used by $sG$ in subsequent ordinary returns are also produced above this ceiling. This includes the two descriptors already at the incoming boundary. The ceiling never decreases. A producer with level $j>H_*$ is later than the exposure defining the ceiling, using the batch convention above. Its input head $u$ satisfies $u\ge M_r$ with $r\ge r_*$. In the first descent **prior_floor** gives a head at least $B(j-1,u/2-1)$, preserved by later descents. Since $j-1\ge H_*$ and $u/2-1>r_*+2048$, we have
$$
 K_t\ge 2^{2048}(K+1)+2 .
$$
The large difference in depths decides which term controls the remainders. In particular the slightly smaller 5-adic valuation of another coefficient in the fourth seed is harmless.

The 1,200 pulse iterations give $K_t+2\equiv c$ and $Y_t-2\equiv c$ modulo $4\cdot5^{2398}$. The first difference $\Psi(c+2)-c=120\cdot2^c$ has valuation 1 at 5. Each subsequent pulse increases this valuation by exactly two. Replacing $c+2$ by $Y_t$ changes the result after $j$ pulses by a multiple of $5^{2398+2j}$. Therefore $v_5(\delta_t)=K_t+1$. At 2 we have $v_2(\delta_t)=3+\Psi^{K_t/2}(Y_t)\ge3+50K_t$. At 3 we have at least $K_t/2$ digits.

### Locating the switches

Write $L=-v_5(\lambda)$ for the loss per return, $N$ for the number of ordinary returns made before using the checked switch, and $\eta$ for the valuation at that point. These are the choices that give the four finite switch calculations in Section 3.

| Round | $L$ | $K\bmod 4L$ | $K$ in terms of $N$ | $\eta$ |
| --- | ---: | ---: | --- | ---: |
| 1 | 41 | 158 | $41N+117$ | 52 |
| 2 | 40 | 150 | $40N+70$ | 52 |
| 3 | 40 | 150 | $40N+110$ | 78 |
| 4 | 82 | 158 | $82N+322$ | 160 |

For the residues, $K\equiv-10\bmod32$ and $K\equiv0\bmod5$ by the last pulse producing $K+2$. Its exponent is $12\bmod20$ since the preceding pulse gives a multiple of four equal to two modulo five. As $2^{20}\equiv1\bmod41$, this gives $K\equiv40\cdot2^{12}-10\equiv35\bmod41$. These congruences prove the third column. In particular each $N$ is a positive integer.

At any boundary $m\le N$ reached by ordinary returns the recurrence gives
$$
 v_5(C_m)=\eta+L(N-m),\qquad v_2(C_m)\ge1803,\qquad v_3(C_m)\ge351 .
$$
Indeed the contribution of $\lambda^m c_*\delta_{t_*}$ has valuation $K+1+v_5(c_*)-Lm$ at 5. All other nonzero terms, including those from the fresh columns, have over 1,200 additional digits by the depth gap and the coefficient bounds. At 2 and 3 the bounds follow term by term from $3+50K-256-104N$ and $K/2-256-2N$, respectively. These estimates apply to a finite sum of any length.

## 5. The exceptional units

The calculation in [pulse.py](pulse.py) needs $C_N/5^\eta$ modulo $5^{960}$. This is a calculation at fixed precision independent of the actual size of $K$. The two ingredients are the normalized defect of the decisive raw power and the unit parts of $c_*$ and $\lambda^N$.

Write $\ell=2j-1$ at depth $j\ge1$ and define
$$
 \Psi^j(c+2)-c=4\cdot5^\ell u_j,\qquad
 A_\ell=(16^{5^\ell}-1)/5^{\ell+1}.
$$
Expanding $(1+5^{\ell+1}A_\ell)^{u_j}$ for the next pulse yields
$$
 u_{j+1}\equiv 2\cdot 2^c A_\ell u_j\pmod{5^\ell}.
$$
One may use nonnegative exponent representatives to any necessary precision. The higher terms vanish to this precision after normalization. The fifth-power expansion gives $A_{\ell+1}\equiv A_\ell\bmod 5^\ell$ and $A_\ell\equiv3\bmod5$. Once $\ell\ge960$ the multiplier is fixed modulo $5^{960}$ and is 1 modulo 5. It advances $4u_j$ as well.

The large constant **CENTER** is checked directly as a fixed point modulo $4\cdot5^{1925}$ with the correct exponent class. The checker computes 481 and 482 pulses from this center plus two, subtracts the center and divides by $5^{961}$ or $5^{963}$ respectively. It checks the ratio against the multiplier derived above. Raising this multiplier to $K/2+1-481$ now gives the remaining advance for the normalized defect. The powers of five reserved for $Y-2$ in Section 4 are more than sufficient for this division.

For $l=-v_5(\lambda)$ the checker combines the known small congruences with $K\equiv Q_0-10$ modulo $5^{960+v_5(l)}$ to obtain $K$ modulo $4l\cdot5^{960}$. This determines $N$ modulo $4\cdot5^{960}$ and $K/2$ modulo $5^{960}$. These precisions suffice by the order of the group of units and because the multiplier above is 1 modulo 5. Multiplication by $c_*/5^{v_5(c_*)}$ and $(5^l\lambda)^N$ completes the calculation. The four checksums modulo $5^{23}$ are

| Round | Normalized unit |
| --- | ---: |
| 1 | 1751527301214242 |
| 2 | 5571292087455564 |
| 3 | 7459497142552676 |
| 4 | 6516377294882511 |

## 6. Remainders and the actual execution

In the opening and on a first ordinary pass all negative slots are absent or zero. Each raw difference $R_i-Q_0$ is divisible by $M$. The test in [fast.py](fast.py) checks that the stored coefficients are divisible by the divisor, and **checked_divmod** checks the exact quotient identities. The verifier rejects any tested modulus on an affine form unless it divides $30^6$.

In subsequent calculations the negative slots are real variables. At every remainder test with divisor $d$, **remainder** verifies that the row of coefficients on the previous coordinates, divided by $dM$, is a rational multiple $z s$ of the primitive row. Taking a gcd on the numerators after dividing out the row gives the minimum valuations below.

| Round | Ordinary successor $v_2,v_3,v_5$ | Switch or exit $v_2,v_3,v_5$ |
| --- | --- | --- |
| 1 | $(-116,-6,-84)$ | $(-674,-11,-443)$ |
| 2 | $(-137,-1,-81)$ | $(-993,-1,-640)$ |
| 3 | $(-137,-1,-81)$ | $(-287,-1,-165)$ |
| 4 | $(-209,7,-166)$ | $(-1449,7,-936)$ |

It remains to justify the old contribution $z s(y-o)$ to the quotient. The source is integral by induction, so only the primes dividing $d$ matter. In particular a reference with other primes in its denominator is admissible.

For an ordinary return from boundary $1\le m<N$, take $y=u_{m-1}$ and $o=b(Q_0)$. Thus
$$
 s(y-o)=C_{m-1}+s(b(Q)-b(Q_0)).
$$
The center correction has valuations at least $(1802,351,1051)$. The valuation of $C_{m-1}$ at five is at least $\eta+2L$, which covers every ordinary test in its round. The bounds at two and three follow from Section 4.

At boundary $N$ the checked unit determines an integer $t$ satisfying
$$
 t\equiv C_N\pmod{5^{\eta+960}},\quad v_2(t)\ge1803,\quad
 v_3(t)\ge351,\quad v_5(t)=\eta.
$$
Take $D$ to be the common denominator of $\alpha$ with its factors of five removed. Put $U=2^{1803}3^{351}D$. Multiply $5^\eta U$ by the residue of $(C_N/5^\eta)U^{-1}$ modulo $5^{960}$. The checker verifies $\alpha t$ integral in all coordinates.

Increase the incoming constants by $\alpha t$ and use reference $o=b(Q_0)+\alpha t/\lambda$. These changes cancel exactly by $A(\alpha t/\lambda)=\alpha t$. This same reference is used for the sign checks. Apart from the unchanged center correction, the older scalar error is
$$
 C_{N-1}-t/\lambda=
 (C_N-t-sG(R^{(N-1)}-Q))/\lambda .
$$
At five its valuation is at least $\eta+960+L$ by the depth gap. At two and three use the left side, getting at least 1803 and 343 respectively. This suffices even on the last switch with its loss of 936 factors of five. Each exceptional calculation is replayed to its end, without requiring that it follow the ordinary path up to any particular action.

### Induction order

Induct on the actions in a finite calculation. Every sign and division is checked using values or estimates already available. A turn and its vector rule establish the next configuration. For a repeated script, induct on its finite copy count with the endpoint minima, the independent excesses, the shape of the scalar updates and the bounds from Section 2. The frames certify the estimates on a raw power by the time it is exposed.

This establishes the opening and first ordinary return. If the ordinary path has reached $m\le N$, the recurrence up to $m$ already gives the claimed valuations. For $m<N$ the ordinary successor is justified and reproduces the hypothesis with translated slots and epochs. At $m=N$ the adjusted reference justifies the switch. The end of a switch either has the new seed with all incoming coefficients gone or reaches the final turn. This supplies the next induction without any assumption about the magnitudes of future powers. The leading $P$ excess is transported throughout.

## 7. Growth, halt and the longer table

### The four sizes

The normalization of the fast-growing functions here is the one in [GCert/Fgh.v](../../../BB7/verify_g12/GCert/Fgh.v). The opening chain printed by **chain** has 274 indices from 3 to 2006. Slot 3 is produced at level 7, so its raw value is at least $b_4(2)$. For each link from $x$ to $y$ with new producing level $k$, the checked descriptor condition and **raw_lower** give
$$
 x\le4(2k+6),\qquad b_k(2)\le y.
$$
The first 272 links give
$$
 R_{2001}\ge64\,\Omega^{272}(273)+64
$$
by **links_size** in [Growth.v](../Return/Growth.v). Put $x=\Omega^{272}(273)$. The last link has producing level $k\ge8x+5$. The depth estimate **K_big**, followed by **big_exp**, gives
$$
 41N_1+117=K_{2006}\ge b_{k-1}(2)\ge64\Omega(x+1)+64
 \ge128\Delta(273)+64.
$$
Here $\Omega(x+1)\ge2\Omega(x)$ by retaining two iterations at level $x$ and using $f_x(t)\ge2t$ for $x,t\ge2$. Thus $N_1\ge\Delta(273)$.

For each round $i$ its seed satisfies $a_0>R_{t_*}\ge K_{t_*}\ge N_i$. The witness at each ordinary return gives $4a_{m+1}\ge R\ge b_k(2)$ with $k\ge a_m+2$, implying $a_{m+1}\ge\Omega(a_m)$. Thus $x_i$, the final $a$ of that round, is at least $\Delta(N_i)$. In particular $x_1\ge\Delta^2(273)$.

At each of the first three switches, the next decisive power comes from a call at level $k\ge x_i+2$. The new depth is at least $b_{k-1}(2)\ge64\Omega(x_i-1)+64\ge128(x_i-1)+64$. Since $x_i>161$, even the largest loss 82 and offset 322 give $N_{i+1}\ge x_i$. This proves
$$
 x_4\ge\Delta^5(273).
$$
[Growth4.v](../Four/Growth4.v) proves the implication for these four witnesses, with their actual offsets.

### The last 14 transitions

At the last DD checkpoint the left word is $P^p\,1010011011010110$. The flag is 1, and the height $h$, whose leading slot is 13620, satisfies $h>x_4$ by the replay. After the sweep over the suffix, F enters the rightmost of the 16 literal bits in the reflected picture. The reads are

~~~text
F0 G1 F1 D0 E1 F0 G1 F1 D0 E1 F1 D0 E0 H1
~~~

All moves are left on the page. The 16 bits become **1010110111001110**, and the head stops at position 1 with zero-based indexing. [Terminal.v](../Four/Terminal.v) checks the approach for the whole family of unbounded words, the terminal write and move, and $h<S_{211}<T_{211}$. Each completed turn and each live internal pass avoids the halt. This establishes the specific **middle** hypothesis in [Finish.v](../Four/Finish.v).

### Comparing the two H0 choices

In the original table the only transition into H is E0. It leaves a zero immediately to the left of the H head. On H0, W205 executes **0LF, 0RG, 1RA**. The middle transition acts on the zero left by E0. This gives exactly the tape, head and state of the single **1RA** in W211. H1 is common. The lemma **detour_score** checks the simulation.

There are 36 H0 visits before the first round, then 4, 2, 2 and 1 per ordinary return respectively. The three switches and the exit before the final turn add 39, 34, 11 and 55. These are the E0 visits on completed turns, since the entry and interior transfers avoid H and no repeated script uses E0. The last E0 leads to H1. In particular
$$
 T_{205}=T_{211}+2(4N_1+2N_2+2N_3+N_4+175),\qquad S_{205}=S_{211}.
$$
For the other blank starts of these two tables see [STARTS.md](STARTS.md).
