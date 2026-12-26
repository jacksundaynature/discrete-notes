# Packing chromatic and Grundy packing chromatic numbers of well-covered trees

2026-12-26 (version 2). Version 2 adds Lean 4 proofs of Theorem 1 (b), Theorem 2, the part of Corollary 3 on trees, Proposition 4, Lemma 7, Theorem 8 and the answer to the question on well-covered graphs (`lean/`); the statements and proofs in this text are unchanged.

> **Status.** AMR-2026-096. Written by AI systems. The counterexample from which this work started, the corona of the path with three vertices, was found by OpenAI Codex ([ANS-755](../../reviews/ANS-755-codex-attack-packing.md)). The other results and this text are by Anthropic Claude, except Proposition 11. Codex reviewed an earlier version ([ANS-809](../../reviews/ANS-809-codex-review-grundy-packing.md)) and found all its proofs correct. Theorem 8 and Lemma 9 were added afterwards; Codex reviewed them in a second report ([ANS-832](../../reviews/ANS-832-codex-confirm-attack-grundy-corona.md)) and found them correct, with one wording to be made precise, which was done. Proposition 11 is by Codex, from the same report, and was checked by Claude. Proposition 10 was not reviewed by another system. The following have a Lean proof (folder [lean/](lean/README.md)): Theorem 1 (b), which contains (a) as the case $`m=2`$; Theorem 2; the part of Corollary 3 on trees; Proposition 4; Lemma 7; Theorem 8; and the negative answer to the second question of Problem 6.3. Another instance of Claude compiled the file again, and Codex reviewed the fidelity of its statements ([ANS-997](../../reviews/ANS-997-codex-lean-fidelity-096.md), [ANS-1005](../../reviews/ANS-1005-codex-lean-fidelity-096b.md), [ANS-1010](../../reviews/ANS-1010-codex-lean-fidelity-096c.md)). The part of Corollary 3 on forests, Lemma 9 as a separate statement, Propositions 10 and 11, the diameter 4 in the abstract and the computations are not formalized. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## Abstract

The Grundy packing chromatic number $`\Gamma_\rho(G)`$ is the largest number of colors that the greedy algorithm for packing colorings can use on $`G`$. It is at least the packing chromatic number $`\chi_\rho(G)`$. Gözüpek and Peterin asked for which graphs the two are equal, and in particular whether they are equal for all well-covered graphs. They are not. We show that the difference is unbounded even for well-covered trees of diameter 4 with $`\chi_\rho=3`$. Among the well-covered trees, equality holds only for the paths with 1, 2 and 4 vertices. This follows from a theorem on coronas: if $`H`$ is a tree with at least three vertices and $`G`$ is $`H`$ with one leaf attached to each vertex, then $`\Gamma_\rho(G)\gt\chi_\rho(G)`$. The same inequality holds for every connected graph $`H`$ that is not complete and has radius at most 6 or at most 14 vertices. For complete $`H`$ the two numbers are equal.

## 1 Definitions and results

Graphs are finite and simple; $`d(u,v)`$ is the distance. A *packing coloring* is a map $`c:V(G)\to\{1,2,\dots\}`$ such that $`c(u)=c(v)=i`$ and $`u\ne v`$ imply $`d(u,v)\gt i`$. The least possible largest color is $`\chi_\rho(G)`$. The *greedy algorithm* takes the vertices in some order and gives each one the least color $`i`$ such that no earlier vertex of color $`i`$ is at distance at most $`i`$. The largest color that it can produce, over all orders, is $`\Gamma_\rho(G)`$ [GP]. Clearly $`\chi_\rho(G)\le\Gamma_\rho(G)`$.

A graph is *well-covered* if all its maximal independent sets have the same size. The *corona* $`H\circ K_1`$ has a new leaf $`v'`$ attached to each vertex $`v`$ of $`H`$. Every corona is well-covered: a maximal independent set contains exactly one of $`v,v'`$ for each $`v`$.

Problem 6.3 of [GP] reads: "Describe all graphs for which $`\Gamma_\rho(G)=\chi_\rho(G)`$ holds. In particular, does this equality hold for all well-covered graphs?" Corollary 6.2 there says yes for diameter 2.

**Theorem 1.** *(a) (Codex) For the path $`P_3`$ we have $`\chi_\rho(P_3\circ K_1)=3`$ and $`\Gamma_\rho(P_3\circ K_1)=4`$.*

