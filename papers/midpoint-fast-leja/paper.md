# Subexponential selection loss for midpoint fast Leja points

2026-12-27 (version 1)

> **Status.** AMR-2026-362, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) ([ANS-3014](../../reviews/ANS-3014-codex-review-AMR-2026-362.md)) reviewed an earlier draft and returned GAP. A separate OpenAI Codex session, the same kind of system as the author, checked the sources and overlap with earlier work and reviewed the repairs. The overlap reviewer verified both repairs to the mixed energy estimate and the selection loss argument and checked the minimum enclosure through 512. The full revision and publication edits received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## 1. Question and result

Start with $`t_0=0,t_1=1`$. For $`n\ge2`$ put $`X_n=\{t_0,\ldots,t_{n-1}\}`$, and let $`\mathcal G_n`$ consist of the open gaps between consecutive nodes in sorted order. Write

```math
p_n(x)=\prod_{y\in X_n}(x-y),\qquad
M_n=\max_{G\in\mathcal G_n}|p_n(m_G)|,\qquad
R_n=\frac{M_n}{\max_{[0,1]}|p_n|},
```

where $`m_G`$ is the arithmetic midpoint. Insert any maximizing midpoint as $`t_n`$. An affine change of interval multiplies both scores by the same factor. The first split therefore inserts the center. In the one-based indexing of [1, §4] the next point is $`a_{n+1}=t_n`$. We take $`s_1=1/2`$ in the initialization of [1, §1] and use midpoints at every subsequent split. The conjecture in [1, §5, item 2, p. 12] reads

> Fast Leja points on an interval are $`\tau`$-Leja points for some $`\tau\in(\frac12,1)`$.

This asks for $`R_n\ge\tau`$ at every step, with a fixed $`\tau>1/2`$. The endpoint step has ratio one. The zero-based definition in [1, §5] uses exactly $`p_n`$ above. We answer the pseudo Leja question recalled in [1, Remark 4.4] for the midpoint rule and prove the interpolation conclusion of [1, Theorem 4.3] directly. **The fixed bound above one half remains open here.**

**Theorem (proved).** Write $`x(\theta)=(1-\cos\theta)/2`$ for $`0\le\theta\le\pi`$, and let $`D_n`$ be the largest gap in the angles of $`X_n`$. Uniformly in all ties, as $`n\to\infty`$,

```math
D_n=O\left(\sqrt{\frac{\log\log n}{\log n}}\right),\qquad
0\le\frac1n\log\frac1{R_n}\le
\max_{G\in\mathcal G_n}\frac{s_G}{n}\sum_{y\in X_n}\frac1{|m_G-y|}
=O\left(\frac{(\log\log n)^{3/2}}{\sqrt{\log n}}\right),
```

where $`s_G`$ is half the gap length. Since the physical mesh is at most half the angular mesh, the same mesh bound holds in the original coordinate. In particular $`R_n^{1/n}\to1`$. The maximum over gaps is exactly the maximum of $`s_n(j)/H_n(j)`$ in Property $`(\star)`$ of [1, §3], since $`H_n(j)`$ is the harmonic mean of the distances. The node measures converge weakly to the arcsine law. Interpolation at the first $`n`$ nodes converges uniformly on the interval for every function analytic in a neighborhood of it.

**Computed.** For all choices through $`2\le n\le512`$, the smallest ratio occurs at $`n=9`$ and lies in $`(0.8153800,0.8153801)`$. Section 6 gives a separate finite check. The proof in Sections 2–5 is independent of the finite checks.

The obstacle to applying the usual greedy energy comparison directly is that a long gap offers just one candidate. We compare first with the union of intervals that have already been split down to a prescribed scale. Its maximum energy increases by a bounded total amount. A weighted average over the insertion stages then gives a stage at which any long gap would offer a better score than the one selected. After that mesh estimate, we can compare to the full interval.

