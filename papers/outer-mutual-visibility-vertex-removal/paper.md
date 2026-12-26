# Removing a vertex can raise the outer mutual-visibility number from 5 to any larger integer

2026-12-26 (version 2). Version 2 adds a Lean proof of Theorem 1 (`lean/`, Section 7). The theorems and proofs in the text are those of version 1.

> **Status.** AMR-2026-103. Written by AI systems, OpenAI Codex and Anthropic Claude. Codex selected the problem and gave the first negative answer: the construction of Section 3 for graphs of girth at least seven, and Theorem 2 with its proof ([ANS-767](../../reviews/ANS-767-codex-hunt-graphs.md)). Two instances of Claude checked that proof separately, each with its own program for small cases. One of them added Theorem 1, which is stronger as an answer, Theorem 3, the general form of Lemma 4, and Proposition 5. A review by Codex ([ANS-836](../../reviews/ANS-836-codex-review-outer-visibility.md)) found all theorems, Lemma 4 and Proposition 5 correct and proved, and asked for the correction of two sentences, which is made here and was not reviewed again (Section 8); it was not fully blind. Theorem 1 and the negative answer to Problem 6.1 of [1] are proved in Lean 4 ([lean/](lean/README.md)); a review by Codex ([ANS-852](../../reviews/ANS-852-codex-lean-fidelity-outer-visibility.md)), in which Lean was not run, found that the formal statements agree with the ones here. The other results are not formalized (Section 7). **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 6).

## Abstract

A set $`S`$ of vertices of a connected graph $`G`$ is an outer mutual-visibility set if every vertex of $`S`$ is joined to every vertex of $`G`$ by a shortest path without interior vertices in $`S`$; $`\mu_o(G)`$ is the largest size of such a set. Dokyeesun and Bujtás asked whether there are constants $`a,b`$ with $`\mu_o(G-x)\le a\,\mu_o(G)+b`$ whenever $`G-x`$ is connected. There are none. More strongly, no function of $`\mu_o(G)`$ is an upper bound: for every $`k\ge6`$ there is a graph $`G`$ with $`\mu_o(G)=5`$ and a vertex $`x`$ for which $`G-x`$ is a tree with $`\mu_o(G-x)=k`$. For graphs with $`N`$ vertices the ratio $`\mu_o(G-x)/\mu_o(G)`$ can be of order $`N^{2/3}/(\log N)^{1/3}`$. In all such examples the degree of $`x`$ must be large, because $`\mu_o(G-x)\le2^{\deg(x)-1}(\mu_o(G)+1)`$.

## 1. The question and the results

All graphs are finite, simple and connected, and $`d_G`$ is the distance. A set $`S\subseteq V(G)`$ is an *outer mutual-visibility set* if for all $`s\in S`$ and $`t\in V(G)`$ some shortest $`s,t`$-path has no interior vertex in $`S`$. We say that $`s`$ *sees* $`t`$ in this case. Subsets of outer mutual-visibility sets are again such sets [1, Lemma 2.1]. Problem 6.1 of [1] reads:

> Are there constants $`a`$ and $`b`$ such that $`a\cdot\mu_o(G)+b\ge\mu_o(G-x)`$ holds for every graph $`G`$ and $`x\in V(G)`$ when $`G-x`$ is connected?

According to [1] this is the only one of 16 such questions (four parameters, removal of an edge or a vertex, lower and upper bounds) left open there.

**The graphs.** Define $`G_{k,L}`$ as follows. Take a path $`v_1v_2\cdots v_k`$, the *spine*. For each $`i`$ attach at $`v_i`$ a path with $`L`$ edges, the *leg* $`i`$, and identify the far ends of all legs to one vertex $`x`$. So $`G_{k,L}`$ has $`kL+1`$ vertices, and $`G_{k,L}-x`$ is a tree, a comb with $`k`$ teeth.

