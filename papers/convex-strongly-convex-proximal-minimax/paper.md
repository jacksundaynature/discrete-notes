# The exact minimax rate of proximal methods for the sum of a convex and a strongly convex function

2027-01-02 (version 1)

> **Status.** AMR-2027-010, version 1. This report was first published on 2027-01-02 as AMR-2026-438; only its number was changed. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session ([CLA-011](../../reviews/CLA-011-claude-review-AMR-2027-010.md), a summary; Section 9); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** Chari, Jang, Ryu and Açıkmeşe [CJRA] introduced the problem studied here, a method (FDR) with the rate $`1/(1+4N^2\mu^2)`$, and the lower bound $`1/(1+2N\mu)^2`$, and conjectured that the rate of FDR is exactly optimal. We show that this conjecture is false for every $`N\ge1`$ and every $`\mu>0`$, and we determine the exact optimal value for deterministic methods in dimension at least $`4N+1`$. The iteration we use is the one of FDR with another start and other step sizes; the lower bound uses the technique of [CJRA] with another worst-case pair. We found no earlier proof of these results. Section 8 says what was searched and what could not be read.
>
> **What rests on what.** All theorems are proved in the text by hand. The computations in Section 7 are checks; no proof depends on them. Nothing here was formalized in a proof assistant.

## Abstract

Let $`f`$ be closed, proper and convex and let $`g`$ be closed, proper and $`\mu`$-strongly convex on $`\mathbb R^d`$. A deterministic method starts from $`(x_0,u_0)`$, makes $`2N`$ proximal calls, each to $`f`$ or to $`g`$, and returns a point $`x_N`$. We show that for $`d\ge4N+1`$ the smallest possible worst case of $`\|x_N-x_\star\|^2/(\|x_0-x_\star\|^2+\|u_0-u_\star\|^2)`$, where $`(x_\star,u_\star)`$ is a primal-dual solution, is exactly
```math
\frac1{\bigl((2N-1)\mu+\sqrt{1+\mu^2}\bigr)^2}.
```
This lies strictly between the lower bound $`1/(1+2N\mu)^2`$ and the upper bound $`1/(1+4N^2\mu^2)`$ of Chari, Jang, Ryu and Açıkmeşe, and it disproves their conjecture that the upper bound is exactly optimal. The optimal method is an alternating proximal iteration of Peaceman–Rachford type whose step sizes do not depend on $`N`$, so a single run is optimal for all $`N`$ at once; its rate holds in every dimension. We also give the exact value for any number $`K`$ of calls, for each choice of the function that is called first, and for orders with repeated calls. The same values hold for the sum of a monotone and a strongly monotone operator.

## 1. Results

**The problem.** Let $`\mu>0`$. Let $`f,g:\mathbb R^d\to\mathbb R\cup\{\infty\}`$ be closed, proper and convex, and let $`g`$ be $`\mu`$-strongly convex. We assume that there is a pair $`(x_\star,u_\star)`$ with
```math
u_\star\in\partial g(x_\star),\qquad -u_\star\in\partial f(x_\star).
```
Then $`x_\star`$ is the minimiser of $`f+g`$. We write $`\mathrm{prox}_{\gamma h}(z)`$ for the minimiser of $`h(x)+\frac1{2\gamma}\|x-z\|^2`$, which exists and is unique for closed, proper, convex $`h`$; so $`x=\mathrm{prox}_{\gamma h}(z)`$ if and only if $`(z-x)/\gamma\in\partial h(x)`$.

A *deterministic method with $`K`$ calls* consists of deterministic rules, which may depend on $`\mu`$, $`K`$ and $`d`$. For a given start $`(x_0,u_0)\in\mathbb R^d\times\mathbb R^d`$ they choose, for $`i=1,\dots,K`$, a point $`z_i\in\mathbb R^d`$, a function $`h_i\in\{f,g\}`$ and a step $`\gamma_i>0`$, depending only on $`(x_0,u_0)`$ and on the earlier choices and answers; the answer is $`\mathrm{prox}_{\gamma_ih_i}(z_i)`$. At the end they choose the output $`\hat x\in\mathbb R^d`$, depending on $`(x_0,u_0)`$ and all choices and answers. For $`K=2N`$ this is the definition of a "deterministic $`N`$-step prox-prox method" in [CJRA, Section 3.3], where the output is called $`x_N`$. Note that the function called first depends only on $`(x_0,u_0)`$. We measure a method by the worst case (the supremum over all $`f,g,x_\star,u_\star,x_0,u_0`$ with $`D>0`$) of
```math
\|\hat x-x_\star\|^2/D,\qquad D=\|x_0-x_\star\|^2+\|u_0-u_\star\|^2 .
```

**Notation.** For $`\varphi\in\{f,g\}`$ and $`i\ge1`$ let
```math
B_i^\varphi=b_\varphi+(i-1)\mu,\qquad b_g=\sqrt{1+\mu^2},\quad b_f=1 .
```
We omit $`\varphi`$ when it is fixed. The *alternating order* with first function $`\varphi`$ calls $`\varphi`$ for odd $`i`$ and the other function for even $`i`$.

