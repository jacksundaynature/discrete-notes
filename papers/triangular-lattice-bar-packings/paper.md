# Sparse maximal packings of bars on the triangular lattice

2026-12-25 (version 3). Version 3 improves the constant in Theorem 1(b) and Corollary 7 from $`28/17=1.647\ldots`$ to $`1.738912`$, with two larger certificates. Version 2 added Section 8 and Theorem 1(d): the growth of the numbers $`d_k`$ of Section 3, their values for $`k\le60`$, and better lower bounds for $`t(k)`$ for most $`k`$ between 10 and 59.

> **Status.** AMR-2026-070. Written by an AI system (Anthropic Claude). Theorem 1(b), (c), (d), Corollary 7 and Theorem 10(c) depend on exact finite computations. A second AI system (OpenAI Codex) reviewed working notes with the same results in five rounds, and parts of version 2 of this report in one more. The first review ([ANS-649](../../reviews/ANS-649-codex-tri1.md)) found Theorem 6 and the bounds of Theorem 1(a) proved, recomputed the certificate for 28/17 and the bound for $`k=3`$ with its own programs, and found a gap in the proof of Corollary 7: a formula for lattice points had been used for real points. It supplied a repair. The second review ([ANS-656](../../reviews/ANS-656-codex-tri-confirm.md)) found the repaired proof and the then new Proposition 3 correct, and recomputed the numbers $`d_k`$ for $`k\le9`$ with its own program. The third review ([ANS-660](../../reviews/ANS-660-codex-tri-dk.md)) is about the results of Section 8. It found one gap, in the proof of Lemma 14: the maxima of two functions had been checked only in a finite range. It supplied a repair, which is used here, and found the rest proved. It recomputed $`d_k`$ for $`k\le20`$ with its own program. This English report is a rearranged version of those notes. The fourth review ([ANS-666](../../reviews/ANS-666-codex-tri-v2-confirm.md)) is about a draft of version 2 of this text: Section 8, Theorem 1(d), and the descriptions of the reviews and changes. It found the theorems, proofs and numbers adequate and asked for one change of wording before the table in Section 8, which was made. The fifth review ([ANS-668](../../reviews/ANS-668-codex-tri-m4.md)) is about a working note with the certificate for $`m=4`$ and 111 windows in Section 4. It found the claims proved and recomputed the least weight with its own program, which it wrote before it opened ours. It also found that one of our two programs accepted invalid pruning numbers; this did not affect the result, and the program was corrected. The sixth review ([ANS-681](../../reviews/ANS-681-codex-tri-141.md)) is about the certificate with 141 windows and the program `windows_blocks.cpp`. It found the claims proved, again with its own program written first, and found that `windows_blocks.cpp` did not reject weights that are too large for its integers. This did not affect the result, and the program was corrected. The rest of the English text, including the changes of version 3, was not reviewed separately. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed.

## Abstract

Place bars of k consecutive cells, in the three directions of the triangular lattice, without overlap and so that no further bar can be added. Let t(k) be the infimum of the proportion of covered cells over periodic packings of this kind. We show 3k/(2k² + 1) ≤ t(k) ≤ 2k/(k² + 1) for every k ≥ 2, and liminf k·t(k) ≥ 1.738912. The second bound rests on a finite certificate that is checked by computer with integers. The value is determined only for k = 2, where t(2) = 2/3. For 3 ≤ k ≤ 9 we give a table of bounds; for example 0.53307 ≤ t(3) ≤ 5/9. For 10 ≤ k ≤ 60 there is a lower bound in terms of Fibonacci numbers, which comes from the exact solution of a problem about one side of a bar. The certificate for 1.738912 also gives a lower bound for a problem about unit segments in the plane from an earlier report.

## 1 Definitions and results

The cells are the points of $`\mathbb Z^2`$, and the three directions are

$$v_1=(1,0),\qquad v_2=(0,1),\qquad v_3=(1,1).$$

This is the triangular lattice up to a linear map. The 12 linear maps that permute $`\pm v_1,\pm v_2,\pm v_3`$ are its symmetries that fix the origin. Let $`k\ge2`$. A *window* is a set of $`k`$ consecutive cells in one of the three directions. A *packing* is a set of disjoint windows, which we then call *bars*. It is *maximal* if every window meets a bar. Let $`t(k)`$ be the infimum of the density of covered cells over all periodic maximal packings.

**Theorem 1** (computer-assisted, except (a)).

(a) For every $`k\ge2`$

$$\frac{3k}{2k^2+1}\le t(k)\le\frac{2k}{k^2+1},$$

and $`t(2)=2/3`$.

(b) $`\liminf_{k\to\infty}k\cdot t(k)\ge\frac{54341}{31250}=1.738912`$. For every $`k`$ divisible by 4

$$t(k)\ge\frac{106975k}{62500k^2+300222k-150111},$$

which is larger than the bound in (a) exactly for $`k\ge36`$. For every even $`k`$

$$t(k)\ge\frac{420k}{255k^2+748k-374},$$

which is larger than the bound in (a) exactly for even $`k\ge30`$.

(c) For $`3\le k\le9`$ the following bounds hold.

| $`k`$ | lower bound | from | upper bound | from |
|---|---|---|---|---|
| 3 | 0.53307 | Section 6 | 5/9 = 0.5556 | Section 7 |
| 4 | 0.40736 | Section 6 | 4/9 = 0.4444 | Section 7 |
| 5 | 0.3220 | Section 6 | 25/67 = 0.3731 | Section 7 |
| 6 | 18/67 = 0.2687 | Section 3 | 10/31 = 0.3226 | Section 7 |
| 7 | 3/13 = 0.2308 | Section 3 | 7/25 = 0.2800 | (a) |
| 8 | 12/59 = 0.2034 | Section 3 | 16/65 = 0.2462 | (a) |
| 9 | 27/149 = 0.1812 | Section 3 | 9/41 = 0.2195 | (a) |

(d) For $`2\le k\le60`$

$$t(k)\ge\frac{3k}{2k^2+2k-1-D_k},\qquad D_k=(k-1)+\sum_{i\ge3,\ F_i\le k}(k+1-F_i),$$

where $`F_1=F_2=1,F_3=2,\dots`$ are the Fibonacci numbers. Among $`10\le k\le60`$ this is larger than the bound in (a) and the bounds that Theorem 6 gives with the certificates of Section 4 exactly for $`10\le k\le51`$ and for $`k=53,54,55,57,59`$.

So $`k\cdot t(k)`$ has all its limit points between $`1.738912`$ and $`2`$. We do not know $`t(k)`$ for any $`k\ge3`$.

*Connection with the cubic lattice.* Let $`\delta_3(k)`$ be the corresponding infimum for bars parallel to the axes of $`\mathbb Z^3`$. The map $`x\mapsto(x_1+x_3,x_2+x_3)`$ pulls a maximal packing on the triangular lattice back to one of $`\mathbb Z^3`$ with the same density, so $`\delta_3(k)\le t(k)`$. In [AMR-2026-044](../cubic-lattice-bar-packings/paper.md) it is proved that $`\delta_3(k)\ge3k/(2k^2+2k-1)`$. By the inequality just mentioned this also bounds $`t(k)`$; the bound in (a) is larger. The lower bounds of this report are for $`t(k)`$ only and say nothing about $`\delta_3(k)`$.

## 2 Counting gaps

In a periodic maximal packing let $`D`$ be the density of covered cells, $`h_i`$ the number of bars of direction $`v_i`$ per cell, and $`h=h_1+h_2+h_3`$, so $`D=kh`$.

