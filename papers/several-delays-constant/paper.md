# The best constant in an integral stability test for linear equations with several delays

2027-01-02 (version 1)

> **Status.** AMR-2027-017, version 1. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session ([CLA-018](../../reviews/CLA-018-claude-review-AMR-2027-017.md), a summary; Section 9); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** Berezansky, Braverman and Domoshnitsky [BBD, Section 6, Problem 2] ask whether $`\limsup_{t\to\infty}\sum_{j=1}^n\int_{h_j(t)}^ta_j(s)\,ds\le M<1`$ implies uniform exponential stability of $`x'(t)+\sum_ja_j(t)x(h_j(t))=0`$ with $`a_j\ge0`$, and if not, what the best constant is. For $`n=1`$ the constant $`3/2`$ is classical. We show that the answer is negative for every $`n\ge2`$ and determine the best constant for every $`n`$: it is about $`0.74833`$ for $`n=2`$, about $`0.48448`$ for $`n=3`$, and $`1/(n-1)`$ for $`n\ge4`$. So no positive constant works for all $`n`$. We found no earlier solution. Section 8 says what was searched and what could not be read.
>
> **What rests on what.** All theorems are proved in the text by hand; the only computation in the results is the numerical value of two constants. The programs of Section 7 are checks. Nothing here was formalized in a proof assistant.

## Abstract

Let $`a_j\ge0`$ and $`h_j(t)\le t`$, and consider $`x'(t)+\sum_{j=1}^na_j(t)x(h_j(t))=0`$ under the condition $`\limsup_{t\to\infty}\sum_j\int_{h_j(t)}^ta_j(s)\,ds\le M`$. We determine the best constant $`c_n`$ in this stability test, under the usual assumptions that the delays and coefficients are bounded and that the integral of $`\sum a_j`$ over intervals of some fixed length is bounded below. Let $`y`$ solve $`y'(u)=-y(u-M)`$ for $`u>0`$ with $`y=1`$ on $`[-M,0]`$, and let $`-\kappa(M)`$ be the value of $`y`$ at distance $`M`$ after its first zero, with $`\kappa(M)=0`$ if there is no zero, that is, if $`M\le1/e`$. Then $`c_n`$ is the root of $`(n-1)M+\kappa(M)=1`$. This gives $`c_1=3/2`$, $`c_2=0.74833\ldots`$, $`c_3=0.48448\ldots`$ and $`c_n=1/(n-1)`$ for $`n\ge4`$. It answers a question of Berezansky, Braverman and Domoshnitsky, who asked whether every $`M<1`$ is enough. The same constants are best if the sum of the $`n`$ integrals is replaced by their maximum, and if only continuous $`a_j`$ and $`h_j`$ are allowed. If the $`j`$-th integral is bounded by its own number $`M_j`$, the sharp condition is, up to the boundary case of equality, $`\sum_jM_j-\mu+\kappa(\mu)<1`$ with $`\mu=\min_jM_j`$. In particular $`\sum_j\limsup_{t\to\infty}\int_{h_j(t)}^ta_j(s)\,ds\le1`$ is sufficient for every $`n`$.

## 1. Results

**The equation.** We study
```math
x'(t)+\sum_{j=1}^na_j(t)\,x(h_j(t))=0,\qquad t\ge t_0\ge0,\qquad\text{(1)}
```
where $`a_j:[0,\infty)\to[0,\infty)`$ is measurable and locally integrable, $`h_j`$ is measurable, $`h_j(t)\le t`$ and $`h_j(t)\to\infty`$ for $`t\to\infty`$. The initial condition is $`x(t)=\psi(t)`$ for $`t\le t_0`$ with a bounded Borel function $`\psi`$. We put $`a_j=0`$ on $`(-\infty,0)`$. A solution is continuous on $`[t_0,\infty)`$, locally absolutely continuous, and satisfies (1) almost everywhere; it exists and is unique. Equation (1) is *uniformly exponentially stable* (UES) if there are $`C,\nu>0`$, independent of $`t_0`$ and $`\psi`$, with $`|x(t)|\le Ce^{-\nu(t-t_0)}\sup_{s\le t_0}|\psi(s)|`$ for $`t\ge t_0`$.

We call
```math
w_j(t)=\int_{h_j(t)}^ta_j(s)\,ds
```
the *window* of term $`j`$ at time $`t`$. Some results use the following condition.

(B) There is $`\tau`$ with $`t-h_j(t)\le\tau`$ for all $`j,t`$; the $`a_j`$ are essentially bounded; and there are $`T_0,\alpha_0>0`$ with $`\int_t^{t+T_0}\sum_ja_j\ge\alpha_0`$ for all $`t\ge0`$. We may enlarge $`\tau`$, so we always take $`\tau>0`$.

**The function $`\kappa`$.** For $`M\ge0`$ let $`y=y_M`$ be the solution of
```math
y'(u)=-y(u-M)\quad(u>0),\qquad y(u)=1\quad(u\le0).
```
Explicitly, $`y_M(u)=1+\sum_{k\ge1,\ (k-1)M<u}(-1)^k(u-(k-1)M)^k/k!`$ for $`u\ge0`$. Let $`U=U(M)\in(0,\infty]`$ be its first zero ($`\infty`$ if there is none), and
```math
\kappa(M)=\int_{U-M}^Uy(u)\,du=-y(U+M)\quad\text{if }U<\infty,\qquad\kappa(M)=0\quad\text{if }U=\infty .
```
By Lemma 5 below, $`U(M)=\infty`$ if and only if $`M\le1/e`$, and $`\kappa`$ is continuous and nondecreasing. So for every $`n\ge1`$ the equation
```math
(n-1)M+\kappa(M)=1\qquad\text{(2)}
```
has exactly one solution $`M=c_n`$: the left side is $`0`$ for $`M=0`$, continuous, unbounded, and by Lemma 5 (d) it is strictly increasing wherever it is positive.

**Theorem 1 (the best constant).** Let $`n\ge1`$.

(a) If $`\limsup_{t\to\infty}\sum_jw_j(t)<c_n`$ and $`\int_0^\infty\sum_ja_j=\infty`$, then every solution of (1) tends to $`0`$. If also (B) holds, then (1) is UES. It is even enough that $`\limsup_{t\to\infty}w_j(t)<c_n`$ for each $`j`$.

