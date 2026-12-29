# Referee report on *Convexity and the choice of origin in a torsion flow*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-361](../papers/torsion-flow-convexity/paper.md), version 1, in a separate session of the same kind of system as the author of the verified draft. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution. OpenAI Codex verified it and drafted the report reviewed here. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer found an incorrect intermediate bound missed in the draft review and verified the replacement estimate with coefficient 0.03. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: \`42545715f16fdcfc1c37d01af96c6d5a009a381d32bad4ff0ccc85e1077853e3\`.

CORRECT

**PROVED — CORRECT.** The translated polynomial domains disprove the convexity clause of Conjecture 3 as written in every dimension \(n\ge2\). For initial domains containing the origin in their interior, the proof establishes positive principal curvatures at every positive time of smooth embedded existence. The strict boundary inequality used in that proof also covers infinite-order contact with a supporting plane.

**COMPUTED — CORRECT.** Both release programs reproduced their saved outputs byte for byte. Independent symbolic differentiation verified the polynomial velocity and the Hessian contact calculation. An independent Poisson integral computation reproduced the two signs and limiting magnitudes in the planar example.

**OPEN.** For general smooth convex initial data containing the origin in the interior, existence until finite extinction and convergence to a round point remain unresolved by this argument. The counterexample rules out a smooth convex evolution from the specified data. It does not establish short-time existence outside the origin.

All line references below refer to version 1 of `paper.md` unless a different file is named.

## 1. Source, quantifiers and scope — CORRECT, PROVED

