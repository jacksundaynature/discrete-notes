# ANS-946 — Main review of report 145

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-145](../papers/rational-conics-and-polygon-degree/paper.md); the line numbers refer to it. The repairs and corrections it asks for were made afterwards; the changed lines are the subject of [ANS-969](ANS-969-codex-confirm-visibility-145.md). The programs of the reviewer are not included; in this copy the links to them are replaced by their names, and the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `8be75fb68139f912e1e6f8389c2f65eff768ccc53979c4dd4f3ca4ad8897c6bb`.

**Both theorems are CORRECT.** Theorem 1 is an immediate application of the line-restriction argument already used by Barrett. Theorem 2 gives the asserted uniform bound over \(K\). I found a repairable gap in the path proof, a wrong junction count, and a wrong numerical gradient bound. The component in Theorem 2 descends to **\(K\)**. Descent to \(\mathbb Q\) is false in general.

| Frozen `paper.md` | Verdict | Finding |
|---|---|---|
| Lines 13–29 | **WRONG** as verbatim quotations | Several passages in quotation marks are paraphrases. The mathematical interpretation is substantially correct. |
| Lines 33, 45–51, Theorem 1 | **CORRECT — PROVED** | The quadratic target and the excluded segment point work exactly. |
| Lines 37–39, 55–77, Theorem 2 | **CORRECT — PROVED** | The proof below supplies the path and compactness details. The degree bound is \(4r+2\), uniformly in \(K\). |
| Lines 59–61, Lemma 3 | **GAP**, repairable | The last chord can run along a cut, so the stated strict angle conclusion for the chosen piece need not hold. A shortest choice of terminal piece fixes this. |
| Line 73, step (d) | **WRONG** count | The selected arc has \(2(m-1)\) ellipse–circle junctions. The degree count is correct. |
| Lines 75–77, steps (e)–(f) | **CORRECT** with the details below | One positive rational \(\epsilon\) works. The same absolutely irreducible factor contains both exact endpoints and is regular along the entire selected arc. |
| Line 91, numerical lower bound | **WRONG** | For \((1,2)\), the branch staying inside has sampled minimum gradient about \(5.32\cdot10^{-5}\). The \(1.20\cdot10^{-4}\) branch leaves the polygon. |

I verified all seven entries of the frozen `SHA256SUMS`. The SHA-256 of `paper.md` is `730e1d9e2131d58d773d4bd88fd779ed7d385fc4c3be4ccd8cb562af8b79b65a`. The independently downloaded v1 PDF and the local source PDF agreed byte for byte. I used the PDF and the source TeX for the quotations. The adjacent plain-text extraction alters words, including in the questions. The frozen folder was left untouched.

## 1. Source text and scope

