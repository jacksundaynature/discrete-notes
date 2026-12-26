# ANS-867 (extract): answer of OpenAI Codex

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is an extract of the answer of OpenAI Codex to a request for research on open questions. Lines 1 to 13, 19 to 39 and 109 to 257 of the original are copied, with the request number in the title replaced and without other changes: the summary, the statements of the two questions, their proofs and the exact checks. Omitted are the six other candidate questions, the search table and the section on the other attacks. The programs named in it are not included. Two points. (1) The path in Section 4 of the answer, "4.1. A simple path with at most r bends", is replaced in [AMR-2026-145](../papers/rational-conics-and-polygon-degree/paper.md) by a different construction (Lemma 3); the rest of the proof of the degree bound follows the answer. (2) Where the answer says that DataCite could not be reached, see Section 6 of the paper for the later searches. SHA-256 of the complete report: `fc2bf8737f87a0df36c1d79ede8749b9c982103fdb8500af5f71abdec9bb2306`.

---



# ANS-867 — Two answers on arithmetic visibility in polygons

**PROVED.** The guard in Barrett’s Proposition 5.2 misses a quadratic target in the upper arm of the L-shaped gallery. The obstruction persists at unlimited coefficient height. An explicit counterexample is
\[
g=(3/2,1/2),\qquad
t=\left(3/2-\frac{2\sqrt2}{3},\,1/2+\sqrt2\right).
\]

