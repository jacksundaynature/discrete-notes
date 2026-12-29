# Lebesgue constants for three random Leja rules

2026-12-27 (version 1)

> **Status.** AMR-2026-360, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) ([ANS-3021](../../reviews/ANS-3021-codex-review-AMR-2026-360.md)) reviewed an earlier draft and returned WRONG. A separate OpenAI Codex session, the same kind of system as the author, checked the sources and overlap with earlier work and reviewed the repairs. The referee found an extra distance factor in the tail integral. The overlap reviewer verified the corrected pair integral, proposal budgets and quadrature reduction. The full revision and the added attributions received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

On $`[-1,1]`$ with uniform probability, let $`\Lambda_n`$ be the Lebesgue constant of the first $`n`$ interpolation nodes. For the independent Metropolis–Hastings approximation (MH) and the random mesh rule (RM), assume $`N_j\ge c_0 j^2\log(j+1)`$ eventually for some $`c_0>0`$. For each $`p>1`$ there is a deterministic $`A_p`$ such that for exact random Leja sampling, MH and RM,

```math
\Pr\{\Lambda_n>\exp(A_p\log^2 n)\}=O(n^{-p}).
```

Thus $`\log\Lambda_n=O(\log^2 n)`$ almost surely for all three rules. For RM we also prove $`\Lambda_n=O_\omega(n^D)`$ almost surely with deterministic exponent. Almost-sure polynomial growth for exact sampling and MH remains unresolved here.

For general planar compact sets with polynomial integral and derivative bounds, Theorem 2 gives $`\log\Lambda_n=O(\sqrt n\log n)`$ almost surely under its sampling budgets, improving to $`O(\log^2 n)`$ on lines and circles. On the interval with $`N_j=j^3`$, for each prescribed rate we construct an atomless full-support probability satisfying the mesh assumptions of [1] for which the Lebesgue constants eventually exceed that rate almost surely. This contradicts the growth conclusions of Theorem 4.1 and Proposition 4.1 of [1].

For each fixed $`n\ge2`$ on the uniform interval with first node zero, we give a positive finite integral $`C_n`$ such that $`\Pr(\Lambda_n>t)\sim4C_n/t^2`$ for exact draws and for MH with $`N_j\ge j+1`$ at every preceding stage. In particular the second moment is infinite.

## 1. Question and conventions

In [1, §1.4, p. 7] Pouchol asks for general bounds on the Lebesgue constants of the three sequences defined below. The numerical discussion in [1, §5] motivates the question of almost-sure polynomial growth for MH and RM.

Let $`K\subset\mathbb C`$ be infinite and compact, and $`\mu=\sigma/\sigma(K)`$ for a finite nonzero atomless Borel measure of full support. Write $`\|\cdot\|`$ for the supremum norm on $`K`$. Following [1, p. 4], for distinct nodes $`Z_0,\ldots,Z_{n-1}`$ in $`K`$ put

```math
\pi_j(z)=\prod_{k<j}(z-Z_k),\qquad
\ell_{i,n}(z)=\prod_{0\le k<n,\ k\ne i}\frac{z-Z_k}{Z_i-Z_k},
\qquad M_n=\max_{i<n}\|\ell_{i,n}\|,\qquad
\Lambda_n=\left\|\sum_{i<n}|\ell_{i,n}|\right\|.
```

Thus $`M_n\le\Lambda_n\le nM_n`$. Start with any $`K`$-valued $`Z_0`$ unless specified. At step $`j\ge1`$ condition on the nodes already chosen, put $`w=|\pi_j|/\|\pi_j\|`$, $`m=\int w\,d\mu`$, and use fresh independent randomness.

- **Exact** [1, (2), Definition 2.1] draws from $`w\,d\mu/m`$.
- **MH** [1, (4), (11)] starts afresh with a draw from $`\mu`$ and makes $`N_j`$ transitions. From $`x`$ propose $`y\sim\mu`$ and accept with probability $`\min(1,w(y)/w(x))`$ using an independent uniform coin. At zero weight accept positive weight and reject zero weight.
- **RM** [1, (5), (12)] takes a maximizer of $`w`$ among $`N_j\ge1`$ independent draws from $`\mu`$. Break ties by first occurrence. Atomlessness ensures distinct nodes almost surely, even across steps. It need not prevent ties in weight, as on a circle about the initial node.

Budgets are deterministic integers. The ratio $`B_j=1/w(Z_j)`$ measures the loss against exact maximization, with $`B_0=1`$. Definition 1.1 of [1] requires $`B_j\le1/\tau_j`$ with $`0<\tau_j\le1`$ and $`\tau_j^{1/j}\to1`$ for pseudo-Leja points. Order $`\beta`$ means $`\tau_j\asymp j^{-\beta}`$.

## 2. What can go wrong with random meshes

**Theorem 1 (proved).** On $`[-1,1]`$ take $`Z_0=0`$ and $`N_j=j^3`$. For any prescribed sequence of finite numbers $`A_n\ge1`$, there is one atomless full-support probability for which almost surely $`M_n>A_n`$ for all sufficiently large $`n`$. This holds for every selection from the respective meshes.

**Proof.** Make the thresholds nondecreasing by running maxima. Enumerate the rationals in the interval without repetition as $`q_j`$, $`j\ge1`$. Use independent fair signs $`\epsilon_k`$ and an independent integer $`J`$ with $`\Pr(J=j)=2^{-j}`$. Take the law of

