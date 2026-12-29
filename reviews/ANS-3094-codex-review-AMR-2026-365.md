# Referee report on *Normalized torsional rigidity can decrease under inverse mean curvature flow*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-365](../papers/inverse-flow-torsion/paper.md), version 1, in a separate session of the same kind of system as the author of the verified draft. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution. OpenAI Codex verified it and drafted the report reviewed here. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee checked the polynomial construction and independently tested the planar examples. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: \`bc74d4e73d46cc738b61861f523a79028e5d557ef0512342da4f015e7650850d\`.

CORRECT

**PROVED — CORRECT.** The construction in `paper.md`, lines 19–32, gives \(J'(0)<0\) for every integer \(n\ge 2\) and every odd integer \(k\ge 2^{14}n^4\). The domains have real-analytic boundary and positive principal curvatures. The sign holds while the flow is smooth and strictly convex for a sufficiently short initial interval. The abstract accurately describes the proof.

**COMPUTED — CORRECT.** Both supplied programs reproduced their saved outputs. An independent solution of the planar Poisson problem agreed with all five rows to six decimal places. The three nonelliptical rows remain numerical examples.

**OPEN.** The proof gives no certified sign for those three low-degree ovals. It does not address the ordinary mean curvature flow or the eigenvalue questions.

## 1. Source and interpretation

**PROVED — CORRECT, `paper.md` lines 13–17, 34, 38–46, 173, 177–178.** I checked the [version 7 source by Huang, Li, Xie and Yang](https://arxiv.org/pdf/2502.09485v7), including the following passages.

| Source | Finding |
|---|---|
| p. 2 | The torsion equation is \(-\Delta u=1\) with zero Dirichlet data, and \(T=\int_\Omega u\). |
| pp. 6–7, §1.2 | The question concerns bounded smooth convex domains and the exponent \((n+2)/n\). Theorem 1.10 concerns the derivative of an additive difference under inward mean curvature flow. |
| pp. 10–11, Theorem 2.3, (2.3) | The torsion derivative integrates the squared boundary gradient against the outward normal velocity. The statement gives the formula for \(t>0\). The draft supplies the argument at \(t=0\). |
| pp. 22–23 | The authors distinguish the additive result from monotonicity of the normalized quotient and discuss the inverse flow separately. |
| p. 33, §9 | The inverse flow has velocity \(\nu/H\) with outward normal. Proposition 9.1 concerns the isoperimetric ratio. Proposition 9.2 uses a different, torsion-dependent velocity. |

The source uses \(n+1\) for the ambient dimension in the introductory description on p. 33. The draft consistently uses \(n\) for the ambient dimension. Replacing the sum of principal curvatures by their average multiplies the speed by \(n-1>0\), preserving the sign. A negative initial derivative disproves even nondecreasing behavior for the inverse flow.

## 2. Analytic proof

### 2.1. Existence and first variation

**PROVED — CORRECT, lines 38–46.** Assume first that the initial boundary is smooth, compact and positively curved, as verified below. In a normal graph over that boundary, the linearization of \(H\) in the outward direction \(\phi\nu\) has second-order part \(-\Delta_{\partial\Omega}\phi\). Differentiating \(1/H\) gives second-order part \(H^{-2}\Delta_{\partial\Omega}\phi\). The graph speed has the same principal part at the initial graph. Positivity and compactness give uniform parabolicity for each fixed example. Smooth short-time existence follows from local parabolic theory, and continuity of the second fundamental form preserves positivity for a short time. No common time interval for all \(k\) is required.

The cited existence result also applies. The domains contain the origin and are strictly star-shaped by convexity and the interior ball inclusion proved below. In Gerhardt’s notation take the cone \(\sum_i\kappa_i>0\) and \(f=\sum_i\kappa_i\). This function is positive in the cone, homogeneous of degree one, increasing in each variable, concave and zero on the cone boundary. [Gerhardt, Theorem 0.1, pp. 299–300](https://www.math.uni-heidelberg.de/studinfo/gerhardt/jdg90.pdf)

Write \(V=1/H\), \(g=-\partial_\nu u\), \(A=|\Omega|\), \(J=T/A^{1+2/n}\). The maximum principle gives \(u\ge0\), and the zero boundary data imply \(\nabla u=-g\nu\) there. Extend the smooth boundary velocity using a tubular neighborhood and cutoff. Pulling the Dirichlet problem back by the resulting diffeomorphisms gives a smoothly varying elliptic operator on a fixed domain. At zero the Dirichlet Laplacian is invertible from \(C^{2,\alpha}\) functions with zero trace to \(C^{0,\alpha}\). Smooth dependence of the inverse near this operator gives the required right derivative.

The Eulerian derivative \(u'\) satisfies \(\Delta u'=0\) by interior differentiation and \(u'=gV\) by differentiation of the moving zero boundary data. Thus
\[
T'=\int_\Omega u'
=\int_\Omega(-\Delta u)u'
=\int_{\partial\Omega} gu'
=\int_{\partial\Omega}g^2V.
\]
Here the transport boundary term vanishes because \(u=0\), and \(\int_\Omega\nabla u\cdot\nabla u'=0\) by harmonicity and the zero trace of \(u\). Since \(A'=\int_{\partial\Omega}V\), differentiation gives
\[
A^{1+2/n}J'(0)=\int_{\partial\Omega}(g^2-L)\frac{d\sigma}{H},
\qquad L=\frac{(n+2)T}{nA}.
\]
The sign, factor and normalization all agree with the source.

### 2.2. Polynomial, inclusions and torsion

**PROVED — CORRECT, lines 9, 19–32, 48–68.** Set
\[
\delta=k^{-n},\quad B(t)=1-(1-t)^k,\quad
q(t)=\delta+(1-\delta)B(t)^n,\quad
f(t)=1-\int_t^1q(v)\,dv.
\]
For \(t\ge0\), odd \(k\) gives \(B(t)\ge0\) and \(B'(t)=k(1-t)^{k-1}\ge0\), including beyond \(t=1\). Therefore \(q\ge\delta>0\) and \(q'\ge0\). For \(s=|z|\) the polynomial \(F=x^2/4+f(s^2)\) has Hessian
\[
D^2F=\mathop{\mathrm{diag}}\nolimits\bigl(1/2,\ 2qI+4q'zz^\top\bigr)>0
\]
everywhere. The only critical point is the origin, where \(f(0)<1\). The level \(F=1\) is regular and analytic. Its second fundamental form with positive sphere convention is \(D^2F|_{\mathrm{tan}}/|\nabla F|\), hence positive definite.

Put \(r=1/(40n)\), \(S=n-3/4\), \(E=\{x^2/4+s^2<1\}\). Since \(f\) is increasing and \(f(1)=1\), every point of \(\overline\Omega\) has \(s\le1\). For \(0\le t\le1\), use \(1-(1-w)^n\le nw\) with \(w=(1-t)^k\). This gives
\[
0\le f(t)-t\le\frac{n}{k+1}\le r^2.
\]
Indeed \(k\ge16384n^4>1600n^3\). Thus \(\Omega\subset E\), and on \((1-r^2)E\) one has \(F<(1-r^2)^2+r^2<1\). This proves boundedness and the asserted inner inclusion.

The function \(u_E=(1-x^2/4-s^2)/(2S)\) vanishes on \(\partial E\) and satisfies \(-\Delta u_E=1\). The average of \(|Y|^2\) on the unit \(n\)-ball is \(n/(n+2)\) by radial integration. Rescaling its first coordinate by two gives
\[
\frac{T(E)}{|E|}=\frac{1}{(n+2)S}.
\]
On nested domains the larger torsion function dominates the smaller by harmonic comparison, and both are nonnegative. Also \(u_{bE}(Y)=b^2u_E(Y/b)\), so \(T(bE)=b^{n+2}T(E)\). Using the inner inclusion for \(T\) and the outer inclusion for \(A\) gives
\[
L\ge\frac{(1-r^2)^{n+2}}{nS}
\ge\frac{1-(n+2)r^2}{nS}>\frac{99}{100nS}.
\]
The largest value of \((n+2)r^2\) for \(n\ge2\) is \(1/1600\).

### 2.3. Flux on both ends

**PROVED — CORRECT, lines 70–100.** Let \(C=\partial\Omega\cap\{s\le r\}\). Reflection preserves the domain and, by uniqueness, the torsion function. On the positive end \(f(s^2)\le2r^2\), so
\[
x=2\sqrt{1-f(s^2)}\ge 2-4r^2>1.
\]
The normal is parallel to \((x/2,2qz)\). Since \(q\le1\) on this patch,
\[
|\nu'|/\nu_1\le4r,\qquad
\nu_1\ge(1+16r^2)^{-1/2}\ge1-8r^2\ge99/100.
\]
The support function of \(E\) at \(\nu\) is \(h=\sqrt{4\nu_1^2+|\nu'|^2}\). For \(P=(x,z)\) on this end, \(z\cdot\nu'\ge0\) and \(P\in\overline E\). Consequently
\[
0\le h-P\cdot\nu\le2-(2-4r^2)(1-8r^2)\le20r^2.
\]

For interior \(Y\), write \(\xi=(P-Y)\cdot\nu>0\). Cauchy–Schwarz in the coordinates of \(E\) and \(1-a^2\le2(1-a)\) give
\[
u(Y)\le u_E(Y)
\le\frac{1-(Y\cdot\nu/h)^2}{2S}
\le\frac{20r^2+\xi}{Sh}.
\]
This holds even when \(Y\cdot\nu<0\).

With \(d=5r\), \(M=(20r^2+d)/(Sh)\), the function
\[
w=\tfrac12\xi(d-\xi)+M\xi/d
\]
satisfies \(-\Delta w=1\) because \(|\nabla\xi|=1\). It dominates \(u\) on the physical boundary of the cut domain and on \(\xi=d\). The maximum principle gives \(u\le w\) throughout the cut. At \(P\) both vanish. Taking the inward difference quotient along \(P-\tau\nu\) gives \(g(P)\le d/2+M/d\). This avoids differentiating the ellipsoid comparison at a point where its boundary value may be positive.

Since \(20r^2/d=4r\le1/20\), \(h\ge1.98\), \(S\le n\) and \(n/S\le8/5\),
\[
\sqrt{nS}\,g(P)
\le \frac1{16}+\frac{(21/20)(127/100)}{198/100}
<\frac34.
\]
Thus on both ends, including \(s=r\),
\[
g^2-L<-\frac{99/100-9/16}{nS}<-\frac1{4n^2}.
\]

### 2.4. Curvature concentration and the complement

**PROVED — CORRECT, lines 102–125.** The patch \(s\le1/k\) lies in \(C\). There \(B(s^2)\le ks^2\le1/k\), so
\[
q\le2k^{-n},\qquad
s^2q'=n(1-\delta)ks^2(1-s^2)^{k-1}B(s^2)^{n-1}
\le nk^{-n}.
\]
For a unit tangent \(v\), tangency gives \(|v_1|\le4qs/x\le4k^{-n}\). Consequently
\[
D^2F[v,v]\le8k^{-2n}+(4+4n)k^{-n}\le16nk^{-n}.
\]
Here \(|\nabla F|\ge x/2>1/2\), so summing over \(n-1\) tangent directions gives \(H\le32n(n-1)k^{-n}\). On the positive end alone the graph \(x=2\sqrt{1-f(s^2)}\) projects onto the entire \((n-1)\)-ball of radius \(1/k\), and the graph area element dominates projected volume. Writing \(\omega=|B_1^{n-1}|\) gives
\[
W_C:=\int_C H^{-1}\,d\sigma\ge\frac{k\omega}{32n(n-1)}.
\]
For \(n=2\) this projection is an interval of length \(2/k\) and there is one tangent direction. The same estimate applies.

On \(s>r\) use \((1-r^2)^{-k}\ge1+kr^2\) to get
\[
1-q\le n(1-r^2)^k\le\frac{n}{1+kr^2}<\frac12.
\]
In fact \(kr^2\ge(16384/1600)n^2\). The Hessian is at least \(I/2\) there. On the level, \(x^2/4\le1-s^2\) and \(q\le1\), so \(|\nabla F|^2\le1+3s^2\le4\). This gives \(H\ge(n-1)/4\) even at the equator, where the end graph coordinates cease to apply.

At any support point \(P\), \(0\le\xi\le4\) on the closure since \(E\subset B_2\). The function \(\xi(4-\xi)/2\) is nonnegative there and has negative Laplacian one. Global comparison and the inward difference quotient give \(g\le2\).

For each coordinate direction the integral of \(|\nu_i|\) is twice the volume of the orthogonal projection. Indeed almost every line over the interior of that projection meets the convex boundary in two endpoints, with projection Jacobian \(|\nu_i|\). The axial projection of \(E\) has volume \(\omega\), and each other coordinate projection has volume \(2\omega\). Since \(\sum_i|\nu_i|\ge1\), this gives \(|\partial\Omega|\le4n\omega\). In particular
\[
W_{\partial\Omega\setminus C}\le\frac{16n\omega}{n-1},
\qquad
\frac{W_C}{W_{\partial\Omega\setminus C}}\ge\frac{k}{512n^2}\ge32n^2.
\]
This also verifies the abstract’s description of where most of the first-variation weight lies.

### 2.5. Final sign and quantifiers

**PROVED — CORRECT, lines 126–134, 182.** On \(C\) the integrand factor \(g^2-L\) is below \(-1/(4n^2)\). Elsewhere it is at most \(4\). Therefore
\[
\begin{aligned}
A^{1+2/n}J'(0)
&\le-\frac{k\omega}{128n^3(n-1)}+\frac{64n\omega}{n-1}\\
&\le-\frac{64n\omega}{n-1}<0.
\end{aligned}
\]
The last step uses precisely \(k\ge 16384n^4\). Oddness ensures the global Hessian statement. The proof needs no estimate uniform in \(k\) on the lifetime of the flow. The definition of the negative right derivative implies \(J(t)<J(0)\) for all sufficiently small \(t>0\), and strict convexity persists on a possibly shorter interval. Dilation multiplies \(T\) and \(A^{1+2/n}\) by the same factor, so volume rescaling preserves the conclusion.

**PROVED — Complete planar example.** Take \(n=2\), \(k=262145\), \(\delta=262145^{-2}\), and
\[
\Omega=\left\{(x,y):
\frac{x^2}{4}+y^2+(1-\delta)
\left(\frac{2(1-y^2)^{k+1}}{k+1}
-\frac{(1-y^2)^{2k+1}}{2k+1}\right)<1
\right\}.
\]
This follows by integrating \(1-q\) explicitly. The preceding estimates give \(A^2J'(0)\le-256\) since \(\omega=2\). For a concrete example in every higher dimension take \(k=16384n^4+1\) and use
\[
f(t)=t+(1-k^{-n})\sum_{j=1}^{n}
(-1)^{j+1}\binom nj\frac{(1-t)^{kj+1}}{kj+1}.
\]
Expanding \(1-q\) and integrating gives this expression for every real \(t\), so the same proof applies to the global polynomial.

## 3. Controls and numerical evidence

### 3.1. Ellipses

**PROVED — CORRECT, lines 138–145 and `programs/bounds.py` lines 18–40.** For \(a,b>0\), let \(D=a^2+b^2\), \(P=a^2b^2\). The solution is
\[
u=\frac{P}{2D}\left(1-\frac{x^2}{a^2}-\frac{y^2}{b^2}\right).
\]
Rescaling to the disk gives \(T/A=P/(4D)\). At \((a\cos t,b\sin t)\) the speed \(v\) satisfies \(v^2=a^2\sin^2t+b^2\cos^2t\), and differentiation gives \(g=abv/D\). Curvature is \(ab/v^3\). With angular averages denoted by brackets, expanding gives
\[
\langle v^4\rangle=\frac{3D^2-4P}{8},\qquad
\langle v^6\rangle=\frac{5D^3-12DP}{16}.
\]
The moments follow by integrating even powers of sine and cosine, or by taking the constant Fourier coefficient. Hence
\[
R=\frac{4\langle v^6\rangle}{D\langle v^4\rangle}
=2+\frac{4(a^2-b^2)^2}{3a^4+2a^2b^2+3b^4}.
\]
The derivative has the sign of \(R-2\). It vanishes on disks and is positive on all other ellipses. For \((2,1)\), \(R=154/59\) and \(J'(0)=9/(40\pi)\).

### 3.2. Boundary integral and quadrature

**PROVED — CORRECT, lines 157–165 and `programs/ovals.py` lines 8–66, for the identities used in the numerical method.** For \(P\in\partial\Omega\) delete \(B_h(P)\). On the remainder \(\ell=\log|Y-P|\) is harmonic. Green’s identity with \(-\Delta u=1\) gives \(\int_\Omega\ell=\int_{\partial\Omega}g\ell\) in the limit. On the deleted circular arc, \(u=O(h)\), \(\nabla u=O(1)\), \(|\nabla\ell|=1/h\) and the length is \(O(h)\). The two error terms are \(O(h)\) and \(O(h|\log h|)\). The vector field \((Y-P)(\ell-1/2)/2\) has divergence \(\ell\) in two dimensions, and its deleted-arc integral tends to zero. This proves both equalities. Integration of the PDE gives \(\int g\,d\sigma=A\), while dilation with velocity \(Y\cdot\nu\) gives \(4T=\int(Y\cdot\nu)g^2\,d\sigma\).

For \(s=\sin t,\ c=\cos t\), set
\[
b^2=\varepsilon+(1-\varepsilon)\sum_{j=0}^{p-1}s^{2j},\quad
m=\varepsilon+p(1-\varepsilon)s^{2p-2},\quad
e=\varepsilon+p(2p-1)(1-\varepsilon)s^{2p-2}.
\]
The equation of the oval gives \(x=acb,\ y=s\), and differentiation gives \(x'=-asm/b,\ y'=c\). This extends through \(c=0\) by continuity. For \(F=x^2/a^2+\varepsilon y^2+(1-\varepsilon)y^{2p}\), one has
\[
|\nabla F|=2bv/a,\qquad v^2=c^2+a^2s^2m^2/b^2.
\]
Evaluating \(D^2F\) on the unit tangent and dividing by \(|\nabla F|\) yields
\[
\frac{d\sigma}{H}=
\frac{v^4b^3}{a(c^2b^2 e+s^2m^2)}\,dt.
\]
This agrees with the code, including the small positive curvature at \(s=0\).

The Fourier expansion follows by taking the real part of \(-\sum_{j\ge1}\rho^je^{ij t}/j\) and letting \(\rho\uparrow1\). It gives coefficients \(-1/(2|j|)\) for nonzero modes and zero mean. The smooth logarithmic remainder has diagonal value \(\log v\). The program’s last matrix row imposes the total flux after multiplying by \(N/(2\pi)\). The free constant absorbs the disk’s zero Fourier mode, and the exact solution has constant zero. Reflection symmetry gives a cosine series in \(2t\) for \(g^2\), with half weights at the constant and Nyquist modes on the three stated meshes. Finally, writing \(W=\int d\sigma/H\), the code uses \(J'=(R-2)TW/A^3\), as required.

### 3.3. Independent numerical check

**COMPUTED — CORRECT, lines 147–155, `programs/ovals.py` lines 69–86 and `output/ovals.txt` lines 1–16.** I solved the Dirichlet problem independently using exterior logarithmic point sources. With \(Z=x+iy\), the approximation was
\[
u_m(Z)=-|Z|^2/4+c_0+\sum_{j=1}^m c_j
\sum_{W\in\{w_j,-w_j,\overline w_j,-\overline w_j\}}\log|Z-W|.
\]
I used \(m=48,96,160\) midpoint angles on the first quadrant, placed each \(w_j\) at distance \(0.36\) along the outward normal, and fitted the zero boundary data by least squares with relative singular-value cutoff \(10^{-14}\). The sources lie outside by convexity. I evaluated \(g\) by analytic normal differentiation, used 4,096 midpoint angles per quadrant for the boundary checks and ordinary integrals, and used adaptive quadrature for both inverse-curvature integrals.

For an independent torsion calculation, take \(v=|Y|^2/4\), so \(\Delta v=1\). Green’s identity gives \(\int_{\partial\Omega}vg=T+\int_\Omega v\). Since \(\mathop{\mathrm{div}}\nolimits(|Y|^2Y)=4|Y|^2\) in the plane, this yields
\[
T=\frac14\int_{\partial\Omega}|Y|^2
\left(g-\frac{Y\cdot\nu}{4}\right)d\sigma.
\]
The following values are from \(m=160\).

| \(a\) | \(p\) | \(\varepsilon\) | \(A\) | \(T\) | \(R\) | \(J'(0)\) |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2 | 1 | 3.141592654 | 0.392699082 | 2.000000000 | 0.000000000 |
| 2 | 2 | 1 | 6.283185307 | 1.256637061 | 2.610169492 | 0.071619724 |
| 2 | 2 | \(10^{-5}\) | 6.992146996 | 1.514936082 | 1.873230269 | −0.247264608 |
| 2.5 | 2 | \(10^{-6}\) | 8.740191037 | 2.040785003 | 1.612089238 | −1.295875727 |
| 2.5 | 3 | \(10^{-4}\) | 9.107329920 | 2.183009903 | 1.914565638 | −0.246645241 |

At \(m=96,160\) the largest sampled absolute boundary residual was below \(2\times10^{-14}\), and the largest absolute flux-balance discrepancy was below \(5\times10^{-13}\). Both resolutions agree with the draft to six decimals in all four output columns. These are floating-point diagnostics.

### 3.4. Finite checks and reproducibility

**COMPUTED — CORRECT, `programs/bounds.py` lines 5–16, 27–40, `output/bounds.txt` lines 1–3, and `run_checks.sh` lines 1–14.** I ran the supplied checker on a copy in the working folder. All seven SHA-256 entries passed, both regenerated outputs matched byte for byte, and the checker exited successfully.

My independent rational calculation tested \(n=2,\ldots,100,1000,10^6\) with \(k=16384n^4+1\). It checked the inclusion margin, outer curvature condition, torsion lower estimate, squared cap comparison, flux deficit and final domination. I also computed all 144 integer axis pairs \(1\le a,b\le12\) using the mixed moments
\[
\left\langle\sin^{2j}t\cos^{2l}t\right\rangle
=\frac{\binom{2j}{j}\binom{2l}{l}}{4^{j+l}\binom{j+l}{j}}.
\]
The rational comparisons passed. The analytic argument covers all dimensions and admissible odd \(k\) without extrapolating the finite tests.

**PROVED — CORRECT, `programs/bounds.py` lines 30–32.** The two undersized controls test different failures. For \(k=1\), \(n/(k+1)>r^2\). For \(k=1600n^3+1\), the inclusion condition holds, but even dropping the squared cap term and replacing the threshold by \(1/(nS)\) gives a negative-contribution magnitude at most \(k/[32n^2S(n-1)]\). To beat \(64n/(n-1)\) would require \(k>2048n^3S\), impossible since \(S\ge5/4\). Rejection is therefore consistent with the stated purpose of the controls.

## 4. Scope of the cited comparisons

**PROVED — CORRECT, lines 171–173.** Section 5.2 of the geometric-flows reference evolves an immersed manifold with its induced metric. The torsion problem in the draft is posed in the enclosed Euclidean domain. The Minkowski-flow reference uses Gauss curvature with an inverse squared state-gradient factor in its speed. Both distinctions in the draft are accurate. [Geometric flows, §5.2](https://arxiv.org/pdf/2411.17435#page=16) · [Smooth Minkowski flows for torsional rigidity, pp. 2–3](https://arxiv.org/pdf/2612.39229#page=3)

## 5. What failed and what I did not check

**COMPUTED.** An initial implementation of my independent solver emitted floating-point warnings during matrix products. I replaced those products with explicit sums and `einsum` contractions and reran all 15 cases with warnings treated as errors. The run passed and reproduced the displayed results. I found no failed inequality, missing boundary case or mismatched saved output in the release.

**OPEN.** I did not certify numerical error bounds for the three nonelliptical ovals, simulate positive-time evolution, or test other numerical families. I checked the cited statements and the portions of the references used above. I did not audit their remaining proofs, reconstruct the preliminary cutoff argument, or verify the historical search and access log in lines 169 and 173.
