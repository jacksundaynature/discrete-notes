# Uniform exponential moments for height times width divided by tree size

AMR-2026-392 · 2026-12-27 · Version 1

> **Status.** AMR-2026-392, version 1. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) gave a partial solution for AMR-2026-392. OpenAI Codex then checked and revised the argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. The exponential moment proof is analytic. The explicit bounds on the supremum are computer-assisted. Nothing in Lean. A separate OpenAI Codex session ([ANS-3202](../../reviews/ANS-3202-codex-review-AMR-2026-392.md)), the same kind of system as the author of the verified draft, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the limiting argument and independently reproduced the rational bounds for the binary limit and the universal upper bound. No further proof repair was required. The publication edits received no further referee review. Donderwinkel and Khanfir [1, Theorem 1.1] condition on size. [Addario-Berry, Theorem 1.1](https://arxiv.org/pdf/1703.10652#page=1) and [Addario-Berry, Devroye and Janson, Theorems 1.1–1.2](https://arxiv.org/pdf/1011.4121#page=3) give bounds with law-dependent constants. Janson [2, §4] gives the change of weights. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

For every offspring distribution, the height times the width divided by the size of an unconditioned Bienaymé tree, set to zero on infinite trees, has a uniformly bounded exponential moment at every rate below $`1/4`$. This answers the finiteness part of Donderwinkel and Khanfir's problem (1) [1, §1.3, p. 5]. A change of offspring distribution absorbs the denominator and makes large widths rare. A family with long unary paths gives a lower bound via a simple random walk. With rational computation we obtain $`1.57626<S<3.02536`$. The exact supremum and its attainment remain open here.

## 1. Question and results

Start with one root. Each vertex independently has an offspring count with law $`\mu`$ on $`\{0,1,\ldots\}`$. Order siblings by birth index. Write $`Z_h`$ for the number of vertices at distance $`h`$ from the root, so $`Z_0=1`$. Set $`N=\sum_{h\ge0}Z_h`$. On finite trees let $`H=\max\{h:Z_h>0\}`$ and $`W=\max_{h\ge0}Z_h`$. Thus a singleton has height zero and width one. Put $`Y=HW/N`$ on finite trees and $`Y=0`$ otherwise. The question in [1] concerns

```math
F(\mu)=\mathbb E_\mu Y,\qquad S=\sup_\mu F(\mu).
```

It asks whether $`S`$ is finite, what its value is, and whether and by which laws it is achieved. Theorem 1.1 of [1] conditions on size and gives a tail bound on the scale $`n\log n`$ with exponent $`2/13`$. Its integral over the full positive axis diverges. Here we use the unconditioned law throughout.

**Theorem 1 (proved).** For every $`\mu`$ and every positive integer $`p`$,

```math
F(\mu)\le C=\sum_{k\ge1}\frac{2-1/k+\log k}{k^2},\qquad
\mathbb E_\mu Y^p\le p!\,p\,4^p\sum_{k\ge1} k^{-3/2}.
```

In particular the exponential moments are uniformly bounded for $`0\le t<1/4`$ by summing the series for $`\exp(tY)`$. Theorem 2 gives a family of limits bounded above by $`S`$. Section 4 gives a positive series for one such limit $`B`$. The computer-assisted inequalities in Section 5 give

```math
1.57626 < B < 1.57710,\qquad B\le S\le C<3.02536.
```

## 2. The upper bound

If $`\mu(0)=0`$, the tree is infinite almost surely. Otherwise let $`\phi(x)=\sum_i\mu(i)x^i`$ and let $`q`$ be the extinction probability. Iterating $`\phi`$ from zero gives the probabilities of extinction by successive generations, so $`q`$ is its least fixed point and $`q\ge\mu(0)>0`$. Every generation is finite almost surely, hence extinction is equivalent to finite size.

For $`0<x<q`$ define

```math
s=\frac{x}{\phi(x)},\qquad \mu_x(i)=\frac{\mu(i)x^i}{\phi(x)},\qquad
b=b(x)=s\phi'(x),\qquad d=1-b.
```

Here $`\phi(x)>x`$ and convexity gives $`\phi'(x)\le(q-\phi(x))/(q-x)<1`$. Thus $`b<1`$ is the tilted mean and the tilted tree dies out since $`\mathbb E_x Z_h=b^h`$. The variable $`s`$ increases from zero to one with $`ds/s=d\,dx/x`$. On a finite tree of size $`n`$ the sum of the outdegrees is $`n-1`$, so its tilted probability equals its original probability times $`s^n/x`$. This is the equivalent-weight transformation of [2, §4].

For every nonnegative functional $`A`$ on finite trees, with the left side understood as a sum over finite trees, Tonelli's theorem gives

```math
\mathbb E_\mu[A/N^p\,; N<\infty]
=\int_0^q d(x)\,\frac{(-\log s)^{p-1}}{(p-1)!}\,\mathbb E_x A\,dx.
```

Indeed integrating $`s^n(-\log s)^{p-1}/(p-1)!`$ against $`ds/s`$ gives $`n^{-p}`$ by substitution and repeated integration by parts. All differentiations are in the open interval, even for infinite original mean. Here and below the semicolon in an expectation restricts the integral to the indicated event.

**Width under the tilt.** For $`k\ge1`$ let $`\sigma`$ be the first generation with at least $`k`$ vertices. On $`\{\sigma=h\}`$ expose only the offspring counts at depths strictly less than $`h`$. If these comprise $`a`$ vertices and $`Z_h=z`$, their total offspring count is $`a+z-1`$. Compare with the law $`\mu_q(i)=\mu(i)q^{i-1}`$, whose mean is at most one by convexity and the left derivative at $`q`$. Under this law the generation sizes are a nonnegative supermartingale. Stopping at $`\sigma\wedge n`$ and taking $`n\to\infty`$ gives hit probability at most $`1/k`$.

The probability under $`\mu_x`$ divided by that under $`\mu_q`$ for a positive-probability prefix is $`s^a(x/q)^{z-1}`$. Summing over the disjoint first-hit prefixes gives

```math
\mathbb P_x(W\ge k)\le u_k(x)=\frac{(x/q)^{k-1}}{k}.
```

**Joint tail.** Write $`u=u_k(x)`$. For $`t\ge0`$, survival to generation $`\lfloor t\rfloor+1`$ and the width estimate give

```math
\mathbb P_x(H>t,W\ge k)\le\min(u,b^{\lfloor t\rfloor+1})\le\min(u,e^{-dt}).
```

Integration, splitting at $`\log(1/u)/d`$, gives $`d\,\mathbb E_x[H;W\ge k]\le u(1+\log(1/u))`$. Take $`p=1`$ and $`A=H\mathbf1_{\{W\ge k\}}`$ in the integral identity. Substitution $`y=x/q`$ gives

```math
\mathbb E_\mu[Y/W;N<\infty,W\ge k]\le
q\int_0^1 \frac{y^{k-1}}{k}
(1+\log k+(k-1)\log(1/y))\,dy
=q\frac{2-1/k+\log k}{k^2}.
```

Summing over $`k`$ proves the first assertion.

**Higher moments.** The derivative of $`b`$ with respect to $`\log x`$ is the offspring variance under $`\mu_x`$, by differentiating the series. Hence

```math
-\log s=\int_x^q d(v)\,dv/v\le d(x)\log(q/x).
```

Bounding the minimum in the joint tail by the geometric mean and integrating against $`p t^{p-1}\,dt`$ gives $`\mathbb E_x[H^p;W\ge k]\le \sqrt u\,p!(2/d)^p`$. Inserting this in the identity yields

```math
\mathbb E_\mu[(H/N)^p; N<\infty,W\ge k]
\le \frac{q\,2^p p!}{\sqrt k}
\int_0^1 y^{(k-1)/2}\frac{(\log(1/y))^{p-1}}{(p-1)!}\,dy
=\frac{q\,p!4^p}{\sqrt k\,(k+1)^p}.
```

Multiply by $`k^p-(k-1)^p\le p k^{p-1}`$ and sum. This proves Theorem 1.

## 3. A family of limits

**Theorem 2 (proved).** Suppose $`\nu(0)>0`$, $`\nu(1)=0`$ and $`\nu`$ has mean at most one. Define $`\mu_\epsilon=(1-\epsilon)\delta_1+\epsilon\nu`$ for $`0<\epsilon<1`$. Let $`S_0=1`$, with independent steps distributed as $`\xi-1`$ for $`\xi\sim\nu`$, stopped on first reaching zero at $`L`$. Write $`M=\max_{j<L}S_j`$. Then

```math
\lim_{\epsilon\downarrow0}F(\mu_\epsilon)
=\mathbb E\left[\frac M L\sum_{j=0}^{L-1}\frac1{S_j}\right]\le S.
```

**Proof.** The $`\nu`$-tree is finite almost surely since its generating function is strictly above the diagonal below one by convexity and the mean bound. This also holds for $`\nu=\delta_0`$. Replace each vertex by a chain of $`G_v`$ vertices, attaching its children at the end, with

```math
G_v=\left\lceil E_v/(-\log(1-\epsilon))\right\rceil
```

for independent mean-one exponential variables independent of the tree. Each chain has a geometric length on the positive integers with parameter $`\epsilon`$. Sampling successive unary outcomes until the first draw from $`\nu`$ gives exactly this construction.

Give each original vertex lifetime $`E_v`$, starting the root at zero and its descendants at their parents' deaths. Let $`Z(t)`$ count live vertices with birth included and death excluded. Write $`D`$ for the last death, $`V`$ for the maximum live count and $`A`$ for total lifetime. On a fixed finite tree all death times are distinct almost surely by continuity and independence. Birth times of siblings can coincide. In the stretched tree, each chain occupies the half-open interval from its starting depth to the next depth after its last vertex. Its endpoints scaled by $`\epsilon`$ converge to the continuous endpoints since $`\epsilon G_v\to E_v`$. Finitely many distinct deaths thus keep their order eventually. At integer depths the count changes by the same ordered replacements as in continuous time, so $`W=V`$ eventually. Also $`\epsilon(H+1)\to D`$ and $`\epsilon N\to A`$. Theorem 1 with $`p=2`$ gives uniform integrability, so expectations converge to $`\mathbb E[DV/A]`$.

With $`s`$ live vertices the first death has rate $`s`$. The remaining lifetimes restart independently by memorylessness and the offspring revealed at that death has law $`\nu`$. Consequently the successive counts are the stated walk and, conditional on the whole walk, the waiting times are $`U_j/S_j`$ with independent mean-one exponentials $`U_j`$. Thus $`V=M`$, $`D=\sum U_j/S_j`$ and $`A=\sum U_j`$. By exchangeability each $`U_j/A`$ has conditional mean $`1/L`$, proving the formula.

## 4. A positive series for the binary law

Take $`\nu=(\delta_0+\delta_2)/2`$ and call the limit $`B`$. The walk is simple symmetric. For $`0<x<1`$ put $`s=2x/(1+x^2)`$. Starting at $`j`$ with $`1\le j<k`$, the discounted probability of reaching zero before $`k`$ is

```math
f_j=\mathbb E_j[s^L;M<k]=\frac{x^j-x^{2k-j}}{1-x^{2k}}.
```

It has boundary values one at zero and zero at $`k`$, and solves $`f_j=s(f_{j-1}+f_{j+1})/2`$. Uniqueness follows by taking the maximum absolute difference of two solutions since $`s<1`$. Letting $`k\to\infty`$ gives $`x^j`$ without the upper boundary.

Let $`C_j`$ count visits to $`j`$ before absorption, including the starting position when applicable. The expected discounted number of visits from one before hitting either boundary equals $`2f_j/s`$. Indeed, reverse each path from one to $`j`$ in the interior and append a step from one to zero. The extra step multiplies its discounted weight by $`s/2`$. The continuation from the visit must also reach zero before hitting $`k`$. Hence

```math
\mathbb E_1[s^L C_j;M<k]=(2/s) f_j^2,\qquad
\mathbb E_1[s^L C_j]=(2/s)x^{2j}.
```

Expand $`M=\sum_{k\ge1}\mathbf1_{\{M\ge k\}}`$ and integrate with $`ds/s`$ to divide by $`L`$. All path weights are nonnegative. The terms with $`k\le j`$ sum over $`k`$ to cancel $`1/j`$. They contribute exactly one since $`\sum_j C_j=L`$. For $`j<k`$ put $`a=x^{2k}`$, $`b=x^{2j}`$. The remaining difference inside the factor $`2/s`$ is

```math
x^{2j}-f_j^2=\frac{a(1-b)}{1-a}
\left(1+\frac{1-a/b}{1-a}\right)
=\sum_{r\ge1} x^{2kr}(1-x^{2j})[1+r(1-x^{2(k-j)})].
```

Since $`2\,ds/s^2=(1-x^2)\,dx/x^2`$, put $`D_n=2/(4n^2-1)=\int_0^1 x^{2n-2}(1-x^2)\,dx`$. Tonelli gives

```math
B=1+\sum_{k\ge2}\sum_{r\ge1}\sum_{j=1}^{k-1}
\frac{(1+r)(D_n-D_{n+j})-r(D_{n+k-j}-D_{n+k})}{j},
\qquad n=kr.
```

**Tail.** Retain $`kr\le K`$. Write $`c=1+1/(2K+1)`$. For $`t\ge n>K`$, the identity $`D_t=\tfrac12\int_{-1/2}^{1/2}(t+v)^{-2}\,dv`$ gives $`0\le-D'_t\le c^3/n^3`$ and $`0\le D''_t\le 3c^4/n^4`$. The summand is a first difference divided by $`j`$ plus $`r/j`$ times a mixed second difference over lengths $`j,k-j`$. Integrating the derivative bounds and summing over $`j`$ gives at most

```math
\frac{k-1}{n^3}\left(c^3+\frac32 c^4\right).
```

For fixed $`r`$, use $`(k-1)/k^3\le 1/(k(k+1))`$ and telescope to get $`\sum_{k>K/r,\ k\ge2}(k-1)/k^3\le 1/(\lfloor K/r\rfloor+1)\le r/K`$. Using $`\sum r^{-2}\le\sum_{r=1}^5r^{-2}+1/5<5/3`$, the omitted contribution is at most $`5(c^3+3c^4/2)/(3K)`$.

## 5. Computation and verification

**Computer-assisted bounds.** [bounds.py](programs/bounds.py) uses integers and rational arithmetic. For $`C`$ it sums through $`m=4096`$, using the decreasing majorant $`(2+\log x)/x^2`$ to bound the remaining sum by $`(3+\log m)/m`$. Write $`k=2^a z`$ with $`1\le z<2`$. For $`z`$ and for 2 it bounds the logarithm from above using $`t=(z-1)/(z+1)`$ and

```math
2\sum_{i=0}^{12}\frac{t^{2i+1}}{2i+1}+\frac{2t^{27}}{27(1-t^2)}.
```

This follows by integrating the geometric series for $`2/(1-t^2)`$. Each upper summand is rounded up to the next multiple of $`10^{-16}`$.

For $`B`$ the cutoff is $`K=5000`$. Scale by $`10^{20}`$ and round each scaled $`D_i`$ down. For the numerator of a summand subtract another $`1+2r`$, the sum of its positive coefficients, then divide by $`j`$ rounding down. The total loss per triple in scaled units is at most $`3+4r`$, since the sum of the absolute negative coefficients is $`1+2r`$ and division loses less than one extra unit. Adding this allowance and the analytic tail gives the upper endpoint. See [saved bounds](output/bounds.txt).

**Independent finite checks.** [checks.py](programs/checks.py) computes first-hit probabilities by convolving offspring laws for each living population below the threshold. It checks 840 combinations of five laws (including a supercritical starting law), three tilt ratios, levels 2 through 8 and horizons 1 through 8. It checks finite-tree likelihoods on stars and enumerates all 626 stopped walks through length 15. For each odd cutoff it compares with a recursion tracking the current state and maximum, storing counts and sums of reciprocal population sizes scaled by a common multiple. For each completed path it credits the excess over one, since $`M/S_j\ge1`$. The same recursion through length 151 with baseline one on the tail gives a number strictly between $`1.45400402147072`$ and $`1.45400402147073`$. It also checks the killed walk formula by expanding $`x\mathbb E_1[s^L C_j;M<k]`$ through degree 15 for $`2\le k\le8`$ and every interior $`j`$. Four controls reject an event-spacing shortcut, a missing boundary restriction on the continuation, an upward-rounded lower bound and an extra factor of $`x`$ in the width estimate. In the spacing control, at mesh $`1/10`$, all consecutive continuous deaths are more than one mesh apart. Two distinct deaths round to the same depth because their ancestral lines contain different numbers of lifetimes. The width falls from four to three. For the last control the binary law at $`x=1/2`$ gives two children at the root with probability $`1/5>1/8`$. See [saved checks](output/checks.txt).

## 6. Sources and scope

1. S. Donderwinkel and R. Khanfir, [Tight universal bounds on the height times the width of random trees](https://arxiv.org/pdf/2501.00458v1), pp. 1, 5–6, §1.3 (1) and Definition 2.1. [Journal record](https://doi.org/10.1007/s00440-025-01462-w).
2. S. Janson, [Simply generated trees, conditioned Galton–Watson trees, random allocations and condensation](https://arxiv.org/pdf/1112.0510), §4, especially (4.1)–(4.6).

On 29 December 2026 JST we searched by arXiv identifier, author names and combinations of “unconditioned”, “height”, “width”, “supremum”, “exponential” and “Galton–Watson” on the web and in arXiv results. We checked the arXiv version record, the journal landing page, an OpenAlex citation list, GitHub issue and pull request search results for the source identifier, and available indexes for [TrureTuring](https://github.com/the-omega-institute/trureturing), [Conjecture Lab](https://github.com/RyGuy108/conjecture-lab), [Left to Solve](https://github.com/lefttosolve2/open-math-agents) and the [Luminary probability archive](https://research.luminaryoddities.org/list/math/probability). We found no matching resolution. These checks cover selected records, repository paths and summaries. For the archive we searched the titles and abstracts listed under Probability (120 entries). The first repository’s development tree listing was truncated. A live archive query was unavailable, so the probability listing was searched from a saved copy. We did not read the full journal version, every citing work, every repository file or all archive papers. The search cannot establish priority.

The source definitions and question were checked against the preprint. The bounds above use newly written programs. The earlier program directory was unavailable for comparison. The simulation grids, other offspring grids and extrapolations were not independently reproduced. Whether the binary limit equals the supremum and whether any law attains the supremum remain open here.

## Changes

Version 1, 2026-12-27. Initial report on finiteness, exponential moments and the binary lower bound.