```math
X=\frac{Jq_J+\sum_{k\ge1}\epsilon_k b_k}{J+1},
\qquad b_k=\frac{16^{-k}}{4 A_{4^k}} .
```

The sum of magnitudes is at most $`1/60`$. Each first differing sign dominates the remaining tail since successive ratios are at most $`1/16`$. Thus each conditional law has no atoms. Every tail of the enumeration is dense and $`|X-q_J|\le2/(J+1)`$, giving full support. Each conditional support has length measure zero by covering it with $`2^h`$ intervals of length $`O(16^{-h})`$, so the law is singular.

For $`2^m\le n<2^{m+1}`$ the proposals through stage $`2^{m+1}-1`$ number less than $`2^{4m+4}`$. The probability any uses $`J>6m`$ is at most $`2^{4-2m}`$. By Borel–Cantelli, eventually all these draws have $`J\le6m`$. With $`h=\lfloor m/2\rfloor`$, the number of classes by index and first $`h`$ signs is at most $`6m\,2^h<2^m-1`$ eventually. Two selected nodes among $`Z_1,\ldots,Z_{n-1}`$ then share a class. Their distance is bounded by

```math
2\sum_{k>h}b_k\le\frac{32}{15}b_{h+1}
=\frac{8}{15\,(4^{h+1})^2 A_{4^{h+1}}}
<\frac{1}{(n-1)^2 A_n},
```

since $`n<4^{h+1}`$. At these nodes one cardinal takes values 1 and 0. The interval Markov inequality bounds its derivative by $`(n-1)^2 M_n`$, proving the claim. For complex polynomials the real Markov inequality applies after taking the real part with a phase chosen at a derivative maximizer. ∎

**Comparison with [1].** The interval is nonpolar (H1). Full support gives equality of continuous sup and essential sup (H2). The derivative bound gives (H4) with $`r_m=2`$, and (H5) is atomlessness. In Definition 4.1 a cover by closed balls may omit a null set. Even ordinary covers use $`O(\delta^{-1})`$ balls for small radii, giving (H6) with $`r_c=1`$. Thus $`3>r_m r_c`$. Theorem 4.1 and Proposition 4.1 (pp. 16–17) omit the polynomial integral bound (H3). Taking $`A_n=e^{n^2}`$ contradicts both conclusions.

In Lemma 4.2 (p. 15), $`s\mapsto e^{-Ns}`$ is convex, so Jensen gives $`\sum e^{-Ns_i}\ge p e^{-N\sum s_i/p}`$ for the $`p`$ ball masses, reversing the needed inequality. The lemma itself fails. On the same interval take probability density proportional to $`e^{-1/(1-x)}`$ for $`x<1`$, choose radius $`j^{-3}`$, at most $`3j^3`$ centers and $`j^4`$ samples. The asserted success probability tends to one. Yet the probability of any sample in $`[1-2/j,1]`$ is $`O(j^4e^{-j/2})`$. Else the polynomial $`((1+x)/2)^j`$ has sample maximum at most $`e^{-1}`$, whereas the lemma's norm multiplier $`1/(2-e^{2/j})`$ tends to one.

A lower ball mass $`\mu(B(x,\delta))\ge c\delta^s`$ repairs the sampling step with failure at most $`p e^{-cN\delta^s}`$ by a union bound. Section 3 also gives a repair using polynomial norms directly.

## 3. Growth estimates

**Theorem 2 (proved).** Assume, for degree at most $`j\ge1`$,

```math
\|P\|\le L_j\int|P|\,d\mu,\qquad
\|P'\|\le H_j\|P\|,\qquad
1\le L_j\le C j^r,\quad 1\le H_j\le C j^s .
```

These are the inequalities in (H2)–(H4) after normalization and enlargement of constants. Use $`N_j\ge c L_j\log(j+1)`$ for MH and $`N_j\ge 2c L_j\log(j+1)`$ for RM eventually, with $`c>1`$. For all three rules almost surely

```math
\log\Lambda_n=
\begin{cases}
O(\log^2 n) & K\text{ contained in a line or a circle},\\
O(\sqrt n\log n) & \text{general }K .
\end{cases}
```

For RM on a line or circle, $`\Lambda_n=O_\omega(n^D)`$ with deterministic $`D`$ if, eventually for every nonzero polynomial of degree at most $`j`$,

```math
\mu\{|P|\ge\eta\|P\|\}\ge q_j,\qquad N_jq_j\ge c\log(j+1)
```

for some fixed $`0<\eta<1`$. This last condition can replace the RM budget above. It holds with $`\eta=1/2`$ for sufficiently large constant times $`j^r\log^{r+1}(j+1)`$ draws. The integral bound applied to $`P^k`$ gives mass at least $`1/L_{kj}-2^{-k}`$ at half height for $`k=\lceil(r+2)\log_2(j+1)\rceil`$. Indeed $`2^{-k}\le(j+1)^{-r-2}`$ and $`1/L_{kj}\ge C^{-1}(kj)^{-r}`$, so the difference is eventually at least a positive constant times $`j^{-r}\log^{-r}(j+1)`$.

