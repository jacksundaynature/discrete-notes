# Weak foci of the generalized Gause system

2026-12-27 (version 1)

> **Status.** AMR-2026-373, version 1. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-373. OpenAI Codex then verified the argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-3120](../../reviews/ANS-3120-codex-review-AMR-2026-373.md)), the same kind of system as the author of the verified draft, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked both focus coefficients symbolically and the exceptional parameter restrictions. No proof repair was required. The publication edits received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## 1. Question and answer

Jorge A. Borrego-Morell, [*Liouvillian and Analytic Integrability of a Generalized Gause System*](https://arxiv.org/pdf/2605.04120v1#page=6), Section 2, Problem 1(ii), p. 6, asks

> (ii) For those real equilibria $`\mathfrak{p}_{1,j}`$ satisfying $`T = 0`$ and $`D > 0`$, determine whether the local dynamics exhibits center-type behavior in the sense of real planar systems.

**Answer (proved).** None is a center. All are weak foci of order one or two. Order two occurs for every integer $`m\ge3`$ except five, and requires parameters outside the positive biological regime.

We use (1) on p. 1, with real parameters, $`k\ne0`$ and $`m`$ a positive integer:

```math
\dot x=rx(1-x/k)-yp(x),\qquad
\dot y=y(cp(x)-\gamma),\qquad p(x)=\frac{\alpha x^m}{\beta+x^m}.
```

For $`\beta\ne0`$, take any real branch $`a`$ of (12) on p. 5 and put

```math
a^m=\frac{\beta\gamma}{\alpha c-\gamma},\qquad
y_0=\frac{ra(1-a/k)}{p(a)},\qquad
b=\frac{\beta}{a^m}=\frac{\alpha c-\gamma}{\gamma},\qquad K=\frac{k}{a}.
```

Here $`\alpha\gamma rc(a-k)\ne0`$ and $`\alpha c\ne\gamma`$. Indeed $`p(a)=\gamma/c`$, so $`y_0=-r(\alpha c-\gamma)\Pi_{m+2}(a)/(k\alpha\gamma\beta)`$ with $`\Pi_{m+2}(x)=x(x-k)(x^m+\beta)`$. We have $`b\ne0,-1`$ and $`K\ne0,1`$. The trace $`T`$ and determinant $`D`$ in Table 1, p. 6, refer to (2) on p. 2, the field multiplied by $`\beta+x^m`$. This scales the linearization by $`(1+b)a^m\ne0`$, preserving the test and possibly reversing time. For $`\beta=0`$ the reduced predator equation is linear in $`y`$ alone, so its triangular linearization cannot pass the test.

**Classification (proved).** Suppose $`T=0`$ and $`D>0`$. Order $`n`$ means that the displacement on a ray first has degree $`2n+1`$. Define

```math
C=(m-1)(m-2)b+2(m+1).
```

- For $`C\ne0`$ the order is one. In the original time the focus attracts if $`-r(1-a/k)(1-(m-1)b)C<0`$ and repels if this expression is positive. In particular it attracts for positive parameters with $`0<a<k`$.
- For $`C=0`$ the order is two. It attracts if $`r/(m-5)>0`$ and repels if $`r/(m-5)<0`$. The exceptional locus is given by

```math
m\ge3,\quad m\ne5,\quad b=-\frac{2(m+1)}{(m-1)(m-2)},\quad
K=\frac{4(m-2)}{3(m-1)},\quad r\gamma<0
```

within the stated equilibrium domain. Both signs of $`a`$ are allowed whenever the branch equations hold.

## 2. Reduction and return map

Let $`X=x/a=1+u`$, $`z=\log(y/y_0)`$. These coordinates are real analytic locally even for negative $`a`$ or $`y_0`$. Divide the field by $`M(X)=y_0 p(aX)/a`$, with $`M(1)=r(1-1/K)`$. In the resulting time the equations are

```math
u'=F(u)-e^z,\qquad z'=\Omega H'(u),\qquad
F(u)=\left(1-\frac{u}{K-1}\right)\frac{X+bX^{1-m}}{1+b},
\quad H(u)=\int_0^u\frac{1-(1+v)^{-m}}{m}\,dv,\quad
\Omega=\frac{mb\gamma}{(1+b)M(1)}.
```

In fact $`cp(aX)-\gamma=\gamma b(X^m-1)/(X^m+b)`$. With $`s=(1-(m-1)b)/(1+b)`$ and $`N=(1+b)a^m M(1)`$, differentiation gives

```math
T=N\left(s-\frac1{K-1}\right),\qquad D=N^2\Omega.
```

Thus $`\Omega>0`$ and $`s=1/(K-1)\ne0`$. Equivalently $`K=(2-(m-2)b)/(1-(m-1)b)`$, which excludes a zero numerator even at $`m=1`$, where $`b=-2`$ would give $`K=0`$.

Since $`2H(u)=u^2+O(u^3)`$, set $`w=u\sqrt{2H(u)/u^2}`$ with the positive analytic square root at zero. Write $`G(w)=F(u(w))`$. Using $`d\tau/dt=M(X)\,dw/du`$ gives

```math
\frac{dw}{d\tau}=G(w)-e^z,\qquad \frac{dz}{d\tau}=\Omega w,
\qquad G(0)=1,\quad G'(0)=0.
```

**Return-map lemma (proved).** If the odd part of $`G`$ begins with $`A_j w^j`$, $`j\ge3`$, the displacement in increasing $`\tau`$ on $`z=0,w=\rho>0`$ is

```math
P(\rho)-\rho=\frac{A_j}{\sqrt{\Omega}}\left(\int_0^{2\pi}\cos^{j+1}\theta\,d\theta\right)\rho^j+O(\rho^{j+1}).
```

To prove this, write the even part as $`E(w^2/2)`$. For the scalar equation $`dU/dz=(E(U)-e^z)/\Omega`$, let $`\Phi(U,z)`$ be the initial value at $`z=0`$ of the solution through $`(U,z)`$. Local analytic dependence and inversion in the initial value give

```math
\Phi(U,0)=U,\qquad (E(U)-e^z)\Phi_U+\Omega\Phi_z=0.
```

Hence $`V=\Omega\Phi(w^2/2,z)`$ equals $`\Omega w^2/2`$ on the section and satisfies $`dV/d\tau=\Omega\Phi_U w(G(w)-E(w^2/2))`$, with $`\Phi_U(0,0)=1`$. In coordinates $`(w,z/\sqrt\Omega)`$ the angular speed is $`\sqrt\Omega+O(\rho)`$ and the radial speed is quadratic in radius. Thus over one turn the radius is $`\rho+O(\rho^2)`$ uniformly, by integrating the radial inequality. Substituting $`w=(\rho+O(\rho^2))\cos\theta`$ and integrating gives the formula after division by $`\Omega(P(\rho)+\rho)/2`$. The integral is positive. In original time a negative $`M(1)`$ inverts the map, reversing the leading sign. The resulting strict drift with nonzero angular speed gives a focus, with attraction for negative drift.

## 3. Two odd coefficients suffice

Put $`q=m(m-1)b/(1+b)`$. Integration gives $`X^{1-m}=1-(m-1)u+m(m-1)H(u)`$, also for $`m=1`$. Therefore

```math
F(u)=(1-su)(1+su+qH(u)),\qquad
R(u):=F(u)-1-(q-2s^2)H(u)=s^2(2H(u)-u^2)-sq\,uH(u).
```

Subtracting a function of $`H=w^2/2`$ preserves every odd coefficient. The binomial series gives

```math
2H=u^2-\frac{m+1}{3}u^3+\frac{(m+1)(m+2)}{12}u^4
-\frac{(m+1)(m+2)(m+3)}{60}u^5+O(u^6).
```

Since $`u=w+O(w^2)`$, the cubic coefficient is

```math
A_3=-s\left(\frac{m+1}{3}s+\frac q2\right)=-\frac{sC}{6(1+b)}.
```

This proves the order-one rule. For positive parameters with $`0<a<k`$ we have $`b>0`$, $`C>0`$, $`s>0`$ and $`M(1)>0`$.

If $`C=0`$, then $`m=1,2`$ are impossible and solving gives the stated exceptional $`b`$. Here $`1+b=m(m-5)/((m-1)(m-2))`$, excluding five, and $`s=3(m-1)/(m-5)`$. Substitution gives the stated $`K`$, $`M(1)=r(m-5)/(4(m-2))`$ and $`\Omega=-8(m+1)(m-2)\gamma/(r(m-5)^2)`$. Now $`q=-2(m+1)s/3`$, so the same expansion gives

```math
R=s^2(m+1)(m-2)\left(-\frac{u^4}{36}+\frac{m+2}{90}u^5\right)+O(u^6).
```

Cancel the quartic by adding $`s^2(m+1)(m-2)(2H)^2/36`$, again even in $`w`$. The first remaining coefficient is

```math
A_5=s^2(m+1)(m-2)\left(\frac{m+2}{90}-\frac{m+1}{54}\right)
=-\frac{s^2(m+1)(m-2)(2m-1)}{270}<0.
```

The lemma proves the order-two rule and completes the exclusion of centers. Every exceptional exponent occurs: choose $`a=\pm1`$, $`\alpha=\gamma=1`$, $`r=-1`$, $`c=1+b`$, $`\beta=b a^m`$, $`k=Ka`$ with the exceptional values above. For order one at any exponent take $`a=\alpha=\gamma=r=1`$, $`b=\beta=1/(2m)`$, $`c=1+b`$, $`k=(3m+2)/(m+1)`$. These choices satisfy the trace and determinant tests by Section 2.

**Local consequences (proved).** A continuous first integral is constant near the focus by convergence in one time direction. Even a quotient of analytic germs cannot give a nonconstant meromorphic first integral there. Choose a ray where the leading homogeneous term of the denominator is nonzero. The return on this ray is conjugate to the previous return by angular transport, which has nonzero linear term. The quotient on that ray has a Laurent series and is invariant under return by the first-integral identity after clearing denominators along the flow. A nonconstant Laurent series with first nonconstant term $`d\rho^\ell`$ changes by $`\ell d h\rho^{\ell+j-1}`$ to leading order under a return $`\rho+h\rho^j+\cdots`$, a contradiction. Constancy on the ray extends by the flow to an open set, hence by analyticity to the germ.

The exceptional focus also has local cyclicity two in this family for fixed $`m`$. Indeed the signed return on the line $`z=0`$ after one full turn is analytic jointly in section coordinate and nearby parameters: the angular equation has nonzero speed, and dividing the radial equation by that speed gives an analytic equation in signed radius. The equilibrium continues by $`D>0`$. The fifth derivative of the displacement stays nonzero near the exceptional point. Rolle's theorem allows at most five roots including zero, and each small cycle contributes two, one on each side. For attainability, choose an arbitrarily small radius with the quintic drift sign. Vary $`b`$ along the trace-zero curve by varying $`\beta,c,k`$ using the branch and trace equations with $`a,\alpha,r,\gamma`$ fixed. The cubic has a simple zero in this parameter by its explicit factorization, so one can retain the outer sign and obtain the opposite sign at a smaller radius. Then vary $`k`$ alone. The original trace $`r((1-a/k)s-a/k)`$ has derivative $`ra(s+1)/k^2\ne0`$ there. The linear return multiplier is $`\exp(\pi\,{\rm tr}/\sqrt{\det-{\rm tr}^2/4})`$ for the original Jacobian by its linear flow. Thus one can retain both signs and restore the outer sign arbitrarily close to zero. The two intervening isolated zeros give two cycles.

## 4. Checks and scope

**Computed, exact.** `programs/jets.py` reverts the potential series symbolically through the terms needed for degree five. `programs/field.py` starts from (2) in $`(x/a-1,y/y_0-1)=(u,v)`$. Write the linear field as $`(-Av,Bu)`$ and $`J=u^2+(A/B)v^2`$. The program adds homogeneous terms to $`J`$ through degree six so its derivative equals $`L_4J^2+L_6J^3`$ through that degree. It checks $`L_4=3AA_3/4`$ and, when the cubic vanishes, $`L_6=5AA_5/8\ne0`$. These factors follow by taking twice the circular means of the fourth and sixth powers of cosine in the return calculation, since the quadratic energy has radial derivative twice the radius in circular coordinates, with time factor $`A=N`$ for (2).

For each $`1\le m\le40`$, the grid takes $`a=-2,1`$, $`r=\pm1`$, $`b=1/(2m)`$, $`\gamma=r`$, $`\alpha=3/2`$ and, where admissible, the exceptional $`b`$ with $`\gamma=-r`$, $`\alpha=-2`$. All 160 ordinary and 148 exceptional tests passed. Three further tests at $`m=3`$ straddle and include $`b=-4`$. Controls reject a reversed cubic sign, a zero exceptional quintic, an even potential, two points with nonzero trace (including the signed case at $`m=1,b=-2`$), a saddle and a false center. These checks are supplementary. The proof uses no finite cutoff.

For positive parameters and exponent two, [Lamontagne, Coutu and Rousseau, Proposition 6.7](https://dms.umontreal.ca/~rousseac/LCR.pdf#page=22) already give the negative first Lyapunov constant at Hopf when their linear denominator coefficient is zero. For a related generalized Liénard calculation, see [Chen, Huang, Ruan and Wang, Lemma 3.1](https://doi.org/10.1137/120895858). Their application in Theorem 3.2 concerns a harvested model.

**Search and limits.** On 2026-12-29 JST we searched the web and arXiv by title, identifier, author, generalized Gause, Holling response, center conditions, weak focus and Hopf bifurcation. We searched [github.com/the-omega-institute/trureturing](https://github.com/the-omega-institute/trureturing) and [github.com/RyGuy108/conjecture-lab](https://github.com/RyGuy108/conjecture-lab) for `Gause`, `2605.04120` and the author's surname, checked indexed results for [research.luminaryoddities.org](https://research.luminaryoddities.org), OEIS and [Left to Solve](https://github.com/lefttosolve2/open-math-agents), and queried the latter's pull requests by `Gause` and `2605.04120`. We found no matching full classification. This was a limited search of indexed material. The general return criterion alone leaves the simultaneous vanishing problem, in particular the quintic test for signed parameters. The archive dynamical systems listing and journal DOI did not open. We used the [arXiv version](https://arxiv.org/abs/2605.04120v1) for the definitions and question, and did not compare the journal text, audit the unrelated integrability results, or reproduce earlier numerical integrations. Earlier checking scripts were unavailable for inspection. Other resonances in Problem 1(i), genuinely complex systems and global cycle counts remain outside the argument.

## Changes

Version 1, 2026-12-27. Initial report.