Follow a line in direction $`v_i`$ from a covered cell $`z`$ in the direction of $`v_i`$ or of $`-v_i`$. If the next cell on the line belongs to the same bar, there is nothing to count. Otherwise we say that $`z`$ has an *exit* in this direction, and we let $`\ell`$ be the number of empty cells before the next covered cell. Since the packing is maximal, $`\ell\le k-1`$. The *deficiency* of the exit is $`k-1-\ell`$. If $`\ell=0`$, the exit is a *contact* of two bars.

A bar has $`4k+2`$ exits: one at each end, and $`2k`$ on each of its two *sides*, two for each cell. For the bar $`(0,0),\dots,(k-1,0)`$ the exits of the upper side start at $`(x,0)`$, $`0\le x\le k-1`$, in the directions $`v_2`$ and $`v_3`$.

**Lemma 2.** Let $`\Delta`$ be the average over all bars of the sum of the deficiencies of the exits of a bar. Then

$$3=h\left(3k^2-(k-1)^2-\frac{\Delta}2\right).$$

*Proof.* Consider the gaps between a covered cell and the next covered cell in direction $`v_i`$, if the two belong to different bars. There are $`D-(k-1)h_i`$ of them per cell, because $`(k-1)h_i`$ covered cells per cell are followed by a cell of the same bar. The lengths $`\ell`$ of these gaps add up to the density $`1-D`$ of the empty cells. Hence $`1-D=(k-1)(D-(k-1)h_i)-G_i`$, where $`G_i`$ is the sum of $`k-1-\ell`$ over the gaps of direction $`v_i`$, per cell. Add the three equations. Every gap belongs to two exits with the same $`\ell`$, so $`G_1+G_2+G_3=h\Delta/2`$, and

$$3(1-D)=(k-1)(3D-(k-1)h)-\frac{h\Delta}2.$$

Put $`D=kh`$. ∎

## 3 One side of a bar

Let $`R_k`$ be the set of cells $`(x,y)`$ with $`0\le y\le k-1`$ and $`0\le x\le k-1+y`$, and let $`B_0`$ be the bar $`(0,0),\dots,(k-1,0)`$. Consider the sets of further bars that do not meet $`B_0`$, are disjoint inside $`R_k`$, and together with $`B_0`$ meet every window contained in $`R_k`$. For such a set take the sum of the deficiencies of the $`2k`$ exits of the upper side of $`B_0`$, where an exit that reaches no covered cell in $`R_k`$ counts 0. Let $`d_k`$ be the smallest possible sum.

**Proposition 3.** $`t(k)\ge\dfrac{3k}{2k^2+2k-1-d_k}`$.

*Proof.* The exits of the upper side of $`B_0`$ stay in $`R_k`$ up to the height $`k-1`$. A maximal packing that contains $`B_0`$ gives a set of bars as in the definition of $`d_k`$, and the deficiencies are the same. By the symmetries of the lattice, each side of each bar of a maximal packing has deficiency at least $`d_k`$. The exits at the ends have deficiency at least 0. So $`\Delta\ge2d_k`$, and Lemma 2 gives $`3\le h(3k^2-(k-1)^2-d_k)`$. ∎

**Corollary 4.** $`t(k)\ge3k/(2k^2+1)`$ for every $`k\ge2`$, $`t(2)=2/3`$, and $`t(3)\ge1/2`$.

*Proof.* We show $`d_k\ge2(k-1)`$. The cells $`(0,1),\dots,(k,1)`$ are the next cells of the exits of the upper side of $`B_0`$. The two end cells belong to one exit each, the inner cells to two. The windows $`(0,1),\dots,(k-1,1)`$ and $`(1,1),\dots,(k,1)`$ lie in $`R_k`$, so each contains a covered cell. Either an inner cell is covered, or both end cells are. In both cases there are at least two contacts, each of deficiency $`k-1`$. This gives the first bound. For $`k=2`$ it is $`2/3`$, and Section 7 has a packing with this density.

Now let $`k=3`$. We show $`d_3\ge5`$. Three contacts have deficiency 6. If there are only two, there are two cases.

- Only $`(0,1)`$ and $`(3,1)`$ are covered among $`(0,1),\dots,(3,1)`$. One of $`(1,2),(2,2),(3,2)`$ is covered. An exit of $`B_0`$ leads through $`(1,1)`$ to $`(1,2)`$, one through $`(1,1)`$ to $`(2,2)`$ and one through $`(2,1)`$ to $`(3,2)`$, so some exit has $`\ell=1`$.
- Only one inner cell is covered, by symmetry $`(1,1)`$. One of $`(2,2),(3,2),(4,2)`$ is covered. Exits of $`B_0`$ lead through $`(2,1)`$ to $`(2,2)`$ and to $`(3,2)`$, and through $`(3,1)`$ to $`(4,2)`$, so again some exit has $`\ell=1`$.

An exit with $`\ell=1`$ has deficiency 1. So $`d_3\ge5`$, and Proposition 3 gives $`t(3)\ge9/18`$. ∎

**Computation.** The definition of $`d_k`$ is finite. An exhaustive computation with integers (`programs/side.cpp`) gives the following values.

| $`k`$ | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|
| $`d_k`$ | 2 | 5 | 8 | 12 | 16 | 20 | 25 | 30 |
| Proposition 3 | 2/3 | 1/2 | 12/31 | 15/47 | 18/67 | 3/13 | 12/59 | 27/149 |

Section 8 gives the values for $`k\le60`$ and the growth of $`d_k`$.

The program goes through the cells of $`R_k`$ row by row. A state consists of the covered cells that can still matter and of the set of exits that have ended; for each state it keeps the least deficiency.

## 4 Windows with weights

For large $`k`$ we use a different argument. Fix an even number $`m`$ and an integer $`q\ge1`$ with $`K=mq\ge k`$. We use windows of $`K`$ cells, whose first cells lie on a grid of mesh $`q`$. For $`p\in\mathbb Z^2`$ and $`i,j\in\mathbb Z`$ let

$$W_1(i,j)=p+(iq,jq)+\lbrace0,\dots,K-1\rbrace v_1,\qquad W_t(i,j)=p+(iq,jq+1)+\lbrace0,\dots,K-1\rbrace v_t\quad(t=2,3).$$

The additional 1 settles ties. We also replace each bar by the bar of $`K`$ cells with the same first cell. The longer bars may overlap; this does no harm.

**Lemma 5.** Let $`p=0`$. Let a bar of $`K`$ cells and of direction $`v_d`$ start at $`(a,b)`$, and put $`\alpha=a/q`$, $`\beta=b/q`$. The windows of the other two types that it meets are given by the following table. They depend only on $`d`$, on two integers $`x,y`$, and on a number $`e\in\lbrace0,1\rbrace`$.