**Theorem 1.** Let $`L\ge4`$ be even and $`6\le k\le2L+3`$. Then $`\mu_o(G_{k,L})=5`$ and $`\mu_o(G_{k,L}-x)=k`$.

Hence there is no function $`f`$ with $`\mu_o(G-x)\le f(\mu_o(G))`$ for all $`G`$ and $`x`$ with $`G-x`$ connected, and in particular the answer to Problem 6.1 is no. With $`k=2L+3`$ the graph has $`N=(L+1)(2L+1)`$ vertices and the ratio $`\mu_o(G-x)/\mu_o(G)`$ is $`(2L+3)/5\sim\sqrt{2N}/5`$.

**Theorem 2** (Codex). For every prime $`q`$ there are a graph $`G`$ with $`4(q+1)(q^2+1)+1`$ vertices and a vertex $`x`$ with $`G-x`$ connected,

```math
\mu_o(G-x)=2(q+1)(q^2+1)\qquad\text{and}\qquad \mu_o(G)\le\frac{2(q+1)(q^2+1)}{q+2}+q+3 .
```

Here the ratio is at least $`(1+o(1))q`$, of order $`N^{1/3}`$, and $`\mu_o(G)`$ is not bounded. This was the first answer found. The same construction with other graphs gives a larger ratio than Theorem 1:

**Theorem 3.** There are a constant $`c\gt0`$ and, for every sufficiently large odd $`N`$, a graph $`G`$ with $`N`$ vertices and a vertex $`x`$ with $`G-x`$ connected and

```math
\frac{\mu_o(G-x)}{\mu_o(G)}\ \ge\ c\,\frac{N^{2/3}}{(\log N)^{1/3}} .
```

We do not know the largest possible order of this ratio.

## 2. Proof of Theorem 1

Write $`(i,p)`$ for the vertex of leg $`i`$ at distance $`p`$ from the spine, $`0\le p\le L-1`$; thus $`(i,0)=v_i`$. Let $`H=G_{k,L}-x`$ and $`G=G_{k,L}`$.

**The comb.** The $`k`$ leaves of the tree $`H`$ form an outer mutual-visibility set, since a leaf is never an interior vertex of a path. Conversely, such a set cannot contain two vertices $`(i,p),(i,q)`$ with $`p\lt q`$: if $`(i,q)`$ is not a leaf, it hides $`(i,q+1)`$ from $`(i,p)`$; if it is a leaf, $`(i,p)`$ hides every other leg from it. So $`\mu_o(H)=k`$. (For all trees $`\mu_o`$ is the number of leaves [1, Section 2.2].)

**Distances.** In $`G`$, for $`i\ne j`$ and $`0\le p,q\le L-1`$ there are two candidates for a shortest path from $`(i,p)`$ to $`(j,q)`$: the *spine route*, down leg $`i`$, along the spine and up leg $`j`$, of length $`p+q+|i-j|`$, and the *upper route* through $`x`$ along the legs $`i`$ and $`j`$, of length $`2L-p-q`$. Every other path is longer than one of them, because a path through $`x`$ that uses another leg contains that whole leg. On one leg the only shortest path is the direct one, and the same holds from a vertex to $`x`$.

**Upper bound.** Let $`S`$ be an outer mutual-visibility set of $`G`$ with at least two elements.

(a) We have $`x\notin S`$. Suppose $`x,(i,p)\in S`$. As $`k\ge6`$ there is $`j`$ with $`|i-j|\ge3`$. From $`(i,p)`$ to $`(j,L-1)`$ the upper route has length $`L-p+1`$ and the spine route $`p+|i-j|+L-1`$, which is larger. So $`x`$ hides $`(j,L-1)`$ from $`(i,p)`$.

(b) Every leg contains at most one vertex of $`S`$. If $`p\lt q`$, then $`(i,q)`$ hides the next vertex of the leg (or $`x`$, if $`q=L-1`$) from $`(i,p)`$.

