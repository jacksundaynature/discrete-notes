# Resistance curvature of Cartesian products: a threshold on one factor

2026-12-26 (version 1)

> **Status.** AMR-2026-163. Written by AI: the theorems and their proofs are by OpenAI Codex; the check of the proofs, one correction, Corollary 3, the programs and this text are by Anthropic Claude. Not peer reviewed; no human has checked it. One review by another instance of OpenAI Codex ([ANS-986](../../reviews/ANS-986-codex-review-resistance-163.md), not blind) found Theorems 1 and 4 and Corollaries 2 and 3 correct; the small changes made after it are listed in Section 7 and were not reviewed. Novelty is not claimed.

## Abstract

A connected graph is resistance nonnegative (RN) if some positive edge conductances give every vertex nonnegative resistance curvature, and resistance positive (RP) if the curvatures can all be made positive. Guo, Sun and Yang showed which products of paths are RN or RP and asked for conditions for products of more general connected graphs. We give one partial answer. Suppose that $`H`$ has $`m\ge2`$ vertices and a random spanning tree in which all vertices have the same expected degree; every connected vertex-transitive graph and every Hamiltonian graph is of this kind. Then $`G\square H`$ is RN if and only if it is RP, and if and only if $`\lambda(G)\lt m`$, where $`\lambda(G)`$ is the value of a linear program on $`G`$ alone. For a tree $`G`$ the condition is $`m\ge\Delta(G)`$. For $`G=K_{a,b}`$ with $`b\gt a`$ it is $`b\le am`$. For two arbitrary factors we only give a finite test, which takes at least exponential time.

## 1. The question and what is answered

All graphs are finite, simple and connected. For conductances $`c\gt0`$ on the edges, the resistance curvature at $`v`$ is $`1-\frac12\sum_{e\ni v}c_eR_c(e)`$, where $`R_c(e)`$ is the effective resistance between the ends of $`e`$. The number $`c_eR_c(e)`$ is the probability that $`e`$ lies in the random spanning tree with weights $`c`$. So the curvature is $`1`$ minus half the expected degree. Guo, Sun and Yang [GSY, Section 5] write:

> Moreover, the study of Cartesian products in this paper is restricted to products of paths. It would therefore be interesting to determine conditions under which Cartesian products of more general connected graphs are RN or RP.

This asks for conditions, not for one definite statement, and we do not claim to settle it. Theorem 1 is a complete criterion under a hypothesis on one factor. Without the hypothesis only its necessary half remains true. Theorem 4 covers all pairs, but as a test of at least exponential length. It is not an algorithmic advance: by [GSY, Theorem 2.1], RN and RP can be recognized in polynomial time for every graph, hence for every product.

**Notation.** For edge weights $`x`$ on $`G=(V,E)`$ let $`x(F)=\sum_{e\in F}x_e`$, let $`E[S]`$ be the set of edges inside $`S`$, $`\delta S`$ the set of edges leaving $`S`$, and $`d_x(v)=x(\delta\{v\})`$. Define

```math
\lambda(G)=\min_{r,x}\ \max_{v\in V}\Bigl(r_v+\tfrac12d_x(v)\Bigr)
```

over all $`r,x\ge0`$ with $`r(V)=1`$ and

```math
r(S)+\tfrac12x(\delta S)\ge1\qquad(\varnothing\ne S\subseteq V).\qquad\text{(1)}
```

This is a linear program. It is feasible (weight $`2`$ on a spanning tree), and the minimum exists because a bound on the objective bounds all variables. A violated constraint can be found by a minimum cut in the graph with an additional root joined to $`v`$ with weight $`r_v`$, so $`\lambda(G)`$ can be computed in polynomial time.

We call $`H`$ with $`m`$ vertices **tree-uniform** if some probability distribution on its spanning trees gives every vertex the expected degree $`2-2/m`$. The distribution need not give every tree positive probability. A connected vertex-transitive graph is tree-uniform (average one tree over the automorphisms), and so is a Hamiltonian graph (delete a uniformly random edge of a Hamiltonian cycle), and $`K_2`$.

