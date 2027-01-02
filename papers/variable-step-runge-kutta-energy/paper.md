# Energy stability of explicit Runge–Kutta methods of order 4k with variable steps: a sharp criterion

2027-01-02 (version 1)

> **Status.** AMR-2027-003, version 1. This report was first published on 2027-01-02 as AMR-2026-431; only its number was changed. The question extends one from a list of open questions compiled by Anthropic Claude, whose own case, equal steps, turned out to be known; the results, proofs, programs, the Lean file and the text are by Anthropic Claude. Three reviews were made by separate Anthropic Claude sessions ([CLA-004](../../reviews/CLA-004-claude-reviews-AMR-2027-003.md), a summary; Section 10); they are systems of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** For steps of equal size Xu, Meng, Shu and Zhang [XMSZ] proved in 2020, in the setting of discontinuous Galerkin schemes, that two steps suffice for every order divisible by 4; Sun [S] states this for every semi-negative operator. For two consecutive steps of different sizes, [XZSW] (2019) gave ranges of the step ratio for the orders 4, 8 and 12. We found no result for other orders, for general step sequences, or on the sharpness of such ranges; Section 9 says what was searched and what could not be read. The method of proof is the known one. We do not claim novelty: several papers could not be read in full.
>
> **Lean 4.** Lean checks Theorem 1, Theorem 2 (a) and Theorem 3 (a) and (b) except for the borderline value $`\kappa=\kappa_p`$, for real vector spaces with a symmetric positive semidefinite form. Theorem 2 (b) (the case of equality), Theorem 3 (c) and the numerical table are not in Lean. See Section 8, the [Lean file](lean/RKVariableSteps.lean) and the [checking instructions](lean/README.md).
>
> **What rests on what.** Theorems 1 to 3 have written proofs in the text. The computations of Section 7 are checks; no proof depends on them.

## Abstract

The explicit Runge–Kutta method with $`p`$ stages and linear order $`p`$ (the Taylor method of degree $`p`$) for a linear dissipative equation $`u'=Lu`$ can increase the energy $`\|u\|^2`$ in a single step when $`p`$ is divisible by 4, however small the step. We determine, up to a margin that may be as small as one likes, which sequences of small steps are harmless. For steps $`h_1,\dots,h_N`$ with sum $`T`$ the energy after the $`N`$ steps is at most the energy at the start, for every dissipative $`L`$ and all steps small compared with $`1/\|L\|`$, if
```math
\binom{p}{p/2}\sum_{i=1}^N h_i^{\,p+1}\;<\;T^{\,p+1}
```
holds with a fixed relative margin; and if it fails, equality included, the energy can grow for arbitrarily small steps of the same proportions. The bound on the step size depends only on $`p`$ and the margin, not on $`N`$, the ratios of the steps, the dimension or $`L`$. Consequently, for small steps the energy is not larger than at an earlier time once the elapsed time is at least twice the largest step taken in between. The infimum of the constants that can replace 2 is a number $`\kappa_p<2`$, which is not attained, with $`\kappa_4\approx1.435`$, $`\kappa_8\approx1.605`$ and $`\kappa_p\to2`$. For equal steps this contains the known theorem that two steps suffice; for two steps with $`p=4,8,12`$ it gives the exact ranges of the step ratio, of which the known ones are roundings. Lean 4 checks the sufficiency and the failure beyond the limit; the case of equality and the limit $`\kappa_p\to2`$ are proved only in the text.

## 1. Setting and results

Throughout, $`p\in\{4,8,12,\dots\}`$ and $`N\ge1`$. Let $`H`$ be a real Hilbert space and $`L`$ a bounded operator on $`H`$ with
```math
\langle Lu,u\rangle\le0\qquad\text{for all }u\in H .
```
Such $`L`$ is called dissipative (semi-negative). A complex Hilbert space is regarded as a real one, with the real part of the inner product. For a matrix $`L`$ with $`L^{\mathsf T}G+GL\le0`$, $`G`$ symmetric positive definite, use $`\langle u,v\rangle=u^{\mathsf T}Gv`$; then $`\|L\|`$ is the operator norm for this inner product. For $`u'=Lu`$ the energy $`\|u(t)\|^2`$ does not increase.

For this linear equation every explicit Runge–Kutta method with $`p`$ stages and linear order $`p`$ is the Taylor method of degree $`p`$: one step of size $`h`$ is $`u\mapsto P_p(hL)u`$ with $`P_p(z)=\sum_{k=0}^pz^k/k!`$. We start from $`u^0`$, take steps $`h_1,\dots,h_N>0`$, and write
```math
u^j=P_p(h_jL)u^{j-1},\qquad T=\sum_{i=1}^Nh_i,\qquad C_p=\binom{p}{p/2}.
```

**Theorem 1.** [proof; also in Lean] Let $`\varepsilon>0`$. There is $`\lambda=\lambda(p,\varepsilon)>0`$ with the following property. If $`L`$ is dissipative, $`h_i\|L\|\le\lambda`$ for all $`i`$, and
```math
C_p\sum_{i=1}^Nh_i^{\,p+1}\;\le\;(1-\varepsilon)\,T^{\,p+1},\qquad\text{(1)}
```
then $`\|u^N\|\le\|u^0\|`$ for every $`u^0\in H`$.

The number $`\lambda`$ does not depend on $`N`$, on the ratios of the steps, on $`H`$ or on $`L`$. We do not compute it. For every admissible choice it tends to 0 as $`\varepsilon\to0`$: by Theorem 2 (b) there is growth at the equality case of (1) with $`\varepsilon=0`$ for arbitrarily small steps, and by continuity it persists for nearby lists that satisfy (1) with small $`\varepsilon>0`$.

Let $`J`$ be the operator on $`\ell^2(\{0,1,2,\dots\})`$ given by
```math
(Ju)_0=u_1-\tfrac12u_0,\qquad (Ju)_i=u_{i+1}-u_{i-1}\quad(i\ge1).
```
Then $`\langle Ju,v\rangle+\langle u,Jv\rangle=-u_0v_0`$, so $`J`$ is dissipative, and $`\|J\|\le\frac52`$.