(b) If $`n\le3`$ and $`M\ge c_n`$, or if $`n\ge4`$ and $`M>c_n`$, there is an equation (1) with $`n`$ terms that satisfies (B), has periodic coefficients and $`\sum_jw_j(t)\le M`$ for all $`t`$, and has a solution that does not tend to $`0`$. The $`a_j`$ and $`h_j`$ can be chosen continuous.

(c) If $`n\ge4`$, $`\limsup_{t\to\infty}\sum_jw_j(t)\le c_n`$ and (B) holds, then (1) is UES.

**Corollary 2 (values).**

| $`n`$ | $`c_n`$ |
|---|---|
| 1 | $`3/2`$ |
| 2 | $`(1+s^2)/2=0.748329995736\ldots`$, where $`s=0.704741\ldots`$ is the root in $`(0,1)`$ of $`3s^4-8s^3-18s^2+11=0`$ |
| 3 | $`0.484482856222\ldots`$ |
| $`\ge4`$ | $`1/(n-1)`$ |

So the answer to the first question of [BBD, Section 6, Problem 2] is "no" for every $`n\ge2`$, and the answer to the second is $`c_n`$. Every $`M<c_n`$ is sufficient; $`M=c_n`$ is sufficient for $`n\ge4`$ under (B), and not for $`n\le3`$. For $`n\ge3`$ already a very simple example shows that $`M<1`$ is not enough: starting at $`x(0)=1`$, switch on $`a_1=1`$, then $`a_2=1`$, and so on up to $`a_n=1`$, one after the other, each for a time $`M`$ and each with $`h_j=0`$. Then every window is at most $`M`$, only one of them is not zero at any time, and $`x`$ ends at $`1-nM`$, which is less than $`-1`$ for $`M>2/n`$. Now repeat this from the time reached, with $`h_j`$ equal to the beginning of the cycle, and so on. The best constant is smaller, about $`1/n`$.

Theorem 1 is a special case of a result with separate bounds for the windows. For $`M_1,\dots,M_n\ge0`$ let
```math
S=\sum_{j=1}^nM_j,\qquad\mu=\min_jM_j,\qquad\Phi(M_1,\dots,M_n)=S-\mu+\kappa(\mu).
```

**Theorem 3 (separate windows).** (a) Let $`\limsup_{t\to\infty}w_j(t)\le M_j`$ for all $`j`$ and $`\Phi(M_1,\dots,M_n)<1`$. If $`\int_0^\infty\sum_ja_j=\infty`$, then every solution of (1) tends to $`0`$. If (B) holds, then (1) is UES.

(b) If $`\Phi(M_1,\dots,M_n)>1`$, or if $`\Phi=1`$ and $`\mu>1/e`$, there is an equation (1) with continuous periodic $`a_j`$ and $`t-h_j(t)`$ that satisfies (B) and $`w_j(t)\le M_j`$ for all $`j`$ and $`t`$, for which at every time at most one window is different from $`0`$, and which has a solution that does not tend to $`0`$.

(c) If $`\limsup_{t\to\infty}w_j(t)\le M_j`$ for all $`j`$, $`S-\mu\le1`$, $`\mu<1/e`$ and (B) holds, then (1) is UES.

*Theorem 3 implies Theorem 1.* In (a) let $`M<c_n`$ be larger than all $`\limsup w_j`$, and take $`M_j=M`$; then $`\Phi=(n-1)M+\kappa(M)<1`$. In (b) take $`M_j=M`$; then $`\Phi\ge1`$, with $`\Phi>1`$ if $`M>c_n`$, and $`\sum_jw_j\le M`$ since only one window is not zero. For $`n\le3`$ we have $`c_n>1/e`$ by Section 6. In (c) take $`M_j=c_n=1/(n-1)\le1/3<1/e`$. ∎

**Remark 4.** (i) *A term without delay.* Add a term without delay to (1), that is, consider $`x'(t)+a_0(t)x(t)+\sum_{j=1}^na_j(t)x(h_j(t))=0`$ with $`a_0\ge0`$. This is an equation with $`n+1`$ terms, $`w_0=0`$ and $`\mu=0`$. So the sharp condition for the windows of the $`n`$ delayed terms is $`\sum_jM_j\le1`$ under (B), and the constant in the test for $`\limsup\sum_jw_j`$ or for $`\limsup\max_jw_j`$ is $`1/n`$. That a term without delay and with a nonnegative coefficient can destroy stability is known [BB2].

(ii) *Comparison.* Since $`y_\mu\le1`$, we have $`\kappa(\mu)\le\mu`$ and $`\Phi\le S`$. So Theorem 3 contains a test with the constant $`1`$ for every $`n`$: under (B), $`\sum_j\limsup_{t\to\infty}w_j(t)\le1`$ implies UES (Corollary 10). This is an integral form of Krisztin's condition $`\sum_ja_j\tau_j<1`$, quoted in [BBD, Theorem 2.2], where $`a_j`$ and $`\tau_j`$ are upper bounds of the coefficients and the delays, and where, according to [BBD], the constant $`1`$ is best possible for several delays. The question of [BBD] has the upper limit outside the sum. Then the terms can have their large windows at different times, and this is what makes the constant smaller. If all windows are measured with the total coefficient and the earliest time, that is, if $`\limsup\int_{\min_jh_j(t)}^t\sum_ia_i(s)\,ds<3/2`$, then the constant $`3/2`$ does not depend on $`n`$ (So, Yu and Chen, as quoted in [BBD, Theorem 2.3]).

(iii) For $`n\ge4`$ the bound on the delays in (B) cannot be dropped in Theorem 1 (c), even if one only wants that all solutions tend to $`0`$; see the end of Section 5.

**Idea.** Look at a solution that goes down from a maximum $`1`$ to a negative minimum. Term $`j`$ can push $`x`$ down at the rate $`a_j`$ times an old positive value of $`x`$, and the age of this value, measured by its own coefficient, is at most $`M_j`$. After the zero of $`x`$, each term can push at most by $`M_j`$ in total. If a term was not used before the zero, it has the full amount $`M_j\cdot1`$. So the best strategy is to use one single term to bring $`x`$ down to zero, the one with the smallest window, and then all others one after the other. The single term alone gives the function $`y_\mu`$. The proof that nothing is better rests on a comparison with $`y_\mu`$ at equal levels of $`x`$, not at equal times.