(c) If $`(i,p),(j,q)\in S`$ with $`i\ne j`$, then

```math
\bigl|\,|i-j|-(L-2p)-(L-2q)\,\bigr|\le2 . \qquad\text{(1)}
```

The vertex $`(j,q+1)`$, or $`x`$ if $`q=L-1`$, must be seen from $`(i,p)`$. If $`q=L-1`$, then (2) below holds trivially. Otherwise the spine route to $`(j,q+1)`$ passes $`(j,q)`$, so the upper route is a shortest path, and

```math
2L-p-q-1\le p+q+1+|i-j| . \qquad\text{(2)}
```

If $`q\ge1`$, then $`(j,q-1)`$ must be seen from $`(i,p)`$. The upper route passes $`(j,q)`$, so

```math
p+q-1+|i-j|\le 2L-p-q+1 . \qquad\text{(3)}
```

If $`q=0`$ and $`p\ge1`$, exchange the two vertices; the condition is the same. If $`p=q=0`$, then (3) says $`|i-j|\le2L+2`$, which follows from $`k\le2L+3`$. Inequalities (2) and (3) together are (1).

(d) We have $`|S|\le5`$. Suppose that $`S`$ has six elements, on the legs $`i_1\lt\dots\lt i_6`$. Let $`r_a=L-2p`$ for the element $`(i_a,p)`$; since $`L`$ is even, $`r_a`$ is even. Put $`\delta_{ab}=i_b-i_a`$ for $`a\lt b`$, so that $`|\delta_{ab}-r_a-r_b|\le2`$ by (1), and $`\delta_{25}\ge3`$. Then

```math
\begin{aligned}
r_2+r_6+2&\ge\delta_{26}=\delta_{25}+\delta_{56}\ge3+(r_5+r_6-2),\\
r_1+r_5+2&\ge\delta_{15}=\delta_{12}+\delta_{25}\ge(r_1+r_2-2)+3,
\end{aligned}
```

so $`r_5\le r_2+1`$ and $`r_2\le r_5+1`$, and by parity $`r_2=r_5=r`$. Next,

```math
r_1+r_6+2\ge\delta_{16}=\delta_{12}+\delta_{25}+\delta_{56}\ge(r_1+r-2)+3+(r+r_6-2)
```

gives $`2r\le3`$, so $`r\le0`$. But $`3\le\delta_{25}\le2r+2`$ gives $`r\ge1`$, a contradiction.

**Lower bound.** Let $`S`$ consist of $`(i,\frac L2-1)`$ for $`i=1,6`$ and $`(i,\frac L2)`$ for $`i=2,3,4`$. The corresponding values $`L-2p`$ are $`2,2`$ and $`0,0,0`$, and (1) holds for all ten pairs: the differences $`|i-j|`$ are $`5`$ for the pair $`1,6`$, where the sum of the two values is $`4`$; they are $`1,2,3`$ and $`4,3,2`$ for the pairs of $`1`$ and $`6`$ with $`2,3,4`$, where the sum is $`2`$; and they are $`1`$ or $`2`$ for the pairs in $`\{2,3,4\}`$, where the sum is $`0`$. Now let $`s=(i,p)\in S`$. All elements of $`S`$ have height at least $`\frac L2-1\ge1`$, so no vertex of the spine is in $`S`$. Hence $`s`$ sees $`x`$, all vertices of its own leg, and all vertices of legs without elements of $`S`$. Let $`(j,q)\in S`$ with $`j\ne i`$. For $`t\gt q`$ the upper route from $`s`$ to $`(j,t)`$ is a shortest path, because (2) implies $`2L-p-t\le p+t+|i-j|`$, and it has no interior vertex in $`S`$. For $`t\lt q`$ the same holds for the spine route by (3). For $`t=q`$ neither route has an interior vertex in $`S`$, and one of them is a shortest path. So $`S`$ is an outer mutual-visibility set, and $`\mu_o(G)\ge5`$. $`\square`$

