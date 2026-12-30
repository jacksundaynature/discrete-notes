# Facets of bond polytopes after common-edge deletion

2026-12-27 (version 1)

> **Status.** AMR-2026-409, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proofs are by hand. Graph calculations test the descriptions. Nothing in Lean. A separate OpenAI Codex session ([ANS-3357](../../reviews/ANS-3357-codex-review-AMR-2026-409.md)), the same kind of system as the author, reviewed a draft of version 1 and returned WRONG. Another OpenAI Codex session checked the sources and overlap with earlier work. The draft gave the second component of the side-two column the wrong sign. The overlap reviewer checked the corrected sign and counterexample and found a mislabeled slack in §4. The example now assigns slack two to B₁₁ in the first block. This last edit received no further referee review. The inequality rule follows from the source decomposition and projection. The proof of sharpness uses unequal local slacks. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## Abstract

We describe the bond polytope obtained by identifying a common edge of two connected graphs and deleting it. If both graphs have a replacement path, our matching rule uses at most three input rows per facet. Some facets require three when the inputs are local facet rows. For $`k\ge2`$ summands with replacement paths the corresponding sharp bound is $`k+1`$. We count the facets for $`k`$ copies of $`K_4`$ sharing the deleted edge, with and without the origin. If just one deletion is connected, we give a path correction and characterize when it can be omitted. For two summands with both deletions connected, the extension complexity is at most the sum of the two input extension complexities plus two. We leave the additive estimate open when exactly one deletion is connected.

## 1. Question and conventions

