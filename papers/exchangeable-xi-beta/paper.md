# The least Chatterjee correlation of an exchangeable copula with given Blomqvist beta

2027-01-02 (version 1)

> **Status.** AMR-2027-015, version 1. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session ([CLA-016](../../reviews/CLA-016-claude-review-AMR-2027-015.md), a summary; Section 9); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** Orenday Lares and Rockel [OR] determined all pairs $`(\xi,\beta)`$ of copulas and wrote that their constructions do not determine the left boundary for exchangeable copulas. That boundary is the function $`x(\beta)`$ studied here. We find its behaviour near $`\beta=0`$ with proof, up to a factor $`1+o(1/\log(1/|\beta|))`$. We do not find a closed formula for $`x(\beta)`$; a universal constant $`\gamma`$ in the result is defined by a variational problem in the plane and is known to us only numerically. We found no earlier proof of these results. Section 8 says what was searched and what could not be read.
>
> **What rests on what.** Theorems 1 and 2 and Lemmas, corollaries and propositions are proved by hand in the text; only Proposition 3 (c) and (d) also use facts from [OR], whose proofs we did not check. The numbers in Section 7, among them $`\gamma\approx2.0586`$, come from floating-point computations and are not proved. Formula (6.1) is an unproved refinement that fits these numbers. Nothing here was formalized in a proof assistant.

## Abstract

For a copula $`C`$ let $`\xi(C)=6\iint(\partial_uC)^2-2`$ be Chatterjee's correlation and $`\beta(C)=4C(\frac12,\frac12)-1`$ Blomqvist's beta. Over all copulas the least $`\xi`$ for given $`\beta`$ is $`|\beta|^3/2`$, and for $`0<|\beta|<1`$ it is attained only by a copula that is not exchangeable [OR]. We study the least value $`x(\beta)`$ over exchangeable copulas. We prove
```math
x(\beta)=\frac{(3\pi/4)\,\beta^2}{\log\frac1{|\beta|}+\log\log\frac1{|\beta|}+\kappa+o(1)}\qquad(\beta\to0)
```

with a constant $`\kappa`$. So exchangeability makes the least $`\xi`$ much larger than $`|\beta|^3`$, but still smaller than every multiple of $`\beta^2`$. The same function $`x(\beta)`$ is the least value of $`\max(\xi(X,Y),\xi(Y,X))`$ over all pairs with continuous margins and given $`\beta`$. The reason is that $`\xi`$ becomes a Dirichlet energy, and a point has capacity zero in the plane; the condition that $`C`$ has no negative mass acts as a cut-off at distance about $`(|\beta|/\log\frac1{|\beta|})^{1/2}`$ from the centre. The constant is $`\kappa=2\gamma+2\log\frac{4\sqrt\pi}{\Gamma(1/4)^2}+\log2`$, where $`\gamma`$ comes from an obstacle problem in the plane. We prove the analogous result for a prescribed value $`C(a,b)`$ at any point, and compute two-sided numerical bounds for $`x(\beta)`$.

## 1. Results

**Definitions.** A copula is a function $`C`$ on $`[0,1]^2`$ with $`C(u,0)=C(0,v)=0`$, $`C(u,1)=u`$, $`C(1,v)=v`$ and
```math
C(u_2,v_2)-C(u_1,v_2)-C(u_2,v_1)+C(u_1,v_1)\ge0\qquad(u_1\le u_2,\ v_1\le v_2).
```

Copulas are Lipschitz. Let $`C^\top(u,v)=C(v,u)`$; $`C`$ is *exchangeable* if $`C=C^\top`$. Chatterjee's correlation and Blomqvist's beta are
```math
\xi(C)=6\int_0^1\!\!\int_0^1(\partial_uC)^2\,du\,dv-2,\qquad\beta(C)=4C(\tfrac12,\tfrac12)-1 .
```

If $`C`$ belongs to $`(X,Y)`$, then $`\xi(C)=\xi(X,Y)`$ measures how far $`Y`$ is a function of $`X`$, and $`\xi(C^\top)=\xi(Y,X)`$. Let
```math
x(\beta)=\min\{\xi(C):\ C\text{ exchangeable},\ \beta(C)=\beta\},\qquad-1\le\beta\le1 .
```

We write $`L=\log\frac1{|\beta|}`$.

**The constants.** Let $`U=(0,1)^2`$ and $`p\in U`$. Let $`G_p`$ be the Green function of $`U`$, that is $`-\Delta G_p=\delta_p`$ and $`G_p=0`$ on $`\partial U`$. Then
```math
2\pi G_p(x)=\log\frac{R_p}{|x-p|}+g_p(x),\qquad g_p\text{ harmonic in }U,\quad g_p(p)=0,\qquad\text{(1.1)}
```

for a number $`R_p>0`$, the conformal radius of $`U`$ at $`p`$. For the centre, $`R_p=R_0:=4\sqrt\pi/\Gamma(1/4)^2=0.53935\ldots`$ The second constant is universal. Consider functions $`W`$ on the plane with
```math
W(0)=0,\qquad\partial_X\partial_YW\le1,\qquad\text{(1.2)}
```

that behave like $`\log|X|`$ at infinity. Let $`-2\pi\gamma`$ be the least value of the renormalised energy
```math
\lim_{r\to\infty}\Bigl(\int_{|X|<{}r}|\nabla W|^2-4\pi\,m_r(W)+2\pi\log r\Bigr),\qquad\text{(1.3)}
```

where $`m_r(W)`$ is the mean of $`W`$ over the circle $`|X|=r`$. The exact definition is in Section 3, where we show that the minimum exists, is attained by one function $`W^*`$, and that $`\gamma\ge\frac12+\log2>1.19`$. Numerically $`\gamma\approx2.0586`$.

**Theorem 1.** As $`\beta\to0`$, $`\beta\ne0`$,
```math
x(\beta)=\frac{(3\pi/4)\,\beta^2}{L+\log L+\kappa+o(1)},\qquad\kappa=2\gamma+2\log R_0+\log2 .
```

In particular $`x(\beta)\sim\frac{3\pi}4\,\beta^2/\log\frac1{|\beta|}`$.

With $`\gamma\approx2.0586`$ one gets $`\kappa\approx3.576`$. The convergence of the simpler formula is slow: for $`\beta=10^{-3}`$ the quotient $`x(\beta)\log\frac1\beta/\beta^2`$ is about $`1.25`$, while $`3\pi/4=2.356\ldots`$