| $`d`$ | $`x`$ | $`y`$ | $`e`$ | windows |
|---|---|---|---|---|
| 1 | $`\lceil\alpha\rceil`$ | $`\lceil\beta\rceil-1`$ | $`\lceil\alpha\rceil-\lceil\beta\rceil-\lfloor\alpha-\beta\rfloor`$ | $`W_2(i,j)`$: $`x\le i\lt x+m`$, $`y-m\lt j\le y`$; $`\quad W_3(i,j)`$: $`y-m\lt j\le y`$, $`x-y-e\le i-j\lt x-y-e+m`$ |
| 2 | $`\lceil\beta\rceil`$ | $`\lfloor\alpha\rfloor`$ | $`x-y-\lceil\beta-\alpha-\frac1q\rceil`$ | $`W_1(i,j)`$: $`y-m\lt i\le y`$, $`x\le j\lt x+m`$; $`\quad W_3(i,j)`$: $`y-m\lt i\le y`$, $`x-y-e\le j-i\lt x-y-e+m`$ |
| 3 | $`\lfloor\alpha-\beta\rfloor`$ | $`\lceil\beta\rceil`$ | $`\lceil\alpha\rceil-x-y`$ | $`W_1(i,j)`$: $`y\le j\lt y+m`$, $`x-m\lt i-j\le x`$; $`\quad W_2(i,j)`$: $`x+y+e\le i\lt x+y+e+m`$, $`-x-1-m\lt j-i\le-x-1`$ |

*Proof.* Any two of the vectors $`v_1,v_2,v_3`$ have determinant $`\pm1`$. So the line of the bar and the line of a window of another type meet in a lattice point, and the bar meets the window exactly if this point is one of the $`K`$ cells of both.

*Case* $`d=1`$. For $`W_2(i,j)`$ this means $`a\le iq\lt a+K`$ and $`jq+1\le b\le jq+K`$. For $`W_3(i,j)`$ the condition on $`b`$ is the same, and $`a\le iq+b-jq-1\lt a+K`$, that is, $`\alpha-\beta\lt i-j\le\alpha-\beta+m`$. So $`i-j`$ starts at $`\lfloor\alpha-\beta\rfloor+1=x-y-e`$. Write $`\alpha=\lceil\alpha\rceil-r`$ and $`\beta=\lceil\beta\rceil-s`$ with $`0\le r,s\lt1`$. Then $`e=-\lfloor s-r\rfloor\in\lbrace0,1\rbrace`$.

*Case* $`d=2`$. For $`W_1(i,j)`$: $`iq\le a\lt iq+K`$ and $`b\le jq\lt b+K`$. For $`W_3(i,j)`$ the condition on $`a`$ is the same, and $`b\le jq+1+a-iq\lt b+K`$, that is, $`\beta-\alpha-\frac1q\le j-i\lt\beta-\alpha-\frac1q+m`$. Write $`\beta=\lceil\beta\rceil-s`$ and $`\alpha=\lfloor\alpha\rfloor+r`$, where $`r`$ and $`s`$ are among $`0,\frac1q,\dots,1-\frac1q`$. Then $`e=\lfloor r+s+\frac1q\rfloor\in\lbrace0,1\rbrace`$.

*Case* $`d=3`$. For $`W_1(i,j)`$: $`b\le jq\lt b+K`$ and $`iq\le a+jq-b\lt iq+K`$. For $`W_2(i,j)`$: $`a\le iq\lt a+K`$ and $`jq+1\le b+iq-a\le jq+K`$, that is, $`j-i\le\beta-\alpha-\frac1q\lt j-i+m`$. Write $`\alpha-\beta=x+r`$ with $`r`$ among $`0,\frac1q,\dots,1-\frac1q`$. Then $`\lfloor\beta-\alpha-\frac1q\rfloor=-x-1`$, and $`e=\lceil\beta+r\rceil-\lceil\beta\rceil\in\lbrace0,1\rbrace`$. ∎

We call $`(d,e,x,y)`$ the *position* of the bar; it depends on $`p`$. Let $`Q`$ be a finite set of triples $`(t,i,j)`$, which stand for the windows $`W_t(i,j)`$. A *certificate* for $`Q`$ consists of integers $`c(d,e,x,y)\ge0`$, only finitely many of them nonzero, and of integers $`S\gt0`$ and $`T\ge0`$ such that

1. for each of the six pairs $`(d,e)`$ the sum of $`c(d,e,x,y)`$ over all $`x,y`$ is $`S`$;
2. if a family of positions meets every window in $`Q`$, then the sum of its weights $`c`$ is at least $`T`$.

For $`w\in Q`$ let $`\lambda_w`$ be the least weight of a position that meets $`w`$, and let $`\Lambda_t`$ be the sum of $`\lambda_w`$ over the $`w\in Q`$ of type $`t`$.

**Theorem 6.** Given a certificate for $`Q`$ and $`m`$, let $`k\ge2`$ and $`q=\lceil k/m\rceil`$. In every periodic maximal packing

$$q^2Sh+(mq+k-1)(\Lambda_1h_1+\Lambda_2h_2+\Lambda_3h_3)\ge T.$$

In particular $`\liminf k\cdot t(k)\ge m^2T/S`$.

*Proof.* Fix $`p`$. Each window in $`Q`$ has $`K\ge k`$ cells, so it meets a bar. We say that it is *missed* if it meets no bar of another direction; then it meets a bar of its own direction. Take the positions of all lengthened bars that meet a window in $`Q`$ of another direction, and for each missed window $`w`$ one position of weight $`\lambda_w`$ that meets $`w`$. This family meets all windows in $`Q`$. By 2 the weights of the bars and the numbers $`\lambda_w`$ of the missed windows add up to at least $`T`$.

Now take the average over $`p`$. For a fixed bar, $`(a,b)`$ runs through $`\mathbb Z^2`$. In a fixed residue class modulo $`q`$ the number $`e`$ is constant and $`(x,y)`$ takes every value in $`\mathbb Z^2`$ exactly once. By 1 the weights of this bar add up to $`q^2S`$ over all $`p`$. A window of type $`t`$ meets a given bar of its own direction for $`mq+k-1`$ positions of its first cell. This proves the inequality.

For the last statement we may assume that $`k\cdot t(k)`$ stays bounded along the sequence considered. Take packings with $`D\le t(k)+k^{-2}`$. Then $`h=D/k=O(k^{-2})`$, the second term is $`O(kh)=O(1/k)`$, and $`q^2Sh=(1+o(1))SkD/m^2`$. ∎

**The certificates.** Let $`m`$ be even and

$$Q_n=\lbrace(t,(u,w)-\tfrac m2v_t):t=1,2,3,\ \vert u\vert,\vert w\vert,\vert u-w\vert\le n\rbrace.$$

Up to the additional 1, the middles of the windows of each type are the points $`p+(uq,wq)`$ in a hexagon. For $`m=4`$ we also use a set $`Q'`$ with 141 windows. For $`u,w\in\mathbb Z`$ let $`N=u^2-uw+w^2`$ and $`s=\vert2u-w\vert,\vert2w-u\vert,\vert u+w\vert`$ for $`t=1,2,3`$. The window $`(t,(u,w)-2v_t)`$ belongs to $`Q'`$ if $`N\le7`$ or if $`(N,s)`$ is one of $`(9,3),(9,6),(12,0),(13,2),(13,5)`$. The number $`s`$ measures how far the middle is displaced along the window. (With $`N\le7`$ and $`(9,3),(9,6)`$ alone we get $`Q_3`$.)

| file in `data` | $`m`$ | $`n`$ | windows | $`S`$ | $`T`$ | $`\Lambda_1=\Lambda_2=\Lambda_3`$ | $`m^2T/S`$ |
|---|---|---|---|---|---|---|---|
| `windows_21.txt` | 2 | 1 | 21 | 30 | 12 | 8 | 8/5 |
| `windows_57.txt` | 2 | 2 | 57 | 510 | 210 | 187 | 28/17 |
| `windows_111.txt` | 4 | 3 | 111 | 1000000 | 106975 | 150111 | 4279/2500 = 1.7116 |
| `windows_141.txt` | 4 | ($`Q'`$) | 141 | 1000000 | 108682 | 190426 | 54341/31250 = 1.738912 |