We address the description requested by Petr Kolman and Hans Raj Tiwary in [Bond Polytope under Vertex- and Edge-sums, v2, §6, Question 2, p. 13](https://arxiv.org/pdf/2601.11119v2#page=13). In their notation $`G=G_1\oplus_e^-G_2`$. They ask

> What is the description of $`\mathrm{BOND}(G)`$ (possibly in terms of the inequalities describing $`\mathrm{BOND}(G_1)`$ and $`\mathrm{BOND}(G_2)`$)?

Use finite simple connected graphs $`G_i`$ meeting pairwise in exactly the vertices $`u,v`$ and the edge $`e=uv`$. Put $`H_i=G_i-e`$, retaining all vertices, and $`G=\bigcup_i H_i`$. We use $`k\ge2`$ summands. Write $`x_i`$ for the coordinates on $`E(H_i)`$ and $`z`$ for the local coordinate of $`e`$. A bond is the crossing edge set of a partition into two nonempty shores inducing connected graphs. Its incidence vector is a point of the bond polytope, the convex hull of these vectors. We also treat the convention adjoining zero throughout. The source uses connected shores and minimal cuts on p. 1, while its $`K_4`$ example on p. 6 has the facet counts for the convention including zero. The latter convention arises when the empty graph counts as connected. [Chimani, Juhnke-Kubitzke and Nover, §2](https://arxiv.org/pdf/2012.06288#page=4)

The source defines the two operations on p. 2 and uses connected summands in Lemma 2. Its augmented polytope records additional vertex pairs by their shore separation, even when the corresponding edge is absent. Our inputs use the actual edge $`e`$. This matters because deleting an uncut edge can disconnect a shore. Lemma 2(3–4) gives the two-summand bond decomposition and Lemma 6 bounds extension complexity using subgraphs. We prove the needed decomposition directly. [Source, pp. 4–7](https://arxiv.org/pdf/2601.11119v2#page=4)

## 2. The inequality rule

**Theorem 1 (proved).** Assume at least two $`H_i`$ are connected. Take any complete finite inequality descriptions of $`P_i=\mathrm{BOND}(G_i)`$, counting each equation in both signs. For each singleton input include the row $`0\le1`$ if absent. For each row write

```math
a x_i+c z\le b,\qquad t=b-c.
```

For purposes of combining rows, keep the pair $`(b,t)`$ alongside $`a`$. Choose nonnegative weights $`w_j`$ on the rows and let $`b_i,t_i`$ denote the weighted totals on side $`i`$. Impose

```math
b_1=\cdots=b_k=\beta,\qquad \sum_i t_i=\beta. \qquad (1)
```

Use just those nonempty supports on which the homogeneous system in the weights has a one-dimensional kernel spanned by a strictly positive vector. For each such support print

```math
\sum_i\left(\sum_{j\ {\rm on}\ i} w_j a_j\right)x_i\le \beta. \qquad (2)
```

These inequalities describe the required hull. Each uses at most $`k+1`$ rows.

**Two summands.** Let $`c_i=b_i-t_i`$ be the total flag coefficient on side $`i`$. For $`k=2`$, eliminate $`\beta`$ from (1) using $`\beta=b_2`$. The two equations become

```math
b_1-b_2=0,\qquad -t_1+b_2-t_2=-t_1+c_2=0.
```

Thus the columns for a row $`a x_i+c z\le b`$ are

```math
\begin{pmatrix} b \\ -t \end{pmatrix}
\quad\text{on side 1},\qquad
\begin{pmatrix} -b \\ c \end{pmatrix}
\quad\text{on side 2}.
```

Test single zero columns, pairs pointing in opposite directions and rank-two triples with a positive dependence. For columns $`d_1,d_2,d_3`$ of rank two, expansion by minors gives the kernel vector $`(\det(d_2,d_3),\det(d_3,d_1),\det(d_1,d_2))`$. Accept it when all entries have the same strict sign and take absolute values. For $`N`$ rows in total, including any appended rows, there are at most $`N+\binom N2+\binom N3`$ candidates.

**Proof.** Drop the edge coordinate from local bonds avoiding and using $`e`$ to obtain sets $`A_i`$ and $`B_i`$ respectively. Include zero in $`A_i`$ under the zero convention. Write $`\iota_i`$ for insertion into block $`i`$ with zeros elsewhere. The global vectors are

```math
V=\bigcup_i \iota_i A_i\ \cup\ \prod_i B_i. \qquad (3)
```

When the terminals lie together, the opposite shore lies in one block by connectivity. Excursions of the terminal shore through other blocks can be replaced by $`e`$ locally. Conversely, a different connected deletion supplies a terminal path, and every other block attaches to the terminal shore since each component contains a terminal. When the terminals are apart, either shore can leave a block only through its own terminal. Thus its restriction is connected. Conversely glue the oriented local shores at their respective terminals. The edge $`e`$ crosses these cuts and plays no role inside either shore. Each $`B_i`$ is nonempty by cutting a spanning tree containing $`e`$ at that edge.

A matched collection of valid rows gives (2) on each individual class by its bound $`\beta`$ and on the product by summing the bounds $`t_i`$. Conversely, for any valid $`\sum_i a_i x_i\le\beta`$, take $`t_i=\max_{y\in B_i}a_i y`$. The maximizing choices occur together in the product, so their sum is at most $`\beta`$. Increase one to reach equality. Then $`a_i x_i+(\beta-t_i)z\le\beta`$ holds locally by (3). This also works for negative $`\beta`$.

Affine Farkas expresses each valid local row as a nonnegative combination of input rows and $`0\le1`$. For a nonsingleton bounded polytope this extra row is already a nonnegative combination with exact right-hand side. Choose a functional of positive width. Linear programming duality at its maximum and minimum gives combinations whose sum has zero normal and positive constant equal to the width. Scale to one. Every connected deletion here gives a nonsingleton since its original graph contains a cycle and deleting different edges of a spanning tree produces distinct fundamental cuts. Thus only singleton inputs may require the instruction to append $`0\le1`$ and count it in $`N`$.

The multiplier cone is the nonnegative orthant subject to $`k`$ homogeneous equations (1). Any strictly positive solution on its support with kernel dimension greater than one can be perturbed in an independent kernel direction. Subtract a multiple of the solution from the direction so that the coordinate ratios have both signs. Move to the first zero in each direction. The solution is a convex combination of two solutions with smaller support. Iteration proves generation by the stated rays, each using at most $`k+1`$ columns by rank. Thus the printed rows generate all valid rows and describe the hull by separation. Both signs of any affine equation are generated by rows tight everywhere, since nonnegative slacks summing to zero vanish termwise. In a finite description some proper row is tight at a relative interior point of each facet, hence defines it. For an exact filter, the tight points are the tight individual vectors and the product of the locally tight separating sets, since product slacks add. Retain rows whose nonempty sets of tight points have affine dimension one below the hull dimension, keeping affine equations separately. This includes lower-dimensional hulls. ∎

**Sign check.** Take triangles $`uva`$ and $`uvb`$. In local coordinates $`(x,y,z)=(x_{uw},x_{vw},x_{uv})`$ for the respective private vertices $`w`$, the row $`x-y-z\le0`$ has slacks $`0,0,2`$ at $`110,101,011`$ respectively. The first two points span an edge of the local hull. Adjoining zero makes the three vectors and zero affinely independent, with zero also tight. Hence this is a local facet under either convention.

Here the row has $`b=0`$, $`c=-1`$ and $`t=1`$. Both columns equal $`(0,-1)`$. Reversing the sign of $`c`$ in the second column alone would accept unit weights and yield

```math
x_{ua}-x_{va}+x_{ub}-x_{vb}\le0.
```

In the resulting four-cycle the bond isolating $`u`$ leaves the path $`a,v,b`$ on the other shore and gives left side $`2`$. The correct rule rejects the pair because $`t_1+t_2=2\ne0`$. For a valid pair, take $`x+y+z\le2`$ on each triangle. The columns $`(2,-1)`$ and $`(-2,1)`$ match, bounding the sum of all four surviving coordinates by two.

**Extension size (proved).** Let $`\mathrm{xc}`$ count facets of a smallest bounded extension, ignoring equations as in the source. Use masses $`\alpha_i\ge0`$ for the individual classes and a common mass $`z`$ for the product. Impose

```math
\sum_i\alpha_i+z=1,\qquad (x_i,z)\in(\alpha_i+z)P_i. \qquad (4)
```

With nonnegative scales, convex decompositions on each side have mass $`z`$ at flag one and $`\alpha_i`$ at flag zero. Couple the flag-one distributions by their normalized product when $`z>0`$. The remaining terms enter individually. If a scale vanishes, both masses on that side are zero and its coordinates vanish. The reverse construction follows from (3).

Use bounded local extensions with projection coordinates included by equations. Multiply every right-hand side, including those of equations, by the scale $`\lambda_i=\alpha_i+z`$. At zero scale the recession cone is zero. At negative scale, if $`y`$ solves the scaled system then $`y-\lambda_i p`$ is a recession direction for every point $`p`$ of the extension. This is impossible for a nonsingleton. A connected deletion gives a nonsingleton input, so $`z\ge0`$ follows on that side and all scales are nonnegative. The mass equation bounds each scale by one, so the scaled extensions together are bounded. Only the $`k`$ inequalities on the individual masses cost extra. Thus

```math
\mathrm{xc}(\mathrm{BOND}(G))\le\sum_i\mathrm{xc}(P_i)+k.
```

In particular the overhead is two for Question 2 with both deletions connected. This argument uses the original summands and the same three choices of cut type for two sides as in the source's kept-edge construction. The rank bound itself is elementary projection theory. The sharpness and facet enumeration below require determining which local combinations survive projection.

## 3. When only one deletion is connected

**Theorem 2 (proved).** Suppose $`H_1`$ alone is connected. Use the same rule with side 1 replaced by the convex hull of the following faces of $`P_1`$, omitting empty faces.

```math
P_1\cap\{z=1\},\qquad
P_1\cap\{z=0,\ \chi_R x_1=0\}
\quad(R\text{ a simple }u\text{-}v\text{ path in }H_1).
```

Here $`\chi_R`$ is the path incidence row. To work entirely with inequalities, let $`C`$ be the cone of the side 1 rows $`(a,c,b)`$ with the trivial row included. Generate the following cone, using both signs for lineality.

```math
\left(C+\mathrm{span}\{(0,1,1)\}\right)
\cap\bigcap_R
\left(C+\mathrm{span}\{(0,1,0),(\chi_R,0,0)\}\right). \qquad (5)
```

For example, express the same unknown triple as a nonnegative combination in each list, including both signs of the indicated span generators. Eliminate the coefficients, then enumerate rays modulo lineality. The row bound now uses the corrected inputs. The path list can be exponential.

**Proof.** For $`i>1`$ the two components of $`H_i`$ attach individually at $`u,v`$ and $`B_i=\{0\}`$. A connected shore avoiding both terminals must be in a single block. If that block is a bridge block, the rest of the graph supplies the missing path. In block 1, the other shore stays connected exactly when it contains a terminal path after deletion, because the other blocks cannot connect the terminals and deleting one edge from a connected shore can only split it into two components containing opposite endpoints. The separating case of (3) still holds. Thus only $`A_1`$ changes.

On the flag-zero face a path sum vanishes exactly when every path edge is uncut, by nonnegativity. Equality in these face conditions forces equality in every positive term of a convex decomposition, so the faces select precisely the desired vectors. The zero vector, when included, survives. By Farkas, imposing equations on a nonempty face adds their span to the valid rows. For an empty face the infeasibility certificate supplies $`0\le-1`$ and boundedness supplies a finite upper bound for every linear form, so all rows result. Intersecting gives validity on the union, proving (5).

Cutting distinct edges on the terminal path in a spanning tree of the first deletion gives distinct separating cuts, since each crosses only its own tree edge among the tree edges. This path has length at least two, so the corrected input is a nonsingleton. The proof of (1)–(2) now applies. Formula (4) also applies to these corrected inputs.

The correction is dispensable exactly when at least two components of $`H_1-\{u,v\}`$ have neighbors at both terminals. There is at least one by connectivity. The opposite connected shore can occupy at most one component, so a second such component supplies an uncut path. If there is a unique such component, isolate it. The complement is connected using $`e`$ and every remaining component attaches to a terminal. Deletion destroys all terminal paths on this shore. No other block can restore connectivity. Since the final graph is connected, the crossing vector determines the shores up to reversal by propagating labels along a spanning tree and switching at crossing edges. Hence no valid partition gives this vector. The resulting extraneous binary vector cannot appear as a mixture of correct binary vectors, since each positive term must agree coordinatewise. ∎

If every copy is a bridge, the union has exactly two components and the connected-shores hull is $`x=0`$. For disconnected inputs first separate components away from the root edge. Each stays separate. For two final components the only cut vector is zero, and for more the connected-shores hull is empty, in line with the source's Theorem 5 proof on p. 8. If zero is expressly adjoined to an empty hull this gives the singleton zero.

## 4. Sharpness and an exact facet count

**Theorem 3 (proved).** Let $`D_k`$ be the union of $`k`$ copies of $`K_4`$ sharing just $`uv`$ and its endpoints, with $`uv`$ removed. The hull has dimension $`5k`$. Its facet counts by sign of the right-hand side in $`a x\le\beta`$ are as follows.

| Copies | Zero adjoined | Negative | Zero | Positive |
|---|---|---:|---:|---:|
| 2 | no | 12 | 12 | 12 |
| 2 | yes | 0 | 28 | 12 |
| $`k\ge3`$ | no | $`4k\,3^{k-1}`$ | $`6k+8k(k-1)`$ | $`2k\,4^{k-1}`$ |
| $`k\ge3`$ | yes | 0 | $`6k+8k(k-1)`$ | $`2k\,4^{k-1}`$ |

Every positive-right-hand-side facet for $`k\ge3`$ needs $`k+1`$ local facet rows in (1)–(2). Eight of the twelve positive ones for $`k=2`$ need three. These statements hold under both conventions.

**Proof.** Use the edge order $`ua,va,ub,vb,ab`$ on each block. Its individual points are

```math
A_a=(1,1,0,0,1),\quad A_b=(0,0,1,1,1),\quad A_{ab}=(1,1,1,1,0).
```

The separating points are $`B_{ij}=(i,1-i,j,1-j,\lvert i-j\rvert)`$ for binary $`i,j`$. These are all seven nontrivial partitions before dropping the flag. Denote the three individual slacks by $`p,q,r`$ in the displayed order and the four separating slacks by $`s_{ij}`$. From $`B_{00}+B_{11}=A_{ab}`$ and $`B_{01}+B_{10}=A_a+A_b`$ one obtains

```math
2t=\beta-r+s_{00}+s_{11}=2\beta-p-q+s_{01}+s_{10}.
```

Thus $`\beta=p+q-r+s_{00}+s_{11}-s_{01}-s_{10}`$, so $`\beta`$ and $`t`$ are determined. If all slacks vanish then both vanish, and the normal vanishes since the three individual vectors span the subspace with equal first two and equal next two coordinates, while $`B_{10}-B_{00},B_{01}-B_{00}`$ span the two missing directions modulo that subspace. The local row-to-slack map is therefore an isomorphism in seven coordinates.

For ordinary bonds take nonnegative slacks satisfying (1). When zero is adjoined impose also $`\beta\ge0`$. Each slack variable contributes its value times the following pair to $`(\beta_i,t_i)`$.

| Type | Variables | Pair | Multiplicity |
|---|---|---|---:|
| $`P`$ | $`p,q`$ | $`(1,1/2)`$ | 2 |
| $`W`$ | $`s_{00},s_{11}`$ | $`(1,1)`$ | 2 |
| $`N`$ | $`s_{01},s_{10}`$ | $`(-1,-1/2)`$ | 2 |
| $`R`$ | $`r`$ | $`(-1,-1)`$ | 1 |

We enumerate the rays of this cone first, then prove that every one gives a distinct facet. A nonzero support is extreme precisely when the subspace on that support, imposing also $`\beta=0`$ if the extra bound is tight, has dimension one. This follows by the two-sided perturbation argument in §2, with a sufficiently small perturbation when the extra bound is strict.

**Nonzero right-hand sides.** Normalize $`\beta`$ to $`1`$ or $`-1`$. Every block needs a variable, so at most one block has two, by the support bound. Two variables on one block must have independent pairs, since otherwise a perturbation preserves both totals. If each block uses one variable, the sum of the $`t_i`$ can match only for $`k=2`$ and two $`P`$'s or two $`N`$'s, giving four of each sign.

For $`\beta=1`$, the ordinary single choices are $`P,W`$. The exceptional block must attain $`t=1-\sum_{\rm others} t_i\le1/2`$. The independent pairs admitting positive weights at this right-hand side are $`P,W`$ (strictly between $`1/2`$ and $`1`$), $`W,N`$ (above $`1`$), and $`P,R`$ (below $`1/2`$). Hence the exceptional block uses $`P,R`$, with $`R`$ weight $`2\sum_{\rm others}t_i-1`$. For $`k=2`$ the other block must use $`W`$, giving eight choices including the location. For $`k\ge3`$ all four single choices per remaining block work. This gives $`2k\,4^{k-1}`$.

For $`\beta=-1`$ the single choices are $`N,R`$. The exceptional value is at least $`-1/2`$. The feasible independent pairs $`N,R`$, $`P,R`$ and $`W,N`$ give respectively an interior value between $`-1`$ and $`-1/2`$, a value below $`-1`$ and a value above $`-1/2`$. Thus use $`W,N`$. For $`k=2`$ the other block must use $`R`$, giving eight choices. For $`k\ge3`$ all three single choices per remaining block work, giving $`4k\,3^{k-1}`$. In every listed case fixing $`\beta`$ determines all weights, proving extremality.

**Zero right-hand side.** On the section $`\beta=0`$ each block balances positive and negative variables. Split equal masses into opposite-sign pairs by successively exhausting one entry. The types $`P,N`$ and $`W,R`$ give zero $`t`$ and yield $`4+2=6`$ single-block rays per block. Pairs $`P,R`$ and $`W,N`$ give $`-1/2`$ and $`1/2`$ per unit respectively. Balance these across blocks by the same splitting. In one block their sum splits into the two zero types. In distinct blocks they give $`2\cdot4`$ choices per ordered pair, with unique weight ratios at $`\beta=0`$. This exhausts the section. A missing block forces $`\beta=0`$ even without the extra bound. Thus for $`k\ge3`$ all these rays persist, and for $`k=2`$ the four-variable supports survive only with the extra bound, since two equations leave kernel dimension at least two. This gives the zero column of the table.

**Projection and necessity.** In a matched lift, individual global slacks give the local individual slacks. Product slacks are sums of the chosen separating slacks. Every listed support leaves a zero separating slack on every block. The minimum product slack is therefore zero and the minimum with one separating choice fixed recovers its slack. This recovery works for *any* nonnegative lift of the same global row since a zero sum forces every term at a minimizing tuple to vanish. The choices on the other blocks can then be kept at zero slack while varying the fixed block. In particular, a global affine equation lifts to zero local slacks and hence is identically zero. This proves full dimension.

If a listed row decomposes into two valid global rows, lift them by §2. The sum of the lifts is the unique lift just recovered, so extremality forces proportionality. Conversely all valid rows are generated by the list. For a full-dimensional hull of positive dimension, extreme valid rows are exactly facets up to scale. Indeed if the homogeneous tight points have rank below the edge dimension one may perturb the row in both directions by an independent form vanishing there. At facet rank all summands in a decomposition vanish on the facet and hence are proportional. Recovery also distinguishes the listed rays.

For the convention including zero, each positive local unit slack remains extreme. A local pair $`P,R`$ at positive right-hand side needs both a $`P`$ unit and an equal-weight $`P,R`$ pair, since the allowed two-coordinate cone is $`p\ge r\ge0`$ after naming the chosen variable $`p`$. Without zero the local generators are simply unit slacks. In either convention the mixed block has two positive slacks with unequal weights, so it requires both extreme rays of the corresponding two-coordinate cone. No outside slack can cancel in a nonnegative sum. Uniqueness of the lift forces the asserted row counts in both cases. These minima count local facet rows in (1)–(2). If arbitrary valid rows may be prepared for each target, the lift in §2 already combines the terms on each side into one row. The trivial row has strictly positive separating slacks, so it cannot occur in these lifts. ∎

For example on two blocks the following facet requires three rows under either convention.

```math
x_{va_1}+x_{vb_1}+x_{a_1b_1}
-x_{ua_2}-x_{va_2}+x_{ub_2}+x_{vb_2}\le2.
```

Its only nonzero local slacks among the seven per block are $`s_{11}^{(1)}=2`$, $`p^{(2)}=4`$ and $`r^{(2)}=2`$. This is the $`W`$ and $`P,R`$ case. The count establishes sharpness of the number of rows in a certificate. The optimal growth in the total number of input inequalities is a separate question.

## 5. Exact finite checks (computed)

The bundled Python program enumerates nontrivial bipartitions by growing both shores from one seed each along uncut edges. It computes the final hull directly in relative coordinates, starting from an affine simplex and inserting one vertex at a time. A visible and a strictly nonvisible facet contribute a new supporting plane through the point when their intersection is a ridge. The incidence test uses that a ridge lies in exactly two facets. Separately it computes local rows, forms positive dependencies by determinants and filters by integer rank. Both routes share the cut and linear algebra routines. These finite comparisons provide a check on the formulas.

With fixed terminals 0 and 1 we tried all connected labeled simple inputs containing their edge on two through four vertices, renaming internal vertices apart. There are 28 inputs. For each convention, 120 unordered pairs (allowing repetition) with two connected deletions and 195 with just one gave identical vertex lists and facet incidences by the two routes. The generated equations had the expected rank. In 182 of the 195 cases omitting the correction changed the vertex set. We tested the vertex form of (5). Direct hulls for two and three copies gave respectively 36 and 270 facets, or 40 and 162 with zero, including the sign breakdown in Theorem 3.

For the two triangles in §2, the incorrect sign gives left sides $`-2,0,0,2`$ on the four separating points under either convention. The program checks both column pairs in §2 and evaluates the two proposed global rows on the cycle. It also tests three further defective rules under both conventions.

- Requiring a local uncut path on each individual class loses the cut isolating a private vertex on a four-cycle made from two triangles.
- Omitting the correction for a triangle and a single edge accepts both edges of the resulting path together. Its true bonds cut one edge each.
- Stopping at two rows for two copies of $`K_4`$ gives 20 facets, or 32 with zero. It misses the displayed facet in §4 in each run.

## 6. Scope and literature checked

The additive bound uses at least two replacement paths. With one connected deletion and a second summand $`K_2`$, the question already includes arbitrary single-edge deletion. We have neither a polynomial bound for the conversion (5) in terms of the initial row counts nor an unrestricted additive extension bound or a counterexample to one.

**Search record, 2026-12-30 JST.** The version date above is the assigned report date. The initial draft records an examination of the definitions, decomposition, formulations and questions in [arXiv v2](https://arxiv.org/pdf/2601.11119v2), the [journal record](https://doi.org/10.1007/s10878-026-01426-3) and the [author-hosted conclusion, p. 15](https://kam.mff.cuni.cz/~kolman/papers/bond.pdf#page=15). The last discusses the complexity issue without the numbered questions. We cite the v2 wording. The search covered selected proofs in the surrounding literature.

The initial web searches combined the title, arXiv identifier, “bond polytope”, “2-sum”, “common edge”, “facets”, “extension complexity”, “circuit polytope”, matroids and shared copies of $`K_4`$. The initial search included indexed arXiv and OEIS results. The draft records searches for the identifier and “bond polytope” in GitHub code and issues for [the-omega-institute/trureturing](https://github.com/the-omega-institute/trureturing) and [RyGuy108/conjecture-lab](https://github.com/RyGuy108/conjecture-lab), in [pull requests](https://github.com/lefttosolve2/open-math-agents/pulls), and in the [paper index](https://research.luminaryoddities.org/papers) and [graph theory list](https://research.luminaryoddities.org/list/math/graph-theory). One second-repository phrase search in code hit a rate limit. The draft reports no matching solution in the results inspected. Indexing and search coverage are incomplete. The search did not cover every repository file.

For this revision we checked the wording of Question 2 and the empty-graph convention in the linked preprints. We did not repeat the literature search, read the full journal article, implement the cone conversion (5) directly, compute minimum extension sizes or enumerate direct hulls for four or more copies.

## Changes

Version 1, 2026-12-27. The earlier draft printed $`(-b,-c)`$ on side 2 in §2. The second matching equation gives $`(-b,c)`$. We corrected the column, derived it from (1) and added the two-triangle counterexample and regression checks. The original program already used the correct sign. We also specified the local facet rows counted in the sharpness claim and expanded the proofs of the affine equation filter, bounded extension and bridge criterion. The additive bound for the original inputs requires at least two connected deletions.