The quotations below reproduce the wording of Barrett’s v1, with mathematical typography rendered in Markdown and cross-references expanded to their printed numbers. Page numbers are the printed PDF pages. [Barrett, *Arithmetic Visibility in Polygons: Curved Sight in the Art Gallery*, v1](https://arxiv.org/pdf/2610.19506v1)

### Problem 10.2 and the separate question immediately following it

**Page 33, §10.2, Problem 10.2 (Fixed-degree kernels over a number field).**

> Which rational polygons have nonempty \(\operatorname{Ker}_d(P,K)\)? For fixed \(K\), can the number of vertices or reflex vertices bound a sufficient degree? How does this kernel compare with the set of rational guards that see every real point of \(P\) along real-coefficient carriers of degree at most \(d\)?

The next sentence, outside the numbered problem, reads

> For rational rather than \(K\)-coefficient conics, does the guard in Proposition 5.2 see every quadratic target in the upper arm of \(\mathcal{L}\), not just the displayed family?

On page 18, §5 sets

> \(\mathcal{L}=([0,2]\times[0,1])\cup([0,1]\times[0,2]).\)

Proposition 5.2 begins

> Fix \(g=(3/2,1/2)\). For a rational nonsquare \(r=a/b\) in lowest terms, with \(b>0\) and \(1/4<r\le3/4\), put \(t_r=(1/2,1+\sqrt r)\). There is a regular sight arc from \(g\) to \(t_r\) inside \(\mathcal{L}\) on an absolutely irreducible rational conic of primitive integer coefficient height at most \(24b\).

### Polygon, field, carrier and visibility definitions

**Page 4, opening of §2.**

> We adopt the art gallery problem convention of a *polygon* \(P\) being any closed region in the real plane bounded by simple closed piecewise-linear curves. Throughout this paper, a polygon means a simple polygon with nonempty interior. A *rational polygon* has vertices in \(\mathbb Q^2\). For any subfield \(K\subseteq\mathbb C\) write \(P(K)\coloneqq P\cap K^2\) to refer to the \(K\)-points of \(P\), including its boundary points. Similarly, \((\operatorname{int}P)(K)\) means the \(K\)-points in the interior of \(P\). We use \(\mathbb N=\{1,2,\ldots\}\), and write \(H\in[1,\infty]\) for a coefficient budget, allowing \(H=\infty\) to mean that no bound is imposed.

**Definition 2.1 (Admissible polynomials and their carriers).**

> For \(d\in\mathbb N\) and \(H\in[1,\infty]\), let \(\mathcal F_{d,H}\) be the set, modulo multiplication by \(-1\), of primitive absolutely irreducible polynomials \(F\in\mathbb Z[X,Y]\) such that
> \[
> 1\le\deg F\le d,\qquad \|F\|_\infty\le H.
> \]
> Here \(\|F\|_\infty\) is the largest absolute coefficient, and the second condition is omitted when \(H=\infty\).
>
> We call \(\mathcal F_{d,H}\) the set of *admissible polynomials* at budget \(d,H\). For any admissible polynomial \(F\) the affine curve \(\mathrm C_F\coloneqq Z(F)\) is its *admissible (sight) carrier*.

The field convention on the same page includes

> A chosen real embedding places the \(K\)-points in the real plane, where we consider visibility. If a sight arc joins two such points, it lies in \(\mathrm C_F(\mathbb R)\), but need not consist of \(K\)-points. Different real embeddings may place the endpoints differently relative to the polygon.

**Page 4, regular trace.**

> Write \(\operatorname{Reg}(\mathrm C_F)\) for the regular locus, i.e., the nonsingular points of the curve. Define the *regular trace* in \(P\) as
> \[
> \mathrm R_F(P)\coloneqq\operatorname{Reg}(\mathrm C_F)(\mathbb R)\cap P
> =\{z\in P:F(z)=0,\ \nabla F(z)\ne0\}.
> \]
> The regular trace is a semialgebraic set with finitely many connected components. Regularity refers to the carrier; its intersection with \(P\) may have endpoints or isolated points.

**Page 5, Definition 2.2 (Arithmetic visibility).**

> Distinct points \(p,q\in P\) satisfy \(p\sim_{d,H}q\) if they belong to the same connected component of \(\mathrm R_F(P)\) for some \(F\in\mathcal F_{d,H}\). We separately declare \(p\sim_{d,H}p\) for every \(p\in P\).
>
> If this relation is satisfied, we say that \(p\) *sees* \(q\) or that \(p\) *guards* \(q\) (see Figure 1).

**Remark 2.3.**

> Distinct points in a connected semialgebraic set can be joined by an arc. We call such an arc within one \(\mathrm R_F(P)\) a *sight arc*. Thus, for \(p\) to see \(q\) they must lie on a common admissible carrier and must be joined by an arc of that carrier contained in \(P\). The definition prohibits a change of carriers at an intersection and passage through a singular point of that carrier. Self-visibility is separate, so a target on no admissible carrier can still guard itself.

**Definition 2.4 (Arithmetic art gallery and guard number).**

> An *arithmetic art gallery* consists of a rational polygon \(P\), a set of targets \(T\subseteq P\), and a set of guards \(G\subseteq P\), equipped with the visibility relations \(\sim_{d,H}\) of Definition 2.2. For a budget \(d,H\), a finite set \(G_0\subseteq G\) is a *cover* of \(T\) if every \(t\in T\) is visible from some \(g\in G_0\). The *guard number* is
> \[
> \gamma_{d,H}(P;T,G)=\min\{|G_0|:G_0\subseteq G\text{ is a cover of }T\},
> \]
> with value \(\infty\) if no cover exists. When no confusion can arise, we call either these data or the polygon itself a *gallery*.

The paragraph after Remark 2.5 begins

> A guard need not use the same carrier for every target.

**Page 6, Remark 2.6, first two sentences.**

> The carrier field is \(\mathbb Q\), independently of the target field. If carriers are instead defined over \(K\), every pair of \(K\)-points has a \(K\)-line; degree-one visibility at unbounded coefficient height is then segment visibility.

**Page 12, Definition 4.9 (Edge guard visibility).** This is the separate edge-observer convention.

> Consider a rational polygon \(P\), a target set \(T\subseteq P\), and a budget \(d,H\). A closed edge \(E\) sees \(t\in T\) if there is a \(g\in E\) such that \(g\sim_{d,H}t\).
>
> Define \(\eta_{d,H}(P;T)\), the *edge guard number*, as the minimum number of closed edges needed to cover \(T\), with value \(\infty\) if no edge collection forms a cover. Edges are maximal, and their observing points may be real. Let \(\eta_{\mathbb R}(P)\) be the classical closed-edge count, i.e., the minimum number of closed edges needed to see every point of \(P\) by segments.

**Page 19, Definition 5.3 (\(K\)-sight).**

> Points \(p,q\in P\) satisfy \(p\sim^K_{d,H}q\) when the points coincide or lie in one connected regular trace component of a sight carrier defined by an absolutely irreducible \(F\in K[X,Y]\). This polynomial must have degree at most \(d\) and coefficient height at most \(H\), measured by the absolute multiplicative Weil height \(\mathbf H([\operatorname{coeff}(F)])\) of the coefficient vector. If this relation is satisfied, we say that \(p\) sees or guards \(q\) over \(K\). We omit \(H\) when \(H=\infty\).
>
> When \(K=\mathbb Q\), this agrees with Definition 2.2: every rational defining polynomial has a primitive integer representative whose coefficient height, measured as above, equals its largest absolute coefficient; see Remark 2.6.

**Definition 5.4 (Arithmetic kernel).**

> The *arithmetic kernel* of the gallery \((P;T,G)\) at budget \(d,H\) over \(K\) is
> \[
> \operatorname{Ker}_{d,H}(P,K;T,G)=
> \{g\in G:g\sim^K_{d,H}t\text{ for every }t\in T\}.
> \]
> We omit \(K\) when \(K=\mathbb Q\), omit \(H\) when \(H=\infty\), and omit \(T,G\) when \(T=P(K)\) and \(G=P(\mathbb Q)\). For nonempty \(T\), the kernel is nonempty exactly when one guard from \(G\) covers \(T\).

### Fit of the two claims

**CORRECT — PROVED.** Theorem 1 answers the separate question negatively. Its target has coordinate field of degree two, both coordinates are irrational, and it is strictly inside the upper arm. Theorem 2 answers the middle sentence of Problem 10.2 affirmatively. For every \(K\) in the stated real embedding, the guard is fixed while the carrier can depend on the target. All boundary points in \(K^2\), including every vertex, are required. A singularity anywhere on the selected arc, even at an endpoint, would invalidate it. Singularities elsewhere on the same absolutely irreducible carrier are allowed. Neither the other real branches nor the whole real curve have to stay in \(P\).

**WRONG as quotations, lines 13–27.** For example, line 27 gives “Which rational polygons have nonempty” in some renderings of the question with an altered heading and wording elsewhere. The exact v1 wording is given above. In particular, use “reflex vertices,” “a sufficient degree,” “upper arm,” and the source’s “regular trace.” Lines 15–23 also change terms or compress statements. I would replace the quoted text with the transcriptions above or mark the summaries as paraphrases. The answer to each mathematical question survives these corrections.

## 2. Theorem 1 — rational conics

**CORRECT — PROVED, lines 33 and 45–51.** This is immediate from the restriction of a degree-two polynomial to a rational line, or equivalently the line case of Bézout with Galois conjugation. Barrett already uses the same restriction principle in the proof of Theorem 4.11, pp. 37–38, and in §10.2, p. 33. Here the guard supplies one extra zero. [Source, pp. 37–38](https://arxiv.org/pdf/2610.19506v1#page=37)

- **Line 45 — CORRECT.** Write \(d=(-2/3,1)\) and \(t=g+\sqrt2\,d\). The inequalities \(1<\sqrt2<3/2\) imply \(0<x(t)<1\) and \(1<y(t)<2\). In the general statement, a nonzero coordinate of a rational direction recovers the parameter from the corresponding coordinate of the target. Hence the parameter generates the quadratic coordinate field.
- **Line 47 — CORRECT.** For any rational polynomial \(F\) of degree at most two through both points, \(f(S)=F(g+Sd)\) is divisible by \(S\) and by the quadratic minimal polynomial of the parameter. Those factors are coprime because a quadratic irrational has nonzero norm. Thus \(f=0\). Complete \(d\) to a rational affine frame at \(g\). The restriction to the transverse coordinate zero vanishes identically, so that coordinate divides \(F\). Absolute irreducibility forces \(F\) to be a scalar multiple of the line equation. This also treats carriers of degree one.
- **Line 49 — CORRECT.** The line is \(6X+4Y=11\). At \(S=2/3\), the point is \((19/18,7/6)\), strictly outside \(\mathcal L\), and \(0<2/3<\sqrt2\). A connected subset of the line projects to an interval in \(S\). The two endpoints therefore cannot belong to one connected regular trace component. This argument applies whenever the joining segment exits the closed gallery.
- **Line 51 — CORRECT.** In the displayed family the conjugate line \(X=1/2\) misses \(g\). Proposition 5.2 supplies the conics. Incidence with two conjugates alone would give only two zeros on that line.

The proof works at \(H=\infty\) and so rules out every finite coefficient budget. It also answers the interpretation requiring conics of degree exactly two.

## 3. Theorem 2 — uniform degree

**CORRECT — PROVED, lines 37–39 and 55–77, with the following repairs.** The degree estimate uses the number of links of a path with an inward final direction. The delicate points are the choice of that path, the exterior quadrant at each smoothing, and the passage from local graphs to an arc with fixed endpoints.

### 3.1. Lines 37–39 and 55–61 — short path

**Line 55 — CORRECT.** Coincidence uses self-visibility. For distinct points whose segment lies in \(P\), the determinant equation of their line is over \(K\), has constant nonzero gradient and contains the full segment. A simple polygon with no reflex vertex is convex, including when there are redundant collinear vertices.

**Line 59 — GAP in the written argument.** The clause “or in an open cut” allows the last chord to follow a side of \(C_k\). In that case its direction need not point “strictly into the angle of \(C_k\).” For instance, on an existing cut with endpoint \(t\) on the old boundary, a point \(x_k\) on that cut gives a direction along the side of either incident piece. The text also allows \(t\) on the last shared segment and does not explicitly exclude \(x_k=t\). The direction “avoids … every earlier cut line” should mean avoiding finitely many directions or incidence points. A later cut can end on an earlier cut.

**Repair and independent proof of Lemma 3.** At a reflex vertex of a current piece with interior angle \(\theta\in(\pi,2\pi)\), measure angles from one bounding ray in the interior sector. Choose a ray of angle in \((\theta-\pi,\pi)\). Exclude the finitely many directions through other current vertices, \(g\), and \(t\) when distinct from the origin of the ray. Also exclude directions parallel to earlier cuts. Rational directions are dense, so one is available. Stop at the first boundary point of the current piece. The start is strictly inward, the piece is bounded, and the end is in the relative interior of an edge. Intersecting rational lines gives a rational endpoint. The cut separates the simple piece into two simple pieces. Both angles at its start are \(<\pi\), both at the new endpoint are \(<\pi\), and every other reflex angle belongs to exactly one child. After \(r\) cuts there are \(r+1\) rational convex pieces with disjoint interiors.

The positive-length adjacency graph is connected. Each subdivision replaces a cell by two adjacent cells and preserves each former adjacency on at least one positive-length subsegment. The guard lies in the interior of a unique cell. Among **all** cells containing \(t\), choose one at minimum graph distance from the guard cell and take a shortest chain \(C_0,\ldots,C_k\) to it. Then \(1\le k\le r\), since \(k=0\) would give a contained segment.

For \(1\le i\le k\) choose \(x_i\) rational in the relative interior of a common side segment, away from all subdivision vertices. Such a point has a neighborhood split only between \(C_{i-1}\) and \(C_i\). It is interior to \(P\). Each intermediate chord joins relative interiors of different supporting sides of its convex cell. Indeed, if \(x_i,x_{i+1}\) lay on the same supporting line, the two neighboring cells would occupy the same exterior side of that line at the respective interfaces. One can avoid this possibility altogether by observing that two **different cuts** have nonparallel supporting lines by construction. Two successive interfaces on the **same** original cut lie on the same side of the middle cell only if both neighbors are across that cut. In that case one needs an extra precaution. The following choice gives a direct construction that also handles this case.

When choosing a cut from a remaining original reflex vertex, choose the direction so that its endpoint on an earlier cut, if any, is a new subdivision vertex, as above. A cell with two collinear portals on one of its sides can indeed arise. A chord between their relative interiors runs along an open original cut and is interior to \(P\). All points of this chord, including any subdivision vertices it traverses, are strictly between the original cut endpoints. Every other open intermediate chord lies in the cell interior by convexity. The first open chord lies in \(\operatorname{int} C_0\). For the last chord, if \(t\) were on the supporting side containing \(x_k\), it would lie on the original cut, possibly beyond the part shared with \(C_{k-1}\). This possibility also has a simple resolution. If \(t\in\partial P\), it must be an endpoint of that original cut, since its open part lies in \(\operatorname{int}P\). In that case the backward direction along the cut points strictly into **\(P\)**, because the cut starts strictly inward and ends transversely at an old edge if its endpoint is on \(\partial P\). If the final open chord lies in \(\operatorname{int}C_k\), its backward direction is strictly inside the local sector of \(P\). If \(t\in\operatorname{int}P\), no direction condition is needed. Minimum distance excludes \(x_k=t\).

There is an even shorter way to remove all portal degeneracies in this proof. **Use any shortest chain to a cell containing \(t\)** and the rational interface points just chosen. In each cell, a link whose open part lies on its boundary lies on an open original cut, by the preceding side argument. Each open link thus lies in \(\operatorname{int}P\). Since the only possible exceptional endpoint is \(t\), the boundary direction follows directly from the local polygon sector and the interior of the open last link. A ray lying on a bounding ray of that sector would give boundary points arbitrarily close to \(t\). This also covers reflex targets, vertices created by cuts, and targets in edge interiors.

**Line 61 — CORRECT with a choice specified.** In a nontrivial overlap choose an endpoint of the intersection, which is in \(K^2\). An arbitrary real point of an overlapping interval need not have coordinates in \(K\). For a single transverse intersection solve the two linear equations over \(K\). Splice at that point, delete zero links, and merge collinear adjacent links by replacing them with the segment between their outer endpoints. This segment is contained in their union, including in the backtracking case. Every splice reduces the number of links. The final approach to a boundary target still lies on an inward subsegment. The resulting injective path has \(2\le m\le r+1\).

### 3.2. Lines 63–71 — coefficients, separation and transversality

**Line 63 — CORRECT with a clarification.** Coordinates of the \(p_i\) and the \(v_j\) may be in \(K\). Choose \(\rho,\tau,\eta,\epsilon\) rational. The trimmed endpoint a distance \(\tau\) along a link is obtained using its length, which need not lie in \(K\). This is a genuine coefficient issue if one implements the instruction in line 65 literally.

**Line 65 — GAP in the field assertion, repairable.** The phrase “trimmed by \(\tau\) at each end that is a bend” ordinarily specifies Euclidean distance. For example, trimming a rational diagonal of direction \((1,1)\) by a nonzero rational distance gives a displacement \((\tau/\sqrt2,\tau/\sqrt2)\), outside \(\mathbb Q^2\). The proof later needs the trimmed endpoints in \(K^2\). The following modification achieves this with the same degree and geometry.

Choose rational \(\rho>0\) below all the positive separation bounds in line 65 and below a third of every link length. These bounds exist by compactness, simplicity and finiteness. For each end at a bend trim by a **rational fraction** \(\lambda\) of the link vector, with \(0<\lambda<1/3\) and \(\lambda\max_j|p_j-p_{j-1}|<\rho/2\). Keep the guard and target. All \(A_j,B_j\) now belong to \(K^2\). Each trimmed segment is compact, different segments are disjoint, and each incident circle is crossed once, radially and transversely. No unlisted disc meets the segment. This is also a convenient repair for the unit-vector normalizations in the numerical implementation.

**Lines 67–69 — CORRECT after that repair.** The coordinate matrix with columns \(B_j-A_j,v_j\) is invertible over \(K\). The closed ellipse is described by \(0\le s\le1\), \(|u|\le\eta\sqrt{s(1-s)}\), with regular tips since \(e_{j,s}=\mp\eta^2\) there. At a boundary target the direction \(A_m-t\) is strictly inward. Choose a nonparallel rational vector \(v_m\) sufficiently close in direction that the closed interval of directions between them is contained in the open inward sector and has width \(<\pi\). This works also at reflex vertices.

**Line 71 — CORRECT, with the following justification of “by compactness.”** The ellipses are contained in tubes of radius \(\eta|v_j|/2\) about \(S_j\). Use the finitely many positive distances between disjoint segments, nonincident segment–disc pairs, and the relevant compact interior portions and \(\partial P\). For an incident circle set
\[
z_j^\pm(s)=A_j+s(B_j-A_j)\pm\eta\sqrt{s(1-s)}\,v_j,\qquad
q^\pm(s,\eta)=|z_j^\pm(s)-p_i|^2-\rho^2.
\]
At \(\eta=0\) the unique root \(s_0\) is interior to \((0,1)\), with \(|q_s(s_0,0)|=2\rho|B_j-A_j|>0\). On a small closed interval about \(s_0\), both \(s\)-derivatives remain of fixed nonzero sign and the endpoint values are opposite for small \(\eta\). On its compact complement in \([0,1]\), uniform convergence excludes other roots. This gives precisely two transverse crossings per incidence, and preserves the order of crossings along each side. Compactness alone would only exclude distant roots.

Near \(t\) on the chosen side, \(z-t=(1-s)(A_m-t)+\eta\sqrt{s(1-s)}\,v_m\). Its direction belongs to the chosen sector. First fix a small local sector ball at \(t\), then choose a final parameter interval and a bound on \(\eta\) keeping this portion within the ball. The remaining parameters stay a positive distance from \(\partial P\) for small \(\eta\). This order of choices avoids claiming a uniform boundary clearance up to \(t\). Take a single rational \(\eta>0\) below the finitely many resulting bounds.

### 3.3. Line 73 — the unsmoothed arc

**CORRECT construction, WRONG count.** The phrase “except at the \(m-1\) junctions where an ellipse and a circle vanish transversally” should read **“except at the \(2(m-1)\) junctions.”** Already for \(m=2\) one enters a circle from one ellipse and leaves it for another, at two distinct points.

For each incident ellipse the circle has exactly two transverse crossings. Its interior on that circle is one proper open arc, since the defining function changes sign exactly twice. The two removed arcs have disjoint closures because the closed ellipses are disjoint. The two complementary connecting arcs each have one end on each ellipse. On an intermediate ellipse each side runs between its two different incident discs in the order established above. The external part on that side joins the two circles. At terminal ellipses the selected external part runs to the tip. Thus starting at \(t\) on the prescribed side determines a simple route to \(g\). Disjointness of the discs, disjointness of the ellipses and nonincidence exclusions rule out any further intersections on that route. Each nonvanishing factor is positive there. In particular the chosen half-branches at every junction are the **exterior–exterior** pair.

### 3.4. Line 75 — one smoothing parameter, exact endpoints and boundary control

**CORRECT — PROVED with explicit gluing details.** Write
\[
F_0=\prod_{j=1}^m e_j\prod_{i=1}^{m-1}c_i,\qquad
H(z)=|z-g|^2|z-t|^2,\qquad F_\epsilon=F_0-\epsilon H.
\]
The squared norms mean sums of squares of affine coordinate differences. With the trimming repair all coefficients are in \(K\). The product of the leading quadratic forms is nonzero, and \(4m-2\ge6>4\), so the degree is \(4m-2\). At \(g,t\) exactly one factor of \(F_0\) vanishes and it has nonzero gradient. Both \(H\) and its gradient vanish there. Hence **for every \(\epsilon\)** both endpoints are exact zeros with their original nonzero gradients.

Take mutually disjoint small closed coordinate squares at the \(2(m-1)\) selected junctions inside \(\operatorname{int}P\), disjoint from the endpoints and all unrelated arc pieces. At one junction write \(F_0=uvG\) as in the draft. Both \(G,H\) are strictly positive in a sufficiently small neighborhood. The Jacobian of \((U,V)=(u,vG/H)\) at the junction is the Jacobian of \((u,v)\) multiplied by \(G/H\ne0\). After shrinking, these are smooth coordinates and \(F_\epsilon=H(UV-\epsilon)\). In a square of half-width \(a\), the positive branch joins \((a,\epsilon/a)\) to \((\epsilon/a,a)\) for \(0<\epsilon<a^2\). It is regular throughout. The negative branch plays no role.

Cut the remaining regular pieces at the square faces, extending each slightly into a collar of its face. They are finitely many compact embedded regular arcs. In a normal strip about each extended piece the normal derivative of \(F_0\) on the centerline has absolute value bounded below by a positive number. Choose the normal consistently, shrink the strip and use compactness to keep a fixed sign and a positive lower bound throughout. The values on its two long sides have opposite signs uniformly. Since \(F_\epsilon\to F_0\) in \(C^1\) on these compact strips, the same holds for small \(\epsilon\). Each normal fiber then has a unique zero, giving a \(C^1\)-close graph by the implicit function theorem. At a square face this graph meets the face transversely near the old point. Uniqueness on the collar identifies it with the adjacent positive hyperbola branch. The strips can be taken disjoint outside their prescribed collars. This proves gluing and prevents a jump to an unrelated component.

The endpoint fibers have zeros exactly at \(g,t\) by the preceding identities and uniqueness. At a boundary target parametrize the chosen end by \(a_\epsilon(u)\), starting at \(a_\epsilon(0)=t\) with \(u\ge0\) increasing toward the guard. Choose a smaller closed convex sector strictly inside the local open sector about \(a_0'(0)\). On a fixed small interval the derivatives stay in that sector by continuity and uniform \(C^1\) convergence, with positive projection on its axis. Integration places \(a_\epsilon(u)-t\) strictly inside the polygon’s sector for \(u>0\) small. Shrink the interval to stay in the local ball. The remaining selected compact pieces have positive boundary clearance. This proves containment at edges, convex vertices and reflex vertices.

Finally take the minimum of the finitely many positive restrictions for the squares, collars, strips and endpoint interval. A positive rational \(\epsilon\) below that minimum exists. The resulting embedded arc is in \(P\), passes through \(g,t\) exactly and has \(\nabla F_\epsilon\ne0\) everywhere on it.

### 3.5. Lines 77–79 — absolute irreducibility, descent and smoothness

**Line 77 — CORRECT over \(K\).** Factor \(F_\epsilon=c\prod_\nu\Phi_\nu^{a_\nu}\) into pairwise nonassociate irreducibles over an algebraic closure of \(K\) embedded in \(\mathbb C\). At a point of the arc, two vanishing factors or a vanishing factor with exponent greater than one would force the product gradient to vanish. Thus exactly one factor vanishes, its exponent is one and the product rule gives \(\nabla\Phi_\nu\ne0\). The intersections of the arc with the factor zero sets are disjoint relatively closed sets covering the arc. There are finitely many, so each is also relatively open. Connectedness selects a single factor \(\Phi\) through both endpoints.

Normalize a nonzero coefficient to one. Every automorphism of \(\overline K/K\) fixes the polynomial \(F_\epsilon\) and the point \(g\), so it preserves the unique normalized factor through \(g\). Its coefficients belong to \(K\). Irreducibility over \(\overline K\) gives absolute irreducibility, also after extension to \(\mathbb C\). Since \(\Phi\) vanishes on the whole arc, \(\Phi(t)=0\) exactly. Its regular trace connects the endpoints, and
\[
\deg\Phi\le4m-2\le4(r+1)-2=4r+2.
\]
The gradient argument proves smoothness **along the arc**. Global smoothness of the factor or its projective closure would require another argument. Definition 5.3 requires only the former.

**Requested \(\mathbb Q\)-descent — WRONG in general.** Even the full product can have coefficients outside \(\mathbb Q\). A rational guard alone cannot make all automorphisms over \(\mathbb Q\) preserve that product. For a concrete counterexample in the same gallery, let
\[
r=1,\quad K=\mathbb Q(\sqrt[7]{2})\subset\mathbb R,\quad
g=(3/2,1/2),\qquad t=(1/2,1+\sqrt[7]{2}/2).
\]
This upper-arm target has degree seven by Eisenstein. The segment leaves \(\mathcal L\), since in the parametrization \(g+\lambda(t-g)\) both coordinates exceed one for \(1/(1+\sqrt[7]{2})<\lambda<1/2\). A rational polynomial of degree at most six through \(t\) restricts to zero identically on \(X=1/2\). Its absolutely irreducible carrier would be that line, which misses \(g\). So even for a bent path the required factor cannot generally descend to \(\mathbb Q\). When \(K=\mathbb Q\), line 77 gives precisely rational descent.

**Line 79 — CORRECT in application, overly strong wording.** “The guard has to lie in \(K^2\)” suffices for the particular descent at \(g\). The same proof works using any regular \(K\)-point on the arc, including \(t\).

**Lines 37–39, 97 — CORRECT.** An interior open ball contains rational points. The angle sum of a simple \(n\)-gon is \((n-2)\pi\), so \(r\le n-3\) and \(4r+2\le4n-10\). The second question has an affirmative answer for both parameters. The construction also works pointwise with real coefficients and arbitrary real targets. This observation gives the same sufficient degree for interior rational guards in that model. It does not settle the comparison of the two kernels at arbitrary prescribed \(d\).

## 4. Independent computations

All programs were written in the assigned working folder. The runs below were sequential. The computations test the proofs and do not supply their quantifiers.

### 4.1. Exact incidence and containment — COMPUTED

I used `exact.py` (the reviewer's program, not included) with exact symbolic arithmetic. In the basis \(1,X,Y,X^2,XY,Y^2\), I formed the evaluation row at \(g\), the half-sum of the rows at \(t,t'\), and their difference divided by \(2\sqrt D\). I tested line containment by adjoining three evaluation rows at rational parameters \(0,1,2\) and comparing ranks. For the displayed target the matrix is
\[
\begin{pmatrix}
1&3/2&1/2&9/4&3/4&1/4\\
1&3/2&1/2&113/36&-7/12&9/4\\
0&-2/3&1&-2&7/6&1
\end{pmatrix}.
\]
Its rank is three, the augmented rank is three and the affine-linear columns have rank two. All nullspace vectors vanish on the line. The exterior witness and the four strict coordinate inequalities passed exactly.

I also used the family
\[
t=g+h(-k,1),\quad h=(a+b\sqrt D)/4,\quad
D\in\{2,3,5,7,11\},\quad -2\le a\le2,\quad 1\le b\le3,\quad
k=i/12,\quad 1\le i\le16.
\]
I retained \(1/2<h\le3/2\) and \(0\le3/2-kh\le1\). The segment crosses the missing open quadrant exactly when \(k<1\), by comparing its \(Y=1\) and \(X=1\) crossing parameters. All **361** retained parameter tuples passed the rank test. There were **196 blocked** and **165 contained** tuples. The latter control checks why forcing a line alone does not prove invisibility.

For Barrett’s \(r=1/2\) control the coefficient vector \((7,-6,-24,0,16,8)\) gave zero in all three incidence equations. The homogenized symmetric matrix had determinant \(56\). The polynomial has value \(-4\) at \((1/2,1)\), and adjoining that evaluation raised the rank to four. Thus the obstruction test distinguishes this conic from the forced-line family.

**Lines 85–87 — CORRECT for the stated experiment.** My separate `recount.py` (the reviewer's program, not included) used the frozen parameter ranges, exact radical signs and analytic clipping. It counted 52 cases in direction \((-1,2)\) and 55 in direction \((-2,3)\), totaling 107. Every one also had a witness among the 39 grid samples. The rational part of the control target is the midpoint of its two conjugates. Calling it \(\operatorname{Re}(t)\) is misleading because \(t\) itself is real.

### 4.2. Continuation, boundary tests and controls — COMPUTED

I used `continue_arc.py` (the reviewer's program, not included) and `replicate.py` (the reviewer's program, not included). I computed the gradient by differentiating the product recursively. Each step predicts along an oriented unit tangent, then solves on the fixed normal to that predictor by scalar Newton iteration. I halved a step on excessive turning or displacement. I required a forward crossing of the endpoint’s normal section with consistent tangent orientation and checked the endpoint equation. I included the endpoint neighborhoods in the polygon test. The largest sampled \(|F|/\|\nabla F\|\) in the main runs was at most \(2\cdot10^{-14}\). These are floating-point diagnostics.

**Independent parameters.** I used \(\rho=0.2,\ \tau=0.08,\ \eta=0.06\), with unnormalized transverse vectors and both initial orientations. In \(\mathcal L\) the bend was \((1/2,1/2)\), \(v_1=(0,1)\) and \(\epsilon=10^{-6}\). I also tested a U-shaped gallery
\[
[0,4]^2\cap\{x\le1\ \text{or}\ x\ge3\ \text{or}\ y\le1\}
\]
with path \((1/2,7/2),(1/2,1/2),(7/2,1/2),(4,4)\), transverse vectors \((1,0),(0,1),(-1,-1)\), and \(\epsilon=10^{-8}\). The two-bend construction has degree ten. Maximum steps \(4\cdot10^{-4}\) and \(2\cdot10^{-4}\) gave the same containment classifications.

| Target | Last \(v\) | Steps on a contained branch at \(2\cdot10^{-4}\) | Sampled minimum \(\|\nabla F\|\) | Other branch’s maximum coordinate violation |
|---|---|---:|---:|---:|
| Theorem 1 target | \((-1,0)\) | 11,125 | \(8.70\cdot10^{-5}\) | 0 |
| \((3/8,2)\) | \((1/4,-1)\) | 11,953 | \(3.07\cdot10^{-4}\) | \(6.3\cdot10^{-4}\) |
| \((0,2)\) | \((1/2,-1)\) | 12,565 | \(3.62\cdot10^{-4}\) | \(6.3\cdot10^{-4}\) |
| \((1,2)\) | \((-1,-1)\) | 16,297 | \(9.03\cdot10^{-5}\) | \(1.9\cdot10^{-3}\) |
| U-gallery \((4,4)\) | \((-1,-1)\) | 46,571 | \(5.08\cdot10^{-4}\) | \(1.8\cdot10^{-3}\) |

The U-gallery trace visited both bends in order. The maximum sampled violation on each selected branch was zero. For the orthogonal path through \((1/2,1/2)\) to \((1/2,2)\), changing the sign of \(\epsilon\) returned both traces to \(g\) without reaching \(t\). At \(\epsilon=0\) I located four ellipse–circle crossings, with gradient norms below \(1.1\cdot10^{-19}\). Removing the circle in this independent geometry still allowed one contained trace. The no-circle failure in the frozen example depends on its geometry.

**Frozen parameters, independently traced.** I repeated the four cases of `programs/tube_trace.py`, lines 90–125, with my continuation routine at maximum steps \(2\cdot10^{-4}\) and \(10^{-4}\). Both orientations reached the target in all four cases. The table gives the branch with zero sampled violation, choosing the larger minimum gradient when both qualified.

| Target | Steps at \(2\cdot10^{-4}\) | Minimum gradient on selected branch | Other branch’s maximum violation |
|---|---:|---:|---:|
| Theorem 1 target | 11,430 | \(1.49\cdot10^{-4}\) | 0 |
| \((0,2)\) | 12,472 | \(1.83\cdot10^{-4}\) | \(5.1\cdot10^{-4}\) |
| \((0.3,2)\) | 16,052 | \(5.17\cdot10^{-5}\) | \(1.5\cdot10^{-4}\) |
| \((1,2)\) | 16,166 | \(5.32\cdot10^{-5}\) | \(1.9\cdot10^{-4}\) |

**Line 91 — WRONG numerical lower bound, repairable.** The frozen output itself gives the two \((1,2)\) branches as \((1.4\cdot10^{-4}\text{ outside},\,1.20\cdot10^{-4}\text{ minimum gradient})\) and \((0\text{ reported outside},\,5.37\cdot10^{-5}\text{ minimum gradient})\). I reran the frozen tracer and reproduced these values. My finer steps \(5\cdot10^{-5}\) and \(2.5\cdot10^{-5}\) found a point near \((1.000194864,1.999828693)\) on the first branch. The second stayed inside at the sampled points with minimum about \(5.32\cdot10^{-5}\). Delete the lower bound or report the per-branch sampled values.

The frozen tracer skips the outside test within \(4h\) of \(t\) and stops within \(1.5h\) of it, `programs/tube_trace.py`, lines 81–84. This explains how a short excursion near the top edge can be missed. Line 91 should describe sampled containment with that exclusion. The exact endpoint and inward-branch proof in §3.4 above is independent of the stopping test.

**Line 93 — CORRECT for the specified controls only.** For the frozen quadratic target my two orientations both returned to the guard without reaching the target in all four controls. At maximum step \(2\cdot10^{-4}\) the step counts per orientation were 9,397 and 9,370 without the circle at \(10^{-6}\) and \(10^{-10}\), 110 at \(\epsilon=10\), and 8,569 at \(-10^{-6}\). The evidence concerns the traced branches for these inputs. It gives no general impossibility result for degree four.

## 5. Prior work and limits of the search

**Search record — 2026-12-26 JST.** I found no earlier answer in the material I could inspect. Theorem 1 follows immediately from a known argument in the source itself. Theorem 2 requires the geometric construction or an equivalent uniform-degree argument. Barrett’s Theorems 8.2–8.3 give arithmetic arc lifting with endpoint- and geometry-dependent bounds. They do not directly imply the \(4r+2\) estimate. The convex decomposition, local smoothing and descent steps each have elementary proofs above. I make no novelty claim.

- **Source, citations and later work.** The arXiv record displayed v1. The arXiv author search for Barrett’s full name returned two entries, the source and the earlier *Curvature on the integers, I*. The OpenAlex work record retrieved by DOI had `cited_by_count = 0`, with a last update dated 2026-11-24. OpenCitations returned `[]`. The Semantic Scholar query and a further OpenAlex author query returned HTTP 429. I also searched the title, identifier, author, “fixed-degree kernels,” “reflex vertices,” “sight carriers,” “rational conics,” “upper arm,” and combinations of arithmetic visibility, polynomial arcs and art-gallery guarding in web and scholarly search. I found the source and secondary listings, with no citing solution identified. Citation-index coverage after the recorded update is incomplete. [arXiv record](https://arxiv.org/abs/2610.19506) · [OpenAlex work](https://api.openalex.org/works/https://doi.org/10.48550/arxiv.2610.19506) · [OpenCitations query](https://api.opencitations.net/index/v2/citations/doi:10.48550/arxiv.2610.19506)
- **DataCite.** I inspected all eight returns for descriptions containing “arithmetic visibility,” “curved sight,” “sight carrier” or the identifier. I checked all 94 returns for the requested He creator with visibility, art gallery, sight arc, sight carrier, curved sight or arithmetic kernel, and both returns for that creator with **Barrett**, the sole source surname. The latter concerned quantum causal models and graph connectivity. I also inspected saved DataCite responses for polygon, gallery, conic or Barrett with that creator across 197 records, for Barrett as creator, and for the title and art-gallery/curve combinations. The nearby visibility records concerned the Beer index, straight-segment kernels and planar visibility. The broader combined live query timed out. [DataCite](https://commons.datacite.org/)
- **GitHub files.** I searched the available snapshots of the requested Turing, Kiwi, Open Math Swarm and Unsolved Science repositories, Open Math Agents at `upstream/main` (`382e5f7d5de`), and Formal Papers 2025 for the dotted and separator-varied identifier, “arithmetic visibility,” “curved sight” and the fixed-degree problem title. I searched the available 69,195-line Formal Papers 2026 path listing, whose first line flags truncation, and the full returned `blakestone-x/math` README for the identifier and topic terms. I also searched commit messages in the latter two repositories. No matching solution surfaced. [Open Math Agents](https://github.com/lefttosolve2/open-math-agents) · [Blakestone math](https://github.com/blakestone-x/math) · [Formal Papers 2025](https://github.com/google-deepmind/formal-papers-2025) · [Formal Papers 2026](https://github.com/google-deepmind/formal-papers-2026)
- **GitHub issues, PRs and code-search blocker.** I searched issues and pull requests by the identifier, including comments, and ran scoped searches for the identifier, arithmetic visibility, curved sight, Barrett with gallery, and art gallery, including Unsolved Science issues and Open Math Agents PRs. The global identifier issue/PR and commit searches returned no hits. The requested `gh api --method GET search/code -f q=2610.19506` failed to connect. The connected code-search service returned HTTP 429, and the unauthenticated REST code-search endpoint returned HTTP 401. **Global GitHub code search remains unverified.** The repository and issue checks above give partial coverage. [Unsolved Science issues](https://github.com/Okidoki9903/unsolved-science/issues) · [Open Math Agents PRs](https://github.com/lefttosolve2/open-math-agents/pulls)

## 6. Editorial disposition

**Theorem 1 — CORRECT. Theorem 2 — CORRECT with the repairs in §§3.1–3.2.** Before using the frozen text, correct the quotations, choose the portal points and terminal cell explicitly, trim by rational affine fractions, count two junctions per bend, and correct the numerical bound. The coefficient-field issue at line 65 is essential to the proof as written. The final carrier is absolutely irreducible over \(K\), regular on the connecting arc, and passes through the specified \(K\)-point exactly. The stronger rational-descent requirement fails even in the one-reflex-vertex example above.
