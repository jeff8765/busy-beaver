# Five returns with periods 64 and 75

Start in A on a blank tape. Count the final instruction into Z in the time $T$, and count ones on the resulting tape for the score $S$. Superscripts denote iteration. Write

$$
f_0(x)=x+1,\qquad f_{i+1}(x)=f_i^x(x),\qquad
\Omega(x)=f_x(x),\qquad \Delta(x)=\Omega^x(x)=f_{\omega+1}(x).
$$

We prove

$$
\Delta^6(538)< S_{97875} < S_{101474} < T_{101474} < T_{97875}.
$$

The two machines share a counter calculation with five rounds. The number of repetitions in the first round is at least $\Delta(538)$. Each repetition raises a level at least as fast as $\Omega$. At the end of each of the first four rounds, the level already reached bounds the **number** of repetitions in the next round from below. The five rounds therefore give five more applications of $\Delta$.

The mathematical issue is to prove that each round leaves its repeating path at the prescribed count. The finite traces alone cannot do that. Sections 3 and 4 explain the modular recurrence and induction that force all five changes of path. The [formal conclusion](PairCross/Complete.v) has no premise concerning any unverified portion of the run.

## 1. The common computation

The printed tables in [Tables.v](PairFive/Tables.v) differ at H1 and I1. Both have exactly one halt, I0 with instruction 1RZ. Reflect the tape horizontally while keeping the conventional state names for this description. Thus R moves to the left on the page. If reading the internal G12 proof, its states EGFDABC correspond to the printed ABCDEFG.

There are two relevant cases when E reads 0. In the first, start at position 5 of the following length-eight word, numbering from 1. The head ends in state C at position 5. Everything outside the word is unchanged.

| Initial word | Final word | g97875 steps | g101474 steps |
| --- | --- | ---: | ---: |
| 10000110 | 00101111 | 18 | 16 |

The other case starts at the first cell of 01110. The five instructions read E0, H1, I1, H1 and I0, in that order. The final words are 10101 and 11011 respectively. The two words differ in population by one. These facts hold with arbitrary tape on each side by [the local procedure](PairReturn/Route.v), [its implementation](PairFive/Tables.v) and [the final comparison](PairFive/Compare.v).

The execution proof below accounts for every E0 after the initial blank steps. The first case is called a successful probe. The second occurs exactly at the end.

### Counter notation

Use $X=10$, $Y=00$, $Z_b=110$, $P=XZ_b$ and $W=Z_bZ_b$. A configuration $D(\ell,h,z,v)$ begins with $\ell X^h W$, then has a block $X^uW$ for every entry $u$ of $v$. When $z=0$, replace the last such block by $X^{u-1}$. State C scans the blank just after the word. The level is $j=|v|-1+z$.

At step 2019 the entire nonblank portion is covered by the word
$P^3XY^2X^2(YX^4)^5Y^2X^{12}$, starting at position $-42$ with the head at position 61. This is a short independent check in [examples.py](examples.py). The formal proof starts at the blank tape itself and obtains the common counter entry by [GEntry.v](Seven/GEntry.v) and [Finish.v](PairFive/Finish.v).

For the counter recursion, set $U_0(v)=[2\,\mathrm{head}_0(v)+6]$ and $E_0(v)=[14]$. With entries numbered from 1 and missing positive-level arguments set to 4, use

$$
U_{j+1}(v)=E_{j+1}(v)=[v_2-2]\,U_j^{v_1+1}(E_j(v_{>2})).
$$

A turn acts on the left word. Extract its trailing $X$ blocks as $mX^b$. The basic actions are as follows. Brackets indicate lists and juxtaposition concatenates them.

| Action | Condition | New left word, height, flag and vector |
| --- | --- | --- |
| ow | $h=0$, $v=[u]w$ | $\ell W,\ u,\ z,\ w$ |
| ov $b$ | $h>0$ even | $m,\ h-2+b,\ 1-z,\ v[4]^z$ |
| op1 $b$ | $h$ odd, $z=0$ | $m,\ h-1+b,\ 0,\ U_j(v)$ |
| oz | $h$ odd, $z=1$, $v=[u]w$, $b=0$ | $mY,\ u-1,\ 0,\ U_{j-1}^{h+1}(w[4])$ |