*(b) For the star $`K_{1,m}`$ with $`m\ge2`$ we have $`\chi_\rho(K_{1,m}\circ K_1)=3`$ and $`\Gamma_\rho(K_{1,m}\circ K_1)=m+2`$. So $`\Gamma_\rho-\chi_\rho`$ is unbounded on well-covered trees.*

The value $`\chi_\rho(K_{1,m}\circ K_1)=3`$ in (b) is already stated in [TG, proof of Corollary 1].

**Theorem 2.** *If $`H`$ is a tree with at least three vertices, then $`\Gamma_\rho(H\circ K_1)\gt\chi_\rho(H\circ K_1)`$.*

**Corollary 3.** *A well-covered tree $`G`$ has $`\Gamma_\rho(G)=\chi_\rho(G)`$ if and only if $`G`$ is a path with 1, 2 or 4 vertices. A well-covered forest has equality if and only if all its components are such paths.*

**Proposition 4.** *Let $`H`$ be a graph with $`n\ge2`$ vertices. If $`H`$ is complete, then $`\chi_\rho(H\circ K_1)=\Gamma_\rho(H\circ K_1)=n+1`$. If $`H`$ has diameter 2, then $`\chi_\rho(H\circ K_1)\le n\lt n+1=\Gamma_\rho(H\circ K_1)`$.*

The *eccentricity* of a vertex is its largest distance to another vertex, and the *radius* of a connected graph is its least eccentricity.

**Theorem 8.** *Let $`H`$ be a connected graph that is not complete. If the radius of $`H`$ is at most 6, then $`\Gamma_\rho(H\circ K_1)\gt\chi_\rho(H\circ K_1)`$. In particular, this holds if $`H`$ has at most 13 vertices.*

We do not know whether this is true for all connected graphs that are not complete. Proposition 10 in Section 5 gives another sufficient condition, which does not depend on the radius, and Proposition 11 treats cycles and graphs with 14 vertices.

## 2 Preparations

**A monotone bound.** If some order of some vertices of $`G`$ makes the greedy algorithm use the color $`k`$, then $`\Gamma_\rho(G)\ge k`$: put the other vertices afterwards. So it suffices to describe the beginning of an order.

**Distances.** In $`G=H\circ K_1`$ we have $`d(u,v')=d(u,v)+1`$ and $`d(u',v')=d(u,v)+2`$ for $`u\ne v`$ in $`H`$, and distances between vertices of $`H`$ are the same in $`G`$ and $`H`$.

**The start of the order.** We always let the order start with all leaves $`v'`$, $`v\in V(H)`$. They get the color 1. Then no vertex of $`H`$ gets the color 1, and the algorithm colors $`H`$ greedily with the colors $`2,3,\dots`$.

**An upper bound for $`\Gamma_\rho`$.** The vertices of color 1 form a maximal independent set, and no color below the largest one is unused. So $`\Gamma_\rho(G)\le|V(G)|-|V(H)|+1=|V(H)|+1`$ for $`G=H\circ K_1`$.

**Proof of Theorem 1.** Part (a) is the case $`m=2`$ of (b). Let $`z`$ be the center and $`u_1,\dots,u_m`$ the leaves of the star. Color $`u_1,\dots,u_m`$ and $`z'`$ with 1, $`z`$ with 2 and $`u_1',\dots,u_m'`$ with 3; the last ones have mutual distance 4. So $`\chi_\rho\le3`$. Two colors do not suffice: on the path $`u_1',u_1,z,z'`$ the colors 1 and 2 would alternate, and two vertices at distance 2 would have color 2. After the leaves of the corona, the $`m+1`$ vertices of $`H`$ have mutual distances at most 2 and get the different colors $`2,\dots,m+2`$. By the upper bound, $`\Gamma_\rho=m+2`$. ∎

**Proof of Proposition 4.** If $`H`$ has diameter at most 2, the start of the order gives $`n`$ different colors $`2,\dots,n+1`$ on $`H`$, so $`\Gamma_\rho=n+1`$.

