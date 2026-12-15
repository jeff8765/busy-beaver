# Hokanson’s graph · From the blank tape to the halt

[Hokanson’s two machines](README.md) share the same score. This calculation gives more than

```
F_ω(F_ω(F_ω( 2 ↑^5 (2 ↑↑↑ 9) )))
```

ones at halt. The three other normalized starts B, C and F also halt. They each reach the even terminal case without any of the three large rebuilds. The exact score expression for all five tables is below. [check.py](check.py) verifies the elementary tape moves, the actual starts and 180 finite instances of the carry rules. The unbounded proof is given here. The [bounds and residues](BOUNDS.md) are part of the proof.

## Starting words

Use `1RB0LD_1RC1RE_1LA1LD_1RG0LC_1RF---_1RD1RE_0RA0LA`. The undefined instruction E1 could equivalently be 1RZ for counting ones. The listed version starting 0RB0LB takes one extra step on blank tape, then agrees after renaming. See the [standard machine strings](README.md) and [the parsed tables](coq/HOriginal.v) for the correspondence.

Write X=01. For a vector V let W(V) concatenate a block X^v 0 for each v, **including a trailing zero**. Put M(V) equal to the analogous concatenation of (11)^v 0. Use 3^n in a vector for n entries each equal to 3. Concatenation of vectors is indicated by commas. Put

```
P_n(V,T) = A W(3^n,V) T,       H_n(V,d) = P_n(V,X^d 0001).
```

Here V has n entries. The head scans the first displayed cell and the exterior tape is blank. The literal blank starts reach H_2((3,t),d).

| Start | Steps | t | d |
|---|---:|---:|---:|
| A | 1174 | 10 | 13 |
| B | 1899 | 24 | 8 |
| F | 1894 | 24 | 8 |
| C | 2983 | 24 | 22 |

## Two leftward returns

Uppercase states A and E precede the scanned cell. C scans the bit immediately to its left. Write J for D scanning to the left with a 1 on its right. The following are finite moves verified literally in [check.py](check.py). None uses a bit outside the displayed input.

```
A X          → 11 E              E X           → 11 E
E 000 X      → 11110 A
A 000        → C 001             A 001         → J X
E 001        → C X 0             E 0001        → J 000
E 0000000    → J 0 X 0 X         E 0000011     → 111011 E 1   (halt)
E 000001 0^7 → C X 000 X 0 X 0 X
E 000001001001 → J 0 X³ 0001

11 C         → C X               11 J          → J X
110 C        → C 0 X             110 J         → J 000
00 C         → A X               0000 J X      → A X 000 X
```

Induction gives the following rules on a stack of any length. In (K;s) the whole tape is M(K) A s with blank exterior. K has all entries at least 3. If the machine has reached M(K) C s, applying the C rules gives A W(K) X s. If it has reached M(K) J X s, the J rules first give A X 000 followed by the blocks X^(k−1) 000 for the successive k in K, then X s. Moving right using `A X^t 000 X → (11)^(t+2) 0 A` for positive t now gives **(3,K;s)**. Each group takes the first X of the next group, including the last X before s. The condition k≥3 ensures the remaining run is positive.

In particular, for t≥1,

```
(K; X^t 0 X s)  → A W(K,t+2) s
(K; X^t 00 X s) → (3,K; X^(t−1) 000 s)
(K; 000 s)      → A W(K,1) X s
(K; 001 s)      → (3,K; s)
```

For the second line, X^t becomes 2t ones, then 0001 in E produces J 000. Crossing the ones with J produces X^t. The first X is used in the J return. The other lines follow from the respective C and J returns.

## Preparing a carry

For a nonempty vector Z write Z− for all but the last member, and z for its last member. Put

```
Q_n(Z,T) = (3^(n−1), Z− ; X^(z−1) 00 T).
```

We give a function L_n on n-vectors with entries at least 3. A computation P_n(V,T) reaches Q_n(L_n(V),T) if T starts with X, or if n≥2 and the penultimate entry of V is at least 4. The base n=1 works for arbitrary T. The size induction in [BOUNDS.md](BOUNDS.md) proves that the calls are legitimate and gives all required lower bounds.

For n=1 set L_1(v)=2v+4. Apply the first stack rule v times with empty K, each time increasing the first block by 2 while decreasing v by 1. The result is Q_1. For n≥2 write V=(R,p,q) and put