**Theorem 1.** For a connected graph $`G`$ and an integer $`m\ge2`$ the following are equivalent.

1. $`G\square H`$ is RN for some connected $`H`$ with $`m`$ vertices.
2. $`\lambda(G)\lt m`$.
3. $`G\square H`$ is RP for every tree-uniform $`H`$ with $`m`$ vertices.

So for tree-uniform $`H`$ the product is RN if and only if it is RP, and the answer depends on $`H`$ only through $`m`$. The least $`m\ge2`$ for which some $`H`$ works is $`\max(2,\lfloor\lambda(G)\rfloor+1)`$.

**Corollary 2.** Let $`T`$ be a tree with at least two vertices and let $`H`$ be tree-uniform with $`m\ge2`$ vertices. Then $`T\square H`$ is RP if $`m\ge\Delta(T)`$ and not RN if $`m\lt\Delta(T)`$. If $`m\lt\Delta(T)`$, then $`T\square H`$ is not RN for any connected $`H`$ with $`m`$ vertices.

**Corollary 3.** For $`b\gt a\ge1`$ we have $`\lambda(K_{a,b})=(b-1)/a`$. So for tree-uniform $`H`$ with $`m\ge2`$ vertices, $`K_{a,b}\square H`$ is RP if $`b\le am`$ and not RN if $`b\gt am`$.

*What was known.* For Hamiltonian $`H`$ the positive half of Corollary 2 is close to a classical fact. Batagelj and Pisanski [BP] proved that $`T\square C_n`$ is Hamiltonian if and only if $`\Delta(T)\le n`$, and Hamiltonian graphs are RP [D, Theorem 6.2]; since adding edges on the same vertices preserves RP [D], this gives the case of Hamiltonian $`H`$ with $`m\ge3`$. We could not read [BP] itself. The inequality, with equality allowed, is quoted in this form in two later papers with overlapping authors [T1, T2], and we checked it on 24 small cases. Corollary 2 contains the other direction for RN and the tree-uniform factors that are not Hamiltonian, such as the Petersen graph. In the same way the product is RP for Hamiltonian $`H`$ if $`G`$ is any graph with a spanning tree of maximum degree at most $`m`$. But Theorem 1 goes further: $`K_{a,b}`$ has such a spanning tree only if $`b\le a(m-1)+1`$. A smallest case is $`K_{2,4}`$ with $`m=2`$: it has no Hamiltonian path, and $`\lambda=\frac32`$. (The product $`K_{2,4}\square K_2`$ is itself Hamiltonian, so here RP also follows from [D].) That RN implies RP for a product of two graphs with at least two vertices, unless it is bipartite with parts whose sizes differ by one, is contained in the classification of strictly RN graphs in [C].

## 2. Tools

**Characterization** [D, Theorem 3.8 and Corollary 3.9]. A graph is RN if and only if some distribution on its spanning trees, with every tree of positive probability, gives all vertices expected degree at most $`2`$. It is RP if and only if this holds with all expected degrees below $`2`$; in this case any distribution suffices, since we can mix in a little of the uniform distribution.

**Spanning-tree polytope.** On a connected graph with $`N`$ vertices, $`z`$ is the vector of edge probabilities of a random spanning tree if and only if

```math
z\ge0,\qquad z(E)=N-1,\qquad z(E[U])\le|U|-1\quad(\varnothing\ne U\subseteq V).\qquad\text{(2)}
```

This is a theorem of Edmonds.

## 3. Proof of Theorem 1

Statement 3 implies statement 1, since $`K_m`$ is tree-uniform and RP implies RN.

**1 implies 2.** Take the distribution from the characterization for $`G\square H`$. Let $`x_e`$ be the sum of the probabilities of the $`m`$ copies of $`e\in E`$, and $`t_v`$ the sum of the probabilities of the edges in the copy of $`H`$ at $`v`$. Put

```math
p_v=m-t_v,\qquad r_v=p_v-\tfrac12d_x(v).
```