For exact sampling and every $`p>1`$, the displayed log bounds with suitable deterministic constants fail with probability $`C_p n^{-p}`$ or less at size $`n`$. **On the uniform interval** $`[-1,1]`$ the same probability conclusion holds for MH and RM whenever $`N_j\ge c_0 j^2\log(j+1)`$ eventually for any $`c_0>0`$. For RM there, almost-sure polynomial growth holds at this same budget. In particular these interval conclusions apply at all the power budgets $`N_j\asymp j^\alpha`$, $`\alpha>2`$, in [1].

### 3.1. From sampling to product quality

All probabilities in this step are conditional on the past. We have $`m\ge1/L_j`$. Exact sampling gives $`\Pr(B_j>u)\le L_j/u`$ by integrating the density. MH has the same bound plus $`e^{-N_j/L_j}`$. Indeed each transition dominates $`w(y)\mu(dy)`$ and preserves the exact distribution by symmetry of the accepted stationary flow. With probability $`m`$ one may therefore refresh from stationarity at each transition. The chance of no refresh is $`(1-m)^{N_j}`$. For RM, $`\mu\{w\ge m/2\}\ge m/2`$ by integration, so $`\Pr(B_j>2L_j)\le e^{-N_j/(2L_j)}`$. Missing the level $`\eta`$ costs at most $`e^{-N_jq_j}`$.

Borel–Cantelli gives $`B_j\le C_\omega j^{r+2}`$ simultaneously for all $`j\ge1`$, or $`B_j\le C_\omega`$ for RM under the level condition. For exact draws the union bound over $`j<n`$ at $`u=C n^{r+p+1}`$ costs at most $`n^{-p}`$. On the uniform interval Markov's inequality gives $`H_j=j^2`$ and half height on a set of mass at least $`1/(4j^2)`$ by looking within $`1/(2j^2)`$ of a maximizer. Hence $`L_j=8j^2`$ works.

### 3.2. A whole-prefix probability estimate on the uniform interval

Let $`0<b<1`$, $`s_b=\mu\{w<b\}`$. For any configuration of previous nodes,

```math
s_b\le 2j b^{1/j},\qquad
1-s_b\ge c_1\min\{1,\log^2(1/b)/j^2\}
```

with an absolute $`c_1>0`$. The first bound follows from $`\|\pi_j\|\le2^j`$ and a union of intervals about its roots. For the second, choose the longer side of a maximizer as $`[0,d]`$, in translated and possibly reflected coordinates, $`d\ge1`$. Let $`E=\{w\le b\}`$ there have length $`l`$, and put $`h=d-l`$. If $`l<d/2`$ the claim follows directly. Otherwise choose points of $`E`$ at cumulative lengths $`u_k=l(1-\cos(k\pi/j))/2`$, $`0\le k\le j`$, using the extreme points at the ends. The points are at most $`h+u_k`$ and pairwise gaps are at least the corresponding gaps in $`u_k`$. Thus the absolute interpolation coefficients at zero are bounded by those for the $`u_k`$ evaluated at $`-h`$. Their latter absolute sum is $`T_j(1+2h/l)`$, since the signs alternate and the Chebyshev polynomial $`T_j(\cos x)=\cos(jx)`$ takes alternating signs at the rescaled nodes. Consequently

```math
1\le b\,T_j(1+2h/l)\le b\,\exp(2j\sqrt{h/l}),
```

using $`\cosh x\ge1+x^2/2`$. The missing length $`h`$ has probability $`h/2`$, proving the bound. Taking a sufficiently small fixed $`b`$ so that $`c_0 c_1\log^2(1/b)>1`$ proves the RM level condition eventually.

Fix $`p>1`$. At stage $`j<n`$ use $`b=n^{-A}`$. For RM consider all draws. For MH consider the last $`k=\min(N_j,\lceil 8(p+3)j^2\log n\rceil)`$ proposals. If any has weight at least $`b`$, the state immediately afterwards has weight at least $`b`$. From the first such hit, reaching weight below $`a<b`$ by the end has probability at most $`k a/b`$. To see this, at a fixed state of weight at least $`b`$, the accepted measure is bounded above by $`w\,d\mu/b`$, an invariant finite measure. After any number of transitions the law is bounded by the original point mass plus the number of transitions times this measure, by induction. Condition on the first hit and its state. This proves the bound without assumptions on the state before the block.

For sufficiently large $`j`$ the number of proposals used is at least $`c_2 j^2\log(j+1)`$ with $`c_2>0`$ independent of $`n`$. If $`A\log n\le j`$, the second level-set estimate gives miss probability at most $`\exp(-c_1 c_2 A^2\log^2 n\log(j+1))`$. If $`j<A\log n\le 2j\log(2j)`$, it gives at most $`\exp(-c_1 c_2 j^2\log(j+1))`$, which is at most $`n^{-p-2}`$ for sufficiently large $`A`$. Otherwise the first estimate gives a miss probability at most $`n^{-A/(2j)}`$ raised to the number of draws. Thus one choice of $`A`$ works uniformly, increasing it for the finitely many initial stages by the first estimate. At any initial MH step with zero transitions use its starting draw. In the middle regime use $`j^2\log(j+1)\ge j\log(2j)\ge (A/2)\log n`$. In the last regime the exponent gains at least $`c_2 A j\log(j+1)/2`$ for large stages. With $`a=n^{-2A}`$, the probabilities of dropping below $`a`$ after a hit sum to $`O(n^{3-A}\log n)`$ because $`k=O(j^2\log n)`$. Taking $`A>p+6`$ and summing over the prefix proves

```math
\Pr\left\{\max_{j<n}B_j>n^{2A}\right\}=O(n^{-p}).
```