For $`\beta>0`$ let $`L_\beta`$ be the matrix of size $`\frac p2+1`$ with $`-1`$ in the upper left corner, $`\beta`$ above the diagonal, $`-\beta`$ below it, and zeros elsewhere. Here $`\langle L_\beta u,v\rangle+\langle u,L_\beta v\rangle=-2u_0v_0`$.

**Theorem 2.** Let $`h_1,\dots,h_N>0`$.

(a) [proof; also in Lean] If $`C_p\sum h_i^{p+1}>T^{p+1}`$, there is $`\tau_0>0`$ such that for every $`\tau\in(0,\tau_0)`$ the steps $`\tau h_1,\dots,\tau h_N`$ for $`L=J`$ satisfy $`\|u^N\|>\|u^0\|`$ for some finitely supported $`u^0`$.

(b) [proof] There is $`\beta=\beta(p)>0`$ such that, if $`C_p\sum h_i^{p+1}\ge T^{p+1}`$, there is $`\tau_0>0`$ such that for every $`\tau\in(0,\tau_0)`$ the steps $`\tau h_1,\dots,\tau h_N`$ for $`L=L_\beta`$ satisfy $`\|u^N\|>\|u^0\|`$ for some $`u^0`$.

Thus, for given proportions of the steps, the energy does not grow for any dissipative $`L`$ when the steps are small compared with $`1/\|L\|`$ (one bound for all $`L`$) if and only if $`C_p\sum h_i^{p+1}<T^{p+1}`$. For one step this fails, since $`C_p>1`$; this is the known failure of a single step. For $`N`$ equal steps it reads $`C_p<N^p`$ and holds for every $`N\ge2`$, since $`C_p<2^p`$; this is the two-step theorem of [XMSZ] and [S], of which Theorem 1 contains a proof for general $`L`$.

Theorem 1 has a simple consequence in terms of time. The function $`f_p(s)=s^{p+1}+(1-s)^{p+1}`$ increases strictly on $`[\frac12,1]`$ from $`2^{-p}<1/C_p`$ to $`1>1/C_p`$. Let $`\alpha_p\in(\frac12,1)`$ be the solution of $`C_p\,f_p(\alpha_p)=1`$, and put
```math
\kappa_p=\frac1{\alpha_p}\in(1,2),\qquad \rho_p=\frac{\alpha_p}{1-\alpha_p}=\frac1{\kappa_p-1}.
```

**Theorem 3.** (a) [proof; also in Lean] For every $`\kappa>\kappa_p`$ there is $`\lambda=\lambda(p,\kappa)>0`$ such that, for every dissipative $`L`$ and every sequence of steps with $`h_i\|L\|\le\lambda`$,
```math
T\ge\kappa\,\max_ih_i\quad\Longrightarrow\quad\|u^N\|\le\|u^0\|.
```
In particular this holds with $`\kappa=2`$ for every $`p`$.

(b) [proof; also in Lean for $`\kappa<\kappa_p`$] For $`1<\kappa\le\kappa_p`$ this fails: for some dissipative matrix $`L`$ and two steps $`h_1,h_2`$ with $`h_1+h_2=\kappa\max(h_1,h_2)`$, as small as we like, $`\|u^2\|>\|u^0\|`$ for some $`u^0`$.

(c) [proof] $`\kappa_p=2-\dfrac{\ln(2\pi p)}{p}\,(1+o(1))`$ as $`p\to\infty`$.

Applied to a part of a longer computation, (a) says: if all steps satisfy $`h_i\|L\|\le\lambda(p,2)`$, the energy at time $`t_n`$ is at most the energy at every earlier time $`t_j`$ with $`t_n-t_j\ge2\max_{j<i\le n}h_i`$. No condition on the ratios of the steps is needed.

**Two consecutive steps.** For $`N=2`$ the condition $`C_p\sum h_i^{p+1}<T^{p+1}`$ means that the ratio of the two steps lies in the open interval $`(1/\rho_p,\rho_p)`$. By Theorem 1 two small steps are harmless, with one bound on the step size, as long as the ratio stays in a fixed closed subinterval; by Theorem 2 the endpoints and all ratios outside must be excluded. The first values (Section 7), rounded to five decimals:

| $`p`$ | 4 | 8 | 12 | 16 | 20 | 24 | 28 | 40 | 100 |
|---|---|---|---|---|---|---|---|---|---|
| bound $`\rho_p`$ for the ratio | 2.29663 | 1.65230 | 1.44504 | 1.34143 | 1.27877 | 1.23655 | 1.20606 | 1.15008 | 1.06702 |
| bound $`\kappa_p`$ for the waiting time | 1.43542 | 1.60522 | 1.69202 | 1.74547 | 1.78200 | 1.80870 | 1.82915 | 1.86951 | 1.93719 |

The ranges $`(0.44,2.29)`$, $`[0.61,1.65]`$ and $`[0.70,1.44]`$ of [XZSW] for $`p=4,8,12`$ are the intervals $`(1/\rho_p,\rho_p)`$ rounded inwards. Doubling the step is harmless over two steps for $`p=4`$ but not for $`p\ge8`$: $`C_8(\frac23)^9>1.8`$, and $`C_{p+2}(\frac23)^2/C_p=\frac{16(p+1)}{9(p+2)}>1`$, so $`C_pf_p(\frac23)>1`$ for all $`p\ge8`$.

**Other orders.** For $`p\equiv3\pmod4`$ every single small step is harmless [SS], so every sequence is. For $`p\equiv1,2\pmod4`$ no number of steps helps: on the imaginary axis $`|P_p(iy)|>1`$ for small $`y\ne0`$, so for $`L=\begin{pmatrix}0&1\\-1&0\end{pmatrix}`$ every small step increases the energy of every $`u\ne0`$.

## 2. Brackets