The copy of $`H`$ contains an edge and every edge lies in some tree, so $`t_v\gt0`$ and $`p_v\lt m`$. The expected degrees in the copy at $`v`$ add up to $`d_x(v)+2t_v\le2m`$, so $`r_v\ge0`$. A spanning tree has $`m|V|-1`$ edges, so $`p(V)-x(E)=1`$, that is, $`r(V)=1`$. Finally (2) for $`U=S\times V(H)`$ says $`x(E[S])+t(S)\le m|S|-1`$, that is,

```math
1\le p(S)-x(E[S])=r(S)+\tfrac12x(\delta S).\qquad\text{(3)}
```

So $`(r,x)`$ is feasible and $`\lambda(G)\le\max_vp_v\lt m`$. Here only the number of vertices of $`H`$ and its connectedness were used.

**2 implies 3, preparation.** Let $`(r,x)`$ be feasible with $`p_v:=r_v+\frac12d_x(v)\lt m`$ for all $`v`$. Mix in a small amount of the feasible solution with $`r_v=1/|V|`$ and weight $`2`$ on a spanning tree. Then also $`r_v\gt0`$ for all $`v`$. Keep this $`r`$, and minimize $`x(E)`$ under (1) and the upper bounds given by the present $`x`$. The inequalities $`p_v\lt m`$ remain true. Now every edge with $`x_e\gt0`$ lies in $`\delta S`$ for some $`S`$ with equality in (1), since otherwise $`x_e`$ could be decreased. For such $`S`$ we have $`x(\delta S)=2(1-r(S))\lt2`$. It follows that

```math
x(E[A])\le2(|A|-1)\qquad(\varnothing\ne A\subseteq V).\qquad\text{(4)}
```

This is clear if $`E[A]`$ has no edge of positive weight. Otherwise some $`S`$ as above separates the ends of such an edge. It splits $`A`$ into two nonempty parts, the edges between them have total weight less than $`2`$, and induction applies to the parts.

By (1) for single vertices $`p_v\ge1`$. As before, $`p(V)=1+x(E)`$ and $`p(S)-x(E[S])=r(S)+\frac12x(\delta S)\ge1`$ for nonempty $`S`$.

**2 implies 3, lift.** Let $`y`$ be the edge probabilities of a distribution on the spanning trees of $`H`$ that gives every vertex the expected degree $`2(m-1)/m`$. Define $`z`$ on $`G\square H`$ as follows. Each copy of $`e\in E`$ gets $`x_e/m`$. The copy of an edge $`f`$ of $`H`$ at $`v`$ gets $`\frac{m-p_v}{m-1}y_f\ge0`$. The total is $`x(E)+m|V|-p(V)=m|V|-1`$, and the degree at $`(v,h)`$ is

```math
\frac{d_x(v)}m+\frac{m-p_v}{m-1}\cdot\frac{2(m-1)}m=2-\frac{2r_v}m\lt2.
```

It remains to prove (2) for a nonempty set $`U`$ of vertices of the product. Let $`s_v`$ be the number of its vertices in the copy at $`v`$, and $`A=\{v:s_v\ge1\}`$. An edge $`uv`$ of $`G`$ contributes at most $`\min(s_u,s_v)`$ copies, and (2) for $`H`$ bounds the edges in the copy at $`v`$. So $`|U|-z(E[U])\ge f(s)`$ with

```math
f(s)=\sum_{v\in A}\Bigl(s_v-\frac{m-p_v}{m-1}(s_v-1)\Bigr)-\frac1m\sum_{uv\in E[A]}x_{uv}\min(s_u,s_v),
```

and we need $`f(s)\ge1`$. Fix $`A`$ and order it so that $`m\ge s_1\ge s_2\ge\dots\ge1`$. On the set of real vectors with this order $`f`$ is affine, and its extreme points are the vectors that equal $`m`$ on an initial segment $`F`$ and $`1`$ on $`B=A\setminus F`$. So it suffices to consider these. For $`F=\varnothing`$, by (4) and $`m\ge2`$,

```math
f(s)=|A|-\frac{x(E[A])}m\ge|A|-\frac{2(|A|-1)}m\ge1.
```