**PROVED.** The sufficient-degree question in the same paper’s Problem 10.2 has an affirmative answer. For a rational simple polygon with \(r\) reflex vertices, **degree \(4r+2\) suffices** over every real number field \(K\). Every rational interior guard sees every \(K\)-point at this degree with unrestricted coefficient height. The bound is independent of the field and the polygon’s coordinates. [Barrett, §10.2, p. 33](https://arxiv.org/pdf/2610.19506v1#page=33)

**COMPUTED.** Two independently written exact programs verified the conic counterexample. Further exact tests covered the local geometry of the degree construction and a finite search on line arrangements. The ranges and limitations appear below.

No novelty is claimed.

### C1. Rational conics around the corner — answered negatively

> For rational rather than \(K\)-coefficient conics, does the guard in Proposition 5.2 see every quadratic target in the upper arm of \(\mathcal L\), not just the displayed family?

Barrett, §10.2, immediately after Problem 10.2, p. 33. [Question](https://arxiv.org/pdf/2610.19506v1#page=33) · [Proposition 5.2](https://arxiv.org/pdf/2610.19506v1#page=19)

Here \(\mathcal L=([0,2]\times[0,1])\cup([0,1]\times[0,2])\), \(g=(3/2,1/2)\), and a quadratic target \(t=(u,v)\) has \([\mathbb Q(u,v):\mathbb Q]=2\). The question includes \(0\le u\le1,\ 1<v\le2\). For each target the guard may choose a different absolutely irreducible rational polynomial of degree at most two, with no height bound. Both points must belong to one connected component of its nonsingular real locus inside the closed gallery. Researchers studying arithmetic guard placement need to know whether the coefficient field matters even at unrestricted height. A conic over the target field, or a rational conic for another one-parameter family, would be too weak.


### C2. Sufficient degree from polygon complexity — answered affirmatively

> For fixed \(K\), can the number of vertices or reflex vertices bound a sufficient degree?

Barrett, Problem 10.2, p. 33. [Question](https://arxiv.org/pdf/2610.19506v1#page=33) · [Definitions 5.3–5.4](https://arxiv.org/pdf/2610.19506v1#page=19)

For a number field \(K\subset\mathbb R\), a closed rational simple polygon \(P\) with nonempty interior, and \(P(K)=P\cap K^2\), the problem asks for a degree bound ensuring
\[
\operatorname{Ker}_d(P,K)
=\{g\in P(\mathbb Q):\ \forall t\in P(K),\ g\sim_d^K t\}\ne\varnothing.
\]
The carrier can depend on \(t\), must be absolutely irreducible over \(K\), and has unrestricted coefficient height. Reflex vertices have interior angle greater than \(\pi\). A bound based on the vertex count would help researchers choose a uniform sight budget for a whole gallery. A degree depending on the target’s height or the width of a passage would leave the question open.

## 3. C1 — A quadratic target invisible on every rational conic

**PROVED.** The answer is **no**. The rational line through the guard and the target supplies both the algebraic obstruction and the geometric one.

### Exact checks performed before the proof

**COMPUTED.** `restriction.py` used integer determinants and exact sign comparisons in real quadratic fields. It tested
\[
t=(3/2-(p/q)s,\ 1/2+s),\qquad s=(a+b\sqrt D)/h,
\]
for \(D\in\{2,3,5,6,7\}\), \(1\le h\le6\), \(-8\le a\le8\), \(1\le |b|\le5\), \(\gcd(a,b,h)=1\), and coprime \(1\le p<q\le7\). It retained \(1/2<s\le3/2\) and \(1/2\le(p/q)s\le3/2\). The counts by field were \(937,889,808,762,716\), totaling **4,112**. It checked all twenty three-column minors of the degree-two evaluation map against restriction to the guard line, a nonzero rank-three minor, and an exact point of the segment outside the gallery. It also checked the displayed example separately.

**COMPUTED.** `conjugate.py` independently used symbolic substitution into six monomials, nullspace computation over \(\mathbb Q\), and the determinant of the homogenized conic matrix with three free parameters. It enumerated
\[
(x,y)=((i+j\sqrt2)/d,(k+\ell\sqrt2)/d)
\]
for \(1\le d\le10,\ 0\le i\le d,\ d\le k\le2d,\ 1\le |j|,|\ell|\le3\). It selected collinearity with the guard and conjugate, \(0<x<1,\ 1<y\le2,\ x+y>2\). All **12 retained tuples** passed, as did the main example separately. The program also computed where the segment hits \(x=1\).

For the main example, writing \(L_0=6X+4Y-11\), the second program returned the following basis of *all* rational polynomials of degree at most two through the two points:
\[
-\frac{XL_0}{11},\qquad -\frac{YL_0}{11},\qquad
-\frac{L_0(6X+4Y+11)}{121}.
\]
Its segment calculation gave \(y=5/4\) at \(x=1\).

### Proof

Parametrize the rational line through \(g\) by
\[
p(s)=\left(\frac32-\frac23s,\frac12+s\right).
\]
Then \(p(0)=g\), and \(t=p(\sqrt2)\) is a point of coordinate field \(\mathbb Q(\sqrt2)\). Since \(1<\sqrt2<3/2\), its first coordinate is strictly between \(1/2\) and \(1\), and its second is strictly between \(1\) and \(2\). Thus \(t\) is in the interior of the upper arm.

Let \(F\in\mathbb Q[X,Y]\) have total degree at most two and vanish at \(g,t\). The polynomial
\[
f(s)=F(p(s))\in\mathbb Q[s]
\]
has degree at most two. Its roots include \(0,\sqrt2\), and rationality supplies the third root \(-\sqrt2\). Hence \(f\equiv0\). Equivalently, division by the line equation gives
\[
6X+4Y-11\mid F.
\]
An absolutely irreducible admissible \(F\) must therefore be a scalar multiple of that line.

The segment from \(g\) to \(t\) contains
\[
p(2/3)=(19/18,7/6)\notin\mathcal L.
\]
Every connected subset of a real line containing two points contains their segment. Thus even the line leaves \(g,t\) in different components of its trace in \(\mathcal L\). This excludes every admissible rational carrier of degree at most two, at every height. \(\square\)

The guard-specific obstruction also explains the role of the family in Proposition 5.2. Its targets and their conjugates lie on \(X=1/2\), which misses \(g\). For the counterexample, the conjugate line passes through \(g\). [Barrett, Proposition 5.2 and Example 5.5](https://arxiv.org/pdf/2610.19506v1#page=19)

## 4. C2 — A degree bound in terms of reflex vertices

**PROVED.** Let \(P\) be a rational simple polygon with \(r\) reflex vertices, and let \(K\subset\mathbb R\) be a number field. Then
\[
\boxed{\ ( \operatorname{int}P )\cap\mathbb Q^2
\ \subseteq\ \operatorname{Ker}_{4r+2}(P,K).\ }
\]
If \(r=0\), degree one suffices. In particular, an \(n\)-vertex polygon admits the bound \(4n-10\) for \(n\ge3\), since at least three vertices are convex.

The construction uses a thin ellipse for each link of an interior polygonal path and a circle at each bend. A perturbation joins the chosen sides of the ellipses around the circles. Keeping the two endpoints fixed allows a boundary target, including a vertex.

### Exact checks performed before the proof

**COMPUTED.** `tubes.py` enumerated every self-avoiding unit-step square-lattice path from the origin with one through six links, retaining all orientations and straight continuations. The counts were \(4,12,36,100,284,780\). Each path was tested with three final transverse directions, giving **3,648 cases**. Joint radii were \(1/10\), trims \(1/20\), and ellipse width parameter \(1/100\). Exact rational bounding boxes separated nonconsecutive pieces. For all 24 distinct local ellipse–circle tests, exact polynomial root counts gave one simple crossing on each side.

**COMPUTED.** `corner.py` tested all **144** ordered pairs
\[
g=(a/4,b/4),\quad t=(c/4,d/4),\qquad
a,d\in\{5,6,7,8\},\quad b,c\in\{1,2,3\}
\]
in the two arms of \(\mathcal L\), using the bend \((c/4,b/4)\). It checked the ellipse parametrizations, transverse circle crossings, degree six, endpoint equations and nonzero endpoint gradients after perturbation by \(10^{-6}\|z-g\|^2\|z-t\|^2\). These finite checks concern the local geometry and endpoint conditions. The connected arc for sufficiently small perturbations is established below.

### Proof

Fix \(g\in(\operatorname{int}P)\cap\mathbb Q^2\) and \(t\in P(K)\). Self-visibility handles \(g=t\). If \([g,t]\subset P\), the line through them has coefficients in \(K\) and suffices. Assume henceforth that the segment leaves \(P\).

#### 4.1. A simple path with at most \(r\) bends

Partition \(P\) into at most \(r+1\) convex cells by successive straight cuts. In a current cell at a reflex vertex of angle \(\alpha\in(\pi,2\pi)\), choose a ray splitting the angle into two angles strictly less than \(\pi\). The allowed angles form the nonempty interval \((\alpha-\pi,\pi)\) measured from one side. Choose a rational direction avoiding all other vertices, \(g\), and \(t\) when distinct from the starting vertex. Stop at the first boundary hit. The hit is in an edge interior and creates only convex angles there. The cut removes one reflex angle and creates none. All cell vertices stay rational, so the process terminates after \(r\) cuts.

The cell adjacency graph across shared edge portions is connected. Take a shortest cell path from the cell containing \(g\) to a cell containing \(t\), and choose a rational point in the relative interior of each shared edge portion crossed. Join these points in order, starting at \(g\) and ending at \(t\). Consecutive crossings are on distinct sides of their intermediate convex cell, since the cuts use generic directions and the path visits no cell twice. More explicitly, one may suppress flat vertices of each cell and choose the cuts to avoid collinearity with earlier cut lines. If two consecutive crossings still lie on one straight side subdivided by later cuts, their joining segment is on an internal cut and is inside \(P\). In this case one may instead remove the redundant crossing by the following choice of partition order.

Cut recursively within each cell, always avoiding all **original** vertices other than the starting vertex, and never starting at a newly created vertex. Every cut endpoint in an edge interior splits that side only on the opposite cell. If a cell path enters and leaves across two portions of this same side, the two neighboring cells on the opposite side meet along the subdivision cut when consecutive there. More generally, the following direct argument handles all such subdivisions without any change of partition order.

Choose the crossing points away from all subdivision vertices. Each open link is either in the interior of its cell or on a shared straight side. In the latter case the link is still in \(\operatorname{int}P\), since an internal cut, except at its original endpoints, is interior to \(P\). The last link to \(t\) can lie on such a side only if \(t\) is on its supporting line. The cuts can be chosen to avoid \(t\) except when they start there, and a shortest path to a cell containing \(t\) never crosses a side containing \(t\) on its last step. Thus the last link approaches \(t\) from inside its cell. If the resulting chain touches itself, erase loops chronologically, subdividing at the contact points. At an intersection of two links, retain the prefix of the earlier link and the suffix of the later link. This replaces at least two links by at most two. For an overlap take an endpoint of the overlap. Intersection points of \(K\)-segments have coordinates in \(K\), and the same is true of overlap endpoints. Repeating gives a simple path, after merging straight continuations and deleting zero links.

Consequently we have a simple polygonal path
\[
p_0=g,\ p_1,\ldots,p_m=t,\qquad m\le r+1,
\]
with all vertices in \(K^2\), all points except possibly \(t\) interior to \(P\), and the last segment directed strictly into \(P\) when followed from a boundary target. Only interior containment away from \(t\) and an available open inward cone at \(t\) will be needed.

#### 4.2. A chain of ellipses and circles

Take pairwise disjoint small closed disks centered at the bends \(p_1,\ldots,p_{m-1}\), with positive rational radii. Choose them inside \(\operatorname{int}P\), missing \(g,t\) and every nonincident link. On each incident link trim its end back to a point strictly inside the disk, distinct from the center. Use rational fractions of the link for the trims. Keep \(g,t\) untrimmed. The remaining closed segments are pairwise disjoint. Each crosses every incident circle transversely once, with its other end outside that disk.

For a trimmed segment \(AB\), take a transverse vector \(v\in\mathbb Q^2\) and use affine coordinates
\[
z=A+s(B-A)+uv.
\]
The ellipse
\[
u^2=\eta^2s(1-s),\qquad 0\le s\le1
\]
has a quadratic equation over \(K\) for positive rational \(\eta\). Its two sides are \(A+s(B-A)\pm\eta\sqrt{s(1-s)}\,v\). Write its defining polynomial with positive sign outside the ellipse. Use the same sign convention for each circle.

For sufficiently small \(\eta\), all ellipses are pairwise disjoint and miss nonincident disks, by compact separation of the trimmed segments. Each incident circle meets the ellipse twice, once on each side, transversely. Indeed, on a compact parameter interval around the original segment–circle crossing in \(0<s<1\), both sides converge in \(C^1\) to the segment with its nonzero radial derivative at the crossing. Outside that interval the segment has positive distance from the circle, and convergence is uniform.

At \(t\in\partial P\), orient the last segment with \(B=t\). Choose \(v\) strictly inward at \(t\) and transverse to \(A-t\), taking the side with \(+v\). Both \(A-t\) and \(v\) can be taken in the same open convex sector inside the local polygon angle, by choosing \(v\) sufficiently close to \(A-t\). Then
\[
z-t=(1-s)(A-t)+\eta\sqrt{s(1-s)}\,v
\]
lies in that sector near \(t\), and the tangent from \(t\) into the selected arc points along \(v\). Away from \(t\), compactness keeps the selected side inside the polygon. All other needed pieces are interior for small enough \(\eta\).

Follow one side of the first ellipse from \(g\) to the first circle. Each incident ellipse cuts out a short arc on the circle inside that ellipse. The two removed arcs at a bend are disjoint because the ellipses are disjoint. The two remaining circle arcs each connect a crossing of the incoming ellipse to one of the outgoing ellipse. Thus either choice of incoming side leads to one outgoing side, and the two choices lead to different sides. Starting from the required side at \(t\) and working backwards gives a route to \(g\), where either side is allowed.

This constructs a simple piecewise regular arc from \(g\) to \(t\). Away from its transverse junctions exactly one defining polynomial vanishes and all others are positive. At each junction the two chosen half-arcs bound the sector where both incident polynomials are positive.

#### 4.3. Smoothing over \(K\) while fixing the endpoints

Let \(F_0\) be the product of the \(m\) ellipse equations and \(m-1\) circle equations. Put
\[
H(z)=\|z-g\|^2\|z-t\|^2,\qquad F_\epsilon=F_0-\epsilon H .
\]
The coefficients are in \(K\) for rational \(\epsilon>0\). The degree is at most \(4m-2\) since \(m\ge2\). Both endpoints remain zeros with unchanged nonzero gradients because \(H\) and its first derivatives vanish there.

At a junction use the two crossing equations \(u,v\) as local coordinates. Write \(F_0=uvG\), with \(G>0\) there. Also \(H>0\) there. The change of coordinates
\[
U=u,\qquad V=vG/H
\]
has nonsingular derivative at the crossing and preserves the signs of the two coordinates locally. The perturbed equation becomes \(UV=\epsilon\). In a small coordinate square its positive branch joins the two selected sides, is regular, and lies in the interior of \(P\).

Choose disjoint such squares around the finitely many junctions. On every remaining compact smooth piece the gradient of \(F_0\) is nonzero. In a narrow normal strip along that piece, the derivative in the normal direction stays bounded away from zero. For sufficiently small \(\epsilon\), the same holds for \(F_\epsilon\), with opposite signs on the two long sides of the strip. Each normal fiber therefore has a unique nearby zero, depending smoothly on the fiber parameter. Extend the strips slightly into the junction charts. Uniqueness identifies their zeros with the positive hyperbola branches there. At the endpoints the fixed zeros select the required branches. The unchanged strictly inward tangent at a boundary target, together with \(C^1\) convergence, keeps the terminal portion inside \(P\). The compact remainder has positive clearance from the boundary.

Taking one sufficiently small positive rational \(\epsilon\) now produces a connected regular arc of \(F_\epsilon=0\) inside \(P\) through \(g,t\).

#### 4.4. Obtaining an absolutely irreducible carrier

Factor \(F_\epsilon\) over an algebraic closure of \(K\). At every point of the arc, exactly one irreducible factor vanishes and its multiplicity is one. Two vanishing factors or a repeated vanishing factor would force the gradient of the product to vanish. The choice of factor is locally constant along the arc, hence constant by connectedness.

Normalize that factor by making a chosen leading coefficient one. Every automorphism of \(\overline K/K\) sends it to a normalized factor through \(g\in K^2\). Uniqueness at \(g\) fixes the factor under every such automorphism. It therefore belongs to \(K[X,Y]\), is absolutely irreducible, and is regular along the whole arc by the product rule. Its degree is at most
\[
4m-2\le4(r+1)-2=4r+2.
\]
This is an admissible carrier in Definition 5.3. The same rational interior guard works for every target, which proves the asserted kernel inclusion. \(\square\)

The proof answers the sufficient-degree sentence of Problem 10.2. The exact kernel at smaller degrees and its comparison with the real-coefficient kernel at each fixed degree remain outside this result.