## 2. Energy on a growing set

All constants below are absolute and may change. For a large final size $`N`$ set $`r=N^{-10}`$, $`\epsilon=1/\log N`$, $`k_0=\lceil\sqrt N\rceil`$ and $`\delta=2^{-\lceil(\log_2 N)/4\rceil}`$. Use the kernel and notation

```math
L_r(v)=\tfrac12\log(v^2+r^2),\quad U_{\alpha,r}(x)=\int L_r(x-y)\,d\alpha(y),\quad
I_r(\alpha,\beta)=\int U_{\alpha,r}\,d\beta,\quad I_r(\alpha)=I_r(\alpha,\alpha).
```

For a finite signed measure $`\eta`$ of mass zero on the interval,

```math
\|\eta\|_r^2=-I_r(\eta)=
\int_0^\infty e^{-rt}\left|\int e^{itx}\,d\eta(x)\right|^2\,\frac{dt}{t}.
```

Indeed, differentiating in $`v`$ and comparing at zero gives $`L_r(v)-\log r=\int_0^\infty e^{-rt}(1-\cos(tv))\,dt/t`$. Integrate twice, using the quadratic cancellation at zero. Thus $`-I_r`$ obeys Cauchy–Schwarz on measures of mass zero.

For $`k_0\le k\le N`$ let $`K_k`$ be the union of **closed** current gaps of length at most $`\delta`$. It grows under splitting. Each such gap descends from a dyadic interval of length $`\delta`$ which is still covered in full, so every component has length at least $`\delta`$. At most $`2/\delta`$ nodes lie outside, by counting endpoints of larger gaps. Define

```math
\mu_k=k^{-1}\sum_{y\in X_k}\delta_y,\quad
B_k=k^{-1}\log M_k,\quad
P_k=\frac{2}{k^2}\sum_{0\le i<j<k}\log|t_i-t_j|.
```

For every $`j\ge2`$, $`B_j\ge-1-2\log2`$. Indeed, moving a uniform point of the interval to its gap midpoint retains at least half its distance to every old node, and $`\int_0^1\log|x-y|\,dx\ge-1-\log2`$. Hence $`P_k\ge-C`$ by adding insertion scores, and

```math
I_r(\mu_k)\ge P_k+k^{-1}\log r.
```

Let $`\nu_k`$ maximize $`I_r`$ among probabilities on $`K_k`$, and set $`A_k=I_r(\nu_k)`$. The node count gives nonemptiness for large $`N`$. Compactness and continuity give a maximizer. Restricting $`\mu_k`$ to $`K_k`$ removes mass $`O(1/(k\delta))`$ and terms bounded above by $`\log2`$ per unit pair mass. Renormalizing gives $`A_k\ge-C`$. Also $`A_k\le\log2`$ and $`A_k`$ is nondecreasing.

Write $`\nu=\nu_k,A=A_k`$. Variation toward each point of $`K_k`$ gives $`U_{\nu,r}\le A`$ there, with equality on the support by continuity and averaging. For every interval $`J`$ of length $`d\le1/4`$,

```math
\nu(J)\log(1/(d+r))\le C.
```

Evaluate at a support point in the interval if it has positive mass, bounding the other terms by $`\log2`$. We claim

```math
U_{\nu,r}(x)\ge A-C\epsilon\quad (x\in\mathbb R). \qquad (1)
```

Moving up to $`2r`$ from a support point changes the potential by at most $`C\epsilon`$. Within distance $`\sqrt r`$ the kernel changes by at most two and the mass is $`O(\epsilon)`$, while farther away the change is $`O(\sqrt r)`$. On a bounded complementary gap trimmed by $`r`$ at each end the potential is concave, since $`L_r''(v)\le0`$ for $`|v|\ge r`$. Use the two trimmed ends, or the support estimate throughout a short gap. On the exterior rays the potential increases away from the support.

Put $`Q_k=A_k-P_k`$. We now show

