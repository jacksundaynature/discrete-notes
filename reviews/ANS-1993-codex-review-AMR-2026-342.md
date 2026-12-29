# Independent referee report on *Instability of closed spatial p-elasticae*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-342](../papers/spatial-elastica-instability/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer independently checked the Hessian counts and shifted discrete indices. The overlap reviewer integrated the three-period example separately and tested the second variation using Fourier modes. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `a4ecfb070a5d228c4174bf41927c523f27e0c2d24889491e8e8c00e2e7396541`.

CORRECT

**PROVED — CORRECT.** For every \(1<p<\infty\) and \(L>0\), the once-covered circle is the only fixed-length local minimum among closed \(W^{2,p}\) immersions in \(\mathbb R^3\), up to rigid motions and reparametrization. Every other closed critical curve admits an exactly length-preserving closed variation with strictly negative second derivative of \(\mathcal B_p\). For a nonplanar critical curve, the least curvature period \(P\) exists, \(m=L/P\) is an integer at least three, and the constrained index is at least \(2m-4\). The proof covers inflections, possible changes of plane at zero curvature, and multiple covers. I found no missing case or estimate requiring repair.

**COMPUTED — CORRECT.** Both supplied programs reproduced their saved outputs exactly. Independent calculations reproduced the Hessian counts and the shifted discrete indices. The index bound follows from the analytic argument alone.

**OPEN — Scope of the computation.** The floating-point experiment leaves the exact continuum index of the illustrated orbit undetermined. The manuscript makes this limitation explicit.

Line references below are to `paper.md` unless another file is named.

## 1. Source and quantifiers

