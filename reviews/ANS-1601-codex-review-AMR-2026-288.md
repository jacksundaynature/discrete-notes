# Independent referee report on *The area of the planar relative wet part*, an earlier draft

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of version 1 of [AMR-2026-288](../papers/relative-wet-area/paper.md) in a separate session of the same kind of system as the author. The reviewer found a counterexample to Theorem 2 in the draft and a miscount of the negative controls. The corrected fourth coefficient is strictly negative and equals −π/192 for the unit disk. Another separate OpenAI Codex session checked the corrected coefficient, the disk residual, the sample-size shift and the comparison with the classical multiplier. It independently checked disk examples and 84 beta integrals. The full revision, the expanded program and the publication edits were not reviewed again. The local link to the reviewer’s referee.py is rendered as a filename. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `4a792765fd7b2bec01022cc1b6b94436b8e4f8f97ca0a31bb63dfa41b5d35f08`.

WRONG

**PROVED — Theorem 2 has a counterexample.** For \(K=L\) the unit disk, the coefficient of \(\delta^4\) in the wet area is \(-\pi/192\). This contradicts `paper.md:53` and the conclusion at line 149. In fact, the fourth coefficient is strictly negative for **every** coincident pair in the stated class when \(k\ge4\).

**PROVED — The main expansion results survive.** Theorems 1, 3 and 4 are **CORRECT**. The integer-power expansion, remainder and first two coefficients of Theorem 2 are **CORRECT**. Deleting its vanishing assertion and correcting the inference at line 149 repairs the mathematical results. The counterexample to the classical multiplier and the mixed-contact obstruction are independent of the false assertion.

**COMPUTED — The supplied checks pass, but miss the counterexample.** The equal-disk test stops at degree three. The release also describes six negative controls where the program runs seven. My independent exact calculation gives the unit-disk coefficients through degree ten and verifies the unequal-disk mismatch for four radius ratios.

## 1. Theorem 2 — WRONG in part, with a general repair

### PROVED — Counterexample from the definition

`paper.md:47–53, 134–149`, especially line 53, “Every even coefficient beyond degree two vanishes.”

Take \(k=4\) and \(K=L=\{x\in\mathbb R^2:|x|\le1\}\). These boundaries satisfy every required smoothness and curvature condition. For a displacement of length \(r\) in the horizontal direction, a slice at ordinate \(y\) loses length \(\min(r,2\sqrt{1-y^2})\). Thus the loss \(\Phi\) satisfies
\[
\Phi(0)=0,\qquad
\Phi'(r)=2\sqrt{1-r^2/4},\qquad
\Phi(r)=2r-\frac{r^3}{12}+O(r^5).
\]
By rotation invariance and monotonicity, \(T_\delta\) is the disk of radius
\[
r=\frac{\delta}{2}+\frac{\delta^3}{192}+O(\delta^5).
\]
The intersection of all unit disks with centers of norm at most \(r\) is the disk of radius \(1-r\), since \(\max_{|m|\le r}|x+m|=|x|+r\). Consequently
\[
\boxed{\displaystyle
W(\delta)=\pi(2r-r^2)
=\pi\delta-\frac{\pi}{4}\delta^2
 +\frac{\pi}{96}\delta^3-\frac{\pi}{192}\delta^4
 +O(\delta^5).}
\]
The fourth term cannot be absorbed in the claimed error at \(k=4\). This example also applies at every higher smoothness order.

### PROVED — CORRECT expansion and corrected even coefficients

`paper.md:134–146` correctly gives, with radial angle \(\alpha\), unit vector \(e_0\), and normal angle \(\theta\),
\[
W=\delta\int\rho_L p\,d\theta
  -\frac{\delta^2}{2}\int R(e_0,\delta)^2\,d\alpha .
\]
The inference at line 149, “This proves Theorem 2 including its parity assertion,” fails because the second integral depends on \(\delta\). Its even dependence supplies coefficients at degrees \(4,6,\ldots\).