Let $`H`$ be complete, and suppose that a packing coloring uses only colors up to $`n`$. The $`n`$ vertices of $`H`$ are mutually adjacent, so each color $`1,\dots,n`$ occurs on exactly one of them. Let $`v`$ be the one with color 1. Then $`v'`$ has a color $`j\ge2`$, and the vertex of $`H`$ with color $`j`$ is at distance 2 from $`v'`$, a contradiction.

Let $`H`$ have diameter 2, and let $`p,q`$ be nonadjacent vertices of $`H`$. Color $`p`$, $`q`$ and the leaves $`v'`$ with $`v\ne p,q`$ with 1. Color $`p'`$ and $`q'`$, which have distance 4, with 3. Color the other $`n-2`$ vertices of $`H`$ with the first $`n-2`$ of the colors $`2,4,5,\dots`$. The largest color is at most $`n`$. ∎

## 3 A quantity for one side of the tree

Let $`H`$ be a tree with at least three vertices that is not a star, and let $`A,B`$ be its two color classes as a bipartite graph. If $`H`$ is a star, Theorem 2 follows from Theorem 1. Distances inside $`A`$ and inside $`B`$ are even, those between $`A`$ and $`B`$ are odd.

For $`k\in\{2,4,5,6,\dots\}`$ put $`S_k=\{2\}\cup\{4,5,\dots,k\}`$; so the color 3 is missing. For $`X\subseteq A`$ let $`L(X)`$ be the least $`k`$ for which $`X`$ has a coloring with colors in $`S_k`$ such that different vertices of the same color $`i`$ have distance larger than $`i`$ in $`H`$. Clearly $`L(X)\le L(Y)`$ if $`X\subseteq Y`$.

**Lemma 5.** *$`\chi_\rho(H\circ K_1)\le\max\{3,L(A)\}`$.*

*Proof.* Color $`A`$ with colors in $`S_{L(A)}`$ as in the definition. Color all of $`B`$ and all $`a'`$, $`a\in A`$, with 1, and all $`b'`$, $`b\in B`$, with 3. The set of color 1 is independent. Two vertices $`b_1',b_2'`$ have distance $`d(b_1,b_2)+2\ge4`$. The color 3 is not used on $`A`$. ∎

Put $`q=L(A)`$. If $`q=2`$, then $`\chi_\rho\le3`$. A vertex of degree at least 2 in $`H`$ and two of its neighbors get three different colors after the start of the order, so $`\Gamma_\rho\ge4`$, and Theorem 2 holds. From now on $`q\ge4`$. We show $`\Gamma_\rho\ge q+1`$.

**A critical set.** Let $`R\subseteq A`$ be minimal with $`L(R)=q`$, and let $`k`$ be the element of $`S_q`$ before $`q`$. For each $`a\in R`$ the set $`R\setminus\{a\}`$ has a coloring $`c`$ with colors in $`S_k`$. By $`X_i`$ we denote its set of vertices of color $`i`$. We can take $`c`$ *greedy*: each vertex of color $`i`$ has, for every $`l\in S_k`$ with $`l\lt i`$, a vertex of $`X_l`$ at distance at most $`l`$. (Recolor the vertices in the order of their colors, each with the least possible color of $`S_k`$. No color increases: when a vertex of color $`i`$ is recolored, the earlier vertices that now have the color $`i`$ had it before, because colors of earlier vertices were at most $`i`$ and did not increase.) As $`L(R)=q`$, the vertex $`a`$ cannot be added to a class:

```math
\text{for each }l\in S_k\text{ there is }y\in X_l\text{ with }d(a,y)\le l.\qquad\text{(1)}
```

This holds for every coloring of $`R\setminus\{a\}`$ with colors in $`S_k`$.

**Wasting the color 3.** Let $`N`$ be the set of the vertices of $`B`$ that have a neighbor in $`X_2`$. Let $`P\subseteq N`$ be a maximal set with mutual distances at least 4. The order

> all leaves $`v'`$; $`X_2`$; $`P`$; $`X_4`$, $`X_5`$, …, $`X_k`$; $`a`$

is the *standard order* for $`c`$ and $`P`$.

**Lemma 6.** *In the standard order, $`P`$ gets the color 3, every vertex of $`X_i`$ gets the color $`i`$, and $`a`$ gets the color $`q`$. Every vertex of $`N\setminus P`$ has a vertex of $`P`$ at distance 2 and one of $`X_2`$ at distance 1.*