**PROVED — CORRECT, lines 9–20 and 213.** I read the supplied v1 HTML and checked the corresponding text at `source.txt` lines 125–134, 139–144, 1207–1213 and 1264–1265. Definition 1.2 uses periodic \(W^{2,p}\) immersions and all smooth periodic displacements, with a single real length multiplier. Definition 1.1 uses compactly supported interior tests. Remark 5.8 concerns spatial instability and refers to the once-covered circle as the stability exception in the quadratic case. The conjecture is quoted accurately. The manuscript specifies the \(W^{2,p}\) local-minimum interpretation and proves a negative second derivative as well. The remark itself gives no index formula. [Gruen, v1, Definitions 1.1–1.2 and Remark 5.8](https://arxiv.org/html/2609.02073v1#S5.Thmtheorem8)

Theorem 1.3 gives the nonplanar examples in three dimensions. Section 5, Step 1 gives the increment \(-2\pi n/m\) per full oscillation, and Step 2 gives strict monotonicity of the radius on each half-oscillation with radius strictly increasing as a function of positive curvature. Thus the oscillation is a least curvature period. Coprimality gives \(m\) periods for the constructed traversal. A \(j\)-fold cover has \(jm\) such periods. The claimed bound for \((1,3)\) is \(2\). The proof uses neither uniqueness of the constructed branches nor a classification of all nonplanar examples. [Gruen, Theorem 1.3 and Section 5](https://arxiv.org/html/2609.02073v1)

## 2. Stationarity, regularity and admissible variations

**PROVED — CORRECT, lines 26–44.** In one dimension \(W^{2,p}\) embeds into \(C^1\). The continuous speed of an immersion has a positive minimum. Its arclength map has derivative in \(W^{1,p}\), and the reciprocal speed composed with the inverse gives the inverse derivative in \(W^{1,p}\). In the second derivative of a composition, the term containing the outer second derivative is controlled by change of variables and the term containing the inner second derivative by the bounded outer first derivative. This gives the required continuity in both parametrizations. The projected acceleration and speed factors in line 26 depend smoothly on the velocity away from zero, and \(v\mapsto\int|v|^p\) is \(C^1\) on \(L^p\). Density therefore permits the stated primitives as tests. Dilation differentiates length to \(L\ne0\), so the constrained multiplier exists at each local minimum.

For \(X\perp T\) of zero mean, a periodic primitive has first speed derivative \(T\cdot X=0\) and first unit-tangent derivative \(X\). Consequently \(\int W\cdot X'=0\). If a constant vector \(v\) annihilates all tangent means, testing with \(v-(v\cdot T)T\) gives \(\int|v-(v\cdot T)T|^2=0\). A nonzero \(v\) would force continuous \(T\) to be constant, violating closure. This proves surjectivity and produces \(F\).

Project a periodic test \(V\) to \(V-(V\cdot T)T\). Since \(W\cdot T=0\) and \(W\cdot T'=k^p\), one obtains
\[
\int W\cdot V'=\int [F+(k^p-h)T]\cdot V .
\]
Thus \(W'=(h-k^p)T-F\in L^1\). The continuous representative of \(W\) gives continuous \(T'=|W|^{q-2}W\), and then continuous \(W'\). The identity
\[
(|W|^q/q)'=T'\cdot W'=-h'
\]
also holds at zeros because \(q>1\). Integrating and using closure gives the stated \(A>0\). Zero energy would give a constant tangent.

**PROVED — CORRECT, lines 46–62.** For a unit-tangent family with initial derivative \(X\) and acceleration \(Z\), one has \(T\cdot Z=-|X|^2\). On the varying region the second derivative of \(E-F\cdot\int T\) is
\[
\int X'\cdot DX'+\int(W\cdot Z'-F\cdot Z)
=\int X'\cdot DX'+\int(h-k^p)|X|^2.
\]
This checks the multiplier sign and retains the component \(X'\cdot T=-X\cdot T'\).

For a nonnegative bump \(\rho\) positive on a subinterval where \(k>0\), the matrix \(\int\rho(I-T\otimes T)\) is positive definite by the projection argument above. Its three columns supply the required mean corrections even in a small interval between joins. The normalized family has invertible mean derivative in those three parameters, and zero derivative in each initial mean-zero direction. The implicit coefficients therefore have zero first derivatives. Integration gives periodic unit-speed curves of length \(L\). On the compact support of the changes, \(k\) has a positive minimum and stays positive for small parameters. Elsewhere the tangent is fixed. This justifies twice differentiating even for \(1<p<2\).

Convolution of a finite basis, projection and correction of its means converge in \(H^1\) on a common compact subset of \(k>0\). The coefficient functions of \(Q\) are bounded there, so the finite Gram matrices converge. Strict negativity survives and the multiparameter construction realizes those directions jointly.

## 3. Geometry and the minimum number of periods

**PROVED — CORRECT, lines 66–89.** For \(F=0\), the first integral gives positive constant \(k\), hence \(T''=-k^2T\). For \(F\ne0\), differentiation gives \(M'=e\times T\). A planar solution has \(F\) parallel to its plane by the equation for \(W'\), so \(c=0\). Conversely, for \(c=0\) and \(k>0\), the plane spanned by \(T,W\) contains \(F\) and is invariant by uniqueness there.

At a zero with \(A<d\), \(|W'|^2=d^2-A^2>0\). All zeros are isolated, and the zero set is closed on a compact circle, hence finite. The adjoining planes contain the same independent \(T,F\). For \(A>d\) there are no zeros.

The potentially degenerate case \(A=d\) also works. Each positive-curvature component between zeros traverses one full turn because the angle is strictly monotone and returns to \(e\) only at a multiple of \(2\pi\). Its duration has endpoint behavior proportional to \(\int_0^\epsilon t^{-2/p}\,dt\), infinite for \(p\le2\). For \(p>2\), pairing \(x=\cos t>0\) with \(-x\) gives the strictly positive contribution
\[
x\big[(1-x)^{-1/p}-(1+x)^{-1/p}\big].
\]
The integrals converge. The zero set contributes its measure since \(T=e\) there. Countable additivity applies because \(|e\cdot T|\le1\) on a finite interval. Even a zero set of positive measure with no intervals cannot restore closure.

**PROVED — CORRECT, lines 91–120.** One may choose the ambient orientation to make \(c>0\). From \(W=duN\) one gets \(e\cdot N=-u'\), \(u\tau=-c/u\), and hence
\[
z_u=-k,\qquad u''=kz+c^2/u^3,\qquad
(u')^2=1-z^2-c^2/u^2.
\]
A constant solution would have zero mean height \(z=0\), contradicting the second equation. The scalar equation is smooth for \(u>0\). A stationary point with \(u''=0\) would give equilibrium data and force constancy. Reflection at consecutive extrema yields one strictly increasing and one strictly decreasing arc per least period. All minima are separated by this period, so \(L=mP\). The mean of \(z\) over each period vanishes, forcing \(0<a<1\) at the minimum and \(u_0>c\).

The triple product \(M\times(e\times T)=-cT\) gives the displayed angle derivative. Subtracting the weight at \(u_*\) gives a strictly positive integral of \(z[(u^2-c^2)^{-1}-(u_*^2-c^2)^{-1}]\). Thus \(\Delta<0\). On \(u_0<u<u_*\), the map \(x\mapsto x/\sqrt{1-c^2/u^2-x^2}\) increases for \(0\le x\le a\). The comparator is defined because \(c^2/u^2<1-a^2\) there. At \(u_0\) its radicand has strictly positive derivative \(2c^2/u_0^3\), giving an integrable singularity. The two substitutions in line 120 yield
\[
\int_0^\infty \frac{a}{1+a^2t^2}\,dt=\frac{\pi}{2}.
\]
The omitted tail is positive, so \(-\pi<\Delta<0\) strictly. The closed, nonvanishing horizontal projection of \(M\) has \(m\Delta\in2\pi\mathbb Z\), excluding both \(m=1\) and \(m=2\).

## 4. Index from both families

**PROVED — CORRECT, lines 124–155.** Differentiating the fixed-force system under either symmetry gives
\[
(DX')'=(h-k^p)X+\delta(h-k^p)T .
\]
Pairing with a tangent field cancels the interior term in \(Q\). At an extremum \(r\), the \(N\)-coefficient of \(J_r\) vanishes and its derivative vanishes because \(u'=0\). The remaining derivative is \(u''B\), giving the nonzero flux \(k_r^{p-2}u''B\). The other family's value is along \(N\). Hence all endpoint pairings vanish, including those between overlapping pieces from distinct families. Integration by parts differentiates the uncut solution on its own interval and requires only continuity and \(H^1\) regularity of the test.

Each piece has zero axial mean by equality of endpoint \(z\)'s. Thus the admissible coefficient space has dimension at least \(2m-2\). Summing each entire family gives zero mean by closure and periodicity. For arbitrary smooth mean-zero tests the pairing of a coefficient list is the sum of its flux jumps. At any one join choose a projected bump with value \(B\) there, zero at all other joins, and correct its integral in a join-free interval. This isolates one coefficient difference with a nonzero multiplier. Hence the kernel on lists consists exactly of the two familywise constants, even if the horizontal means have rank below two.

On a complement the functionals are independent, so their joint map onto \(\mathbb R^\ell\) is surjective by finite-dimensional duality. Choose tests with pairing matrix \(-I\). The perturbed matrix has largest eigenvalue at most \(-2\varepsilon+\varepsilon^2\|Q_{YY}\|\), strictly negative for sufficiently small positive \(\varepsilon\). Smoothing and exact closure now give at least \(2m-4\) smooth negative directions. The argument works at \(m=3\), where one family alone can lose all its guaranteed directions.

## 5. Planar solutions and the minimum

**PROVED — CORRECT, lines 159–181.** If \(k>0\) everywhere, the planar tangent makes a nonzero integer number of full turns and \(A>d\). Pairing opposite cosines with weight \((A-d\cos\theta)^{-1/p}\) gives positive axial displacement in either traversal direction. Thus there are zeros and \(0<A<d\). At a zero the signed momentum \(W\cdot\partial_\theta T\) has derivative \(d\sin\theta\ne0\). It changes sign, so the allowed interval is traversed in both directions. Its central closed subinterval lies strictly inside the turns since \(\alpha>\pi/2\).

For a constant plane normal \(B\), \(DB=k^{p-2}B\). Substitution of \(\phi=\cos t\) and \(U_t=-d\sin t/k\) gives
\[
Q=\int_{-\pi/2}^{\pi/2}
\left[-U(\sin t\cos t)_t-\frac{d\cos^3t}{k}\right]dt
=-d\int_{-\pi/2}^{\pi/2}\frac{\cos t}{k}\,dt<0.
\]
Both orientations use the positive measure \(|dt|/k\). If the two field integrals are \(I_1 B,I_2 B\), both \(I_j>0\), take \(I_2X_1-I_1X_2\). The supports are disjoint, the mean vanishes, and the quadratic form is strictly negative. The endpoints of these supports have \(k^p=qA>0\), which resolves the singular case \(p<2\).

**PROVED — CORRECT, lines 183–191.** On a circle the equation forces \(F=(F\cdot T)T\) for every \(s\), hence \(F=0\). The first normal cosine gives the displayed negative value for every \(n\ge2\). For a general immersion with total curvature below \(2\pi\), each half of the spherical tangent path has length below \(\pi\). The distances from any tangent to its half's endpoints sum to less than \(\pi\). Their cosine sum is strictly positive by the sum-to-product formula, contradicting zero mean. Hölder then gives the claimed energy bound. Equality requires \(k=2\pi/L\) almost everywhere, so \(T\in H^1\) and equality holds in the zero-mean Fourier inequality. Writing \(T=v\cos(2\pi s/L)+w\sin(2\pi s/L)\), unit length at phases \(0,\pi/2,\pi/4\) gives \(|v|=|w|=1\) and \(v\cdot w=0\). Integration gives precisely a once-covered circle, which attains the bound.

## 6. Programs and examples

**COMPUTED — CORRECT, line 195 and `programs/exact.py` lines 23–105.** All seven listed SHA-256 digests matched. I ran both programs separately with bytecode writing disabled and compared captured stdout with the saved files byte for byte.

My independent `localchecks.py` used rational stereographic coordinates. At a point with \(T'=kN\), let \(X=xN+yB\) and \(X'=-kxT+rN+sB\). In a fixed stereographic chart centered at \(T\), the coordinate at the point is \(w=t(x,y)/2\), with spatial derivative
\[
w_s=\tfrac12(k+tr+kt^2(x^2-y^2)/4,\ ts+kt^2xy/2)
\]
through second order, using a frame parallel in the sphere at that point. Expanding \(4|w_s|^2/(1+|w|^2)^2\) and the force term gave 17,496 agreements and 10,368 reversed-sign mismatches on the six exponents and the release grid. Independently, the total is \(6\cdot2\cdot3\cdot3\cdot2\cdot81\). A sign reversal matters exactly for \(h\ne0\) and \((x,y)\ne(0,0)\), giving \(6\cdot2\cdot2\cdot3\cdot2\cdot72\).

For the synthetic matrices, the two mean rows are independent and kill both constant lists. The cyclic differences have exactly those two lists as kernel, proving restricted rank \(2m-4\). With one family at \(m=3\), the two mean rows leave only constants. I also tested rotating synthetic means for every \(3\le m\le30\) and every integer \(0<n<m/2\), using a singular-value threshold of \(10^{-9}\) for the restricted jumps. All gave \(2m-4\). The planar program's 80 cases are \(10\cdot2^3\), with 72 nonzero-cosine controls. In an additional 128-node quadrature experiment at \(p=1.1,1.5,2,3,5,15\), the two planar expressions agreed within \(2.1\cdot10^{-14}\) and were strictly negative. These are finite tests.

**PROVED — CORRECT, lines 197–205 and `programs/orbit.py` lines 12–85.** The azimuth derivative follows from \(e\cdot(T\times T')=ck/u\). The discrete edge Hessian for \(D_i=(T_{i+1}-T_i)/\delta\) uses
\[
A_i=|D_i|I+D_iD_i^\top/|D_i|.
\]
Normalization contributes the diagonal potential
\[
-T_i\cdot\left[(|D_{i-1}|D_{i-1}-|D_i|D_i)/\delta-F\right].
\]
These agree with the code's edge signs and force term. The mean map has rank three because the sampled tangents are not all collinear. On a complementary three-space the bordered matrix pairs those coordinates invertibly with the multipliers. After eliminating cross terms by shifting the multipliers, that block is congruent to \(\left(\begin{smallmatrix}0&I\\I&0\end{smallmatrix}\right)\), giving three additional negative eigenvalues even if the restricted form has a kernel.

**COMPUTED — CORRECT, lines 197–205 and `programs/orbit.py` lines 88–96.** I used the recorded \(a=0.8013007881336113\), \(K=0.10297864420756266\), \(H=11.894063617456735\). Independent 96-node quadrature gave \(u_1\simeq9.04573831566705\), half-period \(11.89406361745591\), axial half-displacement \(3.31\cdot10^{-11}\), and full-period angles approximately \(-2.094395102406\) for \(M\) and \(4.188790204763\) for \(T\).

My `independent.py` integrated the Cartesian \(T,W\) equations from \(T=(\sqrt{1-a^2},0,a)\), \(W=(0,K^2,0)\) with \(F=(0,0,K^2)\). It used Householder tangent bases and the unrestricted shifted matrix \(G\), dividing out the positive spacing. For the mean matrix \(C\), subtracting the negative inertia of \(CG^{-1}C^\top\) from that of \(G\) gives the constrained count by the \(G\)-orthogonal splitting into \(\ker C\) and \(\mathop{\mathrm{range}}\nolimits(G^{-1}C^\top)\) when both matrices are nonsingular. The numerical factorizations had matching row and column permutations, maximum entrywise factorization residual below \(7\cdot10^{-13}\), and solve residual below \(6.3\cdot10^{-11}\).

| Mesh | Supplied run, largest tangent gap component | Independent \(+10^{-4}\) | Independent \(-10^{-4}\) | Independent \(+5\) |
|---:|---:|---:|---:|---:|
| 600 | \(2.051\cdot10^{-6}\) | \(5-2=3\) | \(7-0=7\) | — |
| 1200 | \(1.282\cdot10^{-7}\) | \(5-2=3\) | \(7-0=7\) | — |
| 2400 | \(7.998\cdot10^{-9}\) | \(5-2=3\) | \(7-0=7\) | \(0-0=0\) |

The independent Cartesian final tangent gap was about \(8.14\cdot10^{-11}\). The two integrations have different numerical errors. The recorded bound \(3\cdot10^{-6}\) holds for all three supplied runs.

**PROVED — CORRECT, line 207, scope of the cited results.** The planar stability theorem allows circle covers under planar competition. The other cited papers concern spatial structure and pinned stability. The spatial normal variation in lines 183–189 is consistent with this distinction. [Miura and Yoshizawa, Theorem 2.9](https://arxiv.org/pdf/2301.08384) · [Gruen and Miura, spatial structure](https://arxiv.org/abs/2501.07987) · [Miura and Yoshizawa, pinned stability](https://arxiv.org/abs/2508.10314)

## What failed

**COMPUTED.** Reversing the multiplier sign failed in 10,368 cases. Reversing the planar axial term failed at every tested nonzero cosine. Keeping only one family at \(m=3\) left zero jump rank after the synthetic mean constraints. These controls behaved as reported. I found no counterexample to the theorem.

**OPEN.** Direct retrieval of the versioned arXiv HTML and PDF and the DOI redirect failed in the web tool. I used the supplied v1 HTML and text for the detailed source comparison. The unversioned arXiv abstract and the publisher's indexed listing were accessible. [arXiv record](https://arxiv.org/abs/2609.02073) · [Journal listing](https://londmathsoc.onlinelibrary.wiley.com/doi/10.1112/jlms.70781)

## What I did not check

**OPEN.** I did not audit the full journal text, the original quadratic minmax proof, the proof of the source's existence theorem, or the historical search and access log in lines 207–209. I did not run the shell wrapper, which creates temporary files in the read-only release directory. I checked the manifest and both program outputs directly. I did not certify orbit closure or spectral errors by interval arithmetic, determine the exact continuum index, or formally verify the proof.