For completeness, the chord length along parallel lines is strictly concave on its transverse interval. The right endpoint is strictly concave and the left endpoint strictly convex by strict convexity of the body. Differentiating the sliced loss therefore gives the width minus the two depths of chords of length \(r\). With \(w=w_L(Je_0)\) and \(S=\kappa_L(Je_0)+\kappa_L(-Je_0)\), this gives
\[
\Phi(re_0)=wr-\frac{S}{24}r^3+O(r^5),\qquad
R(e_0,\delta)=\frac r\delta
=\frac1w+\frac{S}{24w^4}\delta^2+O(\delta^4)
\]
for \(k\ge4\). The remainder is uniform by compactness and positive curvature.

More generally, the chord-depth functions are even and jointly \(C^{k+1}\) in angle and signed half-length, as justified below. Dividing the sliced loss by \(r\) amounts to integrating these functions at scaled arguments. The resulting positive even factor is \(C^{k+1}\). The implicit function theorem applied to \(r=\delta R\) gives an even \(C^{k+1}\) factor \(R\). At zero the scaled curve is \(e_0/w\), with velocity-acceleration determinant \((w+w'')/w^3>0\). Uniform \(C^2\) convergence preserves positive curvature, and the normal angle has degree one since it differs from the radial angle by a periodic angle in \((-\pi/2,\pi/2)\). Inverting it gives an even \(C^k\) support factor \(p\). The radius of \(T_\delta\) is \(O(\delta)\), so the support difference with \(L\) has positive radius.

Taylor expansion of the displayed area identity now proves the degree-\(k\) expansion with \(O(\delta^{k+1})\) remainder, including at \(k=2\). Its first two terms are exactly those at line 50. The corrected rule for \(2m\le k\) is
\[
[\delta^{2m}]W=-\frac12\int [\delta^{2m-2}]R(e_0,\delta)^2\,d\alpha .
\]
In particular,
\[
\boxed{\displaystyle
[\delta^4]W=-\frac1{24}\int_0^{2\pi}
 \frac{\kappa_L(Je_0)+\kappa_L(-Je_0)}{w_L(Je_0)^5}\,d\alpha<0 .}
\]
For the unit disk this gives \(-\pi/192\) again. The all-orders conclusion for smooth bodies and the determinant scaling at lines 53 and 149 are **CORRECT**. A linear map with determinant modulus \(D_0\) sends the family of translates bijectively to the transformed family and multiplies all areas by \(D_0\), giving \(D_0W(\delta/D_0)\).

## 2. Source, definitions and scope — CORRECT