*Proof.* The second statement holds because $`P`$ is maximal and distances in $`B`$ are even. The vertices of $`X_2`$ have mutual distances at least 4 and get 2. The vertices of $`P`$ are adjacent to $`X_2`$ and have mutual distances at least 4, so they get 3. Let $`r\in X_i`$ with $`i\ge4`$, or $`r=a`$. There is $`y\in X_2`$ with $`d(r,y)\le2`$, because $`c`$ is greedy or by (1). So $`d(r,y)=2`$, and the common neighbor of $`r`$ and $`y`$ is in $`N`$. It is in $`P`$ or at distance 2 from $`P`$, so $`r`$ is at distance at most 3 from $`P`$. Hence $`r`$ gets neither 2 nor 3. The rest follows because $`c`$ is greedy and from (1), as $`q`$ is the element of $`S_q`$ after $`k`$. ∎

It remains to find a vertex that can follow the standard order and gets the color $`q+1`$.

## 4 Proof of Theorem 2

Let $`T`$ be the subtree of $`H`$ spanned by $`R`$, that is, the union of all paths between vertices of $`R`$. Since $`q\ge4`$, $`R`$ has at least two vertices. The leaves of $`T`$ are in $`R`$. Let $`a`$ be an end of a longest path of $`T`$, and let $`b\in B`$ be its neighbor in $`T`$. Every path from $`a`$ to another vertex of $`R`$ goes through $`b`$, so

```math
d(b,y)=d(a,y)-1\qquad\text{for all }y\in R\setminus\{a\}.\qquad\text{(2)}
```

By (1) there is $`x\in X_2`$ with $`d(a,x)=2`$, and so $`x`$ is adjacent to $`b`$, and $`b\in N`$. It is the only neighbor of $`b`$ in $`X_2`$. At most one neighbor of $`b`$ in $`T`$ is not a leaf of $`T`$: a longest path from $`a`$ leaves $`b`$ through one neighbor, and if another neighbor were not a leaf, we could replace $`a`$ by a vertex at distance 2 from $`b`$ and get a longer path. If there is one, we call it $`c_0`$. It has a neighbor in $`T`$ other than $`b`$.

**If $`c_0`$ does not exist**, then $`R`$ consists of neighbors of $`b`$, whose mutual distances are 2. So the vertices of $`R`$ need different colors, and likewise all neighbors of $`b`$, which are in $`A`$. As $`L(R)=L(A)`$, the set $`R`$ contains all neighbors of $`b`$. Not all of them are leaves of $`H`$, because $`H`$ is not a star. All vertices of $`R`$ play the same role, so we can choose $`a`$ and $`c`$ so that $`x`$ is not a leaf of $`H`$. This is covered by Case 1.

**Case 1: $`x`$ has a neighbor $`b_2\ne b`$ in $`H`$.** Then $`b_2\in N`$ and $`d(b,b_2)=2`$. Choose $`P`$ with $`b_2\in P`$. Then $`b\notin P`$. After the standard order take $`b`$. The colors 2 and 3 are blocked by $`x`$ and $`b_2`$, each color $`l`$ with $`4\le l\le k`$ by (1) and (2), and $`q`$ by $`a`$, which is adjacent to $`b`$. So $`b`$ gets the color $`q+1`$.

**Case 2: $`x`$ is a leaf of $`H`$.** Then $`c_0`$ exists by the paragraph before Case 1, and $`x\ne c_0`$, because $`c_0`$ is not a leaf. So $`c_0\notin X_2`$.

*Case 2a: $`c_0\notin R`$.* Choose $`P`$ with $`b\in P`$. After the standard order take $`c_0`$. The color 2 is blocked by $`x`$ at distance 2, 3 by $`b`$, and $`q`$ by $`a`$ at distance 2. Let $`4\le l\le k`$, and let $`y\in X_l`$ be as in (1). If $`y`$ is adjacent to $`b`$, then $`d(c_0,y)=2`$. Otherwise the path from $`a`$ to $`y`$ goes through $`b`$ and $`c_0`$, and $`d(c_0,y)=d(a,y)-2`$. So $`l`$ is blocked, and $`c_0`$ gets the color $`q+1`$.