## 2. The comparison function

**Lemma 5.** (a) $`y_M`$ is strictly decreasing on $`[0,U+M)`$, where $`U+M=\infty`$ if $`U=\infty`$. If $`U=\infty`$, then $`e^{-eu}\le y_M(u)\le e^{-u}`$ for $`u\ge0`$.

(b) $`U(M)=\infty`$ if and only if $`M\le1/e`$.

(c) $`\int_0^Uy_M(u)\,du=1-M+\kappa(M)`$.

(d) $`\kappa`$ is continuous and nondecreasing, and it is strictly increasing on $`[1/e,\infty)`$ with $`\kappa(1/e)=0`$.

*Proof.* (a) For $`0<u<U+M`$ we have $`y(u-M)>0`$, so $`y'(u)<0`$. Let $`U=\infty`$. Then $`y'(u)=-y(u-M)\le-y(u)`$, which gives the upper bound. The lower bound is shown in (b) for $`M\le1/e`$, and by (b) there is no other case.

(b) The case $`M=0`$ is clear. Let $`0<M\le1/e`$. We claim $`y(u-M)<e\,y(u)`$ and $`y(u)>0`$ for all $`u\ge0`$. Otherwise let $`u_0`$ be the smallest $`u\ge0`$ for which this fails. Then $`u_0>0`$, and $`y>0`$ on $`[0,u_0)`$. On this interval $`(\log y)'=-y(u-M)/y(u)>-e`$, and $`(\log y)'=0`$ for $`u<0`$. So $`y(u_0)>0`$ and $`\log y(u_0-M)-\log y(u_0)<eM\le1`$, a contradiction. So $`U=\infty`$, and $`(\log y)'\ge-e`$ gives $`y(u)\ge e^{-eu}`$.

Now let $`M>1/e`$ and suppose $`U=\infty`$. Let $`r(u)=y(u-M)/y(u)\ge1`$. Since $`y`$ is nonincreasing, integration over intervals of length $`M/2`$ gives $`y(u)\ge\frac M2y(u-\frac M2)`$ and $`y(u-\frac M2)\ge\frac M2y(u-M)`$ for $`u\ge M/2`$, so $`r(u)\le4/M^2`$ for these $`u`$. So $`r_0=\liminf_{u\to\infty}r(u)`$ is finite. From $`-(\log y)'=r`$ we get $`r(u)=\exp\int_{u-M}^ur`$ for $`u\ge M`$, hence $`r_0\ge e^{Mr_0}\ge eMr_0>r_0`$, a contradiction.

(c) Integrating $`y'(u)=-y(u-M)`$ over $`(0,U)`$ gives $`1=\int_{-M}^{U-M}y`$ if $`U<\infty`$, and the integral over $`(-M,0)`$ is $`M`$; so $`1=M+\int_0^Uy-\int_{U-M}^Uy`$. If $`U=\infty`$, then $`y\to0`$ by (a), and $`1=\int_{-M}^\infty y=M+\int_0^\infty y`$.

(d) Let $`M>0`$. For $`\xi\in(0,1]`$ let $`u_M(\xi)\in[0,U)`$ be the point with $`y_M(u_M(\xi))=\xi`$, and let
```math
v_M(\xi)=y_M(u_M(\xi)-M)\in(0,1]\qquad\text{(3)}
```
be the value of $`y_M`$ at mass $`M`$ before it reaches the level $`\xi`$. Then $`v_M`$ is continuous and nondecreasing, $`u_M`$ is $`C^1`$ with $`u_M'(\xi)=-1/v_M(\xi)`$, and $`v_M(\xi)=1`$ exactly for $`\xi\ge1-M`$.

Let $`0<M<M'`$. *Claim:* $`v_M\le v_{M'}`$ on $`(0,1]`$. This holds on $`[1-M',1]\cap(0,1]`$, where $`v_{M'}=1`$. If the claim is false, let $`\xi_0>0`$ be the infimum of all $`\xi`$ such that $`v_M\le v_{M'}`$ on $`[\xi,1]`$. Then $`v_M(\xi_0)=v_{M'}(\xi_0)=:z`$ by continuity, and $`\xi_0\le1-M'`$. So $`u_{M'}(\xi_0)\ge M'`$ and $`u_M(\xi_0)\ge u_{M'}(\xi_0)\ge M'>M`$, because $`u_M(\xi)=\int_\xi^1d\eta/v_M(\eta)`$. Hence $`\int_{\xi_0}^zd\eta/v_{M'}=M'`$ and $`\int_{\xi_0}^zd\eta/v_M=M`$ by (3), since $`y_M`$ and $`y_{M'}`$ are strictly decreasing on $`[0,U)`$. But the second integral is at least the first one. This is a contradiction.

Now let $`1/e<M<M'`$. Since $`U<\infty`$ for both, $`v_M(0+)=y_M(U-M)>0`$. For $`0\le s\le U(M)`$ let $`Z_M(s)=y_M(U(M)-s)`$; so $`\int_0^{Z_M(s)}d\eta/v_M(\eta)=s`$, and $`Z_M(s)=1`$ for $`s\ge U(M)`$. By the claim $`Z_M(s)\le Z_{M'}(s)`$ for all $`s\ge0`$. Therefore $`\kappa(M)=\int_0^MZ_M(s)\,ds<\int_0^{M'}Z_{M'}(s)\,ds=\kappa(M')`$. Since $`\kappa=0`$ on $`[0,1/e]`$ and $`\kappa>0`$ afterwards, $`\kappa`$ is nondecreasing.

*Continuity.* $`y_M(u)`$ is continuous in $`(M,u)`$ for $`M>0`$, by the explicit formula. For $`M>1/e`$ the zero $`U(M)`$ is simple, since $`y'(U)=-y(U-M)<0`$, and $`y>0`$ on $`[0,U)`$; so $`U`$ and $`\kappa`$ are continuous on $`(1/e,\infty)`$. Finally let $`M\downarrow1/e`$. Since $`y_{1/e}>0`$, $`U(M)\to\infty`$. On $`[0,U)`$ we have $`y'\le-y`$, so $`y(u)\le e^{-u}`$, and, as soon as $`U(M)\ge M`$, $`\kappa(M)\le My_M(U(M)-M)\le Me^{M-U(M)}\to0`$. ∎

