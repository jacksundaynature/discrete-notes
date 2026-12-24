# Maximal packings of the cubic lattice by bars: bounds for the minimum density

2026-12-25 (version 3). Version 2 added a Lean proof of Proposition 6 and, for $`d=3`$, of the statement $`\delta_d(2)=2/3`$ of Section 5 (folder `lean`, see Section 12). Version 3 adds Lean proofs of Proposition 1 for $`d=3`$ and of the bound $`\delta_3(m)\le2m/(m^2+1)`$ of Section 2, both for every $`m\ge2`$. The theorems and their proofs are those of version 1.

> **Status.** AMR-2026-044. Written by an AI system (Anthropic Claude). The proofs were reviewed by a second AI system (OpenAI Codex) in the form of a working note in Japanese. The first review ([ANS-523](../../reviews/ANS-523-codex-q3-bars3d.md)) found three gaps in the proof of Theorem 3, one of them a false statement, and repaired them. The second review ([ANS-540](../../reviews/ANS-540-codex-bars3d-v2.md)) found the repaired proof correct ("proved") and checked the four packings of Section 5 with its own program. This English text was written afterwards. The third review ([ANS-558](../../reviews/ANS-558-codex-044-confirm.md)) found that Section 4 gives the repaired proof correctly, checked the packings of Section 6 with its own program, and found the searches of Sections 7 and 8 correctly described as computation and as heuristic. It did not repeat the integer programs of Section 7. The reviewer could not run `run_checks.sh`, because the output files were read-only for it; Claude ran it. The annealing in Section 7 and the English text of the sections other than 4, 6, 7 and 8 were not reviewed separately. After ANS-558 only statements about the reviews and the checks were changed. Proposition 6, and for $`d=3`$ the statement $`\delta_d(2)=2/3`$ of Section 5, Proposition 1 and the bound $`\delta_3(m)\le2m/(m^2+1)`$ of Section 2, are also proved in Lean 4 (Section 12); the Lean file and the passages on it were not reviewed. Nothing else in this report is formalized. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 11 says what was searched.

## Abstract

Place bars of $`m`$ cells, parallel to the axes, on the cubic lattice $`\mathbb Z^3`$ without overlap, so that no further bar can be added. Let $`\delta_3(m)`$ be the smallest possible proportion of covered cells, and let $`c_3=\liminf_{m\to\infty}m\delta_3(m)`$. A simple count gives $`c_3\ge3/2`$, and lifting the planar packings gives $`c_3\le2`$. We prove that $`3/2`$ is not the truth: $`c_3\ge\frac32+\frac1{1586+\sqrt{2514944}}=1.500315\ldots`$ The value of $`c_3`$ remains open. For $`m=3,4,5,6`$ we give explicit packings of $`\mathbb Z^3`$ with densities $`21/40`$, $`4/9`$, $`25/67`$ and $`10/31`$. Each is below the minimum for the square grid. They show that a third dimension helps for these $`m`$. For $`m=4,5,6`$ they follow a numerical pattern that, where it exists, beats the plane for $`m\le6`$ only. We report computer searches that found nothing below $`21/40`$ for $`m=3`$, and two reasons why simple counting cannot prove $`c_3=2`$.

## 1 The problem and the results

A *bar* is a set of $`m\ge2`$ consecutive cells of $`\mathbb Z^d`$ in one of the $`d`$ axis directions. A *packing* is a set of pairwise disjoint bars. It is *maximal* if no bar can be added, that is, if no $`m`$ consecutive cells in an axis direction are all empty. Let $`\delta_d(m)`$ be the infimum of the lower density of the covered set over all maximal packings, where the lower density is taken along cubes whose side tends to infinity.

For $`d=2`$ the values are known from computer-assisted proofs in earlier reports: $`\delta_2(3)=24/41`$ ([AMR-2026-020](../maximal-bar-packings/paper.md)) and $`\delta_2(m)=2m/(m^2+1)`$ for $`m\ge4`$ ([AMR-2026-037](../goddard-bar-packings/paper.md)). The second formula was conjectured by Goddard [G]. Let

```math
c_3=\liminf_{m\to\infty}m\,\delta_3(m).
```

We do not know whether the limit exists.

| | Statement | Kind |
|---|---|---|
| Proposition 1 | $`\delta_d(m)\ge\dfrac{dm}{dm+(m-1)(1+(d-1)m)}`$; for $`d=3`$ this is $`\dfrac{3m}{2m^2+2m-1}`$ | proof |
| Proposition 2 | $`\delta_{d+1}(m)\le\delta_d(m)`$; hence $`c_3\le2`$ | proof |
| Theorem 3 | $`c_3\ge\dfrac32+\dfrac1{1586+\sqrt{2514944}}>1.5003`$ | proof |
| Proposition 6 | $`\delta_3(3)\le\frac{21}{40}`$, $`\delta_3(4)\le\frac49`$, $`\delta_3(5)\le\frac{25}{67}`$, $`\delta_3(6)\le\frac{10}{31}`$ | explicit packings, checked by computer |
| Section 7 | no maximal packing for $`m=3`$ whose lattice of periods has index at most 51 has density below $`\frac{21}{40}`$ | computation (floating-point integer programming) |
| | $`c_3=2`$ and $`\delta_3(3)=\frac{21}{40}`$ | **open**; we guess that both are true |

## 2 Two simple bounds