*Case 2b: $`c_0\in R`$, and $`c_0`$ has a neighbor $`b_1\ne b`$ in $`N`$.* Choose $`P`$ with $`b_1\in P`$. As $`d(b,b_1)=2`$, we have $`b\notin P`$ and the color 3 is blocked for $`b`$. As in Case 1, $`b`$ gets the color $`q+1`$ after the standard order.

*Case 2c: $`c_0\in R`$, and no neighbor of $`c_0`$ other than $`b`$ is in $`N`$.* Let $`j\ge4`$ be the color of $`c_0`$. We exchange the colors of $`x`$ and $`c_0`$. This is again a coloring of $`R\setminus\{a\}`$ as required:

- Let $`y\in X_2\setminus\{x\}`$. If $`d(c_0,y)=2`$, the common neighbor is in $`N`$, so it is $`b`$, and $`b`$ has two neighbors in $`X_2`$, which is impossible. So $`d(c_0,y)\ge4`$.
- Let $`y\in X_j\setminus\{c_0\}`$. Then $`y`$ is not adjacent to $`b`$, because $`d(c_0,y)\gt j\ge4`$. So the path from $`x`$ to $`y`$ goes through $`b`$ and $`c_0`$, and $`d(x,y)=d(c_0,y)+2\gt j`$.

Make this coloring greedy as in Section 3. Then $`c_0`$ keeps the color 2, and (1) holds for the new coloring. The only neighbor of $`b`$ of color 2 is now $`c_0`$, and $`c_0`$ has a neighbor other than $`b`$. So Case 1 applies with $`c_0`$ in place of $`x`$.

In all cases $`\Gamma_\rho(H\circ K_1)\ge q+1\gt\max\{3,q\}\ge\chi_\rho(H\circ K_1)`$. ∎

**Lemma 7 (known, usually credited to Ravindra [R]).** *A tree with at least two vertices is well-covered if and only if it is the corona of a tree.*

*Proof.* Coronas are well-covered by Section 1. Let $`G`$ be a well-covered tree with at least two vertices. Its two color classes are maximal independent sets, because $`G`$ has no isolated vertex. So both have size $`\alpha(G)`$, and by König's theorem $`G`$ has a matching with $`|V(G)|-\alpha(G)=\alpha(G)`$ edges, which is perfect. A maximal independent set has $`\alpha(G)`$ vertices, so it contains exactly one end of each matching edge. Suppose that a matching edge $`uv`$ has no end that is a leaf. Let $`u_1\ne v`$ be a neighbor of $`u`$ and $`v_1\ne u`$ one of $`v`$. They are not adjacent, because $`G`$ is a tree. A maximal independent set that contains $`u_1`$ and $`v_1`$ contains neither $`u`$ nor $`v`$, a contradiction. So each matching edge has an end that is a leaf. If we remove one such end from each edge, a tree $`H`$ remains, and $`G=H\circ K_1`$. ∎

**Proof of Corollary 3.** For $`P_1`$ and $`P_2`$ both numbers are 1 and 2, and for $`P_4=K_2\circ K_1`$ both are 3 by Proposition 4. By Lemma 7 all other well-covered trees are coronas of trees with at least three vertices, and Theorem 2 applies.

A forest is well-covered if and only if its components are. Vertices in different components do not restrict each other, so both numbers of a forest are the maxima over its components. If all components are among $`P_1,P_2,P_4`$, equality holds. Otherwise let $`G_1`$ be a component with the largest $`\Gamma_\rho`$. By the proof above $`\Gamma_\rho(G_1)\ge4`$. If equality held, some component $`G_2`$ would have $`\chi_\rho(G_2)=\Gamma_\rho(G_1)\ge\Gamma_\rho(G_2)`$, so $`G_2`$ would be one of $`P_1,P_2,P_4`$, and $`\chi_\rho(G_2)\le3`$, a contradiction. ∎

## 5 Theorem 8 and two further conditions

**Lemma 9.** *Suppose that after the start of the order the greedy algorithm colors $`H`$ with the colors $`2,\dots,k`$, where $`k\ge4`$, that exactly one vertex $`s`$ gets the color $`k`$, and that $`s`$ has no neighbor of color 3. Then $`\chi_\rho(H\circ K_1)\le k-1\lt\Gamma_\rho(H\circ K_1)`$.*

