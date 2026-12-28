# Independent referee report on *The ball locally minimises all three elementary symmetric functions of the first Maxwell cluster*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-332](../papers/maxwell-first-cluster/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer reproduced both saved outputs and independently checked zonal harmonics of degrees one through twelve. The overlap reviewer independently checked the arithmetic for degrees two and three assuming the radial bounds and coefficient formulas. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `b0567df7f70ba87d00b05079dacc593fd530e6386ffc642c8a25361b17ee2ef1`.

CORRECT

**PROVED — CORRECT overall.** The argument establishes strict local minimality modulo translations for all three elementary symmetric functions, under either fixed volume or fixed surface area, among convex domains close to the ball in Hausdorff distance. The fixed-volume \(H^{1/2}\) estimate and the identification of degree three as the unique weakest degree per unit squared \(L^2\) mass also follow. I found no missing case or estimate requiring repair.

**COMPUTED — CORRECT.** Independent rational bounds confirm the low-degree inequalities. An independent boundary calculation for zonal harmonics of degrees 1 through 12 gives \(C_{j,3}\simeq 0.11596\) for all three functions. Both supplied programs reproduced their saved outputs exactly.

**OPEN — outside the theorem.** The argument gives no explicit largest Hausdorff neighbourhood and makes no global minimisation assertion.

Line references below refer to the 315-line version 1 of `paper.md` verified against the supplied manifest.

## 1. Source and scope — PROVED, CORRECT