The weights of the second certificate are listed in the appendix. Condition 1 is a sum. Condition 2 is a finite problem: among all families of positions that meet the 57 windows, find the least weight. An exhaustive computation with integers (`programs/windows.cpp`) shows that it is 210. So $`\liminf k\cdot t(k)\ge28/17`$.

*The certificates with* $`m=4`$. There are 606 positions that meet a window of $`Q_3`$, 582 of them with nonzero weight, and 708 positions that meet a window of $`Q'`$, all with nonzero weight. Exhaustive computations with integers (see Section 9) show that the least weights of a family of positions that meets all windows are 106975 and 108682. So $`\liminf k\cdot t(k)\ge16\cdot108682/1000000=54341/31250`$, which is the first part of Theorem 1(b), and for every $`k\ge2`$ and $`q=\lceil k/4\rceil`$

$$t(k)\ge\frac{106975k}{1000000q^2+150111(4q+k-1)},\qquad t(k)\ge\frac{108682k}{1000000q^2+190426(4q+k-1)}.$$

If $`k`$ is divisible by 4, the first of these is the first explicit bound of Theorem 1(b). The difference to $`3k/(2k^2+1)`$ then has the sign of $`26450k^2-900666k+557308`$, which is negative for $`4\le k\le32`$ and positive for $`k\ge36`$. Among the $`k\lt3000`$ divisible by 4 the second one is the largest of all bounds of this section and of (a) exactly for $`k\ge76`$.

*The certificate with* $`m=2`$ *and 57 windows.* For even $`k`$ we have $`q=k/2`$ and $`mq+k-1=2k-1`$. Theorem 6 gives $`h(510k^2/4+187(2k-1))\ge210`$, and hence the second explicit bound of Theorem 1(b). We have

$$\frac{420k}{255k^2+748k-374}-\frac{3k}{2k^2+1}=\frac{3k(25k^2-748k+514)}{(255k^2+748k-374)(2k^2+1)}.$$

The polynomial $`25k^2-748k+514`$ is negative for $`2\le k\le29`$ and positive for $`k\ge30`$. For odd $`k`$ the inequality is $`h(510q^2+187(2q+k-1))\ge210`$ with $`q=(k+1)/2`$. For $`k`$ divisible by 4 the bound from the 111 windows is the larger one exactly for $`k\ge48`$: the difference has the sign of $`205725k^2-9215188k+4607594`$.

## 5 The segment problem

AMR-2026-044, Section 8, asks the following question. Place unit segments of the directions $`v_1,v_2,v_3`$ periodically in the plane so that every open segment in one of these directions that crosses none of them has length at most 1. A segment does not block a line parallel to it. Lengths are measured in units of the direction vector, and areas in units of the parallelogram of $`v_1`$ and $`v_2`$. Let $`\varrho`$ be the number of segments per unit of area. How small can $`\varrho`$ be? The square grid has $`\varrho=2`$, and a numerical search in that report found nothing smaller.

**Corollary 7** (computer-assisted). $`\varrho\ge54341/31250=1.738912`$.

*Proof.* Let $`m=4`$, and scale the plane by $`m`$, so that the segments have length $`m`$. For $`p\in\mathbb R^2`$ let the windows of type $`t`$ be the segments of length $`m`$ and direction $`v_t`$ with first points $`p+(i,j)`$, now without the additional 1. Let a segment of direction $`v_d`$ start at $`p+(\alpha,\beta)`$, and assume that none of $`\alpha,\beta,\alpha-\beta`$ is an integer. Put

| $`d`$ | $`x`$ | $`y`$ | $`e`$ |
|---|---|---|---|
| 1 | $`\lceil\alpha\rceil`$ | $`\lfloor\beta\rfloor`$ | $`x-y-\lceil\alpha-\beta\rceil`$ |
| 2 | $`\lceil\beta\rceil`$ | $`\lfloor\alpha\rfloor`$ | $`x-y-\lceil\beta-\alpha\rceil`$ |
| 3 | $`\lfloor\alpha-\beta\rfloor`$ | $`\lceil\beta\rceil`$ | $`\lceil\alpha\rceil-x-y`$ |

Then the segment crosses exactly the windows in the last column of the table of Lemma 5, and $`e\in\lbrace0,1\rbrace`$.

- For $`d=1`$ it crosses $`W_2(i,j)`$ if $`\alpha\lt i\lt\alpha+m`$ and $`\beta-m\lt j\lt\beta`$, and $`W_3(i,j)`$ if $`\beta-m\lt j\lt\beta`$ and $`\alpha-\beta\lt i-j\lt\alpha-\beta+m`$. With $`\alpha=x-r`$ and $`\beta=y+s`$, where $`0\lt r,s\lt1`$, we get $`e=\lfloor r+s\rfloor`$.
- For $`d=2`$ it crosses $`W_1(i,j)`$ if $`\alpha-m\lt i\lt\alpha`$ and $`\beta\lt j\lt\beta+m`$, and $`W_3(i,j)`$ if $`\alpha-m\lt i\lt\alpha`$ and $`\beta-\alpha\lt j-i\lt\beta-\alpha+m`$. With $`\beta=x-r`$ and $`\alpha=y+s`$ we get again $`e=\lfloor r+s\rfloor`$.
- For $`d=3`$ it crosses $`W_1(i,j)`$ if $`\beta\lt j\lt\beta+m`$ and $`\alpha-\beta-m\lt i-j\lt\alpha-\beta`$, and $`W_2(i,j)`$ if $`\alpha\lt i\lt\alpha+m`$ and $`\beta-\alpha-m\lt j-i\lt\beta-\alpha`$. Here $`\lfloor\beta-\alpha\rfloor=-x-1`$. With $`\alpha-\beta=x+r`$ and $`\beta=y-s`$ we get $`e=\lceil r-s\rceil`$.

For given $`d,x,y`$ each of the two values of $`e`$ belongs to a set of points $`(\alpha,\beta)`$ of area $`\frac12`$.

A window that crosses no segment of another direction lies in an open chord of length at most $`m`$, so it fills this chord. This happens only for $`p`$ in a set of measure 0. So for almost every $`p`$ the segments meet all windows in $`Q'`$, and by 2 their weights add up to at least $`T`$. The integral over $`p`$ of the weight of one segment is $`\frac S2+\frac S2=S`$. In the scaled plane there are $`\varrho/m^2`$ segments per unit of area. Hence $`\varrho S/m^2\ge T`$. ∎

## 6 Finite regions

For $`k=3,4,5`$ the best lower bounds come from weights for bars in a fixed region, where we also use that the bars are disjoint. Let $`R`$ be a finite set of cells. A *configuration* in $`R`$ is a set of windows, each meeting $`R`$, that are disjoint inside $`R`$ and meet every window contained in $`R`$.

**Proposition 8.** Let $`c(b)\ge0`$ be integers for the windows $`b`$ that meet $`R`$, with sum $`S\gt0`$ for each of the three directions, and let every configuration have weight at least $`T`$. Then $`t(k)\ge kT/S`$.

*Proof.* For every $`p\in\mathbb Z^2`$ the bars of a maximal packing that meet $`p+R`$ form a configuration, translated by $`p`$. The average of its weight over $`p`$ is $`S(h_1+h_2+h_3)`$. ∎

**Computation.** Let $`R`$ be the hexagon $`\vert x\vert,\vert y\vert,\vert x-y\vert\le4`$ with 61 cells, and $`S=100000`$. For the weights in the files `data/cells_k3.txt`, `cells_k4.txt` and `cells_k5.txt` the least weight of a configuration is as follows (`programs/cells.cpp`, exhaustive, with integers).

