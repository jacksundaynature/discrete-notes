# A cographic counterexample to log-concavity for oriented matroid circuit polytopes

2026-12-27 (version 1)

> **Status.** AMR-2026-402, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The counting proof bounds the first Ehrhart coefficients. The computations are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-3350](../../reviews/ANS-3350-codex-review-AMR-2026-402.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the counting argument and independently reproduced the reduced graph and width enumerations. No proof repair was required. The publication edits received no further referee review. Escobar and McWhirter compute the type A family and report checks through seven elements. Beck, Jochemko and McCullough prove real-rootedness for lattice zonotopes. The signed circuit examples here fail log-concavity. Earlier examples of [Hofscheier, Kurylenko and Nill](https://arxiv.org/abs/2505.18896) have odd vertex counts. [Ferroni](https://arxiv.org/abs/2609.10513) uses projections onto simplices. Signed circuit polytopes are centrally symmetric. [RealRooted issue 1404](https://github.com/PerAlexandersson/RealRooted/issues/1404) records the conjecture and the [Q3678 search](https://github.com/10m-u/open-problems-catalog/blob/ca8d4d44ba3db527f19f28928c240168f545ecfe/solutions/b3-all-targets-2026-10-13/oriented-matroids/Q3678-ATTEMPTS.md) includes five-vertex tests. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

We disprove Conjecture 3.11 of Escobar and McWhirter. For an infinite family of duals of graphical oriented matroids, the Ehrhart numerator satisfies
```math
(h_2^*)^2<h_1^*h_3^*.
```
We bound the lattice points at dilation two by counting changes along ten long paths. At maximum total variation every cut in a convex representation changes color on every path. The core potentials then fix the centers of six intervals. Bounding their integer contents gives the middle coefficient estimate even for fractional representations. The proof uses elementary counting. The programs provide supplementary checks.

## 1. Question and lattice

Escobar and McWhirter [1, §3.4, p. 14, Conjecture 3.11] state the following.

> Let $`\mathcal M`$ be an oriented matroid, and let $`P_{\mathcal M}`$ be its oriented matroid circuit polytope. The $`h^*`$-vector of $`P_{\mathcal M}`$ is log-concave.

The conjecture covers every oriented matroid with circuits, including the cographic examples below. In [1, Definition 2.2, p. 3], one takes the convex hull in edge or ground-set coordinates of the signed circuit vectors, with entries $`+1,-1,0`$ on the positive part, negative part and complement of the support, respectively. Both signs occur. For dimension $`d`$ the convention in [1, §3.4, p. 13] is
```math
\sum_{j=0}^d h_j^* z^j=(1-z)^{d+1}\sum_{t\ge0}L_t z^t,
\qquad L_t=\#(tP\cap\mathbb Z^E).
```

Fix a connected graph with root $`r`$, orient its edges arbitrarily and take the dual $`\mathcal M`$ of its graphical oriented matroid. For a potential $`x`$ with $`x_r=0`$ write $`(\partial x)_{uv}=x_v-x_u`$ on an edge directed from $`u`$ to $`v`$. The incidence matrix has row space consisting of these differences, so the dual circuits have the signs of the support-minimal nonzero differences [1, §2, proof of Proposition 2.10]. Equivalently, a matrix with rows the signed fundamental cycles of a spanning tree has this difference space as kernel. Indeed, integrate along the tree, then each cycle equation forces the remaining edge difference.

The circuit vectors are precisely $`\pm\partial\mathbf1_S`$ for nonempty $`S\subseteq V\setminus\{r\}`$ with both sides connected in their induced graphs. To see this, contract the components formed by the edges of difference zero. Potentials are constant on these components. If there are at least three components, choose any edge of the connected quotient and a component missing both its ends. The boundary of that component is nonempty and omits the chosen edge, contradicting minimality. For two components any potential with support of its differences contained in the cut must be constant on each side, giving minimality and exactly the two signs. We call such $`S`$ a bond side.

Thus we may use
```math
P=\mathrm{conv}\{\pm\mathbf1_S:S\text{ a bond side}\}
\quad\text{in rooted potential coordinates}.
```
Tree differences give a bijection of integer potentials with arbitrary integer vectors on tree edges by integration. In particular the full ambient integer lattice in the image of $`\partial`$ corresponds exactly to integer potentials. The fundamental cuts of the tree have connected sides and give signed coordinate units on tree edges. By symmetry the affine span is linear, so $`d=\#V-1`$ and all the Ehrhart counts agree with those in edge coordinates.

## 2. Construction and theorem

Let $`n\ge160`$ be an integer and $`m=2^{24n}`$. Start with a clique on the eight core vertices $`r,s,a_1,a_2,a_3,b_1,b_2,b_3`$. Add the following disjoint sets of new vertices, with precisely the specified edges.

- For each $`i`$ add $`3n`$ vertices with neighbors $`r,a_i`$ and $`5n`$ with neighbors $`r,b_i`$. These are the six short groups.
- For each of the ten sets
  $`\{r\}`$, $`\{b_i,b_j\}`$ for $`i<j`$, and $`\{b_i,a_j\}`$ for $`i\ne j`$, add a path $`s,v_1^T,\ldots,v_m^T`$ and join $`v_m^T`$ to all members of the set $`T`$. We count only the first $`m`$ edges as path edges.

**Theorem.** For every such graph, $`P_{\mathcal M}`$ fails log-concavity at index two. Its dimension is $`7+24n+10m`$ and its ground set has $`47+48n+10m`$ elements, from the 28 clique edges, $`48n`$ short edges, $`10m`$ path edges and 19 terminal edges. In particular $`n=160`$ gives $`10\cdot2^{3840}+7727`$ elements.

We will use the bounds
```math
L_1\ge A=2^{9n}m^{10},\qquad
L_2\le B=2^{27+16n}m^{20},\qquad
L_3\ge C=\frac{2^{24n}m^{30}}{6^{10}}.
```
The path powers cancel in $`AC/B^2`$. The short groups give a gain of $`2^n`$ because $`9+24-2\cdot16=1`$.

## 3. Bonds and lower bounds

Color by membership in $`S`$ before applying its sign. When the core has both colors, each color is connected there. A short vertex may take either color if its neighbors differ and must match them if they agree. On a path starting at $`s`$, two successive changes would isolate a run of vertices from its color in the core. A single change is possible exactly when some terminal in $`T`$ differs from $`s`$. Every one of the $`m`$ positions then works, since the prefix connects to $`s`$ and the suffix to a matching terminal. The constant choice also works. All choices on distinct attachments are independent.

For a monochromatic core, the side away from $`r`$ is confined to one component off the core, hence is a short singleton or an interval on one path. Its total number of changes is at most two.

Call a core coloring eligible if it permits a change on every path. The path to $`\{r\}`$ forces $`s`$ to have color one. Call the vertices of color one among the six $`a_i,b_i`$ active. The remaining paths exclude all pairs of distinct active $`b`$'s and all active pairs $`b_i,a_j`$ with $`i\ne j`$. Equivalently the active set is a subset of one of
```math
A_0=\{a_1,a_2,a_3\},\qquad D_i=\{a_i,b_i\}\quad(1\le i\le3).
```

For $`P`$ take positive cuts with active set $`A_0`$ and one change per path. There are $`9n`$ free binary coordinates and $`m^{10}`$ distinct path profiles, giving $`L_1\ge A`$. For $`3P`$ sum three positive cuts, one for each $`D_i`$, all with one change per path. Each short vertex is free in exactly one cut and forced to zero in the other two. Path differences recover the multiset of three changes, all from one to zero, with independent realizations on different paths. Hence
```math
L_3\ge 2^{24n}\binom{m+2}{3}^{10}\ge C.
```

## 4. Upper bounds including fractional mixtures

Let $`J(x)`$ be the sum of the absolute successive differences along all ten paths, starting at $`s`$ and excluding the terminal edges. On every signed cut it is at most ten. For $`x\in tP`$ take an arbitrary nonnegative real combination of signed cuts of total weight $`t`$. Subadditivity gives $`J(x)\le10t`$. For integral $`x`$ this variation is an integer. The seven free core coordinates, the short coordinates and all path differences determine $`x`$ uniquely.

**Below twenty.** In $`2P`$ the core has at most $`5^7`$ integer choices. If $`J(x)\le19`$, encode the differences by 19 slots, each blank or a signed unit on one of $`10m`$ edges, adding entries with repetitions. If the positive weight is $`p`$, every coordinate lies in $`[p-2,p]`$. Its integers lie in $`[\lfloor p\rfloor-2,\lfloor p\rfloor]`$ with three possible choices of the common upper endpoint. Thus the count is at most
```math
3\cdot5^7(1+20m)^{19}3^{24n}.
```
Dividing by $`m^{20}2^{16n}`$ gives at most $`3\cdot5^7\,21^{19}2^{-n}<1`$, since $`3^{24}<2^{39}`$ and $`3\cdot5^7\,21^{19}<2^{102}`$.

**At twenty.** Each path has variation at most two, hence exactly two. Its integer differences have $`2m+4\binom m2=2m^2`$ possibilities. Since the weighted upper bound ten per cut is attained in total, every positive-weight term has ten changes and an eligible core.

For $`v`$ among the six group labels let $`p_v,q_v`$ be the total weights of positive and negative terms activating $`v`$, respectively. Put $`w_v=p_v+q_v`$. We have $`x_v=p_v-q_v`$. Each vertex $`y`$ of this group has $`-q_v\le x_y\le p_v`$ because inactive terms force zero. Consequently
```math
|2x_y-x_v|\le w_v.
```
Since $`2x_y-x_v`$ is integral, we may replace $`w_v`$ by $`k_v=\lfloor w_v\rfloor`$. The resulting interval for $`x_y`$ has length $`k_v`$ and contains at most $`k_v+1`$ integers. Its center $`x_v/2`$ is fixed by the core even when the representation varies.

Put $`u_i=k_{b_i}`$ and $`U=\sum_i u_i`$. The three $`b`$'s are mutually exclusive. For each $`i`$, the set consisting of $`a_i`$ and the two $`b_j`$ with $`j\ne i`$ also has at most one active member in each term. Summing with weights and taking floors gives
```math
U\le2,\qquad k_{a_i}\le2-U+u_i.
```
For a given $`u`$ use these upper bounds in the centered intervals. They cover every possible mixture with this $`u`$ and the fixed core. The short-coordinate count is at most $`F(u)^n`$ where
```math
F(u)=\prod_{i=1}^3(3-U+u_i)^3(1+u_i)^5.
```
Up to simultaneous permutation of the indices the possibilities are

| $`u`$ | $`F(u)`$ |
|---|---:|
| $`(0,0,0)`$ | $`3^9=19683`$ |
| $`(1,0,0)`$ | $`3^3\,2^{11}=55296`$ |
| $`(2,0,0)`$ | $`3^8=6561`$ |
| $`(1,1,0)`$ | $`2^{16}=65536`$ |

There are ten ordered triples in total. Also, every term activates $`s`$, so $`x_s=2p-2`$ fixes the total positive weight $`p`$. For each of the five possible $`x_s`$ the other six core coordinates lie in $`[p-2,p]`$, giving at most $`3^6`$ choices together. Taking the union over triples and adding the low-variation count gives
```math
L_2\le(1+10\cdot5\cdot3^6\,2^{10})m^{20}2^{16n}<2^{27+16n}m^{20}=B.
```
This count allows a separate real representation for each lattice point.

**A coarse upper bound at one.** For $`P`$ we have $`J(x)\le10`$ and all coordinates are between $`-1`$ and $`1`$. Using ten slots gives
```math
L_1\le 3^{7+24n}(1+20m)^{10}<2^{56}m^{12},
```
since $`3^7\,21^{10}<2^{56}`$ and $`3^{24n}<m^2`$.

## 5. Proof of the theorem

Write $`D=d+1=8+24n+10m<11m`$ since $`2^{24n}>1+24n+7`$ for $`n\ge160`$. Taking coefficients gives
```math
\begin{aligned}
h_1^*&=L_1-D,\\
h_2^*&=L_2-DL_1+\binom D2,\\
h_3^*&=L_3-DL_2+\binom D2L_1-\binom D3.
\end{aligned}
```
Clearly $`A>2D`$. The coarse estimate gives $`DL_1<11\cdot2^{56}m^{13}<B`$. Since $`L_1>D`$, the correction to $`L_2`$ in $`h_2^*`$ is negative and has magnitude less than $`B`$. Thus $`|h_2^*|\le B`$. The last two terms of $`h_3^*`$ sum to a positive number, and
```math
\frac{C}{2DB}>\frac{2^{8n}m^9}{22\cdot2^{27}6^{10}}>1.
```
We conclude
```math
h_1^*h_3^*\ge\frac{AC}{4}
=B^2\frac{2^{n-56}}{6^{10}}> B^2\ge(h_2^*)^2,
```
where $`6^{10}<2^{26}`$ and $`n\ge160`$. This proves the theorem.

## 6. Computational checks and scope

**Computed.** Direct connectivity enumeration on the clique with ten length-one paths and no short vertices gives 39,888 bond sides avoiding the root and 14 core colorings with all ten changes. Separate attachment tests cover path lengths one through eight. A second program checks 84 integer width vectors satisfying the four capacity inequalities, the table maxima, and the numerical bounds at $`n=160`$. Deleting the path to the root allows $`s`$ to have color zero with all six labels active, breaking the width bound. The sufficient estimates also fail at $`n=1`$. See [the checks](README.md) for scope and controls.

**Scope.** The argument settles the universal conjecture. It leaves the smallest possible ground-set size undetermined. The programs do not enumerate the large polytopes or check the catalog computation in [1]. The source comparison concerns the signed circuits, lattice, Ehrhart convention and conjecture. The remaining results of [1] have not been independently verified.

## Reference

1. Laura Escobar and Jodi McWhirter, *Oriented Matroid Circuit Polytopes*, [arXiv:2501.00108v2](https://arxiv.org/abs/2501.00108v2), [Definition 2.2](https://arxiv.org/pdf/2501.00108v2#page=3), [Proposition 2.10](https://arxiv.org/pdf/2501.00108v2#page=6) and [Conjecture 3.11](https://arxiv.org/html/2501.00108v2#S3.SS4).

## Changes

- 2026-12-27 (version 1). First version.
