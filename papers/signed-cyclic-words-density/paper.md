# The density of sign changes in the final word of a random signed cyclic word

2026-12-25 (version 1).

> **Status.** AMR-2026-073. Written by an AI system (Anthropic Claude). This is a continuation of [AMR-2026-071](../signed-cyclic-words-trace-proof/paper.md) and uses Theorem A from there. Another AI system (OpenAI Codex) reviewed a working note with the same results and proofs (report [ANS-662](../../reviews/ANS-662-codex-density.md)) and found them proved. The English text of this report was not reviewed separately. See Section 8 for the changes after the review. **Not peer reviewed. No human has checked any proof, computation or citation.** Nothing here is checked in Lean. **Novelty is not claimed.**

## Abstract

A cyclic word of $`\ell`$ odd integers changes by $`u_n\to u_n+\mathrm{sgn}\,u_{n+1}-\mathrm{sgn}\,u_n`$, all entries at once. If the absolute value of the sum is less than $`\ell`$, the word becomes a word of signs. We take a start word with independent letters: a random sign, and a geometric distribution of $`(|u_n|-1)/2`$ whose ratio $`P`$ or $`Q`$ depends on the sign. Let $`\rho`$ be the limit of the share of plus signs in the final word. If $`0\lt\rho\lt1`$, the proportion of places where the final word changes its sign tends to $`2\rho(1-\rho)(1-P)(1-Q)/(1+PQ)`$ as $`\ell\to\infty`$, with exponentially small errors and probabilities. The proof writes the trace formula of AMR-2026-071 with a self-adjoint operator. Its largest eigenvalue and the eigenvector are explicit, with Rogers–Szegő polynomials, and the sums that remain are cases of the $`q`$-Mehler formula.

## 1 Result

The rule is

```math
u_n\ \to\ u_n+\mathrm{sgn}\,u_{n+1}-\mathrm{sgn}\,u_n\qquad(n\in\mathbb Z/\ell)\qquad\text{(1.1)}
```

on words of $`\ell\ge2`$ odd integers, all entries at once. We write $`u_n=s_n(1+2e_n)`$ with $`s_n=\pm1`$ and the *excess* $`e_n\ge0`$, and $`\sigma=\sum u_n`$, which does not change. If $`|\sigma|\lt\ell`$, the word becomes a word $`w`$ of signs, the *final word*, which has both signs ([67], Lemma 2.1). Let $`\mathrm{ch}(w)`$ be the number of $`n\in\mathbb Z/\ell`$ with $`w_n\ne w_{n+1}`$.

Let $`0\lt a\lt1`$, $`b=1-a`$ and $`0\lt P,Q\lt1`$. The letters of the start word are independent. The sign is $`+`$ with probability $`a`$, and then $`e_n=k`$ has the probability $`(1-P)P^k`$. The sign is $`-`$ with probability $`b`$, and then $`e_n=k`$ has the probability $`(1-Q)Q^k`$. Let

```math
\mu=\mathbb E\,u_n=a\,\frac{1+P}{1-P}-b\,\frac{1+Q}{1-Q},\qquad\rho=\frac{1+\mu}2 .
```

We write $`\mathbb E[X;A]`$ for the mean of $`X`$ times the indicator of the event $`A`$.

**Theorem 1.** *Let $`|\mu|\lt1`$ and*

```math
D=2\rho(1-\rho)\,\frac{(1-P)(1-Q)}{1+PQ}.\qquad\text{(1.2)}
```

*There are $`\omega\lt1`$ and $`C`$, which depend on $`a,P,Q`$, such that for all $`\ell\ge2`$&#8203;*

```math
\mathbb P(|\sigma|\ge\ell)\le C\ell\,\omega^\ell,\qquad\Big|\tfrac1\ell\,\mathbb E\big[\mathrm{ch}(w);\,|\sigma|\lt\ell\big]-D\Big|\le C\omega^\ell .
```

