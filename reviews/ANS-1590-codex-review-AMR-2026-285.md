# Independent referee report on *Sharp bounds for normals to closed polygonal curves in three-space*

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of version 1 of [AMR-2026-285](../papers/polygonal-curve-normals/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed class-wide sharpness and independently checked the examples. The revision clarified first contact at infinity, added signed crossing gaps and expanded the chain argument. Another separate OpenAI Codex session checked these changes and the revised proof. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `bbefc2a1a6c989088e3c60464d3ab4ccadfe45ead2d30845fc3883ac287c3617`.

CORRECT

**PROVED — CORRECT overall.** The pentagon and trefoil hexagon attain \(M=8\) and \(M=10\), respectively, on nonempty open sets of vertex coordinates. Together with the lower bounds stated in the source, they establish sharpness over the two classes with more than four edges. The distinction between class-wide sharpness and sharpness for every prescribed edge count is essential and is made correctly in `paper.md`, lines 13–22.

**COMPUTED — CORRECT.** Independent exact calculations confirm all twelve prescribed-count examples, including the weak tests at infinity, the strict witnesses, and the knot diagrams. They also confirm the twenty full-chain examples and all six internal-chain counts. The release passed its own checks on a working copy.

**PROVED — CORRECT.** For each fixed edge count in the stated ranges, the limiting construction gives open sets with \(M\le10\) for unknots and \(M\le12\) for trefoils up to reflection. The argument covers centers escaping to infinity and allows the smallness threshold for \(\epsilon\) to depend on the edge count.

**OPEN.** The report leaves equality for every prescribed \(n\ge11\) for unknots, every prescribed \(n\ge12\) for trefoils, and other prescribed knot types unresolved. I found no claim in the title, theorem, or change record that extends the exact ranges to those cases.

## 1. Source, definition, and quantifiers

**CORRECT — PROVED by comparison with the source.** `paper.md`, lines 9–22, 205, 209–211, 218.

I read the source, including the PL section. Definition 1 counts a segment by its endpoint being a local maximum or minimum of squared distance. Theorem 2 states the bounds for generic non-planar PL curves, with the stronger bound for knotted curves. The question immediately following it reads “Is the bound in Theorem 2 exact for PL curves with more than 4 edges?” The embedded-curve convention appears immediately below. The manuscript quotes the question accurately. The survey repeats the two lower bounds, and the source gives the \(2n\) ceiling on page 9. [Panina and Siersma, v3, p. 2](https://arxiv.org/pdf/2602.06645#page=2) · [PL section, pp. 5–9](https://arxiv.org/pdf/2602.06645#page=5) · [Siersma, p. 13](https://arxiv.org/pdf/2610.13297#page=13)

The class-wide answer follows because improving either universal lower bound would contradict an example in the corresponding class. The wording of the source also invites the prescribed-count interpretation. Lines 20–22 clearly delimit the answer under that interpretation. The table is existential for each \(n\), as specified in line 13. Nonempty open sets meet any dense generic class in the corresponding vertex space. This argument does not require certifying every auxiliary genericity convention for the displayed integer coordinates.

The sharpness conclusion uses Theorem 2 as a cited result. The equality calculations for the examples supply their own lower witnesses.

## 2. Counting, boundary cases, and short certificates

### Lemma 1 and the weak inequalities

**CORRECT — PROVED.** `paper.md`, lines 26–33, 87–90.

For a nonzero incident edge from \(p_i\) to \(p_j\), the change at fraction \(s>0\) is
\[
F_y(p_i+s(p_j-p_i))-F_y(p_i)
=-2sL_{ij}+s^2\|p_j-p_i\|^2.
\]
Thus the function falls immediately on that side precisely when \(L_{ij}>0\). Equality yields a strict rise. Each open edge has at most one minimum and no maximum. After splitting at interior minima, the cyclic list consists of strictly monotone pieces. The number of rises followed by falls equals the number of falls followed by rises, including when a stationary point occurs at an endpoint. Embeddedness identifies distinct parameter points with distinct endpoints of normals. Hence
\[
N_P(y)=2\#\{i:L_{i,i-1}>0,\ L_{i,i+1}>0\}.
\]
This also handles \(y\) on the polygon under Definition 1. In particular a zero derivative cannot supply a maximum on that side.

Writing \(d_i=p_{i+1}-p_i\), the weak incoming condition is \(d_{i-1}\cdot y\le d_{i-1}\cdot p_i\), and the weak outgoing condition is \(d_i\cdot y\ge d_i\cdot p_i\). These give the stated homogenized inequalities. The weak count is an upper bound at every finite center.

### Proposition 2

**CORRECT — PROVED with exact arithmetic.** `paper.md`, lines 33–68.

The two complete unscaled examples, in cyclic order, are
\[
\begin{aligned}
U={}&((-4,-3,2),(-5,-3,3),(-2,5,-4),(0,0,0),(-3,-5,3)),\\
y_U={}&(-1,1,1),\\[2mm]
K={}&((30,8,-4),(750,-5,0),(360,17,-3),\\
 &\qquad(120,3,7),(360,-6,-5),(300,14,0)),\\
y_K={}&(298,29,-282).
\end{aligned}
\]

For incidence \(ij\), set \(D_{ij}=p_i-p_j\) and \(b_{ij}=D_{ij}\cdot p_i\). Weak eligibility requires \(D_{ij}\cdot y\le b_{ij}\). I recomputed the following sums and determinants from the coordinates. The determinant uses the first three rows.

| Polygon | Ordered incidences | Positive weights | Determinant | \(\sum\lambda D\) | \(\sum\lambda b\) |
|---|---|---|---:|---|---:|
| \(U\) | 04, 01, 12, 32 | 14, 9, 1, 4 | 8 | \((0,0,0)\) | \(-50\) |
| \(K\) | 21, 32, 45, 50 | 91860, 32760, 118740, 135420 | \(-135420\) | \((0,0,0)\) | \(-242135760\) |

If all vertices passed, summation would give \(0\le\sum\lambda b<0\). Thus each polygon loses at least one possible maximum at every center. At the given centers my predecessor and successor products were
\[
\begin{aligned}
U:\ &(-6,-4),(6,58),(64,42),(3,1),(42,12),\\
K:\ &(71374,191575),(327010,177874),(-25281,11922),\\
    &(45974,45954),(11871,3035),(990,1578).
\end{aligned}
\]
Only vertex \(0\) fails for \(U\), and only vertex \(2\) fails for \(K\). Lemma 1 gives the two equalities.

Keeping the fourth weight fixed, the first three weights solve a nonsingular linear system with continuously varying coefficients. They stay positive and the weighted scalar sum stays negative near the examples. The fixed-center products also retain their signs. This proves stability of both bounds. The diagram checks below establish the claimed types.

## 3. Arrangement coverage and the twelve examples

### Lemma 3

**CORRECT — PROVED.** `paper.md`, lines 87–98.

Fix a feasible set of at least three required vertices. Its outgoing normals span \(\mathbb R^3\) under the triple-independence assumption. Orient all rows as upper inequalities.

At a finite feasible point with active rank below three, choose a nonzero vector annihilating the active rows. Some inactive row has nonzero pairing with it by spanning. Reverse the motion if necessary so that at least one such row increases. The minimum of slack divided by positive rate over increasing rows is positive and finite. Moving that distance preserves every required inequality and activates a row independent of the previous active span. Iteration reaches rank three. The two thresholds on a single edge differ by \(\|d_i\|^2>0\), so the resulting three independent planes come from distinct edges.

At infinity the active rows annihilate the current nonzero feasible vector. While their rank is below two, their common kernel contains a vector independent of the current vector. Use that vector with the appropriate sign in the same first-contact argument. The motion cannot hit zero, and rank two gives one of the two signed rays orthogonal to the active directions. This covers feasible sets of lower dimension and ties at infinity.

For stability, a sequence of violating polygons approaching the example would admit a fixed selection of \(k\) vertices along a subsequence. Normalize \((v,t)\) on the closed unit hemisphere. A convergent subsequence gives those same weak inequalities at the limit, including if \(t=0\). This contradicts the exclusion. No uniform bound on finite centers is required.

### Data, finite counts, and diagrams

**CORRECT — COMPUTED.** `paper.md`, lines 72–85, 100–109. `programs/check.py`, lines 9–24, 45–120.

I constructed the cycles independently from the insertion table. For completeness, multiply the original polygons and centers by \(100000\) for \(U\) and \(1000\) for \(K\). Keep the following rows with first count at most \(n\), in displayed order along each original edge.

| Family | First count | Edge | Inserted point |
|---|---:|---|---|
| \(U\) | 10 | \(2\to3\) | \((-142795,355085,-284228)\) |
| \(U\) | 9 | \(2\to3\) | \((-113319,280447,-224596)\) |
| \(U\) | 6 | \(3\to4\) | \((-278198,-446911,251099)\) |
| \(U\) | 7 | \(3\to4\) | \((-280766,-453162,256862)\) |
| \(U\) | 8 | \(3\to4\) | \((-291716,-479819,281424)\) |
| \(K\) | 7 | \(0\to1\) | \((706894,-3973,36)\) |
| \(K\) | 8 | \(0\to1\) | \((708027,-3986,41)\) |
| \(K\) | 9 | \(0\to1\) | \((725857,-4435,11)\) |
| \(K\) | 10 | \(5\to0\) | \((235289,12513,-972)\) |
| \(K\) | 11 | \(5\to0\) | \((112177,9747,-2804)\) |

My independent program `referee.py` reduced edge directions to primitive integer vectors, solved homogeneous systems by recursive integer elimination, and checked the solutions against the input equations. For each \(n\) it examined \(8\binom n3\) finite candidates and \(2\binom n2\) signed infinite candidates, retaining equality on both weak tests. I used direct endpoint dot products at the witness centers. The margin is the minimum absolute product over both incidences of every vertex.

| Family | \(n\) | Finite weak | Infinite weak | Strict maximum indices at center | Margin |
|---|---:|---:|---:|---|---:|
| \(U\) | 5 | 4 | 3 | 1, 2, 3, 4 | 10000000000 |
| \(U\) | 6 | 4 | 4 | 1, 2, 3, 5 | 8238600000 |
| \(U\) | 7 | 4 | 4 | 1, 2, 3, 6 | 4747136662 |
| \(U\) | 8 | 4 | 4 | 1, 2, 3, 7 | 4747136662 |
| \(U\) | 9 | 4 | 4 | 1, 2, 4, 8 | 4747136662 |
| \(U\) | 10 | 4 | 4 | 1, 2, 5, 9 | 4747136662 |
| \(K\) | 6 | 5 | 4 | 0, 1, 3, 4, 5 | 990000000 |
| \(K\) | 7 | 5 | 4 | 0, 2, 4, 5, 6 | 990000000 |
| \(K\) | 8 | 5 | 5 | 0, 3, 5, 6, 7 | 465115731 |
| \(K\) | 9 | 5 | 5 | 0, 4, 6, 7, 8 | 465115731 |
| \(K\) | 10 | 5 | 5 | 0, 4, 6, 7, 8 | 381221000 |
| \(K\) | 11 | 5 | 5 | 0, 4, 6, 7, 8 | 381221000 |

Every triple of edge directions was independent in these twelve cases. Every triple of projected vertices had nonzero signed area and every quadruple of spatial vertices had nonzero signed volume. The derivative computation in line 107 agrees with the dot products since for \(a\to b\) the derivatives at the two ends are \(2(a-y)\cdot(b-a)\) and \(2(b-y)\cdot(b-a)\).

For the projection I solved \(a+ru=b+sv\) in the plane using
\[
r=\frac{[b-a,v]}{[u,v]},\qquad s=\frac{[b-a,u]}{[u,v]},
\]
where brackets denote signed planar determinant. I retained \(0<r,s<1\) and compared the two interpolated heights as rationals. Each \(U\) gave no crossings. Every \(K\) gave `a-b+c-a+b-c+`, with minus denoting under. For the unscaled base hexagon the complete crossing visits were as follows.

| Edge | Parameter | Height of visited strand minus other height |
|---:|---:|---:|
| 0 | \(41/220\) | \(-1851/220\) |
| 0 | \(96/227\) | \(257/454\) |
| 2 | \(23/94\) | \(-21/47\) |
| 2 | \(359/440\) | \(1851/220\) |
| 4 | \(193/454\) | \(-257/454\) |
| 4 | \(46/47\) | \(21/47\) |

All crossings had distinct parameters along each edge and nonzero height gaps in all twelve diagrams.

### Knot identification and openness

**CORRECT — PROVED.** `paper.md`, lines 64–68, 109–111.

In cyclic order the visits are \(a,b,c,a,b,c\). The six consecutive pairs give exactly two edges each between \(a,b\), between \(b,c\), and between \(c,a\). Each doubled side forms a Jordan curve on the projection sphere. The third vertex and the interiors of all four edges incident to it lie in the same complementary component, by connectedness off the doubled side. Thus the other component is an empty bigon. The three bigons, with the two remaining triangular regions, give the doubled-triangle embedding of the standard trefoil diagram. The heights alternate, with the two possible overall choices interchanged by reflection.

For an independent nontriviality check, cut at the under-visits in positions \(1,3,5\). The three resulting arcs have over-visits \(b,a,c\), respectively. At each crossing the overarc differs from both incident underarcs. Assigning \(0,1,2\) to the arcs gives a nonconstant tricoloring because the sum of three distinct residues vanishes modulo three. This excludes the unknot by the cited Reidemeister invariant. A simple projection gives an unknot by flattening heights over the injective projection. [Lazarus and de Mesmay, §8.2, Theorem 8.2.1 and Proposition 8.2.2](https://pagesperso.g-scop.grenoble-inp.fr/~lazarusf/Enseignement/fullNotesCT.pdf#page=110)

Strict separation, crossing order, and height gaps persist under small perturbations. The positive center margins preserve the lower witnesses. Lemma 3 with \(k=5\) or \(6\) preserves the respective upper bounds. This proves the claimed open sets for all twelve examples.

## 4. Arbitrary edge counts

### Construction and Lemma 4

**CORRECT — PROVED.** `paper.md`, lines 115–130.

Fix \(m\ge3\). Use the stated triangle or \(K\), and let
\[
e=B-A,\quad f=(-e_y,e_x,0),\quad g=e\times f,\quad E=\|e\|^2,
\quad R=100m^2,\quad x_i=\frac{R^i-1}{R^m-1}.
\]
The chain starts at \(A\) with increments
\[
P_{r+1}-P_r=(x_{r+1}-x_r)(e+\epsilon r f+\epsilon^2r^2g).
\]
The indices \(0,1,2\) give determinant \(2\epsilon^3\) in the basis \(e,f,g\) before multiplication by the three positive step lengths. The basis is orthogonal and nonzero in both examples. This proves non-planarity.

For the triangle the chain is a graph in \(xz\), with slopes between zero and \(\epsilon^2(m-1)^2<1\) for sufficiently small \(\epsilon\). The segment from \(C=(0,0,-1)\) to \(P_m\) has slope at least one. Integrating back from their common right endpoint puts this segment strictly below the chain for \(0\le x<1\). The vertical closing segment at \(x=0\) meets the chain only at \(A\). This gives a simple projection.

For \(K\), every internal \(x_i\) has reduced denominator at least
\[
\frac{R^m-1}{R^i-1}\ge\frac{R^m-1}{R^{m-1}-1}>R\ge900.
\]
Both crossings of the original edge have reduced denominator at most \(227\). Thus subdivision misses both. At \(\epsilon=0\) all crossings are interior and transverse, and the chain is strictly increasing in projected \(x\). For small positive \(\epsilon\) the latter property excludes chain self-intersections, including those between pieces that were collinear at zero. At the two joins the neighboring outside directions are transverse to the projected base edge. The finitely many disjoint nonincident pairs have positive separation at zero, and the crossings keep their order and height signs by continuity. These facts give embeddings of the required types and persist for nearby vertices at fixed sufficiently small positive \(\epsilon\).

### Lemma 5

**CORRECT — PROVED.** `paper.md`, lines 132–154.

The difficult boundary is a center diverging as the chain straightens. Put \(V=v-tA\), and let
\[
h(s)=a+bs+cs^2
=\frac{V\cdot e+\epsilon sV\cdot f+\epsilon^2s^2V\cdot g}{E}.
\]
Dividing out each positive step length gives the incoming upper test at \(i-1\) and outgoing lower test at \(i\). For fixed \(m\), \(P_i-A\to x_i e\), so after positive normalization of \((a,b,c,t)\) to unit length the limiting tests are
\[
h(i-1)\le t x_i,\qquad h(i)\ge t x_i.
\]
The normalization is defined for every admissible pair since \(\epsilon>0\) and the basis spans space. A violating sequence admits a subsequence with the same four indices and convergent normalized coefficients.

For \(i<j<k<l\), the nodes \(i-1,i,k-1\) are distinct even when the selected indices are consecutive. At \(l\) their quadratic interpolation weights have signs \(+,-,+\), are nonzero, and have absolute values at most \(m^2\). Each denominator is a nonzero integer and each numerator is a product of two differences of size at most \(m\). Consequently
\[
t x_l\le h(l)\le m^2t(x_i+x_k).
\]
If \(t>0\), the inequality \(x_l>R x_k>2m^2x_k\) contradicts this bound. If \(t=0\), all three weighted terms are nonpositive and their sum is nonnegative. Each is zero, forcing three distinct roots of \(h\), and then the normalized quadruple vanishes. The contradiction covers finite centers, infinity, and limits of finite centers with vanishing normalized \(t\).

### Lemma 6

**CORRECT — PROVED.** `paper.md`, lines 156–165.

Eligibility at \(A\) gives \(h(0)=a\ge0\). With \(i<j<k\) internal, \(s=j-1\) satisfies \(1\le s<k\). If \(c\le0\), concavity gives
\[
t x_k\le h(k)
\le \frac{k}{s}h(s)-\frac{k-s}{s}h(0)
\le \frac{k}{s}h(s)\le m t x_j.
\]
Since \(x_k>R x_j\), one must have \(t=0\). Equality throughout gives \(h(0)=h(s)=0\) and equality in the chord inequality at the interior point \(s\). A quadratic with \(c<0\) is strictly concave, so \(c=0\). The resulting linear polynomial with two zeros is identically zero, contradicting normalization. Thus \(c>0\).

Before taking the limit, the orthogonal expansion is
\[
\epsilon^2 V
=\epsilon^2 a e+\epsilon\,\frac{E b}{\|f\|^2}f+
\frac{E c}{\|g\|^2}g.
\]
Bounded normalized coefficients give the asserted limit. The conclusion applies in the coefficient normalization, which matters when switching between the two normalizations in Proposition 7.

### Proposition 7

**CORRECT — PROVED, with the finite vector data independently COMPUTED.** `paper.md`, lines 167–193.

For the triangle, six eligible vertices would require all three exterior vertices and three internal ones. The edge from \(A=0\) toward \(C\) requires \(V\cdot C\ge0\). Multiplying by \(\epsilon^2\) and using Lemma 6 gives a strictly negative limit since \(g=(0,0,1)\) and \(C=-g\). Thus at most five pass.

For \(K\), the rows \(21,32,45,50\) use only the closing path, with \(p_1\) replaced by \(P_m\). The nonsingular minor and strict scalar contradiction from Proposition 2 persist. At \(t>0\) they exclude selection of all six exterior vertices. At \(t=0\) the positive dependence forces equality in all four homogeneous rows. The first three then force \(v=0\), which is inadmissible.

Suppose seven vertices pass along a sequence tending to zero. There are at least two internal indices and, by Lemma 5, at most three. Normalize \((V,t)\) to unit length and fix the selected indices along a subsequence. For internal \(i<j\), the limiting inequalities give
\[
t x_j\le V\cdot e/E\le t x_i.
\]
Since \(x_j>x_i\), the limit has \(t=0\), \(V\perp e\), and \(\|V\|=1\). Each selected adjacent exterior pair on an edge \(Q\to Q+d\) gives
\[
t(Q-A)\cdot d\le V\cdot d\le t(Q+d-A)\cdot d.
\]
Thus \(V\) is perpendicular to every limiting direction of such a pair.

For the five original outside edges in path order I obtained, over lexicographically ordered pairs,
\[
\begin{aligned}
|\det(e,d,d')|={}&111060,146400,68790,33450,214080,\\
&224760,121740,163680,96000,7710,\\
g\cdot d={}&-431363,5876162,-6914496,2766685,-1296988.
\end{aligned}
\]
Two selected adjacent pairs would force \(V=0\). Selecting five vertices of a six-vertex path leaves at least \(5-2=3\) edges. Selecting four of the five vertices after omitting \(A\) leaves at least \(4-2=2\) edges on that shorter path. The only remaining case has three internal and four exterior vertices including \(A\). Four on a six-vertex path contain an adjacent pair because an independent set has size at most three.

For that pair use the coefficient normalization of Lemma 6. Both endpoints of the displayed inequality tend to zero after multiplication by \(\epsilon^2\), since the vertices, directions, and normalized \(t\) stay bounded. The middle tends to \(Ec\, g\cdot d/\|g\|^2\ne0\). This rules out the last case.

For each fixed \(m\), failures at arbitrarily small positive \(\epsilon\) would furnish exactly the sequence just excluded. Compactness as in line 98 then gives a neighborhood for each successful polygon without requiring triple independence for this perturbation argument. The counts \(m+2\) and \(m+5\) cover \(n\ge5\) and \(n\ge8\), respectively. The exact hexagon and seven-edge example supply the two smaller trefoil counts. Doubling gives the uniform bounds in lines 17–18.

## 5. Programs and reproducibility

**CORRECT — COMPUTED.** `paper.md`, lines 195–203. `programs/check.py`, lines 122–166. `programs/chain.py`, lines 1–38. `programs/internal.py`, lines 5–35. `run_checks.sh`, lines 1–11.

I wrote the independent calculations before reading the supplied implementations. I then checked the manifest, ran `sh run_checks.sh` on a copy, and compared the copy with the read-only release. The runner exited successfully with `ALL CHECKS PASSED`. All eight manifest entries passed and all three regenerated outputs matched. The final recursive comparison found no differences.

- **COMPUTED — Full chains.** I generated integer vertices by scaling by \((R^m-1)D^2\), where \(D=10^{60}R^m\), and adding \((R-1)R^r(D^2e+Drf+r^2g)\) at step \(r\). For every integer \(3\le m\le12\), my finite and infinite weak maxima were \((5,3)\) for the triangle and \((6,5)\) for the hexagon.
- **COMPUTED — Internal chains.** My separate `inside.py` used the actual scaled three-dimensional triangle chain and solved endpoint-plane systems by integer elimination. It counted only \(P_1,\ldots,P_{m-1}\). For \(m=3,4,6,10,20,40\) the finite weak maxima were \(2,3,3,3,3,3\).
- **PROVED — Interpolation coverage.** Any two distinct internal vertices involve at least three edge directions, including the shared-edge case. In the coefficient representation, evaluation at three distinct indices has nonzero Vandermonde determinant. Thus any feasible selection of two or more indices reaches an enumerated point by the finite rank argument. For the triangle, the dot product of directions \(w_q,w_r\) equals \(1+qr/D^2+q^2r^2/D^4\). Summing the step lengths gives exactly the common denominator \((R^m-1)D^4\) in line 201.
- **COMPUTED — Controls.** The release rejected all twelve reduced caps, all twelve exchanged diagrams, both spherical caps, and the endpoint-tie control. For the spherical inputs, put \(z=t^2+t^4\). The numerator squared norm is \(4z+(1-z)^2=(1+z)^2\), and the distinct unit vectors give strictly positive products at the origin. For the right triangle centered at its right-angle vertex, that vertex is a minimum and both other vertices are strict maxima. These controls test the indicated failure modes.

## What failed and what I did not check

**PROVED — No mathematical GAP or WRONG finding.** I found no counterexample or missing case in the reviewed claims. The attempts to break the argument at zero derivatives, shared edge thresholds, nonzero rays at infinity, consecutive interpolation nodes, the \(t=0\) concavity case, and the change of normalization in Proposition 7 are covered by the arguments above.

**COMPUTED — Execution limitation.** The environment denied a request to lower scheduling priority with `nice`. The independent Python calculation continued and exited successfully. I ran no Lean process. The release runner creates a temporary file under `output/`, so I executed it in the working copy.

**OPEN — Scope of this review.** I read the PL argument in the source and checked the cited statements. I did not independently certify the full proof of its knotted lower bound or reconstruct a precise list of all auxiliary genericity assumptions. I checked the cited tricoloring and survey passages. I did not audit the search history in line 205, the status metadata, or every reference in the source. The computations cover the ranges reported above. I did not determine explicit smallness thresholds for arbitrary \(m\), or settle the prescribed-count and prescribed-knot questions left open in line 22.