Theorem 1 is the case $`p=(\frac12,\frac12)`$, $`h=\beta/4`$ of the following result, which needs no symmetry. For a copula $`C`$ let
```math
S(C)=\tfrac12\bigl(\xi(C)+\xi(C^\top)\bigr),\qquad m_p(h)=\min\{S(C):\ C(p)=p_1p_2+h\}.
```

**Theorem 2.** Let $`p\in U`$. As $`h\to0`$, $`h\neq0`$,
```math
m_p(h)=\frac{12\pi h^2}{\log\frac1{|h|}+\log\log\frac1{|h|}+2\gamma+2\log R_p-\log2+o(1)} .
```

The term $`o(1)`$ depends on $`p`$.

**Proposition 3.** (a) For $`-1\le\beta\le1`$, and for each $`h`$ for which there is a copula with $`C(p)=p_1p_2+h`$, the minima $`x(\beta)`$ and $`m_p(h)`$ exist and are attained by exactly one copula. If $`p`$ is on the diagonal, the copula that attains $`m_p(h)`$ is exchangeable. In particular $`x(\beta)=m_{(1/2,1/2)}(\beta/4)`$.

(b) For all copulas $`C`$ we have $`\max(\xi(C),\xi(C^\top))\ge S(C)\ge x(\beta(C))`$. So $`x(\beta)`$ is also the least value of $`\max(\xi(X,Y),\xi(Y,X))`$ over all $`(X,Y)`$ with continuous margins and Blomqvist beta $`\beta`$.

(c) $`x`$ is convex and even, $`x(0)=0`$, $`x(1)=\frac12`$, and $`|\beta|^3/2<x(\beta)`$ for $`0<|\beta|<1`$.

(d) The set of all $`(\xi(C),\beta(C))`$ with exchangeable $`C`$ is $`\{(x,y):\ -1\le y\le1,\ x(y)\le x\le1\}`$.

Parts (c) and (d) use results of [OR]: the bound $`|\beta|^3\le2\xi`$ with its case of equality, and for every $`\beta`$ an exchangeable copula with $`\xi=1`$.

**Why a logarithm.** Write $`C=uv+H`$. We will see that $`S(C)=3\iint|\nabla H|^2`$. So we ask for the least Dirichlet energy of a function that is 0 on $`\partial U`$ and has the value $`h`$ at one point. Without further conditions the infimum is 0, since a point has capacity zero. But $`C`$ has no negative mass, so $`\partial_u\partial_vH\ge-1`$. This forces $`H`$ to stay close to $`h`$ up to a distance of order $`(h/\log\frac1h)^{1/2}`$, and the capacity of a disc of this radius gives the theorem. For $`\xi`$ alone only $`\partial_uH`$ counts, and a tent of width about $`h`$ gives $`|\beta|^3/2`$.

## 2. Reduction to a Dirichlet energy

**Lemma 4.** Let $`C`$ be a copula and $`H=C-uv`$. Then $`H`$ is Lipschitz, $`H=0`$ on $`\partial U`$, and for all rectangles in $`[0,1]^2`$
```math
H(u_2,v_2)-H(u_1,v_2)-H(u_2,v_1)+H(u_1,v_1)\ge-(u_2-u_1)(v_2-v_1).\qquad\text{(2.1)}
```

Conversely, every continuous $`H`$ with these two properties gives a copula. We have $`\xi(C)=6\iint(\partial_uH)^2`$ and $`S(C)=3\iint|\nabla H|^2`$.

*Proof.* The first two claims are clear from the definition. Since $`H(0,v)=H(1,v)=0`$, we have $`\iint v\,\partial_uH=0`$, so $`6\iint(v+\partial_uH)^2-2=6\cdot\frac13-2+6\iint(\partial_uH)^2`$. Exchange $`u`$ and $`v`$ and take the mean. ∎

*Proof of Proposition 3.* (a) Copulas are uniformly Lipschitz, so the set of copulas is compact for uniform convergence. If $`C_n\to C`$ uniformly, then $`\nabla H_n\to\nabla H`$ weakly in $`L^2`$, so $`S`$ is lower semicontinuous. Hence the minima exist if there are admissible copulas. For $`x(\beta)`$ there are: $`\max(u+v-1,0)`$ and $`\min(u,v)`$ are exchangeable with $`\beta=-1`$ and $`\beta=1`$, and their convex combinations give every $`\beta`$. (For $`m_p(h)`$ and small $`|h|`$ see Section 4.) If $`C_1\ne C_2`$ both attain the minimum $`\mu`$, then $`C=\frac12(C_1+C_2)`$ is admissible and $`S(C)=\mu-\frac34\iint|\nabla(H_1-H_2)|^2<\mu`$, a contradiction. The same argument applies to the exchangeable copulas. If $`p`$ is on the diagonal and $`C`$ attains $`m_p(h)`$, so does $`C^\top`$; hence $`C=C^\top`$. For exchangeable $`C`$ we have $`S(C)=\xi(C)`$.

(b) The maximum is at least the mean $`S(C)`$, and $`S(C)\ge m_{(1/2,1/2)}(\beta(C)/4)=x(\beta(C))`$. Equality holds for the exchangeable minimiser.

(c) Convexity: if $`C_i`$ attains $`x(\beta_i)`$, then $`tC_1+(1-t)C_2`$ is exchangeable with beta $`t\beta_1+(1-t)\beta_2`$, and $`S`$ is convex. Evenness: $`H\mapsto-H(u,1-v)`$ preserves (2.1), the zero boundary values and the energy, and changes the sign of $`H(\frac12,\frac12)`$; now use $`x=m_{(1/2,1/2)}(\cdot/4)`$. For $`\beta=0`$ take $`H=0`$. For $`\beta=1`$ the bound of [OR] gives $`x(1)\ge\frac12`$; the copula with density 2 on $`[0,\frac12]^2\cup[\frac12,1]^2`$ and 0 elsewhere is exchangeable with $`\beta=1`$, and $`\iint(\partial_uC)^2=\frac12\cdot\frac23+\frac12\cdot\frac16=\frac5{12}`$ gives $`\xi=\frac12`$. Finally, for $`0<|\beta|<1`$ equality in $`|\beta|^3\le2\xi`$ holds only for one copula, and it is not exchangeable [OR, Theorem 1.1, Section 3 and Section 6].

