# Independent referee report on *Zeros of optimal polynomial approximants in Hardy spaces*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-322](../papers/hardy-approximant-zeros/paper.md), version 1, in a separate session of the same kind of system as the author. The first reviewer found no mathematical gap, ran both programs and independently checked the calculations. The revision expands the arguments for differentiation at zeros, the midpoint bound, the logarithmic integrals and the constrained variations. It clarifies the subsequence normalization and the numerical coefficient test. A second OpenAI Codex session checked both theorems and the repairs, including the weaker bound used in the program. It did not repeat the full program runs. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is placed above the verdict. The verdict and line numbers refer to the draft reviewed. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `b2d0ca87fa79292b32559790dda882de2c5ae7828fb338fced6867c19013cb61`.

CORRECT

**PROVED — CORRECT.** Both theorems hold as stated. Theorem 1 gives a necessary and sufficient condition for accumulation at every circle point. The condition concerns the projection quotient \(G\). The examples show why a singularity of \(1/f\) alone is insufficient, even when \(f\) is bounded and zero-free in the disk and the approximant degrees tend to infinity. Theorem 2 proves strict exterior location in every degree and full-sequence equidistribution for \(f=1-z\).

**COMPUTED — CORRECT.** Both supplied programs reproduced their saved outputs. Independent exact checks covered \(1\le N\le32\) at \(p=2,4,6,8,10\). An independent numerical solve covered \(1\le N\le24\) at \(p=2,4,6,8\). The largest relative stationarity and moment defects in that solve were below \(8.4\times10^{-15}\) and \(1.3\times10^{-13}\), respectively.

**OPEN — outside the conclusions.** The report leaves general finite-degree exclusion of interior zeros and the endpoint problems untreated. Its statements of scope are accurate. I found no mathematical GAP or WRONG claim in the two proofs, their examples, or the reported checks.

Line references below refer to version 1 of `paper.md` unless a program is named.

## 1. Source, quantifiers, and setup