**PROVED — `paper.md:9–22, 47, 55–57, 216, 229, 306, 310`.** I read the source’s introduction, statements and concluding question. The intersection uses translates cutting off at most the specified absolute area. Replacing a fractional parameter by \(sA(K)\) is correct. The source treats the global curvature separation (1.1) and \(K=L\) in its two random theorems. Its concluding display has inconsistent final indexing, pairing \(f_k\) with \((k-1)/3\) after starting with \(f_2\) at \(2/3\). The paper explicitly states its interpretation and proves a sufficient remainder in both regimes. The source suggests an analogous integral relation and coefficient recovery. The disk comparison refutes direct use of the classical multiplier. Formula (7) requires additional geometry, as line 306 acknowledges. [Source, §§1 and 5](https://arxiv.org/pdf/2509.11702) · [Journal formulation](https://link.springer.com/article/10.1007/s00025-026-02760-y)

The mixed example addresses the broader smooth, relatively convex reading. For \(k=4\) that reading already requires the residual after the leading term to be \(O(\delta)\), which the example contradicts. It satisfies neither strict separation nor coincidence. The opening summary at line 9 accurately describes the expansion results after the parity correction.

The \(n^{-2/3}\) exponent identified at line 216 appears in the source’s Corollary 1.4. Its Theorem 1.3 gives a positive finite limiting expected vertex count. Equation (5) then forces a leading missed fraction of order \(n^{-1}\), as claimed in the review manuscript. [Source, p. 5](https://arxiv.org/pdf/2509.11702#page=5) · [Journal, Corollary 1.4](https://link.springer.com/article/10.1007/s00025-026-02760-y)

## 3. Support, chord and strict gap — CORRECT

### PROVED — Support and area, `paper.md:61–71`

For \(g+g''>0\), the derivative of \(gu+g'v\) projected on \(u(\alpha)\) equals \((g+g'')\sin(\alpha-\theta)\). The maximum occurs at \(\alpha\), giving support \(g\). The inequalities for membership in every \(L-m\) reduce to \(y\cdot u\le h_L-h_{T_\delta}\). When this difference has positive radius it is the support of the intersection. In both regimes \(F_0=K\), so \(F_\delta\subset K\). The determinant area integral gives \(A(h)=\tfrac12\int(h^2-h'^2)\). Subtracting \(A(h_K-q)\) from \(A(h_K)\) and integrating the cross term by parts proves (1). Compactness holds for \(\delta<A(K)\) since positive overlap puts the shift in \(L-K\) and translation loss is continuous.

### PROVED — Chord regularity and coefficients, `paper.md:73–94`

The endpoint equality divided by \(2a\) is the averaged slope equation. Its derivative in the center at zero is \(\kappa_M>0\). The slope is jointly \(C^{k+1}\) by the local defining-function quotient and the \(C^{k+1}\) inverse normal map. Thus the center and mean depth are even \(C^{k+1}\) functions of signed \(a\). Their values and first \(a\)-derivatives vanish at zero. Taylor’s integral formula leaves \(C^{k-1}\) after division by \(a^2\). Endpoint contributions cancel when differentiating the segment integral, yielding (2).

Writing \(H=A\xi^2+B\xi^3+C\xi^4+\cdots\), the curvature equation gives
\[
A=\kappa/2,\quad B=\kappa_s/6,\quad C=(\kappa_{ss}+3\kappa^3)/24 .
\]
The equal-depth condition gives \(s_M=-B a^2/(2A)+O(a^4)\). The fourth depth coefficient is
\[
C+A\left(\frac{-B}{2A}\right)^2+3B\left(\frac{-B}{2A}\right)
=C-\frac{5B^2}{4A}=E_M .
\]
For \(k=4\) the sixth space derivative is bounded. The fifth-degree term in the endpoint mean is \(O(a^6)\) because the center is \(O(a^2)\). This justifies the stated remainder.

### PROVED — Active translates, inversion and area, `paper.md:98–130`

The radius difference \(\rho_L-\rho_K>0\) gives a body \(M\) of support \(h_L-h_K\). Then \(L=K+M\), \(T_0=M\), and \(F_0=K\). Any contact at \(m=x_M(u)\) forces a support normal of \(M\) there, hence the unique normal \(u\). Compactness separates the boundaries outside fixed contact neighborhoods. Inside, the local graph difference has positive second derivative uniformly for small displacements. Aligning the two chord endpoints therefore cuts exactly the segment difference, with two transverse crossings.

At the fixed chord line, increasing \(m\cdot u\) strictly reduces the available outer segment area from \(B_L\), down to zero if necessary. Tangential displacement preserves that area. The loss above the line alone would then exceed \(B_K-B_L=\delta\). This proves global maximality. Differentiating the support inequality at equality gives \(q'=s_L-s_K\). Equation (2) gives \(q_\delta=1/(2a)\).

With \(\epsilon=\delta^{1/3}\), the even positive factor in \(\delta/a^3\) is \(C^{k-1}\). Solving the divided equation yields \(a=\epsilon C\) with \(C\) even and \(C^{k-1}\). Both \(q/\epsilon^2\) and \(q'/\epsilon^2\) have that regularity by the depth and center formulas. In particular \(q''=O(\epsilon^2)\) at the minimum \(k=2\). This is enough for positive floating radius and the uniform Taylor remainder in (1).

In detail,
\[
\delta=\frac{2d}{3}a^3+\frac{8e}{5}a^5+O(a^7),\quad
a=c\epsilon-\frac{4ec^3}{5d}\epsilon^3+O(\epsilon^5),\quad
q=b\epsilon^2+\frac{ec^4}{5}\epsilon^4+O(\epsilon^6)
\]
at the indicated fourth-coefficient regularity, using the space-coordinate estimates above. The coefficient of each new unknown in the divided recursion is \(2dc^2>0\). Substitution in (1) gives
\[
f_2=\int\rho_K b,\qquad f_3=0,\qquad
f_4=\int\left(\rho_K ec^4/5+\big((b')^2-b^2\big)/2\right).
\]
Taylor expansion of the even \(C^{k-1}\) factor \(W/\epsilon^2\) through degree \(k-2\) gives exactly the error \(O(\epsilon^{k+1})\). All integrals here use normal angle.

## 4. Random comparison — CORRECT

### PROVED — Level geometry and correction, `paper.md:153–172`

In the strict case each extremal shift belongs to the level, and the support has positive radius for sufficiently small cuts. Every boundary point of the convex hull is attained. On a ray from an interior point of \(T_0\), each point of \(K\) stays covered for an initial interval. This fills the hull and prevents a decrease in loss. At a positive partial loss the moving boundary meets the interior of \(K\), and its outward normal has positive scalar product with the ray velocity there by strict containment initially. A further displacement removes positive area. In the equal case the slicing argument already gives the full level.

A displacement of the shift by \(w\,dt\) removes signed area \(w\cdot n\,dt\,ds\) on the interior arc of \(\partial(L-m)\). The transverse crossing neighborhoods have error \(O(dt^2)\). The integral of \(n\,ds\) is the clockwise quarter-turn of the oriented chord, giving length \(2a\) and the outward level normal. Closing the two outer arcs by that chord gives \(B_K-B_L=\delta\). Hence
\[
W'=\int\frac{\rho_L-\rho_T}{2a}\,d\theta,\qquad
4\delta W'+D=2\int\frac{(B_K-\delta)\rho_T}{a}\,d\theta=G .
\]
This argument uses neither the incorrect parity statement nor an assumption that both segments are small.

### PROVED — Counting, Jacobian and Efron identity, `paper.md:174–184`

The feasible set has interior almost surely. A pair of distinct translates with overlapping interiors intersects transversely twice, since the strictly concave parallel chord length crosses the displacement once on either side of its maximum. The boundary arc of one inside the other has normals strictly within a semicircle by the supporting inequality and strict convexity. For a fixed constraint, restrict to one such interval. Every other interval of length less than \(\pi\) intersects it in a connected interval if nonempty. This proves the single-arc assertion. Conditioning on two samples excludes triples almost surely, and transversality excludes isolated active constraints. Thus feasible crossings and feasible arcs are equinumerous for \(n\ge2\).

An active arc supplies distinct supporting normals at its sample. Conversely, compactness of the inequalities implies that with only one tight normal, all strictly inward directions are feasible locally, forcing smoothness. At a nonsample corner \(y\), the two tight shifts would give two points of \(\partial(L-y)\) in the feasible set. The same interval argument gives an entire nontrivial arc there. It lies on the feasible boundary because every feasible shift contains \(y\). Finitely many distinct sample translates, each intersecting \(\partial(L-y)\) at most twice, cannot cover this arc. An interior point of an active arc permits an outward perturbation when its constraint is removed. A redundant constraint leaves its sample in the other points’ hull. Exchangeability now gives (5).

For fixed labels, subtracting the two output blocks of the map \((m,s,t)\mapsto(X(s)-m,X(t)-m)\) gives absolute Jacobian \(|\det(X'(s),X'(t))|\) in arc length. Counting all inverse images counts each feasible crossing. On the small-loss arc the turn is at most \(\pi\), so integrating over both endpoint orders gives
\[
2\int_I\det(X-X_{\rm start},dX)=4B_L.
\]
The level area element is \(\rho_T\,d\theta\,d\delta/(2a)\). Combining this with the probability for the other \(n-2\) samples proves (4), including its factor \(\binom n2\). The discarded region has bounded translation area and pair integral bounded by the squared perimeter, giving the claimed exponential bound. The zero-loss level contributes zero arc length.

### PROVED — Coefficients and orders, `paper.md:187–216`

For \(\beta>-1\), direct integration of a monomial gives
\[
\frac{\binom n2}{A_0^2}A_0^{\beta+1}
 \int_0^1 s^\beta(1-s)^{n-2}\,ds
=\frac{A_0^{\beta-1}}2
 \Gamma(1+\beta)\frac{\Gamma(n+1)}{\Gamma(n+\beta)} .
\]
Extending the local monomial costs exponential error. The same bound applied to the absolute remainder gives \(O(n^{1-\gamma})\) for an \(O(\delta^\gamma)\) remainder. The gamma quotient decreases in integer steps after its leading power, permitting successive inversion. The stated alternative cutoff estimate follows by summing the logarithm series from the first omitted term, with \(t/n\le n^{-3/4}\), then integrating a fixed polynomial against \(t^\beta e^{-t}\).

In the strict case \(B_M/a\) starts with \((2/3)\kappa_M a^2+(8/5)E_M a^4\). The \(\epsilon^2\) coefficient in \(D\) vanishes by \(\kappa_K(\rho_L-\rho_K)=d\rho_L\). The surviving degree-four terms are
\[
2\int\left[
 \frac23\kappa_K c^2(b+b'')
 +\frac85c^4\{E_K(\rho_L-\rho_K)-e\rho_L\}
\right]d\theta ,
\]
as displayed. Equation (6) then gives the stated \(z_1,z_2,z_3\) relations. The constant-radius factors have the \(C^{k-1}\) regularity of the divided chord functions. The \(q+q''\) contribution uses only \(C^{k-2}\) after extracting \(\epsilon^4\), sufficient also for \(k=2,3\) by boundedness.

In the equal case the crossing points come from the two transverse extremes, and their separation stays uniformly positive by positive minimum width. In radial coordinates the length element of the level uses one derivative of \(R\). The normal-angle Jacobian uses two. Thus \(G/\delta\) is one-sided \(C^k\) and \(D/\delta\) is at least \(C^{k-1}\). Taylor expansion through the required orders follows, with integer powers. Equation (7) follows by taking coefficients of \(4\delta W'\), including the nonzero fourth coefficient in the coincidence case. It needs \(D\) as additional input.

### PROVED — Failure of the classical multiplier, `paper.md:218–229`

For disks of radii \(1,2\), put \(a\) equal to the half-chord. The center distance and the segment of a radius-\(R\) disk follow by slicing,
\[
l=\sqrt{4-a^2}-\sqrt{1-a^2}
=1+\frac{a^2}{4}+\frac{7a^4}{64}+O(a^6),
\]
\[
B_R=\int_{-a}^a\left(\sqrt{R^2-x^2}-\sqrt{R^2-a^2}\right)dx
=\frac{2a^3}{3R}+\frac{a^5}{5R^3}+O(a^7).
\]
Thus \(\delta=B_1-B_2=a^3/3+7a^5/40+O(a^7)\). For \(y=(3\delta)^{1/3}\), \(a^2=y^2-7y^4/20+O(y^6)\). Substitution gives
\[
\frac{W}{2\pi}=\frac{1-(2-l)^2}{2}
=\frac{y^2}{4}-\frac{3y^4}{320}+O(y^6),\qquad
\frac{G}{2\pi}=\frac{2B_2 l}{a}
=\frac{2y^2}{3}-\frac{y^4}{60}+O(y^6).
\]
At unit area, (4)–(5) give the missed fraction as \(\tfrac n2\int(1-\delta)^{n-1}G\,d\delta\) up to the local tail. The proposed direct classical substitution would require \(G=8W/3\) to these orders by uniqueness of the beta asymptotics. It predicts \(-1/40\) at fourth order per \(2\pi\), contradicting \(-1/60\).

Scaling to area one preserves the discrepancy. For the simultaneous diagonal map with semiaxes \(5/8,3/4\), the smaller ellipse has extreme radii \((5/8)^2/(3/4)=25/48\) and \((3/4)^2/(5/8)=9/10\). Doubling them for the larger ellipse gives minimum radius \(25/24>1\). Thus the example also fits (1.1). The linear image preserves vertex counts and scales absolute cut and wet areas by the same determinant modulus.

## 5. Mixed contact — CORRECT

### PROVED — Construction and leading term, `paper.md:233–255`

For \(j=8\), \(R=(-\cos 2\theta)_+^j\) is \(C^7\) and \(\pi\)-periodic. Hence \(X'=Rv\) integrates to a closed curve. Its projection onto each fixed normal attains its maximum at the corresponding parameter by the sine sign of the derivative. Differentiating \(h_M=X\cdot u\) gives \(h_M'=X\cdot v\), so the support point is unique even on a corner’s normal interval. The curved pieces give nonempty interior. The boundary \(u+X\) has speed \(1+R>0\) and curvature \(1/(1+R)\), sufficient for \(C^6_+\). Support subtraction gives \(T_0=M\) and \(F_0=K\) for the unit disk \(K\).

Every admissible shift satisfies \(\max H_p=O(\delta^{2/3})\) by the single-cap area lower bound. A removed point on a ray has depth at most that maximum and a cutting normal within \(O(\delta^{1/3})\) of the ray. At \(R>0\) contact is isolated with gap \(d=R/(1+R)\). Integrating the positive part of \(t-dx^2/2+o(x^2)\) gives \(4\sqrt2\,t^{3/2}/(3\sqrt d)\) to leading order. The corresponding height is \(b\delta^{2/3}\) with \(b=(9d/32)^{1/3}\).

For the upper bound, any converging subsequence of shifts cutting the ray has limit in \(M\) supported in the ray direction, hence the limit is \(X(\theta)\). Its unique normal forces maximizing directions to tend to \(\theta\). At a maximum, \(H_p'=0\) gives \(p=X(\psi)+t u(\psi)\). The locally uniform estimate then bounds the removed depth from above by the same leading height. Inside a zero interval, translate the corner to the origin. A positive projection at a nearby cutting direction stays at least half as large over a fixed one-sided interval by choosing the sign of the tangential component. The union of radial strips costs at least a constant times that projection, giving depth \(O_\theta(\delta)\). The four endpoints are null. Dominated convergence for \(\int(\tau-\tau^2/2)\) proves the stated positive leading constant \(B=\int b\).

### PROVED — Uniform error near the endpoints, `paper.md:257–292`

For distance \(s\) to the zero set on the curved arcs, \(d\asymp s^j\). Integrating \(X'=Rv\) against the displaced normal gives the slack integral at lines 264–269. For \(|\xi|\le s/2\) the slack is at least \(c s^j\xi^2\). For \(s/2\le|\xi|\le\pi\), restricting the integration to \([s/8,s/4]\) bounds the sine below by \(c s\), including at \(|\xi|=\pi\). This yields \(c s^{j+2}\). Hence \(t<c' s^{j+2}\) confines cutting normals and their caps to a chart of size \(O(\sqrt{t/d})\).

In that chart the tangential maps have derivatives \(\cos\psi\) and \((1+R)\cos\psi\), bounded below. Their inverses differ by \(O(s^j|x|)\), and the first two inverse derivatives differ by \(O(s^j)\) and \(O(s^{j-1})\). These follow from \(1/f'\) and \(-f''/(f')^3\) and \(R^{(i)}=O(s^{j-i})\) for \(i\le2\). Using the graph second derivatives \(\sec^3\psi/(1+R)\) and the disk counterpart gives
\[
H_K-H_L=dx^2/2+\gamma x^3+O(s^{j-2}x^4),\qquad
|\gamma|\le C s^{j-1}.
\]
After \(x=\sqrt{2t/d}\,y\), the normalized error consists of an odd cubic of size \(O(\sigma)\) and a bounded \(O(\sigma^2)\) remainder, with \(\sigma=\sqrt{t/d}/s\). Only strips of width \(O(\sigma)\) at the two simple roots can change sign, at height \(O(\sigma)\). The cubic integrates to zero on \([-1,1]\). This proves the uniform relative error \(O(t/(ds^2))\) in (8).

The chosen relative height reduction \(C_1\delta^{2/3}s^{-2-2j/3}\) dominates that error. Taking \(C_0\) large at \(s_0=C_0\delta^{1/(j+3)}\) makes the reduction small and keeps \(t\) in range. The omitted strip costs \(O(\delta^{2/3}s_0^{1+j/3})=O(\delta)\), and the integrated correction costs \(O(\delta^{4/3}s_0^{-1-j/3})=O(\delta)\). The radial square costs \(O(\delta^{4/3})\). Thus the curved directions alone supply at least \(B\delta^{2/3}-O(\delta)\).

### PROVED — Logarithmic excess, `paper.md:294–300`

For the corner at the origin with \(\alpha=\pi/4\), the support just outside the zero interval is at least \(c x^{j+2}\) by the slack integral. For each \(s_0\le s\le s_1\), take \(p=H(2s u(\alpha)+v(\alpha))\), \(H=\lambda_0\delta/s^2\). Inside the interval the projection is positive only within \(2s\) of \(\alpha\). Outside it, for \(x\ge s\) small,
\[
H(2s+x)\le 3\lambda_0\delta x/s^2
\le 3\lambda_0 s^{j+1}x\le 3\lambda_0 x^{j+2}.
\]
Choosing \(\lambda_0\) small excludes these cuts. Near the opposite endpoint the projection is negative, and the remaining compact exterior has positive slack. The caps have height at most \(3sH\) and combined angular extent \(O(s+\sqrt{sH})=O(s)\), since \(\delta\le s^{j+3}\). Their area is \(O(s^2H)\le\delta\) after reducing \(\lambda_0\). On the ray \(\alpha-s\), the depth is at least \(H(2s\cos s-\sin s)\ge c\lambda_0\delta/s\).

The intersection defining \(F_\delta\) allows a different admissible shift for each ray. Integrating these disjoint radial contributions gives \(c'\delta\log(1/\delta)-O(\delta)\) on the zero arc. Combining this with the curved-arc bound proves the asserted inequality for all sufficiently small \(\delta>0\). No assertion about a matching logarithmic upper bound is needed.

## 6. Reproduction and failed checks

**COMPUTED — CORRECT reproduction, `run_checks.sh:1–24`, `programs/check.py:1–128`, `output/check.txt:1–13`.** I ran the release script. Its checksum verification, symbolic comparisons and byte comparison passed. The beta checks cover \(2\le n\le13\), \(1\le b\le7\). The corner checks cover integer exponents \(8\) through \(32\) and verify the scale identities. The analytic uniform estimate in Section 6 supplies the geometric argument.

**COMPUTED — WRONG control count, `paper.md:304` and `README.md:10`.** The paper says “Six deliberately incorrect controls must be rejected.” There are seven calls at `programs/check.py:36,45,72,102,109,118,127` and seven rejection messages at `output/check.txt:1,3,4,6,8,10,12`. Change the count to seven in both descriptions.

**COMPUTED — GAP in coverage of the parity claim, `programs/check.py:105–110`.** The expression at line 107 is truncated with order argument \(4\), so the check covers degrees below four. Its omitted fourth-degree residual in the displacement variable is \(+\pi r^4/12\). To extend the check, add \(+\pi\,\mathrm{loss}^4/192\) to the residual and request order \(5\). A control setting the fourth wet coefficient to zero must then fail. The analytic counterexample above settles the claim independently.

**COMPUTED — Independent exact checks.** I wrote and ran `referee.py` using rational arithmetic. It derives the equal-disk loss by counting transverse slices, inverts it through degree ten, and integrates disk graphs in the half-chord variable for unequal disks. The even coefficients of \(W/\pi\) at degrees \(2,4,6,8,10\) were
\[
-\frac14,\quad-\frac1{192},\quad-\frac{11}{46080},\quad
-\frac{73}{5160960},\quad-\frac{887}{928972800}.
\]
For inner radius \(1\), outer radius \(R\), and \(y=(3\delta/(2(1-1/R)))^{1/3}\), I obtained the following exact values.

| \(R\) | \([y^2]W/(2\pi)\) | \([y^4]W/(2\pi)\) | \([y^2]G/(2\pi)\) | \([y^4]G/(2\pi)\) |
|---:|---:|---:|---:|---:|
| 2 | \(1/4\) | \(-3/320\) | \(2/3\) | \(-1/60\) |
| 3 | \(1/3\) | \(-17/540\) | \(8/9\) | \(-32/405\) |
| 5 | \(2/5\) | \(-69/1250\) | \(16/15\) | \(-272/1875\) |
| 7 | \(3/7\) | \(-459/6860\) | \(8/7\) | \(-304/1715\) |

I also expanded \((1-t)^{n-2}\) by the binomial theorem and summed the integrated monomials exactly for all 84 sample-size and exponent pairs in the release. All agreed with (6).

## 7. What failed and what I did not check

**PROVED — Required corrections.** Replace the parity sentence at `paper.md:53` and its justification at line 149 with the even-coefficient rule above. Correct the control count at line 304 and in the README. The supplied equal-disk calculation ends one degree before the first counterexample.

**OPEN — Outside this verification.** I did not establish recovery from the scalar random coefficient lists alone, classify all mixed-contact sets, or address the higher-dimensional comparison. I did not audit every explicit random coefficient in the source, independently repeat the README’s search history, or formally verify the proofs. Direct access to the version-suffixed PDF and journal DOI failed in the browser. I read the available arXiv PDF and HTML and checked the indexed journal text for the relevant definitions, hypotheses, exponent displays and concluding question. I did not verify the complete journal proofs or independently measure peak memory.