(d) By [OR, Proposition 4.2] there is for each $`\beta`$ an exchangeable $`D_\beta`$ with $`\beta(D_\beta)=\beta`$ and $`\xi(D_\beta)=1`$. Let $`C`$ attain $`x(\beta)`$. Along $`tC+(1-t)D_\beta`$ the value $`\beta`$ is constant and $`\xi`$ takes all values between $`x(\beta)`$ and $`1`$. Always $`\xi\le1`$. ∎

The map $`H\mapsto-H(u,1-v)`$ also gives $`m_{(a,b)}(-h)=m_{(a,1-b)}(h)`$, and $`R_{(a,b)}=R_{(a,1-b)}`$ by symmetry. So in the proof of Theorem 2 we may assume $`h>0`$. Theorem 1 follows from Theorem 2 with $`h=|\beta|/4`$: we have $`12\pi h^2=\frac{3\pi}4\beta^2`$, $`\log\frac1h=L+2\log2`$ and $`\log\log\frac1h=\log L+o(1)`$. This gives $`\kappa=2\gamma+2\log R_0+2\log2-\log2`$.

*The value $`R_0`$.* The function $`z\mapsto\int_0^z(1-w^4)^{-1/2}dw`$ maps the unit disc conformally onto a square with centre 0, with derivative 1 at 0. Half the diagonal is $`\int_0^1(1-t^4)^{-1/2}dt=\Gamma(1/4)^2/(4\sqrt{2\pi})`$, so the side is $`\Gamma(1/4)^2/(4\sqrt\pi)`$, and $`R_0`$ is its inverse.

*Smoothness of $`g_p`$.* By odd reflection in the sides, $`G_p`$ extends to a function on the plane that is harmonic except at the images of $`p`$, none of which is on $`\partial U`$. So $`g_p`$ has bounded derivatives of all orders on $`U`$.

## 3. The problem in the plane

We write $`B_r`$ for the open disc $`|X|<r`$, $`\bar B_r`$ for its closure, and $`X=(X_1,X_2)`$. For a function $`W`$ and a rectangle $`[a,a']\times[b,b']`$ the *increment* is $`W(a',b')-W(a,b')-W(a',b)+W(a,b)`$. For $`0<R<\infty`$ let $`\mathcal A_R`$ be the set of continuous $`W:\bar B_R\to\mathbb R`$ with

* $`W(0)=0`$ and weak gradient in $`L^2(B_R)`$,
* increment at most the area, for each rectangle in $`\bar B_R`$.

Let $`\mathcal A_\infty`$ be the set of functions on $`\mathbb R^2`$ whose restrictions to $`\bar B_R`$ are in $`\mathcal A_R`$ for all $`R`$. For smooth $`W`$ the last condition is $`\partial_1\partial_2W\le1`$. For $`W`$ continuous with gradient in $`L^2(B_R)`$ and $`0<r\le R`$ let
```math
F_r(W)=\int_{B_r}|\nabla W|^2-4\pi m_r(W)+2\pi\log r .
```

For $`0<r<R`$
```math
F_R(W)=F_r(W)+\int_{B_R\setminus B_r}|\nabla(W-\log|X|)|^2,\qquad\text{(3.1)}
```

because $`\int_{B_R\setminus B_r}\nabla W\cdot\nabla\log|X|=\int_0^{2\pi}\!\int_r^R\partial_\rho W\,d\rho\,d\theta=2\pi(m_R(W)-m_r(W))`$ and $`\int_{B_R\setminus B_r}|\nabla\log|X||^2=2\pi\log\frac Rr`$. So $`F_r(W)`$ is nondecreasing in $`r`$. Put
```math
J_R=\inf_{W\in\mathcal A_R}F_R(W),\qquad J=\sup_RJ_R,\qquad F(W)=\lim_{r\to\infty}F_r(W)\in(-\infty,\infty].
```

By (3.1), $`J_R`$ is nondecreasing in $`R`$, and $`F(W)\ge J`$ for $`W\in\mathcal A_\infty`$.

The next lemma is the main point of the lower bound. Let $`Q_s(z)`$ be the square $`\{|x-z|_\infty<s\}`$.

**Lemma 5.** Let $`W`$ be continuous on $`\overline{Q_r(z)}`$ with gradient in $`L^2`$ and all increments at most the area. Let $`e(s)=s\int_{\partial Q_s(z)}|\nabla W|^2`$. Then for almost all $`s\in(0,r)`$ and all $`y\in\partial Q_s(z)`$
```math
|W(z)-W(y)|\le3\sqrt{e(s)}+s^2,\qquad\text{and}\qquad\int_0^re(s)\frac{ds}s=\int_{Q_r(z)}|\nabla W|^2 .
```

*Proof.* The second claim is the coarea formula for $`|x-z|_\infty`$, whose gradient has length 1. For almost all $`s`$ the function $`W`$ is absolutely continuous on $`\partial Q_s(z)`$ with derivative given by $`\nabla W`$. Two points of $`\partial Q_s(z)`$ whose shorter connecting arc has length $`\ell`$ then satisfy $`|W(y)-W(y')|\le(\ell/s)^{1/2}\sqrt{e(s)}`$, and $`\ell\le4s`$. Let $`z=0`$. The increments over $`[0,s]^2`$ and over $`[-s,0]\times[0,s]`$ are at most $`s^2`$. This means
```math
\begin{aligned}W(0)&\le W(s,0)+W(0,s)-W(s,s)+s^2,\\W(0)&\ge W(-s,0)+W(0,s)-W(-s,s)-s^2 .\end{aligned}
```

In the first line $`|W(s,0)-W(s,s)|\le\sqrt{e(s)}`$ and $`|W(0,s)-W(y)|\le2\sqrt{e(s)}`$. So $`W(0)-W(y)\le3\sqrt{e(s)}+s^2`$. The second line gives the other inequality in the same way. ∎

**Corollary 6 (uniform continuity).** Let $`0<t<1`$, $`|z-z'|_\infty\le t`$, and let $`W`$ be as in Lemma 5 on a domain that contains the closures of $`Q_{\sqrt t}(z)`$ and $`Q_{\sqrt t}(z')`$, with $`\int|\nabla W|^2\le D`$. Then $`|W(z)-W(z')|\le12\,(D/\log\frac1t)^{1/2}+2t`$.