```math
B_k\ge A_k-C\epsilon,\qquad
\|\mu_k-\nu_k\|_r^2\le Q_k+C\epsilon. \qquad (2)
```

For the second bound we need an upper estimate on the mixed energy. Put $`h=\mu_k([0,1]\setminus K_k)\le 2/(k\delta)`$. First variation gives the upper bound $`A_k`$ on $`K_k`$, and the kernel is at most $`\log 2`$ on differences of interval points. Hence

```math
I_r(\mu_k,\nu_k)\le (1-h)A_k+h\log 2\le A_k+C/(k\delta).
```

Expanding the square and retaining the diagonal gives

```math
\|\mu_k-\nu_k\|_r^2
=2I_r(\mu_k,\nu_k)-I_r(\mu_k)-A_k
\le A_k-P_k+\frac{C}{k\delta}+\frac{10\log N}{k}.
```

Since $`k\ge\sqrt N`$ and $`\delta>N^{-1/4}/2`$, the last two terms are $`O(\epsilon)`$. This also gives $`Q_k\ge-C\epsilon`$.

For the first bound in (2), sample $`x\sim\nu`$. From each $`x\in K_k`$ spread mass uniformly on a segment of length $`s=N^{-1}`$ containing $`x`$ inside its component (clamp the left endpoint to fit). Then move each resulting point $`v`$ to its current gap midpoint, ignoring the null set of nodes. For any existing node $`y`$ the expected logarithmic distance is at least $`U_{\nu,r}(y)-C\epsilon`$:

- If $`|x-y|\ge\sqrt\delta`$, both moves together cost $`O(\sqrt\delta)`$ since they displace by at most $`s+\delta/2`$.
- The remaining starting points have mass $`O(\epsilon)`$. Projection costs at most $`\log2`$. For $`|x-y|>2s`$ spreading retains at least half the distance. Otherwise the segment average of the logarithm is at least $`\log s-1-\log2`$ by integration, and $`L_r(x-y)\le\log(3s)`$.

All projected points are candidates, so their expected log product is at most $`kB_k`$. Summing the lower bounds over roots gives $`kB_k\ge kI_r(\mu_k,\nu)-Ck\epsilon\ge kA-C'k\epsilon`$ by (1). This comparison uses the actual midpoint products even on gaps shorter than $`r`$.

## 3. A stage with small energy loss

Adding the next node gives

```math
(k+1)^2 Q_{k+1}=k^2 Q_k+(k+1)^2(A_{k+1}-A_k)+A_k-2k(B_k-A_k).
```

Divide by $`(k+1)^2`$ and sum. With $`\alpha_k=(2k+1)/(k+1)^2`$ and $`\beta_k=2k/(k+1)^2`$ this gives

```math
\sum_{k=k_0}^{N-1}\bigl(\alpha_k Q_k+\beta_k(B_k-A_k)\bigr)
=Q_{k_0}-Q_N+A_N-A_{k_0}+\sum_{k=k_0}^{N-1}\frac{A_k}{(k+1)^2}=O(1).
```

Here we used boundedness of both energies and of their difference. Both weights are comparable to $`1/k`$. Adding $`C\epsilon`$ to each of $`Q_k`$ and $`B_k-A_k`$ makes both nonnegative by (2) and costs $`O(\epsilon\log N)=O(1)`$. Since the sum of the smaller weights is comparable to $`\log N`$, some single stage $`k`$ has the sum of the two shifted quantities bounded by $`C/\log N`$. Thus by (2),

```math
B_k\le A_k+C\epsilon,\qquad \|\mu_k-\nu_k\|_r^2\le C\epsilon. \qquad (3)
```

