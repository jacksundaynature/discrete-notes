# Independent referee report on *The first Maxwell eigenvalue increases along a convex deformation of the ball*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-329](../papers/maxwell-ball/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer reproduced both saved outputs, independently computed the full 3 × 3 projection and bounded the coefficient of t² before rescaling between 1.674318854 and 1.674318855. The overlap reviewer checked the source, the sign of the quadratic coefficient and the deduction from the stated remainder bound. That reviewer did not independently verify the full remainder. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict, supplied where absent. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `e4a5e40d1227c8c4ed92708dec606c7f01ab8f0399313a19e99e06c7c4eebcff`.

CORRECT

**PROVED — The theorem holds as stated, including both signs of \(t\), both constraints, and the explicit interval.** The argument controls the lowest eigenvalue despite its multiplicity at the ball. I found no missing case or incorrect estimate. Line references below are to `paper.md` unless a program is named.

**COMPUTED — Independent exact calculations agree with the paper.** I obtained the full \(3\times3\) quadratic projection symbolically and enclosed the coefficient of \(t^2\) in the unscaled eigenvalue between \(1.674318854\) and \(1.674318855\). Both supplied programs reproduced their saved outputs byte for byte.

## 1. CORRECT — PROVED — Source, quantifiers, and counterexamples