*Proof.* Let $`e,e'`$ belong to $`z,z'`$. Since $`\int_t^{\sqrt t}(e+e')\frac{ds}s\le2D`$ and $`\int_t^{\sqrt t}\frac{ds}s=\frac12\log\frac1t`$, there is $`s\in(t,\sqrt t)`$, not in the exceptional sets, with $`e(s),e'(s)\le4D/\log\frac1t`$. As $`|z-z'|_\infty<2s`$, the curves $`\partial Q_s(z)`$ and $`\partial Q_s(z')`$ meet at some $`y`$. Use Lemma 5 twice and $`s^2\le t`$. ∎

**Proposition 7.** We have $`-\infty<J\le-\pi(1+2\log2)`$. There is exactly one $`W^*\in\mathcal A_\infty`$ with $`F(W^*)=J`$. The function $`V^*=W^*-\log|X|`$ satisfies $`\int_{|X|>1}|\nabla V^*|^2=J-F_1(W^*)<\infty`$.

*Proof.* *Bounds for the mean.* Let $`r\ge1`$, $`W\in\mathcal A_r`$ and $`D=\int_{B_r}|\nabla W|^2`$. By Lemma 5 there is $`s\in(\frac14,\frac12)`$ with $`e(s)\le D/\log2`$ and $`|W|\le3(D/\log2)^{1/2}+1`$ on $`\partial Q_s(0)`$. Integrating $`\partial_\rho W`$ along rays from $`\partial Q_s(0)`$ to $`\partial B_r`$, where $`\rho\ge\frac14`$, we get
```math
|m_r(W)|\le C_r(1+\sqrt D),\qquad\text{so}\qquad F_r(W)\ge D-4\pi C_r(1+\sqrt D).\qquad\text{(3.2)}
```

In particular $`J_1>-\infty`$, and $`F_r(W)\le K`$ implies $`D\le C(r,K)`$.

*Upper bound.* Let $`W_0=\frac12\log(1+4|X|^2)`$. Then $`\partial_1\partial_2W_0=-32X_1X_2/(1+4|X|^2)^2\le16|X|^2/(1+4|X|^2)^2\le1`$, so $`W_0\in\mathcal A_\infty`$. With $`T=4r^2`$ a direct computation gives
```math
F_r(W_0)=\pi\Bigl(\log(1+T)-1+\frac1{1+T}\Bigr)-2\pi\log(1+T)+\pi\log\frac T4\ \longrightarrow\ -\pi-2\pi\log2 .
```

Hence $`J_R\le F_R(W_0)\le F(W_0)=-\pi(1+2\log2)`$ for all $`R`$.

*Existence.* Choose $`W_n\in\mathcal A_n`$ with $`F_n(W_n)\le J_n+\frac1n`$. By (3.1), $`F_r(W_n)\le J+1`$ for $`1\le r\le n`$. So by (3.2) the energy of $`W_n`$ on $`B_r`$ is bounded for each fixed $`r`$, by Corollary 6 the functions $`W_n`$ are equicontinuous on $`\bar B_{r-1}`$, and $`W_n(0)=0`$. A subsequence converges locally uniformly to some $`W^*`$, with weak convergence of the gradients in $`L^2(B_r)`$ for all $`r`$. Clearly $`W^*\in\mathcal A_\infty`$. The means converge and the energy is lower semicontinuous, so $`F_r(W^*)\le\liminf F_r(W_n)\le\liminf F_n(W_n)\le J`$ for all $`r`$. With $`F(W^*)\ge J`$ we get $`F(W^*)=J`$.

*Uniqueness.* If $`F(W_1)=F(W_2)=J`$, then $`W=\frac12(W_1+W_2)\in\mathcal A_\infty`$ and $`F_r(W)=\frac12F_r(W_1)+\frac12F_r(W_2)-\frac14\int_{B_r}|\nabla(W_1-W_2)|^2`$. For $`r\to\infty`$ this gives $`J\le J-\frac14\int|\nabla(W_1-W_2)|^2`$, so $`W_1=W_2`$. The last claim is (3.1). ∎

**Definition.** $`\gamma=-J/(2\pi)`$ and $`\gamma_R=-J_R/(2\pi)`$. So $`\gamma_R\ge\gamma\ge\frac12+\log2`$, and $`\gamma_R\to\gamma`$ for $`R\to\infty`$.

For the upper bound in Theorem 2 we need functions that are equal to a logarithm outside a disc.

**Proposition 8.** For each $`\tau\in(0,1)`$ there are $`M\ge2`$, $`c\in\mathbb R`$ and a smooth function $`W`$ on $`\mathbb R^2`$ with $`W(0)=0`$, $`\partial_1\partial_2W\le1+\tau`$, $`W=\log|X|+c`$ for $`|X|\ge M`$, and $`F(W)\le J+\tau`$.

*Proof.* Let $`\varphi_s`$ be a smooth radial mollifier supported in $`B_s`$, $`\varphi_s(X)=s^{-2}\varphi(X/s)`$, $`0<s\le\frac12`$, and $`W_s=W^**\varphi_s`$. Then $`W_s`$ is smooth and its increments are at most the area, so $`\partial_1\partial_2W_s\le1`$. For $`|X|\ge2`$ the function $`\log|X|`$ is unchanged by the convolution (mean value property), so $`V_s:=W_s-\log|X|=V^**\varphi_s`$ there. Let $`K^2=\int_{|X|>1}|\nabla V^*|^2`$. Then
```math
\sup_{|X|\ge2}|\nabla V_s|\le\|\varphi_s\|_{L^2}K\le CK/s,\qquad\int_{|X|>2}|\nabla V_s|^2\le\int_{|X|>2-s}|\nabla V^*|^2 .\qquad\text{(3.3)}
```

Let $`R\ge2`$, $`A=\{R\le|X|\le2R\}`$, $`c_R`$ the mean of $`V_s`$ over $`A`$, and $`\varepsilon_R^2=\int_A|\nabla V_s|^2`$. Let $`\eta(X)=\eta_0(|X|/R)`$ with a fixed smooth $`\eta_0`$ that is 1 near $`[0,1]`$ and 0 on $`[2,\infty)`$. Put
```math
W'=W_s\ \text{ on }B_R,\qquad W'=\log|X|+c_R+\eta\,(V_s-c_R)\ \text{ for }|X|\ge R .
```

This is smooth, and $`W'=\log|X|+c_R`$ for $`|X|\ge2R`$. On $`A`$
```math
\partial_1\partial_2W'=\eta\,\partial_1\partial_2W_s+(1-\eta)\,\partial_1\partial_2\log|X|+\partial_1\eta\,\partial_2V_s+\partial_2\eta\,\partial_1V_s+(V_s-c_R)\,\partial_1\partial_2\eta .
```

