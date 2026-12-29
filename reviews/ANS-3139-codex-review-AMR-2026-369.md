# Referee report on *When do all even interactions disappear in first-order phase reduction?*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-369](../papers/even-phase-cancellation/paper.md), version 1, in a separate session of the same kind of system as the author of the verified draft. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-369. OpenAI Codex then verified the argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The referee distinguished opposite senders from two senders opposite the receiver. The overlap reviewer checked the repaired lag tests, normalization and transverse symmetry. The added attribution received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `061f83aafa83b021c011769f4bc73ede74dafbb26d157289e1828c6252a09ba7`.

CORRECT

**PROVED — CORRECT.** The single-separation converse, the three-body detection theorem, the unbounded degree threshold and the perturbation formulas hold under the stated hypotheses. The opening summary accurately limits the result to universal first-order cancellation on a common selected cycle. The proof needs both the orbit and the normalized response.

**COMPUTED — CORRECT.** I reproduced all three saved program outputs, verified the eight manifest entries and independently checked the four symbolic coefficients, the quadratures, the discrete tests and the finite-time matrix comparison. I also checked the even degree thresholds through 32.

**PROVED — One wording qualification.** In `paper.md:155`, “zero output at opposite phases” is correct for the square test at \(a=b=\pi\). If it means opposite **senders**, it is **WRONG**. The value at \((a,b)=(\pi/4,5\pi/4)\) is \(-1/2\). The program tests the intended diagonal case. I give the calculation below.

**OPEN.** The source’s broader question about why particular interactions occur for other types of units remains open beyond the specified universal cancellation problem. The paper acknowledges this distinction.

## 1. Source, definitions and scope — CORRECT · PROVED

`paper.md:9–21, 157, 161–163`