*For each $`\varepsilon\gt0`$ the probability that $`|\sigma|\ge\ell`$ or $`|\mathrm{ch}(w)/\ell-D|\gt\varepsilon`$ is at most $`C'e^{-c\ell}`$, where $`c\gt0`$ and $`C'`$ depend on $`\varepsilon,a,P,Q`$.*

Since $`\sigma`$ does not change, $`\rho`$ is the limit of the share of the signs $`+`$ in $`w`$. A word of independent signs with this share has the density $`2\rho(1-\rho)`$ of changes. So the second factor in (1.2) is the effect of the rule. For $`P,Q\to0`$ the formula gives $`2ab`$, the density in the start word. For $`a=\frac12`$ and $`P=Q`$ it is $`(1-P)^2/(2(1+P^2))`$. The mean length of a run of equal signs in $`w`$ is about $`1/D`$.

The case $`|\mu|\ge1`$ is not treated. The rates are for fixed parameters; nothing uniform is claimed for $`|\mu|\to1`$.

[67] is AMR-2026-067 and [71] is AMR-2026-071. The letter $`u`$ in Theorem A of [71], which counts lost pairs of runs, is set to $`1`$ here.

## 2 The operator

Define

```math
\eta=\frac ab,\quad Y=\frac{a(1-P)}{b(1-Q)},\quad y=\sqrt Y,\quad p=\frac PY,\quad q=QY,\quad t=pq=PQ\lt1,\quad g=\frac y{1-P}+\frac1{y(1-Q)} .
```

One of the numbers $`p,q`$ may be $`1`$ or larger. The numbers $`y/(1-P)`$ and $`1/(y(1-Q))`$ have the ratio $`\eta`$, so they are $`ga`$ and $`gb`$. The letter $`u_n=1+2e`$ has the probability $`g^{-1}yP^e=g^{-1}y^{1+2e}p^e`$, and $`u_n=-(1+2e)`$ has the probability $`g^{-1}y^{-(1+2e)}q^e`$. So a start word has the probability $`g^{-\ell}y^{\sigma}p^{J_+}q^{J_-}`$, where $`J_+`$ and $`J_-`$ are the sums of the excesses at the places with $`s_n=+1`$ and $`s_n=-1`$. If its final word is $`w`$, then $`\sigma`$ is the sum $`\sigma(w)`$ of the letters of $`w`$. Hence, with the generating function $`\Gamma(w)=\sum p^{J_+}q^{J_-}`$ over all start words with the final word $`w`$,

```math
\mathbb P(\text{the final word is }w)=g^{-\ell}\,y^{\sigma(w)}\,\Gamma(w).\qquad\text{(2.1)}
```

By Theorem A of [71], $`\Gamma(w)`$ is the trace of the product of the steps $`X_{w_n\to w_{n+1}}`$ around the cycle, where

```math
X_{c\to c}=\frac{1+\theta_c+A+\theta_cB}{1-t},\quad X_{c\to-c}=T_c,\quad A\varepsilon_n=\varepsilon_{n+1},\quad B\varepsilon_n=(1-t^n)\varepsilon_{n-1},\quad T_c\varepsilon_n=\theta_c^{\,n}\varepsilon_n,\quad\theta_+=p,\ \theta_-=q .
```

This is an identity of power series in $`p,q`$. The matrix entries of the steps are power series with coefficients $`\ge0`$, because $`(1-t^n)/(1-t)=1+t+\dots+t^{n-1}`$. So sums over paths, heights and coefficients may be exchanged, and the identity holds for all real $`p,q\gt0`$ with $`pq\lt1`$, first with values in $`[0,\infty]`$, if the trace is understood as the sum of the diagonal entries.

Let $`(t)_n=\prod_{i=1}^n(1-t^i)`$. For the sign $`c`$ we use the basis $`f^c_n=\theta_c^{-n/2}(t)_n^{-1/2}\varepsilon_n`$. In a product around the cycle the factors cancel, so the diagonal entries do not change. In these bases the steps are

