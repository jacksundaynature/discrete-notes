# Independent referee report on *Sharpness and exact ranges for derivative means of harmonic quasiconformal maps*, earlier draft

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-338](../papers/harmonic-derivative-means/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer reproduced both outputs and checked 960 further cases with unequal factors. The author corrected the polynomial example and qualified the coefficient attribution. A second separate OpenAI Codex session checked both corrections, including the degree-two excess and the labels in arXiv v3. The full revision and the publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. Local links to the reviewer’s two scripts are rendered as filenames. SHA-256 of the original report: `4631e02ef3002798081b25dd6cfc2d3a334de3857405483848e84adeb395721f`.

CORRECT

**PROVED — CORRECT overall.** The fixed-radius improvement, simultaneous attainment, all four ranges of exact means, and uniformity in \(k\) follow from the stated geometric inputs. I found one **GAP in the attribution at line 211**. Reference [3] uses inconsistent conjecture labels. The coefficient implication is correct, and the paper proves its even-power result independently. I give a replacement sentence below.

**COMPUTED — CORRECT.** Both supplied programs reproduced their saved outputs. Independent rational arithmetic reproduced all 960 cases and 128 terminal ties, then passed 960 additional cases with unequal factors. Independent quadrature reproduced the reported comparisons and loss tests.

**OPEN.** The paper leaves the remaining powers and radii for the convex, starlike and close-to-convex classes, and the full equality classification, undetermined. Its opening summary respects those limits.

## 1. Source, hypotheses and geometric reduction

### PROVED — CORRECT, lines 9–46 and 219

I compared the normalizations, distortion, classes, powers, radii, both comparison pairs and the question against [1, §§1–2, pp. 1–5](https://arxiv.org/pdf/2505.05028v2#page=4). Open problem (1) specifically discusses realizing the proposed derivatives. A strict upper bound for the supremum at each fixed radius answers that concern as well as the question of equality of means.

With \(C=(1+z)/(1-z)\), the paper uses
\[
T_m=\frac{C^{m-1}}{(1-z)^2(1-kz)},\qquad
D_m=CT_m,\qquad B_{m,r}=\frac{1-z}{1-rz}D_m.
\]
Thus \(D_1=(1+z)/((1-z)^2(1-kz))\) and \(D_2=(1+z)^2/((1-z)^3(1-kz))\), exactly the analytic comparisons in [1]. The co-analytic comparisons are \(kzD_m\). The normalization \(g'(0)=0\) is essential for the factor \(r\). The stretch ratio is \((1+|\omega|)/(1-|\omega|)\), so \(K=1\) gives \(k=0\) and \(g'\equiv0\). The strict co-analytic conclusion explicitly excludes this case.

### PROVED — CORRECT, lines 50–67

I compared the two geometric statements against the displayed formulas and inclusions in [1, §§4.1–4.2, pp. 7–9](https://arxiv.org/pdf/2505.05028v2#page=7). Here is the algebra, including the phase normalization.

In the convex case the expression of positive real part equals
\[
e^{i(\alpha+\beta)}h'(z)
 (1+e^{-2i\alpha}\omega(z))(1-e^{-2i\beta}z^2).
\]
Its value at zero is \(e^{i(\alpha+\beta)}\). Division by that value gives the asserted factorization with one normalized factor.

In the close-to-convex case put \(\eta=e^{i\theta_0}\). Then
\[
R/Q=i\eta e^{-i\mu}(1-z^2)h'(\eta z)
                    (1+e^{2i\mu}\omega(\eta z)).
\]
In particular \(|R(0)|=|Q(0)|>0\). Dividing both by this common positive number preserves their half-plane conditions. The reciprocal of the rescaled \(Q\) also has positive real part. Normalizing the two factors at zero cancels \(i\eta e^{-i\mu}\). This gives
\[
H=h'(\eta z)=
\frac{\prod_{j=1}^m P_j(z)/P_j(0)}
 {(1-\xi z^2)(1-\psi(z))},
\quad |\xi|=1,\quad
\psi=-\epsilon\omega(\eta z),\quad |\epsilon|=1.
\]
For \(k>0\), Schwarz's lemma on \(\omega/k\) gives \(|\psi(z)|\le k|z|\). For \(k=0\) the same conclusion follows directly. Hence \(|g'|\le kr|h'|\) on the circle, which proves the comparison for every \(p>0\).

### PROVED — CORRECT, lines 32–38 and 69

Take \(h(0)=g(0)=0\), \(h'=T_m\), \(g'=(-1)^m kzT_m\). The Jacobian is \(|T_m|^2(1-k^2|z|^2)>0\). In both cases the derivative in the moving coordinate of the shear is
\[
\Re\frac{1+kz}{1-kz}=\frac{1-k^2|z|^2}{|1-kz|^2}
\in[1/K,K].
\]

For \(m=1\), \(h+g=z/(1-z)\) maps the disk onto \(\Re w>-1/2\). The harmonic map in this coordinate fixes the real part. The imaginary coordinate increases on every vertical line, with derivative bounded below by \(1/K\), so its limits at the two ends are \(\pm\infty\). The image is the whole half-plane.

For \(m=2\), \(h-g=z/(1-z)^2=(C^2-1)/4\) maps onto the plane slit along \((-\infty,-1/4]\). The shear fixes height. Every nonreal horizontal line maps increasingly onto itself. On the real interval \((-1/4,\infty)\), the derivative bounds and the value at zero give a left endpoint \(a\) satisfying
\[
-K/4\le a\le-1/(4K)<0
\]
and right endpoint \(+\infty\). The image is the plane minus \((-\infty,a]\). It is starlike about zero, horizontally convex and close-to-convex. These linewise arguments give global injectivity, and the positive Jacobian gives a local inverse everywhere. The normalized rotation \(e^{-i\gamma}f(e^{i\gamma}z)\) supplies every prescribed direction while preserving both means.

On these examples \(|g'|=kr|h'|\) on the whole circle. Both \(T_m\) and \(D_m\) have value one at zero, so their mean ratio tends to one as \(r\downarrow0\). For \(k>0\) the same ratio results on cancelling \(kr\) in the co-analytic comparison. This proves the radius-independent multiplier assertion, including its qualification about nonzero bounds.

## 2. Strict fixed-radius comparison and directional equality

### PROVED — CORRECT, lines 73–83

Use normalized angular measure. For continuous real data \(u\), let \(S_u(a)\) be the largest integral over sets of measure \(a\). A weight \(0\le w\le1\) of integral \(a\) gives at most \(S_u(a)\). Indeed choose a top-level set \(A\) of measure \(a\), splitting a level set at height \(c\) if necessary. Then \((1_A-w)(u-c)\ge0\) and \(\int(1_A-w)=0\).

For harmonic \(U\) and an analytic disk self-map \(\phi\) fixing zero, apply the radius-\(r\) Poisson formula at \(\phi(\sigma re^{it})\), \(0<\sigma<1\). Schwarz's lemma puts these points strictly inside that circle. For each fixed boundary angle, the Poisson kernel averaged in \(t\) is one by harmonicity after composition and the value at zero. Its integral in the boundary angle is also one. Integrating over a set of \(t\)'s of measure \(a\) therefore produces a weight of the preceding kind. Uniform convergence as \(\sigma\uparrow1\) proves the comparison of profiles.

The profile order implies the exponential integral order because
\[
\int(u-c)_+=\sup_{0\le a\le1}(S_u(a)-ca).
\]
On a common range \([A,B]\) use
\[
e^{px}=e^{pA}+pe^{pA}(x-A)+
\int_A^B p^2 e^{pc}(x-c)_+\,dc.
\]
The linear term compares by \(a=1\). This argument covers \(0<p<1\).

For \(P_0=P(0)\) of modulus one and positive real part, set
\[
\phi=\frac{P-P_0}{P+\overline{P_0}},\qquad
\tau=\frac{\overline{P_0}}{P_0}.
\]
The difference of the squared denominator and numerator moduli is \(4\Re P\,\Re P_0>0\). Thus \(\phi(0)=0\), \(|\phi|<1\), and \(P/P_0=(1+\tau\phi)/(1-\phi)\). Apply the harmonic comparison separately to the logarithms of the two factors. Their aligned majorant is \(\log|C|\). The dilatation contributes at most the profile of \(-\log|1-kz|\), with zero contribution at \(k=0\).

Finally \(\xi r^2e^{2it}\) is uniformly distributed on the circle of radius \(r^2\). Its denominator therefore has exactly the profile of \(1-rz\) at \(|z|=r\). The majorizing logarithms are even and nonincreasing on \([0,\pi]\), so a centered arc maximizes every summand simultaneously. Their sum is \(\log|B_{m,r}|\). This gives the claimed upper bound independently of the competitor.

### PROVED — CORRECT, lines 85–93

For \(A_s=C^m/((1-z)(1-sz)(1-kz))\),
\[
[z^n]\log A_s=\frac{1+m(1-(-1)^n)+s^n+k^n}{n}.
\]
These coefficients are nonnegative and nondecreasing in \(s\). Each coefficient of \(A_s^{p/2}\) is a polynomial with nonnegative coefficients in finitely many coefficients of \((p/2)\log A_s\). The branch is well defined by the logarithm vanishing at zero. Parseval at \(s=1,r\) and degree one give
\[
M_p(r,D_m)^p-M_p(r,B_{m,r})^p
\ge \frac{p^2r^2}{4}
\left((2m+2+k)^2-(2m+1+k+r)^2\right)>0.
\]
The lower bound is positive for every permitted \(p,r,k\). It proves a strict gap for the supremum. Multiplication by \(kr\) proves the co-analytic conclusion for \(k>0\).

### PROVED — CORRECT, lines 95–100 and part 4

After rotation to the vertical, \(F=h+g\) satisfies \(\Re F=\Re f\) and \(F'=h'(1+\omega)\ne0\). The map \(F\circ f^{-1}\) has first coordinate \(x\), so its Jacobian equals the vertical derivative of its second coordinate. This is \(|F'|^2/J_f>0\). Each vertical section is an interval, giving injectivity and vertical convexity of the analytic image. The shear sign and the two factors of the vertical criterion agree with [2, p. 45](https://bc.umcs.pl/Content/22059/PDF/czas4050_60_2006_6.pdf#page=3) and [p. 47](https://bc.umcs.pl/Content/22059/PDF/czas4050_60_2006_6.pdf#page=5).

The product of the two linear factors in the criterion is \(1-2e^{-i\mu}\cos\nu\,z+e^{-2i\mu}z^2\). If \(\Re P\) vanishes anywhere, the minimum principle and analyticity force a purely imaginary constant of modulus one. Its log modulus is zero, whose profile is bounded by that of \(\log|C|\) since the latter has mean zero. Otherwise the half-plane calculation applies. Each linear denominator gives the profile of \(1/(1-z)\) in log modulus. Including \(1/(1+\omega)\) gives the majorant \(C/((1-z)^2(1-kz))=T_2\). The rotated slit example attains both bounds for every \(p,r\).

## 3. Even powers

### PROVED — CORRECT, division lemma, lines 104–132

I checked the endpoint equations, the sign propagation and both weight sequences. Write \(v=x/(1-\psi)\), \(y=\psi v\). For \(k=0\) the result is immediate. For \(k>0\), the multiplier \(\psi/z\) has modulus at most \(k\). Multiplying the degree-\((n-1)\) truncation of \(v\) by this multiplier gives the coefficients \(y_1,\ldots,y_n\) through degree \(n-1\). Parseval on smaller circles and passage to radius one for the finite output prefix give
\[
\sum_{i=1}^n|y_i|^2\le k^2\sum_{i=0}^{n-1}|v_i|^2.
\]

For fixed \(N\) define \(t_n=b_n+kt_{n-1}\), \(t_{-1}=0\), \(U_n=t_n+kU_{n+1}\), \(U_{N+1}=0\), \(U_{-1}=kU_0\). Eliminating \(t\) gives
\[
(1+k^2)U_n-kU_{n-1}-kU_{n+1}=b_n
\]
also at zero. With \(L_n=U_n/b_n\), \(J_n=U_{n+1}b_n-U_nb_{n+1}\), this gives
\[
k(J_n-J_{n-1})=b_n^2((1+k^2-kd_n)L_n-1).
\]
The endpoints are \(J_{-1}=-kU_0b_0<0\) and \(J_N=-U_Nb_{N+1}<0\). At a first positive \(J_n\), the product inside the parentheses exceeds one, its first factor is positive, and \(L_{n+1}>L_n\). Since \(d_n\) is nonincreasing, the product at the next index again exceeds one. Iteration contradicts \(J_N<0\). Thus \(L_n\) is nonincreasing. For \(N=0\) only the initial weight is needed.

Log-concavity makes each \(b_{n-j}/b_n\) nondecreasing in \(n\) for fixed \(j\). Consequently \(kt_{n-1}/b_n=\sum_{j=1}^n k^j b_{n-j}/b_n\) is nondecreasing, and \(U_n/(kt_{n-1})\) is nonincreasing for \(n\ge1\).

Weighted Cauchy–Schwarz with \(b_n+kt_{n-1}=t_n\) gives
\[
\frac{U_n}{t_n}|v_n|^2
 \le \frac{U_n}{b_n}|x_n|^2+
       \frac{U_n}{kt_{n-1}}|y_n|^2,
\]
omitting the last term at zero. For decreasing nonnegative weights \(w_i\), the weighted sum of \(a_i\) equals \(\sum_{j=0}^N(w_j-w_{j+1})\sum_{i=0}^j a_i\) with \(w_{N+1}=0\). Apply this identity to the two prefix comparisons, starting at one for \(y\). The result is
\[
\sum_{n=0}^N\frac{U_n}{t_n}|v_n|^2
\le\sum_{n=0}^N U_nb_n+
\sum_{n=0}^{N-1}\frac{kU_{n+1}}{t_n}|v_n|^2.
\]
The difference of the two weights on \(|v_n|^2\) is one, including at \(N\). Moreover
\[
\sum_{n=0}^NU_nb_n
=\sum_{j=0}^Nt_j\sum_{n=0}^jk^{j-n}b_n
=\sum_{j=0}^Nt_j^2.
\]
This proves the division lemma for every prefix.

### PROVED — CORRECT, admissibility and iteration, lines 134–145

Direct expansion gives \(W_1=(1-z)^{-2}\), \(W_2=(1+z)/(1-z)^3\), with coefficients \((n+1)^m\). Their ratios decrease, and \(d_n\) is respectively \(2\) and \(2+2/(n+1)^2\), including \(n=0\).

For positive log-concave sequences, a lower triangular Toeplitz minor of order two compares the product at two inner indices with that at two outer indices of the same sum. Decreasing consecutive ratios give the required sign, with negative indices set to zero. Finite triangular matrix multiplication realizes convolution, so Cauchy–Binet gives the same sign for the product. Adjacent minors give log-concavity.

For \(a=b*c\), expanding \(a_{n-1}+a_{n+1}\) gives exactly
\[
\frac{a_{n-1}+a_{n+1}}{a_n}
=\frac{\sum_{i=0}^n d_i b_i c_{n-i}}{a_n}
 +\frac{b_0c_{n+1}}{a_n}.
\]
The change of old weights multiplies them by \(c_{n+1-i}/c_{n-i}\), increasing in \(i\). The covariance of these multipliers with \(d_i\) is nonpositive by the pairwise difference formula. The new \(d_{n+1}\) is no larger than any old value. Finally \(c_{n-i}/c_{n+1}\) is a product of reciprocal consecutive ratios and increases weakly with \(n\). Hence \(a_n/c_{n+1}\) increases and the last fraction decreases. This verifies both hypotheses through every convolution used.

The \(n\)-th positive Fourier coefficient of \(\Re P_j\) at radius \(\rho\) is \(\rho^n[z^n]P_j/2\), bounded in modulus by \(\Re P_j(0)\le1\). Thus \(X\) has coefficient moduli bounded by those of \(C^m/(1-z^2)=W_m\). Products give this for \(X^l,W_m^l\). Dividing \(l\) times gives \(H^l\preceq T_m^l\), since the comparison divisors add positive log-concave geometric sequences for \(k>0\). At \(k=0\) no division is needed. Summing the prefix inequalities with weights \((1-r^2)r^{2N}\) gives the squared coefficient sums at radius \(r\), hence the asserted result for \(p=2l\).

## 4. Non-even powers and uniformity

### PROVED — CORRECT, lines 149–173

The factors are zero-free in the disk and the normalized logarithms exist. Rotation leaves the means and prefix comparisons invariant. If \(H'(0)=0\), any rotation suffices. Using \(t=p/2\), \(b=2m+k\), \(\delta=b-H'(0)\), \(q=1-\Re\xi\), \(E=\delta+q\), the differentiation of the Cayley factors gives
\[
\delta=\sum_j(1-\Re u_j(0)+1-\Re(\tau_j u_j(0)))
          +k(1-\Re v(0)).
\]
All summands are nonnegative. Thus \(0\le\delta\le b\le5\), \(0\le q\le2\), and \(\Delta_1=t^2\delta(b+H'(0))\ge c\delta\) on each specified compact \(t\)-interval.

For a disk function \(u\), put \(e=1-\Re u(0)\). Applying the real-part Fourier estimate to \(1-u\) bounds every nonconstant coefficient by \(2e\), including when \(e=0\). Since \(|1-u(0)|^2\le2e\),
\[
u(z)=1+i\Im u(0)+O_\rho(e),\qquad
|\Im u(0)|\le\sqrt{2e}\quad (|z|\le\rho).
\]
For \(kv\) the error is \(O_\rho(k(1-\Re v(0)))\) and the imaginary constant is at most \(\sqrt{2k\delta}\). This avoids division by small \(k\). For \(\xi\) use \(|1-\xi|^2=2q\).

Expand each \(\log(1\pm zw)\) in \(w\) along the segment from its real model value to its actual value. The second derivative is bounded by \(\rho^2/(1-\rho)^2\). The linear multipliers have real Taylor coefficients, and the same argument applies with \(z^2\) to \(\xi\). Hence
\[
\log H-\log T_m=iV+O_\rho(E),\qquad
\|V\|_\rho=O_\rho(\sqrt E)
\]
with real Taylor coefficients for \(V\). Removing the quadratic factors gives the estimates with \(\delta\) alone.

For \(D=\log H-\log T_m\), the errors in \(e^{tD}-1-itV\) and its derivative \(De^{tD}-iV\) are both \(O_\rho(E)\), by \(D-iV=O_\rho(E)\), \(D=O_\rho(\sqrt E)\) and bounded \(E,t\). The real-coefficient model \(T_m^t\) and its \(t\)-derivative are uniformly bounded on \(|z|\le\rho\), since all denominators there have modulus at least \(1-\rho\) or \(1-\rho^2\). Cauchy's estimates give real coefficient errors \(O_\rho(E\rho^{-n})\) and imaginary errors \(O_\rho(\sqrt E\,\rho^{-n})\), also after differentiation. In the squared modulus the linear cross term uses only the real error. The quadratic errors are \(O_\rho(E\rho^{-2n})\), including the differentiated products. This proves the bound on \(|\Delta_n|+|\partial_t\Delta_n|\) uniformly up to \(k\uparrow1\).

### PROVED — CORRECT, lines 175–185

After removing the quadratic denominator the model log coefficients in degrees one and two are \(b\) and \(k^2/2\). Exponentiation gives \(a=t^2b^2/2+tk^2/2\) in degree two. Restoring the denominator gives \(a+t\) versus \(a+t\xi+w\), with \(|\Re w|\le C\delta\) and \(|w|\le C\sqrt\delta\). Therefore
\[
\Delta_2=2atq-2\Re((a+t\bar\xi)w)-|w|^2
\ge 2atq-C(\delta+\sqrt{q\delta}).
\]
Here \(at\ge2t^3\), so absorbing the mixed term gives \(\Delta_2\ge cq-C_0\delta\) uniformly on the compact interval. This handles the case \(\delta=0,\ q>0\), where degree one gives no loss.

For \(r\le\rho/2\) the geometric tail from degree three is at most \(C_3Er^6\). Choose \(r_I\le\rho/2\) with \(C_0r_I^2+C_3r_I^4\le c/2\) and \(C_3r_I^2\le c/2\), decreasing \(c\) to a common lower constant if necessary. The loss is at least \((c/2)(\delta r^2+qr^4)\). This proves the closed upper endpoint in part 2 uniformly in \(k\).

### PROVED — CORRECT, lines 187–195

At an integer \(l\ge1\) all prefixes are nonnegative. Retaining degrees one and two gives
\[
L(l,r)\ge(1-r^2)\big[r^2\Delta_1+r^4(\Delta_1+\Delta_2)\big].
\]
Since \(\Delta_1+\Delta_2\ge\max(0,cq-C_0\delta)\), use a fraction \(0<\lambda\le1\) with \(\lambda C_0\le c/2\). For \(r\le R<1\) this yields
\[
L(l,r)\ge(1-R^2)\big[(c/2)\delta r^2+\lambda c q r^4\big].
\]
Fix \(R<\rho<1\). On \(l/2\le t\le3l/2\) the derivative in degree one is \(O(\delta)\), and the terms from degree two onward sum in absolute value after differentiation to \(O_{R,l}(Er^4)\). Uniform geometric convergence justifies differentiation. Thus
\[
|L(t,r)-L(l,r)|\le C_{R,l}|t-l|(\delta r^2+qr^4).
\]
Choose \(\epsilon_{R,l}\le l\) small enough that \(C_{R,l}\epsilon_{R,l}/2\) is less than the preceding lower-bound constant. This proves part 3 for arbitrarily small positive radii and uniformly in \(k\). When \(E=0\), all disk factors with positive weight attain their aligned values at zero, so the maximum principle makes them constant and \(\xi=1\). At \(k=0\) the unused dilatation factor drops out. Hence \(H=T_m\) in the chosen rotation.

## 5. Finite checks and examples

### COMPUTED — CORRECT, line 199, `programs/prefix.py` and `output/prefix.txt`

I used unscaled rational arithmetic in `referee.py`. For independently chosen \(A_j\), I expanded the \(l\)-th power of
\[
\frac{(1+cz)\prod_j(1+A_jz)}
 {(1-\xi z^2)(1+c(1-k)z-kz^2)\prod_j(1-A_jz)}.
\]
For a quotient \(P/Q\) with \(Q(0)=1\), I computed \(x_n=P_n-\sum_{j=1}^n Q_jx_{n-j}\), treating missing coefficients as zero. I expanded \(T_m^l\) directly from \((1+z)^{(m-1)l}/((1-z)^{(m+1)l}(1-kz)^l)\). I accumulated the unweighted squared differences at every degree \(0,\ldots,36\).

| Grid | Cases | Negative prefixes | Ties at degree 36 |
|---|---:|---:|---:|
| Common \(A\), as released | 960 | 0 | 128 |
| \(m=2\), ordered \(A_1\ne A_2\) | 960 | 0 | 0 |

The common grid uses \(m=1,2\), \(l=1,2,3,4\), \(A=-1,1/3,1\), \(\xi=\pm1\), \(k=0,1/4,4/5,9/10\), \(c=-1,-1/2,0,2/3,1\). The 128 ties also follow exactly. For each \(m,l\), alignment requires \(A=\xi=1\) by the first two degrees and the prefix bounds. For \(k=0\) all five choices of \(c\) work. For \(k>0\) degree one requires \(c=1\). Thus \(2\cdot4\cdot(5+3)=64\) choices arise from this alignment. There are another 64 by the rotation \(z\mapsto-z\) **only if the dilatation rotates with the other factors**. For this grid the rotated model has \(\psi=-kz\), realized by \(c=-1\) for \(k>0\), and either sign of the aligned argument gives \(\xi=1\). The two signs \(A=\pm1\) therefore give \(2\cdot2\cdot4\cdot8=128\).

The released program's scaling is consistent. If \(s\) is the product of denominators, substitution \(z\mapsto sz\) multiplies degree \(n\) by \(s^n\). Its recurrence for the gap multiplies the preceding gap by \(s^2\) before adding the next scaled squared difference, so the resulting value is \(s^{2n}\) times the true prefix gap. The sign and ties are exact.

### PROVED — CORRECT, lines 201–205 and 207

For \(0<k<1\), composing \(kz/(1-kz)\) with \(z^2\) gives \(kz^2/(1-kz^2)\). Its second coefficient is \(k\), exceeding \(k^2\). This refutes coefficientwise domination from that subordination alone.

For \(B=1/(1-z)\), \(x=(17+31z)/25+z^2\), \(\psi=z/10\), the input prefixes are \(289/625,2,3,3,\ldots\) if the polynomial is taken literally. Against \(1,2,3,4,\ldots\), they satisfy every required input inequality. The divided coefficients through degree two are \(17/25,327/250,2827/2500\) versus \(1,11/10,111/100\). Their squared-sum difference is
\[
\frac{289}{625}+\left(\frac{327}{250}\right)^2+
\left(\frac{2827}{2500}\right)^2
-1-\left(\frac{11}{10}\right)^2-\left(\frac{111}{100}\right)^2
=\frac{7713}{781250}>0.
\]
Thus the counterexample works with the displayed polynomial. The continuation of its input prefixes printed at line 201 is **WRONG**. The exact correction is given below.

For the phase test, the coefficients of the logarithm of the changed derivative are
\[
\frac{m+1+(m-1)(-1)^{n+1}+k^n\lambda^n}{n}.
\]
Their moduli are bounded by the aligned coefficients. At degree one \(|2m+k\lambda|<2m+k\) for \(k>0,\ |\lambda|=1,\ \lambda\ne1\). Exponentiating after multiplication by \(p/2\) preserves domination by the positive model, with strict loss at degree one. Parseval gives strict loss at every positive radius for all \(p>0\).

### COMPUTED — CORRECT, lines 207–209, `programs/circles.py` and `output/circles.txt`

The release runner verified the manifest and printed `prefix OK` and `circles OK`. I also evaluated the functions directly on 4,096 shifted nodes, comparing the extremal means to 2,049 differently shifted nodes. My independent routine took the \(p\)-th root. The released routine compares the \(p\)-th powers, as required for its additive gap formula.

| Independent test | Range or result |
|---|---|
| Main grid | 108 cases, \(m=1,2\), \(k=0,1/3,0.8\), \(r=1/4,1/2,7/8\), \(p=1/2,1,2,7/2,4,6\) |
| Largest relative discrepancy of extremal means | \(4.44\cdot10^{-16}\) |
| Even-power product comparisons | 54 passed |
| Incorrect doubled-angle substitutions | 18 rejected |
| Phase changes \(i,e^{2\pi i/3},-1\) for \(k>0\) | 216 rejected, smallest relative loss about \(0.01063\) |
| Quadratic-phase loss | 60 passed, largest final relative error about \(1.3585\%\) |

For the analytic competitor I used \(w=z(z-0.4i)/(1+0.4iz)\) and \(H=C(w)^m/((1-iz^2)(1-kz(0.6+z)/(1+0.6z)))\). I also checked the two shear derivative identities and the co-analytic factor. The doubled-angle identity follows by integrating a \(2\pi\)-periodic function over two periods. Its incorrect radius replacement gives a strictly larger mean by Parseval on \((1-z)^{-p/2}\) at radii \(r^2<r\).

For the loss test I used \(m=1,2\), \(k=0,0.8\), \(p=0.3,1.93,2.07,3.9,4.1\), \(\theta=0.03,0.15,0.5\), and \(r=0.08,0.04,0.02\) with 1,024 midpoint nodes. To limit cancellation I set \(w=z^2\), \(q=2\sin^2(\theta/2)\) and evaluated
\[
-|T_m(z)|^p\mathop{\mathrm{expm1}}\nolimits\!\left(-t\log1p
 \frac{2(q\Re w+\sin\theta\,\Im w)}{|1-w|^2}\right).
\]
This is exactly the difference of the two integrands. Dividing its average by \(qr^4\) gives the reported target \(2at\) in the limit. In every case the last sample was closer than the first.

As an additional numerical test, `stress.py` checked 240 analytic products through degree 24 with \(m=1,2\), \(k=0,10^{-10},0.3,0.999999999\), \(l=1,2,4\), and ten complex choices per triple. Each disk function was \((a+bz)/(1+\bar a b z)\), \(|a|<1,\ |b|=1\), with separate unimodular phases in the Cayley factors and quadratic denominator. I used a 256-point discrete Cauchy integral at radius \(0.72\). All nonconstant prefix gaps were positive in floating-point arithmetic. The finite tests supply examples. The proof covers arbitrary degrees and disk functions independently.

## 6. What failed and how to repair it

### PROVED — WRONG, line 201, continuation of the input sums

The exact faulty text is “\(289/625,2,3,4,\ldots\) (adding one at each subsequent degree)”. For the displayed \(x=(17+31z)/25+z^2\), the coefficient at degree three is zero. Its prefix through degree three is \(3\), and every later prefix is also \(3\). The supplied program checks only degrees zero through two for this example.

Replace the quoted text with **“\(289/625,2,3,3,\ldots\) (constant from degree two onward)”**. Alternatively replace \(z^2\) in \(x\) by \(z^2/(1-z)\) if the increasing sequence is desired. Either repair preserves the output excess through degree two. The failure concerns the printed continuation alone.

### PROVED — GAP, line 211, literal attribution of the coefficient bounds

The phrase “coefficient bounds stated in [3, Theorems 1.1 and 1.2]” needs a qualification. In the cited v3, p. 5 labels the disk-covering assertion **Conjecture B** and the coefficient inequalities **Conjecture C**, equation (1.7). On p. 6 Theorem 1.1 refers to **Conjecture B**. The proof in §2.5 works on the coefficient inequalities. Theorem 1.2 states the convex coefficient bounds explicitly. The prescribed-direction implication uses inclusion in the close-to-convex class. [Li and Ponnusamy, pp. 5–6, 10 and §§2.1, 2.5](https://arxiv.org/pdf/2504.08284v3)

A precise replacement is:

> The coefficient inequalities in [3, (1.7), §2.5] for the starlike and close-to-convex classes and in [3, Theorem 1.2] for the convex class imply the corresponding even-power derivative mean bounds by products and Parseval. In [3, v3] Theorem 1.1 refers to Conjecture B, whereas §1.4 labels the coefficient inequalities Conjecture C.

Indeed the intended derivative majorants have coefficients
\[
[z^{n-1}]T_m=\sum_{j=0}^{n-1}k^j(n-j)^m,\qquad
[z^{n-1}]kzT_m=\sum_{j=1}^{n-1}k^j(n-j)^m .
\]
Dividing by \(n\) gives the corresponding primitive coefficient bounds. If these bounds hold, taking \(l\)-fold products and applying Parseval gives the even-power conclusion. The observation at line 211 about the use of Schwarz's lemma is accurate. The \(kz^2\) example tests the subordinated factor alone. The paper's finite-sum proof supplies its own justification for the claimed means.

### OPEN — Scope, lines 213–215

I found no extension of the theorem's quantifiers in the opening paragraph. Part 2 gives a radius depending on the compact exponent interval. Part 3 allows its exponent neighborhood to shrink as \(R\uparrow1\). Neither proof requires uniformity at \(p=0\) or \(r=1\). The cited Theorem 5 of [4] concerns Hardy and weighted Bergman membership for its specified subclass. [Parashar, Ponnusamy and Kaliraj, Theorem 5](https://arxiv.org/pdf/2608.28121)

## What I did not check

I used the geometric results in the forms printed in [1] and the shear and directional statements in [2]. I did not reconstruct the original proofs of both geometric lemmas cited through [1], verify the full journal edition, or audit the search history at line 213. I did not establish coefficientwise domination for the full geometric classes, classify every equality case, or determine the remaining exact means. The angular computations have no certified interval error bounds. I ran the supplied checks on the available Python installation only. The system denied the requested lower scheduling priority, although the short independent runs completed successfully.