We will bound every gap at this stage. This is where the ordering of the splits matters. A long gap admits a better insertion score than the energy level of the covered set, unless the actual node measure is far from its maximizing measure. For comparison use the arcsine measure $`\rho`$, the image of $`d\theta/\pi`$ under $`x(\theta)`$. Its ordinary potential $`U_\rho(z)=\int\log|z-y|\,d\rho(y)`$ equals $`a=-\log4`$ on the interval and $`a+\log|w|`$ off it, where $`z=(2+w+w^{-1})/4`$ and $`|w|>1`$. Indeed the product of $`w-e^{i\theta}`$ and $`w-e^{-i\theta}`$ divided by $`4w`$ gives the difference from $`(1+\cos\theta)/2`$. The circle mean of $`\log|w-e^{i\theta}|`$ is $`\log|w|`$ by the power series, also at unit modulus by integration of $`\log(2|\sin(\theta/2)|)`$ (the integral is zero by the sine double-angle identity). Since $`\rho(J)\le C\sqrt{|J|}`$ by its density $`1/(\pi\sqrt{x(1-x)})`$,

```math
0\le U_{\rho,r}(x)-a\le C\sqrt r\quad(0\le x\le1). \qquad (4)
```

Indeed on shells of radii $`2^jr`$ and $`2^{-j}r`$ for $`j\ge0`$ the smoothing loss is respectively $`O(4^{-j})`$ and $`O(j+1)`$ per unit mass. Expanding $`I_r(\nu-\rho)\le0`$ gives $`A\le a+C\sqrt r`$.

## 4. Bounding the angular gaps

Consider a gap $`G=(l,b)`$ at the stage (3), of length $`g>\delta`$ and angular length $`d`$. Its interior misses the support of $`\nu`$. We prove on its middle half that

```math
U_{\nu,r}(x)\ge A+c d-C\epsilon. \qquad (5)
```

Write $`U_\nu(z)=\int\log|z-y|\,d\nu(y)`$. Compare it with $`U_\rho`$ on the exterior of the closed $`r`$-neighborhood of $`[0,1]`$. On its horizontal edges $`U_\nu\ge A-C\epsilon`$ by (1). On the two end caps distances to the support points are at least their distances from the corresponding endpoint lifted by $`ir`$. For the other potential, $`z=(w+1)^2/(4w)`$ and $`1-z=-(w-1)^2/(4w)`$ give $`|z|+|1-z|=\cosh(\log|w|)`$. On the boundary the sum is at most $`1+2r`$ by comparison with the nearest interval point. Thus $`U_\rho(z)\le a+2\sqrt r`$. The harmonic difference $`U_\nu-U_\rho`$ tends to zero at infinity, and $`A-a\le C\sqrt r`$ by §3. Since $`\sqrt r=o(\epsilon)`$, the lower boundary bound $`A-a-C\epsilon`$ is also valid at infinity for sufficiently large $`C`$. The minimum principle on the exterior therefore gives

```math
U_\nu(z)\ge A-C\epsilon+\log|w(z)|\quad
\text{when }\mathrm{dist}(z,[0,1])\ge r.
```

Average $`U_\nu`$ on the circle of radius $`g/8`$ about $`x`$. Its mean equals $`U_\nu(x)`$ by harmonicity. At every circle point with $`|\Im z|<r`$, horizontal separation at least $`g/8`$ from the support of $`\nu`$ gives $`U_\nu(z)\ge A-C\epsilon-O(r^2/g^2)`$ by (1). On the arcs with $`|\Im z|\ge g/16`$ we have $`\log|w(z)|\ge c d`$. Here are the details. Set $`u=\Re z`$, $`v=|\Im z|`$. The formula for $`z`$ gives

```math
\cosh(\log|w|)=|z|+|1-z|,\qquad
|z|+|1-z|-1\ge c g^2\left(\frac1{l+g}+\frac1{1-b+g}\right)
```