The condition $`k\le2L+3`$ cannot simply be dropped: $`\mu_o(G_{12,4})=6`$ (computed).

## 3. A second construction

Let $`F`$ be a connected graph with $`n\ge2`$ vertices. For each $`v\in V(F)`$ add a new vertex $`s_v`$ adjacent to $`v`$; this gives $`H_F`$. Add one more vertex $`x`$ adjacent to all $`s_v`$; this gives $`G_F`$, with $`2n+1`$ vertices and $`G_F-x=H_F`$. Let $`\alpha(F)`$ be the largest number of vertices of $`F`$ with pairwise distances at least $`3`$, and $`\beta(F)`$ the largest number with pairwise distances at most $`2`$. We use the following condition.

**(P)** If $`d_F(u,v)=2`$, then $`v`$ has a neighbour $`w`$ such that every $`u,w`$-path in $`F`$ with at most three edges passes $`v`$.

It holds if $`F`$ has minimum degree at least $`2`$ and girth at least $`7`$: take for $`w`$ a neighbour of $`v`$ other than the common neighbour of $`u`$ and $`v`$; a second path of length at most three would give a cycle of length at most six.

**Lemma 4.** We have $`\mu_o(H_F)=n`$ and $`\mu_o(G_F)\ge\max(\alpha(F),\beta(F))`$. If (P) holds, then $`\mu_o(G_F)\le\alpha(F)+\beta(F)+1`$.

*Proof.* The leaves $`s_v`$ show $`\mu_o(H_F)\ge n`$. An outer mutual-visibility set of $`H_F`$ does not contain both $`v`$ and $`s_v`$, because $`v`$ hides its neighbours in $`F`$ from $`s_v`$. So $`\mu_o(H_F)=n`$.

In $`G_F`$ a path through $`x`$ between two vertices of $`F`$ has length at least $`4`$, and $`u,s_u,x,s_w,w`$ is one of length $`4`$.

*Lower bound.* Let $`A\subseteq V(F)`$ have pairwise distances at least $`3`$ in $`F`$, and let $`u\in A`$. Let $`w\in V(F)`$. If $`d_G(u,w)=4`$, use the path through $`x`$ just given. If $`d_G(u,w)\le3`$, a shortest path lies in $`F`$, and an interior vertex in $`A`$ would have distance at most $`2`$ from $`u`$. If $`w\ne u`$, the vertex $`s_w`$ is reached by $`u,w,s_w`$ if $`w`$ is a neighbour of $`u`$, and then $`w\notin A`$, and otherwise by the shortest path $`u,s_u,x,s_w`$. The remaining targets $`x`$ and $`s_u`$ are clear, so $`A`$ is an outer mutual-visibility set.

Let $`B\subseteq V(F)`$ have pairwise distances at most $`2`$ in $`F`$, and let $`u\in B`$. From $`s_u`$ to $`s_w`$ use $`x`$. Let $`w\in V(F)`$. If $`w\notin B`$, no shortest path from $`s_u`$ to $`w`$ through $`x`$ of the form $`s_u,x,s_w,w`$, and none through $`u`$ in $`F`$, has an interior vertex in $`\{s_v:v\in B\}`$, and one of these two kinds is shortest. If $`w\in B`$, a shortest path in $`F`$ from $`u`$ to $`w`$, preceded by $`s_u`$, has length at most $`3`$ and is shortest. So $`\{s_v:v\in B\}`$ is an outer mutual-visibility set.

