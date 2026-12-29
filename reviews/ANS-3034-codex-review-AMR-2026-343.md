# Independent referee report on *Sharp endpoint growth in a harmonic Gabriel inequality*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-343](../papers/harmonic-gabriel-endpoint/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer independently reproduced the diameter and rectangle values and checked both rational disk gaps. The overlap reviewer checked the boundary convention and the endpoint argument. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `af3d8f058aa89d9ffecc2cde76dfd73532eb817d6640bca481094aed586adc9b`.

CORRECT

## Results

**PROVED — CORRECT overall.** The abstract, `paper.md` lines 9–15, states the right conclusions with the necessary boundary convention. For every \(0<p<1\), the almost-everywhere radial trace gives an unbounded quotient on the stated \(h^1\) class. The two corrected problems have the same optimal coefficient, and
\[
A_*(p)\le 2(2\pi)^{1-p}\sec(\pi p/2)<A_{\rm Das}(p),
\qquad
A_*(p)=\frac{2}{\pi(1-p)}+O(1).
\]
The upper bound has a remainder uniform over both the curve and the probability measure. The lower bound uses closed rectangles strictly inside the disk. I found no mathematical gap requiring repair.

**COMPUTED — CORRECT.** Both supplied programs reproduced their saved outputs. Independent quadrature reproduced the reported diameter and rectangle values. Independent rational arithmetic confirmed the two disk gaps and found no violation in 67,305 kernel and weight cases and 8,255 diameter pairs.

**OPEN — CORRECT as a statement of scope.** The arguments leave the general fixed-\(p\) full-disk optimum, the largest radius of circle optimality, and the finer behavior of the bounded remainder undetermined (`paper.md` lines 15, 240).

## Proofs and claim-by-claim review

### 1. Source, boundary convention and counterexample