by rationalizing $`\sqrt{u^2+v^2}-u`$ and its reflection. The sum of distances is bounded, so $`\cosh t-1\le C t^2`$ in this range. Integrating $`1/\sqrt{u(1-u)}`$ over the gap gives $`d\le Cg((l+g)^{-1/2}+(1-b+g)^{-1/2})`$, by splitting the density into two inverse square roots. This proves the arc bound. These arcs occupy a fixed fraction of the circle. Since $`U_{\nu,r}(x)\ge U_\nu(x)`$, (5) follows.

Let $`\sigma`$ be uniform on the middle half. Each log distance has negative second derivative there. Its average is at most its midpoint value by symmetry and concavity. Replacing it by the smoothed kernel costs at most a constant times the squared ratio of the smoothing radius to the gap length. Thus

```math
B_k\ge I_r(\mu_k,\sigma)-C r^2/g^2
\ge A+c d-C\epsilon-C\sqrt{\epsilon\log(e/g)}.
```

For the last inequality use (5) and write the error as $`I_r(\mu_k-\nu,\sigma-\nu)+I_r(\mu_k-\nu,\nu)`$. The second term is at least $`-C\epsilon`$ by (1). For the first apply (3) and $`\|\sigma-\nu\|_r^2\le C+\log(1/g)`$, from $`I_r(\sigma)\ge\log(g/2)-3/2`$ by integration and the kernel upper bound. Thus (3) bounds $`d`$ by $`C\sqrt{\epsilon\log(e/g)}`$. If $`g\le\epsilon`$ we already have $`d\le C\sqrt\epsilon`$ by the arcsine mass bound, covering also the gaps omitted above. Angular mesh cannot increase under refinement. This proves the asserted bound for $`D_N`$.

## 5. From the mesh to selection loss

Return to an arbitrary large $`N`$ and use $`D=D_{k_0}`$ and $`T=D\log(e\pi/D)`$. We may take $`D<1/4`$. For $`k_0\le k\le N`$ put $`E_k=\|\mu_k-\rho\|_r^2`$. We first establish two estimates:

```math
W_k:=\max_{G\in\mathcal G_k}\int\frac{s_G}{|m_G-y|}\,d\mu_k(y)
\le C(T+\sqrt{E_k}),\qquad B_k\ge a-CT W_k. \qquad (6)
```

For $`r\le u\le 1`$ the function $`L_{2u}-L_u`$ dominates a positive constant on $`[-u,u]`$ and is at most $`C\min(1,u^2/v^2)`$ at $`v`$. Integrating against $`(\mu_k-\rho)`$ after translation costs at most

```math
\sqrt{E_k}\left(\int_0^\infty(e^{-ut}-e^{-2ut})^2 e^{rt}\,\frac{dt}{t}\right)^{1/2}
\le C\sqrt{E_k}
```

by Cauchy–Schwarz. Indeed, subtracting the two identities of §2 and using $`\int_0^\infty(e^{-ut}-e^{-2ut})\,dt/t=\log 2`$ gives the cosine integral with weight $`(e^{-ut}-e^{-2ut})/t`$. The constant integral follows by integrating $`e^{-st}`$ first over $`u\le s\le 2u`$ and then over positive $`t`$. With $`h=ut`$ the squared multiplier integral above is bounded by $`\int_0^\infty e^{-h}(1-e^{-h})^2\,dh/h<\infty`$. Summing the outer shells against $`\rho`$ gives

```math
\mu_k([m-u,m+u])\le C\left(\rho([m-u,m+u])+\sqrt{E_k}\right)
```

for $`0\le m\le1`$. Indeed $`\rho([m-u,m+u])\asymp u/\sqrt{(m+u)(1-m+u)}`$ for $`u\le1`$, because the density is comparable to $`x^{-1/2}+(1-x)^{-1/2}`$ and the integral of the first summand on the clipped ball is comparable to $`u/\sqrt{m+u}`$. The clipped interval's length is between $`u`$ and $`2u`$ and for endpoints $`L,H`$ the integral equals $`2(H-L)/(\sqrt H+\sqrt L)`$ with $`H\asymp m+u`$. Reflect for the second summand. Thus enlargement by a factor $`2^j`$ raises the mass by at most $`C2^j`$ times. For $`u>1`$ the bound is immediate.

