# Two-sided logarithmic estimates for powers of infinite Blaschke products

2026-12-27 (version 1)

> **Status.** AMR-2026-344, version 1. Partial answer. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-3037](../../reviews/ANS-3037-codex-review-AMR-2026-344.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. The reviewer independently checked the exact identities through degree 24 and solved the four-group example. The overlap reviewer checked the contact identity through degree 64. No proof repair was required. The publication edits were not reviewed again. [Borichev, Fouchet and Zarouf](https://arxiv.org/pdf/2401.17520v1#page=5) proved the finite-product bounds. [Szehr and Zarouf](https://arxiv.org/pdf/2607.19026#page=29) return to finite products in their appendix. [Charpentier, Espoullier and Zarouf](https://arxiv.org/pdf/2611.38611#page=12) treat generic functions composed with finite products. No human has checked anything. There is no formal proof or claim of novelty.

## 1. Question and result

For a Blaschke product $`B`$ put

```math
A_B(n)=\sup_{k\ge0}\left|\int_0^{2\pi} B(e^{it})^n e^{-ikt}\,\frac{dt}{2\pi}\right|,\qquad n=1,2,\ldots .
```

This is the supremum of the absolute Taylor coefficients of $`B^n`$. Indeed radial integration extracts the coefficient times $`r^k`$ for $`k\ge0`$ and gives zero for negative frequencies, so bounded convergence as $`r\uparrow1`$ gives the assertion. A unimodular normalization of the factors has no effect. We use the factor $`(z-a)/(1-\bar a z)`$ up to such a constant. Comparability means upper and lower bounds by fixed positive multiples. Borichev, Fouchet and Zarouf [1, §2, Remark, item (2) after Theorem 2, p. 5] ask

> Is there an infinite Blaschke product $`B`$ such that for $`n\geq 1`$ we have
>
> ```math
> \|\widehat{B^n}\|_{\ell^\infty}\asymp\frac1{\log(n+1)}\ ?
> ```

**Theorem (proved).** Let $`D_j>0`$ be nonincreasing, with $`\sum_{j\ge1}D_j<\infty`$ and $`\beta=\inf_j D_{j+1}/D_j>0`$. There is an infinite Blaschke product with zeros accumulating only at $`1`$ such that

```math
A_B(n)\asymp \frac{D_J}{2^J},\qquad
J=\lceil\log_2\log n\rceil,\qquad n\ge3 .
```

Here $`\log`$ is natural. Constants may depend on the sequence. For example, with $`p>1`$ the following orders hold for all sufficiently large powers.

| Sequence $`D_j`$ | Order of $`A_B(n)`$ |
|---|---|
| $`2^{-(p-1)j}`$ | $`(\log n)^{-p}`$ |
| $`(j+1)^{-p}`$ | $`1/(\log n\,(\log\log n)^p)`$ |
| $`1/((j+2)(\log(j+2))^p)`$ | $`1/(\log n\,\log\log n\,(\log\log\log n)^p)`$ |

These follow by the integral test and $`\log n\le2^J<2\log n`$. The exact order in the question remains open here. Section 6 gives a restriction on one way of seeking the lower bound.

For a fixed finite product with nonzero zeros, [1, Theorems 1 and 2] relates the power law to the maximal order of contact of the phase with a line and realizes every integer order at least three. We need increasing orders in a single product. We adjust each group of zeros to include the phase from all other groups, and estimate the integrals with constants uniform in the order.

## 2. A local construction

Use a variable $`u`$ in the upper half-plane. A monic polynomial $`P`$ with zeros $`w`$ there gives a phase derivative on the real axis

```math
\frac{P'Q-PQ'}{iT}=\sum_w\frac{2\Im w}{(u-\Re w)^2+(\Im w)^2},
\qquad Q(u)=\overline{P(\bar u)},\quad T=PQ .
```

This follows by logarithmic differentiation of $`P/Q`$.

**Lemma.** Let $`d\ge1`$ be an integer, $`R=100d`$, and let $`h`$ be analytic on a neighborhood of the closed disk of radius $`R`$, real on the real axis, with $`h(0)=0`$ and $`\sup |h'|\le\eta d`$ there for a sufficiently small absolute $`\eta>0`$. There is a continuously chosen monic polynomial of degree $`d`$ with labeled simple upper half-plane roots satisfying

```math
1/4\le |w_\nu|\le 10,\qquad
\Im w_\nu\ge \tfrac12\Im w_\nu^0,\qquad
\sum_\nu\Im w_\nu^0=(d+1)/2 ,
```

where the initial roots $`w_\nu^0`$ depend only on $`d`$. On $`|u|\le R/2`$ we have

```math
(P'Q-PQ')/i-(2d+h')T=-u^{2d}A(u),\qquad |A-2d|\le d/2
```

with $`A`$ analytic.

**Initial choice.** Put

```math
q_d(s)=\sum_{k=0}^d\frac{(2d-k)!}{k!(d-k)!}s^k,\qquad
P_0(u)=(2id)^{-d}q_d(2idu).
```

The coefficient of $`s^m`$ in $`e^s q_d(-s)`$ multiplied by $`m!/d!`$, for $`0\le m\le 2d`$, is

```math
\sum_{k=0}^m(-1)^k {m\choose k}{2d-k\choose d}
=[y^d]\,y^m(1+y)^{2d-m}.
```

This equals the corresponding scaled coefficient of $`q_d`$. Thus $`P_0/Q_0`$ agrees up to a constant factor with $`e^{2idu}`$ through degree $`2d`$. Taking the logarithmic derivative and comparing leading coefficients gives exactly

```math
(P_0'Q_0-P_0Q_0')/i-2dP_0Q_0=-2d u^{2d}.
```

In particular all roots are simple since zero is not a root. Direct substitution of the factorial formula into the recurrence $`q_0=1`$, $`q_1=2+s`$, $`q_r=(4r-2)q_{r-1}+s^2q_{r-2}`$ verifies it. It follows that for $`\Re s\ge0`$, $`s\ne0`$, each $`q_r/(s q_{r-1})`$ has positive real part, since each ratio after the first is $`(4r-2)/s`$ plus the reciprocal of the previous one. Hence the initial roots lie above the real axis. Their sum is $`i(d+1)/2`$ by the next-to-leading coefficient.

For the upper bound, the leading principal characteristic polynomials of the tridiagonal matrix with diagonal $`2r-2d`$ for $`0\le r<d`$ and both entries on link $`r-1,r`$ equal to $`i\sqrt{r(2d+1-r)}`$ are

```math
p_r(s)=\sum_{k=0}^r\frac{r!}{k!}{2d-k\choose r-k}s^k.
```

Indeed $`p_0=1`$, $`p_1=s+2d`$, and coefficient comparison gives the determinant recurrence $`p_{r+1}=(s+2d-2r)p_r+r(2d+1-r)p_{r-1}`$. Thus $`p_d=q_d`$, and the absolute row sums are at most $`6d`$.

For the lower bound choose a root $`s`$ of smallest modulus. The coefficient ratio gives $`s q_d''-(2d+s)q_d'+d q_d=0`$, so at this root

```math
2d+\Re s=2\sum_{\zeta\ne s}\Re\frac{s}{s-\zeta}\le d-1 .
```

Indeed $`|s|\le|\zeta|`$ implies $`2\Re(s\overline{s-\zeta})\le |s-\zeta|^2`$. Thus all initial roots in the $`u`$ coordinate have modulus between $`1/2`$ and $`3`$.

**Adjustment.** Write $`[\,]_+`$ for the regular part of a Laurent expansion at zero and $`[\,]_{<m}`$ for Taylor truncation below degree $`m`$. With time $`0\le s\le1`$ start at $`P_0`$ and solve

```math
S=[hT/u^{2d}]_+,\quad b=-S(0),\qquad
\dot P Q-P\dot Q=i[(h+b)T]_{<2d}.
```

The map from $`\dot P`$ of degree below $`d`$ to the left side is real-linear between spaces of dimension $`2d`$, the target consisting of polynomials of degree below $`2d`$ with purely imaginary coefficients. Coprimality of $`P,Q`$ gives injectivity by divisibility. Thus the coefficient equation is a smooth ordinary differential equation while the roots stay above the axis.

The degree $`2d`$ term of $`(h+b)T`$ is zero by monicity. Dividing by $`iT`$ at zero therefore gives $`h+b+O(u^{2d+1})`$. Differentiating in $`u`$ yields the time derivative of the phase derivative. Integration and the initial identity give vanishing through degree $`2d-1`$ for

```math
W=(P'Q-PQ')/i-(2d+s h')T,\qquad
W/u^{2d}=-2d-s[h'T/u^{2d}]_+ .
```

The equality follows by taking regular parts. While all moduli are below $`10`$, we have $`|T/u^{2d}|\le(1+10/R)^{2d}\le e^{1/5}`$ on the outer circle. The Cauchy integral there for the regular part, using $`|h|\le R\eta d`$, gives on the half-radius disk

```math
|W/u^{2d}+2d|\le C\eta d,\qquad
|S(u)-S(0)|\le C\eta d |u|.
```

For the second inequality subtract the kernels at $`u`$ and zero. At any root $`w`$, $`P'(w)Q(w)=iW(w)`$ and $`\dot P(w)Q(w)=-i w^{2d}(S(w)-S(0))`$. Hence

```math
\dot w=V(w),\qquad V(u)=\frac{S(u)-S(0)}{(W/u^{2d})(u)}.
```

For small $`\eta`$ this field is analytic, real on the real axis, bounded by $`C\eta|u|`$ on the half-radius disk and has derivative bounded by $`C'\eta`$ on the quarter-radius disk by Cauchy's estimate. Thus $`|\Im\dot w|\le C'\eta\Im w`$ and $`|\dot w|\le C\eta|w|`$. Integration keeps imaginary parts and moduli within factors of two of their initial values, closing the bound on the moduli. A multiple root would force $`W(w)=0`$ away from zero, impossible by the estimate. The coefficient trajectory stays bounded with all limiting polynomials coprime to their reflections. Continuation and continuous dependence for the equation now give the lemma, taking $`A=-W/u^{2d}`$ at time one. The labeling follows the simple roots from their fixed initial positions.

## 3. Choosing the zeros together

Scale the sequence by a common constant so $`1000\sum D_j<1/10`$. Put

```math
d_j=2^j,\quad L_j=D_j/d_j,\quad M_j=d_j/L_j,\quad
t_j=1000\sum_{\ell\ge j}D_\ell,\qquad
u_j=\frac{\tan((t-t_j)/2)}{L_j}.
```

Use only $`j\ge j_0`$ for a sufficiently large fixed $`j_0`$. In group $`j`$ a zero $`w`$ of the lemma corresponds to

```math
a=e^{it_j}\frac{1+iL_j w}{1-iL_j w},\qquad
1-|a|^2=\frac{4L_j\Im w}{|1-iL_j w|^2}.
```

Indeed $`u_j=-i(e^{-it_j}z-1)/(L_j(e^{-it_j}z+1))`$ maps the disk onto the upper half-plane. Each quotient $`(u_j-w)/(u_j-\bar w)`$ becomes a disk factor up to a constant. For $`|w|\le10`$ and $`j_0`$ large we have $`|a|\ge1/2`$, $`1-|a|\le40L_j`$ and $`|\arg a-t_j|\le40L_j`$ by the displayed formula and the power series for the logarithm.

First retain groups $`j_0,\ldots,m`$. Allow each labeled variable to range over $`|w|\le10`$, $`\Im w\ge\Im w_\nu^0/2`$. This gives a compact convex set. The phase derivative in $`t`$ from a zero $`a=r e^{i\alpha}`$ is

```math
P_r(t-\alpha)=\frac{1-r^2}{(1-r e^{i(t-\alpha)})(1-r e^{-i(t-\alpha)})}.
```

Write $`G_j(u)`$ for the sum from all other groups multiplied by $`dt/du=2L_j/(1+L_j^2u^2)`$, where $`t=t_j+2\arctan(L_j u)`$.

For $`|u|\le100d_j`$, even complex, $`|t-t_j|\le300D_j`$. If $`\ell\ne j`$, then $`s_{j\ell}=|t_j-t_\ell|\ge1000\max(D_j,D_\ell)`$. Both denominator factors for a zero of that group have modulus at least $`c s_{j\ell}`$. Indeed $`|t-\alpha|`$ lies between $`0.66s_{j\ell}`$ and $`1.34s_{j\ell}`$, and $`1-e^{\pm i(t-\alpha)}`$ has modulus at least $`|t-\alpha|/2`$ by the exponential series. The radial change costs at most $`40L_\ell e^{0.14}`$. Thus $`G_j`$ is analytic there and

```math
|G_j|\le C L_j \sum_{\ell\ne j}\frac{D_\ell}{s_{j\ell}^2}
\le C L_j/D_j=C/d_j .
```

For the second estimate integrate $`|y-t_j|^{-2}`$ over the disjoint intervals of lengths $`D_\ell`$ centered at $`t_\ell`$, $`\ell\ne j`$. Each integral is comparable to its summand and their union avoids $`|y-t_j|<D_j`$.

Choose the primitive vanishing at zero of

```math
h_j'(u)=\frac{2d_j}{1+L_j^2u^2}-2d_j-G_j(u).
```

Then $`\sup |h_j'|/d_j\le C(D_j^2+d_j^{-2})`$. We can increase $`j_0`$ to meet the lemma simultaneously in all groups, independently of $`m`$. Replace each group's roots by those from the lemma using these exterior data. This is a continuous self-map of the compact convex set, so Brouwer's theorem supplies a fixed point.

Take a diagonal subsequence of such fixed points as $`m\to\infty`$, converging in every fixed group. The resulting zeros satisfy

```math
\sum_{\nu=1}^{d_j}(1-|a_{j\nu}|)\asymp L_j\sum_\nu \Im w_{j\nu}\asymp D_j.
```

The lemma gives the lower bound and the modulus bound gives the upper one. They form a Blaschke sequence accumulating only at $`1`$. For completeness, each normalized factor $`b_a=(|a|/a)(a-z)/(1-\bar a z)`$ satisfies $`1-b_a=(1-|a|)(1+ze^{-i\alpha})/(1-\bar a z)`$. Thus the product converges locally uniformly in the disk and across every closed boundary arc avoiding $`1`$ in a sufficiently small neighborhood. It is nonzero at zero, bounded by one in the disk and unimodular on those arcs. Its phase derivative $`g`$ is the sum of the kernels above, with derivatives converging locally there by the same denominator bounds. In each fixed chart the exterior sums converge uniformly on the indicated disk by the summable majorant. Hence the lemma's identity passes to the limit, including its analytic bound by the Cauchy formula for the regular part.

In the chart of group $`j`$ omit subscripts. Adding $`G_j`$ and changing variables back to $`t`$ gives

```math
f(u)=\frac{g(t)}{M}=1-\frac{u^{2d}H(u)}{T(u)},\qquad
H(u)=\frac{(1+L^2u^2)A(u)}{2d}.
```

Here $`T>0`$ on the real axis and $`1/2\le |H|\le2`$ on $`|u|\le50d`$ after increasing $`j_0`$. This formula accounts for the exterior phase even in the lowest Taylor coefficients.

## 4. Lower estimate

On the real interval $`|u|\le1/8`$, every root is at distance at least $`1/8`$ by the lemma. Thus $`|f-1|\le 2(8|u|)^{2d}`$. Choose $`j=J`$ for $`n`$ large and $`a=\rho L_J`$ with $`\rho=1/64`$. On $`|t-t_J|\le a`$ we have $`|u|\le\rho`$, so a continuous local phase $`\psi`$ satisfies

```math
n|\psi(t)-\psi(t_J)-M_J(t-t_J)|\le 2n\rho d_J(8\rho)^{2d_J}=o(1)
```

since $`n\le e^{d_J}`$. Replacing $`nM_J`$ by its nearest integer $`k`$ costs at most $`a/2`$ in the phase. After constant rotation the real part of $`B^n e^{-ikt}`$ is at least $`1/2`$ on this interval for large $`n`$.

The periodic tent $`w(t)=\max(1-|t-t_J|/a,0)`$ using circular distance has Fourier coefficients with absolute sum one. Indeed the centered tent is the periodic convolution of two indicators of $`[-a/2,a/2]`$ divided by $`a`$ using ordinary length measure, so the coefficients are nonnegative and sum to its value at zero by Parseval. Translation preserves their moduli. Expanding this absolutely convergent series gives

```math
A_B(n)\ge\left|\int_0^{2\pi}w(t)B(e^{it})^n e^{-ikt}\frac{dt}{2\pi}\right|
\ge\frac{a}{4\pi}.
```

This localization prevents cancellation by the rest of the circle.

## 5. Upper estimate

**Analytic estimate.** Fix $`K=1000`$. If an analytic function $`F`$ on the closed disk of radius $`8K`$ has modulus at most $`C_0^d`$ there and at least $`c_0^d`$ at some $`|u_0|\le K`$, where $`0<c_0<1<C_0`$ are fixed, then for $`0<\delta<1`$

```math
\left|\{u\in[-K,K]:|F(u)|\le\delta C_0^d\}\right|\le C\delta^{c/d}.
```

Also there are at most $`Cd`$ distinct zeros on this interval. To see both statements, interpolate at $`N=\lceil C_1d\rceil`$ distinct points in the interval. At $`u_0`$ the remainder has modulus at most $`2C_0^d(2/7)^N`$, by integrating $`F(z)/(z-u_0)`$ times $`\prod_r(u_0-u_r)/(z-u_r)`$ on the outer circle with factor $`1/(2\pi i)`$. Choose $`C_1`$ so this is at most $`c_0^d/2`$, which precludes $`N`$ zeros. If the sublevel set has length $`b>0`$, take $`N`$ points in it separated by $`b/(2N)`$ by successively deleting intervals of length $`b/N`$. In their increasing order the sum of absolute Lagrange weights is bounded by

```math
\sum_{r=0}^{N-1}\frac{(4KN/b)^{N-1}}{r!(N-1-r)!}
=\frac{(8KN/b)^{N-1}}{(N-1)!}\le(C_K/b)^{N-1}.
```

The lower bound at $`u_0`$ now gives $`b\le C_K(2\delta(C_0/c_0)^d)^{1/(N-1)}`$, as required.

**Central arcs.** Increase $`j_0`$ so $`16K<50d_j`$ and the arcs $`|u_j|\le K`$ around the centers are disjoint, which follows from their half-lengths $`2\arctan(KL_j)\le 2KL_j`$ and the center spacing. On $`|u|\le16K`$ we have $`|T|\le(16K+10)^{2d}`$, and $`T(0)\ge4^{-2d}`$. For real $`v`$ apply the estimate to

```math
F_v=\frac{(1-v)T-u^{2d}H}{1+|v|}.
```

The upper bound is $`C_0^d`$ uniformly. If $`|1-v|/(1+|v|)\ge\epsilon^d`$, use zero as the evaluation point. Otherwise for small fixed $`\epsilon`$ we have $`|v|\le 2`$ and $`\epsilon^d11^{2d}<1/12`$, so evaluation at one gives modulus at least $`1/12`$. Since $`F_v=(f-v)T/(1+|v|)`$ on the interval, we get

```math
\left|\{u\in[-K,K]:|f(u)-v|\le\delta\}\right|\le C\delta^{c/d}.
```

Also $`T^2 f'=u^{2d}HT'-(u^{2d}H)'T`$ is analytic and bounded by $`C^d`$ on the disk of radius $`8K`$ by Cauchy's estimate. Its coefficient of degree $`2d-1`$ is $`-2dH(0)T(0)`$, giving modulus at least $`c_0^d`$ somewhere on the unit circle by coefficient extraction. The zero count therefore partitions the real interval into at most $`Cd`$ pieces of monotonicity of $`f`$.

Set $`v=k/(nM)`$, $`\delta=n^{-1/2}`$. The sublevel set contributes at most $`CL n^{-c/(2d)}`$ to the Fourier integral since $`dt/du\le2L`$. Its complement consists on each monotone piece of at most two intervals with monotone phase derivative $`ng-k`$ of magnitude at least $`nM\delta`$. Integration by parts bounds an integral with monotone derivative of magnitude at least $`b`$ by $`4/b`$, using the variation of its reciprocal. Thus the total on this arc is bounded by

```math
CL n^{-c/(2d)}+Cd/(nM\delta)\le C L\exp(-c'\log n/d).
```

**Gaps.** For $`b=2r`$ direct differentiation gives

```math
P_r''(s)=\frac{(1-r^2)b\{b(1-\cos s)(2+\cos s)-(1-r)^2\cos s\}}
{((1-r)^2+b(1-\cos s))^3}.
```

For $`r\ge1/2`$ and $`10(1-r)\le |s|\le\pi`$ this is at least $`c(1-r)/|s|^4`$, since $`2s^2/\pi^2\le1-\cos s\le s^2/2`$. Outside all central arcs the circular distance from any center is at least $`2\arctan(KL_j)\ge K L_j`$ for large $`j_0`$, so every zero satisfies the separation just used. In the gap between groups $`j+1`$ and $`j`$, all zeros of group $`j`$ are within angular distance $`1040 D_j`$. Their mass gives $`g''\ge c D_j^{-3}`$. On the long remaining arc a fixed group gives $`g''\ge c_B>0`$.

If $`g''\ge b_0>0`$, the set $`|g'|<s`$ has length at most $`2s/b_0`$. On either remaining interval the phase derivative is monotone with derivative of magnitude at least $`ns`$. Remove the part where $`|ng-k|<\sqrt{ns}`$, of length at most $`2/\sqrt{ns}`$, and apply the preceding integration by parts bound on each side. Choosing $`s=b_0^{2/3}n^{-1/3}`$ gives $`C(nb_0)^{-1/3}`$ in all. Exhaustion by closed intervals handles the end at the accumulation point. The total over gaps is $`O_B(n^{-1/3})`$ by summability.

**Summation.** We have obtained uniformly in frequency

```math
A_B(n)\le C_B n^{-1/3}+C\sum_{j\ge j_0} L_j e^{-c'\log n/2^j}.
```

For $`j\ge J`$ the widths are at most $`2^{J-j}L_J`$. For $`j=J-r<J`$ the summands are at most $`L_J(2/\beta)^r\exp(-c'2^{r-1})`$, summable in $`r`$ after division by $`L_J`$. Also $`L_J\ge D_1\beta^{J-1}2^{-J}`$ dominates $`n^{-1/3}`$ for large $`n`$. This proves the theorem since each remaining power has a nonzero coefficient.

## 6. A restriction at the requested order

In this construction $`D_j\asymp1`$ would cost a divergent Blaschke sum by Section 3. The next argument concerns arbitrary Blaschke products.

**Proposition (proved).** Let $`B`$ be a Blaschke product. If $`\lambda_m\to+\infty`$, $`|c_m|=1`$, $`\delta_m\downarrow0`$, then on any fixed interval of angles of length at most $`2\pi`$,

```math
\log(1/\delta_m)\,
\left|\{t:|B(e^{it})-c_m e^{i\lambda_m t}|\le\delta_m\}\right|\longrightarrow0 .
```

Here length means Lebesgue measure. In particular, approximating by one such phase with error $`O(1/n)`$ on a set of length comparable to $`1/\log n`$ cannot give the desired estimate when the slopes tend to infinity. The proposition concerns a mechanism used in Section 4 on a single interval. A Fourier lower bound by itself supplies no such approximation in this argument.

**Proof.** Cover the interval by finitely many subintervals each strictly inside the circular arc of a rotated open unit half-disk $`\Omega`$, choosing the diameter to avoid all nonzero zeros. Use the matching branch of $`\log z`$ and put $`F_m=B-c_m z^{\lambda_m}`$. These functions are bounded by two and converge locally uniformly to $`B`$. Choose $`a\in\Omega`$ with $`B(a)\ne0`$. Let $`\omega`$ be harmonic measure from $`a`$ and $`G(a,w)=-\log|\phi(w)|`$ for a conformal map $`\phi:\Omega\to\mathbb D`$ with $`\phi(a)=0`$. On compact subarcs of the circular boundary the density of $`\omega`$ is positive and continuous. Indeed after rotation to the upper half-disk, $`((1+z)/(1-z))^2`$ maps it to the upper half-plane, followed by a Möbius map onto the disk.

For bounded analytic $`U`$ with $`U(a)\ne0`$, the disk mean formula after mapping to the disk gives

```math
\log|U(a)|+\sum_{U(w)=0}G(a,w)\le\int\log|U|\,d\omega .
```

To see this, remove the finitely many zeros inside circles of radius $`r<1`$ avoiding zeros by division by the corresponding radius-$`r`$ Blaschke factors. Apply the harmonic mean formula to the logarithm of the remaining modulus, then let $`r\uparrow1`$ using Fatou's lemma on a constant minus the logarithm. Boundary values here exist almost everywhere by the bounded analytic boundary limit theorem.

Equality holds for $`B`$. For a single factor remove its zero in $`\Omega`$, if present, by division by the disk factor in the mapped variable. The remaining log modulus is harmonic and continuous up to the boundary, so the identity holds. A zero at zero on the diameter can be handled separately by the same identity for $`\log|z|`$ via $`\log|z+i\epsilon|`$ in the rotated upper half-disk and monotone convergence as $`\epsilon\downarrow0`$. Summation is valid by nonnegativity of the Green terms and of the negative boundary logarithms. Every finite collection of interior zeros persists with multiplicity in small neighborhoods for $`F_m`$ by Rouché's theorem. Thus

```math
\liminf_m\int\log|F_m|\,d\omega\ge\int\log|B|\,d\omega .
```

Let $`l_H(z)=\max(\log|z|,-H)`$ for $`H>0`$. On the diameter the truncated integrals converge by bounded convergence. On the circular arc $`I`$ the integral of $`l_H(F_m)`$ converges to

```math
\omega(I)\int_0^{2\pi} l_H(1-e^{iy})\,\frac{dy}{2\pi}.
```

In fact $`|B|=1`$ almost everywhere there. Uniformly approximate the continuous function of the phase difference by trigonometric polynomials. Each nonconstant mode integrates to zero in the limit by the Riemann–Lebesgue lemma with fixed integrable weight from the density and a power of $`B`$, independently of the constant rotations. This mean decreases to zero since $`\log|1-e^{iy}|`$ has mean zero, by taking the limit from $`\log|1-r e^{iy}|`$ with $`r\uparrow1`$ and using the integrable bound $`C+|\log |y||`$ on $`[-\pi,\pi]`$. The last lower bound on the untruncated integrals therefore gives

```math
\lim_{H\to\infty}\limsup_m\int(l_H(F_m)-\log|F_m|)\,d\omega=0.
```

On the indicated small-value set the integrand is at least $`\log(1/\delta_m)-H`$ for large $`m`$. The density lower bound on each chosen subarc proves the assertion. For an infinite product and fixed slope and rotation one also gets the conclusion by integrability of the single boundary logarithm, since equality to a monomial on the half-disk would preclude its infinitely many zeros by continuation along paths in the punctured disk. We make no uniform assertion over varying bounded slopes and rotations.

## 7. Checks and scope

**Exact finite checks.** For every degree 1 through 24, `programs/contact.py` checks all the leading tridiagonal determinants and the polynomial phase identity by rational arithmetic. It solves the real coefficient equation for the first variation at the initial polynomial with $`L=1/16`$ and an exterior zero $`5+2i`$ in the scaled chart. It checks the result against the root equation by reducing $`\dot P+VP'`$ modulo $`P`$. Doubling the initial slope and dropping the constant adjustment each fail in all 24 degrees.

**Numerical check.** `programs/groups.py` uses four groups of degrees 1, 2, 3 and 4. It transforms each zero into each receiving chart and sums the Taylor coefficients of the kernels directly, using $`-2\Im(w^{-k-1})`$ for degree $`k`$. A simultaneous Newton solve in the real and imaginary parts of the roots gave maximum absolute residual below $`10^{-9}`$ over the 20 equations after six steps. Both the starting configuration and omission of the exterior terms at the adjusted configuration gave maximum residual above $`10^{-4}`$. These floating-point tests are illustrative. The proof uses neither computation. No numerical limit of infinite products or asymptotic coefficient maxima was checked.

**Source and search scope.** The definitions in [1, pp. 1–2], Theorems 1 and 2, the question on p. 5 and the construction in §5.1 were compared with this problem. On 2026-12-29 JST the search covered the title, identifier, authors and combinations of *infinite Blaschke product*, *powers*, *Fourier coefficients*, *inner functions*, *logarithmic decay* and *logarithm* in web and arXiv searches. It included GitHub searches for *Blaschke* in [TrueTuring](https://github.com/the-omega-institute/trureturing) and [Conjecture Lab](https://github.com/RyGuy108/conjecture-lab), searches of [Left to Solve pull requests](https://github.com/lefttosolve2/open-math-agents/pulls) for the identifier and for *Blaschke product* with *Fourier*, and site searches of the [Luminary Research Archive](https://research.luminaryoddities.org/) and [OEIS](https://oeis.org/). No matching theorem was identified in the results examined. This was a targeted search. Only part of the source paper was examined in detail, and coverage of citations, repository contents, preprints and archive records was incomplete. The [composition-operator paper by Charpentier and Zarouf](https://arxiv.org/abs/2611.17392) assumes a symbol holomorphic near the closed disk. [Google DeepMind’s formalization](https://github.com/google-deepmind/formal-papers-2024/tree/386f845dce130a8604f86e8df99303918c544a9f/arxiv/2401.17520) concerns the finite-product results and the operator application in [1].

## References

[1] Alexander Borichev, Karine Fouchet and Rachid Zarouf, [On the Fourier coefficients of powers of a finite Blaschke product](https://arxiv.org/pdf/2401.17520v1#page=5), arXiv:2401.17520v1 (2024), §§1–2 and 5.1.

## Changes

Version 1, 2026-12-27. First version. The theorem gives two-sided estimates with a summable loss on dyadic scales of $`\log n`$. The order $`1/\log(n+1)`$ remains unresolved here.