We fix the steps, put $`\theta_i=h_i/T`$ (so $`\sum\theta_i=1`$) and $`x=TL`$, and write for $`u=u^0`$
```math
w_i=x^iu,\qquad [v,w]=-\langle xv,w\rangle-\langle v,xw\rangle .
```
The bracket is symmetric and positive semidefinite, since $`[v,v]=-2\langle xv,v\rangle\ge0`$. Hence for every $`\mu>0`$
```math
|[v,w]|\le\mu[v,v]+\frac1{4\mu}[w,w],\qquad [v,v]\le2\|x\|\,\|v\|^2. \qquad\text{(2)}
```
By definition $`\langle w_{i+1},w_j\rangle+\langle w_i,w_{j+1}\rangle=-[w_i,w_j]`$.

**Lemma 1.** For $`n\ge1`$,
```math
\sum_{i+j=n}\frac{\langle w_i,w_j\rangle}{i!\,j!}=-\sum_{i+j=n-1}\frac{[w_i,w_j]}{i!\,j!\,(i+j+1)} .
```

*Proof.* Multiply the left side by $`n=i+j`$. The terms with the factor $`i`$ give $`\sum_{i+j=n-1}\langle w_{i+1},w_j\rangle/(i!j!)`$, those with $`j`$ give $`\sum_{i+j=n-1}\langle w_i,w_{j+1}\rangle/(i!j!)`$. Add and divide by $`n`$. ∎

**Lemma 2.** Let $`m\ge1`$ and suppose $`|[w_i,w_j]|\le X`$ whenever $`i\le m<j`$.

(a) If $`i\le m+1`$ and $`i+j\ge2m+2`$, then with $`k=m+1-i`$
```math
\bigl|\langle w_i,w_j\rangle-(-1)^k\langle w_{m+1},w_{j-k}\rangle\bigr|\le kX .
```
(b) $`\bigl|\langle w_0,w_{2m+1}\rangle+(-1)^m\tfrac12[w_m,w_m]\bigr|\le mX`$.

*Proof.* Replace $`\langle w_i,w_j\rangle`$ by $`-[w_i,w_{j-1}]-\langle w_{i+1},w_{j-1}\rangle`$ repeatedly. In (a) we do this $`k`$ times; the brackets that appear have first index at most $`m`$ and second index at least $`m+1`$, because the sum of the two indices in the scalar product is at least $`2m+2`$ at every stage. In (b) we do it $`m`$ times and arrive at $`(-1)^m\langle w_m,w_{m+1}\rangle=-(-1)^m\frac12[w_m,w_m]`$; the second index of each bracket is at least $`m+1`$. ∎

**Lemma 3** (Hilbert matrix). For integers $`k,i\ge0`$ put
```math
a_k(i)=\frac{\prod_{l=0}^{k-1}(i-l)}{\prod_{l=0}^{k}(i+l+1)} .
```
Then $`a_k(i)=0`$ for $`i<k`$, and for $`0\le i,j\le m`$
```math
\sum_{k=0}^m(2k+1)\,a_k(i)\,a_k(j)=\frac1{i+j+1}.
```
Consequently, with $`V_k=\sum_{i=k}^m\frac{a_k(i)}{i!}w_i`$,
```math
Q:=\sum_{i,j=0}^m\frac{[w_i,w_j]}{i!\,j!\,(i+j+1)}=\sum_{k=0}^m(2k+1)[V_k,V_k],\qquad\text{(3)}
```
and the last term of this sum is $`\dfrac{1}{\binom{2m}{m}(2m+1)!}\,[w_m,w_m]`$. Moreover there is $`b_m>0`$, depending only on $`m`$, with $`Q\ge b_m\sum_{i=0}^m[w_i,w_i]`$.

*Proof.* By induction on $`n`$,
```math
\sum_{k=0}^{n-1}(2k+1)a_k(i)a_k(j)=\frac1{i+j+1}\Bigl(1-\prod_{l=0}^{n-1}\frac{(i-l)(j-l)}{(i+l+1)(j+l+1)}\Bigr);
```
the step is the identity $`(i+n+1)(j+n+1)-(i-n)(j-n)=(2n+1)(i+j+1)`$. For $`n=m+1`$ and $`i\le m`$ the product is zero. Formula (3) follows by expanding. From $`a_m(m)=m!^2/(2m+1)!`$ the last term is $`(2m+1)\bigl(m!/(2m+1)!\bigr)^2[w_m,w_m]`$, which is the stated value. The vectors $`V_0,\dots,V_m`$ arise from $`w_0,\dots,w_m`$ by a triangular matrix with diagonal entries $`a_k(k)/k!\ne0`$ that depends only on $`m`$, so the $`w_i`$ are combinations of the $`V_k`$ with coefficients depending only on $`m`$; the Cauchy–Schwarz inequality for the bracket gives the last statement. ∎

Here $`a_k(i)=\int_0^1s^i\ell_k(s)\,ds`$ with the shifted Legendre polynomials $`\ell_k`$ on $`[0,1]`$, $`\ell_k(1)=1`$; this is used only in the proof of Theorem 2 (b).

## 3. The coefficients

Let $`R(z)=\prod_{i=1}^NP_p(\theta_iz)=\sum_kr_kz^k`$, so that $`u^N=R(x)u=\sum_kr_kw_k`$, and put
```math
\eta=\frac{\sum\theta_i^{p+1}}{(p+1)!},\qquad \sigma=\frac{(p+1)\sum\theta_i^{p+2}}{(p+2)!}.
```

**Lemma 4.** $`0\le r_k\le1/k!`$ for all $`k`$; $`r_k=1/k!`$ for $`k\le p`$; and
```math
r_{p+1}=\frac1{(p+1)!}-\eta,\qquad r_{p+2}=\frac1{(p+2)!}-\eta+\sigma .
```