**Reduction to periodic packings.** Fix $`m`$ and $`d`$. Restrict a maximal packing to a cube of side $`L`$, keep only the bars that lie inside, identify opposite faces, and add bars until the packing of the torus is maximal. The removed cells are within distance $`m-1`$ of the boundary. A bar that can be added crosses the identified boundary or meets a removed cell, since otherwise it could have been added to the original packing. So all newly covered cells lie in a layer of thickness $`O(m)`$ at the boundary, and the density grows by $`O_d(m/L)`$. Taking cubes along which the lower density is attained, we see that $`\delta_d(m)`$ is the infimum of the densities of *periodic* maximal packings. From now on all packings live on a torus $`(\mathbb Z/L)^d`$, where $`L`$ may be taken as large as we like, because a period can be repeated.

**Proposition 1.** $`\delta_d(m)\ge dm/(dm+(m-1)(1+(d-1)m))`$.

*Proof.* Let $`t_i`$ be the number of bars in direction $`i`$ per cell, and $`t=\sum t_i`$. On a line in direction $`i`$ every run of empty cells has length at most $`m-1`$. The runs are separated by obstacles: a bar in direction $`i`$ is one obstacle, and each cell of another bar is one obstacle. Hence $`1-mt\le(m-1)(t_i+m(t-t_i))`$. Sum over $`i`$ to get $`d(1-mt)\le(m-1)t(1+(d-1)m)`$, and solve for the density $`mt`$. $`\square`$

For $`d=2`$ this is $`2m/(m^2+2m-1)`$. That is weaker than Goddard's bound $`2/(m+1)`$ and than the true value, but $`m`$ times it has the same limit 2. In general $`m`$ times the bound tends to $`d/(d-1)`$, which is $`3/2`$ for $`d=3`$. For $`d=3`$ and every $`m\ge2`$ Proposition 1 is also proved in Lean (Section 12).

**Proposition 2.** $`\delta_{d+1}(m)\le\delta_d(m)`$ for $`d\ge1`$.

*Proof.* Take a periodic maximal packing $`P`$ of $`\mathbb Z^d`$ and the map $`\varphi(x_0,x_1,\dots,x_d)=(x_0+x_1,x_2,\dots,x_d)`$. For each value of $`x_1`$ pull back the bars of $`P`$ in the first direction as bars in direction $`0`$. Pull back all other bars, for each value of $`x_0`$ and $`x_1`$ with the required sum, as bars in their own direction. The new bars are disjoint and cover exactly the preimage of the covered set. Every $`m`$ consecutive cells in an axis direction are mapped to $`m`$ consecutive cells in an axis direction, so they are not all empty. On a torus of side $`L`$ every cell has $`L`$ preimages, so the density is unchanged. $`\square`$

The planar packings of density $`2m/(m^2+1)`$ ([AMR-2026-037](../goddard-bar-packings/paper.md), Section 2, an elementary construction for every $`m\ge2`$) give $`\delta_3(m)\le2m/(m^2+1)`$ and $`c_3\le2`$. This bound is also proved in Lean for every $`m\ge2`$ (Section 12), for these lifted packings; the general Proposition 2 is not.

## 3 The idea of Theorem 3

Suppose that $`m`$ times the density is close to $`3/2`$. Then the count of Proposition 1 is almost tight, and almost every window of $`m`$ consecutive cells in direction $`i`$ meets exactly one bar of another direction. Give the window the direction of this bar as its *label*. We show that the label of the windows in direction 1 is almost constant on squares of $`m\times m`$ parallel windows. Such a square of windows fills a cube of side $`m`$. So the cube contains almost $`m^2`$ cells of bars of one direction $`j\ne1`$. The labels for directions 1, 2 and 3 cannot all be equal, since the label for direction $`i`$ is not $`i`$. So the cube contains almost $`m^2`$ cells of each of two directions, and $`m`$ times the density is almost 2. This contradicts $`3/2`$. The constant comes from keeping track of the errors.

## 4 Proof of Theorem 3

### 4.1 Notation

Take a maximal packing of the torus of side $`L`$, and $`V=L^3`$. Let $`B_j`$ be the number of bars in direction $`j`$ and $`\mu_j=m^2B_j/V`$, which is $`m`$ times the density of the cells of these bars. Let $`\varrho=\mu_1+\mu_2+\mu_3`$, which is $`m`$ times the density. Let $`p`$ be a uniformly random cell; $`\mathbf P`$ and $`\mathbf E`$ refer to it.

- $`W_i(p)=\lbrace p+te_i:0\le t<m\rbrace`$ is the *window* in direction $`i`$ at $`p`$, and $`h_i(p)`$ is the number of its cells that belong to bars of directions **other than** $`i`$ (*hits*). So $`\mathbf Eh_i=\varrho-\mu_i`$ and $`\sum_i\mathbf Eh_i=2\varrho`$.
- $`Z_i=\mathbf P(h_i=0)`$. A window without hits meets a bar in direction $`i`$, by maximality, and each such bar meets at most $`2m-1`$ windows in direction $`i`$. Hence $`Z_i\le(2m-1)B_i/V\le2\mu_i/m`$.
- $`\varepsilon_i=\mathbf E(h_i-1)^+=\mathbf Eh_i-1+Z_i`$ and $`\varepsilon=\varepsilon_1+\varepsilon_2+\varepsilon_3=2\varrho-3+\sum Z_i`$.
- If $`h_i(p)=1`$, the *label* $`c_i(p)`$ is the direction of the bar that contains the hit. So $`c_i(p)\ne i`$. Otherwise the label is undefined; this has probability at most $`Z_i+\varepsilon_i`$.
- $`o(1)`$ is meant for $`m\to\infty`$ with $`\varrho`$ bounded and with the parameters $`\kappa,\tau`$ below **fixed**.