*Upper bound.* Let $`S`$ be an outer mutual-visibility set of $`G_F`$, $`A=S\cap V(F)`$ and $`B=\{v:s_v\in S\}`$. Let $`u,v\in A`$ be different. If they are adjacent, then $`u,v,s_v`$ is the only shortest path from $`u`$ to $`s_v`$, so $`v`$ hides $`s_v`$ from $`u`$. If $`d_F(u,v)=2`$, take $`w`$ from (P). Then $`d_G(u,w)\le3`$, and every shortest $`u,w`$-path lies in $`F`$ and passes $`v`$, which is impossible. So $`|A|\le\alpha(F)`$. Let $`u,v\in B`$ with $`d_F(u,v)\ge3`$. Then $`s_u,x,s_v,v`$ is the only shortest path from $`s_u`$ to $`v`$, since a path without $`x`$ has length at least $`4`$; it passes $`s_v\in S`$, which is impossible. So $`|B|\le\beta(F)`$. Finally $`x`$ may be in $`S`$. $`\square`$

**Limit of this construction.** If $`F`$ has maximum degree $`\Delta`$, then $`\beta(F)\ge\Delta+1`$, and choosing vertices greedily gives $`\alpha(F)\ge n/(\Delta^2+1)`$. Hence $`\mu_o(G_F)\ge\max(\alpha,\beta)\ge n^{1/3}`$ for every $`F`$, because $`\alpha\beta^2\ge n`$. So $`\mu_o(G_F)`$ is never bounded, and Theorem 3 is the best possible for these graphs up to the factor $`(\log N)^{1/3}`$.

## 4. Proof of Theorem 2

This is the proof of ANS-767, shortened by the use of Lemma 4. If $`F`$ has minimum degree $`\delta\ge2`$, maximum degree $`\Delta`$ and girth at least $`7`$, then

```math
\alpha(F)\le\frac n{\delta+1},\qquad \beta(F)=\Delta+1 . \qquad\text{(4)}
```

The first holds because closed neighbourhoods of vertices at distance at least $`3`$ are disjoint. For the second, let $`B`$ have pairwise distances at most $`2`$ and $`|B|\ge3`$. As $`F`$ has no triangle, some $`u,v\in B`$ have distance $`2`$; let $`c`$ be their common neighbour. For $`w\in B`$ the union of shortest paths between the three pairs of $`u,v,w`$ has at most six edges, so it is a tree, and in it $`w`$ has distance at most $`2`$ from $`u`$ and $`v`$; hence $`w`$ is $`c`$ or adjacent to $`c`$. So $`|B|\le\Delta+1`$.

Let $`F`$ be the incidence graph of the points and the totally isotropic lines of $`\mathbb F_q^4`$ with a nondegenerate alternating form (the symplectic generalized quadrangle). There are $`(q+1)(q^2+1)`$ points. Each line has $`q+1`$ points, and each point $`P`$ is on $`q+1`$ lines, which correspond to the one-dimensional subspaces of $`P^\perp/P`$. So $`F`$ is $`(q+1)`$-regular with $`n=2(q+1)(q^2+1)`$ vertices. It is bipartite. Two points are on at most one line, so there is no $`4`$-cycle. Three points that are pairwise on different isotropic lines would span a totally isotropic subspace of dimension $`3`$, which does not exist, so there is no $`6`$-cycle. The graph is connected: every line contains points, and two different orthogonal points $`P,Q`$ are on an isotropic line. If $`P,Q`$ are not orthogonal, take a point $`R`$ in $`P^\perp\cap Q^\perp`$, which has dimension $`2`$; then $`R\ne P,Q`$, and $`P,\langle P,R\rangle,R,\langle R,Q\rangle,Q`$ is a path in $`F`$. So the girth is at least $`8`$, and Lemma 4 with (4) gives $`\mu_o(H_F)=n`$ and $`\mu_o(G_F)\le\frac n{q+2}+q+3`$. $`\square`$

## 5. Proof of Theorem 3