*Proof.* The coefficients of $`P_p(\theta z)`$ lie between 0 and those of $`e^{\theta z}`$, and $`\prod e^{\theta_iz}=e^z`$; this gives the first claim. Next, $`P_p(\theta z)=e^{\theta z}\bigl(1-\frac{\theta^{p+1}z^{p+1}}{(p+1)!}+\bigl(\frac1{(p+1)!}-\frac1{(p+2)!}\bigr)\theta^{p+2}z^{p+2}+O(z^{p+3})\bigr)`$ and $`\frac1{(p+1)!}-\frac1{(p+2)!}=\frac{p+1}{(p+2)!}`$. Multiplying over $`i`$, and using $`2(p+1)\ge p+3`$, we get $`R(z)=e^z\bigl(1-\eta z^{p+1}+\sigma z^{p+2}+O(z^{p+3})\bigr)`$, and the claims follow. ∎

Condition (1) says $`C_p\,(p+1)!\,\eta\le1-\varepsilon`$.

## 4. One block of steps

**Proposition 5.** Let $`p\in4\mathbb N`$, $`\varepsilon>0`$. There is $`\lambda'=\lambda'(p,\varepsilon)>0`$ such that $`\|u^N\|\le\|u^0\|`$ whenever (1) holds, $`T\le5\max_ih_i`$ and $`T\|L\|\le\lambda'`$.

*Proof.* Put $`m=p/2`$, which is even, $`q=\|x\|=T\|L\|`$ and assume $`q\le1`$. Let
```math
A=\sum_{i=0}^m[w_i,w_i],\qquad Y=\|w_{m+1}\|^2,\qquad X=\mu A+\frac{qY}{2\mu}
```
with $`\mu>0`$ to be chosen. For $`j\ge m+1`$ we have $`\|w_j\|^2\le Y`$, so $`[w_j,w_j]\le2qY`$ and by (2)
```math
|[w_i,w_j]|\le X\qquad(i\le m<j).
```
Also $`|\langle w_i,w_j\rangle|\le qY`$ if $`i\ge m+1`$, $`j\ge m+2`$. With Lemma 2 (a) this gives
```math
|\langle w_i,w_j\rangle|\le(m+1)X+qY\qquad(i+j\ge2m+3). \qquad\text{(4)}
```
Now expand $`\|u^N\|^2=\sum_{i,j}r_ir_j\langle w_i,w_j\rangle`$ according to $`n=i+j`$. We write $`K_1,K_2,\dots`$ for constants that depend only on $`m`$.

* *$`n\ge2m+3`$.* By (4) and $`\sum r_k\le e`$ these terms are at most $`K_1(X+qY)`$.
* *$`n\le2m+2`$, exponential part.* Replace each $`r_ir_j`$ by $`1/(i!j!)`$. By Lemma 1 the terms with $`1\le n\le2m+2`$ add up to $`-\sum_{i+j\le2m+1}\frac{[w_i,w_j]}{i!j!(i+j+1)}`$. All pairs with $`i,j\le m`$ occur here and give $`-Q`$; in every other pair exactly one index is at most $`m`$, so the rest is at most $`K_2X`$. The term $`n=0`$ is $`\|u\|^2`$.
* *$`n\le2m+2`$, correction.* By Lemma 4, $`r_ir_j\ne1/(i!j!)`$ only for $`\{i,j\}=\{0,2m+1\}`$, $`\{0,2m+2\}`$, $`\{1,2m+1\}`$ and the correction is
```math
-2\eta\langle w_0,w_{2m+1}\rangle-2(\eta-\sigma)\langle w_0,w_{2m+2}\rangle-2\eta\langle w_1,w_{2m+1}\rangle .
```
By Lemma 2, since $`m`$ is even, the three scalar products differ from $`-\frac12[w_m,w_m]`$, $`-Y`$ and $`Y`$ by at most $`(m+1)X`$. Since $`0\le\eta\le1`$ and $`0\le\eta-\sigma\le1`$ by Lemma 4, the correction is at most
```math
\eta[w_m,w_m]+2(\eta-\sigma)Y-2\eta Y+K_3X=\eta[w_m,w_m]-2\sigma Y+K_3X .
```

Together,
```math
\|u^N\|^2-\|u\|^2\le-Q+\eta[w_m,w_m]-2\sigma Y+K(X+qY),\qquad K=K_1+K_2+K_3. \qquad\text{(5)}
```
By Lemma 3, $`\frac{1}{C_p(p+1)!}[w_m,w_m]\le Q`$, so (1) gives $`\eta[w_m,w_m]\le(1-\varepsilon)Q`$, and $`-Q+\eta[w_m,w_m]\le-\varepsilon Q\le-\varepsilon b_mA`$. Choose $`\mu=\varepsilon b_m/K`$. Then
```math
\|u^N\|^2-\|u\|^2\le-2\sigma Y+Kq\Bigl(\frac1{2\mu}+1\Bigr)Y .
```
Since $`\max\theta_i=\max h_i/T\ge\frac15`$, we have $`\sigma\ge\frac{p+1}{(p+2)!}5^{-(p+2)}`$, and the right side is at most 0 if $`q`$ is small, depending only on $`p`$ and $`\varepsilon`$. ∎

## 5. Proof of Theorem 1

**Lemma 6.** For $`p\in4\mathbb N`$ there is $`\lambda''=\lambda''(p)>0`$ such that $`\|u^N\|\le\|u^0\|`$ whenever $`T\ge2\max h_i`$ and $`h_i\|L\|\le\lambda''`$ for all $`i`$.

*Proof.* Let $`\varepsilon_p=1-C_p/2^p>0`$ and $`\lambda''=\lambda'(p,\varepsilon_p)/5`$. We use induction on $`N`$. Let $`h=\max h_i`$.

If $`T\le5h`$: since $`\sum h_i^{p+1}\le h^pT\le2^{-p}T^{p+1}`$, condition (1) holds with $`\varepsilon_p`$. Also $`T\|L\|\le5h\|L\|\le\lambda'`$, so Proposition 5 applies.

If $`T>5h`$: let $`h_1+\dots+h_j`$ be the first partial sum that is at least $`2h`$. It is less than $`3h`$, so the remaining steps have sum greater than $`2h`$. Both parts are nonempty, and in both the sum is at least twice the largest step. By induction neither part increases the norm. ∎

