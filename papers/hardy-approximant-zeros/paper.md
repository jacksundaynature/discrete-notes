# Zeros of optimal polynomial approximants in Hardy spaces

2026-12-27 (version 1)

> **Status.** AMR-2026-322, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Both proofs are analytic. The exact and floating-point checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-1777](../../reviews/ANS-1777-codex-review-AMR-2026-322.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The first reviewer found no mathematical gap, ran both programs and independently checked the calculations. The revision expands the arguments for differentiation at zeros, the midpoint bound, the logarithmic integrals and the constrained variations. It clarifies the subsequence normalization and the numerical coefficient test. A second OpenAI Codex session checked both theorems and the repairs, including the weaker bound used in the program. It did not repeat the full program runs. The publication edits were not reviewed again. [Bénéteau et al., §6](https://arxiv.org/pdf/1606.08615#page=21) treat the projection quotient at p = 2. For 1 − z the exterior location is classical at p = 2, and [Søvik, Remarks on the zeros of optimal polynomial approximants, Theorem 4](https://github.com/Oisov/math-preprints/blob/main/papers/opa-zeros-remarks.pdf) gives full-sequence equidistribution in that case. [Søvik’s Theorems 1–3](https://github.com/Oisov/math-preprints/blob/main/papers/opa-zeros.pdf) give interior zeros for other functions at p ≠ 2. The overlap reviewer read both manuscripts through the GitHub Contents API. [Hughes and Nikeghbali, Theorem 1](https://arxiv.org/pdf/math/0406376#page=2) gives a zero distribution criterion once the coefficient estimates are available. [Blatt and Saff, Theorem 3](https://www.math.vanderbilt.edu/saffeb/texts/73.pdf#page=3) concerns uniform best approximation. No human has checked anything. There is no formal proof or claim of novelty.

## Question and results

Bénéteau, Cheng, Felder, Khavinson, Manolaki and Maronikolakis [1, Remark 5.4, p. 15] ask, “Does such a Jentzsch-type phenomenon occur in $`H^p`$ for $`p\ne2`$?” The phenomenon is accumulation of zeros at **every** point of the unit circle as the index tends to infinity. We use their standing assumptions [1, p. 2]: $`1<p<\infty`$, $`f\in H^p`$, $`f(0)\ne0`$. On the open unit disk $`\mathbb D`$ take the usual Hardy norm, the supremum over radii of the normalized circular $`L^p`$ norms. Equivalently use boundary values on $`\mathbb T=\partial\mathbb D`$ with $`dm=dt/(2\pi)`$, $`z=e^{it}`$. The optimal polynomial approximant to $`1/f`$ is

```math
q_n=\arg\min_{\deg q\le n}\|1-fq\|_p,\qquad n=0,1,\ldots .
```

A minimizing sequence of products $`fq`$ is bounded in a finite-dimensional subspace and hence has a subsequence converging there. Strict convexity and injectivity of multiplication by $`f`$ give uniqueness. We use the real derivative

```math
\left.\frac{d}{ds}\|x+sv\|_p^p\right|_{s=0}
=p\Re\int |x|^{p-2}\overline x v\,dm ,
```

with zero dual density at zeros of $`x`$. For $`|s|\le1`$ the difference quotients of the integrand are bounded by $`p(|x|+|v|)^{p-1}|v|\in L^1`$ by Hölder. Taking $`x=1`$ and $`v=-f\overline{f(0)}/|f(0)|`$ gives derivative $`-p|f(0)|`$ by the mean value formula. Thus $`q_n\ne0`$ for every index.

**Theorem 1 (proved).** Factor $`f=JF`$ with $`J`$ inner (bounded analytic with unimodular boundary values almost everywhere), $`F`$ outer (cyclic for polynomial multiplication), and $`a=J(0)>0`$. Define

```math
G=\frac{1-(1-aJ)^{2/p}}{f}
```

using the principal power and cancelling the inner factor. For $`J=1`$ put $`G=1/f`$. The product $`fG`$ is the nearest point to one in the closure of the polynomial multiples of $`f`$. Exactly one alternative holds.

* If $`G`$ has no holomorphic extension to a neighborhood of the closed disk, there are indices $`n_j\to\infty`$ with $`\deg q_{n_j}=n_j`$ and $`n_j^{-1}\sum_{q_{n_j}(w)=0}\delta_w\to m`$ weakly on the plane, counting multiplicities. Every circle point is a limit of zeros.
* If $`G`$ extends, the polynomials converge uniformly to its extension on some closed disk of radius greater than one and are eventually zero-free there.

For outer $`f`$, a boundary singularity of $`1/f`$ therefore suffices. For general $`f`$, the same condition permits eventual exclusion near the entire circle, even for bounded zero-free functions with approximant degrees tending to infinity. The Hilbert space theorems cited in the remark [2, Theorems 6.1–6.2] assume a boundary singularity of the **projection quotient** $`W_f/f`$, which here at $`p=2`$ is $`G`$. The question about accumulation is distinct from exclusion of zeros in each degree.

**Theorem 2 (proved).** For $`f=1-z`$, every $`q_n`$ has degree $`n`$ and all its zeros have modulus greater than one. The zero measures above converge to $`m`$ along the whole sequence. For $`N=n+1`$, put $`R=1-(1-z)q_n`$, $`\lambda=\|R\|_p^p`$. Then

```math
\int (1-\cos t)|R|^p\,dm=\frac{2\lambda}{pN+2},\qquad
|[z^n]q_n|\ge\frac{\lambda^{1/p}}{pN+2}
\ge\frac{1}{(pN+2)[e(2pN+1)]^{1/p}}.
```

For $`p\ge2`$ the lower bound on the leading coefficient improves to $`\lambda^{1/p}/\sqrt{pN+2}`$.

## Projection and approximation rates

We use the classical inner–outer factorization and cyclicity theorem for Hardy spaces. Multiplication by $`J`$ is isometric, so the closure of the polynomial multiples of $`f`$ is $`JH^p`$. We recall the projection formula of [1, Theorem 3.4] with its verification. For nonconstant $`J`$, put $`\alpha=2/p`$, $`Y=(1-aJ)^\alpha`$ and

```math
h(w)=\frac{1-(1-aw)^\alpha}{w},\qquad h(0)=\alpha a .
```

Use the principal power. Since $`0<a<1`$ and $`0<\alpha<2`$, the argument of the power lies strictly between $`-\pi`$ and $`\pi`$ for $`|w|\le1`$. The power can equal one only at $`w=0`$. Thus $`h`$ is holomorphic near the closed disk and bounded away from zero there. We have $`fG=Jh(J)=1-Y`$. On the circle,

```math
|Y|^{p-2}\overline Y J=(1-aJ)^{1-\alpha}(J-a).
```

The right side is bounded analytic and vanishes at zero. Multiplication by any $`u\in H^p`$ gives an $`H^1`$ function of mean zero. Hence all directional derivatives of the objective raised to the power $`p`$ vanish at $`fG`$ in the subspace. Convexity proves optimality. For $`J=1`$ the projection is simply one.

Consequently $`G=h(J)/F`$ in the nonconstant case and $`FG=1`$ otherwise. In both cases $`G`$ is holomorphic and zero-free in the disk and $`|FG|\ge c_0>0`$ there. An extension with a zero at $`\zeta\in\mathbb T`$ would give $`|F(r\zeta)|\ge c/(1-r)`$ near one, contradicting the Poisson bound $`|F(r\zeta)|^p\le (1+r)\|F\|_p^p/(1-r)`$.

Write $`d_n=\|1-fq_n\|_p`$, $`d=\|Y\|_p`$ (use $`Y=0`$ for outer $`f`$). By density $`1\ge d_n\downarrow d`$. With $`s=\max(2,p)`$ we have

```math
\|f(q_n-G)\|_p^s\le C_p(d_n^p-d^p).
```

Indeed set $`x=1-fq_n`$, $`y=Y`$. Their midpoint has norm at least $`d`$. For $`p\ge2`$, the parallelogram identity and convexity of $`t^{p/2}`$ give $`|(x+y)/2|^p+|(x-y)/2|^p\le (|x|^p+|y|^p)/2`$ pointwise. For $`1<p<2`$ put $`S=|x|+|y|`$. The scalar midpoint deficit is at least $`p(p-1)S^{p-2}|x-y|^2/8`$, interpreted as zero at $`S=0`$. At radius $`r`$ on the segment the smaller eigenvalue of the real Hessian of $`(|z|^2+\epsilon)^{p/2}`$ is $`p(r^2+\epsilon)^{p/2-2}(\epsilon+(p-1)r^2)\ge p(p-1)(S^2+\epsilon)^{(p-2)/2}`$. Subtract the corresponding quadratic, apply midpoint convexity and let $`\epsilon\downarrow0`$. Integrate and use Hölder,

```math
\|x-y\|_p^2\le \left(\int S^{p-2}|x-y|^2\,dm\right)\|S\|_p^{2-p},
\qquad \|S\|_p\le2 .
```

In particular $`Fq_n\to FG`$ in norm by inner isometry. For $`|z|\le r<1`$, the Poisson bound gives $`|u(z)|\le ((1+r)/(1-r))^{1/p}\|u\|_p`$ for $`u\in H^p`$. Apply this to $`F(q_n-G)`$ and divide by the positive minimum modulus of $`F`$ on that disk to get local uniform convergence of $`q_n`$ to $`G`$. For each $`0<r<1`$ the bound $`\|Fq_n\|_p\le2`$ and Cauchy's estimates give

```math
\max_{\mathbb T}|q_n|\le C_r(n+1)r^{-n}.
```

Letting $`r\uparrow1`$ bounds the limsup of the $`n`$th roots by one. Since $`\max_{\mathbb T}|q_n|\ge |q_n(0)|\to|G(0)|>0`$, the limit is one.

Put $`b_n=[z^n]q_n`$. Deleting that term gives

```math
0\le d_{n-1}-d_n\le |b_n|\|f\|_p .
```

If $`\limsup |b_n|^{1/n}<1`$, summing the tail gives $`d_n-d=O(\rho^n)`$ for some $`0<\rho<1`$. The same conclusion holds if $`G`$ extends: its Taylor polynomials approximate it geometrically on the circle by Cauchy's estimates, and multiplication of their uniform errors by $`\|f\|_p`$ bounds the excess distance.

In either case $`d_n^p-d^p\le p(d_n-d)`$, so $`\|F(q_n-G)\|_p=O(\sigma^n)`$ with $`\sigma=\rho^{1/s}<1`$. Choose $`\sigma<r<1`$. Point evaluation and division by $`F`$ bound $`q_n-q_{n-1}`$ by $`O_r(\sigma^n)`$ on $`|z|=r`$. Cauchy's coefficient bounds give on $`|z|\le t`$, $`1<t<r/\sigma`$, a bound $`O_r((n+1)(\sigma t/r)^n)`$. Summing the differences extends the limit uniformly to this larger disk. Shrinking it slightly ensures that $`G`$ is zero-free there by the boundary argument, proving eventual exclusion. In the absence of continuation we have therefore proved $`\limsup |b_n|^{1/n}=1`$.

## From coefficients to zeros

Here is the elementary zero distribution argument. For degree $`n`$ polynomials $`P`$ along any sequence, suppose the logarithms of the circle supremum norm, the absolute constant term and the absolute leading coefficient are all $`o(n)`$. Write the roots as $`r_j e^{i\theta_j}`$. The constant and leading coefficients are eventually nonzero. Each factor $`z-r_j e^{i\theta_j}`$ contributes $`\log^+r_j`$ to the logarithmic mean, while $`\log|P(0)|=\log|[z^n]P|+\sum_j\log r_j`$. Thus the following nonnegative sum is bounded above by $`2\log\max_{\mathbb T}|P|-\log|P(0)|-\log|[z^n]P|=o(n)`$.

```math
\sum_j|\log r_j|=2\int\log|P|\,dm-\log|P(0)|-\log|[z^n]P|=o(n).
```

Also $`\int|\log|P||\,dm=o(n)`$ since the positive part is bounded by the positive log of the supremum and the mean is at least $`\log|P(0)|`$. For fixed $`k\ge1`$, expansion of the same factors gives

```math
-2k\int e^{ikt}\log|P(e^{it})|\,dm
=\sum_j e^{-k|\log r_j|}e^{ik\theta_j}.
```

Indeed, after extracting the larger radius the logarithmic term is $`\log|1-se^{i(t-\theta_j)}|`$ with $`s=\min(r_j,1/r_j)`$. For $`s<1`$ the series is $`-\sum_{\ell\ge1}s^\ell\cos(\ell(t-\theta_j))/\ell`$, with mean zero and integral against $`e^{ikt}`$ equal to $`-s^ke^{ik\theta_j}/(2k)`$. For $`s=1`$ pass to the limit by domination using $`|1-se^{ix}|^2=(1-s)^2+4s\sin^2(x/2)`$ for $`s\ge1/2`$. This also justifies the circle means above. Removing the weights costs at most $`k\sum_j|\log r_j|=o(n)`$. After division by $`n`$ every positive angular moment tends to zero, as do the negative ones by conjugation. Trigonometric polynomial density gives angular equidistribution. Only $`o(n)`$ zeros lie outside any fixed annulus around the circle, so uniform continuity on compact annuli gives weak convergence against bounded continuous functions on the plane.

Apply this with $`P=q_{n_j}`$ where $`|b_{n_j}|^{1/n_j}\to1`$ and $`b_{n_j}\ne0`$. The preceding section supplies both other estimates. Every open ball centered on the circle then contains zeros for all sufficiently large indices of this subsequence, by testing with a nonnegative continuous function supported there and positive at the center. This proves Theorem 1.

### Two limits on the conclusion

**The reciprocal alone.** Take $`J(z)=\exp(-(1+z)/(1-z))`$. The real part of the fraction is $`(1-|z|^2)/|1-z|^2`$ inside and zero on the circle except at one, so $`J`$ is zero-free inner with $`a=e^{-1}`$. Put $`U=1-(1-aJ)^{2/p}=Jh(J)`$. For $`b=0`$ or $`b=1/2`$ take $`f=(1-bz)U`$. Thus $`f`$ is bounded and zero-free in the disk. The factor multiplying $`J`$ is invertible in $`H^\infty`$, hence cyclic by density of polynomials applied to its inverse. Since $`J(r)\to0`$ as $`r\uparrow1`$ and $`f(0)=1-(1-a^2)^{2/p}>0`$, $`f`$ satisfies the hypotheses and $`|1/f(r)|\to\infty`$. Yet $`G=1/(1-bz)`$. When $`b=0`$ the multiplier one already attains the projection in every degree. For $`b=1/2`$ local uniform convergence to a nonpolynomial forces the degrees to tend to infinity (use Cauchy's formula on any bounded-degree subsequence). Both cases have eventual exclusion near the circle.

Another example with an interior pole of $`1/f`$ is $`f=J=(a-z)/(1-az)`$, $`0<a<1`$. Here $`G=h(J)`$ extends by compactness, and $`1-JG=(1-a^2)^{2/p}(1-az)^{-2/p}`$. For $`p\ne2`$ this cannot be rational, since analytic continuation along $`0<z<1/a`$ would give divergence of noninteger order at $`1/a`$, impossible for a rational function. Thus $`G`$ is nonpolynomial and again the degrees tend to infinity.

**The need for a subsequence.** Let $`k_1=4`$, $`k_{j+1}=k_j^6`$ and $`G=1+\sum_{j\ge1} e^{-\sqrt{k_j}}z^{k_j}`$. Since $`\sqrt{k_j}\ge 2j`$ the coefficient sum after the constant is less than $`1/2`$, so $`f=1/G`$ is bounded and invertible in $`H^\infty`$, hence outer. The Taylor radius of $`G`$ is one since $`(e^{-\sqrt{k_j}})^{1/k_j}\to1`$. Put $`n=k_j^2`$ and truncate after $`k_j`$ to obtain $`T_j`$. The tail starts at $`e^{-k_j^3}`$ and successive terms on the circle decrease in modulus by a factor at most $`e^{-2}`$. Since $`q_n-T_j=G((1-fT_j)-(1-fq_n))`$, optimality gives

```math
\|q_n-T_j\|_p\le2\|G\|_\infty\|f\|_\infty
\|G-T_j\|_\infty=O(e^{-k_j^3}).
```

Each coefficient of the difference is bounded by this norm. Hence on $`|z|=2`$ the difference is $`O((n+1)2^n e^{-k_j^3})=o(1)`$. The last term of $`T_j`$ has modulus $`2^{k_j}e^{-\sqrt{k_j}}`$, while the preceding terms sum in modulus to at most $`2\cdot 2^{k_{j-1}}`$ for $`j\ge2`$. By Rouché's theorem $`q_n`$ has exactly $`k_j=o(n)`$ zeros inside that circle for large $`j`$. A continuous test function between zero and one, equal to one on the unit circle and supported in $`|z|<2`$, has integral at most $`k_j/n\to0`$ against these index-normalized measures. Its integral against $`m`$ is one. This rules out full-sequence convergence with normalization by the index.

## Strictly exterior zeros for f = 1 − z

For $`f=1-z`$ the residuals at index $`n=N-1`$ are exactly the polynomials of degree at most $`N`$ with value one at one, by division by $`1-z`$. Let $`R=\sum_{j=0}^N c_jz^j`$ be the unique minimizer. Coefficient conjugation and reversal $`z^N\overline{R(1/\bar z)}`$ preserve the constraint and norm. Thus $`c_j=c_{N-j}\in\mathbb R`$, and $`B(t)=e^{-iNt/2}R(e^{it})`$ is real. Define

```math
L(P)=\int |R|^{p-2}\overline R P\,dm,\quad
A=\int (1-\cos t)|R|^p\,dm,\quad D=zR'(z).
```

Use zero for the dual density at zeros of $`R`$. Real and imaginary variations vanishing at one give $`L(P)=\lambda P(1)`$ through degree $`N`$ by subtracting $`P(1)R`$. By symmetry $`\int(1-z)|R|^p\,dm=A`$. The polynomial $`(1-z)R+c_Nz^{N+1}`$ has degree at most $`N`$ and value $`c_N`$ at one. Also $`(1-z)(D-NR)`$ has degree at most $`N`$ and vanishes there. Applying $`L`$ gives

```math
A=c_N(\lambda-L(z^{N+1})),\qquad L((1-z)D)=NA .
```

On the circle $`D=e^{iNt/2}(NB/2-iB')`$. With $`u=|B|^p`$ this yields

```math
NA=\Re L((1-z)D)=\frac N2 A-\frac1p\int \sin t\,u'(t)\,dm
=\frac N2 A+\frac{\lambda-A}{p}.
```

Here $`u`$ is periodic and continuously differentiable even through zeros, with $`u'=p|B|^{p-2}BB'`$ interpreted as zero there. Integration by parts gives the last equality. Solving yields $`A=2\lambda/(pN+2)>0`$, so $`c_N\ne0`$ and $`[z^n]q_n=c_N`$. Hölder gives $`|\lambda-L(z^{N+1})|\le2\lambda^{1-1/p}`$. For $`p\ge2`$ use instead

```math
|L(z^N(1-z))|\le (2A)^{1/2}
\left(\int |R|^{p-2}\,dm\right)^{1/2}
\le (2A)^{1/2}\lambda^{1/2-1/p}.
```

Here $`\lambda-L(z^{N+1})=L(z^N(1-z))`$ and $`|1-z|^2=2(1-\cos t)`$. At $`p=2`$ the second factor is one. Dividing $`A`$ by the respective upper bounds gives the two stated estimates for $`|c_N|`$. To bound $`\lambda`$ from below take $`s=1+1/(pN)`$. By reversal, $`\int|R(se^{it})|^p\,dm=s^{pN}\int|R(e^{it}/s)|^p\,dm\le e\lambda`$. The Poisson majorant at one in the disk of radius $`s`$ now gives $`1\le (2pN+1)e\lambda`$.

If $`|R(\xi)|=\max_{\mathbb T}|R|`$ with $`\xi\in\mathbb T`$, then $`R(\xi z)/R(\xi)`$ is feasible with norm $`\|R\|_p/|R(\xi)|`$. The maximum is therefore one, and nonconstancy gives $`|R|<1`$ in the disk. If $`R(\zeta)=1`$ elsewhere on the circle, uniqueness forces $`R(\zeta z)=R(z)`$. Infinite order forces constancy, while finite order $`d>1`$ gives $`R(z)=S(z^d)`$ with $`\deg S<N`$, $`S(1)=1`$ and the same norm. This contradicts uniqueness since $`c_N\ne0`$. Also $`q_n(1)=R'(1)=N/2`$ by symmetry. Since $`(1-z)q_n=1-R`$, this proves strict exterior location, including $`n=0`$ when $`q_0=1/2`$.

Finally the competitor $`(1+z+\cdots+z^N)/(N+1)`$ is bounded by one and tends to zero almost everywhere, so $`\lambda\to0`$ and $`q_n(0)=1-c_0\to1`$. Fourier coefficient extraction gives $`|c_j|\le\|R\|_1\le\lambda^{1/p}\le1`$, giving $`\max_{\mathbb T}|q_n|\le(N+1)^2`$ by summing the coefficients of the quotient, each a partial sum of coefficients of $`1-R`$. The leading coefficient has modulus at most one and the explicit lower bound decays only polynomially in $`N`$. Thus all three logarithms are $`o(n)`$ along the entire sequence $`n\ge1`$, proving Theorem 2.

## Checks and scope

**Exact example (proved).** For $`p=4,N=2`$ put $`V=1+xz+z^2`$, where $`x^3-3x^2+6x-3=0`$. There is one real root, in $`(0,1)`$, by the endpoint signs and derivative $`3(x-1)^2+3`$. Matching coefficients of $`V^2`$ against $`z^j V`$ gives $`3+3x^2,6x+x^3,3+3x^2`$ for $`j=0,1,2`$. Equality is exactly the cubic. Thus $`R=V/(2+x)`$ is stationary and hence optimal, giving $`q_1=(1+x+z)/(2+x)`$.

**Exact finite checks.** Both proofs are analytic. For $`p=2m`$ the dual values are coefficient inner products of $`R^m`$ with $`z^jR^{m-1}`$. The exact program uses integer convolution to check $`L((1-z)R)=A`$ and $`2p\Re L((1-z)D)=(pN-2)A+2\lambda`$ on symmetric trial polynomials for $`1\le N\le32`$, $`p=2,4,6,8,10`$. It checks the Hilbert optimizer in this degree range and the quartic example by rational reduction. As a negative control, the tests reject imposing the optimum moment identity on $`1+z^N`$ for $`2\le N\le32`$ at all five exponents, and reject equal coefficients for the quartic example. At $`p=4,a=3/5`$ it checks the residual square through order 64 in the inner variable. Using exponent one instead gives the nonzero stationarity integral $`-48/125`$ against $`J`$, since the dual density times $`J`$ is then $`(1-aJ)(J-a)^2/J`$ and $`\int J^k\,dm=a^{|k|}`$ for integer $`k`$ by the mean value formula and conjugation.

**Numerical evidence.** A separate floating-point Newton solve on a cosine grid, followed by complex monomial tests on a different grid, checked $`1\le N\le24`$ at $`p=2,4,6,8`$. The relative stationarity and moment defects were below $`10^{-9}`$. The code tests $`c_N^2\ge\lambda/(pN+2)`$ with absolute slack $`10^{-12}`$. This follows from the stronger analytic bound since $`0<\lambda\le1`$ and $`\lambda^{2/p}\ge\lambda`$ for these exponents. Equal residual coefficients failed for $`p=4`$, $`2\le N\le24`$. See the saved output for the ranges. These tests do not certify numerical roots.

For $`1<p<\infty`$ and $`f(0)\ne0`$, accumulation at every circle point is thus equivalent to the existence of at least one boundary singularity of $`G`$. The examples limit the reciprocal criterion and full-sequence assertion. For $`f=1-z`$ both strict exterior location in every degree and full-sequence convergence hold. General finite-degree exclusion and the endpoint problems remain outside the proofs. The literature check was incomplete as detailed in the [README](README.md).

## References

1. C. Bénéteau, R. Cheng, C. Felder, D. Khavinson, M. Manolaki and K. Maronikolakis, [Metric projections, zeros of optimal polynomial approximants, and some extremal problems in Hardy spaces](https://arxiv.org/pdf/2511.08000v2#page=15), especially pp. 1–2, Theorem 3.4, Proposition 4.6 and Remark 5.4.
2. C. Bénéteau, D. Khavinson, C. Liaw, D. Seco and B. Simanek, [Zeros of optimal polynomial approximants: Jacobi matrices and Jentzsch-type theorems](https://arxiv.org/pdf/1606.08615#page=21), Section 6.
3. A. Acuaviva and D. Seco, [Equidistribution of zeros of some polynomials related to cyclic functions](https://arxiv.org/abs/2110.06788). The abstract concerns zeros of the residuals $`1-q_nf`$.

## Changes

- 2026-12-27 (version 1). A separate OpenAI Codex session, the same kind of system as the author, found no mathematical gap or false claim in the initial manuscript. A second OpenAI Codex session checked the repairs described below. This revision spells out differentiation at zeros, the midpoint estimate for $`1<p<2`$, the logarithmic means and Fourier coefficients, and the degree-constrained variations for $`1-z`$. It clarifies the normalization in the subsequence example and the weaker coefficient inequality used in the numerical program. The descriptions of two inaccessible drafts have been removed. Both theorems retain their original hypotheses and conclusions.
