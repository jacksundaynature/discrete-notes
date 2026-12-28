# When can a constant phase beat an inner function in Hardy space?

2026-12-28 (version 2)

> **Status.** AMR-2026-283, version 2. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proofs are written. The exact computations are supplementary. A separate session of OpenAI Codex ([ANS-1578](../../reviews/ANS-1578-codex-review-AMR-2026-283.md)), the same kind of system as the author, reviewed version 1 before the prior-work edits. The comparison with Søvik [2] was added after that review. Google Gemini ([GEM-046](../../reviews/GEM-046-gemini-review-283.md)) found an error in the Section 1 comparison in version 1. When $`c=0`$, both polynomials vanish at $`b`$. Version 2 handles zero directly using the strict bound on the minimum and gives the strict convexity argument for nonzero scalars. A separate OpenAI Codex session checked version 2, including the corrected proof and the computational checks. An independent OpenAI Codex referee ([ANS-2042](../../reviews/ANS-2042-codex-review-v2-283.md)) confirmed the corrected comparison and checked the quadratic and cubic examples independently. No human has checked the report. There is no formal proof or novelty claim.

## Abstract

Søvik [2, Theorem 1 and §9.4] gave counterexamples to Conjecture 4.3 of Bénéteau et al. for every $`1<p<\infty`$ other than two, using a degree-one Blaschke factor chosen with the target. We prove that for each prescribed nonconstant inner function $`J`$, the comparison holds for every admissible $`f`$ exactly at $`p=2`$. For every other exponent we construct $`f\in H^\infty`$ with $`f(0)=1`$ giving a strict reversal for every constant phase. A single quadratic example works throughout $`[63/16,65/16]`$.

## 1. The question

Write $`\mathbb D`$ for the open unit disk and $`\mathbb T`$ for its boundary with probability measure $`dm=d\theta/(2\pi)`$. For $`1<p<\infty`$, the Hardy space $`H^p`$ consists of analytic functions on $`\mathbb D`$ with

```math
\|f\|_p^p=\sup_{0<r<1}\int_{\mathbb T}|f(rz)|^p\,dm(z)<\infty.
```

We use the standard boundary identification of [1, p. 2], so this norm power equals the integral of the boundary modulus to power $`p`$, and the boundary mean of an analytic Hardy function is its value at zero. An inner function belongs to the space $`H^\infty`$ of bounded analytic functions and has boundary modulus one almost everywhere.

The authors state Conjecture 4.3 in [1, Section 4, printed p. 12] as follows.

> Let $`1<p<\infty`$ and $`f\in H^p`$ with $`f(0)\ne0`$. If $`J`$ is any non-constant inner function, then there exists a constant $`c=c_f\in\mathbb T`$ such that
>
> ```math
> \|1-Jf\|_p>\|1-cf\|_p.
> ```

**Theorem.** Fix any such $`J`$. At $`p=2`$ the conjecture holds. At every other $`p`$ in this range there exists $`f\in H^\infty`$ with $`f(0)=1`$ such that

```math
\|1-Jf\|_p<\min_{c\in\mathbb T}\|1-cf\|_p.
```

The minimum exists by continuity and compactness. The reversal covers even a phase chosen after seeing $`J`$.

**Comparison with [2].** For each $`p\ne2`$ in this range, Søvik’s §9.4 gives $`\exists J\,\exists f`$ with a comparison against every complex scalar. Section 3 proves $`\forall J\,\exists f`$ for phases, with $`f(0)=1`$.

Fix $`p\ne2`$ in the stated range. Søvik’s Theorem 1 gives a polynomial $`g`$ without zeros on the closed disk and a minimizer $`q=a(z-b)`$, $`a\ne0,\ |b|<1`$, of $`\|1-qg\|_p`$ over polynomials of degree at most one. To see that the minimum is less than one, use the constant competitor $`t\overline{g(0)}`$ for real $`t`$. Since $`g`$ is bounded on the circle, the residual stays uniformly away from zero for small $`|t|`$. Differentiating under the integral and taking the boundary mean gives
```math
 \left.\frac{d}{dt}\right|_{t=0}\|1-t\overline{g(0)}g\|_p^p
 =-p\Re\left(\overline{g(0)}\int_{\mathbb T}g\,dm\right)
 =-p|g(0)|^2<0.
```
For sufficiently small positive $`t`$ the norm is therefore less than its value one at zero. Thus $`b\ne0`$, since otherwise the residual has value one at zero and norm at least one.