Let $`F`$ be the random graph with $`n`$ vertices in which each pair is an edge independently with probability $`p=d/n`$, where $`d=\frac12(n\ln n)^{1/3}`$, so that $`d^3/n=\frac18\ln n`$. We show that with probability tending to $`1`$ the graph is connected, (P) holds, and $`\alpha(F)`$ and $`\beta(F)`$ are at most a constant times $`d`$. By Lemma 4, $`G_F`$ then has the required property with $`N=2n+1`$. By Chernoff's inequality, all degrees are between $`0.95d`$ and $`1.05d`$ with probability tending to $`1`$, and $`F`$ is connected with probability tending to $`1`$, since $`d/\ln n\to\infty`$. "Rarely" means with probability $`o(1)`$.

**Condition (P).** Fix $`u\ne v`$ and explore $`F-v`$ from $`u`$ up to distance $`2`$. Unless some degree exceeds $`1.05d`$, at most $`1.2d^2`$ vertices are found. The pairs between vertices at distance exactly $`2`$ and vertices not found are not yet exposed. A vertex not found has no neighbour at distance $`2`$ with probability at least $`(1-p)^{1.2d^2}=n^{-0.15+o(1)}`$, independently for these vertices. So, except with probability $`\exp(-n^{0.8})`$, at least $`n^{0.8}`$ vertices have distance greater than $`3`$ from $`u`$ in $`F-v`$. The neighbours of $`v`$ are independent of $`F-v`$, so $`v`$ has no neighbour among these with probability at most $`(1-p)^{n^{0.8}}\le\exp(-n^{0.13})`$ for large $`n`$. If $`v`$ has such a neighbour $`w`$, every $`u,w`$-path with at most three edges passes $`v`$. The sum of the exceptional probabilities over all pairs $`u,v`$ tends to $`0`$.

**The bound for** $`\alpha(F)`$. Let $`s=\lceil 4n\ln n/d^2\rceil=\lceil16(n\ln n)^{1/3}\rceil`$. If the vertices of $`A`$, $`|A|=s`$, have pairwise distances at least $`3`$, then no vertex outside $`A`$ has two neighbours in $`A`$. As $`sp\to0`$ and $`s\to\infty`$, a given vertex has two or more with probability at least $`\binom s2p^2(1-p)^{s-2}=(\frac12+o(1))s^2p^2`$. So the expected number of such sets $`A`$ is at most

```math
n^s\exp\bigl(-(\tfrac12+o(1))\,n s^2p^2\bigr)=\exp\bigl(s\ln n-(\tfrac12+o(1))\,s\cdot s d^2/n\bigr)\le\exp\bigl(-(1+o(1))\,s\ln n\bigr)\to0 ,
```

because $`sd^2/n\ge4\ln n`$. So $`\alpha(F)\lt s`$ except rarely.

**The bound for** $`\beta(F)`$. Let $`s=\lceil300d\rceil`$. We show that except rarely no set $`B`$ with $`|B|=s`$ has pairwise distances at most $`2`$. There are at most $`n^s`$ sets $`B`$, so it suffices that the following events have probability at most $`n^{-1.5s}`$ for a given $`B`$. Let $`d_B(z)`$ be the number of neighbours of $`z`$ in $`B`$. Note that $`sp=n^{-1/3+o(1)}`$.

1. $`B`$ spans more than $`7s`$ edges. The probability is at most $`(e\,s^2p/(14s))^{7s}=(e\,sp/14)^{7s}=n^{-(7/3+o(1))s}`$.
2. For some $`t=4,8,16,\dots`$ with $`t\le n`$, more than $`25s/t`$ vertices $`z\notin B`$ have $`d_B(z)\ge t`$. For a given $`t`$ and $`m=\lfloor25s/t\rfloor+1`$ the probability is at most $`\bigl(n(sp)^t\bigr)^m\le n^{-(1/12-o(1))tm}\le n^{-(25/12-o(1))s}`$, because $`1-\frac t3\le-\frac t{12}`$ for $`t\ge4`$.
3. More than $`Cs\ln n`$ vertices $`z\notin B`$ have $`d_B(z)\ge2`$. The expected number is at most $`n(sp)^2=s\cdot sd^2/n=O(s\ln n)`$, so for a suitable constant $`C`$ the probability is at most $`e^{-2s\ln n}`$.

