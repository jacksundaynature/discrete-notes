# A single nondegenerate fold for spherical minimal annuli

2026-12-27 (version 1)

> **Status.** AMR-2026-333, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The critical-point count and nondegeneracy have an analytic proof. The numerical enclosures are computer-assisted. Nothing in Lean. A separate OpenAI Codex session ([ANS-1817](../../reviews/ANS-1817-codex-review-AMR-2026-333.md)), the same kind of system as the author, reviewed an earlier draft of version 1 and returned GAP. The author replaced CE by (C−b)E in the auxiliary identity in §3. The revised tests check both cancellations separately and reject the old factor. A second separate OpenAI Codex session ([ANS-2061](../../reviews/ANS-2061-codex-review-AMR-2026-333.md)) reviewed the corrected draft and returned CORRECT. The reviewer verified the repair, reproduced both outputs, confirmed all five expected rejections, and independently checked all four bracket endpoints at 45-digit precision. The overlap reviewer checked the repair and independently bounded the critical parameter and maximum radius. The publication edits were not reviewed again. [Pigazzini](https://arxiv.org/pdf/2607.23534v5#page=21) proved that critical points exist and are isolated and that each intermediate radius occurs at least twice. [Naff and Zhu](https://arxiv.org/pdf/2512.12877v2#page=3) described the maximum in simulations. [Manuel Ruivo de Oliveira](https://arxiv.org/pdf/2404.12304v2#page=8) proved embeddedness and containment for this branch. [Parise and Zhu](https://arxiv.org/pdf/2609.17512#page=23) treat caps smaller than a hemisphere in Theorem 9.2. [Lima](https://arxiv.org/abs/2503.16763v2) assumes a symmetry condition for balls in a hemisphere or hyperbolic space. [Dorofeev and Pigazzini](https://arxiv.org/abs/2610.35651) study hyperbolic catenoids. No human has checked anything. There is no formal proof or claim of novelty.

## 1. Question and result

Pigazzini's Problem 6.3 asks for the number and nondegeneracy of the critical points of the cap radius along de Oliveira's first rotational branch above the hemisphere. Theorem 5.13 proves existence and isolation of critical points. Naff and Zhu describe the maximum numerically, using the opposite parameter sign. [Pigazzini, pp. 25–26](https://arxiv.org/pdf/2607.23534v5#page=25) · [Naff–Zhu, Remark 1.3, pp. 3–4](https://arxiv.org/pdf/2512.12877#page=3)

**Theorem (proved analytically).** On $`0<a<1/2`$ there is exactly one critical point $`a_*`$. We have

```math
R'(a)>0\quad(a<a_*),\qquad R''(a_*)<0,\qquad R'(a)<0\quad(a>a_*).
```

Every radius in $`(\pi/2,R(a_*))`$ occurs exactly twice in this family. Nondegeneracy here concerns the scalar maximum. The full Jacobi nullity in Problem 6.4 and the higher branches in Problem 6.5 are outside the conclusion.

**Numerical enclosure (proved by rational computation).** In the original parameter and in radians,

```math
0.397862445<a_*<0.397862450,\qquad
1.9968450374<R(a_*)<1.9968450855.
```

The proof isolates a signed integral in the derivative. At a critical point the speed of the boundary parameter is elementary, and the sign of the second derivative follows without estimating that integral numerically.

## 2. The first boundary point

We recall the scalar definitions in [Pigazzini, §5, (14)–(17), (25), (29)](https://arxiv.org/pdf/2607.23534v5#page=14). On the unit three-sphere with cap center $`(1,0,0,0)`$ put

```math
\begin{aligned}
z^2&=\tfrac12+a\cos(2s),\quad z>0,\qquad
\lambda=1-z^2,\qquad c=\sqrt{\tfrac14-a^2},\\
\beta&=\int_0^s\frac{c}{z(v)\lambda(v)}\,dv,\qquad
(x_a,y_a)=\sqrt\lambda\,(\cos\beta,\sin\beta),\\
X_a(s,\theta)&=(x_a,y_a,z\cos\theta,z\sin\theta).
\end{aligned}
```

Take the first positive zero $`s_1`$ of $`G_a=y_a\dot z-z\dot y_a`$, with dots denoting $`s`$-derivatives. The truncation is $`-s_1\le s\le s_1`$ and $`R(a)=\arccos x_a(s_1)`$. We suppress the subscript $`a`$ on the profile functions.

Set $`b=2a`$, $`t=2s`$, $`r(b)=R(b/2)`$ and write

```math
C=\cos t,\quad S=\sin t,\quad h=\sqrt{1-b^2},\quad
D=1+bC,\quad E=2D-h^2=D^2+b^2S^2,\quad q=b+C.
```

Now $`z=\sqrt{D/2}`$, $`c=h/2`$ and $`\beta_t=h/(\sqrt{2D}(1-bC))`$. Here $`D\ge1-b>0`$, $`E\ge(1-b)^2>0`$ and $`1-bC>0`$. With the principal arctangent put

```math
\alpha=\arctan\frac{bS}{hz},\qquad
F=\beta-\alpha,\qquad f=F_t=\frac{h\sqrt{D/2}}{E}.
```

Indeed $`h^2D+2b^2S^2=(1-bC)E`$, so differentiating gives $`\alpha_t=b(2CD+bS^2)\beta_t/E`$. Subtracting from $`\beta_t`$ gives the displayed $`f`$ because $`E-b(2CD+bS^2)=D(1-bC)`$. Also $`z\dot z=-aS`$ gives

```math
G_a=-\frac{c\cos\beta+(aS/z)\sin\beta}{\sqrt\lambda}
=-\frac{c\cos F}{\sqrt\lambda\cos\alpha}.
```

Thus $`F`$ starts at zero and increases strictly. To locate its first crossing of $`\pi/2`$, put $`k=(1-b)/(1+b)`$ and $`w=\arctan(k\tan(t/2))`$ for $`0\le t<\pi`$. Then $`dw/dt=h^2/(2E)`$ and

```math
F(b,t)=\int_0^w W_k(v)\,dv,\qquad
W_k(v)^2=\frac{2D(b,t(v))}{h^2}
=1+\frac{k}{k^2\cos^2 v+\sin^2 v}.
```

Here $`W_k>0`$ and the last equality follows by substituting $`\tan(t/2)=\tan v/k`$. Integrating the square gives $`w+\arctan(\tan w/k)`$. Hence $`F(b,\pi)>\pi/2`$ by continuity and $`W_k>1`$, while Cauchy–Schwarz gives $`F(b,\pi)\le\pi/\sqrt2`$ and $`F\le\sqrt3\,\pi/4<\pi/2`$ at $`w=\pi/4`$.

Consequently $`T=2s_1`$ is the unique solution of $`F(b,T)=\pi/2`$ in $`(0,\pi)`$, smooth by the implicit function theorem since $`f>0`$. Write $`U=k\tan(T/2)>1`$. At $`t=T`$,

```math
q=(1-b)\frac{k-U^2}{k^2+U^2}<0,\qquad
p=-\cot r=\frac{bS}{D}=\frac{(1-k)U}{k+U^2}.
```

Indeed $`\beta=\pi/2+\alpha`$ gives $`\cos r=-\sqrt\lambda\sin\alpha<0`$ and $`\cos^2 r=b^2S^2/E`$. Thus $`r=\pi/2+\arctan p`$.

Both endpoint limits are $`\pi/2`$. At zero use $`0<p\le b/(1-b)`$. As $`b\to1`$, $`W_k\to1`$ uniformly on each interval $`[\delta,\pi/2]`$ with $`0<\delta<\pi/2`$ and $`\int_0^\delta W_k\le\sqrt{\pi\delta}`$ by the square integral. Therefore at every fixed $`w<\pi/2`$ the phase tends to $`w`$. Since the phase is increasing, the shooting value of $`w`$ tends to $`\pi/2`$, so $`U\to\infty`$ and $`p\le1/U\to0`$. Since $`p>0`$ inside, a maximum occurs in the interior.

## 3. The derivative and its crossings

Subscripts denote partial derivatives. Put

```math
J(b,t)=\int_0^t\frac{\cos v}{\sqrt{1+b\cos v}}\,dv.
```

At fixed upper limit the following cancellation removes the squared denominator.

```math
h^2 f_b+\partial_t(2Sf)=\frac{hC}{2\sqrt{2D}},
\qquad
h^2 F_b=-2Sf+\frac{hJ}{2\sqrt2}.
```

To prove this, write $`H=h^2`$ and use $`E_b=2q`$, $`E_t=-2bS`$. Logarithmic differentiation gives

```math
\frac{f_b}{f}=-\frac bH+\frac C{2D}-\frac{2q}E,
\qquad
\frac{f_t}{f}=-\frac{bS}{2D}+\frac{2bS}E.
```

The two cancellations follow by expanding $`S^2=1-C^2`$.

```math
\begin{aligned}
Hq-2bS^2&=(1-b^2)(b+C)-2b(1-C^2)=(C-b)E,\\
2bD+HC-2bS^2&=2b(1+bC)+(1-b^2)C-2b(1-C^2)=CE.
\end{aligned}
```

Consequently

```math
\begin{aligned}
\frac{Hf_b+\partial_t(2Sf)}{f}
&=-b+2C+\frac{HC-2bS^2}{2D}-\frac{2(Hq-2bS^2)}E\\
&=b+\frac{HC-2bS^2}{2D}=\frac{CE}{2D}.
\end{aligned}
```

Multiplying by $`f`$ proves the first identity. Integrate from zero to $`t`$ using $`F(b,0)=0`$ and $`\sin 0=0`$ to get the second. On compact subintervals of $`0<b<1`$ the denominators are bounded away from zero for $`0\le t\le\pi`$, so the integrands and their partial derivatives are continuous there.

Evaluate at $`T`$ unless indicated. Since $`J\le S`$ by $`u/\sqrt{1+bu}\le u`$ for either sign of $`u=\cos v`$, and $`E<2D`$ and $`D<2`$ give $`4S\sqrt D/E>2S/\sqrt D>S`$, we have $`F_b<0`$. In particular

```math
T'=-F_b/f=\frac{2S-EJ/(2\sqrt D)}{h^2}>0.
```

The partial derivatives of $`bS/D`$ with respect to $`b,t`$ are $`S/D^2,bq/D^2`$. Since $`1+p^2=E/D^2`$ and $`h^2+2bq=E`$, we obtain

```math
r'=\frac{S+bqT'}{E}=\frac{S}{h^2}(1-K),\qquad
K=\frac{bqJ}{2S\sqrt D}.
```

This also agrees with (31) of the source, since $`T'(b)=s_1'(b/2)`$, $`z^2=D/2`$ and $`R'(a)=2r'(2a)`$.

**At every zero of $`r'`$ we have $`K'>0`$.** Indeed $`K=1`$ forces $`J=2S\sqrt D/(bq)<0`$ and $`T'=-S/(bq)`$. Along the curve at this point,

```math
q'=1+\frac{S^2}{bq},\qquad
D'=C+\frac{S^2}{q}=\frac{D}{q},\qquad
\frac{S'}S=-\frac{C}{bq},\qquad
\frac{J'}J=\frac{J_b}{J}+\frac{CT'}{\sqrt D\,J}=\frac{J_b}J-\frac C{2D}.
```

The moving endpoint contributes the positive term $`-C/(2D)`$ above. Since both negative factors retain their signs locally, we can take the logarithmic derivative of $`b(-q)(-J)/(2S\sqrt D)`$ and use $`1/q+C/(bq)=1/b`$ and $`K=1`$ to obtain

```math
K'=\frac2b-\frac1{2q}+\frac{S^2}{bq^2}-\frac C{2D}+\frac{J_b}J>0,\qquad
J_b=-\frac12\int_0^T\frac{\cos^2 v}{(1+b\cos v)^{3/2}}\,dv<0.
```

Every summand in $`K'`$ is positive because $`C<-b`$, $`q<0`$ and $`J<0`$. Thus $`r''=-SK'/h^2<0`$ at every critical point. Two such points would force a minimum between them, since neither could minimize on the closed interval they bound. Existence was proved in §2. The negative second derivative forces a change from positive to negative. Continuity of the first derivative and absence of other zeros extend those signs to both intervals, and $`R''(a_*)=4r''(2a_*)<0`$. The two monotone intervals and endpoint limits prove the multiplicity assertion.

## 4. Numerical certificate

The calculation uses $`\beta`$ and $`\beta_b`$ directly, independently of the reduction to $`J`$. Put $`x=\tan(t/2)`$ and $`M=Sf-bqF_b`$. At the shooting point $`M=Ef r'`$. The last three columns give enclosures in units of $`10^{-11}`$. Residuals are $`F-\pi/2`$ at the two ends of the given $`x`$ interval. The bound on $`M`$ covers that entire interval.

| $`b`$ | $`x`$ interval | Left residual | Right residual | $`M`$ |
|---|---|---|---|---|
| 0.79572489 | [16.637580265, 16.637580270] | [−7, −6] | [6, 7] | [286, 323] |
| 0.79572490 | [16.637581325, 16.637581335] | [−10, −9] | [17, 18] | [−442, −369] |

Thus the two values of $`b`$ bracket the maximum. By $`T'>0`$ the outer $`x`$ endpoints bound its coordinate. On that rectangle $`q<0`$ even at the largest $`b`$ and smallest $`x`$. Hence $`p=2bx/(1+b+(1-b)x^2)`$ increases with $`b`$ and decreases with $`x`$. Evaluating $`\pi/2+\arctan p`$ at the corresponding opposite corners gives the bounds in §1.

**Error proof.** Split the integral for the original angle at $`t=\pi/2`$. Use $`v=\tan(t/2)`$ on the first piece and its reciprocal on the second. Integrate respectively on $`[0,1]`$ and $`[1/x,1]`$, taking $`C=\pm(1-v^2)/(1+v^2)`$ with plus first. Set $`A=1+v^2\pm b(1-v^2)`$, $`B=1+v^2\mp b(1-v^2)`$. The integrands for $`\beta,\beta_b`$ at fixed $`x`$ are

```math
g=\frac{\sqrt2\,h\sqrt{1+v^2}}{\sqrt A\,B},\qquad
gL,\qquad L=-\frac b{h^2}-\frac{C}{2D}+\frac{C}{1-bC}.
```

On complex discs of radius $`1/8`$ about the segments, $`1+v^2,A,B`$ all have the form $`P+Qv^2`$ with $`1/5\le P,Q\le9/5`$. Writing $`y=\Re v`$, their real parts are at least $`3(P+Qy^2)/4`$ and moduli at most $`5(P+Qy^2)/4`$, since $`Q/64<P/4`$. Hence the principal roots are analytic, $`|g|<17`$ by $`h^2<0.38`$, $`|B|\ge3/20`$ and $`|1+v^2|/|A|\le 25/3`$. Each cosine quotient in $`L`$ has modulus at most $`25/3`$ by the same bounds on $`(1-v^2)/A`$ and $`(1-v^2)/B`$. Thus $`|L|<15`$ and both integrands are bounded by 300.

Cauchy's fourth derivative estimate and composite Simpson quadrature with $`N=32768`$ equal subintervals per piece give a combined absolute error at most $`2\cdot24\cdot300\cdot8^4/(180N^4)`$ for each integral. With $`\delta=10^{-22}`$, round $`g`$ down to a multiple of $`\delta`$ by integer square root, multiply by the exact $`L`$ and round down again. This adds at most $`32\delta`$ by positivity of the weights and total length at most two.

For clarity, at a node $`v=i/j`$ with $`b=m/d`$ write $`\ell=j^2+i^2`$, $`V=\pm(j^2-i^2)`$, $`A_0=d\ell+mV`$, $`B_0=d\ell-mV`$ and $`H_0=d^2-m^2`$. Substitution gives the integer ratios used in `segment`.

```math
g^2=\frac{2H_0d\ell j^4}{A_0 B_0^2},\qquad
L=-\frac{md}{H_0}+\frac{dV(2A_0-B_0)}{2A_0 B_0}.
```

The argument `end` is the length of the segment. If it is $`m_0/d_0`$ in lowest terms, the nodes are $`((d_0-m_0)N+i_0m_0)/(Nd_0)`$ for $`0\le i_0\le N`$. Taking the floor before the integer square root preserves the floor of the root.

Use $`\alpha=\arctan u`$ with $`u=bS/(hz)`$ and

```math
\alpha_b=\frac{u}{1+u^2}\left(\frac1{bh^2}-\frac C{2D}\right).
```

On each bracket $`S,C`$ decrease and $`C<-0.9`$. The reciprocal segment added as $`x`$ increases has $`L\le-b/h^2+1/(2D_{\min})-1/2<0`$, since $`C/(1-bC)<-1/2`$ there. Thus the endpoint bounds enclose $`\beta_b`$ throughout. Bound $`u,f,\alpha_b`$ by inserting the ranges of $`S,C,D`$ in their positive factors, using that $`C/D`$ increases with $`C`$ and bounding $`u`$ and $`1+u^2`$ separately. Subtract the $`\alpha_b`$ interval from that of $`\beta_b`$. The program checks $`F_b<0`$. Since $`q<0`$ too, the largest $`qF_b`$ uses both lower endpoints and the smallest uses both upper endpoints. This bounds $`M`$ throughout. For all remaining roots use the floor and the next multiple of $`\delta`$. For $`0<y<1`$ the first 40 terms of the alternating arctangent series give a lower bound with error at most $`y^{81}/81`$. Use $`\pi/2=2(\arctan(1/2)+\arctan(1/3))`$ by tangent addition. All input decimals are exact rationals.

## 5. Geometric consequences and scope

The two parameters at any radius strictly between $`\pi/2`$ and $`R(a_*)`$ give non-congruent annuli. Indeed $`\dot z^2=a^2 S^2/z^2`$ and $`a^2S^2+c^2=z^2\lambda`$, so $`|\partial_s X_a|^2=\dot z^2/\lambda+\lambda\dot\beta^2=1`$. The angular vector is orthogonal to it and has length $`z`$. In the resulting metric $`ds^2+z^2d\theta^2`$, any path to the boundary has length at least the absolute change in $`s`$, and a meridian realizes $`s_1-|s|`$. The farthest set is exactly the circle $`s=0`$. Its length $`2\pi\sqrt{1/2+a}`$ determines $`a`$ intrinsically. This is the argument of [Pigazzini, Lemma 5.12](https://arxiv.org/pdf/2607.23534v5#page=21).

By [Pigazzini, Theorem 5.13(iii)–(iv)](https://arxiv.org/pdf/2607.23534v5#page=21), the space of rotationally invariant, reflection-even Jacobi–Robin fields has dimension one at a critical parameter and zero elsewhere. Section 3 singles out $`a_*`$ as the only such critical parameter and proves $`R''(a_*)<0`$. The full nullity and the behavior of higher branches remain outside this result.

**Limits of checking.** The scalar proof uses only the formulas in §2. We checked the relevant definitions, statements and questions in a saved text extraction of Pigazzini v5 because the online PDF was unavailable during revision. We read Naff and Zhu's numerical discussion selectively. We relied on the cited geometric results for embeddedness, minimality and the Jacobi–Robin characterization. We did not recheck all their proofs, repeat the earlier literature search, audit the arithmetic libraries or verify the report in a proof assistant.

## Changes

Version 1, 2026-12-27. Corrections to the draft follow.

- **§3.** The draft used $`CE`$ for $`h^2q-2bS^2`$. Its actual value differs from that expression by $`-bE<0`$. We proved the corrected factorization $`(C-b)E`$ and the separate numerator identity that yields $`CE`$ after cancellation. This closes the gap in the derivative proof. The unique strict maximum, its negative second derivative and the two preimages at each intermediate radius follow as stated in §1.
- **Checks.** The earlier symbolic test covered the combined derivative equation and missed the erroneous intermediate step. We added direct checks for both cancellations and a negative control that restores the erroneous factor. The README now specifies the scope of the checks. The numerical enclosures in §1 follow from the separate calculation in §4.
- **References and scope.** Corrected names and citations, made the sector of the Jacobi–Robin conclusion explicit and limited the background discussion to the sources used here.