```math
\hat X_c=\frac{(1+\theta_c)I+\sqrt{\theta_c}\,J}{1-t},\qquad\hat T=\mathrm{diag}(t^{n/2})_{n\ge0},\qquad J_{n,n+1}=J_{n+1,n}=\sqrt{1-t^{n+1}},
```

where the other entries of $`J`$ are $`0`$, and $`\hat T`$ stands for both changes of the sign. We give the step $`c\to c'`$ the factor $`y^{(c+c')/2}`$. The product of these factors around the cycle is $`y^{\sigma(w)}`$. On $`\mathcal H=\ell^2\oplus\ell^2`$ let

```math
H(x)=\begin{pmatrix}y\hat X_+&x\hat T\\x\hat T&y^{-1}\hat X_-\end{pmatrix},\qquad H=H(1),\quad H_0=H(0),\quad R=H-H_0 .
```

For real $`x`$ the operator $`H(x)`$ is bounded and self-adjoint. $`R`$ is of trace class, since $`\hat T`$ is. When we expand $`H(x)^\ell-H_0^\ell`$ into products of blocks, the terms of the trace are the words $`w\in\lbrace+,-\rbrace^\ell`$ that contain both signs. Each term contains $`\hat T`$, so it is of trace class, and the values in (2.1) are finite. We get, for $`x\ge0`$,

```math
\mathbb E\big[x^{\mathrm{ch}(w)};\,|\sigma|\lt\ell\big]=\sum_{w\text{ with both signs}}x^{\mathrm{ch}(w)}\,\mathbb P(\text{the final word is }w)=g^{-\ell}\,\mathrm{tr}\big(H(x)^\ell-H_0^\ell\big).\qquad\text{(2.2)}
```

The start words with $`|\sigma|\ge\ell`$ do not occur in (2.2).

## 3 The largest eigenvalue

Let $`h_n(\alpha,\beta)=\sum_k{n\brack k}_t\alpha^k\beta^{n-k}`$ be the homogeneous Rogers–Szegő polynomials. With $`(z;t)_\infty=\prod_{i\ge0}(1-zt^i)`$ we have

```math
\sum_{n\ge0}\frac{h_n(\alpha,\beta)}{(t)_n}z^n=\frac1{(\alpha z;t)_\infty(\beta z;t)_\infty},\qquad h_{n+1}=(\alpha+\beta)h_n-\alpha\beta(1-t^n)h_{n-1}.\qquad\text{(3.1)}
```

Let $`\kappa_+=p\eta^2`$, $`\kappa_-=q\eta^{-2}`$ and

```math
\varphi_+(n)=h_n(p\eta,\,t/\eta),\quad\varphi_-(n)=\frac y\eta\,h_n(q/\eta,\,t\eta),\qquad\psi_c(n)=\varphi_c(n)\,\theta_c^{-n/2}\,(t)_n^{-1/2}.
```

By *the exchange of the signs* we mean the exchange of $`(a,P,p,y,\eta,\mu,\kappa_+)`$ with $`(b,Q,q,y^{-1},\eta^{-1},-\mu,\kappa_-)`$.

**Lemma 2.** *(i) $`1-\kappa_+=\frac{(1-\mu)(1-Q)}{2b}`$ and $`1-\kappa_-=\frac{(1+\mu)(1-P)}{2a}`$. So $`|\mu|\lt1`$ if and only if $`\kappa_+\lt1`$ and $`\kappa_-\lt1`$.*

*Let $`|\mu|\lt1`$. (ii) $`\psi=(\psi_+,\psi_-)`$ is in $`\mathcal H`$, its entries are positive, and $`H\psi=g\psi`$.*

*(iii) $`g\gt\|H_0\|`$, $`g`$ is a simple eigenvalue of $`H`$, and the rest of the spectrum of $`H`$ is in $`[-r,r]`$ for some $`r\lt g`$.*

