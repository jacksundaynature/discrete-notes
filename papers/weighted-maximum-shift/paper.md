# Shifting weighted polynomial maxima below one

2026-12-27 (version 1)

> **Status.** AMR-2026-320, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The degree-one comparisons in Theorem 2 use computer-assisted integer bounds. Theorems 1 and 3 have analytic proofs. Nothing in Lean. A separate OpenAI Codex session ([ANS-1775](../../reviews/ANS-1775-codex-review-AMR-2026-320.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The reviewer corrected the opening verdict to GAP. The original proof used an independent fair sign that loses the value at the prescribed maximum in Theorem 1. The revision makes the sign probabilities depend on the disk coordinates and differentiates the probability weights in the two integrations by parts. A second OpenAI Codex session checked the repaired proof and independently reproduced all six degree-one bounds. It read the revised programs without running them. The publication edits were not reviewed again. [Martyanov (2020)](https://www.mathnet.ru/eng/cheb871) treats the periodic weighted shift for p ≥ 1. [Gorbachev and Dobrovolskii (2022)](https://www.mathnet.ru/eng/cheb1254) distinguish fixed-point estimates from unrestricted ones. The overlap search found no earlier solution in the material inspected. No human has checked anything. There is no formal proof or claim of novelty.

## Question and results

D. V. Gorbachev asks in [Section 7, Problem 2](https://arxiv.org/html/2609.32072v1#S7), “Give examples of the maximum-shift method in the weighted case for $`p<1`$.” We give examples in both polynomial spaces of [Section 3, (33)–(34)](https://arxiv.org/html/2609.32072v1#S3). For the full trigonometric space we also give a failure at a smaller exponent with the same weight and degree.

Use complex polynomials of degree at most $`n`$, algebraic on $`[-1,1]`$ or trigonometric on $`(-\pi,\pi]`$, denoted by $`\mathcal P_n`$ and $`\mathcal T_n`$. Write $`\|f\|_{p,w}=(\int |f|^p w)^{1/p}`$ with Lebesgue measure, and use the ordinary maximum modulus for $`\|f\|_\infty`$. Put $`w_\alpha(x)=(1-x^2)^\alpha`$ and $`v_\alpha(t)=|\sin t|^{2\alpha+1}`$. The two shifts mean, respectively,

```math
\begin{aligned}
{\rm (A)}\qquad
\sup_{P\in\mathcal P_n}\frac{\|P\|_\infty}{\|P\|_{p,w_\alpha}}
&=\sup_{P\in\mathcal P_n^{\rm real}}
\frac{|P(1)|}{\|P\|_{p,w_\alpha}},\\
{\rm (T)}\qquad
\sup_{T\in\mathcal T_n}\frac{\|T\|_\infty}{\|T\|_{p,v_\alpha}}
&=\sup_{T\in\mathcal T_n^{\rm real,even}}
\frac{|T(0)|}{\|T\|_{p,v_\alpha}} .
\end{aligned}
```

Omit zero polynomials. In each equality the endpoint space on the right suffices to attain the unrestricted sharp constant. Substitution $`x=\cos t`$ multiplies the algebraic integral by two over a full period. The even trigonometric polynomials are exactly the polynomials in the cosine of the same degree bound. Restricting the left side of (T) to this subspace gives (A) whenever (T) holds.

**Theorem 1 (analytic).** For $`n\ge1,\ \alpha\ge0,\ 0<p<1`$, (T) holds if $`1-p\le N^{-100}`$, where

```math
a=1+\alpha,\quad r=\frac1{32n^3},\quad
b=\frac r8\left(\frac r2\right)^\alpha\left(\frac r{8n}\right)^n,\quad
d=\frac{b}{2^{n+4}a},\qquad N=(1000an/d)^{100a(n+1)}.
```

Thus (A) holds in this range as well. The interval is extremely short. At $`p=1`$ averaging contracts the integral. Below one we bound the error in that argument by a multiple of its gain, even when the gain tends to zero.

**Theorem 2 (computer-assisted).** With $`n=1,\ \alpha=1/2`$, (T) holds for $`1/2\le p<1`$ and fails at $`p=1/8`$. In the latter case $`(1+\sin t)/2`$ beats every real even competitor normalized at zero.

**Theorem 3 (analytic).** For $`0<p<1`$, (A) holds in each range

- $`n=2,\ \alpha\ge0`$, also for every bounded symmetric probability density on the interval positive in the interior and nonincreasing on $`[0,1]`$,
- $`n\ge1,\ \alpha\ge0,\ p\le 1/(8an^2)`$,
- $`\alpha=1,\ np\ge8`$.

For example, at $`p=1/2`$ with weight $`1-x^2`$, degrees two and sixteen both admit the shift. With weight $`\sin^2t`$ in degree one the sharp constant at that exponent is

```math
\left[\min_{c\in\mathbb R}\int_{-\pi}^{\pi}
\lvert 1+c(\cos t-1)\rvert^{1/2}\sin^2 t\,dt\right]^{-2}.
```

In the proofs we divide each measure by its mass. Write $`I_q(f)`$ for the resulting mean of $`|f|^q`$. Minima under sup norm one or value one exist by compactness in finite dimension, since the functional is continuous, positive off zero and homogeneous of degree $`q`$. Rotation of the value at a maximum followed by taking the real part preserves the maximum and cannot increase the integral. At a fixed evaluation point taking the real part preserves a prescribed value one. In (T) the law of the cosine under the normalized periodic measure is the normalized algebraic measure, so the two endpoint costs agree under the substitution. Equality of the two normalized minima is equivalent to the corresponding shift, since an endpoint competitor can always be divided by its sup norm.

## 1. A quantitative shift in the full space

Let $`\mu`$ have density $`w=c_\alpha w_\alpha`$ of mass one. Then $`1/2\le c_\alpha\le a`$ by bounding the unnormalized weight between $`(1-|x|)^\alpha`$ and one. Put $`m_q=\min_{P(1)=1}I_q(P)`$ over real algebraic polynomials of degree at most $`n`$. We may take a real trigonometric polynomial of sup norm one with $`T(\theta)=1`$, $`0\le\theta\le\pi/2`$, by reflection, translation by $`\pi`$ and sign. Write

```math
T(t)=A(\cos t)+\sin t\,B(\cos t),\qquad
\deg A\le n,\quad\deg B\le n-1,
```

using the cosine and sine addition formulas. Put $`y=\cos\theta,\ h=\sin\theta`$. Draw $`u`$ with law $`\nu`$ of density proportional to $`(1-u^2)^{\alpha-1/2}`$ on $`[-1,1]`$. For each $`x\in[-1,1]`$ put

```math
v=u\sqrt{1-x^2},\quad z=yx+hv,\quad q=hx-yv,\quad
Y_\sigma=T(\sigma\arccos z)=A(z)+\sigma\sqrt{1-z^2}B(z).
```

Choose $`\sigma=\pm1`$ with conditional probabilities

```math
\pi_\sigma(x,u)=\frac12\left(1+\sigma\frac{q}{\sqrt{1-z^2}}\right)
```

for $`|z|<1`$, and $`1/2`$ each otherwise. These are valid since $`z^2+q^2=x^2+v^2\le1`$. Write $`\mathbb E`$ for integration in $`u`$ and summation with these probabilities at the given $`x`$. Then

```math
F(x)=\mathbb E Y_\sigma=\int[A(z)+qB(z)]\,d\nu(u).
```

This holds also at contacts since then $`q=0`$. Each monomial in $`x,v`$ has total degree at most $`n`$. Odd powers of $`v`$ average to zero and powers $`v^{2j}`$ give multiples of $`(1-x^2)^j`$. Thus $`F\in\mathcal P_n`$, $`|F|\le1`$ and $`F(1)=A(y)+hB(y)=1`$. An independent fair sign would give only $`A(y)`$ at one, which is zero for $`T(t)=\sin t`$ at $`\theta=\pi/2`$.

For $`X\sim\mu`$ independent of $`u`$, the joint density of $`(X,v)`$ is proportional to $`(1-x^2-v^2)^{\alpha-1/2}`$ on the disk by the substitution for $`v`$. Orthogonality gives the same law for $`(z,q)`$. Thus $`z\sim\mu`$ and symmetry gives conditional mean zero for $`q`$ given $`z`$. Each sign therefore has probability one half given $`z`$. Substituting the cosine on both half periods gives, for $`s>0`$,

```math
\int\mathbb E |Y_\sigma|^s\,d\mu=I_s(T).
```

In particular $`I_1(T)\ge I_1(F)\ge m_1`$. An endpoint minimizer for $`m_1`$ has sup norm one, since normalizing a larger one and applying this inequality would contradict minimality. As $`0\le s^p-s\le 1-p`$ on $`[0,1]`$ by the tangent at one, $`m_p\le m_1+1-p`$. It suffices to consider $`I_p(T)\le m_p`$. Since $`I_1(T)\le I_p(T)`$, the loss in the triangle inequality satisfies

```math
D=\int(\mathbb E|Y_\sigma|-|F|)\,d\mu\ge0,\qquad
D+I_1(F)-m_1\le 1-p\le N^{-100}.
```

### Simple roots with room on both sides

For degree at most $`k\ge1`$ on the interval, $`\|P'\|_\infty\le2k^3\|P\|_\infty`$. Indeed the cosine coefficients of $`P(\cos t)`$ are bounded by twice the maximum, and $`|\sin jt|\le j|\sin t|`$. Hence $`F\ge1/2`$ on $`J=[1-r,1-r/2]`$.

Suppose there are fewer than $`n`$ sign changes in $`[-1+d,1-d]`$. Take $`H=\pm(1-x)\prod_j(x-s_j)`$ over these changes. If instead there are $`n`$ changes with a consecutive pair closer than $`d`$, omit that pair. Then $`H(1)=0`$, its degree is at most $`n`$ and $`|H|\le2^n`$. Choose its sign to agree with $`F`$ outside the end strips and the interval of the omitted pair, of combined length at most $`3d`$. These exceptions miss $`J`$ since $`d<r/4`$ and there is no change there. Removing intervals of radius $`r/(8n)`$ about included roots leaves length at least $`r/4`$ in $`J`$, where $`|H|\ge(r/(8n))^n`$ and $`w\ge(r/2)^\alpha/2`$. Thus $`\int_J|H|\,d\mu\ge b`$.

If $`|F|\le\lambda`$ on a set of length $`s>0`$, choose $`n+1`$ points there separated by $`s/(2(n+1))`$ by successively removing intervals of twice that length. Lagrange interpolation at one gives $`1\le(n+1)\lambda(4(n+1)/s)^n`$. With

```math
\tau=2^{-n}\left(\frac d{16(n+1)^2}\right)^{2n},
```

the set $`|F|\le2^n\tau`$ has length at most $`d`$ and misses $`J`$. Outside all exceptions subtracting $`\tau H`$ saves $`\tau|H|`$, while the loss elsewhere is at most that much. Consequently

```math
I_1(F)-m_1\ge\tau(b-4ad2^n)\ge\tau b/2>N^{-100}.
```

Indeed with $`K=1000an/d`$ one has $`d^{-1},2^n\le K`$, $`16(n+1)^2\le K^2`$ and $`b\ge d`$, so $`\tau b/2\ge K^{-6n-3}`$. This contradiction gives $`n`$ simple real roots $`r_i`$, with mutual distances and distances to both ends at least $`d`$.

### Controlling the perturbation

Fix $`u`$ and a sign separately, writing $`Y=Y_\sigma`$ and $`\Delta=Y_\sigma-F`$. Uniformly in both choices we prove

```math
\|\Delta\|_\infty\le N^3\sqrt D,\qquad
\|\Delta\|_{C^2(E)}\le N^5\sqrt D,\qquad
E=[-1+d/2,1-d/2],
```

where the norm takes the largest supremum through the indicated order.

In what follows write $`z=z(x,u)`$ and $`q=q(x,u)`$. Within $`d/2`$ of a root, $`Y`$ is Lipschitz with constant $`L=4n^2/d`$. Indeed $`\|T'\|_\infty\le n(n+1)`$ by Fourier coefficients. The angle $`\arccos(y\cos t+hu\sin t)`$ is 1-Lipschitz since the squared argument plus its squared derivative is at most one, with continuity at possible contacts with $`\pm1`$. Also $`|(\arccos x)'|\le2/d`$ there.

Restrict first to $`|u|\le1/2`$. Throughout this neighborhood,

```math
1-z^2-q^2=(1-x^2)(1-u^2)\ge3d/8,\qquad
\pi_\sigma\ge\frac{1-z^2-q^2}{4(1-z^2)}\ge\eta=3d/32 .
```

For $`V=Y_\sigma(r_i)`$, take the side where $`F`$ has sign opposite to $`V`$ if $`V\ne0`$. Over length $`|V|/(2L)\le d/2`$ on that side, $`|Y_\sigma|-\mathrm{sgn}(F)Y_\sigma\ge |V|`$ almost everywhere. The expression is nonnegative everywhere. Its integral against $`w\pi_\sigma`$ is at least $`\eta(d/2)^\alpha V^2/(4L)`$. Summing both signs and integrating in $`u`$ costs at most $`D`$, since $`\mathbb E Y_\sigma=F`$. For $`V=0`$ the bound follows from nonnegativity. Thus for $`z_i=z(r_i,u)`$ the **unweighted** half-sum of squares satisfies

```math
W_i(u)=\tfrac12\sum_{\sigma=\pm1}Y_\sigma(r_i)^2
=A(z_i)^2+(1-z_i^2)B(z_i)^2,\qquad
\int_{-1/2}^{1/2}W_i\,d\nu\le 4L(2/d)^\alpha D/\eta .
```

This nonnegative polynomial has degree at most $`2n`$. Rescaling the derivative bound to the middle half gives $`\|W_i'\|\le32n^3\|W_i\|`$ there in sup norm. On a one-sided interval of length $`r/2`$ from a maximizer it retains at least half its maximum. Here the density is at least $`2^{-\alpha}/\pi`$ since its normalizing integral is at most $`\pi`$. Interpolate at $`2n+1`$ equally spaced points of the middle half. Each Lagrange basis polynomial has modulus at most $`(4n)^{2n}`$ on the full interval, by node spacing $`1/(2n)`$. Hence

```math
\max_{[-1,1]} W_i
\le (2n+1)(4n)^{2n}\frac{4\pi\,2^\alpha}{r}
\frac{4L}{\eta}(2/d)^\alpha D\le N^2D .
```

Indeed $`r^{-1},\eta^{-1},4n,2/d\le K`$, $`L\le K^3`$ and the coefficient is at most $`K^{2n+2\alpha+10}`$.

First bound $`B`$. If $`y\ge1/2`$, use $`z_i=yr_i`$ at $`u=0`$. These nodes have spacing at least $`d/2`$ and $`\sqrt{1-z_i^2}\ge d/2`$. Otherwise vary $`u`$ from $`-1/2`$ to $`1/2`$ at one root. This gives an interval of length $`h\sqrt{1-r_i^2}\ge d/2`$ with $`|z_i|\le\sqrt7/4`$ by Cauchy–Schwarz. Either way take $`n`$ nodes separated by $`d/(4n)`$ (one suffices for $`n=1`$). Interpolation gives

```math
\|B\|_\infty\le n(8n/d)^{n-1}(2/d)N\sqrt D\le N^{5/4}\sqrt D .
```

For fixed $`u`$ the trigonometric polynomial $`A(y\cos t+hu\sin t)-F(\cos t)`$ takes value $`-hB(y)`$ at zero. At $`\pm\arccos r_i`$ its modulus is at most $`N\sqrt D`$ by the square estimate with both signs of $`u`$, since $`F(r_i)=0`$. Chord distances of these $`2n+1`$ nodes are at least $`d`$ by real parts or conjugate separation. Multiply by $`e^{int}`$ and interpolate on the unit circle. The sup bound is $`(2n+1)(2/d)^{2n}N^{5/4}\sqrt D\le N^{3/2}\sqrt D`$. Both interpolation prefactors are at most $`K^{2n+3}\le N^{1/4}`$. Adding the sine part proves the first perturbation bound.

Also $`h<d/8`$, since otherwise varying $`u`$ over its full interval gives a $`z_i`$ interval of length at least $`d^2/4`$. Interpolating $`A`$ on $`n+1`$ equally spaced points gives $`\|A\|_\infty\le(n+1)(8n/d^2)^nN\sqrt D\le N^2\sqrt D`$. Together with the bound on $`B`$ this contradicts $`1=\|T\|_\infty\le2N^2\sqrt D`$.

On $`E`$, $`|z-x|\le 2h<d/4`$. At distance at least $`d/4`$ from the ends, the derivatives through order three of $`\arccos x`$ and $`\sqrt{1-x^2}`$ are bounded by $`10(4/d)^3`$. Thus $`z,q`$ have bounds through order three of $`M=1+10(4/d)^3\le K^3`$. For a composition through order three the chain rule costs at most $`6M^3`$ times the outer derivative bound when the inner derivatives are bounded by $`M`$. Trigonometric derivatives of orders $`1\le j\le3`$ cost $`2n^{j+1}`$ times the sup norm by Fourier coefficients.

Apply these rules to the interpolated difference at $`t=\arccos x`$. For the sine part compose $`\sqrt{1-z^2}B(z)`$ with $`z(x)`$, using $`\|B\|_{C^2}\le4n^6\|B\|_\infty`$. Through order two the latter composition costs at most $`2M^2`$ times the product bound $`4M\cdot4n^6\|B\|_\infty`$. Both contributions together are at most $`K^{20}N^2\sqrt D`$, proving the second bound. Applying the composition estimate twice to $`T(\sigma\arccos z)`$ and iterating the polynomial bound for $`F`$ gives $`\|Y\|_{C^3(E)},\|F\|_{C^3(E)}\le N`$. Direct differentiation gives $`\|w\|_{C^2(E)}\le100a^3(2/d)^2\le N`$. Finally $`(1-z^2)^{-1/2}`$ as a function of $`z`$ has derivatives through order two bounded by $`4(4/d)^3`$ there. Composition and multiplication by $`q`$ give $`\|\pi_\sigma\|_{C^2(E)}\le 1+4M^3\cdot4(4/d)^3\le K^{20}\le N`$.

### Passing through the zeros

Set $`\epsilon=1-p`$, $`\psi(s)=|s|^p-|s|`$ and $`J_t=F+t\Delta`$, $`0\le t\le1`$. We claim

```math
\left|\int(\mathbb E\psi(Y_\sigma)-\psi(F))\,d\mu\right|\le \epsilon N^{30}D .
```

Indeed $`F=\prod_i (x-r_i)/(1-r_i)`$ gives $`|F'(r_i)|\ge d^{n-1}/2^n\ge N^{-1}`$. Retaining the nearest root and using distance at least $`d/2`$ for every other root gives $`|F(x)|\ge (d/4)^{n-1}\min_i|x-r_i|/2`$. Put $`\rho=N^{-3}`$. On intervals of radius $`2\rho`$ around roots, $`|J_t'|\ge1/(2N)`$ by $`\|F''\|_\infty\le4n^6`$ and $`N^5\sqrt D\le N^{-45}`$. Outside radii $`\rho`$ we have $`|J_t|\ge N^{-5}`$ since $`(d/4)^{n-1}/2\ge N^{-1}`$ and $`\|\Delta\|_\infty\le N^{-47}`$.

Use cutoffs $`\chi_i`$ equal to one up to radius $`\rho`$ and zero beyond $`2\rho`$, with transition $`1-10s^3+15s^4-6s^5`$ in the rescaled distance $`0\le s\le1`$. Their supports are disjoint in $`E`$. For each fixed sign and $`u`$ use the measure $`w(x)\pi_\sigma(x,u)\,dx`$, then sum over signs and integrate against $`\nu`$. On the part weighted by $`1-\sum_i\chi_i`$, the second derivative in $`t`$ of the integral of $`\psi(J_t)`$ has modulus at most $`\epsilon N^{16}D`$, using $`|\psi''(s)|=p\epsilon |s|^{p-2}`$ away from zero.

For each fixed $`u,\sigma`$ on one support put $`g=\chi_i w\pi_\sigma\Delta^2`$. For a smooth $`f`$, two integrations by parts in $`x`$ give

```math
\frac{d^2}{dt^2}\int\chi_i w\pi_\sigma f(J_t)\,dx
=\int f''(J_t)g\,dx
=\int f(J_t)\left(\frac{(g/J_t')'}{J_t'}\right)'dx .
```

All integrals here are over that support. Spatial primes on $`J_t,g`$ denote differentiation in $`x`$. Transfer each derivative via $`\partial_x f(J_t)=J_t'f'(J_t)`$. Both $`g`$ and $`g'`$ vanish at the outer endpoints. The last factor expands to

```math
\frac{g''}{(J_t')^2}
-\frac{3g'J_t''+gJ_t'''}{(J_t')^3}
+\frac{3g(J_t'')^2}{(J_t')^4}.
```

The cutoff derivatives are bounded by $`100/\rho`$ and $`100/\rho^2`$. The five factors of $`g`$ therefore give $`\|g\|_{C^2}\le25\cdot100 N^6 N^2 N^{10}D\le N^{21}D`$ by the product rule. Since $`\|J_t\|_{C^3(E)}\le N`$, the last factor in the integral is bounded by $`(4N^2+32N^4+48N^6)N^{21}D\le N^{28}D`$.

Approximate $`\psi`$ by smooth convolutions converging uniformly on $`[-1,1]`$ and in two derivatives on $`N^{-5}\le |s|\le1`$. For each approximation apply Taylor's formula from zero to one in $`t`$ with integral remainder, summing the two signs with weights $`\pi_\sigma(x,u)`$ and integrating in $`u`$ and $`x`$. The weights are independent of $`t`$, so the linear term vanishes pointwise after averaging by $`\mathbb E\Delta(x)=0`$. On the complement the second derivatives converge uniformly by separation from zero. In the limit $`|\psi''(J_t)|\le\epsilon N^{10}`$ and $`\Delta^2\le N^6 D`$, giving the complementary estimate since the probabilities sum to one. On each support the transferred formula gives uniform convergence of the remainders by the factor bound, without integrating $`|J_t|^{p-2}`$ across a zero. Since $`|J_t|\le1`$ and $`|\psi|\le\epsilon`$ there, the two signs and disjoint supports of total length at most two give a combined estimate of $`\epsilon(4N^{28}+N^{16})D\le\epsilon N^{30}D`$.

We conclude

```math
I_p(T)-I_p(F)\ge (1-\epsilon N^{30})D\ge0.
```

This gives $`I_p(T)\ge m_p`$, as required for Theorem 1.

## 2. Degree one with the sine-squared weight

A real first-order polynomial of maximum modulus one, up to sign, is $`1-\lambda+\lambda\cos(t-\theta)`$, $`0\le\lambda\le1`$, since the sup norm is the absolute constant term plus the amplitude. After translating the variable, the mixed term in $`\sin^2(t+\theta)`$ integrates to zero. The normalized integral is therefore

```math
\cos^2\theta\,S_p(\lambda)+\sin^2\theta\,C_p(\lambda),
```

where $`S_p,C_p`$ integrate $`|1-\lambda+\lambda\cos t|^p`$ against the probability densities $`\sin^2t/\pi,\cos^2t/\pi`$. The first orientation already takes value one at zero. For the other we use the following certified comparisons.

**Exact computation.** Entries bound integrals in millionths, rounded outwards. The left column includes every $`\lambda\in[0,1]`$.

| Lower bound | Upper bound |
|---|---|
| $`10^6\min C_{1/2}\ge584546`$ | $`10^6 S_{5/8}(3/4)\le506734`$ |
| $`10^6\min C_{5/8}\ge550496`$ | $`10^6 S_1(3/4)\le373717`$ |
| $`10^6\min S_{1/8}\ge842724`$ | $`10^6 C_{1/8}(1/2)\le822598`$ |

Here is the certificate algorithm in [orientations.py](programs/orientations.py). On a quadrant put $`s=\tan(t/2)`$, so $`x=(1-s^2)/(1+s^2)`$ and $`\sin t=2s/(1+s^2)`$. Use both signs of $`x`$ with equal weights. Split $`[0,1]`$ into $`M=1024`$ equal closed cells for each of $`s,\lambda`$. With $`s\in[i/M,(i+1)/M]`$ the unnormalized density in $`s`$ is

```math
\frac{2(1-s^2)^2}{(1+s^2)^3}
\quad\text{or}\quad
\frac{2(2s)^2}{(1+s^2)^3}
```

for $`C`$ or $`S`$. Bound the numerator and denominator separately by their endpoint extrema. For each sign, $`1-\lambda(1\mp x)`$ decreases in $`\lambda`$ and is monotone in $`s`$. Bound its absolute value by the distances of its range from zero, using lower bound zero for a crossing and the larger absolute endpoint for the upper bound. For fixed competitors take just the indicated $`\lambda`$.

Use scale $`R=2^{32}`$ for densities and function powers. For $`p=k/8`$ and rational absolute value $`u/v`$, take three successive floor square roots of $`\lfloor R^8 u^k/v^k\rfloor`$ for the scaled lower bound and add one for the upper bound. Sum the lower products of weight and power and divide by the upper mass for a lower estimate, reversing roundings for the upper estimate. The denominator includes both signs, so it is twice the quadrant mass at the density scale times the power scale. The common width cancels. Each floor square root preserves the final floor since $`j^2\le t`$ for an integer $`j\ge0`$ exactly when $`j^2\le\lfloor t\rfloor`$. Take the smallest lower estimate over the parameter cells. This proves the table by integer arithmetic, including cells meeting a zero.

For probability measures $`I_p^{1/p}`$ is nondecreasing in $`p`$ by Jensen applied to the concave power with exponent equal to the smaller exponent divided by the larger one. In the first row the lower and upper bounds raised to the reciprocal of their respective exponents straddle $`34/100`$, with the lower bound larger. The second row gives the same comparison at $`38/100`$. Explicitly, comparing each integral bound with the corresponding threshold to the power $`p`$ and then taking eighth powers gives the rational tests

```math
0.584546^8>0.34^4,\quad 0.506734^8<0.34^5,\qquad
0.550496^8>0.38^5,\quad 0.373717^8<0.38^8 .
```

The program uses the unrounded fractions in these tests. For example, throughout the first interval $`C_p(\lambda)^{1/p}\ge C_{1/2}(\lambda)^2>0.34>S_{5/8}(3/4)^{8/5}\ge S_p(3/4)^{1/p}`$. The second interval uses the same inequalities with its two bounding exponents. Thus on $`[1/2,5/8]`$ and $`[5/8,1]`$, $`C_p(\lambda)>S_p(3/4)`$. The convex combination is therefore at least $`\min_\lambda S_p(\lambda)`$, attained by a real even polynomial of value one at zero. This proves the positive assertion.

**Normalization.** The polynomial $`1-\lambda+\lambda\cos t`$ includes the factor $`1/(1+c)`$ for a translated $`c+\cos t`$, $`c\ge0`$.

For instance, using the unnormalized subadditivity bound after dividing by the maximum would assert $`C_{1/2}(1/2)\ge 2^{-1/2}C_{1/2}(1)`$. This is false. The substitution $`u=\sin(t/2)`$ gives the first equality, and $`\sqrt{|\cos t|}\ge |\cos t|`$ gives the last inequality, since the integral of the absolute cosine cubed over a period is 8/3.

```math
C_{1/2}(1/2)=\frac4\pi\int_0^1(1-2u^2)^2\,du
=\frac{28}{15\pi}<\frac{8}{3\sqrt2\pi}\le 2^{-1/2}C_{1/2}(1).
```

For the reverse comparison, sign and translation by $`\pi`$ preserve evenness and cost and can put the maximum modulus of any real even competitor at zero with positive value. After normalization these competitors have exactly the form defining $`S_p`$, since their constant and cosine coefficients sum to one and the sum of their absolute values is also one. Hence the last row proves strict failure at $`1/8`$ even allowing every real even endpoint polynomial. The rotated example has maximum one at $`\pi/2`$.

## 3. Algebraic shifts away from one

### Location of the roots

A real minimizer $`P`$ of sup norm one with $`P(y)=1`$ minimizes also under that single evaluation constraint, by rescaling competitors. Each nonreal zero supplies a normalized factor $`1+\lambda(x-y)`$ with nonreal slope. Replacing the slope by its real part strictly lowers the modulus almost everywhere, and taking the real part of the resulting polynomial preserves the value at $`y`$. A real zero outside the interval supplies a normalized linear factor strictly positive throughout. Vary its slope equally in both directions by a small amount. Strict concavity of the positive power $`s^p`$ gives a strict decrease for at least one choice after integration against the other factors. A missing degree allows the same variation of a factor initially one. Thus there are exactly $`n`$ real roots counted with multiplicity in the closed interval.

### Quadratics

Normalize the symmetric decreasing density to mass one. For a variable $`X`$ with this law,

```math
\mathbb E X^2\le1/3,\qquad \mathbb E\log|1-vX|\ge-1/2
\quad(v\in\mathbb R).
```

Indeed integrating its superlevel indicators reduces both estimates to uniform laws on centered intervals (logarithms are integrable by boundedness). For the second it suffices by scaling to bound $`H(z)=\frac12\int_{-1}^1\log|1-zx|\,dx`$, $`z\ge0`$. Up to one, pairing opposite points gives a decreasing function ending at $`\log 2-1`$. For $`z\ge1`$ put $`u=1/z`$. Integration gives

```math
H(z)=-1-\log u+\tfrac12[(1+u)\log(1+u)+(1-u)\log(1-u)].
```

The bracket divided by two is at least $`u^2/2`$ by its second derivative $`1/(1-u^2)`$ and zero initial value and slope, with continuity at one. Now $`-\log u+u^2/2\ge1/2`$.

An interior maximum at $`y\ge0`$ after reflection forces $`P=1-(x-y)^2/s^2`$ for some $`s>0`$. We have $`s\le1-y`$ from the right root, and $`1+y\le\sqrt2 s`$ from the left endpoint value. Hence $`2y/s\le\sqrt2-1<1/2`$ and $`P(0)>15/16`$. Factoring at zero and applying the two logarithmic bounds gives

```math
I_p(P)^{1/p}\ge \exp\mathbb E\log|P(X)|
>\frac{15}{16e}>\frac13\ge\mathbb E X^2\ge I_p(x^2)^{1/p}.
```

Here $`e\le 8/3+5/96<11/4`$ by summing the tail starting at $`1/4!`$ with ratio at most $`1/5`$. The contradiction leaves only endpoint maxima, equivalent by reflection.

### Small exponents

Use the probability density $`w`$ of Section 1. Set $`U(t)=\mathbb E\log|X-t|`$ and $`m=\min_{-1\le t\le0}(U(t)-\log(1-t))`$. Truncating the logarithm below at $`-M`$ incurs error at most $`2ae^{-M}`$ uniformly by integration, so the minimum exists. Symmetry gives $`U(t)-\log(1+|t|)\ge m`$ on the whole interval.

At an interior maximum $`P(y)=1`$, reflected to $`y\ge0`$, the roots $`t_j`$ satisfy $`\sum_j1/(y-t_j)=0`$. Both sides of $`y`$ occur. Each left distance is at most $`1+|t_j|`$, each right distance at most $`(1+t_j)/2`$. Factoring at $`y`$ and using the exponential mean inequality gives

```math
\log I_p(P)\ge p\,\mathbb E\log|P(X)|\ge p(nm+\log2).
```

For a minimizing $`t_*`$ take $`Q=((x-t_*)/(1-t_*))^n`$. The single-factor logarithm $`Z=\log(|X-t_*|/(1-t_*))`$ is nonpositive and $`\mathbb E Z^2\le a\int_{-2}^2\log^2(|s|/2)\,ds=8a`$. Using $`e^v\le1+v+v^2/2`$ for $`v\le0`$ gives $`\log I_p(Q)\le npm+4an^2p^2`$. At the stated threshold the correction is at most $`p/2<p\log2`$. This again excludes an interior maximum.

### A projective change of variables

In coordinates $`[0,1]`$ the weight for $`\alpha=1`$ is proportional to $`x(1-x)`$. Reflect a point of maximum to $`b_0\ge1/2`$ and set

```math
D_0=b_0+(1-b_0)t,\qquad x=b_0t/D_0,\qquad Q(t)=D_0^n P(x).
```

Clearing denominators gives degree at most $`n`$ and $`Q(1)=P(b_0)`$. We prove $`D_0^{np}t(1-t)\le x(1-x)x'`$, which gives the integral comparison over the image $`[0,b_0]`$. Indeed $`x'=b_0^2/D_0^2`$. With $`s=1-t,\ u=(1-b_0)/b_0\in[0,1]`$ it suffices since $`np\ge8`$ to show

```math
[1-(1-b_0)s]^{12}(1+u)^4\le1+u(1-s)/s.
```

For $`0<s\le1`$ the derivative of the log ratio in $`\log(1+u)`$ is

```math
4-\frac{12s}{1+u(1-s)}-\frac{(1+u)(1-s)}{s+u(1-s)}.
```

For $`s\ge1/2`$ the middle fraction is at least four. For $`s\le1/2`$ the derivative is nondecreasing, since the last fraction then decreases. Thus only $`u=0,1`$ need checking. Zero gives equality. At one, $`16s(1-s/2)^{12}`$ has maximum $`32\cdot12^{12}/13^{13}<1`$ at $`s=2/13`$. Continuity of the original inequality covers both ends. This finishes Theorem 3.

## 4. Checks, context and limits

**Supplementary exact checks.** [identities.py](programs/identities.py) compares projected disk moments with direct polynomial integration for integer $`0\le\alpha\le4`$, four directions and even degrees through 20. The disk moments follow by integrating $`r^{2j}`$ radially and even sine and cosine powers on a circle by parts. It tests the projective density at $`np=8`$ on $`b_0=j/24`$, $`12\le j\le24`$, $`t=k/48`$, $`1\le k\le47`$, and polynomial substitution in degrees 1, 3, 9 and 16. It also integrates the transferred derivative formula exactly on $`[1,2]`$ with $`J=x^m`$, $`2\le m\le5`$, $`g=(x-1)^3(2-x)^3`$ and $`f(s)=s^k`$, $`2\le k\le9`$. Raising the radial exponent by one, reducing the projective exponent to seven and deleting the mixed derivative term all give discrepancies. The saved output records 220 projection comparisons, 611 density comparisons, 2,444 substitution checks and 32 integrations. For $`(y,h)=(0,1),(5/13,12/13),(4/5,3/5),(1,0)`$ and $`0\le k\le10`$ it checks 44 endpoint values for $`\sin t\cos^k t`$ and 220 mixed moments $`\mathbb E[qz^k]=0`$ over the same five disk exponents. The independent fair sign fails 23 endpoint tests and reversing the minus in $`q`$ fails 50 moment tests. Repeating all 32 integrations with the extra weight $`x/2`$ detects treating that weight as constant during differentiation in every case. These finite tests do not certify the analytic estimates. Only Section 2 uses computation for proof.

**Relation to prior work.** [Gorbachev, v1](https://arxiv.org/html/2609.32072v1), Sections 1, 2, 3, 4.4 and 7, supplies the conventions, the weighted shifts for exponents at least one and the question. The abstract of the periodic Gegenbauer paper by [Martyanov (2020)](https://www.mathnet.ru/eng/cheb871) specifies $`p\ge1`$. For $`p<1`$ even two unequal positive numbers reverse the Jensen estimate for the power, and Section 2 shows that the desired conclusion itself can fail. Section 1 exploits the sign loss at the roots to pay for this reversal. No inference about all weights or all exponents follows. The intervening ranges, the full degree-one exponent set and the entire-function shift in (34) remain unresolved here.

**Search limits.** The original draft reports that the search on 2026-12-29 JST covered the [arXiv history](https://arxiv.org/abs/2609.32072) (v1 listed), [author list](https://arxiv.org/a/gorbachev_d_1), [Math-Net profile](https://www.mathnet.ru/eng/person18199), the survey passages above and related abstracts and excerpts. Searches used the identifier, title, maximum shift, weighted Nikolskii constants, Jacobi and Gegenbauer weights, endpoint evaluations and Christoffel functions in English and Russian. That search included indexed GitHub, OEIS and pull request results, local pull request history, the accessible [TrureTuring](https://github.com/the-omega-institute/trureturing) and [Conjecture Lab](https://github.com/RyGuy108/conjecture-lab) pages and saved repository listings, and [Luminary Research Archive](https://research.luminaryoddities.org/) listings. The [resolved problems index](https://github.com/DannyExperiments/Resolved-Open-Problems) entry located for the survey concerns Problem 1. For this revision I checked the survey question and shift notation and the periodic paper’s abstract. I did not repeat the full search, read every reference or check the independent numerical implementation described in the earlier review. Full citation lists, unrestricted GitHub code search, current recursive trees and some archive filters were unavailable. The searches do not establish priority.

## Changes

Version 1, 2026-12-27. The pre-release objection to the independent fair sign was correct. It loses the sine contribution at the prescribed maximum. Section 1 now uses a conditional sign, bounds both probabilities near the roots on the middle half of the parameter interval and extends the unweighted square bound by interpolation. The interpolated difference at angle zero is $`-hB(y)`$. Both integrations by parts include the sign probability, whose derivatives enter the remainder estimate. The lower probability bound justifies using the unweighted half-sum of squares despite the conditional sign. These repairs retain the stated interval in Theorem 1. Section 2 spells out the four rational comparisons. The supplementary checks now test the endpoint value, the conditional sign and the spatial weight in differentiation.
