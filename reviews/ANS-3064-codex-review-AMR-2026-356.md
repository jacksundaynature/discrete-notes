# Referee report on *Every planar lattice admits a range of minimizing double tilings of type (4;8)*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-356](../papers/lattice-double-tilings/paper.md), version 1, in a separate session of the same kind of system as the author of the verified draft. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution. OpenAI Codex verified it and drafted the report reviewed here. The reviewer independently reproduced 3,550 single-hexagon and 3,708 double-hexagon reconstructions and checked the cost controls. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `20a641443ab589670d79ed0155e283bedbe5f72a18cda46fe7aa441f2b580962`.

CORRECT

**PROVED — Overall verdict.** The answer to Problem 4.1 is **no**. For every rank-two planar lattice, the open interval in `paper.md`, lines 23–30, gives positive area fractions for which a minimizer exists and every minimizer has type \((4;8)\), up to exchange and null sets. The proof works for arbitrarily thin lattices and for ties among shortest vectors. I found one ambiguity about the sign of a neighbor translation on line 59. The subsequent vertex calculation uses the correct sign.

**COMPUTED — Reproduction.** The release passed its checksum and output comparisons. My independent program reproduced the counts of 3,550 single-hexagon and 3,708 paired-hexagon reconstructions, and both cost controls. The smallest observed gaps over the 357 polygon comparisons were approximately \(0.01090647\) and \(0.07311792\).

**OPEN — Scope.** The argument gives a sufficient interval. It leaves the full fixed-lattice profile, sharp transitions and uniqueness undetermined.

## 1. Question, admissibility and external inputs