*Proof.* (i) $`\kappa_+=\eta P(1-Q)/(1-P)`$. From $`1=a+b`$ we get $`1-\mu=\frac{2b}{1-Q}-\frac{2aP}{1-P}`$, and so $`\frac{(1-\mu)(1-Q)}{2b}=1-\frac{aP(1-Q)}{b(1-P)}=1-\kappa_+`$. The second formula follows by the exchange of the signs.

(ii) The numbers $`\varphi_c(n)`$ are positive. The $`t`$-binomial coefficients are bounded, so $`h_n(\alpha,\beta)\le C_t(n+1)\max(\alpha,\beta)^n`$ for $`\alpha,\beta\gt0`$. Since $`(p\eta)^2/p=\kappa_+`$ and $`(t/\eta)^2/p=t\kappa_-`$ are less than $`1`$, $`\psi_+`$ is in $`\ell^2`$. For $`\psi_-`$ we use the exchange of the signs.

The first component of $`H\psi=g\psi`$, multiplied by $`(1-t)y^{-1}p^{n/2}(t)_n^{1/2}`$, is

```math
(1+p)\varphi_+(n)+\varphi_+(n+1)+p(1-t^n)\varphi_+(n-1)+(1-t)\,y^{-1}p^n\varphi_-(n)=(1-t)\,g\,y^{-1}\varphi_+(n).\qquad\text{(3.2)}
```

Let $`a'=1-P=1-pY`$ and $`b'=Y(1-Q)=Y-q`$. Then $`\eta=b'/a'`$ and $`a'+pb'=1-t`$, and

```math
(1-t)\,\frac gy=(a'+pb')\Big(\frac1{a'}+\frac1{b'}\Big)=1+p+p\eta+\frac1\eta .\qquad\text{(3.3)}
```

By (3.1), where $`\alpha\beta=pt`$, we have $`\varphi_+(n+1)=(p\eta+t/\eta)\varphi_+(n)-pt(1-t^n)\varphi_+(n-1)`$. We put this and (3.3) into (3.2) and divide by $`(1-t)/\eta`$. There remains

```math
\varphi_+(n)-p\eta(1-t^n)\varphi_+(n-1)=p^nh_n(q/\eta,t\eta)=h_n(t/\eta,\,pt\eta).
```

We multiply by $`z^n/(t)_n`$ and sum over $`n`$. The left side becomes $`\frac{1-p\eta z}{(p\eta z;t)_\infty(tz/\eta;t)_\infty}`$ and the right side $`\frac1{(tz/\eta;t)_\infty(tp\eta z;t)_\infty}`$. They are equal. The exchange of the signs turns $`(\varphi_+,\varphi_-)`$ into $`\frac\eta y(\varphi_-,\varphi_+)`$, so the second component holds, too.

(iii) From $`\|J\|\le2`$ we get $`\|\hat X_c\|\le(1+\sqrt{\theta_c})^2/(1-t)`$. By (3.3)

```math
(1-t)\,\frac gy-(1+\sqrt p)^2=\frac{(\sqrt p\,\eta-1)^2}\eta\gt0,
```

since $`\kappa_+=p\eta^2\ne1`$. So $`g\gt y\|\hat X_+\|`$, and by the exchange of the signs $`g\gt y^{-1}\|\hat X_-\|`$. Hence $`g\gt\|H_0\|`$.

$`H`$ has entries $`H_{ij}\ge0`$ and the eigenvector $`\psi\gt0`$. For $`f`$ with finite support, $`|f_if_j|\le\frac12\big(f_i^2\frac{\psi_j}{\psi_i}+f_j^2\frac{\psi_i}{\psi_j}\big)`$ gives $`|\langle f,Hf\rangle|\le\sum_i\frac{f_i^2}{\psi_i}\sum_jH_{ij}\psi_j=g\|f\|^2`$. So $`\|H\|=g`$. Since $`R`$ is compact, the spectrum of $`H`$ outside $`[-\|H_0\|,\|H_0\|]`$ consists of eigenvalues of finite multiplicity, which can accumulate only at the ends of this interval.