### 4.2 Labels spread in their own direction

**Lemma 4.** Let $`0<\kappa,\tau\le1`$, and let $`s`$ be uniform in $`\lbrace 0,\dots,m-1\rbrace`$, independent of $`p`$. Then

```math
\mathbf P\bigl(c_1(p)=2,\ c_1(p+se_2)=3\bigr)\le T_{12}+o(1),\qquad
T_{12}=\frac{\varepsilon_2}{\kappa}+\frac{\kappa^2\mu_2}2+\varepsilon_1+\mu_1(\tau+\kappa)+\frac{\varepsilon_1}{\tau}.
```

The same holds for $`-s`$ instead of $`s`$, and for any three different directions $`i,j,k`$ instead of $`1,2,3`$: if $`c_i=j`$, the label spreads in direction $`j`$ with the error $`T_{ij}`$, in which the first two terms carry the index $`j`$ and the others the index $`i`$.

*Proof.* Write $`p=(x,y,z)`$ and let $`c_1(p)=2`$. The hit lies in a bar $`b=\lbrace x_0\rbrace\times[a,a+m)\times\lbrace z\rbrace`$ in direction 2 with $`x\le x_0<x+m`$. If $`y+s<a+m`$, then $`b`$ also meets $`W_1(p+se_2)`$, and its label is not 3. So $`y+s\ge a+m`$. Let $`q'=(x',y+s,z)`$ be the hit of $`W_1(p+se_2)`$; it belongs to a bar in direction 3. A *mark* is a cell of a bar in direction 1 or 3. On the line through $`q'`$ in direction 2, let $`q''=(x',y+s-g,z)`$, $`g\ge1`$, be the last mark before $`q'`$.

For fixed $`s`$ at most $`m`$ cells $`p`$ lead to the same $`q'`$, because $`y`$ and $`z`$ are determined and only $`x`$ is free.

*Case 0: there is no mark with $`1\le g\le m`$.* The $`m`$ cells before $`q'`$ are not marks. By maximality a bar in direction 2 meets them. It cannot contain a mark, so it lies completely in the run of unmarked cells that ends at $`q'`$. Different $`q'`$ have disjoint runs. So there are at most $`B_2`$ such $`q'`$, and the probability is at most $`mB_2/V=\mu_2/m=o(1)`$.

*Case 1: $`g<(1-\kappa)m`$.* Two consecutive marks at distance $`g`$ lie together in $`(m-g)^+`$ windows of direction 2, and the sum of these numbers over all consecutive pairs is $`\sum(h_2-1)^+=V\varepsilon_2`$. So at most $`V\varepsilon_2/(\kappa m)`$ cells $`q'`$ have such a gap before them. The probability is at most $`\varepsilon_2/\kappa`$.

*Case 2: $`g\ge(1-\kappa)m`$ and $`y+s-g\ge a+m`$.* Put $`u=y-a`$. Then $`0\le u,s<m`$ and $`u+s\ge(2-\kappa)m`$. There are $`\kappa^2m^2/2+O(m)`$ such pairs $`(u,s)`$. For each bar $`b`$ and each pair there are at most $`m`$ choices of $`x`$. Dividing by the $`Vm`$ choices of $`(p,s)`$ and using $`B_2/V=\mu_2/m^2`$ gives at most $`\kappa^2\mu_2/2+o(1)`$.

*Case 3: $`y''=y+s-g<a+m`$ and $`q''`$ is in a bar of direction 3.* Since $`g\le m`$, we have $`y''\ge a`$, so the bar $`b`$ passes through the row $`y''`$. Fix $`s`$ and assign to $`p`$ the pair $`(r,q'')`$ with $`r=(x,y'',z)`$. This is injective: $`q''`$ determines $`q'`$ as the next mark, $`q'`$ and $`s`$ determine $`y`$, and $`r`$ determines $`x`$. (The cell $`q''`$ alone does not determine $`p`$.) For a given $`r`$ the window $`W_1(r)`$ contains the cell $`(x_0,y'',z)`$ of $`b`$ and all cells $`q''`$ of direction 3 that are paired with $`r`$. So there are at most $`(h_1(r)-1)^+`$ of them. Summing over $`r`$, the probability is at most $`\varepsilon_1`$.

*Case 4: $`g\ge(1-\kappa)m`$ and $`q''`$ is in a bar of direction 1.* Assign $`q'`$ to the bar $`I`$ of direction 1 that contains $`q''`$. Let $`n_I`$ be the number of **different cells** $`q'`$ assigned to $`I`$; we do not count them again for different $`p`$ or $`s`$.

- Each cell of $`I`$ has only one next mark, so the cells $`q'`$ assigned to $`I`$ have different coordinates $`x'`$. They lie in at most $`H=\kappa m+O(1)`$ rows, one for each value of $`g`$.
- Let $`x_I`$ be the first coordinate of the first cell of $`I`$, and $`R=\lceil\tau m\rceil`$. For $`0\le t<R`$ look at the windows of direction 1 in these rows that start at the coordinate $`x_I+t`$. They contain all assigned cells with $`x'\ge x_I+t`$, that is, all but at most $`t`$. So the sum over the rows of (number of cells assigned to $`I`$ in the window, minus 1)$`^+`$ is at least $`n_I-t-H\ge n_I-(R-1)-H`$.
- In a single window $`W`$ the assigned cells fall into disjoint groups, one for each bar $`I`$. If the groups have sizes $`r_I`$, then $`\sum_I(r_I-1)^+\le(\sum_Ir_I-1)^+\le(h_1(W)-1)^+`$. So we may sum over all $`I`$ without counting an excess twice.