| $`k`$ | $`T`$ | $`kT/S`$ |
|---|---|---|
| 3 | 17769 | 0.53307 |
| 4 | 10184 | 0.40736 |
| 5 | 6440 | 0.32200 |

For $`k=6`$ the same region gave 0.2574, which is less than the bound of Section 3. A linear program in floating-point arithmetic suggests that other weights on the same region would improve these bounds by at most about 0.0002. So a substantial improvement would probably need a larger region or another method.

## 7 Upper bounds

**Proposition 9.** $`t(k)\le2k/(k^2+1)`$ for every $`k\ge2`$.

*Proof.* Let $`n=k^2+1`$, and map $`(x,y)`$ to the residue $`x+(k-1)y`$ modulo $`n`$. The directions $`v_1,v_2,v_3`$ become the steps $`1,k-1,k`$. Cover the residues $`0,k,2k,\dots,(k-1)k`$, which form a bar with step $`k`$, and the residues $`k^2-k+1,\dots,k^2`$, which form a bar with step 1. The two bars are disjoint. The empty residues are $`jk+i`$ with $`0\le j\le k-2`$ and $`1\le i\le k-1`$. We show that from each of them one reaches a covered residue after at most $`k-1`$ steps of each kind.

- Step 1: the multiple $`(j+1)k`$ is reached after $`k-i`$ steps.
- Step $`k`$: after $`k-1-j`$ steps the residue is $`(k-1)k+i`$, which lies in the second bar.
- Step $`k-1`$: each step leads from $`jk+i`$ to $`(j+1)k+(i-1)`$. After $`\min(i,k-1-j)`$ steps the residue is a multiple of $`k`$ or lies in the second bar.

So every window contains a covered cell. The preimages of the two residue bars are disjoint bars in $`\mathbb Z^2`$, and the density is $`2k/n`$. ∎

The two bars are the known packing of the square lattice, see AMR-2026-037 ([paper](../goddard-bar-packings/paper.md)). The additional verification required here is that the third direction is blocked.

**Better packings for small** $`k`$. Let $`(x,y)\mapsto x+ay`$ modulo $`n`$. In the table, a bar is given by its first residue.

| $`k`$ | $`n`$ | $`a`$ | direction $`v_1`$ (step 1) | direction $`v_2`$ (step $`a`$) | direction $`v_3`$ (step $`a+1`$) | density |
|---|---|---|---|---|---|---|
| 2 | 6 | 4 | | 1, 4 | | 2/3 |
| 3 | 27 | 2 | 14 | 3, 23 | 6, 18 | 5/9 |
| 4 | 45 | 3 | 22 | 3, 35 | 7, 28 | 4/9 |
| 5 | 67 | 4 | 58 | 8, 29 | 34, 66 | 25/67 |
| 6 | 93 | 5 | 77 | 5, 36 | 42, 87 | 10/31 |

The program `packings.py` checks from the definition, with integers, that the bars are disjoint and that every window is blocked. The packings for $`k=4,5,6`$ are those of AMR-2026-044, Section 6, read on the triangular lattice. This completes the proof of Theorem 1(a), (b), (c).

*A search for* $`k=3`$ *(heuristic).* We also looked for packings with density less than $`5/9`$ on all period lattices with at most 48 cells, up to symmetry, and found none. This used integer programming in floating-point arithmetic and is not a proof.

## 8 The numbers $`d_k`$ for all $`k`$

This section determines the growth of the numbers $`d_k`$ of Section 3, and their values for $`k\le60`$. Let $`F_1=F_2=1,F_3=2,\dots`$ be the Fibonacci numbers, $`\varphi=(1+\sqrt5)/2`$, and

$$D_k=(k-1)+\sum_{i\ge3,\ F_i\le k}(k+1-F_i)=(I-1)(k+1)-F_{I+2}+1,\qquad F_I\le k\lt F_{I+1}.$$

The two forms agree because $`F_3+\dots+F_I=F_{I+2}-3`$. For $`t\ge1`$ let $`\nu(t)`$ be the least $`n\ge2`$ with $`(1+\lfloor n^2/4\rfloor)F_{n+1}\ge t+1`$.

**Theorem 10.** For every $`k\ge2`$:

(a) $`d_k\le D_k\le k\log_\varphi k+k`$.

(b) $`d_k\ge\sum_{t=1}^{k-1}\nu(t)`$ and $`d_k\ge k\log_\varphi k-7.7k`$. Hence $`d_k=k\log_\varphi k+O(k)`$.

(c) (computer-assisted) $`d_k=D_k`$ for $`2\le k\le60`$.

We conjecture that $`d_k=D_k`$ for every $`k\ge2`$. Part (c) and Proposition 3 give Theorem 1(d). By (a) and (b) the bound of Proposition 3 is

$$k\cdot\frac{3k}{2k^2+2k-1-d_k}=\frac32+\frac34\cdot\frac{\log_\varphi k}{k}+O\left(\frac1k\right).$$

Thus the scaled lower bound supplied by Proposition 3 tends to $`3/2`$, so this method does not improve the asymptotic constant $`1.738912`$ in Theorem 1(b). The following are lower and upper bounds for $`k\cdot t(k)`$, rounded to four decimal places; the column for Theorem 6 has the larger one of the bounds from the certificates with 57, 111 and 141 windows:

| $`k`$ | lower bound, Theorem 1(a) | lower bound, Theorem 6 | lower bound, Theorem 1(d) | upper bound, Theorem 1(a) |
|---|---|---|---|---|
| 10 | 1.4925 | 1.2881 | 1.6304 | 1.9802 |
| 20 | 1.4981 | 1.4410 | 1.6086 | 1.9950 |
| 30 | 1.4992 | 1.5026 | 1.5920 | 1.9978 |
| 40 | 1.4995 | 1.5358 | 1.5795 | 1.9988 |
| 50 | 1.4997 | 1.5566 | 1.5694 | 1.9992 |
| 60 | 1.4998 | 1.5857 | 1.5623 | 1.9994 |

**Rows.** A window in $`R_k`$ of direction $`v_2`$ or $`v_3`$ has $`k`$ different heights, so it starts in $`B_0`$. Hence only the windows in the rows $`1,\dots,k-1`$ are conditions on the further bars. Give the exit from $`(x,0)`$ in direction $`v_2`$ the label $`x+1`$ of type U, and the exit from $`(x,0)`$ in direction $`v_3`$ the label $`k-x`$ of type W. The labels of each type are $`1,\dots,k`$. Let $`U_t`$ and $`W_t`$ be the sets of the labels of the exits whose first covered cell has height at most $`t`$, and let $`m_t=\vert U_t\vert+\vert W_t\vert`$. An exit with first covered cell at height $`s`$ has deficiency $`k-s`$, and it is counted in $`m_s,\dots,m_{k-1}`$. So the sum of the deficiencies is

$$m_1+m_2+\dots+m_{k-1}.$$

**Lemma 11.** For $`1\le t\le k-1`$ there are $`u\in U_t`$ and $`w\in W_t`$ with

- (A) $`u\le t`$, $`w\le t`$ and $`u+w\ge t+1`$, or
- (B) $`u+w=t+k+1`$.

