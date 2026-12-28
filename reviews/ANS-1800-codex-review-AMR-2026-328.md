# Independent referee report on *Localized magnetic fields and the sharp half-flux threshold*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-328](../papers/localized-magnetic-flux/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer reproduced both outputs and independently tested 475 flux values and the two differential identities. The overlap reviewer checked the source comparison, the flux-one example and the separation constants. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict, supplied where absent. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `a5ebd73bc4bf9d4d5e0e3a0b30a9b7330fcbe185d826bad2c292b39044dbec68`.

CORRECT

**PROVED — CORRECT overall.** The three theorems hold under the two-area formulation. The comparison includes \(|\Phi|=1/2\), with uniqueness up to common translation for \(0<|\Phi|\le 1/2\). The flux-one ellipse reverses the inequality strictly. For every \(|\Phi|>1/2\) with \(\mathop{\mathrm{dist}}\nolimits(\Phi,\mathbb Z)<1/2\), the smooth construction gives the stated positive gap. I found no mathematical gap requiring repair.

**PROVED — CORRECT scope.** The counterexamples answer the formulation citing only (1.3). If the source's earlier disk restriction (1.4) is carried into the conjecture, the counterexamples fall outside that restriction. The paper makes this distinction at lines 26 and 273. At zero flux every admissible pair gives equality.

**COMPUTED — CORRECT.** Both released programs reproduced their saved outputs byte for byte. Independent rational checks reproduced the separation constants, tested the flux construction at 475 parameter values, and checked the two main differential identities with different inputs and controls. The proofs below are analytic.

**OPEN.** The paper leaves the comparison at \(|\Phi|=3/2,5/2,\ldots\), the general large-flux problem for circular patches, and the optimal interval for each fixed area ratio unresolved.

Line references below are to `paper.md`, version 1, unless a program is named.

## 1. Source, operator and abstract

### PROVED — CORRECT, lines 9–26 and 273

I checked the source's mathematical setup on p. 1, including the overline in \(\overline\omega\subset\Omega\) in the rendered PDF. The domains are bounded and simply connected with \(C^1\) boundaries. On p. 2, (1.3) fixes each area separately, and (1.4) imposes a disk-shaped patch. On p. 3 the localized problem takes the infimum over the full \(H^1(\Omega)\), with field intensity \(2\pi\Phi/|\omega|\) on the patch. The earlier mixed-boundary problem (1.1) uses a different domain and form. Theorem 1.1 and Corollary 1.4 include (1.4) explicitly. Conjecture 1.5 cites (1.3) alone, followed by the suggested equality characterization. The qualification at line 26 accurately records the interpretive issue. [Ghosh and Kachmar, §1, pp. 1–3](https://arxiv.org/pdf/2505.08595#page=3)