For $`F\ne\varnothing`$, using $`x(E[A])\le p(A)-1`$ in the second step and $`p(B)\le m|B|`$, $`p(F)-x(E[F])\ge1`$ in the last,

```math
\begin{aligned}
f(s)&=|B|+p(F)-x(E[F])-\frac{x(E[A])-x(E[F])}m\\
&\ge|B|-\frac{p(B)}m+\frac{m-1}m\bigl(p(F)-x(E[F])\bigr)+\frac1m\ \ge\ 1.
\end{aligned}
```

So $`z`$ satisfies (2) and has all degrees below $`2`$, and $`G\square H`$ is RP. $`\blacksquare`$

## 4. Proofs of the corollaries

**Corollary 2.** Let $`n=|V(T)|`$ and $`\Delta=\Delta(T)`$. If $`\Delta=1`$, then $`T=K_2`$, and $`r=(\frac12,\frac12)`$, $`x=1`$ gives $`\lambda\le1`$. Let $`\Delta\ge2`$. Take $`r_v=\frac1n`$ and $`x_e=2(1-\frac1n)`$ on all edges. For a proper nonempty $`S`$ the left side of (1) is at least $`\frac1n+1-\frac1n=1`$, and

```math
r_v+\tfrac12d_x(v)=\deg(v)-\frac{\deg(v)-1}n\lt\Delta\quad\text{if }\deg(v)\ge2,
```

while the value is $`1\lt\Delta`$ if $`\deg(v)=1`$. So $`\lambda(T)\lt\Delta`$. Conversely let $`v`$ have degree $`\Delta`$. For each of the $`\Delta`$ components $`S`$ of $`T-v`$ use (1) and add: $`1-r_v+\frac12d_x(v)\ge\Delta`$. So $`\lambda(T)\ge\Delta-1`$. Hence $`\lambda(T)\lt m`$ if and only if $`m\ge\Delta`$, for $`m\ge2`$, and Theorem 1 applies. $`\blacksquare`$

The same weights on a spanning tree of a graph $`G`$ with at least three vertices show that $`\lambda(G)\lt D`$ if $`G`$ has a spanning tree of maximum degree $`D`$.

**Corollary 3.** Let $`X`$ and $`Y`$ be the classes with $`a`$ and $`b`$ vertices. Adding (1) for the single vertices of $`Y`$ gives $`r(Y)+\frac12x(E)\ge b`$, so $`\sum_{v\in X}(r_v+\frac12d_x(v))=r(X)+\frac12x(E)\ge b-1+2r(X)\ge b-1`$ and $`\lambda\ge\frac{b-1}a`$. For the converse take $`r=0`$ on $`X`$, $`r=\frac1b`$ on $`Y`$ and $`x_e=\frac2a(1-\frac1b)`$ on all edges. The value is $`\frac{b-1}a`$ on $`X`$ and $`1\le\frac{b-1}a`$ on $`Y`$. If $`S`$ has $`i`$ vertices in $`X`$ and $`j`$ in $`Y`$, the left side of (1) is

```math
g(i,j)=\frac jb+\frac{b-1}{ab}\bigl(i(b-j)+j(a-i)\bigr).
```

For $`j=0`$ and $`i\ge1`$ it is $`\frac{b-1}a\,i\ge1`$. For $`1\le j\le b`$ it is affine in $`i`$ with $`g(0,j)=j\ge1`$, and $`g(a,j)`$ is affine in $`j`$ with $`g(a,b)=1`$ and $`g(a,1)=\frac{1+(b-1)^2}b\ge1`$. So (1) holds. Finally $`\frac{b-1}a\lt m`$ means $`b\le am`$. $`\blacksquare`$

**The hypothesis on $`H`$ is needed.** For $`G=K_{1,3}`$ and $`m=3`$ we have $`\lambda(G)=2\lt3`$, and $`K_{1,3}\square K_3`$ is RP. But $`K_{1,3}\square P_3`$ is bipartite with classes of $`5`$ and $`7`$ vertices. Every spanning tree has $`11`$ edges, so the expected degrees in the smaller class add up to $`11\gt10`$, and the product is not RN.