Lines 9–35, 286, 294–295, and the README agree with the source. I read equation (1.1), the eigenvalue convention, Theorems 1.1 and 1.2, Conjectures 1.4 and 1.6, and the construction at the start of §7. The source specifies three dimensions, divergence-free electric fields, zero tangential trace, and the first eigenvalue counted with multiplicity. It uses volume and boundary area separately. The quotation on line 9 agrees with page 6. The thin cylindrical connection in §7 explains why that construction leaves the convex question to be addressed. [Lamberti, Provenzano and Sempio, v2, pp. 1–3, 5–6, 27–28](https://arxiv.org/pdf/2607.26983v2)

For explicit examples take \(t_n=\pm10^{-50}/n\), \(n=1,2,\ldots\), with either sign throughout. Put

\[
f(\omega)=\frac{231\sum_i\omega_i^6-315\sum_i\omega_i^4+90}{16},
\quad R_n=1+t_nf,\quad D_n=\{r\omega:0\le r<R_n(\omega)\}.
\]

Writing \(\langle\cdot\rangle\) for spherical average, the two competitors are

\[
\Omega_n^V=\langle R_n^3\rangle^{-1/3}D_n,\qquad
\Omega_n^A=
\left\langle R_n\sqrt{R_n^2+t_n^2|\nabla_S f|^2}\right\rangle^{-1/2}D_n.
\]

They have exactly the ball's volume and area, respectively. The proofs below give strict convexity and \(\lambda_1>K+t_n^2/4\) for each of \(D_n,\Omega_n^V,\Omega_n^A\). The radial functions converge in every \(C^j\) norm to 1. This covers the Hausdorff interpretation used in the source and smooth local perturbations. The title, opening summary, and README stay within the theorem. The distinction from Conjecture 1.4 on line 286 is correct.

## 2. CORRECT — PROVED — Ball spectrum, gap, and normalization

**Lemma 1, lines 39–74.** The two families of positive frequencies and the three first electric fields agree with the ball formulas after using \(\psi_l(z)=zj_l(z)\) and dividing the degree-one fields by \(2\psi_1(k)\) on the unit ball. The zero angular mode gives zero in the curl constructions. I checked the compactness hypotheses and the cited spectrum in [Lamberti and Zaccaron, §2 and §6, especially (6.1)–(6.5) and Theorem 6.4](https://arxiv.org/pdf/2004.11316).

For \(0<x^2\le8\), the ratio of successive absolute terms of \(A_l(1;x)\) is

\[
\frac{x^2}{2(s+1)(2l+2s+3)}\le\frac8{4l+6}.
\]

Thus \(j_l(x)>0\) for every \(l\ge1\) in this range. For \(3h'(x)/(2x)\) the ratio is \(x^2(s+2)^2/[(s+1)^2(2s+5)(2s+4)]<1\) for \(s\ge1\). The lower sum at 7 and upper sum at \(31/4\) have the signs given on line 66. Since \(h>0\), \(h'\) increases up to \(\sqrt2\) and decreases thereafter through \(\sqrt8\), starting positive immediately to the right of zero. This gives exactly one root in the required interval.

The recurrence on line 71 follows by eliminating the ratio \(j_{l+1}/j_l\) between consecutive logarithmic derivatives. The series gives \(d_l=l+1+O(1/l)\) uniformly in the stated frequency range. If \(d_{l+1}>l+1\), then

\[
0<l+1-d_l<\frac8{2l+2}\le1\qquad(l\ge3).
\]

The strict inequality handles \(l=3\). Descending once more gives \(d_2>3-8/6>0\). Thus no other positive frequency squared is at most 8. The radial ODE with \(rw_1=1\) and \((rw_1)'=0\) at one gives all four boundary values and derivatives in line 51.

**Equation (1), lines 76–83.** With \(Jv=\omega\times v\), the dipole curl is \(-Kw_1J\nabla Y/2\), by the radial ODE. Consequently \(\nu\times\mathop{\mathrm{curl}}\nolimitsE_p=(K/2)\nabla Y\) at one. Moving the curl off the test field introduces the minus sign in (1). Differentiating the normalized interior field in \(k\) gives tangential derivative \(a\nabla Y/k\) at one. Testing the differentiated equation against \(E_p\) gives

\[
2kN=-\frac K2\frac ak\frac23,\qquad N=\frac{K-2}{12}.
\]

Here \(\langle|\nabla Y|^2\rangle=2/3\) for unit \(p\). Rotations or polarization give the full mass matrix. The common \(1/(4\pi)\) factor in the bulk and surface integrals is essential and is used consistently.

## 3. CORRECT — PROVED — Boundary cancellation and the sign of the quadratic term

**Angular data, lines 87–94.** The homogeneous extension in lines 230–234 has zero Laplacian. The zonal product identity gives \(m=9/104\), and integration by parts gives \(\langle|\nabla f|^2\rangle=42m\). The addition formula and its differentiated version give the stated uniform bounds. In particular the gradient estimate uses the sum of squared gradients over an entire orthonormal degree-six basis, which is rotation invariant.

**Lemma 2, lines 96–143.** A tangent vector \(v\) maps to \(Rv+t(\nabla f\cdot v)\omega\). Its pairing with the field gives precisely the one-form on line 99. The dipole's linear term is

\[
F=(1-K/2)f\nabla Y+Y\nabla f.
\]

To check the decomposition independently, write \(C=\omega\cdot(\nabla f\times\nabla Y)\). The divergence and scalar curl \(-\mathop{\mathrm{div}}\nolimits_S J\) of \(F\) are

\[
\mathop{\mathrm{div}}\nolimits_S F=\sum_{l=5,7}(-L_l+Kb_l/2)g_l,\qquad
\mathop{\mathrm{curl}}\nolimits_S F=-KC/2.
\]

Indeed \(fY=g_5+g_7\) by subtracting \(|x|^2\partial_pH/13\) from \((p\cdot x)H\) to make the latter harmonic. The product Laplacian gives \(\mathop{\mathrm{div}}\nolimits_S(f\nabla Y)=-\sum b_lg_l\). The scalar \(C\) is a rotation derivative of \(f\), hence has degree six. Solving for the gradient and rotated-gradient potentials of \(-F\) gives \(-c_lg_l\) and \(-KC/84\), respectively. A residual with zero divergence and curl on the sphere vanishes by simple connectivity and harmonicity of its potential.

For \(T_l=w_lJ\nabla g\), direct differentiation gives radial curl \(-L_lw_lg/r\) and tangential curl \(-(rw_l)'\nabla g/r\). Curling again and applying the radial equation gives \(KT_l\). Thus the prescribed \(P_l,T_l\) have the required traces and solve the interior equation. The power series expresses \(T_l\) as a polynomial rotation derivative times a series in \(r^2\), and \(P_l\) is its constant multiple after one curl. This also verifies regularity at the origin.

The pure dipole contributes \(\frac12(rv)''f^2\nabla Y+u'fY\nabla f\). Differentiating the radial ODE gives \((rv)''=-2\) at one, and \(u'=-2\). The correction contributes \(f\partial_r(rV_{\rm tan})+V_r\nabla f\) there. Both terms from the surface differential are included in line 139.

**Projection and bounds, lines 145–166.** Signed coordinate permutations preserve the construction because the two orientation signs in the transverse field cancel. The projected bilinear matrix commutes with every coordinate sign change and permutation, forcing all off-diagonal entries to vanish and the diagonal entries to coincide. This works for any real direction of the actual eigenfield.

Summing over the coordinate dipoles gives squared masses \((36+42)m/13^2=6m/13\) in degree five and \(m-6m/13=7m/13\) in degree seven. The rotation potentials give \(\sum_i\langle|\nabla q_i|^2\rangle=42\langle|\nabla f|^2\rangle/42^2=m\). Integration by parts against \(\mathop{\mathrm{div}}\nolimits_S(f\nabla Y)\) gives the first pairing on line 155. Adding the two pairings gives \(2\langle g_l^2\rangle\) by \(-\Delta_S Y=2Y\). Consequently each gradient mode contributes

\[
-\frac{\alpha_l}{d_l}
\left(1-\frac{Kb_l}{2L_l}\right)
\big((L_l-K)b_l+L_l(2-b_l)\big)
=-\frac{\alpha_l(2L_l-Kb_l)^2}{2L_ld_l}
\]

to the trace divided by \(m\). The dipole contributes \(-2\) and the rotated mode \(Kd_6/2\). This proves (2), including its sign and the factor \(1/3\). Using \(7<K<8\) and \(l<d_l<l+1\) gives

\[
19-\frac{200}{13}-\frac{28}{13}=\frac{19}{13}<S<26.
\]

## 4. CORRECT — PROVED — Lowest eigenvalue and explicit remainder

**Pullback and minimization, lines 170–195.** Homogeneity gives \(\|D-I\|\le |t|(3+18+20)\) on the ball. The radial derivative is positive, and the map is a smooth diffeomorphism including at zero. The covariant pullback preserves the tangential condition and maps gradients of zero-trace potentials onto each other. The curl transformation and change of volume give the two matrices on line 179. If \(s=100e\), the mass eigenvalues lie between \((1-s)^3/(1+s)^2\) and \((1+s)^3/(1-s)^2\). The reciprocal bounds for the curl matrix lie in the same interval since \(1-s^2\le1\). Expanding the powers gives deviations at most \(20s\) for \(s\le10^{-7}\).

On the ball a curl-free field has a potential, and zero tangential trace makes its boundary value constant. Subtracting that constant yields a potential in \(H_0^1\). The image is closed by Poincaré's inequality. Minimizing mass in a gradient coset therefore selects the unique mass-orthogonal representative, which is weakly divergence free in physical coordinates. Compactness on this smooth domain gives attainment, and testing against gradients extends the eigenfield equation to all of \(X\). The comparisons of the infima over gradients go in the same directions as the mass inequalities for every representative. This proves the two-sided bound on line 193 and, with \(K<31/4\), the remaining inequalities there.

**Control of the triplet, lines 197–211.** The gradient projection has norm at most \(\delta\) since \(M_t(U,g)=0\). For the high component \(Z\), the ratio \((x-\lambda)/(x+1)\) is increasing for \(x\ge8\) and is at least \((8-63/8)/9=1/72\). Mass orthogonality to the first fields implies curl-form orthogonality by their weak equations. The right side of line 201 is bounded by \((4+63/8)\delta\|Z\|_c\). Hence

\[
\|U-\beta E_p\|_c\le(72\cdot12+1)\delta<2\cdot10^6e
\]

for \(e>0\), with equality to zero at \(e=0\). Orthogonal projection and \(5/12<N<23/48\) give (4). This selects a direction for each first eigenfield independently. No continuity of that direction or choice of an analytic eigenbranch is required.

**Trace and bulk estimates, lines 213–238.** The lift vanishes continuously at \(r=1/2\), so its weak curl has no interface measure. Its radial derivative costs at most 2 and each unit angular derivative costs at most \(1/r\le2\), which suffices for the factor 100.

On the complex disk of radius 2 in \(r\), the series majorant has parameter at most \(8\cdot4/10=3.2\). Thus \(|A_l|\le81\) and \(|rA_l'|\le 2(3.2)81\). For example, the second radial factor is bounded by \(56\cdot64\cdot81\cdot5/2<10^7\), and the third by \(64(8+8)81\cdot5/2<10^7\). Cauchy's bound with radius \(1/2\) suffices for the derivatives. The apparent singularity at zero is removable in the radial formulas.

The absolute coefficient sum for \(H\) is at most \((693+2835+2430)/16<400\). Differentiation, multiplication by \(Y\), and the rotation formula for \(q\) then give the stated \(10^4\) bound. For degree \(n\le7\) the Euclidean gradient and Hessian cost at most \(n\) and \(n(n-1)\) times that bound by differentiating each monomial. The tangential projector costs at most two more gradient norms upon differentiation. These estimates cover the ambient derivatives of the angular vectors, including the varying normal.

On \(|t|=1/100\) let \(B_0=7\cdot4\cdot10^7\cdot2\cdot10^7\). The surface field and its first angular derivative are bounded by \(B_0\) and \(11B_0\). Differentiating \(R(I-\omega\otimes\omega)W+t(\omega\cdot W)\nabla f\) costs at most

\[
3B_0+2(11B_0+2B_0)+11B_0+168B_0<10^{20}
\]

even including the undifferentiated trace. The pullback mass norm also fits since \(\|D\|\le2\) there. Complex evaluation uses the entire radial series along fixed real rays. The lift is bounded linear into the curl space. The Cauchy bounds for its second coefficient and third-order tail are \(10^{26}\) and \(10^{28}e^3/(1-100e)\), respectively. The bulk first-order tail is bounded by \(10^{22}e/(1-100e)\). These imply (5).

**Pairing and division, lines 240–252.** On the sphere the differential of \(\Phi\) on tangents is exactly the differential used in Lemma 2. Hence the corrected test lies in \(X\). Testing the smooth interior solution with the zero-trace physical field and subtracting the eigenfield equation on the corrected test gives (6) with the displayed sign. The piecewise smooth lift is admissible in (1) by integration over the shell since its inner trace vanishes.

For \(M=M_t(U,\widehat W_p)\), the errors from the bulk field, mass matrix, and projection are bounded in sum by \((1+\delta)10^{30}e+\delta\sqrt N+2\cdot10^6e\sqrt N<10^{32}e\) for \(e>0\). Thus \(M>1/3\). The form difference costs at most \((1+\lambda)\delta+|\lambda-K|\le2\cdot10^5e\). The three replacements in line 249 then cost at most \(10^{40}e^3\). Writing \(C=KmS/(6N)\), one gets

\[
|(\lambda-K)-Ct^2|
\le 3\big(10^{40}+100\cdot10^{32}\big)e^3<10^{42}e^3
\]

for \(e>0\), and the equality at zero is immediate. Since \(N=(K-2)/12\), this is precisely (3). It applies to the actual minimum of the cluster.

## 5. CORRECT — PROVED — Convexity, scaling, and the endpoint

Lines 254–268 give \(C>57/169\) and \(10^{42}e\le10^{-8}\), so \(C-10^{42}e>1/4\) even at the two nonzero endpoints. Differentiating \(r/R\) tangentially at radius one gives the displayed Hessian. Its smallest transverse eigenvalue is at least \((R-|t|\|\nabla_S^2 f\|)/R^2>0\) by the bound \(16800\) for the Hessian. Homogeneity annihilates the radial direction. On a line through zero the one-sided slopes are \(-1/R(-\omega)\) and \(1/R(\omega)\), in increasing order. This proves convexity globally. Every tangent plane to the level surface avoids the radial direction as a vector subspace except at zero vector, by Euler's identity for the gauge. The second fundamental form is therefore positive definite.

At \(e_1\), \(f=1+2(-5/16)=3/8\), so \(R\) is positive and nonconstant for \(t\ne0\). Strict Jensen gives \(\langle R^3\rangle>1\). The area ratio is at least \(\langle R^2\rangle=1+mt^2>1\). Both scaling factors lie below one, and dilation by \(s\) multiplies the eigenvalue by \(s^{-2}\) by the two derivatives in curl-curl. This finishes the examples in §1 of this review.

## 6. CORRECT — PROVED — Auxiliary energy identity and finite coverage

Lines 272–284. On the sphere the curl of \(E_p\) has radial derivative equal to its negative. In the pure shell the curl contribution to the derivative of \(r^2|\mathop{\mathrm{curl}}\nolimitsE_p|^2\) vanishes, and \((r^2u^2)'=-2\) while \(v=0\). Summing \(Y_i^2=1\) gives \(K\) after dividing by \(m\). In the mixed shell the degree-\(l\) curl term gives \(-K^2c_lb_l/(2d_l)\) and the radial mass term gives \(Kc_l L_l/d_l\), each weighted by \(\alpha_l\). The transverse curl contributes \(-K^2d_6/4\). For the correction's ball energy the boundary flux gives \(-Kc_l^2L_l/d_l\) with the same weights and \(K^2d_6/4\) for the transverse mode. Since \(L_l-Kb_l/2=L_lc_l\), \(Q=-I\), and substitution gives \(K+2Q+I=-KS/2\).

For the projection, the three distinct \(K\) values and two distinct values in each other variable suffice by successive univariate interpolation of degrees at most \((2,1,1,1)\). The shell calculation has the same degree bounds in \(K,1/d_5,d_6,1/d_7\). The zero reciprocal values in the first test are legitimate evaluations of polynomials. The sign controls test particular erroneous replacements. The bounds for the infinite Bessel tail and for all \(t\) come from the analytic proof.

## 7. CORRECT — COMPUTED — Independent checks and release reproduction

I wrote and ran two independent checks before reading the supplied program implementations.

- `independent.py` formed the homogeneous tangent polynomial
  \[
  F=(1-K/2)H(r^2e_i-x_ix)+x_i(r^2\nabla H-6Hx).
  \]
  For \(P=\mathop{\mathrm{div}}\nolimitsF\), the degree-five part is \(\Delta P/26\), since \(\Delta(r^2P_5)=26P_5\) for harmonic \(P_5\). The degree-seven part is \(P-r^2P_5\). I solved for the cancelling potentials by dividing these parts by 30 and 56, and the surface curl by 42. The program verified harmonicity and exact first-order cancellation for all three coordinate fields. It integrated by latitude and longitude, expanding \((1-z^2)^a\) and integrating even powers of \(z\) with average \(1/(2b+1)\). With \(h=1/d_5,\ d=d_6,\ j=1/d_7\) formal, all six off-diagonal entries vanished and each diagonal entry was
  \[
  -\frac3{52}+\frac{3Kd}{208}
  -\frac{15(K+12)^2h}{2704}
  -\frac{3(K-14)^2j}{338}.
  \]
  This equals \(mS/3\). The squared mean was \(9/104\). The endpoint sums were \(37/1080\) and \(-1094143/68124672\).
- `enclosure.py` used 45 rational bisections from \([7,8]\). It bounded each normalized Riccati series and its radial derivative by summing indices 0 through 21 and adding the index-22 upper term for the upper bound. The derivative weights are \(l+1+2s\). The absolute terms decrease from index one onward for the tested \(l=1,5,6,7\) and \(7\le x^2\le8\), by the ratio in §2 with the corresponding derivative weight ratio. Positive terms used the lower endpoint for the lower sum and negative terms the upper endpoint, with the choices reversed for the upper sum. The program verified both endpoint signs and positive denominators. Outward rounding gave the following open intervals.

| Quantity | Lower | Upper |
|---|---:|---:|
| \(K\) | 7.527929583 | 7.527929584 |
| \(d_5\) | 5.396920770 | 5.396920771 |
| \(d_6\) | 6.482488561 | 6.482488562 |
| \(d_7\) | 7.546402319 | 7.546402320 |
| \(S\) | 7.103721983 | 7.103721984 |
| \(2KmS/(K-2)\) | 1.674318854 | 1.674318855 |

I also verified all seven SHA-256 entries, ran `programs/trace.py` and `programs/bounds.py` sequentially with assertions enabled, and compared captured output byte for byte with `output/trace.txt` and `output/bounds.txt`. Both matched. The runs covered 24 projection tuples with nine entries each and 24 shell tuples. The incorrect lower endpoint 8 gave the negative upper sum \(-17/495\). The reported sign controls passed.

## What failed

**PROVED — No mathematical failure found.** Reversing the transverse component leaves a first-order residual with mean square \(K^2m/3\) for a unit coordinate dipole. Reversing only its radial derivative changes the diagonal projection by \(-Kd_6m/3\). These follow by doubling the corresponding transverse term with opposite sign and using the rotational energy in lines 145–159. Neither change is compatible with the claimed cancellation and projection.

**COMPUTED — No failed assertion or output mismatch.** The independent calculations and the release checks completed successfully.

## What I did not check

- I used the cited Maxwell compactness, potential, trace, and ball spectral results as standard inputs. I did not reconstruct every proof in the references.
- I did not run `run_checks.sh` in place because it creates a temporary directory inside the read-only release. I checked its manifest and program outputs separately in memory.
- I did not solve the perturbed Maxwell system numerically or test larger deformation intervals.
- **OPEN —** The argument leaves the local minimum question for the symmetric functions in Conjecture 1.4 unresolved. I did not investigate that question or audit the search history on lines 288–290.
