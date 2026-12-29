# Referee report on *Initial increase of the normalized first Dirichlet eigenvalue under two curvature flows*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-366](../papers/curvature-flow-eigenvalue/paper.md), version 1, in a separate session of the same kind of system as the author of the verified draft. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution. OpenAI Codex verified it and drafted the report reviewed here. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee reproduced all three outputs and independently checked the rational intervals and derivative ratios. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: \`b21ce28b904c5ed3a52096bc5e29e64ec58a9364096cbb97bd78bd82d13b779b\`.

CORRECT

## Results

- **PROVED — CORRECT** (`paper.md`, lines 9–15, 54–96). In every domain dimension \(n\ge2\), smooth strictly positively curved convex domains can have arbitrarily large positive initial \(\frac{d}{dt}\log(\lambda_1|\Omega|^{2/n})\) under inverse mean curvature flow, with axial length fixed.
- **PROVED — CORRECT** (lines 116–162). In every \(n\ge3\), the same functional has positive initial derivative under ordinary inward mean curvature flow on the stated quartic examples.
- **PROVED — CORRECT** (lines 98–114, 164–177). The extension to continuous inverse speeds holds at the level of first variations. Real analytic examples can be chosen. Both planar expansions and their signs hold for the stated fixed perturbation directions.
- **COMPUTED — CORRECT** (lines 179–195). I reproduced all three saved outputs and independently obtained the six rational intervals and all displayed mode ratios. The analytic counterexamples require no finite computation.
- **OPEN — CORRECT scope** (lines 15, 177, 205). The paper leaves planar inward flow, the torsional rigidity question and other geometric approaches to Faber–Krahn undecided.

I found no mathematical gap requiring repair. Line references below refer to the reviewed version of `paper.md`, whose SHA-256 begins `7ead0a1df8d71b35`.

## PROVED — Review of the claims

### 1. Source, quantifiers and first variation — CORRECT