Since $`\partial_1\partial_2\log|X|=-2X_1X_2/|X|^4\le1/|X|^2\le1`$, the first two terms are together at most 1. By (3.3) the others are at most $`CK/(sR)`$; here $`|V_s-c_R|\le CRK/s`$ on $`A`$. For $`|X|\ge2R`$ we have $`\partial_1\partial_2W'\le1`$ as well. By (3.1) and the Poincaré inequality on $`A`$
```math
F(W')=F_R(W_s)+\int_A|\nabla(\eta(V_s-c_R))|^2\le F_R(W_s)+C\varepsilon_R^2 .
```

By (3.1) and (3.3), $`F_R(W_s)\le F_2(W_s)+\int_{|X|>2-s}|\nabla V^*|^2`$ for all $`R\ge2`$. For $`s\to0`$ the right side tends to $`F_2(W^*)+\int_{|X|>2}|\nabla V^*|^2=J`$. Also $`W_s(0)\to W^*(0)=0`$. So we can first choose $`s`$ such that $`F_R(W_s)+4\pi|W_s(0)|\le J+\tau/2`$ for all $`R\ge2`$, and then $`R`$ such that $`CK/(sR)\le\tau`$ and $`C\varepsilon_R^2\le\tau/2`$. The function $`W=W'-W_s(0)`$ has all required properties with $`M=2R`$ and $`c=c_R-W_s(0)`$, since subtracting a constant $`a`$ changes $`F`$ by $`4\pi a`$. ∎

## 4. Upper bound in Theorem 2

Let $`h>0`$ and fix $`\tau\in(0,1)`$ and $`W,M,c`$ from Proposition 8. Write $`R_p,G,g`$ for $`R_p,G_p,g_p`$. For small $`h`$ there is a small $`k>0`$ with
```math
h=k(\Lambda_0+c),\qquad\Lambda_0=\log\frac{R_p}\rho,\qquad\rho=\sqrt{(1+2\tau)k},\qquad\text{(4.1)}
```

because $`k(\Lambda_0+c)`$ is continuous and increasing in $`k`$ near 0 and tends to 0; moreover $`k\to0`$ and $`\Lambda_0\to\infty`$ for $`h\to0`$. Let
```math
H(x)=h-k\,W\Bigl(\frac{x-p}\rho\Bigr)+k\,g(x)\qquad(x\in\bar U).
```

For $`|x-p|\ge M\rho`$ we have $`H(x)=h-k\log\frac{|x-p|}\rho-kc+kg(x)=k\bigl(\log\frac{R_p}{|x-p|}+g(x)\bigr)=2\pi k\,G(x)`$. So if $`k`$ is so small that $`B_{M\rho}(p)\subset U`$, then $`H=0`$ on $`\partial U`$. Also $`H(p)=h`$. Finally
```math
\partial_u\partial_vH=-\frac k{\rho^2}\,\partial_1\partial_2W+k\,\partial_u\partial_vg\ge-\frac{1+\tau}{1+2\tau}-k\sup_U|\partial_u\partial_vg|\ge-1
```

for small $`k`$. By Lemma 4, $`C=uv+H`$ is a copula with $`C(p)=p_1p_2+h`$.

*Energy.* Let $`\delta=M\rho`$ and $`B=B_\delta(p)`$. On $`\partial B`$ the functions $`g`$ and $`\partial_rg`$ have mean 0, and $`\int_{\partial B}g\,\partial_rg=\int_B|\nabla g|^2\ge0`$. Hence
```math
\int_{U\setminus B}|\nabla H|^2=k^2\int_{\partial B}2\pi G\,(-\partial_r2\pi G)\,ds=k^2\int_{\partial B}\Bigl(\log\frac{R_p}\delta+g\Bigr)\Bigl(\frac1\delta-\partial_rg\Bigr)ds\le2\pi k^2\log\frac{R_p}\delta .\qquad\text{(4.2)}
```

Inside, by scaling and since $`\nabla g`$ is bounded,
```math
\int_B|\nabla H|^2=k^2\int_{B_M}|\nabla W-\rho\,(\nabla g)(p+\rho X)|^2dX\le k^2\Bigl(\int_{B_M}|\nabla W|^2+C_\tau\rho\Bigr),
```

and $`\int_{B_M}|\nabla W|^2=F(W)+4\pi(\log M+c)-2\pi\log M\le J+\tau+4\pi c+2\pi\log M`$. Altogether, with $`J=-2\pi\gamma`$,
```math
\tfrac13m_p(h)\le\int_U|\nabla H|^2\le2\pi k^2\Bigl(\Lambda_0+2c-\gamma+\frac\tau{2\pi}+C_\tau\rho\Bigr).
```

Define $`\Lambda(h)`$ by $`\frac13m_p(h)=2\pi h^2/\Lambda(h)`$. With (4.1)
```math
\Lambda(h)\ge\frac{(\Lambda_0+c)^2}{\Lambda_0+2c-\gamma+\frac\tau{2\pi}+C_\tau\rho}=\Lambda_0+\gamma-\frac\tau{2\pi}+o(1)\qquad(h\to0).
```

Since $`k=h/(\Lambda_0+c)`$, we have $`\Lambda_0=\log R_p+\frac12\log\frac1h+\frac12\log(\Lambda_0+c)-\frac12\log(1+2\tau)`$. So $`\Lambda_0\sim\frac12\log\frac1h`$ and $`\frac12\log(\Lambda_0+c)=\frac12\log\log\frac1h-\frac12\log2+o(1)`$. Letting first $`h\to0`$ and then $`\tau\to0`$ we get
```math
\Lambda(h)\ge\tfrac12\log\tfrac1h+\tfrac12\log\log\tfrac1h+\log R_p+\gamma-\tfrac12\log2-o(1).\qquad\text{(4.3)}
```

## 5. Lower bound in Theorem 2

Let $`h>0`$, let $`C`$ attain $`m_p(h)`$ and let $`E=\int_U|\nabla H|^2=\frac13m_p(h)`$. Fix $`R\ge1`$. Let $`k>0`$ be such that the closure of $`B=B_\delta(p)`$ is contained in $`U`$, where now
```math
\rho=\sqrt k,\qquad\delta=R\rho .
```

