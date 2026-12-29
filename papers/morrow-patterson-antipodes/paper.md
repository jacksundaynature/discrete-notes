# Quadratic failure of central symmetry for the Morrow–Patterson Lebesgue function

2026-12-27 (version 1)

> **Status.** AMR-2026-357, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-2002](../../reviews/ANS-2002-codex-review-AMR-2026-357.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee reproduced the saved outputs and independently checked interpolation and eight finite ratios. The overlap reviewer checked the pointwise argument and identified the earlier lower bound. The revised title and attribution received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## 1. Question and answer

In [1, Section 7.1, p. 25 of the preprint](https://arxiv.org/pdf/2412.14595#page=25), the authors write

> However, it is an open problem of proving that $`\lambda(x,y)=\lambda(-x,-y)`$.

The published Section 7.1 poses the same question. **The answer is negative for every positive even degree.** The discrepancy can grow quadratically even when one of the two values is exactly one.

Use the positive even degrees $`n`$ of [1, Section 2]. Put $`N=n+2`$, $`M=N+1`$, $`A=\pi/N`$, $`B=\pi/M`$. In $`Q=[-1,1]^2`$ write

```math
P_{mj}=(\cos mA,\cos jB),\qquad
X_n=\{P_{mj}:1\le m<N,\ 1\le j<M,\ m+j\ \text{odd}\}.
```

This is the grid on p. 1 of [1]. Its second index here is $`j=2k`$ for odd $`m`$ and $`j=2k-1`$ for even $`m`$, with $`1\le k\le n/2+1`$. The space $`\Pi_n`$ consists of real bivariate polynomials of total degree at most $`n`$. Write $`\ell_P`$ for the polynomial in this space equal to one at $`P`$ and zero at all other nodes. The Lebesgue function of [1, preprint (3), p. 6] is

```math
\lambda_n(z)=\sum_{P\in X_n}|\ell_P(z)|.
```

**Theorem (PROVED).** For every $`P\in X_n`$ we have $`\lambda_n(P)=1<\lambda_n(-P)`$. In particular, for $`Z_n=P_{11}`$, the antipode of $`P_{N-1,M-1}`$,

```math
\lim_{\substack{n\to\infty\\n\ {\rm even}}}
\frac{\lambda_n(Z_n)-\lambda_n(-Z_n)}{n^2}
=\frac{2}{\pi^3}\int_0^1\sin(\pi t)(1+\cos(\pi t))
\left(\frac4{1-t^2}-\frac6{9-t^2}\right)\,dt>0.
```

Since $`0\le\lambda_n\le\max_Q\lambda_n`$, the $`O(n^2)`$ bound for the Lebesgue constant in [1, preprint Theorem 4] and this limit give order $`n^2`$ for the largest absolute discrepancy over $`Q`$.

Beberok [2] gives a quadratic lower bound for the Lebesgue constant. Here we evaluate the discrepancy at a prescribed pair of interior points, one of which is a node. The minimum argument in Section 2 uses only reproduction of constants and quadratics. For the corresponding observation on an interval, see [3, Section 2, p. 2].

## 2. Where the minimum occurs

For $`n\ge2`$ and any unisolvent set for $`\Pi_n`$, reproduction of constants gives $`\sum_P\ell_P(z)=1`$. Hence equality in $`\lambda_n(z)\ge1`$ requires all coefficients to be nonnegative. Now interpolate the quadratic $`u\mapsto\|u-z\|^2`$ at $`z`$. The identity

```math
0=\sum_P \ell_P(z)\|P-z\|^2
```

forces $`z`$ to be a node if all coefficients are nonnegative. The converse follows by the cardinal property. On our grid the unique indices for $`-P_{mj}`$ are $`N-m,M-j`$. Their sum is even since $`N+M`$ and $`m+j`$ are odd. This proves strict inequality. Reflection in the vertical axis preserves the index parity since $`N`$ is even, and permutes the cardinal polynomials by uniqueness. This gives the symmetry in the first coordinate alone.

**An exact example (PROVED).** Write $`s=\sqrt5`$, $`h=1/\sqrt2`$, $`a=(s-1)/4`$, $`b=(s+1)/4`$. At degree two the nodes are $`(\pm h,a),(\pm h,-b),(0,b),(0,-a)`$. At $`(0,t)`$ reflection and reproduction of $`1,x^2`$ give weights $`D/2,-D/2`$ per node of the first and second pairs and $`1-C`$ at $`(0,-a)`$, with weight $`C`$ at $`(0,b)`$. Reproduction of $`(y-b)(y+a)`$ and $`y`$ gives $`D=(b-t)(t+a)/(a+b)`$ and $`C=(t+a)/(a+b)-D`$. Indeed the quadratic has values $`-a,b,0`$ on the two pairs and central column respectively. The terms odd in $`x`$, namely $`x,xy`$ cancel. At $`t=1/4,-1/4`$ respectively, $`D=s/8,s/40`$ and $`C=(4-s)/8,(20-9s)/40`$. The first $`C`$ lies between zero and one and the second is negative since $`20^2<405`$. Therefore

```math
\lambda_2(0,1/4)=1+\sqrt5/4,\qquad
\lambda_2(0,-1/4)=\sqrt5/2.
```

## 3. Interpolation and the reflected value

Here is a derivation of the cardinal formula in [1, Theorem 2, preprint (12)]. Set $`\theta=mA,\ \phi=jB`$ and use the functions $`\sin(i\theta)\sin(k\phi)`$ for positive $`i,k`$ with $`i+k\le N`$. They are mutually orthogonal on the odd class with squared norm $`NM/8`$ for counting measure. Indeed on the full grid the squared norm is $`NM/4`$ by discrete sine orthogonality, obtained by summing cosines in the product-to-sum identity. Multiplication by $`(-1)^{m+j}`$ replaces the frequencies by $`N-i,M-k`$, whose sum is at least $`N+1`$. Thus the signed part of the odd-class indicator $`(1-(-1)^{m+j})/2`$ contributes zero to all inner products.

Dividing the functions by $`\sin\theta\sin\phi`$ gives the Chebyshev products $`U_{i-1}(x)U_{k-1}(y)`$, a basis by their degrees and nonzero leading coefficients. There are $`N(N-1)/2`$ functions and as many nodes. The square evaluation matrix before division has orthogonal columns, proving unisolvence. Taking its inverse by transposition and scaling by $`8/(NM)`$ and undoing the sine factors gives

```math
\ell_{P_{mj}}(Z_n)=8W S,\qquad
W=\frac{\sin\theta\sin\phi}{NM\sin A\sin B},\qquad
S=\sum_{i,k\ge1,\ i+k\le N}\sin(i\theta)\sin(iA)\sin(k\phi)\sin(kB).
```

This agrees with the weight $`8\sin^2\theta\sin^2\phi/(NM)`$ multiplying the Chebyshev kernel in [1].

For $`a=hA,\ b=kB`$ with $`0\le h\le N,\ 0\le k\le M`$ and $`h+k`$ odd, put

```math
F(a,b)=\frac{1+\cos b}{\cos a-\cos b},\qquad F(\pi,\pi)=N.
```

Equality of angles requires $`Mh=Nk`$, so the only possible coincidence under this parity condition is the specified endpoint. Use the mixed difference

```math
\Delta F=\sum_{\epsilon,\eta=\pm1}\epsilon\eta\,F(\theta+\epsilon A,\phi+\eta B).
```

**Finite identity (PROVED).** $`8S=(-1)^j\Delta F`$.

**Proof.** Expand both sine products into differences of cosines. For each shifted pair with $`b>0`$ the sum over the second frequency is

```math
\sum_{r=1}^{N-i}\cos(rb)
=\frac12\left((-1)^j\frac{\sin((i+1/2)b)}{\sin(b/2)}-1\right).
```

At $`b=0`$ we have $`j=1`$, and the right side with the limiting quotient equals $`-i-1`$ instead of $`N-i`$. The correction is $`M`$. It cancels in the difference over $`a`$, because $`m`$ is then even and $`\sum_{i=1}^{N-1}\cos(ihA)=0`$ for odd $`h`$ by pairing $`i,N-i`$. The constant term cancels in the difference over $`b`$. We may include $`i=0`$ by differencing over $`a`$. It remains to evaluate

```math
\sum_{i=0}^{N-1}\cos(ia)\frac{\sin((i+1/2)b)}{\sin(b/2)}.
```

For $`0<b<\pi`$, take the imaginary part after summing the two geometric series with ratios $`e^{\mathrm i(b\pm a)}`$. Their $`N`$th powers are $`-e^{-\mathrm i b}`$ by parity. The result is

```math
\frac{\cot(b/2)}{2}
\left(\cot\frac{b+a}{2}+\cot\frac{b-a}{2}\right)=F(a,b).
```

At $`b=0`$ direct summation gives $`M+F(a,0)`$. Indeed for $`z=e^{\mathrm i a}`$ we have $`z^N=-1`$, so applying $`2z\,d/dz+1`$ to $`(1-z^N)/(1-z)`$ before substitution and taking real parts gives $`N+1-2/(1-\cos a)`$. The extra $`M`$ cancels over $`a`$. At $`b=\pi`$ the sum is $`\sum_{i=0}^{N-1}(-1)^i\cos(ia)`$, zero for even $`h<N`$ and $`N`$ for $`h=N`$. This proves the identity. ∎

## 4. The quadratic discrepancy

Group the nodes by the odd offset $`d=m-j`$. Fix $`d`$ and let $`t=j/M`$ tend to an interior value of $`(0,1)`$. For the shifted angles in the mixed difference,

```math
\frac{N(a-b)}{\pi}=d+\epsilon-\eta+\frac{j+\eta}{M}.
```

Thus on compact subintervals of $`0<t<1`$, uniformly for fixed $`d`$, Taylor expansion gives

```math
\frac{W|\Delta F|}{N}
=\frac{\sin(\pi t)(1+\cos(\pi t))}{\pi^3}
\left|H(d+t)\right|+o(1),\qquad
H(u)=\frac2u-\frac1{u-2}-\frac1{u+2}.
```

Indeed $`NM\sin A\sin B\to\pi^2`$ and $`N(\cos a-\cos b)=-\pi\sin(\pi t)(d+\epsilon-\eta+t)+o(1)`$. Each denominator here stays away from zero on such subintervals.

**Uniform bounds.** We justify both the endpoint limits in the sums and summation over offsets. In the rectangle $`|a-\theta|\le A,\ |b-\phi|\le B`$ set $`s=\sin((a+b)/2)`$. Concavity gives $`\sin a,\sin b\le2s`$. Whenever $`s\ge 1/(2M)`$, the angle shifts and the Lipschitz bound for sine give $`W\le C s^2`$, with $`C`$ an absolute constant that may change below. This condition holds at all shifted corners except $`(\pi,\pi)`$, since $`\min(a+b,2\pi-a-b)\ge\pi/M`$ there, by the grid spacings and parity. At the exception $`W|F|/N=W`$ is bounded.

At any other shifted corner we have

```math
\frac{W|F|}{N}\le \frac{C s}{|h-k+k/M|},
```

by $`|\cos a-\cos b|=2s|\sin((a-b)/2)|\ge 2s|a-b|/\pi`$. The denominator on the right is at least one unless $`h-k=-1`$, since $`h-k`$ is odd. In that case $`\pi-a=\pi(M-k)/N`$ and $`\pi-b=\pi(M-k)/M`$, giving $`s\le C(1-k/M)`$. This proves a uniform bound for each scaled coefficient.

For $`|d|\ge5`$ the entire rectangle satisfies $`N|a-b|/\pi\ge |d|-3`$ and $`s\ge 1/(2M)`$, since both $`a+b`$ and $`2\pi-a-b`$ dominate $`|a-b|`$. Direct differentiation yields

```math
|F_{ab}|=\frac{\sin a\sin b(2+\cos a+\cos b)}{|\cos a-\cos b|^3}
\le\frac{C}{s|a-b|^3}.
```

Integrating the mixed derivative over the rectangle of area $`4AB`$, using $`Ws^{-1}\le C`$ throughout, gives $`W|\Delta F|/N\le C/|d|^3`$.

For each fixed odd $`d`$ the sum of the scaled coefficients over admissible $`j`$ divided by $`M`$ is therefore a Riemann sum in the limit. Only boundedly many indices are lost at the ends for fixed $`d`$, and intervals of length $`\delta`$ at the ends contribute at most $`C(\delta+1/M)`$ each. The summable tail bound permits summing the limits over $`d`$. Since $`M/N\to1`$, this evaluates $`\lambda_n(Z_n)/N^2`$.

Finally $`H(u)=-8/(u(u^2-4))`$. For $`0<t<1`$, the positive terms occur at $`d=1`$ and $`d\le-3`$ odd. The signed sum is zero by telescoping the second differences of $`1/(d+t)`$ in steps of two. The sum over $`d\le-3`$ odd is $`1/(t-3)-1/(t-1)`$. Hence

```math
\sum_{d\ {\rm odd}} |H(d+t)|
=2\left(H(1+t)+\frac1{t-3}-\frac1{t-1}\right)
=2\left(\frac4{1-t^2}-\frac6{9-t^2}\right).
```

The integrand is positive for $`0<t<1`$ since the absolute sum is positive. At the right endpoint the sine factor cancels the simple pole, and at zero all factors are bounded. Since $`N/n\to1`$ and $`\lambda_n(-Z_n)=1`$, this proves the stated limit. ∎

## 5. Checks and scope

**COMPUTED.** The exact determinant check at degree two covers all nodes and four axis evaluations. For every even degree from 2 through 16 a direct sine sum checked the cardinal matrix, strict inequality at all antipodes and all signed coefficients of Section 3 at $`Z_n`$ to the tolerances in the README. At $`n=1022`$ the finite formula gives $`\lambda_n(Z_n)/N^2\approx0.180415`$. Midpoint quadrature with 10,000 and 20,000 panels gives about $`0.180253`$ for the limit. These decimals serve as checks only.

The separate question of attainment at all four corners remains outside this result. The reflected points used here lie strictly inside the square.

## References

1. Beberok, T., Bialas-Ciez, L. & De Marchi, S. On the Lebesgue Constant of the Morrow–Patterson Points. Constr Approx 63, 31–65 (2026). [Journal](https://link.springer.com/article/10.1007/s00365-025-09710-x) and [preprint, v1](https://arxiv.org/pdf/2412.14595).
2. T. Beberok, *A lower bound for the Lebesgue constant of the Morrow–Patterson points*, Journal of Approximation Theory **311** (2025), 106191. [DOI](https://doi.org/10.1016/j.jat.2025.106191) · [Abstract](https://agris.fao.org/search/en/providers/125458/records/685182d653e52c13fc771059)
3. L. Białas-Cież, S. De Marchi and M. Suder, *Geometric properties of the Lebesgue function*, arXiv:2605.23299v2, 29 November 2026. [Preprint](https://arxiv.org/pdf/2605.23299v2#page=2)

## Changes

- 2026-12-27 (version 1). First version.