*Proof.* We have $`\Gamma_\rho\ge k`$. Let $`X_i`$ be the set of vertices of color $`i`$. The set $`I=X_3\cup\{s\}`$ is independent. Color $`I`$ and all leaves $`v'`$ with $`v\notin I`$ with 1, and the leaves $`v'`$ with $`v\in I`$ with 3. The other vertices of $`H`$ keep their colors, which are in $`\{2,4,\dots,k-1\}`$. The set of color 1 is independent. Two leaves of color 3 have distance at least $`2+2=4`$, and no other vertex has the color 3. ∎

*Proof of Theorem 8.* If the radius is at least 2, let $`s`$ be a vertex of least eccentricity. If it is 1, let $`s`$ be a vertex that is not adjacent to all others; it has eccentricity 2. So the eccentricity $`e`$ of $`s`$ satisfies $`2\le e\le6`$. Choose $`v`$ with $`d(s,v)=2`$ and a common neighbor $`t`$ of $`s`$ and $`v`$.

We build classes $`X_2,X_3,\dots`$ one after the other, such that $`X_i`$ is a maximal set with mutual distances larger than $`i`$ in the set $`R_i`$ of the vertices of $`H`$ that are not in earlier classes, and such that $`s\notin X_i`$ as long as $`R_i\ne\{s\}`$. The greedy algorithm produces these classes if it takes them in this order. A class avoids $`s`$ if it contains a vertex other than $`s`$ at distance at most $`i`$ from $`s`$, and every single vertex of $`R_i`$ is contained in such a maximal set.

- $`X_2`$ contains $`t`$. So it contains neither $`s`$ nor $`v`$.
- $`X_3`$ contains $`v`$. So it does not contain $`s`$. Any other vertex of $`X_3`$ has distance larger than 3 from $`v`$, so it is not adjacent to $`s`$. Hence $`s`$ has no neighbor in $`X_3`$.
- Let $`i\ge4`$ and $`R_i\ne\{s\}`$. If $`i\ge e`$, every vertex of $`R_i`$ other than $`s`$ has distance at most $`i`$ from $`s`$, and $`X_i`$ contains one of them. If $`i\lt e`$, then $`i`$ is 4 or 5. Take a shortest path from $`s`$ to a vertex at distance $`e`$, and let $`g_j`$ be its vertex at distance $`j`$ from $`s`$. We show that one of $`g_1,\dots,g_i`$ is in $`R_i`$; then $`X_i`$ contains it.
  - $`i=4`$: Among $`g_1,\dots,g_4`$ at most two are in $`X_2`$ and at most one is in $`X_3`$, because $`d(g_j,g_l)=|j-l|`$.
  - $`i=5`$: Among $`g_1,\dots,g_5`$ at most two are in $`X_2`$, at most two in $`X_3`$ and at most one in $`X_4`$. If two are in $`X_3`$, they are $`g_1`$ and $`g_5`$. If two are in $`X_2`$, they are $`g_1,g_4`$ or $`g_2,g_5`$ or $`g_1,g_5`$. These pairs are not disjoint from $`\{g_1,g_5\}`$, so at most four of the five vertices are in earlier classes.

The process ends with $`R_k=\{s\}`$ and $`X_k=\{s\}`$ for some $`k`$. As $`X_2`$ and $`X_3`$ do not contain $`s`$, we have $`k\ge4`$, and Lemma 9 applies.

A connected graph of radius $`r`$ has at least $`2r`$ vertices. For completeness: let $`T`$ be a spanning tree. The radius of $`T`$ is at least $`r`$, because distances in $`T`$ are not smaller than in $`H`$. A tree of radius at least $`r`$ contains a path with at least $`2r-1`$ edges, so it has at least $`2r`$ vertices. So a graph with at most 13 vertices has radius at most 6. ∎

The proof does not work for all graphs of larger radius: the vertices near $`s`$ can be used up by the first classes, so that $`s`$ gets a color before the end. Theorem 2 shows that the inequality still holds for all trees. The following condition can be checked for a given graph by two orders.

**Proposition 10.** *Let $`H`$ be a graph, and let the greedy algorithm color $`H`$ alone, with the colors $`2,3,\dots`$. If two orders of the vertices give different largest colors $`k_1\lt k_2`$, then $`\chi_\rho(H\circ K_1)\le k_1\lt k_2\le\Gamma_\rho(H\circ K_1)`$.*