Let $`m`$ be the mean of $`H`$ over $`\partial B`$.

*Inside $`B`$.* Let $`W(X)=(h-H(p+\rho X))/k`$ for $`X\in\bar B_R`$. Then $`W(0)=0`$, and by (2.1) the increments of $`W`$ are at most $`\frac1k\rho^2`$ times the area, that is at most the area. So $`W\in\mathcal A_R`$ and, since $`k\,m_R(W)=h-m`$,
```math
\int_B|\nabla H|^2=k^2\int_{B_R}|\nabla W|^2\ge k^2\bigl(J_R+4\pi m_R(W)-2\pi\log R\bigr)=k^2J_R+4\pi k(h-m)-2\pi k^2\log R .
```

*Outside $`B`$.* We use $`|a|^2\ge2a\cdot b-|b|^2`$ with $`b=k\nabla(2\pi G)`$. Since $`H=0`$ on $`\partial U`$ and $`G`$ is harmonic outside $`B`$,
```math
\int_{U\setminus B}\nabla H\cdot\nabla(2\pi G)=-\int_{\partial B}H\,\partial_r(2\pi G)\,ds=\int_{\partial B}H\Bigl(\frac1\delta-\partial_rg\Bigr)ds=2\pi m-\int_B\nabla H\cdot\nabla g .
```

With $`\int_{U\setminus B}|\nabla(2\pi G)|^2\le2\pi\log\frac{R_p}\delta`$ from (4.2) we get
```math
\int_{U\setminus B}|\nabla H|^2\ge4\pi km-2k\int_B\nabla H\cdot\nabla g-2\pi k^2\log\frac{R_p}\delta .
```

*Sum.* The unknown $`m`$ cancels, and $`\log\frac{R_p}\delta+\log R=\log\frac{R_p}\rho`$. With $`J_R=-2\pi\gamma_R`$ and the Cauchy–Schwarz inequality,
```math
E\ge4\pi kh-2\pi k^2\Bigl(\log\frac{R_p}{\sqrt k}+\gamma_R\Bigr)-C\,k\,\delta\sqrt E,\qquad\text{(5.1)}
```

where $`C`$ depends only on $`p`$. Let $`\ell=\log\frac1h`$ and choose $`k=2h/\ell`$. Then $`\delta=R\sqrt k\to0`$ and
```math
\log\frac{R_p}{\sqrt k}+\gamma_R=\tfrac12\ell+a,\qquad a=\log R_p+\tfrac12\log\ell-\tfrac12\log2+\gamma_R .
```

So the main part of (5.1) is $`2\pi k\bigl(2h-k(\frac12\ell+a)\bigr)=\frac{4\pi h^2}\ell\bigl(1-\frac{2a}\ell\bigr)`$. By (4.3), $`E\le C'h^2/\ell`$, so the last term in (5.1) is at most $`C''h^{5/2}`$. Hence, with $`E=2\pi h^2/\Lambda(h)`$,
```math
\Lambda(h)\le\frac{\ell/2}{1-\frac{2a}\ell-O(\ell\sqrt h)}=\tfrac12\ell+a+o(1),
```

because $`a^2/\ell\to0`$. So
```math
\Lambda(h)\le\tfrac12\log\tfrac1h+\tfrac12\log\log\tfrac1h+\log R_p+\gamma_R-\tfrac12\log2+o(1)\qquad(h\to0)
```

for each fixed $`R`$. Since $`\gamma_R\to\gamma`$ for $`R\to\infty`$, this is (4.3) with the opposite inequality. Finally $`m_p(h)=6\pi h^2/\Lambda(h)=12\pi h^2/(2\Lambda(h))`$. This proves Theorem 2, and with Section 2 also Theorem 1. ∎

**Remark 9.** The lower bound (5.1) uses the minimality of $`C`$ only through the bound for $`E`$ in the last term. For $`p=(\frac12,\frac12)`$ and $`R=1`$ it gives the weaker estimate with $`\gamma_1`$ in place of $`\gamma`$, which already has the right leading term. So the leading term $`\frac{3\pi}4\beta^2/\log\frac1{|\beta|}`$ needs only (5.1), Lemma 5, which shows $`\gamma_1<\infty`$, and for the upper bound any logarithmic cut-off that satisfies (2.1).

## 6. The constant term of $`W^*`$, and a more accurate formula

**Proposition 10.** $`m_r(W^*)-\log r\to\gamma-\frac14`$ for $`r\to\infty`$.

*Proof.* Let $`r\ge2`$, $`c_r=m_r(W^*)-\log r`$ and $`\delta_r^2=\int_{|X|>r}|\nabla V^*|^2`$, so $`\delta_r\to0`$. Let $`\sigma=1+\varepsilon`$ with small $`\varepsilon`$ of either sign, $`\lambda=\sigma^{-1/2}`$ and $`T=r/\lambda`$. Let $`q(X)=q_0(|X|/T)`$ with a fixed smooth $`q_0`$ that is 0 on $`[0,1]`$ and $`\log t`$ for $`t\ge2`$. Consider
```math
W'(X)=\sigma\,W^*(\lambda X)+(1-\sigma)\,q(X).
```

It behaves like $`\log|X|`$ at infinity, and $`W'(0)=0`$. Its increments are at most $`\sigma\lambda^2+C|\varepsilon|T^{-2}=1+C|\varepsilon|T^{-2}`$ times the area. If the increments of $`W'`$ are at most $`(1+\nu)`$ times the area, then $`W'(X/\sqrt{1+\nu})`$ is in $`\mathcal A_\infty`$, and $`F(W'(\cdot/\sqrt{1+\nu}))=F(W')+\pi\log(1+\nu)`$. So
```math
F(W')\ge J-C|\varepsilon|r^{-2}.
```

Now we compute $`F(W')`$. We have $`\int_{B_T}|\nabla W'|^2=\sigma^2\int_{B_r}|\nabla W^*|^2=\sigma^2\bigl(F_r(W^*)+4\pi m_r(W^*)-2\pi\log r\bigr)`$, $`m_T(W')=\sigma m_r(W^*)`$ and $`\log T=\log r+\frac12\log\sigma`$. So
```math
F_T(W')=\sigma^2F_r(W^*)+4\pi\sigma(\sigma-1)c_r+2\pi(\sigma-1)^2\log r+\pi\log\sigma .
```