For $`M=0`$ we put $`v_0(\xi)=\xi`$ and $`u_0(\xi)=-\log\xi`$; we will not need this case.

## 3. The main inequality

**Lemma 6.** Let $`M_1,\dots,M_n>0`$, $`S=\sum M_j`$ and $`\mu=\min M_j`$. Let $`s_0<s_1\le\alpha<\beta`$, and let $`x`$ be a solution of (1) on $`[s_0,\beta]`$ such that

* $`w_j(t)\le M_j`$ for almost all $`t\in[s_1,\beta]`$ and all $`j`$,
* $`h_j(t)\ge s_0`$ for almost all $`t\in[s_1,\alpha]`$, and $`h_j(t)\ge s_1`$ for almost all $`t\in[\alpha,\beta]`$,
* $`x(\alpha)=0`$, $`x<0`$ on $`(\alpha,\beta]`$, and $`x\le1`$ on $`[s_0,\alpha]`$.

Let $`\ell=\max_{[s_1,\alpha]}x\in[0,1]`$. If $`\ell=0`$, then $`\beta`$ cannot exist. If $`\ell>0`$, let $`t_e\in[s_1,\alpha)`$ with $`x(t_e)=\ell`$, $`N=\int_{t_e}^\alpha\sum_ja_j`$, $`u=u_\mu`$ and $`y=y_\mu`$. Then
```math
-x(\beta)\le\ell S-\ell^2+J,\qquad J=\int_{u(\ell)}^{\min(U(\mu),\,u(\ell)+N)}y(s)\,ds .\qquad\text{(4)}
```

*Proof.* We write $`z^+=\max(z,0)`$.

*Step 1: after $`\alpha`$.* For almost all $`t\in[\alpha,\beta]`$ we have $`x(h_j(t))\le0`$ or $`h_j(t)\in[s_1,\alpha)`$. Let
```math
Z_j(s)=\sup\left\{x^+(r):\ r\in[s_1,\alpha],\ \int_r^\alpha a_j\le s\right\}\qquad(s\ge0).
```
If $`h_j(t)\in[s_1,\alpha)`$ and $`m=\int_\alpha^ta_j`$, then $`\int_{h_j(t)}^\alpha a_j\le M_j-m`$, so $`m\le M_j`$ and $`x^+(h_j(t))\le Z_j(M_j-m)`$. Integration of (1) from $`\alpha`$ to $`\beta`$ and the substitution $`m=\int_\alpha^ta_j`$ give
```math
-x(\beta)\le\sum_j\int_0^{M_j}Z_j(s)\,ds.\qquad\text{(5)}
```
In particular $`-x(\beta)\le\ell S`$, so $`\ell>0`$.

*Step 2: reduced coefficients.* For $`r\in[t_e,\alpha]`$ let $`X(r)=\max_{[r,\alpha]}x`$. This is a nonincreasing, absolutely continuous function with $`X(t_e)=\ell`$, $`X(\alpha)=0`$ and $`X\ge x^+`$. For almost all $`r`$ we have $`X'(r)=0`$, or $`X(r)=x(r)`$ and $`X'(r)=x'(r)`$. With $`p_j(r)=x^+(h_j(r))`$, which is at most 1, we get from (1)
```math
0\le-X'(r)\le\sum_ja_j(r)p_j(r)\qquad\text{for almost all }r\in[t_e,\alpha].
```
So there is a measurable function $`\theta`$ with values in $`[0,1]`$ such that $`-X'=\theta\sum_ja_jp_j`$; we take $`\theta=0`$ where the sum is $`0`$. Let $`\alpha'=\min\{r\ge t_e:X(r)=0\}`$, and let $`v=v_\mu`$ be the function (3). Define
```math
m_j(r)=\max\bigl(p_j(r),v(X(r))\bigr)\in(0,1],\qquad b_j(r)=\theta(r)\,\frac{a_j(r)p_j(r)}{m_j(r)}\qquad(t_e\le r<\alpha'),
```
and $`b_j=0`$ on $`[\alpha',\alpha]`$. Then
```math
0\le b_j\le a_j,\qquad-X'=\sum_jb_jm_j\ \text{ on }[t_e,\alpha'),\qquad\sum_jb_j\le\frac{-X'}{v(X)}=\frac{d}{dr}u(X(r)).\qquad\text{(6)}
```

*Step 3: old values.* For $`r\in[t_e,\alpha]`$ let
```math
r_j^-=\min\left\{r'\in[t_e,r]:\ \int_{r'}^rb_j\le M_j\right\},\qquad X_j^-(r)=X(r_j^-)\in[0,\ell].
```
Since $`r_j^-`$ is nondecreasing in $`r`$, $`X_j^-`$ is monotone and so measurable. *Claim:* $`X_j^-(r)\ge\min(m_j(r),\ell)`$ for almost all $`r\in[t_e,\alpha')`$. If $`r_j^-=t_e`$, then $`X_j^-(r)=\ell`$. Let $`r_j^->t_e`$. Then $`\int_{r_j^-}^rb_j=M_j`$ and $`\int_{t_e}^rb_j>M_j`$. Since $`b_j\le a_j`$ and $`\int_{h_j(r)}^ra_j\le M_j`$, we have $`h_j(r)\ge r_j^-`$. So $`p_j(r)\le X(h_j(r))\le X(r_j^-)`$. Moreover, by (6), $`u(X(r))-u(X(r_j^-))\ge\int_{r_j^-}^rb_j=M_j\ge\mu`$. Since $`y`$ is nonincreasing, $`X(r_j^-)=y(u(X(r_j^-)))\ge y(u(X(r))-\mu)=v(X(r))`$. This proves the claim.