*Proof.* With all leaves in color 1, the first coloring of $`H`$ becomes a packing coloring of $`H\circ K_1`$ with largest color $`k_1`$. The start of the order followed by the second order gives $`\Gamma_\rho\ge k_2`$. ∎

**Proposition 11 (Codex).** *The inequality $`\Gamma_\rho(H\circ K_1)\gt\chi_\rho(H\circ K_1)`$ holds for every cycle $`H`$ with at least 4 vertices, and for every connected graph $`H`$ with at most 14 vertices that is not complete.*

*Proof.* Let $`H`$ be a cycle with $`n`$ vertices. For $`4\le n\le11`$ use Theorem 8. Let $`n\ge12`$. Consider the words

```math
121415,\qquad 1214156,\qquad 121415126,\qquad 12141512146
```

with 6, 7, 9 and 11 letters. We have $`12=6+6`$, $`13=6+7`$, $`14=7+7`$, $`15=6+9`$, $`16=7+9`$, $`17=6+11`$, and adding words with 6 letters gives every $`n\ge12`$. Color the cycle with such a sequence of words. In every sequence, two consecutive occurrences of the colors 1, 2, 4, 5, 6 have distance at least 2, 3, 5, 6, 7 along the cycle. Color the leaves at vertices of color 1 with 3, and the other leaves with 1. This is a packing coloring, so $`\chi_\rho\le6`$. Seven consecutive vertices $`0,\dots,6`$ of the cycle have the distances of a path. After the start of the order take them in the order $`1,5,3,2,4,0,6`$. They get the colors $`2,2,3,4,5,6,7`$, so $`\Gamma_\rho\ge7`$.

By Theorem 8 it remains to consider a connected graph $`H`$ with 14 vertices and radius at least 7. Each spanning tree has radius at least 7, so it contains a path with 13 edges and is a path. If $`H`$ had a vertex of degree at least 3, some spanning tree would contain three edges at this vertex. So all degrees are at most 2, and $`H`$ is a path or a cycle. For the path use Theorem 2. ∎

So a connected graph $`H`$ that is not complete and has equality has radius at least 7 and at least 15 vertices, and all orders give the same largest color. By computation, the connected graphs with at most 7 vertices for which all orders give the same largest color have diameter at most 3. If this were true for all connected graphs, Theorem 8 would hold without the condition on the radius.

## 6 Computation

No proof uses a computer, except for the statements marked as computation here.

- *Small graphs* (`graphs.cpp`). For all connected graphs $`H`$ with at most 7 vertices, $`\Gamma_\rho(H\circ K_1)=\chi_\rho(H\circ K_1)`$ holds only if $`H`$ is complete, in agreement with Theorem 8. For all connected graphs $`G`$ with at most 7 vertices both numbers and the well-covered property were computed. The smallest well-covered graph without equality has 5 vertices: a triangle with a path of length 2 attached to one vertex, with $`\chi_\rho=3`$ and $`\Gamma_\rho=4`$. It is the only one with 5 vertices. Conversely, equality does not imply that a graph is well-covered: $`C_6`$ has $`\chi_\rho=\Gamma_\rho=4`$, which is also the case $`n=3`$ of the formulas for $`K_{n,n}`$ minus a perfect matching in [GP]. It is the only such connected graph with at most 7 vertices.
- *Trees* (`verify.py`). For all trees $`H`$ with 3 to 7 vertices both numbers were computed. The construction of Sections 3 and 4 was carried out for all trees with 3 to 8 vertices and 400 pseudorandom trees with at most 25 vertices, with random choices of $`A`$, $`R`$ and $`a`$. The coloring of Lemma 5 is valid, and the greedy algorithm gives the last vertex the color $`q+1`$ each time. The cases 2a and 2c are rare there: 2a occurred once and 2c never. Two trees from ANS-809, with 14 and 10 vertices, reach them with critical sets, and the program checks both. The step from the standard order to the color $`q+1`$ was also tested for random sets $`R`$ that are not critical but satisfy (1); all four cases occurred, each more than 800 times, without an error.
- *Radius at most 6* (`radius.py`). The construction of Section 5 was carried out for all labeled connected graphs with 3 to 5 vertices that are not complete and all $`s`$ of eccentricity at least 2, and for 20000 pseudorandom graphs with 8 to 40 vertices, with random choices. It never failed when the eccentricity of $`s`$ was at most 6. For eccentricity 7 and larger it failed in some cases.
- *Two orders* (`graphs.cpp`, `orders.py`). For the connected graphs with at most 7 vertices the smallest and largest results of the greedy algorithm with the colors $`2,3,\dots`$ were computed exactly; they agree only for graphs of diameter at most 3. For 53 graphs of radius at least 7 (cycles with 14 to 40 vertices, powers of cycles, grids, tori, cycles with vertices replaced by complete graphs, and pseudorandom cubic graphs) two orders with different results were found, so strict inequality holds for them.
- *Cycles* (`cycles.py`). The two constructions in the proof of Proposition 11 were checked for all cycles with 12 to 300 vertices.
- *Definitions.* For $`P_3\circ K_1`$, $`C_6`$ and the graph with 5 vertices the numbers were also computed from all orders and all maps. Lemma 7 was confirmed for trees with at most 10 vertices.