The action ow is a fold. The [word checker](PairReturn/Word.v) verifies the literal turns, including the new successful probe. The counter transfers use the shared core with the exceptional instruction disabled. The [join lemmas](PairReturn/Join.v) turn the checked plans and arithmetic evidence into an actual route.

## 2. Two recurring configurations

The two recurring boundaries have height and flag zero. An arbitrary leading power of $P$ is followed by one of these words. Here $x$ in a word denotes an exponent on $XX=1010$. There are two live counter descriptors with levels $a_F,a_B$, with respective offsets 6 and 4.

| Folds per return | Remaining word | Selected level $a$ | Reference $(x,j,a)$ |
| ---: | --- | --- | --- |
| 64 | $1000001000\,(XX)^x\,110$ | $a_F$ | $(-1,Q/2-2,Q/2+1)$ |
| 75 | $1000000010101\,(XX)^x\,110$ | $a_B$ | $(1,Q/2-1,Q/2-1)$ |

$Q$ is the common raw-power center at the precision under consideration. A negative reference is allowed because a reference is subtracted from an actual count. Both live levels have the same reference. They are **independent inputs** when checking the derivative rows. [Model.v](PairRound/Model.v) selects the front level for the 64-fold program and the back level for the 75-fold program. [Shape.v](PairRound/Shape.v) tracks the actual sizes separately. The last raw power for $x,j$ is 7 exposures later than that for the levels at a 64-fold boundary, and 90 later at a 75-fold boundary.

There are eight finite programs. A plan consists of a straight-line block or a repeated body and its repetition rule, followed by a change of marker representation. Each repeated body counts as a single action. All rows below count symbolic operations. For example, 39 successful probes occur in the fifth exit, however large its other repetitions are.

| Program | Plans | Actions | Folds | Repeated bodies | Successful probes |
| --- | ---: | ---: | ---: | ---: | ---: |
| Opening | 20,472 | 509,700 | 1,059 | 5,184 | 40 |
| Ordinary 64 | 1,188 | 29,771 | 64 | 307 | 2 |
| Ordinary 75 | 1,507 | 37,471 | 75 | 376 | 1 |
| Switch 1 | 3,777 | 88,926 | 176 | 900 | 4 |
| Switch 2 | 12,253 | 303,125 | 585 | 3,031 | 23 |
| Switch 3 | 3,867 | 96,935 | 210 | 1,001 | 8 |
| Switch 4 | 23,859 | 588,977 | 1,188 | 5,935 | 54 |
| Exit 5 | 15,890 | 394,058 | 757 | 3,945 | 39 |

The opening includes a final 64-fold return to align the two exposure indices with the later boundaries. Rounds 1, 3 and 4 share exactly the same ordinary program. Rounds 2 and 5 share the other. All endpoints and successful-probe counts are checked in [Verified.v](PairFive/Verified.v). Only the two ordinary programs repeat an unbounded number of times.

## 3. The scalar that determines each switch

A new raw power arises when a counter entry is exposed. For a producing call at level $j$ on $v$, the relevant value is the second component of $U_j(v)$ plus $2j+4$. A producer also has a descent depth $K$ defined by [Pulses.v](PairReturn/Pulses.v). A sufficiently deep power is close to the common center in the 2-adic, 3-adic and 5-adic senses. For the decisive power the 5-adic valuation of its defect from the center is exactly $K+1$.

For each of the two ordinary programs the return matrix is rank one. On the three selected coordinates it factors as $A=\alpha\lambda s$ with $s\alpha=1$. The integer row $s$ and column $\alpha$ are

| Folds | $s$ | $\alpha^\mathsf{T}$ | $(v_2,v_3,v_5)(\lambda)$ |
| ---: | --- | --- | --- |
| 64 | $(381774757,219840370,22765626)$ | $(1,-1,-8/3)/101226051$ | $(-91,3,-44)$ |
| 75 | $(4351,2950,-1599)$ | $(1,-1,-8/3)/5665$ | $(-73,9,-67)$ |