*Step 4: book-keeping.* We claim
```math
\int_0^{M_j}(\ell-Z_j(s))\,ds\ge\int_{t_e}^{\alpha}\bigl(X_j^-(r)-X(r)\bigr)b_j(r)\,dr.\qquad\text{(7)}
```
Let $`B(r)=\int_{t_e}^rb_j`$ and $`B_*=B(\alpha)`$. For all but countably many $`\sigma\in(0,B_*)`$ there is exactly one $`r`$ with $`B(r)=\sigma`$; let $`g(\sigma)=X(r)`$ for this $`r`$, and $`g(\sigma)=\ell`$ for $`\sigma\le0`$. Then the substitution $`\sigma=B(r)`$ shows that the right side of (7) is
```math
\int_0^{B_*}\bigl(g(\sigma-M_j)-g(\sigma)\bigr)d\sigma=\int_{-M_j}^0g-\int_{B_*-M_j}^{B_*}g=\int_0^{M_j}\bigl(\ell-g(B_*-s)\bigr)ds .
```
Let $`r\in[s_1,\alpha]`$ with $`\int_r^\alpha a_j\le s`$. If $`s\ge B_*`$, then $`x^+(r)\le\ell=g(B_*-s)`$. If $`s<B_*`$, then $`r>t_e`$, because $`\int_{t_e}^\alpha a_j\ge B_*>s`$, and $`\int_r^\alpha b_j\le s`$ means $`B(r)\ge B_*-s`$; so $`x^+(r)\le X(r)\le g(B_*-s)`$ for all $`s`$ outside a countable set that does not depend on $`r`$. Therefore $`Z_j(s)\le g(B_*-s)`$ for almost all $`s`$, and (7) follows.

*Step 5: summation.* Since $`\ell\le1`$ and $`m_j\le1`$, we have $`\min(m_j,\ell)\ge\ell m_j`$. By (7), the claim of Step 3 and (6)
```math
\sum_j\int_0^{M_j}(\ell-Z_j)\,ds\ge\int_{t_e}^{\alpha'}\sum_j(\ell m_j-X)b_j\,dr=\ell\int_{t_e}^{\alpha'}(-X')\,dr-\int_{t_e}^{\alpha'}X\sum_jb_j\,dr=\ell^2-J_0,
```
where $`J_0=\int_{t_e}^{\alpha'}X\sum_jb_j\,dr`$. Let $`D(r)=\int_{t_e}^r\sum_jb_j`$. By (6), $`D(r)\le u(X(r))-u(\ell)`$ for $`r<\alpha'`$, so $`X(r)=y(u(X(r)))\le y(u(\ell)+D(r))`$ and
```math
J_0\le\int_{t_e}^{\alpha'}y(u(\ell)+D(r))D'(r)\,dr=\int_{u(\ell)}^{u(\ell)+D(\alpha')}y(s)\,ds .
```
Here $`D(\alpha')\le N`$, and $`u(\ell)+D(\alpha')\le U(\mu)`$ because $`u(X(r))<U(\mu)`$ for $`r<\alpha'`$. So $`J_0\le J`$. Together with (5) this is (4). ∎

**Corollary 7.** In the situation of Lemma 6 with $`\ell>0`$:

(a) $`-x(\beta)\le\Phi(M_1,\dots,M_n)+2(1-\ell)`$.

(b) If $`\mu\le1/e`$, then $`-x(\beta)\le\ell(S-\mu)+\ell(1-\ell)-\eta`$, where $`\eta=\int_{u(\ell)+N}^\infty y(s)\,ds>0`$. If $`\ell\ge1/2`$, then $`\eta\ge e^{-1-e(1+N)}`$.

*Proof.* (a) $`J\le\int_0^{U(\mu)}y=1-\mu+\kappa(\mu)`$ by Lemma 5 (c), and $`\ell S-\ell^2+1\le S+2(1-\ell)`$.

(b) Now $`U(\mu)=\infty`$. Integrating $`y'(s)=-y(s-\mu)`$ over $`(u(\ell),\infty)`$ gives $`\ell=\int_{u(\ell)-\mu}^\infty y`$. Since $`y\ge\ell`$ on $`[u(\ell)-\mu,u(\ell)]`$, we get $`\int_{u(\ell)}^\infty y\le\ell-\mu\ell`$. Hence $`J\le\ell-\mu\ell-\eta`$, and (4) gives the first claim. If $`\ell\ge1/2`$, then $`e^{-u(\ell)}\ge\ell`$ by Lemma 5 (a), so $`u(\ell)\le\log2<1`$, and $`\eta\ge\int_{1+N}^\infty e^{-es}ds=e^{-1-e(1+N)}`$. ∎

## 4. Stability

**Lemma 8.** Let $`M_1,\dots,M_n>0`$ and $`\Phi(M_1,\dots,M_n)<1`$. There are $`q<1`$ and $`K\in\mathbb N`$, depending only on the $`M_j`$, with the following property. Let $`s_0<s_1<\dots<s_{K+1}`$ be such that for all $`j`$ we have $`h_j(t)\ge s_i`$ for almost all $`t\ge s_{i+1}`$ ($`0\le i\le K`$), and $`w_j(t)\le M_j`$ for almost all $`t\ge s_0`$. Let $`x`$ be a solution of (1) on $`[s_0,\infty)`$, $`s_{K+1}\le\alpha<\beta`$, $`x(\alpha)=0`$ and $`x\ne0`$ on $`(\alpha,\beta]`$. Then $`|x(\beta)|\le q\max_{[s_0,\alpha]}|x|`$.

*Proof.* Let $`\delta=(1-\Phi)/4`$ and choose $`K`$ with $`S(1-\delta)^K\le1/2`$; let $`q=\max(\Phi+2\delta,1/2)`$. We may assume $`x<0`$ on $`(\alpha,\beta]`$. Let $`H_i=\max_{[s_i,\alpha]}x^+`$, so $`H_0\ge H_1\ge\dots\ge H_K`$. For $`t\ge\alpha`$ all values $`x(h_j(t))`$ belong to times $`\ge s_K`$. As in Step 1 of the last proof, $`-x(\beta)\le SH_K`$. If $`H_i<(1-\delta)H_{i-1}`$ for $`i=1,\dots,K`$, or if $`H_K=0`$, then $`-x(\beta)\le S(1-\delta)^KH_0\le\frac12H_0`$. Otherwise there is $`i\in\{1,\dots,K\}`$ with $`H_i\ge(1-\delta)H_{i-1}>0`$. We apply Corollary 7 (a) to $`x/H_{i-1}`$ with $`s_{i-1},s_i`$ in the place of $`s_0,s_1`$. Here $`\ell=H_i/H_{i-1}\ge1-\delta`$, and so $`-x(\beta)\le(\Phi+2\delta)H_{i-1}\le qH_0`$. ∎