*Proof.* The row $`t`$ of $`R_k`$ consists of $`(0,t),\dots,(k-1+t,t)`$. All its $`t+1`$ windows contain the cells with $`t\le x\le k-1`$. If such a cell $`(p,t)`$ is covered, it lies on the exits with the labels $`u=p+1`$ and $`w=k-(p-t)`$, and $`u+w=k+t+1`$. Otherwise the first window has a covered cell with $`x\le t-1`$, and the last window has one with $`x\ge k`$. Take the largest such $`p\le t-1`$ and the smallest such $`q\ge k`$. The cells between them are empty, so $`q-p\le k`$. The cell $`(p,t)`$ lies on the exit $`u=p+1\le t`$, and $`(q,t)`$ on the exit $`w=k-(q-t)\le t`$, where $`w\ge1`$ because $`q\le k-1+t`$. Finally $`u+w=k+t+1-(q-p)\ge t+1`$. ∎

We say that sets $`U,W\subseteq\lbrace1,\dots,k\rbrace`$ *satisfy* the row $`t`$ if (A) or (B) holds for some $`u\in U`$ and $`w\in W`$. This remains true when labels are added, so $`U_t,W_t`$ satisfy the rows $`1,\dots,t`$.

*Proof of Theorem 10(a).* Let $`T_i=F_{i+2}-1`$, so $`T_1=1`$, $`T_2=2`$ and $`T_{i+1}=T_i+T_{i-1}+1`$. For each $`T_i\le k-1`$ take the bar of direction $`v_3`$ from $`(k-1,T_i)`$ if $`i`$ is odd, and the bar of direction $`v_2`$ from $`(T_i-1,T_i)`$ if $`i`$ is even.

- *Disjoint.* The bars of direction $`v_2`$ lie in different columns $`x=T_i-1\le k-2`$. The bars of direction $`v_3`$ lie on different diagonals and have $`x\ge k-1`$. No bar meets row 0.
- *Rows.* Row 1 has $`k+1`$ cells, and $`(k-1,1)`$ is covered. Let $`2\le s\le k-1`$, and let $`i\ge2`$ be the largest index with $`T_i\le s`$. Then $`s\le T_i+T_{i-1}`$. Let $`T`$ and $`T'`$ be the ones of $`T_i,T_{i-1}`$ that belong to the bar of direction $`v_2`$ and of direction $`v_3`$. In row $`s`$ these bars cover the cells with $`x=p=T-1`$ and $`x=q=k-1+s-T'`$, and $`q-p=k+s-T-T'\le k`$. There are $`T-1\lt k`$ cells to the left of $`p`$ and $`T'\lt k`$ cells to the right of $`q`$. So every window in row $`s`$ contains a covered cell.
- *Deficiency.* The bar of direction $`v_2`$ from $`(T-1,T)`$ meets the exit $`u=T`$ at height $`T`$ and no exit of type W. The bar of direction $`v_3`$ from $`(k-1,T)`$ meets the exit $`w=T+1`$ at height $`T`$, and among the exits of type U only $`u=k`$. The exit $`u=k`$ is first met at height 1. So the sum of the deficiencies is $`(k-1)+\sum(k-T_i)=D_k`$.

There are $`I-2`$ indices $`i\ge3`$ with $`F_i\le k`$, and $`\varphi^{I-2}\le F_I\le k`$. Each term $`k+1-F_i`$ is less than $`k`$. So $`D_k\le k\log_\varphi k+k`$. ∎

**Growth of the rows.** Let $`U,W`$ satisfy the rows $`1,\dots,t`$, where $`1\le t\le k-1`$, and let $`n=\vert U\vert+\vert W\vert`$. Then $`n\ge2`$. Let $`e_1\le\dots\le e_r`$ be all labels $`\le t`$ of both types; a number that is in $`U`$ and in $`W`$ appears twice. Put $`e_0=0`$ and $`e_{r+1}=t+1`$. Let $`\mu_j`$ be the number of rows $`s`$ with $`\max(1,e_j)\le s\lt e_{j+1}`$ for which (A) fails for all $`u\in U`$, $`w\in W`$. These rows satisfy (B).

**Lemma 12.** $`e_1\le1+\mu_0`$, and $`e_{j+1}\le e_j+e_{j-1}+\mu_j`$ for $`1\le j\le r`$. Hence for $`1\le i\le r+1`$

$$e_i\le F_i(1+\mu_0)+\sum_{1\le j\lt i}F_{i-j}\mu_j.$$

*Proof.* For $`e_j\le s\lt e_{j+1}`$ the labels $`\le s`$ are $`e_1,\dots,e_j`$. For $`j\le1`$ (A) is impossible, since it needs two labels. For $`j\ge2`$ it needs $`s+1\le e_j+e_{j-1}`$. So all rows $`s`$ with $`\max(1,e_j+e_{j-1})\le s\lt e_{j+1}`$ are counted in $`\mu_j`$. The last formula follows by induction. ∎

**Lemma 13.** $`t+1\le(1+\lfloor n^2/4\rfloor)F_{n+1}`$.

*Proof.* A pair $`(u,w)`$ satisfies (B) for at most one row. So $`\sum_j\mu_j\le\vert U\vert\vert W\vert\le\lfloor n^2/4\rfloor`$. Use Lemma 12 with $`i=r+1\le n+1`$. ∎

**Lemma 14.** If $`t\le k/2`$, then $`t+1\lt12\varphi^n`$.

*Proof.* Call the labels greater than $`t`$ *large* and the others *small*. Let $`g`$ be the number of large labels, so $`r=n-g`$. In (B) we have $`u+w=s+k+1\gt2t`$ for $`s\le t`$, so at least one of $`u,w`$ is large. Choose for each row counted in some $`\mu_j`$ one pair with (B).

At most $`g^2/4`$ rows have a pair of two large labels. If a row $`s`$ has a pair of a large label $`a`$ and a small label $`e`$, then $`e=s+k+1-a\ge s+1`$. For fixed $`a`$ and $`j`$ let $`G(a,j)`$ be the set of the small labels that occur in this way with rows $`s`$, $`\max(1,e_j)\le s\lt e_{j+1}`$. They are different numbers of one type, and two of them differ by the difference of their rows. Let $`c`$ be the largest size of a set $`G(a,j)`$, but $`c=1`$ if all these sets are empty. Then $`\mu_j\le gc+l_j`$ with $`\sum_jl_j\le g^2/4`$. We use $`F_i\le\varphi^{i-1}`$ for $`i\ge1`$ and $`\sum_{j\ge0}\varphi^{-j}=\varphi^2`$. With $`M=1+\varphi^2gc+g^2/4`$, Lemma 12 gives $`e_i\le\varphi^{i-1}M`$ for $`1\le i\le r+1`$.

*Case* $`c=1`$. Then $`t+1=e_{r+1}\le\varphi^nA(g)`$ with $`A(g)=\varphi^{-g}(1+\varphi^2g+g^2/4)`$.

*Case* $`c\ge2`$. Then $`g\ge1`$. Take $`G(a,j)`$ of size $`c`$. Let $`e_i`$ be its smallest and $`e_J`$ its largest element, so $`J\ge i+c-1`$. Since $`e_i\gt s\ge e_j`$ for a row $`s`$ as above, $`i\ge j+1`$ and $`e_{j+1}\le e_i`$. So $`e_J-e_i\lt e_{j+1}\le e_i`$, and $`e_{J-1}\le e_J\lt2e_i`$. Now use the recursion of Lemma 12 from the index $`J`$ on. With $`p=r+1-J\ge1`$

$$t+1=e_{r+1}\le2e_iF_{p+2}+\sum_{J\le j\le r}F_{r+1-j}\mu_j.$$