This gives $`R\sum_I(n_I-(R-1)-H)^+\le V\varepsilon_1`$, and therefore $`\sum_In_I\le B_1(R-1+H)+V\varepsilon_1/R`$. Multiply by $`m/V`$. The probability is at most $`\mu_1(\tau+\kappa)+\varepsilon_1/\tau+o(1)`$.

The sum of the five cases is $`T_{12}+o(1)`$. Reflection $`y\mapsto-y`$ gives the statement for $`-s`$, and permuting the axes gives the rest. $`\square`$

### 4.3 Labels are almost constant on squares

**Lemma 5.** Let $`s,t`$ be uniform in $`\lbrace 0,\dots,m-1\rbrace`$ and independent. Then

```math
\mathbf P\bigl(c_1(p)=2,\ c_1(p+se_2+te_3)=3\bigr)\le T_{12}+T_{13}+\varepsilon_1+o(1),
```

and the same holds with 2 and 3 exchanged.

*Proof.* Let $`r=p+se_2`$. If $`c_1(r)=3`$, we have the event of Lemma 4 for $`p`$ and $`r`$. If $`c_1(r)`$ is undefined, the probability is at most $`\varepsilon_1+o(1)`$, since $`r`$ is uniform. If $`c_1(r)=2`$, then the label changes from 3 to 2 on the way from $`r+te_3`$ back to $`r`$ in direction 3, which is the event of Lemma 4 for $`T_{13}`$ with $`-t`$. The other case is symmetric. $`\square`$

### 4.4 Counting in cubes

Let $`N_j(p)`$ be $`1/m^2`$ times the number of cells of bars of direction $`j`$ in the cube $`p+[0,m)^3`$. Then $`\mathbf EN_j=\mu_j`$. If $`c_1(p)=2`$, the cube is divided into the $`m^2`$ windows $`W_1(p+se_2+te_3)`$. A window that contains no cell of a bar of direction 2 has label 3 or no label. So $`1-N_2(p)`$ is at most the proportion of these windows, and Lemma 5 gives

```math
\mathbf E\bigl[(1-N_{c_1(p)}(p))^+;\ c_1(p)\text{ defined}\bigr]\le2(T_{12}+T_{13})+4\varepsilon_1+o(1),
```

and similarly for $`c_2`$ and $`c_3`$. If all three labels are defined, they take at least two different values, because $`c_i\ne i`$. The labels are not all defined with probability at most $`\varepsilon+o(1)`$. Hence

```math
\varrho=\mathbf E\sum_jN_j\ \ge\ 2-2\sum_{i\ne j}T_{ij}-6\varepsilon-o(1),
\qquad
\sum_{i\ne j}T_{ij}=\frac{2\varepsilon}\kappa+\kappa^2\varrho+2\varepsilon+2\varrho(\tau+\kappa)+\frac{2\varepsilon}\tau .
```

### 4.5 The limit

The parameters must stay fixed while $`m\to\infty`$. So we first take the limit and then choose them. Choose a sequence of $`m`$ with $`m\delta_3(m)\to c=c_3`$, and for each of these $`m`$ a periodic maximal packing such that $`\varrho\to c`$. Then $`\varepsilon\to e=2c-3`$, and $`3/2\le c\le2`$. For all fixed $`\kappa,\tau\in(0,1]`$ we get

```math
c\ \ge\ 2-2\Bigl(\frac{2e}\kappa+\kappa^2c+2e+2c(\tau+\kappa)+\frac{2e}\tau\Bigr)-6e .
```

*If $`e=0`$&#8203;*, this reads $`c\ge2-2\kappa^2c-4c(\tau+\kappa)`$. Let $`\kappa,\tau\to0`$. Then $`c\ge2`$, but $`e=0`$ means $`c=3/2`$, a contradiction.

*So $`e>0`$.* Take $`\kappa=\tau=\sqrt{e/c}`$, which is in $`(0,1]`$ because $`e\le1<c`$. Then $`c\ge2-16\sqrt{ec}-12e`$. With $`c=(3+e)/2`$ this is

```math
16\sqrt{\frac{e(3+e)}2}+\frac{25}2e\ \ge\ \frac12 .
```

The left side increases with $`e`$. Equality holds at the smaller root $`e_0=2/(1586+\sqrt{2514944})`$ of $`113e^2-1586e+1=0`$. Hence $`e\ge e_0`$ and

```math
c_3=\frac{3+e}2\ \ge\ \frac32+\frac1{1586+\sqrt{2514944}}=1.500315\ldots
```

This proves Theorem 3. $`\square`$

We did not try to optimize the constant. The method cannot give 2: it only uses that the errors are small when $`\varepsilon`$ is small.

## 5 Packings of Z³ that are sparser than the planar ones

**Proposition 6 (computation).** For $`m=3,4,5,6`$ there are periodic maximal packings of $`\mathbb Z^3`$ with the densities in the table.

A packing in the table is given by an integer $`n`$, a vector $`a`$, and residues for each direction. For a residue $`s`$ listed under direction $`i`$, a bar in direction $`i`$ starts at every cell $`x`$ with $`a\cdot x\equiv s\pmod n`$.