**Lemma 9.** Suppose that there are $`q<1`$ and, for every sufficiently large $`s`$, a number $`\sigma(s)>s`$ such that the following holds for every solution $`x`$ of (1) on $`[s,\infty)`$: if $`\sigma(s)\le\alpha<\beta`$, $`x(\alpha)=0`$ and $`x\ne0`$ on $`(\alpha,\beta]`$, then $`|x(\beta)|\le q\max_{[s,\alpha]}|x|`$. If $`\int_0^\infty\sum a_j=\infty`$, then all solutions tend to $`0`$. If (B) holds and $`\sigma(s)-s`$ is bounded, then (1) is UES.

*Proof.* Let $`s`$ be large and let $`\sigma_1\ge\sigma(s)`$ and $`\sigma_2\ge\sigma_1`$ be such that $`h_j(t)\ge\sigma(s)`$ for $`t\ge\sigma_1`$ and $`h_j(t)\ge\sigma_1`$ for $`t\ge\sigma_2`$, for all $`j`$. Let $`x`$ be a solution on $`[s,\infty)`$ and $`t>\sigma_1`$.

*Case 1: $`x`$ has a zero in $`[\sigma(s),t]`$.* Then $`|x(t)|\le q\max_{[s,t]}|x|`$. *Case 2: there is no such zero.* Let $`x>0`$ on $`[\sigma(s),t]`$. Then $`x'\le0`$ on $`[\sigma_1,t]`$, so $`0<x(t)\le x(\sigma_1)`$. Moreover, if $`t>\sigma_2`$, then for $`r\in[\sigma_2,t]`$ we have $`x(h_j(r))\ge x(r)`$, so $`-x'(r)\ge x(r)\sum_ja_j(r)`$ and
```math
|x(t)|\le|x(\sigma_2)|\exp\left(-\int_{\sigma_2}^t\sum_ja_j\right).
```
In particular, if $`t>\sigma_1`$ and $`|x(t)|=\max_{[s,t]}|x|>0`$, then Case 1 is impossible. So $`m(s):=\sup_{[s,\infty)}|x|=\max_{[s,\sigma_1]}|x|<\infty`$. If $`\int_0^\infty\sum_ja_j=\infty`$, both cases give $`|x(t)|\le qm(s)`$ for all sufficiently large $`t`$. So $`L=\limsup_{t\to\infty}|x(t)|\le qm(s)`$ for all large $`s`$, hence $`L\le qL`$ and $`L=0`$.

Under (B), with $`\sigma(s)\le s+\sigma_0`$, we can take $`\sigma_1=s+\sigma_0+\tau`$ and $`\sigma_2=\sigma_1+\tau`$. Let $`T_1`$ be a multiple of $`T_0`$ such that $`\int_t^{t+T_1}\sum_ja_j\ge\log(1/q)`$ for all $`t`$, and $`T=\sigma_0+2\tau+T_1`$. Then $`m(s+T)\le qm(s)`$ for all $`s\ge s_*`$, where $`s_*`$ does not depend on the solution. Let $`A`$ be an upper bound of $`\sum_ja_j`$ and $`\|\psi\|=\sup|\psi|`$. Gronwall's inequality gives $`|x(t)|\le e^{A(t-t_0)}\|\psi\|`$ for $`t\ge t_0`$. So with $`s=\max(t_0,s_*)`$ we have $`m(s)\le e^{A(s_*+\sigma_0+\tau)}\|\psi\|`$, and the decay by the factor $`q`$ in each time $`T`$ gives UES with constants independent of $`t_0`$ and $`\psi`$. ∎

*Proof of Theorem 3 (a).* By the continuity of $`\kappa`$ there is $`\varepsilon>0`$ with $`\Phi(M_1+\varepsilon,\dots,M_n+\varepsilon)<1`$. We have $`w_j(t)\le M_j+\varepsilon`$ for all large $`t`$. Given a large $`s=s_0`$, we choose $`s_1,\dots,s_{K+1}`$ as in Lemma 8, which is possible because $`h_j(t)\to\infty`$; under (B) we take $`s_i=s+i\tau`$. So the assumption of Lemma 9 holds with $`\sigma(s)=s_{K+1}`$. ∎

*Proof of Theorem 3 (c).* Let $`A`$ be an upper bound of $`\sum_ja_j`$ and let $`\varepsilon>0`$ be so small that $`\mu+\varepsilon\le1/e`$ and
```math
q:=1+n\varepsilon-\min\bigl(\tfrac14,\,e^{-1-e(1+A\tau)}\bigr)<1 .
```
For large $`t`$ we have $`w_j(t)\le M_j+\varepsilon`$. Let $`s`$ be large, $`\sigma(s)=s+2\tau`$, and let $`x,\alpha,\beta`$ be as in Lemma 9. We may assume $`x<0`$ on $`(\alpha,\beta]`$ and $`H:=\max_{[\alpha-2\tau,\alpha]}x>0`$; if this maximum is $`0`$, then Lemma 6 shows that $`\beta`$ cannot exist. Apply Corollary 7 (b) to $`x/H`$ and the numbers $`M_j+\varepsilon`$, with $`s_0=\alpha-2\tau`$ and $`s_1=\alpha-\tau`$. Since $`t_e\ge\alpha-\tau`$, we have $`N\le A\tau`$. The sum minus the minimum of the numbers $`M_j+\varepsilon`$ is at most $`1+(n-1)\varepsilon`$. So
```math
-x(\beta)/H\le\ell+\ell(1-\ell)+(n-1)\varepsilon-\eta=1-(1-\ell)^2+(n-1)\varepsilon-\eta .
```
If $`\ell<1/2`$, this is at most $`\frac34+n\varepsilon`$, and if $`\ell\ge1/2`$, it is at most $`1+n\varepsilon-e^{-1-e(1+A\tau)}`$. So $`-x(\beta)\le qH`$, and Lemma 9 gives the claim. ∎

**Corollary 10.** If (B) holds and $`\sum_j\limsup_{t\to\infty}w_j(t)\le1`$, then (1) is UES.

*Proof.* Let $`M_j=\limsup w_j`$, so $`S\le1`$. If $`\mu>0`$, then $`\kappa(\mu)<\mu`$, because $`\kappa(\mu)=0`$ or $`\kappa(\mu)=\int_{U-\mu}^Uy`$ with $`y\le1`$ and $`y(U)=0`$. So $`\Phi<S\le1`$, and Theorem 3 (a) applies. If $`\mu=0`$, Theorem 3 (c) applies. ∎

