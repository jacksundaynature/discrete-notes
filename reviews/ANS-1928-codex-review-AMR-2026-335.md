# Independent referee report on *A sharp affine reflection area bound for two classes of hexagons*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-335](../papers/affine-reflection-hexagons/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer independently reproduced both local and all eight global certificates, the test with a smaller constant and the rational samples. At one of 75 additional interior points the coarser chord estimate exceeded the target. The subdivision in the proof restored the bound there. The overlap reviewer independently checked three rational examples and compared the result with the earlier area bounds. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `a1d90a8bbde4428d78ab8b5dbebe312610914eb251a5a15d3f149a85f96bf9cc`.

CORRECT

**PROVED — CORRECT.** Both assertions in `paper.md`, lines 15–20, follow from the geometric comparisons and the exact polynomial certificates. The constant four is optimal in each assertion. The proof includes the closed CSS triangle in the first assertion and every interior basepoint in the second. I found no missing case or incorrect inequality.

**COMPUTED — CORRECT.** I independently reproduced both local certificates, all eight global certificates, the weakened-constant control, and the rational sample results. An additional interior example shows why the subdivision in line 124 matters even after summing over all three corners.

**OPEN.** The report leaves unresolved the case of general unequal-width hexagons outside their CSS triangle and the general polygon conjecture. Its title, theorem, and summary respect those limits.

Line references below are to `paper.md` unless a program is named.

## 1. Source, definitions, and scope