If $`m=x(\theta)`$ is a gap midpoint, then $`s_G\le C D(\sin\theta+D)`$ by integrating $`x'`$ to an endpoint. For any $`\phi\in[0,\pi]`$ with $`q=|\theta-\phi|`$,

```math
|x(\theta)-x(\phi)|=\sin((\theta+\phi)/2)\sin(q/2)
\ge c q(\sin\theta+q).
```

The first sine is bounded below both by $`(\sin\theta)/2`$ (concavity) and by $`\sin(q/2)`$. Thus for $`D\le t\le\pi`$ the angular ball of radius $`t`$ is contained in a physical ball of radius $`C t(\sin\theta+t)`$ whose arcsine mass is $`O(t)`$ by the same lower estimate. This radius exceeds $`r`$ since $`D\ge\pi/(k_0-1)`$. Hence the angular ball has empirical mass $`O(t+\sqrt{E_k})`$. On $`q\le D`$ use $`s_G/|m-y|\le1`$ for nodes, and on $`2^jD<q\le2^{j+1}D`$ use $`C2^{-j}`$. Summation gives $`W_k\le C(T+\sqrt{E_k})`$, as claimed.

For the other estimate, on a gap let $`f=\log|p_k|`$. Its tangent at $`m_G`$ is an upper bound. Since $`f(m_G)/k\le B_k`$ and $`|f'(m_G)|/k\le W_k/s_G`$, integration of the tangents over the gaps and division by $`k`$ give $`a\le B_k+W_k\sum_G b_G`$ by the ordinary arcsine potential identity, where

```math
b_G=s_G^{-1}\left|\int_G(v-m_G)\,d\rho(v)\right|.
```

Write $`u(\theta)=\min(\theta,\pi-\theta)`$. Gaps reaching $`u\le2D`$ contribute at most their total mass $`O(D)`$. On each remaining gap the logarithmic derivative of the arcsine density has magnitude at most $`C/(\inf_G u)^2`$ in the physical variable. The gap length is at most $`CD\inf_G u`$, since the angle varies by at most $`D`$. The density therefore varies relative to its minimum by at most $`CD/\inf_G u`$. Subtract its minimum in the integral for $`b_G`$ and integrate $`CD/u`$ against $`d\theta/\pi`$ to get $`\sum_G b_G\le CT`$. This proves the second estimate.

To keep track of the initial stages set $`F_k=k\sqrt{E_k}`$ and $`S=\max_{k_0\le k\le N}F_k`$. Expansion against $`\rho`$, (4) and the diagonal bound give

```math
F_k^2\le k^2(a-P_k)+C(k^2\sqrt r+k\log N).
```

The insertion identity gives exactly

```math
k^2(a-P_k)=k_0^2(a-P_{k_0})+(k-k_0)a+
2\sum_{j=k_0}^{k-1}j(a-B_j).
```

By §2 the initial term is at most $`Ck_0^2`$. From (6), $`j(a-B_j)\le C(jT^2+TF_j)`$. Summing and then taking the maximum gives

```math
S^2\le C(k_0^2+N\log N+N^2T^2)+CNT S.
```

Absorb the last term using $`CNT S\le S^2/2+C^2N^2T^2/2`$. It follows that

```math
\sqrt{E_N}\le S/N\le C\left(T+\frac{k_0}{N}+\sqrt{\frac{\log N}{N}}\right).
```