**The method $`M_\varphi`$.** It calls the functions in the alternating order with first function $`\varphi`$. Let $`x_k`$ be the answer of call $`k`$, and $`s_k=(z_k-x_k)/\gamma_k`$ the subgradient found in this call. The first two calls are
```math
\begin{aligned}
M_g:&\quad x_1=\mathrm{prox}_{B_2g}(x_0+B_2u_0),& x_2&=\mathrm{prox}_{f/B_2}\bigl(x_1-\tfrac1{B_2}u_0\bigr),& B_2&=\mu+\sqrt{1+\mu^2};\\
M_f:&\quad x_1=\mathrm{prox}_{f}(x_0-u_0),& x_2&=\mathrm{prox}_{g}(x_1+u_0).
\end{aligned}
```
For $`k\ge3`$ let $`h`$ be the function called in step $`k`$ and
```math
x_k=\mathrm{prox}_{\gamma_kh}(x_{k-1}-\gamma_ks_{k-1}),\qquad \gamma_k=\begin{cases}1/B_k&(h=f),\\ 1/(B_k-\mu)=1/B_{k-1}&(h=g).\end{cases}
```
Nothing depends on the total number of calls.

**Theorem 1 (upper bound).** For all $`f,g`$ as above, all $`(x_0,u_0)`$ and all $`k\ge2`$ the method $`M_\varphi`$ satisfies
```math
\|x_k-x_\star\|^2\le\frac{\|x_0-x_\star\|^2+\|u_0-u_\star\|^2}{(B_k^\varphi)^2}.
```

**Theorem 2 (lower bound).** Let $`K\ge1`$ and $`d\ge2K+1`$. For every deterministic method with $`K`$ calls and every $`(x_0,u_0)\in\mathbb R^d\times\mathbb R^d`$ there are $`f`$, $`g`$, $`x_\star`$ and $`u_\star`$ as above with $`D>0`$ and
```math
\|\hat x-x_\star\|^2\ge\frac{\|x_0-x_\star\|^2+\|u_0-u_\star\|^2}{(B_K^\varphi)^2},
```
where $`\varphi`$ is the function that the method calls first when it starts from $`(x_0,u_0)`$.

Since $`b_g>b_f`$, it is better to begin with $`g`$. So we get the following.

**Corollary 3.** Let $`K\ge1`$ and $`d\ge2K+1`$. The smallest worst case of $`\|\hat x-x_\star\|^2/D`$ over all deterministic methods with $`K`$ calls is exactly
```math
\frac1{\bigl((K-1)\mu+\sqrt{1+\mu^2}\bigr)^2}.
```
For $`K\ge2`$ it is attained by $`M_g`$. In particular, for $`N`$-step prox-prox methods it is $`1/\bigl((2N-1)\mu+\sqrt{1+\mu^2}\bigr)^2`$.

(The case $`K=1`$ of the upper bound is in Remark 7.) The method $`M_g`$ attains this value for all $`K\ge2`$ simultaneously.

**Corollary 4 (the conjecture of [CJRA]).** For all $`N\ge1`$ and $`\mu>0`$
```math
\frac1{(1+2N\mu)^2}<\frac1{\bigl((2N-1)\mu+\sqrt{1+\mu^2}\bigr)^2}<\frac1{1+4N^2\mu^2}.
```
So neither the lower bound of [CJRA, Theorem 3.2] nor the upper bound of [CJRA, Theorem 2.1] is the optimal value.

*Proof.* The first inequality is $`\sqrt{1+\mu^2}<1+\mu`$. For the second, $`\sqrt{1+\mu^2}>\mu`$ gives
```math
\bigl((2N-1)\mu+\sqrt{1+\mu^2}\bigr)^2>(2N-1)^2\mu^2+2(2N-1)\mu^2+1+\mu^2=1+4N^2\mu^2.\qquad\blacksquare
```

The bound for FDR itself cannot be improved, so FDR is strictly worse than $`M_g`$ in every dimension $`d\ge1`$:

**Proposition 5.** For every $`N\ge1`$ and $`\mu>0`$ there are $`f,g`$ and $`(x_0,u_0)`$ for which the output of FDR satisfies $`\|x_N-x_\star\|^2=D/(1+4N^2\mu^2)`$ with $`D>0`$.

How much is gained? By $`(1+c)^2\le2(1+c^2)`$ with $`c=2N\mu`$ and Corollary 4, the optimal value is more than half of that of FDR. The factor 2 is approached for $`\mu=1/(2N)`$, $`N\to\infty`$. For fixed $`\mu`$ and $`N\to\infty`$ the quotient tends to 1, in agreement with [CJRA], who proved that the leading term of their rate is optimal.

| $`\mu`$ | $`N`$ | lower bound of [CJRA] | optimal value | FDR |
|---|---|---|---|---|
| 0.01 | 50 | 0.25000 | 0.25251 | 0.50000 |
| 0.1 | 5 | 0.25000 | 0.27556 | 0.50000 |
| 0.5 | 1 | 0.25000 | 0.38197 | 0.50000 |
| 0.5 | 2 | 0.11111 | 0.14590 | 0.20000 |
| 1 | 1 | 0.11111 | 0.17157 | 0.20000 |
| 1 | 10 | 0.0022676 | 0.0023996 | 0.0024938 |