**CORRECT — PROVED. `paper.md`, lines 1, 9–21, 30–32, 113, 117–118.** The question on line 11 agrees with [Nobili, Novaga and Paolini, §4.1, Problem 4.1, p. 19](https://arxiv.org/pdf/2502.08396v3#page=19).

> Are there lattices \(G\) in \(\mathbb R^2\) such that no periodic 2-tilings isoperimetric relative to \(G\) are of type (4;8)?

The comparison fixes the lattice and both generator areas. Exhibiting even one positive area split with a minimizing tiling of this type for each lattice negates the question. The paper proves the stronger assertion for every minimizer throughout an interval. The title and opening stay within that assertion. The source defines the cost as half the sum of the two generator perimeters, so an interface between two translates of the same generator contributes to the cost. [Source, pp. 2–3](https://arxiv.org/pdf/2502.08396v3#page=2)

The two generators have disjoint interiors in the measure-theoretic sense, and their union tiles by lattice translations up to null sets. Conversely, a partition of a fundamental domain provides these generators. Measurable representatives can be replaced by Borel representatives up to null sets. The infimum is finite because one can split a basis parallelogram by a parallel straight cut at the prescribed fraction. With \(N=2\), \(L^2=D\) in the existence paper’s notation, and \(\mu=0\), Theorem 3.2 attains the outer minimum and Proposition 3.1 attains the finite inner minimum. [Nobili and Novaga, §3.1, pp. 5–7](https://arxiv.org/pdf/2406.12461#page=5)

The fixed-lattice classification applies to positive areas. A dilation to unit covolume, if needed, multiplies every admissible cost by the same positive factor. Theorem 1.1 gives the three types and the stated shape of \((4;8)\). Theorem 2.1 supplies regular representatives and triple junctions at \(120^\circ\). The proofs of Theorems 2.4 and 2.6 supply the straight-edge geometry used below. In particular, the two-triangle stationary case is excluded in the proof of Theorem 2.6. No uniqueness or optimality under variation of the lattice is needed. [Source, p. 3](https://arxiv.org/pdf/2502.08396v3#page=3) · [Regularity and classification, pp. 6–12](https://arxiv.org/pdf/2502.08396v3#page=6)

## 2. Reduction and bounds from periods

**CORRECT — PROVED. Lines 36–46.** Divide lengths by \(d\) and choose \(e=(1,0)\), \(f=(t,y)\), with \(y>0\), \(L=|f|=b/d\ge1\). Comparing \(|f|\) with \(|f\pm e|\) gives \(|t|\le1/2\), and signs and reflection allow \(t\ge0\). Reduce any lattice vector by integer multiples of \(e,f\) to \(ae+cf\) with \(|a|,|c|\le1/2\). If both coefficients are nonzero, nonparallelism gives
\[
|ae+cf|<\tfrac12(1+L)\le L.
\]
If only one is nonzero the length is also below \(L\). A nonzero remainder independent of \(e\) contradicts the choice of \(f\), and a parallel remainder has length at most \(1/2\). Thus \(e,f\) form a basis. The normalized covolume is \(y\), and
\[
u=\frac yL=\sqrt{1-t^2/L^2}\in[\sqrt3/2,1].
\]
This includes \(L=1\) and \(t=1/2\). If independent shortest vectors exist, every choice of shortest vector has \(b=d\). Otherwise the shortest direction is unique.

For consecutive edges \(U,V,W,-U,-V,-W\), summing the determinants of consecutive vertices and dividing by two gives
\[
B=[U,V]+[U,W]+[V,W].
\]
Here \([a,b]=\Im(\bar a b)\). In the common frame \(U=a,\ V=c\omega,\ W=k\omega^2\), with \(\omega=e^{i\pi/3}\), this is \(\sqrt3(ac+ak+ck)/2\).

**CORRECT — PROVED. Lines 48–57, type \((3;9)\).** The source restores a fundamental hexagon whose six flat sides each have one chipped endpoint. There are three alternating chips. A flat interface pairs two translates of the same chipped tile, hence matches opposite flat sides of equal length. Each side regains the same length at its chipped end. The restored angles are \(120^\circ\) by the triple-junction geometry at the uncut corners and the three continuations at each restored vertex. [Source, proof of Theorem 2.6, pp. 11–12](https://arxiv.org/pdf/2502.08396v3#page=11)

For arc radius \(r\), the three sectors have angle \(\pi/3\) each. Their sum minus twice the equilateral triangle gives area \(B_T=(\pi-\sqrt3)r^2/2\), and the three arcs have total length \(\pi r\). Reflection symmetry at each triangle vertex puts the outgoing straight interface on the line through that vertex and the center, pointing away from the center. Restoring the tripod therefore adds back three lengths \(r/\sqrt3\). The six side extensions in the full hexagon perimeter contribute half their total to the old cost. The net added cost is
\[
(\pi-\sqrt3)r=\sqrt{2(\pi-\sqrt3)B_T}
\ge \sqrt{2(\pi-\sqrt3)A},
\]
where \(A\) is the smaller prescribed area. This also covers \(B_T>A\). The source gives the same tripod computation and radius convention. [Source, p. 14](https://arxiv.org/pdf/2502.08396v3#page=14) · [Lemma A.2, p. 21](https://arxiv.org/pdf/2502.08396v3#page=21)

Matching the edge from \(U+V\) to \(U+V+W\) with the opposite edge of a neighbor gives \(p=U+V\). Matching the edge from \(U+V+W\) to \(V+W\) gives \(q=V+W\). Then \([p,q]=B=y\). Since both are lattice vectors, the index of their span is one. In the common frame,
\[
p-\omega q=a+c+k,\qquad
|p-\omega q|^2
=\tfrac12\bigl(|p|^2+|q|^2+|p-q|^2\bigr)+\sqrt3\,y.
\]

The three vectors are pairwise nonparallel. At most one can be parallel to \(e\). Among vectors \(me+nf\) with \(|n|=1\), the closest horizontal offset to zero is \(t\), and every choice except \(\pm f\) has offset of absolute value at least \(1-t\). Ties at \(t=0,1/2\) cause no problem. For \(|n|\ge2\),
\[
4y^2-\bigl(y^2+(1-t)^2\bigr)\ge 9/4-1>0.
\]
Hence the three ordered lengths dominate \(1,L,|f-e|\). Since \(|f-e|^2=1+L^2-2t\), the claimed bound follows:
\[
P_{3;9}\ge\sqrt{1+L^2-t+\sqrt3\,y}+\sqrt{2(\pi-\sqrt3)A}.
\]

**CORRECT — PROVED. Lines 59–74, type \((6;6)\).** The existence of a self-adjacent hexagon and equality of opposite lengths follow from the cited Steps 1–3. One can also see the first point directly after connectedness is known. If all six neighbors of \(H\) belonged to the other orbit, consecutive neighbors would share an edge by the triple-point condition. Thus the other orbit would have a self-adjacency. A translated self-adjacency pairs opposite sides of equal length. Closure of the hexagon then forces equality of the other two opposite pairs, since their directions are independent. [Source, Theorem 2.4, pp. 8–10](https://arxiv.org/pdf/2502.08396v3#page=8)

Line 59 says “with \(U=U_1\) along that edge. The neighbor is \(H+q\) for \(q=V+W\).” To specify the sign unambiguously, choose the shared edge to be **\(-U_1\)** from \(U_1+V+W\) to \(V+W\). The neighbor across \(+U_1\) is \(H-q\). Both neighbors exist by translation, and the vertex on line 59 fixes the intended choice.

At \(U_1+V\), if all three tiles were from the same orbit, \(H\) would have same-orbit neighbors across the \(V,-U_1,W\) edges. Translating the adjacencies gives the opposite edges too. Every tile reachable by an edge crossing would belong to that orbit. The edge-adjacency graph is connected because a generic polygonal path between two interiors avoids vertices and crosses only finitely many edges by local finiteness. This would exclude the positive-area second orbit. The argument applies equally to a triple of the second orbit.

Write \(K\) for the third tile. Its consecutive vertices are
\[
U_1-W,\quad U_1+U_2-W,\quad U_1+U_2+V-W,\quad
U_1+U_2+V,\quad U_1+V,\quad U_1.
\]
Indeed, the last two edges are \(-V,-W\) by the shared sides with \(H,H+q\), and opposite sides agree. Across the \(-U_2\) edge lies \(K+q\), as the other two tiles at \(U_1+V\) are from the first orbit and the opposite \(U_2\) edge matches by translation. At \(U_1+U_2+V\), the third tile must therefore be from the first orbit. Its \(-W\) edge matches the \(+W\) edge of \(K\), giving
\[
p=U_1+U_2+V-W,\qquad q=V+W.
\]
The determinant is the sum of the two areas,
\[
[p,q]=[U_1+U_2,V+W]+2[V,W]=y.
\]
Thus these periods also form a basis. In the frame of \(U_1\), the two coefficients of \(V,W\) in \(p-i\sqrt3q\) contribute \(2|V|,2|W|\). Consequently
\[
P^2=|p|^2+3|q|^2+2\sqrt3\,y.
\]
If \(|p|\ge L\), the first two terms total at least \(L^2+3\). If \(|q|\ge L\), they total at least \(1+3L^2\ge L^2+3\). Independence guarantees at least one case. No equality of the two widths was assumed.

## 3. Competitor, strictness and quantifiers

**CORRECT — PROVED. Lines 78–85.** In basis coordinates the rhombus has vertices \((\pm s,0),(0,\pm s/L)\). Its translates lie in disjoint coordinate boxes for \(0<s<1/2\), including when \(L=1\). The four parts in a unit basis parallelogram translate back to its four quadrants. The remaining octagon and one whole rhombus therefore give a fundamental-domain partition up to null sets. The diagonal determinant gives area \(A=2s^2y/L\), so \(x=2s^2/L<1/2\).

The straight interfaces contribute \(1+L-4s\) per period after counting each pair once. The four cut edges occur in both generator boundaries, giving their full total length in \(P\). With \(z=t/L\),
\[
\left(\sqrt{2+2z}+\sqrt{2-2z}\right)^2=4+4\sqrt{1-z^2}=4(1+u).
\]
The cost is therefore \(P_R=1+L+4s(\sqrt{1+u}-1)\). The prescribed admissible class permits these polygonal corners.

**CORRECT — PROVED. Lines 87–96.** Since \(L-y=t^2/(L+y)\le (1/4)/(1+\sqrt3/2)=1-\sqrt3/2\), substitution of \(t\le1/2\) and this lower bound on \(y\) gives the two intermediate expressions in lines 91–92. Their excesses over the respective squared targets are
\[
(2-\sqrt3)(L-1),\qquad
2(1+\sqrt3-\sqrt7)(L-1).
\]
Both are nonnegative, also at \(L=1\). The second coefficient is positive because \(4+2\sqrt3>7\). This step remains valid as \(L\) grows without bound.

**CORRECT — PROVED. Lines 98–107.** The triangle increment at area \(A\) is \(2s\sqrt{(\pi-\sqrt3)u}\). Differentiation gives
\[
g'(u)=\frac{\sqrt{\pi-\sqrt3}}{\sqrt u}-\frac{2}{\sqrt{1+u}}.
\]
Both terms being compared are positive. The function \(4u/(1+u)\) increases, and its minimum on the allowed interval exceeds \(1.42>\pi-\sqrt3\). Hence \(g(u)\ge g(1)\). The straight comparison uses \(\sqrt{1+u}\le\sqrt2\). Together these give
\[
P_{3;9}-P_R\ge\sqrt3-2+s\,g(1),\qquad
P_{6;6}-P_R\ge\sqrt7-2-4s(\sqrt2-1).
\]

For the decimal bounds in line 107, the alternating series for \(\arctan(1/n)\) bounds it below with an even number of terms and above with an odd number. The tangent double-angle formula gives \(\tan(4\arctan(1/5))=120/119\). Subtracting \(\arctan(1/239)\) gives tangent one with angle in \((0,\pi/2)\), proving Machin’s identity. Using \(6,3\) terms for the lower bound and \(7,2\) for the upper bound in \(16\arctan(1/5)-4\arctan(1/239)\) gives \(3.14159<\pi<3.14160\). Squaring the stated radical bounds, including \(1.1872^2<3.14159-1.73206\), yields \(g(1)>0.71752\). At \(s=5/13\) the resulting strict lower bounds are
\[
\frac{417}{52000}>0.008,\qquad
\frac{2207}{260000}>0.008.
\]
The first affine bound increases and the second decreases. Their respective zeros are exactly \(s_-,s_+\) in lines 26–27. The first zero is positive, and \(s_+<1/2\) follows from \(\sqrt7<2\sqrt2\). Hence
\[
0<s_-<5/13<s_+<1/2.
\]
The proof uses strict comparisons throughout the open interval and makes no claim of strictness at either endpoint.

Existence now gives a minimizer with cost at most \(P_R\). Each of the two excluded types would have strictly higher cost, forcing every minimizer to have type \((4;8)\). Restoring the length scale multiplies costs by \(d\) and areas by \(d^2\). Since \(L=b/d\), the fraction is \(2s^2d/b\), and at \(5/13\) it is \(50d/(169b)\). This proves the theorem with the asserted quantifiers.

## 4. Programs and examples

**CORRECT — COMPUTED. `paper.md`, line 111, `README.md`, lines 9–13, `run_checks.sh`, lines 1–13, and both recorded outputs.** I ran the release runner on a copy in the working folder. All seven manifest entries passed and both output comparisons succeeded. I also ran an independent Python program, `referee.py`, using rational polygon bounds for \(\pi\), polygon measurements and inversion from scalar products.

**CORRECT — COMPUTED. `programs/check_constants.py`, lines 10–37.** The signs of the alternating remainders account for the negative coefficient of the second arctangent. The program uses exact fractions. I independently bounded \(\pi\) starting with the inscribed and circumscribed regular hexagon half-perimeters \(3,2\sqrt3\) for the unit circle. At each side doubling the new outer half-perimeter is the harmonic mean of the old two, and the new inner one is the geometric mean of the old inner and new outer, by the half-angle formulas. Twelve doublings with outward rational rounding at \(10^{-25}\) gave bounds approximately \(3.14159264503\) and \(3.14159267070\). I reproduced the two exact margins above. The endpoints are approximately \(0.373381585\) and \(0.389745393\). The two negative lower-bound controls alone would only show failure of those sufficient tests. The explicit competitors below verify actual losses.

**CORRECT — COMPUTED. `programs/check_geometry.py`, lines 13–33 and 47–107.** I used all \(17\) values \(t=i/32\), \(0\le i\le16\), all seven offsets \(0,0.01,0.2,1,5,99,9999\) added to \(\sqrt{1-t^2}\), and all three values \(s=0.374,5/13,0.389\). The 357 pairs of polygons passed the area and cost checks. The minimum differences between the respective lower bounds and the measured competitor cost were approximately \(0.01090647337\) and \(0.07311792133\).

For an independent reconstruction, let \(a,b\) be the single-hexagon periods, \(J=[a,b]/\sqrt3\), \(C=a\cdot b\) and \(S=\sqrt{|a|^2+|b|^2-C+3J}\). The three consecutive lengths are
\[
\frac{|a|^2-C+J}{S},\qquad
\frac{C+J}{S},\qquad
\frac{|b|^2-C+J}{S}.
\]
Indeed, substituting \(a=U+V,\ b=V+W\) makes \(S=|U|+|V|+|W|\) and each numerator the corresponding length times \(S\). For the pair use \(a=(p+q)/2,\ b=q\), giving the mean first width. I split it into \(1/3\) and \(5/3\) times the mean as a separate check of unequal widths. The release uses \(0.6\) and \(1.4\).

With all determinant-one matrices in \([-4,4]^4\) and the \(10^{-8}\) side cutoff, I got 180 oriented bases per lattice and respectively 3,550 and 3,708 accepted reconstructions over the 119 lattices. I checked their summed polygon areas and costs against the period identities and lower bounds. The single-hexagon check measures the restored hexagon. The paired check allows varying area splits, as the README states. Neither enumeration is needed for the universal inequalities.

**CORRECT — PROVED and COMPUTED. `programs/check_geometry.py`, lines 35–44 and 108–122, `paper.md`, line 111.** The three controls have the claimed behavior.

- **Square, \(s=0.55\).** The point \((1/2,0)\) has \(\ell^1\) distance \(1/2\) from both \((0,0)\) and \((1,0)\), hence lies in the interiors of both diamonds. The overlap has positive area. I counted four multiply covered samples on the release’s \(20\times20\) mesh and zero at \(5/13\).
- **Triangular lattice, \(s=0.35\).** Take \(e=(1,0)\), \(f=(1/2,\sqrt3/2)\). The regular hexagon of side \(1/\sqrt3\) has the required area and period lattice after rotation, since its two neighbor periods have unit length and mutual angle \(60^\circ\). At one alternating vertex class insert the Reuleaux triangle of radius \(r=\sqrt{2A/(\pi-\sqrt3)}\), with \(A=2(0.35)^2\sqrt3/2\). Here \(r\approx0.548686619<1\), so \(r/\sqrt3<1/\sqrt3\) and each cut fits. The triangle lies in the disk of radius \(r/\sqrt3\) about the restored vertex, and distinct selected centers are at least one apart with \(2r/\sqrt3<1\). The cost is approximately \(2.505447557\), below \(P_R\approx2.512435565\).
- **Skew lattice, \(s=0.45\).** Take \(e=(1,0)\), \(f=(1/2,3/2)\), \(p=f,\ q=-e\). Use the reconstruction above with \(a=(p+q)/2,\ b=q\) to obtain mean width \(m\) and lengths \(v,w\). Set
  \[
  A=\frac{2(0.45)^2(3/2)}{|f|},\qquad
  u_1=\frac{2A/\sqrt3-vw}{v+w},\qquad u_2=2m-u_1.
  \]
  I obtained \(u_1\approx0.123987835,\ u_2\approx0.864256624,\ v\approx0.417681254,\ w\approx0.723445154\). To see admissibility, orient the first axis along \(p-i\sqrt3q\), and use the two hexagons with the vertices from lines 46 and 61. Their \(q\)-translates form strips bounded by the repeating \(V,W\) chains. Each strip’s right chain is its left chain shifted by its positive width along the first axis. The chains are graphs over the perpendicular axis since \(V,W\) have positive projection there. Consecutive strips share a chain, and after two strips the same pattern recurs by \(p=U_1+U_2+V-W\). Thus their translates tile with the prescribed lattice. The first area is \(A\approx0.384216736\) by the determinant formula, and the total area is \(3/2\). The cost \(2(v+w)+u_1+u_2\approx3.270497275\) is below \(P_R\approx3.293853276\).

## What failed

**PROVED — The comparison has limits.** The square overlap invalidates the enlarged cut. The triangular and skew examples show that the polygon can lose at matching areas outside the interval. Neither example determines the minimizing type there. I found no counterexample within the claimed interval and no missing type or boundary case in the proof. The sign clarification on line 59 is editorial.

## What I did not check

**OPEN — Unverified in this review.** I used the cited existence, regularity and classification theorems as inputs. I checked their statements, hypotheses and the geometric portions needed here. I did not independently prove their compactness, regularity or full classification arguments. I did not audit the historical search and preliminary calculations described in `README.md`, line 19, or perform a formal proof verification.