## 5. Instability

*Proof of Theorem 3 (b).* Let $`k`$ be an index with $`M_k=\mu`$. We describe the equation on one period $`[0,T]`$. All functions are continuous, $`h_j(0)=0`$, $`h_j(T)=T`$, $`a_j(0)=a_j(T)=0`$, and $`0\le h_j(t)\le t`$ on $`[0,T]`$. Then we continue $`a_j`$ and $`t-h_j(t)`$ periodically. On each period $`[iT,(i+1)T]`$ the solution uses only values of $`x`$ from this period, so $`x((i+1)T)/x(iT)`$ is the same number $`-R`$ for all $`i`$, if $`x(iT)\ne0`$.

We speak of *mass* of term $`j`$ for the integral of $`a_j`$. The period consists of stages, in which one $`a_j`$ is positive, and rests, in which all $`a_j`$ are $`0`$ and $`x`$ is constant. If a term is not active, its function is $`h_j(t)=t`$, except during the rests just before and after its stage.

*Glide of term $`k`$.* The stage begins at some time $`t_1>0`$ after a rest, so $`x(t_1)=x(0)`$. Let $`a_k`$ be positive inside the stage and $`0`$ at its two ends, with total mass $`G`$, and $`m(t)=\int_{t_1}^ta_k`$. During the rest before the stage, $`h_k(t)=t`$. In the stage let $`h_k(t)=t_1`$ while $`m(t)\le\mu`$, and afterwards let $`h_k(t)`$ be the time with $`m(h_k(t))=m(t)-\mu`$. If $`\mu=0`$, this is $`h_k(t)=t`$. Then $`h_k`$ is continuous, $`w_k\le\mu`$, and $`x(t)=x(0)\,y_\mu(m(t))`$. In the rest after the stage we move $`h_k(t)`$ continuously and monotonically up to $`t`$; so $`w_k`$ decreases to $`0`$.

*Push of term $`j\ne k`$.* In a rest we move $`h_j(t)`$ continuously from $`t`$ down to $`0`$. Since $`a_j`$ was $`0`$ on $`[0,t]`$, its window stays $`0`$. Then $`a_j`$ is positive during a stage of mass $`M_j`$, with $`h_j=0`$. So $`x`$ decreases by $`M_jx(0)`$ and $`w_j\le M_j`$. In the next rest $`h_j(t)`$ returns to $`t`$, and $`w_j`$ decreases to $`0`$.

The period is the glide followed by the pushes of all terms $`j\ne k`$, separated by rests. At every time at most one window is not $`0`$. At the end
```math
x(T)=x(0)\bigl(y_\mu(G)-(S-\mu)\bigr).
```
If $`\mu>1/e`$, we take $`G=U(\mu)+\mu`$; then $`x(T)=-\Phi\,x(0)`$ with $`\Phi\ge1`$. If $`\mu\le1/e`$, then $`\Phi=S-\mu>1`$ and we take $`G`$ so large that $`y_\mu(G)<S-\mu-1`$; then $`x(T)=-Rx(0)`$ with $`R>1`$. In both cases the solution with $`x(0)=1`$ does not tend to $`0`$. Condition (B) holds by periodicity. ∎

If continuity is not required, the same solution is obtained with $`a_j(t)\in\{0,1\}`$, exactly one $`a_j(t)`$ being $`1`$ at each time, and no rests.

*The bound on the delays in Theorem 1 (c).* Let $`n\ge4`$ and $`M=1/(n-1)`$. Use the construction with $`a_j\in\{0,1\}`$, but in the $`i`$-th cycle let the glide have the mass $`G_i=i`$. The coefficients are bounded and their sum is $`1`$, all windows are at most $`M`$ and only one of them is not zero, $`h_j(t)\to\infty`$, but the delays are not bounded. The factor of the $`i`$-th cycle is $`y_M(i)-1`$, and $`0<y_M(i)\le e^{-i}`$. So the product of the factors does not tend to $`0`$, and the solution does not tend to $`0`$.

## 6. The constants

By Lemma 5, $`c_n\le1/e`$ if and only if $`(n-1)/e\ge1`$, that is, for $`n\ge4`$, and then $`c_n=1/(n-1)`$.

*$`n=1`$.* For $`M\ge1`$ we have $`y(u)=1-u`$ on $`[0,M]`$, $`U=1`$ and $`\kappa(M)=\int_{1-M}^1y=(M-1)+\frac12`$. So $`c_1=\frac32`$.

*$`n=2`$.* On $`[M,2M]`$ we have $`y(u)=1-u+\frac12(u-M)^2`$. Let $`\frac12<M<1`$ and $`s=\sqrt{2M-1}`$. The smaller zero of this quadratic function is $`U=M+1-s`$, and it lies in $`[M,2M]`$ if and only if $`s\ge1-M`$, that is, $`M\ge2-\sqrt2=0.5857\ldots`$. In this case
```math
\kappa(M)=\int_{1-s}^M(1-u)\,du+\int_M^{M+1-s}\bigl(1-u+\tfrac12(u-M)^2\bigr)du=M-\tfrac12M^2-M(1-s)+\tfrac16(1-s)^3 .
```
We insert $`M=(1+s^2)/2`$ into $`M+\kappa(M)=1`$ and multiply by $`24`$. The result is $`3s^4-8s^3-18s^2+11=0`$. The left side is decreasing on $`(0,1)`$, with the values $`11`$ and $`-12`$ at the ends, so there is one root $`s=0.70474108\ldots`$. It gives $`M=0.74832999\ldots>2-\sqrt2`$, and by uniqueness this is $`c_2`$.

*$`n=3`$.* Since $`2/e<1`$ and $`2\cdot\frac12+\kappa(\frac12)>1`$, we have $`1/e<c_3<1/2`$. The numerical solution of $`2M+\kappa(M)=1`$ is $`c_3=0.48448285622237\ldots`$, with $`U=1.43419\ldots`$ in the third step $`[2M,3M]`$ of $`y`$. ∎

## 7. Computations

No proof depends on the following checks. `bash run_checks.sh` needs Python 3 with numpy, mpmath and sympy and a C++ compiler, takes about a minute, and compares the results with `output/`.