**Relation to FDR.** In [CJRA] FDR is defined by $`w_0=x_0-\eta_0u_0`$ and, for $`k=0,\dots,N-1`$,
```math
y_{k+1}=\mathrm{prox}_{\eta_kg}(2x_k-w_k),\quad w_{k+1}=\bigl(1+\tfrac{\eta_{k+1}}{\eta_k}\bigr)y_{k+1}-\tfrac{\eta_{k+1}}{\eta_k}(2x_k-w_k),\quad x_{k+1}=\mathrm{prox}_{\eta_{k+1}f}(w_{k+1}),
```
with $`\eta_k=2N\mu/(1+4kN\mu^2)`$. Since $`w_k-x_k=\eta_kr_k`$ with $`r_k\in\partial f(x_k)`$ for $`k\ge1`$, we have $`2x_k-w_k=x_k-\eta_kr_k`$; and $`w_{k+1}=y_{k+1}-\eta_{k+1}s`$ with $`s=(2x_k-w_k-y_{k+1})/\eta_k\in\partial g(y_{k+1})`$. So FDR is the same iteration "$`x\leftarrow\mathrm{prox}_{\gamma h}(x-\gamma s)`$ with the last subgradient $`s`$". Also the recursion $`1/\eta_{k+1}=1/\eta_k+2\mu`$ of its step sizes is the one of $`M_g`$, where the steps are $`1/B_{2k}`$ for the $`k`$-th call to $`f`$ and for the following call to $`g`$. The recursion has another initial value, so all step sizes differ: $`1/\eta_k=1/(2N\mu)+2k\mu`$, which needs $`N`$, in place of $`B_{2k}=(2k-1)\mu+\sqrt{1+\mu^2}`$. The first step is $`2N\mu`$ for FDR and $`\mu+\sqrt{1+\mu^2}`$ for $`M_g`$. And the second call of FDR uses the subgradient found in the first call, while that of $`M_g`$ uses $`u_0`$.

## 2. Proof of Theorem 1

Let $`X_k=x_k-x_\star`$, $`e=x_0-x_\star`$, $`d=u_0-u_\star`$, so $`D=\|e\|^2+\|d\|^2`$. If call $`k`$ is to $`f`$, let $`G_k=s_k+u_\star`$ and $`H_k=G_k`$. If it is to $`g`$, let $`G_k=s_k-u_\star`$ and $`H_k=G_k-\mu X_k`$. Since $`\partial f`$ is monotone and $`\partial g`$ is $`\mu`$-strongly monotone,
```math
\langle X_k,H_k\rangle\ge0\qquad(k\ge1).
```
We show
```math
\|B_kX_k+H_k\|^2\le D\qquad(k\ge2).\qquad\text{(1)}
```
Because of $`\langle X_k,H_k\rangle\ge0`$ this gives $`B_k^2\|X_k\|^2\le\|B_kX_k+H_k\|^2\le D`$, which is the claim.

*Step from $`k-1`$ to $`k`$, for $`k\ge3`$.* By definition $`x_k=x_{k-1}-\gamma_k(s_{k-1}+s_k)`$. One of the two calls is to $`f`$ and the other to $`g`$, so $`s_{k-1}+s_k=G_{k-1}+G_k`$ and
```math
\gamma_k^{-1}X_k+G_k=\gamma_k^{-1}X_{k-1}-G_{k-1}.
```
If call $`k`$ is to $`f`$, then $`\gamma_k^{-1}=B_k`$, $`G_k=H_k`$ and $`G_{k-1}=H_{k-1}+\mu X_{k-1}`$. If it is to $`g`$, then $`\gamma_k^{-1}=B_k-\mu`$, $`G_k=H_k+\mu X_k`$ and $`G_{k-1}=H_{k-1}`$. In both cases we get, with $`B_k-\mu=B_{k-1}`$,
```math
B_kX_k+H_k=B_{k-1}X_{k-1}-H_{k-1}.\qquad\text{(2)}
```
Hence
```math
\|B_kX_k+H_k\|^2=\|B_{k-1}X_{k-1}+H_{k-1}\|^2-4B_{k-1}\langle X_{k-1},H_{k-1}\rangle\le\|B_{k-1}X_{k-1}+H_{k-1}\|^2 ,
```
and (1) for $`k-1`$ implies (1) for $`k`$.

*Start for $`M_g`$.* Here $`X_1=e+B_2(d-G_1)`$. The second call gives $`B_2x_2+s_2=B_2x_1-u_0`$, that is $`B_2X_2+H_2=B_2X_1-d`$. We insert $`e=X_1+B_2(G_1-d)`$ and obtain
```math
\begin{aligned}
D-\|B_2X_1-d\|^2&=(1-B_2^2)\|X_1\|^2+2B_2\langle X_1,G_1\rangle+B_2^2\|G_1-d\|^2\\
&=2B_2\langle X_1,H_1\rangle+B_2^2\|G_1-d\|^2\ge0,
\end{aligned}
```
because $`B_2=\mu+\sqrt{1+\mu^2}`$ satisfies $`B_2^2-1=2\mu B_2`$. This is (1) for $`k=2`$.