**PROVED — CORRECT, lines 9–28, 134–140, 253.** I read the local PDF bearing the identifier `arXiv:2609.27931v2`, dated 29 October 2026. The relevant passages are Sections 2 and 3, Definitions 3.1, 3.2 and 5.6, Conjecture 5.12 on page 16, Theorem 7.1, Example 7.2, and Proposition 7.3. [Giblin, Janeczko and Zwierzyński, version 2](https://arxiv.org/pdf/2609.27931v2)

The source requires a positively ordered convex polygon with genuine vertices and parallel opposite sides. Pairing preserves the affine parameter measured along each oriented edge. The completed envelope uses the segment between one-sided limits, and the oriented area uses increasing normal angle. The CSS runs once through the successive intersections of adjacent great diagonals. The source defines the interior energy as the negative signed area and assigns zero on the boundary. Conjecture 5.12 quantifies over every such polygon and every interior basepoint. The report reproduces these conventions and explicitly restricts its conclusions to two cases.

Under a nonsingular affine change the side fractions and line incidences agree. The projective map on directions has degree equal to the sign of the linear determinant. Thus the change in direction order under a reflection cancels the sign change of the area form for the ART. The absolute CSS area also scales by the absolute determinant. This justifies the affine reductions, including coordinate permutations.

**PROVED — CORRECT, line 22.** In the alternating model, the two triangles removed from \([-1,1]^2\) have legs \(1-d\) and \(1+d\), so the area is \(3-d^2\). The difference body has the six edge vectors of \(2P_0\), and both bodies are centred at zero. Its area is \(12\). The source's Theorem 7.1 therefore gives the upper estimate
\[
\frac{12-2(3-d^2)}4=\frac{3+d^2}{2}.
\]
It exceeds \(8d^2\) exactly when \(d^2<1/5\). Proposition 7.3 states the limiting ratio four at the origin for the cited family.

## 2. Area comparisons and continuity

**PROVED — CORRECT, lines 32–38.** Let \(v\) be the contact vector from the basepoint and \(e\) the positive edge vector. For the edge fraction \(s\),
\[
\frac{d}{ds}\arg v=\frac{[v,e]}{\|v\|^2}>0.
\]
The inequality holds up to either end of the edge because the basepoint lies strictly inside each supporting half-plane. The image contact has positive speed along its own positive edge. If the two images belonged to one closed side, applying the involution would put the input chord on the opposite side. Thus the image chord crosses the interior, and both one-sided determinants \(\alpha=[A',w]\), \(\beta=[w,B']\) are positive. Differentiating the incidence equation at \(X=A+\lambda w\) gives
\[
[w,w']=\alpha+\beta,\qquad
\lambda=\frac{\alpha}{\alpha+\beta}.
\]
In particular \(X\) lies in the polygon.

The homotopy \((1-s)B+sp-A\) never vanishes. For \(s>0\) its moving endpoint is interior, and at \(s=0\) the contacts are distinct. The winding number is that of \(p-A\), namely one. Since \(w\) changes to \(-w\) after a half-turn and its argument is strictly increasing, the increase in each half-turn is exactly \(\pi\). Every individual cell has smaller angular span because there are other vertex directions. This also proves uniqueness of the inverse direction used later.

**PROVED — CORRECT, lines 40–47.** In an affine side parameter \(s\), the other contact is obtained by intersecting a line through the basepoint with a fixed transverse side. Its side fraction is a ratio of affine functions. The reflected line therefore has a lift \(L=C_0+sC_1+s^2C_2\) with a nonvanishing clearing factor throughout the closed cell. Then
\[
\det(L,L',L'')=2\det(C_0,C_1,C_2).
\]
In the singular case the lines pass through a fixed projective point, which is finite because the directions vary. In the nonsingular case the derivative of \(L\times L'\) is \(L\times L''\), independent of \(L\times L'\). The affine envelope is regular since its lift has nonzero last coordinate. Differentiating the incidence condition gives \(X'=\gamma w\), with \(\gamma\) of fixed sign on a regular cell. Thus
\[
\int_l^h[X-X(l),X']\,ds
=\int_{l<r<s<h}\gamma(r)\gamma(s)[w(r),w(s)]\,dr\,ds\ge0.
\]
The left side is twice the signed arc area minus twice the signed chord area. The same formula gives zero on a point envelope. Leaving the transition segments in place gives the stated upper bound on energy, including after subdivision.

**PROVED — CORRECT, lines 49–55.** With the origin as reference, \(X=qn+q'n'\) and \(X'=(q+q'')n'\) on smooth pieces. Integrating \(q(q+q'')\) by parts produces at each break \(q(q'_- -q'_+)\), which cancels the determinant of the joining segment. Anti-periodicity cancels the cut terms. Consequently
\[
\mathcal E=\frac12\int_{\theta_0}^{\theta_0+\pi}(q'^2-q^2)\,d\theta .
\]
The source uses the basepoint as reference. Translating the completed closed curve preserves its area.

For converging interior basepoints, every limit of inverse input directions must map to the prescribed output direction by continuity of the contacts. Uniqueness gives convergence of the inverse directions. Except at the finite set of limiting event directions, both sides stabilize and the envelope formula converges. The bounds \(|q|,|q'|\le\max_{X\in P}\|X\|\) follow from the envelope point lying on the reflected chord. Dominated convergence therefore covers simultaneous events, including the triangle edges and subdivision boundaries used in the proof.

**PROVED — CORRECT, line 57.** Choose three distinct directions modulo \(\pi\). On each intervening interval let \(q_0=n\cdot Z\) for the intersection of its two endpoint lines. The interpolant is continuous, piecewise smooth and anti-periodic. With \(f=q-q_0\), integration by parts using \(f=0\) at the ends and \(q_0''=-q_0\) annihilates the cross term. On an interval of length \(L\le\pi\), the Dirichlet sine expansion gives
\[
\int(f'^2-f^2)\ge ((\pi/L)^2-1)\int f^2\ge0.
\]
Anti-periodicity supplies a zero of \(q_0\), so the same argument over a half-turn from that zero gives nonnegative energy for \(q_0\). Its smooth envelopes are the three pairwise intersections, joined in one cycle. Hence its negative signed area is the ordinary triangle area, zero in the concurrent case. This proves the lower comparison with the required sign.

## 3. Arbitrary hexagons over the CSS triangle

**PROVED — CORRECT, lines 61–76.** The three distinct unoriented supporting directions give three pairwise independent linear forms in the plane. Their dependence has no zero coefficient. Scaling by these coefficients and centring the strips gives the plane \(\sum x_i=d\) with \(|x_i|\le h_i\). A common sign change makes \(d\ge0\).

For each \(i\), the maximum and minimum of \(x_j+x_k\) must strictly bracket \(d-h_i\) and \(d+h_i\) because both sides are genuine. In particular \(A_i=h_j+h_k-h_i>d\) for all \(i\). These three inequalities give the actual endpoint ranges and lengths \(A_i+d,A_i-d\). At \(d=0\) the pairing is central inversion, so every reflected line passes through the image of \(p\), and both areas vanish.

For \(d>0\), the two opposite directed edge displacements are in ratio \(-(A_i-d)/(A_i+d)\). Weighting the endpoints as in line 70 cancels them and gives the common diagonal intersection
\[
(D_i)_i=-dh_i/A_i,\qquad (D_i)_j=dh_j/A_i\quad(j\ne i).
\]
Both weights are strictly positive. The ordered chain in \((x_1,x_2)\) is \(D_1,D_3,D_2\). Its doubled area is
\[
d^2h_1h_2\left(-\frac{2}{A_1A_3}-\frac{2}{A_2A_3}\right)
=-\frac{4d^2h_1h_2h_3}{A_1A_2A_3},
\]
using \(A_1+A_2=2h_3\). In particular the triangle is nondegenerate and lies wholly in the polygon interior.

**PROVED — CORRECT, lines 80–99.** The coordinate change has positive determinant \(1/(4h_ih_j)\) in cyclic coordinates. At \(D_j,D_i\) one has \(u=v=c_j,c_i\), respectively, and at \(D_k\) one has \(u+v=1\), \(u-v=d/A_k\). The affine inequalities \(u-v>0,\ v-b(1-u)>0,\ 1-v-au>0\) hold strictly in the open triangle. The latter two vanish at \(D_j,D_i\), respectively, and are positive at the other vertices.

Collinearity gives \(1-s=v(1-r)/(u-r)\), with
\[
r_*=(u-v)/(1-v),\quad s(0)=(u-v)/u,\quad
u-r_*=\frac{v(1-u)}{1-v}>0 .
\]
Both maxima are ratios of affine forms with positive denominator. Their values at \(D_i,D_j\) vanish and at \(D_k\) equal \(2d/(A_k+d)\). For example the excess of the available horizontal length over this bound is
\[
\frac{(A_i-d)(A_k-d)}{(A_i+A_k)(A_k+d)}>0.
\]
The other length follows by exchanging \(i,j\). Thus the two contacts stay on the claimed sides, and equal-fraction pairing gives the stated \(R,S\).

The direction \((1-r,1-s)\) turns positively. Each mixed interval has an event at each end and none inside. The three intervals involve distinct pairs of sides. Their six endpoint vertices are all different, and the strict length bounds exclude a second vertex at any endpoint. No event remains for an additional cell. At the start the preceding pair is \(j\)-parallel, and at the end the following pair is \(i\)-parallel, as claimed.

**PROVED — CORRECT, lines 101–108.** On the horizontal pair substitute \(t=(u-(1-v)r)/v\) into the reflected contacts. At height \(Y\) their joining line has abscissa
\[
Y(1-ar)+(1-Y)(1-t)/a.
\]
The coefficient of \(r\) vanishes at \(Y=(1-v)/(1-v+a^2v)\). The resulting point is \(D_i+a(D_i-p)/(1-v+a^2v)\). Complementing and swapping coordinates gives the other stated point. Each parallel cell has a single envelope point, shared by its two adjacent mixed paths.

**PROVED — CORRECT, lines 112–126 and 130.** In local coordinates
\[
[D_j-p,D_i-p]=-(u-v)(c_i-c_j).
\]
The reflection \((X,Y)\mapsto(1-Y,1-X)\) interchanges the two ends and reverses determinant sign, preserving the ordered comparison after path reversal. For \(u+v\le1\), \(b<v/(1-u)\le1\). The parameter substitutions cover the strict ranges: take
\[
A=\frac a{1-a},\quad B=\frac{b(1-u)}{v-b(1-u)},\quad
G=\begin{cases}1/u-2&u<1/2,\\(1-u)/(2u-1)&u>1/2,\end{cases}
\quad J=\frac{v}{\min(u,1-u)-v}.
\]
If \(u>1/2\), then \(0<2u-1\le r_*\) by the displayed difference in line 124. At \(u=1/2\) the inserted point coincides with the start. At \(u+v=1\) both formulas extend continuously. The path includes the two transition segments and has no closing edge. The arc comparison applies to the determinant integral relative to \(p\) because the translation contributes the same term to an arc and its chord.

Changing back to the common area coordinates and summing gives the successive ordered pairs \(D_2\to D_1,\ D_3\to D_2,\ D_1\to D_3\). The basepoint terms cancel. Thus \(2A^*(\mathrm{ART})\ge8A^*(\mathrm{CSS})\), giving the desired bound by the CSS sign. Interior continuity extends it to the closed triangle.

**COMPUTED — CORRECT, line 128 and `programs/check.py` lines 45–73.** I solved the two affine equations directly. Writing \(T=S'=bv(1-u)/(u-r)^2\), I obtained
\[
Z(r)=\left(\frac{R^2T}{RT+aS},\ 1-\frac{aS^2}{RT+aS}\right).
\]
Here \(R,S,T>0\). I formed the open determinant sum with these coordinates over \(\mathbb Q(A,B,G,J)\), reduced it, and tested the integer coefficients of both numerator and denominator.

| Case | Numerator terms | Minimum | Denominator terms | Minimum |
|---|---:|---:|---:|---:|
| \(u<1/2\) | 3,595 | 2 | 4,464 | 1 |
| \(u>1/2\) | 6,049 | 2 | 6,174 | 1 |

Every term on each support was positive. Since every monomial is positive on the positive orthant, these finite computations establish the required signs over the entire stated ranges.

## 4. Alternating hexagons at every interior basepoint

**PROVED — CORRECT, lines 134–140.** Projecting the source's six vertices onto the three stated normals gives extremes \(\varepsilon-2/3,\varepsilon+1/3\). Multiplication by two and addition of \(d/3\), with \(d=1-6\varepsilon\), sends these to \(-1,1\). The normals sum to zero, and the first two transformed coordinates have determinant \(2\sqrt3\). The six distinct images are exactly the listed vertices. The CSS vertices in \((x,y)\) are \((-d,d),(d,d),(d,-d)\) in traversal order, giving absolute area \(2d^2\). Permutations of the three coordinates preserve this model and its energy.

**PROVED and COMPUTED — CORRECT, lines 144–170 and `programs/check.py` lines 101–186.** Sorting the coordinates leaves the four inequalities
\[
x\ge-1,\qquad z\le1,\qquad 2x+z\le d,\qquad x+2z\ge d.
\]
Their consecutive intersections are \(0,1,7,4\). Nodes \(2,3\) lie on \(2x+z=d\), and \(5,6\) lie on \(x+2z=d\). I checked the four margins at the nine nodes, the decreasing first coordinates along the two subdivided sides, and the eight nonzero orientation signs after the positive rescalings. My signed boundary sum was
\[
02+23+31+17+74+46+65+50.
\]
Internal edges cancel. The winding number gives coverage with multiplicity one away from the edges. For fixed \(t>0\), positive weights \(a,b,1\) span the open triangle because the three node heights are positive and an arbitrary positive barycentric triple can be divided by those heights and renormalized.

I independently tested the signs of all \(15\) pairwise vertex determinants and all six consecutive inward determinants on each open triangle using the coefficients of the scaled rays
\[
DW(V_i-p),\qquad p=(U/W,d-(U+V)/W).
\]
All were nonzero with fixed signs. Thus one rational representative per triangle suffices for the event order and hit sides. I used \(t=a=b=1\) in each. Orienting the rays into the half-turn starting at \(r_0\) makes the determinant comparator transitive. The last gap ends at \(-r_0\). A positive sum of the bounding rays lies strictly in the gap, and a line through an interior point changes its hit edges only at a vertex. This verifies that the finite chamber calculation covers every open triangle for all \(0<d<1\).

**PROVED — CORRECT, lines 174–196 and `programs/check.py` lines 76–98, 149–199.** For an affine edge fraction \(s\), the map \(M_i\) takes \(V_i+s e_i\) to a lift of \(V_{i+3}+s e_{i+3}\). The proposed \(B\) is a linear combination of \(p,T\) with \(H_j(B)=0\). Its height cannot vanish at the specified event because the other side is transverse. Also the parameter derivative of the incident contact's argument is nonzero. For a nonzero scalar lift change \(L\mapsto fL\), the cross product \(L\times L'\) scales by \(f^2\). These facts justify the derivative calculation at either end of the gap.

The original envelope lift has nonzero last coordinate by the positive angular derivative, so a common polynomial divisor cannot vanish at an admissible point. The common denominator \(DW\) is positive, and division by \(t\) occurs only for \(t>0\). The program tests the last coordinate before and after specialized gcd cancellation. Dropping consecutive equal points preserves the cyclic determinant sum. Translation by \(+p\) also preserves this sum, and scaling by \(1/d\) divides it by \(d^2\).

**PROVED and COMPUTED — CORRECT, lines 198–221 and `programs/check.py` lines 201–214.** I used a different envelope calculation and a cyclic edge sum. Here are the formulas for reproducing my check. At event \(V_h\) on side \(i\), put \(H=V_h-p,\ I=e_i,\ J=e_j,\ K=e_{j+3}\), with indices modulo six. The other contact fraction and its derivative as the incident fraction increases are
\[
N=[V_j-p,H],\quad D_0=[H,J],\quad
s=N/D_0,\qquad
s'=\frac{[V_j-p,I]D_0-N[I,J]}{D_0^2}.
\]
These follow by imposing \([H+\lambda I,V_j-p+s(\lambda)J]=0\). The reflected points are \(A=V_{h+3}\) and \(B=V_{j+3}+sK\). Set \(R=D_0(B-A)\) and
\[
\alpha=[e_{i+3},R]D_0^2,\qquad
\beta=[R,K]\big([V_j-p,I]D_0-N[I,J]\big).
\]
The affine point is \(A+\alpha R/((\alpha+\beta)D_0)\), by the speed formula of Section 2. This calculation works with either sign of the incident parameter speed because both derivatives change together.

I reduced the triples, made the stated translation and substitution, normalized the primitive weights to be positive, and obtained nine cyclic points in each case. For their first two coordinates \(P_i\) and weights \(w_i\), I computed
\[
16\prod_j w_j+
\sum_{i=0}^{8}[P_i,P_{i+1}]\prod_{j\notin\{i,i+1\}}w_j
\]
with indices cyclic. This is the same polynomial as the fan formula by cancellation of internal diagonals. In the supplied recurrence, before adding triangle \(i\), the auxiliary product is \(w_1\cdots w_{i-1}\). Multiplying the accumulated sum by \(w_{i+1}\) supplies precisely the new missing weight for earlier terms. The final product includes each of the nine weights once.

| Triangle | Independent support size | Degrees in \(t,a,b\) | Minimum nonzero coefficient |
|---|---:|---:|---:|
| 025 | 9,739 | 30, 24, 24 | 16 |
| 235 | 10,686 | 48, 24, 24 | 16 |
| 358 | 12,506 | 46, 24, 24 | 16 |
| 586 | 11,699 | 43, 24, 24 | 16 |
| 387 | 8,598 | 36, 23, 23 | 32 |
| 687 | 8,770 | 36, 23, 23 | 32 |
| 137 | 5,102 | 33, 22, 22 | 64 |
| 467 | 5,289 | 33, 22, 22 | 64 |

All eight rows agree with the report. Positivity gives twice the signed chord area at least \(-16d^2\), hence energy at most \(8d^2\). For each fixed \(d\) the omitted edges and symmetry walls are limits of the covered interiors. The continuity argument in Section 2 applies to those points.

## 5. Sharpness and examples

**PROVED — CORRECT, lines 225–239.** The line from \((1,-1)\) through \((d/3,d/3)\) reaches \(y=1\) at \(w=(3d-3)/(3+d)\). Thus \(1+w=4d/(3+d)\) lies in \((0,1+d)\). Pairing on that side gives the second reflected point \((1-2c,-1)\), where \(c=2d(1-d)/((3+d)(1+d))\). Both this point and \((-1,1)\) satisfy \(x+(1-c)y=-c\), equivalently \(z+cy=d+c\).

After subtracting \(d/3\), the map on \((X,Y)\) has matrix
\[
\begin{pmatrix}1-c&-c\\c&1\end{pmatrix}.
\]
Its determinant is \(1-c+c^2>0\). In the image the intersection triangle has vertices \((H,H),(H,-2H),(-2H,H)\), giving area \(9H^2/2\). Pulling back and dividing by \(2d^2\) gives
\[
\frac{9H^2}{4d^2(1-c+c^2)}
=\frac{4(d^2+3)}{7d^2+6d+3}.
\]
The centre is the average of the three CSS vertices. The ratio tends to four as \(d\downarrow0\) within both classes, proving both optimality statements.

**PROVED — CORRECT, line 241.** At \(d=1/6\) the absolute CSS area is \(1/18\). Multiplying the last ratio by \(1/18\) gives \(218/1359\), and the upper bound is \(2/9\). The other point has coordinate sum \(1/6\), lies strictly within the strips, and has \(x<-d\), outside the CSS triangle. For the unequal example the three CSS vertices in the first two coordinates are
\[
(-7/12,1/2),\qquad (7/24,1/4),\qquad (7/18,-1/3).
\]
Their average is \((7/216,5/36)\), and \(4|A^*(\mathrm{CSS})|=35/36\).

## 6. Finite controls and attempts to break the proof

**COMPUTED — CORRECT, lines 245–249, `programs/samples.py` lines 23–129, and both output files.** Replacing 16 by 15 in my cyclic expression for 025 gave 975 negative coefficients and value \(-59604644775390625\) at \((0,1,1)\). The actual centre example \(d=1/1000\) gives the lower ratio \(12000004/3006007>15/4\). This last comparison uses a strictly interior point and a nondegenerate polygon.

I intersected the three great diagonals for all 12 combinations of the three listed width triples with \(d\in\{1/6,1/3,1/10,2/3\}\). I computed event lines and envelope limits by the fraction derivative above, then intersected every triple of distinct event lines and summed the completed polygon determinants. All reported CSS areas, maximum triangle lower bounds, and chord upper bounds matched the stored fractions for the six centres with \(d\in\{1/1000,1/10,1/6,1/3,2/3,99/100\}\), the outside point, and the unequal-width centroid. At the outside point the events for vertices 1 and 4 coincide because \(y=d\). Merging that direction gives five gaps. The supplied program's sorting and collinearity filter handle this case.

The wrong line sign changes the value at the second reflected endpoint by \(-2c\ne0\). My three rational local differences in the order of `output/samples.txt` were
\[
-\frac{356906382942444561}{1033871817977378689750000},\qquad
\frac{2186339300873271}{2032979683369145000000},\qquad
-\frac{40311555942074951900183}{100558937766309794844670000}.
\]
For the first two, \(d/A_k=9/10\) and \((1999-1)/(1999+1)=999/1000\), giving exactly the stated \(D_k\) example. In the last test \(b(1-u)=4851/10000>1/100=v\), outside the certified domain.

**COMPUTED — CORRECT, additional stress test of lines 124–130.** I tested the unsubdivided completed chord bound at 75 CSS-interior points. I used all combinations of
\[
\begin{aligned}
(A_1,A_2,A_3)&\in\{(1,1,1),(2,3,4),(1,3,100),(999,2,1),(1999,1999,10/9)\},\\
d&\in\{1/10000,1/2,9999/10000\},\\
\text{weights on }(D_1,D_3,D_2)&\in
\{(1,1,1),(1,2,3),(9999,1,1),(1,9999,1),(1,1,9999)\}.
\end{aligned}
\]
The weights are divided by their sum. Exactly one unsubdivided upper bound exceeded the target. The complete example is
\[
(A_1,A_2,A_3)=(1999,1999,10/9),\quad d=9999/10000,\quad
p=\frac{D_1+9999D_3+D_2}{10001}.
\]
Here
\[
x=y=\frac{1799739998001}{2000200000},\qquad z=d-x-y,\qquad
(u,v)=\frac{(1899920009,100279991)}{2000200000}.
\]
For reproduction, use \(h_i=(\sum A_j-A_i)/2\) and the vertices
\[
(h_1,-h_2),\ (h_1,d-h_1+h_3),\ (d-h_2+h_3,h_2),\
(-h_1,h_2),\ (-h_1,d+h_1-h_3),\ (d+h_2-h_3,-h_2).
\]
The ordered event triples \((h,i,j)\) in the formula of Section 4 of this review are
\[
(0,0,2),(3,2,0),(3,3,0),(4,3,0),(4,4,0),(1,0,4),
(1,1,4),(2,1,4),(2,2,4),(5,4,2),(5,5,2),(0,5,2).
\]
For the split, insert after the first point the envelope obtained with contact \(V_0+\lambda e_0\) and image \(V_3+\lambda e_3\), where
\[
\lambda=\frac{2h_2(2u-1)}{A_1+d}.
\]
Use that contact in place of \(V_h\) in \(H\) and its image in place of \(A\). Exact rational shoelace sums for the negative chord area divided by absolute CSS area give
\[
4.00057396<R_{\rm unsplit}<4.00057397,\qquad
3.99742113<R_{\rm split}<3.99742114.
\]
The first test fails for the coarser upper bound. The paper's inserted point repairs it even at this strictly interior basepoint with \(u+v=1\).

## What failed

- **COMPUTED.** The coarser chord estimate failed in the example above. The weakened constant and the out-of-domain local inequality also failed as reported. None gives a violation of either theorem.
- **COMPUTED.** My first finite-sample checker treated coincident vertex directions as separate events, creating a zero-width gap at the outside point. The only coincident pair there was \(1,4\). After merging it, all eight sample rows matched. The global polynomial check had separately proved all pairwise determinants nonzero on each open triangle.
- Direct web access to the cited PDF failed, and `pdftotext` was unavailable. I read the local v2 PDF with `pypdf`. The system denied the requested `nice -n 15` priority adjustment. The launched independent certificate calculation continued at ordinary priority and completed in under five minutes. I did not repeat that heavy run. All seven entries of the release SHA-256 manifest matched.

## What I did not check

I did not run `run_checks.sh` in the read-only release directory because it creates temporary files there. I inspected the supplied programs and compared their recorded results with my own exact computations. I did not audit the algebra libraries or runtime, formally verify the proof, check the historical search log at lines 255–257, or referee the entire source paper. I did not establish the conjecture beyond the two stated classes.