**Lines 9–27, 170 and `README.md` line 5.** I checked the torsion equation on p. 2, equation (9.1) and its initial condition on p. 33, and the end of Proposition 9.2 and Conjecture 3 on p. 34 of [Huang, Li, Xie and Yang, arXiv:2502.09485v7](https://arxiv.org/pdf/2502.09485v7#page=33). The quotation in line 11 agrees with the source. The source uses the position vector \(X\), with \(X(0,x)=x\), and the outward normal. The torsion normalization is \(-\Delta u=1\). Consequently the normal speed is
\[
V=-\frac{X\cdot\nu}{|\nabla u|^2}.
\]
The source has an inconsistent introductory formula for the speed in the proof of Proposition 9.2 on p. 33. Equation (9.1) and the substitution on p. 34 agree with the manuscript.

The Cauchy–Schwarz argument on p. 34 treats \((X\cdot\nu)\,d\sigma\) as a positive measure. For a smooth convex body \(K\), the supporting half-spaces give
\[
K=\bigcap_{X\in\partial K}\{Y:Y\cdot\nu(X)\le X\cdot\nu(X)\}.
\]
Thus \(h\ge0\) everywhere exactly when \(0\in K\). Strict positivity is equivalent to \(0\in\mathop{\mathrm{int}}\nolimitsK\), by compactness and the same representation. I found no explicit placement hypothesis in §9 or Conjecture 3. The star-shaped hypothesis earlier in §9 belongs to the inverse mean curvature flow in Proposition 9.1. [Source, pp. 33–34](https://arxiv.org/pdf/2502.09485v7#page=34)

Translation by a fixed vector \(c\) preserves corresponding torsion gradients and replaces \(h\) by \(h+c\cdot\nu\). Thus choosing an interior origin changes the initial velocity. The distinction in the theorem is essential. The source asks for a smooth convex domain, allowing zero principal curvatures. The manuscript explicitly defines its stronger geometric use of strict convexity as absence of boundary segments.

The opening and README accurately bound the conclusions. In particular, the universal conjecture requires an evolution that both exists and preserves convexity. Proving that no such smooth convex evolution can start from one admissible domain suffices to refute that conjunction.

## 2. First-contact formula — CORRECT, PROVED

**Lines 29–43.** For the lower graph the outward normal is
\[
\nu=\frac{(D\phi,-1)}{\sqrt{1+|D\phi|^2}}.
\]
The normal component of the velocity at fixed horizontal coordinate is \(-\phi_t/\sqrt{1+|D\phi|^2}\). Taking position relative to \((z,H)\) gives
\[
\phi_t=N g^{-2},\qquad N=(x-z)\cdot D\phi-\phi+H.
\]
At a null direction \(e\), positive semidefiniteness gives \(D^2\phi\,e=0\). The nonnegative function \(\phi_{ee}\) has a local minimum at zero, so \(D\phi_{ee}=0\) there. Direct differentiation gives
\[
N_e=(x-z)\cdot D\phi_e,\qquad
N_{ee}=\phi_{ee}+(x-z)\cdot D\phi_{ee}.
\]
Both vanish at zero, including for \(z\ne0\). Since \(N(0)=H=h(0)\),
\[
(\phi_{ee})_t=H\,\frac{6g_e^2-2gg_{ee}}{g^4}.
\]
The sign agrees with the outward-normal convention. Smooth Dirichlet regularity and Hopf's lemma justify the boundary derivatives and division by \(g\). The computation uses smoothness at the initial time as stated.

## 3. Polynomial counterexample — CORRECT, PROVED

**Lines 47–54, boundedness and cylinder contact.** Let \(d=n-1\ge1\), \(a=1/[100(d+2)]\), \(s=a|x|^2\), and
\[
U=y-\tfrac12(y+s)^2+\tfrac{ad}{3}y^3+a(d+2)sy^2
-\tfrac{a^2d(d+2)}6y^4.
\]
At \((0,1)\), \(U\ge1/2-1/60000>0\). In \(0\le y,s\le3\), the positive corrections are bounded by \(0.01y^2+0.02sy\), so \(U\le y-0.47(y+s)^2\). At \(y=3\) the upper bound is at most \(3-0.47\cdot9<0\). At \(s=3\) it is also at most \(3-0.47\cdot9<0\). On \(y=0\), \(U=-s^2/2\), and \(U_y(0,0)=1\). This proves the claimed contact and excludes any artificial side or top boundary.

**Lines 56–64, convexity and analyticity.** With \(Z=\sqrt a\,x\), \(s=|Z|^2\), \(P=-U\), differentiation gives
\[
\begin{aligned}
P_{yy}&=1-2ady-2a(d+2)s+2a^2d(d+2)y^2,\\
P_{ZZ}&=(2y+2s-2a(d+2)y^2)I+4ZZ^t,\\
P_{Zy}&=2(1-2a(d+2)y)Z.
\end{aligned}
\]
The first entry is at least \(0.88\), the scalar coefficient in the second at least \(1.94y+2s\), and the absolute scalar multiplier of \(Z\) in the third at most \(2\). For any horizontal unit vector \(\xi\), the Schur complement is bounded below in that direction by
\[
1.94y+2s+(4-4/0.88)(Z\cdot\xi)^2
\ge 1.94y+(6-4/0.88)s.
\]
This is positive except at \(y=s=0\). In particular the estimate works when \(d=1\) and on the entire closed cylinder away from the bottom point.

The cylinder is convex and \(P\) is convex there. The negative sublevel is convex, and the restriction of \(P\) to the interior of any nontrivial candidate boundary segment has strictly positive second derivative. Such a segment cannot lie in \(P=0\). At a zero with \(\nabla P=0\), the supporting affine inequality for \(P\) would give \(P\ge0\) throughout the cylinder, contradicting the interior value. At the bottom the implicit graph lies above \(y=0\) off the axis, as also follows from \(U(x,0)<0\) and \(U_y>0\) locally. Thus the truncation introduces no corner, and the analytic implicit function theorem applies everywhere.

**Lines 64–66, torsion and loss of convexity.** In the original coordinates,
\[
\Delta_x U=-2ad\,y-2a(d+2)s+2a^2d(d+2)y^2,\qquad
U_{yy}=-1+2ad\,y+2a(d+2)s-2a^2d(d+2)y^2.
\]
The sum is \(-1\). The zero boundary condition and Dirichlet uniqueness identify \(U\) with the torsion function. At the bottom, \(U=0\) gives \(\phi=s^2/2+O(s^3)\). There \(U_y=1-s+O(s^2)\) on the graph and \(D\phi=O(|x|^3)\), so \(g=1-s+O(s^2)\). Hence in every horizontal unit direction
\[
\phi_{ee}=0,\qquad g=1,\qquad g_e=0,\qquad g_{ee}=-2a.
\]
After the upward translation the whole domain lies above height \(1\) and \(H=-1\). The graph formula gives
\[
\phi_{ee}(0,t)=-4at+o(t)<0
\]
for all sufficiently small positive times of any smooth solution. This contradicts local convexity. The argument applies for every integer \(n\ge2\), independently of the finite program range.

## 4. Strict Hessian estimate — CORRECT, PROVED

**Lines 70–84, convexity of \(f=-\sqrt u\).** From \(u=f^2\) one obtains \(\Delta f=(|\nabla f|^2+1/2)/(-f)=A/s\). If the midpoint defect has a positive maximum, the midpoint is interior since \(f=0\) on the boundary and \(f\le0\) everywhere. Moving a boundary endpoint inward by \(\rho\) increases the defect by a positive multiple of \(\sqrt\rho+o(\sqrt\rho)\) up to an \(O(\rho)\) midpoint change. Thus both endpoints are interior. First derivatives give equal gradients at all three points. The second derivative test with endpoint velocities \(\alpha v,\beta v\), \(\alpha+\beta=2\), gives the displayed trace inequality in line 81. Taking \(\alpha=2s_x/(s_x+s_y)\), \(\beta=2s_y/(s_x+s_y)\) yields
\[
A/s_{\rm mid}\le 2A/(s_x+s_y).
\]
A positive defect requires the opposite strict inequality. Continuity extends midpoint convexity to convexity, so the least Hessian eigenvalue \(\lambda\) is nonnegative.

**Lines 86–105, lower contact including multiple eigenvalues.** Write \(M=D^2f-bI\) and \(W=e+\alpha(x-x_*)\). At contact \(M\ge0\) locally and \(Me=0\) at \(x_*\). The function \(e^tMe\) has zero gradient there, giving \(\nabla f_{ee}=\nabla b\). Taking the Laplacian of \(W^tMW\) gives
\[
0\le\Delta f_{ee}-\Delta b+
4\alpha(\partial_e F-b_e)+2\alpha^2(F-nb).
\]
The cross term uses \(\sum_i\partial_i M_{ij}=\partial_j(F-b)\). This test only differentiates smooth functions and works for any multiplicity of \(\lambda\).

Put \(t=p\cdot e\), \(q=t^2\). At contact \(s_e=-t,\ s_{ee}=-b,\ A_e=2bt,\ A_{ee}=2b^2+2p\cdot\nabla b\). Differentiating \(A/s\) twice yields
\[
F_{ee}=\frac{2b^2+2p\cdot\nabla b}{s}
+\frac{4bq+Ab}{s^2}+\frac{2Aq}{s^3}.
\]
Substitution of \(\alpha=-t/s\) gives \(2-4+2=0\) for the \(Aq/s^3\) coefficient and \(4-8-2n=-4-2n\) for the \(bq/s^2\) coefficient. Thus
\[
\Delta b\le
\frac{2p\cdot\nabla b+4t b_e}{s}
+\frac{[A-(4+2n)q]b}{s^2}+\frac{2b^2}{s}.
\tag{1}
\]

**Lines 107–115, strict interior positivity.** At a fixed interior point \(f<0\), whereas the boundary values of \(f-\delta|x|^2\) are bounded below by \(-\delta\max_{\overline\Omega}|x|^2\). Small \(\delta>0\) gives an interior minimum with \(\lambda\ge2\delta\). If there is also an interior zero, connectedness gives a relative frontier point of \(\{\lambda>0\}\) inside \(\Omega\). Choosing a positive point \(w\) sufficiently close to it makes the distance \(R\) to the zero set smaller than the distance to \(\partial\Omega\). The distance is attained on a compact interior subset.

On the closed annulus \(R/2\le r\le R\), (1) implies \(\Delta b\le C(|\nabla b|+b)\) at contacts with \(0\le b\le1\), uniformly in \(e\). For \(b=\eta(e^{-Kr^2}-e^{-KR^2})\),
\[
\Delta b=\eta e^{-Kr^2}(4K^2r^2-2nK),\qquad
|\nabla b|=2Kr\eta e^{-Kr^2}.
\]
Taking \(K\) large and then \(\eta\) small gives the strict reverse inequality, \(b\le1\), and \(b<\lambda\) on the inner sphere. At a negative interior minimum \(m\) of \(\lambda-b\), the test \(b+m\) has value \(\lambda\ge0\) at contact and unchanged derivatives. This contradicts the same strict inequality. Hence \(\lambda\ge b\). At a touching zero on the outer sphere, fix a null vector \(e\). The smooth function \(f_{ee}\ge\lambda\) vanishes there and has zero gradient, while the inward radial derivative of \(b\) is \(2KR\eta e^{-KR^2}>0\). This is impossible.

**Lines 117–124, uniform lower bound near the boundary.** Compactness and Hopf give a positive minimum of \(|\nabla u|\) on the boundary. Thus \(B=|\nabla u|^2/(4u)>3\) throughout a sufficiently small positive sublevel. Strict interior positivity supplies a positive minimum of \(\lambda\) on the inner level \(u=u_0\). Choose \(\epsilon\) as in line 117, independently of \(\delta\). A negative minimum of \(\lambda-\epsilon(u-\delta)\) must be interior to the truncated collar. After shifting the test down by that minimum, \(0\le b\le\epsilon s^2\) at contact. In (1) the term \(-(4+2n)qb/s^2\) is nonpositive. Keeping the other terms gives
\[
-\epsilon\le-4\epsilon B-8\epsilon q+\epsilon(B+1/2)+2\epsilon^2s^3
<\epsilon(3/2-3B)<-\epsilon.
\]
This excludes the contact. Passing to \(\delta\downarrow0\) and taking the positive minimum of \(\lambda/u\) on the compact remainder proves \(D^2f\ge cuI\). No regularity of the least eigenvalue beyond continuity was used.

## 5. Boundary sign and continuation — CORRECT, PROVED

**Lines 128–142, strict boundary inequality.** At the graph origin \(u_e=u_{ee}=0\), \(u_y=g\). In the first two graph derivatives of \(u_y(x,\phi(x))\sqrt{1+|D\phi|^2}\), all additional terms vanish because \(D\phi=0,\ D\phi_e=0,\ \phi_{ee}=0\). Thus \(u_{ey}=g_e,\ u_{eey}=g_{ee}\) there. Taylor expansion along the inward normal gives lines 131–132. For the vector in line 135, held fixed when evaluating the Hessian at height \(r\),
\[
u_v=2g_e r+O(r^2),\qquad
u_{vv}=(g_{ee}+2g_e^2/g)r+O(r^2).
\]
The two contributions containing \(g_e^2\) cancel, leaving
\[
D^2f[v,v]=-\frac{g_{ee}}{2\sqrt g}\sqrt r+O(r^{3/2}).
\]
If \(g_{ee}>0\) the leading term is negative. If \(g_{ee}=0\), division by \(r\) gives a limit of zero against the lower bound \(cu|v|^2/r\to cg>0\). Thus \(g_{ee}<0\), including at infinite-order contact.

**Lines 144–150, support.** In the normal parametrization of (9.1), \(\nu_t=-\nabla_{\partial\Omega_t}V\), so
\[
h_t=-h/g^2+X^\top\cdot\nabla_{\partial\Omega_t}(h/g^2).
\]
Along the tangential characteristic of velocity \(-X^\top/g^2\) the total derivative is
\[
\frac{dh}{dt}=\bigl(-g^{-2}+X^\top\cdot\nabla_{\partial\Omega_t}g^{-2}\bigr)h.
\]
The coefficients are bounded on every compact time interval of smooth existence by smooth dependence of the Dirichlet solution and positivity of \(g\). Integration preserves \(h>0\) without assuming convexity at intervening times.

**Line 152, initial flat directions and later first contact.** In lower-graph coordinates the second fundamental form with the stated sign is \(D^2\phi/\sqrt{1+|D\phi|^2}\). At a null direction, differentiation of the denominator contributes zero, vector variations pair with a kernel vector, and motion of the base point contributes zero by \(D\phi_{ee}=0\). A nonunit transported vector introduces a positive squared length factor. The derivative on the initial zero set is therefore strictly positive by the graph formula and \(h>0\). Compactness gives a neighborhood with uniformly positive derivative for a short common time. The complement has a strictly positive initial minimum if nonempty. This also covers the case of no initial zeros by compactness alone.

At positive curvature the Gauss map is a local diffeomorphism. Its image is open and compact in the connected sphere, so it is onto and is a covering. Via the embeddings it is homotopic to the initial Gauss map, which is homotopic to radial projection by normalizing the straight interpolation of the two unit vectors with positive dot product. Each ray from the interior meets the initial boundary once and transversely, giving a radial diffeomorphism. The absolute degree is therefore one. The local orientation sign is constant on the connected boundary, so the covering has one sheet, including in dimension two. Each linear height achieves its maximum at a point with the specified outward normal. Uniqueness of that normal's preimage makes every boundary point supporting and every exposed face of the convex hull a singleton. The hull and domain consequently have the same boundary and enclose the same bounded region.

At a first later zero, the smooth embedded limit is convex by passage to the limit of the preceding convex bodies. Equivalently, every supporting half-space inequality at a material point passes to the limit, and the limiting domain is the intersection of these half-spaces up to closure. The latter follows by separating any exterior point using its nearest boundary point. The convex-domain Hessian estimate thus applies at contact. The time derivative there must be nonpositive from the left and strictly positive by the boundary calculation, a contradiction.

**Line 154, flat disk.** On a planar patch \(h\) is constant. In any line direction in the patch,
\[
(g^{-2})_{ee}=(6g_e^2-2gg_{ee})/g^4>0.
\]
For \(h<0\) the lower graph speed is strictly concave. The middle height minus the average of the two outer heights at three equally spaced points has positive initial derivative and initial value zero. A convex lower graph requires this difference to be nonpositive. This uses just the first time derivatives at those points for a graph evolving with the prescribed initial speed.

## 6. Planar example — CORRECT, PROVED

**Lines 158–164.** For \(w(z)=z+bz^2,\ b=1/4\), the difference factor \(1+b(z_1+z_2)\) has modulus at least \(1/2\) on the closed disk. The boundary tangent is \(iz(1+2bz)\). Its angle derivative is
\[
1+\Re\frac{2bz}{1+2bz}
=\frac{1+6b\Re z+8b^2}{|1+2bz|^2}.
\]
It is nonnegative and vanishes only at \(-1\). The simple curve turns once with monotone tangent angle, hence bounds a convex domain. The harmonic extension of the circle data is \((1+b^2+2b\Re z)/4\). Subtracting \(|w|^2/4\) gives the displayed torsion because the physical Laplacian of \(|w|^2/4\) is one. Taking the inward radial derivative and dividing by the conformal scale gives the stated \(g\).

For \(z=-e^{it}\), the horizontal coordinate is \(x=-t/2+O(t^3)\), and the vertical displacement from the bottom is \(t^4/8+O(t^6)\). Furthermore
\[
g=\frac{5/8+t^2/4+O(t^4)}{1+t^2+O(t^4)}
=\frac58-\frac38t^2+O(t^4)
=\frac58-\frac32x^2+O(x^4).
\]
Thus \(g_{ee}=-3\), and \(H=-L\) gives the speed second derivative \(6L/(5/8)^3=24.576L\). This checks both the change of coordinate and the translation sign.

## 7. Programs and saved checks — CORRECT, COMPUTED

**Lines 166, `programs/polynomial.py` lines 5–72, `programs/disk.py` lines 5–56, `README.md` lines 9–19.** I verified all seven entries of `SHA256SUMS` and ran both release programs serially with captured output. Both outputs matched the saved files byte for byte.

- The polynomial loop uses \(d=1,\ldots,32\), hence \(n=2,\ldots,33\), with five support values per dimension. It rejects deletion of the quartic term and reversal of the nonzero rates.
- The contact loop evaluates \(3\cdot4\cdot3\cdot2\cdot3=216\) substitutions with \(n=3\) and \(\nabla b\) parallel to \(p\). When \(B=0\) all three choices of \(q\) coincide. The count is of evaluations, with repetitions. The omitted quadratic term is tested for \(q>0\).
- The disk program uses the stated four sample counts. It obtains \(+24.57597\) and \(-24.57598\) at 8192 samples. Its circle, missing harmonic, and reversed-height checks passed.

**Independent exact checks.** In `audit.py` I used the differential operator \(4as\partial_{ss}+2ad\partial_s+\partial_{yy}\) and obtained \(\Delta U=-1\) symbolically. On the coordinate section \(W(x,y)=U(ax^2,y)\), with the first argument here denoting \(s\), I differentiated the graph speed directly using
\[
D=\partial_x-(W_x/W_y)\partial_y,\qquad
S=\frac{(z-x)W_x+(H-y)W_y}{W_y(W_x^2+W_y^2)}.
\]
At the bottom \(D^2S=H/[25(d+2)]\). The symbolic contact residual was zero with \(n\), \(p\cdot\nabla b\), and \(b_e\) left free. Reversing the sign of the vector-field coefficient produced a nonzero symbolic residual. The normal-line calculation independently returned \(-g_{ee}/(2\sqrt g)\) for the coefficient of \(\sqrt r\).

**Independent numerical check.** In `planar.py` I used the inward derivative of the Poisson integral with boundary data \(F(t)=|w(e^{it})|^2/4\). The harmonic contribution before division by the conformal scale was the midpoint average of
\[
\frac{F(t+\theta)-F(t)}{2\sin^2(\theta/2)},\qquad
\theta=\frac{2\pi(k+1/2)}{N},\quad 0\le k<N.
\]
The symmetric nodes cancel the odd singular part. I added the inward derivative of \(-|w|^2/4\), formed the normal from the radial image, and used graph differences at \(t=\pi,\pi\pm2\pi/N\). These are floating-point values.

| \(N\) | \(g_{ee}\) | Speed second derivative, \(L=1\) | Speed second derivative, \(L=-1\) |
|---:|---:|---:|---:|
| 128 | −2.981418 | 24.495077 | −24.458123 |
| 512 | −2.998833 | 24.570927 | −24.568614 |
| 2048 | −2.999927 | 24.575683 | −24.575538 |
| 8192 | −2.999994 | 24.575964 | −24.575955 |

Across these runs the bottom \(g\) differed from \(5/8\) by less than \(1.2\times10^{-13}\). The finite checks support the algebra and the coordinate signs. The proofs above cover the unrestricted dimensions and contact directions.

## What failed

**COMPUTED.** My first symbolic assertion compared two differently factored expressions by structural equality. Simplifying their difference gave zero. My first planar run used \(+L\) in the position vector while labeling \(L\) as the bottom height. This reversed the height labels. With position \(w+3/4-L\) in complex coordinates, the bottom height is \(-L\), so I used \(L\) as the origin's height above the bottom in that run. The table reports the manuscript's **bottom height** convention, obtained by reversing those labels.

**PROVED.** The attempted objections involving a displaced tangential origin, repeated least eigenvalues, a downward shift of the comparison function, infinite-order flatness, and the planar Gauss-map covering all fail for the reasons given above. I found no mathematical gap requiring a repair.

## What I did not check

**OPEN.** I did not establish local existence for the exterior-origin examples, analyze evolutions with the origin initially on the boundary, or prove finite-time round extinction for general interior-origin data. I did not integrate the flow or certify floating-point errors by interval arithmetic.

I inspected `run_checks.sh` and verified the manifest and both output comparisons separately. I did not execute the wrapper in the read-only release directory because lines 5–6 create and remove a temporary directory there. I did not audit the historical search records in lines 168–172 or `README.md` line 23, the source paper's unrelated results, or the provenance and review-history statements.