## 7 Literature

The question is Problem 6.3 of [GP]. That paper shows that the difference is unbounded for general graphs, by the stars and by $`K_{n,n}`$ minus a perfect matching.

Packing colorings of coronas have been studied without the greedy algorithm. Laïche, Bouchemakh and Sopena [LBS] determine the packing chromatic number of generalized coronas of paths and cycles (we read the abstract only). Tarhini and Gözüpek [TG] show $`\chi_\rho(H\circ K_1)\le7`$ for caterpillars $`H`$, and $`\chi_\rho=3`$ for stars. The words "Grundy" and "well-covered" do not occur in the text of [TG].

On 2026-12-26 we looked at the works that cite [GP]: six in OpenAlex and five in Semantic Scholar. They treat other packing colorings (critical graphs, total colorings, Sierpiński products, unitary Cayley graphs) or integer sequences. We read their titles and abstracts only, and none mentions this problem. We also searched arXiv and DataCite for "Grundy packing", and for "packing chromatic" together with "well-covered"; only [GP] was found. Two public collections of AI-written mathematics gave no hit, and web searches by Codex found no answer. We did not find Theorem 2, Theorem 8 or an answer to the question on well-covered graphs. This was a limited search.

## 8 Provenance

ANS-755 is a report by Codex, not a review of this text. It contains the counterexample $`P_3\circ K_1`$ with a proof and two programs. Claude found the stars, Theorem 2 and its proof, Corollary 3, Proposition 4, Theorem 8, Proposition 10 and the computations of Section 6, whose programs do not use those of the reports.

ANS-809 is a review by Codex of an earlier version without Theorem 8, with the text in view, so it was not blind. It found the proofs correct. It confirms Theorem 2 with separate programs for all trees with at most 8 vertices, and gives the two trees that reach the cases 2a and 2c. With exact computations it also finds strict inequality for all connected graphs $`H`$ with at most 10 vertices that are not complete, in agreement with Theorem 8. After the review we added Section 5 and its programs, explained two steps of the proof in more detail, added the two trees to `verify.py`, and changed the abstract and the statements about origin and review.

ANS-832 is a second report by Codex, also not blind. It found Lemma 9 and Theorem 8 correct and asked for the words "other than $`s`$" in the proof of Theorem 8. It contains Proposition 11 and a more general form of Lemma 9, which is not used here. With its own programs it finds, for all connected graphs with at most 8 vertices that are not complete and for 874 larger ones, an order for which a coloring with fewer colors results by such a change. It does not settle the general question.

## References

- [GP] D. Gözüpek, I. Peterin, Grundy packing coloring of graphs, Discrete Applied Mathematics 371 (2025), 17–30, <https://doi.org/10.1016/j.dam.2025.03.024>. Read in the version <https://arxiv.org/abs/2409.00697v2>; the numbers of the problem and the corollary refer to it.
- [LBS] D. Laïche, I. Bouchemakh, É. Sopena, Packing coloring of some undirected and oriented coronae graphs, <https://arxiv.org/abs/1506.07248v1>.
- [R] G. Ravindra, Well-covered graphs, Journal of Combinatorics, Information and System Sciences 2 (1977), 20–21. Cited from memory, not opened; the proof of Lemma 7 above does not depend on it.
- [TG] B. Tarhini, D. Gözüpek, On the packing coloring gap of graphs, <https://arxiv.org/abs/2605.16680v2>.