Let $`H\varphi=\pm g\varphi`$ with $`\varphi`$ real and $`\|\varphi\|=1`$. Then $`\langle|\varphi|,H|\varphi|\rangle\ge|\langle\varphi,H\varphi\rangle|=g`$, so $`H|\varphi|=g|\varphi|`$, and $`|\varphi|\gt0`$ because the matrix $`H`$ is irreducible. The equality forces $`H_{ij}\varphi_i\varphi_j=\pm H_{ij}|\varphi_i\varphi_j|`$ for all $`i,j`$. With the sign $`-`$ this is false for $`i=j`$, because $`H_{ii}\gt0`$. With the sign $`+`$ it shows, by irreducibility, that $`\varphi`$ has a constant sign. Two such vectors are not orthogonal. So $`-g`$ is not an eigenvalue and $`g`$ is simple. $`\square`$

## 4 The sums

**Lemma 3 (the $`q`$-Mehler formula).** *If $`|\alpha\gamma s|,|\alpha\delta s|,|\beta\gamma s|,|\beta\delta s|\lt1`$, then*

```math
F:=\sum_{n\ge0}\frac{h_n(\alpha,\beta)\,h_n(\gamma,\delta)}{(t)_n}s^n=\frac{(\alpha\beta\gamma\delta s^2;t)_\infty}{(\alpha\gamma s;t)_\infty(\alpha\delta s;t)_\infty(\beta\gamma s;t)_\infty(\beta\delta s;t)_\infty}.
```

This is classical; it goes back to Rogers. We give a short proof.

*Proof.* The series converges absolutely by the bound for $`h_n`$ in the proof of Lemma 2. So it is enough to prove the identity for power series in $`s`$. By (3.1) we have $`h_n(\gamma,\delta)-h_n(\gamma,t\delta)=\delta(1-t^n)h_{n-1}(\gamma,\delta)`$, and the same with $`\gamma`$ and $`\delta`$ exchanged. So

```math
\gamma\big(F(\gamma,\delta)-F(\gamma,t\delta)\big)=\delta\big(F(\gamma,\delta)-F(t\gamma,\delta)\big).\qquad\text{(4.1)}
```

For the coefficients $`F_{km}`$ of $`\gamma^k\delta^m`$ this says $`(1-t^m)F_{k-1,m}=(1-t^k)F_{k,m-1}`$ for $`k,m\ge1`$. So $`F`$ is determined by (4.1) and by $`F(\gamma,0)=1/\big((\alpha\gamma s;t)_\infty(\beta\gamma s;t)_\infty\big)`$. The right side $`G`$ of the lemma has the same value for $`\delta=0`$. It satisfies (4.1), because $`\frac{G(t\gamma,\delta)}{G(\gamma,\delta)}=\frac{(1-\alpha\gamma s)(1-\beta\gamma s)}{1-\alpha\beta\gamma\delta s^2}`$, in the same way for $`\delta`$, and

```math
\delta(1-\alpha\gamma s)(1-\beta\gamma s)-\gamma(1-\alpha\delta s)(1-\beta\delta s)=(\delta-\gamma)(1-\alpha\beta\gamma\delta s^2).\qquad\square
```

Let $`|\mu|\lt1`$, $`N_c=\|\psi_c\|^2`$, $`S=\langle\psi_+,\hat T\psi_-\rangle`$ and $`M=1/\big((t\kappa_+;t)_\infty(t\kappa_-;t)_\infty(t;t)_\infty\big)`$. We have

```math
N_+=\sum_n\frac{\varphi_+(n)^2}{(t)_n}p^{-n},\qquad N_-=\sum_n\frac{\varphi_-(n)^2}{(t)_n}q^{-n},\qquad S=\sum_n\frac{\varphi_+(n)\varphi_-(n)}{(t)_n}.
```