*Proof of Theorem 1.* Let $`\lambda=\min(\lambda'(p,\varepsilon)/5,\lambda''(p))`$ and $`h=\max h_i`$. If $`T\le5h`$, then $`T\|L\|\le\lambda'(p,\varepsilon)`$ and Proposition 5 applies. If $`T>5h`$, Lemma 6 applies. ∎

The division into blocks is what makes $`\lambda`$ independent of $`N`$: in a block with very many small steps $`\sigma`$ would be small and Proposition 5 would give nothing useful.

## 6. Proofs of Theorems 2 and 3

*Proof of Theorem 2 (a).* The identity $`\langle Ju,v\rangle+\langle u,Jv\rangle=-u_0v_0`$ is immediate. Let $`\phi_j(u)=(J^ju)_0`$. For the unit vectors $`e_i`$ we have $`Je_i=e_{i-1}-e_{i+1}`$ ($`i\ge1`$), and by induction on $`j`$: $`\phi_j(e_i)=0`$ for $`i>j`$ and $`\phi_j(e_j)=1`$. So for arbitrary numbers $`z_0,\dots,z_m`$ there is a vector $`u`$ supported in $`\{0,\dots,m\}`$ with $`\phi_j(u)=z_j`$ for $`j\le m`$. Let $`d_i`$ be such a vector for $`z_j=\delta_{ij}`$.

Put $`m=p/2`$ and $`t=\tau T`$; then $`x=tJ`$ in the notation of Section 2, and $`[v,w]=t\,v_0w_0`$. Here and below $`v_0`$, $`w_0`$ in such a product are the coordinates of $`v`$, $`w`$ with index 0. Choose real numbers $`y_0,\dots,y_m`$ with $`y_m=1`$ and $`\sum_{i=k}^m\frac{a_k(i)}{i!}y_i=0`$ for $`k<m`$ (a triangular system), and take
```math
u=\sum_{i=0}^my_it^{-i}d_i .
```
Then $`(w_j)_0=t^j\phi_j(u)=y_j`$ for $`j\le m`$. Further $`w_{m+1}=t\sum_iy_it^{m-i}J^{m+1}d_i`$, so $`\|w_{m+1}\|\le Bt`$ for $`t\le1`$ with $`B`$ independent of $`t`$, and $`\|w_j\|\le Bt`$ for all $`j\ge m+1`$ if $`t\|J\|\le1`$. Hence for $`i\le m<j`$ we have $`|[w_i,w_j]|=t|y_i||(w_j)_0|=O(t^2)`$, and $`|\langle w_i,w_j\rangle|=O(t^2)`$ for $`i,j\ge m+1`$. Up to (5), the proof of Proposition 5 uses $`X`$ only as a bound for these brackets and $`qY`$ only as a bound for these scalar products, and apart from them it consists of identities. So we can repeat it with $`O(t^2)`$ in both places, now for the absolute value of the error; also $`\sigma Y=O(t^2)`$. This gives
```math
\|u^N\|^2-\|u\|^2=-Q+\eta[w_m,w_m]+O(t^2).
```
By Lemma 3 applied to the form $`[v,w]=t\,v_0w_0`$ and the choice of $`y`$, $`Q=\frac{t}{C_p(p+1)!}`$, and $`[w_m,w_m]=t`$. Therefore
```math
\|u^N\|^2-\|u\|^2=t\Bigl(\eta-\frac1{C_p(p+1)!}\Bigr)+O(t^2),
```
and the bracket is positive by assumption. ∎

*Proof of Theorem 2 (b).* Let $`m=p/2`$ and $`L=L_\beta`$. As before $`\phi_j(u)=(L^ju)_0`$ vanishes at $`e_i`$ for $`i>j`$, and now $`\phi_j(e_j)=\beta^j`$. So the construction of (a) works with $`d_m=\beta^{-m}e_m`$, the same $`y`$, and $`[v,w]=2t\,v_0w_0`$. It gives $`(w_j)_0=y_j`$ for $`j\le m`$ and
```math
w_{m+1}=t\,g+O(t^2),\qquad g=\beta^{-m}L^{m+1}e_m .
```
The entry $`g_i`$ is a sum over walks of length $`m+1`$ from $`m`$ to $`i`$ in $`\{0,\dots,m\}`$ with steps $`\pm1`$ and stays at 0; each step contributes a factor $`\pm\beta`$ and each stay a factor $`-1`$. A walk that contains a stay must make $`m`$ steps down first, so it ends at 0, and there is one such walk. A walk without a stay has $`m+1`$ steps, and it cannot end at 0 by parity. Hence $`g=-e_0+\beta g'`$, where $`g'`$ does not depend on $`\beta`$ and $`g'_0=0`$. Choose $`\beta`$ so small that $`\|g\|^2<2`$; this depends only on $`m`$.

If $`C_p\sum h_i^{p+1}>T^{p+1}`$, the proof of (a) applies, with $`2t`$ in place of $`t`$ as the leading factor. Let now equality hold, so $`\eta=\frac1{C_p(p+1)!}`$ and $`-Q+\eta[w_m,w_m]=0`$. We collect the terms of order $`t^2`$. For $`l\le m<n`$ we have $`[w_l,w_n]=2t\,y_l(w_n)_0`$, which is $`O(t^3)`$ for $`n\ge m+2`$, and
```math
[w_l,w_{m+1}]=-2t^2y_l+O(t^3).
```
Also $`\langle w_i,w_j\rangle=O(t^3)`$ for $`i\ge m+1`$, $`j\ge m+2`$, and the terms with $`i+j\ge2m+3`$ in the proof of Proposition 5 involve, by Lemma 2 (a), only brackets $`[w_l,w_n]`$ with $`l\le m`$, $`n\ge m+2`$ and such products. So only the following terms are left.

