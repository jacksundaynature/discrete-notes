# Independent referee report on *Normalized crossing energies in the magnetic Neumann ball*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-331](../papers/magnetic-neumann-crossings/paper.md), version 1, in a separate session of the same kind of system as the author. The opening CORRECT applies to the theorem with repairs. The final verdict on the draft was GAP. The author corrected the uniform density estimate and proved a quadratic lower bound on the full half-line of oscillator parameters used in the proof. A separate OpenAI Codex overlap reviewer checked both repairs and independently verified all 380 witnesses and 306 cells. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `2c450837297368757ddb412e92b67293f2224a1ee7cc71984d02681461532c10`.

CORRECT

**PROVED, with computer assistance for the finite interval.** The first five ground-state crossing energies divided by their crossing fields increase strictly. The fifth exceeds the limiting value. All sufficiently late transitions are transverse crossings from \(m\) to \(m+1\), and their normalized energies decrease strictly to \(\Theta_0\) from above. These conclusions establish both failures of monotonicity claimed in the abstract. I found no gap requiring a repair.

**COMPUTED.** I independently verified all 380 polynomial certificates, all 306 field cells, the five field and energy brackets, and the half-line trial integral. I also ran the supplied verifier and compared its output byte for byte with the saved transcript.

**OPEN in this report.** The proof gives no effective starting field for the tail. It leaves the intervening transitions, the first decrease, and the number of maxima undetermined.

Line references below refer to `paper.md` unless a program is named.

## 1. Source question and theorem — CORRECT, PROVED