Write $u_m$ for the coordinates after $m$ ordinary returns and $b(Q)$ for their reference. Project the affine formulas onto $s$ to obtain

$$
C_m=s(u_m-b(Q)),\qquad
C_0=sF(R-Q),\qquad
C_{m+1}=\lambda C_m+sG(R^{(m)}-Q).
$$

Here $F$ is the matrix from the incoming passage and $G$ is the matrix on fresh powers during an ordinary return. The raw powers are listed in order of exposure. These formulas are used with finite precision, clearing denominators by $M=2^{1803}3^{351}5^{1051}$. The checked model data are in [Data.v](PairRound/Data.v).

Let $c_*$ be the coefficient of the decisive raw power in the projected incoming formula. The first such exposure comes from the opening. The next four come from the preceding switches. The rank in the next table uses Coq's numbering. The opening starts at rank 0 and the switches start at rank 1. Put $L=-v_5(\lambda)$ and choose $c$ so that $K=LN+c$. Then $\eta=c+1+v_5(c_*)$.

| Round | Folds | Local rank | $(v_2,v_3,v_5)(c_*)$ | $L$ | $c$ | $\eta$ | $C_N/5^\eta\bmod 5^{23}$ |
| ---: | ---: | ---: | --- | ---: | ---: | ---: | ---: |
| 1 | 64 | 3898 | $(-99,7,-47)$ | 44 | 106 | 60 | 6901327719984274 |
| 2 | 75 | 430 | $(-77,10,-66)$ | 67 | 159 | 94 | 3081640682371414 |
| 3 | 64 | 1443 | $(-258,-2,-157)$ | 44 | 238 | 82 | 10545061315398871 |
| 4 | 64 | 501 | $(-95,7,-44)$ | 44 | 106 | 63 | 11295653051717243 |
| 5 | 75 | 4373 | $(-39,6,-27)$ | 67 | 159 | 133 | 2122071300193334 |

All five divisions defining $N$ are exact. In addition to $K\equiv -10\bmod 32$ and $K\equiv Q_0-10\bmod 5^{1051}$, the pulse descent gives $K\equiv293\bmod737$ with $737=11\cdot67$. In fact the relevant outer exponent is $152\bmod330$, $2^{330}\equiv1\bmod737$, and $40\cdot2^{152}-10\equiv293\bmod737$. See [SwingMod.v](PairReturn/SwingMod.v). The 32 and 737 congruences give each offset modulo 44 or 67.

The decisive term loses $L$ digits at five on every ordinary return. The separation checks on the producing calls put later terms beyond the needed precision. Thus the decisive term has valuation $\eta+L(N-m)$ at stage $m\le N$. At the other two primes the extra precision in the powers covers the losses. The displayed units are short checksums. [Switches.v](PairReturn/Switches.v) verifies the deeper calculation, using 960 base-five digits of the normalized unit. In particular the projected value before the last ordinary return is known modulo $5^{\eta+L+960}$. The earlier values have the divisibility needed by the ordinary path.

## 4. Why the finite checks suffice

[RoundTrip.v](PairRound/RoundTrip.v) proves the induction. A boundary carries an interval for each large count, a modular reference and a row of affine coefficients. Each ordinary program has a checked action on those rows. The first boundary is checked against the incoming formula. At each later boundary the projected recurrence through the returns already made supplies the input congruence for the next program. When $m<N$ the ordinary program applies. At $m=N$ the exceptional reference applies.

In more detail, choose a lift $t_*$ of the terminal projected residue with enough factors at two and three and with $\alpha t_*$ integral. The switch starts with the reference shifted by $\alpha t_*$. Applying the matrix to the corresponding older shift $\alpha t_*/\lambda$ gives precisely that change. The residual older contribution is governed by

$$
C_{N-1}-t_*/\lambda =
\big(C_N-t_*-sG(R^{(N-1)}-Q)\big)/\lambda.
$$

