# Growth and residues for Hokanson’s graph

This completes the size and parity arguments for [PROOF.md](PROOF.md). The upper bound for the shorter runs separates the scores of the three alternate starts from the two long ones. All vectors in the definition of L_n start with entries ≥3. The exceptional auxiliary vector ending in 1 is handled by the displayed two lower calls, without an assumption on arbitrary input ending in 1.

## Uniform bounds

Define E(q)=7·2^(q+1)−4 and the following functions on q≥3.

```
G_2(q)     = E(q)−1
G_(n+1)(q) = G_n^[floor((q−1)/2)](7) − 1
```

Each is nondecreasing and ≥4q+10. The base follows directly. The inductive step uses that the first application at 7 gives at least 38 and each additional one adds at least 31, while floor((q−1)/2) increases every two arguments.

For n≥2 and V=(R,p,q), the output of L_n is an n-vector whose final entry is at least 3 and whose preceding entries are each at least 8. If p≥4, **each preceding entry is at least G_n(q)+1**. The lower vector U in the definition of L_n has every entry at least G_n(q)+1 even if p=3. In particular its last entry is at least 4 whenever the exceptional return requires it.

For n=2 we have U=(E(q)). The result is (E(q),p−1) for p≥4 and (24,E(q)−1) for p=3. Now suppose the result holds at n≥2. After one application of L_n to any admissible input, its penultimate coordinate is at least 8. After two, the final coordinate is at least 7 and every earlier coordinate is at least 8. Define the margin to be the minimum of the final entry and each preceding entry minus 1. A margin m≥7 is maintained by L_n. In two applications it rises to at least G_n(m). This is because all but the last are raised by the first application, and the next final entry is the preceding penultimate value minus 1.

Thus the q+1 applications in U at dimension n+1 give margin at least G_(n+1)(q)+1. This proves the assertion for p≥4. When p=3 the additional two calls start at (3,U−). If n=2 their first call has first component 24. If n≥3 the input's penultimate entry comes from U, so it is at least 4. The first call then has every nonfinal entry at least G_n(3)+1 ≥ 23. In both cases the second call has final entry at least 22 and all other entries at least 8. The new final coordinate last(U)−1 is admissible too. This proves the general statement and validates the finite level inductions on the tape.

## Residue of the rebuilt terminal

The standard residues modulo 8 in increasing order of vector position i, starting at 1, are 4−(i−1). For n≥2, three successive applications of L_n suffice to give these residues on every coordinate. A single application suffices on the first n−1 coordinates if p≥4.

For n=2, E(q)≡4 for q≥3. The first output may start with 24 in the exceptional case. The next two applications always have p≥4, so both residues are correct by the third application. For n>2, U involves at least four lower calls. Hence whenever p≥4 the first n−1 positions have the standard residues. This condition always holds after the first application. The third therefore gets the last position right too, by taking the penultimate position minus 1.

Following a growth from dimension n−1 to n, the new vector is (3,Z) with Z an output at dimension n−1. Its penultimate entry is the penultimate entry of Z, at least 8 for n≥3. If the preceding dimension also resulted from a growth, Z had its first n−2 residues in standard form. The next terminal supplied by the d=3 rule is then the component at position n−2 of Z minus 1, congruent to 5−(n−2)−1 = 6−n ≡ −n−2 modulo 8. The runs in the three-rebuild argument all have at least two growth steps before using this fact.

## First rebuilt value

Let B_i(x)=2 ↑^i x with Knuth arrows. The definitions give G_n(4x) ≥ 4 B_(n−1)(x)+4 for x≥1. For n=2 this follows from E. Inductively the first x applications of G_n starting at 7 get to at least 4 B_n(x)+4. The first one gives ≥38 and B_n(1)=2. Each further application uses B_n(y+1)=B_(n−1)(B_n(y)). The definition of G_(n+1)(4x) has 2x−1 applications. For x≥2 the extra application absorbs the subtraction of 1, and x=1 follows directly.

Write Z_i=L_i(V_i) for the dimension-i output on the initial growth path from (3,10). We have Z_2=(24,14331). Thus Z_3 ends in 23. Since V_4 ends in 23, the penultimate entry of Z_4 is at least G_4(23)+1. Hence the last member of Z_5 is at least G_4(23). The same argument at dimensions 6 and 7 bounds the first rebuilt terminal.

```
last(Z_5) ≥ G_4(23) = G_3^[11](7)−1 ≥ 4 B_3(9)+4
last(Z_7) ≥ G_6(last(Z_5)) ≥ 4 B_5(B_3(9))+4
```

Both uses of the penultimate bound have p≥4 by the growth rule.

## Three diagonal lower bounds

Use F_0(x)=x+1, F_(n+1)(x)=F_n^\[x](x), F_ω(x)=F_x(x), as in the [Kropitz proof](../kropitz/README.md). All these functions are strictly increasing on x≥2 and the finite levels increase in their index there, by induction.

For x≥2, G_n(4x)≥4 F_n(x)+4. For n=2 use F_2(x)=x·2^x. To pass to the next level start the 2x−1 iterations at 7. The first x−1 iterations reach at least 4(x+1). Apply the induction hypothesis on the last x iterations. Strict increase absorbs the subtraction of 1. For n≥4 we have

```
G_n(3) = G_(n−2)^[3](7)−2 ≥ 4 F_ω(n−2)+4.
```