This argument concerns the entire prefix. Summing a mixing error from step one would leave a positive constant.

## 4. Deterministic conversion to Lebesgue constants

Scale to diameter one. Ratios and cardinals are invariant under similarities. Put $`H=\max(1,H_1,\ldots,H_n)`$ in the scaled coordinates and $`B=\max_{j<n} B_j`$. Taylor expansion with the derivative inequality iterated gives

```math
|P(z)-P(x)|\le\|P\|(e^{H|z-x|}-1),\qquad x,z\in K,\quad \deg P\le n.
```

Use this for each product at a previous root and its selected node. The minimum distance $`\delta`$ satisfies $`\delta\ge \log(1+1/B)/H\ge1/(2HB)`$.

### 4.1. Lines and circles

We adapt the comparison of two test points in [2, 3].

For a common quality parameter $`\tau`$, the real-line comparison is due to Andrievskii and Nazarov [2, Lemma 2]. A Möbius transfer to arbitrary subsets of a circle is given in [4, Proposition 5.2 and Theorem B]. Taking $`\tau=1/B`$ for a finite prefix and using the separation estimate above already gives the stated order on a fixed line or circle. We give a direct proof that charges the individual factors $`B_j`$ only when used. This also controls a finite collection of exceptional early losses without making the polynomial exponent depend on them.

Put $`R=2n/\delta`$ for $`n\ge2`$. We prove

```math
\log M_n\le C(1+\log B)\log(4R).
```

Translate a target node $`Z_i`$ to zero. At $`|z|<1/R`$ the cardinal modulus is at most $`(1+1/(2n))^{n-1}`$. Otherwise start at $`X=z`$ and process $`y=Z_j`$ backwards for $`j=n-1,\ldots,i+1`$. Write $`Q_j(X)=|\pi_j(X)|/|\pi'_j(0)|`$ for $`j>i`$. Then

```math
Q_{j+1}(X)=|1-X/y|Q_j(X),\qquad Q_j(X)\le B_j Q_j(y).
```

At each step pay $`\log|1-X/y|`$ and either keep $`X`$ or switch to $`y`$ for an additional $`\log B_j`$. Since $`Q_{i+1}(X)\le |X|B_i`$ and $`Q_n(z)=|z|\,|\ell_{i,n}(z)|`$, add at most $`\log R+\log B_i`$ at the end. Every path gives an upper bound, so we may average paths. Test points equal to other nodes require no estimate.

After inversion and rotation, $`1/X`$ and $`1/y`$ up to a common unit factor are $`u+ic,v+ic`$ on one straight line, since the original line or circle passes through zero. Their moduli lie in $`[1,R]`$. The geometric cost is $`\log(|u-v|/\sqrt{u^2+c^2})`$. Give zero the positive sign. Use effective magnitude $`\max(1/4,|u|)`$ for each stored coordinate, always a lower bound for its modulus in the inverted plane.

First keep the initial state while both coordinates have magnitude below $`1/4`$. Those costs are nonpositive. If an arrival of magnitude at least one quarter occurs switch to it for geometric cost at most $`\log(2R)`$. From a single state of magnitude $`b\ge1/4`$, keep like-sign arrivals up to $`6b/5`$, and switch to larger ones for geometric cost at most $`\log(|v|/b)`$. At the first opposite arrival pay at most $`\log(1+4R)`$ and start the two-state rule below, randomizing between retaining and switching.

Represent each sign by one actual state with effective magnitudes $`a`$ (negative) and $`b`$ (positive), with probabilities $`a/(a+b),b/(a+b)`$. On a nonnegative arrival $`v`$ keep both states for $`0\le v\le6b/5`$. The negative state's cost is at most $`v/a`$. For a positive state with actual coordinate $`b`$, its cost is at most $`-v/b`$ by $`\log(1-x)\le-x`$ up to $`x=1`$ and $`\log(1/5)<-6/5`$ thereafter up to $`6/5`$. For an actual coordinate below $`1/4`$, we have $`b=1/4`$, so $`|u-v|\le 3/10`$ and the denominator is at least one. Thus $`\log(3/10)<-6/5`$ suffices. The weighted mean is nonpositive.

If $`v>6b/5`$, update the positive representative to $`v`$. The negative probability decreases, so retain part of its mass and switch all other mass to the arrival. The expected geometric cost is at most

```math
\frac a{a+b}\log(1+v/a)+\frac b{a+b}\log(v/b)
\le \log(v/b)+1 .
```

Indeed $`1+v/a\le(v/b)(1+b/a)`$. The same argument with signs exchanged applies to negative arrivals. Each side grows by factors exceeding $`6/5`$ from at least $`1/4`$ up to $`R`$, so there are $`O(\log(4R))`$ updates, with sum of log ratios at most $`2\log(4R)`$. The preliminary phase, initialization and terminal pivot cost $`O(\log(4R)+\log B)`$ in total. This proves the bound. If only finitely many $`B_j`$ exceed a constant, each such loss is paid at most once, giving a polynomial bound whenever separation is inverse polynomial with deterministic exponent.

### 4.2. General planar sets

For fixed $`\tau>0`$, [5, Theorem 3 and §3] gives $`\log\Lambda_n=O(\sqrt n\log n)`$ under a Hölder bound on the Green function. Its energy proof also accommodates polynomially small prefix quality by keeping the dependence on $`\log(1/\tau)`$ and the separation radius. Here we compare directly with a finite Fekete configuration and use the derivative bound to control both separation and the Fekete products.

