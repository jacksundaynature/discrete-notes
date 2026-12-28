# Strict decrease of the Robin threshold for Riesz means on cuboids

2026-12-27 (version 1)

> **Status.** AMR-2026-324, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. Exact and floating-point tests are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-1787](../../reviews/ANS-1787-codex-review-AMR-2026-324.md)), the same kind of system as the author, reviewed a draft of version 1. The reviewer ran the release checker and independently checked the grids, including all 1,344 direct trace comparisons. The floating-point checks have no certified rounding bounds. The overlap reviewer checked the quantitative bound and the counting endpoint. No proof repair was required. The publication edits were not reviewed again. [Baur and Larson](https://arxiv.org/abs/2604.11076) proved weak monotonicity for positive orders and [extended it to counting](https://arxiv.org/abs/2609.02297v1). [Sher](https://arxiv.org/pdf/2610.40804#page=3) studies large-parameter asymptotics. [Issue 26567](https://github.com/the-omega-institute/trureturing/issues/26567) concerns the Weyl coefficient comparison and excludes the counting endpoint. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

Baur and Larson [1, §1.2, p. 4, after (5)] write “We expect that the sharp threshold $`\beta(\gamma,d)`$ is strictly smaller than $`\beta(d)`$.” We prove this for every $`d\ge2`$ and $`\gamma>0`$. In fact the threshold decreases strictly between any two finite orders. At a lower spectral cutoff the same Robin coefficient allows us to shorten a side of the cuboid. Integrating this saving pays for a uniform reduction of the coefficient, even on arbitrarily eccentric cuboids.

## 1. Statement and normalization

Let $`R=\prod_{i=1}^d(0,\ell_i)`$ with positive lengths, volume $`V`$ and shortest side $`m`$. Let $`H_{b,R}`$ be the Laplacian with outward boundary condition $`\partial_\nu u+bu=0`$. For $`b>0`$ and $`t>0`$, count eigenvalues with multiplicity and put

```math
F_s(b,R,t)=
\begin{cases}
\#\{j:\lambda_j(H_{b,R})\le t\},&s=0,\\
\sum_j(t-\lambda_j(H_{b,R}))_+^s,&s>0,
\end{cases}
\qquad
L_{s,d}=\frac{\Gamma(1+s)}{(4\pi)^{d/2}\Gamma(1+s+d/2)}.
```

Here $`x_+=\max(x,0)`$. Call $`b`$ admissible at order $`s`$ if for every cuboid and every $`\lambda>0`$,

```math
F_s(b\sqrt\lambda,R,\lambda)\le L_{s,d}V\lambda^{s+d/2}.
```

The infimum is $`\beta(s,d)`$, with $`\beta(0,d)=\beta(d)`$. This is [1, Theorem 1.2 and (5)] and [2, §5]. At zero cutoff the positive-order inequality is automatic. Dilation to $`\sqrt\lambda R`$ divides eigenvalues by $`\lambda`$ and changes the boundary coefficient to $`b`$, so cutoff one suffices.

**Theorem.** For $`d\ge2`$, $`s\ge0`$, $`q>0`$, set $`B=\beta(s,d)`$. Then

```math
\frac1{\beta(s+q,d)}-\frac1B
\ \ge\ \frac{B}{1+B^2}\frac{q}{2d(1+s+d/2+q)}>0.
```

In particular,

```math
\frac1{\beta(\gamma,d)}-\frac1{\beta(d)}
\ge \frac{8\gamma}{(1+256d^2)(1+d/2+\gamma)}
\qquad(\gamma>0).
```

The positive-order monotonicity in [2, Corollary 5.5] and its counting extension in [1, §1.2] give the weak comparison. Strictness for each fixed box above threshold leaves the size of the saving undetermined as the box varies. We need a saving proportional to $`V/m`$.

## 2. Changing a side at fixed frequency

On an interval of length $`\ell`$, the frequencies $`u_n`$ are determined by

```math
\ell u_n+2\arctan(u_n/b)=n\pi,\qquad n=1,2,\ldots
```

Indeed the form $`\int |v'|^2+b(|v(0)|^2+|v(\ell)|^2)`$ excludes nonpositive eigenvalues. For the solution $`\sin(ux+\theta)`$, the left condition gives $`\theta=\arctan(u/b)`$ modulo $`\pi`$ and the right condition gives the displayed equation. The left side increases from zero to infinity. Products of the interval eigenbases form a complete basis with eigenvalues $`\sum_i u_{n_i}^2`$. In particular frequencies increase continuously with $`b`$ and decrease strictly with length. See also [1, proof of Lemma 3.1].

The phase change per unit frequency between reciprocal coefficients $`v_1\le v_2`$ is

```math
\frac{2}{u}\big(\arctan(uv_2)-\arctan(uv_1)\big)
=2\int_{v_1}^{v_2}\frac{dv}{1+u^2v^2}.
```

**Extension.** Given $`B>0`$ and $`h>0`$, set $`1/b=1/B+h/2`$ and increase every side by $`h`$ to form $`R_h`$. The phase change above is at most $`h`$ for $`v_1=1/B,v_2=1/b`$. The new phase at the old frequency is therefore at least $`n\pi`$. Comparing each mode gives

```math
F_s(b,R,1)\le F_s(B,R_h,1).
```

**Shortening.** Suppose $`B`$ is admissible at order $`s`$. Put $`c=B/(1+B^2)`$, $`p=s+d/2`$. For $`0<t\le1`$ we claim

```math
F_s(B,R,t)\le L_{s,d}Vt^p
\left(1-\frac{c(1-t)}m\right)_+ .
```

Write $`r=\sqrt t`$. For every participating interval frequency $`0<u\le r`$, changing the coefficient from $`B`$ to $`Br`$ gains phase per unit frequency at least

```math
\frac{2(1/r-1)}{B(1+B^{-2})}
=2c(1/r-1)\ge c(1-t).
```

Here $`uv\le1/B`$ throughout the integral. If any mode contributes then on the shortest side $`mu\ge\pi-2\arctan(u/B)\ge2\arctan B\ge2c`$, where the last step integrates $`1/(1+x^2)\ge1/(1+B^2)`$ from zero to $`B`$. Thus $`m\ge2c`$. Shorten that side by $`c(1-t)`$ and change the coefficient on the whole box to $`Br`$. Every contributing tuple has weakly smaller frequencies, since its phases at the original frequencies have only increased. Apply admissibility on this shorter box at cutoff $`t`$. If there are no contributing modes, the positive part gives the claim directly.

## 3. Averaging and recovering the volume

At fixed boundary coefficient, integration of each eigenvalue gives

```math
F_{s+q}(B,R,1)=
\frac{\int_0^1 (1-t)^{q-1} F_s(B,R,t)\,dt}
{\mathrm B(s+1,q)},\qquad
\mathrm B(x,y)=\int_0^1 t^{x-1}(1-t)^{y-1}\,dt.
```

For counting, inclusion of the endpoint has no effect on the integral. The volume term integrates to $`L_{s+q,d}V`$ since $`L_{s,d}\mathrm B(p+1,q)/\mathrm B(s+1,q)=L_{s+q,d}`$ by the gamma formula. The normalized weight proportional to $`t^p(1-t)^{q-1}`$ has mean of $`1-t`$ equal to $`\eta=q/(p+1+q)`$ by dividing $`\mathrm B(p+1,q+1)`$ by $`\mathrm B(p+1,q)`$. Hence for $`m\ge c`$ the shortening bound gives

```math
F_{s+q}(B,R,1)\le L_{s+q,d}V(1-c\eta/m).
```

Take $`h=c\eta/d`$ in the extension comparison. If $`m+h<c`$ there are no modes up to one on $`R_h`$ at $`B`$. Otherwise apply the last inequality on $`R_h`$. Its volume cost is covered because

```math
\frac{V}{|R_h|}=\prod_i\left(1-\frac h{\ell_i+h}\right)
\ge1-\sum_i\frac h{\ell_i+h}
\ge1-\frac{c\eta}{m+h}.
```

Thus $`b=(1/B+h/2)^{-1}`$ is admissible at order $`s+q`$. This works for every admissible $`B`$ at order $`s`$. Taking the limit down to the positive finite infimum proves the first inequality of the theorem. The bounds below give $`1/(2d)\le\beta(d)\le16d`$. On this interval $`B/(1+B^2)\ge16d/(1+256d^2)`$ since this function increases up to one and then decreases, and the smaller endpoint value occurs at the right, proving the second inequality.

## 4. Elementary threshold bounds

We give details to make the proof independent of the existence theorems in [1, 2]. On the unit cube the constant trial function gives $`\lambda_1\le2db`$. At $`b=1/(2d)`$ the inclusive count is at least one. At $`b=1/(4d(1+s))`$ and $`s>0`$, the first term is at least $`(1-1/(2(1+s)))^s\ge1/2`$ by comparison with the first power for $`s\le1`$ and Bernoulli's inequality otherwise. Both violate the bound since $`L_{s,d}\le L_{0,d}\le\pi^{-d}`$ by integrating $`(1-|\xi|^2)^s`$ over the unit ball with measure $`d\xi/(2\pi)^d`$ (polar coordinates).

For the upper bound let $`D`$ be a Dirichlet box of shortest side $`M`$. Its count at one is at most

```math
L_{0,d}|D|\left(1-\frac{1}{4M}\right)_+ .
```

Indeed, use the shortest side and a second side $`w`$ at sectional radius $`0<r\le1`$. Write $`x=Mr/\pi`$, $`y=wr/\pi`$. For $`x<1`$ the count vanishes. Otherwise the positive lattice count is at most $`y\sum_{j=1}^{n} f(j)`$ with $`n=\lfloor x\rfloor`$, $`f(v)=\sqrt{1-(v/x)^2}`$. Concavity on the unit subintervals gives

```math
\pi x/4-\sum_{j=1}^{n} f(j)\ge(1-f(n))/2\ge(1-\sqrt3/2)/2>1/16,
```

since $`n/x\ge1/2`$. Relative to the quarter ellipse this saves at least $`1/(4Mr)`$. In higher dimensions sum these bounds with $`r^2=(1-\sum_{i=3}^d(\pi n_i/D_i)^2)_+`$ for remaining lengths $`D_i`$ and positive integers $`n_i`$. Zero sections contribute zero. Pull out the common factor $`(1-1/(4M))_+`$. The remaining sum of areas is bounded by the positive orthant ball volume in index coordinates, since the area decreases in each coordinate and its value at each upper corner bounds the integral on that unit cell from below. This yields the stated constant.

At $`b=16d`$, the phase equation gives $`u_n\ge n\pi/(\ell+2/b)`$. Take $`D_i=\ell_i+2/b`$, $`M=m+2/b`$. For a nonzero Robin count we have $`M\ge\pi`$ and

```math
\frac{V}{|D|}\ge1-\frac{2d}{bM}=1-\frac1{8M}.
```

The Dirichlet estimate therefore proves admissibility at order zero. The integral in §3 gives it at every positive order by dropping the shortening gain. Finally, admissibility is upward closed by the phase equation. At a positive infimum a violation persists on a slightly dilated box, since the volume changes continuously and every counted frequency strictly decreases. The finitely many modes witnessing the violation then still violate the bound for a slightly larger coefficient by continuity. This contradiction proves endpoint admissibility even for inclusive counts.

## 5. A square and an interval

**Proposition.** For $`d\ge2`$ and $`\gamma\ge1`$ we have $`\beta(\gamma,d)\le1`$. In the plane $`\beta(2)>21/10`$.

For the counting obstruction use a square of side $`5/\sqrt2`$. At $`b=21/10`$ the phase at $`u=1/\sqrt2`$ exceeds $`\pi`$ because

```math
\arctan\frac{10}{21\sqrt2}>\arctan\frac13
>\frac13-\frac1{81}+\frac1{1215}-\frac1{15309}
>\frac9{28}>\frac\pi2-\frac54 .
```

Thus the first pair lies strictly below one and the bound is $`25/(8\pi)<1`$. The violation persists for slightly larger coefficients. Here $`25/8<\pi<22/7`$ follows by using four and five terms respectively in each alternating series in $`\pi/4=\arctan(1/2)+\arctan(1/3)`$.

For an interval at $`b=1`$, put $`x=(\ell+2)/\pi`$. Since $`u_j\ge j/x`$, the order-one sum vanishes for $`x<1`$. For $`n=\lfloor x\rfloor\ge1`$ its upper bound falls short of $`2x/3`$ by

```math
\frac{2x}3-n+\frac{n(n+1)(2n+1)}{6x^2}
\ge\left(\frac{n(n+1)(2n+1)}2\right)^{1/3}-n
>\frac37>\frac4{3\pi}.
```

The minimum follows by differentiation. Cubing the strict comparison gives $`343n(n+1)(2n+1)-2(7n+3)^3=147(n-1)^2+259(n-1)+58`$. Thus the sum is at most $`2\ell/(3\pi)=L_{1,1}\ell`$.

This bound holds in one dimension at every order $`s\ge1`$ by the integral in §3, using monotonicity in the coefficient at each cutoff $`t\le1`$ to apply the scaled inequality at $`\sqrt t`$. Induct on dimension for all these orders simultaneously. Sum the bound in dimension $`d-1`$ over last-axis frequencies $`v_k<1`$ at cutoffs $`1-v_k^2`$, again using monotonicity. The remaining interval sum has order $`s+(d-1)/2`$, and $`L_{s,d-1}L_{s+(d-1)/2,1}=L_{s,d}`$. This proves the proposition.

## 6. Checks and scope

**Computations.** The proof uses no numerical evidence. [Exact rational checks](programs/algebra.py) cover the cubed interval inequality through 20,000, the square phase bounds, 2,480 derivative bounds, 7,260 disk counts and 14,784 volume comparisons with beta moments. [Floating-point checks](programs/modes.py) use midpoint boundary equations, including 1,344 direct trace comparisons in dimensions two through four. Controls reject, among other changes, doubling the extension in the volume estimate and halving it in the spectral comparison. The [README](README.md) specifies the ranges and limitations.

**Scope.** The optimal gap and exact thresholds are undetermined here. The proof uses separation of variables. The comparison with the zero of the Weyl boundary coefficient in [2, Conjecture 7.1] is a separate problem.

## References

1. M. Baur and S. Larson, [Robin counting functions on cuboids in the critical scaling regime](https://arxiv.org/pdf/2609.02297v1#page=4), §1.2, equations (4)–(5), Theorem 1.2 and Lemma 3.1.
2. M. Baur and S. Larson, [Optimizing Riesz means of Robin Laplace operators on cuboids in a semiclassical limit](https://arxiv.org/pdf/2604.11076v1#page=32), Theorem 5.1, Corollary 5.5 and §7.

## Changes

Version 1, 2026-12-27. Initial report.