## 5. A finite test for two arbitrary factors

Let $`G`$ and $`H`$ both have at least two vertices, and let $`N=|V(G)||V(H)|`$. Consider integer price arrays $`a=(a_{vh})`$ with $`0\le a_{vh}\le N!`$, not all zero. The price of an edge of $`G\square H`$ is the sum of the prices of its ends. For an integer $`t\ge0`$ keep the edges of price at most $`t`$. In each copy of $`G`$ and of $`H`$ they define a partition into components, called blocks. Let $`b_t`$ be the number of components of the bipartite graph whose vertices are all blocks and in which each vertex $`(v,h)`$ of the product joins its two blocks. Put

```math
D(a)=2\sum_{v,h}a_{vh}-\sum_{t=0}^{2\max a-1}(b_t-1).
```

**Theorem 4.** The product is RP if and only if $`D(a)\gt0`$ for all these arrays. It is RN if and only if $`D(a)\ge0`$ for all these arrays and in every case of equality all edges have the same price.

*Proof.* Two vertices of the product are joined by edges of price at most $`t`$ if and only if they lie, as edges, in the same component of the graph of blocks. So $`b_t`$ is the number of components of the product with the edges of price at most $`t`$. A spanning tree has at least $`b_t-1`$ edges of price above $`t`$, and Kruskal's algorithm attains this for all $`t`$ at once. So the sum in $`D(a)`$ is $`\min_T\sum_{v,h}a_{vh}\deg_T(v,h)`$.

Let $`Q`$ be the convex hull of the degree vectors of the spanning trees, and $`C=Q+\mathbb R^N_{\ge0}`$. By separation, the vector $`\mathbf2`$ lies in $`C`$ if and only if

```math
\min_T\,a\cdot\deg_T\le2\sum a\qquad\text{for all real }a\ge0,\qquad\text{(5)}
```

and some point of $`Q`$ is below $`\mathbf2`$ in every coordinate if and only if the inequality is strict for all $`a\ne0`$. The latter is RP.

If the product is RN and (5) is an equality for $`a`$, then the distribution with all trees of positive probability shows that all trees have the same cost. Conversely assume (5), and that in each case of equality all trees have the same cost. Let $`u`$ be the average degree vector of all trees. In each of the finitely many inequalities that define $`C`$ and are tight at $`\mathbf2`$, $`u`$ also gives equality. So $`(\mathbf2-\varepsilon u)/(1-\varepsilon)\in C`$ for small $`\varepsilon\gt0`$. Mixing a corresponding distribution with weight $`1-\varepsilon`$ and the uniform one with weight $`\varepsilon`$ shows RN.

All trees have the same cost if and only if all edges have the same price. Indeed, a four-cycle without one edge extends to a spanning tree, and exchanging edges of the cycle shows that its edges have equal prices. Two edges at a vertex in different directions lie in a four-cycle; two in the same direction are compared with one in the other direction.

It remains to pass to the finite set of arrays. Divide the simplex $`a\ge0`$, $`\sum a=1`$ into closed cells by the weak orders of the edge prices. On a cell one tree is always a cheapest one, so the difference of the two sides of (5) is linear there. Hence the inequality, and equality only with constant edge prices, need to be tested only at the vertices of the cells. Such a vertex is the solution of $`N`$ independent linear equations: $`\sum a=1`$, equations $`a_i=0`$, and equalities of two edge prices. All coefficients are $`0`$ or $`\pm1`$. By Cramer's rule a multiple is an array of integers between $`0`$ and $`N!`$. $`\blacksquare`$

The equality case can be described. Equal edge prices mean equal prices of all vertices if the product is not bipartite, and two prices $`\alpha,\beta`$ on the two classes otherwise. With class sizes $`s\le t`$ the value is $`D=(s-t+1)\alpha+(t-s+1)\beta`$. So equality with an RN product occurs exactly if $`t=s+1`$ and $`\beta=0`$. This agrees with the classification in [C]. An example is $`P_3\square P_3`$, which is RN and not RP by [GSY].