**Lines 9–30, 309–311, 315.** I checked the electric boundary condition, divergence constraint, ordering with multiplicities, definitions of \(F_1,F_2,F_3\), both constraints and Conjecture 1.4 in the [source, version 2, §1, pp. 1–5](https://arxiv.org/pdf/2607.26983v2#page=5). The surrounding definitions identify the three elementary symmetric polynomials intended by the conjecture. The paper correctly specifies these functions in its title and theorem. Theorem 1.3 of the source concerns cuboids in a specified region of side lengths. Theorem 1.1 allows competitors homeomorphic to a ball without requiring convexity.

The first positive eigenvalue and multiplicity agree with [Lamberti and Zaccaron, Theorem 6.4](https://arxiv.org/pdf/2004.11316#page=26). The first-eigenvalue problem discussed by [Henrot, Mazari-Fouquer, Privat and Stantejsky, §1.6](https://arxiv.org/pdf/2609.21794#page=8) has a different objective. The title, theorem and closing summary all stay within the proved local result.

## 2. Spectrum of the ball and radial estimates — PROVED, CORRECT

**Lines 36–49.** Write \(U=\nabla_S Y\), \(V=\omega\times U\) and \(L=l(l+1)\). Directly in spherical coordinates,
\[
 \mathop{\mathrm{curl}}\nolimits(aU+bY\omega+gV)
 =-\frac{(rg)'}r U-\frac{Lg}rY\omega+
   \frac{(ra)'-b}{r}V .
\]
Thus \(p''=(L/r^2-\lambda)p\) gives the two stated curl identities. For a positive eigenvalue the rotated components of \(E\) and \(\mathop{\mathrm{curl}}\nolimits{}E\) determine first the other components of \(\mathop{\mathrm{curl}}\nolimits{}E\), then those of \(E\) by double curl. Both rotated components multiplied by \(r\) obey the radial equation. The singular solution is excluded by interior regularity. In degree zero the divergence equation gives a radial coefficient proportional to \(r^{-2}\), hence zero. Testing against individual angular modes in a collar enforces the tangential boundary condition coefficient by coefficient. This accounts for both families and excludes an extra radial eigenfield.

**Lines 51–68.** In the normalised Bessel series the absolute ratio from index \(m\) to \(m+1\) is
\[
 \frac{v}{(m+1)(2l+2m+3)}<1\qquad(l\ge1).
\]
The first two terms bound the sum from below, and the first bounds it from above. This proves positivity and the quoted estimate on \(zj_{l+1}/j_l\). For \(l=2\) the upper bound at \(v=3.764\) is \(7.528/3.236<3\), and it decreases with \(l\). For \(l\ge5\) it is less than one. Together with \(D_1'=(2/z-z)j_1\) and the endpoint signs, this isolates the first root and leaves exactly the three degree-one electric modes.

The recurrence follows by eliminating \(j_{l-1}/j_l\) from the adjacent-order identities. The forward substitutions have denominators \(2,\ 5-c,\ 4-r_3\), all positive on the quoted intervals. Each substitution increases with both \(c\) and the previous ratio. The endpoint check below confirms the enclosures.

## 3. Uniform expansion for Lipschitz graphs — PROVED, CORRECT

**Lines 72–94.** The collar extension supplies both estimates with the same linear operator. Indeed its uncut Fourier multipliers for the two types of derivative are \(i\xi\widehat\rho(a\xi)\) and \(\xi\cdot\nabla\widehat\rho(a\xi)\). Squaring and integrating in \(a\) gives \(O(|\xi|)\) uniformly in the direction of \(\xi\), including zero by continuity. Cutoffs contribute \(O(\|v\|_2^2)\) to squared energy. The finite chart construction and multiplication by the smooth coordinate functions are bounded at both interpolation endpoints. Since \(\sqrt{1+n(n+1)}\) is comparable to \(n+1\), this gives the claimed \(H^1\) estimate. Differentiating the translated Lipschitz input costs at most \(C\eta\), including the depth derivative because the mollifier has bounded support.

**Lines 96–115.** The covariant pullback preserves the tangential condition by closure of compactly supported fields. Its curl is \((\det H)H^{-1}(\mathop{\mathrm{curl}}\nolimits{}E)\circ T\), giving the two displayed forms by change of variables. Local mollification of \(T\) suffices for the distributional identity since the first derivatives converge almost everywhere with a uniform bound. The inverse transformation gives the reverse inclusion. Testing gradients removes the longitudinal component at positive eigenvalues.

The infinite-dimensional kernel deserves attention. Zero extension of a curl-free member of \(X\) has a potential on \(\mathbb R^3\), constant on the connected exterior. Subtracting that constant gives a potential in \(H^1_0(B)\). On its orthogonal complement the zero-Dirichlet Poisson projection of smooth approximants preserves zero tangential trace and kills divergence. For such fields the boundary term in the integration-by-parts identity is \(2|u\cdot\omega|^2\), since the divergence on the boundary is \(\partial_r u_r+2u_r\). Applying the identity to differences bounds the \(H^1\) seminorm by the curl norm there. This proves the compact inclusion on the ball.

For the perturbed complement let \(Q_h\) be mass-orthogonal projection off the common kernel. If \(u=Q_hu\), then \(u=Q_hQ_0u\) because \(u-Q_0u\) lies in the kernel. Equivalence of the mass norms makes \(Q_h\) bounded in \(L^2\). Thus compactness transfers, and the defining form equation bounds \(\|T_hu\|_X\) by \(C\|u\|_2\). The contour around one cannot acquire extra modes. Its range contains the kernel, and the old kernel projection is injective there by the norm bound on projection differences. Subtracting the old projection from any vector in this range therefore gives zero. The other contour retains rank three. This proves that the calculation tracks the first three positive eigenvalues.

**Lines 117–135.** The two-sided estimate is essential for high-frequency perturbations. Each cluster field and its curl are bounded, so with one projected end one uses \(\|DV\|_2\|DV\|_\infty^{q-1}\), and with two projected ends and \(q\ge2\) one uses \(\|DV\|_2^2\|DV\|_\infty^{q-2}\). In any compressed product the unperturbed factors preserve the cluster and its complement. With at least two perturbations the outermost two therefore supply the two \(L^2\) factors. A single perturbation of degree at least two supplies both itself. Summation over compositions increases the constant exponentially in the degree, which suffices for the geometric tail.

For \(x\in PX\), the vector \(P_hx\) has old coordinates \(Ux\), and its image under \(T_h\) has coordinates \(Wx\). The cluster matrix is consequently \(WU^{-1}\), giving \(UW^{-1}-I\) for squared frequency. Products and inverses preserve the bounds since \(e\le C\eta\). This yields the required \(O(\eta e^2)\) remainder. An \(O(\eta^3)\) bound alone would have been insufficient.

Polarisation extends the quadratic form continuously to \(H^{1/2}\). Rotation invariance diagonalises it by harmonic degree as argued at line 135. Dilation removes the linear term and the constant quadratic term. A translated sphere has radius
\[
 t\,v\cdot\omega+\sqrt{1-t^2(|v|^2-(v\cdot\omega)^2)} .
\]
Its first velocity spans degree one, and the zero linear functional removes the effect of its acceleration. This verifies the two omitted degrees without a smooth-density assumption in \(W^{1,\infty}\).

## 4. Matching the triple cluster — PROVED, CORRECT

**Lines 139–171.** Put \(x=(\lambda-s)/s\). Substitution of \(q=-dx+\beta x^2+\cdots\) into the Riccati equation gives \(4\beta=-s+d=-(1+c)\). On the graph, the electric trace is \(p'(R)U_i+2p(R)X_i\nabla R/R^2\). The first radial derivative of \(p'\) at the base point is \(2-s\), its next derivative is \(-4\), and the frequency derivative of \(p''(1)\) is \(-1\). Thus the direct quadratic terms are \(-2f^2U-4(\nabla f)X\), the mixed one is \(-sfUA\), and the purely spectral terms are \(-dUB_2+\beta UA^2\).

For the complementary electric wave, dividing by its tangential factor at radius one gives the derivative \(((L-s)f\nabla Y+LY\nabla f)/r_l\). The magnetic wave gives \(r_l f\,\omega\times\nabla Y\). The unit-radius traces of these normalised waves are independent of frequency, so the first correction contributes exactly \(-\mathcal L_f((I-P_*)G)\) at second order. This verifies in particular the sign and the missing resonant index \(l=1\) in the electric sum. The magnetic degree one remains available.

**Lines 173–180.** For a row of exact waves the differentiated equation is
\[
 (\mathop{\mathrm{curl}}\nolimits\mathop{\mathrm{curl}}\nolimits-s)W^{(a)}(s)
   =aW^{(a-1)}(s),\qquad a\ge1.
\]
Right multiplication by the matrix powers in the Taylor polynomial therefore gives the required residual even for noncommuting matrices. The lifting has exactly the prescribed pulled-back trace because its radial component vanishes and \(\chi(R)=1\). Its curl norm is \(O(t^3)\) for each fixed smooth \(f\). Testing the uncorrected fields first avoids differentiating the lifting twice. The projected columns converge to a basis, so projection of the residual gives \(I-[T_{tf}](I+\Lambda)=O(t^3)\) in those coordinates. Both inversions are uniformly bounded. This justifies taking traces and symmetric functions even in a direction with repeated first-order shifts.

## 5. Trace and splitting — PROVED, CORRECT

**Lines 184–208.** For the solid harmonic \(P_n\),
\[
 \Delta(x_iP_n)=2\partial_iP_n,\qquad
 \Delta(|x|^2\partial_iP_n)=2(2n+1)\partial_iP_n .
\]
The lower component consequently has total squared mass \((n^2+N)m/(2n+1)^2=nm/(2n+1)\), and the upper one has the complementary mass. Applying the Laplace product rule to \(X_iY\) and \(X_if\) gives the two multipliers \(a_l\) and \(2-a_l\). The scalar curls of \(fU_i\) are signed components of \(\omega\times\nabla f\), so their total squared mass is \(Nm\). Division by \(N\) gives \(m\) for the rotated components.

Only \(n=2\) produces the resonant gradient. Then \(A\) is symmetric and traceless, and
\[
 \frac{\mathop{\mathrm{tr}}\nolimits{}A^2}{3}
 =\sum_i\left\langle\left(\sum_j X_jA_{ji}\right)^2\right\rangle
 =4u^2w_1m=\frac85u^2m .
\]
This gives the stated \(12mA_n^*\) for \(\mathop{\mathrm{tr}}\nolimits{}A^2\).

**Lines 210–238.** My trace calculation before simplifying gives
\[
 \frac{\mathop{\mathrm{tr}}\nolimits{}B_2}{3m}
 =\frac{1}{2d}\left[
 -4+8\beta A_n^*+\mathbf1_{n=2}\frac{8cu}{5}
 -4\sum_{l=n\pm1,\ l\ne1}\frac{w_lL(h_l^*)^2}{r_l}
 +2cr_n\right].
\]
In particular the gradient numerator reduces to
\((L-s)a_l+L(2-a_l)=2L-sa_l\). The rotated term is positive because the defect has rotated part \(-2cT_i\) and the corrective field has the opposite sign. Its pairing uses \(\sum_i\langle fU_i\cdot T_i\rangle=m\).

The normalised elementary polynomial has quadratic contribution \(-j(j-1)\mathop{\mathrm{tr}}\nolimits(A^2)/12\) when \(\mathop{\mathrm{tr}}\nolimits{}A=0\). The volume factor contributes \(2jm\). Dividing by \(jm\) gives precisely \(2+\mathop{\mathrm{tr}}\nolimits(B_2)/(3m)-(j-1)A_n^*\). Substituting \(du=1+c/2\) gives lines 221–227. In particular the product loses twice \(A_2^*\) relative to the sum in this convention.

## 6. Positivity, sharp degree and examples — PROVED, CORRECT

**Lines 242–267.** The two factors are \(h_{n-1}^*=1+c/n\) and \(h_{n+1}^*=1-c/(n+1)\). For \(n=2\) only the upper response remains. All denominators in the endpoint estimates are positive. For \(n=3\) the term \((4-c)^2\) decreases with \(c\), explaining the choice \(4-a\) in the lower bound. Independent rational evaluation of the paper’s comparisons gives the following outward enclosures.

| Coefficient | Lower | Upper |
|---|---:|---:|
| \(C_{1,2}\) | 3.95526 | 3.95594 |
| \(C_{2,2}\) | 3.52039 | 3.52102 |
| \(C_{3,2}\) | 3.08547 | 3.08615 |
| \(C_{j,3}\) | 0.11368 | 0.11709 |

**Lines 270–276.** For \(n\ge4\), replacing \(2/(2n+1)\) by \(1/n\) and applying the two radial bounds gives the upper estimate on the subtracted sum
\[
 \frac{11n}{5}+\frac{16}{5}+\frac{104}{5n}.
\]
Subtracting from \(15n/4+7/2\) gives the displayed lower bound. Its excess over \(n/4\) is
\[
 \frac{13(n^2-16)}{10n}+\frac3{10}>0.
\]
Here \((n+2)/r_{n+1}<6/5\) holds strictly even at \(n=4\) because \(r_5>5\). Hence \(C_{j,n}>n/12\) in this range since \(d<3\). This proves both the stated \((n+1)/40\) bound and separation from degree three. With the orthogonal decomposition, equality in the minimum quadratic quotient for a nonzero admissible velocity requires all its mass in degree three.

For a complete fixed-volume example take
\[
 f=\omega_1\omega_2\omega_3,\qquad
 R_t=\frac{1+tf}{(1+t^2/35)^{1/3}} .
\]
The polynomial is harmonic, its first and third moments vanish by reflection, and \(\langle f^2\rangle=1/105\). The graph has the ball’s volume and its centroid vanishes by invariance under pairwise coordinate sign changes. Small \(t\) gives a \(C^2\)-small perturbation of the sphere with positive principal curvatures. Its relative change is \(jC_{j,3}t^2/105+O(t^3)\), realising the asserted minimum.

## 7. Constraints and rough convex competitors — PROVED, CORRECT

**Lines 280–294.** Support-function comparison gives the inner and outer balls. The shell bounds the first moment error, so recentering still gives radii \(1\pm o(1)\). The gauge is Lipschitz by subadditivity in both directions. At differentiability points the normal is \((R\omega-\nabla R)/\sqrt{R^2+|\nabla R|^2}\). Its support value is at least the inner radius, giving the stated \(O(\sqrt\delta)\) bound on the essential supremum of the slope. This step covers faces and edges because only an almost-everywhere estimate enters \(\eta\).

The two constraints give
\[
 \langle h\rangle=-\langle h^2\rangle-\tfrac13\langle h^3\rangle,\qquad
 4\langle h\omega\rangle=-\langle(6h^2+4h^3+h^4)\omega\rangle.
\]
Thus the low-degree contribution to \(e^2\) is \(\langle h\rangle^2+6|\langle h\omega\rangle|^2=O(e^4)\). Since \(e\le C\eta\to0\), the uniform error and the lost low degrees can be absorbed simultaneously for \(1\le j\le3\). This yields a common positive \(b\). At fixed area the scaling factor is at least one by isoperimetry, and \(F_j(a\Omega)=a^{-2j}F_j(\Omega)\). The direction of the inequality and its equality case are correct.

**Line 296.** The radial area element is \(R\sqrt{R^2+|\nabla R|^2}\). Its second-order coefficient for mean-zero \(f\) is \(\langle f^2+|\nabla f|^2/2\rangle\). Removing the volume correction therefore adds \(n(n+1)/2-1\). For example, the axes \(e^t,e^{-t},1\) give \(f=\omega_1^2-\omega_2^2\) and \(m=2/5-2/15=4/15\). The fixed-volume relative change is \(4jC_{j,2}t^2/15+O(t^3)\). Rescaling by the inverse square root of the area ratio gives \(4j(C_{j,2}+2)t^2/15+O(t^3)\) at fixed area.

## 8. Independent checks and reproduction — COMPUTED, CORRECT

**Lines 59, 68, 252–267, 300–303.** I wrote two independent programs in the assigned workspace.

- `radial.py` used rational regular-series sums through index 25 and the adjacent partial sum at index 24. For the normalised derivative the multiplier of term \(i\) is \(l+1+2i\). The tails alternate with decreasing magnitude at these indices. At \(2.743707\) and \(2.743708\) the normalised degree-one derivative was respectively about \(2.305\times10^{-7}\) and \(-6.231\times10^{-7}\). The squared endpoints divided by two were \(3.7639640509245\) and \(3.763966794632\). I also evaluated the forward recurrence at both wider \(c\) endpoints through degree four and the rational bounds of §6. The resulting coefficient intervals are reported above.
- `meridian.py` used \(f=P_n(\cos\theta)\), 64-point Gauss–Legendre integration and steps \(10^{-4},5\cdot10^{-5}\) for every \(1\le n\le12\). I evaluated the electric and magnetic traces at the displaced radius using spherical Bessel functions. For each of the axial and transverse polarisations I projected the first finite difference onto the resonant gradient, cancelled the complement through degree \(n+1\), then projected the centred second difference of the corrected trace. I formed the three elementary polynomials directly from the axial shift and two equal transverse shifts and included the radial volume factor. The table gives rounded results at \(10^{-4}\).

| \(n\) | \(C_{1,n}\) | \(C_{2,n}\) | \(C_{3,n}\) |
|---:|---:|---:|---:|
| 1 | 0.00000 | 0.00000 | 0.00000 |
| 2 | 3.95563 | 3.52074 | 3.08585 |
| 3 | 0.11596 | 0.11596 | 0.11596 |
| 4 | 2.25813 | 2.25813 | 2.25813 |
| 5 | 3.54433 | 3.54433 | 3.54433 |
| 6 | 4.57012 | 4.57012 | 4.57012 |
| 7 | 5.47358 | 5.47358 | 5.47358 |
| 8 | 6.30739 | 6.30739 | 6.30739 |
| 9 | 7.09693 | 7.09693 | 7.09693 |
| 10 | 7.85626 | 7.85626 | 7.85626 |
| 11 | 8.59390 | 8.59390 | 8.59390 |
| 12 | 9.31535 | 9.31535 | 9.31535 |

I verified all seven manifest entries and ran `signs.py` and `cartesian.py` sequentially with assertions enabled and bytecode writing disabled. Both outputs matched the saved transcripts exactly. I inspected the interval operations, harmonic recurrence, spherical moments, projections and trace comparisons. The supplied Cartesian runs cover one combination in each degree 1–6 and one mixed input of degrees 1–4 at each of two rational endpoints. The proof covers all inputs through rotation invariance and the analytic trace calculation. The all-degree tail follows from the inequality in §6.

## What failed

**COMPUTED.** Omitting the rotated correction in the independent \(P_3\) calculation gave approximately \(-4.09252\) for the volume-normalised trace coefficient at both step sizes. The full calculation gave \(+0.11596\). In degree two, dropping the product’s quadratic principal-minor term while retaining the computed second-order trace would give approximately \(3.95563\) in place of \(3.08585\). Both deliberate changes fail the checks. I found no failing claim in the theorem or its proof.

## What I did not check

I did not run `run_checks.sh` in the read-only release directory because it creates a temporary directory there. I verified the hashes and compared the program outputs in memory. I did not solve a three-dimensional perturbed-domain eigenproblem numerically, formally verify the proof, reproduce the search history at line 305, or check the proofs of the cited papers in full. The independent meridian computation covers the stated finite range and axisymmetric inputs only.
