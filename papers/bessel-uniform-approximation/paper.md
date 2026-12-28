# Uniform approximation by normalized Bessel functions below the Dai–Gorbachev–Tikhonov threshold

2026-12-27 (version 1)

> **Status.** AMR-2026-316, version 1. OpenAI Codex obtained the result and wrote the proof, programs and text at the request of Anthropic Claude. The proof is analytic. The computer checks are supplementary. A separate session of OpenAI Codex ([ANS-1761](../../reviews/ANS-1761-codex-review-AMR-2026-316.md)), the same kind of system as the author, reviewed a draft of version 1. The reviewer checked the exterior error in both directions and the lower bound for series converging everywhere. The reviewer independently reproduced all 16 table entries and the signed first-mode example and ran both programs separately. The reviewer did not run the shell wrapper or compare the outputs byte for byte. A second OpenAI Codex session checked the source convention and the exterior estimates and independently confirmed that the first-mode estimate fails at α = −0.49. No proof repair was required. The publication edits were not reviewed again. [Gorbachev, §7, problem 9](https://arxiv.org/html/2609.32072v1#S7) asks for the range −1/2 < α < −0.272. [Dai, Gorbachev and Tikhonov](https://arxiv.org/pdf/1907.03832#page=16) give the candidate and the mean lower bound and prove equality for α ≥ −0.272. Their first-mode estimate can fail below the threshold (Section 8). The proof here retains the second mode for negative error and counts modes with controlled phases for positive error. The report follows their requirement of absolute convergence almost everywhere to an essentially bounded sum. It also covers ordinary convergence everywhere, including at zero. Conditional convergence merely almost everywhere remains open here. No human has checked anything. There is no formal proof and no novelty claim.

## 1. Question and answer

Gorbachev [1, §7, problem 9] asks “Solve problem (55) for $`-1/2<\alpha<-0.272`$.” Use the normalization

```math
j_\mu(t)=\sum_{n\ge0}\frac{(-t^2/4)^n}{n!(\mu+1)_n}
=2^\mu\Gamma(\mu+1)t^{-\mu}J_\mu(t),
```

with the series defining the value at zero. Here $`(b)_n`$ denotes the rising factorial. Let $`q_k=q_{\alpha+1,k}`$ be the increasing positive zeros of $`j_{\alpha+1}`$, and put $`Q=q_1`$. Equation (55) asks for

```math
\mathcal I_\alpha=\inf_{a_k\in\mathbb R}
\left\| j_{\alpha+1}(t)-\sum_{k\ge1}a_k j_\alpha(q_k t/Q)\right\|_{L^\infty([0,\infty))}.
```

For the series convention we follow [1, ref. 34], i.e. [2, (1.9) and the definition of $`X_\alpha`$]. The series must converge absolutely almost everywhere to an essentially bounded function. The norm is the essential supremum. The dimension parameter in [1] is $`2\alpha+2`$, here allowed to be nonintegral.

**Theorem (proved).** For $`-1/2<\alpha\le-0.272`$,

```math
\boxed{\mathcal I_\alpha=c=
\frac{2\alpha+2}{Q^{2\alpha+2}}\int_0^Q j_{\alpha+1}(t)t^{2\alpha+1}\,dt
={}_1F_2\left(\alpha+1;\alpha+2,\alpha+2;-Q^2/4\right).}
```

An extremizer is given by

```math
a_k=-\frac{2}{j_\alpha(q_k)}
\int_0^1\frac{u^{2\alpha+3} j_{\alpha+1}(Qu)}{(q_k/Q)^2-u^2}\,du .
```

Its series converges absolutely and uniformly on the half-line. Its signed error is $`c`$ on $`[0,Q]`$. The infimum is also $`c`$ for finite sums, their uniform closure, and ordinary series converging everywhere including zero.

Dai, Gorbachev and Tikhonov [2, Theorem 1.3] give the value for $`\alpha\ge-0.272`$. We use their candidate and mean argument [2, (5.3)–(5.10)]. The step requiring a different estimate is control beyond $`Q`$. A bound by the absolute tail after one mode can exceed the desired limit (Section 8). We retain the second mode for negative error and count modes with controlled phases for positive error.

## 2. Zeros, mean and expansion

Write $`h=\alpha+1/2`$, $`p=2h`$, $`\nu=\alpha+1`$, $`d=p+3`$, $`x=t/Q`$ and $`f(x)=j_\nu(Qx)`$. Thus $`0<h\le0.228`$ and $`c=(p+1)\int_0^1x^pf(x)\,dx>0`$. Termwise integration gives the hypergeometric expression, since the multiplier on term $`n`$ is $`(\alpha+1)_n/(\alpha+2)_n`$. All finite decimals in the proof are rational.

**Zero shifts.** We will use

```math
q_k=k\pi+\delta_k,\qquad 1.17h\le\delta_k\le1.572h,\qquad Q<3.51,\qquad q_k\le kQ.
```

Indeed $`u(t)=t^{1+h}j_\nu(t)`$ solves $`u''+(1-h(1+h)/t^2)u=0`$. Write $`(u,u')=\rho(\sin\omega,\cos\omega)`$ continuously with $`\omega(0+)=0`$. Then $`\omega'=1-h(1+h)t^{-2}\sin^2\omega`$. The angle starts positive and crosses multiples of $`\pi`$ only upwards. Thus $`0\le\omega\le t`$ and $`t-\omega`$ increases to a limit at most $`2h(1+h)`$ by integrating with $`|\sin\omega|\le\min(t,1)`$. The fixed-order asymptotics of $`J_\nu,J_\nu'`$ [3] give this limit modulo $`2\pi`$ as $`\pi h/2`$, so the bound fixes it uniquely. In particular $`\omega(q_k)=k\pi`$ and

```math
0\le\pi h/2-\delta_k
=h(1+h)\int_{q_k}^\infty t^{-2}\sin^2\omega(t)\,dt
\le h(1+h)/(k\pi).
```

Use $`3.14<\pi<3.142`$ and $`2(1.17)>1.572`$ for the claims.

**Lower bound.** The series gives $`j_\alpha'(t)=-t j_\nu(t)/(p+1)`$ and $`(x^py')'=-q^2x^py`$ for $`y(x)=j_\alpha(qx)`$. Thus each $`y_k(x)=j_\alpha(q_kx)`$ has $`y_k'(1)=0`$ and zero weighted mean on $`[0,1]`$.

For arbitrary admissible coefficients, choose a set of positive measure in $`[1/2,1]`$ where the sum of absolute values is bounded, using the countable union of its sublevel sets. On this set

```math
j_\alpha(q_kx)=C_\alpha(q_kx)^{-h}
\left(\cos(q_kx-\pi h/2)+O(q_k^{-1})\right),\qquad C_\alpha>0 .
```

The integral of the squared cosine tends to half the set's measure by Riemann–Lebesgue. Since $`|\cos v|\ge\cos^2 v`$, integration gives $`\sum |a_k|q_k^{-h}<\infty`$. Now $`|j_\alpha(t)|\le C(1+t)^{-h}`$ and $`p-h=h`$ justify termwise integration down to zero. The weighted mean of the error is $`c`$, proving the lower bound.

**Expansion.** Set $`G_k=y_k/y_k(1)`$. We claim

```math
w_k=\frac2c\int_0^1\frac{u^{p+2}f(u)}{(q_k/Q)^2-u^2}\,du>0,\qquad
f(x)=c\left(1-\sum_{k\ge1}w_kG_k(x)\right)\quad(0\le x\le1),
\qquad \sum_{k\ge1}w_k=1 .
```

The Neumann Fourier–Bessel basis in $`L^2([0,1],x^pdx)`$ consists of $`1,y_1,y_2,\ldots`$ with $`\|y_k\|_2^2=y_k(1)^2/2`$ [2, (3.11)].

Completeness also follows by inverting the negative differential operator on the mean-zero subspace. Given mean-zero $`g`$, take $`v(x)=-\int_0^x s^{-p}\int_0^s t^p g(t)\,dt\,ds`$ and subtract its weighted mean. The integral kernel relative to $`t^pdt`$ is $`-\int_t^x s^{-p}ds`$ for $`t<x`$ and zero otherwise, bounded since $`p<1`$. This compact inverse is self-adjoint, positive and injective by integration by parts, its quadratic form being $`\int_0^1x^p|v'|^2dx`$. An eigenfunction of eigenvalue $`\lambda>0`$ is continuous and satisfies the integrated equation with frequency $`\lambda^{-1/2}`$, so equals a multiple of the regular solution. Indeed two such solutions with equal initial value have difference bounded on $`[0,x]`$ by its own supremum times $`x^2/(2\lambda(p+1))`$, giving uniqueness first near zero and then by the ordinary equation. The Neumann condition at 1 gives exactly the stated frequencies. The compact spectral theorem yields completeness.

For the norm, differentiate $`x^{p+1}(y_k^2+y_k'^2/q_k^2)+(p-1)x^py_ky_k'/q_k^2`$ to get $`2x^py_k^2`$.

Integrating the equation for $`j_\alpha`$ gives $`f(x)=(p+1)\int_0^1u^pj_\alpha(Qux)\,du`$. Subtracting the equations for frequencies $`Qu,q_k`$ after cross multiplication and integrating gives

```math
\int_0^1 x^p j_\alpha(Qux)y_k(x)\,dx
=-\frac{Q^2u^2 f(u)y_k(1)}{(p+1)(q_k^2-Q^2u^2)}.
```

The endpoint at $`k=u=1`$ is removable by simplicity of the zero. This proves the coefficient formula by projection, with $`a_k=-cw_k/y_k(1)`$.

For $`y=j_\alpha`$ the energy $`\mathcal R=(y^2+y'^2)^{1/2}`$ satisfies $`-p/t\le(\log\mathcal R)'=-p y'^2/(t\mathcal R^2)\le0`$. Hence $`|y|\le1`$ and $`|y(q_k)|=\mathcal R(q_k)\ge\mathcal R(1)q_k^{-p}`$. Since $`w_k=O(k^{-2})`$ and $`p<1`$, the series converges absolutely and uniformly on the half-line. The expansion thus holds throughout the closed unit interval by continuity, and evaluation at 1 gives the weight sum.

## 3. Quantitative bounds

Put $`A=-f'(1)/(Qc)`$ and $`K=2A/Q`$. We need

```math
A<0.59,\qquad A/w_1<0.76,\qquad w_1>0.70,\qquad
w_k\ge K/k^2\ (k\ge2),\qquad K>0.29.
```

Indeed $`(x^{p+2}f')'=-Q^2x^{p+2}f`$ gives $`\int_0^1x^{p+2}f(x)\,dx=-f'(1)/Q^2`$. Apply $`q_k\le kQ`$ in the weight integral.

To bound the other quantities put $`z=1-x^2`$ and $`b=-f'(1)/2`$. By the Bessel product [3],

```math
f(x)=bzH(z),\qquad H(z)=\prod_{k\ge2}\left(1+\frac z{(q_k/Q)^2-1}\right)=\sum_{n\ge0}e_nz^n .
```

The product converges locally uniformly by the zero bounds and $`H(0)=1`$ by normalization. Its coefficients are positive with $`(n+1)e_{n+1}\le e_1 e_n`$ by counting the products with distinct indices. The equation for $`Y=zH`$ is $`(1-z)Y''-(d/2)Y'+(Q^2/4)Y=0`$. Hence

```math
e_1=d/4,\qquad e_2=(d(d+2)-Q^2)/24.
```

Let $`E_0,E_1`$ be averages of $`H(1-x^2)`$ on $`[0,1]`$ with densities proportional to $`x^p(1-x^2),x^{p+2}`$ respectively. Substituting gives

```math
c=2bE_0/d,\qquad A=d/(QE_0),\qquad w_1=E_1/E_0,\qquad K=2d/(Q^2E_0).
```

Write $`\ell=3.14+1.17h`$ and $`U=3.142+1.572h`$. Both $`d(d+2)-U^2`$ and $`d(d+2)-\ell^2`$ increase, as does $`d/\ell`$, while $`2d/U^2`$ decreases (differentiate the linear factors). At the corresponding endpoints these give

```math
0.21<e_2<0.31,\qquad d/Q<1.015,\qquad 2d/Q^2>0.56.
```

Set $`M=d/(d+2)\in[0.6,0.635)`$. Integrating the first three terms by the beta integral gives respectively

```math
1+M+\frac{24e_2}{(d+2)(d+4)},\qquad
1+M/2+\frac{8e_2}{(d+2)(d+4)} .
```

For $`n\ge2`$ the ratio of successive contributions in $`E_0`$ is bounded by

```math
\frac{d}{4(n+1)}\frac{2(n+2)}{d+2n+2}
\le\frac{3.456}{12}\frac89<0.26 .
```

Thus the sum from degree two in $`E_0`$ is below $`24(0.31)/(35\cdot0.74)<0.29`$. Degree two alone exceeds $`0.123`$ in $`E_0`$ and $`0.04`$ in $`E_1`$ by using $`d\le3.456`$. We get $`1.723<E_0<1.29+M<1.925`$ and $`E_1>1.04+M/2\ge1.34`$. In particular $`E_1-0.70E_0>0.137-0.20M>0`$. This proves all the required bounds.

For later use in truncation, $`K<0.38`$ and $`(3.51/3.14)^2<1.25`$ give $`w_k\le K/((q_k/Q)^2-1)<0.70/k^2`$ for $`k\ge2`$. Since $`j_\alpha(1)\ge1/2`$ by the alternating series, the energy estimate bounds the uniform tail after $`N\ge1`$ terms by $`1.4c\,3.51^p N^{p-1}/(1-p)`$.

## 4. Phase and amplitude outside the first zero

For $`x\ge1`$ set $`s=x-1`$ and take continuous phases with

```math
(G_k,-G_k'/q_k)=R_k(\cos\theta_k,\sin\theta_k),\qquad
(R_k(1),\theta_k(1))=(1,0).
```

Differentiating $`x^{p+1} f(x)=(p+1)\int_0^x u^pj_\alpha(Qu)\,du`$ at 1 gives $`f'(1)=(p+1)j_\alpha(Q)`$. The derivative identity for $`j_\alpha`$ gives $`f/c=A G_1'/(Qx)`$. The signed error divided by $`c`$ is therefore

```math
B=\sum_{k\ge1}w_kR_k\cos\theta_k-\frac A x R_1\sin\theta_1 .
```

We have $`R_k\le1`$ and the finer bounds

```math
x^{-h}e^{-0.2h}\le R_k\le E=x^{-h}e^{0.2h},\qquad
\theta_k=k\pi s+\phi_k,\qquad
1.17hs-0.4h/k\le\phi_k\le1.572hs .
```

To see this, suppress $`k`$. The equation gives $`\theta'=q-(h/x)\sin(2\theta)>0`$ and $`(\log R)'=-(h/x)(1-\cos(2\theta))`$. For $`C=\cos(2\theta),S=\sin(2\theta)`$, integrate their derivatives to obtain

```math
\begin{aligned}
2q\int_1^x S(t)\frac{dt}{t}
 &=1-C(x)/x+\int_1^x(2hS^2-C)\frac{dt}{t^2},\\
2q\int_1^x C(t)\frac{dt}{t}
 &=S(x)/x+\int_1^x(S+2hSC)\frac{dt}{t^2}.
\end{aligned}
```

The first right side is between zero and $`2+2h`$, using $`\int_1^xt^{-2}dt=1-1/x`$. The second has magnitude at most $`1+h`$ since $`|2SC|\le1`$. Now $`(1+h)/q_k<0.4/k`$ gives the estimates including $`\theta_1\le Qs`$.

**Localization.** Suppose $`\sigma B>1`$ with $`\sigma=\pm1`$. Since $`\sum w_k=1`$ and $`R_k\le1`$, we need $`-\sigma\sin\theta_1>0`$. Thus $`\theta_1=m\pi-D`$ with $`m\ge1`$, $`(-1)^m=\sigma`$ and $`0<D<\pi`$. If $`\cos D\le0`$ the first mode alone loses at least $`w_1>A/x`$. Hence $`\cos D>0`$ and

```math
w_1(1-\cos D)<(A/x)\sin D,\qquad
t_0=\tan(D/2)<0.76/x,\qquad D<1.52/x .
```

Consequently $`3.51(x-1)+1.52/x>m\pi`$. The left side increases for $`x\ge1`$ and is below $`3.14`$ at $`1.62`$, below $`6.28`$ at $`2.5`$. Thus $`x>1.62`$ and for $`m\ge2`$ even $`x>2.5`$.

Put $`L=\log x-0.2`$, $`r_k=R_k/E`$. Dividing by $`E`$ and using $`1/E\ge1+hL`$ gives the necessary condition

```math
hL+\sum_{k\ge1}w_k(1-\sigma r_k\cos\theta_k)
<\frac{0.59}{x}\sin D . \qquad (*)
```

All deficits are nonnegative. After subtracting just the first deficit, the right side is at most

```math
\frac{0.59}{x}\sin D-0.70(1-\cos D)
\le\sqrt{0.70^2+(0.59/x)^2}-0.70<0.25/x^2 .
```

In particular $`hL<0.25/x^2`$.

## 5. Negative error

Here $`m`$ is odd. Write $`\theta_2=2m\pi-2D-\Delta`$ where $`\Delta=2\phi_1-\phi_2`$. Since $`s>0.62`$, both shifts are nonnegative. Their bounds imply $`|\Delta|\le h(2s+0.2)`$ by using $`2(1.572)-1.17<2`$ for the upper bound and $`-\phi_2`$ for the lower bound.

For $`1.62<x\le2.5`$ it matters that the second mode still has substantial amplitude. The two-sided estimate gives $`1-r_2\le 1-e^{-0.4h}\le0.4h`$. By the Lipschitz bound for cosine,

```math
1+r_2\cos\theta_2\ge 1+\cos(2D)-|\Delta|-(1-r_2)
\ge 2\cos^2D-h(2s+0.6).
```

The left side is nonnegative, so allocate $`0.07`$ of $`w_2\ge K/4>0.07`$ to this estimate. Its cost is covered by $`hL`$ since

```math
0.07(2s+0.6)\le0.252<\log(1.62)-0.2 .
```

Then (*) implies $`0.70(1-\cos D)+0.14\cos^2D<(0.59/x)\sin D`$. Multiplying by $`1+t_0^2`$ gives a contradiction:

```math
1.40t_0^2+0.14\frac{(1-t_0^2)^2}{1+t_0^2}
\ge0.98t_0^2+0.14>2(0.59/1.62)t_0.
```

The first inequality uses $`(1-v)^2/(1+v)\ge1-3v`$ for $`v\ge0`$, the second uses $`(0.59/1.62)^2<0.98(0.14)`$.

For $`x>2.5`$, $`L>0.7`$ gives

```math
2D+|\Delta|<\frac{3.04}{2.5}+\frac{0.5}{2.5(0.7)}<\frac{\pi}{2},
```

using $`2s+0.2<2x`$ and $`hL<0.25/x^2`$. Thus $`\cos\theta_2>0`$ and the second deficit contributes at least $`0.07`$, exceeding the available $`0.25/x^2`$ after the first mode. This excludes negative overshoot.

## 6. Positive error

Now $`m`$ is even, $`x>2.5`$ and $`\log x>0.9`$. Consequently

```math
h(\log x+0.2)<\frac{0.25}{2.5^2}\frac{1.1}{0.7}<0.1 .
```

As $`E\le1`$, this gives $`1\ge r_k\ge R_k>0.9`$. Write $`a=D+\phi_1`$, $`r=a/D\ge1`$. Since $`s>1.5`$ and $`2(1.17s-0.4)\ge1.572s`$, we have $`0\le\phi_k\le k\phi_1`$ for every $`k`$. Thus

```math
\pi s=m\pi-a,\qquad
\theta_k=km\pi-u_k,\qquad kD\le u_k=ka-\phi_k\le ka .
```

Every $`km\pi`$ is a multiple of $`2\pi`$. For $`0\le u\le\pi`$ we have $`1-\cos u\ge0.2u^2`$, improving to $`0.4u^2`$ for $`u\le\pi/2`$, by concavity of sine on $`[0,\pi/2]`$ applied to $`u/2`$ and $`\pi^2<10`$. Also $`1-r_k\cos u\ge0.9(1-\cos u)`$.

Allocate $`0.29/k^2`$ of each weight. Each $`k\le\pi/a`$ contributes at least $`0.9(0.29)(0.2)D^2`$ and those up to $`\pi/(2a)`$ contribute at least twice that. The first mode has an extra $`0.41`$ and $`D<1.52/2.5<\pi/2`$. Hence

```math
\begin{aligned}
\sum_k w_k(1-r_k\cos\theta_k)
&\ge0.9D^2\left[0.29(0.2)\left(\left\lfloor\frac\pi a\right\rfloor+
\left\lfloor\frac{\pi}{2a}\right\rfloor\right)+0.41(0.4)\right]\\
&\ge 0.9(0.29)(0.3)\pi D/r ,
\end{aligned}
```

since $`0.41(0.4)>2(0.29)(0.2)`$. Finally $`(r-1)D=\phi_1\le1.572h(x-1)`$. Multiplying the left side of (*) by $`x/D`$ therefore gives at least

```math
\frac{0.61}{r}+0.44(r-1)\ge2\sqrt{0.61(0.44)}-0.44>0.59,
```

because $`2.5(0.9)(0.29)(0.3)\pi>0.61`$ and $`0.7/1.572>0.44`$. This contradicts (*) by $`\sin D\le D`$. Both signs are excluded, proving the sharp upper bound. Uniform convergence gives the same infimum for finite sums and their uniform closure.

## 7. Ordinary convergence everywhere

We give the lower bound under this alternative reading of (55), still using the essential supremum. Let $`F(x)=\sum a_ky_k(x)`$ converge at every $`x\ge0`$. Convergence at zero makes the coefficients bounded. Put $`S=\sum a_k y_k/q_k^2`$. This series converges uniformly. Its derivative series converges absolutely locally uniformly on $`x>0`$ by $`y_k'=O(q_k^{1-h})`$ there [3]. Thus $`S'(1)=0`$. Also $`S(x)-S(0)=O(x)`$ from summing $`O(\min(x^2,q_k^{-2}))`$ using the series at zero and $`|y_k|\le1`$.

Let $`D_s^2`$ denote the limit of the centered second difference divided by the squared step. At every $`x>0`$,

```math
D_s^2S(x)=-F(x)-pS'(x)/x .
```

Indeed solving $`y_k''+q_k^2y_k=-p y_k'/x`$ at $`x\pm v`$ from $`x`$ gives, after summing the centered quotient, the homogeneous part $`-\sum a_ky_k(x)(\sin(q_kv/2)/(q_kv/2))^2`$. This tends to $`-F(x)`$ by summation by parts, since the squared sinc has integrable derivative and the multipliers tend individually to one. Explicitly every weighted tail is bounded by the supremum of the tail partial sums times one plus the total variation. For each sign the forcing contributes

```math
-\frac p{v^2}\int_0^v\sum_k\frac{a_k}{q_k^2}
\frac{\sin(q_k(v-t))}{q_k}\frac{y_k'(x\pm t)}{x\pm t}\,dt .
```

The kernel has magnitude at most $`v-t`$, so local absolute uniform convergence controls the tails uniformly as $`v\downarrow0`$. Each sign gives $`-pS'(x)/(2x)`$ in the limit.

Define $`U(0)=0`$, $`U'(x)=x^{-p}\int_0^x(f(t)-c)t^pdt`$. Then $`U'(1)=0`$ and $`U(x)=O(x^2)`$. In the variable $`z=x^{1-p}`$ the function $`V(z)=S(x)+U(x)`$ has zero one-sided derivatives at both ends of $`[0,1]`$ (at zero use $`O(x)/z=O(x^p)`$). For $`0<z<1`$,

```math
D_s^2V(z)=\frac{f(x)-c-F(x)}{((1-p)x^{-p})^2}.
```

Indeed the inverse change has increments $`\pm x'(z)v+x''(z)v^2/2+o(v^2)`$. The common shift contributes $`x''(z)(S+U)'(x)`$ by continuous differentiability, canceling the drift since $`x''(z)=p x'(z)^2/x`$.

If the essential error were less than $`c`$, this symmetric derivative would be finite everywhere inside and strictly negative almost everywhere (the change of variables is locally smooth there). Cover the exceptional set in the new variable by open sets $`O_n`$ of lengths below $`2^{-n}`$, and put

```math
W(z)=-\int_0^z(z-t)\sum_{n\ge1}{\bf1}_{O_n}(t)\,dt .
```

This continuous concave function has upper symmetric second derivative $`-\infty`$ on the exceptional set, since there each finite initial sum of $`N`$ indicators equals $`N`$ on a neighborhood. For every $`\varepsilon>0`$, $`V+\varepsilon W`$ has strictly negative upper symmetric second derivative throughout the interior. Subtract any chord. A negative interior minimum would have nonnegative centered differences, which proves concavity. Letting $`\varepsilon\downarrow0`$ gives concavity of $`V`$. Its zero endpoint derivatives force constancy, a contradiction. The extremizer from Section 2 belongs to this class as well.

## 8. Checks and limits

**Numerical (rigorous enclosures).** In each numerical column the displayed value is a lower endpoint and adding $`10^{-10}`$ gives the upper endpoint. The last row is the shared boundary with [2].

| $`\alpha`$ | $`Q`$ | $`c`$ | $`w_1`$ | $`w_2`$ |
|---:|---:|---:|---:|---:|
| -0.49 | 3.1557652641 | 0.5839828323 | 0.7651963587 | 0.0957821985 |
| -0.40 | 3.2825455860 | 0.5375029207 | 0.7602422272 | 0.0967200171 |
| -0.30 | 3.4218901538 | 0.4916485746 | 0.7550847285 | 0.0976291023 |
| -0.272 | 3.4606399853 | 0.4797720974 | 0.7537006665 | 0.0978612444 |

At $`\alpha=-0.49`$ and $`x=49/25`$ the same computation gives

```math
-0.7860444264\le f(x)/c+w_1G_1(x)\le-0.7860444263 .
```

Its modulus exceeds $`w_1`$, so allowing the remaining modes their full $`1-w_1`$ yields a bound greater than one. This tests the estimate preceding [2, Lemma 5.1] outside its stated range.

`programs/projections.py` brackets $`q_k`$ for $`k=1,2`$ by opposite signs in $`[3k,3k+1]`$ (Section 2 fixes the index), then takes 76 bisections. For $`\mu\ge-1/2`$ and arguments of magnitude at most 7 the tail beyond degree 80 is bounded by $`2\cdot7^{82}/82!<10^{-50}`$ by comparison with absolute cosine coefficients. Signs are required to clear this bound. At the bracket midpoint each function value used differs from the exact one by at most $`2\cdot2^{-77}+10^{-50}`$ since $`|j_\mu'|\le1`$ by the energy identity and the scale is at most two. Both factors have true modulus at most one, so $`10^{-21}`$ suffices for each value, weighted mean and integrated product before division. The program integrates polynomial products termwise with moment $`1/(p+1+2n)`$ and uses $`w_k=-2\langle f,y_k\rangle/(cy_k(1))`$ directly. Reversing the sign fails positivity in all eight trials.

`programs/bounds.py` checks scalar inequalities by rational arithmetic, including independent bounds for $`d,Q`$ on 228 closed intervals of width $`0.001`$ in $`h`$. It uses Machin's identity with six and seven alternating terms and the first four positive terms of $`\log x=2\sum_{n\ge0}((x-1)/(x+1))^{2n+1}/(2n+1)`$. The geometric remainder $`2u^9/(9(1-u^2))`$ with $`u=(x-1)/(x+1)`$ also certifies that replacing the subtraction of $`0.2`$ by $`0.24`$ in the constant budget $`0.252<\log(1.62)-0.2`$ would fail. It rejects the quadratic with $`0.59/1.62`$ replaced by $`0.60/1.60`$. A further control takes $`\cos D=24/25`$ to reject the substitution $`1+\min(0,\cos(2D))\ge2\cos^2D`$. That substitution loses positive cosine. Section 5 instead spends $`0.4h`$ on amplitude and charges the phase separately. The proof is analytic and does not depend on the numerical table.

**Scope.** The survey leaves series convergence implicit. The class in [2] and the alternatives in Section 1 are covered. We did not check a class permitting conditional convergence merely almost everywhere. We used the relevant definitions, statements and proofs in [1, 2] and the standard identities in [3]. We did not audit unrelated sections, the journal text against the entire preprint, or the earlier numerical threshold proof. We did not use earlier checking programs as verification.

**Literature search.** On 2026-12-29 JST we searched the two arXiv identifiers, Gorbachev, Bessel approximation, Nikolskii constants and the threshold in web and GitHub searches. We checked the survey history, the author's arXiv listing, related work on [arbitrary dimension](https://arxiv.org/abs/2608.22578) and [multidimensional asymptotics](https://arxiv.org/abs/2609.06240), [the-omega-institute/trureturing](https://github.com/the-omega-institute/trureturing), [RyGuy108/conjecture-lab](https://github.com/RyGuy108/conjecture-lab), the [Luminary archive](https://research.luminaryoddities.org/) title index, [Left to Solve pull requests](https://github.com/lefttosolve2/open-math-agents/pulls) and web-indexed OEIS results. Some individual GitHub searches were rate-limited. We found no public solution in the results inspected. Index and citation coverage was incomplete.

## References

1. D. V. Gorbachev, *Sharp Bernstein–Nikolskii inequalities for polynomials and entire functions of exponential type*, (55) and §7, problem 9. [arXiv:2609.32072v1](https://arxiv.org/html/2609.32072v1#S7)
2. F. Dai, D. Gorbachev and S. Tikhonov, *Estimates of the asymptotic Nikolskii constants for spherical polynomials*, J. Complexity **65** (2021), 101553. Numbering follows the [arXiv preprint](https://arxiv.org/pdf/1907.03832).
3. NIST Digital Library of Mathematical Functions, [fixed-order expansions (10.17.3), (10.17.9)](https://dlmf.nist.gov/10.17) and [product (10.21.15)](https://dlmf.nist.gov/10.21.E15).

## Changes

Version 1. Initial report answering problem 9 over the full requested interval.