We show $`\log\Lambda_n\le C\sqrt n\log(8nHB)`$. Let $`F`$ maximize the absolute Vandermonde product $`V`$ over $`K^n`$, and denote the given tuple by $`X`$. Expand the evaluation determinant in the monic basis $`\pi_0,\ldots,\pi_{n-1}`$. Then

```math
V(F)\le n!\prod_{j<n}\|\pi_j\|\le n!B^n V(X).
```

Put $`D_i=\prod_{k\ne i}|F_i-F_k|`$. By point replacement each Fekete cardinal has norm one. Thus the Fekete separation is at least $`(\log 2)/H`$. The derivative of cardinal $`k`$ at $`F_i`$ for $`i\ne k`$ has modulus $`D_i/(D_k|F_i-F_k|)`$, giving $`D_{\max}\le H D_{\min}`$.

Let $`\nu_z`$ be uniform probability on the circle of radius $`\rho=(16nHB)^{-1}`$ about $`z`$, and $`\mu_Y=\sum_i\nu_{Y_i}`$. Write $`I(\xi,\zeta)=\iint\log|u-v|\,d\xi(u)d\zeta(v)`$. For centers at distance $`d`$, the interaction is between $`\log\max(\rho,d)`$ and $`\log\max(2\rho,d)`$, with self-value $`\log\rho`$. Indeed the mean log modulus on a circle is the log of the greater of radius and center modulus, by averaging the power series of $`\log(1-z)`$ after scaling, or at equality by continuity in the integral (the log singularity is integrable). For the upper bound rotate both displacements together at fixed relative angle. For the lower bound average first in one variable and bound the truncated logarithm below both by $`\log\rho`$ and by the ordinary logarithm before the second average.

For $`z\in K`$,

```math
\log(\rho D_{\min}/n)\le I(\nu_z,\mu_F)\le\log D_{\max}.
```

For the upper bound remove the unique center within $`2\rho`$ if present, else any center. Its truncated factor is at most one and the others have product at most the removed index's $`D_i`$. For the lower bound some Fekete cardinal has modulus at least $`1/n`$ since they sum to one. Restore its omitted factor at size at least $`\rho`$.

On zero-mass real linear combinations of these circle measures $`-I`$ is positive semidefinite. Indeed

```math
-\log d=\frac12\int_0^\infty(e^{-td^2}-e^{-t})\,\frac{dt}{t}
```

by integrating the exponential derivative in the squared distance. On finite positive truncations the constant drops out and the Gaussian kernel is positive semidefinite by factoring out $`e^{-t|u|^2}e^{-t|v|^2}`$ and expanding $`e^{2t u\cdot v}`$ in real coordinates into products of matching monomials with positive coefficients. Truncated integrals are bounded in modulus by $`|\log d|`$ by constant sign, integrable by the circle identity and bounded positive part. Dominated convergence proves the assertion, hence Cauchy–Schwarz.

Within each tuple the circles are disjoint, giving $`I(\mu_Y,\mu_Y)=2\log V(Y)+n\log\rho`$. For $`\xi=\mu_X-\mu_F`$, use the cross bound and $`\prod D_i=V(F)^2`$ to get

```math
-I(\xi,\xi)\le2\log(V(F)/V(X))+2n\log(H/\rho)
\le C n\log(8nHB).
```

For $`x,z\in K`$, $`-I(\nu_z-\nu_x,\nu_z-\nu_x)\le2\log(2/\rho)`$. Cauchy–Schwarz and the range of the Fekete interaction give $`I(\nu_z-\nu_x,\mu_X)\le C\sqrt n\log(8nHB)`$. With $`x=X_i`$ this bounds $`\log|\ell_{i,n}(z)|`$ from above, since at $`x`$ the self-term is $`\log\rho`$ and all other terms are exact, while at $`z`$ the corresponding terms can only increase under truncation. Sum the cardinal bounds to conclude. Substitution of §3's quality and separation estimates now proves Theorem 2. ∎

## 5. The fixed-size tail on the uniform interval

**Theorem 3 (proved).** Take $`K=[-1,1]`$, $`Z_0=0`$, uniform probability and any fixed $`n\ge2`$. For exact sampling, or MH with fixed finite $`N_j\ge j+1`$ at each $`1\le j<n`$, there is a finite positive constant $`C_n`$ depending on the rule and budgets such that

```math
\lim_{t\to\infty}t^2\Pr(M_n>t)=C_n,\qquad
\lim_{t\to\infty}t^2\Pr(\Lambda_n>t)=4C_n.
```

For either variable the positive moments are finite exactly for orders below two.

### 5.1. Joint density including the collision limit

Use Lebesgue measure for the free coordinates with $`x_0=0`$. Write $`V(x)`$ for the absolute Vandermonde. The joint density has form $`W(x)V(x)`$ with $`W`$ continuous and strictly positive on the **closed** cube. Indeed for exact sampling

```math
W(x)=\prod_{j=1}^{n-1} I_j(x)^{-1},\qquad
I_j(x)=\int_{-1}^1\prod_{i<j}|u-x_i|\,du ,
```

by the conditional laws. Every integral is positive and continuous even at repeated roots.

For MH fix a step $`j`$. Let $`g_k`$ denote the density after $`k`$ transitions relative to $`\mu`$, with $`g_0=1`$. With $`v=w(y)>0`$,