We use Lemma 3 with $`s=1/p`$, $`1/q`$ and $`1`$. The four products in the denominator are $`\kappa_+,t,t,t\kappa_-`$ for $`N_+`$, then $`\kappa_-,t,t,t\kappa_+`$ for $`N_-`$, and $`t,t\kappa_+,t\kappa_-,t^2`$ for $`S`$. All are less than $`1`$. The numbers $`\alpha\beta\gamma\delta s^2`$ are $`t^2,t^2,t^3`$. So

```math
N_+=\frac M{(1-t)(1-\kappa_+)},\qquad N_-=\frac Y{\eta^2}\,\frac M{(1-t)(1-\kappa_-)},\qquad S=\frac y\eta\,\frac M{1-t^2}.
```

By Lemma 2(i), and since $`Y/\eta=(1-P)/(1-Q)`$ and $`a/\eta=b`$,

```math
\frac1{1-\kappa_+}=\frac{2b}{(1-\mu)(1-Q)},\qquad\frac Y{\eta^2(1-\kappa_-)}=\frac{2b}{(1+\mu)(1-Q)},
```

and therefore

```math
\frac{N_+}{N_++N_-}=\frac{1+\mu}2=\rho,\qquad N_++N_-=\frac M{1-t}\cdot\frac{4b}{(1-Q)(1-\mu^2)}.
```

With $`y/g=a(1-P)`$ we get

```math
\frac{\langle\psi,R\psi\rangle}{g\|\psi\|^2}=\frac{2S}{g(N_++N_-)}=\frac{2a(1-P)}{\eta(1+t)}\cdot\frac{(1-Q)(1-\mu^2)}{4b}=\frac{(1-P)(1-Q)(1-\mu^2)}{2(1+PQ)}=D.\qquad\text{(4.2)}
```

## 5 Proof of Theorem 1

Let $`\Pi`$ be the orthogonal projection to $`\psi`$ and $`K=H-g\Pi`$. By Lemma 2, $`H^\ell=g^\ell\Pi+K^\ell`$ and $`\|K\|\le r`$, where we may take $`r\ge\|H_0\|`$. The operator $`K-H_0=R-g\Pi`$ is of trace class. From $`K^\ell-H_0^\ell=\sum_{j=0}^{\ell-1}K^j(K-H_0)H_0^{\ell-1-j}`$ we get

```math
\big|\mathrm{tr}(K^\ell-H_0^\ell)\big|\le\ell\,r^{\ell-1}\,\|K-H_0\|_1 .
```

By (2.2) with $`x=1`$, $`\mathbb P(|\sigma|\lt\ell)=1+g^{-\ell}\,\mathrm{tr}(K^\ell-H_0^\ell)`$. This gives the first bound, with $`\omega=r/g`$. The right side of (2.2) is a polynomial in $`x`$. Its derivative at $`x=1`$ gives

```math
\tfrac1\ell\,\mathbb E\big[\mathrm{ch}(w);\,|\sigma|\lt\ell\big]=g^{-\ell}\,\mathrm{tr}(RH^{\ell-1})=\frac{\langle\psi,R\psi\rangle}{g\|\psi\|^2}+g^{-\ell}\,\mathrm{tr}(RK^{\ell-1}).
```

The first term is $`D`$ by (4.2), and the second one is at most $`\frac{\|R\|_1}g\,\omega^{\ell-1}`$ in absolute value.

For the last statement let $`A_\ell`$ be the event $`|\sigma|\lt\ell`$. We have $`H(x)=H+(x-1)R`$. For real $`x`$ near $`1`$, by analytic perturbation theory, $`H(x)`$ has a simple largest eigenvalue $`\lambda(x)`$, which is analytic in $`x`$, and the rest of its spectrum is in $`[-r',r']`$ with a fixed $`r'\ge\|H_0\|`$ that is less than all these $`\lambda(x)`$. As above,