Indeed G_k(7)≥4k+4 for k≥2, since each new k uses three iterations of the previous function at 7 and subtracts 1. Of the three applications above, the first therefore supplies at least 4(n−2), the second supplies the diagonal bound and the third more than covers the subtraction.

Suppose a rebuilt terminal is at least 4x+4. If it is odd, the next d=3 occurs at dimension n' at least the current dimension plus 2x. Its rebuilt value is at least G_(n'−1)(3) by the penultimate bound at the preceding dimension. This is at least 4 F_ω(x)+4. If the terminal is even, the next d=4 likewise needs at least 2x growths. The final vector in the score has dimension m two larger still, with its first entries at least G_m(3)+1, since its last level is applied four times. The score therefore exceeds F_ω(x). Starting with x=B_5(B_3(9)) and using the odd, odd, even sequence proves the claimed threefold bound on the number of ones.

## Separating the alternate starts

Say a vector fits b if b≥8 and 2x+2≤b for each entry x. A vector that fits b becomes a vector fitting F_(n+1)(b) under L_n. For n=1 this follows from 2v+4 and F_2(b)≥64b. In the induction step U needs q+1 applications of the lower function. Even if the exceptional case requires two additional calls, q+3≤b. Each intermediate insertion of a 3 and deletion or decrease of an entry preserves the current bound. This proves the assertion.

B, F and C start from a vector fitting 50. Let i be the number of growths, 2 for B and F and 9 for C. There are i+5 level applications through the final score calculation, all at dimensions ≤i+4. Thus all coordinates fit b=F_(i+5)^\[i+5](50). The score is at most 6·13+13b+2, smaller than one more application of F_(i+5) to b. In particular it is below F_(i+6)(50).

For x≥8 and 2≤k&lt;x, two applications of F_k from x already reach F_k(50), so F_k(50)≤F_ω(x). The B and F scores are therefore below F_ω(10). The final dimension for C is 13. The last-score estimate gives at least 4F_ω(10)+4. Its upper bound is F_15(50)≤F_ω(16), below the stated December lower bound. See [HUpper.v](coq/HUpper.v).

## Direct comparison with the November score

The [comparison](coq/HComparison.v) imports the definitions of W0, A1, W1, A2, Xh and σK1 in the earlier Kropitz proof. For every x≥8,

```
σK1 < F_ω(F_ω(F_ω(x))).
```

This is a bound on the actual score expression. To see it, write g(w)=2w+4 and G₀(w)=g^\[w+2](0), G_(k+1)(w)=G_k^\[w+2](0). Say f is bounded at level j if w+4≤b always implies f(w)+4≤F_j(b). The base g is bounded at level 1. Iterating the inequalities preserves this four-unit margin, so G_k is bounded at level k+2.

Take b≥8, k+3≤b and n+1≤b. Let t=F_(k+2)^\[n](b). It is at least b and at least G_k^\[n](0)+4. One more application multiplies it by at least 64 and is bounded by F_ω(b). Thus

```
32·(G_k^[n](0)+4+b) ≤ F_ω(b).
```

Apply this successively at b=x, F_ω(x), F_ω(F_ω(x)). Use (k,n)=(1,2) for W0, (A1,4) for W1 and (A2,W0+2) for Xh. The factor 32 absorbs the two new indices A1=2(W0−1), A2=2(W1−1), then the final expression 28+8Xh+2A2. This gives the stated strict inequality.

The earlier Kropitz proof supplies W0≥108 and σK1>F_ω(F_ω(W0)). The C upper bound is below F_ω(W0), so even σK1−1 beats C. [HBridge.v](coq/HBridge.v) uses each table's halting configuration to connect these inequalities directly to all eight machines.

## Raising the innermost argument from 9 to 15

The [stronger theorem](coq/HBoost.v) uses one entry that survived a short carry. Write H=G₃ in the notation of this file. For j≥1, say x beats j when x≥4 B₃(j)+4. The arrow bound above shows that H(x) beats j+1 if x beats j. Also H(7) already beats 3. Indeed B₃(3)=2^16, and the first two of the three G₂ calls from 7 reach at least 69, enough to use the G₂ bound with argument 4·17. The subtraction of one leaves ample room.

From Z₂=(24,14331), we get Z₃=(x,p,23) with p≥8 and x≥H(14331)+1. In particular x beats 3. The penultimate entry of Z₄ comes from the last coordinate after 24 applications of L₃ to (3,3,x). Consider these 24 calls.

* The first has last entry at least H(x) and middle entry exactly 23. This follows from the p=3 case with two extra L₂ calls.
* The second has last entry 22. Its first entry y is at least one plus H of the preceding last, so y beats 5.
* The third takes 23 applications of L₂ from (3,y). The first result is (24,G₂(y)), with G₂(y)≥y+1. Each of the remaining 11 pairs preserves or increases this last value. Hence the third L₃ result has middle entry at least y+1.
* The fourth L₃ result has last entry at least y. This is where keeping the odd iteration count improves the bound. The uniform estimate used earlier lost this entry.
* Every further pair raises the last-entry bound from m to H(m). Ten pairs remain, so the last entry after 24 calls beats 15.

Thus the last entry of Z₅, after the decrement, is at least 4 B₃(15)+3. At such an input G₆ iterates G₅ at least 2 B₃(15)+1 times from 7, then subtracts one. The extra iteration absorbs that subtraction. Consequently the first rebuilt terminal is at least 4 B₅(2·B₃(15))+4. The same three diagonal estimates give the improved lower bound on the final ones, **4 F_ω^\[3](B₅(2·B₃(15))) + 4**, inclusive.
