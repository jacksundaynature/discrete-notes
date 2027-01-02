# The A-stable second-order multistep methods with prescribed damping and smallest error constant

2027-01-02 (version 1)

> **Status.** AMR-2027-006, version 1. This report was first published on 2027-01-02 as AMR-2026-434; only its number was changed. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session ([CLA-007](../../reviews/CLA-007-claude-review-AMR-2027-006.md), Section 8); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** Jensen, Lóczi and Ketcheson [JLK] conjectured that the optimal $`k`$-step method has $`\sigma(\zeta)=c(\zeta+\kappa)^k`$, and proved it for $`k=2`$. We found no proof for $`k\ge3`$. Theorem 1 proves it for every $`k`$ and gives the value and the method; Theorem 2, for an arbitrary fixed $`\sigma`$, seems to be new as well. Section 7 says what was searched and what could not be read.
>
> **What rests on what.** Both theorems have complete written proofs in the text. The computations of Section 6 are checks; no proof depends on them. Nothing here was formalized in a proof assistant.

## Abstract

Let $`k\ge2`$. Among the $`k`$-step linear multistep methods of order 2 that are A-stable and whose polynomial $`\sigma`$ has all its zeros in $`|\zeta|\le\kappa`$, where $`0\le\kappa<1`$, we determine the smallest modulus of the error constant. It is
```math
\frac1{12}+\frac14\Big(\frac{1-\kappa}{1+\kappa}\Big)^2\tan^2\frac{\pi}{2k},
```
and it is attained by exactly one method, for which $`\sigma(\zeta)=c(\zeta+\kappa)^k`$. This proves a conjecture of Jensen, Lóczi and Ketcheson, who treated $`k=2`$. More generally we find the smallest error constant, and the unique method attaining it, when $`\sigma`$ is any given polynomial with all zeros in the open unit disk. The proof represents $`\rho/\sigma`$ by an integral over its real part on the unit circle, which turns the error constant into a ratio of two moments of a non-negative polynomial, and evaluates the moments by a quadrature formula with positive weights.

## 1. Results

**Setting.** We consider linear $`k`$-step methods $`\sum_{j=0}^k\alpha_jy_{n+j}=h\sum_{j=0}^k\beta_jf(y_{n+j})`$ with real coefficients and $`\alpha_k=1`$, and write $`\rho(\zeta)=\sum\alpha_j\zeta^j`$, $`\sigma(\zeta)=\sum\beta_j\zeta^j`$. As in [JLK], the method has *order 2* (we mean: at least 2) if $`C_0=C_1=C_2=0`$, where
```math
\rho(e^h)-h\sigma(e^h)=\sum_{p\ge0}C_ph^p,
```
its *error constant* is $`C=C_3/\sigma(1)`$, and it is *A-stable* if for every $`\lambda`$ with $`\mathop{\mathrm{Re}}\nolimits\lambda\le0`$ the polynomial $`\rho-\lambda\sigma`$ has degree $`k`$, all its zeros satisfy $`|\zeta|\le1`$, and those with $`|\zeta|=1`$ are simple. For $`0\le\kappa<1`$ it is *$`L(\kappa)`$-stable* if all zeros of $`\sigma`$ satisfy $`|\zeta|\le\kappa`$. An A-stable method has $`\beta_k\ne0`$: otherwise a zero of $`\rho-\lambda\sigma`$ tends to infinity as $`\lambda\to-\infty`$. So $`\sigma`$ always has degree $`k`$. (Here $`\sigma\ne0`$; indeed order 2 gives $`\rho(1)=0`$ and $`\rho'(1)=\sigma(1)`$, and $`\sigma(1)=0`$ would make 1 a multiple zero of $`\rho`$, which A-stability excludes for $`\lambda=0`$.) We do not assume that $`\rho`$ and $`\sigma`$ have no common zero; for the optimal methods this turns out to be true.

**Theorem 1.** Let $`k\ge2`$, $`0\le\kappa<1`$ and $`a=\frac{1-\kappa}{1+\kappa}`$. Every A-stable and $`L(\kappa)`$-stable $`k`$-step method of order 2 has $`C<0`$ and
```math
|C|\ \ge\ \frac1{12}+\frac{a^2}4\tan^2\frac{\pi}{2k}. \qquad\text{(1)}
```
Equality holds for exactly one method. It has $`\sigma(\zeta)=c\,(\zeta+\kappa)^k`$, and $`\rho`$ and $`\sigma`$ have no common zero.