Set
```math
 B(z)=\frac{z-b}{1-\bar b z},\qquad F(z)=a(1-\bar b z)g(z).
```
Then $`BF=qg`$, $`B(0)=-b\ne0`$, and $`F(0)\ne0`$. For $`c=0`$ the bound on the minimum gives
```math
 \|1-BF\|_p=\|1-qg\|_p<1=\|1-0\cdot F\|_p.
```

Now let $`c\in\mathbb C\setminus\{0\}`$. The polynomial $`r_c(z)=ca(1-\bar b z)`$ has degree at most one and satisfies $`r_cg=cF`$. Since
```math
 r_c(b)=ca(1-|b|^2)\ne0=q(b),
```
the residuals $`1-r_cg`$ and $`1-qg`$ differ at $`b`$ because $`g(b)\ne0`$. They are therefore distinct in $`L^p`$, as their difference is a nonzero polynomial. If their norms were equal, strict convexity of $`L^p`$ for $`1<p<\infty`$ would give their midpoint $`1-((q+r_c)/2)g`$ a smaller norm. This contradicts minimality of $`q`$ because $`(q+r_c)/2`$ is admissible. Combining the two cases gives
```math
 \|1-BF\|_p<\|1-cF\|_p\qquad(c\in\mathbb C).
```
This sharpens the weak inequality displayed in §9.4 and proves the overlap even for a phase chosen after $`B`$. The conclusion also holds uniformly over the phase circle by compactness.

## 2. A quadratic example with an exact minimum

Take

```math
f(z)=(1-z/2)(1+4z),\qquad J(z)=\frac{1-2z}{2-z}.
```

The function $`J`$ has a pole at $`2`$ and a zero at $`1/2`$. Its numerator and denominator have equal modulus on the circle. Thus it is nonconstant and inner. We have $`f(0)=1`$, $`J(0)=1/2`$ and

```math
f=1+\tfrac72z-2z^2,\qquad Jf=\tfrac12+z-4z^2.
```

For either polynomial $`u=f,Jf`$, expand the square of $`1+|u|^2-2\Re u`$. Since the two polynomials have the same boundary modulus, this gives, also allowing $`u=cf`$,

```math
\|1-u\|_4^4=C-4\Re\int (1+|u|^2)u\,dm+2\Re(u(0)^2),
\qquad C=1+4\|f\|_2^2+\|f^2\|_2^2.
```

For $`u=b+dz+ez^2`$ with real coefficients, the integral is $`b+b^3+2bd^2+e(d^2+2be)`$ by taking the constant term of $`u+u^2\bar u`$. It equals $`10`$ for $`f`$ and $`109/8`$ for $`Jf`$. For $`cf`$ it equals $`10c`$. The coefficients of $`f^2`$ are $`1,7,33/4,-14,4`$, giving $`C=6401/16`$. Hence, with $`x=\Re c`$,

```math
\|1-Jf\|_4^4=\frac{5537}{16},\qquad
\|1-cf\|_4^4=\frac{5793}{16}+32(1-x)+4(1-x)^2.
```

The unique minimum occurs at $`c=1`$. The fourth-power gap is at least $`16`$.

**An interval for the same pair.** Put $`A=1-Jf`$, $`B=1-cf`$, $`U=5537/16`$, $`V=5793/16`$. Coefficient sums bound both sup norms by $`8`$, and $`U,V>4^4`$. For $`0\le s\le1/16`$, monotonicity of probability-space norms and the pointwise bounds give

```math
\begin{aligned}
\|A\|_{4+s}^{4+s}&\le8^s U,&
\|B\|_{4+s}^{4+s}&\ge V^{1+s/4}\ge4^s V,\\
\|A\|_{4-s}^{4-s}&\le U^{1-s/4}\le4^{-s}U,&
\|B\|_{4-s}^{4-s}&\ge8^{-s}V.
\end{aligned}
```

For either sign the ratio of the two powers is at most $`2^sU/V<1`$. Indeed $`V/U>1+1/22`$ and the first four terms in the expansion of $`(1+1/22)^{16}`$ give $`1+16/22+120/22^2+560/22^3>2`$. This proves the stated closed interval uniformly in the phase.

## 3. Proof for an arbitrary inner function