| $`m`$ | $`n`$ | $`a`$ | direction 1 | direction 2 | direction 3 | density | minimum for the plane |
|---|---|---|---|---|---|---|---|
| 3 | 40 | (4, 5, 15) | 25, 27 | 2, 5, 8 | 34, 36 | 21/40 = 0.5250 | 24/41 = 0.5854 |
| 4 | 45 | (24, 23, 2) | 6, 35 | 22 | 25, 37 | 4/9 = 0.4444 | 8/17 = 0.4706 |
| 5 | 67 | (64, 15, 12) | 46 | 29, 58 | 14, 18 | 25/67 = 0.3731 | 5/13 = 0.3846 |
| 6 | 93 | (1, 5, 6) | 77 | 5, 36 | 42, 87 | 10/31 = 0.3226 | 12/37 = 0.3243 |

The condition is finite. The covered residues must be different, and for every residue $`x`$ and every $`i`$ one of $`x,x+a_i,\dots,x+(m-1)a_i`$ must be covered. This can be checked by hand for $`m=3`$. The files `data/bars3d_m3.txt` to `data/bars3d_m6.txt` list the bars on a torus one by one. `check_packings.py` reads only these lists and checks from the definition that the bars are disjoint and that no $`m`$ consecutive cells are empty. Proposition 6 is also proved in Lean (Section 12). There the density is derived from the finite condition, which the text above takes for granted.

For $`m=3`$ the layer $`x_3=0`$ looks as follows. The coordinate $`x_1`$ goes to the right with period 10, and $`x_2`$ goes down with period 8. A digit is the direction of the bar that covers the cell, and a dot is an empty cell. Since $`15=3\cdot5`$, each next layer is the previous one moved up by three rows.

```
. . 2 2 . . 3 . . 3
2 3 2 . . 1 1 1 . .
2 . 2 . 3 . 3 . 2 .
2 . . 1 1 1 . . 2 3
. 3 . . 3 . . 2 2 .
1 1 1 . . 2 3 2 . .
. 3 . 2 . 2 . 2 . 3
1 . . 2 3 2 . . 1 1
```

For $`m=2`$ nothing is gained: $`\delta_d(2)=2/3`$ for all $`d\ge2`$. *Proof.* Every empty cell has $`2d`$ covered neighbours. A domino has at most $`2d`$ empty neighbours: its two ends give at most one each, and each of the $`2(d-1)`$ dominoes beside it has at most one empty cell. So there are at most as many empty cells as dominoes. Equality holds if the cells with $`\sum x_i\equiv0\pmod3`$ are empty and dominoes in direction 1 start at the cells with $`\sum x_i\equiv1`$. $`\square`$ For $`d=2`$ this is due to Gyárfás, Lehel and Tuza [GLT], and the argument is of the same kind as theirs. For $`d=3`$ the statement is also proved in Lean (Section 12).

## 6 A pattern, and why it stops

The packings for $`m=4,5,6`$ have, up to symmetry or in another version, a common form. It has $`2r+1`$ classes of bars and

```math
n=rm^2+4m+r-5,\qquad a=(1,m-1,m).
```

**Computation.** Maximal packings of this form exist for $`r=2`$, $`4\le m\le10`$ and for $`r=3`$, $`4\le m\le7`$. They are in `data/family.json`, and `check_family.py` checks them. We found them with integer programming. We have **no** general rule and no proof for other $`m`$ or $`r`$.

**What the pattern could give (proof).** Wherever such a packing exists,

```math
\frac{(2r+1)m}n-\frac{2m}{m^2+1}=\frac{m(m^2-8m+11)}{n(m^2+1)} .
```

For positive $`n`$ this is negative exactly for $`2\le m\le6`$, whatever $`r`$ is. So the pattern beats the plane for $`m\le6`$ only. For fixed $`r`$, $`m`$ times the density tends to $`2+1/r`$. So the pattern would not disprove $`c_3=2`$. The gain for small $`m`$ comes from a term of lower order in $`m`$ and says nothing about the limit.

## 7 The case m = 3: searches

**Computation.** Let $`\Lambda\subset\mathbb Z^3`$ be a lattice of index at most 51. Every maximal packing by bars of three cells that is invariant under $`\Lambda`$ has density at least $`21/40`$. For index 40 there is equality.

This rests on integer programs, one for each lattice up to permutations and reflections of the axes. For $`n\le40`$ and cyclic $`\mathbb Z^3/\Lambda`$ the minimum was computed. For cyclic quotients with $`41\le n\le51`$ and for non-cyclic quotients with $`n\le50`$ the question was whether a density below $`21/40`$ is possible, and the answer was always no. (The number 51 has no square factor, so all quotients of that order are cyclic.) There were no time-outs. For $`n<6`$ a single class of bars already has density at least $`3/5`$.

Lattices with a period of 1 or 2 along an axis were left out of the programs. This is justified: a bar in that direction would overlap its own translate, so there are no bars in that direction, each layer perpendicular to it is a maximal packing of the plane, and the density is at least $`\delta_2(3)=24/41>21/40`$.

The solver works with floating-point numbers and gives no certificate for the answer "no". So we call this a computation and not a proof. As a control, the program for general lattices was run on all lattices of index 14 to 22, and it gave the same minima as the program for cyclic quotients.

For larger index we ran simulated annealing over random lattices with 8 to 13, 15 to 18 and 20 classes of bars, 100 seconds for each number. It aimed at densities below $`21/40`$ and found none. The range was from the smallest possible index to about 1.08 times that index. This is weak evidence.

What is proved for $`m=3`$ is only $`9/23\le\delta_3(3)\le21/40`$.

## 8 Two obstacles to a proof of c₃ = 2

Many of the packings we found are invariant under the translation $`(1,1,-1)`$. Such a packing is the preimage of a pattern in the plane under $`x\mapsto(x_1+x_3,x_2+x_3)`$, with bars in the three directions $`e_1`$, $`e_2`$ and $`e_1+e_2`$. If we scale by $`1/m`$ and forget the thickness of the bars, we get the following problem.