This is the conjecture at the end of Remark 4.5 in [JLK]. For $`\kappa=0`$ the form of $`\sigma`$ is trivial and the content is the value of the minimum and the uniqueness of the method. The minimum decreases to $`1/12`$, the value of the trapezoidal rule, as $`k\to\infty`$ for fixed $`\kappa`$; the excess is asymptotic to $`\pi^2a^2/(16k^2)`$. For $`\kappa=0`$ it is $`\frac13,\frac16,\frac56-\frac1{\sqrt2}`$ for $`k=2,3,4`$, as in [JLK], and then $`0.10972\ldots`$, $`0.10128\ldots`$ for $`k=5,6`$.

**The optimal method.** Let
```math
v=-\frac{1+\kappa\zeta}{\zeta+\kappa},\qquad
P_k(v)=(1+v)^2\,\frac{1+v^k}{1-2v\cos\frac\pi k+v^2}=\sum_{i=0}^kp_iv^i,\qquad
\gamma_n=\sum_{i=0}^{k-n}p_ip_{i+n}. \qquad\text{(2)}
```
Then the method of Theorem 1 is given, up to the common factor that makes $`\alpha_k=1`$, by $`\sigma(\zeta)=(\zeta+\kappa)^k`$ and
```math
\frac{\rho(\zeta)}{\sigma(\zeta)}=F_k(v)=\frac{1}{aN_k}\Big(\gamma_0+2\sum_{n=1}^k\gamma_nv^n\Big),\qquad N_k=2\sum_{n=1}^k(-1)^{n-1}n\gamma_n. \qquad\text{(3)}
```
For $`k=2,3`$ we have $`P_k=(1+v)^k`$, so
```math
F_2=\frac{(1+v)(3+v)}{2a},\qquad F_3=\frac{(1+v)(10+5v+v^2)}{6a},
```
and $`P_4=(1+v)^2(1+\sqrt2\,v+v^2)`$. For $`\kappa=0`$ we have $`v=-1/\zeta`$; then $`F_2`$ gives BDF2, and $`F_3`$ gives the method with $`\rho=\zeta^3-\frac32\zeta^2+\frac35\zeta-\frac1{10}`$, $`\sigma=\frac35\zeta^3`$ of [JLK].

**An arbitrary $`\sigma`$.** Let $`\sigma`$ be a real polynomial of degree $`k\ge2`$ with all zeros $`\zeta_1,\dots,\zeta_k`$ in $`|\zeta|<1`$. Put
```math
z_j=\frac{1+\zeta_j}{1-\zeta_j},\qquad \prod_{j=1}^k(z+z_j)=\sum_{j=0}^ke_jz^{k-j},\qquad e_0=1.
```
The numbers $`z_j`$ have positive real part, and the $`e_j`$ are positive, because the product consists of factors $`z+z_j`$ and $`z^2+2z\mathop{\mathrm{Re}}\nolimits{}z_j+|z_j|^2`$ with positive coefficients.

**Theorem 2.** The polynomial $`e_k-e_{k-2}t+e_{k-4}t^2-\cdots`$ has a positive zero. Let $`t(\sigma)`$ be the smallest one. Every A-stable $`k`$-step method of order 2 with second polynomial proportional to $`\sigma`$ has $`C\le-\frac1{12}-\frac14t(\sigma)`$, and equality holds for exactly one such method.

For example, the smallest $`|C|`$ is $`\frac1{12}+\frac{e_2}4`$ for $`k=2`$ and $`\frac1{12}+\frac{e_3}{4e_1}`$ for $`k=3`$.

## 2. The error constant as a ratio of moments

Let a method be given, of order 2, A-stable, with $`\sigma`$ as in Theorem 2. We use the variable $`z=\frac{\zeta+1}{\zeta-1}`$, so $`\zeta=\frac{z+1}{z-1}`$; it maps $`|\zeta|>1`$ (with $`\infty`$) onto $`\mathop{\mathrm{Re}}\nolimits{}z>0`$, and $`\zeta=1,\infty`$ to $`z=\infty,1`$. Since $`(z-1)(\zeta-\zeta_j)=(1-\zeta_j)(z+z_j)`$, the polynomials $`(z-1)^k\rho(\zeta)`$ and $`(z-1)^k\sigma(\zeta)`$ are constant multiples of polynomials $`r`$ and
```math
s(z)=\prod_{j=1}^k(z+z_j),
```
and we choose the multiple in $`r`$ such that $`\rho/\sigma=r/s=:F`$. All zeros of $`s`$ have negative real part, and $`\deg r\le k`$.

**Lemma 1.** (a) $`F(z)=\frac2z+\frac{\frac23+8C}{z^3}+O(z^{-4})`$ as $`z\to\infty`$; in particular $`\deg r=k-1`$.

(b) $`\mathop{\mathrm{Re}}\nolimits{}F(z)\ge0`$ for $`\mathop{\mathrm{Re}}\nolimits{}z\ge0`$.

