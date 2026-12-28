# Independent referee report on *Full Jacobi–Robin nullity of the maximal spherical annulus*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-334](../papers/spherical-annulus-nullity/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer reproduced both saved outputs and independently checked all nine sample parameters and one additional value at a = 0.499. The overlap reviewer independently checked the sign of the odd Robin defect at all eight positive sample parameters. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `9477907d3f094c1755cecc6a711a793bf23398fe1744c4f389907c9f90b5d6c1`.

CORRECT

## Results

**PROVED — CORRECT.** On the first positive branch, for every \(0<a<1/2\),
\[
\mathop{\mathrm{nul}}\nolimits(\Sigma_a)=
\begin{cases}
3,&R'(a)=0,\\
2,&R'(a)\ne0.
\end{cases}
\]
In particular, **every maximizer has full real nullity three**. The ball-preserving rotations account for two dimensions. At a critical parameter the family’s normal variation supplies the third. The proof covers all three sectors singled out in Problem 6.4. I found no mathematical gap in `paper.md`, lines 9–155.

**PROVED — CORRECT.** The limiting annulus at \(a=0\) has nullity two, as claimed at line 159.

**COMPUTED — CORRECT.** Both supplied programs reproduced their saved outputs. An independent calculation from the profile integral and the divergence-form mode equations reproduced the numerical conclusions at all nine listed parameters and located a zero of the even Robin defect near \(a=0.397862447146\). I also tested \(a=0.499\). The numerical results below are floating-point observations.

**OPEN — outside the claimed result.** This review does not determine the uniqueness or order of the maximum, or the nullities on higher branches.

## Source and scope