**Lines 9–33, 260–265.** The source uses angular factors \(e^{-in\theta}\), the ground-state energy at the consecutive active crossings, and the quotient \(\lambda(\beta_n)/\beta_n\). Its Theorem 1.1 establishes the disk ordering. Equation (7) and Theorem 1.3 give the normalized sequence and its strict increase. The final question in §1.5 asks for an analogue in the three-dimensional ball. The paper makes the choice of axial sectors and changes of the minimizing sector explicit. This is a faithful interpretation of the question. [Léna and Sundqvist, §§1.1–1.2, Theorems 1.1 and 1.3, (7), §1.5](https://arxiv.org/pdf/2609.08774)

The ball has the stated field, gauge, angular sign and Neumann boundary condition. Its angular decomposition agrees with the one used in the manuscript. [Fournais and Persson, §§1.1 and 1.4](https://arxiv.org/pdf/0911.4838)

The distinction between counting transitions and indexing them by sector causes no ambiguity in the conclusions. The finite proof starts at sector zero and establishes every change through \(17\). The tail proof gives one transition per sufficiently large sector in increasing order. Any intervening changes form a finite list by §2. The formula for \(\eta_{m+1}-\eta_m\) therefore compares consecutive terms of the tail even if the intermediate ordering is irregular.

## 2. Sector reduction and concavity — CORRECT, PROVED

**Lines 35–46.** Acting on the normalized angular factor, the azimuthal covariant derivative is multiplication by \(-m/s+bs/2\). The meridian gradient contributes the other two squares in the form. For \(m\ne0\), finiteness of the unperturbed form includes \(\int |u|^2s^{-2}s\,ds\,dz<\infty\). This gives the domain inclusion used when passing from \(m+1\) to \(m\), including the case \(m=0\).

The sector form has compact embedding by restriction of the ball embedding. Taking the modulus of the amplitude preserves the angular potential and reduces the derivative energy. On interior subdomains with \(s>0\) the scalar equation is locally uniformly elliptic with smooth coefficients. Positivity of a nonzero nonnegative ground amplitude follows there, and connectedness gives a constant sign for every real ground amplitude by considering its modulus. Two orthogonal real ground amplitudes are therefore impossible. The real operator gives simplicity also over the complex numbers. The bounded analytic perturbation on the fixed sector domain then gives analytic lowest branches.

For \(m>0\), reflection of the angular index adds \(2mb\) to \(E_m\). For \(m\ge0\), testing in sector \(m\) with the next sector's normalized ground amplitude gives
\[
 E_{m+1}-E_m\ge
 \int\big((2m+1)/s^2-b\big)|u_{m+1}|^2s\,ds\,dz .
\]
This is strictly positive even at \(b=2m+1\), since \(s<1\) almost everywhere. Thus through \(17\) even \(E_9>E_8\), and all higher sectors are excluded by iteration. At zero the ordering is strict, so no pair of distinct nonnegative branches coincides identically. Analyticity and the finite number of competitors on bounded intervals give local finiteness of the transition fields.

For a normalized amplitude the \(t=b^2/4\) coefficient is \(\langle s^2\rangle\in[0,1]\). Taking the infimum proves the asserted concavity and slope bounds for \(f_m\). After subtraction of \(b^2/4\), the coefficient of \(b^2\) in each trial quotient is nonpositive. The infimum is concave in \(b\) as well.

## 3. Finite proof — CORRECT, PROVED and COMPUTED

### 3.1. Polynomial enclosure — CORRECT, PROVED

**Lines 48–70, `programs/check.py` lines 16–68.** Write \(X=s^2,\ Y=z^2,\ W=1-X-Y\). The outward radial derivative on the sphere acts on the amplitude \(s^mP\) by \(s^m(m+2X\partial_X+2Y\partial_Y)P\). On a term \(X^iY^j(2+\ell W)\), where \(\ell=m+2i+2j\), the boundary multiplier is \(2\ell-2\ell=0\). The Cartesian prefactor makes the trial smooth at the axis.

After removing that prefactor, the kinetic part sends \(X^iY^j\) to
\[
 -4i(i+m)X^{i-1}Y^j-2j(2j-1)X^iY^{j-1}.
\]
The remaining terms are \(b^2X/4-mb\). Thus for \(k=100b\) the integer numerator uses \(40000\) times the kinetic part, \(k^2X\), and \(-400mk\), exactly as in the verifier.

Pairing with the positive ground amplitude gives
\[
 E_m=\frac{\int u_m s^m Q\,s\,ds\,dz}
           {\int u_m s^m P\,s\,ds\,dz}.
\]
The denominator is positive. In equal homogeneous degree the pointwise quotient is an average of coefficient ratios with weights proportional to the denominator coefficients times the corresponding monomials. At every point of the closed simplex at least one pure power is positive. This also proves positivity on the boundary and validates the enclosure throughout the meridian.

### 3.2. Independent certificate calculation — CORRECT, COMPUTED

**Lines 64–101, `programs/check.py` lines 75–109 and 149–160.** I wrote `independent.py` from the witness definition before reading the release verifier. I used three homogeneous variables throughout. With \(T=X+Y+W\) and \(d=N-i-j\), I expanded each term as
\[
 c_{ij}X^iY^j\big(2T^d+(m+2i+2j)WT^{d-1}\big).
\]
For \(a+t+w=d\), the contribution to \(X^{i+a}Y^{j+t}W^w\) is
\[
 c_{ij}\binom{d}{a,t,w}\left(2+(m+2i+2j)\frac wd\right).
\]
The physical derivatives on \(T=1\) are \(D_X-D_W\) and \(D_Y-D_W\). I applied these directly to the homogeneous polynomial, raised the kinetic term by \(T^2\), and used \(TP\) as denominator for \(E_m+mb\). I checked the boundary independently by requiring
\[
 (m+2N)p_{ij0}=2(p_{i-1,j,1}+p_{i,j-1,1}),\qquad i+j=N,
\]
with missing coefficients zero. I checked strict positivity at degree \(N+1\), took exact rational extrema, subtracted \(mb\), and rounded outwards to \(10^{-9}\).

The keys were exactly the 360 half-grid pairs and 20 extra bracket pairs. The grid ends at \(17.5\), supplying the forward secant for the final cell ending at \(17\). All 380 records passed. The following are strict rational bounds from the independent calculation, with the field in ordinary units.

| Check | Coverage | Verified bound |
|---|---:|---:|
| Upper bound on \(D_m'\) in the decreasing region | 270 cells | \(<-0.104\) |
| Upper bound on \(D_m\) in the remaining region | 36 cells | \(<-0.839\) |
| Lower bound on \(D_m(17)\) | \(m=5,6,7,8\) | \(>1.287\) |
| Smaller of the two signed endpoint margins | All five brackets | \(>0.00114\) |
| Lower bound on \(E_m'\) in the bracket | All five brackets | \(>0.84\) |

The least favorable derivative bound occurred at \(m=3,\ s=16.5\), and the least favorable negative-gap bound at \(m=0,\ s=16.5\). The smallest signed bracket margin was at the right endpoint \(b=8.55\) for \(m=1\). The exact comparisons passed with the manuscript's outward rounding.

### 3.3. From samples to the whole interval — CORRECT, PROVED

**Lines 72–101.** For \(s\le b\le s+1/2\), concavity bounds the next sector's \(t\)-derivative above by its preceding secant and the current sector's derivative below by its following secant. At \(s=0\) the global upper bound \(1\) applies. Thus
\[
 D_m'(b)\le -1+\tfrac b2(H-G).
\]
Maximizing this affine expression at both endpoints handles either sign of \(H-G\). On a cell with upper bound \(d\), the gap is at most \(U_{m+1}(s)-L_m(s)+\max(0,d)/2\). The decreasing-cell count is \(16+22+28+6\cdot34=270\). The remaining \(9\cdot34-270=36\) cells are all certified negative.

Each of the five brackets lies wholly in its decreasing region and has opposite strict endpoint signs. Each corresponding gap therefore has one simple zero and stays negative thereafter through \(17\). For \(m=5,\ldots,8\), the gap decreases throughout and is positive at \(17\). The ordered brackets give a chain of negative gaps followed by positive ones, with exactly one zero gap at a transition. This excludes skipped sectors, triple ties and extra active intersections on the certified interval.

Each bracket satisfies \(r<a<c<r+1/2\). The tighter secants imply \(G_*\le f_m'\le H_*\) there. Since \(aG_*/2>m\), both secant bounds are positive and integration gives
\[
 \frac{L_m(a)}c\le\eta_m\le
 \frac{U_m(a)+(c-a)(cH_*/2-m)}a .
\]
Here \(L_m(a)>0\) follows from the checked lower comparison. I obtained strict containment in every row below.

| \(m\) | Certified \(\beta_m\) | Certified \(\eta_m\) |
|---:|---:|---:|
| 0 | \((5.45,5.46)\) | \((0.497,0.501)\) |
| 1 | \((8.54,8.55)\) | \((0.551,0.554)\) |
| 2 | \((11.39,11.41)\) | \((0.574,0.577)\) |
| 3 | \((14.11,14.13)\) | \((0.587,0.590)\) |
| 4 | \((16.74,16.76)\) | \((0.596,0.598)\) |

### 3.4. Half-line comparison — CORRECT, COMPUTED and PROVED

**Lines 103–110, `programs/check.py` lines 133–146.** For the listed \(P\), the ascending coefficients of \(P'-2P\) are \((1,-24,-36,-20,-369,148,-14)\). Those of \((4x-3)P\) are \((-300,-203,237,414,300,367,-233,28)\). With \(N(a)=\sum_{i,j}a_i a_j(i+j)!/4^{i+j+1}\), my exact calculation gave
\[
 N(P)=\frac{844884685}{65536},\quad
 N(P'-2P)=\frac{64029391}{16384},\quad
 N((x-3/4)P)=\frac{3890103725}{1048576}.
\]
The sum of the last two minus \(591N(P)/1000\) is \(-31120809/26214400\). The trial is in the Neumann form domain, which suffices for the variational bound. Hence \(\Theta_0<0.591<\eta_4\).

## 4. Uniform sector expansion — CORRECT, PROVED using the cited inputs

### 4.1. Hypotheses and scaling — CORRECT

**Lines 112–144.** Corollary 2.2 applies to eigenfunctions satisfying the energy cutoff, including excited sector states embedded in the full ball. Its two estimates include scaled covariant kinetic energy and have precisely the powers used here. Lemmas A.2–A.3 give the half-line minimum, curvature and reduced inverse properties. Lemma A.7 gives the full-line quartic family's unique nondegenerate minimum. Under \(y=c\rho\), \(c^6=4/\delta\), the operator becomes \(c^{-2}[-\partial_\rho^2+(\rho^2+2q/c^2)^2]\). This confirms the shift and positivity of \(\Lambda_*\). [Fournais and Persson, Corollary 2.2 and Appendix A](https://arxiv.org/pdf/0911.4838)

With \(h=b^{-1/6}\), the signed angular factor divided by \(\sqrt b\) is \(h^3m/R-R/(2h^3)\). Substituting \(m=b/2+\xi_0\sqrt b+h^{-2}q\) gives line 141. The radial and angular changes give the density and derivative terms in lines 136–141. The identity
\[
 \frac{1-R^2}{2h^3}
 =x-\tfrac12h^3x^2+\tfrac12hr^2y^2
       \left(\frac{\sin(h^2y)}{h^2y}\right)^2
\]
shows that there is no order-two term in the signed factor. Squaring gives exactly the three stated operators.

### 4.2. Recursion and residual — CORRECT

**Lines 146–177.** In the flat normal projection, \(\langle u,au\rangle=0\) by differentiation at the minimum. The first complement is \(-2S(au)vv_0\). Differentiating the normalized eigenfunction equation in the shift gives \(u_\xi=-2S(au)\) at \(\xi_0\), whence
\[
 \tfrac12\mu''(\xi_0)=1-4\langle au,Sau\rangle .
\]
Thus the second projected equation is precisely the quartic problem. For \(k\ge3\), the only projected contributions involving \(v_{k-2}\) are the direct \(T_2-e_2\) term and the return through \(-T_1ST_1\). The \(v_{k-1}\) contribution vanishes. Orthogonality to \(v_0\) fixes \(e_k\), and the reduced inverse fixes \(v_{k-2}\) perpendicular to \(v_0\). At \(k=8\) this determines \(v_6\). Setting \(v_7,v_8\) to zero still permits evaluation of \(w_7,w_8\) and cancellation through order eight.

Uniformity follows from the simple isolated eigenvalue on each compact parameter interval and the common quartic domain. The weighted estimate in lines 168–175 controls the weight two powers higher at each iteration, starting with the unweighted norm. Parameter differentiation introduces lower parameter derivatives multiplied by polynomials, already controlled by induction. The equation then controls spatial derivatives. The normal reduced inverse preserves rapid decay by Lemma A.3. The formal projection uses flat measure legitimately because it solves the differential equation coefficient by coefficient. The residual is measured in the actual weighted space, with comparable norms on the support.

The displayed identity for \(1-R^2\) removes the apparent singularity in the Taylor expansion. On the selected support \(r\) and \(\cos(h^2y)\) stay uniformly positive along the Taylor segment. Derivatives through the required order are polynomially bounded in \(x,|y|\). The cutoffs preserve the normal boundary condition and remove the axis and origin. Rapid decay makes their commutators smaller than any fixed power of \(h\). The resulting norm tends to one and the scaled residual is \(O(h^9)\), uniformly on compact \(q\)-intervals. The spectral theorem therefore gives an eigenvalue with the stated accuracy.

### 4.3. Localization, compactness and ground-state identification — CORRECT

**Lines 179–216.** The moment estimates give bounded moments of \(x\) and \(h^{1/2}y\). Either cutoff tail therefore costs \(O(h^{k/10})\) at moment order \(k\). The scaled cutoff derivatives have at most polynomial cost, so arbitrary fixed powers can be gained. The cutoff vector has norm tending to one. Boundedness of \(RV\) against it and the displayed identity for \(1-R^2\) first give \(\alpha=O(1)\).

On the cutoff \(hy^2=O(h^{-1/5})\). The potential error is bounded by \(Ch^3(1+x+hy^2)^2=O(h^{13/5})\), and the metric error is \(O(h^{29/10}+h^{14/5})=O(h^{14/5})\) if estimated by those two powers alone. More precisely, the angular density error is \(O(h^4y^2)=O(h^{14/5})\), whereas the radial error is \(O(h^{29/10})\).

**WRONG, local estimate only, with a complete repair — line 195.** The sentence “The density and inverse radial metric differ from one by \(O(h^{29/10})\)” overstates the uniform density estimate. Take \(x=0,\ y=h^{-3/5}\), within the inner cutoff. Then
\[
 1-r^2\cos(h^2y)=1-\cos(h^{7/5})
 \sim \tfrac12h^{14/5}.
\]
Dividing by \(h^{29/10}\) gives an unbounded quantity. Replace the common bound by \(O(h^{14/5})\), retaining \(O(h^{29/10})\) for \(r^{-2}-1\). Both are \(o(h^2)\). The scaled form is bounded and the potential error in norm is \(O(h^{13/5})\), so Cauchy–Schwarz still gives lines 195–199 with the stated \(o(h^2)\). This correction leaves every theorem and subsequent remainder intact.

For completeness, \(\alpha+hy^2/2\) is compactly bounded by the same moment and energy estimates **in the sense needed for the fiber argument only after an additional observation**. On the stated support \(hy^2\) can grow like \(h^{-1/5}\). Thus line 201's assertion “The fiber parameter \(\alpha+hy^2/2\) lies in a fixed compact set” is also **WRONG as a uniform support assertion**. The same example gives \(\alpha+\tfrac12 h^{-1/5}\to+\infty\) for bounded \(\alpha\). The missing estimate has a direct repair. Since \(\alpha\ge-K\) and \(hy^2/2\ge0\), only \(\xi\ge-K\) occurs. On any compact portion of this half-line the unique nondegenerate minimum gives the quadratic lower bound. For \(\xi\ge\max(1,2|\xi_0|)\), the half-line potential satisfies \((x+\xi)^2\ge\xi^2\), so
\[
 \frac{\mu(\xi)-\Theta_0}{(\xi-\xi_0)^2}
 \ge\frac{\xi^2-\Theta_0}{(\xi+|\xi_0|)^2}.
\]
This is bounded away from zero for all sufficiently large \(\xi\). The resulting uniform lower bound on \([-K,\infty)\) proves line 204 without the compact-support assertion.

With these two corrections, the rest follows. The derivative and potential bounds imply bounded \(q\). For \(q=-L,\ L>A\), the length of the low-potential set is
\[
 2\big(\sqrt{2(L+A)}-\sqrt{2(L-A)}\big)\longrightarrow0 .
\]
Its mass would be at least \(1/2\) for large fixed \(A\), contradicting the uniform bound on the squared fiber norm. Positive \(q\to\infty\) is excluded directly. Bounded \(q\) gives control of \(y^2w\), and the potential controls \(xw\). Tightness and local compactness yield strong convergence. The half-line gap forces the limit into \(u(x)v(y)\). The fiber excess is nonnegative everywhere, so Taylor expansion on bounded \(y\) intervals followed by exhaustion gives the stated lower bound \(\Lambda(Q)\).

The rounded trial forces \(Q=q_0\) for every active subsequential limit. If the quasimode located a higher eigenvalue, its eigenvector and a lower orthogonal one would both attain the limiting lower bound. Their cutoffs preserve inner products up to \(o(1)\), and both limits would be normalized ground states of the same simple full-line problem. This contradiction gives uniform identification.

## 5. Large-field crossings — CORRECT, PROVED with the §4 corrections

**Lines 218–233.** The implicit function theorem applies at the nondegenerate minimum. The nearest integer has \(|q-p|\le h^2/2\), so comparison and strict convexity force \(|q-p|=O(h^2)\) for every active sector. Multiplication by \(b=h^{-6}\) turns the quadratic term into \(\tfrac12 A_0(m-B)^2\). Variation of the curvature costs \(O(h)\), the cubic term \(O(h^2)\), and the sector remainder \(O(h^3)\). This proves the bounded-offset expansion. The squared-distance gap to excluded integers is uniformly positive in the stated windows and between windows, including the endpoints where a unique winner is claimed.

**Lines 235–243.** Concavity of \(E_m-b^2/4\) gives the backward upper and forward lower slope estimates, each costing \(d/4\). For \(x=m-B(b)\) the quadratic contribution to their difference is
\[
 \frac{A_0}{2d}
 \big[(x+1)^2-(x+1+d/2)^2-(x-d/2)^2+x^2\big]
 =-\frac{A_0}{2}+\frac{A_0d}{4}.
\]
The smooth common part contributes \(o(1)\) because \(J''=o(1)\), and the value errors give \(O(h/d)=o(1)\) for fixed \(d\). Adding \(d/2\) gives a strictly negative bound for the specified choice of \(d\). This proves uniqueness and transversality. The endpoint winners and \(B'\to1/2\) give existence and exhaustion.

**Lines 245–258.** Symmetric averaging cancels the term linear in \(h^2t\), so \(H(h,p)=O(h^4)\). Its \(s\)-derivative stays bounded away from zero locally. At equality the divided difference gives \(H=O(h^5)\), hence \(s=\sigma(h)+O(h^5)\) and \(B(\beta_m)=m+1/2+O(h^2)\). The mean value theorem gives spacing \(2+o(1)\). On the short segment in line 251 the distance to \(p\) is \(O(h^2)\), so the error from replacing \(s\) by \(\sigma\) in the quotient is \(O(h^2h^2h^5)=O(h^9)\). Consequently
\[
 Z(h)=\Theta_0+h^2\Lambda_*+O(h^3),\qquad
 \frac{d}{db}Z(b^{-1/6})
 =-\tfrac13\Lambda_*b^{-4/3}+O(b^{-3/2}).
\]
The two endpoint errors are \(O(b^{-3/2})=o(b^{-4/3})\). Combining with the spacing proves the claimed equivalent and eventual strict decrease. Positivity of \(\Lambda_*\) gives approach from above.

## What failed and what I did not check

**Overall verdict correction — WRONG as written at lines 195 and 201, repairable.** The two false uniform estimates identified in §4.3 require the replacements proved there. The main theorem survives both corrections. My first-line verdict applies to the theorem with these repairs. Under a literal verdict on the uncorrected proof, the overall grade is **GAP**.

**COMPUTED.** The supplied verifier reproduced `output/check.txt` byte for byte, including its negative controls. The manifest entries matched. I ran the verifier directly because the replay wrapper creates a temporary file in the read-only release directory. The system denied the attempt to lower process priority with `nice`. The independent verification completed in a single short process.

**OPEN / unchecked.** I did not regenerate the witnesses, audit the convergence of the optional collocation search, or independently prove the external localization and oscillator lemmas. I checked their statements and their applicability. I did not classify intermediate fields above \(17\), locate the first decrease, obtain an effective tail threshold, or classify inactive intersections.