* *Exponential part.* The pairs $`\{l,m+1\}`$, $`l\le m`$, give $`-2\sum_{l=0}^m\frac{[w_l,w_{m+1}]}{l!\,(m+1)!\,(l+m+2)}=\frac{4t^2}{(m+1)!}\int_0^1s^{m+1}y(s)\,ds+O(t^3)`$ with $`y(s)=\sum_ly_ls^l/l!`$. By the choice of $`y_l`$, the polynomial $`y(s)`$ is orthogonal to all polynomials of degree less than $`m`$ on $`[0,1]`$ and has leading coefficient $`1/m!`$, so $`m!\,y(s)=M(s)`$ is the monic shifted Legendre polynomial, $`M(s)=s^m-\frac m2s^{m-1}+\dots`$. In particular $`y_{m-1}=-\frac12`$. From $`\int_0^1\bigl(s^{m+1}-\frac{m+1}2s^m+\dots\bigr)M(s)\,ds=0`$ (the next monic polynomial) we get $`\int s^{m+1}M=\frac{m+1}2\int s^mM=\frac{m+1}2\int M^2`$. Since $`Q=2t\int_0^1y(s)^2ds`$ equals $`2t\eta`$, $`\int M^2=m!^2\eta`$. The sum is $`2\eta t^2+O(t^3)`$.
* *Correction.* In $`-2\eta\langle w_0,w_{2m+1}\rangle`$ the bracket with second index $`m+1`$ is $`(-1)^m[w_{m-1},w_{m+1}]=t^2+O(t^3)`$, which gives $`-2\eta t^2`$. In $`-2(\eta-\sigma)\langle w_0,w_{2m+2}\rangle`$ it is $`-[w_m,w_{m+1}]=2t^2+O(t^3)`$, which gives $`-4(\eta-\sigma)t^2`$. In $`-2\eta\langle w_1,w_{2m+1}\rangle`$ it is $`+[w_m,w_{m+1}]`$, which gives $`4\eta t^2`$. Together $`(-2\eta+4\sigma)t^2`$.
* *The term with $`Y`$.* $`-2\sigma Y=-2\sigma\|g\|^2t^2+O(t^3)`$.

The sum is
```math
\|u^N\|^2-\|u\|^2=2\sigma\bigl(2-\|g\|^2\bigr)t^2+O(t^3),
```
and the coefficient is positive. ∎

*Proof of Theorem 3.* First, $`f_p'(s)=(p+1)(s^p-(1-s)^p)>0`$ for $`s>\frac12`$, so $`f_p`$ increases strictly.

(a) We may assume $`\kappa\le2`$. Put $`s=1/\kappa\in[\frac12,\alpha_p)`$, so $`\max\theta_i\le s`$ and $`C_pf_p(s)<1`$. By Theorem 1 with $`\varepsilon=1-C_pf_p(s)`$ it suffices to show $`\sum\theta_i^{p+1}\le f_p(s)`$. Let $`b=\max\theta_i`$. If $`b\ge\frac12`$, the other $`\theta_i`$ have sum $`1-b`$, so their $`(p+1)`$-st powers add up to at most $`(1-b)^{p+1}`$, and $`\sum\theta_i^{p+1}\le f_p(b)\le f_p(s)`$. If $`b<\frac12`$, then $`\sum\theta_i^{p+1}\le b^p<2^{-p}=f_p(\frac12)\le f_p(s)`$.

(b) Put $`s=1/\kappa\in[\alpha_p,1)`$. The steps $`s,1-s`$ satisfy $`C_p\sum h_i^{p+1}=C_pf_p(s)\ge1=T^{p+1}`$, and Theorem 2 (b) applies. For $`\kappa<\kappa_p`$ one can also take $`L=J`$, or its sections, by Theorem 2 (a).

(c) Let $`\alpha_p=\frac12+\delta`$. Then $`(1+2\delta)^{p+1}+(1-2\delta)^{p+1}=2^{p+1}/C_p=\sqrt{2\pi p}\,(1+o(1))`$ by Stirling's formula. The second term on the left is at most 1, so $`(p+1)\ln(1+2\delta)=\frac12\ln(2\pi p)+o(1)`$, hence $`\delta\to0`$ and $`4\delta=\frac{\ln(2\pi p)}p(1+o(1))`$. Finally $`\kappa_p=2/(1+2\delta)=2-4\delta+O(\delta^2)`$. ∎

**Remark (more stages).** For an explicit method of even order $`p`$ with more than $`p`$ stages, $`P_p`$ is replaced by a polynomial whose coefficient of $`z^{p+1}`$ is $`c_{p+1}/(p+1)!`$. The structure of the argument suggests the condition (1) with $`C_p`$ replaced by $`(-1)^{p/2}(1-c_{p+1})C_p`$, if the method is stable on the imaginary axis in the sense of the sign condition of [XMSZ]; for equal steps this is their formula (3.18). The division into blocks would have to be adapted when the new constant is $`2^p`$ or larger. We did not write out this case.

## 7. Computations

All computations use exact rational arithmetic (Python, standard library). `run_checks.sh` repeats them in a few seconds.