**PROVED — CORRECT, lines 19–46.** I read the cited version of Suman Das’s paper. The normalization, harmonic Hardy class, exponent range, coefficient and sharpness quotation agree with the source. Das introduces radial-limit notation in the analytic discussion, defines harmonic \(h^1\) by bounded radial means, and uses boundary values as functions in the Poisson majorization on p. 6. The report appropriately makes the radial-trace interpretation explicit. The source also uses the diameter as a convex curve. [Das, pp. 1–2](https://arxiv.org/pdf/2408.06623v2#page=1) · [Theorem 3 and its proof, pp. 6–7](https://arxiv.org/pdf/2408.06623v2#page=6) · [Sharpness discussion, pp. 7–8](https://arxiv.org/pdf/2408.06623v2#page=7)

For \(M>0\), take
\[
f_M(z)=1+M\frac{1-|z|^2}{|1-z|^2}.
\]
It is positive harmonic, so every unnormalized radial first mean equals \(2\pi f_M(0)=2\pi(1+M)\). For each \(e^{it}\ne1\), the kernel tends radially to zero. Thus \(\int_{\mathbb T}|f_M^*|\,ds=2\pi\). On the circle of radius \(1/2\), the numerator of the kernel is \(3/4\) and the denominator is at most \(9/4\). The circle has length \(\pi\), giving
\[
\frac{\int_C |f_M|^p\,ds}{(\int_{\mathbb T}|f_M^*|\,ds)^p}
\ge \frac{\pi(1+M/3)^p}{(2\pi)^p}\longrightarrow\infty
\]
for each fixed \(p>0\). This also pinpoints the failure of the source’s majorization. The Poisson extension of the absolute trace is identically 1, while \(f_M(0)=1+M\).

### 2. Equality of the two corrected optima

**PROVED — CORRECT, lines 50–64.** Let \(B(p)\) denote the supremum in lines 59–62. For \(m=\int_{\mathbb T}|g|\,ds>0\), the probability measure \(d\mu=|g|\,ds/m\) gives
\[
|P[g](z)|\le \frac{m}{2\pi}U_\mu(z).
\]
The zero case is immediate. For harmonic \(f\) with finite \(N(f)\), apply this inequality to \(f(\rho\,\cdot)\), whose continuous boundary data have integral of their modulus at most \(N(f)\). Local uniform convergence on compact subarcs, followed by exhaustion, gives the radial-norm bound with the same coefficient \(B(p)/(2\pi)^p\).

Conversely, for every probability measure \(\mu\), the harmonic function \(U_\mu(\rho\,\cdot)\) has positive continuous boundary data of integral \(2\pi\) and radial norm \(2\pi\), since \(U_\mu(0)=1\). Taking \(\rho\uparrow1\) on each compact subarc shows that either optimal coefficient is at least \((2\pi)^{-p}\int_C U_\mu^p\,ds\). Taking the supremum proves equality. This order of limits allows singular measures and curves approaching the unit circle.

### 3. Strict improvement for every exponent

**PROVED — CORRECT, lines 66–79.** The kernel integral defining \(F\) is holomorphic by local uniform bounds on the kernel and its derivative. Since \(\Re F=U_\mu>0\) and \(F(0)=1\), the principal power is holomorphic and
\[
U_\mu^p\le |F|^p\le \sec(\pi p/2)\Re F^p.
\]
For compact \(C\) and \(\max_C|z|<\rho<1\), the function \(F(\rho\,\cdot)\) is analytic across the closed disk and \(C/\rho\) lies inside it. Theorem A applies with the factor \(\rho\) from arclength rescaling. The mean of \(\Re F^p\) on the radius-\(\rho\) circle is 1. Hence
\[
\int_C U_\mu^p\,ds
\le 2\rho\int_0^{2\pi}|F(\rho e^{it})|^p\,dt
\le 4\pi\rho\sec(\pi p/2).
\]
Exhaustion and division by \((2\pi)^p\) give the claimed strict improvement. The omitted additive term in the printed coefficient is \(2(2\pi)^{1-p}>0\). [Das, Theorem A, p. 1](https://arxiv.org/pdf/2408.06623v2#page=1)

### 4. Passage to polygons and the diameter optimum

**PROVED — CORRECT, lines 83–101.** For a compact convex arc, its chord completes a convex boundary, with a nonnegative contribution. On a compact convex boundary, refine inscribed partitions with chord sums tending to the length and arclength mesh tending to zero. On each piece the arc and chord lie within the mesh distance of their common initial point. Uniform continuity controls the error from replacing the integrand by its value there. The remaining error is bounded by the supremum norm times the total length deficit. A collapsing rectangle gives twice the integral on a compact segment, sufficient for upper bounds. In the restricted disk one can first shorten a segment with endpoints on the restricting circle, then collapse the rectangle and pass to the limit. This covers the degenerate case in §4 as well.

For \(\zeta=e^{it}\) and \(0\le x<1\), direct addition gives
\[
\frac{P_\zeta(x)+P_\zeta(-x)}2
=\frac{1-x^4}{(1-x^2)^2+4x^2\sin^2t}
\le \frac{1+x^2}{1-x^2}.
\]
Averaging over \(\mu\) and applying concavity to the two values gives
\[
U_\mu(x)^p+U_\mu(-x)^p
\le 2\left(\frac{1+x^2}{1-x^2}\right)^p.
\]
The measure \((\delta_1+\delta_{-1})/2\) gives equality pointwise. The bound grows like \(2(1-x)^{-p}\) for the pair, which is integrable for \(p<1\). This proves the exact single-traversal formula through \(r=1\). Attainment here concerns the probability-measure problem. Section 2 supplies approximation by continuous data for the corresponding supremum.

### 5. Thin rectangles and the lower coefficient

**PROVED — CORRECT, lines 103–111.** Fix \(r<1\) and take \(0<h<\sqrt{1-r^2}\). The two long sides converge in integral to twice the diameter segment integral. The two short sides have combined length \(4h\) and uniformly bounded integrand for sufficiently small \(h\) at this fixed \(r\). With equal endpoint masses, first let \(h\downarrow0\), then \(r\uparrow1\). Since
\[
\frac{1+x^2}{1-x^2}-\frac{x}{1-x}=\frac1{1+x},
\]
we get, with \(\epsilon=1-p\),
\[
B(p)\ge4\int_0^1 x^p(1-x)^{-p}\,dx
=4\Gamma(1+p)\Gamma(1-p)
=\frac{4\pi p}{\sin(\pi p)}
=\frac4\epsilon-4+O(\epsilon).
\]
The two factors of 2 come from pairing the half-diameters and traversing the two long sides. Neither boundary poles as actual \(L^1\) data nor a curve on the unit circle are needed.

### 6. Uniform cost of the weight

**PROVED — CORRECT, lines 115–130.** For \(2/3\le p<1\) set \(\epsilon=1-p\). On an edge, \(a=z\cdot T\), \(H=(1-|z|^2)/2>0\), \(b=\max(1,|a|^3/H)\), \(w=b^{-\epsilon}\). Since \(3p\ge2\) and \(|a|\le1\),
\[
b^p\le 1+a^2H^{-p}.
\]
On each edge \(a'=1\) and \(H'=-a\), so
\[
(aH^\epsilon)'=H^\epsilon-\epsilon a^2H^{-p}.
\]
The terminal value from the incoming edge minus the initial value on the outgoing edge is \(H(v)^\epsilon z_v\cdot(T_--T_+)\). Rearranging gives precisely the sign in lines 125–127. The vertex sum in absolute value is at most the sum of the exterior turning angles, \(2\pi\), because a unit-circle chord is at most its angular length. For every direction the variation of the projection is twice the width, at most 4. Averaging gives \(2L/\pi\le4\). Consequently
\[
\epsilon\int_C b^p\,ds\le 2\pi\epsilon+4\pi .
\]
This estimate is independent of the number of edges and the distance to the unit circle.

### 7. Uniform single-pole estimate and averaging

**PROVED — CORRECT, lines 134–182.** The identities \(x=H+d^2/2\), \(x\le d\), and \(x'=-T\cdot\zeta\) imply \(H\le d\) and \(|a|\le |x'|+d\). In the orthonormal tangent-normal frame, the vector \((z-\zeta)/d^2\) has tangential component \(d'/d\) and normal component of magnitude \(|\theta'|\). Thus
\[
P_\zeta=1+\frac{2z\cdot(\zeta-z)}{d^2}
\le1+\frac{2|a|}{d}+2|\theta'|.
\]
The directions of \(z-\zeta\) lie in one open semicircle. On a straight edge the argument is monotone or constant, since the determinant of \(z-\zeta\) with the tangent is constant. Except for finitely many vertex or collinear directions, a ray meets a convex polygon boundary at most twice. Integrating multiplicities gives \(\int_C|\theta'|\,ds\le2\pi\).

For \(q=3\epsilon\in(0,1]\) and \(|a|>0\),
\[
w|a|\le H^\epsilon |a|^{1-q}
\le d^\epsilon\big((1-q)|a|+q\big)
\le d^\epsilon(|x'|+d+q).
\]
The middle step is the tangent bound at 1 for \(t^{1-q}\). At \(p=2/3\) this function is constant on \(t>0\), and at \(a=0\) the final inequality holds directly. This avoids evaluating \(0^0\).

On every edge with nonzero projected derivative, change variables to the projection. Constant edges contribute zero. Almost every projected level has at most two preimages. Hence
\[
\int_C |x'|d^{-p}\,ds\le 2\int_0^2 t^{-p}\,dt
=\frac{2\cdot2^\epsilon}{\epsilon}.
\]
For \(t=(z-\zeta)\cdot u\), \(y=\zeta\cdot u\), use \(d\ge |t|\) to obtain
\[
\int_C |T\cdot u|d^{-p}\,ds
\le \frac2\epsilon\big((1+y)^\epsilon+(1-y)^\epsilon\big)
\le\frac4\epsilon .
\]
Concavity gives the last bound even at \(y=\pm1\). The singularity at \(t=0\) is integrable, and the directional mean of \(|T\cdot u|\) is \(2/\pi\). Therefore \(\int_C d^{-p}\,ds\le 2\pi/\epsilon\).

Combining these inequalities yields
\[
\begin{aligned}
\int_C wP_\zeta\,ds
&\le L+2\int_C|\theta'|\,ds
 +2\int_C |x'|d^{-p}\,ds
 +2\int_C d^\epsilon\,ds
 +2q\int_C d^{-p}\,ds\\
&\le 6\pi+\frac{4\cdot2^\epsilon}{\epsilon}
       +4\pi\,2^\epsilon+12\pi .
\end{aligned}
\]
In particular, \((2^\epsilon-1)/\epsilon\) stays bounded on \(0<\epsilon\le1/3\). The weight is independent of \(\zeta\), so Tonelli’s theorem permits averaging over every probability measure. Multiplication of \(t^p\le pt+\epsilon\) at \(t=U_\mu/b\) by \(b^p\) gives
\[
\int_C U_\mu^p\,ds
\le p\int_C wU_\mu\,ds+\epsilon\int_C b^p\,ds
\le \frac4\epsilon+O(1).
\]
All bounds precede the supremum. Combining with the rectangle estimate and using \((2\pi)^{-p}=(2\pi)^{-1}(1+O(\epsilon))\) gives the abstract’s bounded error. Since \(\sec(\pi p/2)=\csc(\pi\epsilon/2)\), the ratio to the printed coefficient tends to \(1/2\).

### 8. Circle optimality in the restricted disk

**PROVED — CORRECT, lines 186–218.** For the support function \(s\) of \(K\), a fixed supporting vertex gives \(s''=-s\) and \(s^2+(s')^2\le r^2\). As the normal rotates through an edge normal, the change of supporting vertex is \(|e|n'(t_e)\), giving an upward jump \(|e|\) in \(s'\). Summing the smooth interval derivatives of \(s'\) and \(ss'\), including the periodic closing jump, yields
\[
\int s=L,\qquad \int(s^2-(s')^2)=\sum_e |e|s(t_e)=2\,\mathrm{area}(K).
\]
The last identity follows by applying the divergence theorem to the position vector. It allows negative support values when \(0\notin K\). Now
\[
2\,\mathrm{area}(K)\ge\int(2s^2-r^2)\,dt
\ge4rL-6\pi r^2,
\]
which rearranges to \(E\le2r\Delta\).

The kernel bounds on \(D_r\) give \(1/M\le U\le M\), \(M=(1+r)/(1-r)\). Differentiating \((\zeta+z)/(\zeta-z)\) gives derivative modulus \(2/|\zeta-z|^2\). Thus
\[
|\nabla U|\le\frac{2U}{1-|z|^2},\qquad
\mathop{\mathrm{div}}\nolimits(zU)\ge c=\frac{2-2r/(1-r^2)}M
\]
in the stated range, where the numerator is positive. The flux on the disk is \(2\pi r^2\) by harmonicity. Also
\[
\int_{\partial K}(1-z\cdot n/r)\,ds
=L-2\,\mathrm{area}(K)/r=2E/r-\Delta.
\]
Since the integrand here is nonnegative, subtracting the fluxes gives
\[
\int_{\partial K}U\,ds-2\pi r
\le(2M-c)E/r-M\Delta\le(3M-2c)\Delta.
\]
Here \(2M-c\ge0\), \(M\) increases, and the positive \(c\) decreases with \(r\). Direct substitution gives \(2c-3M=163/6137\) at \(1/18\). The polygon approximation and concavity now give
\[
\int_C U^p\,ds\le L^{1-p}\left(\int_C U\,ds\right)^p\le2\pi r.
\]
Normalized uniform measure gives \(U\equiv1\), attaining equality on the radius-\(r\) circle. Division by \((2\pi)^p\) gives \(r(2\pi)^{1-p}\).

### 9. The source’s diameter example

**PROVED — CORRECT, lines 222–228.** The right-half-plane map \(L(z)=(1+z)/(1-z)\) makes \(\Re L^p>0\) with value 1 at zero. For \(\rho\ge1/2\), \(|1+\rho e^{it}|\le2\) and \(|1-\rho e^{it}|\ge\sqrt2|\sin(t/2)|\). The resulting majorant is integrable for \(p<1\), so the trace integral equals the common radial integral \(2\pi\). With \(s=p^2\),
\[
\int_{-1}^1 L(x)^s\,dx
=2\int_0^1 t^s(1-t)^{-s}\,dt
=\frac{2\pi s}{\sin(\pi s)}.
\]
The quotient printed on p. 8 uses the first power of the trace integral. Its multiplier of \(\sec(\pi p/2)\) is
\[
K(p)=\frac{p^2\cos(\pi p/2)}{\sin(\pi p^2)}.
\]
At zero, \(\sin(\pi p^2)\sim\pi p^2\). At one, \(\sin(\pi p^2)\sim\pi(1-p)(1+p)\) and \(\cos(\pi p/2)\sim\pi(1-p)/2\). Thus \(K\) extends positively and continuously to the endpoints with values \(1/\pi\) and \(1/4\). This proves both the failure of a constant equality factor and the validity of two-sided comparison. Theorem 3’s quotient multiplies this one by \((2\pi)^{1-p}\). [Das, pp. 7–8](https://arxiv.org/pdf/2408.06623v2#page=8)

## Independent computation and release audit

**COMPUTED — CORRECT, line 232, `programs/check.py` lines 15–97 and `output/check.txt`.** I wrote `referee.py` from the Poisson kernel and arclength definition. I used adaptive quadrature with \(x=1-t^2\) on paired half-diameters, direct integration in the two side coordinates for rectangles, and \(x=1-2e^{-s/\epsilon}\) for the single pole. The latter gives the scaled double traversal
\[
4\int_0^\infty e^{-s}(1-e^{-s/\epsilon})^p\,ds.
\]
Truncation at \(46\) costs at most \(4e^{-46}\). The floating-point quadrature errors were assessed by comparison with the formulas.

| Test | Independent result |
|---|---:|
| Circle, \(p=1/2\), \(M=1,1000\), in units of \(\sqrt{2\pi}\) | \(0.69446266,\ 14.70485385\) |
| Diameter, \(p=1/2\), mass at \(+1\) equal to \(1/4,1/2\) | \(3.72411435,\ 3.82019779\) |
| Rectangles, \(k=3,6,9,12,15\) | \(5.178100,\ 6.617842,\ 7.255623,\ 7.501147,\ 7.590746\) |
| Scaled double traversal, \(j=9\) | \(3.99221255\) |
| Scaled single traversal, \(j=9\) | \(1.99610628\) |

For \(j=1,\ldots,9\), the largest independent absolute discrepancy from \(4\pi p\epsilon/\sin(\pi\epsilon)\) was below \(5\times10^{-15}\). I also recomputed the supplied midpoint program’s nine absolute errors. The largest was about \(2.06\times10^{-8}\), within the stated \(2\times10^{-7}\). Its `isclose` call retains Python’s default relative tolerance, which contributes less than \(4\times10^{-9}\) here. The absolute tolerance controls all nine comparisons.

The rectangle routine uses fourfold symmetry, valid for its sole tested weight \(1/2\). The diameter calculation also covered weights \(0,0.1,0.25,0.5,0.75,0.9,1\) independently. The analytic pairing argument covers arbitrary measures.

**COMPUTED — CORRECT, line 234, `programs/exact.py` lines 11–71 and `output/exact.txt`.** The supplied products have \(4\cdot6\cdot18\cdot5=2160\) and \(99\cdot18=1782\) cases. Cubing the nonnegative weight inequalities and squaring the positive part of the kernel remainder preserve their directions.

My independent rational grid used \(z=(i,j)/32\) with \(-31\le i,j\le31\), \(|z|<1\), horizontal tangent, and poles \(((1-t^2)/(1+t^2),2t/(1+t^2))\) for \(t=k/3\), \(-10\le k\le10\). All 67,305 cases passed the kernel decomposition, distance comparison, cubic cost and weighted tangent tests at \(p=2/3\). For \(x=i/128\), \(1\le i\le127\), and \(t=j/8\), \(-32\le j\le32\), all 8,255 diameter pairs satisfied the bound with equality exactly at the sampled real poles.

**PROVED — CORRECT, line 234, negative controls.** The gaps at \(1/18\) and \(1/17\) are \(163/6137\) and \(-19/648\), respectively. The second sign only defeats this sufficient condition. For the square replacement, take \(T=(1,0)\) and \(z=(1/2,\sqrt{191}/16)\). Then \(|z|^2=255/256\), \(H=1/512\), and \(|a|=1/2\). This tangent occurs on a sufficiently short horizontal edge inside the disk. At \(p=2/3\), the proposed square gives \(128^{2/3}>17\) because \(128^2=16384>4913=17^3\). The cubic gives \(64^{2/3}=16\le17\).

**COMPUTED — CORRECT, release consistency.** All seven entries in `SHA256SUMS` verified. I ran the two supplied Python programs sequentially with bytecode generation disabled and compared captured output against each saved text file. Both matched exactly. The analytic arguments use no finite-sample extrapolation.

## What failed

**PROVED — CORRECT, lines 46 and 222–228.** The source’s Poisson majorant fails for the explicit \(f_M\) above, and the source’s constant-factor equality fails because \(K(p)\) has distinct endpoint limits. Both findings are accurately described in the report.

**COMPUTED — CORRECT, lines 232–234.** The attempted counterexamples to the report’s estimates produced no violation. The square-weight control fails at the displayed point, and the disk proof loses its required sign at \(1/17\). Neither calculation contradicts the stated theorems.

**COMPUTED — Execution limitation.** The environment denied a request to lower scheduling priority with `nice`. The small independent computation completed, and a subsequent single-threaded run reproduced the values above.

## What I did not check

- **OPEN.** I did not determine the three quantities listed at line 240.
- I checked the cited arXiv v2 text and used its Theorem A as an external theorem. I did not reprove Gabriel’s original theorem or compare the journal version.
- I did not audit the historical search record at lines 236–238, the authorship and review-status statements, or the version history.
- I did not run `run_checks.sh` in the read-only release folder because it creates temporary files there. I verified the manifest and compared both program outputs separately.
- I did not certify the floating-point quadratures by interval arithmetic or formally verify the proofs.
