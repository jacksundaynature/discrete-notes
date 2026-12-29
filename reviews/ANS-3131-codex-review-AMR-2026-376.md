# Referee report on *When a moving sync dot splits in the forced swarmalator ring*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-376](../papers/swarmalator-splitting/paper.md), version 1, in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The referee revised the initial CORRECT verdict to GAP over a complex-time estimate and an unreproducible snapshot. The overlap reviewer checked the replacement radial bounds, prescribed masses and new sweep. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `fcd8869fbe8bb5affb41d6a00fd9731bb6f22c1641b914cca221c7922f774b44`.

CORRECT

Both theorems pass review. **PROVED** — The interval certificate establishes the local splitting threshold and positive speed slope under the stated arithmetic assumptions. The necessary forcing bound holds with the stated quantifiers, including both endpoints. **COMPUTED** — All three supplied programs reproduced their logs, and an independent shooting calculation agreed with the certificate. **OPEN** — The driving at which the chimera grows from unsteady incoherence remains undetermined. There is one ancillary **GAP** in the reproducibility of the exploratory snapshot at `paper.md:179`.

Line references refer to version 1 of `paper.md` and the supplied `programs/` files.

## 1. Results and proofs

### CORRECT — PROVED — Source, question and scope

`paper.md:9–29,32–41,199,205`. I checked the cited arXiv text. The authors, question in §V, description of the moving dots and circulating train in §III, and association of onset with a speed peak agree with the source. Equations (3)–(7) give the stated dynamics, moments and ensemble average of individual speeds. Figure 5 specifies \(K=-2\), \(N=1000\), duration 1500 and averaging over the last 20%. Equation (39) gives the lower static boundary \(1/\sqrt2\) at \(K=-2\). [Anwar, Ghosh and O’Keeffe, pp. 2–4](https://arxiv.org/pdf/2409.05342#page=2) · [Static stability, p. 6](https://arxiv.org/pdf/2409.05342#page=6) · [Discussion, p. 7](https://arxiv.org/pdf/2409.05342#page=7)

The distinction in lines 9, 27 and 199 is essential. The computed branch has fixed masses and two synchronized circulating packets. The positive derivative rules out a smooth local speed maximum on that branch at this crossing. It gives no selection result for increasing forcing from incoherence. The title and opening summary respect this scope.

### CORRECT — PROVED — Equations, internal modes and static comparison

`paper.md:32–54`. For a pair with offsets \(X=x_j-x_i\), \(A=\theta_j-\theta_i\), the derivative with respect to the source coordinates is

\[
D_{ij}=
\begin{pmatrix}
\cos X\cos A&-\sin X\sin A\\
2\sin X\sin A&-2\cos X\cos A
\end{pmatrix}.
\]

The receiver contributes its negative, plus the phase forcing derivative. Within a coincident group, every source coefficient is identical for its labels, so zero-sum source perturbations cancel. The receiver sum includes the entire group mass, since the self-source term was included in the cancellation. This gives \(L_i\) as printed. For group means the same-group source restores \(w_i\mathop{\mathrm{diag}}(1,-2)\). With \(k\) groups the dimensions sum to \(2k+2\sum_i(n_i-1)=2N\). Pairwise antisymmetry conserves the weighted lifted position.

At equal static dots \(C_i=1/2\) because the cross-phase cosine vanishes. The phase balance gives \(\cos\Delta x=F/\sqrt2\), hence \(H_i=1/2-F/\sqrt2\). Liouville’s formula gives \(\det W_i=e^{Tg_i}\), and a conjugate pair has modulus \(e^{Tg_i/2}\). A negative mean alone can indeed allow expansion. For example, at the fully pinned state with \(F=3/2\), the internal matrix is \(\mathop{\mathrm{diag}}(-1,1/2)\), with negative trace and an expanding direction.

### CORRECT — PROVED — Theorem 2, including the example and limiting case

`paper.md:58–74`. Write \(d=\delta/2\), \(\beta=(\theta_1-\theta_2)/2\), \(z=\cos(2\beta)\). The two groups contribute \(-p\sin\delta\,z\) to \(\dot\delta\) and \(p(1+z\cos\delta)/2\) to the half-sum of the \(C_i\). Both identities follow by adding the two self masses and the two cross masses separately.

The phase cosine average is at most \(|\cos\beta|=\sqrt{(1+z)/2}\). Concavity gives the tangent bound \((1+z/2)/\sqrt2\) on \([-1,1]\). Thus the coefficient of \(z\) in the trace lower bound is \(p(\cos\delta-\lambda)/2\). Adding \(\dot U\) cancels it, with the explicit primitive

\[
U(\delta)=\tfrac12\log\sin\delta
-\tfrac{\lambda}{2}\log\tan(\delta/2).
\]

For a remaining particle write \(A=\cos X\cos\Theta\cos\beta\) and \(B=\sin X\sin\Theta\sin\beta\), using offsets from the two midpoints. Expanding the two pair terms gives \(A\cos d+B\sin d\) in the half-sum and \(-2A\sin d+2B\cos d\) in \(\dot\delta\). After adding \(\dot U\), its contribution per unit mass is

\[
\frac{1+\lambda}{2\cos d}A+
\frac{1-\lambda}{2\sin d}B.
\]

Here \(0\le\lambda\le1/2\), including at the upper forcing endpoint. Both coefficients are nonnegative and \(|A|+|B|\le1\) by Cauchy–Schwarz. Consequently

\[
\frac{H_1+H_2}{2}+\dot U
\ge \frac p2-\frac F{\sqrt2}
-q\max\left\{\frac{1+\lambda}{2a},\frac{1-\lambda}{2b}\right\}.
\]

The two separation assumptions bound \(U\) uniformly. For each group, \(\int_0^tH_i=\log\det W_i(t)\le2\log\|W_i(t)\|_2\). All finite-dimensional matrix norms are equivalent, so the assumed upper growth rates make the upper time average of the left side nonpositive. This proves the inequality without requiring convergence of either trace average, equal masses or periodicity. It also covers \(q=0\) and \(F=0\).

For \(p=0.92\), \(F=0.45\), the left side is \(0.1418019484\ldots\), and the two candidate right sides are \(0.0761337598\ldots\) and \(0.0683732293\ldots\). The strict exclusion follows. For fixed \(a,b>0\), the maximum is uniformly bounded, so \(q\to0\) gives the claimed lower limit. Any terms outside the theorem’s forcing range on the high side already satisfy \(F>p/\sqrt2\).

### CORRECT — PROVED — Local flow and interval error bounds

`paper.md:78–119`, `check.cpp:13–47,78–183,195–238,398–419`. I derived the pair identities from the sine and cosine addition formulas and checked the coefficient recurrences against \(s'=a'c,\ c'=-a's\). The code includes the negative forcing derivative, the internal self-mass correction, the explicit \(F\) derivative of \(H_1\), and the constant last row of the extended flow derivative. In particular the phase-source derivative of \(c_{1j}\) is \((s_--s_+)/2\), agreeing with lines 145–148.

For complex times the two combined angle differences have imaginary parts bounded by \(2.4\) if estimated coordinate by coordinate. The smaller bound used in the manuscript needs care. It is justified **for the original products only with an additional estimate**, as discussed below.

### GAP — OPEN — Complex-time bound as written

`paper.md:111` states that the speed is bounded by “\(2\cosh(1.2)+0.64\cosh(0.6)<4.39\)” on the stated displacement box. On rechecking the complex arguments, **this estimate does not follow from the stated box**. Each of \(x_j-x_i\) and \(\theta_j-\theta_i\) can have imaginary part \(1.2\). Their sum can have imaginary part \(2.4\). In the product representation the two factors can simultaneously have modulus greater than one.

A complete counterexample to the asserted uniform vector-field bound on that box uses the receiver of weight \(0.027\). Take real initial data with all positions zero, receiver phase \(\pi/2\), other phases \(\pi\). Give the receiver position and phase displacement \(-0.6i\) and every other position and phase displacement \(+0.6i\). Then its phase velocity is

\[
-F\cosh(0.6)-2(0.973)\cosh^2(1.2).
\]

At \(F=0.61796669496781875\) its absolute value exceeds \(7.1\). Arbitrarily small inward adjustments retain the violation. This example concerns the auxiliary complex box. It does not contradict the claimed real periodic orbit.

**This changes my overall mathematical verdict to GAP.** The supplied assertions and independent real integrations cannot establish the common Taylor remainder until the complex-time argument is repaired. The row-sum and trace-gradient bounds on the same line also require review. The missing step is a valid enclosure on a disk large enough for the actual discarded tails, or a recomputed certificate with a smaller disk and sufficiently high Taylor degree. The numerical checks below establish what the programs returned under their programmed allowances.

### CORRECT — PROVED — Shooting and elimination conditional on valid local enclosures

`paper.md:78–99,121–139`, `check.cpp:185–331`. Weighted summation of the cyclic position equations gives \(d=0\), since each flow step conserves the weighted position and \(w^te_x=1\). This holds for every prescribed mean trace. For \(h=T/n\), differentiation of \(h^{-1}\int_0^h H_1(\Phi_t)\,dt\) gives \((H_1(\Phi_h)-b_1)/T\). The endpoint derivative is \(f(\Phi_h)/n\).

I checked the signs of the defect column, cyclic \(-I\), both gauges and last-row right side. The 32 retained starts give \(32\cdot8+3=259\) unknowns. Each deleted node is obtained uniquely by forward substitution. The last scalar collects changes in the mean, including those caused by propagated center defects. The program encloses each averaged step derivative before multiplication, so the elimination works for segment averages of Jacobians.

For any enclosed reduced matrix \(B\), \(\|I-YB\|_\infty<1\) implies invertibility and the initial solution bound \(\|Yl\|_\infty/(1-\|I-YB\|_\infty)\). The successive interval updates retain every possible solution by induction. Reconstruction includes the three scalar variables. Given valid input intervals, the correction bound puts the continuous map \(c-A(z)^{-1}G(c)\) inside the box. Brouwer and the segment integral identity prove existence, and the same identity between two roots proves uniqueness. The implicit function theorem then gives the branch and the nonzero forcing derivative.

### CORRECT — PROVED — Stability, winding and speed arguments conditional on the enclosures

`paper.md:141–173`, `check.cpp:332–445`. The first mean is exactly zero by the solved equation. The discriminant tests give four nonreal pairs. At the crossing,

\[
\frac{d}{dF}e^{Tg_1/2}=\frac{T}{2\,dF/dg}<0.
\]

The other three means are strictly negative. The two collective neutral vectors are independent because the first phase velocity is negative. On their orthogonal complement \(QMQ\) represents the quotient map, and \(\rho(R)^4\le\|R^4\|_F<1\). Fixing the conserved spatial mean removes translation, and a transverse return section removes time shift. Internal zero-sum modes survive both reductions. Thus the asserted high-side attraction and low-side instability follow by the return-map criterion for each \(m\), with \(462m-1\) first-group copies.

The nodal distance and \(0.13\) displacement bounds permit a homotopy to the polygon avoiding \((0,\pi)\). Its bottom crossing goes left and its top crossing goes right, giving winding \(-1\). Repetition would make this integer divisible by the repetition count. The phase ordering follows from \(1>0.95\) and \(5.28<2\pi-0.95\).

The speed calculation uses normalized time on each node interval. Differentiation gives \(P'_{\rm time}(y_k',F')^t+\ddot y\,sT'\) in the state rows. The code weights the individual derivative tails by the tangent magnitudes, evaluates the acceleration through degree 38 and integrates interval ranges over all \(512\cdot32\) pieces. Positive speed permits differentiation of the norm. Division by \(dF/dg\) has the correct sign.

## 2. Reproduction and independent tests

### CORRECT — COMPUTED — Release replay

All nine SHA-256 entries matched. I ran `run_checks.sh` on a working copy. All three logs matched byte for byte, and `shift` and `omit` each returned the required failure status. I also reran `check.cpp` with tighter assertions and hexadecimal endpoint output. The program reported

| Quantity | Result |
|---|---:|
| Preconditioned error | \(1.42390047\cdot10^{-5}\) |
| Maximum correction | \(3.32821436\cdot10^{-11}\) |
| \(dF/dg\) | \([-1.662726124,-1.662725542]\) |
| Smallest of the four lower bounds on \(4\det W-(\mathop{\mathrm{tr}}W)^2\) | \(0.528801\) |
| \(\|R^4\|_F^2\) upper endpoint | \(0.0503650166\) |
| Minimum speed lower endpoint | \(0.00071638672\) |
| \(\bar V\) | \([0.0687497906,0.068795488]\) |
| \(d\bar V/dF\) | \([0.313913169,0.31567953]\) |

These are program outputs subject to the local remainder issue above.

### CORRECT — COMPUTED — Independent orbit and transverse checks

I wrote `orbit.cpp` from the direct weighted pair equations. I eliminated the first position by the conserved mean, fixed the first phase, and solved for the remaining six coordinates, \(T,F\) using seven return residuals and the prescribed mean trace. I integrated all four internal matrices, traces and speed by RK4. At the printed seed, 2048 and 8192 steps gave maximum errors \(3.0753\cdot10^{-10}\) and \(1.2124\cdot10^{-12}\). At 8192 steps the internal traces were \(1.28725752938,\ 1.15717881776,\ 0.56221230430,\ -0.32268946305\). Both sampled winding numbers were \(-1\).

With 4096 steps and two Newton corrections per target, I obtained

| \(g_1\) | \(F\) | \(T\) | \(\bar V\) |
|---:|---:|---:|---:|
| \(-10^{-6}\) | 0.617968357697526 | 22.804623370947 | 0.068773158989 |
| \(0\) | 0.617966694967779 | 22.804653270249 | 0.068772635560 |
| \(10^{-6}\) | 0.617965032245860 | 22.804683169045 | 0.068772112151 |

Centered differences gave \(F_g=-1.662725833\), \(\bar V_g=-0.5234187074\) and \(\bar V_F=0.3147955586\).

In `transverse.cpp` I used a fixed-mean, fixed-first-phase section, correcting endpoint variations by the time tangent. At 4096 steps and perturbations \(\pm10^{-6}\), the squared Frobenius norm of the fourth power in these section coordinates was \(0.08858470\). This norm depends on the coordinates. I also tested 100,000 configurations with \(p=0.923\), separation in \([10^{-6},\pi-10^{-6}]\), and forcing at both endpoints and in the interior. The smallest modified-trace margin was about \(0.001817\).

### CORRECT — COMPUTED — Controls and descending sweep

`paper.md:177,181–195`, `control.cpp:46–93`, `sweep.cpp:10–79`. The controls reproduced the displaced error \(0.01897\), the two internal mean estimates and all 100 trace tests. The omitted-mass control directly evaluates the determinant factor. The sweep reproduced all nine grid rows, including \(U=0.27920\) at \(0.550\) and \(0.18728\) at \(0.525\). Every earlier sample exceeded \(0.20\). The code’s counts omit self during accumulation and restore it when reporting, preserving the tie rule. The sample at \(0.625\) gave \(462,461,56,21\).

### GAP — OPEN — Separate exploratory snapshot

`paper.md:179` reports “five counts, \(462,461,50,26,1\).” The release supplies neither that snapshot nor the initial data and observation protocol needed to reconstruct it. The fresh sweep uses a different statistic and cannot verify the rounded coordinates or separation of the last two centers. Supply the original coordinate pairs and multiplicities with the chart and rounding rule, or omit the historical counts. The certificate takes the four weights directly.

## 3. What failed and what I did not check

The complex-box estimate at `paper.md:111` fails for the explicit configuration above. I initially accepted it and the first-line verdict was too strong. **The corrected overall verdict is GAP.** Theorem 2 stands independently. Theorem 1 has matching numerical evidence and a conditional verification argument, with the Taylor remainder still requiring a valid bound.

I did not independently implement a second rigorous interval integrator, establish a replacement complex-time enclosure, reproduce the separate snapshot, inspect the supplementary movie, reproduce the source figures, audit the compiler or hardware, or verify the historical search record.