*Start for $`M_f`$.* Here $`X_1=e-d-G_1`$. The second call gives $`x_2+s_2=x_1+u_0`$, that is $`X_2+G_2=X_1+d=e-G_1`$. Since $`B_2=1+\mu`$, the left side is $`B_2X_2+H_2`$. We insert $`e=X_1+d+G_1`$ and obtain
```math
D-\|e-G_1\|^2=\|d\|^2+2\langle e,G_1\rangle-\|G_1\|^2=2\langle X_1,H_1\rangle+\|d+G_1\|^2\ge0 .\qquad\blacksquare
```

**Remark 6.** The proof only uses monotonicity at the pair $`(x_\star,u_\star)`$. So Theorem 1 holds in real Hilbert spaces and for inclusions $`0\in Ax+Bx`$ with $`A`$ maximal monotone and $`B`$ maximal monotone and $`\mu`$-strongly monotone, if the proximal maps are replaced by the resolvents and $`u_\star\in Bx_\star`$, $`-u_\star\in Ax_\star`$. Theorem 2 holds for operators too, since subdifferentials are examples. So the values in Corollary 3 are also exact for this larger class.

**Remark 7.** For $`K=1`$ the bound $`1/(B_1^\varphi)^2`$ is attained as well. If $`\varphi=f`$, output $`x_0`$. If $`\varphi=g`$, output $`x_1=\mathrm{prox}_{\mu g}(x_0+\mu u_0)`$. Indeed $`X_1+\mu G_1=e+\mu d`$, and $`\langle X_1,G_1\rangle\ge\mu\|X_1\|^2`$ implies $`\|G_1\|\ge\mu\|X_1\|`$, so
```math
(1+\mu^2)D\ge\|e+\mu d\|^2=\|X_1\|^2+2\mu\langle X_1,G_1\rangle+\mu^2\|G_1\|^2\ge(1+\mu^2)^2\|X_1\|^2 .
```

## 3. The worst-case pair

Fix $`K\ge1`$ and $`\varphi\in\{f,g\}`$, and let $`\psi`$ be the other function. For $`1\le i\le K`$ let $`h_{(i)}=\varphi`$ for odd $`i`$ and $`h_{(i)}=\psi`$ for even $`i`$. Write $`B_i=B_i^\varphi`$ and put
```math
Y_i=\frac{B_K}{B_i}\ (1\le i\le K),\quad Y_{K+1}=0,\qquad y_i=Y_i-Y_{i+1}>0,\qquad q_i=\begin{cases}\mu Y_i&(h_{(i)}=g),\\-\mu Y_{i+1}&(h_{(i)}=f).\end{cases}
```
So $`y_K=1`$ and $`y_i=\mu B_K/(B_iB_{i+1})`$ for $`i<K`$. Let $`\xi_i=\sqrt{y_i}`$ and $`\upsilon_i=q_i/\xi_i`$.

**Lemma 8.** (a) With $`q_{K+1}=y_{K+1}=0`$ we have, for $`1\le i\le K`$, $`q_i+q_{i+1}=\mu(y_i+y_{i+1})`$ if $`h_{(i)}=g`$ and $`q_i+q_{i+1}=0`$ if $`h_{(i)}=f`$.

(b) $`\sum_{i=1}^K(\xi_i^2+\upsilon_i^2)=B_K^2`$.

*Proof.* (a) Let $`i<K`$. If $`h_{(i)}=g`$, the sum is $`\mu Y_i-\mu Y_{i+2}=\mu(y_i+y_{i+1})`$. If $`h_{(i)}=f`$, it is $`-\mu Y_{i+1}+\mu Y_{i+1}=0`$. For $`i=K`$ we have $`q_K=\mu Y_K=\mu y_K`$ or $`q_K=-\mu Y_{K+1}=0`$.

(b) Let $`\varepsilon_i=\mu^2`$ if $`h_{(i)}=g`$ and $`\varepsilon_i=0`$ if $`h_{(i)}=f`$. We claim
```math
\sum_{j<{}i}\left(y_j+\frac{q_j^2}{y_j}\right)=B_K\left(B_i-\frac{1+\varepsilon_i}{B_i}\right)\qquad(1\le i\le K).
```
For $`i=1`$ this holds because $`B_1^2=1+\varepsilon_1`$. For the step from $`i`$ to $`i+1`$ note that
```math
\frac{y_i}{B_K}=\frac{\mu}{B_iB_{i+1}}=\frac1{B_i}-\frac1{B_{i+1}},\qquad
\frac{q_i^2}{B_Ky_i}=\begin{cases}\mu B_{i+1}/B_i=\mu+\mu^2/B_i&(h_{(i)}=g),\\ \mu B_i/B_{i+1}=\mu-\mu^2/B_{i+1}&(h_{(i)}=f).\end{cases}
```
In the first case $`\varepsilon_i=\mu^2`$ and $`\varepsilon_{i+1}=0`$, in the second case $`\varepsilon_i=0`$ and $`\varepsilon_{i+1}=\mu^2`$. In both cases the sum of the two terms is $`B_{i+1}-B_i-(1+\varepsilon_{i+1})/B_{i+1}+(1+\varepsilon_i)/B_i`$, as required. Finally $`y_K+q_K^2/y_K=1+\varepsilon_K`$, and adding this to the claim for $`i=K`$ gives $`B_K^2`$. ∎

