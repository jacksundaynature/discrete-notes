# A full-radius discrete maximal inequality for cross-polytopes

2026-12-27 (version 1)

> **Status.** AMR-2026-398, version 1. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) gave a partial solution for AMR-2026-398. OpenAI Codex then checked and revised the argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. The analytic proof uses two cited maximal inequalities. The computations are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-3232](../../reviews/ANS-3232-codex-review-AMR-2026-398.md)), the same kind of system as the author of the verified draft, reviewed an earlier draft and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee found two repeated introductions in a citation. The overlap reviewer checked the restored large-radius hypothesis, cancellation, square-function estimate, final dyadic block and finite checks. The publication edits received no further referee review. Kosz, Niksiński and Wróbel supply the large-radius and dyadic bounds. Jin and Su use two saddle points for Euclidean balls. Here the generating function counts absolute coordinate values. Mao and Hormozi, Niksiński and Wróbel also treat Euclidean balls (arXiv:2609.10083 and 2609.10763). No human has checked anything. There is no formal proof or claim of novelty.

## 1. Result and scope

For $`d\ge1`$ put $`B=\{x\in\mathbb R^d:\sum_j|x_j|\le1\}`$, $`B_M=MB\cap\mathbb Z^d`$ and
```math
T_M f(x)=\frac{1}{|B_M|}\sum_{y\in B_M} f(x-y),\qquad M=0,1,\ldots .
```
Real radius $`t>0`$ gives $`M=\lfloor t\rfloor`$, including the identity for $`t<1`$.

**Theorem (proved).** With one absolute constant,
```math
\left\|\sup_{M\ge0}|T_M f|\right\|_{\ell^p(\mathbb Z^d)}
\le C\|f\|_{\ell^p(\mathbb Z^d)},\qquad 2\le p\le\infty .
```

