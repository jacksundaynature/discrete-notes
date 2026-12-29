# Zygmund condenser capacity and removability for the analytic Sobolev space

2026-12-27 (version 1)

> **Status.** AMR-2026-340, version 1. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-340. OpenAI Codex then verified the argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-3047](../../reviews/ANS-3047-codex-review-AMR-2026-340.md)), the same kind of system as the author of the verified draft, reviewed a draft of version 1 and returned CORRECT. The reviewer independently verified all 18 grid optima, 16,768 interval tests and 288 polynomial tests. The supplied programs reproduced both saved outputs. The overlap reviewer separately checked all 18 grid certificates. No proof repair was required. The publication edits were not reviewed again. [Limani](https://arxiv.org/pdf/2403.08723#page=8) states one implication for sets of positive length. The density argument in Step 4 gives the converse. [Hedberg](https://doi.org/10.1007/BF02384755)’s capacity tests use exponents strictly greater than one. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

For a compact subset of the circle, equality of all the restricted and ordinary endpoint capacities in Limani's Theorem 2.4 is equivalent to removability for $`W_a^1`$. If removability fails, the capacity ratio tends to infinity along **every** sequence of shrinking arcs through almost every point of a positive-length subset of the compact set. The proof tests the jump against a smoothed derivative on a short arc. Two integrations by parts bound the error by the local area integral of the analytic derivative and the mean oscillation of the jump. We also compute the ordinary antipodal capacity and disprove the proposed degree-one extremizer.

## 1. Question and result

Write $`\mathbb T=\mathbb R/(2\pi\mathbb Z)`$, $`\zeta=e^{ix}`$, and use angular length and unnormalized $`dx`$. For continuous periodic functions put

```math
D_t f(x)=f(x+t)+f(x-t)-2f(x),\qquad
Z(f)=\sup_{x,\ t>0}\frac{|D_t f(x)|}{t}.
```

Periodicity and reflection reduce the steps to $`0<t\le\pi`$. The Zygmund class consists of functions with finite $`Z`$. Its little class is the closure of the trigonometric polynomials in this seminorm, equivalently the functions for which the quotient tends uniformly to zero as the step tends to zero. Indeed this holds on polynomials and passes to the closure. Conversely Fejér means converge uniformly, control the small steps by positivity and converge in the quotient uniformly on steps bounded away from zero. Constants are factored out when taking a norm.

For compact $`K\subseteq\mathbb T`$, put $`V_K=\{f\in C^\infty(\mathbb T):\mathrm{supp}\, f'\subseteq\mathbb T\setminus K\}`$, with angular derivative. Thus $`f'`$ vanishes on a neighborhood of $`K`$. For an arc $`I`$ with distinct endpoints $`a,b`$ write

```math
C_K(I)=\inf\{Z(f):f\in V_K,\ f(a)=0,\ f(b)=1\},
\qquad C(I)=C_{\varnothing}(I).
```

These are $`\mathbf{Cap}_{\Lambda_1}(I/K)`$ and $`\mathbf{Cap}_{\Lambda_1}(I)`$ of [1, (8)]. The empty infimum is infinite. Reversing the data replaces $`f`$ by $`1-f`$, and taking real parts allows real competitors throughout. Removability means that every holomorphic $`F`$ on $`\mathbb C\setminus K`$ with $`\int_{\mathbb C\setminus K}|F'|\,dA<\infty`$ is constant, with $`dA`$ plane area. We use exponent one as in [1, Sections 2.3 and 5.2, Step 1] and count distinct constants on the two components for the whole circle as nonconstant.

Theorem 2.4 of [1, p. 9] treats positive-measure compact sets. Its final clause states that equality on all arcs implies removability. The next paragraph conjectures a characterization, printing “condition (2.3)”. The source uses `REMB1` for both (9) and a later prose label. We take the question to concern (9). Step 4 on p. 27 invokes density in the little class, which directly gives equality from removability via (i) and (iii). The opposite implication needs a way to recover information about functions from two-point tests.

**Theorem (proved).** For every compact $`K\subseteq\mathbb T`$ the following are equivalent.

1. $`K`$ is removable for $`W_a^1`$.
2. $`C_K(I)=C(I)`$ for every arc with distinct endpoints.
3. There exist $`M<\infty`$ and $`r>0`$ such that $`C_K(I)\le M C(I)`$ whenever $`0<\ell(I)<r`$.

If 1 fails, there is a measurable $`E\subseteq K`$ of positive length such that for almost every $`x\in E`$,

```math
\lim_{I\ni x,\ \ell(I)\to0}\frac{C_K(I)}{C(I)}=+\infty.
```

We prove the characterization independently of [1, Theorem 2.4], including its density assertion for smooth targets.

## 2. Ordinary capacity

Integration of $`D_t f(x)`$ over $`0<t<\pi`$ gives $`2\pi(\bar f-f(x))`$, where $`\bar f`$ is the circle average. Hence $`\|f-\bar f\|_\infty\le\pi Z(f)/4`$. In particular $`C(I)\ge 2/\pi`$, and a smooth interpolant gives finiteness.

For endpoints $`x\pm h`$ with $`0<h\le1/4`$, take $`m=\lfloor\log_2(1/h)\rfloor`$ and

```math
P(y)=\sum_{k=0}^m 2^{-k}\sin(2^k(y-x)).
```

Each term contributes at most $`\min(2^k t^2,4\cdot2^{-k})`$ to the absolute second difference. Summing first over $`2^kt\le2`$ and then over the rest gives at most $`4t+4t`$. Since $`\sin u\ge5u/6`$ on $`[0,1]`$, the endpoint gap is at least $`5(m+1)h/3`$. Affine normalization yields

```math
C(I)\le\frac{24}{5(m+1)h}.
```

In particular $`\ell(I)C(I)\to0`$ uniformly as the length tends to zero.

**Correction to [1, p. 9] (proved).** At antipodes the step $`t=\pi`$ forces $`Z(f)\ge2/\pi`$. The periodic function $`1-\mathrm{dist}_{\mathbb T}(y,b)/\pi`$ has the required values and Lipschitz constant $`1/\pi`$. Convolving with smooth nonnegative approximate identities preserves that bound. The endpoint gaps tend to one, so normalization proves $`C(I)=2/\pi`$.

For endpoints $`\pm h`$, a real polynomial $`a+b\sin y+c\cos y`$ requires $`b=1/(2\sin h)`$. At $`y=\pi/2`$, $`t=2\pi/3`$, its quotient is $`9/(4\pi\sin h)`$. This exceeds $`2/\pi`$ at $`h=\pi/2`$, and exceeds the preceding short-arc upper bound for all sufficiently small $`h`$. Real parts give the same obstruction for complex coefficients.

## 3. From removability to equality

We show directly that removability forces every smooth function to be approximable by $`V_K`$ in $`Z`$. Suppose otherwise. Hahn–Banach on smooth functions modulo constants gives a nonzero bounded functional $`L`$ annihilating $`V_K`$. Embed this quotient isometrically into $`C(\mathbb T\times[0,\pi])`$ by $`D_t f(x)/t`$, with value zero at $`t=0`$ by Taylor's formula. Extend the functional and use the Riesz representation theorem, discarding the zero slice. For some finite complex measure $`\mu`$,

```math
L(f)=\int\frac{D_t f(x)}t\,d\mu(x,t)
=\int_{\mathbb T}g(y) f'(y)\,dy,
\qquad
g=\int b_{x,t}\,d\mu(x,t),\quad
b_{x,t}=\frac{1_{(x,x+t)}-1_{(x-t,x)}}t.
```

Here arcs are oriented by increasing angle. Fubini applies since each atom has integral of its absolute value two. Thus $`g\in L^1`$ and is nonconstant. Every smooth test supported off $`K`$ with integral zero is a derivative of an element of $`V_K`$. Subtracting the integral of any test off $`K`$ times a fixed unit-integral test there shows that $`g`$ equals a single constant $`c`$ almost everywhere off $`K`$. For $`K=\mathbb T`$ take $`c=0`$. Put $`h=g-c`$.

For an integrable density $`u`$, set $`A_u(z)=\int u(y)/(e^{iy}-z)\,dy`$ off the circle. We claim

```math
\int_{|z|<2,\ |z|\ne1}|A_h'(z)|\,dA(z)<\infty.
```

Indeed, for $`b=b_{x,t}`$ put $`p=e^{ix}`$. On $`|z-p|>2t`$ subtract $`(p-z)^{-2}`$ in the derivative kernel using the zero integral of $`b`$. The resulting transform derivative is bounded by $`C t/|z-p|^3`$, with bounded area integral. On $`|z-p|\le2t`$ use the identity

```math
\frac1{(e^{iy}-z)^2}= i e^{-iy}\frac{d}{dy}\frac1{e^{iy}-z}.
```

Integration by parts on each half produces endpoint terms bounded by $`2/t`$ times the sum of inverse distances to the three arc points, and a remainder bounded by $`t^{-1}\int_{x-t}^{x+t}|e^{iy}-z|^{-1}\,dy`$. Each inverse distance has area integral at most $`6\pi t`$ on this disk by inclusion in a disk of radius $`3t`$ about its pole. Thus the total is uniformly bounded for $`t\le\pi`$. Integration against $`|\mu|`$ proves the claim since $`A_1`$ is zero inside and $`-2\pi/z`$ outside.

Choose a nonzero polynomial $`Q(\zeta)=a+b\zeta`$ with $`\int Q(e^{iy})h(y)\,dy=0`$, one homogeneous linear constraint on two complex coefficients. Then $`u=Qh`$ is nonzero since $`Q`$ has at most one circle zero. The transform $`A_u`$ is holomorphic off $`K`$ and equals $`Q(z)A_h(z)+b\int h`$ off the circle. The kernel $`1/(e^{iy}-z)`$ is uniformly area-integrable on $`|z|<2`$, so the claim gives integrability of $`A_u'`$ there. The vanishing moment gives $`A_u'=O(|z|^{-3})`$ at infinity. If $`A_u`$ were constant it would vanish by decay, and geometric series inside and outside would give all Fourier coefficients of $`u`$ zero, impossible. This contradicts removability.

Finally, for smooth admissible $`f`$, choose $`f_j\in V_K`$ with $`Z(f_j-f)\to0`$. Section 2 gives $`f_j(b)-f_j(a)\to1`$. Subtract $`f_j(a)`$ and divide by this gap. The resulting seminorms tend to $`Z(f)`$, proving $`C_K(I)\le C(I)`$. Inclusion gives the reverse inequality.

## 4. Boundary values and smoothing

Suppose removability fails and take a nonconstant witness $`F`$. All coefficients of $`z^k`$ for $`k\ge-2`$ in the exterior Laurent series of $`F'`$ vanish. Each nonzero coefficient would give a lower bound $`c r^k`$ on the circular mean of $`|F'|`$ for all large radii $`r`$, contradicting area integrability. Thus $`F`$ is regular at infinity by its Laurent series.

Write $`f_\pm(s,y)=F(e^{\pm s+iy})`$ for $`0<s<1/2`$. The functions are holomorphic in $`s+iy`$ or $`s-iy`$. The change of variables in the annulus gives

```math
A(s,y)=|\partial_s f_-(s,y)|+|\partial_s f_+(s,y)|,\qquad
\int_0^{1/2}\int_{\mathbb T} A(s,y)\,dy\,ds<\infty .
```

Both traces at zero exist in $`L^1`$ and almost everywhere by radial integration. Put $`f=f_- - f_+`$ and $`g=f(0,\cdot)`$. Then $`f_{ss}=-f_{yy}`$, $`|f_s|,|f_y|\le A`$, and $`g=0`$ almost everywhere off $`K`$ by continuation. The jump is nonzero in $`L^1`$. Otherwise the common trace has only nonnegative frequencies by the interior Taylor series and only nonpositive ones by the exterior Laurent series, taking limits in $`L^1`$. All nonconstant coefficients on both sides therefore vanish and the constants coincide, a contradiction.

We record estimates for a smooth function $`\phi`$ with $`Z(\phi)\le1`$. On any interval of length $`d`$ the deviation from its linear interpolant is at most $`d/2`$. Indeed at the midpoint it is at most $`d/4`$ by the second difference, and summing the changes in the successive piecewise linear interpolants gives the bound. Also, for $`0<d<1`$,

```math
|\phi(y+d)-\phi(y)|\le C d\log(e/d).
```

In fact doubling the step changes the difference quotient by at most $`1/2`$, and at steps in $`[1,2]`$ Section 2 bounds the quotient.

Fix a nonnegative even smooth kernel $`\rho`$ supported in $`(-1,1)`$ of integral one. Let $`P(s,y)=\int\rho(v)\phi(y-sv)\,dv`$. For $`0<s<1/2`$,

```math
|P_y|\le C\log(e/s),\qquad |P_s|\le C,\qquad
|P_{yy}|+|P_{sy}|+|P_{ss}|\le C/s .
```

Indeed for a derivative of total order $`k`$ the differentiated convolution kernel $`s^{-1}\rho((y-z)/s)`$ has $`L^1(dz)`$ norm at most $`C_k s^{-k}`$ by rescaling. At the evaluation point subtract the fixed affine interpolant on $`[y-s,y+s]`$ before differentiating. Its error is at most $`s`$, and convolution reproduces affine functions locally by evenness, leaving only their slope for $`P_y`$. The increment bound controls that slope.

## 5. Testing the jump on a short arc

Choose a Lebesgue point $`x`$ of $`g`$ with $`c=g(x)\ne0`$ that is also a differentiation point of each $`\int_0^{1/n} A(s,\cdot)\,ds`$ for integers $`n\ge3`$ with these integrals tending to zero there. This holds at almost every point of $`E=\{x\in K:g(x)\ne0\}`$, a set of positive length. For any arc $`I=[a,b]`$ containing $`x`$, oriented by increasing angle and of length $`L<1/8`$, set

```math
D(I)=\int_I |g-c|\,dy+\int_0^{2L}\int_I A(s,y)\,dy\,ds=o(L).
```

For the second term majorize by each fixed tail integral once $`2L<1/n`$, apply differentiation and then send $`n`$ to infinity. Arcs containing $`x`$ lie in centered arcs of twice the length, so this holds without a centering restriction. Radial integration gives $`\int_I|f(s,y)-c|\,dy\le D(I)`$ for $`0<s\le2L`$.

Fix $`0<\delta<1/4`$ and a smooth cutoff $`0\le\psi\le1`$ supported inside $`I`$, equal to one except on the first and last $`\delta L`$ of the arc, increasing and decreasing there respectively, with $`|\psi'|\le C/(\delta L)`$. For $`\phi\in V_K`$ with $`Z(\phi)\le1`$ put

```math
T(s)=\int_I(f(s,y)-c)\psi(y)P_y(s,y)\,dy,\qquad
T(0)=-c\int_I\psi\phi'\,dy .
```

Continuity at zero follows from trace convergence, smoothness of $`\phi`$ and $`g\phi'=0`$ almost everywhere. Choose $`S\in[L,2L]`$ with $`\int_I A(S,y)\,dy\le D(I)/L`$ by averaging. Write $`B=\log(e/L)`$. The estimates in Section 4 give

```math
|T(S)|+S|T'(S)|\le C_\delta B D(I).
```

For the derivative, the term with $`f_s`$ costs at most $`C B\int_I A(S,y)\,dy`$ before multiplication by $`S`$. The other term uses $`|P_{sy}|\le C/S`$.

The essential cancellation comes from differentiating twice. In the first term use harmonicity and in the last move the angular derivative off $`P_{ss}`$. Suppressing arguments and integrating over $`I`$ gives

```math
T''(s)=\int f_y(\psi'P_y+\psi P_{yy})
+2\int f_s\psi P_{sy}
-\int\big(f_y\psi+(f-c)\psi'\big)P_{ss}.
```

There are no boundary terms. Since $`(s/L)\log(e/s)\le 2B`$ for $`0<s\le2L`$, we obtain

```math
s|T''(s)|\le C_\delta\left(B\int_I A(s,y)\,dy+L^{-1}D(I)\right).
```

Taylor's formula from $`S`$ down to $`\epsilon>0`$ has remainder $`\int_\epsilon^S(s-\epsilon)T''(s)\,ds`$. The last bound permits passage to zero. Consequently

```math
|c|\left|\int_I\psi\phi'\right|=|T(0)|\le C_\delta B D(I).
```

By integration by parts the cutoff integral is the difference of two weighted averages of $`\phi`$ near the endpoints, each of mass one. The increment bound gives

```math
|\phi(b)-\phi(a)|\le |c|^{-1}C_\delta B D(I)
+ C\delta L\log(e/(\delta L)).
```

Divide by $`LB`$, let $`L\to0`$ with $`\delta`$ fixed, then let $`\delta\to0`$. The estimate is uniform over the restricted unit ball. The supremum of the endpoint gap there is $`o(LB)`$, so by affine normalization $`LB C_K(I)\to\infty`$, including the case of zero supremum. Section 2 gives $`LB C(I)=O(1)`$. This proves divergence and $`3\Rightarrow1`$. Section 3 proved $`1\Rightarrow2`$, and $`2\Rightarrow3`$ is immediate.
## 6. Finite checks (computed)

On a cyclic grid with spacing one, maximize $`f_d-f_0`$ under $`|D_t f(i)|\le t`$ for integer $`1\le t\le N/2`$ and zero slopes on specified edges. The reciprocal gap times $`N/(2\pi)`$ is the grid capacity in angular units. For each of 18 cases, `programs/check.py` checks all inequalities on a rational vector and a nonnegative rational combination of signed constraints giving the same upper bound. Coefficients need only agree after summing over each connected block of equal vertices. All computations in the checker are exact.

| Grid size | Distances in order | Free maximum gaps | Restricted to free capacity ratios |
|---|---|---|---|
| 64 | 32, 16, 8, 4, 2 | 16, 14, 10, 13/2, 131/32 | 1 for the free cases |
| 128 | 64, 32, 16, 8 | 32, 28, 20, 13 | 4, 7, 10, 13 for the dense mask |
| 128 | 64, 32, 16, 8 | 32, 28, 20, 13 | 1, 1, 40/39, 13/10 for the sparse mask |

On the 128-grid the blocked edges start at indices in $`[0,64)`$ other than $`7`$ modulo eight for the dense mask, and only at $`3`$ modulo eight for the sparse mask. On the 64-grid blocking edges 16 through 23 leaves the antipodal gap from 0 to 32 equal to 16. Grid restrictions impose equalities only at sampled vertices. These results give no continuum limit assertion.

As a separate check of the midpoint estimate, for edge slopes $`v`$ and weights $`g`$ split an interval $`J`$ into halves $`R,L`$. The change in length times product of averages on splitting is $`\ell(J)(g_R-g_L)(v_R-v_L)/4`$ by expansion. The slope difference is bounded by the grid seminorm. The program checks the telescoping identity down to individual edges and its triangle bound on 16,768 cyclic intervals with signed weights, including 8,067 nonzero corrections. It rejects a missing dual certificate, a forbidden slope, a doubled witness and overlapping supports. The saved output is in [check.txt](output/check.txt). The analytic proof is independent of computation.

[trace.py](programs/trace.py) separately checks the formula for $`T''`$ and the integral remainder in Section 5 over $`[-1,1]`$ with cutoff $`(1-y^2)^2`$, kernel $`15(1-v^2)^2/16`$ on that interval and zero outside, and upper height $`1/5`$. The cutoff vanishes with its first derivative at the endpoints, sufficient for these identities. For the real and imaginary parts of $`(y+is)^n`$ and test monomials $`y^m`$, $`1\le n,m\le12`$, all 288 rational polynomial checks pass. The integral remainder is nonzero in 141 cases. Reversing its sign fails for $`n=2,m=1`$ and the real part. See [trace.txt](output/trace.txt).

## 7. Sources and scope

[1] Adem Limani, [Asymptotic polynomial approximation in the Bloch space](https://arxiv.org/abs/2403.08723v1), arXiv:2403.08723v1, Sections 2.2–2.3, 3.2 and 5.2. We read the relevant definitions, statement, discussion, proof and source labels. Two details motivate the independent argument. In Step 2 the proposed $`a\zeta+1`$ need not be real on the circle, and taking $`a=0`$ for a mean-zero density fails for $`h(y)=\cos y`$ since its first Fourier coefficient is $`1/2`$. Our Section 3 imposes a vanishing moment directly. In Step 3 the test derivatives determine the annihilating density up to a constant off $`K`$, subtracted explicitly above. [Hedberg, Theorems 4 and 6](https://doi.org/10.1007/BF02384755) works with finite conjugate Sobolev exponents. [Limani, Corollary 2.9](https://arxiv.org/pdf/2403.08723#page=12) treats simultaneous approximation and Hausdorff content.

On 2026-12-29 JST we searched arXiv and web results for the title, Limani, Zygmund condenser capacity, analytic Sobolev removability and related terms. We screened the six titles returned by [OpenAlex](https://openalex.org/W4392828302) and the abstract of the [fat Cantor set paper](https://doi.org/10.5281/zenodo.24372833). We checked the problem paths in [TrureTuring](https://github.com/the-omega-institute/trureturing/tree/dev/Problems), the [Conjecture Lab](https://github.com/RyGuy108/conjecture-lab) tree and results list, and the [Luminary Oddities index](https://research.luminaryoddities.org/papers) and archive searches for Zygmund, Limani and the arXiv number. We also searched [Left to Solve](https://github.com/lefttosolve2/open-math-agents/pulls) pull requests for Limani, Zygmund and the identifier and OEIS for Zygmund capacity and Limani Bloch. We found no matching proof in this search. We did not read every repository file, all citing full texts, or all of [1]. No general formula for other endpoint distances or weighted analogue is asserted.

## Changes

Version 1 (2026-12-27). Initial draft. The equivalence and local divergence in Section 1 are proved in Sections 2–5. The degree-one assertion fails already at antipodes.