```math
g_{k+1}(y)=g_k(y)R(v)+\int\min(1,v/w(x))g_k(x)\,d\mu(x),\qquad
R(v)=\int(1-w(x)/v)_+\,d\mu(x).
```

Choose $`1/(j+1)<\beta<1/j`$. Uniformly over root tuples, $`\int w^{-\beta}d\mu`$ is bounded by Hölder applied to the $`j`$ factors, since $`\sup_x\int |u-x|^{-j\beta}d\mu(u)<\infty`$ and $`\|\pi_j\|\le2^j`$. Thus $`R(v)\le C v^\beta`$. If $`g_k\le C_k w^\gamma`$, the incoming term is at most $`C_k v^d\int w^{\gamma-d}d\mu`$ for $`d=\min(1,\gamma+\beta)`$. Induction gives $`g_k\le C'_k w^{\min(1,k\beta)}`$. Each $`g_k`$ is jointly continuous in the tuple and the evaluation point away from zero weight by dominated convergence, since the limiting product has finitely many zeros. For $`k\ge j`$ the rejection term divided by $`v`$ tends uniformly to zero at zero weight. The incoming term divided by $`v`$ extends there with value

```math
\int g_k(x)/w(x)\,d\mu(x).
```

Indeed its integrand is at most $`C w^{\min(1,k\beta)-1}`$, uniformly bounded in some $`L^{1+\epsilon}`$ since $`1-j\beta<1/j`$. Truncation and dominated convergence therefore work also along varying histories. This proves continuity of $`g_{N_j}/w`$ across collisions, and it is at least one by the accepted term. Multiply the factors $`g_{N_j}(x_j)/(2w(x_j)\|\pi_j\|)`$ with their continuous extensions to obtain the MH weight $`W`$.

### 5.2. Localization at a pair

For $`0\le a<b<n`$, keep the coordinates other than $`x_b`$ and let $`x^{ab}`$ restore $`x_b`$ at $`x_a`$. Put $`S=\{0,\ldots,n-1\}\setminus\{a,b\}`$ and $`V_S=\prod_{i<j,\ i,j\in S}|x_j-x_i|`$. Empty products and zero-dimensional integrals of one equal one. The constant is

```math
C_n=\sum_{a<b}\int_{[-1,1]^{n-2}}
 W(x^{ab})V_S
 \left\|(u-x_a)\prod_{k\ne a,b}(u-x_k)\right\|^2
 \prod_{1\le k<n,\ k\ne b} dx_k .
```

Choose an index $`i`$ of maximal cardinal norm and a nearest neighbor $`l`$ of that index, with smallest-index tie breaks. Partition the integral by these **ordered** choices. Use coordinates

```math
h=x_l-x_i,\qquad y_k=x_k-x_i\quad(k\ne i,l),\qquad D=\prod_{k\ne i,l}|y_k|.
```

This map has absolute Jacobian one. If $`i\ne0`$ recover $`x_i`$ as minus the relative coordinate of node zero and translate all entries back. These are inverse integer linear maps. In these coordinates $`|h|\le |y_k|`$, so $`|y_k-h|\le2|y_k|`$. Boundedness of $`W`$ and the interval give

```math
W V\le C(n)|h|D^2,\qquad M_n\le 2^{n-1}/(|h|D).
```

For either tail above $`t`$, $`M_n>t/n`$. After $`h=v/t`$, the integrand including the factor $`t^2`$ is dominated by

```math
C(n)|v|D^2\,{\bf1}_{\{|v|D\le n2^{n-1}\}},\qquad y\in[-2,2]^{n-2}.
```

Its integral in $`v`$ is uniformly bounded. In particular the contribution from any $`|y_k|<\epsilon`$ is $`O_n(\epsilon)`$, uniformly in $`t`$.

For each unordered pair combine the two orientations **using the same relative coordinates based at** $`a`$, with $`h=x_b-x_a`$. On the part with all distances from the selected index to third nodes at least $`\epsilon`$, the rescaled $`v`$ is bounded by $`n2^{n-1}\epsilon^{2-n}`$ for either orientation. The scaled density there is bounded by a constant depending on $`n,\epsilon`$, since the Vandermonde contains $`|h|`$. Thus ordinary bounded convergence applies on a bounded box, as follows.

At almost every fixed retained configuration and fixed nonzero $`v`$, as $`t\to\infty`$ the other nodes stay distinct and the two colliding cardinals multiplied in modulus by $`|h|`$ converge uniformly to

```math
\frac{|u-x_a|\prod_{k\ne a,b}|u-x_k|}{\prod_{k\ne a,b}|x_a-x_k|} ,
```

evaluated at the limiting configuration. All remaining cardinals stay bounded, since their denominators have nonzero limits. The two absolute values have the same uniform limit after rescaling, so their sum has twice the limiting amplitude. Thus the maximizing index is in the pair and its nearest neighbor is the other member. The combined cutoff converges to the condition that all third nodes be at distance at least $`\epsilon`$ from the collision, off its null boundary. Write $`H_*`$ for the numerator norm and $`D_*`$ for the denominator. The limiting tail condition is $`|v|<H_*/D_*`$ for $`M_n`$ and $`|v|<2H_*/D_*`$ for $`\Lambda_n`$, up to null equalities.