The $`k_0-1`$ angular gaps sum to $`\pi`$, so $`D\ge\pi/(k_0-1)`$. Since $`d\log(e\pi/d)`$ increases on $`(0,\pi]`$, we get $`T\ge\pi\log(e(k_0-1))/(k_0-1)`$. This absorbs both error terms for $`k_0=\lceil\sqrt N\rceil`$. Thus $`\sqrt{E_N}=O(T)`$ and (6) gives $`W_N=O(T)`$. By §4, $`D\le C\sqrt{\log\log N/\log N}`$, so the same monotonicity gives $`T=O((\log\log N)^{3/2}/\sqrt{\log N})`$.

For every point in a gap,

```math
\log\frac{|p_N(x)|}{|p_N(m_G)|}
\le \sum_{y\in X_N}\log\left(1+\frac{s_G}{|m_G-y|}\right)
\le N W_N .
```

Taking the maximum gives the stated selection loss because every midpoint product is at most $`M_N`$ and every node product is zero. In particular $`W_N\to0`$, which is Property $`(\star)`$.

For completeness, $`E_N\to0`$ forces every weak subsequential limit to equal $`\rho`$ by Fatou's lemma in the Fourier integral of §2. The probability measures on the compact interval are weakly sequentially compact. Along any convergent subsequence the Fourier integrands converge pointwise for positive frequencies as the smoothing parameter tends to zero. Their nonnegative limit has integral zero, so the two transforms agree almost everywhere there. By conjugate symmetry and continuity they agree everywhere, so all moments agree, and polynomials are dense. Thus $`N^{-1}\log|p_N(z)|\to U_\rho(z)`$ uniformly on any fixed ellipse $`|w|=b>1`$ by uniform continuity. On the interval the limsup of $`N^{-1}\log\|p_N\|_\infty`$ is at most $`a`$ by majorizing the kernel by $`L_s`$ for fixed $`s>0`$, passing to the weak limit uniformly in the evaluation point and using (4) with $`s\downarrow0`$. Choose the ellipse and its interior inside the domain of analyticity. For $`x`$ off the nodes the interpolation error equals

```math
\frac{1}{2\pi i}\int_{|w(z)|=b}\frac{f(z)p_N(x)}{(z-x)p_N(z)}\,dz
```

by the residues at $`x`$ and at the nodes, with positive orientation. It vanishes at the nodes and tends uniformly to zero since the exterior potential is $`a+\log b`$.

## 6. Finite checks

**Exact computation.** `programs/prefix.py` uses integer grid units $`2^{-32}`$ and chooses the leftmost winner. Surviving gaps keep three absolute products at the quarter points and midpoint, each updated by the new distance. The low bit of a dyadic midpoint in grid units is half the gap length in those units, since its numerator at birth is odd. The program checks divisibility before every subdivision. All products at a fixed stage carry the same grid factor $`2^{32n}`$, which cancels in the comparisons. The tie stages are

```math
3,5,7,11,13,15,23,25,27,45,47,49.
```

Each has exactly two reflected winners and a symmetric node set. Reflection preserves all comparisons and ratios. Thus induction covers every possible history through the tested range.

To bound the continuous maximum on a cell in one gap, let $`u,v,w`$ be the absolute products at its quarter, half and three-quarter positions. For any point on the right half the center is a convex combination of it and the first quarter, with weight at least $`1/3`$ on that point. Concavity of the logarithm bounds the product there by $`\max(v,v^3/u^2)`$. Reflect for the left half. Hence the whole cell has upper bound $`v^3/\min(u,v,w)^2`$, valid at roots by continuity. Subdivide when the strict comparison fails. This uses integer products after scaling all coordinates equally. All 130816 original gaps passed with $`R_n>0.8154`$ for $`n\ne9`$ and $`R_9>0.81538`$.

At $`n=9`$ the leftmost path has roots $`0,2,4,6,8,12,14,15,16`$ in sixteenths and selects $`1/16`$. Direct multiplication verifies

```math
10^7\cdot3153150\cdot10^{54}<
8153801\prod_{j\in\{0,2,4,6,8,12,14,15,16\}}|16\cdot38258-10^6 j|.
```

