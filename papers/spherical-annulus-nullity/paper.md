# Full Jacobi–Robin nullity of the maximal spherical annulus

2026-12-27 (version 1)

> **Status.** AMR-2026-334, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. Computer-assisted symbolic and floating-point checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-1823](../../reviews/ANS-1823-codex-review-AMR-2026-334.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. The reviewer reproduced both saved outputs and independently checked all nine sample parameters and one additional value at a = 0.499. The overlap reviewer independently checked the sign of the odd Robin defect at all eight positive sample parameters. No proof repair was required. The publication edits were not reviewed again. [Pigazzini](https://arxiv.org/pdf/2607.23534v5#page=21) proved the even radial criterion and a lower bound of three at critical points. His [Proposition 4.9](https://arxiv.org/pdf/2607.23534v5#page=12) gives the two rotation fields. [Manuel Ruivo de Oliveira](https://arxiv.org/abs/2404.12304v2) constructed the annuli. [Naff and Zhu](https://arxiv.org/abs/2512.12877v2) ask about Killing fields in Question 6.6. Their continuity argument covers radii at most π/2. [Pigazzini’s earlier mode-one argument](https://arxiv.org/abs/2605.11244v2) and the radial kernel calculation of [Dorofeev and Pigazzini](https://arxiv.org/pdf/2610.35651v3#page=14) concern hyperbolic space. [Zhao](https://arxiv.org/abs/2612.35483) studies the Euclidean unit ball. [AMR-2026-333](../spherical-minimal-annuli/paper.md) proves uniqueness and nondegeneracy of the maximum. The nullity argument here needs only its existence. No human has checked anything. There is no formal proof or claim of novelty.

## 1. Question and result

Pigazzini asks in [1, Problem 6.4, p. 26], “Compute the full nullity $`\mathrm{nul}(\Sigma_{a_*})`$ of a degenerate annulus.” Definition 5.14 in [1] fixes any maximizer of the cap radius on the first positive branch. Definition 2.1 counts the entire real kernel, including fields induced by isometries preserving the ball.

**Theorem (proved).** For every $`0<a<1/2`$ on this branch,

```math
\mathrm{nul}(\Sigma_a)=
\begin{cases}
3 & R'(a)=0,\\
2 & R'(a)\ne0.
\end{cases}
```

In particular **every maximizer has full nullity three**. Two fields come from rotations preserving the ball. At a critical point the remaining field is the reflection-even normal variation of the family.

The source gives the criterion for the reflection-even part of frequency zero and two rotation fields [1, Theorem 5.13 and Proposition 4.9]. At critical points, one endpoint condition already gives sharp upper bounds in both occupied frequencies. An energy estimate excludes the higher frequencies. To cover noncritical points as well, we locate the free boundary relative to the only possible zero of the odd rotational Robin defect.

## 2. Profile and boundary

Use [1, (14)–(17), (25), (29)]. With primes on profile functions denoting arclength derivatives, put

```math
\begin{aligned}
z^2&=\tfrac12+a\cos(2s),\quad z>0,\quad
\lambda=1-z^2,\quad c=\sqrt{\tfrac14-a^2},\\
\beta(s)&=\int_0^s\frac{c}{z(v)\lambda(v)}\,dv,\qquad
(x,y)=\sqrt\lambda\,(\cos\beta,\sin\beta),\\
X(s,\theta)&=(x,y,z\cos\theta,z\sin\theta),\qquad
G=yz'-zy'.
\end{aligned}
```

The domain is $`[-S,S]\times(\mathbb R/2\pi\mathbb Z)`$, where $`S=s_1(a)`$ is the first positive zero of $`G`$. The center is $`p_0=(1,0,0,0)`$ and $`R(a)=\arccos x(S)`$. We use the existence of an interior maximum from [1, Theorem 5.13(i)]. Here are direct verifications of the data needed for the kernel.

Write $`d=z'`$, $`h=d/z`$ and $`\gamma=(x,y,z)`$. From $`zd=-a\sin(2s)`$ we get

```math
d^2=1-z^2-c^2/z^2,\qquad d'=c^2/z^3-z.
```

The second identity follows by continuity at zeros of $`d`$. Thus $`|\gamma'|^2=(d^2+c^2/z^2)/\lambda=1`$. Put $`T=\gamma'`$ and $`N=\gamma\times T`$. Since $`N_3=\lambda\beta'=c/z`$, comparison of third components in $`T'=-\gamma+\kappa N`$ gives $`\kappa=c/z^2`$ and $`N'=-\kappa T`$. Lifting $`N`$ by rotating its third coordinate as in $`X`$ gives the unit normal. Its derivatives in the unit meridian and angular directions are respectively $`-\kappa`$ and $`N_3/z=\kappa`$ times those directions. Hence the surface is minimal with metric $`ds^2+z^2d\theta^2`$ and $`|A|^2=2c^2/z^4`$.

For $`0\le s<\pi/2`$ put $`p=\sqrt{(1-2a)/(1+2a)}`$. Substitution of $`\tan s`$ gives

```math
\int_0^s\frac{c}{\lambda}\,dv=\arctan(\tan s/p),\qquad
\int_0^s\frac{c}{z^2}\,dv=\arctan(p\tan s).
```

Both integrals tend to $`\pi/2`$. Since $`0<z<1`$,

```math
\frac c\lambda < \beta'=\frac c\lambda+\frac{c}{z(1+z)}
<\frac c\lambda+\frac{c}{z^2}.
```

Consequently $`\pi/2<\beta(\pi/2)<\pi`$, so $`y>0`$ on $`(0,\pi/2]`$. Direct substitution gives

```math
G=-\frac{c\cos\beta+(a\sin(2s)/z)\sin\beta}{\sqrt\lambda}.
```

This is negative at zero and positive at $`\pi/2`$. At any zero in between, $`G'=y/z>0`$ by $`y''=-2y-hy'`$ (from the frame equations) and $`y'=hy`$ there. Thus the zero is unique, and $`S`$ depends smoothly on $`a`$. Also $`\beta(S)>\pi/2`$, whence $`x(S)<0`$ and $`x'(S)<0`$ by differentiating $`x`$. Since $`G=N_1`$, the meridian vector $`e=(1,0,0)`$ satisfies

```math
e=\cos R\,\gamma(S)-\sin R\,T(S),\qquad h(S)=\cot R<0.
```

Indeed its normal component vanishes, its tangent component is negative, and its third coordinate is zero. Reflection gives the opposite conormal at the other end in the $`s`$ coordinate.

## 3. Angular frequencies

By [1, §2, (2) and Definition 2.1] the equations are $`(\Delta+|A|^2+2)f=0`$ and $`\partial_\eta f=\cot R\,f`$ with outward conormal $`\eta`$. Taking a real Fourier coefficient of frequency $`k\ge0`$ and using the metric gives

```math
(zu')'+\frac{Q-k^2}{z}u=0,\qquad
Q=2(z^2+c^2/z^2)=2(1-d^2),\qquad
u'(\pm S)=h(\pm S)u(\pm S).
```

Here the negative end uses $`\partial_\eta=-\partial_s`$ and $`h(-S)=-h(S)`$. The coefficients are smooth with $`z>0`$. Evaluation at $`S`$ is injective on radial solutions satisfying the right condition, since a zero there forces both Cauchy data to vanish. **Each frequency therefore has at most one radial factor**, counting both parities together.

**High frequencies (proved).** Integration against $`u`$ gives

```math
\int_{-S}^S\left(z(u')^2+\frac{k^2-Q}{z}u^2\right)ds
=d(S)\left(u(S)^2+u(-S)^2\right).
```

For $`k\ge2`$, $`k^2-Q\ge2`$ and $`d(S)<0`$, forcing $`u=0`$.

**Frequency one (proved).** The first component of the frame equations gives $`x''+hx'+2x=0`$ since $`ze_3=z^2\gamma+zdT+cN`$ for $`e_3=(0,0,1)`$ and $`e_3\cdot e=0`$. Differentiation and $`h'=2c^2/z^4-1/z^2`$ give the frequency-one equation for $`x'`$. At $`S`$,

```math
x''-hx'=-2(x+hx')=0,\qquad x'=-\sin R\ne0.
```

Oddness gives the other boundary condition. Hence this sector consists exactly of $`x'\cos\theta`$ and $`x'\sin\theta`$ and their linear combinations. They are normal components up to sign of rotations mixing the second coordinate with the third and fourth, since $`yN_3-zN_2=-x'`$. The rotation in the last two coordinates is tangent. These rotations span the infinitesimal stabilizer of $`p_0`$.

## 4. Frequency zero

**Even part (proved).** For clarity we derive the radius criterion. At fixed $`s`$ write $`\partial_a\gamma=gT+wN`$. Differentiating the frame gives

```math
g'=\kappa w,\qquad \partial_a T=-g\gamma+qN,\qquad
q=w'+\kappa g,\qquad \partial_a N=-w\gamma-qT.
```

The first identity uses unit speed. Comparing normal components in the two orders of differentiating $`T`$ gives $`q'=\partial_a\kappa-w`$. From $`\kappa=N_3/z`$, $`\partial_a z=gd+wN_3`$ and $`\kappa'=-2h\kappa`$ we obtain

```math
\partial_a\kappa=-(1+\kappa^2)w-hw'-2h\kappa g,\qquad
q'=w''-2h\kappa g+\kappa^2w.
```

Thus $`w''+hw'+2(1+\kappa^2)w=0`$. Reflection makes $`w`$ even, since $`\gamma,N`$ both have component parities even, odd, even. At zero $`T=(0,1,0)`$ and $`N=(-z,0,x)`$, so $`w(0)=1/(2c)`$.

At the moving endpoint, differentiating $`e\cdot\gamma(S)=\cos R`$ gives $`g(S)+S'(a)=R'(a)`$. Differentiating $`e\cdot N(S)=0`$ now gives

```math
0=-w(S)\cos R+\big(w'(S)+\kappa(S)R'(a)\big)\sin R.
```

Since $`\kappa(S)>0`$, this even solution satisfies both Robin conditions exactly at critical parameters. All even solutions are multiples of it by the initial condition at zero. At a critical parameter the one-endpoint bound now completes the count, since the two rotations and this variation are independent.

**Odd part on the entire branch (proved).** Differentiating $`d'=c^2/z^3-z`$ shows that $`d`$ solves the zero-frequency equation. It spans the odd solutions since $`d'(0)=-2a/z(0)\ne0`$. Its Robin defect is

```math
d'-hd=\frac{2c^2-z^2}{z^3}.
```

We show that this is strictly positive at $`S`$. Write $`t=\arcsin(2a)\in(0,\pi/2)`$ and $`s_0=\pi/4+t/2`$. Then $`z(s_0)^2=2c^2`$ and $`\tan s_0=1/p`$. Here $`1/p^2=(1+\sin t)/(1-\sin t)`$. The strict upper bound in §2 and its two primitives give

```math
\beta(s_0)<\arctan(1/p^2)+\pi/4
<\pi/2+t,
```

because $`\arctan((1+\sin t)/(1-\sin t))`$ starts at $`\pi/4`$ and has derivative $`\cos t/(1+\sin^2 t)<1`$ for $`t>0`$. At $`s_0`$ we have

```math
\alpha=\arctan\frac{a\sin(2s_0)}{cz(s_0)}
=\arctan(\sqrt2\tan t)>t.
```

Thus $`-\pi/2<\beta(s_0)-\alpha<\pi/2`$. In the formula for $`G`$ the numerator inside the minus sign is $`c\cos(\beta(s_0)-\alpha)/\cos\alpha>0`$. Hence $`G(s_0)<0`$ and $`S>s_0`$. Strict decrease of $`z`$ gives $`z(S)^2<2c^2`$, as required.

Reflection preserves both endpoint conditions, so the even and odd parts of a solution separately satisfy them. This excludes every odd zero-frequency field. Fourier completeness now gives the theorem, with one real angular factor at zero and two at frequency one.

## 5. Checks and scope

**Exact endpoint check.** At $`a=0`$ the profile gives $`S=\pi/(2\sqrt2)`$, $`R=\pi/2`$ and $`u''+(4-2k^2)u=0`$ with Neumann conditions. At frequency zero both parity tests fail since $`2S=\pi/\sqrt2\in(\pi/2,\pi)`$. At frequency one only the odd factor $`\sin(\sqrt2s)`$ survives. The energy argument still applies for $`k\ge2`$ with zero flux. The limiting annulus has nullity **two**.

**Computational checks.** The proof is analytic. The exact algebra check in `programs/algebra.py` uses $`U=z^2`$, $`B=zz'`$ and an even solution obtained by reduction of order, $`\cos(2s)-d(s)\int_0^s\cos(2v)/z(v)\,dv`$. It checks both zero-mode equations, their Wronskian, the rotation equation and trace, the energy flux and the angle identities. Altered formulas fail these checks. The numerical check in `programs/shoot.py` integrates the coordinate and mode equations to the first contact for $`a=0,0.01,0.1,0.25,0.35,0.4,0.45,0.48,0.49`$, with both parities at frequencies zero through three. It compares the even Robin defect with a centered finite difference for the radius derivative at the eight positive values. Reversing the Robin sign fails there. Substituting frequency two for the odd frequency-one solution fails at all nine values. At an additional numerical zero of the even defect bracketed by $`0.35`$ and $`0.40`$, the centered radius slope has magnitude below $`10^{-6}`$ with step $`10^{-6}`$. These floating-point tests supply no proof bounds.

**Search limits.** On 2026-12-29 JST I searched the identifier, title, author, “full nullity”, “degenerate annulus”, “Jacobi–Robin” and “spherical caps” in web and arXiv results, checked the [author’s publication list](https://cvgmt.sns.it/person/6601/) and searched the sites [trureturing](https://github.com/the-omega-institute/trureturing), [conjecture-lab](https://github.com/RyGuy108/conjecture-lab), [research.luminaryoddities.org](https://research.luminaryoddities.org). I also screened saved problem paths for the two repositories and archive listings for the third site. I found no public solution in the material examined. The live directory and subject listings were partly inaccessible. I did not read all repository contents, all citing works or private material. The search was not exhaustive. The proof uses the original paper for the question, family and existence statement. I did not independently verify all its results or the uniqueness or order of the maximum. Higher branches are outside the theorem.

## Reference

1. Alexander Pigazzini, [*A degenerate free boundary minimal annulus and non-uniqueness in spherical caps beyond the hemisphere*](https://arxiv.org/pdf/2607.23534v5), arXiv:2607.23534v5, 13 September 2026, especially [§2](https://arxiv.org/pdf/2607.23534v5#page=5), [§5](https://arxiv.org/pdf/2607.23534v5#page=14), [Definition 5.14](https://arxiv.org/pdf/2607.23534v5#page=22) and [Problem 6.4](https://arxiv.org/pdf/2607.23534v5#page=26).

## Changes

- 2026-12-27 (version 1). First version.