This proves the cross-polytope case of [Niksiński, Conjecture 1.7, p. 5](https://arxiv.org/pdf/2608.17302v1#page=5). The conjecture takes the supremum of these operator norms over $`p\in[2,\infty]`$, all positive dimensions and all closed bounded convex bodies with nonempty interior invariant under permutations and independent changes of coordinate signs. We leave the general 1-symmetric case untreated.

[Kosz, Niksiński and Wróbel, Theorems 1.14, 1.15 and 1.17, pp. 4–5](https://arxiv.org/pdf/2604.15844#page=4) give dimension-free bounds for cross-polytope averages at large radii $`M\ge c d^{3/2}`$ for each fixed $`c>0`$, at small radii $`M\le d^{1-\varepsilon}`$ for each fixed $`0<\varepsilon<1`$, and at dyadic radii, respectively. We use Theorem 1.14 with $`c=1`$ and Theorem 1.17, both at $`p=2`$. Together they give
```math
\left\|\sup_{M\ge d^{3/2}}|T_M f|\right\|_2+
\left\|\sup_{k\ge0}|T_{2^k}f|\right\|_2\le C\|f\|_2 .
```
Here and below $`k`$ ranges over integers. Positivity allows us to apply the real estimates to $`|f|`$ for complex inputs. The radius $`1`$ can also be included separately since an average of translations is contractive on $`\ell^2`$.

We control every positive integer radius up to the large-radius threshold by an error estimate whose square is summable in the radius. For example, merely comparing the sizes of consecutive dyadic balls loses an unbounded factor. At $`M=d`$ the number of points of norm at most $`d`$ is at most $`3^d 2^d`$ by weighting each point by $`2^{-\|x\|_1}\ge 2^{-d}`$ and summing over the lattice to get $`(1+2\sum_{n\ge1}2^{-n})^d=3^d`$. At $`2d`$ the points with all coordinates nonzero already give $`2^d\binom{2d}{d}`$ possibilities by choosing signs and the $`d`$ strictly increasing partial sums of the magnitudes in $`\{1,\ldots,2d\}`$. Thus for $`d=2^k`$ the ratio of consecutive dyadic volumes is at least $`(4/3)^d/(2d+1)`$, since the largest of the $`2d+1`$ binomial coefficients is at least their mean.

Full-radius Euclidean estimates covering Niksiński’s Question 1.8 appear in preprints by [Jin and Su](https://arxiv.org/abs/2609.08433), [Mao](https://arxiv.org/abs/2609.10083) and [Hormozi, Niksiński and Wróbel](https://arxiv.org/abs/2609.10763). Jin and Su also use contributions from zero and parity frequencies. For the cross-polytope the one-coordinate series is rational, and the two leading products suffice up to the large-radius threshold.

## 2. Two terms with a square-summable error

Use Fourier characters $`e^{2\pi i x\cdot\xi}`$ on $`\mathbb T^d=(\mathbb R/\mathbb Z)^d`$. Write $`m_M`$ for the multiplier of $`T_M`$, $`\omega=(1/2,\ldots,1/2)`$ and
```math
s_j(\xi)=\sin^2(\pi\xi_j),\qquad
g(u,\xi)=\prod_{j=1}^d(1+u s_j(\xi))^{-1}.
```
For $`1\le M\le d^{3/2}`$ choose
```math
r=\frac{M}{d+\sqrt{d^2+M^2}},\qquad A=1-r,\qquad
L=\sqrt{dr},\qquad u=\frac{4r}{A^2},\qquad a=\frac{A}{1+r}.
```
All comparison constants are absolute. We will prove, uniformly in frequency,
```math
m_M(\xi)=g(u,\xi)+(-1)^M a\,g(u,\xi+\omega)+O(L^{-2}). \qquad (1)
```
Here $`M=2dr/(1-r^2)`$, so $`L^2\asymp\min(d,M)`$ and $`A^{-1}\lesssim 1+M/d\lesssim 1+L`$ in this range. Indeed $`d+\sqrt{d^2+M^2}\asymp\max(d,M)`$ and $`A^{-1}=1+M/(d(1+r))`$. For $`M\le d`$ this is at most two, and for $`d\le M\le d^{3/2}`$ it is at most $`1+\sqrt d`$ with $`L\asymp\sqrt d`$. If $`L`$ is bounded by a fixed constant, (1) follows from $`|m_M|\le1`$ and the bound one on each leading term. We may take $`L`$ sufficiently large.

### Coefficients and localization

For $`|z|<1`$ define
```math
P(z,\theta)=\sum_{k\in\mathbb Z} z^{|k|}e^{2\pi i k\theta}
=\frac{1-z^2}{1-2z\cos(2\pi\theta)+z^2},\qquad
F(z,\xi)=\prod_j P(z,\xi_j),\qquad H(z)=\frac{1+z}{1-z}.
```
Summing shells gives $`S_M(\xi)=[z^M]\big(F(z,\xi)/(1-z)\big)`$ and $`m_M=S_M/S_M(0)`$. Also $`F(-z,\xi)=F(z,\xi+\omega)`$.

On $`z=r e^{it}`$, $`|t|\le\pi/2`$, we have
```math
\frac{|P(z,\theta)|}{H(r)}
\le 1-c\min(1,r t^2/A^2).
```
Indeed $`P`$ is the mean of $`H(z e^{\pm 2\pi i\theta})`$. Each term divided by $`H(r)`$ has modulus at most
$`(1+4r\sin^2((t\pm2\pi\theta)/2)/A^2)^{-1/2}`$.
At least one absolute sine is at least $`|\sin t|/2`$ by the addition formula. Now $`|\sin t|\ge2|t|/\pi`$ and $`1-(1+x)^{-1/2}\gtrsim\min(x,1)`$ for $`x\ge0`$, proving the bound. For $`\theta=1/2`$ the ratio is at most $`A/(1+r)\le e^{-2r}`$ throughout this semicircle since $`|1-z|\le |1+z|`$.

Normalize the coefficient integral by putting $`D(\xi)=A r^M S_M(\xi)/H(r)^d`$. Cauchy's formula gives
```math
D(\xi)=\int_{-\pi}^\pi \frac{A}{1-r e^{it}}\frac{F(r e^{it},\xi)}{H(r)^d}e^{-iMt}\,\frac{dt}{2\pi}.
```
Split the circle into $`z=\pm r e^{it}`$, $`|t|\le\pi/2`$, with measure $`dt/(2\pi)`$. Outside $`|t|\le\delta A`$ on either half, for any fixed small $`\delta>0`$, the preceding estimates bound the contribution by $`O(e^{-c_\delta L^2})`$, since $`|A/(1\mp z)|\le1`$ for $`|z|=r`$. For $`D(0)`$ the entire negative half has this bound by the half-frequency estimate.

### Integrals near the two real points

Set $`t=Ay`$, $`z=r e^{iAy}`$ and
```math
K(y)=e^{-iMAy}\left(\frac{H(z)}{H(r)}\right)^d,\qquad
U(z)=\frac{4z}{(1-z)^2}.
```
The two local integrands for $`D(\xi)`$, apart from the factor $`A/(2\pi)`$ in the measure, are
```math
K(y) B_+(y,\xi),\qquad (-1)^M K(y) B_-(y,\xi+\omega),
\qquad B_\pm(y,\eta)=\frac A{1\mp z} g(U(z),\eta).
```
Indeed $`P(z,\theta)/H(z)=(1+U(z)\sin^2(\pi\theta))^{-1}`$, and the substitution $`z\mapsto-z`$ contributes $`(-1)^M`$ from the coefficient kernel and changes $`1-z`$ to $`1+z`$. Both amplitudes are uniformly bounded and analytic for complex $`|y|\le 1/16`$. Indeed $`|z-r|\le 2r A|y|`$, hence $`|(1-z)/A-1|\le1/8`$, $`|z/r-1|\le1/8`$. Thus $`U(z)/u=(z/r)(A/(1-z))^2`$ has positive real part (its distance from 1 is at most $`(1/8+2/8+1/64)/(7/8)^2<1`$). Each product factor has modulus at most one and both denominators have modulus at least $`7A/8`$. Cauchy's estimates therefore give
```math
B_\pm(y,\eta)=B_\pm(0,\eta)+b_\pm(\eta)y+O(y^2),\qquad |b_\pm|\lesssim1
```
for $`|y|\le\delta\le1/32`$.

The linear phase cancels by the choice of $`r`$. For real $`|y|\le\delta`$,
```math
\log K(y)=-V y^2/2+R(y),\qquad
V=\frac{2dr(1+r^2)}{(1+r)^2}\asymp L^2,\qquad |R(y)|\lesssim L^2|y|^3.
```
Indeed $`\log H(z)=2\sum_{k\ge1,\ k\ {\rm odd}} z^k/k`$. The first two derivatives in $`y`$ at zero give $`2iAr/(1-r^2)`$ and $`-2A^2r(1+r^2)/(1-r^2)^2`$. The third derivative has modulus at most $`2A^3\sum_{k\ge1}k^2r^k\le4r`$. Thus $`|R(y)|\le (2/3)L^2|y|^3`$ and $`L^2\le V\le2L^2`$. Fix $`\delta=1/32`$ so $`|R|\le Vy^2/4`$. Then
```math
|K(y)|\le e^{-Vy^2/4},\qquad
|K(y)-e^{-Vy^2/2}|\lesssim L^2|y|^3 e^{-Vy^2/4}.
```
Set $`J=\int_{-\delta}^{\delta} K(y)\,dy`$. It is real since $`K(-y)=\overline{K(y)}`$. Integrating the second bound with $`v=Ly`$ costs $`O(L^{-2})`$, and the Gaussian tail beyond $`\delta`$ is exponentially small in $`L^2`$. Hence $`J=\sqrt{2\pi/V}+O(L^{-2})`$ and $`J\asymp L^{-1}`$ for large $`L`$. For either amplitude $`B`$,
```math
\left|\int_{-\delta}^\delta K(y)(B(y)-B(0))\,dy\right|
\lesssim \int_{\mathbb R}(y^2+L^2y^4)e^{-Vy^2/4}\,dy\lesssim L^{-3}.
```
Here the linear term integrates to zero against the even Gaussian. Keeping the same $`J`$ in numerator and denominator is important. We obtain
```math
D(\xi)=\frac{A}{2\pi}J\big[g(u,\xi)+(-1)^M a\,g(u,\xi+\omega)\big]+O(A L^{-3}),
\qquad D(0)=\frac{A}{2\pi}J+O(A L^{-3}).
```
The tails fit this error since $`A^{-1}\lesssim 1+L`$. For large $`L`$ we have $`D(0)\gtrsim A/L`$. Subtract the bracket times $`D(0)`$ from $`D(\xi)`$. The common integral cancels exactly and the bracket has modulus at most two, so division by $`D(0)`$ leaves an error $`O(L^{-2})`$, proving (1).

## 3. From dyadic to arbitrary radii

Work first at $`p=2`$. Partition the torus into $`E_0=\{\sum_j s_j\le d/2\}`$ and its complement $`E_1`$. Write $`f=f_0+f_1`$ by these orthogonal Fourier projections. For $`i=0,1`$ define on the torus
```math
b_i(M,\xi)=a^i g(u,\xi+i\omega).
```
On $`E_i`$ the product discarded when approximating $`(-1)^{iM}m_M`$ by $`b_i`$ is at most $`(1+u)^{-d/2}\le e^{-2dr}`$, since $`s_j(\xi+\omega)=1-s_j(\xi)`$, $`\log(1+us)\ge s\log(1+u)`$ on $`[0,1]`$ and $`1+u=((1+r)/(1-r))^2`$. Hence
```math
\sup_{\xi\in E_i}\sum_{1\le M\le d^{3/2}}
|(-1)^{iM}m_M(\xi)-b_i(M,\xi)|^2
\lesssim\sum_{M\le d} M^{-2}+d^{3/2}d^{-2}\lesssim1 .
```
Let $`Q_i(M)`$ have multiplier $`b_i(M,\cdot)`$ and put $`R_{i,M}=(-1)^{iM}T_M-Q_i(M)`$. For integer $`1\le M\le d^{3/2}`$, Plancherel gives
```math
\left\|\sup_M|R_{i,M} f_i|\right\|_2^2
\le\sum_M\|R_{i,M} f_i\|_2^2
=\int_{E_i}|\widehat f_i(\xi)|^2\sum_M|(-1)^{iM}m_M(\xi)-b_i(M,\xi)|^2\,d\xi
\lesssim\|f_i\|_2^2 .
```
Thus $`|Q_i(2^k)f_i|\le |T_{2^k}f_i|+|R_{i,2^k}f_i|`$ gives the dyadic maximal estimate for $`Q_i`$ in this range by Section 1.

Extend $`b_i`$ to real $`M>0`$ by the same formulas. With $`x=\log M`$ we have
```math
0\le-\partial_x b_i(e^x,\xi)\le 3 .
```
Indeed $`dr/dx=r(1-r^2)/(1+r^2)`$ by logarithmic differentiation of $`M=2dr/(1-r^2)`$. Hence $`d\log u/dx=(1+r)^2/(1+r^2)\le2`$ and $`-d\log a/dx=2r/(1+r^2)\le1`$. Also
```math
0\le -u\partial_u g=g\sum_j\frac{u s_j}{1+u s_j}\le -g\log g\le 1/e.
```
The middle inequality follows from $`t/(1+t)\le\log(1+t)`$ for $`t\ge0`$. Since $`b_i`$ is nonincreasing and takes values in $`[0,1]`$, at every frequency
```math
\int_{\mathbb R}|\partial_x b_i(e^x,\xi)|^2\,dx
\le 3\int_{\mathbb R}(-\partial_x b_i(e^x,\xi))\,dx\le3.
```

On each block with $`k\ge0`$ and $`2^k\le M<2^{k+1}`$, the squared pointwise difference of $`Q_i(M)f_i`$ from its value at the left endpoint is bounded by
```math
(\log 2)\int_{k\log 2}^{(k+1)\log 2}
\left|\partial_x Q_i(e^x) f_i\right|^2\,dx .
```
This follows by integrating and applying Cauchy–Schwarz. The multiplier derivatives are bounded and $`\widehat f_i\in L^1(\mathbb T^d)`$ by Cauchy–Schwarz for normalized Haar measure, so differentiation under Fourier inversion is valid. Even in the last block the derivative estimate holds on the entire interval, and the left endpoint lies in range. Take the supremum over integer radii in range, bound the supremum of these nonnegative integrals by their sum and apply Plancherel. The squared norm of the maximal difference is at most $`3\log(2)\|f_i\|_2^2`$. Adding the dyadic bound and the errors proves the estimate on both pieces. Their norms sum to at most $`\sqrt2\|f\|_2`$.

The identity and the large-radius input finish the $`\ell^2`$ estimate. For $`2\le p<\infty`$, Jensen gives $`|T_M f|^{p/2}\le T_M(|f|^{p/2})`$. Taking the supremum and applying the bound at two to $`|f|^{p/2}\in\ell^2`$ gives $`\|\sup_M|T_M f|\|_p^{p/2}\le C_2\|f\|_p^{p/2}`$. The resulting norm bound is $`C_2^{2/p}`$ if $`C_2\ge1`$ is the bound at two. At infinity each average is a contraction. This proves the theorem.

## 4. Finite checks and limits

**Computed.** [check.py](programs/check.py) compares 385 exact character sums from enumeration with integer coefficients for $`1\le d\le5`$, $`0\le M\le6`$, at all quarter-grid frequencies up to permutation and reflection. With $`b`$ half and $`c`$ quarter coordinates, the series is $`H(z)^{d-2b-c}((1-z^2)/(1+z^2))^c/(1-z)`$. Writing this series as $`C(z)`$ and $`h=d-2b-c`$, logarithmic differentiation gives the recurrence in the program via
```math
(1-z^4)C'(z)=\big[(1+2h)(1+z^2)+(1-4c)z+z^3\big]C(z).
```
At $`d=16,36,64,100,144`$ and every integer $`1\le M\le d^{3/2}`$ the program samples
$`(b,c)=(0,0),(0,1),(0,d/2),(0,d),(1,0),(d/2,0),(d-1,0),(d-1,1),(d,0)`$.
The largest observed $`dr`$ times absolute error in (1) was below 0.283. The largest sum of squared errors over all radii for a single fixed frequency and dimension was below 0.081.

[contour.py](programs/contour.py) compares both semicircles together against counts by coordinate support for the five pairs $`(d,M)=(3,2),(6,5),(12,13),(16,36),(32,7)`$, six frequencies each, with 4096 midpoints per half. Here $`(b,c)`$ runs over $`(0,0),(0,1),(1,1),(\lfloor d/2\rfloor,0),(d-1,1),(d,0)`$. In a block of $`k`$ coordinates a positive shell of radius $`n`$ has $`\sum_{j=1}^{\min(k,n)}2^j\binom{k}{j}\binom{n-1}{j-1}`$ points by signs, support and positive compositions. The zero shell has one point. Each half coordinate contributes a factor $`(-1)^{|x_j|}`$. For quarter coordinates the two signs cancel on odd magnitudes and give $`2(-1)^v`$ at magnitude $`2v>0`$. This gives the three blocks of the support count. The normalized absolute discrepancies were below $`10^{-10}`$. The floating-point checks give no rigorous error bounds. [Saved output](output/check.txt) and [contour output](output/contour.txt) include controls for the parity sign, missing second term, missing semicircle and shell normalization.

A further control concerns the decay estimate in Section 2. At $`t=0`$ the shifted ratio is exactly $`(A/(1+r))^2`$. Its negative logarithm divided by $`2r/(1-r^2)`$ tends to zero as $`r\uparrow1`$. Thus exponential decay in the full mean with an absolute positive rate would be false. The proof uses decay in $`r`$ per coordinate.

**Scope of checking.** We checked the conjecture against a text extraction of [arXiv:2608.17302v1](https://arxiv.org/abs/2608.17302) and the maximal theorem statements against [arXiv:2604.15844, pp. 4–5](https://arxiv.org/pdf/2604.15844#page=4). The versioned conjecture PDF was inaccessible in the revision check. We read the Euclidean abstracts for context. We did not audit the external proofs, repeat the earlier literature searches, certify numerical rounding or quadrature, or compute maximal operator norms. The proof uses the two stated external bounds and is independent of the finite diagnostics.

## Changes

AMR-2026-398, version 1, 2026-12-27. Initial version for cross-polytopes in all dimensions and at all radii, uniformly for $`2\le p\le\infty`$. The general 1-symmetric case remains outside the proof.

The draft repeated the introduction twice inside the citation of the large-radius theorem. We removed both copies, restored the condition $`M\ge c d^{3/2}`$ for fixed $`c>0`$ and specified $`c=1`$ and $`p=2`$ for that input. We made the common integral cancellation, the square-function estimate and the last dyadic block explicit. We also detailed the finite checks and refreshed the checksums.