For \(B\) extended by zero, the convolution of \(B\) with \((2\pi)^{-1}\log|z|\) has Laplacian \(B\). Its rotated gradient is bounded on the bounded domain by local integrability of \(1/|z|\), and continuous by local translation continuity of the kernel in \(L^1\). Interior Poisson regularity gives the stated local Sobolev regularity. If \(A'=A+\nabla\psi\), then
\[
(-i\nabla-A')(e^{i\psi}u)=e^{i\psi}(-i\nabla-A)u.
\]
For bounded gauges the gradient of the primitive is bounded, so this identity transfers the entire form domain. Simple connectivity supplies the primitive. Complex conjugation changes \(A\) to \(-A\), justifying the extension to negative flux despite the source's positive-intensity convention. At zero flux one can use \(A=0\) and a constant trial.

The abstract correctly limits uniqueness to nonzero small flux and sharpness to an interval valid uniformly over the areas. I read “All counterexamples use noncircular patches” at line 11 as referring to the examples in this paper. For absolute clarity, “All counterexamples constructed here use noncircular patches” would remove the possible universal reading.

The attribution at lines 89 and 267 is consistent with the uniform-field paper's level-set trial functions and one-dimensional comparison. The variable overlap in this manuscript requires the separate estimate on \(q\) below. [Colbois, Léna, Provenzano and Savo, §§2–3](https://arxiv.org/pdf/2403.11336#page=8)

## 2. Circular estimate and flux-one example

### PROVED — CORRECT, lines 36–51

Work in the bounded logarithmic gauge. Stokes' formula gives
\[
\frac1{2\pi}\int_0^{2\pi}rA_\theta(r,\theta)\,d\theta
=\frac1{2\pi}\int_{D_r}B=P(r).
\]
One can mollify the potential locally, using continuity for convergence on the circle and local \(L^1\) convergence of the curls for convergence on the disk. A periodic primitive of \(rA_\theta-P\) removes the oscillatory part by a phase. Fourier expansion then bounds the angular energy on that circle below by \(W(r)v(r)^2\) with normalized angular measure.

For the radial term, multiply \(u\) along each ray by \(\exp(-i\int_{r_0}^r A_r\,d\rho)\). The norm in angular \(L^2\) is unchanged, and the norm of its derivative bounds \(|v'|\) almost everywhere, including at zeros of the norm. The two estimates concern separate terms of the original energy and can be added. With \(\int_0^1 rv^2\,dr=1\),
\[
Q=\frac{Q_A[u]}{2\pi}\ge
\int_0^1\left(r|v'|^2+\frac{Wv^2}{r}\right)dr .
\]
Here \(Q\) is the Rayleigh quotient. Smooth approximation on the disk in a bounded gauge suffices. In particular, the endpoint integrations below can first be performed with bounded \(v\) at zero.

### PROVED — CORRECT, Theorem 1, lines 28–33 and 53–61

Set \(a=2^{-4097}\), \(b=4a^2/3\). The ellipse has semiaxes \(3/4,b\), lies compactly in \(D\), and has area \(3\pi b/4=\pi a^2\). Both rectangle groups have area \(b/4\). At the most distant corner the ellipse expression is at most
\[
(5/6)^2+1/4=17/18<1.
\]
The inner group lies in \(D_{1/4}\) since \((1/8)^2+(1/16)^2<1/16\). The outer group misses \(D_{1/2}\). Each occupies a fraction \(1/(3\pi)>1/12\) of the patch. Thus on \(1/4\le r\le1/2\) both \(P\) and \(1-P\) exceed \(1/12\), giving \(W/r^2\ge1/36\).

By weighted Cauchy–Schwarz,
\[
v(r)^2\le 2v(s)^2+2|\log(r/s)|Q .
\]
Integration in \(r\,dr\) gives \(1\le v(s)^2+5Q/2\), since \(2\int_0^1r|\log r|\,dr=1/2\) and \(|\log s|\le\log4<2\). The annular measure in \(s\,ds\) is \(3/32\), and the annular mass is at most \(36Q\). Consequently
\[
1\le(384+5/2)Q,\qquad \lambda(1,D,\omega)\ge 2/773.
\]

For the equal-area disk the phase \(e^{i\theta}\) cancels the exterior angular potential. Use the radial factor zero on \([0,a]\), \(\log(r/a)/\log(1/(2a))\) on \([a,1/2]\), and one thereafter. It is continuous across both joins and vanishes near the origin. Its energy divided by \(2\pi\) is \(1/(4096\log2)\), and its similarly normalized mass is at least \(3/8\). Since \(\log2>1/2\),
\[
\lambda(1,D,D_a)<1/768<2/773.
\]
This is a complete strict example at one fixed pair of areas.

## 3. Small-flux comparison and rigidity

### PROVED — CORRECT, radial estimate, lines 91–118

Let \(0<\phi\le1/2\) and \(\alpha(r)=\phi\min(r^2/a^2,1)\). For every integer \(m\),
\[
(m-\alpha)^2-\alpha^2=m^2-2m\alpha\ge0 .
\]
At \(\phi=1/2\) a tie in the exterior is harmless. Each mode profile has finite radial derivative energy and mass, and the zero-mode potential \(\alpha^2/r^2\) is bounded. Thus the zero mode realizes the infimum. Compactness gives a nonnegative minimizer \(f\). Positivity follows from the interior strong maximum principle and uniqueness for the ODE at \(R\). Zero energy would force a constant annihilated by a potential positive almost everywhere, so \(\Lambda>0\).

From \((rf')'=(\alpha^2/r-\Lambda r)f\), regularity at zero gives \(rf'=-\Lambda f(0)r^2/2+o(r^2)\). Hence \(F=rf'/f\) satisfies
\[
rF'=\alpha^2-F^2-\Lambda r^2,\quad F(R)=0,\quad
F=-\Lambda r^2/2+o(r^2).
\]
The constant trial gives \(\Lambda R^2\le2\phi^2(1/4+L)\), \(L=\log(R/a)\). In particular
\[
\frac{\Lambda a^2}{2\phi}\le\phi(1/4+L)e^{-2L}\le\phi/2.
\]
On \(r\le a\) let \(Y=-\Lambda r^2/2\). Then \(|Y|\le(\phi/2)\alpha\) and
\[
r(F-Y)'+(F+Y)(F-Y)=\alpha^2-Y^2\ge0 .
\]
The coefficient \((F+Y)/r\) is integrable at zero. Integrating with a positive integrating factor yields \(F\ge Y\). On \([a,R]\) every interior stationary point of \(F\) in \(\log r\) has second derivative \(-2\Lambda r^2<0\), so the minimum occurs at an endpoint. This proves \(k=F/\alpha\ge-\phi/2\).

On any component where \(k>0\), the left endpoint has \(k=0\) because the limit at zero is strictly negative. Up to a potential first crossing of one,
\[
\frac{d}{dr}\mathop{\mathrm{arctanh}}\nolimits k\le\alpha/r .
\]
The integral is at most \(T=\phi(1/2+\log(R/a))<\infty\), excluding a crossing. The estimates join continuously at \(a\), proving \(|k|\le K=\max(\phi/2,\tanh T)<1\).

### PROVED — CORRECT, distribution of the stream function, lines 121–146

For the Dirichlet solution of \(-\Delta h=B\), boundary continuity follows from the exterior cone condition and bounded right-hand side. Positivity follows by the strong maximum principle. The exterior of the closed patch in \(\Omega\) is connected by the Jordan boundary and compact containment assumptions. On this exterior \(h\) is harmonic and nonconstant. In the patch it is analytic with nonzero Laplacian. On either piece at least one first derivative is a nontrivial analytic function, so the common zero set of the derivatives is null. The \(C^1\) interface is null too.

This rules out loss of area in coarea at critical points. For \(0\le s<t\le M\), the area of the band is the integral over levels between \(s,t\) of \(1/|\nabla h|\) off the critical set. Each level has area zero by the same regularity and critical-set argument. Thus \(x=|\{h>t\}|/\pi\) is absolutely continuous with endpoints \(R^2,0\), and \(\pi w=\int_{h=t}|\nabla h|^{-1}\,d\ell\) almost everywhere. Each intermediate band contains a nonempty open set.

Testing with the truncated ramp at height \(t\) gives \(\int_{h=t}|\nabla h|\,d\ell=2\pi q\) almost everywhere. For these levels the perimeter is bounded by the length of the level, and the positive superlevels are compactly contained. Consequently
\[
q\le \phi\min(x/a^2,1)=\alpha,\qquad
4\pi^2x\le {\rm Per}(U_t)^2\le2\pi^2qw .
\]
In particular \(\alpha w/(2x)\ge1\). Substitution in the absolutely continuous area coordinate gives \(M\le T\). For the apparent singularity at \(x=0\), both \(\alpha/(2x)\) and \(\alpha^2/(2x)\) are bounded near zero. The radial disk solution has derivative \(-\alpha/r\), so
\[
E=2\pi\int_0^M q\,dt,\qquad
E_*=2\pi\int_0^M\frac{\alpha^2w}{2x}\,dt.
\]

### PROVED — CORRECT, trial and signed deficit, lines 148–167

The stream gauge \(A_h=(h_y,-h_x)\) has curl \(B\). Its difference from a bounded gauge has local primitives, which simple connectivity makes single-valued up to a constant. Truncating that primitive and applying Poincaré with a fixed interior-ball mean gives a uniform \(L^2\) bound, since the mean absolute value on that ball is bounded by the local \(L^1\) norm. Fatou's lemma gives a global \(H^1\) primitive. The exponential phase therefore transfers the bounded \(H^1\) trial \(V(h)\) to the original form domain.

Write \(F,k,\alpha\) at \(\sqrt{x(t)}\). The choice \(V'/V=-k\) gives
\[
N=\pi\int_0^M wV^2\,dt,\qquad
Q_{A_h}[V(h)]=2\pi\int_0^M(1+k^2)qV^2\,dt.
\]
The radial Riccati equation gives \(2F_x=(\alpha^2-F^2)/x-\Lambda\), which stays bounded at zero. Thus \(F(\sqrt{x(t)})\) is absolutely continuous and vanishes at both endpoints. In \(\Lambda N/(2\pi)\) the derivative term integrates to
\[
\int_0^M V^2\frac{dF}{dt}\,dt=2\int_0^M V^2Fk\,dt.
\]
Subtracting the form gives the integrand after division by \(V^2\)
\[
(1-k^2)\frac{\alpha^2w}{2x}+2\alpha k^2-(1+k^2)q
=(1-k^2)\left(\frac{\alpha^2w}{2x}-q\right)+2k^2(\alpha-q).
\]
This is equivalent to lines 163–164 and is at least \((1-K^2)(\alpha^2w/(2x)-q)\). The sign of the cross term is positive. Since \(\mathop{\mathrm{osc}}\nolimits\log V\le T\), the quotient satisfies
\[
\boxed{\ \Lambda-\lambda\ge
\frac{e^{-2T}(1-K^2)}{\pi R^2}(E_*-E)\ge0.\ }
\]
For the concentric disks \(dt/dr=-\alpha/r\), and \(d\log V(h(r))/dr=F/r=f'/f\). The boundary value \(V(0)=1\) recovers \(f(r)/f(R)\).

### PROVED — CORRECT, displacement and equality, lines 65–87 and 169–179

The disk Green function is
\[
G(z,y)=\frac1{2\pi}\log\frac{|R^2-z\bar y|}{R|z-y|}.
\]
The singular part of the double integral for \(E\) is invariant under common translation of the integration disks. The image term is harmonic separately in each variable throughout the disks since \(|z\bar y|<R^2\). Applying the area mean property twice and using \(\int B=2\pi\phi\) gives
\[
E_*-E=2\pi\phi^2\log\frac1{1-d^2/R^2}.
\]
Thus
\[
\Lambda-\lambda\ge
\frac{2\phi^2e^{-2T}(1-K^2)}{R^2}\log\frac1{1-d^2/R^2}
\ge\frac{2\phi^2d^2e^{-2T}(1-K^2)}{R^4}.
\]
At \(d=0\) both sides vanish. At fixed area ratio \(T\) and \(K\) are nondecreasing in \(\phi\), proving the claimed uniform lower bound on the factored coefficient.

For equality of eigenvalues the two nonnegative terms in lines 163–164 vanish almost everywhere, since \(V>0,\alpha>0\) at interior levels and \(K<1\). Hence \(q=\alpha\) and \(\alpha w=2x\). The perimeter inequalities are equalities, giving disks modulo null sets at almost all levels. For a decreasing sequence of such levels tending to zero, the disks are nested modulo null sets. If an inner disk of radius \(r\) and an outer disk of radius \(s\) have center distance exceeding \(s-r\), an open portion of the inner disk lies outside the outer one. Thus their center distance is at most \(s-r\). The centers converge and the union agrees almost everywhere with a disk of radius \(R\).

There is a unique \(t_a\) with \(x(t_a)=a^2\). For good levels above \(t_a\), equality \(q=\alpha\) puts the superlevel inside the patch modulo null sets. Taking levels down to \(t_a\) gives a disk of area \(\pi a^2\) agreeing with the patch almost everywhere. For either domain, an interior point of one set outside the other would give positive area difference, using exterior density at a boundary point. Hence both identifications are exact. The displacement formula forces coincident centers for \(\phi>0\), and translation preserves equality.

## 4. Counterexamples beyond half flux

### PROVED — CORRECT, annular lower bound, lines 191–218

The function \(z\cot z\) decreases from one to zero on \((0,\pi/2)\) since \(\sin z\cos z<z\). Its value at \(\pi/4\) exceeds \(1/2\). Hence the root satisfies \(\pi/4<\kappa<\pi/2\) and \(\mu=\kappa^2<5/2\). For \(f_0=r^{-1/2}\sin(\kappa r)\), differentiation gives the stated equation and \(H=rf_0'/f_0\in[0,1/2]\), \(H(1)=0\).

With \(g=(r-\varepsilon)_+/(r+\varepsilon)\), \(J=gH\), one has for \(r>\varepsilon\)
\[
\tfrac14-J^2-rJ'=g\mu r^2+(1-g)(\tfrac12-H)(\tfrac12-gH).
\]
This follows by substituting \(rg'=(1-g^2)/2\) and \(rH'=1/4-H^2-\mu r^2\). The function \(J\) is continuous at \(\varepsilon\), zero below it, and zero at one. Expanding the square and integrating by parts therefore gives
\[
Q\ge\int_0^1\left(\frac{W-J^2}{r}-J'\right)v^2\,dr .
\]
Below \(\varepsilon\) the contribution is nonnegative. On the middle interval the nearest-integer distance is at least \(1/2-\varepsilon\), and on the last interval \(W\ge0\). The bound \(1-g\le2\varepsilon/r\) also holds below \(\varepsilon\). The resulting loss from \(\mu\) is at most
\[
2\mu\varepsilon\int_0^1 v^2\,dr+
\varepsilon\int_\varepsilon^{1-\varepsilon}\frac{v^2}{r}\,dr+
\frac14\int_{1-\varepsilon}^1\frac{v^2}{r}\,dr.
\]

If \(Q\ge\mu\) the conclusion already holds. Otherwise \(\int r|vv'|\le\sqrt Q\) by normalization. Integration of \((r^2v^2)'\) and \((rv^2)'\) gives \(v(1)^2\le2+2\sqrt Q\), \(\int v^2\,dr\le2+4\sqrt Q<10\), and \(rv(r)^2\le2+4\sqrt Q<14\). On the middle interval \(W\ge(7/16)^2\), and on the last interval \(r^{-2}\le4\). The loss is at most \((50+640/49+14)\varepsilon<100\varepsilon\). This verifies the lower bound even when the enclosed flux is uncontrolled at both ends.

### PROVED — CORRECT, comparison disk, lines 220–230

Take a nearest integer \(m\) to \(\phi\). The trial \(e^{im\theta}\chi f_0\) vanishes through \(a\), rises with the linear cutoff on \([a,2a]\), and has cutoff one thereafter. On its support the angular numerator is \(\delta^2\). Testing the equation for \(f_0\) with \(\chi^2f_0\) cancels the mixed derivative terms. The remaining numerator relative to \(\mu\), divided by \(2\pi\), is
\[
\int_0^1rf_0^2|\chi'|^2\,dr
-\gamma\int_0^1\chi^2 f_0^2\,\frac{dr}{r}.
\]
The first integral is bounded by \(\kappa^2 a^{-2}\int_a^{2a}r^2\,dr=7\kappa^2a/3<10a\). On \([1/2,1]\), \(\chi=1\) and \(\sin(\kappa r)\ge r\sin\kappa\ge r/2\), giving at least \(1/8\) for the second integral before multiplication by \(\gamma\). With \(a\le\gamma/4096\) the difference is below \(-\gamma/16\). The normalized mass lies in \((0,1]\), so division preserves the required upper bound \(\Lambda\le\mu-\gamma/16\).

### PROVED — CORRECT, smooth example and quantifiers, lines 183–189 and 233–258

For each allowed \(\phi>1/2\) set
\[
\delta=\mathop{\mathrm{dist}}\nolimits(\phi,\mathbb Z),\quad
\gamma=\tfrac14-\delta^2,\quad \varepsilon=\gamma/4096,\quad
l=\varepsilon^2/8,\quad p=1/(2\phi).
\]
Let \(\beta(t)=\exp(1-1/(4t(1-t)))\) for \(0<t<1\), zero elsewhere. In the coordinates \(s=r^2,\ -\pi<\theta<\pi\), take \(l<s<1-l\) and
\[
|\theta|<
\frac{l\varepsilon}{8\phi}\sqrt{(s-l)(1-l-s)}
+p\beta((s-2l)/l)+(1-p)\beta((1-s-2l)/l).
\]
The two bumps are supported in \([2l,3l]\) and \([1-3l,1-2l]\). Their weights lie strictly between zero and one. The width is positive and below \(2<\pi\). Near the ends the boundary satisfies the equation of an ellipse in \((s,\theta)\), with nonzero gradient there. The bumps are flat at their endpoints. The coordinate map is smooth and injective on a neighborhood of the closure, which stays away from the origin, the angular cut and the unit circle. Contracting each angular fiber onto its midpoint and then contracting the resulting interval proves simple connectivity.

With area element \(ds\,d\theta/2\), let \(I=\int_0^1\beta\). On \([1/4,3/4]\), \(\beta\ge e^{-1/3}\ge2/3\), so \(1/3\le I\le1\). The base area is
\[
B_0=\frac{l\varepsilon}{8\phi}\frac{\pi(1-2l)^2}{8}
<\frac{l\varepsilon}{16\phi}.
\]
Thus \(\pi a^2=lI+B_0<2l\), so \(a<\varepsilon\). In particular the patch cannot be a disk of radius \(a\), since its positive-axis radial span \(\sqrt{1-l}-\sqrt l\) exceeds \(2\varepsilon\).

For \(\varepsilon\le r\le1-\varepsilon\), the strict inequalities \(3l<\varepsilon^2\) and \(1-3l>(1-\varepsilon)^2\) put exactly the first bump inside. With \(0\le B_r\le B_0\),
\[
\left|P(r)-\tfrac12\right|
=\frac{|\phi B_r-B_0/2|}{lI+B_0}
\le\frac{\phi B_0}{lI}<\frac{3\varepsilon}{16}.
\]
The inequality uses \(\phi>1/2\) and remains valid for arbitrarily large \(\phi\). Combining the two Rayleigh bounds gives
\[
\lambda-\Lambda\ge\gamma/16-100\varepsilon
=39\gamma/1024>0.
\]
At \(3/4\), \(\delta=1/4\), \(\gamma=3/16\), and the gap is at least \(117/16384\). Negative flux follows by conjugation. For every interval extending past \(1/2\) there is a flux in that extension with positive \(\gamma\). The construction chooses the area ratio as a function of the flux. This proves exactly the universal sharpness asserted in the abstract.

## 5. Reproducibility and independent checks

### COMPUTED — CORRECT, lines 262–265 and released files

All seven entries in `SHA256SUMS` verified. I ran the programs sequentially with Python bytecode writing disabled and compared captured standard output with the saved bytes. `bounds.txt` matched in all 256 bytes and `identities.txt` in all 211 bytes.

- **CORRECT — `programs/bounds.py`, lines 10–53 and 65–89.** The 32 small-flux cases test \(m=-9,\ldots,9\). Of 480 grid points above \(1/2\), seven have zero half-integer margin, leaving 473. The finite nearest-integer search covers the grid through flux eight. The controls rejected the larger radius, protruding rectangle, smaller scale, reversed fractions and zero margin. At \(33/64\) the difference of the mode-one and mode-zero angular numerators at the edge is \(-1/32\).
- **CORRECT — `programs/identities.py`, lines 7–78.** The counts are \(5^5\cdot2\cdot3=18{,}750\) and \(5^4=625\). The first test differentiates the radial quotient, and the second differentiates the cotangent expression. The monomial integration agrees with the disk mean for orders 1–14 at the stated two centers and two radii. Both unequal-axis controls fail at order two as expected. For a centered ellipse with semiaxes \(a,b\), the quadratic complex moment is \((a^2-b^2)/4\), explaining the failure.

### COMPUTED — Independent checks

I wrote and ran `review.py` using exact fractions. It returned the ellipse lower bound \(2/773\), disk upper bound \(1/768\), and trace-loss coefficient \(3776/49<100\). I tested the 473 admissible grid fluxes and two additional values \(1/2+2^{-100}\) and \(10^{50}+1/3\), using the nearest integer by exact rounding. For each I varied \(I\) over \(1/3,1\), the base area over zero and its upper bound using \(\pi<22/7\), and the enclosed fraction of the base over zero and one.

I also checked 198 local evaluations of the energy identity with \(x=(1-t)^2\), \(F=x(1-x)/8\), \(t=j/100\) for \(1\le j\le99\), and \(\alpha=1/2,x/2\). Reversing the prescribed sign of \(V'\) failed at all 198. The square completion passed 2,112 combinations of \(r=i/64\), \(1\le i\le64\), and \(H=j/64\), \(0\le j\le32\), with \(\varepsilon=1/128,\ \mu=17/12\). These are algebraic evaluations with freely specified local data.

A separate constant-Fourier-coefficient calculation checked 96 disk moments of orders 1–24 at two real centers and two radii, with four unequal-axis controls. I checked 8,256 mode comparisons at the endpoints \(0,j/64\) for \(1\le j\le32\), \(-64\le m\le64\). The proof for all modes and intermediate values follows from \(m^2-2m\alpha\ge0\).

## What failed and what I did not check

**PROVED — Limits of the arguments.** The pointwise mode ordering fails at the outer edge for \(\phi=33/64\). This alone gives no eigenvalue ordering. At the excluded higher half-integers, \(\gamma=0\) makes the proposed \(\varepsilon\) zero and the positive-gap construction degenerates. The zero-flux uniqueness suggestion also fails, since the constant trial in the zero gauge gives zero for every admissible pair.

**COMPUTED — Execution limits.** The web PDF screenshot request failed. I verified the containment bar by rendering the available source PDF locally. I ran the checksum and output comparisons directly because the supplied shell wrapper creates temporary files in the read-only release directory. I did not execute that wrapper in place.

**OPEN — Unchecked matters.** I did not verify the search history at lines 269–271, the journal version, or the source authors' intended scope beyond the wording of §1. I did not compute spectra numerically, formally verify the proofs, or independently reprove the standard elliptic regularity, coarea, compactness and isoperimetric theorems used above.