```
U = L_(n−1)^[q+1](3,R)
if p ≥ 4     L_n(V) = (U,p−1)
if p = 3     L_n(V) = ( L_(n−1)^[2](3,U−), last(U)−1 ).
```

Brackets in a superscript denote iteration. To check this rule, two consequences of the stack rules are useful. For b≥3 and a vector Z with z≥3,

```
Q_n(Z,X^b s)        → (3^n,Z; X^(b−2) s)
Q_n(Z,X^b 0 X s)    → P_n(Z,X^b 0 s).
```

The first uses the J return then the rightward move across X^(z−2) 000 X. The second finishes with a C return. Now regard P_n as P_(n−1) with vector (3,R) and continuation X^p 0 X^q 0 T. Prepare and apply the second consequence q times, then prepare once more. The first consequence leaves (3^(n−1),U; X^(p−2) 00 T). For p≥4 this is the claimed Q_n. For p=3 and T=X s, the second and third stack rules give P_n((U,1),T). Repeat the lower computation, this time consuming just one copy, with p replaced by last(U)≥4. This proves the second formula. The lower calls see a continuation beginning with X throughout. Thus no further exception is needed at this level.

## Reading the terminal

Write Z=L_n(V) and z=last(Z). From Q_n(Z,X^d 0001) the same J return and rightward move give (3^n,Z; X^(d−2) 0001) for d≥2. For d≥3 there is another J return to (3^(n+1),Z; X^(d−3) 000) with only blanks following.

* **d≥5.** Use the seven-zero E identity to reach (3^(n+2),Z; X^(d−4) 001001), then the first stack rule. This gives H_(n+1)((3,Z),d−2).
* **d=3.** The 000 rule gives P_n((3,Z−),X^z 0 X 0 X). Prepare, then use the second consequence in the preceding section with b=z. The result is H_n(L_n(3,Z−),z). This is a rebuild, where the last computed value becomes the new terminal.
* **d=4.** The seven-zero E identity gives (3^(n+2),Z; 001001). Two 001 rules and the 000 rule on blank give P_(n+2)((3,3,Z),01001).
* **d=2.** The 000 rule applied to the first result gives P_n(Z,010011).

For the d=4 case the remaining steps at dimension m=n+2 are the following. Each line begins with a preparation, so R changes to L_m(R) on that line.

```
P_m(R,01001)       → P_m(L_m(R),0001001001)
P_m(R,0001001001)  → H_m(L_m(R),2)
H_m(R,2)           → P_m(L_m(R),010011)
P_m(R,010011)      → E reading 1
```

For the first line use the J return across 00 X, leaving X^(z−2) 000001 before blank. With z≥3 the resulting E uses the 13-bit C rule. For the second, E uses the 12-bit J rule, followed by a C return across the resulting X^(z−2) 0 X³ 0001. Here the preparation with a non-X continuation is valid because the preceding L_m has penultimate component at least 8. The third line is d=2. The fourth repeats the first line's first J return, this time with 0000011 at the right. The E halt rule applies.

For an exact score formula, let n,V be the dimension and vector when the first d=4 is reached. Put

```
m = n+2,     Z = L_m^[4](3,3,L_n(V)).
score = 6m + 2 sum(Z) + 2.
```

Indeed the final word consists of M(3^m,Z−), then 2(z−2) ones and 1110111, with the last 1 scanned in E. The formula counts all of them.

## Which path is taken

The qualitative size and congruence statements used here are proved in [BOUNDS.md](BOUNDS.md). B and F first reach d=4 at n=4. C reaches d=4 at n=11. Their final dimensions are 6 and 13. For A the initial d=13 reaches d=3 at n=7. At a terminal reached immediately after at least one d≥5 step, with n≥4, the next value z is congruent to −n−2 modulo 8. This uses the standard residues for the penultimate component produced at dimension n−1. The special n=3 penultimate value in this calculation also has the required residue.

1. At n=7 the first rebuilt d is 7 modulo 8. It is large and odd. After (d−3)/2 growths the new dimension is 1 modulo 4 and the new terminal is 3.
2. The next rebuilt d is 1 modulo 4. It is large and odd. After (d−3)/2 growths the dimension is even and the terminal is 3.
3. The third rebuilt d is large and even. After (d−4)/2 growths the terminal is 4. The finite ending just proved now applies.

This proves halting for the four starts, including the normalized December machine, and hence for its one-step extension. The comparison with the stated December bound requires the quantitative argument in [BOUNDS.md](BOUNDS.md).
