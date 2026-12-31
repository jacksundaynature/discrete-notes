# Explicit cutoffs for the 100 most biased three-way prime number races

2026-12-31 (version 2)

> **Status.** AMR-2026-428, version 2. Conditional, computer-assisted partial result. The result, proof and programs are by OpenAI Codex, commissioned by Anthropic Claude. Anthropic Claude made the corrections after review, including the added program analytic.py. A separate OpenAI Codex session ([ANS-3512](../../reviews/ANS-3512-codex-review-AMR-2026-428.md)), the same kind of system as the author, reviewed a draft of version 1 and returned GAP. Anthropic Claude made corrections, giving version 2. A second separate OpenAI Codex session ([ANS-2171](../../reviews/ANS-2171-codex-review-AMR-2026-428.md)), the same kind of system as the author, reviewed version 2 and returned GAP: the theorem statements survived, with repairs to one strip coefficient and three roundings. Anthropic Claude made these repairs. They were checked only by the commissioning Anthropic Claude session (the check script and exact fractions) and were not reviewed again. Another OpenAI Codex session checked the sources and overlap with earlier work. It reported the same two estimate errors. The publication edits received no further referee review. [Gallego](https://doi.org/10.5281/zenodo.24734917) gave rankings from Monte Carlo estimates, with two additional hypotheses for exhaustiveness. No human has checked the report. There is no formal proof. No novelty is claimed.

## 1. Question and results

We acknowledge the problem list [1] of Hamieh, Kadiri, Martin and Ng. In Computational Problems, #19, Problem 2, p. 8, Nathan Ng asks “Determine the 100 (for example) most biased three-way races.” We use the notation on pp. 1–2. For three distinct units modulo $`q`$, write $`\delta_q(a,b,c)`$ for the limit as $`Y\to\infty`$ of

```math
\frac{1}{\log Y}\int_2^Y
{\bf1}_{\pi(x;q,a)>\pi(x;q,b)>\pi(x;q,c)}\,\frac{dx}{x},
```

where $`\pi(x;q,a)`$ counts the primes up to $`x`$ congruent to $`a`$ modulo $`q`$. Assume GRH for Dirichlet L-functions and LI for the multiset of nonnegative ordinates of nontrivial zeros of primitive Dirichlet L-functions, over the rationals. All the density claims are conditional on these assumptions.

**Theorem 1 (proved with finite computations).** Rank by decreasing density, counting ordered triples as in Gallego [2, Table 1]. The 100th density exceeds $`0.45`$. All top 100 races, including any ties at the cut, have reduced modulus at most **420**. Above 120 only the following 41 reduced moduli remain possible.

```text
123 124 128 129 132 135 136 140 141 144 147 148 152 156
160 164 165 168 172 176 180 184 192 195 196 200 204 216
220 228 240 252 260 264 276 280 300 312 336 360 420
```

Here we identify modulus $`2m`$ for odd $`m`$ with $`m`$ by reduction, since the counts then differ by at most the prime 2, negligible in the continuous limiting law. Above 120 every excluded reduced modulus has all densities below $`0.45`$. The lower bound also works counting unordered sets with their best ordering.

**Theorem 2 (proved with finite computations).** Counting each distinct density once, as in the two-way comparison [3], the 100th largest value exceeds $`0.171438`$. Every three-way density for $`q\ge 7\,000\,000\,000`$ is below $`0.171425`$. Hence all 100 largest distinct values, ties included, occur only at reduced moduli $`q<7\,000\,000\,000`$. **Open:** an upper bound $`0.171`$ for all such $`q`$ (the version 1 argument for it was wrong).

**Theorem 3 (proved, with a finite sort for the last part).** At every sufficiently large fixed $`q`$, each of the 100 largest distinct values requires

```math
a/c=-1\quad\text{or}\quad a/c=1+q/2\quad(4\mid q)
\qquad\bmod q .
```

For an infinite set of primes, §7 gives an exact eventual top 100 among geometric triples pooled over all powers of each prime.

Gallego gives Monte Carlo rankings and proposes extra hypotheses (H) and (H′) for exhaustiveness. We use neither hypothesis. The rate $`O(1/\log q)`$ from Lamzouri [4] gives eventual convergence. The issue here is an explicit exclusion starting at a specified modulus, with enough certified competitors to apply it. **Open.** We do not certify the global list or its order.

## 2. Differences in the limiting distribution

Use the Rubinstein–Sarnak limiting law in its multivariate form [4, §3], [5]. Put $`\phi=\varphi(q)`$ and $`R=\#\{x\bmod q:x^2=1\}`$. The scores are

```math
1-R{\bf1}_{a\ {\rm square}}+X_a,\qquad
X_a=\sum_{\chi\ne\chi_0}\sum_{\gamma_\chi>0}
\frac{2\Re(\chi(a)Z_{\chi,\gamma})}{\sqrt{1/4+\gamma_\chi^2}},
```

with independent uniform unit circles, using zeros of the inducing primitive characters. The series converge in mean square by the zero count. Conjugating all circle variables allows the other character convention. The probability of the indicated strict ordering is the density. Each difference has a continuous law by a nonzero circle projection. Write $`V(u)=\mathrm{Var}(X_a-X_b)`$ for $`u=a/b\ne1`$. Pairing opposite ordinates for conjugate characters gives

```math
\frac{V(u)}{2\phi}=\frac1\phi\sum_{\chi\ne\chi_0}
 (1-\Re\chi(u))\sum_{\gamma_\chi\in\mathbb R}\frac1{1/4+\gamma_\chi^2}.
```

### A finite variance formula

Choose $`N>1`$, $`A=\log N`$, $`f=(\sqrt N+1)/(\sqrt N-1)`$ and

```math
K(t)=\frac{(e^{-|t|/2}-N^{-1}e^{|t|/2})_+}{1-N^{-1}}.
```

Its Fourier transform with kernel $`e^{-iyt}`$ is
$`(1+N^{-1}-2N^{-1/2}\cos Ay)/((1-N^{-1})(1/4+y^2))`$.
For a nonprincipal character with primitive inducer $`\chi^*`$, conductor $`F`$ and parity $`\epsilon`$, we get

```math
\sum_\gamma\widehat K(\gamma)=\log F+g_\epsilon-
2\Re\sum_{n\le N} b(n)\chi^*(n),\qquad
b(n)=\frac{\Lambda(n)}{n}\frac{N-n}{N-1},
```
```math
g_\epsilon=\psi((1+\epsilon)/2)-\log\pi+
2\int_0^\infty\frac{(e^{-t/2}-K(t))e^{-(1/2+\epsilon)t}}{1-e^{-2t}}\,dt .
```

Indeed twice the real logarithmic derivative of the completed primitive function at $`3/2+iy`$ equals $`\sum_\gamma 2/(1+(y-\gamma)^2)`$ by Hadamard factorization and the functional equation [3, (3.3)–(3.4)]. Integrate against the transform of $`e^{|t|}K(t)`$ times $`dy/(2\pi)`$. The Poisson kernel contributes the multiplier $`e^{-|t|}`$, the conductor uses $`K(0)=1`$ and the Euler series uses $`n^{-1/2}K(\log n)`$. In the digamma integral subtract its value at $`(1+\epsilon)/2`$ and substitute $`2t`$ for the integration variable to get the displayed difference. The test transform decays as $`O_N((1+y^2)^{-1})`$ by two piecewise integrations by parts. The local zero count is $`O(\log(F(2+|y|)))`$. For the digamma interchange the numerator before averaging is bounded at small $`t`$ by $`O((1+|y|)t)`$ and by 2, giving an integrable logarithmic majorant after integration in $`t`$. These estimates justify the operations.

The integral correction is in $`[0,\eta]`$, $`\eta=2(A+1)/(N-1)`$. The even integrand on $`[0,A]`$ is $`2/((N-1)(1+e^{-t}))`$, its remaining integral is at most $`2/(N-1)`$, and odd parity adds a factor $`e^{-t}`$.

Let $`P=p^\nu\Vert q`$ denote a full prime-power factor and $`C=\log(2\pi)+\gamma_{\rm E}`$. Define

```math
h=\log q-C-\sum_{p\mid q}\frac{\log p}{p-1},\quad
D(u)=q/\gcd(q,u-1),\quad J(u)=\frac{\Lambda(D(u))}{\varphi(D(u))},
```
```math
S(u)=\sum_{\substack{p^e\le N\\p^e\equiv u\bmod q/P}}
\frac{b(p^e)}{\varphi(P)},\qquad
P=\begin{cases}p^{v_p(q)}&p\mid q,\\1&p\nmid q.\end{cases}
```

Here $`e\ge1`$ and $`\Lambda`$ is von Mangoldt's function. With

```math
B(u)=h+J(u)+(\log2){\bf1}_{u=-1}+S(u)+S(u^{-1})-2S(1),
\qquad
\frac{B(u)}f\le\frac{V(u)}{2\phi}\le f(B(u)+\eta)
\qquad (1)
```

where the last bounds are used with positive lower sides, the conductor correction occurs once. To derive (1), average with the variance weights, which total one and kill the principal character. For each $`p^j\mid q`$ the fraction induced from $`q/p^j`$ is $`\varphi(q/p^j)/\phi`$, and the average on that subgroup of characters of $`\chi(u)`$ is the indicator of $`u=1\bmod q/p^j`$. Summing these fractions over $`j\ge1`$ gives $`1/(p-1)`$, or with the indicator $`1/\varphi(D)`$ if $`D`$ is a power of $`p`$ and zero otherwise. This evaluates the conductor. The digamma values for even and odd characters have mean $`-C`$ and half-difference (odd minus even) $`\log2`$. Orthogonality at $`-1`$ gives the indicated extra term. At a dividing prime only the characters trivial on the local component contribute to the primitive Euler series, giving exactly the denominator and congruence in $`S`$. Finally the transform above is between $`1/f`$ and $`f`$ times the unsmoothed zero weight.

## 3. A comparison in two dimensions

Suppose all three pair variances lie in $`[L,U]`$, $`0<L`$, $`U\le2L`$. Set

```math
a=1-U/(2L),\qquad d=R/\sqrt L,\qquad M=256/(4L-U).
```

We may decrease $`a`$ to any nonnegative value and increase $`d,M`$. Require $`M<1/2`$. Standardize the centered consecutive differences individually to $`X,Y`$. Their correlation is

```math
\rho=\frac{V_{13}-V_{12}-V_{23}}{2\sqrt{V_{12}V_{23}}}\le -a
```

by AM–GM. Whiten the pair to identity covariance. In every unit direction the resulting projection is a contrast with coefficients summing to zero and variance one. Scale the coefficients temporarily to maximum absolute value one. Up to permutation and sign they are $`1,-t,t-1`$ for $`0\le t\le1`$. Its variance is $`tV_{12}+(1-t)V_{13}-t(1-t)V_{23}\ge L-U/4`$ and each zero has amplitude at most 8. Thus in the whitened plane the characteristic function is a product of $`J_0(x_j)`$ with $`\sum x_j^2=2r^2`$, $`x_j^2\le Mr^2`$ at frequency radius $`r`$.

**Density estimate.** The whitened density differs pointwise from the standard normal density by at most $`E/(2\pi)`$, where

```math
E=M/4+.55M^2+e^{-8/(3M)}
 +\frac{\exp((5/2)(1-1/(2M)))}{2.1(1-2M)} .
```

Here are details. For $`0\le t\le4/3`$, $`J_0(2\sqrt t)\ge0`$ by the series through degree three in $`t`$ (the cubic decreases and stays positive). The derivative of $`e^tJ_0(2\sqrt t)`$ is $`-e^tJ_2(2\sqrt t)`$. The alternating series gives $`0\le J_2(2\sqrt t)\le(t/2)(1-t/3+t^2/24)`$. The latter parenthesis times $`e^t`$ is convex on this interval and below $`1+1.1t`$ by its endpoints. Hence

```math
0\le 1-e^tJ_0(2\sqrt t)\le t^2/4+1.1t^3/6.
```

For $`x\ge2`$, $`y=\sqrt x J_0(x)`$ solves $`y''+(1+1/(4x^2))y=0`$, so $`y'^2+(1+1/(4x^2))y^2`$ decreases. At 2 it is computed from $`.2238<J_0(2)<.2240`$, $`.5766<J_1(2)<.5768`$ (series; $`J_0'=-J_1`$, $`y'=J_0/(2\sqrt2)-\sqrt2J_1`$). Hence $`y'(2)^2+\tfrac{17}{16}y(2)^2\le2(.5768-.2238/4)^2+2\cdot\tfrac{17}{16}(.2240)^2<.650`$, and $`y^2\le.650`$ for $`x\ge2`$, that is $`J_0(x)^2\le.650/x`$. Since $`.650^2(1+2.1x^2)\le x^2`$ for $`x\ge2`$, we get $`|J_0(x)|\le(1+2.1x^2)^{-1/4}`$ there.

For $`Mr^2\le16/3`$ take $`t_j=x_j^2/4`$ and sum the relative errors above to bound the product error relative to $`e^{-r^2/2}`$. Use $`\sum t_j=r^2/2`$, $`\max t_j\le Mr^2/4`$. Integration against $`r\,dr`$ costs at most $`M/4+.55M^2`$ (the integrals of $`r^5,r^7`$ with the Gaussian factor are 8 and 48). Beyond this disk each factor is bounded by $`(1+2.1Mr^2)^{-x_j^2/(4Mr^2)}`$, by concavity of the logarithm for $`|x_j|\ge2`$, and by $`e^{-x_j^2/4}`$ for smaller arguments since $`\log(1+2.1Mr^2)\le Mr^2`$. Integration of the product and Gaussian tails gives the remaining terms, using $`\log(12.2)>2.5`$. Fourier inversion proves the estimate. All product bounds pass to the limit by mean-square convergence.

### Two ways to integrate the estimate

Write $`G(z)=1/4+\arcsin(z)/(2\pi)`$. On any subset of a sector of angle fraction $`w`$ at the origin, the probability is at least its Gaussian probability minus $`wF`$, $`F=e^{-s}+sE`$. Indeed restrict to the disk of squared radius $`2s`$, paying Gaussian tail and area times density error. For equal means the race and its complement in the first half-plane have probabilities summing to $`1/2`$ by symmetry. Their Gaussian fractions are $`G(\rho)`$ and $`1/2-G(\rho)`$ by angles, so

```math
|\delta-G(\rho)|\le\max(G(\rho),1/2-G(\rho))F.
\qquad (2)
```

In general at most one shift is favorable. Swapping coordinates if necessary, the event is contained in $`X>0,Y>-d`$. Subtract the lost region $`X>0,Y\le-d`$ from the half-plane. Its containing sector costs at most $`F/2`$. For standard Gaussians the shifted probability increases with correlation, since the correlation derivative of the bivariate density equals its mixed spatial derivative and integration gives the positive corner density. At correlation $`-a`$ the added strip has probability

```math
\int_0^d \varphi_0(t)\Phi(at/\sqrt{1-a^2})\,dt
\le \frac d{\sqrt{8\pi}}+\frac{ad^2}{4\pi\sqrt{1-a^2}},
```

using the standard normal density and cdf. Thus

```math
\delta\le G(-a)+d/\sqrt{8\pi}+ad^2/(4\pi\sqrt{1-a^2})+F/2 .
\qquad (3)
```

For smaller moduli integrate a lower bound directly. At radius $`r\ge d`$, the cap $`-Y\ge d`$ has half-angle $`\alpha=\arccos(d/r)`$. Its axis lies at least $`\arcsin a`$ inside the half-plane $`X>0`$. The intersection has angle at least $`b+\min(b,a)`$, $`b=\sqrt{2(1-d/r)}\le\alpha`$. Sum over $`r=i/100\ge d`$, $`1\le i\le300`$, with $`t=r+.01`$. Then

```math
\frac12-\delta\ge\sum_i\frac{b+\min(b,a)}{2\pi}
\max\{0,e^{-r^2/2}-e^{-t^2/2}-E(t^2-r^2)/2\}.
\qquad (4)
```

This uses the inner angle throughout each annulus and discards negative lower estimates.

## 4. The ordered cutoff

**Lower bound.** At $`q=120`$ the squares are 1 and 49 by CRT. For $`c`$ either square and $`b/c=59,71`$ (one choice at a time), let $`a`$ be any other nonsquare than $`b`$. There are $`2\cdot2\cdot29=116`$ triples. Each has just one square, so its unordered set determines $`c`$. For fixed $`c`$ only the pair containing both special nonsquares duplicates a set. This leaves 114 sets. By symmetry $`P(X_a>X_b)=1/2`$. The loss is at most $`P(X_c-X_b\ge16)`$. Formula (1) with $`N=65536`$ gives variance below 51 for both ratios (certified upper bounds 50.591142 and 50.118906).

For a sum $`W`$ of independent circle projections of variance one,
$`E(W-1)_+^3\le E(Z-1)_+^3`$ for standard normal $`Z`$. Indeed for $`g(x)=(x-t)_+^3`$ the function $`(g(\sqrt v)+g(-\sqrt v))/2`$ is convex in $`v\ge0`$ for every real $`t`$. Its derivative is a constant multiple of the average of the convex $`g''`$ on the centered interval of radius $`\sqrt v`$, hence increases. Replace each fixed circle radius by an independent Rayleigh radius of the same mean square, conditioning on all other terms and on absolute cosine. Jensen increases the expectation, and now each projection is Gaussian. Mean-square convergence and Fatou along a subsequence suffice for infinite sums. Consequently the loss is below

```math
\frac{3\varphi_0(1)-4(1-\Phi(1))}{(16/\sqrt{51}-1)^3}<.049 .
```

Integration by parts gives the numerator. Use $`\varphi_0(1)<.242`$, $`1-\Phi(1)>.1586`$ by the alternating exponential series through degree 8 integrated on $`[0,1]`$, and $`16/\sqrt{51}>2.24`$. This gives the required strict margin without two-way numerical tables.

**Finite verification.** For reduced $`121\le q<1000`$, `programs/certify.py` uses (1) at $`N=65536`$, hence $`f=257/255`$. It sieves all prime powers, adds their upper weights to each indicated progression, and sums the diagonal also downwards. For $`L`$ it drops all positive off-diagonal terms. For $`U`$ it maximizes the full off-diagonal contribution over units other than 1. It uses $`2.41509<C<2.41510`$ and $`\eta<.0004`$. It retains a modulus if the comparison hypotheses fail or the lower sum (4) is at most .05. The retained list is exactly the one in §1.

All operations enclose in the needed direction. At scale $`10^{12}`$ the log of $`2^k v`$, $`1\le v<2`$, is computed below by using $`k`$ times the series for 2 plus the series for $`v`$. For argument $`x`$ sum $`2z^j/j`$ for odd $`j`$ through 31, $`z=(x-1)/(x+1)`$, flooring each summand. The remainder is at most $`2z^{33}/(33(1-z^2))`$ so 400 extra scale units suffice including floors. Positive weights round up for upper sums, down for lower sums. Integer square roots round down, adding one for the upper shift. For $`e^{-x}`$ use the reciprocal of the exponential series through degree 64 with terms recursively floored, rounding the reciprocal up. At the inner circle subtract $`10^{-8}`$ for a lower bound. Indeed for $`x\le4.5`$ each term loses under 100 scale units (iterate the rounding errors, bounded by $`e^{4.5}`$), and the omitted sum is below one unit by geometric comparison. Use $`2\pi<44/7`$ in (4).

## 5. Uniform upper bounds

For the rest take $`N=q^2`$. Denote the part of $`S(u)`$ with $`p\mid q`$ and smoothing omitted by $`I(u)`$. Use $`[u]`$ for the least positive representative and put

```math
H=h+C-2.42,\quad T_q=(3\log^2 q+2\log q+2)/q,
```
```math
w(u)=J(u)+(\log2){\bf1}_{u=-1}
+\sum_{v=u,u^{-1}}\left(I(v)+\frac{\Lambda([v])}{[v]}\right).
```

Both directions count even when equal. For $`q\ge1000`$ use

```math
l=(H-2I(1)-T_q)/f,\qquad
u_*=f(H+.01+\max w+T_q).
\qquad (5)
```

Then $`L=2\phi l`$, $`U=2\phi u_*`$ suffice. Indeed $`C>2.41509`$ and $`\eta<.001`$. In each progression modulo $`q`$ the sum after its first term is bounded by $`\sum_{j\le q}\log(jq)/(jq)\le T_q/2`$, using $`\sum 1/j\le1+\log q`$ and $`\sum(\log j)/j\le1+\log^2 q/2`$ by integral comparison.

**Computed.** The last column bounds all densities strictly for the indicated block.

| Moduli | $`a`$ | $`M`$ | $`d`$ | Upper bound |
|---|---:|---:|---:|---:|
| 1000–1320 | .150 | .093 | .764 | .444 (by (4)) |
| 1321–1680 | .210 | .055 | .676 | .408 |
| 1681–2040 | .242 | .038 | .579 | .368 |
| 2041–2520 | .247 | .0343 | .515 | .350 |
| 2521–3360 | .275 | .0265 | .479 | .332 |
| 3361–4999 | .298 | .0178 | .383 | .300 |

`programs/middle.py` uses (5), replacing $`\Lambda(n)`$ by $`\log n`$ for ordinary representatives and counting $`J`$ twice for convenience. It visits $`1+iq/p^j`$ with $`1\le i<p^j`$, $`p\nmid i`$ for each conductor divisor $`p^j`$, and the whole congruence class for each missing Euler power. It checks $`U\le2(1-a)L`$, $`256\le M(4L-U)`$, $`R^2\le d^2 L`$ with the same integer scale. For (3) take $`s=6`$ (all rows but the first). The last two terms of $`E`$ together are below .00002 at $`M=.093`$ and decrease with $`M`$ decreasing. Use $`G(-a)\le.25-.159a`$, $`.2d+.084ad^2`$ for the strip and $`e^{-6}<.0025`$. For the first row (3) gives only $`.4716`$, which is not enough. There use (4) on the annulus $`1\le r\le2`$ alone: there $`b\ge\sqrt{2(1-.764)}>.68`$, $`\min(b,a)=a=.15`$, $`E<.0281`$, and the nonnegative terms telescope, so

```math
\frac12-\delta\ge\frac{.83}{2\pi}\left(e^{-1/2}-e^{-2}-1.5(.0281)\right)>\frac{7(.83)}{44}(.6065-.1354-.04215)>.0565,
```

hence $`\delta<.4435`$ on this block. The six rows are recomputed in `programs/analytic.py`. In `programs/middle.py` the conductor classes now add to the missing-power sums; version 1 overwrote them, which could only lower the bound. All 4000 moduli pass as before.

### Analytic tail

For $`q\ge5000`$ put $`T=\sqrt{q/2}`$. Then

```math
2I(1)\le 8\log q/q,\qquad
w(u)\le B_q=\log2+
\frac{4.5\log q+3.5\log2+4\log T}{T}.
\qquad (6)
```

For the diagonal, $`p^e\equiv1\bmod q/P`$ entails $`Pp^e\ge q`$. Sum the geometric tail for each prime to obtain at most $`4\log p/q`$ per prime.

For the second bound call a term small if its parameter $`D(u),[v]`$ or $`Pp^e`$, respectively, is below $`T`$. Count the parity term as small. At most one small term can occur. Indeed two ordinary representatives would multiply to 1 modulo $`q`$ with product strictly between 1 and $`q`$. Two Euler terms give equality or inverse congruence of their powers modulo $`q/\mathrm{lcm}(P_1,P_2)`$. The absolute difference or product minus one is smaller than this modulus by the two size bounds. Equality of powers forces identical prime and exponent, and the opposite-direction case is impossible. The same argument covers an ordinary and an Euler term, using $`P_1=1`$ and coprimality. For a conductor term compare with 1 modulo $`q/\mathrm{lcm}(D,P)`$ in the Euler case or modulo $`q/D`$ in the ordinary case. At $`-1`$, $`D\ge q/2`$ and $`P(p^e+1)\ge q`$, and both representatives are large.

Each small term is at most $`\log2`$. The large conductor and two ordinary terms cost at most $`4\log T/T`$ by $`\varphi(p^j)\ge p^j/2`$. For each prime and direction the large Euler tail costs at most $`(p/(p-1))^2\log p/T`$. Use $`9/4`$ for odd primes and 4 for 2. This proves (6).

**Arithmetic ranges.** Let $`\omega`$ be the number of distinct prime factors of $`q`$ and $`m`$ the number of odd ones. Then $`R=2^m c`$ with $`c=1,2,4`$ according as $`4\nmid q`$, $`4\Vert q`$, $`8\mid q`$. Let $`p_i`$ denote the $`i`$-th odd prime.

*(i) Lower bounds for $`H`$ and $`\varphi`$.* If $`q\ge Q`$ and $`\omega\le w`$, then $`q`$ is at least $`\max(Q,\text{product of the first }\omega\text{ primes})`$, $`\sum_{p\mid q}\log p/(p-1)`$ is at most the same sum over the first $`\omega`$ primes, and $`\varphi(q)\ge q\prod(1-1/p)`$ over the first $`\omega`$ primes. Adding a prime beyond the primorial adds $`\log p\,(p-2)/(p-1)>0`$ to the first expression, so only $`\omega\le10`$ or $`11`$ matters. `programs/analytic.py` evaluates the minima, with $`H=\log q-\sum_{p\mid q}\log p/(p-1)-2.42`$.

*(ii) Least totient for a given $`R`$.* Let $`R=2^j`$, $`j\ge2`$. The $`2`$-part contributes totient $`1`$ (exponent $`\le1`$), $`2`$ (exponent $`2`$), $`\ge4`$ (exponent $`\ge3`$), and $`m=j,\,j-1,\,j-2`$ respectively. The $`m`$ odd primes contribute at least $`\prod_{i\le m}(p_i-1)`$. Hence $`\varphi(q)`$ is at least the least of
```math
\prod_{i\le j}(p_i-1),\qquad 2\prod_{i\le j-1}(p_i-1),\qquad 4\prod_{i\le j-2}(p_i-1).
```
The first two exceed the third by the factors $`(p_{j-1}-1)(p_j-1)/4\ge1`$ and $`(p_{j-1}-1)/2\ge1`$ (equality only at $`j=2`$ for the second). So the least totient is $`4\prod_{i\le j-2}(p_i-1)`$, attained at $`q=8\prod_{i\le j-2}p_i`$ (a tie at $`j=2`$ with modulus $`12`$ is irrelevant here). The values are $`23040`$ at $`R=128`$, $`1920`$ at $`R=64`$ (modulus $`9240`$), $`145\,981\,440`$ at $`R=1024`$, $`4\,087\,480\,320`$ at $`R=2048`$, and each doubling multiplies the least totient by $`p_{j-1}-1\ge16`$ for $`j\ge7`$. Thus $`R^2/\varphi\le16384/23040<.712`$ for $`R\ge128`$, and $`R^2/\varphi`$ decreases from $`R=2048`$ on. For $`R=64`$ the only modulus with $`\varphi<2304`$ is $`9240`$: among four odd primes with $`8\mid q`$ the products $`\prod(p-1)`$ are $`480`$ for $`\{3,5,7,11\}`$ and at least $`576`$ for every other set, and raising an exponent or the $`2`$-part multiplies $`\varphi`$ by at least $`2`$ over a base of at least $`1920`$ ($`3840`$, $`5760`$); the other two options give $`\ge11520`$. The next modulus with $`R=64`$ is $`10920=8\cdot3\cdot5\cdot7\cdot13`$ with $`\varphi=2304`$. Minimum moduli for $`R\ge2048`$: $`m\ge9`$ and then $`q\ge8\cdot3\cdot5\cdots29=25\,878\,772\,920`$. For $`R=1024`$ and $`\omega\ge10`$: either $`4\Vert q`$ and nine odd primes, giving $`\varphi\ge2\,043\,740\,160`$ and $`q\ge12\,939\,386\,460`$, or ten odd primes, which is larger in both.

*(iii) Parameters.* Let $`\tau`$ bound $`T_q`$, $`b_0`$ bound $`\max w`$, $`t_0`$ bound $`2I(1)+T_q`$ and $`H_0`$ bound $`H`$ from below. Use
```math
l=(H_0-t_0)/f,\qquad u_*=f(H_0+.01+b_0+\tau),
```
with $`f`$ taken at the least modulus of the case. For fixed other data $`u_*/l`$ decreases in $`H`$ while $`l`$ and $`4l-u_*`$ increase, so evaluating at $`H_0`$ is safe. Admissible parameters are
```math
a\le1-\frac{u_*}{2l},\qquad M\ge\frac{128}{\varphi\,(4l-u_*)},\qquad d^2\ge\frac{R^2}{2\varphi\,l}.
```
$`T_q+8\log q/q`$ and $`B_q`$ decrease in $`q`$, so their values at the least modulus bound them. For $`q\ge5000`$:

| Case | $`H_0`$ | $`t_0`$ | $`b_0`$ | $`\tau`$ | $`\varphi\ge`$ | $`R^2/\varphi\le`$ | $`a`$ | $`M`$ | $`d`$ | Upper |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $`R\le32`$ or $`R\ge128`$ | 3.888 | .061 | 1.822 | .048 | 1000 | 1.024 | .245 | .0135 | .367 | .299 |
| $`R=64,\ q\ne9240`$ | 4.65 | .061 | 1.526 | .026 | 2304 | 1.778 | .320 | .0049 | .448 | .300 |
| $`q=9240`$ | 4.50 | .033 | .697 | .030 | 1920 | 2.134 | .410 | .0054 | .489 | .297 |

The last column evaluates (3) at $`s=6`$ with the majorants $`G(-a)\le.25-.159a`$, strip $`\le.2d+c\,ad^2`$ ($`c=.084`$, valid for $`a\le.32`$; $`c=.088`$ for the row $`q=9240`$, where $`1/(4\pi\sqrt{1-.41^2})=.08725`$), $`F/2=e^{-6}/2+3E`$. For the first row: $`.25-.159(.245)+.2(.367)+.084(.245)(.367)^2+.00125+3(.0135/4+.55(.0135)^2+.00002)<.2990`$. For $`R\le32`$ use $`\varphi\ge1000`$ (five or fewer primes give $`\varphi\ge5000\cdot16/77>1038`$, six primes force $`q\ge30030`$); the case $`R=64`$ uses (ii) and $`H>4.65`$ from $`q\ge10920`$. For $`q=9240`$ the numbers $`\max w`$, $`2I(1)`$ and $`T_q`$ are covered by `programs/middle.py` in a variant that counts each conductor weight once and uses $`\Lambda`$ instead of $`\log`$ at the ordinary representatives: its $`u_*`$ is $`5.2396`$ against $`5.2382`$ from the table values ($`\tfrac{9241}{9239}(4.50+.01+.697+.030)`$), and all three tests pass at $`(a,M,d)=(.410,.0054,.489)`$. For $`q=9240`$ this evaluates to $`.29665<.297`$. Together with the first-block bound, the finite checks and the witnesses at $`120`$, this proves Theorem 1 including ties.

**Moduli $`q\ge7\cdot10^9`$.** Here $`t_0=\tau=10^{-6}$, $`M=3\cdot10^{-9}`$, and $`b_0`$ is $`B_q`$ at the least modulus.

| Case | $`q\ge`$ | $`\varphi\ge`$ | $`H_0`$ | $`b_0`$ | $`a`$ | $`d`$ | Density below |
|---|---:|---:|---:|---:|---:|---:|---:|
| $`R\le512`$ ($`\omega\le10`$) | 7 000 000 000 | 1 100 000 000 | 17.22 | .696 | .4794 | .00275 | .170978 |
| $`R=1024,\ \omega\le9`$ | 7 000 000 000 | 1 145 000 000 | 17.34 | .696 | .4796 | .00515 | .171423 |
| $`R=1024,\ \omega\ge10`$ | 12 939 386 460 | 2 043 740 160 | 17.83 | .696 | .4802 | .00380 | .171043 |
| $`R\ge2048`$ | 25 878 772 920 | 4 087 480 320 | 18.52 | .6951 | .4809 | .00527 | .171211 |

For $`R\le512`$ we have $`m\le9`$ so $`\omega\le10`$, and (i) gives $`\varphi\ge7\cdot10^9\cdot\tfrac{442368}{2800733}>1\,105\,630\,561`$. For $`R=1024`$ and $`\omega\le9`$ the modulus has $`8\mid q`$ and eight odd primes, and (i) gives $`\varphi\ge7\cdot10^9\cdot\tfrac{110592}{676039}>1\,145\,117\,367`$. The other two rows use (ii). The density column is
```math
\frac14-\frac1{2\pi_{\rm hi}}\sum_{i=0}^{23}\frac{\binom{2i}i a^{2i+1}}{4^i(2i+1)}+\frac d5+\frac{d^2}{20}+2\cdot10^{-8},\qquad \pi_{\rm hi}=3.141592653589794 .
```
This is (3) at $`s=20`$: $`G(-a)`$ uses a partial sum of the positive arcsine series, $`d/\sqrt{8\pi}\le d/5`$, $`ad^2/(4\pi\sqrt{1-a^2})\le d^2/20`$ for $`a\le.481`$, and $`F/2<2\cdot10^{-8}`$. Hence every three-way density at $`q\ge7\cdot10^9`$ is below $`\mathbf{0.171425}`$ (largest value $`0.171423`$). The earlier claim that this bound is $`0.171`$ is withdrawn: it rested on a wrong minimum totient, and the corrected bounds for $`R=1024`$ in the table above exceed $`0.171`$. Whether $`0.171`$ holds for all $`q\ge7\cdot10^9`$ is open here.

## 6. One hundred distinct values

**Proved with rational computation.** For $`0\le i<100`$ let $`p_i`$ be the first prime $`p\equiv1\bmod24`$ in the interval $`[n_i,n_i+10000)`$, $`n_i=500000+48000i+100i^2`$, and take the ordered triple

```math
(p;1,(p+2)/3,p-1).
```

All three entries are squares by quadratic reciprocity ($`2,3,-1`$ are squares for $`p\equiv1\bmod24`$ and $`(p+2)/3\equiv2/3`$). Each adjacent ratio and its inverse has a representative at least $`p/4`$, which the program checks. Since all means agree, (2) applies.

Put $`x=\log p`$, $`t=T_p`$, $`z=(p+1)/(p-1)`$, $`N=p^2`$, $`g=h-2S(1)`$ and $`g_0=h-t-8x/p`$. Here $`h+J=x-C`$ and the missing Euler sums cancel in (1) (they equal $`x/(p^2-1)`$ at every $`u`$). At $`u=1`$ the first ordinary term vanishes, the other terms are at most $`T_p/2`$, so $`g_0\le g\le h`$. For the normalized adjacent variances $`A,B`$ (ratios $`b^{\pm1}`$, $`-b^{\pm1}`$) and the endpoint variance $`D`$ (ratio $`-1`$), (1) gives, using that the first ordinary terms are at most $`4x/p`$ (adjacent) or $`x/(p-1)`$ (endpoint) in each direction, and $`\eta<x/p`$,

```math
\frac gz\le A,B\le z\left(g+t+\frac{10x}p\right),\qquad
\frac{g+\log2}{z}\le D\le z\left(g+\log2+t+\frac{8x}p\right).
```

Broad bounds $`l\le A,B\le u<v\le D\le w<2l`$ are the same expressions with $`g`$ replaced by $`h`$ (upper) or $`g_0`$ (lower); the program checks $`0<l<u<v<w<2l`$. The correlation $`\rho=(D-A-B)/(2\sqrt{AB})`$ has $`\partial\rho/\partial D>0`$ and $`\partial\rho/\partial A`$ of the sign of $`B-A-D<0`$, similarly in $`B`$. Hence
```math
1+\rho\ \ge\ \frac{g+\log2}{2z^2(g+t+10x/p)}\ \ge\ P_-=\frac{h+\log2}{2z^2(h+t+10x/p)},
\qquad
1+\rho\ \le\ \frac{z^2(g+\log2+t+8x/p)}{2g}\ \le\ P_+=\frac{z^2(g_0+\log2+t+8x/p)}{2g_0},
```
because both middle expressions decrease in $`g`$ (as $`\log2>t+10x/p`$). Take $`M=128/((p-1)(4l-z(h+.70+t)))`$ ($`<10^{-5}`$). Then $`E\le.251M+10^{-25}`$ and (2) at $`s=x`$ gives
```math
\delta\in[\,G(P_--1)-e,\ G(P_+-1)+e\,],\qquad e=.334\left(\frac1p+x(.251M+10^{-25})\right),
```
since $`\max(G,1/2-G)<.334`$ for $`\rho\in(-1/2,0)`$.

`programs/distinct.py` carries this out in rational arithmetic: the first admissible prime by trial division; $`\log n=k\log2+\log(n/2^k)`$ by the series $`\sum_{j\ \rm odd\le49}2v^j/j`$ in $`v=1/3`$ and $`v=(n-2^k)/(n+2^k)`$, rounded down at $`10^{-22}`$ with $`10^{-19}`$ added for upper bounds (the omitted tails are below $`10^{-23}`$); the constants $`3.141592653589793<\pi<3.141592653589794`$ and $`2.41509273130<C<2.41509273132`$; $`G(P-1)=1/4-\arcsin(1-P)/(2\pi)`$ with $`\arcsin`$ given by 24 terms, adding $`2/4^{24}`$ for the upper bound (the coefficients are at most $`1`$ and the argument at most $`1/2`$); endpoints floored (lower) and floored plus one (upper) at scale $`10^{-12}`$. It checks $`1/2<P_-<P_+<1`$ and that consecutive intervals are disjoint. First and last results, in units of $`10^{-12}`$:

| Prime | Lower | Upper |
|---:|---:|---:|
| 500041 | 172531107429 | 172575642162 |
| 6232201 | 171438341820 | 171442048379 |

The smallest of the 99 gaps between a lower endpoint and the next upper endpoint is $`16747`$ units (between $`3208489`$ and $`3266401`$). So these are $`100`$ distinct densities, all above $`0.171438`$. Combined with the bound $`0.171425`$ of §5 for $`q\ge7\cdot10^9`$, every value taken only at moduli $`q\ge7\cdot10^9`$ lies below at least $`100`$ distinct values, so none of them is among the $`100`$ largest distinct values, ties included. This is the content of Theorem 2.

For the decimal constants, $`3.141592653589793<\pi<3.141592653589794`$ follows by Machin's formula with 14 terms each for the arctangents of $`1/5,1/239`$. One obtains $`2.41509273130<C<2.41509273132`$ from $`H_n-\log n-1/(2n)+1/(12n^2)`$ for Euler's constant at $`n=10000`$, error below $`1/(120n^4)`$ by Euler–Maclaurin ($`H_n`$ the harmonic sum).

## 7. Endpoint ratios and a restricted ranking

**Proved.** Uniformly for $`u\ne1`$,

```math
V(u)/(2\phi)=h+w(u)+O(\log^2 q/q).
```

Indeed in (1) with $`N=q^2`$ smoothing a first representative costs $`O(\log q/q^2)`$ and smoothing the missing prime powers costs $`O(\log^2 q/q^2)`$ by counting at most $`2\log q/\log p`$ powers per prime. Use (5)–(6) for the rest. We have $`h\sim\log q`$ by splitting the conductor subtraction at $`\sqrt{\log q}`$ and bounding the two parts by $`O((\log\log q)^2)`$ and $`O(\sqrt{\log q})`$. Also $`R=q^{o(1)},\phi=q^{1-o(1)}`$ by the product formulas, separating finitely many small primes. With $`s=\log q`$, (2) and the disk argument for the centered ordering give $`\delta=G(\rho)+O(q^{-1/2+o(1)})`$ even with means, since each boundary strip costs at most $`d/\sqrt{2\pi}+F`$ in the upper estimate by applying the lower comparison to its complement. Consequently

```math
\delta_q(a,b,c)=\frac16+
\frac{2w(a/c)-w(a/b)-w(b/c)}{4\pi\sqrt3\,h}
+O(h^{-2}).
\qquad (6a)
```

This follows by expanding the correlation then $`G`$ at $`-1/2`$. Except at the two ratios of Theorem 3, (6) gives $`w\le(\log3)/2+o(1)`$. Indeed the only conductor exception is $`D=2`$, giving the unit $`1+q/2`$ precisely for $`4\mid q`$. A single ordinary weight is at most $`\log3/3`$, and a missing Euler weight at most $`\log2/2`$.

Choose 100 primes $`b`$ in $`[\log^2 q,2\log^2 q]`$ coprime to $`q`$, possible eventually by the prime number theorem and $`\omega(q)\le\log q/\log2`$. Use $`(1,b,-1)`$. At $`-1`$ the error from $`\log2`$ in $`w`$ is $`O(\log q/\sqrt q)`$ by the proof of (6), since parity has already used the small slot. At $`b,-b`$ the respective weights are $`x=\log b/b`$ and zero up to $`O(b\log q/q)`$. In fact inverse representatives are at least $`(q-1)/b`$, $`D\ge q/(b+1)`$, and clearing denominators gives $`Pp^e\ge(q-1)/(b+1)`$ for Euler powers, as $`p\ne b`$. Sum the geometric tails.

Thus the leading numerator in (6a) tends to $`2\log2>\log3`$. To ensure distinctness use the unexpanded correlation

```math
\frac{-h+\log2-x}{2\sqrt{h(h+x)}}+O(q^{-1/2+o(1)}).
```

Its main term has derivative in $`x`$ of magnitude asymptotic to $`1/(4h)`$. Distinct weights differ by at least a constant times $`(\log\log q)/\log^4 q`$ by differentiation. The resulting Gaussian gaps dominate the errors. This proves the endpoint claim.

### Geometric triples

For any sufficiently large prime $`p\equiv3\bmod8`$ for which every odd prime through 2000 is a nonsquare, pool the triples $`(a,ar,ar^2)`$ over $`q=p^k,k\ge1`$, with $`a,r`$ units and $`r^2\ne1`$. Such primes exist infinitely often by choosing $`(p/\ell)=-(-1)^{(\ell-1)/2}`$ for each such odd prime and applying reciprocity, CRT and Dirichlet. The **100 highest distinct values** come from $`r=-\ell^j`$ and its inverse with any $`a`$, taking $`1\le k\le K`$ in this table.

| $`\ell`$ | $`j`$ | $`K`$ |
|---:|---:|---:|
| 2 | 1 | 34 |
| 2 | 2 | 8 |
| 2 | 3 | 2 |
| 3 | 1 | 24 |
| 3 | 2 | 2 |
| 5 | 1 | 12 |
| 7 | 1 | 8 |
| 11 | 1 | 4 |
| 13 | 1 | 3 |
| 17 | 1 | 1 |
| 19 | 1 | 1 |
| 23 | 1 | 1 |

**Proof.** The adjacent variances agree exactly, so the Gaussian argument is $`-1+V(r^2)/(2V(r))`$. Uniformly in $`k`$,

```math
w(u)=(\log2){\bf1}_{u=-1}+
\Lambda([u])/[u]+\Lambda([u^{-1}])/[u^{-1}]+O(\log p/p)
```

since $`J\le\log p/(p-1)`$ and the two missing Euler sums total at most $`2\log p/(p-1)^2`$. Thus

```math
2\pi\sqrt3\log p\,(\delta-1/6)
=\frac{w(r^2)-w(r)}k+O(1/\log p)
```

by (6a). Here $`-1`$ is a nonsquare and the larger representative of $`r^{\pm2}`$ is at least $`\sqrt q`$ since their product exceeds 1 and is 1 modulo $`q`$. If the smaller exceeds 2000, the leading score is at most $`\log(2000)/2000+o(1)`$. For $`k>200`$ it is at most $`(\log2)/201+o(1)`$. Both are below .004.

Invert if necessary to take $`r^2=n\bmod q`$, $`2\le n\le2000`$. To clear .004 eventually requires a prime power, necessarily $`n=\ell^{2j}`$ by the imposed signs including that of 2. The roots are $`\pm\ell^j`$ because only one of the two factors can be divisible by $`p`$. The positive root incurs a larger adjacent weight than the endpoint. The negative root and its inverse have representatives $`\gg q`$ with constants depending only on this finite set, so the surviving score is $`\lambda=\log\ell/(k\ell^{2j})`$.

Each entry gives one exact density. For the centered vector, common multiplication rotates each circle and inversion conjugates it. The latter preserves square status, and reversing the geometric triple is inversion followed by multiplication by the square $`a^2r^2`$. Changing $`a`$ by a nonsquare switches both statuses in this cyclic unit group, negating all mean differences. By central symmetry this reverses the ordering and hence preserves the density.

For the finitely many survivors, (1) and (2) with the strip estimate give

```math
\delta=G\left(-\frac12+\frac{\lambda}{2(\log p-C/k)}\right)
 +o((\log p)^{-2}).
```

Indeed the adjacent normalized variance is $`k\log p-C+O(\log p/p)`$ and the endpoint adds $`k\lambda`$ up to the same error. Thus sort by decreasing $`\lambda`$, breaking ties by increasing $`k`$ since $`C>0`$ and the gap then has order $`(\log p)^{-2}`$. Different primes cannot tie by unique factorization.

**Computed.** `programs/order.py` factors all possible square roots through $`\lfloor\sqrt{2000}\rfloor`$ and groups by $`(\ell,k\ell^{2j})`$. It compares scores by cross powers, restricting to scores higher than $`(\log2)/144>.004`$. The first 102 are in `output/order.txt`. The winner uses $`(2,1,1)`$ in $`(\ell,j,k)`$ coordinates. Ranks 7 and 8 use $`(2,2,1),(2,1,4)`$, ranks 100–102 use $`(11,1,4),(5,1,13),(2,1,35)`$. No starting prime is computed. The geometric ranking concerns the specified pool only.

## 8. Sources and limits

1. A. Hamieh, H. Kadiri, G. Martin and N. Ng, [Comparative Prime Number Theory Problem List](https://arxiv.org/pdf/2407.03530v1#page=8), 2024, pp. 1–2, 8.
2. L. H. Gallego, [The most biased three-way prime number races](https://doi.org/10.5281/zenodo.24734917), 2026, §§1, 5–6 and Appendix A. The text of the eight-page record was available in a saved extraction. The ranking is statistical. We did not inspect its data archive or repeat the simulation.
3. D. Fiorilli and G. Martin, [Inequities in the Shanks–Rényi prime number race](https://arxiv.org/pdf/0912.4908), §§2–3, 5 and Table 8. We use the analytic theory. We did not audit the numerical integrations.
4. Y. Lamzouri, [Prime number races with three or more competitors](https://arxiv.org/pdf/1101.0836), §§1–3. See also J. Lin and G. Martin, [Densities in certain three-way prime number races](https://arxiv.org/abs/1908.10902), for the equal-squares setting.
5. A. Feuerverger and G. Martin, [Biases in the Shanks–Rényi prime number race](https://arxiv.org/abs/math/9910184), especially the distribution and symmetries.

We use the limiting law as a theorem. We have not checked its original proof in full, verified GRH or LI, or evaluated the remaining races exhaustively.

**Not read or not checked.** The cited papers were not re-read for this version; the limiting law, the standard explicit-formula inputs, the prime number theorem and Dirichlet's theorem are used as published. Gallego's data archive and simulation were not inspected, the two-way numerical integrations of [3] were not audited, and no effective starting prime is computed for §7. `programs/analytic.py` confirms the hand-computed tables in double precision with explicit margins; it is not an interval-certified enclosure, unlike `certify.py`, `middle.py` and `distinct.py`. The global top 100 and its order are open. Search coverage is recorded in the README.

## Changes

Version 2, 2026-12-31. Corrections by Anthropic Claude after a review by a separate OpenAI Codex session, the same kind of system as the author.

- Section 3: the Bessel constant $`.655`$ was wrong ($`.655^2(2.1+1/4)>1`$). Replaced by $`.650`$ with a direct derivation; the density estimate $`E`$ is unchanged.
- Section 5, first block (moduli 1000–1320): (3) gives only $`.4716`$, not below $`.45`$ (the printed $`.480`$ was also not). Now bounded by (4) on $`1\le r\le2`$: $`\delta<.4435`$.
- Section 5, analytic tail: the minimum totient for $`R=2^j`$ was wrong (the 2-part $`8`$ is strictly better than $`4`$; $`R=64`$ is attained at $`q=9240`$, $`R=1024`$ already at $`q=7\,138\,971\,840`$). The proposed parameters for $`R\ge1024`$ failed. The tail term $`T_q`$ was dropped from $`u_*`$ for $`q\ge5000`$. All three repaired and re-tabulated; $`q=9240`$ is now covered by `middle.py`.
- Theorem 2: the claim that every density for $`q\ge7\cdot10^9`$ is below $`0.171`$ is dropped (open). Proved instead: below $`0.171425`$. The witnesses of §6 were replaced by tighter intervals (primes from $`500041`$ to $`6232201`$), whose 100th value exceeds $`0.171438`$, so the same cutoff $`q<7\cdot10^9`$ holds for the 100 largest distinct values.
- `middle.py`: conductor classes now add to, rather than overwrite, the missing-power sums; the 4000 moduli still pass. `analytic.py` is new.
- Round 2 (review of version 2 by a second separate OpenAI Codex session; these repairs by Anthropic Claude were not reviewed again): the strip coefficient $`.084`$ is false at $`a=.41`$ (needs $`.088`$; bound for $`q=9240`$ is $`.29665`$); the rounded ratios $`.2078`$, $`.15796`$, $`.16361`$ for $`\varphi(q)/q`$ were rounded the wrong way and are replaced by the exact fractions $`16/77`$, $`442368/2800733`$, $`110592/676039`$ (the fixed totient bounds still hold); the value $`5.237`$ for $`q=9240`$ is $`5.2382`$. `analytic.py` now checks the coefficient and the exact fractions; its printed parameter values are nearest-rounded diagnostics, the paper uses the safe values.
- Unchanged: Theorem 1 (cutoff $`420`$, the list of $`41`$ moduli) and Theorem 3.

Version 1, 2026-12-27. Initial conditional finite exclusions, witness intervals and restricted rankings. The full ranking remained open.