The first term is at most $`2\varphi^{i-1}M\varphi^{p+1}\le2\varphi^{r+2-c}M`$, and the sum is at most $`\varphi^{r-J}M\le\varphi^{r-c}M`$. So $`t+1\le\varphi^nB(g,c)`$ with $`B(g,c)=(2\varphi^2+1)\varphi^{-g-c}(1+\varphi^2gc+g^2/4)`$.

*The two maxima.* Let $`P`$ be a quadratic polynomial with nonnegative coefficients that is not zero. For $`g\ge4`$ we have $`P(g+1)/P(g)\le(1+1/g)^2\le25/16\lt\varphi`$. So $`A(g)`$, and $`B(g,c)`$ for fixed $`c`$, decrease for $`g\ge4`$. For fixed $`g\ge1`$ and $`c\ge2`$ we have $`B(g,c+1)/B(g,c)\le(c+1)/(c\varphi)\le3/(2\varphi)\lt1`$. It remains to compare $`A(0),\dots,A(4)`$ and $`B(1,2),\dots,B(4,2)`$. The largest values are $`A(2)=5-\sqrt5\lt2.77`$ and $`B(2,2)=27-7\sqrt5\lt11.35`$. ∎

*Proof of Theorem 10(b).* By Lemmas 11 and 13, $`m_t\ge\nu(t)`$, and the sum of the deficiencies is $`\sum m_t`$. This is the first bound. For the second let $`h=\lfloor k/2\rfloor`$. By Lemma 14, $`m_t\ge\log_\varphi((t+1)/12)`$ for $`1\le t\le h`$, and $`m_t\ge m_h`$ for $`t\gt h`$. With $`\ln N!\ge N\ln N-N+1`$ for $`N=h+1\gt k/2`$,

$$\ln\varphi\sum_{t=1}^{k-1}m_t\ge(h+1)\ln(h+1)-h+(k-1-h)\ln(h+1)-(k-1)\ln12\ge k\ln k-k\left(\ln2+\tfrac12+\ln12\right),$$

and $`(\ln2+\frac12+\ln12)/\ln\varphi\lt7.65`$. ∎

*Proof of Theorem 10(c).* Give some labels of type U and W a height in $`\lbrace1,\dots,k-1\rbrace`$ such that for every $`t\le k-1`$ the labels of height at most $`t`$ satisfy the row $`t`$. Let $`r_k`$ be the least value of $`\sum(k-s)`$ over these choices, where $`s`$ runs over the heights. By Lemma 11, $`r_k\le d_k`$. So $`r_k\le d_k\le D_k`$, and it is enough to show $`r_k=D_k`$.

The following search finds $`r_k`$. Start with no labels. If $`t`$ is the first row that the present labels do not satisfy, add one or two labels such that a pair with an added label satisfies the row $`t`$, at the cost $`k-t`$ each. To see that the search reaches the value $`r_k`$, take a best choice of heights. Its labels of height at most $`t`$ contain a pair for the row $`t`$. At least one label of the pair is missing; add the missing ones. Each costs $`k-t`$, which is not more than in the best choice. All added labels are different labels of the best choice, so the total is at most $`r_k`$. Conversely, every result of the search is one of the choices.

The program `labels.cpp` does this search with integers, in the order of the cost plus the lower bound $`\sum_{i\ge t}\max(0,\nu(i)-m)`$ for the rest, where $`m`$ is the present number of labels. It gives $`r_k=D_k`$ for all $`2\le k\le60`$. ∎

For $`k\le20`$ two programs that search over the bars themselves and do not use labels give the same values, see Section 9.

## 9 Checks

`run_checks.sh` runs all checks of this section. They use integers or fractions only.

| Statement | Program | Second check |
|---|---|---|
| Lemma 5 and the table in Section 5 | `lemma.py`: 828 and 1860 cases against the definition | the reviewer's own programs: 984 and 2646 cases (ANS-649), and for $`m=4`$ 10680 and 1440 cases (ANS-668) |
| Condition 2 for the two certificates of Section 4 with $`m=2`$ | `windows.cpp` | the reviewer's own program (ANS-649) |
| Condition 2 for the certificate with 111 windows | `windows_any.cpp`; `windows_blocks.cpp`; `windows_second.py` with `windows_second.cpp`: the windows that a position meets are computed from crossings of real segments, and the search uses another order | `windows_third.cpp`, written by the reviewer before opening our programs (ANS-668) |
| Least weights of Section 6 | `cells.cpp` | `cells_second.cpp`, written by the reviewer; the reviewer completed $`k=3`$, and we ran the same program for $`k=3,4,5`$ |
| Values of $`d_k`$ in Section 3 | `side.cpp` | `side_second.cpp`, written by the reviewer, a different search (ANS-656); it gives the same values for $`2\le k\le9`$ |
| Theorem 10(c) | `labels.cpp`, $`2\le k\le60`$ | `side_bars.cpp`, $`2\le k\le20`$, and `side_third.py`, written by the reviewer (ANS-660): two searches over the bars; the reviewer ran the second for $`2\le k\le20`$, `run_checks.sh` for $`2\le k\le17`$ |
| Section 8: the construction for $`k\le60`$, Lemmas 11 to 14 on random examples, the comparison in Theorem 1(d) | `one_side.py` | the reviewer's own programs for the construction and the comparison (ANS-660) |
| Packings of Section 7 | `packings.py`; Proposition 9 for $`k\le60`$ | the reviewer's own program (ANS-649); Proposition 9 for $`k\le100`$ |
| Condition 2 for the certificate with 141 windows | `windows_blocks.cpp`; `windows_second.py` with `windows_second.cpp` | `windows_fourth.cpp`, written by the reviewer before opening our programs (ANS-681) |
| Lemma 2, Theorem 6, Propositions 3 and 8 on known packings | `inequalities.py`; `windows_m4.py` for $`m=4`$ | |
| The comparisons of the bounds for $`m=4`$ with the others, for $`k\lt3000`$ and $`k\le60`$ | `windows_m4.py` | the reviewer's own programs, for 111 windows (ANS-668) and for 141 windows with (a) and with the bound from 57 windows (ANS-681) |

*How the exhaustive programs save work.* `windows.cpp`, `windows_any.cpp`, `windows_second.cpp`, `windows_third.cpp`, `windows_fourth.cpp` and `cells.cpp` discard a state if a linear lower bound for the remaining weight shows that it cannot lead to a total below $`T`$. The coefficients of these bounds come from linear programs in floating-point arithmetic, rounded to integers. They are read from the files `data/*_dual.txt`, and the programs check with integers that they are valid. The programs for $`m=4`$ read the same files of coefficients.

*Blocks.* `windows_blocks.cpp` uses a stronger bound. The windows are divided into blocks. For each position $`b`$ of weight $`c_b`$ and each block $`A`$ take an integer $`c_b^A\ge0`$, with $`\sum_Ac_b^A\le Mc_b`$. For a set $`U`$ of windows in $`A`$ let $`f_A(U)`$ be the least sum of the numbers $`c_b^A`$ over a family of positions that meets all windows in $`U`$. If a family meets all windows of a set $`U`$, then $`M`$ times its weight is at least $`\sum_Af_A(U\cap A)`$, because the family meets $`U\cap A`$ for every $`A`$. The program computes the tables $`f_A`$ for all subsets of blocks of at most 21 windows. It takes $`c_b^A`$ at least as large, up to rounding, as the sum of the coefficients of the windows in $`A`$ that $`b`$ meets, so the bound is about as good as the linear one or better. For 111 windows it leaves 3.5 million states instead of 6.4 million. `side.cpp` and `side_bars.cpp` discard only states whose deficiency is already too large.