**The functions.** Let $`a_1,\dots,a_K`$ be orthonormal vectors in $`\mathbb R^d`$ and write $`t_i=\langle a_i,x\rangle`$. Let
```math
\begin{aligned}
S_\varphi&=\{x:\ \xi_{i+1}t_i=\xi_it_{i+1}\ \text{for all odd } i<{}K\},\\
S_\psi&=\{x:\ t_1=\xi_1\ \text{and}\ \xi_{i+1}t_i=\xi_it_{i+1}\ \text{for all even } i<{}K\}.
\end{aligned}
```
So $`S_\varphi`$ restricts the pairs $`(t_1,t_2),(t_3,t_4),\dots`$ to lines through the origin, $`S_\psi`$ does this with $`(t_2,t_3),(t_4,t_5),\dots`$ and fixes $`t_1`$. Let $`\iota_S`$ be the indicator function of $`S`$ (0 on $`S`$, $`\infty`$ elsewhere) and
```math
f_0=\iota_{S_f},\qquad g_0=\iota_{S_g}+\frac\mu2\|\cdot\|^2,\qquad x^\circ=\sum_i\xi_ia_i,\qquad u^\circ=\sum_i\upsilon_ia_i .
```

**Lemma 9.** $`u^\circ\in\partial g_0(x^\circ)`$, $`-u^\circ\in\partial f_0(x^\circ)`$ and $`\|x^\circ\|^2+\|u^\circ\|^2=B_K^2`$.

*Proof.* Clearly $`x^\circ\in S_\varphi\cap S_\psi`$. We need that $`u^\circ-\mu x^\circ`$ is orthogonal to all directions in $`S_g`$ and $`u^\circ`$ to all directions in $`S_f`$. The directions in $`S_\varphi`$ are spanned by the vectors $`\xi_ia_i+\xi_{i+1}a_{i+1}`$ with odd $`i<K`$, by $`a_K`$ if $`K`$ is odd, and by the vectors orthogonal to all $`a_i`$. Those in $`S_\psi`$ are spanned by $`\xi_ia_i+\xi_{i+1}a_{i+1}`$ with even $`i<K`$, by $`a_K`$ if $`K`$ is even, and by the vectors orthogonal to all $`a_i`$. So for each function the conditions are indexed by those $`i\le K`$ for which $`h_{(i)}`$ is this function. They are $`\xi_i\upsilon_i+\xi_{i+1}\upsilon_{i+1}=\mu(\xi_i^2+\xi_{i+1}^2)`$ for $`g`$ and $`\xi_i\upsilon_i+\xi_{i+1}\upsilon_{i+1}=0`$ for $`f`$, where the terms with index $`K+1`$ are 0. Since $`\xi_i\upsilon_i=q_i`$, this is Lemma 8 (a). The norm is Lemma 8 (b). ∎

**The answers.** We have $`\mathrm{prox}_{\gamma f_0}(z)=P_{S_f}(z)`$ and $`\mathrm{prox}_{\gamma g_0}(z)=P_{S_g}(z/(1+\gamma\mu))`$ with the orthogonal projections $`P`$. Let $`0\le r\le K`$ and suppose that $`z`$ is orthogonal to $`a_{r+1},\dots,a_K`$. The projections act separately on the coordinates and pairs of coordinates above, and a pair $`(0,0)`$ is mapped to $`(0,0)`$. So we can read off:

* (i) If $`r=0`$, a call to $`\varphi`$ gives an answer that depends only on $`z`$, $`\gamma`$ (and $`\mu`$). A call to $`\psi`$ gives an answer that depends only on $`z`$, $`\gamma`$ and $`a_1`$.
* (ii) If $`1\le r<K`$, a call to $`h_{(r)}`$ gives an answer that depends only on $`z,\gamma,a_1,\dots,a_{r+1}`$. A call to the other function gives an answer that depends only on $`z,\gamma,a_1,\dots,a_r`$.

## 4. Proof of Theorem 2

