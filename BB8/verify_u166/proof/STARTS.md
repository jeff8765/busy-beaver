# Alternate starts of the four-stage machines

Eight entries from the first screen give six distinct tables after normalization. The original state names here are those in the [main proof](PROOF.md).

~~~text
A starts
W205       1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_0LF1RZ
W211       1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RA1RZ

G starts
W513       1RB1RG_1RC1RA_1RD0LC_1LE1LC_1RF0LD_0RH0RG_0RA1RE_0LG1RZ
W514       1RB1RG_1RC1RA_1RD0LC_1LE1LC_1RF0LD_0RH0RG_0RA1RE_1RB1RZ

C starts
W269/600   1RB1RG_1LC0RA_0LH0LD_0LE1LB_1LF1LD_1LG1LE_1LA0RG_0RD1RZ
W275/602   1RB1RG_1LC0RA_0LH0LD_0LE1LB_1LF1LD_1LG1LE_1LA0RG_1LF1RZ
~~~

The main verifier includes [these checks](starts.py) for W211. The H0 simulation then gives the same conclusions for W205.

## Starting in G

The G start reaches exactly the A-start configuration after five steps instead of six. In the reflected coordinates, relative to the head, this is C with ones at $-2,0,1$. No H transition has occurred. Translation of a blank tape has no effect on the rest of the run. Thus W514 and W513 have the original scores and take one step less than W211 and W205 respectively.

## Starting in C

After 1912 steps, the C start reaches the TT word from Section 1 of the main proof with exactly one leading $P=10110$ removed. The original entry takes 2019 steps. The literal checks include every one on the tape and the state at the head. The state order is CDEFGABH and the direction is reversed for normalization. A reflected halt is written as 1RZ throughout, which has no effect on time or score.

The TT evaluation up to the first external turn uses the same two X blocks, four paired inputs and terminal argument in both cases. The prefix is an arbitrary left context in **consume_XY**. The program checks the seven external paths of **FourTM/GEntry.v** with and without the leading $P$. Their changes to height and vector therefore agree.

Now maintain the relation that the two left words differ by exactly that initial $P$, with the entire remaining configuration identical after translation. For each turn the extra checker uses both words. It verifies that the output relation is preserved, the lists of E0 visits match and the ordered list of crossings of each unexpanded run is identical. The compared crossing data include the state, direction, current kind of block and ordinal position. The same finite excess is therefore traversed the same number of times, at the same cost. The literal step count on the longer word is always at least the count on the shorter word. The check after removing a prescribed suffix or appending $Y$ ensures that the leading block remains available.

These checks also run on every repetition body, with the same independent excesses used in the main proof. A fold appends $W$ to both left words, preserving the relation. All counter passages outside the turns have the same cost because they act on identical data and leave the arbitrary left context alone. The terminal sweep and the last 14 reads lie to the right of the differing leading block. Thus the induction of the main proof applies to the two starts at once, including all three switches and the exit.

As a result, W275 has three fewer final ones than W211, takes at least 107 fewer steps, and has the very same terminal height. This height alone is greater than $\Delta^5(273)$. Since the H0 visits agree and the H0 delay is always two steps, the same comparisons hold between W269 and W205. In particular **W205 is the longest of these six normalized tables**. These comparisons do not exclude other eight-state machines.

The [E start](../README.md) gives U166, with two extra steps over W205.