(c) $`T(y):=\mathop{\mathrm{Re}}\nolimits\big(r(iy)\overline{s(iy)}\big)`$ is a real even polynomial, $`T\ge0`$ on $`\mathbb R`$, $`T\ne0`$ and $`\deg T\le2k-4`$.

(d) With $`w(y)=|s(iy)|^{-2}`$,
```math
\int_{\mathbb R}T\,w\,dy=2\pi,\qquad -C=\frac1{12}+\frac14\cdot\frac{\int_{\mathbb R}y^2\,T\,w\,dy}{\int_{\mathbb R}T\,w\,dy}. \qquad\text{(4)}
```

*Proof.* (a) Put $`\zeta=e^h`$. Order 2 gives $`F=h+Ch^3+O(h^4)`$. Also $`1/z=\tanh(h/2)=\frac h2-\frac{h^3}{24}+O(h^5)`$, so $`h=\frac2z+\frac2{3z^3}+O(z^{-5})`$. Insert this.

(b) If $`|\zeta_0|>1`$ and $`\lambda=\rho(\zeta_0)/\sigma(\zeta_0)`$ had negative real part, then $`\zeta_0`$ would be a zero of $`\rho-\lambda\sigma`$, against A-stability. This gives the claim for $`\mathop{\mathrm{Re}}\nolimits{}z>0`$, $`z\ne1`$; the rest follows by continuity, as $`s`$ has no zeros in $`\mathop{\mathrm{Re}}\nolimits{}z\ge0`$.

(c) $`r`$ and $`s`$ are real, so $`T(y)=\frac12\big(r(iy)s(-iy)+r(-iy)s(iy)\big)`$ is real and even. We have $`\mathop{\mathrm{Re}}\nolimits{}F(iy)=T(y)w(y)`$, so $`T\ge0`$ by (b). By (a), $`\mathop{\mathrm{Re}}\nolimits{}F(iy)=O(y^{-4})`$, because the terms with $`z^{-1}`$ and $`z^{-3}`$ are imaginary on the imaginary axis; and $`w(y)\sim y^{-2k}`$. Hence $`\deg T\le2k-4`$. That $`T\ne0`$ follows from (5).