To compute the scaled density, separate the distances incident to the pair. With $`D_*=\prod_{k\in S}|x_a-x_k|`$ and $`h=v/t`$ we have

```math
V(x)=|h|\,V_S D_*\prod_{k\in S}|x_a+h-x_k|,\qquad
t W(x)V(x)\longrightarrow |v|\,W(x^{ab})V_S D_*^2 .
```

Here $`t^2\,dh=t\,dv`$. Each product of distances to third nodes contributes one copy of $`D_*`$. The Vandermonde after deleting only $`b`$ already contains one such copy.

The retained coordinates have unit absolute Jacobian by the same translation argument, also for $`a=0`$. The interval constraints converge almost everywhere since zero is interior. Take $`q=1`$ for $`M_n`$ and $`q=2`$ for $`\Lambda_n`$. Integration over the signed displacement gives

```math
D_*^2\int_{-qH_*/D_*}^{qH_*/D_*}|v|\,dv=q^2 H_*^2.
```

Both orientations are already included. Let $`\epsilon\downarrow0`$ using the uniform discarded bound and boundedness of the integrand defining $`C_n`$. Each summand is positive almost everywhere since the remaining nodes are generically distinct and the numerator polynomial is monic. This proves the limits. Integration against $`p t^{p-1}`$ proves the moment assertion. ∎

### 5.3. Examples

For two nodes let $`R=|Z_1|`$. The endpoints give $`M_2=1+1/R`$ and $`\Lambda_2=1+2/R`$. For $`0<s\le1`$, the probability of $`R<s`$ is $`s^2`$ for exact sampling and $`s^m`$ for RM with $`m`$ proposals. For MH with one transition the initial and proposed radii are independent uniforms. Rejection contributes density $`\int_0^r(1-u/r)\,du=r/2`$ at radius $`r`$, and acceptance contributes $`\int_0^1\min(1,r/u)\,du=r+r\log(1/r)`$. The probability is therefore $`s^2(1+\tfrac12\log(1/s))`$. Short runs can change the order of the tail.

For three exact nodes $`I_1=1`$ and splitting at $`0,y`$ gives $`I_2(y)=(2+|y|^3)/3`$. Each pair leaves a single index in $`S`$, so $`V_S=1`$ even though the retained tuple has Vandermonde $`|y|`$. In all three pair integrals the retained numerator is $`u(u-y)`$ of norm $`1+|y|`$ by the triangle inequality and the opposite endpoint. Pair $`01`$ contributes $`3\int_0^1(1+y)^2dy=7`$. The other two retain the variable first draw, giving

```math
C_3=7+12\int_0^1\frac{(1+y)^2}{2+y^3}\,dy .
```

Keeping the extra factor $`|y|`$ would instead give $`17/4+12\int_0^1 y(1+y)^2/(2+y^3)\,dy`$. This is strictly smaller by pointwise comparison for $`0<y<1`$. Thus the three-node case already distinguishes the formulas.

The infinite second moment concerns the exact conditional law at fixed start and the indicated MH budgets. Section 5.2 of [1] reports finite grid and sample summaries with random start, including approximate rejection sampling. A sample standard deviation alone cannot certify a population variance.

## 6. Checks and limits

**Computed.** The checks are independent of the proofs. [Exact arithmetic](output/finite.txt) gives

```math
19.108420073080938917<C_3<19.108420073080938918 .
```

Expand $`1/(2+y^3)=\tfrac12\sum_{k\ge0}(-y^3/2)^k`$ on $`[0,1]`$. The first 80 and 81 terms give lower and upper bounds respectively, also for the integral with the surplus factor $`y`$. With the extra distance the total lies strictly between 11 and 12. For $`2\le n\le8`$ the program checks the distance factorization for every pair on $`x_i=i/10`$ with $`x_b`$ reset to $`x_a\pm1/100`$ (168 tests). It also checks 129 quadratic normalizers, 1,280 discrete MH laws, 25,600 weighted comparisons and the dyadic inequalities for $`16\le m\le120`$ at $`A_n=n^4`$. At odd block ends the larger unscaled coefficients $`16^{-k}/A_{4^k}`$ fail even the tail test with divisor two. At the six radii $`s=2^{-k}`$, $`1\le k\le6`$, the check brackets the one-step probability by rectangular sums for $`s^2+\int_s^1 s^2/(2x)\,dx`$ and compares with the formula using 24 terms of the series for $`2\tanh^{-1}(1/3)`$. Other rejected controls include a constant quadratic normalizer, a uniform stationary law for unequal weights, and a two-ball estimate with masses $`0.99,0.01`$ and ten draws. In the last test the exact all-left probability exceeds 0.9 while $`2e^{-5}<0.11`$.

**Numerical.** [A direct integration](output/radial.txt) uses $`s=\max(|x_1|,|x_2|)`$ and the signed ratio $`u`$ of the inner to the outer node. Reflect the outer node to $`s`$ and sum over both time orders. Including the Jacobian and reflection, the density becomes

```math
6s^4 |u(1-u)|\left((2+s^3)^{-1}+(2+|su|^3)^{-1}\right).
```

For $`0<v<1`$ put $`d=(1+s)/s^2`$. At $`u=v`$ the norms $`M_3,\Lambda_3`$ are $`P,1+2P`$ where $`P=d/(v(1-v))`$. At $`u=-v`$ they are $`\max(D,E),1+2\max(D,F)`$ with