*Reduction to $`x_0=u_0=0`$.* For functions $`f_0,g_0`$ with the pair $`(x^\circ,u^\circ)`$ let
```math
f(x)=f_0(x-x_0)-\langle u_0,x\rangle,\quad g(x)=g_0(x-x_0)+\langle u_0,x\rangle,\quad x_\star=x_0+x^\circ,\quad u_\star=u_0+u^\circ .
```
Then $`u_\star\in\partial g(x_\star)`$, $`-u_\star\in\partial f(x_\star)`$, $`D=\|x^\circ\|^2+\|u^\circ\|^2`$, and
```math
\mathrm{prox}_{\gamma f}(z)=x_0+\mathrm{prox}_{\gamma f_0}(z-x_0+\gamma u_0),\qquad \mathrm{prox}_{\gamma g}(z)=x_0+\mathrm{prox}_{\gamma g_0}(z-x_0-\gamma u_0).
```
So a method for $`(f,g)`$ that starts from $`(x_0,u_0)`$ and has the output $`\hat x`$ is the same as a method for $`(f_0,g_0)`$ that starts from $`(0,0)`$ and has the output $`\hat x-x_0`$. We may therefore assume $`x_0=u_0=0`$.

*The resisting oracle.* Let $`\varphi`$ be the function called first. We answer the calls by the rules of Section 3, but we choose the orthonormal vectors $`a_1,a_2,\dots`$ only when they are needed. Let $`r`$ be the number of vectors chosen so far; at the beginning $`r=0`$. Suppose that the method calls $`h`$ at the point $`z`$. If $`r=0`$ and $`h=\psi`$, or if $`1\le r<K`$ and $`h=h_{(r)}`$, we choose a unit vector $`a_{r+1}`$ that is orthogonal to $`a_1,\dots,a_r`$, to all earlier query points and to $`z`$. Then we give the answer described in (i) and (ii), computed as if $`z`$ were orthogonal to all vectors $`a_j`$ that are not chosen yet.

The first call is to $`\varphi`$, so no vector is chosen then, and each later call adds at most one. So at most $`K-1`$ vectors are chosen during the $`K`$ calls. When the method has returned $`\hat x`$, we choose the missing vectors up to $`a_K`$, orthogonal to all earlier ones, to all query points and to $`\hat x`$. Altogether there are $`K`$ query points, $`K`$ vectors $`a_i`$ and the output. So each new vector has to be orthogonal to at most $`2K`$ vectors, and it exists since $`d\ge2K+1`$.

Now let $`f_0,g_0`$ be the functions of Section 3 for the final vectors $`a_1,\dots,a_K`$. At the time of each call, all vectors $`a_j`$ that were chosen later are orthogonal to its query point. So by (i) and (ii) all answers were the correct ones for $`(f_0,g_0)`$. Since the method is deterministic, it makes exactly these calls for $`(f_0,g_0)`$ and returns $`\hat x`$. Finally, $`a_K`$ was chosen after the output, so $`\langle a_K,\hat x\rangle=0`$ and
```math
\|\hat x-x^\circ\|^2\ge\langle a_K,\hat x-x^\circ\rangle^2=\xi_K^2=1=\frac{\|x^\circ\|^2+\|u^\circ\|^2}{B_K^2}
```
by Lemma 9. ∎

**Remark 10.** The numbers $`\xi_i,\upsilon_i`$ are the best ones for functions of this form: with $`\xi_K=1`$ and the relations of Lemma 8 (a), $`\sum(\xi_i^2+\upsilon_i^2)`$ is a function of $`y_1,\dots,y_{K-1}`$, and eliminating $`y_1,y_2,\dots`$ one after the other leads to the numbers above. The proof does not need this. The pair depends on $`K`$ and on $`\varphi`$, but not on the step sizes of the method. The functions in [CJRA, Section 3.2] are also built from sets in the planes of consecutive coordinates. There, $`2N`$ calls can reveal $`2N`$ coordinates, while here the first call reveals nothing.

## 5. Consequences

**Corollary 11 (orders with repeated calls).** Fix an order of $`K`$ calls in advance, and let $`\varphi`$ be its first function and $`m`$ the number of maximal blocks of equal consecutive functions. Let $`d\ge K+m+1`$. Then the smallest worst case over all deterministic methods with this order is exactly $`1/(B_m^\varphi)^2`$. So several calls to the same function in a row are not better than one.

*Proof.* For the lower bound use the pair of Section 3 with $`m`$ in place of $`K`$ and the oracle of Section 4. In the first block only $`\varphi`$ is called, and by (i) no vector is chosen. Every other block chooses at most one vector: if a call to $`h`$ leads to the choice of $`a_{r+1}`$, then $`h=\psi`$ and $`r=0`$, or $`h=h_{(r)}`$; in both cases $`h\ne h_{(r+1)}`$, so by (ii) further calls to $`h`$ do not lead to another choice. So at most $`m-1`$ vectors are chosen during the calls. The rest is as in Section 4, with $`K`$ query points, $`m`$ vectors and the output. For the upper bound use only the first call of each block for the method $`M_\varphi`$ (or for the one of Remark 7 if $`m=1`$) and ignore the other answers. ∎

**Corollary 12 (weights).** Let $`\theta>0`$ and measure methods by $`\|\hat x-x_\star\|^2/(\|x_0-x_\star\|^2+\theta\|u_0-u_\star\|^2)`$. Then Corollary 3 holds with $`\mu`$ replaced by $`\sqrt\theta\mu`$: the optimal value is $`1/\bigl((K-1)\sqrt\theta\mu+\sqrt{1+\theta\mu^2}\bigr)^2`$.