**The segment problem.** Place unit segments with directions $`e_1,e_2,e_1+e_2`$ periodically in the plane, so that every open segment in one of these directions that crosses none of them has length at most 1. (A segment does not block a line parallel to it.) Here lengths are measured in units of the direction vector and areas in units of the parallelogram of $`e_1,e_2`$. Let $`\varrho`$ be the number of segments per unit of area. How small can $`\varrho`$ be?

The unit square grid with one segment of direction $`e_1`$ and one of direction $`e_2`$ per period gives $`\varrho=2`$. A smaller value would suggest $`c_3<2`$, but we have not proved a connection in either direction. The following two remarks concern dissections in which every end of a segment lies in the interior of another segment, segments do not cross, no two ends coincide, and all cells are discs.

**Comparing cell by cell fails (proof).** In such a dissection $`\varrho`$ is the sum of the half-perimeters of the cells divided by the sum of their areas. Consider a hexagon with sides $`1-c,\,1-c,\,c`$ in the three directions and opposite sides equal, $`0<c\le1/2`$. Its longest chords in the three directions have length 1. Its half-perimeter is $`2-c`$ and its area is $`1-c^2`$. For $`c=2-\sqrt3`$ the quotient is $`1+\frac{\sqrt3}2=1.866\ldots<2`$. So there is no inequality "half-perimeter $`\ge2\,\cdot`$ area" for single cells.

**Averages alone fail (proof).** With $`N`$ segments per period there are $`2N`$ vertices and $`3N`$ edges, so there are $`N`$ cells. Hence the mean half-perimeter is 1 and the mean area is $`1/\varrho`$. Each vertex contributes one angle of 60° and one of 120° (in the drawing where the three directions make angles of 60°), so the mean number of 60° angles of a cell is 2. These conditions do not imply $`\varrho\ge2`$. Take the hexagon with $`c=1/4`$, the triangle with side $`1/100`$ and the unit parallelogram in the proportions $`50:100:61`$. The mean half-perimeter is 1 and the mean number of 60° angles is 2, but the mean area is $`2697/5275>1/2`$. (This exact mixture is from ANS-540.) We do not claim that these cells fit together to a dissection.

**Numerical search (heuristic).** We looked for good segment sets with $`N`$ segments per period, allowing crossings. Simulated annealing gave rough solutions, and sequential linear programming moved each one to a nearby local optimum.

| $`N`$ | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| starting points | 184 | 115 | 718 | 91 | 287 | 195 | 174 | 137 | 384 | 324 | 275 | 245 |
| smallest $`\varrho`$ found | 2 | 2.4 | 2 | 2.4038 | 2 | 2.314 | 2 | 2.25 | 2 | 2.2 | 2 | 2.1667 |

For even $`N`$ the best value was always 2, to six decimals. For $`N=2r+1=9,11,13`$ it was $`2+1/r`$, the limit value of the pattern in Section 6; for $`N=3,5,7`$ it was smaller than $`2+1/r`$.

No value below 2 appeared. The best sets were checked by a separate program that measures the free chords through 40,000 random points. An earlier version of our search reported values such as 1.90. They were wrong: the program had missed the chords through crossings of two segments. The separate check revealed this, and we discarded those results. A search of this kind does not prove a lower bound.

## 9 Checks

| Claim | Program | Range | Second program |
|---|---|---|---|
| Proposition 6 | `check_packings.py` | all bars and all windows on the four tori | the reviewer's own programs (ANS-540, ANS-558) |
| Section 6, packings | `check_family.py` | the 11 packings in `data/family.json` | the reviewer's own program (ANS-558) |
| Section 6, comparison | `check_family.py` | $`r\le200`$, $`m\le200`$ | proof in the text; ANS-540 |
| Section 4, the counts behind Lemma 4 | `check_inequalities.py`, `check_inequalities_random.py` | examples only | the reviewer's own program on other examples (ANS-523) |
| Section 7 | `search/cyc.py`, `better.py`, `sublat.py`, `gen.cpp` | see Section 7 | none for the integer programs and the annealing; the reviewer counted the lattices again with its own program (ANS-558) |
| Section 8, search | `search/segd.cpp`, `slp.py` | see Section 8 | for the best sets only: `search/segcheck.py`, and the reviewer's own program (ANS-558), both at random points |
| Proposition 6, $`\delta_3(2)=2/3`$, Proposition 1 for $`d=3`$, and $`\delta_3(m)\le2m/(m^2+1)`$ | `lean/CubicLatticeBarPackings.lean` (Lean 4, Section 12) | the five packings given by residues; the lifted packings for every $`m\ge2`$; every maximal packing of $`\mathbb Z^3`$ by dominoes, and by bars of any $`m\ge2`$ cells | compiled again by a second Claude agent; not reviewed |

The proof of Theorem 3 does not depend on any program. `check_inequalities.py` tests the counts of the five cases of Lemma 4, with all rounding terms, on 111 cyclic maximal packings with $`3\le m\le12`$ and $`m`$ times the density between 1.575 and 2.427. All of them hold.

*Controls.* Deleting one bar from each of the four tori creates empty windows. Deleting any class of bars from any packing of `data/family.json` destroys maximality. If one class of bars is deleted from the 111 packings, the bound of Case 0, which uses maximality, fails in 79 cases. In the random tests 30 of the runs with deliberately damaged packings violate an inequality.

## 10 What is not proved