**PROVED — CORRECT, `paper.md` lines 9–23, 27–40, 80 and 167.** I read the locally archived text of Alexander Pigazzini’s [*A degenerate free boundary minimal annulus and non-uniqueness in spherical caps beyond the hemisphere*, arXiv:2607.23534v5](https://arxiv.org/pdf/2607.23534v5). The title, author, version, date and cited page locations agree with the archived source.

- Definition 2.1, p. 5, takes the dimension of the full smooth Jacobi–Robin kernel. The source’s equation (2) gives the outward-conormal sign used in the report.
- Equations (14)–(17), p. 14, (25), p. 16, and (29), p. 17, give the same profile, boundary function, first positive contact and radius. Proposition 5.3 identifies the embedded annulus and its containment in the ball. Remark 5.5 confirms the conormal orientation.
- Proposition 4.9 and Theorem 5.13(iii)–(iv) give the two rotation fields and the even frequency-zero criterion attributed to them. Theorem 5.13(i) supplies an interior maximum. Definition 5.14, p. 22, allows any maximizer.
- [Problem 6.4, p. 26](https://arxiv.org/pdf/2607.23534v5#page=26), asks for full nullity and explicitly lists odd frequency zero, possible extra frequency-one fields and frequencies \(|k|\ge2\). The quotation at line 9 agrees with the source. The theorem also settles the noncritical case on the stated branch.

The title and opening summary accurately describe the result. The reference to the “remaining field” at line 21 describes a complementary generator, since one can add any linear combination of the two rotation fields to it.

## Analytic verification

### Profile and first contact

**PROVED — CORRECT, lines 27–48.** Write \(d=z'\), \(h=d/z\), \(\lambda=1-z^2\), \(c^2=1/4-a^2\). Throughout the open parameter interval, \(z,\sqrt\lambda,c\) are positive. From \(zd=-a\sin 2s\),
\[
z^2d^2=a^2-(z^2-1/2)^2=z^2(1-z^2)-c^2.
\]
Hence \(d^2=1-z^2-c^2/z^2\), and differentiation gives \(d'=c^2/z^3-z\) off the isolated zeros of \(d\), then everywhere by continuity. For \(\gamma=(x,y,z)\),
\[
|\gamma'|^2=\frac{z^2d^2}{\lambda}+\lambda(\beta')^2+d^2
=\frac{d^2+c^2/z^2}{\lambda}=1.
\]
Thus \(T=\gamma'\) and \(N=\gamma\times T\) complete an orthonormal frame. Since \(N_3=\lambda\beta'=c/z\), the third component of \(T'=-\gamma+\kappa N\) gives \(\kappa=c/z^2\), and \(N'=-\kappa T\). Rotating the third coordinate of \(N\) gives a global unit normal with principal derivatives \(-\kappa,\kappa\). This yields the stated metric, minimality and \(|A|^2=2c^2/z^4\).

**PROVED — CORRECT, lines 50–76.** Put \(A=1/2+a\), \(D=1/2-a\), \(p=\sqrt{D/A}\). With \(q=\tan s\), the two integrands including the differential become
\[
\frac{c\,dq}{D+Aq^2},\qquad \frac{c\,dq}{A+Dq^2}.
\]
Since \(c=\sqrt{AD}\), the primitives vanishing at zero are \(\arctan(q/p)\) and \(\arctan(pq)\). Both tend to \(\pi/2\). The identity
\[
\frac{c}{z\lambda}-\frac c\lambda=\frac{c}{z(1+z)}
\]
puts the difference strictly between \(0\) and \(c/z^2\). Thus \(\pi/2<\beta(\pi/2)<\pi\), and \(y>0\) for \(0<s\le\pi/2\).

Directly differentiating \(y\) gives
\[
G=yz'-zy'=\frac{d\sin\beta-c\cos\beta}{\sqrt{\lambda}}.
\]
This changes from negative to positive between the endpoints. The vector identity \(ze_3=z^2\gamma+zdT+cN\) gives \(y''=-hy'-2y\). At a zero of \(G\), \(y'=hy\), and
\[
G'=yd'-zy''=y(d'+2z+d^2/z)=y/z>0.
\]
Every zero is an upward crossing, so exactly one occurs in \((0,\pi/2)\). The implicit function theorem applies to \(S\). At contact \(c\cos\beta=d\sin\beta<0\), so \(x(S)<0\). In \(x'=(a\sin 2s/\sqrt\lambda)\cos\beta-\sqrt\lambda\,\beta'\sin\beta\), both terms are negative there.

Since \(e\cdot N=G=0\), \(e\cdot\gamma=\cos R\) and \(e\cdot T<0\), one has
\[
e=\cos R\,\gamma-\sin R\,T,\qquad x'(S)=-\sin R,\qquad d(S)/z(S)=\cot R<0.
\]
This also identifies the outward radial direction with \(+\partial_s\) at \(S\). Reflection gives \(-\partial_s\) at \(-S\). The sign agrees with the source even beyond the hemisphere.

### Fourier decomposition and the maximal annulus

**PROVED — CORRECT, lines 78–88.** For the metric \(ds^2+z^2d\theta^2\), the Laplacian is \(z^{-1}\partial_s(z\partial_s)+z^{-2}\partial_\theta^2\). A smooth kernel element therefore has real Fourier coefficients satisfying
\[
(zu')'+\frac{Q-k^2}{z}u=0,\qquad
Q=2(z^2+c^2/z^2)=2(1-d^2).
\]
At the negative endpoint, \(-u'(-S)=\cot R\,u(-S)\) becomes \(u'(-S)=h(-S)u(-S)\), since \(h\) is odd. At the positive endpoint the equation is \(u'(S)=h(S)u(S)\). A zero value at \(S\) forces zero derivative there. Uniqueness for the regular linear ODE makes evaluation at \(S\) injective on the right-Robin solution space. Its dimension is at most one **across both parities** for each \(k\).

**PROVED — CORRECT, lines 90–97.** Multiplication by \(u\) and integration give
\[
\int_{-S}^S\left[z(u')^2+\frac{k^2-Q}{z}u^2\right]ds
=[zuu']_{-S}^S
=d(S)\bigl(u(S)^2+u(-S)^2\bigr).
\]
For \(k\ge2\), \(k^2-Q\ge2\). The right side is nonpositive and the left side is strictly positive for any nonzero solution. This excludes every such frequency, including \(k=2\).

**PROVED — CORRECT, lines 99–105.** The first component of the frame identity above gives \(x''+hx'+2x=0\). Using \(d'\) and \(d^2\) gives
\[
h'=d'/z-d^2/z^2=2c^2/z^4-1/z^2.
\]
Differentiating the coordinate equation shows that \(u=x'\) solves \(u''+hu'+(2+h')u=0\), the required \(k=1\) equation. At \(S\),
\[
u'-hu=-2(x+hx')=-2(\cos R-\cot R\sin R)=0.
\]
Oddness gives the left condition and \(u(S)=-\sin R\ne0\). The identity \(\gamma\times N=-T\) gives \(yN_3-zN_2=-x'\). Thus rotations in coordinate planes \(23\) and \(24\) give the two independent angular factors up to sign. Rotation in plane \(34\) is tangent. The one-endpoint bound excludes an additional radial solution.

**PROVED — CORRECT, lines 109–131.** With \(\partial_a\gamma=gT+wN\) at fixed \(s\), differentiating in \(s\) and using \(T\cdot\partial_a T=0\) yields
\[
g'=\kappa w,\qquad \partial_aT=-g\gamma+qN,\qquad
q=w'+\kappa g,\qquad \partial_aN=-w\gamma-qT.
\]
The normal components of \(\partial_s\partial_aT\) and \(\partial_a T'\) give \(q'=\partial_a\kappa-w\). Differentiating \(\kappa=N_3/z\) gives
\[
\partial_a\kappa=-w-hq-\kappa(gh+\kappa w)
=-(1+\kappa^2)w-hw'-2h\kappa g.
\]
Also \(q'=w''-2h\kappa g+\kappa^2w\), so
\[
w''+hw'+2(1+\kappa^2)w=0.
\]
The component parities of \(N\) and \(\partial_a\gamma\) make \(w\) even. At zero, \(x=\sqrt{1/2-a}\), \(z=\sqrt{1/2+a}\), and
\[
w(0)=(-z,0,x)\cdot(-1/(2x),0,1/(2z))=1/(2c).
\]
This spans the even initial data. Pulling the moving interval back to a fixed interval adds a tangential term to the variation, so its normal component is still \(w\).

At \(S(a)\), differentiation of \(e\cdot\gamma(S)=\cos R\) gives \(g+S'=R'\) since \(\sin R>0\). Differentiating \(e\cdot N(S)=0\) gives
\[
0=-w\cos R+(q+\kappa S')\sin R,\qquad
w'(S)-h(S)w(S)=-\kappa(S)R'(a).
\]
The factor \(\kappa(S)>0\) proves both directions of the criterion. Evenness handles the other end.

**PROVED — CORRECT, lines 11–23 and 131.** At any critical point, \(w\) occupies the single available radial dimension for \(k=0\). The rotations occupy both real angular dimensions for \(k=1\). All larger frequencies vanish. Completeness of the trigonometric system on each circle gives precisely
\[
\ker(L,B_R)=
\mathop{\mathrm{span}}\nolimits_{\mathbb R}\{w,\ x'\cos\theta,\ x'\sin\theta\}.
\]
In particular, the answer to Problem 6.4 follows even without the later odd-mode estimate. Every interior maximizer is critical by differentiability. The source’s existence statement suffices, with no assumption on the number or order of maxima.

### Noncritical parameters and endpoint

**PROVED — CORRECT, lines 133–137.** Differentiation gives \(d''=-(1+3c^2/z^4)d\). As \(hd'=(c^2/z^4-1)d\), this is the \(k=0\) equation. Since \(d(0)=0\) and \(d'(0)=-2a/z(0)\ne0\), it spans the odd initial data. Its defect is
\[
d'-hd=\frac{c^2}{z^3}-z-\frac{1-z^2-c^2/z^2}{z}
=\frac{2c^2-z^2}{z^3}.
\]

**PROVED — CORRECT, lines 139–153.** For \(t=\arcsin(2a)\), \(s_0=\pi/4+t/2\), one has
\[
\cos 2s_0=-2a,\quad \sin 2s_0=2c,\quad
z(s_0)^2=2c^2,\quad \tan s_0=1/p.
\]
The two angle primitives give
\[
\beta(s_0)<\arctan(1/p^2)+\pi/4
=\pi/2+\arctan(\sin t)<\pi/2+t.
\]
The equality uses \(\tan(\pi/4+\arctan b)=(1+b)/(1-b)\) with \(0<b=\sin t<1\), so the angle stays on the principal branch. This also verifies the derivative argument on line 146. Further,
\[
\alpha=\arctan\frac{a\sin(2s_0)}{cz(s_0)}
=\arctan(\sqrt2\tan t)\in(t,\pi/2).
\]
Since \(\beta(s_0)>0\), both inequalities \(-\pi/2<\beta(s_0)-\alpha<\pi/2\) follow. Therefore
\[
G(s_0)=-\frac{c\cos(\beta(s_0)-\alpha)}
                 {\sqrt{\lambda(s_0)}\cos\alpha}<0.
\]
The unique upward crossing satisfies \(S>s_0\). Strict decrease of \(z^2\) on \((0,\pi/2)\) gives \(z(S)^2<2c^2\). Thus the odd defect is strictly positive throughout the open branch. The strict statements use \(a>0\) and \(c>0\), exactly as required.

**PROVED — CORRECT, line 155.** Reflection takes \(u(s)\) to \(u(-s)\) and interchanges the two Robin conditions because \(h\) is odd. Projecting onto each parity therefore preserves the boundary problem. At a noncritical parameter the even defect criterion and the odd estimate together force the entire zero mode to vanish. The remaining space is the two-dimensional rotation space. This also rules out cancellation of defects between parities.

**PROVED — CORRECT, line 159.** At \(a=0\), \(z=1/\sqrt2\), \(\beta=\sqrt2s\), \(G=-\cos(\sqrt2s)/\sqrt2\), \(S=\pi/(2\sqrt2)\), and \(h=0\). The mode equation is \(u''+(4-2k^2)u=0\). At \(k=0\) the even and odd Neumann tests require respectively \(\sin(2S)=0\) and \(\cos(2S)=0\). Both fail since \(2S=\pi/\sqrt2\in(\pi/2,\pi)\). At \(k=1\), \(\sqrt2 S=\pi/2\), so only \(\sin(\sqrt2s)\) survives. At \(k\ge2\) the energy identity has zero boundary term and positive integrand for a nonzero solution. This gives two real fields. The separate endpoint calculation is necessary because \(d\equiv0\) there.

## Program and output verification

**PROVED — CORRECT, `paper.md` line 161 and `programs/algebra.py` lines 5–68.** The symbolic differentiation rules use \(U'=2B\), \(B'=1-2U\), \(B^2=U(1-U)-c^2\), \(I'=\cos(2s)/z\), and \(x''=-hx'-2x\). All agree with the profile. Reduction modulo the monic relation in \(B\) after substituting \(U=r^2\), \(r>0\), suffices for the tested identities. The denominators in the original expressions are regular for \(a>0\), \(z>0\).

For an independent check of the extra even solution, let \(Y=\cos 2s\), \(I=\int_0^sY(v)/z(v)\,dv\), \(E=Y-dI\). Then \(E(0)=1\), \(E'(0)=0\), and
\[
\begin{aligned}
z(Ed'-dE')
&=Y(zd'+d^2)-zdY'\\
&=Y(1-2z^2)-(-a\sin2s)(-2\sin2s)=-2a.
\end{aligned}
\]
Differentiating this constant Wronskian and using the equation for \(d\) proves the equation for \(E\) wherever \(d\ne0\), then everywhere by continuity. In particular \(E=2cw\). Lines 40–50 test specific algebraic identities and mutations, with the flux identity specialized to the rotation solution. Lines 54–68 test the primitives, angle derivative and threshold. The general energy estimate and the strict angle comparison follow analytically above.

**COMPUTED — CORRECT, `programs/shoot.py` lines 7–95, `output/algebra.txt` and `output/shoot.txt`.** I ran both supplied programs sequentially with assertions enabled and compared their captured standard output with the saved text. Both matched exactly. Independently computing SHA-256 for each entry of `SHA256SUMS` gave seven matches.

The event is \(yz'-zy'=0\) with positive crossing direction. The analytic uniqueness argument justifies taking the first such event. The frequency indexing assigns each consecutive pair of even and odd solutions to a single \(k\). The initial conditions normalize \(u_{\rm even}(0)=1\), \(u_{\rm odd}'(0)=1\) with the other datum zero. The weighted Wronskian is consequently \(z(0)\). The derivative comparison uses
\[
\frac{E'(S)-h(S)E(S)}{2c}+\frac{c}{z(S)^2}R'(a)=0.
\]
The odd normalization multiplies the unit-derivative solution by \(-2a/z(0)\) to recover \(d\). The reversed-sign test uses the odd \(k=1\) pair, and the wrong-frequency test uses the odd \(k=2\) pair. The extra centered-difference assertion at lines 90–94 divides a radius difference of magnitude below \(2\cdot10^{-12}\) by \(2\cdot10^{-6}\), as claimed.

**COMPUTED — CORRECT, independent examples for line 161.** I wrote `audit.py` from the definitions. It computes \(\beta\) by composite Simpson quadrature, bisects the sign change of \(yz'-zy'\) on \([0,\pi/2]\), and integrates the eight radial initial-value problems by fixed-step fourth-order Runge–Kutta in the variables
\[
u'=P/z,\qquad P'=(k^2-Q)u/z.
\]
The initial pairs are \((1,0)\) and \((0,1)\) for \((u,P)\). Thus the odd column below uses \(u'(0)=1/z(0)\). For each solution the reported defect is \(D=(P(S)-d(S)u(S))/z(S)\). I used 4,096 and 8,192 subintervals, increased to 32,768 and 65,536 at \(0.499\). The table gives the finer run, rounded.

| \(a\) | \(S\) | \(R\) | \(D_{0,\mathrm{even}}\) | \(D_{0,\mathrm{odd}}\) | \(D_{1,\mathrm{odd}}\) |
|---:|---:|---:|---:|---:|---:|
| 0 | 1.110721 | 1.570796 | −1.591386 | −0.856589 | \(1.64\,10^{-13}\) |
| 0.01 | 1.122606 | 1.586614 | −1.591415 | −0.871076 | \(3.74\,10^{-15}\) |
| 0.10 | 1.225340 | 1.720343 | −1.586826 | −1.037393 | \(-9.86\,10^{-15}\) |
| 0.25 | 1.380800 | 1.904097 | −1.423447 | −1.546300 | \(-8.58\,10^{-16}\) |
| 0.35 | 1.472068 | 1.983535 | −0.819620 | −2.259363 | \(1.38\,10^{-14}\) |
| 0.40 | 1.512391 | 1.996812 | 0.055044 | −2.933764 | \(4.73\,10^{-14}\) |
| 0.45 | 1.547199 | 1.968745 | 2.514486 | −4.356690 | \(3.21\,10^{-15}\) |
| 0.48 | 1.563769 | 1.895412 | 8.387103 | −7.028599 | \(7.91\,10^{-13}\) |
| 0.49 | 1.568010 | 1.837129 | 16.01034 | −9.980849 | \(5.51\,10^{-12}\) |
| 0.499 | 1.570674 | 1.692128 | 89.42996 | −31.62160 | \(-4.00\,10^{-13}\) |

At all ten values both defects for each of \(k=2,3\) were positive. Reversing the Robin sign for odd \(k=1\) gave a nonzero residual of magnitude above \(10^{-4}\) at each positive sample. At the eight positive paper samples the discrepancy between \(-z(S)^2D_{0,\mathrm{even}}/(2c^2)\) and the centered radius slope with step \(10^{-6}\) was below \(2.1\cdot10^{-8}\) in both refined runs.

For a complete example at the additional zero, 37 bisections from \([0.35,0.40]\) gave \(a\simeq0.39786244714596\), \(S\simeq1.51076365614\), \(R\simeq1.99684506150\). The finer run gave the pairs of defects in order \(k=0,1,2,3\),
\[
(-2.40\cdot10^{-12},-2.8960643),\quad
(-2.0525737,-1.71\cdot10^{-16}),\quad
(118.70042,80.85571),\quad
(3655.98161,1374.94252).
\]
The centered radius slope was approximately \(5.0\cdot10^{-9}\). The supplied shooting program returned \(a\simeq0.39786244714605\). Neither computation establishes uniqueness or global maximality of this particular numerical root.

## What failed

**COMPUTED.** My initial 512-step run exceeded the \(10^{-8}\) absolute tolerance on the odd \(k=1\) defect at \(a=0.48\). With 4,096 steps the same test passed through \(0.49\) and failed at the added \(0.499\). Refining the mesh as described above resolved both failures. At \(0.499\) the radius slope from the fixed \(10^{-6}\) difference step still differed from the defect prediction by about \(8.3\cdot10^{-6}\). This extra point lies outside the paper’s finite-difference sample. No finite check is used to prove a continuum statement.

**OPEN — access limitation.** The live PDF request failed. I used the archived full-text copy bearing the cited v5 identifier and date for the source comparison.

## What I did not check

- I did not independently reproduce the search history at line 163 or the historical review-status statements at line 5.
- I did not reprove all of the source’s results. I used Theorem 5.13(i) for existence of an interior maximizer.
- I did not certify floating-point error bounds, determine the number or multiplicity of critical points, or investigate higher branches.
- I checked the digests and reran the two programs sequentially in one Python process. I did not run the shell wrapper itself or perform a formal proof verification.
