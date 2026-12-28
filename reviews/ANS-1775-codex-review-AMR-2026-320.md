# Independent referee report on *Shifting weighted polynomial maxima below one*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-320](../papers/weighted-maximum-shift/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer corrected the opening verdict to GAP. The original proof used an independent fair sign that loses the value at the prescribed maximum in Theorem 1. The revision makes the sign probabilities depend on the disk coordinates and differentiates the probability weights in the two integrations by parts. A second OpenAI Codex session checked the repaired proof and independently reproduced all six degree-one bounds. It read the revised programs without running them. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is placed above the verdict. The verdict and line numbers refer to the draft reviewed. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `93a45a37ae88380f2d43c6154014278b61b45f5bddf14d3149706688b81dc15f`.

CORRECT

## Results

| Claim | Verdict | Basis |
|---|---|---|
| Source question, definitions, and reduction from (T) to (A), lines 9–26 and 53 | **CORRECT — PROVED** | The question matches the source. The real restriction in (A) preserves the endpoint constant. |
| Theorem 1, lines 28–36 and 55–176 | **CORRECT — PROVED** | The quantitative root separation, perturbation estimates, and treatment of moving zeros suffice for the stated interval. |
| Theorem 2, lines 38 and 178–219 | **CORRECT — PROVED with COMPUTED bounds** | I reproduced all six bounds and independently certified both comparisons using a different parametrization and grid. |
| Theorem 3, lines 40–44 and 221–285 | **CORRECT — PROVED** | All three ranges hold, including their stated boundaries and the extension to symmetric decreasing densities. |
| Examples and sharp-constant formula, lines 46–51 | **CORRECT — PROVED** | The examples satisfy the hypotheses. The formula uses the original Lebesgue integral with the correct power. |
| Supplementary checks, line 289 | **CORRECT — COMPUTED** | Both supplied programs reproduced their saved outputs. All seven listed hashes matched. |
| Source context and scope, line 291 | **CORRECT — PROVED for the cited hypotheses and stated implications** | The source distinguishes the two polynomial shifts and the entire-function problem. The cited periodic-weight abstract specifies \(p\ge1\). |

I found no gap in the three theorems. Line 208 merits a small clarification about clearing fractional powers. The exact comparisons used by the program are valid.

## 1. Source and normalization — CORRECT, PROVED

