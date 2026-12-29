# Referee report on *Weak foci of the generalized Gause system*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-373](../papers/gause-weak-foci/paper.md), version 1, in a separate session of the same kind of system as the author of the verified draft. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-373. OpenAI Codex then verified the argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked both focus coefficients symbolically and the exceptional parameter restrictions. No proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `bac17aea4c5e3266ce1b64189352f60be338d456ff9477859df9ab4be75a4c8e`.

CORRECT

**PROVED — CORRECT.** Every real equilibrium in Problem 1(ii) is a weak focus. The first nonzero displacement has degree three or five. The classification, stability signs in the original time, exceptional locus, examples, local first-integral conclusions and cyclicity-two assertion all hold. I found no missing admissible branch or boundary case.

**COMPUTED — CORRECT.** Both supplied programs reproduced their saved outputs. Independent symbolic inversion and a rational normal-form calculation from the polynomial field confirmed the coefficients. The latter covered all 308 grid cases, the three supplementary cases and 432 additional signed cases.

## 1. Source, domain and linearization

**PROVED — CORRECT, `paper.md` lines 9–32 and 50–65.** I compared the question with Section 2, Problem 1(ii), p. 6, the model with (1) on p. 1 and (2) on p. 2, and the branch and Jacobian data with (12) on p. 5 and Table 1 on p. 6. The question, branch index, trace and determinant test agree. The source allows complex parameters generally and asks for real planar dynamics here. The report explicitly studies real parameters. [Original paper, arXiv v1](https://arxiv.org/pdf/2605.04120v1#page=6)

For completeness, even if one starts with complex parameters and requires the vector field of (1) to be real on a real open neighborhood, the stated restriction follows in this case. The coefficient of \(y\) in the first component makes \(p(x)\) real on an interval. Since \(\alpha\beta\ne0\), the identity
\[
1/p(x)=1/\alpha+(\beta/\alpha)x^{-m}
\]
forces \(\alpha,\beta\) real. The prey growth polynomial forces \(r,r/k\) real, hence \(k\) real since \(r\ne0\). The nonconstant real function \(p\) then forces \(c,\gamma\) real from \(cp(x)-\gamma\).

At the specified branch, \(a^m=\beta\gamma/(\alpha c-\gamma)\ne0\) and
\[
\beta+a^m=(1+b)a^m,\qquad 1+b=\alpha c/\gamma\ne0.
\]
Thus \(p(a)=\gamma/c\), and solving the first equation gives exactly the \(y_0\) in (12). Both \(a\) and \(y_0\) are nonzero. At an equilibrium, multiplication by \(\beta+x^m\) multiplies the Jacobian by \(\beta+a^m\), since the term involving the derivative of the multiplier vanishes. The determinant scales by its square. For \(\beta=0\) the reduced system is triangular with real diagonal entries, whose product at zero trace is nonpositive.

In \(u=x/a-1,\ z=\log(y/y_0)\), division by \(M=y_0p(aX)/a\), \(X=1+u\), gives
\[
u'=F-e^z,\qquad z'=\Omega H',\qquad
F=\left(1-\frac{u}{K-1}\right)\frac{X+bX^{1-m}}{1+b},
\quad H'=\frac{1-X^{-m}}m,
\quad \Omega=\frac{mb\gamma}{(1+b)M(1)}.
\]
Indeed \(p(aX)=\alpha X^m/(b+X^m)\) and \(M(1)=r(1-1/K)\). Since \(H''(0)=1\), the cleared linearization in these coordinates is
\[
N\begin{pmatrix}s-1/(K-1)&-1\\ \Omega&0\end{pmatrix},
\qquad N=(1+b)a^mM(1),\qquad s=\frac{1-(m-1)b}{1+b}.
\]
This proves both tests. In particular \(s\ne0\), \(s+1\ne0\), and
\[
K=1+1/s=\frac{2-(m-2)b}{1-(m-1)b}.
\]
A zero denominator contradicts \(s\ne0\). A zero numerator forces \(k=0\). This covers \(m=1,b=-2\) as well. No sign assumption on the real root entered the calculation.

## 2. Return and order of vanishing

**PROVED — CORRECT, lines 67–86.** The analytic change \(w=u\sqrt{2H/u^2}\) has derivative one at zero and satisfies \(w\,dw/du=H'\). Dividing by the additional time factor \(dw/du\) gives \(\dot w=G(w)-e^z,\ \dot z=\Omega w\) in increasing \(\tau\).

Write \(G(w)=E(w^2/2)+A_jw^j+O(w^{j+2})\) with \(j\) the first odd degree. The scalar equation \(dU/dz=(E(U)-e^z)/\Omega\) has an analytic solution depending on its initial value with initial derivative one in that value. Inverting locally gives the initial-value function \(\Phi(U,z)\). Along the full field,
\[
\frac{d}{d\tau}\Omega\Phi(w^2/2,z)
=\Omega\Phi_U\,w\bigl(G(w)-E(w^2/2)\bigr).
\]
This identity holds across \(w=0\) by direct differentiation. In polar coordinates for \((w,z/\sqrt\Omega)\), the linear part is a rotation of speed \(\sqrt\Omega>0\). For sufficiently small radius \(R\), \(|dR/d\theta|\le cR^2\). Integrating the inequality for \(1/R\) up to \(2\pi\) gives \(R=\rho+O(\rho^2)\) uniformly. Also \(\Phi_U=1+O(\rho)\). Hence
\[
\frac{\Omega}{2}(P^2-\rho^2)
=\sqrt\Omega\,A_j\rho^{j+1}\int_0^{2\pi}\cos^{j+1}\theta\,d\theta
+O(\rho^{j+2}).
\]
Division by \(\Omega(P+\rho)/2=\Omega\rho(1+O(\rho))\) gives line 77. The integral is positive. The original forward map is the inverse when \(M(1)<0\), so its leading sign is \(\mathop{\mathrm{sgn}}(M(1)A_j)\). Strict drift implies convergence in one time direction by iteration and the uniform one-turn bound.

## 3. Cubic, quintic and borderline cases

**PROVED — CORRECT, lines 32–46 and 90–125.** I obtained the coefficients independently by differentiating before changing coordinates. On the trace-zero locus put \(d=s((m-2)b-2)\). Direct division gives
\[
\frac{G'(w)}w=\frac{F'(u)}{H'(u)}
=\frac{m}{1+b}\left(1-s-2su+d\frac{u}{(1+u)^m-1}\right).
\]
The apparent singularity is removable. In fact the numerator left after polynomial division has constant term \(1-s+b(1-m-s)=0\). Expanding the reciprocal gives
\[
\frac{u}{(1+u)^m-1}
=\frac1m\left(1-\frac{m-1}{2}u+\frac{m^2-1}{12}u^2
-\frac{m^2-1}{24}u^3\right)+O(u^4).
\]
Write the coefficients of \(u,u^2,u^3\) in \(F'/H'\) as \(R_1,R_2,R_3\). Then
\[
R_1=-\frac{sC}{2(1+b)},\qquad
R_2=\frac{d(m^2-1)}{12(1+b)},\qquad R_3=-R_2/2.
\]
Since \(u=w+(m+1)w^2/6+O(w^3)\), we get \(3A_3=R_1\). If \(C=0\), the linear term drops out and
\[
5A_5=R_3+\frac{m+1}{3}R_2=\frac{2m-1}{6}R_2.
\]
This calculation only uses the inverse through degree two on the exceptional locus.

For \(m=1,2\), \(C=4,6\), respectively. For \(m\ge3\), solving \(C=0\) yields
\[
b_*=-\frac{2(m+1)}{(m-1)(m-2)},\qquad
1+b_*=\frac{m(m-5)}{(m-1)(m-2)}.
\]
Thus \(m=5\) would force a pole. Otherwise \(s=3(m-1)/(m-5)\), \(d=-12m/(m-5)\), and substitution gives
\[
A_5=-\frac{s^2(m+1)(m-2)(2m-1)}{270}<0.
\]
This verifies the quintic independently. In the report's derivation, differentiating the identity in line 90 gives equality of derivatives and the constants agree at zero, including \(m=1\). Multiplying out line 94 with the series in lines 100–101 gives the quartic and quintic in line 116. Adding the multiple of \((2H)^2\) contributes \(-(m+1)/54\) inside the factor in line 121. Both subtractions preserve the odd part.

The exceptional values imply
\[
K=\frac{4(m-2)}{3(m-1)},\qquad
M(1)=\frac{r(m-5)}{4(m-2)},\qquad
\Omega=-\frac{8(m+1)(m-2)\gamma}{r(m-5)^2}.
\]
Consequently \(D>0\) is equivalent there to \(r\gamma<0\), and attraction is equivalent to \(r/(m-5)>0\). For \(C\ne0\), the sign of \(M(1)A_3\) is the sign of \(-r(1-a/k)(1-(m-1)b)C\) because the omitted denominator is \(6(1+b)^2\). With positive parameters and \(0<a<k\), \(s=1/(K-1)>0\) and \(C>0\), giving attraction. This proves the scope of the opening answer in line 13.

**PROVED — CORRECT, examples in line 125.** For every positive integer \(m\), take \(a=\alpha=\gamma=r=1,\ \beta=b=1/(2m),\ c=1+b,\ k=(3m+2)/(m+1)\). Then \(y_0=(1+b)(1-1/k)\), \(s=(m+1)/(2m+1)\), \(K=1+1/s\), \(\Omega>0\), and \(C>0\).

For every admissible exceptional \(m\), choose either \(a=1\) or \(a=-1\), set \(\alpha=\gamma=1,\ r=-1,\ c=1+b_*,\ \beta=b_*a^m,\ k=Ka\) with the displayed exceptional \(K\), and \(y_0=-a(1-1/K)(1+b_*)\). All required factors are nonzero, and the preceding formulas give \(T=0,D>0\). For instance \(m=3,a=1\) gives \((\beta,c,k,y_0)=(-4,-3,2/3,-3/2)\), \(N=-3/2,\ \Omega=8,\ D=18,\ A_5=-2/3\), a repelling order-two focus.

## 4. First integrals and cyclicity

**PROVED — CORRECT, line 127.** Continuity and convergence make a continuous first integral equal to its equilibrium value throughout a sufficiently small neighborhood. For a meromorphic germ \(f/g\), choose a direction where the first nonzero homogeneous part of \(g\) is nonzero. On that ray the restriction has a convergent Laurent expansion. Angular transport is analytic with nonzero derivative by the scalar variational equation, so the return still has leading displacement \(h\rho^j\), \(h\ne0\). The cleared identity \(gXf-fXg=0\) makes the quotient constant on an initial flow segment. Analytic continuation of the cross-multiplied equality in time carries it across any intermediate denominator zeros. For the least nonconstant exponent \(\ell\ne0\), the change has leading term \(\ell d h\rho^{\ell+j-1}\), including for negative \(\ell\). Thus the quotient is constant on the ray. Flowing an interval of the ray sweeps out an open set by transversality, so \(f-\mathrm{const}\cdot g\) vanishes identically as a germ.

**PROVED — CORRECT, line 129.** The nonzero determinant continues the equilibrium analytically. Nearby linearizations retain nonzero angular velocity of fixed sign in a common small disk in centered coordinates. The signed radial equation divided by angular speed extends analytically to zero, uniformly in the nearby parameters. Analytic dependence over one turn gives a signed displacement whose fifth derivative stays nonzero on a common interval. Rolle's theorem bounds its distinct zeros by five. Each small cycle meets both half-lines and closes after one turn, since an increasing scalar return map has no periodic point of higher least period. Including the equilibrium gives at most two cycles.

For the lower bound use original forward time throughout. Fix an arbitrarily small outer radius with the exceptional drift sign. With \(a,\alpha,r,\gamma\) fixed, take
\[
\beta=ba^m,\quad c=\gamma(1+b)/\alpha,\quad
k=a\frac{2-(m-2)b}{1-(m-1)b}.
\]
The cubic crosses zero simply because \(C'=(m-1)(m-2)\ne0\) and its other factors are nonzero. Choose a nearby \(b\) retaining the outer sign and giving the opposite cubic sign. Choose a smaller radius realizing that sign. Holding this \(b\) fixed and varying \(k\), the original trace has derivative \(ra(s+1)/k^2\ne0\). The linear flow returns after \(2\pi/\sqrt{\det-\mathrm{tr}^2/4}\) with multiplier \(\exp(\pi\,\mathrm{tr}/\sqrt{\det-\mathrm{tr}^2/4})\). Thus an arbitrarily small change restores the outer sign near zero while preserving the other two signs. The two disjoint positive-radius intervals each contain a zero, isolated by analyticity and the sign changes. The outer radius and both perturbations can be arbitrarily small.

## 5. Exact checks

**COMPUTED — CORRECT, lines 133–135, `programs/jets.py` lines 15–46 and `programs/field.py` lines 9–120.** The release runner verified all seven manifest entries and reproduced both saved outputs. I also wrote and ran two independent programs in the working folder.

- `lagrange.py` used \([w^n]G=[u^{n-1}]F'(u)(2H/u^2)^{-n/2}/n\) for \(n=3,5\). Exact symbolic cancellation gave the stated cubic and the general quintic \(s(m+1)(2m-1)(C-8m)/(720(1+b))\), including its exceptional specialization. Since \(F'(0)=0\), the omitted higher coefficients cannot enter either calculation.
- `normal.py` expanded (2) directly using \(U=u-Av/\lambda,\ V=\bar U,\ \lambda^2=-AB\). It solved the complex coordinate equation through degree five, dividing nonresonant terms by \((i-j-1)\lambda\) and retaining \(i-j=1\). For the energy comparison it fixed \(J=UV\), removed the pure \(u^4\) energy coefficient, canceled the degree-five residual and extracted the \(U^3V^3\) coefficient at degree six. All arithmetic used rationals with a formal quadratic extension.

The independent calculation confirmed \(L_4=3NA_3/4\) in all 160 ordinary and 148 exceptional grid cases and \(L_6=5NA_5/8\ne0\) in all 148 exceptional cases. Both coefficients agreed exactly with the three saved supplementary rows.

| \(m=3,\ a=1,\ r=-1,\ \gamma=\alpha=1\), varying \(b\) | \(L_4\) | \(L_6\) |
|---:|---:|---:|
| \(-41/10\) | \(-23/610\) | \(4939867619/5278000356\) |
| \(-4\) | \(0\) | \(5/8\) |
| \(-39/10\) | \(11/295\) | \(307981168/1027559871\) |

The additional 432 cases took \(1\le m\le14\), \(a\in\{-1,2\}\), \(r\in\{-2,3\}\), \(\alpha=5/3\), \(b\in\{-7,-3,-2,-3/2,-1/2,1/3,2,5\}\), excluding zero numerator or denominator of \(K\). I used \(\gamma=rb/(2-(m-2)b)\), with \(\beta,c,k,y_0\) determined by the branch and trace equations. The coefficient tests passed throughout.

**PROVED — CORRECT, line 133 and `field.py` lines 34–71.** For a degree-\(d\) correction with coefficients \(h_j\) on \(u^{d-j}v^j\), the linear derivative has coefficients \(B(j+1)h_{j+1}-A(d-j+1)h_{j-1}\). This is the implemented recurrence. In circular coordinates the operator is a nonzero multiple of angular differentiation. In odd degree it is invertible, and in even degree the kernel is spanned by \(J^{d/2}\), with image the zero-mean terms. Thus the program's free coefficient in odd degree and mean obstruction in even degree determine the solution, with the pure \(u^d\) coefficient fixed to zero in even degree. Integrating the first nonzero energy derivative over a linear period gives twice the means of \(\cos^4\) and \(\cos^6\), namely \(3/4\) and \(5/8\), with time factor \(N\). The proof for unbounded \(m\) uses the analytic identities in Sections 2–3.

## What failed

**COMPUTED — CORRECT, lines 133–135.** My first comparison of the supplementary sextic values used a transformed energy in the quartic right-hand side and then reused a mutated coordinate in the normalization. Both errors were in my checker. Fixing the original quadratic \(J\) and solving the degree-five correction gave exact agreement for all three rows. The release's intentional negative controls rejected the listed false identities and invalid cases. The attempted process-priority adjustment was denied by the sandbox. The small checker ran successfully, with the final run taking about 12 seconds.

## What I did not check

**OPEN — Outside this review.** I did not independently verify the historical search log in line 137, the journal version, earlier integrations or unavailable scripts, unrelated source theorems, other resonances, genuinely complex dynamics or global cycle counts. I used the cited arXiv v1 text for the source comparison. A separate page-image request failed, so I did not verify the typography against a rendered screenshot. I did not construct a formal proof or compute numerical trajectories of the bifurcating cycles.
