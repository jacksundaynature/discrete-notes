# Capacity of a circular lens in the unit disk

2026-12-27 (version 1)

> **Status.** AMR-2026-345, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-3040](../../reviews/ANS-3040-codex-review-AMR-2026-345.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. The reviewer independently verified the degree-20 enclosure and the negative-mode control and compared six estimates at 95-digit precision. The overlap reviewer checked a rational example. No proof repair was required. The publication edits were not reviewed again. [Hakula, Nasser and Vuorinen](https://arxiv.org/abs/2202.12922) gave numerical results and bounds. [Miyoshi and Crowdy](https://doi.org/10.1093/imamat/hxad018) derived the leading approximation by asymptotic matching. [Abatangelo and coauthors](https://doi.org/10.1051/cocv/2020078) obtained local expansions for smooth small holes. No human has checked anything. There is no formal proof or claim of novelty.

## 1. Question and result

Nasser and Vuorinen [1, §4.2, Example 4.4, p. 14] write “The exact formula for the capacity is unknown for $`0<s<a`$.” Here $`0<a<1`$, the outer domain is the open unit disk $`\mathbb D`$, and the inner plate $`E`$ is the closed region between the circular arcs through $`a,-is,-a`$ and $`-a,is,a`$. We take $`s=0`$ to mean the segment $`[-a,a]`$ and $`s=a`$ the closed disk of radius $`a`$.

We use the classical condenser capacity of [1, (1.1)] in dimension two,

```math
C=\inf\left\{\int_{\mathbb D}|\nabla f|^2\,dA:
 f\in C_c^\infty(\mathbb D),\ f\ge0,\ f|_E\ge1\right\}.
```

Here $`dA`$ is ordinary area. In [1, §4.1] the authors identify the case of unit plate potential with this definition. We use the ambient disk for the test functions, since the $`C_0^\infty(G)`$ printed after (4.1) would exclude the plate when $`G=\Omega\setminus E`$.

**Theorem (proved).** Put

```math
p=2-\frac4\pi\arctan(s/a),\qquad x=a^4,\qquad M=\frac{2\pi}{C}.
```

For every $`1\le p\le2`$ and $`0<a<1`$ we have

```math
\boxed{M=\log(p/a)-\sum_{n\ge1} c_n(p)x^n},\qquad
c_1=\frac29(1-p^{-2})^2,\qquad \sum_{n\ge1}c_n=\log p.
```

Each coefficient is given by finite arithmetic below. All are positive for $`p>1`$ and zero for $`p=1`$. Define

```math
M_N=\log(p/a)-\sum_{n=1}^N c_n x^n,\qquad
S_N=\log p-\sum_{n=1}^N c_n.
```

Then for $`N\ge0`$,

```math
\frac{2\pi}{M_N}\le C\le
\frac{2\pi}{M_N-x^{N+1}S_N},\qquad
M_N-x^{N+1}S_N\ge\log(1/a)>0.
```

At fixed $`1<p\le2`$, the unused coefficient sum satisfies

```math
S_N\sim\frac{\pi^2(p-1)}{4\log N}\qquad(N\to\infty).
```

Thus the series gives an exact formula throughout the range of the question. The logarithmically slow decay of $`S_N`$ describes the loss of convergence speed as the tips approach the outer circle. A finite formula in standard special functions remains open here.

### Computing the coefficients

Use the following even Taylor series and Laurent coefficients, with $`i,j\ge1`$ and $`k`$ integral. Negative Taylor degrees give zero.

```math
A(u)=u\,\frac{(1+u)^p+(1-u)^p}{(1+u)^p-(1-u)^p},
\quad A(0)=1/p,\qquad
P_{ik}=[u^{2i-2k}]A(u)^{2i},\quad m_i=P_{i0}.
```

Form the matrix and recursion

```math
\begin{aligned}
R_{ij}&=\sum_{k=1}^{j}\frac{k}{j}P_{jk}(P_{ik}+P_{i,-k}),\\
u_{i,0}&=m_i,\qquad
u_{i,r}=\sum_{j=1}^{r}R_{ij}u_{j,r-j}\quad(r\ge1),\\
c_n&=\sum_{i=1}^n\frac{m_i}{2i}\,u_{i,n-i}.
\end{aligned}
```

The upper limit in $`R_{ij}`$ is $`j`$ even if $`j>i`$. For $`n\le N`$ it suffices to use $`i+r\le N`$ for $`u_{i,r}`$, indices at most $`N`$ for the matrix, and degree $`4N`$ for $`A`$. In particular rational $`p`$ gives rational coefficients.

## 2. Exterior map and reflection

Write $`K=E/a`$. The transformation $`v=(z+1)/(z-1)`$ sends the tips to infinity and zero. The supporting circles become lines through zero. The upper midpoint $`is/a`$ maps to argument $`-\pi+2\arctan(s/a)`$, and infinity maps to 1. Thus the exterior of $`K`$ on the sphere becomes the sector $`|\arg v|<p\pi/2`$. Taking the power that is positive on the positive axis gives the exterior disk coordinate and its inverse

```math
\Phi(z)=\frac{v^{1/p}+1}{v^{1/p}-1},\qquad
F(w)=wA(1/w),\qquad \Phi(z)\sim pz\quad(z\to\infty).
```

The formulas give continuous boundary values, counting both banks at $`p=2`$. The lens lies in the closed unit disk after scaling. Indeed on its upper arc $`|z|^2=1-(a^2-s^2)\Im z/(as)`$ for $`s>0`$, and reflection gives the lower arc.

The Taylor coefficients of $`A`$ are nonnegative and sum to one. In fact

```math
A(u)=\frac{1+\sum_{h\ge1}\binom p{2h}u^{2h}}
{p+\sum_{h\ge1}\binom p{2h+1}u^{2h}}.
```

The displayed even binomials are nonnegative and the displayed odd ones nonpositive. The denominator has no zero in the open disk since the absolute sum of its nonconstant coefficients at 1 is $`p-2^{p-1}<p`$ by the binomial series. Now use geometric expansion and $`A(1^-)=1`$. Hence

```math
F(w)^{2i}=\sum_{k\le i}P_{ik}w^{2k}
```

converges absolutely on the unit circle, with total coefficient mass one.

Set $`B(t)=1/\Phi(1/t)=\tanh(p^{-1}\tanh^{-1}t)`$ for $`|t|<1`$, with value zero at zero. The inverse relation gives $`B=tA(B)`$. Changing variables $`t=u/A(u)`$ in the residue for $`[t^n]H(B(t))`$ and integrating by parts gives $`[u^{n-1}]H'(u)A(u)^n/n`$ for $`n>0`$. Applying this to $`H(u)=u^{2k}`$ and $`H(u)=\log(pA(u))`$ yields

```math
[t^{2j}]B(t)^{2k}=\frac{k}{j}P_{jk}\quad(k\ge1),\qquad
\log\frac{pB(t)}{t}=\sum_{j\ge1}\frac{m_j}{2j}t^{2j}.
```

For the second identity use $`A'A^{n-1}=(A^n)'/n`$. Both series are even and the logarithm is zero at the origin. Since $`B(1^-)=1`$, we obtain $`\sum m_j/(2j)=\log p`$.

The bounded analytic function

```math
D_i(z)=m_i+\sum_{k\ge1}(P_{ik}+P_{i,-k})\Phi(z)^{-2k}
```

has modulus at most one outside $`K`$. On the boundary its real part agrees with $`\Re z^{2i}`$, since opposite powers of a unit complex number have equal real parts. For $`|z|>1`$, substitution of $`B(1/z)`$ gives

```math
D_i(z)=m_i+\sum_{j\ge1}R_{ij}z^{-2j},\qquad
R_{ij}\ge0,\qquad \sum_{j\ge1}R_{ij}=1-m_i.
```

The sum follows by taking $`z\downarrow1`$ on the real axis. We also have the symmetry

```math
jR_{ij}=iR_{ji}.
```

Indeed the positive-positive product in $`jR_{ij}`$ is symmetric. The difference of the mixed products vanishes because the constant Laurent term of $`F^{2i}w(d/dw)F^{2j}`$ is zero. This expression is $`j/(i+j)`$ times $`w(d/dw)F^{2i+2j}`$, proving the identity.

## 3. The harmonic function and its energy

For $`0<x<1`$ set $`u_i(x)=\sum_{r\ge0}u_{i,r}x^r`$. Every partial sum at $`x=1`$ is at most one by induction, since the constant term is $`m_i`$ and the row sum is $`1-m_i`$. Thus

```math
u_i(x)=m_i+\sum_{j\ge1}R_{ij}x^j u_j(x),\qquad
0\le u_i(x)\le1.
```

On $`\mathbb D\setminus E`$ define

```math
U(z)=\log|\Phi(z/a)|+
\sum_{i\ge1}h_i\Re\left(z^{2i}-a^{2i}D_i(z/a)\right),
\qquad h_i=\frac{a^{2i}}{2i}u_i(a^4).
```

The series converges uniformly up to the boundaries by comparison with $`2\sum a^{2i}/(2i)`$. It is harmonic inside and zero on the plate. At $`z=e^{it}`$ the coefficient of $`\cos(2jt)`$ is

```math
-\frac{a^{2j}m_j}{2j}+h_j-\sum_{i\ge1}h_i a^{2i+2j}R_{ij}=0
```

by the symmetry and recursion. Absolute convergence follows from the row sums. The constant boundary value is

```math
M_*=\log(p/a)-\sum_{i\ge1}\frac{m_i}{2i}x^i u_i(x)
=\log(p/a)-\sum_{n\ge1}c_n x^n\ge\log(1/a).
```

The circular mean of $`U`$ at radius $`a<\rho<1`$ is $`\log\rho+M_*`$ by the same expansions. Hence its outward flux across each such circle is $`2\pi`$.

We justify the normalization directly from the infimum. By the maximum principle $`0<U<M_*`$. The flux toward increasing $`U`$ through any regular level in this interval equals $`2\pi`$ by the divergence theorem between that level and an enclosing circle. The critical points are isolated by harmonicity. Applying the coarea formula on compact level bands and taking limits gives

```math
\int_{\mathbb D\setminus E}|\nabla U|^2\,dA=2\pi M_*.
```

Clipping $`(M_*-\epsilon-U)/(M_*-2\epsilon)`$ to $`[0,1]`$ and extending by one on the plate gives a function constant near each boundary, with energy $`2\pi/(M_*-2\epsilon)`$ for $`0<2\epsilon<M_*`$. Smoothing by convolution with a sufficiently small nonnegative mollifier preserves admissibility and does not increase energy. Conversely clip any admissible test function to $`[0,1]`$ and call it $`f`$. On regular levels the total flux weighted by $`f`$ tends to $`2\pi`$ at zero and vanishes near $`M_*`$, by continuity and compactness. Green's identity on intervening bands gives $`\int\nabla f\cdot\nabla U=-2\pi`$ in the ring, with integrability by Cauchy–Schwarz. Thus the energy of $`f`$ is at least $`2\pi/M_*`$. This proves $`M=M_*`$ even for the slit.

Finally $`A(u)=p^{-1}(1+(p^2-1)u^2/3+O(u^4))`$ gives the stated $`c_1=m_1^2/2`$. For $`p>1`$, $`R_{11}\ge P_{11}^2>0`$, so $`c_n\ge c_1 R_{11}^{n-1}>0`$. For $`p=1`$ we have $`A=1`$ and $`m_i=0`$.

## 4. Contact with the circle and the series tail

Fix $`p>1`$. Put $`\alpha=p\pi/2`$, $`\beta=\alpha-\pi/2`$, and $`L=\log((1+a)/(1-a))`$. The logarithm of $`v=(z+a)/(z-a)`$ gives coordinates $`t+iy`$ in the strip $`|y|<\alpha`$. The outer plate becomes the closed obstacle

```math
|t|\le L,\qquad |y|\le b(t)=\arccos\left(\frac{\cosh t}{\cosh L}\right).
```

Indeed $`|z|\ge1`$ is equivalent to $`|v-\cosh L|\le\sinh L`$. The lens is represented by the strip edges. Dirichlet energy is invariant here because the squared scale of a conformal derivative cancels the area factor.

On each vertical gap the potential changes by one. Cauchy–Schwarz applied to the clipped test functions gives

```math
C\ge 2\int_{-L}^L\frac{dt}{\alpha-b(t)}
\ge\frac{4L}{\beta}-\frac{2\pi}{\beta^2}.
```

For the last inequality use $`(\beta+h)^{-1}\ge1/\beta-h/\beta^2`$ and $`h=\arcsin(\cosh t/\cosh L)\le(\pi/2)\cosh t/\cosh L`$.

For the upper bound let $`\eta(t)`$ equal one on $`[-L,L]`$ and decrease linearly to zero over length one at either end, staying zero beyond. Let $`\psi(y)`$ be one for $`|y|\le\pi/2`$ and decrease linearly to zero at the two edges. Then $`V=\eta\psi`$ is one on the obstacle and zero on the strip edges. Use $`1-V`$ as the inner-plate potential. To get smooth admissible tests, first clip $`(1-V-\epsilon)/(1-2\epsilon)`$ to $`[0,1]`$, pull back, extend by one on the lens and mollify as before. The clipping makes it constant near the tips as well. Letting $`\epsilon\downarrow0`$ gives

```math
C\le \int_{\mathbb R\times(-\alpha,\alpha)}|\nabla V|^2
=\left(2L+\frac23\right)\frac{2}{\beta}
+2\left(\pi+\frac{2\beta}{3}\right).
```

Consequently $`C=4L/\beta+O_p(1)`$. Since $`L=\log(1/(1-x))+O(1)`$, we have $`M\to0`$ as $`x\uparrow1`$. Nonnegative convergence in the formula for $`M`$ proves the coefficient sum. Bounding $`x^n`$ by $`x^{N+1}`$ in the tail gives both capacity bounds.

To pass from this limit to a tail equivalent, put $`D=\pi\beta/2`$. As $`h\downarrow0`$,

```math
H(h)=\sum_{n\ge1}c_n(1-e^{-hn})=M-\frac h4,\qquad
a=e^{-h/4},\qquad
H(h)\sim\frac{D}{\log(1/h)}.
```

For every $`h>0`$ we have

```math
(1-e^{-Nh})S_N\le H(h)\le Nh\log p+S_N.
```

Use $`h=(\log N)^2/N`$ on the left and $`h=1/(N(\log N)^2)`$ on the right. Both logarithms $`\log(1/h)`$ are asymptotic to $`\log N`$, so $`S_N\sim D/\log N`$. This proves the theorem.

## 5. Normalizations and example

For the disk we recover $`2\pi/\log(1/a)`$. For the slit the disk automorphism $`(z+a)/(1+az)`$ sends the plate to $`[0,d]`$, $`d=2a/(1+a^2)`$. Conformal invariance and the Grötzsch formula in [1, (2.3)–(2.5)] give the independent reference

```math
C=\frac{2\pi}{\mu(d)},\qquad
\mu(d)=\frac{\pi}{2}\frac{K(\sqrt{1-d^2})}{K(d)},\qquad
K(k)=\int_0^{\pi/2}\frac{dt}{\sqrt{1-k^2\sin^2 t}}.
```

For $`0<s<a`$ the supporting radius is $`r=(a^2+s^2)/(2s)`$ and $`\theta=\arctan(a/(r-s))=2\arctan(s/a)`$. Hence [1, (4.17)] and [3, (1.15)] give $`2\pi/\log(p/a)`$. This is a strict lower bound since $`c_1>0`$. The leading correction to $`M`$ is $`-c_1a^4`$, with remaining error at most $`a^8(\log p-c_1)`$.

**Exact arithmetic.** For $`s=(\sqrt2-1)a`$ we have $`p=3/2`$ and

```math
c_1=\frac{50}{729},\qquad c_2=\frac{17071}{531441},\qquad
c_3=\frac{22314248}{1162261467}.
```

At $`a=1/2`$, the degree-20 bounds give

```math
5.7422891323029732759344840<C<5.7422891323029732759344842.
```

For reproducibility, `programs/exact.py` uses rational binomial division, multiplies truncated powers and applies the recursion. It bounds $`\log q`$ for $`q=3,3/2`$ by summing $`2t^k/k`$ for odd $`1\le k\le119`$ with $`t=(q-1)/(q+1)`$, then bounding the remainder by $`2t^{121}/(121(1-t^2))`$. For $`\pi=6\arcsin(1/2)`$ the first term is 3, and successive term ratios are $`(2k+1)^2/(8(k+1)(2k+3))<1/4`$ starting at $`k=0`$, by integrating the binomial series. After 60 terms the next term times $`4/3`$ bounds the tail. All interval comparisons use fractions.

**Negative controls.** At this shape, dropping $`k>i`$ in $`R_{ij}`$ passes the first two coefficients. In $`c_3`$ only the $`R_{12}`$ contribution changes. The loss is

```math
\frac{m_1m_2}{2}P_{22}P_{1,-2}
=\frac{108580}{387420489}.
```

Even allowing the full unused mass in the error formula with these altered coefficients through degree six gives an upper estimate below the certified interval. The leading approximation also falls below the interval.

**Numerical cross-check.** Independently of coefficient generation, `programs/boundary.py` fits an unknown constant and $`n`$ real amplitudes on the outer circle using

```math
\log|w|+\sum_{j=1}^n d_j(a/p)^{2j}\Re(w^{2j}-w^{-2j}),
\qquad w=\Phi(z/a).
```

Each added mode vanishes on the plate and contributes zero flux. The fit uses the midpoints of $`n+1`$ equal angular intervals in the first quadrant. It checks the boundary on $`2n+2`$ equally spaced points including the ends. The capacity estimate is $`2\pi`$ divided by the fitted constant. The table gives rounded values at 75 decimal digits of working precision and $`n=44`$. The residual is the largest absolute departure from the fitted constant on the check grid.

| Plate | Capacity estimate | Sampled residual |
|---|---:|---:|
| Disk, $`a=1/2`$ | 9.064720283654388 | $`4.15\cdot10^{-76}`$ |
| Slit, $`a=1/2`$ | 4.558728415935349 | $`1.25\cdot10^{-30}`$ |
| $`a=0.4,\ s=0.1`$ | 4.371029672008613 | $`1.18\cdot10^{-39}`$ |
| $`a=0.5,\ s=0.25`$ | 6.082698139803142 | $`3.46\cdot10^{-31}`$ |
| $`p=3/2,\ a=1/2`$ | 5.742289132302973 | $`4.68\cdot10^{-31}`$ |
| $`a=0.8,\ s=0.3`$ | 10.155852055090015 | $`3.78\cdot10^{-12}`$ |

The last estimate differs from the reference 10.15585205509004 in [2, Fig. 10] by less than $`3\cdot10^{-14}`$. It is about $`4.2\cdot10^{-20}`$ below the degree-45 lower bound. Increasing to $`n=64`$ puts the estimate inside the computed bounds, with sampled residual below $`3\cdot10^{-16}`$. The third and fourth rows lie inside the degree-20 bounds using unrounded values. Halving the flux misses each of the six references by more than one. The saved output also gives $`n=20`$. These sampled checks give no rigorous collocation error bound. The proof of the general formula uses no numerical tests.

## 6. Prior work and scope

Hakula, Nasser and Vuorinen [2] give numerical methods and bounds. Miyoshi and Crowdy [3] derive the leading estimate by asymptotic matching using the exterior lens map. General small-hole expansions also occur in [4, §5]. The argument here uses the signs of the lens map coefficients, a weighted symmetry of the reflected modes and the geometry at contact to obtain finite coefficient calculations, global convergence and a sharp coefficient-tail equivalent. [Gao, Hakanen, Rasila and Vuorinen, §2.3](https://arxiv.org/pdf/2512.17211#page=4) cite [1] for numerical hyperbolic distances and geodesics.

On 2026-12-29 JST the search covered the source identifier, the question wording, “lens shaped plate”, “circular lens”, “conformal capacity”, “condenser capacity”, “series”, “Grunsky”, “small hole” and the authors in combinations on the indexed web, including arXiv, GitHub and OEIS. Searches also covered indexed default-branch files in [TrureTuring](https://github.com/the-omega-institute/trureturing) and [Conjecture Lab](https://github.com/RyGuy108/conjecture-lab), [Luminary](https://research.luminaryoddities.org/list/math/complex-analysis) complex-analysis listings and archive searches for “lens” and “condenser”, and [Left to Solve](https://github.com/lefttosolve2/open-math-agents/pulls) pull requests by identifier and subject. No matching formula was located. Coverage was partial. Only relevant portions of [1]–[4] were examined. Other branches, full archive texts, all comments and all citing papers were not systematically checked. The numerical work covers the stated cases only.

## References

1. M. M. S. Nasser and M. Vuorinen, [On computation of capacities and conformal invariants](https://arxiv.org/pdf/2507.11648v2#page=14), arXiv:2507.11648v2, 2025.
2. H. Hakula, M. M. S. Nasser and M. Vuorinen, [Conformal capacity and polycircular domains](https://arxiv.org/abs/2202.12922), J. Comput. Appl. Math. 420 (2023), 114802. [Published figure 10](https://acris.aalto.fi/ws/portalfiles/portal/94193710/Conformal_capacity_and_polycircular_domains.pdf#page=14).
3. H. Miyoshi and D. G. Crowdy, [Estimating conformal capacity using asymptotic matching](https://doi.org/10.1093/imamat/hxad018), IMA J. Appl. Math. 88 (2023), 472–497.
4. L. Abatangelo, V. Bonnaillie-Noël, C. Léna and P. Musolino, [Asymptotic behavior of u-capacities and singular perturbations for the Dirichlet-Laplacian](https://doi.org/10.1051/cocv/2020078), ESAIM COCV 27 (2021), S25.

## Changes

Version 1, 2026-12-27. First release. The exact series, two-sided bounds and fixed-shape tail asymptotic cover every $`0<s<a<1`$. A finite special-function expression remains open here.