This evaluates the competitor $`38258/10^6`$ and proves the strict upper endpoint. The last point selected in the exact run is $`t_{512}=249/512`$. The checker rejects the false lower bound $`0.8153801`$ by subdivision and rejects the nonmaximizing split $`1/8`$ at $`n=4`$ (score $`21/4096`$ against $`3/128`$).

**Floating point only.** `programs/explore.c` follows one approximate path through $`n=15000`$, treating log scores within $`10^{-9}`$ of the running winner as ties. It tests the same lower thresholds by tangent bounds and derivative bisection. On a gap of radius $`s`$ the endpoint factors give $`(\log|p_n|)''\le-2/s^2`$, hence a midpoint log gain at most $`\min(q,q^2/4)`$ for $`q=s|p_n'(m)/p_n(m)|`$ by maximizing the tangent and its quadratic refinement. Indeed at displacement $`h`$ the endpoints contribute $`-1/(s-h)^2-1/(s+h)^2\le-2/s^2`$. The log gain is bounded by $`q|h|/s-(h/s)^2`$. Bisection retains the half containing the maximum by the derivative sign and tests the tangent on the retained search interval. The tests passed and a ternary search on the first gap at nine gave a sample ratio about $`0.8153800609`$. Roundoff and later tie histories are uncertified.

## 7. Source and scope

[1] Sione Ma‘u, [On the approximation properties of fast Leja points](https://arxiv.org/pdf/2405.05436), arXiv:2405.05436v1, especially [§3, p. 4](https://arxiv.org/pdf/2405.05436#page=4), [Theorem 4.3 and Remark 4.4](https://arxiv.org/pdf/2405.05436#page=10) and [§5, item 2](https://arxiv.org/pdf/2405.05436#page=12). [Journal version, 17(3) (2024), 80–88](https://drna.padovauniversitypress.it/2024/3/10), Theorem 4.2, Remark 2 and §5, item 2. The published proof includes the midpoint comparison used in §5 above.

[2] L. Białas-Cież and J.-P. Calvi, [*Pseudo Leja sequences*, p. 55](https://ruj.uj.edu.pl/bitstreams/b8877398-b62c-4370-bfc1-4e7ea2c8e084/download#page=3), ask the more general question for fast Leja points. The overlap reviewer checked these two published sources.

We checked the property, theorem, remark and conjecture in the preprint. The original draft relied on the remark for the attribution of the pseudo Leja question to Białas-Cież and Calvi. The original draft did not recheck their original article, the journal version of [1] or later work, audit the earlier literature search, or use any external proof of the interpolation implication. The finite checks cover all midpoint choices only through $`n=512`$. The floating-point path beyond that range has no exact certificate. Other candidate rules and the fixed bound above one half remain outside the proved result.

## Changes

Version 1, 2026-12-27. Corrections to the draft follow.

- **§2, second inequality of (2).** The draft cited “(1) and the diagonal estimate” for the expansion. The mixed term enters with a plus sign, so (1) supplies the opposite direction. We apply first variation on the covered set and count the exceptional nodes outside it. The lower bound (1) is used for the insertion comparison and in §4.
- **§5, selection loss.** The draft inferred $`W_N=O(T)`$ from an estimate containing $`\sqrt{(\log N)/k_0}`$. The mesh upper bound alone gives no lower bound on the scale needed to absorb this error, and finite samples cannot settle asymptotic domination. We now bound the mixed term using the maximum of $`k\sqrt{E_k}`$, reducing the error to $`O(k_0/N+\sqrt{(\log N)/N})`$. The mean angular gap gives the required lower bound on $`T`$.
- Expanded the stage averaging and potential estimates and restricted the source discussion to the statements used. The proof gives subexponential selection loss for every midpoint tie history. The integer checks locate the minimum through 512 at nine. A fixed lower bound above one half remains open here.
