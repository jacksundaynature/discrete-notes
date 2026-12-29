# Eventual strict increase of the orthogonal speed of parabolic maps

2026-12-27 (version 1)

> **Status.** AMR-2026-354, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-3032](../../reviews/ANS-3032-codex-review-AMR-2026-354.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. The reviewer independently reproduced the step and kernel checks and verified the rational orbit. No proof repair was required. The publication edits were not reviewed again. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

Christodoulou and Zarvalis [1, §6, p. 23] ask whether the orthogonal speed of a parabolic map is eventually increasing. We prove eventual strict increase, including the case of zero hyperbolic step. In a half-plane we bound the imaginary part of a primitive of the reciprocal displacement along the orbit. Adding a bounded angular correction to this imaginary part makes the resulting increments absolutely summable. A positive kernel then rules out repeated inward displacements.

## 1. Question and result

The question in [1, §6] reads

> In other words, we ask if the orthogonal speed of parabolic maps is eventually increasing.

Let $`\mathbb D`$ be the open unit disc, with distance induced by $`|dz|/(1-|z|^2)`$. A parabolic map here is a holomorphic self-map $`f`$ without interior fixed point, with Denjoy–Wolff point $`\tau\in\partial\mathbb D`$ and angular derivative $`f'(\tau)=1`$. A projection minimizes hyperbolic distance to the given set.

**Theorem.** Fix $`z,w\in\mathbb D`$ and let $`\gamma`$ be the geodesic ray from $`w`$ to $`\tau`$. For every such parabolic map the sequence

```math
d_{\mathbb D}(w,\pi_\gamma(f^n(z)))
```

is eventually strictly increasing. The usual orthogonal speed takes $`w=z`$. The threshold may depend on all the data.

The authors give the positive-step case on p. 23. Their Example 3.2 uses more general curves. Betsakos and Karamanlis [2, Theorem 1.1] prove strict increase for continuous semigroups. Discrete maps can even fail to be injective, as in Section 6 below, whereas positive-time semigroup maps are injective by uniqueness for the generating differential equation. We give a discrete proof for both steps.

Use a rotated Cayley transform followed by a vertical translation and a positive dilation to take $`\tau,w`$ to $`\infty,1`$ in $`\mathbb H=\{z:\Re z>0\}`$. Denote the conjugate by $`F`$ and the orbit by $`z_n=x_n+iy_n`$. By Denjoy–Wolff, Julia's lemma and Julia–Carathéodory,

```math
|z_n|\to\infty,\qquad F(z)=z+p(z),\quad \Re p\ge0,\qquad F(R)/R\to1\quad(R\to+\infty).
```

If $`\Re p`$ vanishes anywhere, $`p`$ is a nonzero imaginary constant and the modulus eventually increases strictly. Otherwise $`\Re p>0`$ and $`x_n`$ increases.

In the normalization of [1, §2], $`\cosh d_{\mathbb H}(z,w)=|z+\bar w|/(2\sqrt{\Re z\Re w})`$. For $`s\ge1`$ real, minimizing the squared hyperbolic cosine amounts to minimizing $`s+|z|^2/s`$. The projection is $`\max(1,|z|)`$, so the eventual distance is $`\frac12\log|z_n|`$. We will show that eventually $`\Re(\bar z_n p(z_n))>0`$ when $`\Re p>0`$. This suffices by expanding the squared modulus. The same conclusion on distances holds for any fixed ray ending at $`\tau`$ and any fixed observer. Normalize at the ray's origin and use the same minimization formula, which gives strictly increasing distance beyond the observer's projection.

## 2. Loss of hyperbolic step

Put $`r_n=2\sinh d_{\mathbb H}(z_n,z_{n+1})`$. By Schwarz–Pick these numbers are nonincreasing. Zero and positive hyperbolic step mean respectively that their limit is zero or positive. We suppress the index on $`\lambda_n,a_n,\delta_n`$ and write

```math
z=z_n,\quad x=\Re z,\quad w=z+p(z),\quad
\lambda=p(z)/x,\quad a=\Re\lambda,\quad \delta=|\lambda|,\quad
r=r_n=\frac{\delta}{\sqrt{1+a}},\quad s=r_{n+1}.
```

As $`a\le\delta`$, the displacements $`\lambda`$ are bounded and tend to zero exactly in the zero-step case.

Use the disc coordinate $`\zeta=(v-z)/(v+\bar z)`$. By Schwarz's lemma there is a holomorphic $`g`$ with $`|g|\le1`$ such that

```math
\frac{p(v)-p(z)}{p(v)+\overline{p(z)}}=\zeta g(\zeta).
```

For $`0\le u\le1`$, set $`\zeta_u=u\lambda/(2+u\lambda)`$, $`d_u=g(\zeta_u)-1`$, and $`E_u`$ by

```math
\frac{p(z+up(z))}{p(z)}=1+u(a+E_u),\qquad
E_u=\frac{a(1+u\lambda/2)d_u}{1-u\lambda d_u/2}.
```

This follows by solving the preceding fraction. Write $`E=E_1`$, $`D=-a\Re d_1\ge0`$, and $`a'=\Re p(w)/\Re w`$. Then $`(1+a)(a'-a)=\Re(\lambda E)`$, whence

```math
\begin{aligned}
(1+a)(1+a')\left(1-\frac{s^2}{r^2}\right)
&=(1+a)(1+a')-|1+a+E|^2\\
&=-\Re((2+\bar\lambda)E)-|E|^2\\
&=\frac{|2+\lambda|^2 D}{2|1-\lambda d_1/2|^2}.
\end{aligned}
```

In the last line the terms in $`a^2|d_1|^2`$ cancel. In particular, if $`\delta\le1/8`$, then

```math
r-s\ge \delta D/3.
```

Indeed $`|E|\le 2a(17/16)/(7/8)<1/3`$, so $`a'\le\delta(1+a+|E|)<1/4`$. Use $`|2+\lambda|\ge2`$, $`|1-\lambda d_1/2|\le9/8`$ and $`r-s\ge r(1-s^2/r^2)/2`$ in the identity.

**Positive step.** If $`r_n\to l>0`$, the identity gives $`D\to0`$ by boundedness of the normalized displacements. Since $`a^2|d_1|^2\le2aD`$ and $`|1-\lambda d_1/2|\ge(|2+\lambda|-|\lambda|)/2`$ is bounded away from zero, $`E\to0`$. Thus $`\lambda_{n+1}=\lambda_n(1+E/(1+a))`$ differs from $`\lambda_n`$ by a quantity tending to zero.

Along a subsequence with $`a_n\to c`$, for each fixed positive integer $`m`$ we have $`x_{n+m}/x_n\to(1+c)^m`$. For real $`R>0`$,

```math
\tfrac12\log(x_{n+m}/x_n)\le d_{\mathbb H}(z_n,z_{n+m})
\le 2d_{\mathbb H}(z_0,R)+m d_{\mathbb H}(R,F(R)).
```

The lower bound follows by integrating $`|dx|/(2x)`$, and the upper bound by contraction and the triangle inequality. Pass to the subsequence limit in the lower bound, divide by $`m`$, then send $`m`$ and finally $`R`$ to infinity. Since $`F(R)/R\to1`$, we get $`c=0`$. Hence $`a_n\to0`$ and $`|\Im\lambda_n|\to l`$. The sign stabilizes because consecutive differences tend to zero. The heights then move in one direction by at least $`lx_0/2`$ per step, giving the asserted positive radial component eventually.

## 3. A bounded coordinate at zero step

From now on $`\delta_n\to0`$. Let $`h'=1/p`$ on $`\mathbb H`$, and put

```math
H=\Im h,\qquad
G(z)=\tfrac12\big(\arg p(z)-\arg(2+p(z)/\Re z)\big)
```

with arguments in $`(-\pi/2,\pi/2)`$. We prove that $`H+G`$ converges along the orbit. In particular **$`H(z_n)`$ is bounded**.

For $`\delta\le1/8`$ write $`L=a d_1=-D+iB`$. Uniformly on the step we have

```math
|E_u-(1+u\lambda/2)L|\le3\delta D,\qquad |E_u|^2\le4\delta D.
```

Indeed the pseudo-hyperbolic distance between $`\zeta_u`$ and $`\zeta_1`$ is $`(1-u)\delta/|2+\lambda+u\bar\lambda|\le\delta/2`$. Schwarz–Pick for $`g`$ gives

```math
|d_u-d_1|\le\frac{\delta/2}{1-\delta/2}(1-|g(\zeta_1)|^2)
\le\frac{16}{15}\delta D/a.
```

This also holds for constant unimodular $`g`$. Thus $`|d_u|\le(17/15)|d_1|`$ since $`D/a\le |d_1|`$. In the formula for $`E_u`$, replacing $`d_u/(1-u\lambda d_u/2)`$ by $`d_1`$ costs at most $`|d_u-d_1|+\delta|d_u|^2/(2(1-\delta))`$. Using $`|d_1|^2\le2D/a`$ gives both bounds.

Write $`\Delta`$ for the increment from $`z`$ to $`w`$. Integration along the segment gives

```math
\Delta H=\Im\int_0^1\frac{du}{1+ua+uE_u}
=-B\int_0^1\frac{u(1+ua/2)}{(1+ua)^2}\,du+\epsilon
=-\frac{B}{2(1+a)}+\epsilon .
```

Here $`|\epsilon|\le9\delta D`$. Indeed $`|E_u|\le 2a(17/16)/(7/8)<1/3`$ and also $`|1+ua+uE_u|\ge1- a/(1-\delta)\ge6/7`$ by $`a+E_u=a g(\zeta_u)/(1-u\lambda d_u/2)`$. Expansion of the reciprocal about $`1+ua`$ thus costs at most $`(7/6)|E_u|^2`$ beyond first order. Replacing $`\Im E_u`$ by $`(1+ua/2)B`$ costs at most $`(3+1/2)\delta D`$ since $`\Re L=-D`$. The antiderivative is $`u^2/(2(1+ua))`$.

For $`v=E/(1+a)`$ the two ratios defining the argument increments are $`(1+a)(1+v)`$ and $`1+\lambda v/(2+\lambda)`$. Hence

```math
\Delta G=\tfrac12\Im\left(\frac{2v}{2+\lambda}\right)+\eta
=\frac{B}{2(1+a)}+\eta',
\qquad |\eta'|\le8\delta D .
```

Indeed both perturbations have size at most $`|v|<1/3`$, so their arguments are the actual differences of the indicated arguments. For $`|t|\le1/3`$, $`|\log(1+t)-t|\le |t|^2`$ by the power series. Thus $`|\eta|\le |v|^2`$, and replacing $`E`$ by $`(1+\lambda/2)L`$ costs at most $`3\delta D/2`$ in the half difference.

Consequently $`|\Delta(H+G)|\le17\delta D\le60(r-s)`$. The step drops telescope and $`G`$ is bounded. This proves the claimed boundedness without requiring convergence of the uncorrected coordinate.

## 4. Consequences of an inward displacement

Write $`q=1/p=U+iV`$. By the half-plane Herglotz representation,

```math
q(z)=Az+ib+\int_{\mathbb R}\left(\frac1{z-it}-\frac{it}{1+t^2}\right)d\mu(t),
\quad A\ge0,\quad b\in\mathbb R,\quad
\int_{\mathbb R}\frac{d\mu(t)}{1+t^2}<\infty
```

with $`\mu`$ positive. Indeed, in the disc coordinate $`\xi=(z-1)/(z+1)`$, the positive harmonic real part is a Poisson integral. This follows by taking a weakly convergent subsequence of the measures with densities $`\Re q((1+r\omega)/(1-r\omega))`$ against normalized angular measure on the unit circle as $`r\uparrow1`$ (their masses equal $`U(1)`$ by the mean-value property), and passing to the limit in the Poisson formula. The analytic kernel $`(\omega+\xi)/(\omega-\xi)`$ equals $`z`$ at $`\omega=1`$ and $`(1+t^2)/(z-it)-it`$ at $`\omega=(it-1)/(it+1)`$. Absorb the weight into the measure and recover the imaginary constant.

Choose the additive constant of the primitive so that for $`z=x+iy`$ we have

```math
H(z)=Axy+bx+\int_{\mathbb R}
\left(\arctan\frac{y-t}{x}+\frac\pi2\,{\rm sgn}(t)-\frac{xt}{1+t^2}\right)d\mu(t).
```

Use $`{\rm sgn}(0)=0`$. The bracket is locally uniformly $`O(|t|^{-2})`$ at infinity and bounded on bounded intervals. Its partial derivatives give the imaginary and real parts of the compensated kernel in the $`x`$ and $`y`$ directions respectively, with the same integrable decay. Thus this choice differs from the previous $`H`$ by a constant.

Suppose infinitely often $`J(z_n)=\Re(z_n q(z_n))\le0`$. This is the sign of $`\Re(\bar z_n p(z_n))`$. Such points have nonzero height since $`U>0`$. By conjugating the map and orbit if necessary, pass to infinitely many such points with $`y>0`$. For $`v=(y-t)/x`$ put $`\phi(v)=\arctan v+v/(1+v^2)`$. Directly adding $`(x/y)(xU-yV)`$ to the primitive cancels both imaginary constants and compensation terms, giving

```math
H(z)+\frac{x}{y}J(z)
=\frac{Ax^3}{y}+
\int_{\mathbb R}\left(\frac{x/y}{1+v^2}+\phi(v)+\frac\pi2\,{\rm sgn}(t)\right)d\mu(t).
```

The kernel is nonnegative. For $`t>0`$ this follows from $`\phi(-\infty)=-\pi/2`$ and $`\phi'(v)=2/(1+v^2)^2`$. It is at least $`\pi/2`$ on $`0<t\le y`$. At zero use $`v>0`$. For $`t<0`$ use $`v>y/x`$ and

```math
\frac\pi2-\phi(v)
=\int_v^\infty\frac{2\,du}{(1+u^2)^2}
\le\frac1v\int_v^\infty\frac{2u\,du}{(1+u^2)^2}
=\frac1{v(1+v^2)} .
```

On the selected indices the right side of the kernel identity is bounded above by $`H(z_n)`$, hence bounded. We must have $`y\to+\infty`$ there. Otherwise along a bounded-height subsequence $`x\to\infty`$, so either the term with $`A>0`$ diverges or a bounded interval of positive measure gives divergence through $`x/y`$ with $`v\to0`$ uniformly there. At least one source of positive real part exists. The lower bound on $`(0,y]`$ now gives

```math
M=\mu([0,\infty))<\infty .
```

## 5. Excluding the selected indices

For $`y\ge0`$ and $`t=-T`$ with $`T\ge1`$, the imaginary part of the compensated kernel is bounded below by

```math
\frac{T}{1+T^2}-\frac1T=-\frac1{T(1+T^2)}.
```

This bound is integrable. Since $`x\ge x_0>0`$ on the orbit and $`M<\infty`$, it follows that $`V\ge Ay-C`$ for nonnegative heights.

First, $`x_n\to\infty`$ under our assumption. If $`x_n\le X`$, then $`|p(z_n)|\to0`$ and $`|y_n|\to\infty`$. The heights must tend to positive infinity on the full tail by the small increments and the selected indices. But $`U`$ stays bounded there. The nonnegative half-line contributes at most $`M/x_0`$ and on $`t<0`$ the real kernel is at most $`X/(x_0^2+t^2)`$. Thus $`|q|\to\infty`$ and the lower bound forces $`V\to+\infty`$. This makes the increments $`\Im p=-V/|q|^2`$ negative, a contradiction.

If $`A>0`$, then $`|p|\le1/(Ax)`$ and above a fixed positive height $`V>0`$. All late steps have length at most one, and above that height they decrease the height. This precludes the selected subsequence.

Take $`A=0`$ and set

```math
\beta=b-\int_{[0,\infty)}\frac{t}{1+t^2}\,d\mu(t)
+\int_{(-\infty,0)}\frac{|t|}{1+t^2}\,d\mu(t)
\in\mathbb R\cup\{+\infty\}.
```

**Negative limit.** If $`\beta<0`$, the compensation is absolutely integrable. For $`y\ge0`$, the imaginary part of the uncompensated Cauchy kernel is nonpositive on $`t<0`$ and at most $`1/(2x)`$ elsewhere. Thus $`V\le\beta+M/(2x)<0`$ for large $`x`$, contradicting $`J\le0`$ at the selected points.

**Positive limit, possibly infinite.** Uniformly for $`y\ge0`$ we have $`\liminf_{x\to\infty}\inf_{y\ge0}V(x+iy)\ge\beta`$. Indeed, integrate first on $`t\ge -K`$ with fixed $`K\ge1`$, where the uncompensated imaginary part contributes at most $`\mu([-K,\infty))/(2x)`$ in absolute value. Bound the remaining tail below as at the start of this section, then let $`K\to\infty`$. So late nonnegative heights decrease. To exclude a jump from below zero to above zero, such a jump would require $`|y|\le|p(z)|`$ and $`V(z)<0`$. Subtraction in the representation gives at such a point

```math
|q(z)-q(x)|\le(1+\delta)|y|\int_{\mathbb R}\frac{d\mu(t)}{|z-it|^2}
=(1+\delta)|y|\,U(z)/x\le(1+\delta)/x
```

since $`|z-it|\le(1+\delta)|x-it|`$ and $`|p|U\le1`$. This contradicts the eventual positive lower bound at height zero. The heights are therefore bounded above.

**Zero limit.** Now $`q(z)=\int (z-it)^{-1}d\mu(t)`$ absolutely, by finiteness of the compensation on both tails. Set $`H_*=\pi\mu((0,\infty))+\frac\pi2\mu(\{0\})`$. The chosen normalization gives

```math
H_*-H(z)=\int_{\mathbb R}\left(\frac\pi2-\arg(z-it)\right)d\mu(t)
\ge\int_{\mathbb R}\frac{x}{|z-it|}\,d\mu(t)\ge x|q(z)|.
```

Here the angle dominates its sine. Along the orbit $`x|q|=1/\delta_n\to\infty`$, contrary to Section 3.

All possibilities contradict the selected subsequence. Reflection covers the other sign of the height, completing the proof.

## 6. A decrease at the second step

**Proved.** Take $`F(z)=z+25/(z-2i)`$ and start at $`1`$. The displacement has positive real part and $`F(z)/z\to1`$ angularly at infinity. With $`Y=y-2`$ and $`c=25/(x^2+Y^2)`$ the update is $`(x,Y)\mapsto((1+c)x,(1-c)Y)`$. The first two images are $`6+10i`$ and $`15/2+8i`$. Their squared moduli are $`136`$ and $`481/4`$, giving a strict decrease. From the first image onward $`x\ge6`$, so $`0<c<1`$ and $`|Y|\le8`$. Bounded $`x`$ would keep $`c`$ bounded below by a positive constant. Hence $`x\to\infty`$, giving Denjoy–Wolff point infinity and zero step by $`\delta\le25/x^2`$. Also $`F'(5+2i)=0`$.

## 7. Finite checks and scope

**Computed.** The proof uses no numerical assumptions. The two Python programs use binary64 arithmetic except for the rational orbit in Section 6.

- `steps.py` takes $`z=1`$, $`a`$ in $`\{1/16,1/64,1/256\}`$, $`\Im\lambda`$ in $`\{-1/16,0,1/16\}`$ and $`g(\zeta)=(c+e\zeta)/(1+\bar c e\zeta)`$. For $`T=0,\pm1,\pm4,\pm64`$ use $`c=(1+iT)/(1-iT)`$ when $`e=0`$, and multiply this value by $`7/8`$ for $`e=i/2,-1,1`$. Recover $`p`$ by the disc formula in Section 2. The nine affine cases had absolute step drops and absolute imaginary primitive increments below $`10^{-15}`$. In the other 243 cases the drop bound and the corrected estimate with constant 60 passed using 128-subinterval composite Simpson integration. Reversing the sign of the correction failed in 12 cases and omitting it failed in eight.
- `radial.py` checks the first three squared radii exactly, rejecting strict increase from the start. It tests the identity in Section 4 with a unit atom at $`t`$, over the product of $`x=1/4,1,4,32`$, $`y=1/2,2,16`$, $`t=-20,-1,0,1,10`$, $`A=0,1`$, $`b=-2,0,3`$. All 360 cases passed with absolute tolerance $`10^{-9}`$, including 157 with $`J\le0`$. Reversing the sign of the radial term failed in all 360.

The floating-point tests have no interval certification. Convergence of $`H`$ alone and the general curve question of [1, §6] are left untreated.

### Prior work and limits of the search

In a follow-up search on 2026-12-29 JST we searched arXiv and web results by title, identifier, author names, “orthogonal speed”, “parabolic maps”, “discrete iteration” and “eventually increasing”, including site searches for OEIS and Zenodo. We checked the [complex analysis listing](https://research.luminaryoddities.org/list/math/complex-analysis), GitHub code and issue searches including pull requests for [the-omega-institute/trureturing](https://github.com/the-omega-institute/trureturing) and [RyGuy108/conjecture-lab](https://github.com/RyGuy108/conjecture-lab), and [Left to Solve pull requests](https://github.com/lefttosolve2/open-math-agents/pulls). We found no resolution of the discrete zero-step question in the material inspected. The search was limited to accessible listings and indexed results. We read the relevant parts of the arXiv texts, including the definitions and question in [1] and the theorem statement in [2]. We did not compare journal versions, audit the remaining proofs in those papers or inspect every repository branch.

## References

1. Argyrios Christodoulou and Konstantinos Zarvalis, *Monotonicity properties of hyperbolic projections in holomorphic iteration*, [arXiv:2506.19562v1](https://arxiv.org/abs/2506.19562v1), Sections 1–2, Example 3.2 and [§6, p. 23](https://arxiv.org/pdf/2506.19562#page=23).
2. Dimitrios Betsakos and Nikolaos Karamanlis, *On the monotonicity of the speeds for semigroups of holomorphic self-maps of the unit disk*, [arXiv:2209.09505](https://arxiv.org/abs/2209.09505), Theorem 1.1.

## Changes

- 2026-12-27 (version 1). First version of AMR-2026-354.