* `constants.py` computes $`c_1,\dots,c_7`$ with 40 digits from the explicit formula for $`y_M`$, and derives the equation for $`s`$ symbolically.
* `instability.py` computes the factor $`x(T)/x(0)`$ of the construction in Section 5 in exact rational arithmetic. Examples: $`n=2`$, $`M=0.7484`$: $`-1.00013\ldots`$; $`n=3`$, $`M=0.4845`$: $`-1.00004\ldots`$; $`n=10`$, $`M=\frac19+10^{-4}`$: $`-1.00078\ldots`$.
* `continuous_example.py` writes down Lipschitz continuous $`a_j`$ and $`h_j`$ for four cases, computes the windows from them, and integrates the equation by Euler's method. For $`n=2`$, $`M=0.76`$ the largest sum of the windows is $`0.7600`$, and $`x(kT)=1,-1.0231,1.0467,-1.0709`$.
* `overshoot.cpp` tests Lemma 6 in the form $`-x(\beta)\le\ell S-\ell^2+1-\mu+\kappa(\mu)`$ for ten choices of $`(M_1,\dots,M_n)`$ with $`n\le5`$. It uses solutions for which one term acts at a time with a constant old value, either the value at an earlier break point or a value of the older history; so $`x`$ is piecewise linear and is computed without discretisation error. For each choice there are $`10^6`$ random solutions, not necessarily monotone, of which between 39 and 68 per cent become negative and so test the inequality; they stay well below the bound. A hill climbing search looks for the largest overshoot. The bound was never violated. The best overshoots found are close to it: equal to at least four digits when $`\mu\le1/e`$, and about $`0.02`$ or less below it when $`\mu>1/e`$, where a solution with at most 120 pieces can only approximate the glide. Several terms acting at the same time were tested by the reviewer's programs (Section 9).

## 8. Prior work and searches

* [BBD] is the source of the question. We read its Section 6 and the statements on several delays on the arXiv page through a text extraction (version 1, the only version we saw). The problem is introduced as the extension of the pointwise condition (2.2) "to more general integral form", and it says nothing about continuity. Equations with continuous parameters are treated in Section 2 of [BBD] and those with measurable parameters in Section 3; our answer is the same for both.
* The case $`n=1`$, $`c_1=3/2`$, is classical (Myshkis, Yorke, Yoneyama and others; see [BBD] and [SB]). Our proof covers it, but it is not new.
* The sharp results for several delays that we found quoted have other conditions. They are Krisztin's pointwise condition with the constant $`1`$ and the condition of So, Yu and Chen with a common window and the constant $`3/2`$ (both in [BBD] and [BB1]), and conditions with the constant $`1+1/e`$ in [BB1]. Malygina and Chudinov [MC1, MC2] determine exact stability regions for families of equations with several variable delays and constant coefficients. They reduce the question to one test equation for each family, which is similar in spirit to the role of $`y_\mu`$ here. Of [MC1] we could read the abstracts only, of [MC2] a summary of the text.
* The later paper [BB3] of Berezansky and Braverman (October 2026) contains, according to a text extraction of the whole paper, no condition of the present form, no counterexample and no best constant.

On 2027-01-02 four sessions searched the web for a solution, with about 25 queries in all. None was found. We could not open T. Krisztin, *Funkcial. Ekvac.* 34 (1991), 241–256; T. Yoneyama and J. Sugie, *J. Math. Anal. Appl.* 134 (1988); and the record Zenodo 25066380, "Signed coefficient integrals and opposite stability in a fixed-delay equation", which by its title is about one fixed delay. A test with separate windows and a constant depending on $`n`$ may be contained in older work on several delays that we did not see.

Not studied here: coefficients of variable sign, nonlinear and vector equations, and the case $`\Phi=1`$, $`\mu=1/e`$ in Theorem 3.

## 9. Review

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It saw only the draft and, later, the programs, was told that the draft might be wrong, and worked without the web. So the statements about the literature were not checked by it.

It checked every proof step by hand and found no mathematical error in the theorems, lemmas and constants. Before it opened our programs it wrote its own. It computed $`c_1,\dots,c_5`$ by two other methods, with the same results. It looked for counterexamples with window bounds $`c_n`$ for $`n=2,3,4`$: by an exhaustive search on a coarse grid of masses in which any subset of the terms can act at the same time, by annealing on exact solutions with several simultaneous terms and arbitrary admissible old values, and by maximising the spectral radius for random periodic equations. No overshoot reached $`1`$ (the best were $`0.9901`$, $`0.9901`$ and $`0.9998`$), and no periodic equation was unstable. Some of the exhaustive runs were cut off by time limits. It confirmed the instability slightly above $`c_n`$ for $`n\le5`$, with windows computed from $`a_j`$ and $`h_j`$.

It found a missing line for the case $`\tau=0`$, and it pointed out that our comparison with Krisztin's condition was misleading, since Theorem 3 contains a test with the constant $`1`$ when the upper limits are taken separately. This led to Remark 4 (ii) in its present form and to Corollary 10. It also asked for a more exact description of the test programs and for several clarifications. All this was changed. The corrected version was not reviewed again. No human has checked anything.

## References

* [BB1] L. Berezansky, E. Braverman, New stability conditions for linear differential equations with several delays, *Abstr. Appl. Anal.* 2011, 178568; arXiv:0806.3234.
* [BB2] L. Berezansky, E. Braverman, Stability conditions for scalar delay differential equations with a non-delay term, *Appl. Math. Comput.* 250 (2015) (abstract read).
* [BB3] L. Berezansky, E. Braverman, On exponential stability of generalized linear functional differential equations, arXiv:2610.22696.
* [BBD] L. Berezansky, E. Braverman, A. Domoshnitsky, On exponential stability of linear and nonlinear delay differential equations: a review and new results, arXiv:2601.03454.
* [MC1] V. V. Malygina, K. M. Chudinov, Stability of solutions to differential equations with several variable delays. I, II, III, *Russian Math. (Iz. VUZ)* 57 (2013), no. 6, 7, 8.
* [MC2] V. V. Malygina, K. M. Chudinov, Stability conditions for linear semi-autonomous delay differential equations, *Mathematics* 11 (2023), 4654.
* [SB] I. P. Stavroulakis, E. Braverman, Stability and oscillation of linear delay differential equations, arXiv:2012.10726.