The number of arrays is more than exponential in $`N`$, so Theorem 4 is a description and not a practical test.

## 6. Checks by computer

The programs in `programs/` use exact arithmetic to accept results: every linear program is solved numerically, and the answer is accepted only with a rational primal and a rational dual solution of equal value.

- *Theorem 1.* For the 142 connected graphs $`G`$ with $`2`$ to $`6`$ vertices and all connected $`H`$ with $`2`$ to $`6`$ vertices and $`|V(G)||V(H)|\le12`$ (311 pairs) the class of the product (RP, RN but not RP, not RN) was found directly from the polytope (2), without Theorem 1. All agree with it: 198 pairs with tree-uniform $`H`$ and $`\lambda\lt m`$ are RP, 18 with $`\lambda\ge m`$ are not RN. As a control, among the 95 pairs with other $`H`$, all with $`\lambda\lt m`$, 20 are not RN.
- *Lift.* The construction of Section 3 was carried out for 162 pairs with up to 15 vertices in the product, and (2) was tested for every vertex subset. As a control, a changed vector was rejected in every case.
- *Corollaries.* $`\lambda`$ for the 13 trees with $`2`$ to $`6`$ vertices and for 12 graphs $`K_{a,b}`$. Among the graphs with at most six vertices exactly seven, all with six vertices, have a smaller least $`m`$ than the least maximum degree of a spanning tree.
- *Theorem 4.* The formula with blocks was compared with Kruskal's algorithm for 500 arrays on 25 products. The full test was not run.

## 7. Origin, prior work and limits

Theorems 1 and 4, Corollary 2 and their proofs were found by OpenAI Codex. Claude checked the proofs line by line, shortened the lift, and corrected the proof of Corollary 2: the first text used $`x_e=2`$, which only gives $`\lambda(T)\le\Delta+\frac1n`$ and does not cover $`m=\Delta`$. Corollary 3 and the programs are by Claude.

Changes after the review: the number of graphs $`K_{a,b}`$ in Section 6 was corrected from 11 to 12, and the remarks on the review were added. The review also contains a short direct proof that $`T\square C_m`$ is Hamiltonian if and only if $`\Delta(T)\le m`$, for $`m\ge3`$ ([ANS-986](../../reviews/ANS-986-codex-review-resistance-163.md), Section 6 there), so this fact does not rest on the quotation alone.

Searches on 26 December 2026 (arXiv, DataCite, web, and the list of papers citing [GSY] in Semantic Scholar) found no condition for products of general graphs in terms of RN or RP. Papers on unit conductances, such as [Da], treat a different question. The searches are not complete, and novelty is not claimed.

Not answered: a simple condition for two arbitrary factors, in particular if neither is tree-uniform, and a description of the tree-uniform graphs beyond the definition.

## References

- [BP] V. Batagelj, T. Pisanski, Hamiltonian cycles in the Cartesian product of a tree and a cycle, Discrete Math. 38 (1982), 311–312. Not read; quoted after [T1, T2].
- [C] H. J. Garcia, Classification of strictly resistance nonnegative graphs, arXiv:2609.23394.
- [D] K. Devriendt, Graphs with nonnegative resistance curvature, arXiv:2410.07756.
- [Da] A. Dawkins, V. Gupta, M. Kempton, W. Linz, J. Quail, H. Richman, Z. Stier, Node resistance curvature in Cartesian graph products, arXiv:2403.01037.
- [GSY] Guo, Sun, Yang, Resistance curvature: recognition, polyhedral structure, and graph products, arXiv:2608.20778v1.
- [T1] I. Hrastnik Ladinek, Ž. Kovijanić Vukićević, T. Paj Erker, S. Špacapan, Hamiltonicity of Cartesian products of graphs, arXiv:2408.06770, Introduction.
- [T2] I. Hrastnik Ladinek, T. Paj Erker, S. Špacapan, Hamiltonicity of Cartesian products of trees with odd paths, arXiv:2607.09270, Introduction.