For $`|X|>T`$ we have $`\nabla(W'-\log|X|)=\sigma\nabla(V^*(\lambda X))+(1-\sigma)\nabla(q-\log|X|)`$, and the last gradient is 0 for $`|X|>2T`$. Hence
```math
\int_{|X|>T}|\nabla(W'-\log|X|)|^2\le\sigma^2\delta_r^2+C|\varepsilon|\delta_r+C\varepsilon^2 .
```

Since $`F_r(W^*)+\delta_r^2=J`$, (3.1) gives, for fixed $`r`$,
```math
F(W')\le J+\varepsilon\,(2J+4\pi c_r+\pi)+C|\varepsilon|\delta_r+O(\varepsilon^2).
```

We compare the two bounds for $`F(W')`$, divide by $`|\varepsilon|`$ and let $`\varepsilon\to0`$ from both sides. This gives $`|2J+4\pi c_r+\pi|\le C(r^{-2}+\delta_r)`$. Now let $`r\to\infty`$ and use $`J=-2\pi\gamma`$. ∎

**A more accurate formula.** The error $`o(1)`$ in Theorem 1 contains terms of order $`1/L`$, so the formula there is not accurate for moderate $`\beta`$. If we ignore the last term in (5.1), replace $`\gamma_R`$ by $`\gamma`$ and take the best $`k`$, we are led to
```math
\frac{|\beta|}4=k\bigl(A-\tfrac14\bigr),\qquad x(\beta)\approx6\pi k^2\bigl(A-\tfrac12\bigr),\qquad A=\log\frac{R_0}{\sqrt k}+\gamma,\qquad\text{(6.1)}
```

with $`k`$ as a parameter. The first equation agrees with (4.1) for $`\tau=0`$ and $`c=\gamma-\frac14`$, the value from Proposition 10; and then $`2\pi k^2(\Lambda_0+2c-\gamma)`$ in Section 4 equals $`2\pi k^2(A-\frac12)`$. So both bounds lead to (6.1), but we have no proof for the size of its error. The numbers below suggest that the relative error is very small, perhaps $`O(\beta^2)`$ up to logarithms.

## 7. Computations

No proof depends on this section. `bash run_checks.sh` needs Python 3 with numpy, scipy and clarabel (a solver for convex quadratic programs).

**Two-sided bounds for $`x(\beta)`$.** *Upper bound.* Take a grid and functions $`H`$ that are bilinear on its cells. Condition (2.1) is then a finite number of linear inequalities, and $`3\iint|\nabla H|^2`$ is an explicit quadratic form. So each feasible $`H`$ gives a copula and an upper bound. *Lower bound.* Let $`\lambda\ge0`$ be a bounded function that is bilinear on the cells and continuous on each of the four closed quadrants around the centre $`p`$, let $`\mu\in\mathbb R`$, and let $`s`$ be a square integrable vector field with
```math
\mathop{\mathrm{div}}\nolimits{}s=-(\partial_u\partial_v\lambda+\mu\,\delta_p).
```

For a copula with $`H(p)=h`$ we have $`\iint s\cdot\nabla H=\mu h+\iint\lambda\,d(\partial_u\partial_vH)\ge\mu h-\iint\lambda`$, and therefore
```math
\iint|\nabla H|^2\ge2\iint s\cdot\nabla H-\iint|s|^2\ge2\mu h-2\iint\lambda-\iint|s|^2 .
```

The point mass $`\mu\,\delta_p`$ has to be cancelled by the jumps of $`\lambda`$ across the axes through $`p`$. (The integral of $`\lambda`$ is well defined although $`\lambda`$ jumps on these axes, because $`\partial_u\partial_vH=dC-du\,dv`$ gives mass 0 to each horizontal and vertical line. There is no boundary condition for $`\lambda`$ and $`s`$, because $`H=0`$ on $`\partial U`$.) We take $`\lambda=0`$ in the quadrants $`(u-\frac12)(v-\frac12)>0`$ and for $`s`$ the lowest order Raviart–Thomas fields, and maximise. This is again a quadratic program. After the solver has stopped, the programs restore $`\lambda\ge0`$ and the equation for $`s`$, scale $`H`$ by a factor very close to 1 so that (2.1) holds, and evaluate the bounds again. So the bounds do not depend on the accuracy of the solver, but they are computed in double precision, not in interval arithmetic.

The table shows the bounds for $`x(\beta)`$ on a graded grid with $`128\times128`$ cells (`compare.py`; rounded outwards), and formula (6.1) with $`\gamma=2.0586`$. The column "$`\gamma`$" shows the values for which (6.1) gives the upper and the lower bound.

| $`\beta`$ | lower bound | upper bound | lower bound$`/\beta^2`$ | $`\gamma`$ | (6.1) |
|---|---|---|---|---|---|
| 1 | $`4.9996\cdot10^{-1}`$ | $`5.0001\cdot10^{-1}`$ | 0.5000 | 1.882 to 1.882 | $`4.5636\cdot10^{-1}`$ |
| 0.9 | $`3.7712\cdot10^{-1}`$ | $`3.7716\cdot10^{-1}`$ | 0.4656 | 1.965 to 1.965 | $`3.6043\cdot10^{-1}`$ |
| 0.8 | $`2.8298\cdot10^{-1}`$ | $`2.8301\cdot10^{-1}`$ | 0.4422 | 2.013 to 2.013 | $`2.7710\cdot10^{-1}`$ |
| 0.6 | $`1.4694\cdot10^{-1}`$ | $`1.4696\cdot10^{-1}`$ | 0.4082 | 2.049 to 2.049 | $`1.4635\cdot10^{-1}`$ |
| 0.4 | $`6.0034\cdot10^{-2}`$ | $`6.0044\cdot10^{-2}`$ | 0.3752 | 2.055 to 2.056 | $`5.9965\cdot10^{-2}`$ |
| 0.2 | $`1.3259\cdot10^{-2}`$ | $`1.3263\cdot10^{-2}`$ | 0.3315 | 2.058 to 2.058 | $`1.3259\cdot10^{-2}`$ |
| 0.1 | $`2.9771\cdot10^{-3}`$ | $`2.9782\cdot10^{-3}`$ | 0.2977 | 2.058 to 2.059 | $`2.9777\cdot10^{-3}`$ |
| 0.05 | $`6.7653\cdot10^{-4}`$ | $`6.7681\cdot10^{-4}`$ | 0.2706 | 2.058 to 2.060 | $`6.7671\cdot10^{-4}`$ |
| 0.02 | $`9.6764\cdot10^{-5}`$ | $`9.6820\cdot10^{-5}`$ | 0.2419 | 2.058 to 2.060 | $`9.6800\cdot10^{-5}`$ |
| 0.01 | $`2.2413\cdot10^{-5}`$ | $`2.2429\cdot10^{-5}`$ | 0.2241 | 2.057 to 2.061 | $`2.2423\cdot10^{-5}`$ |
| 0.005 | $`5.2224\cdot10^{-6}`$ | $`5.2269\cdot10^{-6}`$ | 0.2089 | 2.057 to 2.061 | $`5.2253\cdot10^{-6}`$ |
| 0.001 | $`1.8067\cdot10^{-7}`$ | $`1.8091\cdot10^{-7}`$ | 0.1807 | 2.056 to 2.063 | $`1.8082\cdot10^{-7}`$ |