- *The value of $`c_3`$.* We only know $`1.5003<c_3\le2`$. For every $`m\ge2`$ the bounds $`3m/(2m^2+2m-1)\le\delta_3(m)\le2m/(m^2+1)`$ behind $`3/2\le c_3\le2`$ are checked in Lean (Section 12); Theorem 3 is not. We guess $`c_3=2`$, but Section 8 shows that a proof needs more than local counting. We also do not know whether $`m\delta_3(m)`$ converges.
- *The minimum for any $`m\ge3`$.* The packings of Section 5 are upper bounds. For $`m=4,5,6`$ we did not search systematically up to the index of the packing in the table.
- *The segment problem.* We have no proof of $`\varrho\ge2`$. In the limited time we spent on it we found only the remarks and the search of Section 8, and we did not enumerate the combinatorial types of dissections.
- *The pattern of Section 6* for general $`m`$ and $`r`$.
- *Dimension $`d\ge4`$.* We have only Propositions 1 and 2.
- *A formal proof.* Proposition 6, $`\delta_3(2)=2/3`$, Proposition 1 for $`d=3`$ and the bound $`\delta_3(m)\le2m/(m^2+1)`$ have been checked in Lean (Section 12). Proposition 1 for $`d\ne3`$, the general Proposition 2, Theorem 3, the statement $`\delta_d(2)=2/3`$ for $`d=2`$ and $`d\ge4`$, and Sections 6 to 8 have not been checked in a proof assistant.

## 11 Earlier work and searches

Maximal packings of small density are also called *clumsy packings*. Gyárfás, Lehel and Tuza [GLT] treated dominoes in the plane; we read the abstract, the introduction and Proposition 2.1. Goddard [G] studied bars in the plane and conjectured $`2m/(m^2+1)`$. Walzer, Axenovich and Ueckerdt [WAU] study packings by sets of polyominoes, and Miller, O'Connor and Shank [MOS] study finite boards. All of this is about the plane. In physics, jammed configurations of rods on the cubic lattice have been studied for random deposition, for example in arXiv:1501.06174. We saw this work only in search results. As far as we could see there, it asks for the typical density and not for the smallest one.

On 2026-12-24 we made about eight web searches with combinations of "clumsy packing", "bars", "k-mers", "rods", "cubic lattice", "three dimensions", "minimum density", "maximal matching" and "edge domination", and eight queries to the index DataCite. None of them found a bound for the minimum density in dimension three or higher. The searches were not exhaustive, and we could not obtain S. Walzer's bachelor's thesis *Clumsy packings in the grid* (Karlsruhe, 2012). We therefore do not claim that the results are new. The value for $`m=2`$ is easy and probably known.

## 12 A formal proof in Lean

The folder `lean` contains a Lean 4 proof of Proposition 6, of the statement $`\delta_3(2)=2/3`$ of Section 5, of Proposition 1 for $`d=3`$ and of the bound $`\delta_3(m)\le2m/(m^2+1)`$ of Section 2, in the file `CubicLatticeBarPackings.lean`, with a README and checksums. The file uses no `sorry` and no `native_decide`, and its theorems depend only on the standard axioms `propext`, `Classical.choice` and `Quot.sound`. The definitions of bars, packings, maximality, periodicity and density follow the Lean files of AMR-2026-037, with squares replaced by cubes and two directions by three. `lean/README.md` compares them with the definitions of Section 1.

- `prop6_three`, `prop6_four`, `prop6_five` and `prop6_six` state that for $`m=3,4,5,6`$ there are periodic maximal packings of $`\mathbb Z^3`$ by bars of $`m`$ cells with the densities $`21/40`$, $`4/9`$, $`25/67`$ and $`10/31`$. The packings are those of the table in Section 5.
- `domino_upper` states that the packing of Section 5 for $`m=2`$ is periodic and maximal and has density $`2/3`$. In this packing the cells with $`\sum x_i\equiv0\pmod3`$ are empty, and dominoes in direction 1 start at the cells with $`\sum x_i\equiv1`$.
- `domino_lower` states that in every maximal packing of $`\mathbb Z^3`$ by dominoes every cube of $`N\times N\times N`$ cells contains at least $`(2N^3-8N^2)/3`$ covered cells. From this `lowerDensity_ge` concludes that the lower density is at least $`2/3`$, as the lower limit of the proportion in the cubes with any fixed corner. The packing need not be periodic. `delta3_two` combines the two statements: $`\delta_3(2)=2/3`$.
- `prop1_count` states that for every $`m\ge2`$, in every maximal packing of $`\mathbb Z^3`$ by bars of $`m`$ cells, every cube of $`N\times N\times N`$ cells contains at least $`(3mN^3-18m^3N^2)/(2m^2+2m-1)`$ covered cells. From this `prop1` concludes that the lower density along the cubes with any fixed corner is at least $`3m/(2m^2+2m-1)`$. This is Proposition 1 for $`d=3`$. The packing need not be periodic.
- `lift_upper` states that for every $`m\ge2`$ there is a periodic maximal packing of $`\mathbb Z^3`$ by bars of $`m`$ cells with density $`2m/(m^2+1)`$. `bounds_m` combines it with `prop1`. Multiplied by $`m`$, the two bounds tend to $`3/2`$ and $`2`$.

The Lean proofs differ from the text in four points.