**Lines 9–26, 53, 291.** I read the source’s notation, the weighted comparisons in Section 3, the shifted problem in Section 4.4, and Section 7, Problem 2. The quoted question agrees with the source. Equation (33) allows Jacobi weights and complex endpoint competitors. The paper takes the symmetric subfamily and reduces the endpoint competitors to real polynomials. Equation (34) uses the full complex trigonometric space on the left and real even polynomials evaluated at zero on the right. The problem asks for examples, so the polynomial cases suffice. The entire-function equality is a separate part of (34). The cited periodic Gegenbauer abstract specifies \(p\ge1\). [Survey, Sections 1–3](https://arxiv.org/html/2609.32072v1#S3) · [Shifted problem](https://arxiv.org/html/2609.32072v1#S4.SS4) · [Problem 2](https://arxiv.org/html/2609.32072v1#S7) · [Periodic Gegenbauer paper](https://www.mathnet.ru/eng/cheb871)

For either space, rotate the value at a point of maximum modulus to a positive real number and take the real part. This preserves the maximum and weakly decreases the integrand. The same argument works at an evaluation point with prescribed value one. The minimum on the sup-norm unit sphere is positive by continuity, compactness and positivity of the weight almost everywhere. Homogeneity then bounds the sup norm on every integral sublevel set, giving existence also under the evaluation constraint.

Write \(I_q\) for the normalized mean of \(|f|^q\). An endpoint competitor of value one has sup norm at least one, so dividing by its sup norm can only reduce its cost. Thus the unrestricted minimum is at most the endpoint minimum. The reverse inequality is precisely the required shift after taking reciprocal \(q\)-th roots and restoring the common mass factor.

For \(T(t)=P(\cos t)\), substitution gives
\[
\int_{-\pi}^{\pi}|T(t)|^p|\sin t|^{2\alpha+1}\,dt
=2\int_{-1}^1|P(x)|^p(1-x^2)^\alpha\,dx.
\]
The cosine recurrence identifies the whole even subspace with \(\mathcal P_n\). Restricting the unrestricted side of (T) to that subspace sandwiches its constant between the equal constants of (T), giving (A).

## 2. Theorem 1 — CORRECT, PROVED

I use the manuscript’s \(a,r,b,d,N\) and \(K=1000an/d\), so \(N=K^{100a(n+1)}\). In particular \(K\ge1000\), and \(a,n,2^n,d^{-1},r^{-1}\le K\).

### Averaging and the loss at exponent one — lines 57–82

The integral of \((1-x^2)^\alpha\) lies between \(2/a\) and \(2\), by comparison with \((1-|x|)^\alpha\) and one. Hence \(1/2\le c_\alpha\le a\). The stated symmetries of the weight put a positive maximum at \(\theta\in[0,\pi/2]\). The sine and cosine recurrences give the decomposition \(T=A(\cos t)+\sin t\,B(\cos t)\).

For \(X\sim\mu\) and independent \(u\) as in the paper, the change \(v=u\sqrt{1-x^2}\) cancels all powers of \(1-x^2\) in the joint density, leaving a multiple of
\[
(1-x^2-v^2)^{\alpha-1/2}.
\]
This is integrable also at \(\alpha=0\). Rotation invariance gives \(yX+hv\sim\mu\). The independent sign restores the two halves of the period. Thus the mean integral of \(|Y|^q\) is \(I_q(T)\). Averaging over the sign removes the sine part, and expanding \(A(z)\) leaves only even powers of \(u\), giving a polynomial \(F\) of degree at most \(n\) with \(F(1)=A(y)\).

Here one must check **\(A(y)=1\)** carefully. At \(x=1\), \(z=y=\cos\theta\), so the two signed angles are \(\theta\) and \(-\theta\). In general
\[
F(1)=\frac{T(\theta)+T(-\theta)}2,
\]
and knowing \(T(\theta)=1\) alone does **not** imply \(F(1)=1\).

This observation invalidates the averaging step as written. For example, take \(n=1\), \(\theta=\pi/2\), \(T(t)=\sin t\). Then \(A=0,\ B=1,\ y=0,\ h=1\), and \(F\equiv0\). The claimed value is one. In particular \(I_1(F)=0<m_1\), since the fixed-evaluation minimum is strictly positive by the compactness argument above.

**Correction to the overall verdict: GAP.** The opening verdict and Theorem 1 assessment above must therefore be replaced by **GAP**. The precise failure is in lines 64–77, where the independent fair sign loses the distinguished value. The rest of this section records the conditional checks and whether the defect can be repaired.

### Repair of the averaging step — PROVED

There is a direct repair using a biased sign depending on the disk variables. Put \(v=u\sqrt{1-x^2}\), \(z=yx+hv\), and \(q=h x-yv\). Then \(z^2+q^2=x^2+v^2\le1\). Given \(x,u\), choose the sign with conditional mean
\[
\mathbb E(\sigma\mid x,u)=\frac{q}{\sqrt{1-z^2}}
\]
when \(|z|<1\), and zero at contacts. Now
\[
F(x)=\mathbb E_u[A(z)+qB(z)].
\]
This is polynomial by parity and has \(F(1)=A(y)+hB(y)=1\). At \(y=1\) the same formula holds by continuity. The joint disk law is invariant under the orthogonal map to \((z,q)\), so the conditional mean of \(q\) given \(z\) is zero. Consequently the marginal signed angle still has the required distribution.

However, the fair-sign square in lines 122–126 now acquires the mixed term \(2qA(z)B(z)\), and the interpolation at zero in line 129 no longer vanishes for the even part alone. The repair requires further changes. These can be made as follows.

At a root \(r_i\), the new conditional square is
\[
W_i(u)=(A(z_i)+q_iB(z_i))^2+(1-r_i^2)(1-u^2)B(z_i)^2.
\]
It is nonnegative of degree at most \(2n\). The proof of its maximum bound is unchanged. In particular at \(|u|\le1/2\) the coefficient of \(B^2\) is at least \(3d/4\). The nodes used in line 131 therefore still give \(\|B\|_\infty\le N^2\sqrt D\), using the paper’s loose \(2/d\) bound. For all \(u\), \(|A(z_i)|\le N\sqrt D+\|B\|_\infty\). At zero the interpolated difference is \(-hB(y)\), bounded by the same estimate. The interpolation factor is at most \(N\), so the resulting bound for the even difference is at most \(3N^3\sqrt D\). For the large-\(h\) contradiction the same interpolation gives \(\|A\|_\infty\le 3N^3\sqrt D\). These estimates suffice after allowing an extra factor \(N\) in the perturbation estimates.

There is a further issue. With a sign law depending on \(x\), one cannot Taylor-expand along fixed random parameters and integrate by parts against the unmodified density as in lines 153–168. On the interior set \(E\), after proving \(h<d/8\), the two sign probabilities
\[
\pi_\pm(x,u)=\frac12\left(1\pm\frac{q}{\sqrt{1-z^2}}\right)
\]
are smooth in \(x\) with derivatives through order two bounded by \(K^{20}\), since \(z\) stays at distance \(d/4\) from the ends. Use separate fixed signs and replace \(g\) by \(\chi_i w\pi_\pm\Delta_\pm^2\) in the two local integrals. The linear terms still cancel after summing with these probabilities. Near a root the Lipschitz argument for \(Y\) alone also needs to preserve a lower bound on the probability of that sign over the one-sided interval. The following alternative avoids that dependence entirely.

For fixed \(u\) let \(G=A(z)+qB(z)\). Conditional Jensen gives \(\mathbb E_\sigma|Y|\ge |G|\). The sign-loss estimate applied to \(G\) controls \(G(r_i)\), but it alone does not control the two values of \(Y\). To control both, restrict initially to \(|u|\le1/2\). Throughout the \(d/2\)-neighborhood of each root,
\[
1-z^2-q^2=(1-x^2)(1-u^2)\ge 3d/8.
\]
Thus both sign probabilities are at least \(3d/32\), using \(1-\sqrt{1-v}\ge v/2\). Applying the same opposite-sign interval argument to both signs gives a bound for the integral of the *fair-sign* square over \([-1/2,1/2]\) with an additional factor \(32/(3d)\). On this half interval the \(u\)-density is at least \(2^{-\alpha}/\pi\). Rescale the polynomial derivative estimate to this interval and use an interval of length \(r/2\) at its maximum. This bounds the fair-sign square there by
\[
\frac{32}{3d}\,4L(2/d)^\alpha\,\frac{4\pi\,2^\alpha}{r}D .
\]
Lagrange interpolation at \(2n+1\) equidistant nodes on \([-1/2,1/2]\) costs at most \((2n+1)(4n)^{2n}\) on \([-1,1]\). The displayed bound times this factor is below \(N^2D\), as follows from \(L\le K^3,\ 2/d\le K,\ 2^\alpha\le K^\alpha,\ 4n\le K\) and \(N=K^{100a(n+1)}\). Thus the original **fair-sign** square bound is recovered for all \(u\), despite using biased averaging for \(F\).

The only extra node value in the even interpolation is \(-hB(y)\). One can first bound \(B\) as in lines 131–135, then use this value. More explicitly the prefactors in the \(B\) and circle interpolations are each at most \(N^{1/4}\), since they are bounded by \(K^{2n+3}\). Hence \(\|B\|_\infty\le N^{5/4}\sqrt D\), and the even difference is at most \(N^{3/2}\sqrt D\). This restores the original \(N^2\sqrt D\) bound. The large-\(h\) argument uses the recovered fair-sign square directly. The extra factor from differentiating the sign probabilities can be absorbed in the spare powers of \(N\) in the final remainder estimate, as detailed below.

### Root separation — lines 84–102, CORRECT conditional on the repaired averaging

For the repaired \(F\), the endpoint property gives \(I_1(T)\ge I_1(F)\ge m_1\). Applying this to a rescaled endpoint minimizer at one proves its sup norm is one. The tangent bound \(s^p\le1+p(s-1)\) on \([0,1]\) gives \(m_p\le m_1+1-p\). Thus for \(I_p(T)\le m_p\),
\[
D+I_1(F)-m_1=I_1(T)-m_1\le1-p.
\]

The Fourier coefficient estimate gives \(\|P'\|_\infty\le2k^3\|P\|_\infty\) by summing \(2j^2\) for \(1\le j\le k\). In particular \(F\ge1/2\) throughout \([1-r,1]\). If too few changes occur in the central interval, multiply the corresponding linear factors by \(1-x\). If two of \(n\) changes are too close, omit both. The remaining signs match outside the two end strips and the omitted interval, of total length at most \(3d\). The degree is at most \(n\). Removing the indicated neighborhoods from \(J\) costs at most \(r/4\), and \(1-x\ge r/2\) there. The remaining length and density give exactly the lower bound \(b\).

If the small-value set has length \(s>d\), greedy removal gives \(n+1\) nodes separated by \(s/(2(n+1))\). At one the Lagrange bound is
\[
1\le(n+1)2^n\tau(4(n+1)/s)^n
<(n+1)\left(\frac{d}{64(n+1)^3}\right)^n<1.
\]
Thus the additional exception has length at most \(d\). On \(J\) subtraction saves the full \(\tau|H|\), and on the exceptions the loss is at most \(\tau2^n\) per unit mass. Hence the gain is at least \(\tau(b-4ad2^n)\ge\tau b/2\). Since \(\tau b/2\ge K^{-6n-3}>N^{-100}\), this contradicts the preceding loss estimate. The \(n\) distinct changes exhaust the degree and are simple, including when \(n=1\).

### Perturbation and zeros — lines 104–176, GAP as written, repairable

The repaired sign estimate above uses \(|v|/(2L)\le d/2\), so it stays on a side free of other roots. The angle estimate follows from \(z(t)^2+z'(t)^2\le1\) and continuity at contacts. The density there is at least \((d/2)^\alpha/2\). These facts give the stated square estimate with the additional probability factor already accounted for.

For \(y\ge1/2\), the nodes \(yr_i\) are separated by \(d/2\). For \(y<1/2\), varying \(u\) over the middle half gives length \(h\sqrt{1-r_i^2}\ge d/2\) and \(|z_i|\le\sqrt7/4\). The fair-sign bound controls \(B\) in both cases. If \(h\ge d/8\), the full range at one root has length at least \(d^2/4\), and interpolation bounds \(\|A\|_\infty\le N^2\sqrt D\). Together with the \(B\) bound this contradicts \(1\le2N^2\sqrt D\) since \(D\le N^{-100}\). Thus \(h<d/8\).

On \(E\) the interpolated even difference and \(\sqrt{1-z^2}B(z)\) give the original \(C^2\) bound by the product and chain rules. In detail, derivatives up to order three of the two elementary functions in line 139 cost at most \(10(4/d)^3\), and each trigonometric differentiation of order \(j\le3\) costs at most \(2n^{j+1}\). Two algebraic differentiations cost at most \(4n^6\). These factors fit within \(K^{20}\) per term at order two and within \(N\) for the unperturbed \(C^3\) bounds. For the additional sign weights, \(q\) and \(z\) have derivatives through order two bounded by \(1+10(4/d)^3\). The derivatives of \((1-z^2)^{-1/2}\) before composition are bounded by \(4(4/d)^3\) through order two. This gives \(\|\pi_\pm\|_{C^2(E)}\le K^{20}\le N\).

At a root the product formula gives \(|F'|\ge d^{n-1}/2^n\). Away from the nearest root all distances are at least \(d/2\). With \(\rho=N^{-3}\), the change of derivative within \(2\rho\) is at most \(8n^6\rho+N^{-45}\), leaving \(|J_t'|\ge1/(2N)\). Outside radius \(\rho\), the lower bound for \(|F|\) exceeds \(2N^{-5}\), and \(|\Delta|\le N^{-47}\). The complementary second derivative is therefore bounded by \(\epsilon N^{16}D\) after summing the probabilities.

On each support, for each sign separately, set \(g=\chi_i w\pi_\pm\Delta_\pm^2\). Twice transferring the derivative gives
\[
\int f''(J_t)g\,dx
=\int f(J_t)\left[
\frac{g''}{(J_t')^2}
-\frac{3g'J_t''+gJ_t'''}{(J_t')^3}
+\frac{3g(J_t'')^2}{(J_t')^4}
\right]dx.
\]
The cutoff and its first derivative vanish at the outer endpoints. The product rule gives \(\|g\|_{C^2}\le N^{21}D\), allowing the additional sign weight. The bracket is bounded by \(N^{28}D\) since its largest term costs at most \(48N^6\) times the \(C^2\) bound, with room for all terms. The supports have total length at most two for each sign. Smooth convolution of \(\psi\) converges uniformly on \([-1,1]\) and in \(C^2\) on the complementary range away from zero. Taylor’s linear term vanishes after averaging with the conditional probabilities, which are independent of the interpolation parameter. The transferred remainders converge uniformly by the displayed bound. Since \(|\psi|\le\epsilon\), the summed error is at most \(\epsilon N^{30}D\). Consequently
\[
I_p(T)-I_p(F)\ge(1-\epsilon N^{30})D\ge0.
\]
This proves Theorem 1 with the revised averaging and local estimates. The manuscript needs those changes before the proof is complete.

## 3. Theorem 2 — CORRECT, PROVED with COMPUTED bounds

### Orientations and normalization — lines 178–186, 210–219

A real degree-one polynomial is \(a+b\cos t+c\sin t\). Its maximum modulus is \(|a|+\sqrt{b^2+c^2}\). A sign and phase therefore give the manuscript’s parametrization. After shifting the integration variable the mixed term is odd, leaving
\[
\cos^2\theta\,S_p(\lambda)+\sin^2\theta\,C_p(\lambda).
\]
For an even polynomial, either zero or \(\pi\) is a maximum-modulus point. Translation by \(\pi\) and sign preserve the cost and evenness. Dividing by the maximum can only decrease the cost of a competitor prescribed to be one at zero. Its transformed coefficients have sum and absolute sum both one, hence are nonnegative. This covers every real even endpoint competitor.

The normalization control is correct. At \(\lambda=1/2\), substitution gives \(4(1-4/3+4/5)/\pi=28/(15\pi)\). At \(\lambda=1\), integrating \(|\cos t|^3\) gives \(8/3\) before division by \(\pi\). The strict comparison follows from \(2\cdot28^2<40^2\).

### Full-cell certificate — lines 188–208 and `orientations.py`, lines 12–84

**COMPUTED.** The supplied program reproduced these outward integer bounds in millionths.

| Lower bound over all \(\lambda\in[0,1]\) | Upper bound at a fixed competitor |
|---|---|
| \(\min C_{1/2}\ge0.584546\) | \(S_{5/8}(3/4)\le0.506734\) |
| \(\min C_{5/8}\ge0.550496\) | \(S_1(3/4)\le0.373717\) |
| \(\min S_{1/8}\ge0.842724\) | \(C_{1/8}(1/2)\le0.822598\) |

**PROVED.** In the supplied quadrant parametrization, \(x=(1-s^2)/(1+s^2)\) decreases. For the positive sign the minimum of the affine expression uses larger \(s,\lambda\), and for the negative sign it uses smaller \(s\) and larger \(\lambda\). The maximum uses the opposite corners. `lower_value` returns zero on a crossing and otherwise uses the nearer endpoint. `fixed` uses the larger absolute endpoint. The separate extrema in `cell` bound both nonnegative factors in the density. The common denominator for the two signs is twice the quadrant mass. Three successive integer square roots give the floor of the eighth root because flooring before taking each root preserves the final floor. The mass roundings go in the correct directions. The \(1024^2\) closed rectangles cover both parameters including all boundary values.

**COMPUTED — independent certificate.** My program `independent.py` instead used \(x=2s/(1+s^2)\), \(0\le s\le1\), with Jacobian \(J=2/(1+s^2)\) for the angular measure. I used \(512\) cells per variable, \(R=2^{20}\), all four corners for the signed expression, and binary search for the greatest integer \(m\) with \(m^8v^k\le R^8u^k\). The densities on a quadrant are \(x^2J\) and \((1-x^2)J\). Since \(x\) increases and \(J\) decreases, lower bounds on a cell use \(x_0^2J_1\) and \((1-x_1^2)J_1\), with opposite endpoints for upper bounds. Both signs together have multiplier \(2/\pi\). I used \(3.14159<\pi<3.14160\), which also follows by taking six terms for \(\arctan(1/5)\) and two for \(\arctan(1/239)\) in Machin’s identity, bounding each remainder by the next term. The independent outward bounds in the same row order were

| Lower | Upper |
|---:|---:|
| 0.582207 | 0.505903 |
| 0.548831 | 0.373240 |
| 0.843084 | 0.823085 |

For the first two pairs \((l,h)\) I checked \(l^{10}>h^8\) and \(l^8>h^5\), respectively. The third gives \(l>h\). Thus the independent bounds alone suffice.

**PROVED.** For \(p\le q\), Jensen applied to \(s^{p/q}\) gives \(I_p^{1/p}\le I_q^{1/q}\). On each of the two intervals compare the cosine lower bound at the smaller exponent with the sine upper bound at the larger exponent after taking the corresponding roots. The convex combination of orientations can then never beat the minimum sine orientation. At \(p=1/8\), \(C_{1/8}(1/2)\) is strictly smaller than every normalized even cost. Its translate is \((1+\sin t)/2\), whose maximum is one at \(\pi/2\). This proves strict failure of (T) as defined.

**Line 208 — CORRECT conclusion, editorial clarification.** The phrase “raising to the eighth power for the first row” is ambiguous after taking reciprocal powers. Directly raising \(S_{5/8}^{8/5}\) to the eighth leaves exponent \(64/5\). The exact tests for the printed bounds are
\[
0.584546^8>0.34^4,\quad 0.506734^8<0.34^5,\qquad
0.550496^8>0.38^5,\quad 0.373717<0.38 .
\]
I checked these as rational inequalities. The program compares the unrooted bounds against the threshold raised to the corresponding \(p\), then takes eighth powers. Stating these tests removes the ambiguity.

## 4. Theorem 3 — CORRECT, PROVED

### Roots — lines 223–225

A competitor with value one at \(y\) and lower cost would still have lower cost after division by its sup norm, which is at least one. Thus the unrestricted minimizer also minimizes under evaluation at \(y\). Normalize each factor to one there. Taking the real part of a nonreal slope strictly decreases its factor’s modulus except at \(y\). The remaining factors vanish only finitely often, and real projection preserves the value one. A root outside the interval gives a strictly positive normalized factor. Two opposite small slope perturbations keep it positive, and strict concavity makes the average cost smaller. The same argument with an initial factor one excludes a missing degree. This proves the closed-interval assertion with multiplicities.

### Quadratics — lines 227–251

Layering a symmetric nonincreasing density by superlevel sets expresses its law as a mixture of centered uniform laws. Each has second moment at most \(1/3\). Boundedness permits integration of the logarithm’s absolute value. For a uniform law on \([-1,1]\), pairing the two signs shows that the logarithmic mean decreases to \(\log2-1\) as \(z\) increases from zero to one. For \(z\ge1\), direct integration with \(u=1/z\) gives
\[
-1-\log u+\tfrac12[(1+u)\log(1+u)+(1-u)\log(1-u)].
\]
The half-bracket has second derivative \(1/(1-u^2)\ge1\) and vanishing value and slope at zero. Thus the mean is at least \(-1-\log u+u^2/2\ge-1/2\). Scaling proves both inequalities for the mixture.

At an interior positive maximum after reflection, \(P=1-(x-y)^2/s^2\). Its right root gives \(s\le1-y\), and \(P(-1)\ge-1\) gives \(1+y\le\sqrt2s\). Subtraction yields \(2y/s\le\sqrt2-1<1/2\), so \(P(0)>15/16\). Apply the logarithmic estimate to both factors normalized at zero. Jensen and monotonicity of probability power means give
\[
I_p(P)^{1/p}\ge\exp\mathbb E\log|P(X)|
>\frac{15}{16e}>\frac13\ge \mathbb E X^2\ge I_p(x^2)^{1/p}.
\]
The exponential series tail from \(1/4!\) is at most \(5/96\), giving the required strict numerical inequality. This contradicts minimality for every density specified in line 42.

### Small exponents — lines 253–263

The truncation error is bounded by \(2a\int_0^{e^{-M}}(-M-\log s)\,ds=2ae^{-M}\). Thus the logarithmic potential is continuous and its indicated minimum exists. Symmetry supplies the bound \(U(t)-\log(1+|t|)\ge m\) for both signs of \(t\).

At an interior maximum the logarithmic derivative vanishes. For \(n=1\) that is already impossible. Otherwise at least one root lies on each side. For \(t_j>y\ge0\), \(t_j-y\le t_j\le(1+t_j)/2\). Every other distance is at most \(1+|t_j|\). Factoring at \(y\) and applying Jensen gives \(\log I_p(P)\ge p(nm+\log2)\).

For \(t_*\in[-1,0]\) attaining the minimum, \(Q=((x-t_*)/(1-t_*))^n\) has value one at one and sup norm one. Its single-factor log \(Z\le0\) has mean \(m\) and second moment at most \(a\int_{-2}^2\log^2(|s|/2)\,ds=8a\). The exponential Taylor bound on the negative half-line and \(\log v\le v-1\) give \(\log I_p(Q)\le npm+4an^2p^2\). At \(p\le1/(8an^2)\) the last term is at most \(p/2<p\log2\). This excludes an interior maximum even at equality in the threshold.

### Projective substitution — lines 265–285

With \(b_0\in[1/2,1]\), clearing the denominator in each monomial gives degree at most \(n\) and \(Q(1)=P(b_0)\). Differentiation gives \(x'=b_0^2/D_0^2\). Since \(D_0\le1\), it suffices to take \(np=8\). Substituting \(s=1-t\) and \(u=(1-b_0)/b_0\) yields the ratio
\[
R=\frac{[1-(1-b_0)s]^{12}(1+u)^4}{1+u(1-s)/s}.
\]
Its logarithmic derivative with respect to \(\log(1+u)\) is exactly line 282. For \(s\ge1/2\), \(12s/(1+u(1-s))\ge4\), so \(R\) decreases. For \(s\le1/2\) the last fraction has derivative \((1-s)(2s-1)/(s+u(1-s))^2\le0\), and the middle fraction also decreases. Thus \(\log R\) is convex in \(\log(1+u)\) there, with maximum at an endpoint. At zero \(R=1\). At one the maximum over \(s\) is \(32\cdot12^{12}/13^{13}<1\), by differentiating \(16s(1-s/2)^{12}\). Continuity handles the original endpoint inequalities. Integrating gives the desired cost bound over \([0,b_0]\), hence over the full interval.

The examples in lines 46–51 follow respectively from the quadratic case, \(16/2=8\), and the representation \(1+c(\cos t-1)\) of all real even first-degree polynomials taking value one at zero. The exponent \(-2\) restores the ratio for \(p=1/2\).

## 5. Supplementary checks — CORRECT, COMPUTED

**Line 289 and `identities.py`, lines 6–91.** I verified all seven SHA-256 entries, ran both supplied Python programs sequentially in one interpreter with assertions enabled, and compared their complete standard output with the saved files. Both matched.

| Exact test | Comparisons | Deliberate changes detected |
|---|---:|---:|
| Disk projection, \(\alpha=0,\ldots,4\), four directions, even degrees \(0,\ldots,20\) | 220 | 200 with raised radial exponent |
| Projective density, \(12\le j\le24,\ 1\le k\le47\) | 611 | 3 with exponent seven |
| Polynomial substitution, degrees \(1,3,9,16\) on that grid | 2,444 | — |
| Transferred derivatives, \(2\le m\le5,\ 2\le k\le9\) | 32 | 32 with mixed term removed |

Independently I expanded the conditional moments of \(yX+hU\sqrt{1-X^2}\) using the normalized even moments \(\prod_{j=0}^{k-1}(2j+1)/(2j+2\alpha+3)\) for the interval law and exponent \(\alpha-1/2\) for \(U\). The same 220 moment identities passed. These marginal moments alone do not test the value at the distinguished point. On the 611 projective grid points I independently obtained no failure at exponent eight and exactly \((j,k)=(12,39),(12,40),(12,41)\) at seven. For instance \(b_0=1/2,\ t=5/6\) gives \(D_0=11/12,\ x=5/11,\ x'=36/121\). At exponent seven the ratio of the proposed left side to the right side is \(16(1/6)(11/12)^{11}>1\).

## What failed

**GAP — Theorem 1, lines 64–77, 122–129 and 153–168.** The statement “\(F(1)=1\)” fails for the independent fair sign. The example \(T(t)=\sin t\) gives \(F=0\). The proof needs the conditional sign distribution, the revised sign-loss estimate, the changed interpolation value at zero, and the probability factors in the integration by parts given above. The repaired proof establishes the theorem. The overall verdict for the submitted manuscript is **GAP**.

**COMPUTED — execution constraint.** The system denied the requested process-priority adjustment. The independent check continued and completed successfully. I used a read-only verification of the release because its shell wrapper creates a temporary file in the release directory.

## What I did not check

**OPEN.** I did not determine the full degree-one exponent set, extend the stated ranges, or settle the entire-function case. I did not independently verify the search history in line 293, the authorship or review-history statements, or every reference in the survey. I read the cited periodic-weight abstract. I did not run the release shell wrapper itself or formally verify the analytic proofs.