**The constant $`\gamma`$.** `planar.py` solves the planar problem itself on a square $`[-M,M]^2`$, with $`W=\log|X|+c`$ at the boundary nodes and $`c`$ free. This gives approximations and not bounds. For $`M=8`$ the values of $`\gamma`$ on grids with $`128^2`$, $`180^2`$ and $`256^2`$ cells are $`2.05807`$, $`2.05831`$ and $`2.05844`$, and extrapolation with an error proportional to the cell size squared gives $`2.0586`$. (For $`M=4`$ it gives $`2.0583`$; there the artificial boundary is nearer.) The reviewer found $`2.0586`$ also for $`M=16`$, and by extrapolating the upper bounds of the table with (6.1) for $`\beta=0.05`$ and $`0.01`$. The constant $`c`$ is $`1.8085`$ for $`M=8`$ on the finest grid, in agreement with $`c=\gamma-\frac14`$ from Proposition 10.

In these solutions the set where $`\partial_1\partial_2W=1`$ is a bounded region around 0 in the two quadrants $`X_1X_2<0`$, which reaches to a distance between $`1.9`$ and $`2`$ near the axes. For the copula with small $`\beta>0`$ this means: in the two quadrants $`(u-\frac12)(v-\frac12)<0`$ there is a region at the centre without any mass, which reaches to a distance of about $`1.9\sqrt k`$ to $`2\sqrt k`$ with the $`k`$ of (6.1). We have not proved any of this.

`check_identities.py` tests Lemma 4 on random copulas, the value $`x(1)=\frac12`$, the function $`W_0`$ and the value of $`R_0`$.

## 8. Prior work and searches

* [OR] is the source of the problem. We read the abstract, the introduction and the concluding remarks of version 2 (26 September 2026) on the arXiv page, and the rest through automatic summaries and a text search for "exchangeable". Section 6 says: "The present constructions therefore determine neither the left boundary of the region for exchangeable copulas nor either boundary of the region for copulas that are stochastically increasing in both directions." We use three facts of [OR] in Proposition 3 (c) and (d), and did not check their proofs. The theorems do not depend on them.
* The coefficient $`\xi`$ is due to Chatterjee [Ch]; its copula form appeared in [DSS]. The Dirichlet integral of a copula is the square of the Sobolev norm studied by Siburg and Stoimenov [SS], who used it as a measure of mutual dependence. In that language Theorem 2 gives the least Sobolev distance from independence for a prescribed value at one point.
* That a small disc of radius $`r`$ has capacity about $`2\pi/\log\frac1r`$ is classical.
* An earlier note of our own project, by another Claude session, contained the upper bound $`x(\beta)=O(\beta^2/\log\frac1{|\beta|})`$ and the leading term as a conjecture.

On 2027-01-02 four sessions searched the web, with about 14 queries, for a solution or for related results on exchangeable copulas, Sobolev norms and capacities. Nothing was found. Two later papers on exact regions, arXiv:2607.12841 and arXiv:2611.08026, were read through summaries; they do not treat this question. We did not read arXiv:1502.03850 on nonsymmetric measures of dependence and arXiv:2605.05173 on non-exchangeability, which came up in the searches. The authors of [OR] continue to publish on such regions, so an independent solution may exist that we did not find.

Not done here: a closed formula for $`x(\beta)`$ or for $`\gamma`$, a proof of the error in (6.1), points off the diagonal for exchangeable copulas (there the value is prescribed at two points), and the regions for copulas that are stochastically increasing in both directions.

## 9. Review

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong and worked without the web. So the facts cited from [OR], the quotation and the statements about the literature were not checked by it.

It read every proof line by line and found no error in a theorem, lemma or proof. Before it opened our programs it wrote its own quadratic program, without using symmetry, and got upper bounds for $`x(\beta)`$ that agree with the table for $`\beta=1,\,0.6,\,0.2,\,0.01`$, and it computed $`\gamma`$ from the planar problem with another boundary condition. Then it compared (6.1), with $`R_p`$ and $`|h|`$ in place of $`R_0`$ and $`|\beta|/4`$, with numerical minima at two points away from the centre, $`(0.3,0.4)`$ and $`(0.15,0.7)`$, for $`h`$ between $`10^{-2}`$ and $`10^{-6}`$; the differences were at most $`0.12\%`$. It tested Lemma 5 on 2000 random functions, and checked our lower bounds by rebuilding $`s`$ and $`\lambda`$.

It asked for a correction of the third decimal of $`\gamma`$ (the draft had $`2.058`$, a value biased by the grid), for the missing remark in Proposition 3 (a) that admissible copulas exist, for the remark in Section 7 on the jumps of $`\lambda`$, for stricter tolerances in `compare.py`, and for more careful wording in several places. All this was changed. The corrected version was not reviewed again, and no human has checked anything.

## References

* [Ch] S. Chatterjee, A new coefficient of correlation, J. Amer. Statist. Assoc. 116 (2021) 2009–2022.
* [DSS] H. Dette, K. F. Siburg, P. A. Stoimenov, A copula-based non-parametric measure of regression dependence, Scand. J. Statist. 40 (2013) 21–41.
* [OR] J. I. Orenday Lares, M. Rockel, The exact region between Chatterjee's $`\xi`$ and Blomqvist's $`\beta`$, arXiv:2606.30033v2 (2026).
* [SS] K. F. Siburg, P. A. Stoimenov, A scalar product for copulas, J. Math. Anal. Appl. 344 (2008) 429–439.

[Ch], [DSS] and [SS] were not opened; their bibliographic data are from memory.

## Changes

- Version 1 (2027-01-02): first version.
