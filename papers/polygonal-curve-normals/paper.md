# Sharp bounds for normals to closed polygonal curves in three-space

2026-12-27 (version 1)

> **Status.** AMR-2026-285, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The class-wide sharpness and uniform bounds have written proofs. The additional exact examples in §3 are computer-assisted. A separate session of OpenAI Codex ([ANS-1590](../../reviews/ANS-1590-codex-review-AMR-2026-285.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The reviewer confirmed class-wide sharpness and independently checked the examples. The revision clarified first contact at infinity, added signed crossing gaps and expanded the chain argument. Another separate OpenAI Codex session checked these changes and the revised proof. The publication edits were not reviewed again. [Panina and Siersma, Theorem 2](https://arxiv.org/pdf/2602.06645#page=2) give the lower bounds. [Siersma, §5](https://arxiv.org/pdf/2610.13297#page=13) restates them. No human has checked anything. There is no formal proof and no novelty claim.

## 1. Question and results

Panina and Siersma [1, Definition 1, Theorem 2 and the question immediately following it, p. 2] consider a generic embedded closed curve in $`\mathbb R^3`$. A normal from $`y`$ is a segment $`yx`$ with $`x`$ a local extremum on the curve of $`F_y(x)=\|x-y\|^2`$. Write $`N_P(y)`$ for their number on a polygon $`P`$ and $`M(P)=\max_{y\in\mathbb R^3}N_P(y)`$. Theorem 2 gives $`M(P)\ge8`$ for generic non-planar polygons and $`M(P)\ge10`$ if knotted. The authors ask

> Is the bound in Theorem 2 exact for PL curves with more than 4 edges?

**Theorem (proved).** Both bounds are sharp over the respective classes with more than four edges. For each entry and each indicated edge count $`n`$ there is a nonempty open subset of the ordered vertex space $`(\mathbb R^3)^n`$ consisting of embedded non-planar polygons of that type satisfying the entry.

| Type | Exact maximum | Uniform upper bound |
|---|---|---|
| Unknot | $`M=8`$ for $`5\le n\le10`$ | $`M\le10`$ for every $`n\ge5`$ |
| Trefoil, allowing reflection | $`M=10`$ for $`6\le n\le11`$ | $`M\le12`$ for every $`n\ge6`$ |

The pentagon and hexagon alone answer the class-wide question. Section 2 gives short certificates for them. Section 3 extends the exact results by finite integer calculations. Section 4 proves the uniform bounds by a limiting construction. The open sets allow generic choices in the usual dense sense in each vertex space. The displayed coordinates need not satisfy every auxiliary general-position assumption in [1].

**Open here.** Sharpness for each prescribed $`n`$ beyond the exact ranges, and sharpness for other prescribed knot types, remain unresolved in this report. We use the lower bounds as stated in [1]. Our upper bounds and witnesses for equality are independent of their proof.

## 2. Counting and two short certificates

**Lemma 1 (proved).** With cyclically indexed vertices $`p_i`$, put $`L_{ij}=(p_i-p_j)\cdot(p_i-y)`$ for $`j=i\pm1`$. For every center,
```math
N_P(y)=2\,\#\{i:L_{i,i-1}>0,\ L_{i,i+1}>0\}.
```

**Proof.** The change from $`p_i`$ toward $`p_j`$ at fraction $`s`$ along the edge is $`-2sL_{ij}+s^2\|p_i-p_j\|^2`$. A zero linear term gives a strict increase on that side. Thus a vertex is a local maximum exactly when both products are positive. Every edge restriction is strictly convex, so it has no interior maximum and at most one interior minimum. Splitting at those minima yields finitely many strictly monotone pieces around a circle. Each switch from increase to decrease gives a maximum and each reverse switch gives a minimum. The switches alternate, and embeddedness makes their points distinct. This includes centers on the polygon. ∎

Call a vertex *eligible* if both tests hold weakly. Its row for neighbor $`j`$ requires $`d\cdot y\le b`$, where $`d=p_i-p_j`$ and $`b=d\cdot p_i`$. Four rows with positive weights satisfying $`\sum\lambda d=0`$ and $`\sum\lambda b<0`$ preclude simultaneous eligibility of their supplying vertices. If the first three directions are independent, fix the fourth weight and solve for the other three. Continuity preserves positivity and the strict contradiction on an open neighborhood.

**Proposition 2 (proved).** Use the following cyclic vertices and centers, indexed from zero.
```math
\begin{aligned}
U&=((-4,-3,2),(-5,-3,3),(-2,5,-4),(0,0,0),(-3,-5,3)),\\
y_U&=(-1,1,1),\\
K&=((30,8,-4),(750,-5,0),(360,17,-3),\\
 &\qquad (120,3,7),(360,-6,-5),(300,14,0)),\\
y_K&=(298,29,-282).
\end{aligned}
```
Then $`M(U)=8`$ and $`M(K)=10`$, stably under perturbation.

**Proof.** Here $`ij`$ denotes the row at $`i`$ toward $`j`$. In both rows of the table the weighted vector sum vanishes. The minor uses the first three directions.

| Polygon | Incidences | Weights in order | Minor | Weighted scalar sum |
|---|---|---|---:|---:|
| $`U`$ | 04, 01, 12, 32 | 14, 9, 1, 4 | 8 | −50 |
| $`K`$ | 21, 32, 45, 50 | 91860, 32760, 118740, 135420 | −135420 | −242135760 |

This excludes all vertices being maxima. At the stated centers the endpoint products in predecessor, successor order are
```math
\begin{aligned}
U:\ &(-6,-4),(6,58),(64,42),(3,1),(42,12),\\
K:\ &(71374,191575),(327010,177874),(-25281,11922),\\
    &(45974,45954),(11871,3035),(990,1578).
\end{aligned}
```
Exactly one vertex fails in each case. These strict signs persist.

The $`xy`$ projection of $`U`$ is simple. For $`K`$, index an edge by its starting vertex. In order along edges 0, 2 and 4, the crossing parameters are
```math
(41/220,96/227),\quad(23/94,359/440),\quad(193/454,46/47).
```
In traversal order the pairs of edges are $`02,04,24,02,04,24`$. Subtracting the height of the other strand from that of the visited strand gives
```math
-1851/220,\quad 257/454,\quad -21/47,\quad
1851/220,\quad -257/454,\quad 21/47.
```
Thus the crossing word is `a-b+c-a+b-c+`, with minus denoting under and plus over. Section 3 gives the segment tests and identifies the knot types for both base diagrams. ∎

## 3. Exact checks with additional vertices

**Data.** Scale $`U,y_U`$ by $`100000`$ and $`K,y_K`$ by $`1000`$. Insert the following already scaled vertices between the endpoints of the original directed edges in table order, including rows whose first edge count is at most $`n`$. Start the cycle at the original vertex zero.

| Family | First edge count | Edge | Coordinates |
|---|---:|---|---|
| $`U`$ | 10 | $`2\to3`$ | $`(-142795,355085,-284228)`$ |
| $`U`$ | 9 | $`2\to3`$ | $`(-113319,280447,-224596)`$ |
| $`U`$ | 6 | $`3\to4`$ | $`(-278198,-446911,251099)`$ |
| $`U`$ | 7 | $`3\to4`$ | $`(-280766,-453162,256862)`$ |
| $`U`$ | 8 | $`3\to4`$ | $`(-291716,-479819,281424)`$ |
| $`K`$ | 7 | $`0\to1`$ | $`(706894,-3973,36)`$ |
| $`K`$ | 8 | $`0\to1`$ | $`(708027,-3986,41)`$ |
| $`K`$ | 9 | $`0\to1`$ | $`(725857,-4435,11)`$ |
| $`K`$ | 10 | $`5\to0`$ | $`(235289,12513,-972)`$ |
| $`K`$ | 11 | $`5\to0`$ | $`(112177,9747,-2804)`$ |

**Lemma 3 (proved).** For a directed edge $`d_i=p_{i+1}-p_i`$ set $`l_i=d_i\cdot p_i`$ and $`u_i=d_i\cdot p_{i+1}`$. At a pair $`(v,t)`$ with $`t\ge0`$ and $`(v,t)\ne(0,0)`$, use the weak tests
```math
d_{i-1}\cdot v\le t u_{i-1},\qquad d_i\cdot v\ge t l_i.
```
For $`t>0`$ these are eligibility at $`v/t`$. At $`t=0`$ we count weak inequalities on directions, keeping both tests on an edge when its projection vanishes. Suppose every three edge directions are independent. To exclude $`k\ge3`$ eligible vertices simultaneously, including at infinity, it suffices to count at

- $`t=1`$, all intersections of three distinct edges' threshold planes, choosing either endpoint for each,
- $`t=0`$, both signs of every cross product of two distinct edge directions.

**Proof.** Start with any feasible selection of at least $`k`$ vertices and orient its rows as upper inequalities. Their normals span space because the outgoing edges include three independent directions. At $`t=1`$, while the active normals have rank below three, choose a nonzero motion annihilating them. Some inactive row has nonzero rate by spanning. Reverse the motion if needed to obtain a positive rate. Move by the least slack divided by rate over all positive rates. This positive step preserves feasibility and activates a row outside the previous active span. At rank three we have a listed intersection since the thresholds on one edge differ by $`\|d_i\|^2>0`$.

At $`t=0`$ the active normals annihilate the current nonzero vector. While their rank is below two their common kernel has dimension at least two. Choose a motion in it independent of the current vector and repeat the first-contact step. The line misses zero. Rank two gives one of the listed signed rays, even if the original feasible set had empty interior.

If both counts are below $`k`$, the exclusion persists under small perturbations. This stability statement requires only exclusion for all admissible pairs. Indeed normalize $`\|v\|^2+t^2=1`$. A sequence of violations converging in vertex space to the example would have a subsequence with fixed selected indices and a convergent normalized pair, contradicting the weak exclusion. ∎

**Computed, exact.** The two maxima of the weak test in Lemma 3 and the actual number of strict maxima at the scaled center are as follows. Each list is in increasing edge count.

| Family | Finite | At infinity | At center |
|---|---|---|---|
| $`U`$, 5–10 | 4, 4, 4, 4, 4, 4 | 3, 4, 4, 4, 4, 4 | 4, 4, 4, 4, 4, 4 |
| $`K`$, 6–11 | 5, 5, 5, 5, 5, 5 | 4, 4, 5, 5, 5, 5 | 5, 5, 5, 5, 5, 5 |

The program checks each triple determinant and computes each finite point by summing the three cyclic cross products multiplied by the corresponding thresholds, then dividing by the signed determinant. It tests all $`8\binom n3`$ finite candidates and $`2\binom n2`$ signed directions, counting ties weakly. For a separate count at the center, the two derivatives on each edge are $`F_y(p_{i+1})-F_y(p_i)\pm\|d_i\|^2`$ in increasing order. The program counts the changes of sign at vertices and within edges. The minimum absolute half-derivatives over each family are $`4747136662`$ and $`381221000`$, respectively.

**Diagram check (computed, exact).** No three projected vertices are collinear and no four spatial vertices are coplanar. For each nonadjacent pair of projected segments, test whether the endpoints of each straddle the other's line. If their signed areas relative to the opposite line are $`s,t`$, the intersection parameter on that segment is $`s/(s-t)`$. Sort by edge and parameter and compare interpolated heights. The parameters on any one edge are distinct and each crossing has nonzero height gap. Every $`U`$ diagram is simple and every $`K`$ diagram has the alternating word of Section 2.

**Knot identification (proved).** Ignoring heights, the six successive connections in the cyclic word give two edges each between $`a,b`$, between $`b,c`$ and between $`c,a`$. Each doubled side forms a Jordan curve on the projection sphere. The third vertex and the interiors of the four edges attached to it form a connected set disjoint from that curve. The other side is therefore an empty bigon. Shrinking the three bigons to narrow strips gives a triangle with doubled sides. At each corner the strands continue across opposite half-edges. Equivalently, open the triangle along one strip to get two strands with three successive crossings and rejoin the cut ends. Alternation gives the closure of the two-strand braid with three equal twists, the trefoil up to reflection.

For nontriviality, cut at the three under-visits in the projection. The resulting arcs contain over-visits $`b,a,c`$ in order. At every crossing the overarc differs from both incident underarcs. Assign the three arcs distinct residues modulo three. The undercolors sum to twice the overcolor, giving a nonconstant tricoloring, which excludes the unknot by [2, §8.2]. A simple projection gives an unknot by continuously flattening the heights over the plane. The strict diagram tests preserve the crossing order and signs of the height differences under small perturbations. The positive absolute half-derivative margins preserve the lower witnesses, and Lemma 3 excludes five or six eligible vertices respectively throughout a neighborhood. Lemma 1 now gives the exact entries on open sets.

## 4. Uniform bounds for arbitrary edge counts

**Construction.** Use either the triangle $`A=(0,0,0), B=(1,0,0), C=(0,0,-1)`$ or the unscaled hexagon $`K`$ with $`A=p_0,B=p_1`$. Fix $`m\ge3`$. Put
```math
\begin{aligned}
e&=B-A,\qquad f=(-e_y,e_x,0),\qquad g=e\times f,\qquad E=e\cdot e,\\
R&=100m^2,\qquad x_i=(R^i-1)/(R^m-1)\quad(0\le i\le m),\\
w_r&=e+\epsilon r f+\epsilon^2 r^2 g\quad(0\le r<m),\\
P_0&=A,\qquad P_{r+1}=P_r+(x_{r+1}-x_r)w_r .
\end{aligned}
```
Replace $`AB`$ by this chain, joining $`P_m`$ to the original successor of $`B`$. Take $`\epsilon>0`$ sufficiently small for each fixed $`m`$. There are $`m+2`$ or $`m+5`$ edges. Call $`P_1,\ldots,P_{m-1}`$ internal and all remaining vertices exterior. An outside edge joins successive vertices on the closing path from $`P_m`$ to $`A`$.

**Lemma 4 (proved).** For all sufficiently small positive $`\epsilon`$ the polygons are non-planar embeddings with the stated knot types.

**Proof.** The first three directions are independent by the Vandermonde determinant in the orthogonal basis $`e,f,g`$. For the triangle, project to $`xz`$. The chain has slopes $`\epsilon^2 r^2`$ and increases in $`x`$ from zero to one. The line from $`C`$ to $`P_m`$ has slope at least one, larger than every chain slope for small $`\epsilon`$, and lies strictly below the chain except at $`P_m`$. The remaining segment is vertical at zero.

For $`K`$, at zero the projected chain subdivides edge 0. A subdivision parameter $`x_i`$, $`0<i<m`$, has reduced denominator at least $`(R^m-1)/(R^{m-1}-1)>R`$. It misses both crossing parameters on that edge, whose denominators are at most 227. The chain is strictly increasing in projected $`x`$ for small $`\epsilon`$. Its adjacent outside edges have nonparallel projected directions to the base edge. All nonincident disjoint projected subsegments at zero have positive separation, and all crossings are transverse, interior and height-separated. Thus the same diagram persists. For both families these projections persist on open sets at each sufficiently small fixed positive $`\epsilon`$. Strict increase along the projected chain, transversality at the joins and positive distances for the disjoint nonincident pairs persist, as do the order and height signs at the finitely many crossings. ∎

**Lemma 5 (proved).** At most three internal vertices pass the weak tests of Lemma 3 for sufficiently small positive $`\epsilon`$, including $`t=0`$.

**Proof.** Write $`V=v-tA`$ and
```math
h(s)=a+bs+cs^2
=\frac{V\cdot e+\epsilon s V\cdot f+\epsilon^2s^2 V\cdot g}{E}.
```
At an internal eligible index $`i`$,
```math
h(i-1)\le t(P_i-A)\cdot w_{i-1}/E,\qquad
h(i)\ge t(P_i-A)\cdot w_i/E.
```
For every $`r`$, the factor $`(P_i-A)\cdot w_r/E`$ tends to $`x_i`$ as $`\epsilon\to0`$. Also $`x_{i+1}>R x_i`$ for positive $`i`$.

Suppose four internal vertices pass along a sequence $`\epsilon\downarrow0`$. There are finitely many choices at fixed $`m`$, so pass to a subsequence with fixed indices. Normalize $`(a,b,c,t)`$ to unit length by positive scaling, possible because $`e,f,g`$ span space for both bases and $`\epsilon>0`$. Pass to a limit, retaining the letters for the limiting coefficients. At each selected internal index,
```math
h(i-1)\le t x_i,\qquad h(i)\ge t x_i.
```
For four indices $`i<j<k<l`$, extrapolate at $`l`$ using $`i-1,i,k-1`$. These nodes are distinct. The Lagrange weights have signs $`+,-,+`$ and absolute values at most $`m^2`$ since their denominators are nonzero integers and numerator factors are at most $`m`$ in magnitude. Hence
```math
t x_l\le h(l)\le m^2 t(x_i+x_k).
```
For $`t>0`$ this is impossible since $`x_l>R x_k>2m^2x_k`$. For $`t=0`$ all three weighted terms are nonpositive and their sum is nonnegative. Thus each vanishes. Three distinct roots give $`h=0`$, contradicting normalization. ∎

**Lemma 6 (proved).** Along any sequence $`\epsilon\downarrow0`$ of admissible pairs with three internal indices $`i<j<k`$ and $`A`$ eligible, the subsequential normalized limit of Lemma 5 satisfies $`c>0`$. In its normalization,
```math
\epsilon^2 V\ \longrightarrow\ E c\, g/\|g\|^2 .
```

**Proof.** Eligibility at $`A`$ gives $`a\ge0`$. Put $`s=j-1\ge1`$. If $`c\le0`$, concavity gives
```math
t x_k\le h(k)\le \frac{k}{s}h(s)-\frac{k-s}{s}h(0)\le \frac{k}{s}h(s)\le m t x_j .
```
Since $`x_k>R x_j`$, this forces $`t=0`$ and equality throughout. In particular $`h(0)=h(s)=0`$, and equality at $`0<s<k`$ in the chord inequality excludes strict concavity. Thus $`c=0`$ and the linear polynomial vanishes identically, contradicting normalization. Before taking the limit the orthogonal expansion gives
```math
\epsilon^2 V=\epsilon^2 a e+\epsilon\frac{E b}{\|f\|^2}f+\frac{E c}{\|g\|^2}g.
```
Boundedness of the normalized coefficients gives the stated limit. ∎

**Proposition 7 (proved).** The triangle family has at most five eligible vertices and the hexagon family at most six, on open sets for each fixed $`m`$.

**Proof.** Work with sequences as in Lemma 5, including possible centers at infinity. Six in the triangle would require three internal indices and all exterior vertices. At $`A`$ the test toward $`C`$ requires $`V\cdot C\ge0`$. Multiplying by $`\epsilon^2`$ gives a strictly negative limit by Lemma 6 because $`C=-g`$.

In the hexagon the exterior path is $`P_m,p_2,p_3,p_4,p_5,A`$. The four rows for $`K`$ in Section 2 use only that path. Their positive dependence persists as $`P_m\to B`$. For $`t>0`$ this excludes all six exterior vertices together. For $`t=0`$ the dependence forces all four projections to vanish, impossible by the nonzero minor.

Now suppose seven vertices are eligible along a sequence tending to zero. Pass to a subsequence fixing their indices. There must be at least two internal ones. First normalize $`\|V\|^2+t^2=1`$ and take a limit. Two internal indices $`i<j`$ give
```math
t x_j\le V\cdot e/E\le t x_i
```
in the limit. Thus $`t=0`$, $`V\perp e`$ and $`\|V\|=1`$ there. Whenever both ends of an outside edge from $`Q`$ to $`Q+d`$ are selected,
```math
t(Q-A)\cdot d\le V\cdot d\le t(Q+d-A)\cdot d.
```
Consequently the limiting vector is perpendicular to every such original edge. The following data concern the five original outside directions $`d`$ in path order. The determinants range over pairs in lexicographic order.
```math
\begin{aligned}
|\det(e,d,d')|:\ &111060,146400,68790,33450,214080,\\
 &224760,121740,163680,96000,7710,\\
g\cdot d:\ &-431363,5876162,-6914496,2766685,-1296988.
\end{aligned}
```
Two distinct outside edges with both endpoints selected would force $`V=0`$ by the determinants. On a path of $`q`$ vertices, deleting $`r`$ vertices removes at most $`2r`$ of its $`q-1`$ edges. Hence five selected vertices on the six-vertex path leave at least three edges, and four on the five-vertex subpath omitting $`A`$ leave at least two. Lemma 5 leaves only three internal and four exterior vertices including $`A`$.

Those four contain an adjacent pair since at most one vertex from each of three disjoint consecutive pairs can belong to an independent set. Rescale the original sequence to unit $`(a,b,c,t)`$ as in Lemma 5 and take a fresh convergent subsequence of these quadruples. The selected indices persist under positive scaling. Multiply the outside pair inequalities by $`\epsilon^2`$. Both bounds tend to zero since $`t`$, the vertices and the directions stay bounded. By Lemma 6 the middle tends to $`Ec\,g\cdot d/\|g\|^2`$ for the limiting direction $`d`$, nonzero by $`c>0`$ and the displayed list.

This excludes violations for all sufficiently small positive $`\epsilon`$ at fixed $`m`$. The compactness argument of Lemma 3 gives openness, and Lemma 4 supplies the topology. Doubling the maxima and taking the small edge counts from Section 3 proves the uniform entries of the theorem. ∎

## 5. Reproducibility and scope

**Computed.** Run `sh run_checks.sh` to verify the manifest and compare all three exact runs with the saved output. `programs/check.py` checks the twelve examples, including the two short certificates. Negative controls reject one fewer allowed maximum and the exchanged diagram classes on all twelve. They also reject caps of four and five on rational spherical polygons with five and six vertices respectively. For $`q=1,\ldots,n`$ these points are $`(2q,2q^2,1-z)/(1+z)`$ with $`z=q^2+q^4`$. They are distinct by the ratio of the first two coordinates and have unit norm since $`4z+(1-z)^2=(1+z)^2`$. At the origin every vertex passes both strict tests since $`1-p_i\cdot p_j>0`$. A right triangle tested at its right-angle vertex catches counting a zero derivative as a maximum on that side.

`programs/chain.py` checks the outside determinants and projections. For $`3\le m\le12`$ it also uses $`\epsilon=10^{-60}R^{-m}`$ and clears denominators by uniform scaling. The finite and infinite weak maxima are respectively $`(5,3)`$ for the triangle and $`(6,5)`$ for the hexagon in this range.

A separate interpolation check, `programs/internal.py`, uses the triangle chain alone. For $`m=3,4,6,10,20,40`$ the largest finite internal weak counts are $`2,3,3,3,3,3`$. In the coefficient space of $`h`$, each edge gives two evaluation thresholds from its endpoints. The code interpolates at every triple of distinct indices with either endpoint chosen at each. Any three evaluations are independent by the Vandermonde determinant, so the finite argument of Lemma 3 applies to any selection involving at least three directions. Any two distinct internal vertices use at least three directions, with exactly three for consecutive vertices. For the triangle at the same choice of $`\epsilon`$ as above, $`w_q\cdot w_r=1+qr/D^2+q^2r^2/D^4`$, where $`D=1/\epsilon`$. Summing these products with step lengths $`(R-1)R^q/(R^m-1)`$ gives the common threshold scale $`(R^m-1)D^4`$.

These are regression checks. The proof for arbitrary $`m`$ is qualitative and requires no numerical choice of $`\epsilon`$. The full polygon arrangement calculations share one implementation.

**Scope of the source checks.** The original account records reading [1] v3, including the PL argument, and comparing the definition, lower bounds and question with page 2. A separate OpenAI Codex session, the same kind of system as the author, confirmed the cited statements and the cited passages in [2,3]. The search log dated 2026-12-28 JST covered the identifier, title, authors and related keywords on the web and arXiv, code searches in [4,5], indexed pages of [6] and Left to Solve pull requests. Access to the archive home page and direct citation queries was incomplete. This revision used the supplied draft and review. We also reconstructed the twelve polygons from the tables and recomputed the center margins and crossing heights with rational arithmetic. The direct request for the v3 PDF failed. We did not repeat the literature search, verify the full lower-bound proofs or all genericity assumptions, read all of [2,3] or audit every reference in [1].

## References

1. Gaiane Panina and Dirk Siersma, [Counting normals to closed curves in three-space](https://arxiv.org/pdf/2602.06645#page=2), arXiv:2602.06645v3, §§1 and 3.
2. Francis Lazarus and Arnaud de Mesmay, [Computational Topology](https://pagesperso.g-scop.grenoble-inp.fr/~lazarusf/Enseignement/fullNotesCT.pdf#page=110), §8.2.
3. Dirk Siersma, [Critical Point Theory for the Distance Function on PL-Spaces](https://arxiv.org/pdf/2610.13297#page=13), §5.
4. [TrueTuring](https://github.com/the-omega-institute/trureturing).
5. [Conjecture Lab](https://github.com/RyGuy108/conjecture-lab).
6. [Luminary Oddities research archive](https://research.luminaryoddities.org/).

## Changes

- 2026-12-27 (version 1). The earlier review found no mathematical gap or error. We made the first-contact argument at infinity explicit, added signed crossing gaps and detailed the two normalizations and the equality cases in the chain proof. A further OpenAI Codex session checked these revisions. The examples and bounds stand.
- Both class-wide bounds are sharp. The exact examples cover unknots with 5–10 edges and trefoils with 6–11 edges. The uniform bounds are 10 and 12 respectively. Sharpness for larger prescribed counts and other prescribed knot types remains open here.