**Lines 9–21, 28–36.** I read the question in §1.2 on page 7, the Rayleigh quotient on page 2, the normalized eigenfunction identities on pages 9–11, Theorem 1.10 and the inverse-flow convention in §9. The source asks about bounded smooth convex domains and the exponent \(2/n\). Its ordinary flow moves inward, and its inverse flow moves outward. The paper correctly treats \(n\) as the dimension of the domain. Theorem 1.10 concerns a torsion deficit. The paper accurately limits the consequences of its eigenvalue counterexamples. [Huang, Li, Xie and Yang, v7, pp. 6–7](https://arxiv.org/pdf/2502.09485v7#page=7) · [Equations (2.2) and (2.4)](https://arxiv.org/pdf/2502.09485v7#page=9) · [§9](https://arxiv.org/pdf/2502.09485v7#page=33)

For the positive \(L^2\)-normalized first eigenfunction \(u\), write \(\lambda=\lambda_1\), \(q=u_\nu^2/\lambda\) and \(g=2/(n|\Omega|)-q\). The eigenpair depends smoothly on smooth domain perturbations by pulling back to a fixed domain. The linearized normalization fixes the component along \(u\), and \(-\Delta-\lambda\) is invertible on its orthogonal complement. Differentiating the zero boundary condition gives \(\dot u=-Vu_\nu\) there. Green's identity gives

\[
\dot\lambda=\int_\Omega u(-\Delta-\lambda)\dot u
=\int_{\partial\Omega}\dot u\,u_\nu
=-\int_{\partial\Omega}V u_\nu^2.
\]

Thus \(\Phi_V=(\log J)'=\int Vg\,dS\). Since \(J>0\), this gives the sign of \(J'\) as well.

Under axial stretching by \(1+t\), the constant Jacobian cancels from the Rayleigh quotient and only the axial energy acquires the factor \((1+t)^{-2}\). Stationarity at the minimizing eigenfunction gives \(\dot\lambda=-2\int u_z^2\). Transverse stretching gives the complementary energy. Consequently, for \(A=\int u_z^2/\lambda\),

\[
\int z\nu_z q=2A,\qquad
\int y\cdot\nu_y q=2(1-A),\qquad
\int x\cdot\nu\,q=2.
\]

All three integrals are over the boundary. The divergence theorem gives \(\int x\cdot\nu\,g=0\).

For either speed, the principal part of the linearization in normal graph coordinates is \(-V'(H)\Delta_{\partial\Omega}\), with \(-V'(H)=1\) or \(H^{-2}\). On each smooth compact initial boundary with positive principal curvatures this is uniformly parabolic locally in the graph variables. Standard short-time existence and continuity preserve positivity for a short interval. The interval may depend on the example. A positive initial derivative therefore contradicts even nonincrease along the flow.

### 2. Common cylinder estimate — CORRECT

**Lines 38–52, 63–69, 125.** Let \(m=n-1\) and \(\mu=\lambda_1(B_1^m)\). Extending transverse slices by zero to the unit ball and integrating the transverse Rayleigh inequality gives \(\lambda(1-A)\ge\mu\). Comparison with the cube \((-1,1)^m\) gives \(\mu\ge m\pi^2/4\). The product of first modes on the stated cylinder yields

\[
\frac{\lambda}{\mu}\le\frac1{1-3/L}+\frac1L,\qquad
A\le 1-\frac1{1/(1-3/L)+1/L}
=\frac{4L-3}{L^2+L-3}\le\frac4L .
\]

For \(D\), the cylinder has \(s^2\le1/L\), \(b\le1-4/L\). The inequality \(\log t\ge1-1/t\) gives \(\eta(t)\le t^2\) for \(0<t\le1\). Thus \(P\le4/L+(1-4/L)^2+L^{-2}<1\) for \(L\ge8\). For \(U\), \(f(s)\le s^2\) on \([-1,1]\), so the cylinder fits there too.

### 3. Inverse mean curvature flow — CORRECT

**Lines 56–69.** The stated derivatives of \(\eta\) follow by differentiation, and all right derivatives at zero vanish by exponential decay. With \(w=\eta'(b)\),

\[
D^2P=\mathop{\mathrm{diag}}\nolimits\big((8+4w)/L^2,(4w+2\varepsilon)I_m\big)
+\eta''(b)\nabla b\otimes\nabla b .
\]

This is positive definite for \(\varepsilon>0\), and the gradient vanishes only at the origin. The level set is compact since \(4s^2\le1\) and \(\eta(b)\le1\) imply \(|s|\le1/2\) and \(s^2+|y|^2\le1\). The two axial tips are at \(z=\pm L/2\). The ball of radius \(1/4\) lies inside because \(b<0\) there and \(4s^2+\varepsilon|y|^2<1\). Every supporting plane thus has \(x\cdot\nu\ge1/4\), giving \(\int q\le8\).

**Lines 71–94.** On \(E=\{w\le L^{-2}\}\cap\partial D\), \(\eta(b)\le w\) gives \(4s^2\ge1-2/L^2\). Hence \(|s|\ge3/8\). The axial gradient component has magnitude at least \(3/L\) and at most \((4+2/L^2)/L\), and the transverse component has norm at most \(6/L^2\). These imply \(3/L\le G\le6/L\) and \(|\nu_z|\ge1/2\). Since \(D^2P\ge2\varepsilon I\),

\[
H\ge m\varepsilon L/3,\qquad
z\nu_z\ge3L/16\quad\text{on }E .
\]

The axial flux is nonnegative everywhere. Using the weaker \(L/8\) gives

\[
\int_E q\le16A/L,\qquad
\int_E q/H\le\frac{48A}{m\varepsilon L^2}
\le\frac{192}{m\varepsilon L^3}.
\]

This last estimate is stronger than the paper's \(768/(m\varepsilon L^3)\). Off \(E\), the diagonal Hessian bound gives \(D^2P\ge4L^{-2}I\), and \(w\le2\) gives \(G\le16\). Therefore \(\int_{\partial D\setminus E}q/H\le32L^2/m\).

On the graphs \(z=\pm(L/2)\sqrt{1-\varepsilon|y|^2}\), \(|y|\le1/2\), one has \(b\le0\), including the transition at \(b=0\). There \(|\nu_y|\le2\varepsilon L/3\) and

\[
\mathop{\mathrm{tr}}\nolimits_{T}D^2P
\le 2m\varepsilon+8|\nu_y|^2/L^2
\le6m\varepsilon .
\]

Thus \(H\le2m\varepsilon L\). The two graphs have combined area at least \(2\omega_m/2^m\), and \(|D|\le L\omega_m\). Keeping their positive volume term and both loss estimates proves the displayed bound on lines 74–75, even with \(768\) replaced by \(192\).

**Lines 13, 96.** With \(L=1024n2^m\) and \(0<\varepsilon\le L^{-6}\), the paper's scaled lower bound is at least \(2048-768-32/L>1279\). The length is exactly \(L\) throughout the family. Dividing by \(m\varepsilon L^3\) proves the asserted divergence.

### 4. General inverse speeds and analytic approximation — CORRECT

**Lines 98–112.** At \(\varepsilon=0\), \(w=0\) on the boundary exactly on the two stated disks. There the axial gradient is nonzero and the tangent Hessian vanishes. Elsewhere the diagonal Hessian is positive definite. This also checks the rims, where smoothness follows from flatness of \(\eta\) at zero.

For \(L\ge128\), the cylinder bound gives \(\lambda/\mu\le128/125+1/128<21/20\). The Dirichlet heat evolution of \(u\) at time one is \(e^{-\lambda}u\). Comparison with free heat evolution of its zero extension and Cauchy–Schwarz give \(\|u\|_\infty\le e^\lambda(8\pi)^{-n/4}\).

In the cap \(z>L/3\), \(s^2+|y|^2\le1\) implies \(|y|^2\le8/9<9/10\). The positive mode \(\psi\) of the larger transverse ball has a positive minimum on this smaller closed ball. A dimension-dependent constant \(C_n\) therefore makes the paper's \(W\) dominate \(u\) on the base. It dominates zero on the remaining boundary, and

\[
(-\Delta-\lambda)W=(10\mu/9-\mu/20-\lambda)W\ge0.
\]

Testing with \(v=(u-W)_+\in H^1_0(\text{cap})\) gives
\((9\mu/8-\lambda)\int v^2\le0\) by slicing. Thus \(u\le W\). At the flat ends the two functions vanish, so inward difference quotients bound \(|u_\nu|\) by \(C_n\gamma/\sinh(\gamma L/6)\), with \(\gamma^2=\mu/20\). Continuity covers the rim. Since \(\lambda\ge\mu\), this makes \(q\) exponentially small compared with \(2/(nL\omega_m)\). Fix \(L\) large enough for strict positivity of \(g\) on the closed disks.

The radial level equation has strictly positive radial derivative on the compact limiting boundary. Smooth convergence of the graphs and the simple eigenpair gives a fixed neighborhood of the disks with \(g\ge c>0\) for small \(\varepsilon\). On smaller disks of positive area all principal curvatures converge uniformly to zero. Continuity at zero forces the supremum of \(F\) there to tend to zero. On the complement of the neighborhood, compactness and interior positivity give a uniform positive minimum for \(F\). These estimates prove divergence even for \(F\) vanishing elsewhere on the boundary of the cone. For merely continuous \(F\), the assertion concerns the integral defining the first variation. The paper correctly qualifies flow existence.

**Line 114.** For fixed \(\varepsilon>0\), twice integrating uniform polynomial approximants to \(\eta''\) with matching initial data gives \(C^2\) convergence on the indicated interval. The compact ellipsoid \(s^2+|y|^2\le3/2\) has \(b\le2\), and its outer surface has \(P\ge\eta(2)>1\). The positive Hessian has a uniform positive lower bound there for fixed \(\varepsilon\). Hence the approximating inner components are strictly convex with analytic regular boundary. The implicit radial graphs converge in \(C^2\). Cutoff radial identifications give uniformly elliptic pulled-back equations with uniformly controlled Lipschitz leading coefficients and bounded lower coefficients. Rayleigh comparison gives eigenvalue convergence. Dirichlet \(W^{2,p}\) estimates starting at \(p=2\), with Sobolev embedding and finite intermediate exponents at the critical index, reach \(p>n\). Compactness in \(C^1\) and uniqueness of the positive normalized limit give convergence of \(q\). Curvatures and area elements converge uniformly, so the stated continuous-speed integrals converge. Choosing error less than one separately for each member of a diverging sequence suffices.

### 5. Ordinary inward mean curvature flow — CORRECT

**Lines 118–138.** The axial Hessian entry is \((2a+12(1-a)s^2)/L^2>0\), the transverse block is \(2I_m\), and the gradient is nonzero at the poles since \(f'(1)=4-2a>0\). Away from the poles the angular directions have curvature \(2/G\). Since \(y\cdot\nu_y=2r^2/G\) and \(r\le1\), the positive meridional curvature gives \(H\ge(m-1)y\cdot\nu_y\). Continuity covers both poles. Thus \(\int Hq\ge2(m-1)(1-4/L)\).

**Lines 140–160.** Multiplying the two curvature terms by \(m\omega_m R^{m-1}\sqrt{1+R'^2}\,dz\) gives exactly the angular term and \(B\) in lines 143–145. The endpoint singularities of \(R'\) cause no extra term. On truncated intervals the measure \(-d\arctan R'\) is positive by concavity, and its total mass tends to \(\pi\) as the slopes tend to \(+\infty,-\infty\). The weight is at most one. Also \(r\ge1-|s|\) gives \(I_m\ge2/(m+1)\).

The endpoint values of \(sr^m\) vanish, and differentiating it gives
\[
I_m=m\int (as^2+2(1-a)s^4)r^{m-2}\,ds.
\]
Subtracting half this identity divided by \(m\) from \(\int f r^{m-2}=I_{m-2}-I_m\) leaves \((a/2)\int s^2r^{m-2}\). This proves the ratio bound, including \(m=2\) where \(r^{m-2}=1\).

**Lines 125–132, 162.** Substitution gives
\[
\begin{aligned}
\Phi_{-H}
&\ge 2(m-1)(1-4/L)
-\frac{2m}{n}\left((m-1)\frac{1+1/(2m)}{1-a/2}
+\frac{\pi n}{2L}\right)\\
&=\frac{m-1}{n}\left(1-\frac{(2m+1)a}{2-a}\right)
-\frac{4(m-1)+\pi m}{L}.
\end{aligned}
\]
At \(L=32n,\ a=L^{-2}\), division by \((m-1)/n\) leaves more than \(1-1/128-(4+2\pi)/32>1/2\). Taking \(L\to\infty\) at fixed dimension gives the claimed lower limit. At \(a=1\) the identity instead gives \(I_{m-2}/I_m=1+1/m\), cancelling the constant term. The remaining lower bound is negative. The restriction \(n\ge3\) is essential to this positive certificate because its gain carries \(m-1\).

### 6. Planar perturbations — CORRECT

**Lines 164–177.** On the disk \(q=1/\pi\) by rotation and dilation. For a mode \(h_k\) of mean zero, the area and eigenvalue variations vanish. The regular solution of the differentiated equation with boundary data \(-u_r(1)h_k\) is
\[
-u_r(1)\frac{J_k(jr)}{J_k(j)}h_k .
\]
Normalization removes the radial nullspace component by orthogonality. The change in the normal has zero pairing with the radial gradient, and evaluating at the displaced boundary adds \(u_{rr}(1)h_k=-u_r(1)h_k\). Hence \(g'=2\sum_k\alpha_k h_k/\pi\).

The trial quotient of \(1-r^2\) equals \(6\), strictly above the minimum since its Laplacian is constant and it is not an eigenfunction. Thus \(j^2<6\). For \(k\ge2\), the absolute successive-term ratios in \(J_k(j)\) are bounded by \(j^2/12<1/2\). In \(jJ_k'(j)\) the extra factor is at most two, so these ratios are strictly below one even for \(k=2\) at the first step. Both series start positive, yielding \(\alpha_k>1\).

The polar curvature formula gives \(H=1-t(h+h'')+O(t^2)\), while \(x\cdot\nu=1+th+O(t^2)\). Removing the dilation component gives first-order speeds \(th''\) and \(t(2h+h'')\). Since \(g=0\) initially, the first-order change in arc length contributes only at order three to these products. Orthogonality and \(\int h_k^2=\pi(c_k^2+d_k^2)\) yield both coefficients on lines 170–171. They are negative for every nonzero fixed direction in the stated class.

### 7. Ancillary source comparisons — CORRECT

**Line 199.** For a triangle, center the dilation at the vertex opposite \(S\). Only \(S\) contributes, with support distance \(2|\Omega|/|S|\), so \(\int_S q=|S|/|\Omega|\). The source explicitly extends (2.2) to convex polygons. The formula agrees with the cited result. [Christianson, *Equidistribution of Neumann data mass on triangles*](https://arxiv.org/abs/1701.02793) · [Huang et al., p. 9](https://arxiv.org/pdf/2502.09485v7#page=9)

Alexa's Theorem 1.1 states nondecrease of the Riesz mean for regular cutoffs, and equation (7) uses \(\bar H-H\). For a cutoff strictly between the first two eigenvalues, continuity keeps the gap open locally and the mean equals \(\Lambda-\lambda_1\). The conditional implication follows. Volume normalization of ordinary flow instead requires the added speed \((\int H\,dS)/(n|\Omega|)\,x\cdot\nu\), by the divergence theorem. Its contribution to \(\Phi\) vanishes. A constant speed can contribute, as seen by integrating \(g\) against \(1-x\cdot\nu\) for \(h=\cos 2\theta\) in §4, giving \(-2\alpha_2t^2+O(t^3)\). [Alexa, v4, Theorem 1.1, Remark 1.1 and equation (7)](https://arxiv.org/pdf/2512.08966v4#page=2)

## COMPUTED — Independent checks and examples

**CORRECT — `paper.md` lines 179–195, `README.md` lines 8–16, `run_checks.sh` lines 1–14.** I ran the supplied script on a copy in the assigned working folder. All nine manifest entries verified, and all three programs reproduced their saved outputs exactly. I also wrote and ran `audit.py` independently from the definitions. The programs ran sequentially.

### Exact bounds and controls

**CORRECT — `bounds.py` lines 10–37.** I tested all 127 inverse cases \(2\le n\le128\) and all 126 inward cases \(3\le n\le128\) with rational arithmetic. I evaluated the inward gain and volume loss before simplifying the expression, using \(22/7\) for the upper bound on \(\pi\). Every stated positive threshold passed. All 127 quarter-length inverse bounds and 126 quadratic inward bounds were negative.

**CORRECT — `profiles.py` lines 5–52, `paper.md` lines 185–193.** In the plane, \(z\nu_z\ge3L/16\) on \(E\) gives \(\int_E q\le32A/(3L)\). The curvature lower bound there gives the loss \(32A/(L^2\varepsilon)\). The two unit-width end graphs have curvature at most \(L\varepsilon\) by the displayed second derivative, so their volume contribution is at least \(1/(L^2\varepsilon)\). This gives the stated planar test.

In dimension three the axial half-length of the smaller cylinder is \(L/4\), and the containing square gives \(\mu\ge\pi^2/2\). The axial cost divided by \(\mu\) is at most \(8/L^2\). Substituting \(R=\sqrt{P_0}\) in \(B\) gives the quotient on lines 189–190. With \(P_0\) decreasing and \(-P_0',-P_0''\) nonnegative and increasing on \([0,1]\), each upper numerator uses the left value of \(P_0\) and right derivative magnitudes. The lower denominator uses the right value of \(P_0\) and left slope magnitude. On the final cell the left slope is positive, so the denominator stays positive even with \(P_0(1)=0\). Rounding upward preserves the bound.

The independently computed integer \(b\) in each interval \([b,b+1)/10^6\) for the lower bound was as follows.

| Flow | Parameters | \(b\) |
|---|---|---:|
| Inverse, \(n=2\) | \(L=32,\ \varepsilon=L^{-6}\) | −2,967,386,681,862 |
| Inverse, \(n=2\) | \(L=256,\ \varepsilon=L^{-6}\) | 2,159,912,179,979,996 |
| Inward, \(n=3,\ L=16\) | \(a=1/256,\ N=256\) | 224,202 |
| Inward, \(n=3,\ L=16\) | \(a=1/256,\ N=2048\) | 228,341 |
| Inward, \(n=3,\ L=16\) | \(a=1,\ N=256\) | −210,718 |
| Inward, \(n=3,\ L=16\) | \(a=1,\ N=2048\) | −206,023 |

In particular the paper supplies concrete positive examples \(D\) at \(n=2,L=256,\varepsilon=256^{-6}\) and \(U\) at \(n=3,L=16,a=1/256\), with the defining functions on lines 59–60 and 121–122.

### Numerical mode tests

**CORRECT — `modes.py` lines 5–73, `paper.md` line 195.** I used bisection on \([2.25,2.55]\), a direct 16-term Bessel sum, shifted angular nodes and the Hessian of the implicit function \(F=J_0(r)+tJ_k(r)\cos(k\theta)\). With \(p=F_r,\ b=F_\theta/r,\ C=F_r/r+F_{\theta\theta}/r^2,\ D=F_{r\theta}/r-F_\theta/r^2\), the boundary equation gives \(F_{rr}=-C\). The outward normal is \(-\nabla F/|\nabla F|\), so
\[
H=-\frac{C(p^2-b^2)-2Dpb}{(p^2+b^2)^{3/2}},
\qquad
\frac{dS}{d\theta}=\frac{r\sqrt{p^2+b^2}}{-p}.
\]
I normalized by integrating \(F^2r\,dr\,d\theta\) over the interior, using Richardson extrapolation of 128- and 256-panel Simpson sums radially. This independently tests the release's boundary normalization. The relative displacement follows by differentiating the root equation at \(j\), and scaling the disk by \(j\) multiplies the inward logarithmic rate by \(j^{-2}\).

Both angular grids, \(128\) and \(256\), gave the following measured-to-predicted ratios to seven decimal places.

| \(k\) | \(t\) | Inverse | Inward |
|---:|---:|---:|---:|
| 2 | 0.04 | 1.0007947 | 0.9995018 |
| 2 | 0.02 | 1.0001986 | 0.9998755 |
| 3 | 0.04 | 1.0010856 | 1.0001892 |
| 3 | 0.02 | 1.0002712 | 1.0000473 |
| 4 | 0.04 | 1.0004118 | 1.0000684 |
| 4 | 0.02 | 1.0001029 | 1.0000171 |
| 5 | 0.04 | 1.0000719 | 1.0000086 |
| 5 | 0.02 | 1.0000180 | 1.0000021 |

All 32 sampled rates were negative. The largest absolute relative discrepancy was about \(0.109\%\). The disk residuals were approximately \(-4.08\times10^{-14}\) and \(7.05\times10^{-15}\) on each grid. All ratios agree with the saved output at four decimal places.

## What failed

**COMPUTED.** My first independent mode calculation used only 32 radial Simpson panels. Its inverse disk residual was about \(1.37\times10^{-6}\), and the \(k=5,t=0.02\) ratios missed the tolerance. Refining the radial integration and extrapolating removed that error. The release uses a boundary identity and passed its disk control directly.

**PROVED.** The negative sufficient bounds for shortened inverse domains and quadratic profiles establish failure of those certificates only. The paper correctly avoids inferring a sign for the actual flow from them. I found no failed proof step or overstated dimension range in the main results.

## What I did not check

**OPEN.** I did not establish a global planar inward-flow sign, long-time behavior, a torsional rigidity conclusion or an alternative geometric proof of Faber–Krahn. I did not audit the proof of Alexa's Riesz-mean theorem, reconstruct earlier solvers, certify floating-point errors, or verify the historical search and provenance statements on lines 5 and 201. I checked the cited source passages and the mathematical implications used here.