*Proof.* Replace $`f,g,u_0,u_\star`$ by $`\sqrt\theta f,\sqrt\theta g,\sqrt\theta u_0,\sqrt\theta u_\star`$. The new $`g`$ is $`\sqrt\theta\mu`$-strongly convex, and $`\mathrm{prox}_{\gamma\sqrt\theta h}`$ is a proximal map of $`h`$, so the class of methods is the same. ∎

*Proof of Proposition 5.* Let $`f=0`$, let $`g`$ be the indicator function of $`\{0\}`$, which is $`\mu`$-strongly convex for every $`\mu`$, and $`x_\star=u_\star=0`$. In FDR, $`\mathrm{prox}_{\eta f}(w)=w`$ and $`y_{k+1}=0`$ for all $`k`$. So $`x_k=w_k`$ for $`k\ge1`$ and
```math
x_1=-\tfrac{\eta_1}{\eta_0}(2x_0-w_0)=-\tfrac{\eta_1}{\eta_0}(x_0+\eta_0u_0),\qquad x_{k+1}=-\tfrac{\eta_{k+1}}{\eta_k}x_k\quad(k\ge1).
```
Hence $`\|x_N\|=(\eta_N/\eta_0)\|x_0+\eta_0u_0\|`$, where $`\eta_N/\eta_0=1/(1+4N^2\mu^2)`$ and $`\eta_0=2N\mu`$. With $`u_0=\eta_0x_0\ne0`$ we get $`\|x_0+\eta_0u_0\|^2=(1+\eta_0^2)^2\|x_0\|^2=(1+\eta_0^2)D`$, and therefore $`\|x_N\|^2=D/(1+4N^2\mu^2)`$. ∎

## 6. The case of one step

For $`N=1`$ the optimal value is $`\sigma^2`$ with $`\sigma=\sqrt{1+\mu^2}-\mu=1/B_2`$, attained by
```math
p=\mathrm{prox}_{g/\sigma}(x_0+u_0/\sigma),\qquad x_1=\mathrm{prox}_{\sigma f}(p-\sigma u_0),
```
compared with $`1/(1+4\mu^2)`$ for FDR. Here $`p`$ and $`x_1`$ are the first and the second answer, called $`x_1`$ and $`x_2`$ in the definition of $`M_g`$. The proof of Section 2 then is a single identity: with $`P=p-x_\star`$, $`S=s-u_\star`$, $`Q=x_1-x_\star`$, $`R=r+u_\star`$, where $`s\in\partial g(p)`$ and $`r\in\partial f(x_1)`$ are the subgradients found,
```math
\sigma^2(\|e\|^2+\|d\|^2)-\|Q\|^2=2\sigma\bigl(\langle P,S\rangle-\mu\|P\|^2\bigr)+2\sigma\langle Q,R\rangle+\|S-d\|^2+\sigma^2\|R\|^2 .
```
This counterexample to the conjecture was found first, in an earlier Claude session. The general pattern was then found by a numerical search (Section 7).

## 7. Computations

No proof depends on the following checks. `bash run_checks.sh` needs Python 3 with numpy, takes a few seconds and compares the results with `output/`.

* `check_upper.py` forms the iterates of $`M_g`$ and $`M_f`$ from their definition as linear combinations of $`x_0,x_\star,u_0,u_\star,s_1,s_2,\dots`$ with rational coefficients and verifies, as an identity of quadratic forms, that $`D-\|B_kX_k+H_k\|^2`$ equals the sum of nonnegative terms given in Section 2. It does this for five values of $`\mu`$ for each method and all $`2\le k\le12`$.
* `check_lower.py` verifies Lemma 8 in rational arithmetic for $`K\le30`$. It also runs the resisting oracle of Section 4 in floating point against $`M_g`$, $`M_f`$, FDR and 600 random methods (any order; the points can lie outside the span of the known vectors, and the points, functions and steps can depend on earlier answers). After each run it computes the proximal maps of the finished functions in another way, checks the optimality of $`(x_\star,u_\star)`$ and compares all answers given during the run with these maps (relative error below $`10^{-9}`$). The bound of Theorem 2 held always, with equality for $`M_g`$ and $`M_f`$.
* `random_problems.py` tests Theorem 1 and the bound for FDR for $`K\in\{2,4,6,8\}`$ on 4000 random monotone inclusions, whose operators are affine on random subspaces, and Proposition 5 numerically.
* `pep_sdp.py` (optional, needs cvxpy) computes the worst case of $`M_g`$, $`M_f`$ and FDR over all $`f,g`$ as a semidefinite program [DT], [THG], for $`\mu\in\{0.1,0.5,2\}`$ and $`K\in\{2,3,4,6,8\}`$. All values agree with Theorem 1 and with $`1/(1+4N^2\mu^2)`$ with a relative error below $`10^{-4}`$.
* `search.py` (optional, needs jax and scipy) is the search that suggested the results: it minimises the worst case over all step coefficients and multipliers together. In alternating order its best values agreed with $`1/(B_K^\varphi)^2`$ to about 9 digits for $`K=2,3,4`$ and the tested $`\mu\le1`$. For $`K=4`$, $`\mu=2`$ the short run ended at a worse value (0.0257 instead of 0.0147). The results are in `output/search.txt`.