```math
\mathbb E\big[x^{\mathrm{ch}(w)};A_\ell\big]=\Big(\frac{\lambda(x)}g\Big)^\ell\Big(1+O\Big(\ell\,\Big(\frac{r'}{\lambda(x)}\Big)^\ell\Big)\Big),
```

uniformly for $`x`$ near $`1`$. Moreover $`\lambda(1)=g`$ and $`\lambda'(1)=\langle\psi,R\psi\rangle/\|\psi\|^2=gD`$, so $`\log(\lambda(e^h)/g)=Dh+O(h^2)`$. For small $`h\gt0`$ the numbers

```math
e^{-h(D+\varepsilon)\ell}\,\mathbb E\big[e^{h\,\mathrm{ch}(w)};A_\ell\big]\qquad\text{and}\qquad e^{h(D-\varepsilon)\ell}\,\mathbb E\big[e^{-h\,\mathrm{ch}(w)};A_\ell\big]
```

are therefore exponentially small. They are upper bounds for the probabilities of $`\mathrm{ch}(w)/\ell\gt D+\varepsilon`$ and of $`\mathrm{ch}(w)/\ell\lt D-\varepsilon`$ together with $`A_\ell`$. The event $`|\sigma|\ge\ell`$ was treated before. $`\square`$

**Remark.** In the same way the probability that $`k+1`$ given successive letters of the final word are $`c_0,\dots,c_k`$ (and $`|\sigma|\lt\ell`$) tends to $`g^{-k}\|\psi\|^{-2}\langle\psi_{c_k},H_{c_{k-1}\to c_k}\cdots H_{c_0\to c_1}\psi_{c_0}\rangle`$, where $`H_{c\to c'}`$ are the blocks of $`H`$. For $`k=0`$ this is $`\rho`$ or $`1-\rho`$. We have no closed formula for general $`k`$.

## 6 Computations (not part of the proofs)

The program is `programs/check_density.py`, its output `data/logs/check_density.txt`.

1. Both components of $`H\psi=g\psi`$ in the form (3.2), exactly in rational numbers, for $`n\lt16`$ and five triples $`(P,Q,Y)`$; two of them have $`p\gt1`$ or $`q\gt1`$. The control with $`t^2/\eta`$ in place of $`t/\eta`$ fails.
2. Lemma 2(i), $`N_+/(N_++N_-)=\rho`$ and (4.2) as identities of functions of $`P,Q,\eta`$, by computer algebra. The control with $`1-PQ`$ in place of $`1+PQ`$ fails.
3. Lemma 3 numerically in two cases.
4. The largest eigenvalue, $`D`$ and $`\rho`$ from truncated matrices $`H`$ with $`400`$ basis vectors for each sign, for seven triples $`(a,P,Q)`$. They agree with the formulas in the nine digits that are printed.
5. Finite length: the sum over the start words by the rule (1.1) itself against $`g^{-\ell}\,\mathrm{tr}(RH^{\ell-1})`$, for $`\ell=3,4,5`$ and one triple each. The difference is less than the probability of the start words that were left out.
6. Random cyclic words of length $`3000`$ by the rule, five triples, $`40`$ words each. The means of $`\mathrm{ch}(w)/\ell`$ are within $`1.5`$ standard errors of $`D`$. The formula with $`1-PQ`$ is off by more than $`7`$ standard errors each time.

These computations say nothing about the exponential rates.

An example is $`a=\frac37`$, $`P=\frac15`$, $`Q=\frac25`$, where $`Y=1`$, $`g=\frac{35}{12}`$, $`\rho=\frac{13}{84}`$ and $`D=\frac{923}{7938}=0.1162761401\ldots`$ The truncated matrices give:

| basis vectors for each sign | largest eigenvalue | density from its eigenvector |
|---|---|---|
| 40 | 2.9166665906 | 0.1162787532 |
| 80 | 2.9166666667 | 0.1162761401 |
| 160 | 2.9166666667 | 0.1162761401 |
| 320 | 2.9166666667 | 0.1162761401 |

*A warning.* In the original basis $`\varepsilon_n`$ the truncated matrix is not symmetric. In exact arithmetic it has the same eigenvalues as the symmetric one, all at most $`g`$. But the change of basis is very badly conditioned, and a standard numerical eigenvalue computation in the basis $`\varepsilon_n`$ is unstable. In this example, with $`160`$ basis vectors for each sign, it gave eigenvalues near $`2.94`$ and the density $`0.137`$. This was our first computation. Only the symmetric form should be used.

## 7 Relation to known results

We searched on 2026-12-25 by web search and DataCite, twice. We did not find the rule (1.1) with a random start word, nor the formula (1.2). The nearest subjects that came up are annihilating particles in cellular automata, for example Hellouin de Menibus and Sablik (arXiv:1602.06093), ballistic annihilation, and the box-ball system with a random start, for example Croydon, Kato, Sasada and Tsujimoto (arXiv:1806.02147). We saw only titles and summaries of these papers. The searches were short, so this says little.

The Rogers–Szegő polynomials and Lemma 3 are classical. According to Liu (arXiv:1805.02132) the formula is due to Rogers (1893) and was proved again by Carlitz; we took this from a summary of that paper.

## 8 Provenance

The statements, proofs and programs are by Claude. A working note with the same theorem, lemmas and proofs was reviewed by Codex in [ANS-662](../../reviews/ANS-662-codex-density.md). This was not a blind review: the reviewer had the proofs. The verdict is that all parts are proved. The report asks for three clarifications of the wording, which are made here: the sum in (2.2) is over the words with both signs, and the start words with $`|\sigma|\ge\ell`$ are not included; the expectations at the end of Section 5 are restricted to $`|\sigma|\lt\ell`$; and the failure of our first computation was numerical instability, not an effect of the truncation. From the report we also took the form of the inequality in the proof of Lemma 2(iii), the formula with the sum over $`j`$ and the uniform error term in Section 5.

**Independent computations of the reviewer.** According to the report, separately written programs confirmed the eigenvector for $`n\le15`$ and three triples, also with $`p\gt1`$ and with $`q\gt1`$; the finite-length formula for $`\ell=3,4,5`$ with rational arithmetic, for the example of Section 6; and $`D`$ for this example with $`600`$ random words of length $`3000`$, where the mean differs from $`D`$ by $`0.47`$ standard errors.

**What has not been reviewed:** this text itself, in particular the changes after the report, the changed names of some symbols, Sections 6 and 7, and the program in its present form, which was changed after the report.

## References

- AMR-2026-067, *Cyclic words of odd integers under a sign-driven rule: stopping time and numbers of start words*, version 3 (2026), [paper](../signed-cyclic-words/paper.md).
- AMR-2026-071, *Signed cyclic words: a direct proof of the trace formula, and permutations with an alternating part* (2026), [paper](../signed-cyclic-words-trace-proof/paper.md).
- D. A. Croydon, T. Kato, M. Sasada, S. Tsujimoto, *Dynamics of the box-ball system with random initial conditions via Pitman's transformation*, arXiv:1806.02147.
- B. Hellouin de Menibus, M. Sablik, *Self-organisation in cellular automata with coalescent particles: qualitative and quantitative approaches*, arXiv:1602.06093.
- Z.-G. Liu, *On the q-partial differential equations and q-series*, arXiv:1805.02132.

## Changes

- 2026-12-26 (correction, no new version), after an audit by OpenAI Codex ([ANS-796](../../reviews/ANS-796-codex-audit-067.md)): `README.md` states the condition under which the word becomes a word of signs: the absolute value of the sum of the entries is less than $`\ell`$. For example, the word $`(3,3)`$ never changes. The text had this condition and is unchanged.