**PROVED — CORRECT, lines 9–15, 28, 167, 171–172.** I checked the definition on page 1, the standing assumptions on page 2, Theorem 3.4, Proposition 4.6, and Remark 5.4 on page 15 of the cited v2. The question concerns accumulation at **every** point of the unit circle. It does not require convergence of the zero measures along the full sequence or exclusion of individual zeros in each degree. Proposition 4.6 gives eventual exclusion on each compact subset of the open disk. [Bénéteau et al., pp. 1–2](https://arxiv.org/pdf/2511.08000v2#page=2) · [Theorem 3.4](https://arxiv.org/pdf/2511.08000v2#page=8) · [Proposition 4.6](https://arxiv.org/pdf/2511.08000v2#page=12) · [Remark 5.4](https://arxiv.org/pdf/2511.08000v2#page=15)

The distinction in line 28 is essential. The cited Hilbert-space paper defines \(W_f\) as the projection of \(1\) onto the closure of the polynomial multiples of \(f\). Both Theorems 6.1 and 6.2 require a singularity of \(W_f/f\) on the circle. In \(H^2\) with the normalization in the manuscript, \(W_f=aJ\), so \(W_f/f=a/F\). For outer \(f\) this is \(1/f\). The manuscript accurately addresses both the wording of the remark and the hypothesis of its cited theorem. [Bénéteau et al., Section 6, p. 21](https://arxiv.org/pdf/1606.08615#page=21)

For existence, multiplication by \(f\) maps the finite-dimensional polynomial space injectively onto a closed finite-dimensional subspace. A minimizing sequence in the image is bounded and has a convergent subsequence. Strict convexity gives uniqueness. For a constant \(v\) of modulus one, the real derivative at \(t=0\) of \(\|1-tvf\|_p^p\) is \(-p\Re(vf(0))\). Choose \(v=\overline{f(0)}/|f(0)|\). This excludes the zero polynomial, including at index zero.

## 2. Theorem 1

### Projection and absence of boundary zeros

**PROVED — CORRECT, lines 17–23 and 42–56.** By Hardy inner–outer factorization and outer cyclicity, the closure of \(f\mathcal P\) is \(JH^p\). The assumption \(f(0)\ne0\) permits the normalization \(a=J(0)>0\). A constant inner factor then equals one, and the projection is \(1\).

Otherwise \(0<a<1\). Put \(\alpha=2/p\), \(W=1-aJ\), \(Y=W^\alpha\), and
\[
h(w)=\frac{1-(1-aw)^\alpha}{w},\qquad h(0)=\alpha a.
\]
For \(|w|\le1\), \(1-aw\) is in the open right half-plane. Its principal argument multiplied by \(\alpha\) has absolute value less than \(\pi\). If the power is one, its modulus and argument force \(1-aw=1\). Thus the removable value at zero is nonzero and \(h\) is holomorphic and bounded away from zero on a neighborhood of the closed disk, after shrinking the neighborhood if needed.

On the circle, \(\overline J J=1\) almost everywhere and \(\alpha p=2\). Hence
\[
|Y|^{p-2}\overline YJ
=W^{1-\alpha}\overline W J
=W^{1-\alpha}(J-a).
\]
The last expression is bounded analytic and vanishes at zero. Its product with any \(u\in H^p\) has mean zero. These are exactly the complex stationarity conditions at \(Jh(J)=1-Y\) for approximation of \(1\) from \(JH^p\). Convexity gives minimality. This independently verifies the formula in the cited Theorem 3.4.

Cancellation gives \(G=h(J)/F\), with \(FG=1\) in the outer case. Thus \(G\) has no zeros in the disk and \(|FG|\ge c>0\). If a holomorphic extension vanished at \(\zeta\in\mathbb T\), then \(|G(r\zeta)|=O(1-r)\). It would follow that
\[
c'(1-r)^{-p}\le |F(r\zeta)|^p
\le\frac{1+r}{1-r}\|F\|_p^p,
\]
which is impossible for \(p>1\). This argument also covers a zero of order greater than one.

### Norm convergence and geometric rates

**PROVED — CORRECT, lines 58–77.** Write \(x=1-fq_n\), \(y=Y\), \(d_n=\|x\|_p\), \(d=\|y\|_p\), and \(s=\max(2,p)\). Density gives \(d_n\downarrow d\), and the midpoint residual has norm at least \(d\).

For \(p\ge2\), the pointwise parallelogram identity followed by convexity gives
\[
\left|\frac{x+y}{2}\right|^p+
\left|\frac{x-y}{2}\right|^p
\le\frac{|x|^p+|y|^p}{2}.
\]
Integration gives \(\|x-y\|_p^p\le 2^{p-1}(d_n^p-d^p)\).

For \(1<p<2\), set \(S=|x|+|y|\). At a point of modulus \(r\), the smaller eigenvalue of the real Hessian of \((|z|^2+\epsilon)^{p/2}\) is
\[
p(r^2+\epsilon)^{p/2-2}\bigl(\epsilon+(p-1)r^2\bigr)
\ge p(p-1)(S^2+\epsilon)^{(p-2)/2}
\]
on the segment joining \(x\) to \(y\). Midpoint convexity after subtracting half this lower bound times \(|z|^2\) gives the stated factor \(1/8\). Letting \(\epsilon\downarrow0\) gives zero deficit at \(S=0\) and the claimed lower bound elsewhere. Hölder with exponents \(2/p\) and \(2/(2-p)\) gives
\[
\|x-y\|_p^2
\le \left(\int S^{p-2}|x-y|^2\,dm\right)\|S\|_p^{2-p}.
\]
Here \(\|S\|_p\le2\). This proves the estimate in line 61 throughout the stated range.

Since \(x-y=f(G-q_n)\), inner isometry gives \(Fq_n\to FG\) in \(H^p\). Bounded point evaluation on compact disks and the positive minimum of \(|F|\) there give local uniform convergence \(q_n\to G\). Also \(\|Fq_n\|_p\le2\), so Cauchy's estimate on \(|z|=r<1\) gives \(|[z^k]q_n|\le C_r r^{-k}\). Summation and \(q_n(0)\to G(0)\ne0\) yield
\[
\lim_{n\to\infty}\|q_n\|_{\infty,\mathbb T}^{1/n}=1.
\]

### Leading coefficients and continuation

**PROVED — CORRECT, lines 79–87 and 25–26.** For \(n\ge1\), deleting \(b_nz^n\) from \(q_n\) gives a competitor of degree at most \(n-1\), so
\[
0\le d_{n-1}-d_n\le |b_n|\|f\|_p.
\]
If \(\limsup |b_n|^{1/n}<1\), summing from \(n+1\) to infinity gives \(d_n-d=O(\rho^n)\) for some \(\rho<1\). If \(G\) extends to a neighborhood of the closed disk, compactness supplies a concentric disk of radius greater than one, and Taylor truncation gives the same estimate by optimality.

As \(0\le d\le d_n\le1\), the mean value bound gives \(d_n^p-d^p\le p(d_n-d)\). Thus \(\|F(q_n-G)\|_p=O(\sigma^n)\), where \(\sigma=\rho^{1/s}<1\). For \(\sigma<r<1\) the two successive estimates give \(\max_{|z|=r}|q_n-q_{n-1}|=O_r(\sigma^n)\). The shift of index costs only the fixed factor \(\sigma^{-1}\). Therefore for \(1<t<r/\sigma\),
\[
\max_{|z|\le t}|q_n-q_{n-1}|
\le C_r(n+1)(\sigma t/r)^n .
\]
The series converges uniformly there and agrees with \(G\) in the unit disk. The boundary argument and compactness allow a slightly smaller closed disk still of radius greater than one on which the limit has positive minimum modulus. Uniform convergence then excludes zeros there eventually.

In the nonextension case, the circle supremum estimate gives the upper bound one on the leading-coefficient root limsup, and the preceding implication excludes a smaller value. A subsequence with nonzero leading coefficients and \(n_j\)-th roots tending to one therefore exists. This reasoning allows degree drops at other indices.

### Zero measures

**PROVED — CORRECT, lines 91–106.** Write \(P=b\prod_{j=1}^n(z-r_je^{i\theta_j})\). Under the three logarithmic assumptions, \(P(0)b\ne0\) eventually. The circle mean of each logarithmic factor is \(\log^+ r_j\). Consequently
\[
2\int\log|P|\,dm-\log|P(0)|-\log|b|
=\sum_j|\log r_j|.
\]
The right side is nonnegative and the left side is bounded above by \(o(n)\) by the supremum estimate. The positive part of \(\log|P|\) has integral \(o(n)\), and its mean is at least \(\log|P(0)|\), giving \(\int|\log|P||\,dm=o(n)\).

For \(k\ge1\), the real logarithm series gives
\[
-2k\int e^{ikt}\log|P(e^{it})|\,dm
=\sum_j e^{-k|\log r_j|}e^{ik\theta_j}.
\]
The sign and phase follow from integrating the negative-frequency term. At radius one the logarithms are dominated in absolute value by a constant plus \(|\log|\sin(t/2)||\) after rotation, using the identity in line 104. This integrable bound justifies both formulas for circle roots. Removing the weights costs at most \(k\sum_j|\log r_j|\). Division by \(n\), conjugation, and trigonometric polynomial density give angular equidistribution.

For any \(\eta>0\), at most \(o(n)\) roots have \(|\log r_j|\ge\eta\). On the remaining compact annulus a bounded continuous test function differs uniformly little from its radial restriction as \(\eta\downarrow0\). The exceptional roots contribute at most their proportion times twice the supremum of the test function. This proves weak convergence on the plane, including control of roots escaping to infinity. A nonnegative continuous bump positive at any prescribed circle point gives the asserted accumulation. Lines 71–87 supply all three logarithmic estimates on the chosen subsequence.

## 3. Examples testing the scope of Theorem 1

**PROVED — CORRECT, lines 28 and 110.** For
\[
J(z)=\exp\!\left(-\frac{1+z}{1-z}\right),\quad a=e^{-1},
\quad U=Jh(J),\quad f=(1-bz)U,
\]
the real part of the fraction is \((1-|z|^2)/|1-z|^2\). Thus \(J\) is inner and zero-free, and \(J(r)\to0\) as \(r\uparrow1\). For \(b=0,1/2\), the factor \(F=(1-bz)h(J)\) and its inverse are bounded analytic. Approximating \(1/F\) in \(H^p\) by polynomials proves cyclicity. We have \(f(0)=(1-a^2)^{2/p}\) subtracted from one, so \(f(0)\ne0\). Also \(1/f(r)\) diverges in modulus and \(G=1/(1-bz)\).

For \(b=0\), \(q_n=1\) for every \(n\) by uniqueness. For \(b=1/2\), the coefficient of \(z^{M+1}\) in the limit is \(2^{-M-1}\ne0\) for every \(M\). Local uniform convergence precludes infinitely many indices of degree at most \(M\). Thus the degrees tend to infinity, while Theorem 1 excludes zeros on a fixed neighborhood of the closed disk eventually. This directly disproves the general reciprocal-only reading even with no interior poles of \(1/f\).

**PROVED — CORRECT, line 112.** For \(J=(a-z)/(1-az)\), the map is holomorphic near the closed disk and maps that disk into the domain of \(h\). Compactness gives continuation of \(h(J)\). Since \(1-aJ=(1-a^2)/(1-az)\), a polynomial \(G\) would make \(1-JG\) rational. Equality with \((1-a^2)^{2/p}(1-az)^{-2/p}\) continues along \(0<z<1/a\). Its divergence at \(1/a\) has noninteger order for \(1<p<\infty,\ p\ne2\), impossible for a rational function. At \(p=2\) the quotient is indeed constant, so the qualification is necessary.

**PROVED — CORRECT, lines 114–121.** The bound \(\sum_{j\ge1}e^{-2j}<1/2\) ensures invertibility of \(G\) in \(H^\infty\). The nonzero coefficients satisfy \((e^{-\sqrt{k_j}})^{1/k_j}\to1\), giving radius one. The tail starts at \(e^{-k_j^3}\), and successive square roots increase by at least two, giving a uniform geometric bound. With \(n=k_j^2\), optimality gives
\[
\|q_n-T_j\|_p
\le \|G\|_\infty
\bigl(\|1-fq_n\|_p+\|1-fT_j\|_p\bigr)
\le 2\|G\|_\infty\|f\|_\infty\|G-T_j\|_\infty .
\]
The resulting error on \(|z|=2\) tends to zero because \(k_j^3-k_j^2\log2-\log(k_j^2+1)\to\infty\). The logarithm of the last term's modulus exceeds that of the preceding-term bound by at least
\[
(k_j-k_{j-1})\log2-\sqrt{k_j}-\log2\longrightarrow\infty.
\]
Rouché gives exactly \(k_j\) roots inside radius two. Testing with a continuous function equal to one on the unit circle and supported inside radius two gives normalized integrals tending to zero there. This disproves full-sequence convergence **with normalization by the index**, exactly the qualification in line 121.

## 4. Theorem 2

### Variations and moment identity

**PROVED — CORRECT, lines 30–38 and 125–145.** Division by \(1-z\) gives a bijection between the competitors and polynomials of degree at most \(N=n+1\) satisfying \(R(1)=1\). Coefficient conjugation and reversal each preserve the norm and constraint. Uniqueness gives real symmetric coefficients. Hence \(B(t)=e^{-iNt/2}R(e^{it})\) is real, including for odd \(N\), when \(B\) is antiperiodic and \(|B|^p\) is periodic.

For \(L(P)=\int |R|^{p-2}\overline R P\,dm\), the two real variations in \(P-P(1)R\) and its imaginary multiple give \(L(P)=\lambda P(1)\) through degree \(N\). Symmetry gives \(L((1-z)R)=A\). The leading term of \((1-z)R\) is \(-c_Nz^{N+1}\), so adding \(c_Nz^{N+1}\) brings it into the admissible degree range with value \(c_N\) at one. Thus
\[
A=c_N(\lambda-L(z^{N+1})).
\]
The polynomial \((1-z)(D-NR)\) has degree at most \(N\) and vanishes at one. Hence \(L((1-z)D)=NA\). Neither step assumes \(c_N\ne0\).

Differentiating \(R(e^{it})=e^{iNt/2}B(t)\) gives \(D=e^{iNt/2}(NB/2-iB')\). With \(u=|B|^p\), the real part of the derivative term is \(-\sin(t)u'/p\). Since \(p>1\), \(u\) is \(C^1\) through every zero. Integration by parts gives
\[
NA=\frac N2 A+\frac1p\int\cos t\,u\,dm
=\frac N2 A+\frac{\lambda-A}{p}.
\]
Therefore \(A=2\lambda/(pN+2)>0\). In particular \(c_N\ne0\), and \([z^n]q_n=c_N\).

### Coefficient bounds

**PROVED — CORRECT, lines 145–153.** Hölder gives
\[
|\lambda-L(z^{N+1})|=|L(z^N(1-z))|
\le 2\lambda^{1-1/p}.
\]
Dividing \(A\) by this bound yields \(\lambda^{1/p}/(pN+2)\). For \(p\ge2\), Cauchy–Schwarz gives the sharper estimate
\[
|L(z^N(1-z))|
\le (2A)^{1/2}\left(\int |R|^{p-2}\,dm\right)^{1/2}
\le (2A)^{1/2}\lambda^{1/2-1/p}.
\]
At \(p=2\) the second factor is one. Substitution gives precisely \(\lambda^{1/p}/\sqrt{pN+2}\).

For \(s=1+1/(pN)\), reversal and subharmonicity give
\[
\int |R(se^{it})|^p\,dm
=s^{pN}\int|R(e^{it}/s)|^p\,dm\le e\lambda .
\]
The maximum Poisson kernel for evaluation at \(1\) in this disk is \((s+1)/(s-1)=2pN+1\). Since \(R(1)=1\), \(\lambda\ge[e(2pN+1)]^{-1}\). All estimates include \(N=1\).

### Exterior location and the whole sequence

**PROVED — CORRECT, lines 155–157.** For a point \(\xi\) of maximum modulus, \(R(\xi z)/R(\xi)\) is feasible. A maximum greater than one would lower the norm. Nonconstancy follows from \(c_N\ne0\), so \(|R|<1\) in the disk. If \(R(\zeta)=1\) for a different circle point, uniqueness gives \(R(\zeta z)=R(z)\). Comparing coefficients forces each nonzero coefficient to have \(\zeta^j=1\). Infinite order is impossible. At finite order \(d>1\), \(R=S(z^d)\), and invariance of circle measure gives \(\|S\|_p=\|R\|_p\). Then \(S(1)=1\) and \(\deg S<N\), contradicting uniqueness and \(\deg R=N\). At one itself,
\[
q_n(1)=R'(1)=\sum_j jc_j=\frac N2\sum_j c_j=\frac N2.
\]
Thus every zero is strictly exterior. At \(n=0\), symmetry gives \(R=(1+z)/2\) and \(q_0=1/2\), so this case is included.

The normalized geometric sum used in line 157 tends to zero off \(1\) and has modulus at most one. Dominated convergence gives \(\lambda\to0\), and \(|c_0|\le\lambda^{1/p}\) gives \(q_n(0)\to1\). The quotient coefficients are partial sums of those of \(1-R\), giving the stated polynomial supremum bound. The lower bound on \(|c_N|\) decays only polynomially, and \(|c_N|\le1\). All three logarithmic hypotheses consequently hold along every positive index. The zero measure statement is a limit as \(n\to\infty\), so no division by zero at \(n=0\) is involved.

## 5. Exact example and computational checks

**PROVED — CORRECT, line 161.** For \(V=1+xz+z^2\),
\[
V^2=1+2xz+(x^2+2)z^2+2xz^3+z^4.
\]
Its coefficient inner products with \(V,zV,z^2V\) are \(3+3x^2,6x+x^3,3+3x^2\). Equality gives \(x^3-3x^2+6x-3=0\). The derivative is \(3(x-1)^2+3>0\), and the endpoint values are \(-3,1\). Thus exactly one real root exists and belongs to \((0,1)\). Normalization gives \(R=V/(2+x)\). The equal dual moments imply stationarity on the constraint, and strict convexity gives the unique optimum. Division yields \(q_1=(1+x+z)/(2+x)\), with zero \(-1-x<-1\).

**COMPUTED — CORRECT, line 163, `exact.py` lines 25–98 and `output/exact.txt`.** I reproduced the saved output and independently formed the Laurent coefficients of \(R^{p/2-1}\overline R^{p/2}\) for real trial coefficients. Reading the coefficient at \(-j\) gives \(L(z^j)\). For all 160 pairs \(1\le N\le32,\ p=2,4,6,8,10\), I tested symmetric signed trials
\[
c_j=(-1)^{\min(j,N-j)}(1+\min(j,N-j))^2
\]
and the two controls \(1+z^N\) and \(\sum_{j=0}^N z^j\). The general derivative identity checked was
\[
2p\,\Re L((1-z)D)=(pN-2)A+2\lambda.
\]
For \(1+z^N\), \(N\ge2\), all frequencies of \(|1+z^N|^p\) are multiples of \(N\) at these even exponents. Hence \(A=\lambda=\binom{p}{p/2}>0\), contradicting the optimum formula in all \(31\cdot5=155\) controls. The uniform Hilbert trial has identical dual values through \(N\) before normalization. At \(p=4\), for the unnormalized uniform trial, \(L(z)-L(1)=N-1\) by subtracting consecutive length-\((N+1)\) sums of the triangular coefficients of \((1+\cdots+z^N)^2\). This proves rejection for every \(N\ge2\).

For the projection check I squared the rational series with \(y_0=1\) and \(y_j=a(2j-3)y_{j-1}/(2j)\), obtaining \(1-aw\) through degree 64 at \(a=3/5\). The wrong residual \(1-aJ\) gives dual integrand \((1-aJ)(J-a)^2/J\). Using the analytic mean for nonnegative powers and conjugation for negative powers gives \(-a(1-a^2)=-48/125\). The projection test checks a truncated series and a negative control. The analytic identity follows independently from the argument in Section 2.

**COMPUTED — CORRECT, line 165, `sampling.py` lines 26–91 and `output/sampling.txt`.** I reproduced the saved output. I also solved for the \(N\) unrestricted real coefficients of \(q\) using Newton iteration with polynomial products for the gradient and Hessian. This avoids imposing reversal symmetry during the solve. I evaluated \(R\) on the 257 points \(\exp(2\pi i(j+0.31)/257)\) and tested all complex monomials through degree \(N\), the moment, the extra dual moment, \(q(1)\), and the improved coefficient bound.

The table reports maxima over \(1\le N\le24\) for each \(p\), rounded upward. The columns measure \(\max_{0\le j\le N}|L(z^j)/\lambda-1|\), \(|(pN+2)A/(2\lambda)-1|\), and \(|c_N(\lambda-L(z^{N+1}))/A-1|\).

| \(p\) | Stationarity | Moment | Extra dual moment |
|---:|---:|---:|---:|
| 2 | \(3.44\times10^{-15}\) | \(1.78\times10^{-15}\) | \(3.15\times10^{-15}\) |
| 4 | \(2.90\times10^{-15}\) | \(3.62\times10^{-14}\) | \(2.23\times10^{-14}\) |
| 6 | \(6.67\times10^{-15}\) | \(1.11\times10^{-13}\) | \(6.81\times10^{-14}\) |
| 8 | \(8.33\times10^{-15}\) | \(1.27\times10^{-13}\) | \(8.44\times10^{-14}\) |

The largest absolute error in \(q(1)=N/2\) was below \(7.2\times10^{-15}\). For \(p=4,N=2\), the independent residual coefficients were approximately \((0.3734388419032513,0.2531223161934974,0.3734388419032513)\). The even-exponent integrands tested here have frequencies of absolute value at most \(pN/2+1\le97\), so the grid introduces no aliasing in exact arithmetic. These remain floating-point observations.

**PROVED — CORRECT, lines 163–167 and README reproduction instructions.** In the supplied cosine solver, the last coordinate imposes the value at one. When \(N=1\) there are no free coordinates, and reconstruction gives the correct two coefficients \(1/2,1/2\). The second grid checks all monomial directions, including the extra degree for the endpoint identity. The code compares \(c_N^2\) with \(\lambda/(pN+2)\), a valid weaker consequence of the improved bound since \(0<\lambda\le1\) and \(p\ge2\). The analytic proof supplies the full constant. No theorem depends on the finite ranges.

## 6. What failed and what I did not check

**COMPUTED — Reproduction limits.** All seven entries matched the supplied SHA-256 manifest. I ran the two Python programs sequentially and compared their outputs directly. I did not execute `run_checks.sh` in the read-only release because lines 5–11 create temporary files there. During development of my independent checker I corrected the Laurent expression for the wrong-exponent control and the second Hessian term for \(p>4\), then increased the Newton iteration cap. The final run passed all stated ranges. The largest iteration count was 42.

**OPEN — Supplementary reference checks, lines 173–174.** The abstract of reference [3] confirms that it studies the residual \(1-p_nf\). I checked that distinction only at abstract level. The web reader could not open either GitHub PDF in reference [4], so I could not verify the descriptions of those drafts. Neither draft supplies a step in the proofs. [Acuaviva and Seco, abstract](https://arxiv.org/abs/2110.06788) · [Søvik, first draft](https://github.com/Oisov/math-preprints/blob/main/papers/opa-zeros.pdf) · [Søvik, second draft](https://github.com/Oisov/math-preprints/blob/main/papers/opa-zeros-remarks.pdf)

**OPEN — Remaining limits.** I did not compare the entire journal text with the cited preprint, audit the README’s search history, formally verify the proofs, certify floating-point rounding errors or polynomial roots, or test non-even exponents numerically. The arguments for \(1<p<2\), including the singular Hessian limit and differentiation through residual zeros, were checked analytically.