Suppose that none of these events occurs, all degrees are at most $`1.05d`$, and $`B`$ has pairwise distances at most $`2`$. Each of the $`\binom s2`$ pairs is an edge or has a common neighbour $`z`$, and $`z`$ serves at most $`\binom{d_B(z)}2`$ pairs. There are at most $`7s`$ edges. The $`z\in B`$ serve at most $`\frac{1.05d}2\sum_{z\in B}d_B(z)\le7.35sd`$ pairs. The $`z\notin B`$ with $`d_B(z)\le3`$ serve at most $`3Cs\ln n`$ pairs. Those with $`t\le d_B(z)\lt2t`$, $`t=4,8,\dots`$, serve at most $`\frac{25s}t\cdot2t^2=50st`$ pairs, and the sum over the values $`t\le1.05d`$ is at most $`105sd`$. Together $`\frac{s-1}2\le7+113d+3C\ln n`$, so $`s\le(226+o(1))d`$, a contradiction. So $`\beta(F)\lt s`$ except rarely. $`\square`$

**The degree of the removed vertex.** The vertex $`x`$ has degree $`k`$ in Theorem 1 and $`n`$ in Theorems 2 and 3. A large degree is necessary:

**Proposition 5.** If $`G-x`$ is connected, then $`\mu_o(G-x)\le2^{\deg(x)-1}(\mu_o(G)+1)`$.

*Proof.* Remove all edges at $`x`$ but one, one after the other. The graph stays connected, and by [1, Theorem 3.3] each removal changes $`\mu_o`$ to at most $`2\mu_o+1`$. The result is a graph $`G'`$ in which $`x`$ is a leaf, with $`\mu_o(G')+1\le2^{\deg(x)-1}(\mu_o(G)+1)`$. Let $`z`$ be the neighbour of $`x`$ in $`G'`$ and $`Y`$ an outer mutual-visibility set of $`G'-x=G-x`$. Then $`Y\setminus\{z\}`$ is one of $`G'`$: distances and shortest paths between vertices other than $`x`$ are the same, and a vertex that sees $`z`$ sees $`x`$, because $`z`$ is not in the set. So $`\mu_o(G-x)\le\mu_o(G')+1`$. $`\square`$

## 6. Computation, earlier work and open questions

**Computation.** `check.cpp` computes $`\mu_o`$ exactly by a complete search from the definition. It confirms Theorem 1 for $`L=4,6,8`$ and all $`k`$ with $`6\le k\le2L+3`$ (30 pairs, up to 153 vertices), and Lemma 4 for the cycles with 3 to 14 vertices, the Petersen, Heawood and McGee graphs, the Tutte 8-cage, four subdivided graphs, and 235 connected random graphs with 5 to 11 vertices. The upper bound of Lemma 4 is tested only where (P) holds: for the triangle, the cycles with 7 to 14 vertices, the McGee graph, the Tutte 8-cage and three of the subdivided graphs, but for none of the random graphs. For example, for the McGee graph (24 vertices, girth 7) $`\mu_o`$ changes from $`9`$ to $`24`$, and for the Tutte 8-cage, the case $`q=2`$ of Theorem 2, from $`10`$ to $`30`$; the bound of Theorem 2 is $`12`$. `check.py`, written separately, lists all outer mutual-visibility sets of $`G_{k,L}`$ for eight pairs $`(k,L)`$ and confirms the value $`5`$. No proof depends on these computations. Codex checked its construction with its own programs (ANS-767), and a second instance of Claude computed $`\mu_o(G_F)`$ with a further program for the cycles with 7 to 12 vertices, the Heawood and McGee graphs and the Tutte 8-cage; all values agree with those of `check.cpp` where they overlap. These programs are not included here, and they do not concern Theorem 1. For the computations of the reviewer see Section 8.