(d) Let $`\mathop{\mathrm{Re}}\nolimits{}z>0`$. Since $`F`$ is analytic in $`\mathop{\mathrm{Re}}\nolimits{}z\ge0`$ and $`O(1/z)`$, Cauchy's formula gives $`F(z)=\frac1{2\pi}\int\frac{F(iy)}{z-iy}dy`$. The function $`F(-z')`$ is analytic in $`\mathop{\mathrm{Re}}\nolimits{}z'\le0`$ and $`O(1/z')`$, so for the same $`z`$ we have $`0=\frac1{2\pi}\int\frac{F(-iy)}{z-iy}dy`$. We add, and use $`F(-iy)=\overline{F(iy)}`$:
```math
F(z)=\frac1\pi\int_{\mathbb R}\frac{T(y)w(y)}{z-iy}\,dy\qquad(\mathop{\mathrm{Re}}\nolimits{}z>0). \qquad\text{(5)}
```
Now let $`z\to+\infty`$ on the real axis and use $`\frac1{z-iy}=\frac1z+\frac{iy}{z^2}-\frac{y^2}{z^3}+\frac{(iy)^3}{z^3(z-iy)}`$. Since $`Tw=O(y^{-4})`$ and $`|z-iy|\ge|y|`$, the integrals of the first three terms converge and the last one contributes $`o(z^{-3})`$ by dominated convergence. The second vanishes since $`Tw`$ is even. Comparing with (a) gives $`\frac1\pi\int Tw=2`$ and $`-\frac1\pi\int y^2Tw=\frac23+8C`$, which is (4). $`\square`$

Conversely, every $`T`$ gives a method.

**Lemma 2.** Let $`\sigma`$ be as in Theorem 2, and $`T\ne0`$ a real even polynomial with $`T\ge0`$ on $`\mathbb R`$ and $`\deg T\le2k-4`$. There is exactly one A-stable $`k`$-step method of order 2 with second polynomial proportional to $`\sigma`$ whose polynomial in Lemma 1 (c) is a positive multiple of $`T`$. If $`T`$ has only real zeros, its $`\rho`$ and $`\sigma`$ have no common zero.

*Proof.* Let $`\hat T`$ be the even polynomial with $`\hat T(iy)=T(y)`$. The polynomials $`s(z)`$ and $`s(-z)`$ have no common zero, so there are unique polynomials $`r,q`$ of degree $`<k`$ with $`r(z)s(-z)+q(z)s(z)=2\hat T(z)`$; replacing $`z`$ by $`-z`$ shows $`q(z)=r(-z)`$. They are real, and $`r\ne0`$. Let $`F=r/s`$. Then $`\mathop{\mathrm{Re}}\nolimits{}F(iy)=T(y)w(y)`$ and $`F(z)=O(1/z)`$, so (5) holds for $`F`$ and shows that $`\mathop{\mathrm{Re}}\nolimits{}F>0`$ for $`\mathop{\mathrm{Re}}\nolimits{}z>0`$. Write $`F=\frac{c_1}z+\frac{c_2}{z^2}+O(z^{-3})`$. On the imaginary axis the real part is $`-c_2y^{-2}+O(y^{-4})`$ and also $`O(y^{-4})`$, so $`c_2=0`$; and $`c_1=\frac1\pi\int Tw>0`$ as in the proof of Lemma 1 (d). We multiply $`T`$ and $`r`$ by $`2/c_1`$ and have $`F=\frac2z+O(z^{-3})`$.

Define $`\rho`$ and $`\sigma`$ by $`(\zeta-1)^kr(z)`$ and $`(\zeta-1)^ks(z)`$, up to the common factor fixed by $`\alpha_k=1`$. This is possible: the coefficient of $`\zeta^k`$ in $`(\zeta-1)^kr(z)`$ is $`r(1)`$, and $`r(1)\neq0`$ since $`\mathop{\mathrm{Re}}\nolimits{}F(1)>0`$. Then $`\rho/\sigma=F=h+O(h^3)`$ for $`\zeta=e^h`$, that is, order 2.

For A-stability let $`\mathop{\mathrm{Re}}\nolimits\lambda\le0`$. The leading coefficient of $`\rho-\lambda\sigma`$ is a non-zero multiple of $`F(1)-\lambda`$, so the degree is $`k`$. There is no zero with $`|\zeta|>1`$, as $`\mathop{\mathrm{Re}}\nolimits{}F>0`$ there. Let $`\zeta_0`$ be a zero with $`|\zeta_0|=1`$. If $`\zeta_0=1`$, then $`\rho(1)=0`$ gives $`\lambda=0`$, and the zero is simple because $`F=h+O(h^3)`$. Otherwise $`\zeta_0`$ corresponds to a point $`iy_0`$ with $`F(iy_0)=\lambda`$, and $`\mathop{\mathrm{Re}}\nolimits\lambda=0`$ since $`\mathop{\mathrm{Re}}\nolimits{}F(iy_0)\ge0`$. If the zero were multiple, then $`F(z)-\lambda=c(z-iy_0)^m(1+o(1))`$ with $`c\ne0`$, $`m\ge2`$, and $`F-\lambda`$ would map a small half-disk in $`\mathop{\mathrm{Re}}\nolimits{}z>0`$ around $`iy_0`$ onto a set with arguments filling almost an interval of length $`m\pi\ge2\pi`$; but $`\mathop{\mathrm{Re}}\nolimits(F-\lambda)>0`$ there. So it is simple.

Uniqueness: for a method with the required properties $`r`$ satisfies the equation above for a positive multiple of $`T`$ and has degree $`<k`$, so it is determined by $`T`$ up to a positive factor, and the factor is fixed by $`F=\frac2z+\cdots`$.

Finally, let $`T`$ have only real zeros. A common zero of $`\rho`$ and $`\sigma`$ would give a common zero $`-z_j`$ of $`r`$ and $`s`$, so $`\hat T(-z_j)=0`$, that is $`T(iz_j)=0`$, and $`iz_j`$ would be real, although $`\mathop{\mathrm{Re}}\nolimits{}z_j>0`$. $`\square`$

## 3. A quadrature formula

Let $`s`$, $`w`$ be as above and
```math
\varphi(y)=\sum_{j=1}^k\arg(z_j+iy),\qquad \arg(z_j+iy)=\arctan\frac{y+\mathop{\mathrm{Im}}\nolimits{}z_j}{\mathop{\mathrm{Re}}\nolimits{}z_j}\in\Big(-\frac\pi2,\frac\pi2\Big).
```
The function $`\varphi`$ is continuous and strictly increasing from $`-\frac{k\pi}2`$ to $`\frac{k\pi}2`$, and odd, because the non-real $`z_j`$ come in conjugate pairs. We have $`s(iy)=|s(iy)|e^{i\varphi(y)}`$. Hence $`A(y):=\mathop{\mathrm{Re}}\nolimits{}s(iy)`$ vanishes exactly where $`\varphi(y)`$ is an odd multiple of $`\frac\pi2`$. Let $`y_1,\dots,y_n`$ be these points, the *nodes*. They are symmetric about 0, and 0 is not one of them. Their number is $`n=k`$ for even $`k`$ and $`n=k-1`$ for odd $`k`$. From
```math
A(y)=e_k-e_{k-2}y^2+e_{k-4}y^4-\cdots \qquad\text{(6)}
```
we see that $`\deg A=n`$. So all zeros of $`A`$ are real and simple. Since $`k\ge2`$ there is exactly one $`y_*>0`$ with $`\varphi(y_*)=\frac\pi2`$. It is the smallest positive node, and by (6)
```math
y_*^2=t(\sigma).
```
In particular the polynomial in Theorem 2 has a positive zero.

**Lemma 3.** There are numbers $`\mu_1,\dots,\mu_n>0`$ and $`\mu_\infty\ge0`$ such that for all real polynomials $`P`$ of degree $`\le2k-2`$
```math
\int_{\mathbb R}P\,w\,dy=\sum_{j=1}^n\mu_jP(y_j)+\mu_\infty\,[y^{2k-2}]P.
```
Here $`[y^m]P`$ is the coefficient of $`y^m`$; and $`\mu_\infty=0`$ for even $`k`$, $`\mu_\infty=\pi/e_1`$ for odd $`k`$.

*Proof.* The integral converges, as $`w\sim y^{-2k}`$. First suppose that $`P`$ vanishes at all nodes. Then $`P=AR`$ with $`\deg R\le2k-2-n`$. Since $`A(y)=\frac12(s(iy)+s(-iy))`$ and $`w=1/(s(iy)s(-iy))`$,
```math
\int_{\mathbb R}P\,w\,dy=\lim_{M\to\infty}\frac12\int_{-M}^M\Big(\frac{R(y)}{s(-iy)}+\frac{R(y)}{s(iy)}\Big)dy=\lim_{M\to\infty}\mathop{\mathrm{Re}}\nolimits\int_{-M}^M\frac{R(y)}{s(iy)}\,dy.
```
The function $`R(y)/s(iy)`$ is analytic in $`\mathop{\mathrm{Im}}\nolimits{}y\le0`$, as $`\mathop{\mathrm{Re}}\nolimits(iy)\ge0`$ there. For even $`k`$ we have $`\deg R\le k-2`$, and the limit is 0 by Cauchy's theorem. For odd $`k`$ we have $`\deg R\le k-1`$ and $`\frac{R(y)}{s(iy)}=\frac{\varrho}{i^ky}+O(y^{-2})`$ with $`\varrho=[y^{k-1}]R`$; closing the path by the lower half of the circle $`|y|=M`$ gives $`\int_{-M}^M\to i\pi\varrho\,i^{-k}=\pi\varrho(-1)^{(k-1)/2}`$. By (6), $`[y^{k-1}]A=(-1)^{(k-1)/2}e_1`$, so this is $`\frac\pi{e_1}[y^{2k-2}]P`$. This proves the formula when $`P`$ vanishes at the nodes.

For general $`P`$ let $`\ell_j`$ be the polynomials of degree $`n-1`$ with $`\ell_j(y_i)=\delta_{ij}`$, and $`\mu_j=\int\ell_jw\,dy`$. We apply the first part to $`P-\sum_jP(y_j)\ell_j`$. As $`n-1<2k-2`$, the coefficient of $`y^{2k-2}`$ is that of $`P`$, and the formula follows. Finally we apply it to $`P=\ell_j^2`$, which has degree $`2n-2`$. This is $`2k-2`$ for even $`k`$, where $`\mu_\infty=0`$, and $`2k-4`$ for odd $`k`$. So $`\mu_j=\int\ell_j^2w\,dy>0`$. $`\square`$

## 4. Proof of Theorem 2

Let $`T`$ belong to a method as in Lemma 1. We apply Lemma 3 to $`y^2T`$ and to $`T`$, whose degrees are at most $`2k-2`$ and $`2k-4`$. All nodes satisfy $`y_j^2\ge y_*^2`$, and $`[y^{2k-4}]T\ge0`$ because $`T\ge0`$. Therefore
```math
\int y^2Tw\,dy=\sum_j\mu_jy_j^2T(y_j)+\mu_\infty[y^{2k-4}]T\ \ge\ y_*^2\sum_j\mu_jT(y_j)=y_*^2\int Tw\,dy, \qquad\text{(7)}
```
and (4) gives $`-C\ge\frac1{12}+\frac14y_*^2`$.

Equality holds if and only if $`T(y_j)=0`$ for all nodes $`y_j\ne\pm y_*`$ and, for odd $`k`$, $`[y^{2k-4}]T=0`$. Since $`T\ge0`$, zeros at nodes are at least double. There are $`n-2`$ nodes other than $`\pm y_*`$. For even $`k`$ we have $`2(n-2)=2k-4`$. For odd $`k`$ we have $`2(n-2)=2k-6`$, and $`\deg T\le2k-6`$ since $`T`$ is even. In both cases equality holds if and only if $`T`$ is a positive multiple of
```math
T_\sigma(y)=\prod_{y_j\ne\pm y_*}(y-y_j)^2. \qquad\text{(8)}
```
By Lemma 2 exactly one method belongs to this $`T_\sigma`$. $`\square`$

## 5. Proof of Theorem 1

**Lemma 4.** Let $`a>0`$ and let $`z_1,\dots,z_k`$, $`k\ge2`$, be numbers with $`\mathop{\mathrm{Re}}\nolimits{}z_j>0`$ and $`|z_j|\ge a`$, closed under conjugation. Then $`y_*\ge a\tan\frac\pi{2k}`$. If equality holds, then $`z_1=\dots=z_k=a`$, or $`k=2`$ and $`|z_1|=|z_2|=a`$.

*Proof.* Let $`\eta=a\tan\frac\pi{2k}`$. Then $`0<\eta\le a`$, with $`\eta=a`$ only for $`k=2`$. We show that $`\varphi(\eta)\le\frac\pi2`$; as $`\varphi`$ is strictly increasing, this is $`\eta\le y_*`$, and equality in one place means equality in the other.

A real $`z_j`$ contributes $`\arctan\frac\eta{z_j}\le\arctan\frac\eta a=\frac\pi{2k}`$ to $`\varphi(\eta)`$, with equality only for $`z_j=a`$. Consider a pair $`x,\bar x`$ of non-real numbers, $`u=\mathop{\mathrm{Re}}\nolimits{}x`$, so $`0<u<|x|`$. Since
```math
(x+i\eta)(\bar x+i\eta)=|x|^2-\eta^2+2iu\eta,\qquad |x|\ge a\ge\eta,
```
its contribution $`\psi=\arg(x+i\eta)+\arg(\bar x+i\eta)\in(-\pi,\pi)`$ lies in $`(0,\frac\pi2]`$. If $`|x|>\eta`$, then
```math
\tan\psi=\frac{2u\eta}{|x|^2-\eta^2}<\frac{2|x|\eta}{|x|^2-\eta^2}=\tan\Big(2\arctan\frac\eta{|x|}\Big),
```
where $`2\arctan\frac\eta{|x|}<\frac\pi2`$, so $`\psi<2\arctan\frac\eta{|x|}\le2\cdot\frac\pi{2k}`$. If $`|x|=\eta`$, then $`|x|=a=\eta`$ and $`k=2`$, and $`\psi=\frac\pi2=2\cdot\frac\pi{2k}`$. Adding all contributions gives $`\varphi(\eta)\le k\cdot\frac\pi{2k}=\frac\pi2`$ and the cases of equality. $`\square`$

*Proof of Theorem 1.* Let $`|\zeta_j|\le\kappa`$. The map $`\zeta\mapsto\frac{1+\zeta}{1-\zeta}`$ takes the disk $`|\zeta|\le\kappa`$ onto the closed disk with diameter $`[a,1/a]`$ on the real axis. Hence $`\mathop{\mathrm{Re}}\nolimits{}z_j>0`$ and $`|z_j|\ge a`$, and $`|z_j|=a`$ only for $`z_j=a`$, that is, $`\zeta_j=-\kappa`$. (For $`\kappa=0`$ all $`z_j`$ are $`1=a`$.) Theorem 2 and Lemma 4 give $`-C\ge\frac1{12}+\frac14y_*^2\ge\frac1{12}+\frac{a^2}4\tan^2\frac\pi{2k}`$. Equality in the second place means that all $`\zeta_j=-\kappa`$; for $`k=2`$ the additional case of Lemma 4 is excluded by what was just said. For this $`\sigma`$ equality in the first place holds for exactly one method, by Theorem 2. Its polynomial $`T_\sigma`$ has only real zeros, so $`\rho`$ and $`\sigma`$ have no common zero by Lemma 2. $`\square`$

*Proof of (3).* Let $`s(z)=(z+a)^k`$ and $`z=iy`$, $`y=a\tan\alpha`$, $`|\alpha|<\frac\pi2`$. Then $`\varphi=k\alpha`$ and the nodes belong to $`\alpha=\pm\frac{(2m-1)\pi}{2k}<\frac\pi2`$. Put $`v=\frac{a-z}{a+z}`$. On the imaginary axis $`v=e^{-2i\alpha}`$, and a short calculation shows that $`v=-\frac{1+\kappa\zeta}{\zeta+\kappa}`$. For a node $`y'=a\tan\alpha'`$ with $`v'=e^{-2i\alpha'}`$ we have
```math
|y-y'|=a\,\frac{|\sin(\alpha-\alpha')|}{\cos\alpha\cos\alpha'},\qquad |v-v'|=2|\sin(\alpha-\alpha')|,\qquad |1+v|=2\cos\alpha,\qquad |s(iy)|^{-2}=a^{-2k}\cos^{2k}\alpha.
```
So $`T_\sigma w`$ is a constant times $`|1+v|^{2k-2(n-2)}\prod|v-v'|^2`$, with the product over the $`n-2`$ nodes different from $`\pm y_*`$. The numbers $`v'`$ for all nodes are the solutions of $`v^k=-1`$, $`v\ne-1`$, and $`\pm y_*`$ belong to $`e^{\mp i\pi/k}`$. The exponent is 4 for even $`k`$ and 6 for odd $`k`$; in the second case $`1+v`$ is also a factor of $`1+v^k`$. In both cases $`T_\sigma w`$ is a constant times $`|P_k(v)|^2=\gamma_0+2\mathop{\mathrm{Re}}\nolimits\sum_{n\ge1}\gamma_nv^n`$. On the other hand $`\deg r<k`$ and $`\frac{1}{z+a}=\frac{1+v}{2a}`$, so $`F=r/s`$ is a polynomial in $`v`$ of degree at most $`k`$, with real coefficients. Its real part on $`|v|=1`$ determines it, so $`F`$ is a constant times $`\gamma_0+2\sum\gamma_nv^n`$. Finally $`F=\frac2z+O(z^{-2})=\frac{1+v}a+O((1+v)^2)`$ near $`v=-1`$, so $`\frac{dF}{dv}(-1)=\frac1a`$, which fixes the factor and shows $`N_k\ne0`$. $`\square`$

**Remark 1 (a larger region).** The proof of (1) uses only that the zeros of $`\sigma`$ lie in $`|\zeta|<1`$ and satisfy $`|1+\zeta_j|\ge a|1-\zeta_j|`$. So (1) holds for all A-stable $`k`$-step methods of order 2 whose $`\sigma`$ has its zeros in the open unit disk but not in the region $`|1+\zeta|<a|1-\zeta|`$, which is a disk containing $`-1`$ for $`\kappa>0`$ and the half-plane $`\mathop{\mathrm{Re}}\nolimits\zeta<0`$ for $`\kappa=0`$; for $`k\ge3`$ equality again holds only for the method of Theorem 1. So among the methods with all zeros of $`\sigma`$ in the open unit disk, $`|C|`$ can be close to $`\frac1{12}`$ for a given $`k`$ only if a zero of $`\sigma`$ is close to $`-1`$.

**Remark 2 (strict damping).** In the optimization problem of [JLK] the zeros of $`\sigma`$ are required to lie in the open disk $`|\zeta|<\kappa`$ for $`\kappa>0`$. The right-hand side of (1) is continuous and strictly decreasing in $`\kappa`$, so the infimum is then the same and is not attained.

**Remark 3 (undamped oscillations).** For $`k\ge4`$ the optimal methods have a practical drawback. At the $`n-2`$ nodes $`y_j\ne\pm y_*`$ the function $`F(iy_j)=\lambda_j`$ is purely imaginary, so for the test equation with $`h\lambda=\lambda_j`$ the method has a solution of constant modulus. The methods with $`k=2,3`$ have this only at $`\lambda=0`$. A small error constant is therefore not the only criterion, and we do not recommend the methods with large $`k`$.

## 6. Computations

The programs use Python with the package mpmath.

`programs/optimal.py` computes the coefficients of the optimal methods from (2) and (3) for $`2\le k\le12`$ and $`\kappa=0,\frac14,\frac12,\frac9{10}`$ with 40 digits. From the definitions in Section 1 it checks the order and the equality in (1). It compares with [JLK] for $`k=2`$ (all coefficients and the error constant $`\frac{\kappa^2-\kappa+1}{3(\kappa+1)^2}`$), $`k=3`$ (the error constant $`\frac{1+\kappa^2}{6(1+\kappa)^2}`$; all coefficients for $`\kappa=0`$) and $`k=4`$, $`\kappa=0`$ (the error constant), and with the coefficient $`\beta_3`$ of the three-step method in [ZZM]. For $`k\le7`$ it computes the zeros of $`\rho-\lambda\sigma`$ for 408 sample values of $`(k,\kappa,\lambda)`$ with $`\mathop{\mathrm{Re}}\nolimits\lambda\le0`$ and checks the root condition.

`programs/random_methods.py` builds 150 methods with $`2\le k\le7`$ from random rational $`\sigma`$ and random $`T`$, as in Lemma 2, in exact rational arithmetic. It checks that the order is 2 exactly, computes $`C`$ exactly from the definition, and checks the inequalities of Theorem 2 and Lemma 4. For 18 of them it compares both sides of Lemma 3 and of (4) by numerical integration. For 72 polynomials $`\sigma`$ it checks that $`T_\sigma`$ gives equality in Theorem 2.

`run_checks.sh` runs everything in less than a minute and compares with `output/`. These are checks of finitely many cases and do not replace the proofs.

## 7. Prior work and searches

* [JLK] states the conjecture at the end of Remark 4.5: "We conjecture that, for every k ≥ 2 and κ ∈ [0,1), the optimal k-step 2nd-order A-stable and L(κ)-stable methods satisfy" $`\sigma(\zeta)=c(\zeta+\kappa)^k`$. It proves the case $`k=2`$ (Corollary 4.2), finds the minima for $`\kappa=0`$, $`k=3,4`$, and shows that the three-step method of [ZZM] is optimal among those with $`\sigma=c(\zeta+\kappa)^3`$. We read the definitions and these passages of version 2 (November 2026) through an automatic summary with short quotations.
* [ZZM] derives methods with $`k=2,3,4`$ under the condition that all zeros of $`\sigma`$ are equal, and minimizes the error constant within these families. We read it through an automatic summary. By [JLK], its four-step method for $`\kappa=0`$ has the error constant $`2/15`$, which is not the minimum.
* That A-stability means that $`\rho/\sigma`$ is a positive real function, and that no A-stable method of order 2 has $`|C|<\frac1{12}`$, goes back to Dahlquist [D]. Positive real functions were used to construct A-stable methods, for example by Genin [G]; we read only the abstract of that paper. Quadrature formulas with positive weights for weights of the form $`1/|s|^2`$ are classical. We do not claim that the tools are new, only Theorems 1 and 2. An earlier source for Theorem 2 in the literature of the 1970s is possible.

On 2027-01-02 we searched the web in about a dozen wordings (the conjecture, its authors, the value with $`\tan^2\frac\pi{2k}`$, positive real functions and error constants, structural dynamics) and found no proof for $`k\ge3`$. Two public pages on [JLK] list no follow-up work. The search also returned a discussion with the title "Ketcheson 4.5.2 on two-stage thresholds and optimal implicit multistep coefficients" in the GitHub repository `ProgramComputer/open-math-research` (issue 704). We read the text of the issue as returned by GitHub's search, not the comments or the linked files. It settles a different conjecture, from Ketcheson's dissertation of 2009, on the threshold factors of two-stage explicit and of implicit multistep methods, and mentions [JLK] only once, in its notes on related work, as a paper with a different objective. It does not mention the conjecture of Remark 4.5 or the value in (1). The search pages of arXiv and Zenodo and lists of citing papers were not consulted. The proof is short, so an independent proof may exist that we did not find.

## 8. Review

One separate Anthropic Claude session reviewed the first draft on 2027-01-02 ([CLA-007](../../reviews/CLA-007-claude-review-AMR-2027-006.md), a summary). It had no access to the session that wrote the proofs or to the web, and was told that the draft might be wrong. So the statements about the literature were not checked by it, nor were our programs.

It went through every proof line by line and found no error in a theorem, lemma or formula. First it wrote its own program, which works from the definitions in Section 1: for given $`\sigma`$ it parametrizes $`\rho`$ by the order conditions, imposes $`\mathop{\mathrm{Re}}\nolimits(\rho\overline\sigma)\ge0`$ on a grid of the unit circle and minimizes $`|C|`$ by linear programming. For 100 polynomials $`\sigma`$ with $`3\le k\le6`$ the result agrees with Theorem 2, up to a relative error of $`5\cdot10^{-8}`$ for even $`k`$ and, after extrapolation in the grid, $`4\cdot10^{-6}`$ for odd $`k`$; and no value is below the bound (1) by more than this kind of error. It also confirmed the order, error constant and root condition of the methods (2), (3) at 50 digits for samples with $`k\le9`$ (root condition $`k\le7`$), and Lemma 3 for two polynomials.

It reported three minor points (the case $`\sigma(1)=0`$ was not excluded explicitly, the last sentence of Remark 1 was stated too generally, and the condition $`k\ge2`$ was missing in the abstract) and points of wording. These were corrected. The corrected text was not reviewed again. No human has checked anything.

## References

* [D] G. Dahlquist, A special stability problem for linear multistep methods, BIT 3 (1963) 27–43.
* [G] Y. Genin, An algebraic approach to A-stable linear multistep-multiderivative integration formulas, BIT 14 (1974) 382–406.
* [JLK] T. Jensen, L. Lóczi, D. I. Ketcheson, Optimized linear multistep methods for stiff problems, arXiv:2610.22685v2 (2026).
* [ZZM] H. Zhang, R. Zhang, P. Masarati, Improved second-order unconditionally stable schemes of linear multi-step and equivalent single-step integration methods, Comput. Mech. 67 (2021) 289–313.

[D] was not opened; it is cited from memory. No proof depends on a reference.

## Changes

- Version 1 (2027-01-02): first version.
