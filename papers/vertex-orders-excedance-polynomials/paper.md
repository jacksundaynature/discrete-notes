# When do vertex orders give the maximum number of excedance polynomials?

2026-12-27 (version 1)

> **Status.** AMR-2026-235, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proofs are written. The graph census and polynomial checks are supplementary. A separate session of OpenAI Codex ([ANS-1279](../../reviews/ANS-1279-codex-review-AMR-2026-235.md)), the same kind of system as the author, reviewed version 1. The reviewer found the proof correct, reproduced the finite examples and censuses independently and reran the supplied program. No human has checked anything. There is no formal proof and no novelty claim. The source gives the upper bound and a sufficient condition using distinct cycle lengths [1, §6]. The follow-up [2] treats Question 8.3.

## Abstract

For each multigraph obtained by suppressing degree-two vertices, we give a finite list of forbidden conditions on subdivision lengths answering Question 8.4 of [1]. The list is constructed before the lengths are specified. It uses cycle-length thresholds, parities and equalities between subset sums with bounded offsets. For three or more internally disjoint paths between two terminals, equality holds exactly for distinct path lengths and for the diamond. A rigid two-connected graph on seven vertices illustrates how distinct orders can give the same polynomial by cancellation.

## 1. The question

[1, Question 8.4, p. 12](https://arxiv.org/pdf/2612.39302v1#page=12) asks

> Which graphs $`G`$ have exactly $`N(G)`$ different polynomials $`\mathscr E_{G,<}(x,y,t)`$?

Use finite simple graphs and linear orders. A supported permutation sends each vertex to itself or a neighbour. Write $`c,f,a`$ for its numbers of cycles (including fixed points), fixed points and vertices $`v`$ with $`v<\sigma(v)`$, respectively. Following [1, Definition 2.1 and §6], put

```math
\mathscr E_{G,<}=\sum_{\sigma\ {\rm supported}}x^c y^f t^a,\qquad
D(G)=\#\{\mathscr E_{G,<}\colon <\ {\rm a\ linear\ order}\},\qquad
N(G)=\prod_{B\ {\rm block}}\left\lceil T_B(1,0)/2\right\rceil .
```

Here $`T`$ is the Tutte polynomial. An isolated vertex or bridge contributes one. The empty graph has polynomial one. Orient edges from smaller to larger. On a traversed simple cycle the **circulation** $`h`$ is the number of forward edges minus the number of backward edges. Two orders are similar when on each block all cycle circulations agree up to one common sign, chosen separately per block.

### Why a collision decides the question

We recall the class count of [1, §6] with a proof. All acyclic orientations arise from orders. Circulations on different blocks are independent since each cycle belongs to one block. Similar orders have equal polynomials by inverting the permutation cycles of length at least three in blocks with sign reversed. Each transposition contributes one excedance.

In a connected block fix a root. Each signed circulation class has exactly one acyclic orientation with this unique source. Indeed, starting from an acyclic orientation, give each traversal $`uv`$ cost zero along an arrow and one against it. Let $`d`$ be shortest distances from the root. Add $`2(d(v)-d(u))`$ to the traversal sign. The result is still $`\pm1`$ by the two arc inequalities, preserves cycle sums, and points forward on shortest paths from the root. It stays acyclic since no cycle sum attains its length in absolute value. Conversely two such rooted orientations with equal sums differ by a potential gradient (integrate their difference along paths). That potential is nonincreasing on arrows of the first and nondecreasing on arrows of the second. As every vertex is reachable from the root in each, the potential is constant.

For completeness, if $`A(F)`$ counts acyclic orientations and $`\chi_F`$ is the chromatic polynomial, then $`A(F)=(-1)^{|V(F)|}\chi_F(-1)`$. Both obey the same recursion by inclusion-exclusion on nonempty independent source sets $`S`$, summing $`(-1)^{|S|-1}A(F-S)`$. For the polynomial evaluate the identity $`\chi_F(q)=\sum_{S\ {\rm independent}}\chi_{F-S}(q-1)`$ at zero on a nonempty graph and isolate the empty set term. Both start at one on the empty graph. Requiring the root as sole source gives the sum over independent $`S`$ containing it with the same signs. Since $`\chi_B(q)=q\sum_{S\ {\rm independent},\ {\rm root}\in S}\chi_{B-S}(q-1)`$ by choosing the root colour class, this equals $`(-1)^{|V(B)|-1}[q]\chi_B(q)`$, hence $`T_B(1,0)`$ by inclusion-exclusion on monochromatic edges (sum $`(-1)^{|A|-|V(B)|+1}`$ over connected spanning edge sets $`A`$). Reversal fixes only zero circulation, attainable precisely for bipartite blocks by orienting across the parts. This proves the ceiling formula. Thus $`D<N`$ precisely when two nonsimilar orders collide.

## 2. A finite criterion for every graph

Suppress maximal paths through degree-two vertices, retaining isolated vertices, leaves and vertices of degree at least three. Keep a single vertex in a cycle component. This gives a multigraph $`H`$ with loops and parallel edges allowed. Each edge $`e`$ stands for a path of positive length $`\ell_e`$ with private internal vertices, possibly returning to its start. Restrict to simple expansions (loops have length at least three and at most one edge per parallel family has length one). Put $`b=|V(H)|`$, $`m=|E(H)|`$, $`r=m-b+c(H)`$ with $`c(H)`$ the component count, and $`\ell(A)=\sum_{e\in A}\ell_e`$. Core cycles include single loops and pairs of distinct parallel edges.

**Theorem 1 (proved).** For each $`H`$ one can construct a finite list of conjunctions of tests

```math
\ell(C)\ge a_C,\qquad \ell(C)\equiv p_C\pmod 2,\qquad
\ell(A)-\ell(A')=j,\qquad |j|\le 2b,
```

where $`C`$ is a cycle and $`A,A'`$ are edge subsets. Exactly the expansions satisfying **none** of the conjunctions have $`D=N`$. One may take $`a_C\le 2+rB`$ with $`B=2^{2r}(2r)!`$. The list can be large even for modest cores.

### Construction

With no cycles the list is empty. Otherwise fix reference directions and a spanning forest. For a vector $`a\in\mathbb Z^r`$ give forest edges value zero and the other edges the entries of $`a`$. Let $`h_a`$ sum these values with traversal signs, additively on directed cycle collections. Group cycles into blocks by transitive closure of sharing an edge. Indeed cycles sharing an edge lie in one block, and in a two-connected block any two distinct edges lie on a common cycle (subdivide them and use two internally disjoint paths between the new vertices). Expansion preserves this grouping.

1. Take all pairs $`a,a'`$ with coordinates in $`[-B,B]`$. Skip pairs whose cycle sums agree up to one sign per block, and pairs disagreeing in parity on some cycle. For every cycle impose

```math
\ell(C)\equiv h_a(C)\pmod 2,\qquad
\ell(C)\ge 2+\max(|h_a(C)|,|h_{a'}(C)|).
```

2. Take all nonempty collections $`Q`$ of vertex-disjoint simple cycles, with a direction on each (two choices even for loops and digons). Put $`U=E(Q)`$, $`W=V(Q)`$, $`k=\#Q`$. For each $`S\subseteq E(H)\setminus U`$ put $`R=E(H)\setminus(U\cup S)`$. Form the polynomial of degree at most $`b`$

```math
P_{Q,S}(q)=(-1)^{k+|S|}(1-q)^{|W|}
\prod_{v\notin W}\big[1-d_S(v)+(1-d_R(v))q\big],
```

where degrees count both ends of loops. For coefficient $`p_j=[q^j]P_{Q,S}`$ include $`|p_j|`$ copies of $`(k,U,S,j,h_a(Q))`$ with its sign, and copies for $`a'`$ with the opposite sign.

3. Enumerate complete pairings of positive with negative copies having equal last coordinate. For every matched pair impose

```math
\ell(U)-\ell(U')=2(k-k'),\qquad
\ell(S)-\ell(S')=j'-j-(k-k').
```

Each complete pairing gives one conjunction including the cycle tests in step 1. The offsets are bounded by $`2b`$ since $`j,j',k,k'`$ lie between zero and $`b`$. **Different cycle counts are allowed.** For example, on triangles $`023,145`$ joined by edge $`01`$ and path $`0671`$, in natural order, the pair of directed triangles (one and two excedances) and the square $`0176`$ with transposition $`23`$ both give $`x^4y^2t^3`$ after fixing unused vertices.

### Proof of Theorem 1

**Realizability.** For one vector the necessary and sufficient tests are parity and $`|h_a(C)|\le\ell(C)-2`$ on all cycles. Necessity follows from acyclicity. An order gives the coordinates by summing edge signs around each fundamental cycle in its chord direction, since subtracting a gradient can zero all forest values without changing cycle sums.

Conversely let $`g`$ be the forest-zero assignment. The residues $`\ell_e-g_e`$ integrate modulo two to vertex potentials along the forest and satisfy the chord equations by fundamental-cycle parity. Add their integer lifts as a gradient to $`g`$, obtaining $`g'`$ of the required edge parities. On each traversal from $`u`$ to $`v`$ assign cost $`(\ell_e-g'_{uv})/2`$, negating the edge value on reversal. Every simple directed circuit has nonnegative cost by the bounds or is a backtrack of cost $`\ell_e`$. This includes the two possible loop traversals. Hence distances $`d`$ from an added source with zero-cost arcs to all vertices exist and are integral. The two shortest-path inequalities give

```math
-\ell_e\le g'_{uv}+2(d(v)-d(u))\le\ell_e.
```

Use this middle integer as the sum of $`\ell_e`$ signs on the path, possible by parity. No expanded cycle is directed, so a topological order realizes the vector.

**Polynomial identity.** Write $`n=|V(G)|`$. Substitute

```math
x=-s^{-2},\qquad xy=w(1+z^2)/(sz),\qquad t=w^2,\qquad q=z^2.
```

This is injective since $`s,w`$ are independent and $`z+1/z`$ is transcendental over their rational function field. Divide by $`(xy)^n`$ and multiply by $`(1+q)^n(1-q)^m`$. We claim the result is

```math
\sum_{Q,S} s^{\ell(U)-2k} w^{h_a(Q)} z^{\ell(U)+2\ell(S)}P_{Q,S}(q),
```

including the empty collection with empty edge and vertex sets, zero cycles and zero circulation. After division a fixed point has weight one, a transposition has weight $`u=-q/(1+q)^2`$, and a directed cycle of length $`L\ge3`$ has weight $`-s^{L-2}w^{h(C)}z^L/(1+q)^L`$. After selecting the latter cycles, all transpositions form a matching on the remaining vertices. The matching sum (each edge weighted by $`u`$) on $`i`$ consecutive vertices satisfies $`F_0=F_1=1`$ and $`F_i=F_{i-1}+uF_{i-2}`$, hence

```math
F_i=\frac{1-q^{i+1}}{(1-q)(1+q)^i}.
```

Allocate $`(1-q)(1+q)^{l-1}`$ to each path of length $`l`$ and $`1+q`$ to each core vertex. For an unused path let $`i,j`$ indicate whether its end incidences are matched along that path. Its scaled contribution is

```math
\frac{(-q)^{i+j}-q^l(-1)^{i+j}}{(1+q)^{i+j}}.
```

Indeed before scaling the four possibilities in order $`00,10,01,11`$ give $`F_{l-1},uF_{l-2},uF_{l-2},u^2F_{l-3}`$ for $`l\ge3`$. For lengths one and two they give respectively $`(1,0,0,u)`$ and $`(1,u,u,0)`$, as required. Choose the second numerator term on $`S`$. Summing over zero or one selected incidence at each free vertex gives $`1+q-d_S(v)-qd_R(v)`$ including its vertex factor. Both ends of a loop compete for that same vertex. At covered vertices no incidence may be chosen. The used paths leave a factor $`(1-q)/(1+q)`$ each besides their sign and monomial, with denominators cancelled by $`|W|=|U|`$ vertex factors. This proves the identity.

The empty collection cancels between orders. Each remaining signed copy contributes the Laurent exponent triple

```math
(\ell(U)-2k,\ h_a(Q),\ \ell(U)+2\ell(S)+2j).
```

Thus cancellation at each triple is equivalent to the pairing equations, so far for unrestricted vectors.

**Bounding the witnesses.** Let $`v=(a,a')`$ be an actual nonsimilar collision, $`d=2r`$. Take the coordinate forms, the individual cycle sums on each side, both sum and difference of the two evaluations on each cycle, and every difference of two collection sums on either or both sides. Coefficients have magnitude at most two because no collection uses a chord twice. Impose on each form its weak sign at $`v`$, imposing equality at zero. The cone lies in one orthant and $`v\ne0`$.

Slice by $`\sum |x_i|=1`$, linear there. At a vertex of this bounded section there are $`d-1`$ independent tight homogeneous rows, since otherwise a small perturbation in both directions within the slice is possible. Signed maximal minors, with overall sign chosen on the ray, give an integral generator of norm at most $`2^{d-1}(d-1)!`$ in the maximum norm. The normalized point is a convex combination of vertices (split nonvertices along a line to lower-dimensional faces), using at most $`d`$ by eliminating affine dependences. Consequently $`v=\sum_{i=1}^p\lambda_i u_i`$ for these generators, $`p\le d`$, $`\lambda_i>0`$.

Subtract a nonnegative even integer from each coefficient to leave it in $`(0,2]`$. The resulting vector is integral and unchanged modulo two. Each form keeps its strict sign or zero and cannot increase in magnitude, since all summands have compatible signs. The maximum coordinate magnitude is at most $`2d\,2^{d-1}(d-1)!=B`$. Thus cycle feasibility, failure of both sign choices in a witnessing block and every matched exponent equality persist. Conversely any satisfied system realizes a nonsimilar pair with equal polynomials. This proves the theorem.

**Corollary (proved).** When every length is at least $`2+rB`$, only parities and bounded-offset subset equalities matter. On replacing all lengths by $`p\ell_e`$, the answer is constant for each parity once $`p\ge 2+rB`$ and $`p>2b`$, since a nonzero integer difference multiplied by $`p`$ then exceeds every offset in magnitude.

## 3. Parallel paths

Let $`\Theta(l_1,\ldots,l_k)`$ consist of $`k\ge3`$ internally disjoint paths with common distinct terminals, of positive lengths with at most one length one.

**Theorem 2 (proved).** Equality $`D=N`$ holds precisely when the lengths are pairwise distinct or the multiset is $`\{1,2,2\}`$. In all cases

```math
N=\frac{\prod_i l_i-\prod_i(l_i-1)+
{\bf1}_{\text{all lengths of one parity}}}{2}.
```

**Proof.** Count forward edges $`p_i`$ from the first terminal towards the second and put $`s_i=2p_i-l_i`$. Cycle sums are $`s_i-s_j`$. A tuple in $`0\le p_i\le l_i`$ is attainable unless some path is wholly forward and another wholly backward, exactly the directed-cycle obstruction. Equal signed sums identify tuples differing by common translation of the $`p_i`$. Translate up until one coordinate hits its maximum. All coordinates are then positive by the obstruction, and every such positive tuple attaining a maximum works uniquely as representative. This gives the difference of products. Reversal fixes exactly the class of equal $`s_i`$, possible for common parity by taking all zero or all one respectively for even or odd lengths. This proves the count.

Suppose the lengths are distinct. At most one cycle of length at least three occurs in a permutation since each uses both terminals. With $`L=l_i+l_j`$ write

```math
A_{ij}=t^{(L+s_i-s_j)/2}+t^{(L-s_i+s_j)/2}.
```

For two orders with equal polynomials write $`\Delta_{ij}`$ for the difference of these weights. Deleting this cycle leaves just the internal paths on the other branches. Divide the difference by $`x(xy)^n`$ to obtain

```math
0=\sum_{i<j}(xy)^{-L}\Delta_{ij}\prod_{h\ne i,j} F_{l_h-1}(u),
\qquad u=t/(xy^2).
```

Here $`t,(xy)^{-1},u`$ are independent since they rationally recover $`x,y,t`$. Separate each $`L`$, divide by the product over all paths and use the path formula from Section 2 with $`u=-q/(1+q)^2`$. Removing common factors leaves

```math
\sum_{i<j:\ l_i+l_j=L}
\frac{\Delta_{ij}}{(1-q^{l_i})(1-q^{l_j})}=0.
```

If any numerator is nonzero, take the largest length $`M`$ occurring in a nonzero term. Only one such term contains it since its partner has length $`L-M`$. Multiply by $`1-q^M`$ and evaluate at a primitive root of unity of order $`M`$. All smaller lengths give nonvanishing denominators, forcing that numerator to vanish. This contradiction recovers every labelled distance $`|s_i-s_j|`$. Two distinct coordinates can be aligned by translation and reflection, after which differences of squared distances to them determine all the others. If all coincide the conclusion is immediate. The two orders are therefore similar.

Now swap two branches of length $`a\ge2`$ by an automorphism. Give them $`p=1,2`$ and all others $`p=1`$. The swap preserves the polynomial but changes a labelled distance whenever an untouched coordinate differs from the midpoint $`3-a`$. A remaining length $`b`$ has coordinate $`2-b`$, equal to the midpoint only for $`b=a-1`$. In that case if $`b\ge2`$ use $`p=2`$ there instead. All counts stay positive. The only remaining case is the diamond with lengths $`1,2,2`$. After reversal put the direct edge forward. Each other coordinate $`s_i`$ is zero or two. Up to reflection about one there are two classes, distinguished by the four-cycle's absolute circulation. Indeed the coefficient of $`x^{n-3}y^{n-4}`$ counts precisely the two directions of that square. This finishes the proof.

For instance $`\Theta(1,2,3,4)`$ has two cycles of length five with complementary matching sums $`1+u`$ and $`1+2u`$. Here $`D=N=12`$. Taking lengths $`1,\ldots,k`$ gives unbounded multiplicity of the cycle length $`k+1`$. The distinct-cycle-length condition in [1, Theorem 6.3(iii)] does not cover these examples.

## 4. Two collisions of cycle statistics

**Proved.** Use the spanning cycle $`01234560`$ with chords $`02,03,04,26`$ and orders $`P=0123465`$, $`P'=0132456`$ from smallest to largest. The graph is two-connected and rigid. Degrees five and four fix $`0,2`$. Of the degree-two vertices only $`1`$ neighbours $`0`$, fixing $`1,5`$. Of the degree-three vertices only $`3`$ misses $`5`$, and adjacency to $`2`$ distinguishes $`4,6`$.

The table gives all cycles with changed absolute circulation and their induced complements. To enumerate, deleting $`0`$ leaves cycle $`234562`$ with leaf $`1`$ at $`2`$. Include that cycle and close paths between pairs of $`1,2,3,4,6`$ through $`0`$. The pair $`1,2`$ has one path and each other pair two. Thus there are twenty cycles in total.

| Cycle | Signed sums in the two orders | Complement edges |
|---|---|---|
| 0123 | 2, 0 | 45, 56 |
| 0234 | 2, 0 | 56 |
| 0326 | 0, 2 | 45 |
| 0456 | 0, 2 | 12, 23 |
| 01234 | 3, 1 | 56 |
| 03456 | 1, 3 | 12 |
| 012654 | 2, 0 | none |
| 026543 | 0, −2 | none |

The remaining cycles grouped by their common absolute circulation are

- zero on $`032654`$,
- one on $`012,023,026,034,02654,04326,23456,0126543`$,
- two on $`0126,023456`$, and
- three on $`0123456`$.

Each changed cycle has a forest complement, so it cannot occur with another long cycle. For each length, increases and decreases in the directional weight $`t^{(L+h)/2}+t^{(L-h)/2}`$ cancel in pairs with equal matching sums. For length four pair the two-edge paths and the single edges separately. For five each remainder has one edge and for six none. All other collections agree after summing directions. Thus the full polynomials agree while cycle $`0123`$ witnesses nonsimilarity.

**Proved.** Keep only chords $`02,04`$ and take orders $`0136542,0143265`$. The cycles $`012,01234,0123456,0234,023456,0456`$ (close the paths between neighbours of $`0`$ after deleting it) give respectively

```math
(1,1,-1,0,-2,-2),\qquad (1,-1,-1,-2,-2,0).
```

The single-cycle distributions by length and absolute circulation agree. The change from balanced to unbalanced on $`0234`$ has complementary edge $`56`$, and the opposite change on $`0456`$ has edges $`12,23`$. Every cycle uses $`0`$. The first polynomial minus the second is therefore $`x^3y(t^2-2t^3+t^4)`$. This shows why even complete single-cycle distributions may lose information.

## 5. Numerical checks

All calculations in [the saved log](output/check.txt) use integers. No calculation is needed for the proofs above. The program generates supported permutations by testing all bijections. It compares full coefficient arrays packed as integers in base greater than $`n!`$, running over orders with vertex zero first. A cyclic shift preserves every cycle sum. For two-connected graphs it evaluates $`N`$ independently by the connected spanning sum of Section 1.

- All unlabelled two-connected graphs on four, five and six vertices, generated by edge subsets modulo relabelling within sorted degree groups, gave respectively 2 of 3, 2 of 10 and 2 of 56 successes. These were precisely the cycle and the cycle with a chord cutting off a triangle, as recorded in [1].
- For all nondecreasing theta tuples with at least three paths and at most eight vertices, the numbers passing for orders four through eight were 1, 1, 1, 2, 4 out of 1, 3, 6, 10, 17. Both the formula for $`N`$ and Theorem 2 agreed in all 37 cases.
- The two graphs in Section 4 gave $`(N,D)=(22,21),(9,9)`$. The program checks rigidity in the first and both polynomial differences, and verifies the changed signed sums in the first and all signed sums in the second.
- For eight path systems specified in `identities` in the program, the full Laurent coefficient maps from supported permutations and from the core formula agreed in natural and even-then-odd order. These include loops, parallel edges, a bridge, an isolate and disjoint cycles. On each expansion the program also compared all orders with all fundamental coordinates within the fundamental bounds filtered by every cycle test. Both methods gave 6, 4, 24, 16, 6, 6, 7, 12 signed vectors respectively.
- Negative controls rejected counting loops once in degrees, permitting saturation on nonfundamental cycles, assigning a unique long-cycle count to each monomial, inferring labelled absolute circulations from polynomial equality and inferring polynomial equality from single-cycle distributions.

The tests do not enumerate the full cone reduction or forbidden lists, or all seven-vertex graphs. I did not determine the smallest possible witness bound or construct a fast implementation for large cores.

## 6. Sources and scope

1. Daniel Yaqubi and Madjid Mirzavaziri, *Excedances of graph-supported permutations and the order of the vertices*, [arXiv:2612.39302v1](https://arxiv.org/pdf/2612.39302v1), especially Definition 2.1, §6 and [Question 8.4](https://arxiv.org/html/2612.39302v1#S8).
2. [Tianyu He, *Order-Independence of the Eulerian–Stirling Polynomial at All Non-Trivial Real Parameters*](https://hexagonmath.org/2612.07173v1).

On 27 December 2026 JST I checked the source definitions and question in the HTML and PDF. I searched the identifier, title, “Question 8.4”, “theta graphs”, “subdivision”, “similarity” and “Eulerian–Stirling” in combinations, including indexed arXiv, OEIS, Left to Solve pull requests, Hexagon, [the repository](https://github.com/the-omega-institute/trureturing) and [Luminary Research Archive](https://research.luminaryoddities.org). I inspected the two landing pages and the archive's new listings. The follow-up [2] concerns Question 8.3. I found no public answer matching these results in the material searched. I did not inspect every repository file, pull request or archive entry, audit the proofs of [2], or read or run the prior calculation code. The searches cannot establish priority.

## Changes

- 2026-12-27 (version 1). First version.