The valuation bounds therefore validate the checked dividers for the switch. [Profiles.v](PairRound/Profiles.v) proves all five numerical contracts. The respective input and output precisions at five are $(104,1020)$, $(160,1051)$, $(126,1042)$, $(107,1023)$ and $(199,1051)$. The two ordinary programs and each switch are also checked for sizes, signs, remainders and marker joins. The next decisive power belongs to the new passage, so the induction can restart.

Two details matter on these long finite paths.

* **Recovering low digits.** Separate congruences can lose more digits than the joint affine formula. In the opening we recover precision after plans 13,500 and 17,800, counting completed plans. On the fourth switch we recover after 13,200, 18,100, 20,550 and 21,850 plans. The last exit uses 9,200 and 13,100. [Many.v](PairCross/Many.v) proves that the new powers have a common center modulo $M^8$. [Repeat.v](PairCross/Repeat.v) accounts for one factor of $M$ per recovery, and [Fourth.v](PairCross/Fourth.v) checks the actual divisibility of every retained row.
* **A cancellation at the end.** Number the plans of the fifth exit from zero. Let $x$ be the second marker before plan 14467 and $y$ the seventh marker just after plan 14624. The leading interval terms for $y$ cancel. Pulling the linear form $300y$ back through these 158 plans gives $72x+5628$. In particular $y$ is positive. [OneMarker.v](PairRepair/OneMarker.v) supplies the endpoint formulas and their interval bound. [Marker.v](PairCross/Marker.v) and [Last.v](PairCross/Last.v) check the equality against the actual plans and continue the forward proof.

[Assembly.v](PairCross/Assembly.v) composes the ordinary returns, four switches and the exit. The theorem **pair_arithmetic** discharges all arithmetic hypotheses of the tape proof.

## 5. From the first exposure to the final score

The opening gives 539 linked exposures from slot 3 at level 7 to slot 3899 in the one-based replay, corresponding to ranks 2 through 3898 in the Coq opening. With $b_p(2)$ denoting the auxiliary counter bound called **big** in Coq, the first value dominates $b_4(2)\ge64\cdot538+64$. Each of the first 537 links has an old value $x$, a producer level $p$ and a new value $y$ satisfying

$$
x\le4(2p+6),\qquad b_p(2)\le y.
$$

The hierarchy estimate gives $y\ge64\Omega^{537}(538)+64$ after those links. The last link supplies the level of the decisive producer. Applying the depth estimate and $K_1=44N_1+106$ yields $N_1\ge\Delta(538)$. The complete calculation is [first_stage](PairFour/Growth4.v).

Let $a_m$ be the tracked size at a boundary in any round. Initially $a_0\ge N$. The checked growth condition gives a producing level $p\ge a_m+2$ and a raw value $y$ with $b_p(2)\le y\le4a_{m+1}$. Hence $a_{m+1}\ge\Omega(a_m)$ and $a_N\ge\Delta(N)$. A switch supplies the next decisive producer above the previous final level. The depth bound, including each loss and offset in Section 3, gives $N_{i+1}\ge a_{N_i}$. By [five_stages](PairFive/Five.v), $N_5\ge\Delta^5(538)$ and the fifth final level is at least $\Delta^6(538)$.

The exit preserves a height $h$ strictly above that level. Its left word, absorbing nine explicit copies of each repeated block into the variable powers, is

~~~text
101101011010110p101101011010110100000110110100101101010101010x101010101010110
~~~

Here p and x denote arbitrary powers of $P$ and $XX$. [Final.v](PairFive/Final.v) verifies the last 41 symbolic moves with both powers left arbitrary. The head reaches the second local case of Section 1. The protected suffix contains at least $h+4$ ones. Thus the smaller score already exceeds $\Delta^6(538)$.

Finally the exact number of successful probes is
$$
k=168+2N_1+N_2+2N_3+2N_4+N_5.
$$
Every successful probe costs g97875 two more steps. Both final probes take five steps. The latter leaves g101474 with one more 1. This proves the ordering in the introduction and the gap $T_{97875}-T_{101474}=2k\ge2\Delta^5(538)$.