I checked the quoted sentence against the end of §III.B.2 on page 8 of the cited v2. It agrees verbatim. The preceding discussion concerns the absence of even couplings for antisymmetric oscillators. The source leaves the justification for other types of units open. It does not formulate an equivalence over all couplings or require a test at one separation. The paper explicitly identifies the particular mathematical question it answers. [León et al., §III.B.2, pp. 7–8](https://arxiv.org/pdf/2503.21587v2#page=8)

The source uses a common reference cycle for nearly identical fields, sender phases minus receiver phase, and a common fast phase in the average. Substituting the cycle evaluations from Eq. (15) into Eq. (17) gives exactly
\[
\Gamma_g(a,b)=\frac1{2\pi}\int_0^{2\pi}
Z(t)\cdot g(X(t),X(t+a),X(t+b))\,dt.
\]
The adjoint and normalization agree with Eq. (29) and its following text. The parity in Eq. (28) reverses all state arguments together. Sender permutation symmetry is a separate condition. The paper’s non-invasiveness restriction implies \(\Gamma_g(0,0)=0\), excluding a nonzero lag-independent kernel. A nonzero constant Fourier coefficient can still occur, as in §5. [León et al., §§II–III, Eqs. (13)–(17), (27)–(29)](https://arxiv.org/pdf/2503.21587v2)

The source passes from oddness of the field to half-turn identities. This requires inversion to preserve the selected orbit. The draft correctly supplies that qualification and an example of exchanged cycles at line 103. The distinction matters even for smooth hyperbolically attracting cycles.

The descriptions of the other references agree with the passages I read. In [2], Eqs. (S15)–(S18) give quadratic sender products \(x_kx_l\) or \(y_ky_l\) in either output coordinate, and Fig. S1 includes systems with non-odd fields. Reference [3] constructs interactions for prescribed phase dynamics. [León et al., supplementary material, §§I–II](https://arxiv.org/pdf/2606.04904) · [Namura et al., §§I–II](https://arxiv.org/pdf/2510.14501)

## 2. Theorem 1 and sharpness — CORRECT · PROVED

`paper.md:25–56`

Write \(T=\mathbb R/(2\pi\mathbb Z)\). If both half-turn identities hold, shifting the integration variable by \(\pi\) reverses the response and preserves every even coupling evaluated on the orbit. Thus the average is zero at all arities and all lags. This implies the stated probe test. For nonconstant \(f\) the mixed sender derivative is \(v\,Df(y)\otimes Df(w)\), nonzero as a polynomial tensor. At equal lags the scalar factor is a square, which also gives the two-body version.

For the converse I checked the measure argument, including the possibility that inversion reverses an unordered pair. Let
\[
P(t)=(X(t),X(t+\delta)),\quad
\mu=P_*(Z\,dt/(2\pi)),
\]
and let \(B\) swap entries and \(N\) negate both. The coordinate tests give a vector identity on integration. Polarizing squares of polynomials of the same parity gives all products of their differences. In particular, with \(u,v\) monomials of the same parity,
\[
\frac{u(y)v(w)+u(w)v(y)-u(y)v(y)-u(w)v(w)}2
=-\frac{(u(y)-u(w))(v(y)-v(w))}{2}.
\]
These span the required diagonal-subtracted invariant polynomials, since averaging a monomial over simultaneous inversion kills precisely the terms of odd total degree.

The union of the four images of \(P\) under \(1,B,N,NB\) is compact and disjoint from its diagonal projections for \(\delta\ne0\). Extend an invariant continuous test on the union by zero on those projections. Uniform polynomial approximation on the resulting compact set followed by group averaging preserves convergence. The diagonal subtraction therefore contributes zero in the limit. Applying this to the group average of any continuous test gives
\[
\mu+B_*\mu+N_*\mu+(NB)_*\mu=0.
\]

The support of the vector measure is the whole ordered curve. Locally some component of \(Z\) has constant strict sign because \(Z\cdot X'=1\), and the embedding isolates the corresponding arc. The ordered and swapped curves are disjoint since equality would give \(2\delta=0\) in \(T\). The measure identity forces \(-P(t)\) into their union for every \(t\). These two compact disjoint sets cannot split the connected image of \(-P\) between them.

Consequently inversion preserves the cycle and induces the smooth involution \(\tau=X^{-1}\circ(-X)\). A degree \(-1\) circle diffeomorphism has a decreasing lift whose displacement drops by \(4\pi\) over one turn. It has two distinct fixed points modulo \(2\pi\), impossible since \(X\) is injective and only the origin is fixed by inversion. Hence \(\tau\) preserves orientation. In the swapped case an increasing lift \(T_0\) would satisfy
\[
T_0(t+\delta)-T_0(t)=2\pi-\delta,\qquad 0<\delta<2\pi.
\]
The left side has mean \(\delta\) because \(T_0(t)-t\) is periodic. This forces \(\delta=\pi\), excluded by hypothesis. The argument includes rational separations.

In the ordered case \(NP=P\circ\tau\). Restriction to the ordered curve and change of variables by the involution yield
\[
Z(t)+\tau'(t)Z(\tau(t))=0,\qquad
X'(t)=-\tau'(t)X'(\tau(t)).
\]
Pairing the first equation with \(X'(t)\) gives \(1-\tau'(t)^2=0\). Thus \(\tau'=1\). The only nonidentity translation of order two is the half-turn, which proves both identities. Normalization is essential in this last step.

**Exceptional lags and translation, lines 54–56.** At zero the differences vanish. At \(\pi\) the squared difference repeats after \(\pi\), so a half-antiperiodic response annihilates it. Translating the unit radial oscillator by one gives \(X=(1+\cos t,\sin t)\) and \(Z=(-\sin t,\cos t)\). Put \(A=\cos(t+\delta)\) and \(C=\cos t\). The difference of the two squared coordinates is \(2(A-C)+(A^2-C^2)\). Only its square’s cross term survives multiplication by \(-\sin t\) and averaging. Using
\[
A-C=-2\sin(t+\delta/2)\sin(\delta/2),\qquad
A^2-C^2=-\sin(2t+\delta)\sin\delta
\]
gives \(\sin\delta(1-\cos\delta)\), nonzero at every allowed lag. The orbit fails inversion symmetry, so this is a counterexample to either excluded separation as a universal test.

For the translated product coupling the terms quadratic in centered cosines are half-periodic. The remaining linear terms are \(h[\cos(t+a)+\cos(t+b)-2\cos t]\). Pairing with \(-\sin t-\beta\cos t\) gives
\[
\frac h2[\sin a+\sin b-\beta(\cos a+\cos b-2)].
\]
Thus this particular coupling gives only single-lag terms and a constant.

## 3. Theorem 2 — CORRECT · PROVED

`paper.md:60–79`

For the symmetrized probe of lines 64–72, let \(W(t)=A(X(t))v\cdot Z(t)\). When \(pq\ne0\), every term missing one sender integrates to zero against \(e^{-i(pa+qb)}\). Integrating the other terms first in the two lags gives
\[
\widehat W_{-p-q}\,
\frac{\widehat{f(X)}_p\widehat{h(X)}_q+
      \widehat{h(X)}_p\widehat{f(X)}_q}{2}.
\]
The three phase indices are \((-p-q,p,q)\). All the constructions below have \(pq(p+q)\ne0\), total parity even and both coincidence zeros.

* If \(X\) fails the half-turn identity, fix \(n\ne0\). Suppose every even polynomial has zero \(n\)-th coefficient on \(X\). The complex measure \(X_*(e^{-int}dt)\) then has zero sum with its inversion image, by testing arbitrary polynomials through their even parts and using density. Its support is the full cycle because the density has modulus one and \(X\) is embedded. As in §2, inversion induces an increasing involution. The transformed density satisfies
  \[
  e^{-int}+\tau'(t)e^{-in\tau(t)}=0.
  \]
  Taking moduli forces \(\tau'=1\), a contradiction. Thus every nonzero frequency is accessible by an even polynomial. A constant \(Z\) would give \(\langle Z\cdot X'\rangle=0\), so some coordinate has a nonzero harmonic at \(-s\ne0\). Choose \(p\notin\{0,s\}\), \(q=s-p\), and \(A=1\). The two coefficient kernels are proper real subspaces. If neither of two candidate polynomials works for both frequencies, one detecting only \(p\) and one detecting only \(q\) have a sum detecting both. Taking this common polynomial for \(f=h\) prevents cancellation on swapping.
* If \(X\) has the half-turn identity, approximation of \(\cos(nt)\) on the embedded circle followed by parity projection realizes a nonzero coefficient of the required parity. A nonzero even harmonic of \(Z\) at \(-s\ne0\) permits \(p=1,\ q=s-1\), both odd and nonzero. Use the preceding common-polynomial argument with odd polynomials.
* If the only even part of \(Z\) is a nonzero mean, take \(v\) detecting it and \(A\) a nonconstant coordinate on the cycle. The half-turn odd part of \(W\) is \(A(X)v\cdot\widehat Z_0\), which has a nonzero odd frequency \(-s\). Choose \(q=2,\ p=s-2\). An odd \(f\) and an even \(h\) can detect \(p,q\) respectively. The swapped contribution vanishes, and the unswapped one survives.

For line 79, the system \(\dot U=(1+i-|U|^2)U+izU,\ \dot z=-z\) has phase \(\arg U+z\) since the two \(z\) terms cancel in its derivative. On \(z=0\), \(Z=(-\sin t,\cos t,1)\). With \(A=1\) the planar part cancels by half-turn and the constant response gives only a sender difference, individual lags and a constant by translation of the integration variable. With \(A=f=x_1,\ h=x_1^2,\ v=e_3\), the unswapped coefficient is \((1/2)(1/2)(1/4)=1/16\). Swapping gives zero at that index, hence \(1/32\) after symmetrization.

## 4. Degree and examples — CORRECT · PROVED

**Fourier support, lines 83–87.** Smoothness gives absolute Fourier convergence. Each homogeneous monomial has \(D\) orbit factors, including any receiver factors. A surviving average requires their frequencies to sum to the negative of a response frequency. Reality makes \(B=-B\). Conversely, for a resonance \(n_1+\cdots+n_D\in B\), select a coordinate detecting each \(n_j\) in a different sender and an output coordinate detecting \(-\sum n_j\). At the ordered lag tuple the coefficient is the product of these nonzero coefficients, with no other assignments at that tuple. If all indices are zero, replace two by \(n,-n\) for any nonzero orbit frequency. The remaining zeros are available from the original tuple. Subtracting the receiver-only product now leaves the nonzero lag coefficient intact. This proves the converse for arbitrary arity with ordered senders, as stated. The support obstruction also rules out symmetric witnesses whenever the intersection is empty.

**Four-dimensional family, lines 89–93.** On \(U=e^{it}\), the forcing \(U^m\) balances the real decay of \(V=e^{imt}\). The variational system is triangular, with radial exponent \(-2\) and transverse \(V\) multipliers of modulus \(e^{-2\pi}\). The \(U\) angle is the phase. For even \(D\) a sum equal to \(\pm1\) uses odd numbers of both unit and \(m\)-steps. The large steps have net absolute sum at least \(m\), so there must be at least \(m-1\) unit steps. Equality is attained by \(m-(m-1)=1\).

For \(H(X)=\cos(mt)\cos^{m-1}t\), the complex coefficients at \(\pm1\) are \(2^{-m}\). Pairing the shifted difference with \(-\sin t\) gives \(2^{-m}\sin a\). In the symmetric three-body example the coefficient at \((m,1-m)\) for \(m\ge4\) is
\[
\tfrac12\,\widehat{(-\sin)}_{-1}\,\tfrac12\,2^{1-m}
=-i\,2^{-m-2}.
\]
The swap cannot supply frequency \(m\) from \(m-1\) unit factors. This proves the unbounded threshold. For \(m=2\) the two-body argument already works.

**Centered and exchanged cycles, lines 95–103.** For the first field,
\[
\dot r=r(1-r^2)(2+x),\qquad
\dot\theta=1-\beta(1-r^2)(2+x).
\]
Thus \(\theta+\beta\log r\) has speed one and the mean radial rate is \(-4\). The opposite rates differ when \(\cos t\ne0\), ruling out oddness on a neighborhood. Both \(X\) and \(JX+\beta X\) are half-antiperiodic.

For the second field a variation \((\rho,\psi)\) on the cycle obeys \(\dot\rho=-2\rho,\ \dot\psi=-2\gamma\cos t\,\rho\). Conservation of \(\psi+c\rho\) gives \(c'-2c=2\gamma\cos t\), whose unique periodic solution is \(2\gamma(-2\cos t+\sin t)/5\). Its contribution to \(Z_1\) is
\[
c\cos t=\frac{\gamma}{5}(-2-2\cos 2t+\sin 2t).
\]
The coupling factor is \([\cos(a-b)-1+\cos(2t+a+b)-\cos2t]/2\). Orthogonality gives exactly lines 100–101, including the negative sine sign.

For an odd field, inversion commutes with the flow. On a preserved nonconstant cycle it acts by a nontrivial shift of order two, hence by \(\pi\). Adjoint uniqueness gives the response sign. To realize exchanged cycles, choose a smooth cutoff supported in \(3/4<|U-3|<5/4\) and equal to one near \(|U-3|=1\). Multiply the translated radial oscillator by it to obtain \(K\). Then \(K(U)-K(-U)\) is odd and agrees locally with the original field on the chosen cycle since the two supports are disjoint. The cycle and response there are the translated ones. The square test with \(f=x_1^2\) gives \(3\sin\delta(1-\cos\delta)\).

## 5. Perturbation and nonvanishing — CORRECT · PROVED

`paper.md:107–141`

In polar coordinates the perturbations in the radial and angular equations are \(\eta r^2\cos^3\theta\) and \(-\eta r\sin\theta\cos^2\theta\). Thus the unperturbed phase \(\theta-\beta\log r\) acquires the forcing \(\eta rD\). Its mean at \(r=1\) vanishes. The transverse multiplier is \(e^{-4\pi/|\nu|}<1\), so the return map has a smooth local fixed point. Inversion takes the field at \(\eta\) to that at \(-\eta\), preserving signed speed and mapping the normalized response to its negative up to phase origin. A common shift disappears under averaging. This proves oddness in \(\eta\) for each fixed even coupling.

For the phase extension in line 118, write the centered section map as \(K_\eta\), the return time minus period as \(d_\eta\), and \(\|DK_\eta\|\le r_0<1\) locally. Both functions vanish at zero for every parameter. The iterates are \(O(r_0^j)\). At derivative order \(k\), the term containing the highest iterate derivative is \(DK_\eta\) times that derivative. The other terms contain a lower iterate derivative or a pure parameter derivative of \(K_\eta\) evaluated at the iterate, which is \(O(r_0^j)\). Induction with \(r_{k-1}<r_k<1\) bounds these derivatives by \(O(r_k^j)\). The same chain rule works for \(d_\eta\circ K_\eta^j\). The return-time sum therefore admits termwise differentiation to each fixed order. Extending along the flow gives the required smooth local phase.

The first variations obey
\[
(\nu\partial_t+2)u=C^3,\qquad \nu v'=D,\qquad a_1=v+\beta u.
\]
The phase equation has right side \(-rD\) at first order. Its restriction and radial derivative at \(r=1\) give
\[
V_\theta=-D/\nu,\qquad
(\nu\partial_t-2)V_r=-D+2\beta V_\theta.
\]
Expanding the Cartesian gradient \(\cos\theta\,\Theta_r-r^{-1}\sin\theta\,\Theta_\theta\) gives the stated \(Q\), including \(-uL\). The receiver subtraction contributes only to the constant lag mode.

I also derived the coefficients directly in the unperturbed rotating frame. Let \(W,T\) be the radial and tangential components of the Cartesian response variation in that frame, and \(a_1\) the angular variation. Set \(e=(C,-S)^T\). Differentiating the orbit, normalization and Cartesian adjoint gives
\[
\begin{aligned}
\nu a_1'&=-2\beta u-SC^2,\\
A_1&=-(I_2+\beta J)
\begin{pmatrix}6u&2a_1\\2a_1&2u\end{pmatrix}+2Cee^T,\\
T&=\beta(u'-a_1)-a_1'-u,\\
(\nu\partial_t-2)W&=2\beta T-(A_1^T(-\beta,1)^T)_1,\\
P&=Cu-Sa_1,\qquad Q=CW-ST.
\end{aligned}
\]
Here the matrix is the variation of the Jacobian of \(-|U|^2(I_2+\beta J)U\) plus the perturbing Jacobian. The angular adjoint equation is \(\nu T'=-(A_1^T(-\beta,1)^T)_2\). These equations also give a finite independent calculation. For \(n=1,3\) use
\[
u_1=\frac3{8(2+i\nu)},\qquad u_3=\frac1{8(2+3i\nu)},\qquad
(a_1)_n=\frac{-2\beta u_n+i/8}{in\nu},
\]
their conjugates at negative indices and zero mean. Multiply by \(C,S\) using shifts by one and divide the radial adjoint forcing at \(n\) by \(in\nu-2\). The four mode extractions are \(Q_{-2}/4,\ L_{-1}P_2/2,\ L_{-1}P_0/2,\ Q_0/4\), respectively. They give
\[
\begin{aligned}
c_{1,1}&=\frac{i(\beta+i)(R+iI)}{12\nu(\nu^2+4)(9\nu^2+4)},\\
R&=(\nu^2+1)(9\nu^2+4)+3\beta\nu(7\nu^2+4),\\
I&=\beta(\nu^2+4)-6\nu^3,\\
c_{2,-1}&=\frac{i(\beta+i)[6\nu^2-13\beta\nu+2+i(8\beta-2\nu)]}
{48\nu(\nu-2i)(3\nu-2i)},\\
c_{1,0}&=-\frac{3(\beta+i)(2\beta+\nu)}{16\nu(\nu^2+4)},\\
c_{1,-1}&=-\frac{3\beta^2+\beta\nu+1}{4\nu(\nu^2+4)}.
\end{aligned}
\]

For real \(\nu\ne0\), \(I=0\) implies \(\beta\nu=6\nu^4/(\nu^2+4)>0\), hence \(R>0\). The second imaginary part vanishes only for \(\beta=\nu/4\), giving real part \(11\nu^2/4+2>0\). The prefactor and denominators are nonzero. Each of the two coefficients therefore has nonzero first derivative, proving simultaneous survival for sufficiently small nonzero perturbation at fixed parameters, including negative \(\nu\). At \((4,-1)\) the difference numerator is \(3-4+1=0\). This assertion concerns first order only.

## 6. Symmetry and transverse dynamics — CORRECT · PROVED

`paper.md:145–149`

For an invertible linear field symmetry \(R\) with \(RX(t)=X(t+d)\), differentiating equivariance gives \(DF(Rx)=RDF(x)R^{-1}\). Hence \(R^{-T}Z(t)\) is the normalized adjoint at phase \(t+d\). Changing variables by \(d\) gives the asserted invariance of the averaging operator. For a coupling eigenvector of eigenvalue \(\lambda\) this reads \((1-\lambda)\Gamma_g=0\). The \(m=4\) example permits, for instance, the real \(V\)-output \(\Re U_y\Re U_w-(\Re U_x)^2\) under \(R(U,V)=(-U,V)\), yet its response projection is zero. For a planar rotation by \(2\pi/3\) the conjugate product transforms by \(e^{-4\pi i/3}=e^{2\pi i/3}\), as required.

For the \(1:1:2\) example the product of the two sender cosines is \([\cos(a-b)+\cos(2t+a+b)]/2\). Only the second term matches the receiver, giving \([\sin(a+b-c)-\beta\cos(a+b-c)]/4\). This lies outside the common-frequency test.

For the transverse equation, direct differentiation gives
\[
DF(Sx)=SDF(x)S^{-1},\qquad H(Sx)=-SH(x)S^{-1}.
\]
Since the base flows are related by \(S\), the two fundamental matrices have the stated conjugacy and the same identity initial data after conjugation. Every ordered singular value changes by a factor between \(1/\kappa(S)\) and \(\kappa(S)\), with \(\kappa(S)=\|S\|\|S^{-1}\|\). Compact support supplies the bounded coefficients needed for integrability. The invariant probability identifies the two full-measure sets for each fixed parameter pair. Dividing the log singular values by time gives equal almost-sure spectra. The log determinant divided by time has limit
\[
\int\mathop{\mathrm{tr}}DF\,d\mu-\sigma\int\mathop{\mathrm{tr}}H\,d\mu.
\]
The second integral vanishes by \(S\)-oddness. With \(S=-I\) the matrix identity itself gives \(H(0)=0\).

For the neutral branch write \(\omega Y'=(DF-\sigma H-\lambda I)Y\), \(Y_0=X'\). Simplicity of the neutral multiplier gives a differentiable local branch. Differentiating at zero and averaging against the periodic adjoint cancels the terms involving \(\partial_\sigma Y\) and gives \(\lambda'(0)=-\langle Z\cdot HX'\rangle\). Both sender derivatives agree, so \(\frac{d}{da}\Gamma_g(a,a)|_{a=0}=2\langle Z\cdot HX'\rangle\). Spectrum symmetry by itself allows a cusp, as the ordered eigenvalues of \(\mathop{\mathrm{diag}}(\sigma,-\sigma)\) are \(\pm|\sigma|\).

## 7. Reproducibility — CORRECT · COMPUTED

`paper.md:153–155`, `programs/averages.py`, `programs/response.py`, `programs/controls.py`, `output/*.txt`, `README.md`, `run_checks.sh`

I used independent scripts `adjoint.py` and `direct.py` in the assigned working folder. I also executed the three supplied Python sources sequentially with assertions enabled and compared their captured standard output with the saved text. All three matched exactly. All eight SHA-256 entries matched. The driver creates its temporary directory next to the paper, so I performed the checks in memory to respect the read-only release.

| Independent check | Range and result |
|---|---|
| Rotating-frame adjoint | All four symbolic differences reduced to zero over rational functions in \(\nu,\beta\). The tangential adjoint residual also reduced to zero. |
| Lag quadrature | \(24^2\) lag pairs, 257 phase samples, five translated or centered parameter choices. Largest absolute error \(8.89\times10^{-16}\) or less. Square sine moment \(0.125\). |
| Transverse phase example | \(24^2\) lag pairs, 31 phase samples. Unmodulated and modulated cosine moments approximately \(-1.26\times10^{-18}\) and \(0.0625\). |
| Degree threshold | Every even \(m=2,\ldots,32\), every even degree from 2 through \(m\), by signed multiplicities. First hit \(m\) in every case. At lag \(\pi/2\), 257-point averages agreed with \(2^{-m}\) to within \(10^{-12}\). |
| Eight-point tests | Ordinary monomials up to interpolation degree, all eight shifts. Baseline passed all, translation and the stated reordering passed \(0,4\), response bias passed only \(0\). Of all 24 permutations of the negative half with the original weights, 23 passed only \(0,4\) and one passed all. |
| Lorenz twins | Independent row-major RK4 at 500 and 1000 steps. First-coordinate residuals were both zero. Third-coordinate residuals were approximately \(5.2008149304\) and \(5.2008149383\). |

For the symbolics at \((\nu,\beta)=(1,0)\), I calculated the constant mode directly as \(-\langle QC^2+2LCP\rangle\), since the two independently shifted cosines have zero lag mean. The full comparison for the reported representatives is

| Real forcing | \(c_{0,0}\) | \(c_{1,0}\) | \(c_{1,-1}\) | \(c_{1,1}\) | \(c_{2,-1}\) |
|---|---:|---:|---:|---:|---:|
| \(x^2\) | \(23/130\) | \(-3i/80\) | \(-1/20\) | \(-1/30+i/130\) | \(-1/390-11i/520\) |
| \(1\) | \(1/5\) | \(-i/20\) | \(-1/5\) | \(i/20\) | \(1/20-i/40\) |

For constant forcing the rotating-frame calculation uses \((\nu\partial_t+2)u=C\), \(\nu a_1'=-2\beta u-S\) and omits the perturbing Jacobian \(2Cee^T\). This independently tests the radial sign change. Reversing \(Q\) negates \(c_{1,1}=Q_{-2}/4\), so the supplied sign control must fail against the displayed nonzero target.

For the discrete check, interpolation on the union of the sampled points and their negatives realizes every assignment there. Projecting to parity leaves the monomials of that parity up to degree one less than the union size. Their polarized products of differences therefore suffice for this finite problem. This finite model does not impose the continuous normalization or orientation argument.

For the Lorenz check the matrix I integrated was
\[
\begin{pmatrix}
-10&10&0\\
28-z&-1&-x\\
y&x&-8/3
\end{pmatrix}
-\sigma x_j e_je_j^T.
\]
I used \((1,2,3)\) and \((-1,-2,3)\), opposite strengths \(0.15,-0.15\), identity initial matrices and end time \(0.5\). With \(S=\mathop{\mathrm{diag}}(-1,-1,1)\) the first output changes sign under \(S\) and the third does not. This explains the positive and negative controls.

## What failed or needs clarification

**CORRECT for the tested square, WRONG for opposite senders — PROVED and COMPUTED.** Line 155 says “with zero output at opposite phases.” The actual assertions in `programs/averages.py:25–32` use \((0,0)\) and \((\pi,\pi)\) for the zeros. Write **“with zero output at \(a=b=\pi\), when both senders are opposite the receiver.”**

For the other interpretation set \(b=a+\pi\), \(A=\cos(t+a)\), \(C=\cos t\), \(S=\sin t\). The translated probe has integrand
\[
-S\big[(1+A)^2-(1+C)^2\big]\big[(1-A)^2-(1+C)^2\big].
\]
The product inside equals \((A^2-C^2)^2-4C(A^2-C^2)-4(A^2-C^2)\). The half-periodic terms vanish against \(-S\). The remaining average is
\[
4\langle SC(A^2-C^2)\rangle=-\tfrac12\sin(2a).
\]
Thus opposite senders at \((\pi/4,5\pi/4)\) give \(-1/2\). Independent 257-point quadrature gave \(-0.5\) there and approximately \(3.49\times10^{-16}\) at \((\pi,\pi)\). The sharpness proof and the saved output use the latter interpretation.

**CORRECT with a precision edit — PROVED.** Line 21’s “removes constant frequency shifts” means that the test excludes a purely constant nonzero averaged kernel. Non-invasiveness fixes the value at synchronization. It allows a nonzero lag mean, as the \(23/130\) entry demonstrates. Writing “forces \(\Gamma_g(0,0)=0\), excluding a pure nonzero frequency shift” would make the distinction explicit.

**CORRECT with an explicit hypothesis — PROVED.** The third-turn congruence at line 145 concerns a planar input and output transforming by the same third root of unity. For the two-coordinate family the corresponding symmetry acts by \((U,V)\mapsto(\zeta U,\zeta^m V)\), \(\zeta^3=1\). The conjugate product in the \(U\) output has the required character. This qualification prevents reading the example as simultaneous identical rotations of both coordinates for every \(m\).

## What I did not check

**OPEN / unchecked.** I did not audit the historical search log at line 159, the earlier unavailable simulations, or every version and journal edition of the references. I checked the cited source sections and equations, the relevant selection-rule examples and the coupling-design setting. I did not run the shell driver in the read-only release, verify its behavior on other platforms, or perform a formal proof. I did not compute long-time chaotic spectra, study their parameter differentiability, bound higher-order phase-reduction errors, or test stochastic units.