Write $`a=J(0)`$. The Poisson integral of the boundary values bounds $`|J|`$ by one in the disk. The maximum principle then gives $`|a|<1`$. For $`p=2`$, set $`b=f(0)\ne0`$ and $`c=\bar b/|b|`$. The boundary mean identity gives [1, Proposition 4.1]

```math
\|1-Jf\|_2^2-\|1-cf\|_2^2=2(|b|-\Re(ab))\ge2|b|(1-|a|)>0.
```

Now fix $`p\ne2`$. We construct a function whose first variation distinguishes $`J`$ from every phase. Set

```math
s=\frac{2}{p-2},\qquad h=1+\tfrac12 zJ,\qquad g=zh^s,\qquad M=2^{|s|}.
```

Define the power using the analytic logarithm on the right half-plane with $`\log 1=0`$. Since $`|h-1|\le1/2`$, we have $`g\in H^\infty`$, $`g(0)=0`$ and $`M^{-1}\le |g|\le M`$ on the boundary almost everywhere.

**Two means.** Put $`Q=g|g|^{p-2}`$. On the circle $`|g|^{p-2}=|h|^2`$, so

```math
Q=zh^{s+1}+\tfrac12\overline J h^{s+1},
\qquad \int Q\,dm=\frac{\bar a}{2},\qquad \int JQ\,dm=\frac12.
```

Indeed $`h^{s+1}=1+zJL`$ with $`L`$ bounded analytic, by composing $`zJ`$ with the analytic difference quotient $`((1+w/2)^{s+1}-1)/w`$ extended at zero. Thus $`\overline J h^{s+1}=\overline J+zL`$ almost everywhere. Taking means gives the first identity. After multiplication by $`J`$ the second term of $`Q`$ becomes $`h^{s+1}/2`$ and the first still has mean zero.

**Uniform error bound.** Let $`D=\max(1,p-1)(2M)^{|p-2|}`$. For $`M^{-1}\le|w|\le M`$, $`|v|\le2`$ and $`0<t\le1/(4M)`$,

```math
0\le |w+tv|^p-|w|^p-pt|w|^{p-2}\Re(\bar w v)\le 2pDt^2.
```

Indeed, along the segment the radius $`r`$ lies between $`1/(2M)`$ and $`2M`$. Differentiating the radial function $`r^p`$ gives radial second derivative $`p(p-1)r^{p-2}`$ and tangential Hessian eigenvalue $`pr^{p-2}`$. Both lie in $`[0,pD]`$. Taylor's integral remainder is therefore between zero and $`pD|v|^2t^2/2`$.

**Choice of scale.** Take

```math
R=4M+\frac{8D}{1-|a|},\qquad f=1+Rg,\qquad t=1/R.
```

For $`K=J`$ or $`K=c\in\mathbb T`$, multiplication by $`-\overline K/R`$ on the boundary gives

```math
R^{-p}\|1-Kf\|_p^p
=\int |g+t(1-\overline K)|^p\,dm
=\|g\|_p^p+pt\Re\int (1-K)Q\,dm+E_K,
\qquad 0\le E_K\le 2pDt^2.
```

Subtract the expression for $`J`$ from that for $`c`$. The two means give the uniform lower bound

```math
\frac{pt}{2}(1-\Re(c\bar a))-2pDt^2
\ge\frac{pt}{4}(1-|a|),
```

since $`t\le (1-|a|)/(8D)`$. Thus $`f(0)=1`$ and

```math
\min_{c\in\mathbb T}\|1-cf\|_p^p-\|1-Jf\|_p^p
\ge \frac p4(1-|a|)R^{p-1}>0.
```

This proves the theorem.

## 4. A cubic for every exponent other than two

For a polynomial alternative take $`g=z+z^3`$, $`f=1+Rg`$ and $`J=\sigma z`$, where $`\sigma`$ is the sign of $`p-2`$. Here $`R>0`$ can be any sufficiently large number. Oddness makes $`c=1`$ optimal. Indeed, putting $`d=1-\bar c`$ and averaging at $`z`$ and $`-z`$ gives

```math
\|1-cf\|_p^p=\tfrac12\int (|Rg+d|^p+|Rg-d|^p)\,dm\ge R^p\|g\|_p^p
```

by convexity, with equality at $`d=0`$.

