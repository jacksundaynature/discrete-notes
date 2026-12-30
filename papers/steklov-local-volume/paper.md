# Local volume near equality in the warped Steklov bound

2026-12-30 (version 2)

> **Status.** AMR-2026-330, version 2. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. Exact rational checks are supplementary. A separate OpenAI Codex session ([ANS-1803](../../reviews/ANS-1803-codex-review-AMR-2026-330.md)), the same kind of system as the author, reviewed an earlier draft of version 1 and returned GAP. The author added the total dimension hypothesis to the citation and restored the shell width in the potential energy. This changed 56 control decisions and raised the rejection count from 60 to 88. All 324 main comparisons passed. A second separate OpenAI Codex session ([ANS-2057](../../reviews/ANS-2057-codex-review-AMR-2026-330.md)) reviewed the corrected draft and returned CORRECT. The reviewer checked both repairs, independently reproduced the finite counts and checked the proofs of the local bounds, collapse, sharpness and fixed-ceiling stability. The overlap reviewer checked the revised arguments and repeated the finite checks. The publication edits were not reviewed again. The local inequality follows by optimizing the trial function of [Brisson, Colbois, Girouard and Gittins](https://arxiv.org/pdf/2512.15416#page=16) and of the [superseding paper with Lagacé-Taylor](https://arxiv.org/html/2610.13738v1#S4.SS3) in their respective ranges. The interval spectrum follows by separation of variables. [AMR-2026-327](../warped-steklov-growth/paper.md) uses thin strips to connect boundary collars under a subcritical integral constraint for fibre dimension at least four. Section 4.2 uses a grid of strips in every fibre dimension to keep the potential integral close to one and control the absolute deficit on a fixed cylinder. No human has checked anything. No novelty claim is made.
>
> **Lean 4 (version 2).** Lean checks the interval model in Theorem 3, part 1 (Section 4.1). For a circle fibre of arbitrary positive length and every fixed positive index it constructs smooth positive warping functions with deficit tending to zero from above and proves the exact limit of the integral on each fixed interior interval after multiplication by the cube root of the deficit. The proof starts from the explicit spectral formula for the interval. The paper supplies its identification with the geometric Steklov operator. The other sharpness cases are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

## Abstract

Brisson, Colbois, Girouard and Gittins ask in Remark 1.5 whether the stability improvement for two-dimensional fibers extends to arbitrary dimensions [1]. We study the absolute deficit in their integral bound. As it tends to zero, the warped volume over every fixed interior ball grows at least as the inverse cube root of the deficit for one-dimensional fibers and as its reciprocal for two-dimensional fibers. From dimension three onward, reciprocal growth holds under a local mass condition. Without it, the warping function can tend uniformly to zero on compact interior sets even as the eigenvalue tends to any prescribed positive number or to infinity. We prove sharpness of the growth exponents. In particular, a family of thin conducting strips attains reciprocal growth in every fiber dimension while the integral in the upper bound tends to one.

## 1. Which bound is being approached?

Let $`\Omega`$ be a compact connected Riemannian manifold of dimension $`d\ge1`$ with smooth nonempty boundary and $`\Sigma`$ a closed connected Riemannian manifold of dimension $`n\ge1`$. For smooth positive $`h`$ on the base with $`h=1`$ on its boundary, give $`M_h=\Omega\times\Sigma`$ the metric $`g_\Omega+h^2g_\Sigma`$. Write $`\sigma_k`$ for its Steklov eigenvalues (outward normal derivative of harmonic extensions) and $`\lambda_k`$ for the eigenvalues of the nonnegative Laplacian on $`\Sigma`$. Both lists start at zero and count multiplicity. Fix $`k\ge1`$ and put

```math
 B=|\partial\Omega|,\qquad \lambda=\lambda_k,\qquad
 M=\int_\Omega h^{n-2},\qquad \delta=\lambda M/B-\sigma_k(M_h).
```

All base measures use $`g_\Omega`$. Thus $`\int_D h^n`$ is the volume above $`D`$ divided by $`|\Sigma|`$. For $`n\ge2`$, the bound $`\sigma_k(M_h)<\lambda M/B`$ follows from [1, Theorem 1.2(i)] with $`h=1`$ on the boundary. Theorem 1.2 of [2] assumes total dimension $`d+n\ge3`$, so it covers $`n=1`$ when $`d\ge2`$. The trial space in Section 2 proves the bound in all dimensions, including $`d=n=1`$. For $`n=2`$ the comparison level is fixed and sharp. For other dimensions it varies with $`h`$. Theorems 1.4 and 1.5 of [2] concern a separate constraint, treated in Section 5.

Theorem 1.4 of [1] and Theorem 1.8 of [2] give local divergence for $`n=2`$. The optimized test $`1-tf`$ with general weights already occurs in [1, Proposition 3.1] and [2, Proposition 4.3]. We derive the estimate directly, retaining only the inner potential saving. This also avoids any boundary normalization ambiguity in [2, Proposition 4.3], whose statement uses $`h^2`$ and whose proof uses $`h^n`$ on the boundary. Both normalizations hold here.

## 2. The local estimate

**Theorem 1.** Let $`D=B(q,r)`$ be an open ball disjoint from the boundary, $`A=B(q,s)`$ with $`0<s<r`$, and $`a=r-s`$. Set $`m=\int_A h^{n-2}`$ and $`V=\int_D h^n`$. Then

```math
 B\delta\ge\frac{\lambda^2 a^2 m^2}{V+\lambda a^2m}>0,\qquad
 V\ge\frac{\lambda^2a^2m^2}{B\delta}-\lambda a^2m. \qquad (1)
```

**Proof.** In fiber eigenmodes the energy and boundary norm squared of a function with coefficients $`u_j(x)`$ are sums over $`j`$ of

```math
 \int_\Omega (h^n|\nabla u_j|^2+\lambda_j h^{n-2}u_j^2),
 \qquad \int_{\partial\Omega}u_j^2,
```

by the metric and orthogonality. We use the Steklov min-max principle in its energy form. One minimizes the maximum energy per squared trace norm over trial spaces with injective trace of dimension $`k+1`$. Equivalently, a lower bound after imposing $`k`$ independent trace conditions bounds the eigenvalue below. Indeed harmonic extension minimizes energy at fixed trace. Every such trial space contains a function with nonzero trace orthogonal to the first $`k`$ Steklov traces, so expansion in the orthonormal boundary eigenbasis gives a quotient at least $`\sigma_k`$. The first $`k+1`$ Steklov functions realize the minimum, and some nonzero member of their span satisfies any $`k`$ homogeneous linear trace conditions. Use the first $`k+1`$ fiber modes with a common base factor $`1-tf`$, where $`f=\min(1,(r-d(q,\cdot))_+/a)`$. This Lipschitz function has zero trace, equals one on $`A`$ and has gradient bounded by $`1/a`$, zero almost everywhere off $`D`$. The trial traces have dimension $`k+1`$. Steklov min-max bounds $`\sigma_k`$ by the largest quotient there, attained for $`\lambda_k`$. For $`0\le t\le1`$ this gives

```math
 B\delta\ge\lambda\int_\Omega h^{n-2}(2tf-t^2f^2)
              -t^2\int_\Omega h^n|\nabla f|^2
 \ge\lambda m(2t-t^2)-t^2V/a^2.
```

The discarded potential saving is nonnegative. Take $`t=\lambda m/(\lambda m+V/a^2)`$. This proves (1), including strict positivity since $`\lambda_k>0`$ and $`m>0`$. In particular this argument uses no restriction on $`d+n`$ beyond $`d,n\ge1`$. It even suffices to use $`\int_{D\setminus A}h^n`$ in place of $`V`$ in (1), since the gradient vanishes almost everywhere on $`A`$. The same proof works for measurable nested sets with such a cutoff and positive inner volume. For arbitrary positive smooth boundary values replace the boundary area in the deficit and (1) by $`B=\int_{\partial\Omega}h^n`$. ∎

**Consequences for fixed balls and fixed boundary normalization.** The first fraction in (1) increases with $`m`$. Indeed the derivative of $`m^2/(V+\lambda a^2m)`$ is $`m(2V+\lambda a^2m)/(V+\lambda a^2m)^2`$.

* For $`n=1`$, Cauchy–Schwarz gives $`mV\ge |A|^2`$, so we may substitute $`|A|^2/V`$ for $`m`$ in the first inequality of (1) to obtain
```math
 V^3+\lambda a^2|A|^2 V\ge\frac{\lambda^2a^2|A|^4}{B\delta}.
```
  Thus $`V\to\infty`$. Dividing by $`V^3`$ gives $`\liminf\delta^{1/3}V\ge(\lambda^2a^2|A|^4/B)^{1/3}`$ as $`\delta\to0`$.
* For $`n=2`$ use $`m=|A|`$. For any $`n`$ with $`m\ge m_0>0`$, (1) gives $`V\ge\lambda^2a^2m_0^2/(B\delta)-\lambda a^2m_0`$.
* For $`n\ge3`$, solving (1) gives
```math
 m\le\frac{B\delta+\sqrt{B^2\delta^2+4B\delta V/a^2}}{2\lambda}.
```
  Hence bounded $`V`$ and vanishing deficit force $`h\to0`$ in $`L^{n-2}(A)`$. A finite ball cover gives the same on compact subsets of any interior domain with bounded integral of $`h^n`$.

For the relative deficit $`\rho=B\delta/(\lambda M)`$, (1) reads $`V\ge \lambda a^2 m(m/(\rho M)-1)`$. All rates below use the absolute deficit.

## 3. Collapse in the interior

**Theorem 2.** For each $`n\ge3`$ and fixed $`k`$ there is a fixed smooth base with connected boundary and smooth warping functions for which $`\delta\to0`$ and $`h\to0`$ uniformly on compact interior sets. One can prescribe any limit $`c>0`$ for $`\sigma_k`$, or arrange $`\sigma_k\to\infty`$.

**Proof.** Use the smooth step $`F(x)=P(x)/(P(x)+P(1-x))`$, where $`P(x)=e^{-1/x}`$ for $`x>0`$ and zero otherwise. On a disk use $`dt^2+g(t)^2d\theta^2`$, with $`0\le t\le2`$, $`\theta`$ of period $`2\pi`$ and $`g(t)=1+(1-t)F(2t-2)`$. This is a product up to $`t=1`$ and exactly Euclidean polar near the center $`t=2`$.

Take $`L\to\infty`$, $`A_0=c/\lambda`$ or $`A_0=L^{(n-2)/2}`$, and set

```math
 \ell=A_0L^{2-n},\quad \epsilon=L^{-3n},\quad b=\epsilon^{1/(n-2)},\qquad
 h(t)=1+(L-1)F(t/\epsilon)-(L-b)F((t-\epsilon-\ell)/\epsilon).
```

The plateau of height $`L`$ and length $`\ell`$ lies between two transitions of length $`\epsilon`$ in the product collar for large $`L`$. Beyond them $`h=b`$. Thus

```math
 0\le M/B-A_0\le 2\epsilon L^{n-2}+|\Omega|\epsilon/B.
```

Impose orthogonality of the trace to the products of the constant angular mode with fiber modes of indices zero through $`k-1`$. In angular frequency $`j`$ and fiber index $`i`$ the plateau potential is $`L^{n-2}(L^2j^2+\lambda_i)`$. Every mode allowed a nonzero trace has $`L^2j^2+\lambda_i\ge\lambda`$ for $`L^2\ge\lambda`$. Use an orthonormal real angular basis and the fiber eigenbasis. Modes constrained to zero trace contribute only nonnegative energy. For each remaining mode discard the energy after the plateau and reduce the plateau potential to $`\lambda L^{n-2}`$. For value $`v`$ at the start of the plateau, the remaining plateau energy is at least $`\tau v^2`$, where

```math
 \tau=L^{n-1}\sqrt\lambda\,\tanh(\ell\sqrt\lambda/L).
```

Indeed the minimizing profile for the reduced potential $`\lambda L^{n-2}`$ is $`v\cosh((\ell-x)\sqrt\lambda/L)/\cosh(\ell\sqrt\lambda/L)`$ in plateau coordinates. It has free-end derivative zero, and integration by parts gives the value and a zero cross term against variations fixing the initial value. For a mode coefficient $`u`$ with boundary value $`u_0=u(0)`$ the initial transition costs at least $`(u_0-v)^2/\epsilon`$ since $`h\ge1`$ there. Indeed $`(u_0-v)^2\le\epsilon\int_0^\epsilon |u'|^2`$. Minimizing $`(u_0-v)^2/\epsilon+\tau v^2`$ in $`v`$, summing the modes and applying codimension-$`k`$ min-max gives $`\sigma_k\ge\tau/(1+\epsilon\tau)`$.

Since $`0\le x-\tanh x=\int_0^x\tanh^2 z\,dz\le x^3/3`$ for $`x\ge0`$, we have $`\tau\le\lambda A_0`$ and $`\lambda A_0-\tau\le\lambda^2 A_0^3/(3L^{2n-2})`$. The lower bound with the transition included falls below $`\tau`$ by at most $`\epsilon\tau^2`$. Together with the mass estimate this gives

```math
 0<\delta\le \lambda(2\epsilon L^{n-2}+|\Omega|\epsilon/B)
       +\frac{\lambda^2 A_0^3}{3L^{2n-2}}+\epsilon\lambda^2A_0^2.
```

Even for the growing choice the middle term is of order $`L^{-(n+2)/2}`$. The last term is then $`O(L^{-2n-2})`$. Thus $`\delta\to0`$ and $`\sigma_k=\lambda A_0+o(1)`$ in both cases. Every compact interior set eventually has $`h=b`$, so even its integral of $`h^n`$ tends to zero. ∎

## 4. Sharp exponents

**Theorem 3.** On suitable fixed bases, for every fixed interior ball, the following orders hold as $`\delta\to0`$.

1. For $`n=1`$ one can have $`V\asymp\delta^{-1/3}`$.
2. For every $`n\ge1`$ one can have $`V\asymp\delta^{-1}`$ with $`h\ge1`$, $`M\to1`$ and $`m\to|A|`$.

Here $`\asymp`$ means bounds in both directions by positive constant multiples, with the ball, fiber and index fixed.

### 4.1. The interval with one-dimensional fiber

On $`[0,1]`$ use $`s(x)=\int_0^x h^{-1}`$, $`S=s(1)`$. Each mode has energy $`\int_0^S(u_s^2+\lambda_j u^2)\,ds`$ and squared trace norm $`u(0)^2+u(S)^2`$. For $`\mu=\sqrt{\lambda_j}>0`$, centered hyperbolic cosine and sine solve $`u''=\mu^2u`$ and give eigenvalues $`\mu\tanh(\mu S/2)`$ and $`\mu\coth(\mu S/2)`$. The affine zero mode gives $`0,2/S`$. These exhaust the trace space by fiber expansion. The two traces in each positive mode are proportional to $`(1,1)`$ and $`(-1,1)`$, with the eigenvalues obtained by taking outward derivatives in $`s`$. Counting the constant trace as the initial member of the first branch, that branch increases in $`\mu`$ and the second is at least $`2/S`$. Indeed $`x\coth x\ge1`$ for $`x>0`$, while $`\sqrt\lambda\tanh(\sqrt\lambda S/2)\le\lambda S/2`$. Thus for $`\lambda S^2<4`$ the first branch supplies index $`k`$. As $`S\to0`$,

```math
 \delta=\lambda S/2-\sqrt\lambda\tanh(\sqrt\lambda S/2)
       =\lambda^2 S^3/24+O(S^5).
```

Indeed $`0\le t^2-\tanh^2 t\le 2t^4/3`$ by the estimate in Section 3. With $`h=1+(H-1)F(H^4x)F(H^4(1-x))`$ we have $`1/H\le S\le 1/H+2/H^4`$ and $`V=H|D|`$ with absolute error at most $`2/H^3`$ on each ball. Consequently $`\delta^{1/3}V\to |D|(\lambda^2/24)^{1/3}`$, proving part 1. The comparison level tends to zero here.

### 4.2. Thin strips with bounded potential mass

Use the unit flat cylinder $`[0,1]\times(\mathbb R/\mathbb Z)`$ with coordinates $`(t,y)`$. Let $`H\ge16`$ be an integer. Put

```math
 w=H^{1-2n},\qquad \eta=1/H,\qquad \epsilon=w/H^2,\qquad
 I=[\epsilon,1-\epsilon].
```

Partition the circle into $`H`$ cells of length $`\eta`$. In each cell take the central interval of length $`w\eta`$, with union $`C`$. On $`I\times C`$ and on the two full rows $`[\epsilon,\epsilon+w]`$ and its reflection across $`t=1/2`$, set $`h=H^2`$. Arrange $`1\le h\le H^2`$, $`h=1`$ at both ends, and $`|\{h\ne1\}|\le8w`$.

Explicitly, for a central interval of length $`l`$ and center $`z`$ take the bump $`F(2(x-z+l)/l)F(2(z+l-x)/l)`$. It is one on the interval and supported in twice its length. Let $`v(y)`$ be the sum of the cell bumps, $`e(t)=1-F((t-\epsilon-w)/w)`$ and $`\chi(t)=F(t/\epsilon)F((1-t)/\epsilon)`$. Use

```math
 h=1+(H^2-1)\chi(t)[1-(1-v(y))(1-e(t))(1-e(1-t))].
```

The support estimate follows from $`2w+2(\epsilon+2w)\le8w`$. On this exceptional set $`|h^{n-2}-1|`$ is at most one for $`n=1`$ and at most $`H^{2n-4}`$ for $`n\ge2`$. Consequently

```math
 \int_\Omega h^n\le1+8H,\qquad
 \int_\Omega |h^{n-2}-1|\le
 \begin{cases}8/H& n=1,\\8/H^3& n\ge2.\end{cases} \qquad (2)
```

The small area cost is compatible with large normal conductance because $`wH^{2n}=H`$.

**Energy estimate.** Regard $`u`$ as a function into $`L^2(\Sigma)`$ and use its Hilbert norm. Write $`E=\int_\Omega h^n\|\nabla_\Omega u\|^2`$ and $`b=\frac12\int_{\partial\Omega}u`$. We claim

```math
 \int_{\partial\Omega}\|u-b\|^2\le32E/H,\qquad
 \int_\Omega\|u-b\|^2\le22E/H. \qquad (3)
```

First take smooth functions. We compare endpoint values along paths and average the squared differences. Three elementary bounds give the cost of each segment.

* From either end to a uniformly chosen slice $`s`$ in its adjacent full row, with $`y`$ uniform on the circle, the cost is at most $`E/H`$. Indeed on each such line the resistance $`\int h^{-n}dt`$ along the segment is at most $`\epsilon+wH^{-2n}\le1/H`$. Multiply by the line energy by Cauchy–Schwarz and integrate in $`y`$.
* On this slice the squared difference between values at any two circle points is at most $`\int\|\partial_y u(s,y)\|^2dy`$ by integration along a path of length at most one. Averaging over $`s`$ bounds the cost by $`E/(wH^{2n})=E/H`$.
* At $`z`$ uniform on $`C`$, travel between any two heights. The whole resistance is at most $`2\epsilon+H^{-2n}\le2w/H`$. Averaging the line energy with factor $`1/w`$ therefore costs at most $`2E/H`$, even for heights depending on $`z`$.

For two independent uniform boundary points, travel to the adjacent full row of the first, across to $`z`$ uniform on $`C`$, along that column to the row of the second, across to its circle coordinate and out to the second point. Choose both slice heights independently and uniformly in the corresponding rows. The five squared costs sum in expectation to at most $`6E/H`$. The squared difference is at most five times their sum. For independent identically distributed endpoint values $`X,Y`$, expansion gives $`\mathbb E\|X-Y\|^2=2\mathbb E\|X-b\|^2`$. As the boundary has measure two, this equals the boundary integral in (3), bounded by $`30E/H`$.

For a uniform interior point $`(t,y)`$ move first to $`(t,z)`$ with $`z`$ uniform in the central interval of its cell. The marginal of $`z`$ is uniform on $`C`$. Within each cell the squared difference is at most $`\eta\int_{\mathrm{cell}}\|\partial_y u(t,\cdot)\|^2`$. Integration in $`y,t`$ costs at most $`\eta^2 E`$. Now travel down the column to the row of an independent uniform boundary point, across and out as before. Using a uniform slice in that row, the four-term bound gives $`4(\eta^2+4/H)E\le22E/H`$. Jensen's inequality in the boundary point proves the second estimate. Density extends (3) to the energy space.

**Spectral comparison.** Require $`b`$ orthogonal to the first $`k`$ fiber modes, and let $`P`$ project onto their orthogonal complement. Put $`p=\min(1,h^{n-2})`$, $`Q=\int_\Omega p`$. Thus $`Q\le1`$, $`0\le M-Q\le8/H^3`$. By (3), $`Pb=b`$ and Cauchy–Schwarz, the full energy satisfies

```math
 \begin{aligned}
 \mathcal E_h(u)&\ge E+\lambda\int_\Omega p\|Pu\|^2\\
 &\ge E+\lambda Q\|b\|^2-2\lambda\|b\|\sqrt{22E/H}\\
 &\ge E/2+(\lambda Q-44\lambda^2/H)\|b\|^2.
 \end{aligned}
```

The squared trace norm is at most $`2\|b\|^2+32E/H`$. For $`H\ge32\lambda`$ the energy dominates this norm squared times $`\lambda Q/2-22\lambda^2/H`$ (a negative bound is automatic). Indeed a positive multiplier is at most $`\lambda/2`$, so its product with $`32/H`$ is at most $`1/2`$. By the $`k`$ trace conditions and min-max,

```math
 0<\delta\le 22\lambda^2/H+4\lambda/H^3.
```

Now (2) gives $`M\to1`$ and $`m\to|A|>0`$ by integration on the whole base and on $`A`$ respectively, and (1) on any fixed ball gives $`V\ge c_D/\delta`$ eventually for some $`c_D>0`$. Conversely the upper bound on $`\delta`$ gives $`H\le (22\lambda^2+4\lambda)/\delta`$, so $`V\le1+8H=O(1/\delta)`$. This proves part 2 and completes Theorem 3. ∎

## 5. A fixed upper constraint

**Proposition 4.** Fix $`1\le R<\infty`$. Among smooth positive functions $`h\le R`$ with boundary value one, the supremum $`S=\sup_h\sigma_k(M_h)`$ is given by [2, Theorems 1.4–1.5].

```math
 S=\begin{cases}
 R^n\sigma_k(M_R)&n\ge2,\\
 R\sigma_k(\Omega)&n=1,\ d\ge2,
 \end{cases}
```

Here $`M_R`$ has constant warping $`R`$. We prove that in these cases $`\sigma_k(M_h)\to S`$ implies $`h\to R`$ in every finite $`L^p`$, $`p\ge1`$.

**Proof.** Use as trial space $`U`$ the span of the first $`k+1`$ Steklov eigenfunctions in the indicated constant product or, for $`n=1`$, the corresponding base eigenfunctions lifted constantly along the fiber. Include the constants and take unit trace norm for the unweighted product boundary measure. Set

```math
 e_u=\int_\Sigma (R^n|\nabla_\Omega u|^2+R^{n-2}|\nabla_\Sigma u|^2),
 \qquad d_u=\int_\Sigma R^n|\nabla_\Omega u|^2.
```

Then $`\int_\Omega e_u\le S`$ by boundary scaling. For $`n\ge2`$ the constant product trace norm squared is $`R^n`$ times the unweighted one. For $`n=1`$ the lifted base space has vanishing fiber gradient and its base energy is multiplied by $`R`$. Since $`(h/R)^n\le h/R`$ and the fiber energy either decreases or vanishes on this space,

```math
 \mathcal E_h(u)\le\int_\Omega e_u-\int_\Omega (1-h/R)d_u.
```

For nonconstant $`u\in U`$, $`d_u>0`$ almost everywhere. Otherwise on a positive-measure set all base derivatives of first order vanish for every fiber point. Each fiber coefficient $`v_j`$ satisfies $`\mathrm{div}\nabla v_j=(\lambda_j/R^2)v_j`$ by harmonicity. At an interior density point all positive-order derivatives of each coefficient vanish, since a first nonzero Taylor term of its gradient would exclude a cone of positive density. The equation forces the value to vanish too for positive modes. Apply strong unique continuation [3] to these modes and to the zero mode minus its value there (ordinary ODE uniqueness in base dimension one). In each relatively compact coordinate ball the smooth leading coefficients are uniformly elliptic and the lower-order coefficients are bounded. Vanishing to infinite order therefore implies vanishing on the ball and then throughout the connected interior by overlapping balls. This makes $`u`$ constant.

For $`0<s\le|\Omega|`$ let $`j(s)`$ be the infimum of $`\int_A d_u`$ over measurable $`A`$ of measure at least $`s`$ and unit-trace members of $`U`$ with $`\int e_u\ge S/2`$. The class contains a normalized eigenfunction at index $`k`$ in the trial space with energy $`S>0`$. We claim $`j(s)>0`$. If the infimum were zero, take a sequence of admissible pairs with integrals tending to zero. The trace norm is a norm on the trial space by harmonicity. A subsequence of the functions therefore converges in the finite-dimensional space with uniform convergence of the densities. Its limit is nonconstant and has $`d_u\ge\alpha`$ outside a set of measure less than $`s/2`$ for some $`\alpha>0`$, so the approximating integrals are eventually at least $`\alpha s/4`$, a contradiction.

Write $`T=\int_\Omega(1-h/R)>0`$. The set where $`1-h/R\ge T/(2|\Omega|)`$ has measure at least $`T/2`$ by integrating on its complement. Every normalized trial function of energy below $`S/2`$ already loses at least $`S/2`$ from the ceiling. For every other one the integral subtracted above is at least $`Tj(T/2)/(2|\Omega|)`$. Min-max on $`U`$ gives

```math
 S-\sigma_k(M_h)\ge\min\{S/2,\ Tj(T/2)/(2|\Omega|)\}.
```

Since $`j`$ is nondecreasing, saturation forces $`T\to0`$. Use $`|R-h|^p\le R^{p-1}|R-h|`$. The case $`T=0`$ is immediate. ∎

## 6. Checks and scope

**Finite computations.** The [exact checks](programs/check.py) use rational arithmetic. For a unit core of height $`c`$ and a shell of width $`a`$ and height $`s`$, put $`p=\lambda c^{n-2}`$, $`q=\lambda a s^{n-2}`$ and $`g=s^n/a`$. The trial function equals $`z`$ on the core and varies linearly to one across the shell. Integrating its square on the shell gives $`a(1+z+z^2)/3`$. Thus

```math
 E(z)=pz^2+q(1+z+z^2)/3+g(1-z)^2,\qquad
 E(1)-\min_{z\in\mathbb R}E(z)=\frac{(p+q/2)^2}{p+q/3+g}.
```

The identity follows by completing the square. At $`z=1-t`$ the saving is $`p(2t-t^2)-gt^2+q(t-t^2/3)`$. Dropping the last term for $`0\le t\le1`$ and taking $`t=p/(p+g)`$ proves the shell bound $`p^2/(p+g)`$. In all 324 cases the program recovers the exact saving by quadratic interpolation and verifies this bound. Replacing $`g`$ by $`g/4`$ in the bound alone fails in 88 cases. The [saved output](output/check.txt) also covers 4 interval fluxes, 80 plateau fluxes and 30 network comparisons. The [README](README.md) gives the ranges. The continuum proofs are analytic.

**Scope.** For the absolute deficit the universal volume exponents are $`1/3`$ for $`n=1`$ and $`1`$ for $`n=2`$. A fixed positive lower bound on the inner potential mass gives the sharp exponent $`1`$ in every dimension. For $`n\ge3`$ the collar examples allow interior collapse even at a prescribed positive limiting eigenvalue or at divergence. Under the separate fixed ceiling of Section 5, saturation forces convergence to the ceiling in every finite $`L^p`$ with $`p\ge1`$ in the dimensions of Proposition 4. We leave the best constants in (1) and the classification of all sequences with vanishing deficit undetermined. We checked the cited dimension restriction and relevant statements in [1, 2] and the local hypotheses of [3]. We did not read every page or trace every reference, independently reproduce the sharpness proofs in [2], conduct a systematic literature search for this revision or numerically certify a continuum spectrum.

## References

1. J. Brisson, B. Colbois, A. Girouard and K. Gittins, [Upper bounds for the Steklov eigenvalues of warped products](https://arxiv.org/pdf/2512.15416#page=4), Remark 1.5 and Section 3.2.
2. J. Brisson, B. Colbois, A. Girouard, K. Gittins and J. Lagacé-Taylor, [Sharp upper bounds for Steklov eigenvalues on warped products](https://arxiv.org/html/2610.13738v1), Sections 1.1–1.2 and [4.3](https://arxiv.org/html/2610.13738v1#S4.SS3). This paper supersedes [1].
3. N. Aronszajn, [A unique continuation theorem for solutions of elliptic partial differential equations or inequalities of second order](https://sites.math.washington.edu/~blwilson/Nodal/Aronszajn.pdf), 1957, pp. 235–236.

## Changes

Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.

Version 1 (2026-12-27). Corrections to the draft after review.

* Section 1 now gives the total dimension hypothesis $`d+n\ge3`$ of [2, Theorem 1.2]. For $`n=1`$ this requires $`d\ge2`$. Section 2 proves the surface case directly, and Section 4.1 computes its interval spectrum.
* The cutoff check now integrates the potential over the shell with its width $`a`$. The earlier calculation used unit width in that term. Of the 324 control decisions, 56 change. Section 6 and the README specify the shell volume used for gradient energy. All 324 main comparisons pass. The doubled-width control fails in 88 cases (78 at $`a=1/5`$, 10 at $`a=2`$), up from 60. We regenerated the saved output and checksums.
* The proofs now detail the trace conditions, plateau loss, interval ordering, strip estimates and compactness argument. The local estimate, collapse examples, sharp exponents and fixed-ceiling stability conclusion retain their stated ranges.
