# The sharp threshold for the length spectrum of a star

2026-12-27 (version 1)

> **Status.** AMR-2026-230, version 1. The result, proof, programs and text are by OpenAI Codex, commissioned by Anthropic Claude. A separate OpenAI Codex session ([ANS-1229](../../reviews/ANS-1229-codex-review-AMR-2026-230.md)) used the same kind of system as the author. The reviewer found a faulty reversal in the earlier draft. A further separate OpenAI Codex session checked the corrected passages, including the construction and threshold argument. The full revision was not reviewed again. No human has checked anything. There is no formal proof and no novelty claim. The [earlier theorem](https://arxiv.org/pdf/2612.02800v2#page=12) gives 55 as a sufficient threshold. The second question in Problem 6.2 lies outside this report.

## 1. Question and result

Anholcer, Bartkowiak, Bosek and Grytczuk [1, Problem 6.2, p. 15] ask in their first question

> What is the least $`n_0`$ such that the two-interval formula in Theorem 4.10 holds for every $`n\ge n_0`$?

There are $`n`$ agents, one centre $`C`$ and $`n-1`$ leaves. Each agent assigns the $`m`$ goods distinct additive scores $`1,\ldots,m`$. A word names the agent taking her favourite remaining good at each turn. It is **universal** if for every such profile, in both directions on each centre–leaf edge, the observer values her bundle at least as much as the target's bundle after deletion of any one target good (EFX). Empty targets impose no constraint. Write $`\sigma`$ for the set of feasible lengths, including zero.

As in [1, Section 4.3], let $`d_n`$ be the least integer $`d\ge1`$ satisfying
```math
3d\ge n-4\qquad\text{or}\qquad
\left\lceil\frac{n-2-3d}{2}\right\rceil\le
\left\lfloor\frac{d-1}{3}\right\rfloor ,
\qquad m_n=3n+d_n.
```

**Theorem (proved).** The least threshold is **25**. For every $`n\ge25`$,
```math
\sigma(K_{1,n-1})=\{0,\ldots,3n-1\}\cup\{m_n,\ldots,4n-1\}.
```
At every feasible length at least $`3n`$ in this range, the centre necessarily takes three goods. At $`n=24`$, length $`78`$ is feasible although $`m_{24}=79`$.

The source proves the formula for $`n\ge55`$, includes both intervals for all $`n\ge3`$ and excludes some shorter lengths [1, Theorem 4.10]. We use its constructions and late-turn method. We keep track of the loss in the last positions for all centre sizes and use both integer tests defining the gap. The proof below needs no computation.

## 2. Feasible lengths

A pick at turn $`p`$ is worth at least $`m+1-p`$ to its owner and beats every later good in her ranking. We give the constructions for completeness. Letters denoting lists stand for consecutive blocks, and a bar reverses a list.

### Through the first three rounds

For $`0\le m\le n`$ use distinct agents. Each target is empty after any required deletion.

For $`m=n+j`$ with $`0\le j<n`$, use
```math
C\,L_1\cdots L_{n-1}\,L_j L_{j-1}\cdots L_1,
```
where the appended block is empty for $`j=0`$. Every leaf compares with an empty remainder at the centre. The centre takes its top good, worth $`m`$, and every leaf has at most one good left after deletion.

At $`m=2n`$ use a permutation followed by its reverse. Each agent's two turns sum to $`m+1`$, so their scores sum to at least $`m+1`$, enough against any singleton.

For $`m=2n+d`$, $`0\le d\le n-1`$, partition the leaves into lists $`R,I`$ of sizes $`b=n-1-d,d`$. Use
```math
R\,C\,I\,C\,I\,I\,\overline R .
```
Each member of $`R`$ has turn sum $`m+1`$ and scores at least $`m+1`$. When nonempty, the three $`I`$ blocks end at $`n,n+d+1,n+2d+1`$, so each member scores at least $`3n+1=m+b+2`$. Thus every leaf covers any surviving centre good. The centre picks at $`b+1,n+1`$, scoring at least $`2m-b-n=m+2d+1`$. This covers a singleton. Against a triple the centre's two picks precede the corresponding picks of any surviving pair in order, so each beats its match.

### The upper interval

For $`d_n\le d\le n-1`$, take $`a=0`$ if $`3d\ge n-4`$, and otherwise take $`a=\lceil(n-2-3d)/2\rceil`$. Put $`t=d+a,\ s=n-1-a-t`$. In the second case monotonicity gives $`3a\le d-1`$ and $`2a\le n-1-3d`$, so $`s\ge2d`$. Partition the leaves into lists $`S,A,I_0`$ of sizes $`s,a,t`$. Use the two words of [1, Proposition 4.11], respectively
```math
\begin{aligned}
&C\,S\,S\,I_0\,C\,C\,I_1\,I_2\,I_3\,\overline S,\\
&S\,A\,C\,S\,A\,I_0\,C\,C\,I_1\,I_2\,I_3\,\overline S .
\end{aligned}
```
Number $`I_0`$ from 1 to $`t`$. Take $`I_1`$ in increasing order, $`I_2`$ in decreasing order within each parity, the parity of $`t`$ first, and $`I_3`$ with the two blocks exchanged. For each label $`i`$, its rank within its decreasing parity block is $`1+\lfloor(t-i)/2\rfloor`$. Across the two orders add the opposite block size once, then add $`i`$ for $`I_1`$. The resulting sums of positions in $`I_1,I_2,I_3`$ are $`3j+3`$ for $`t=2j+1`$, and $`3j+1,3j+2`$ for odd and even labels when $`t=2j`$, respectively.

In both words $`m=3+3s+2a+4t=3n+d`$. The last centre turns are $`P=2s+2a+t+2`$ and $`P+1`$, with $`m=P+1+3t+s`$. Each four-item leaf's first three turns follow the corresponding centre turns. Conversely its first pick beats either late centre good, and its last three scores sum to at least $`m-1`$. Indeed if the three within-block positions sum to $`U`$, the last three turns sum to $`3(P+1)+3t+U`$. Their sum minus $`2m+4`$ is at most
```math
2a-2t-1+\lceil3(t+1)/2\rceil\le0
```
since $`t\ge4a+1`$ gives $`3(t+1)/2\le2t+1-2a`$ with integral right side. Thus the last three scores total at least $`3(m+1)-(2m+4)=m-1`$. At least one late centre good survives. Beating it by one leaves enough to cover the other survivor, worth at most $`m`$.

In the first word each three-item leaf's outer turns sum to $`m+2`$, so the two picks score at least $`m`$ together and its middle pick beats either late centre good. The centre scores at least $`2m-3`$ since $`2P-m=s-2t+1\le4`$, enough against any two goods of a leaf because the centre took its top good, leaving at most $`(m-1)+(m-2)`$. In the second word each two- or three-item leaf can match any two surviving centre goods with its first two picks. The centre's last two picks score at least $`m-1`$ together since $`2P-m=s+2a-2t+1\le2`$. If the first centre good scores $`V`$, at most one good of a triple precedes it. Thus any surviving pair is worth at most $`m+V-1`$ to the centre, which scores at least that much. A singleton is worth at most $`m`$.

### The exception

For $`n=24`$ the tests fail at $`d=6`$ ($`18<20`$ and $`2>1`$), hence at every smaller positive $`d`$, and the first passes at seven. Use these turns at length 78, with one-based positions.

| Agent | Positions |
|---|---|
| $`C`$ | $`1,41,42`$ |
| $`A`$ | $`2,33`$ |
| $`S_i`$, $`0\le i<15`$ | $`3+i,18+i,78-i`$ |
| $`T_i`$, $`0\le i<7`$ | $`34+i,43+i,50+j,66-i-j`$, where $`j=(i+3)\bmod 7`$ |

The offsets $`9-i-j`$ are $`6,4,2,0,5,3,1`$, so all slots are filled once. The centre scores at least $`78+38+37=153`$, enough against any two goods worth at most $`77+76`$ to it. Against a four-item leaf it matches any three survivors in order. In reverse, each leaf has a pick before 41 beating either late centre good, and its other picks score at least 77 together. For $`A`$ use its first score, for $`S_i`$ the two outer scores, and for $`T_i`$ the last three scores, at least $`3\cdot79-159=78`$. A late centre good always survives and the other survivor is worth at most 78. This proves universality.

## 3. Necessary comparisons

We derive the bounds used below from rankings, following [1, Sections 2, EC.1 and EC.5]. Label goods by turn. An observer's ranking is feasible exactly when each own pick outranks all later goods. For sufficiency give everyone else chronological rankings. Inductively at turn $`p`$ the remaining goods are precisely those labelled $`p,\ldots,m`$, and the picker prefers $`p`$ among them. Consider the signed sum of retained target scores minus own scores. In ranking order it equals the sum of all prefix balances, counting retained target goods as $`+1`$, own goods as $`-1`$ and others as zero.

For a nonempty target the **defect** is the maximum signed sum over feasible rankings and single deletions. A word is universal exactly when every such defect is nonpositive. A good at rank $`r`$ occurs in $`m+1-r`$ prefixes, explaining the balance identity. Sort target goods chronologically in their occupied ranks. This preserves feasibility because each earlier target good requires a subset of the own predecessors of each later one. The target scores as a set are unchanged, so we may delete the last target good, which now has the smallest score.

For observer $`i`$ and target $`j`$ let $`H_{ij}(s)`$ be the chronological balance through turn $`s`$, counting the deleted good as a zero step. In chronological pair order, each outside good at $`g`$ may be delayed to any cut $`s\ge g`$ and contributes $`H_{ij}(s)`$. Insert goods after the pair turns through their chosen cuts, ordered by cut. This respects all own predecessors and realizes the choices simultaneously.

To see exactness, fix the gaps between successive own picks, including the initial and final gaps. Each other good can go in any gap after all its chronological own predecessors. Within each gap put the target goods first and advance them to their earliest allowed gaps. Moving a target left across a neutral good or an own pick weakly increases the signed score. The pair order is now chronological. An outside good released in a gap can go after the target block there or in any later gap. Earlier cuts in its release gap give no larger balance because only target steps intervene. Hence the defect is the sum of $`H_{ij}(s)`$ at all pair turns (including the deletion) plus $`\max_{s\ge g}H_{ij}(s)`$ for each outside good $`g`$ [1, Section 2.3].

**Late turns.** For an observer with $`q`$ turns $`p_1<\cdots<p_q`$, take the first $`\tau`$ target goods, with at least one further target good. Let $`b`$ count own turns before the $`\tau`$-th target turn and $`I`$ count target-before-own pairs among those two groups. Then
```math
\sum_{j>b}p_j\le(q-\tau)(m+1)+b\tau+\binom{\tau+1}2-\binom{b+1}2-2I
\le(q-\tau)(m+1)+\tau^2. \qquad (1)
```
Indeed move just those target goods up to the preceding own pick or the top. This permutes goods only within gaps between own picks, so each own rank stays equal to its turn. The first $`b+\tau`$ ranks now split into target and own rank sums $`\binom{\tau+1}2+I`$ and $`\binom{b+1}2+b\tau-I`$. Delete a later target good and compare with just the selected goods. The slack in the second bound is $`(b-\tau)(b-\tau+1)/2+2I`$.

**Size and order.** If the target has at least $`q+D+1`$ goods for $`D\ge1`$, choose $`\tau=q+D`$. The left side of (1) is nonnegative, so $`D(m+1)\le(q+D)^2`$. In particular $`m\le q(q+2)`$ for a difference of at least two.

If the target has $`q+1`$ goods and its $`r`$-th turn precedes $`p_r`$, then
```math
p_r\le r^2+(q-r)^2. \qquad (2)
```
Indeed delete the final target good and count it as an outside good here, free to move later in the ranking. Let $`f\ge r`$ retained target turns precede $`p_r`$. Delay outside goods before $`p_r`$ to just before it and all other outside goods to the end. The former contribute at least one each and the latter zero. On the own and retained target turns the balance sum is at least $`-q^2+2f(q-r+1)`$. Putting all own turns first gives $`-q^2`$ and each retained target-before-own inversion adds two. Adding $`p_r-r-f`$ gives at least $`p_r-r^2-(q-r)^2`$, proving (2).

### Bounding the centre size

Fix $`n\ge25,\ m\ge3n`$. Let $`p`$ be the minimum size, $`k`$ the centre size and $`Q`$ the largest sum of adjacent sizes. An empty bundle would force sizes at most one next door and at most two at distance two, so $`p\ge1`$. For adjacent sizes $`q,q+D+1`$, $`D\ge1`$, we have $`m\ge(n-2)p+2q+D+1`$. The size inequality gives $`D(n-2)p<q^2`$. Apply this with $`q=p`$ if the minimum is a leaf and $`k\ge p+2`$, then with $`q=k`$ for any leaf of size at least $`k+2`$. Smaller differences satisfy the respective bounds directly. Hence
```math
k\le1+24p/23<3p,\qquad
Q\le2k+1+k^2/(23p)\le3+3p.
```

Here is a coarse substitute for the outside count of [1, Theorem 4.1]. Cut at $`s=m-(2n+1)`$. Some agent $`i`$ picks at least three times after the cut. Choose any neighbour $`j`$. For every outside good up to the cut, the two observers together can obtain a balance sum of at least one by delaying that good, independently in their two profiles.

* If $`j`$ has no suffix pick, use $`H_{ij}(s)+H_{ji}(m)`$. This equals the suffix count of $`i`$ minus two.
* Otherwise $`H_{ij}(s)+H_{ji}(s)=0`$. If the first pair turn after the cut is a nonfinal turn of its owner, one walk increases by one there. The remaining possibility is the final turn of $`j`$ first. Then the next two pair turns increase $`H_{ji}`$ twice after its drop by one.

Every other position contributes at least $`-2`$ in total by using the same chronological cut in both walks there. At least $`s-Q`$ positions earn the improvement, so universality forces $`3(s-Q)\le2m`$. Consequently
```math
m\le6n+3+3Q\le6n+12+9m/n.
```
Thus $`m\le(6n+12)/(1-9/n)<11n`$ for $`n\ge25`$. So $`p\le10`$ and $`k\le p+1`$. Since $`m\ge np>(p+1)(p+3)`$ for $`1\le p\le10`$, the size bound puts all leaves in $`\{k-1,k,k+1\}`$. Now $`3\le k\le11`$, since $`k\le2`$ gives $`m\le3n-1`$.

## 4. A sum at the penultimate centre turn

Write $`h=k-1`$, let $`c_i`$ be the centre turns and put $`\gamma=c_h`$. For $`k=3`$ it suffices to treat $`m=3n+d`$ with $`0\le d<d_n`$, since the size bound gives $`m\le4n-1`$. Failure of the two tests gives
```math
n\ge3d+5,\qquad n\ge3d+3+2\lfloor(d-1)/3\rfloor,\qquad
11d\le3n-3. \qquad (3)
```
These hold also for zero, and the last follows using $`\lfloor(d-1)/3\rfloor\ge(d-3)/3`$.

Apply (1) to each leaf towards the centre with $`\tau=h`$. The positions after $`\gamma`$ consist of the late leaf turns and $`c_k\le m`$. Subtracting $`h`$ from each leaf size and summing gives $`m-hn-1`$. Thus
```math
\frac{m(m+1)-\gamma(\gamma+1)}2
\le m+(m+1)(m-hn-1)+h^2(n-1),
```
or equivalently
```math
\gamma(\gamma+1)\ge(m+1)(2hn-m)+2-2h^2(n-1).
```
For $`h=2`$, $`3n\le m\le10n/3`$, so the right side is at least $`20n^2/9+2-8(n-1)>n(n+1)`$. For $`3\le h\le10`$, $`hn<m<(h+2)n`$ gives a lower bound $`(h^2-4)n^2+2-2h^2(n-1)>(hn/2)(hn/2+1)`$ (use $`h^2-4\ge5h^2/9`$). Hence $`\gamma>n`$ and $`\gamma>h^2+1`$. If an $`h`$-item leaf finished after $`\gamma`$, (2) with that leaf observing the centre at $`r=h`$ would bound its last turn by $`h^2`$. If a $`(k+1)`$-item leaf picked $`h`$ times before $`\gamma`$, (2) with the centre observing it would give $`\gamma\le h^2+1`$. Both are impossible.

Call turns before $`\gamma`$ early. Let $`a,t`$ count the $`h`$- and $`(k+1)`$-item leaves. Among $`k`$-item leaves let $`u,v,w`$ count those with exactly $`h`$, at most $`h-1`$, and all $`k`$ turns early, respectively. Over the $`t+v`$ leaves let $`z`$ be the total shortfall from $`h-1`$ early picks per leaf. Then
```math
n=1+a+t+u+v+w,\quad m=kn+t-a,\quad \gamma=hn-t-v+w-z .
```
Put $`e=c_k-\gamma-1`$. Set aside the last turns of the $`u`$ leaves. Write $`D`$ for the sum of the largest $`u`$ slots minus the sum set aside. The $`L=3t+2v+z+1`$ remaining late turns sum to the first $`L`$ slots after $`\gamma`$ plus $`D\ge0`$. Since one of these turns is $`c_k`$, bounding the other $`L-1`$ from below gives $`e-D\le L-1`$. Apply (1) with $`\tau=h`$ to each of the $`t+v`$ leaves, whose sizes are $`h+2,h+1`$ respectively. Thus
```math
L\gamma+\binom{L+1}2+D\le\gamma+1+e+t(2m+2+h^2)+v(m+1+h^2).
```
Subtract the left side and use $`L-1=3t+2v+z`$. Substituting for $`m,\gamma`$ gives
```math
\begin{aligned}
0\le{}&t\left((3-k)n+t/2-2a+h^2-5/2\right)\\
&+v\left((2-k)n-a+h^2-2\right)
-z\left(\gamma+(z+3)/2\right)-w(3t+2v)+e-D . \qquad (4)
\end{aligned}
```

### Excluding larger centres

For $`4\le k\le11`$, use $`e-D\le3t+2v+z`$. The coefficients of $`t,v`$ are at most $`(7/2-k)n+(k-1)^2`$ and $`(2-k)n+(k-1)^2`$, both negative by convexity and the endpoints at $`n=25`$. The coefficient of $`z`$ is negative too. Hence $`t=v=z=0`$ and $`\gamma=hn+w`$. If a $`k`$-item leaf exists, its $`h`$-th pick precedes $`\gamma`$. By (1) from the centre,
```math
2hn+1\le\gamma+c_k\le m+1+h^2\le kn+1+h^2,
```
impossible since $`(h-1)n>h^2`$.

Otherwise $`m=hn+1,\ \gamma=m-1,\ c_k=m`$. The latest $`(h-1)`$-st turn $`R`$ is at least $`(h-1)n`$. If a leaf owns it, (1) towards the centre gives $`2R+1\le m+1+(h-1)^2`$, contradicting $`(h-2)n>1+(h-1)^2`$. If the centre owns it, (1) towards any leaf gives $`R+2m-1\le2(m+1)+(h-1)^2`$, also impossible. This eliminates $`k\ge4`$ for all $`m\ge3n`$. For $`k=3`$ each leaf takes at most four goods, giving $`m\le3+4(n-1)=4n-1`$.

## 5. Three centre turns

Now $`h=2,\ t=a+d`$. Define
```math
r=d-3a-1,\quad x=v+z,\quad J_0=2+3d+2a-n,\quad
J=m+2-2\gamma=J_0+2x-2w .
```
Let $`E`$ be twice the number of four-item leaves starting before $`c_1`$. By (2) any such start forces $`c_1\le5`$, so $`E\le\min(8,2t)`$. For a four-item leaf with one early pick, (1) gives late sum at most $`2m+4`$ if it starts after $`c_1`$, and $`2m+6`$ otherwise. With no early pick the bound is $`2m+5`$. Thus replace $`t(2m+6)`$ by $`t(2m+4)+E+z`$ before expanding (4). This gives
```math
(n+a-2)v+z\left(\gamma+\frac{z+1}2\right)+(3t+2v)w+D
\le tr/2+e+E . \qquad (5)
```

**Enough triples.** Using $`e-D\le3t+2v+z`$ gives $`(n-4)v\le t(d-3a+5)/2+8`$. Hence $`3a\le d+9`$ if $`t\ge4`$, and this also holds for $`t\le3`$. From (3),
```math
t\le4d/3+3\le n/2,\qquad
u+v+w\ge n-7-5d/3\ge n/4 .
```
Indeed use $`d\le3(n-1)/11`$ and $`n\ge25`$. Since $`d+5\le n/2`$, we get $`v\le(n^2/8+8)/(n-4)\le n/5`$. Thus $`u+w\ge n/20>1`$.

For any such triple, let $`B`$ count its first two picks before $`c_1`$. Apply (1) from the centre at $`\tau=2`$. If $`b=1`$ this gives $`\gamma+c_3\le m+5-2B`$. If $`b=0`$, then $`B=2`$ and $`c_1+\gamma+c_3\le m+4`$ with $`c_1\ge3`$, giving the same bound. Hence
```math
0\le e\le J+2-2B,\qquad J\ge-2. \qquad (6)
```

**First turns.** A two-item leaf starting after $`c_1`$ must start by turn two by (2). Thus if $`a\ge2`$, the centre and these starts cannot fit in the first two slots with $`c_1\le2`$. Thus $`c_1\ge3`$ and every two-item leaf starts before $`c_1`$. If $`E>0`$ then $`c_1\le5`$, leaving at most four slots for those $`a`$ starts and the $`E/2`$ four-item starts. Consequently
```math
a\ge2\quad\Longrightarrow\quad \left(c_1\ge a+1\quad\text{and}\quad E\le2\max(4-a,0)\right). \qquad (7)
```
If $`J<0`$, (6) forces every triple counted by $`u+w`$ to start after $`c_1`$. For one counted by $`u`$ with turns $`c_1<p<q<\gamma<b'`$, lift the first centre good to the top and the second just below $`q`$, preserving own ranks. Delete the third. Then
```math
m+(m-q)\le3(m+1)-p-q-b',\qquad b'\le m+2-c_1 .
```
For $`c_1\ge3`$ this costs at least $`(c_1-2)u`$ in $`D`$ by distinctness. In particular
```math
J<0\quad\Longrightarrow\quad E-D-3tw\le2. \qquad (8)
```
For $`w\ge1`$ use $`E\le2t`$. Otherwise $`u\ge2`$ and $`E\le2(c_1-1)`$, which gives (8) with the loss bound or directly for $`c_1\le2`$.

### The integer gap

By (3) and $`d-1=3a+r`$,
```math
J_0\le-1-2\lfloor r/3\rfloor,\qquad J_0\le2a-3,\qquad
3t=4d-1-r . \qquad (9)
```
In particular $`r>0`$ implies $`t\le4(n-1)/11`$. In (5) the coefficients of $`v,z`$ are at least $`n-2`$ because $`\gamma>n`$. Bound $`e`$ by $`J_0+2x-2w+2`$ from (6) and drop nonnegative costs to get
```math
(n-4)x\le tr/2+E+J_0+2. \qquad (10)
```

**We first show that $`J_0<0`$.** Suppose instead $`J_0\ge0`$. Then $`r=-b`$ for $`b\ge1`$, $`3d+2a\ge23`$ and $`d\le3a`$, so $`a\ge3`$ and $`t\ge8`$ (use $`3t\ge23+a`$). By (7) and (9) the right side of (10) is at most $`-4b+3+2\lceil b/3\rceil`$, strictly negative for $`b\ge2`$. For $`b=1`$ use $`t=4a\ge12`$ instead, giving at most $`-6+5<0`$.

**Next $`J<0`$.** Otherwise $`x\ge1`$ and $`J_0\ge-2x`$, so (9) gives $`r\le3x-1`$. For $`r\le0`$ the right side of (10) is at most 9. For positive $`r`$ it is at most
```math
2(n-1)(3x-1)/11+9<(n-4)x ,
```
where the strict inequality holds at $`x=1`$ and the left slope is smaller. Both cases contradict (10).

**Then $`x=0`$.** Since $`-2\le J<0`$, (6) gives $`e\le1`$. In (5) use $`E-D-3tw\le2`$ from (8) and the same lower bounds for the coefficients of $`v,z`$. Thus
```math
(n-2)x\le tr/2+3.
```
Also $`J_0\ge-2-2x`$ gives $`r\le3x+2`$. For $`x\ge1`$ and $`r\le4x`$ the right side is at most $`8(n-1)x/11+3<(n-2)x`$, using the bound on $`t`$ only for positive $`r`$. The sole remaining positive-$`x`$ case is $`x=1,r=5`$. Now $`t=(4d-6)/3\le4(n-1)/11-2`$, so $`5t/2+3\le10(n-1)/11-2<n-2`$.

**Final contradiction.** Since $`-2\le J=J_0-2w`$ and $`J_0<0`$, we have $`w=0`$, $`J_0\in\{-2,-1\}`$ and $`r\le2`$. Necessarily $`a\ge2`$. Indeed $`a=0`$ gives $`J_0\le-3`$. For $`a=1`$ we get $`n=3d+5`$ or $`3d+6`$ and $`r=d-4\le2`$, hence $`d\le6`$ and $`n\le24`$. Now (5)–(7) and the loss bound give
```math
(a-1)u\le D\le tr/2+5 .
```
If $`t\le5`$ then $`u=n-1-2t+d\ge14`$ while the upper bound is at most 10. Thus $`t\ge6`$ and $`r\ge-1`$, forcing $`d\ge3a\ge6`$. But $`n\ge3d+2a+3`$ gives $`u\ge2d+2>d+a+5=t+5`$, again impossible. This excludes the whole gap, including $`3n`$. Together with Section 2 it proves the least threshold is **25**.

## 6. Computational checks and scope

**Computed.** Two programs independently obtained the following maximum defects (retained target value minus own value) on all 46 arcs of the example.

| Leaf | Centre observing leaf | Leaf observing centre |
|---|---:|---:|
| $`A`$ | −76 | 0 |
| Each $`S_i`$ | 0 | 0 |
| Each $`T_i`$ | −5 | −1 |

`programs/rankings.py` builds the block word and maximizes separately for all 144 choices of arc and deleted good. It successively fills ranks with the next own good, an unused target good preceding the next own turn, or the earliest unused outside good subject to the same restriction. After the last own good every remaining good is eligible. Outside goods are interchangeable in score contribution and can be sorted by turn since earlier goods become eligible first. The state consists of the own count, target subset and outside count already ranked. Each transition adds the signed score at that rank. The program also compares with direct sincere play over all observer rankings on four short words in both directions.

`programs/positions.py` builds the turn sets from the table and uses the prefix walks of Section 3. Swapping slots 2 and 3, 43 and 62, or 64 and 78 separately must break the proof. Both audits found exactly one failing arc per swap, respectively $`A,T_0,S_{14}`$ observing the centre with defects 1, 18, 14.

For $`25\le n\le54`$ the second program also tested all 328 lengths $`3n\le m<m_n`$ against necessary count conditions. It compares the unexpanded minimum late sum with the expanded difference in (5), then bounds the centre delay, early starts and lost final positions. No tuple survived. As a control the same relaxation admitted the example's counts at $`n=24,d=6`$ and one other count pattern. Surviving a relaxation alone does not certify a word. All checks run with `sh run_checks.sh`.

**Construction checks.** `programs/constructions.py` computes the suffix maxima of Section 3 backwards. At $`n=3,25`$ the centre-first reversal of the entire first $`j`$ agents passed only at $`j=0,n`$. The program checked every directed edge of the constructed words in both intervals of Section 2 for $`3\le n\le55`$, including length zero, for a total of 5,726 words. These finite checks supplement the proof.

**Scope.** The revision used the earlier draft and its review and checked the model, star formula and question against [1] v2. The earlier draft's literature search was not repeated. Unrelated proofs and the companion manuscript were not audited. The second count pattern at order 24 has not been tested here for realizability. The full spectra below 25 and the second question of Problem 6.2 are outside this report.

## Reference

1. M. Anholcer, M. Bartkowiak, B. Bosek and J. Grytczuk, [*First in, last out: fair drafts along a line and in the long run*](https://arxiv.org/pdf/2612.02800v2), version 2, 24 December 2026. See [the star formula](https://arxiv.org/pdf/2612.02800v2#page=12), [Problem 6.2](https://arxiv.org/pdf/2612.02800v2#page=15) and [the star proofs](https://arxiv.org/pdf/2612.02800v2#page=24).

## Changes

Version 1 (2026-12-27). The least threshold is **25**, with the length-78 exception at order 24. For $`m=n+j`$ the earlier draft's proposal to reverse the first $`j`$ agents after a full round failed for $`0<j<n`$ with the centre first. With identical chronological rankings the singleton at turn $`j+1`$ scores $`m-j`$ but sees $`m`$ after deletion of the centre's second good. Section 2 now repeats only leaves in reverse for $`j<n`$ and proves the full reversal separately at $`j=n`$. Section 3 details the ranking argument, Section 5 states the hypothesis $`a\ge2`$ in (7) and uses $`r\le2`$ in the last small case, and Section 6 includes regression checks for the constructions.