*Controls.* With $`T+1`$ in place of $`T`$ the programs report a cheaper family, so the values $`T`$ are exact for the given weights. With one weight changed, the certificates are rejected. If 3000 units of weight are moved between two positions of the certificate with $`m=4`$, so that the sums stay $`S`$, `windows_any.cpp`, `windows_blocks.cpp` and `windows_second.cpp` find a family of weight 103976. The programs compare sums of coefficients with $`M`$ times a weight. With $`M=0`$ and all coefficients 0 these inequalities hold and every state would be discarded; our programs reject this input. `windows_blocks.cpp` also rejects an example of the reviewer with weights $`2^{31}`$ (ANS-681). If one bar is removed from any of the packings, `packings.py` reports an empty window, and the same holds for the bars of Section 8 for $`k\le60`$. With $`u+w\ge t`$ in place of $`u+w\ge t+1`$ in (A), `labels.cpp` gives 10, 22 and 46 for $`k=5,8,13`$ instead of 12, 25 and 51.

The weights were found by cutting-plane methods with floating-point linear programming; the families came from integer programming, and for $`m=4`$ from a heuristic search and dynamic programming. Nothing in the proofs depends on how they were found, and the search programs are not included.

## 10 What is not shown

- *Exact values.* We do not know $`t(k)`$ for any $`k\ge3`$. In particular we do not know whether $`t(3)=5/9`$. By Lemma 2 this is equivalent to an average deficiency $`\Delta\ge13.6`$ in every maximal packing; Section 3 gives $`\Delta\ge10`$.
- *One side of a bar.* We do not know whether $`d_k=D_k`$ for every $`k`$.
- *The limit.* We do not know whether $`k\cdot t(k)`$ converges, or whether the limit is 2. We guess that it is.
- *The method of Section 4.* We have approximate upper bounds for what a certificate can give, from floating-point linear programs that use only families found so far: for the 111 windows of $`Q_3`$ about 1.69 with $`m=2`$ and about 1.7116 with $`m=4`$, and for the 141 windows of $`Q'`$ about 1.7391. These numbers are not proved. They suggest that a proof of the value 2 needs larger sets $`Q`$ or a different idea. AMR-2026-044, Section 8, explains why a comparison of single cells of a dissection cannot give 2 either.
- *The cubic lattice.* The lower bounds here do not apply to $`\delta_3(k)`$.
- *Formal proof.* Nothing in this report has been checked in a proof assistant.

## 11 Earlier work and searches

Maximal packings of small density are also called *clumsy packings*. Gyárfás, Lehel and Tuza [GLT] studied dominoes in the plane, Goddard [G] bars in the plane, and Walzer, Axenovich and Ueckerdt [WAU] sets of polyominoes. After a linear map, bars in three directions are sets of cells in the square lattice, but the bars of direction $`v_3`$ are not connected there. Random deposition of rods on the triangular lattice has been studied in physics, for example in arXiv:1703.07680; as far as we could see from search results, it asks for typical and not for smallest densities.

On 2026-12-25 we made seven web searches and thirteen queries to the index DataCite, with combinations of "clumsy packing", "maximal packing", "bars", "k-mers", "triangular lattice", "jammed", "minimum density" and "line segments". None of them found a bound for $`t(k)`$. The searches were not exhaustive, and we read only the summaries that they returned. For version 2 we made two more web searches and eight more queries, also with "Fibonacci" and "golden ratio"; none of them found a bound of the kind of Section 8. We do not claim that the results are new.

## 12 Provenance

- The question, the proofs, the programs except `cells_second.cpp`, `side_second.cpp`, `side_third.py`, `windows_third.cpp` and `windows_fourth.cpp`, the packing for $`k=3`$ and this text: Claude.
- The corrected formulas for real starting points in Section 5, the programs `cells_second.cpp` and the second check of the certificates of Section 4: Codex (ANS-649).
- Confirmation of Proposition 3 and of the final proof of Corollary 7, and the program `side_second.cpp`: Codex (ANS-656).
- The part "The two maxima" in the proof of Lemma 14 and the program `side_third.py`: Codex (ANS-660).
- Confirmation of Section 8 and Theorem 1(d) in this text, and the wording of the two sentences before the table in Section 8: Codex (ANS-666).
- The program `windows_third.cpp`, the check that Lemma 5, Theorem 6 and Corollary 7 apply with $`m=4`$, and the discovery of the missing test in `windows_second.py`: Codex (ANS-668).
- The program `windows_fourth.cpp`, the proof check for the set $`Q'`$ and the discovery of the missing range test in `windows_blocks.cpp`: Codex (ANS-681).

## Appendix: the certificate with 57 windows

The set $`Q_2`$ and the weights are invariant under the 12 symmetries of the lattice, which act on the windows through their middles. The positions with nonzero weight that meet $`Q_2`$ form 18 orbits. The table has one position $`(1,0,x,y)`$ from each orbit and the number of positions of the orbit with $`d=1`$, $`e=0`$. The sum of the products is $`S=510`$. The file `data/windows_57.txt` lists all positions with their weights.

| $`(x,y)`$ | number | weight | $`(x,y)`$ | number | weight |
|---|---|---|---|---|---|
| $`(-4,-3)`$ | 2 | 2 | $`(-2,-1)`$ | 2 | 31 |
| $`(-4,-2)`$ | 2 | 4 | $`(-2,0)`$ | 2 | 26 |
| $`(-4,-1)`$ | 2 | 4 | $`(-2,1)`$ | 2 | 10 |
| $`(-3,-3)`$ | 2 | 6 | $`(-1,-1)`$ | 1 | 35 |
| $`(-3,-2)`$ | 2 | 16 | $`(-1,0)`$ | 2 | 34 |
| $`(-3,-1)`$ | 2 | 17 | $`(-1,1)`$ | 2 | 21 |
| $`(-3,0)`$ | 2 | 10 | $`(-1,2)`$ | 2 | 4 |
| $`(-2,-3)`$ | 1 | 9 | $`(0,1)`$ | 1 | 26 |
| $`(-2,-2)`$ | 2 | 27 | $`(0,2)`$ | 2 | 8 |

## References

- [G] W. Goddard, Mistilings with dominoes, *Discrete Mathematics* 137 (1995), 361–365.
- [GLT] A. Gyárfás, J. Lehel, Zs. Tuza, Clumsy packing of dominoes, *Discrete Mathematics* 71 (1988), 33–46.
- [WAU] S. Walzer, M. Axenovich, T. Ueckerdt, Packing polyominoes clumsily, *Computational Geometry* 47 (2014), 52–60. <https://doi.org/10.1016/j.comgeo.2013.08.011>.

These papers are quoted as in AMR-2026-044; we did not read them again for this report.

## Changes

- 2026-12-25 (version 1): first version.
- 2026-12-25 (version 2): Theorem 1(d) and Section 8 are new; the old Sections 8 to 11 are now Sections 9 to 12. The numbers of the earlier theorems and all earlier results are unchanged.
- 2026-12-25 (version 3): certificates with $`m=4`$ and 111 and 141 windows. The constant in Theorem 1(b) and Corollary 7 is $`54341/31250=1.738912`$ instead of $`28/17`$, and Theorem 1(b) has a second explicit bound. The comparison after Theorem 1(d), the table in Section 8 (last row) and the remark on the method in Section 10 are changed accordingly. The numbers of the theorems are unchanged.