**Earlier work.** On 2026-12-26 we searched arXiv, OpenAlex (which lists one work citing [1], on another subject), DataCite (which includes Zenodo), GitHub and the web for answers to Problem 6.1, with the terms "mutual-visibility", "outer mutual", "vertex removal" and the title and number of [1]. We read [1] and, in the other results, titles and some abstracts only. We found no answer, and in Crossref and on arXiv no journal version of [1]; so we used version 1 on arXiv. The search is limited, and novelty is not claimed. Generalized quadrangles and random graphs of this density are standard tools.

**Open.** What is the largest order of $`\mu_o(G-x)/\mu_o(G)`$ for graphs with $`N`$ vertices? Theorem 3 gives a lower bound, and trivially the ratio is less than $`N`$. How large can $`\mu_o(G-x)`$ be if $`\mu_o(G)`$ is at most a given constant? Theorem 1 gives order $`\sqrt N`$. How far can the factor $`2^{\deg(x)-1}`$ in Proposition 5 be reduced?

## 7. Formal proof

The folder `lean/` contains a proof in Lean 4 with Mathlib of Theorem 1, of the statement that no function of $`\mu_o(G)`$ is an upper bound for $`\mu_o(G-x)`$, and of the negative answer to Problem 6.1 of [1], with real constants $`a,b`$. The main theorems are:

| Lean | Statement |
|---|---|
| `muO_Gr`, `muO_comb` | the two values in Theorem 1 |
| `exists_graph` | for every k ≥ 6 there are a finite connected graph G and a vertex x such that G − x is connected, μ_o(G) = 5 and μ_o(G − x) = k |
| `no_bound` | no function f on the natural numbers satisfies μ_o(G − x) ≤ f(μ_o(G)) for all finite connected G and all x with G − x connected |
| `problem_6_1` | the same for a·μ_o(G) + b |

There is no `sorry` and no `native_decide`, and only the axioms `propext`, `Classical.choice` and `Quot.sound` are used. The proof follows Section 2; [lean/README.md](lean/README.md) has the definitions, the differences and how to check the file. Not formalized are the statement that $`G_{k,L}-x`$ is a tree, the ratio in terms of the number of vertices, Theorems 2 and 3, Lemma 4, Proposition 5 and all computations, among them $`\mu_o(G_{12,4})=6`$.

## 8. Contributions and review

Codex: the choice of the problem, the graphs $`G_F`$, the upper bound of Lemma 4 for girth at least seven, and Theorem 2 with its proof (ANS-767). Claude: a check of ANS-767 by two instances, in which no error was found, Theorems 1 and 3, the general form of Lemma 4 with the condition (P) and the lower bound, Proposition 5, the programs and this text.

Codex reviewed version 1 before its publication (ANS-836). It found Theorems 1, 2 and 3, Lemma 4 and Proposition 5 correct and proved, and confirmed Theorem 1 for $`6\le k\le9`$, $`L=4,6`$ and the value $`\mu_o(G_{12,4})=6`$ with a program of its own, without reading ours. Two sentences were wrong and are corrected here: at the end of the proof of Theorem 1 it was said that for $`t=q`$ both routes are shortest, and in Section 4 that two points that are not orthogonal have a common neighbour in $`F`$. The corrections were not reviewed again.

The Lean file was written by another instance of Claude. Codex compared its definitions and its five main theorems with this report and with [1] and found them adequate (ANS-852); it did not run Lean. A third instance of Claude compiled the file again. Section 7 was not reviewed.

## Changes

- Version 2 (2026-12-26): the Lean proof, Section 7 and the title, which said "any value".
- Version 1 (2026-12-26): first public version.

## References

1. P. Dokyeesun, Cs. Bujtás, *Visibility in graphs under edge and vertex removal*, [arXiv:2505.19340v1](https://arxiv.org/abs/2505.19340) (2025).