* `programs/criterion.py` multiplies the polynomials $`P_p(h_iz)`$, rewrites $`\|R(L)u\|^2`$ by brute force as $`\sum\beta_k\|L^ku\|^2+\sum\gamma_{ij}[L^iu,L^ju]`$, and compares with the formulas: $`\beta_k=0`$ for $`1\le k\le p/2`$, $`\beta_{p/2+1}=-\frac{2(p+1)}{(p+2)!}\sum h_i^{p+2}`$, and $`\gamma_{ij}=-\frac{T^{i+j+1}}{i!j!(i+j+1)}`$ for $`i,j\le p/2`$, with the extra term $`\frac{\sum h_i^{p+1}}{(p+1)!}`$ at $`i=j=p/2`$. It also decides by exact elimination whether this block is negative definite. For 552 lists of 2 to 6 random step sizes with $`4\le p\le24`$ (412 satisfy $`C_p\sum h_i^{p+1}<T^{p+1}`$, 140 do not) and for up to 4 equal steps with $`p\le28`$, everything agrees. The table of Section 1 comes from this program, which brackets $`\alpha_p`$ between rationals less than $`10^{-11}`$ apart.
* `programs/matrices.py` tests concrete matrices: whether $`\|u^N\|\le\|u^0\|`$ for all $`u^0`$ is decided exactly. For the finite sections of $`J`$ of size $`p/2+3`$, $`p=4,8,12`$, and 24 lists of steps, at one elapsed time for each order ($`\frac1{20}`$, $`\frac1{200}`$, $`\frac1{2000}`$), growth occurs exactly for the lists beyond the limit. (At larger elapsed times this need not be so near the limit.) For 38 random dissipative matrices of size 3 to 6 ($`p=4`$ and $`p=8`$, largest step $`\frac14`$) with random steps satisfying $`T\ge2\max h_i`$ there is no growth; this is a weak test, since random matrices are far from extremal. For six cases beyond the limit, $`4\le p\le20`$, the vector of the proof of Theorem 2 (a), for the section of $`J`$ of size $`p/2+1`$, gains energy, and the gain divided by $`t`$ agrees with $`\eta-\frac1{C_p(p+1)!}`$ to a relative error below $`10^{-3}`$ at $`t=10^{-9}`$. For five lists that satisfy $`C_p\sum h_i^{p+1}=T^{p+1}`$ up to a relative error of about $`2^{-400}`$, $`p=4,8,12`$, the vector of the proof of Theorem 2 (b) gains $`2\sigma t^2`$ times 0.96, 0.9959 and 0.9893 at $`t=10^{-14}`$ for $`\beta=\frac1{10},\frac1{100},\frac1{200}`$; these are the predicted values of $`2-\|g\|^2`$ (see Section 10 for the formula of $`\|g\|^2`$).

## 8. The Lean formalization

The file [`lean/RKVariableSteps.lean`](lean/RKVariableSteps.lean) (Lean 4, Mathlib; [checking instructions](lean/README.md)) works with a real vector space $`E`$, a bilinear form `B` and a linear map `L`. `Diss B L c` says that `B` is symmetric and positive semidefinite, `B (L u) u ≤ 0`, and `B (L u) (L u) ≤ c² B u u`. Every real Hilbert space with a dissipative $`L`$, $`\|L\|\le c`$, is a special case. `rkStep p L h u` is $`\sum_{k\le p}\frac{h^k}{k!}L^ku`$, and `run p L l u` applies the steps of the list `l` one after the other. It proves, for every $`p>0`$ divisible by 4 (and $`c\ge0`$):

* `energy_variable_steps`: Theorem 1;
* `energy_wait_two`: Lemma 6, the case $`\kappa=2`$ of Theorem 3 (a);
* `energy_wait`: for $`\frac12\le s\le1`$ with $`C_pf_p(s)<1`$, the conclusion holds if every step is at most $`sT`$;
* `J_diss`, `energy_sharp`: the operator $`J`$ on finitely supported sequences (modelled as real polynomials, with $`\langle a,b\rangle=\sum a_ib_i`$) satisfies `Diss` with $`c=3`$, and Theorem 2 (a);
* `energy_wait_sharp`: for $`\frac12\le s<1`$ with $`C_pf_p(s)>1`$, the steps $`\tau s,\tau(1-s)`$ increase some energy for all small $`\tau`$;
* `waiting_time`: there is exactly one $`\alpha_p\in(\frac12,1)`$ with $`C_pf_p(\alpha_p)=1`$; Theorem 3 (a) holds for $`\kappa>1/\alpha_p`$, and Theorem 3 (b) for $`1<\kappa<1/\alpha_p`$ (with $`L=J`$).

In the Lean statements the number `lam` is chosen before the space, the form, the operator and the list of steps, so the independence claimed in Theorem 1 is part of what is checked. The spaces range over one universe at a time. The form may be degenerate. Three small lemmas at the end give the coefficients of `J` and the values $`\langle X^i,X^j\rangle=\delta_{ij}`$, as a check of the definitions.

Not in the file: Theorem 2 (b) and the borderline value $`\kappa=\kappa_p`$; the finite-matrix form of Theorem 3 (b) (Lean uses $`J`$ on finitely supported sequences); Theorem 3 (c); the table; the reduction of an explicit $`p`$-stage method of linear order $`p`$ to the Taylor method; the extension of $`J`$ to a bounded operator on $`\ell^2`$ with norm at most $`\frac52`$; the (immediate) specialization from Hilbert spaces to `Diss`; the remarks on other orders and on more stages. `#print axioms` reports only `propext`, `Classical.choice` and `Quot.sound` for the theorems listed; the file has no `sorry`, no `native_decide` and no new axioms. It raises `maxHeartbeats` for four lemmas.

