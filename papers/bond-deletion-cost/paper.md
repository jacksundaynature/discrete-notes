# Extension complexity of bond polytopes after a deleted-edge 2-sum

2026-12-27 (version 1)

> **Status.** AMR-2026-408, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The cycle lower bound uses a finite rectangle search. The other graph computations are checks. Nothing in Lean. A separate OpenAI Codex session ([ANS-3355](../../reviews/ANS-3355-codex-review-AMR-2026-408.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the expanded proofs, independently repeated graph enumerations and inspected the saved rectangle search. The overlap reviewer did not rerun the rectangle search. The paper now identifies the earlier splitting argument and the two-cycle example. The publication edits received no further referee review. Kolman and Tiwary’s retained sum gives constant overhead by projection. Two cycles of length at least six already give excess −4. The interval formula follows from Liu’s splitting lemma. Liu also attributes the lower bound to Shitov. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## Abstract

Kolman and Tiwary [1, p. 13] discuss additivity of bond extension complexity when the shared edge is removed. For two nonbridges, projection gives an upper bound of the sum plus two. For any connected graph $`F`$ paired with a book of $`r\ge2`$ triangles, the excess over the sum lies between $`q_e(F)-c(F)-2`$ and $`q_e(F)-c(F)`$. Here $`c`$ counts facets in a minimum lift and $`q_e`$ allows the root nonnegativity inequality for free. Under the affine recovery condition of Theorem 3 the excess equals $`q_e(F)-c(F)`$. Both zero and minus one occur for growing 2-connected inputs. With one bridge the excess can tend to minus infinity. A uniform upper bound in that case remains open here.

## 1. The question

Graphs are finite, simple and undirected. A bond consists of all edges crossing a partition into two nonempty shores, each inducing a connected graph. Let $`P(F)={\rm BOND}(F)`$ be the convex hull of their edge incidence vectors. Write $`c(F)={\rm xc}(P(F))`$ for the minimum number of facets of a polytope mapping affinely onto $`P(F)`$. Equivalently, count inequalities in a bounded lift, with equations free. In its affine hull a polytope is described by its facet halfspaces, and each facet requires a defining inequality. An affine output can be included by equations. A point costs zero.

We use two elementary facts. The facets tight at a relative interior point of a nonempty face intersect the polytope in exactly that face. Indeed, all such equalities hold throughout the face by extending segments slightly past the relative interior point. Conversely a segment from any feasible point satisfying them can extend slightly past that relative interior point by strict slack in the remaining inequalities, so its endpoints belong to the face. Thus a face of codimension $`d`$ lies in at least $`d`$ facets. Restricting a lift to the inverse image of a nonempty proper output face saves at least one inequality by imposing tight equalities. Also a bounded polytope of positive dimension $`d`$ needs at least $`d+1`$ facets. In affine hull coordinates, at most $`d`$ outward normals either admit a common nonzero orthogonal direction or are independent and admit a direction with all inner products $`-1`$. Either gives an unbounded ray.

Connected graphs $`G_1,G_2`$ intersect exactly in vertices $`u,v`$ and edge $`e=uv`$. Put $`H_i=G_i-e`$, $`K=G_1\oplus_e G_2=G_1\cup G_2`$ and $`G=G_1\oplus_e^-G_2=K-e`$. Assume $`G`$ connected. Define

```math
D=c(G)-c(G_1)-c(G_2).
```

Between Questions 1 and 2, Kolman and Tiwary [1, p. 13] suggest that additivity fails for deletion. Question 2 asks for a description in terms of the summands’ inequalities. We distinguish exact equality, bounded absolute error and a uniform upper bound on $`D`$. Theorem 4 of [1] gives constant overhead for the retained sum. Lemma 6 uses augmented polytopes of deleted subgraphs, recording separation across nonedges. Our input costs are for the original graphs.

For two nonbridges, the projection observation below combined with [1, Theorem 4] already gives an upper bound with constant overhead. Exact equality can fail even for two cycles. For $`m,n\ge6`$, deleting their common edge gives $`C_{m+n-2}`$, so [2, Theorem 1.1] and the cycle identification in §4 give $`D=-4`$. Our main quantitative question is how the cost changes when one summand is a book and the other is arbitrary.

## 2. Projection and its limit (proved)

**Proposition 1.** If $`H_i=G_i-e`$ are both connected, then $`P(G)`$ is obtained by dropping coordinate $`e`$ from $`P(K)`$, and $`D\le2`$.

Adding $`e`$ preserves both connected shores. Deleting it from a bond partition of $`K`$ leaves both induced shores unchanged if the terminals are separated. Otherwise the connected shore avoiding both terminals lies in a single summand, since the summands meet only at the terminals. The other $`H_i`$ supplies a replacement path on the terminal shore. Taking convex hulls proves projection.

**Scaling rule.** For a nonempty bounded lift $`U=\{y:Ay\le b,\ Cy=f\}`$ include all output coordinates in $`y`$ and replace the right sides by $`tb,tf`$. For $`t>0`$ this gives $`tU`$. At zero any nonzero solution would give a ray from each point of $`U`$, so only zero is feasible. At $`t<0`$ a solution $`y`$ would give $`y+(-t)y_0=0`$ for every $`y_0\in U`$ by adding scaled systems. This is impossible when $`U`$ has two distinct points. Scales restricted to the unit interval give a bounded system even for a point.

Here is the count with explicit constants. Split the input bond vectors by $`x_e=0,1`$ into $`A_i,B_i`$ respectively, dropping $`e`$ after splitting. The output vectors are

```math
(A_1,0),\qquad (0,A_2),\qquad B_1\times B_2.
```

Each zero denotes a zero block. With terminals together, restrict to the active summand. The edge $`e`$ there replaces all excursions through the other summand, and conversely the other summand can be put entirely with the terminals. With terminals separated, each component of a restricted shore must reach its unique terminal, the only possible attachment on that shore. Conversely the local shores glue at their respective terminals. This proves the list for $`K`$ after dropping $`e`$, hence for $`G`$.

Scale a minimum lift of each input by $`t_i`$, multiplying constants in all constraints by $`t_i`$. With scaled outputs $`x^i`$ impose

```math
t_1\le1,\qquad t_2\le1,\qquad x^1_e=x^2_e=t_1+t_2-1=s.
```

Each $`G_i`$ contains a cycle and has distinct bonds. Indeed, cutting a spanning tree at different edges gives distinct bonds, each containing just its own tree edge among the tree edges. Thus $`0\le t_i\le1`$ by the scaling rule and the lift is bounded.

Decompose each scaled output into input bonds of total mass $`t_i`$. The separating masses both equal $`s\ge0`$. When $`s>0`$ pair weights $`\alpha,\beta`$ across these lists with mass $`\alpha\beta/s`$, preserving both marginals. At $`s=0`$ no pairing is needed. The remaining masses $`1-t_2,1-t_1`$ give the first two types. Together with $`s`$ these sum to one. Conversely the three types lift with scales $`(1,0),(0,1),(1,1)`$. Forget both root coordinates. Only the two scale upper bounds cost extra.

**Local bonds.** The distinction in [1, Lemma 2, Case 4, pp. 4–5] matters. Take two triangles with third vertices $`a,b`$. In edge order $`ua,av,ub,bv`$, isolating $`a`$ in the square gives $`(1,1,0,0)`$ since $`u,b,v`$ form a path. Removing both crossing edges from the local path $`u,a,v`$ leaves three components. The original triangle supplies the bond because $`uv`$ connects the complement. Requiring a local bond of the deleted graph here would lose a vector. This example alone leaves the numerical bound of [1, Lemma 6(2)] undecided.

**Proposition 2.** If $`H_1`$ is connected and $`e`$ is a bridge of $`G_2`$, then

```math
c(H_1)\le c(G)\le c(H_1)+c(G_2)+2.
```

Write $`G_2-e=U\sqcup V`$, where $`U,V`$ attach to $`H_1`$ at $`u,v`$ respectively. In a union at one vertex the shore avoiding that vertex lies in a single piece. Restriction there gives a bond since excursions through the other piece return to the same attachment. Conversely put the other piece with the attachment. Applying this twice, the output is the convex hull of the zero-padded $`P(H_1)`$ and the zero-padded face $`x_e=0`$ of $`P(G_2)`$ with $`e`$ dropped. Indeed the latter list comes from $`U,V`$ joined by the bridge, excluding the bridge cut itself.

Omit the second set if empty, as for $`G_2=K_2`$. Otherwise its vectors have positive coordinate sum in the second block. Minimizing this sum exposes the first set, proving the lower bound. The second set costs at most $`c(G_2)`$ by face restriction and projection. Scale lifts of the two sets by $`t,1-t`$ with $`0\le t\le1`$ and add the scaled outputs. This describes their convex hull by the scaling rule and costs at most two extra inequalities.

Consequently a uniform upper bound on $`D`$ is equivalent to $`c(H)\le c(H+uv)+O(1)`$ for every connected $`H`$ and nonedge $`uv`$. Use Propositions 1–2 in one direction and pair $`H+uv`$ with the single edge in the other. A two-edge path also works by the face bound. Two bridges would leave two components, giving only the zero vector under the two-shore convention.

In the one-bridge case projection from $`K`$ works exactly when at least two components of $`H_1-\{u,v\}`$ touch both terminals. Every component touches a terminal, and the interior of a simple terminal path in $`H_1`$ lies in one component touching both since $`uv`$ is absent. The attachments from $`G_2-e`$ cannot supply a terminal path. With two, a connected shore avoiding both terminals leaves one such path intact. With just one, isolate that whole component. The complement is connected using $`e`$ and disconnects upon deletion. The projected cut cannot equal another partition's vector since on a connected graph edge differences determine binary labels up to complementation. A binary point in a convex hull of binary vectors must occur among them.

## 3. Replacing an edge by parallel paths (proved)

Write $`T_r`$ for the book with spine $`e=uv`$ and $`r`$ two-edge paths $`uw_jv`$ on distinct new vertices. Let $`F`$ be any connected graph containing $`e`$. Write $`q_e(F)`$ for the least number of paid inequalities in a bounded lift of $`P(F)`$ when the output inequality $`x_e\ge0`$ is free. Thus $`c(F)-1\le q_e(F)\le c(F)`$ by restoring the inequality.

**Theorem 3.** For $`r\ge 2`$ and $`L=F\oplus_e^- T_r`$,

```math
c(T_r)=3r,\qquad
3r+q_e(F)-2\le c(L)\le 3r+q_e(F).
```

The upper endpoint is attained if some linear functional $`a`$ satisfies $`a x=1`$ on $`P(F)`$ and $`a_e\ne r/2`$. In particular $`-3\le D\le0`$ in general for these pairs, with $`D=q_e(F)-c(F)\in\{-1,0\}`$ under the functional hypothesis.

### 3.1. Interval costs

For a polytope $`P`$ let $`q(P;S)`$ count paid inequalities as above with a finite set $`S`$ of valid affine inequalities free. For affine $`h\ge0`$ on $`P`$, positive somewhere, set

```math
W=\{(x,d):x\in P,\ -h(x)\le d\le h(x)\}.
```

Then

```math
q(W;S)=2+q(P;S\cup\{h\ge0\}),
```

where the free inequalities on the left use only $`x`$. For the upper bound the two interval inequalities imply the additional free inequality.

This formula is the bounded-lift formulation of a slack-matrix splitting argument. See Liu [3, Theorem 3 and Lemma 5], who also credits the lower bound to Lemma 6 of manuscript 6.1 in [4]. The two interval slacks split $`2h`$ into two nonnegative parts. We give a direct proof allowing arbitrary free output inequalities and repeated use of the same height.

For the reverse bound work in the affine hull of a minimum lift, discarding redundancies. Consider the inverse faces of $`d=\pm h(x)`$. Each is proper and projects in $`x`$ onto all of $`P`$. Hence no free facet contains either inverse face. If one has codimension at least two, at least two paid facets contain it, since a face is cut out by its containing facets. Restrict to that face by equations and save both. Otherwise the two inverse faces are distinct facets. In the lift's affine hull their facet slacks are positive multiples of $`h-d,h+d`$, respectively, because the zero hyperplanes agree. Set $`d=0`$ and replace these two inequalities by the free $`h\ge0`$. This recovers the exact section and projects to all of $`P`$. This proves the formula, including when $`h\ge0`$ was already free.

### 3.2. Retaining the direct edges

For a nonempty set $`I\subseteq E(F)`$ add $`r_f\ge1`$ internally disjoint paths of length two at each $`f\in I`$, using fresh vertices throughout. Let $`R=\sum r_f`$ and $`q_I(F)=q(P(F);\{x_f\ge0:f\in I\})`$. With all direct edges retained the cost is

```math
3R+q_I(F).
```

Indeed, first take the base

```math
Q=\{(x,d): x\in P(F),\ -x_f\le d_{fj}\le x_f,\quad f\in I,\ 1\le j\le r_f\}.
```

Its cost is $`2R+q_I(F)`$ by iteration. Every edge occurs in a bond by taking a spanning tree through it and cutting the tree there. Use coordinates $`(x_f+d_{fj})/2,(x_f-d_{fj})/2`$ on the path, keeping all old coordinates.

This represents the convex hull of bonds having old vertices on both shores. When the ends agree the new vertex must join them, and when they differ it can choose either side. Connectivity on old vertices is equivalent to that of the old induced shores since paths can be expanded and contracted. For fractional points decompose $`x`$ into bond vectors. When $`x_f>0`$ the total crossing weight is $`x_f`$. On those terms choose each sign independently with positive-sign probability $`(1+d_{fj}/x_f)/2`$. Inactive paths have zero difference, as forced throughout when $`x_f=0`$. This realizes every point of the base by convex combination.

A shore without old vertices must be one new vertex. Each isolation works and gives an apex with ones on that path alone. In a convex combination let $`z`$ be the base output in old coordinates multiplied by the total base weight, $`s_{fj}`$ the sum on a path, and $`\lambda_{fj}`$ its isolation weight. Then

```math
s_{fj}=z_f+2\lambda_{fj}.
```

The old coordinates give $`z`$, so every weight is affine in the output. The path differences give the scaled interval coordinates. Each apex therefore lies outside the affine hull of the base and all preceding apices, as witnessed by its weight. We obtain $`R`$ successive pyramids.

A pyramid over a positive-dimensional polytope costs one extra inequality. Scale its bounded lift by $`t\le1`$ and use apex weight $`1-t`$, with nonnegativity of scale automatic as in Proposition 1. Conversely restriction to the inverse face of the base saves at least one facet. Here $`Q`$ has positive dimension since at least one interval can open. Taking $`F=K_2`$ gives $`q_e(F)=0`$ since its bond polytope is a point, hence $`c(T_r)=3r`$.

### 3.3. Losing the direct coordinate

For a single bundle with $`r\ge2`$ the same bond list with the root coordinate forgotten is exact. A path through another new vertex survives any isolation, and paths inside a shore still replace the direct edge when both endpoints agree. Projection gives the upper bound. Under the hypothesis on $`a`$, the total base weight is $`az`$. Adding the isolation weights gives

```math
\sum_{g\ne e} a_g z_g+a_e z_e+
\tfrac12\sum_{j=1}^r(s_{ej}-z_e)=1.
```

This recovers $`z_e`$ affinely, giving the same cost as with the edge retained. More generally, with several bundles of size at least two and any direct edges omitted from those bundles, the retained cost is exact whenever each missing coordinate is a linear function of the retained old coordinates on the span of the old bond vectors. Those relations apply to $`z`$ too.

For the unconditional lower bound take the face where the first edge of the first path has coordinate zero. It excludes its own apex and fixes the sign on that path whenever active. The second coordinate of this path now gives $`z_e`$ exactly. Thus the face is affinely isomorphic to the construction **retaining** the edge with $`r-1`$ paths, by using this second coordinate as the direct edge. Its cost is $`3(r-1)+q_e(F)`$. It is proper since the excluded apex exists. Restricting a lift to this face saves at least one facet. This proves Theorem 3.

In general the equal path sums on the base only recover differences of apex weights after deletion. For example, $`K_4`$ has seven bonds (four singletons and three balanced cuts). Their affine dimension is six. Indeed if a linear form takes constant value $`b`$ on them, its weighted degrees equal $`b`$, and each pair cut gives $`2b-2a_{ij}=b`$, forcing $`b=0`$ by the degree equations. For three paths the base has dimension nine since path sums recover the old root on the base and each difference varies independently over a separating vector. The two differences $`s_{e1}-s_{e3},s_{e2}-s_{e3}`$ vanish on the base and take independent pairs of values on the first two apices. The output thus has dimension at least eleven and only eleven coordinates, precluding dimension twelve. This defeats the unrestricted pyramid argument. The dimension drop alone gives no strict saving in lift size.

## 4. Exact excesses (proved, using §4.1)

**Corollary 4.** Both $`D=0`$ and $`D=-1`$ occur with both input graphs 2-connected and of arbitrarily large order.

On a cycle $`C_k`$ the bonds are exactly the pairs of edges, since the shores are complementary arcs. Thus $`\sum_i x_i=2`$ and $`0\le x_i\le1`$ describe its polytope. Two fractional coordinates could be perturbed oppositely, and exactly one fractional coordinate is impossible. In Theorem 3 take all coefficients equal to $`1/2`$.

For $`k\ge6`$ we use $`c(C_k)=2k`$ [2, Theorem 1.1], proved again in §4.1 with a finite computation. The box description above saves one paid inequality with the root bound free. Restoring it gives the reverse bound, so

```math
q_e(C_k)=2k-1,\qquad c(C_k\oplus_e^-T_r)=2k+3r-1.
```

This gives $`D=-1`$. For example, the two costs 12 and 9 give 20 when $`k=6,r=3`$.

For the triangle, the three upper bounds and sum equation describe a triangle of cost three. If two paid inequalities and $`x_e\ge0`$ sufficed, a lift of dimension at least two would have at most three facets. By §1 the dimension must equal two and all three inequalities must define facets. Such a lift would therefore be a triangle projecting bijectively, yet $`x_e=0`$ is a single vertex and would have to be a facet. Thus $`q_e(C_3)=3`$ and the output costs $`3r+3`$, for instance 12 at $`r=3`$.

For equality with both inputs growing, pair $`T_s,T_r`$ at their spines, $`s,r\ge2`$. The result is $`K_{2,s+r}`$, also obtained from a single edge by replacing it with $`s+r`$ paths. The functional on the point $`x_e=1`$ with coefficient one satisfies Theorem 3 since $`s+r>2`$. Therefore

```math
c(T_s\oplus_e^-T_r)=3(s+r)=c(T_s)+c(T_r).
```

All these inputs remain connected after the loss of any vertex, by inspection of the cycle or the paths and spine.

For one bridge take $`C_n`$, $`n\ge6`$, and a path with $`t\ge2`$ edges rooted at an end edge. The result is a tree with $`n+t-2`$ edges. Tree bonds are singleton edges since two crossing edges between connected shores would create a cycle. A tree with $`m\ge2`$ edges therefore has a simplex of cost $`m`$ by the dimension bound. Thus

```math
D=(n+t-2)-2n-t=-n-2.
```

For $`n=6,t=3`$ the costs are 12 and 3 at input and 7 at output. This rules out bounded absolute error in the connected convention.

### 4.1. The cycle lower bound (computer-assisted proof)

We include the two-subset hypersimplex argument of [2, Propositions 2.6 and 3.3] with a direct enumeration for the small cases. Write $`\Delta_n`$ for the box section of sum two in $`n`$ coordinates. Its dimension is $`n-1`$ by the strictly interior box point with entries $`2/n`$ for $`n>2`$.

For each two-element column $`J`$ evaluate rows $`x_i,1-x_i`$ at its incidence vector. Call these rows positive and negative literals respectively. A rectangle is a set of rows times a set of columns with all entries one. Any lift with $`m`$ facets gives a cover of all ones by at most $`m`$ rectangles. Choose a lift point over each column. For each facet take the rows whose inverse zero faces are contained in the facet and the columns whose chosen points avoid it. A zero entry cannot occur in this rectangle. For each one the chosen point is outside that row's inverse zero face, hence misses some facet containing it by §1.

Let $`b_n`$ be the minimum cover size. At $`n=4`$ each rectangle has at most four entries. With $`a`$ required labels and $`b`$ forbidden labels the maximum size is $`(a+b)\binom{4-a-b}{2-a}`$ for disjoint consistent choices, giving at most four for $`a=0,1,2`$. Thus $`b_4\ge24/4=6`$.

**Finite step.** The program `programs/rectangles.py` rules out covers of sizes at most 8 and 11 for $`n=5,6`$ respectively. Here is the exhaustive reduction. Use $`M=8,11`$ in that order. Deleting all columns containing $`i`$ and both rows of $`i`$ leaves the preceding matrix. Every rectangle using row $`x_i`$ disappears. Since $`b_{n-1}\ge M-2`$, at most two rectangles use that row. We use the order-five result before testing order six.

Among minimum covers choose one minimizing the total number of positive row occurrences, then maximizing total entries with multiplicity. Each rectangle includes all columns compatible with its rows. Enlarging column sets preserves the first two criteria. Each positive occurrence covers a column in its row missed by every other rectangle using that row, since otherwise we could delete that occurrence and discard any empty rectangle.

A rectangle requiring two labels $`i,j`$ has only column $`\{i,j\}`$. These pairs form a matching, since two such rectangles at one label cannot cover its $`n-1`$ columns. At each matched endpoint the other rectangle must cover every other incident pair and omit the matched pair by irredundancy. It can use the negative literal of the partner. Include all negative literals outside the pair in the paired rectangle.

Each unmatched label $`i`$ either has one rectangle covering its entire star, with no negative literal, or has two rectangles. In the latter case the neighbor groups for their columns have union all neighbors, and each has an exclusive member. Enumerate each neighbor as first only, second only or both. For each group include all negative literals outside the group and $`i`$. These enlargements lose no coverage. Equal masks of covered negative entries are interchangeable since every such choice covers the positive star.

With $`p`$ matched pairs and $`t`$ unmatched labels using two rectangles, the cost so far is $`n+p+t`$. Relabel pairs consecutively, followed by those $`t`$ labels, then the rest. The program tries every count pair with $`2p+t\le n`$ and $`n+p+t\le M`$, giving 9 and 15 cases respectively. For each it searches the group choices recursively. Entries still missing outside the remaining stars must be covered by rectangles using only negative literals. For each nonempty forbidden set of size at most $`n-2`$ the latter rectangle can use all columns avoiding that set. Branch on every such rectangle covering the first missing entry, remove its entries and decrease the remaining budget by one. Reject when the missing count exceeds that budget times the largest such rectangle size. This necessary test becomes exact when all groups are assigned. Both searches return no cover, proving $`b_5\ge9`$ and $`b_6\ge12`$. The box gives the matching lift bound at six.

**Induction.** For $`n\ge7`$ assume the result at $`n-1`$. In any lift the inverse face of $`x_i=0`$ projects onto $`\Delta_{n-1}`$ after dropping that coordinate. If it has codimension at least two for some $`i`$, restriction saves two facets and proves the bound. Otherwise all $`n`$ inverse faces are distinct facets with inequalities $`x_i\ge0`$ up to positive scaling in the affine hull.

Drop these $`n`$ facets. Each $`x_i\le1`$ still holds. Indeed, average lifts of all columns containing $`i`$. At this point the output has entry one at the chosen label and positive entries everywhere else. If a point of the relaxed lift violated the upper bound, moving slightly toward it would preserve all dropped inequalities and violate the bound in the original lift. The equation $`\sum x_i=2`$ still holds throughout the affine hull. Hence outputs are bounded below by $`3-n`$ coordinatewise. The relaxed lift is bounded too. Otherwise normalize differences from a fixed feasible point along an unbounded sequence and take a convergent subsequence of unit directions. The limit satisfies all homogeneous constraints and has zero output direction, so also respects the dropped bounds along a ray, contradicting original boundedness. The relaxed lift still has dimension at least $`n-1`$ and needs at least $`n`$ remaining facets. This proves the lower bound $`2n`$.

## 5. Finite checks (computed)

Two enumerators give identical sets of edge masks on the instances below. One grows each shore from a vertex. The other enumerates forests with two components and takes their nonempty boundaries. Each such forest has connected shores, and spanning trees of two connected shores give a witnessing forest.

For ordered pairs of connected labelled summands with fixed root 01, disjoint other labels, orders from 2 through 5, sum of orders at most 9 and connected output, we obtained

| Root bridges | Pairs | Projection strictly too large |
|---|---:|---:|
| Zero | 9,645 | 0 |
| One | 11,554 | 10,444 |

The triangle paired with a single edge rejects universal projection. The two-triangle test rejects using only local nonseparating bonds after deletion. For cycles of lengths 3 through 7 with 3 or 4 paths at one omitted edge we checked the entire list from §3 and the dimension increase by the number of apices. The bond count is

```math
r+(k-1)2^r+\binom{k-1}{2},
```

by isolation, separated terminals and unseparated terminals respectively. The two values at $`r=3`$ for $`k=3,6`$ are 20 and 53. We also checked a triangle with three paths each on two edges and one direct edge omitted, and $`K_4`$ with three paths at one edge. For $`K_4`$ the dimension gain drops from three to two when the root is omitted. All ranks use rational elimination.

For every connected labelled rooted input of orders 2 through 5 with edge 01 fixed (442 graphs), we checked the full deleted list for $`r=2,3,4`$. On each of these 1,326 instances we removed the fixed zero coordinate on the face in §3.3 and compared the whole resulting set with a fresh enumeration with the direct edge retained and one fewer path. All matched bijectively. These graph checks concern incidence vectors and dimensions. The separate rectangle search in §4.1 supplies the finite part of the cycle lower bound.

## 6. Scope and sources

**Open here.** The upper bound with an arbitrary bridge partner reduces to the one-edge comparison in §2. The interval of width two in Theorem 3 leaves the exact value undetermined without further hypotheses. We give no general lower bound within a constant of the sum for two nonbridges and no general description in terms of the summands’ inequalities for Question 2.

**Coverage.** We checked the relevant sum discussion and closing questions in [1] and the hypersimplex argument in [2, §§2–3]. We did not audit the rest of either paper, rerun the original literature searches, inspect all related work or optimize arbitrary lifts by software. The finite proof in §4.1 uses the distributed search. The other graph enumerations are cross-checks. No formal verification was performed.

1. P. Kolman and H. R. Tiwary, [Bond Polytope under Vertex- and Edge-sums](https://arxiv.org/pdf/2601.11119v2), version 2, especially pp. 1–7 and 13.
2. F. Grande, A. Padrol and R. Sanyal, [Extension Complexity and Realization Spaces of Hypersimplices](https://arxiv.org/pdf/1601.02416), Theorem 1.1 and Propositions 2.6 and 3.3.
3. M. Liu, [Unbounded savings in the extension complexity of Cartesian products](https://arxiv.org/pdf/2611.33631v2#page=4), 2026-11-27, Theorem 3 and Lemma 5, pp. 4–5.
4. Y. Shitov, [Illusions of stolen science. II. Mathematicians](https://www.researchgate.net/publication/417554755_Illusions_of_stolen_science_II_Mathematicians), November 2026, §§4 and 6.1, and the [accompanying collection](https://www.researchgate.net/publication/417555331), manuscript 6.1, cited through [3].

## Changes

Version 1 (2026-12-27). The separate OpenAI Codex draft review found no gap or error. The overlap reviewer checked the expanded arguments. All statements were retained. We made the dependence of the exact excess on $`q_e(F)`$ explicit, detailed the scaling, coupling and bridge arguments, and supplied a reproducible proof of the cycle cost. The path-face check now compares complete coordinate sets. The general book interval has width two, with equality at its upper end under recovery. The uniform single-edge deletion bound remains open here.