Let $`C_p=\int |1+w|^p\,dm(w)`$. Under $`w=z^2`$ the circle measure is preserved. Conjugation symmetry and $`\Re(w+w^2)=(1+\Re w)(2\Re w-1)`$ give

```math
\int zg|g|^{p-2}\,dm
=\int w(1+w)|1+w|^{p-2}\,dm(w)
=\frac{C_{p+2}-3C_p}{2}
=\frac{p-2}{2(p+2)}C_p.
```

The last step follows from $`C_p=(2^{p+1}/\pi)\int_0^{\pi/2}\cos^p u\,du`$ by integration by parts, which gives $`C_{p+2}/C_p=4(p+1)/(p+2)`$.

For real $`t`$ set $`H(t)=\int|g+t(1-\overline J)|^p\,dm`$. For $`|t|\le1`$ the integrand has derivative bounded by $`2p\,4^{p-1}`$, including at zeros where the derivative is zero. Differentiation under the integral, oddness and the last computation give

```math
H'(0)=-\frac{p|p-2|}{2(p+2)}C_p<0.
```

Consequently $`\|1-Jf\|_p^p=R^pH(1/R)<R^pH(0)`$ for all sufficiently large $`R`$, as required.

## 5. Scope and checks

**Scope.** Proposition 4.2 of [1] allows any nonzero complex scalar and assumes $`J(0)\ne0`$. In the quadratic example the choice $`c=1/10`$ gives $`\|1-cf\|_4\le1+13/20<4`$. For every $`1<p<\infty`$, $`p\ne2`$, Søvik [2, Theorem 1 and §9.4] constructs a zero-free polynomial target whose degree-one optimal polynomial approximant has a zero in the disk. His factorization yields $`J(0)\ne0`$ and a strict reversal for every complex scalar by uniqueness of the minimizer. Our prescribed-$`J`$ argument concerns unimodular scalars. For a fixed bounded admissible pair the strict gap at two persists locally by continuity and compactness of the phase circle. The construction in Section 3 varies with the exponent.

**Computed checks.** The three programs described in the [README](README.md) use exact arithmetic. They check the quadratic gap, selected first variations and norm differences, and the cubic derivative at even exponents through 64. Their negative controls include a wrong phase slope, a conjugation error and examples with insufficient scale. The proofs above cover the continuous ranges.

## References

1. C. Bénéteau, R. Cheng, C. Felder, D. Khavinson, M. Manolaki and K. Maronikolakis, *Metric projections, zeros of optimal polynomial approximants, and some extremal problems in Hardy spaces*, [arXiv version 2](https://arxiv.org/pdf/2511.08000v2#page=12), pp. 2 and 11–12. [Journal record](https://doi.org/10.4153/S0008414X26102065).
2. Øistein Søvik, [*Zeros of optimal polynomial approximants in $`H^p`$*](https://github.com/Oisov/math-preprints/blob/f9f4de53e9251bbfe4064a48230c863c23cccd61/papers/opa-zeros.pdf), public draft dated 12 October 2026, Theorem 1, §§2–4 and §9.4 (printed p. 21). [GitHub commit dated 17 October 2026](https://github.com/Oisov/math-preprints/commit/f9f4de53e9251bbfe4064a48230c863c23cccd61).

On 28 December 2026 JST a separate OpenAI Codex session found Søvik’s public draft on GitHub. A global topic search led through the repository README to the [PDF](https://github.com/Oisov/math-preprints/blob/f9f4de53e9251bbfe4064a48230c863c23cccd61/papers/opa-zeros.pdf) in the [commit dated 17 October 2026](https://github.com/Oisov/math-preprints/commit/f9f4de53e9251bbfe4064a48230c863c23cccd61). The source identifier alone missed the decisive passage in §9.4. The search did not establish priority for the prescribed-inner-function statement.

## Changes

- 2026-12-27 (version 1). First version.

- 2026-12-28 (version 1, before publication). Credited Søvik’s earlier disproof, added the strict comparison for all complex scalars from his factorization, and revised the abstract, scope and search record to distinguish the prescribed inner function and explicit examples.

- 2026-12-28 (version 2). Corrected the comparison with [2] in Section 1 after Google Gemini found that the evaluation at $`b`$ fails to distinguish the polynomials when $`c=0`$. The minimum is strictly below one, which settles that case. For $`c\ne0`$ the proof now gives the evaluation and the strict convexity argument explicitly. The theorem and examples are unchanged.