```math
D=d(1-sv)/v,\qquad E=d/(v(1+v)),\qquad F=1/(4v(1+v)).
```

These expressions follow by checking the quadratic extrema. For positive ratio the middle cardinal is negative at the far left endpoint with magnitude $`P`$, and all three norms are bounded by $`P`$. For negative ratio the central cardinal has negative part of maximum $`D`$ and positive maximum $`(1+v)^2/(4v)\le E`$. The outer two have largest modulus $`E`$ between them by endpoint evaluation and their interior negative peaks $`F,v^2/(4(1+v))`$. At most one cardinal is negative at any point, and the sum is one.

For the negative ratio the program uses only $`D`$ to test $`\Lambda_3>t`$ for $`t\ge2`$. Indeed if $`F>(t-1)/2\ge1/2`$ then $`v(1+v)<1/2`$, hence $`v<1/2`$. Since $`d\ge2`$ and $`1-sv>1/2`$, we get $`D>1/v>F`$. Thus the omitted inequality adds no points. With $`q=2d/(t-1)`$ the active negative ratios satisfy $`v<q/(1+sq)`$. For the cardinal tail take $`q=d/t`$ and include also $`v(1+v)<q`$. On the positive side both tests reduce to $`v(1-v)<q`$ with the corresponding $`q`$.

The program compares the integration intervals with the tail tests at $`t\in\{2,3,10,100,10^4,10^6\}`$ on the grid $`s=i/20`$ for $`1\le i\le20`$ and $`u=\pm j/40`$ for $`1\le j\le39`$, skipping norms within $`10^{-10}t`$ of the threshold. It checks both formulas against direct maximization of the cardinals and all eight signed sums on 1,560 triples. It solves the resulting threshold inequalities in $`v`$, then uses eight-panel Simpson integration per active interval and midpoint integration in $`s`$.

| Radial cells | Threshold | Scaled cardinal tail | Scaled Lebesgue tail |
|---:|---:|---:|---:|
| 4,000 | 10,000 | 19.11705 | 76.51149 |
| 16,000 | 1,000,000 | 19.10853 | 76.43481 |

Both probabilities are multiplied by the threshold squared. The quadrature has no certified error bound. A factor of two in the tail ratio fails the numerical control. No simulations of the infinite process, estimates uniform in $`n`$ for the collision constants, or checks of the experimental data in [1] were made.

## References and scope

1. Camille Pouchol, [*Random Leja points*](https://arxiv.org/pdf/2406.11499), arXiv:2406.11499v1, especially §§1.1–1.4, 2.1–2.3, 3.2, 4 and 5.2.
2. Vladimir Andrievskii and Fedor Nazarov, [*A simple upper bound for Lebesgue constants associated with Leja points on the real line*](https://arxiv.org/abs/2111.04607), §§2, 3 and 5.
3. Camille Pouchol, [*Lebesgue constants of Leja sequences: a universal lower bound and improved upper bounds on the real line*](https://arxiv.org/pdf/2607.01836), arXiv:2607.01836v2, §§1 and 3.
4. [*Polynomial Lebesgue constants for Leja points on circles and discs via a Möbius transfer*](https://github.com/paatai/nazarov-problems/blob/main/paper/leja-complex/main.tex), Theorem B and Proposition 5.2. [Revision 3.5 dated 22 December 2026](https://github.com/paatai/nazarov-problems/blob/main/paper/leja-complex/STATUS.md).
5. [*Lebesgue constants of Leja points in the plane: the disc, convex arcs and general compact sets*](https://github.com/paatai/nazarov-problems/blob/main/paper/leja-plane/main.tex), Theorem 3 and §3. [Manuscript and revision record dated 22 December 2026](https://github.com/paatai/nazarov-problems/blob/main/paper/leja-plane/STATUS.md).

**Scope.** The revision used the earlier report and the written review. It checked the question in [1, §1.4], the mesh argument and statements in [1, §4], and the bibliographic records for [2, 3]. It did not reread all three papers, check every cited proof or source file, reproduce the review's simulations, or conduct a new literature search. The proofs above use the classical interval Markov inequality and standard calculus and probability results. The growth estimates leave the almost-sure polynomial question for exact and MH sampling on the uniform interval unresolved. The fixed-size calculation gives no bound uniform in $`n`$ on $`C_n`$. The deterministic comparisons in §4 were also checked against [4, 5] in the overlap review. On the interval, combining [1, Theorem 2.2] with [2, Theorem 2] already gives the almost-sure squared-logarithm estimate for exact sampling. The same argument applies to MH under the power budgets in [1].

## Changes

- 2026-12-27 (version 1). Corrections to the draft before release.
- **Abstract and Theorem 2 (§3).** Added the eventual proposal budget and restricted the common summable estimate to the uniform interval. The common deterministic threshold on the interval is $`\exp(A_p\log^2 n)`$. The almost-sure polynomial estimate for RM allows a random prefactor.
- **Pair integral (§§5.2–5.3).** Corrected the Vandermonde in the density limit and in $`C_n`$ to omit both colliding indices. The integration still omits only $`x_b`$. Factoring all pair distances proves the cancellation and recovers the three-node value. A rational check rejects the extra distance factor. A nonconstant extra factor alone would not prove unequal integrals in every dimension, so the strict comparison is made at three nodes.
- **Quadrature (§6).** Proved the negative-ratio reduction for $`t\ge2`$ and made the threshold restriction explicit in the program.