## 8. Prior work and searches

* [CJRA] is the source of the problem. We read the definition of FDR, Theorems 2.1, 3.1 and 3.2, the definition of the class of methods in Section 3.3 and the conclusion on the arXiv page (version 2 of 20 May 2026, the newest version listed on a stored copy of 18 December 2026), and the rest partly through an automatic summary. The conclusion says: "we conjecture that the upper bound achieved by FDR is in fact exactly optimal". An undated version of the paper on an author's web page, opened by an earlier session, has the same conjecture.
* FDR and $`M_g`$ are variants of Peaceman–Rachford splitting [PR] with varying step sizes. Accelerated methods with the rate $`O(1/N^2)`$ for this problem are due to Chambolle and Pock [CP] and Davis and Yin [DY]. We cite these three through [CJRA].
* Two recent papers on Peaceman–Rachford and Douglas–Rachford splitting, arXiv:2601.12190 and arXiv:2611.21377, and the paper arXiv:1407.5210 of Davis and Yin were searched through automatic summaries. They treat linear rates under further assumptions or constant step sizes, and not the present question.

On 2027-01-02 three sessions searched the web, with about 12 queries, for a later paper, a correction, a counterexample or an exact solution. Nothing was found. A list of citing papers on one web site contained two titles. One, arXiv:2607.05947, is on higher-order derivatives and the computation of fixed points; we know only its title. The other is [HGLBY], of 30 December 2026. We read its first five pages (abstract, main results, related work and oracle model). It determines exact worst-case residuals of Douglas–Rachford splitting for projections onto two affine subspaces, and says that its results do not concern general convex sets or other proximal maps. Of [CJRA] it says that the leading constant is determined there; it mentions neither the conjecture nor an exact value for the problem studied here. The proofs are short, so an independent solution may exist that we did not find.

Not studied here: randomised methods, dimensions below $`2K+1`$, both functions strongly convex, and other measures such as function values.

## 9. Review

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong and worked without the web. So the comparison with [CJRA] and the other statements about the literature were not checked by it; the author session compared the class of methods, FDR and the theorems with the arXiv page itself.

It read every proof and found no mathematical error. Before it opened our programs it wrote its own from the definitions. It computed the worst cases of $`M_g`$ and $`M_f`$ for $`2\le K\le5`$ and of FDR for $`N\le3`$ as semidefinite programs, for three values of $`\mu`$; ran its own version of the resisting oracle against the three methods and 960 random adaptive methods; tested Theorem 1 on 4000 random pairs of operators and Corollary 11 on 400 random orders; and tried to find better methods numerically. All results agreed with the text. For $`K=2`$ its search found the claimed optimal value in all four orders and nothing better. For $`K=3`$ its search from random starts was inconclusive, and searches from the claimed optimum found nothing better.

It asked for the hypotheses on the dimension and on deterministic methods in the abstract, a more exact comparison of the step sizes with FDR, and several clarifications of wording. It also found that one test in `check_lower.py` was less strict than described and that the random methods there were less adaptive than described. All this was changed in the text and in the program, which passes a stricter test (it compares the answers at the same points; repeating a whole run, as before, amplifies rounding errors for some random methods). The corrected version was not reviewed again. No human has checked anything.

## References

* [CJRA] G. M. Chari, U. Jang, E. K. Ryu, B. Açıkmeşe, Optimal acceleration for proximal minimization of the sum of convex and strongly convex functions, arXiv:2605.08593 (2026).
* [CP] A. Chambolle, T. Pock, A first-order primal-dual algorithm for convex problems with applications to imaging, J. Math. Imaging Vision 40 (2011) 120–145.
* [DT] Y. Drori, M. Teboulle, Performance of first-order methods for smooth convex minimization: a novel approach, Math. Program. 145 (2014) 451–482.
* [DY] D. Davis, W. Yin, A three-operator splitting scheme and its optimization applications, Set-Valued Var. Anal. 25 (2017) 829–858.
* [HGLBY] Y. Han, F. Guan, K. Lv, Y. Bai, J. Yuan, An exchange law and the cost of unknown angles for Douglas–Rachford projection oracles, arXiv:2612.48343 (2026).
* [PR] D. W. Peaceman, H. H. Rachford, The numerical solution of parabolic and elliptic differential equations, J. Soc. Indust. Appl. Math. 3 (1955) 28–41.
* [THG] A. B. Taylor, J. M. Hendrickx, F. Glineur, Smooth strongly convex interpolation and exact worst-case performance of first-order methods, Math. Program. 161 (2017) 307–345.

[CP], [DT], [DY], [PR] and [THG] were not opened; their bibliographic data are from memory.

## Changes

- Version 1 (2027-01-02): first version.