- *The density in Proposition 6.* Section 5 states the finite condition and takes for granted that the density is the proportion of covered residues. The file proves this for any packing given by residues that satisfies the condition. `cube_mean` compares the number of covered cells in a cube of side $`N`$ with the number in a period box. `box_sum` shows that every residue occurs equally often in the period box. For $`m=3`$ no coordinate of $`a=(4,5,15)`$ is prime to $`n=40`$, so the residues along one axis do not run through all residues. `box_sum` therefore uses a vector $`u`$ with $`a\cdot u\equiv1\pmod n`$ and averages over the translations by multiples of $`u`$. The finite conditions for the five packings are checked by the Lean kernel.
- *The lower bound for dominoes.* Section 5 counts the pairs of an empty cell and a covered neighbour on a torus (Section 2). It uses two facts: every empty cell has $`2d`$ covered neighbours, and every domino has at most $`2d`$ empty neighbours. The file uses the same two facts for $`d=3`$, but in a finite cube and without the reduction to periodic packings. It does this by moving charges. A covered cell gets the charge 3 and an empty cell the charge $`-6`$. Every covered cell gives 1 to each empty neighbour, and then the first cell of each domino passes what it has left to the second cell. Afterwards no cell has a negative charge. At most 4 is moved across any face of a cell, so summing over a cube leaves only a boundary term of at most $`24N^2`$. This gives the error term $`8N^2`$ in `domino_lower`; this constant is not in the text.
- *Proposition 1.* Section 2 counts on a torus, with the runs of empty cells on each line and the obstacles that separate them. The file proves an inequality at every cell instead. If $`p`$ is empty, the first covered cell among $`p+e_i,\dots,p+(m-1)e_i`$ exists by maximality. By minimality it is the first cell of a bar in direction $`i`$ or a cell of a bar in another direction. Summing these inequalities over a cube and shifting by at most $`m-1`$ cells gives the inequality of Section 2 with an explicit boundary term. The error term $`18m^3N^2`$ in `prop1_count` is not in the text. Only $`d=3`$ is formalized, and the reduction to periodic packings of Section 2 is not used.
- *The bound $`2m/(m^2+1)`$.* The text applies Proposition 2 to the planar packings of AMR-2026-037. The file proves only this case, not Proposition 2 in general. Lifted along $`(x_1,x_2,x_3)\mapsto(x_1+x_2,x_3)`$, the planar packing becomes a packing given by residues modulo $`n=m^2+1`$ with $`a=(m,m,1)`$. Bars in direction 1 start at the cells with $`a\cdot x\equiv m`$, bars in direction 3 at the cells with $`a\cdot x\equiv0`$, and there are none in direction 2. The finite conditions are proved by hand for every $`m\ge2`$, and the density $`2m/(m^2+1)`$ then follows as for Proposition 6.

Not formalized are Proposition 1 for $`d\ne3`$, the general Proposition 2, Theorem 3, the statement $`\delta_d(2)=2/3`$ for $`d=2`$ and $`d\ge4`$, and Sections 6 to 8. So the Lean file shows the upper bounds of Proposition 6, the value $`\delta_3(2)=2/3`$, and for every $`m\ge2`$ the bounds $`3m^2/(2m^2+2m-1)\le m\,\delta_3(m)\le2m^2/(m^2+1)`$. The left side tends to $`3/2`$ and the right side to $`2`$. The file does not define $`\delta_3(m)`$ or $`c_3`$, and it does not show Theorem 3 ($`c_3>1.5003`$). On an Apple M4 Max, checking the file took about 9 seconds and 4.0 GB of memory.

## 13 Provenance

- The question, the packings, the searches, the programs, and the proof of Theorem 3 in its first form: Claude.
- Review of the first form, the repairs in Case 0, Case 3 and Section 4.5, the explicit form of the counts in Case 4, the periodic reduction in the form of Section 2, the closed form of the constant, and separate packings with the same densities for $`m=3,4,5`$: Codex (ANS-523).
- Confirmation of the repaired proof, its own check of the four packings, and the exact mixture in Section 8: Codex (ANS-540).
- Comparison of Section 4 with the repaired proof, and the checks of Sections 6, 7 and 8 named in the status note: Codex (ANS-558).
- This text: Claude.
- The Lean file of Section 12: Claude (a separate agent); compiled again by a second Claude agent. Not reviewed.

## References

- [G] W. Goddard, Mistilings with dominoes, *Discrete Mathematics* 137 (1995), 361–365. Author's manuscript: <https://people.computing.clemson.edu/~goddard/papers/dominoMistiling.pdf>.
- [GLT] A. Gyárfás, J. Lehel, Zs. Tuza, Clumsy packing of dominoes, *Discrete Mathematics* 71 (1988), 33–46.
- [MOS] E. Miller, M. O'Connor, N. Shank, Clumsy packing of polyominoes in finite space, 2024. <https://journals.calstate.edu/pump/article/download/3638/3429/>.
- [WAU] S. Walzer, M. Axenovich, T. Ueckerdt, Packing polyominoes clumsily, *Computational Geometry* 47 (2014), 52–60. <https://doi.org/10.1016/j.comgeo.2013.08.011>.

## Changes

- 2026-12-25 (version 3): Lean proofs of Proposition 1 for $`d=3`$ and of $`\delta_3(m)\le2m/(m^2+1)`$, both for every $`m\ge2`$, added to `lean/CubicLatticeBarPackings.lean` and described in Section 12; notes on them in the status, in Section 2, in the table of Section 9 and in Section 10. The theorems and their proofs are unchanged.
- 2026-12-25 (version 2): a Lean proof of Proposition 6 and, for $`d=3`$, of $`\delta_d(2)=2/3`$ (folder `lean`, new Section 12); notes on it in the status, in Section 5 and in the table of Section 9; the item on a formal proof in Section 10 updated accordingly; Section 12 renumbered as 13. The theorems and their proofs are unchanged.
- 2026-12-24 (version 1): first version.