**8.1 How it was checked.** Lean `leanprover/lean4:v4.33.1` and Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474`. The Mathlib files that are needed were compiled from source. Lean then checks the file in about 85 seconds without errors or warnings.

## 9. Prior work and searches

* Sun and Shu [SS17, SS] showed that the fourth-order method can increase the energy in one step but not in two or three equal steps, and that methods with $`p\equiv3`$ are harmless and those with $`p\equiv1,2\pmod4`$ are not. Achleitner, Arnold and Jüngel [AAJ] showed that one step fails for every $`p\in4\mathbb N`$; the binomial coefficient $`\binom p{p/2}`$ appears there.
* Xu, Zhang, Shu and Wang [XZSW], Section 5.3, treat "combining multiple time steps with different step sizes" for discontinuous Galerkin schemes: two steps for $`p=4`$ and ratio in $`(0.44,2.29)`$ (Lemma 5.2), three steps for $`p=4`$ and consecutive ratios in $`[0.5,2]`$ (Lemma 5.3), and, stated as "similarly proved", $`p=8`$ with ratios in $`[0.61,1.65]`$ and $`p=12`$ with ratios in $`[0.70,1.44]`$ (Remark 5.2). The determinant in their proof for $`p=4`$ is a positive multiple of $`(1+\eta)^4\bigl((1+\eta)^5-6(1+\eta^5)\bigr)`$ where $`\eta`$ is their notation for the step ratio; its sign is the sign in our criterion for two steps.
* Xu, Meng, Shu and Zhang [XMSZ], Propositions 3.1 to 3.5 and Theorem 3.1, treat any number of equal steps for every order. Their number $`m_\star`$ is 2 for $`p\equiv0\pmod4`$, and the proof uses the determinant of the Hilbert matrix. Their formula (3.18) is the equal-step case of (1), also for methods with more stages. Sun [S], Theorem 3.12, states the two-step result for all semi-negative $`L`$, with the proof for orders above 4 omitted.
* Sun, Wei and Wu [SWW] give energy laws for general Runge–Kutta methods; Tadmor [Ta] proves power-boundedness with a constant larger than 1. Both use equal steps.

Compared with the papers we could read, this report adds: the criterion for arbitrary step sequences and every order divisible by 4; its sharpness, with the case of equality; a bound on the step size independent of the number of steps and of their ratios; the waiting-time form with the best constant; and the Lean proof.

We read [XZSW, Section 5.3], [XMSZ, Section 3.1 and the beginning of 3.2] and [S, Section 3.2.2 and the comments on Case 4] directly, [XZSW] and [XMSZ] in authors' manuscripts, not in the journal versions. The other papers were read only through an automatic summary of the text. On 2027-01-02 we searched the web for results on variable, nonuniform or adaptive steps for the energy stability of explicit Runge–Kutta methods, for papers citing [XZSW], [XMSZ] and [S], and GitHub code. We could not open the list of citing papers of [XZSW] at Semantic Scholar (the site asked for a human check), the journal page of Xu, Shu and Zhang, J. Sci. Comput. (2024), doi 10.1007/s10915-024-02621-2 (an author's manuscript was read through a summary and treats uniform steps), Huang, Numer. Methods Partial Differential Equations (2025), doi 10.1002/num.70030, and arXiv:2612.37686 (fetch limit). A result on variable steps may exist that we did not find.

## 10. Review

Three separate Anthropic Claude sessions reviewed drafts of this text on 2027-01-02 ([CLA-004](../../reviews/CLA-004-claude-reviews-AMR-2027-003.md), a summary). They had no access to the session that wrote the proofs or to the web, and were told that the draft might be wrong. So the statements about the literature were not checked by them.

* *First review (proofs and computations of the first draft).* It re-derived Lemmas 1 to 4 and 6, Proposition 5 and Theorems 1 to 3 and found no error. With its own programs it confirmed the coefficients and the reduction for 93 random lists, the table, and both sides of the limit for $`p=4,8,12`$ (171 random lists); it tested sequences with up to $`10^6`$ tiny steps, and it searched for counterexamples by optimizing over small matrices and step lists, in up to 400 digits, for $`p=4`$ and, more briefly, $`p=8`$. It found none. It also found that the energy can grow in the case of equality, which the first draft had left open, with a computation of the coefficient and a numerical confirmation. The matrix $`L_\beta`$ and the idea of Theorem 2 (b) are due to this review; the author session wrote the proof given here.
* *Second review (Lean).* It compiled the file, replayed the module with the kernel checker of the toolchain, and compared the definitions and six main statements with the text, including tests that the hypotheses can be satisfied. It found the statements correct and asked for the number $`\alpha_p`$ to be linked to the criterion; the lemmas for this link in the file are essentially its own. The existence of $`\alpha_p`$ and `waiting_time` were added afterwards.
* *Third review (the revised text).* It checked the new proof of Theorem 2 (b) step by step and found it correct. Its own exact expansion in powers of $`t`$ for 40 rational lists ($`p=4,8,12`$, 1 to 5 steps) gave the coefficients $`2(\eta-\eta^*)`$ of $`t`$ and $`2\eta^*-2\eta+2\sigma(2-\|g\|^2)`$ of $`t^2`$, where $`\eta^*=\frac1{C_p(p+1)!}`$, and $`\|g\|^2=1+4\beta^2`$, $`1+41\beta^2`$, $`1+428\beta^2`$ for $`p=4,8,12`$. It read the rest again, compiled the Lean file, and compared the seven main statements. Its remarks concerned wording.

The remarks were followed. The last changes of wording were not reviewed again. The reviewers are systems of the same family as the author. No human has checked anything.

## References

* [AAJ] F. Achleitner, A. Arnold, A. Jüngel, Necessary and sufficient conditions for strong stability of explicit Runge–Kutta methods, arXiv:2308.05689 (2023).
* [S] Z. Sun, Reducing polynomial degree by one for inner-stage operators affects neither stability type nor accuracy order of the Runge–Kutta discontinuous Galerkin method, arXiv:2404.15453v2 (2024).
* [SS17] Z. Sun, C.-W. Shu, Stability of the fourth order Runge–Kutta method for time-dependent partial differential equations, Ann. Math. Sci. Appl. 2 (2017) 255–284.
* [SS] Z. Sun, C.-W. Shu, Strong stability of explicit Runge–Kutta time discretizations, SIAM J. Numer. Anal. 57 (2019) 1158–1182; arXiv:1811.10680.
* [SWW] Z. Sun, Y. Wei, K. Wu, On energy laws and stability of Runge–Kutta methods for linear seminegative problems, SIAM J. Numer. Anal. 60 (2022) 2448–2481; arXiv:2201.06501.
* [Ta] E. Tadmor, Runge–Kutta methods are stable, arXiv:2312.15546 (2023).
* [XMSZ] Y. Xu, X. Meng, C.-W. Shu, Q. Zhang, Superconvergence analysis of the Runge–Kutta discontinuous Galerkin methods for a linear hyperbolic equation, J. Sci. Comput. 84 (2020) 23.
* [XZSW] Y. Xu, Q. Zhang, C.-W. Shu, H. Wang, The L²-norm stability analysis of Runge–Kutta discontinuous Galerkin methods for linear hyperbolic equations, SIAM J. Numer. Anal. 57 (2019) 1574–1601.

## Changes

- Version 1 (2027-01-02): first version.
