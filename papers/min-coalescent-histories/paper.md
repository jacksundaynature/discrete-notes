# The minimum number of matching coalescent histories

2026-12-24 (version 2). Version 1 was not published separately; the upper bound in its Theorem 2 lacked the logarithmic factor.

> **Status.** AMR-2026-025. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex, "the reviewer" below) reviewed the proofs of Theorem 2 (report [ANS-405](../../reviews/ANS-405-codex-min-histories.md)) and Theorem 1 ([ANS-408](../../reviews/ANS-408-codex-weak-histories.md)), certified one value used in Section 6 ([ANS-419](../../reviews/ANS-419-codex-G2-53.md)), and then reviewed a combined draft of this text ([ANS-421](../../reviews/ANS-421-codex-histories-paper.md)). It found the statements correct up to small repairs, which have been made, and it supplied parts of the proofs (see "Provenance"). Those reports are about an earlier form of Theorem 2, whose upper bound was $`KN^{3/5}`$ without the logarithmic factor. The present upper bound and its proof (Sections 3.2 to 3.4) were found by Claude after them. The reviewer then examined them in the form of a note ([ANS-444](../../reviews/ANS-444-codex-hist-sharp.md)) and found them correct with small repairs, which have been made. Finally it checked this text in a short confirmation review ([ANS-461](../../reviews/ANS-461-codex-hist-v2-confirm.md)): it corrected one sentence in the proof of Lemma 5 and one reference, confirmed the conclusion for trees with 106 leaves by exact computation, and ran the four Python programs again with identical output. Apart from $`G(52)`$ and $`G(53)`$, the minimum values behind the statements for more than 46 leaves come from a single implementation and have not been independently reproduced. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 7 says what was searched.

## Abstract

For a rooted binary tree with $`m`$ leaves, used both as gene tree and as species tree, let $`h(T)`$ be the number of matching coalescent histories,
and let $`h^-_m`$ be the smallest value of $`h(T)`$ over all such trees. A general lower bound, stated by Rosenberg [1, Corollary 3.16] and attributed there to
Degnan and Salter [2], is $`h(T)\ge2^{m-2}`$. We raise the exponential rate from $`2`$ to $`4`$: for every $`0<\lambda<4`$ there is $`c(\lambda)>0`$ with $`h(T)\ge c(\lambda)\lambda^{m-1}`$ for all $`T`$. This rate is
best possible, because caterpillars have Catalan many histories; so $`(h^-_m)^{1/m}\to4`$. We then determine the order of the correction: with $`N=m-1`$

```math
cN^{3/5}(\log N)^{-2/5}\ \le\ N\log4-\log h^-_m\ \le\ KN^{3/5}(\log N)^{-2/5}
```

for large $`N`$, with absolute constants $`c,K>0`$. We list $`h^-_m`$ for $`m\le46`$. Call a tree *balanced at its branchings* if, at the root and at every other internal vertex whose two children are both internal, the numbers of leaves on the two sides differ by at most one.
For $`m=106`$ leaves no minimising tree has this property. For $`4\le m\le105`$ some minimising tree has it, according to a computation with a single implementation that has not been independently reproduced.

## 1 Setting and results

Let $`T`$ be a rooted binary tree with $`m\ge2`$ leaves. Delete the leaves. What remains is a rooted tree on the $`N=m-1`$ internal vertices of $`T`$ in
which every vertex has at most two children, and every such rooted tree arises. We write $`T`$ for this tree as well and $`|T|=N`$ for its number
of vertices. In this note $`m`$ always counts leaves, while "vertex", $`N`$ and $`|S|`$ always refer to internal vertices. A subtree with $`n`$ internal vertices has $`n+1`$ leaves; the empty subtree ($`n=0`$) is a single leaf.

A *matching coalescent history* is a map $`f`$ from the vertices to the vertices such that $`f(v)`$ is $`v`$ or an ancestor of $`v`$, and
$`f(w)`$ is $`f(v)`$ or a descendant of $`f(v)`$ whenever $`w`$ is a child of $`v`$. (The value $`f(v)`$ stands for the species-tree branch just above that
vertex. This order-preserving formulation is background; see [5, Appendix A].) Let $`h(T)`$ be the number of matching histories.

For a rooted tree $`S`$ as above and $`a\ge1`$, let $`B_S(a)`$ be the number of such maps when the root of $`S`$ may go to $`a`$ places, namely itself and
$`a-1`$ further vertices placed in a line above it; every other vertex may also use those places. We call $`a`$ the *allowance*. If the root goes to the
$`j`$-th place, counted from itself, then each child has $`j+1`$ places. Hence (Rosenberg [1, Theorem 3.1])

```math
B_S(a)=\sum_{j=1}^{a}\ \prod_{c}B_{S_c}(j+1),\qquad h(T)=B_T(1),\qquad\text{(1)}
```

where $`c`$ runs over the children of the root of $`S`$, $`S_c`$ is the subtree at $`c`$, and an empty product is $`1`$. In particular $`B_S(a)=a`$ if $`|S|=1`$,
and $`B_S`$ is nondecreasing. The empty tree has $`B=1`$.

**Theorem 1.** Let $`3\le\lambda<4`$. There is $`c(\lambda)>0`$ such that $`h(T)\ge c(\lambda)\ \lambda^{m-1}`$ for every $`m\ge2`$ and every rooted binary
tree $`T`$ with $`m`$ leaves. (For $`0<\lambda<3`$ this follows from the case $`\lambda=3`$.) Consequently $`\lim_{m\to\infty}\frac1m\log h^-_m=\log4`$.

**Theorem 2.** There are absolute constants $`c,K>0`$ and $`N_0`$ such that for all $`N\ge N_0`$

```math
c\,N^{3/5}(\log N)^{-2/5}\ \le\ N\log4-\log h^-_{N+1}\ \le\ K\,N^{3/5}(\log N)^{-2/5}.
```

Theorem 2 determines the order of the correction, including its logarithmic factor. It implies Theorem 1's limit, but the proof of Theorem 1 is much shorter and independent. In words, $`\log h^-_{N+1}=N\log4-\Theta\bigl(N^{3/5}(\log N)^{-2/5}\bigr)`$. For the exact minima, the quotient of $`N\log4-\log h^-_{N+1}`$ by $`N^{3/5}(\log N)^{-2/5}`$ is $`2.099`$, $`2.213`$, $`2.260`$, $`2.246`$ for $`N=20,40,80,142`$ (computation, Section 6). We do not know whether it converges.

## 2 Proof of Theorem 1

Fix $`3\le\lambda<4`$. Let $`x_0=0`$, $`x_1=1`$ and $`x_{k+1}=\lambda(x_k-x_{k-1})`$ for $`k\ge1`$. Summing the recursion gives

```math
x_1+x_2+\dots+x_{k+1}=1+\lambda x_k\qquad(k\ge0).\qquad\text{(2)}
```

**Lemma 2.** There is $`k\ge1`$ with $`x_{k+1}\le x_k`$.

*Proof.* Otherwise $`x_k>0`$ and $`r_k:=x_{k+1}/x_k>1`$ for all $`k\ge1`$, and $`r_{k+1}=\lambda(1-1/r_k)`$. Then

```math
r_k-r_{k+1}=\frac{r_k^2-\lambda r_k+\lambda}{r_k}\ge\frac{\lambda-\lambda^2/4}{r_k}>0 .
```

So $`(r_k)`$ decreases, $`r_k\le r_1=\lambda`$, and $`r_k-r_{k+1}\ge1-\lambda/4>0`$ for every $`k`$. This contradicts $`r_k>1`$. $`\square`$

Let $`H`$ be the least such $`k`$. Then $`1=x_1<x_2<\dots<x_H`$ and $`x_{H+1}\le x_H`$. Put $`\psi(k)=x_{\min(k,H)}`$ for $`k\ge1`$. Thus $`1\le\psi\le x_H`$,
$`\psi(1)=1`$ and $`\psi`$ is nondecreasing.

**Lemma 3.** $`\sum_{i=1}^{k+1}\psi(i)\ge\lambda\psi(k)`$ for all $`k\ge1`$.

*Proof.* For $`k<H`$ the left side is $`1+\lambda x_k`$ by (2). For $`k=H`$ it is at least $`x_1+\dots+x_{H+1}=1+\lambda x_H`$, because $`x_{H+1}\le x_H`$.
For $`k>H`$ the left side is at least its value at $`H`$, and the right side equals its value at $`H`$. $`\square`$

Let $`L=\lceil\lambda x_H\rceil`$.

**Proposition 4.** $`B_S(a)\ge\lambda^{|S|}\ \psi(a-L)`$ for every nonempty $`S`$ and every $`a>L`$.

*Proof.* Induction on $`|S|`$. If $`|S|=1`$, then $`B_S(a)=a>L\ge\lambda x_H\ge\lambda\psi(a-L)`$. Let $`|S|>1`$ and let the root have $`r\in\lbrace 1,2\rbrace`$ children.
Put $`k=a-L\ge1`$. In (1) keep only the terms $`j=L,L+1,\dots,a`$. The arguments $`j+1`$ of the children exceed $`L`$, so by induction, with
$`i=j+1-L`$ and using that the subtrees $`S_c`$ have $`|S|-1`$ vertices together,

```math
B_S(a)\ \ge\ \lambda^{|S|-1}\sum_{i=1}^{k+1}\psi(i)^r\ \ge\ \lambda^{|S|-1}\sum_{i=1}^{k+1}\psi(i)\ \ge\ \lambda^{|S|}\psi(k),
```

by $`\psi\ge1`$ and Lemma 3. $`\square`$

*Proof of Theorem 1.* Give the root of $`T`$ depth $`0`$. Let $`Q`$ be the set of vertices of depth less than $`L`$; since a vertex has at most two children,
$`|Q|\le2^L-1`$. The other vertices form disjoint subtrees $`S_1,\dots,S_t`$ rooted at the vertices of depth $`L`$ ($`t=0`$ is possible). Send every vertex
of $`Q`$ to the root of $`T`$. The root of $`S_i`$ may then go to itself or to any of its $`L`$ proper ancestors, and the choices in different $`S_i`$ are independent.
All resulting maps are matching histories and they are distinct. By Proposition 4 with $`a=L+1`$ and $`\psi(1)=1`$,

```math
h(T)\ \ge\ \prod_{i=1}^tB_{S_i}(L+1)\ \ge\ \prod_{i=1}^t\lambda^{|S_i|}\ =\ \lambda^{N-|Q|}\ \ge\ \lambda^{-(2^L-1)}\lambda^{N}.
```

So $`c(\lambda)=\lambda^{-(2^L-1)}`$ works, and $`\liminf\frac1m\log h^-_m\ge\log\lambda`$ for every $`\lambda\in[3,4)`$. For the caterpillar the tree of internal vertices
is a path and $`h`$ is the Catalan number $`\frac1{N+1}\binom{2N}{N}\le4^N`$ [1, Corollary 3.5], so $`\limsup\frac1m\log h^-_m\le\log4`$. $`\square`$

**Remarks.** (a) The constant is very small: $`L=27`$ already for $`\lambda=3`$. (b) The method stops at $`\lambda=4`$: there $`x_k=k2^{k-1}`$, which never decreases.

## 3 Theorem 2: the lower bound for $`h^-`$

We use normalized counts: $`\hat B_S(a)=4^{-|S|}B_S(a)`$ and $`\mu(n,a)=\min_{|S|=n}\hat B_S(a)`$. The plan is to show that $`\mu(n,a)\ge1`$ as soon as $`a2^a`$ is a large multiple of $`n^{3/2}`$, and then to send all vertices for which this fails to the root.

### 3.1 Chains

For the chain (path) with $`n\ge1`$ vertices, $`B(a)=C(n,a):=\frac{a}{2n+a}\binom{2n+a}{n}`$, a standard ballot number. Put $`C(0,a)=1`$ for $`a\ge1`$, and $`C(n,a)=0`$ for
$`n\ge0`$, $`a\le0`$. Then (1) reads $`C(n,a)=\sum_{k=2}^{a+1}C(n-1,k)`$ for $`n,a\ge1`$. Let $`b(n,k)=4^{-n}C(n,k)`$; it is nondecreasing in $`k`$. Direct division gives, for $`i,k\ge1`$,

```math
\rho_i(k):=\frac{b(i,k)}{b(i-1,k)}=\frac{(2i+k-1)(2i+k-2)}{4i(i+k)}=R_i(k)\Bigl(1-\frac1{2i+k}\Bigr)\Bigl(1-\frac2{2i+k}\Bigr),\quad R_i(k)=1+\frac{k^2}{4i(i+k)}.\qquad\text{(3)}
```

So $`\rho_i(k)\le R_i(k)`$, and $`R_i(k)`$ decreases in $`i`$. We also use

```math
b(e,k)\ \ge\ \frac{1}{4(e+1)^{3/2}}\prod_{i=1}^eR_i(k)\qquad(e\ge0,\ k\ge1).\qquad\text{(4)}
```

Indeed, the product of the two correction factors in (3) is smallest at $`k=1`$, where it equals $`4^e/\bigl((2e+1)^2\binom{2e}e\bigr)`$, and $`\binom{2e}e4^{-e}\le(e+1)^{-1/2}`$.

For all $`n,a\ge1`$,

```math
\mu(n,a)\ \ge\ 4^{-n}\binom{a+n-1}n\ \ge\ \frac{a^n}{n!\,4^n}\ \ge\ \Bigl(\frac a{2(n+1)}\Bigr)^n.\qquad\text{(5)}
```

To see this, fix a linear extension of $`S`$ with ancestors first. Assigning the $`a`$ places allowed for the root along it by a weakly monotone sequence, so that descendants never go above ancestors, gives
$`\binom{a+n-1}n`$ different maps. The last step is $`n!\le(\frac{n+1}2)^n`$.

### 3.2 Ballot paths rarely go down

Let $`W_r(k,i)`$ be the number of sequences $`k=x_0,x_1,\dots,x_r=i`$ with $`2\le x_j\le x_{j-1}+1`$ for $`1\le j\le r`$. Iterating the recursion for $`C`$ gives

```math
C(m+r,k)=\sum_iW_r(k,i)\,C(m,i)\qquad(m\ge0,\ r,k\ge1).\qquad\text{(6)}
```

**Lemma 5.** There is $`m_0`$ such that for $`m\ge m_0`$, $`r\ge1`$, $`1\le t\le\sqrt m/100`$ and $`k\ge t`$

```math
\sum_{i\ge t}W_r(k,i)\,C(m,i)\ \ge\ \tfrac25\,C(m+r,k).
```

*Proof.* Let $`P_k`$ be the probability law with $`P_k(x_r=i)=W_r(k,i)C(m,i)/C(m+r,k)`$. We have to show $`P_k(x_r\ge t)\ge\frac25`$.

*Reduction to* $`k=t`$. Let $`K(k,i)=1`$ if $`2\le i\le k+1`$, and $`K(k,i)=0`$ otherwise. For $`k<k'`$ and $`i<i'`$, if $`K(k,i')K(k',i)=1`$, then $`2\le i<i'\le k+1`$, so all four entries are $`1`$. Otherwise this product is zero. Thus every ordered $`2\times2`$ minor of $`K`$ is nonnegative. By the Cauchy–Binet formula, $`W_r=K^r`$ has the same property; the products may be restricted to finite index sets, because only finitely many states are reachable in $`r`$ steps.
Put $`X_k=\sum_{i\ge t}W_r(k,i)C(m,i)`$ and $`Y_k=\sum_{j<t}W_r(k,j)C(m,j)`$. For $`k<k'`$

```math
X_{k'}Y_k-X_kY_{k'}=\sum_{i\ge t,\ j<{}t}C(m,i)\,C(m,j)\bigl(W_r(k',i)W_r(k,j)-W_r(k,i)W_r(k',j)\bigr)\ \ge\ 0 .
```

So $`P_k(x_r\ge t)=X_k/(X_k+Y_k)`$ is nondecreasing in $`k`$. Hence we may take $`k=t`$.

*Words.* Put $`n=m+r`$. Then $`C(n,k)`$ is the number of sequences $`x_0=k,x_1,\dots,x_n`$ as above. Such a sequence corresponds to a word of up-steps and down-steps of size $`1`$ that starts at height $`k`$ with an up-step, stays at height at least $`2`$ afterwards, has $`n`$ further up-steps, and ends at height $`2`$. Here $`x_j`$ is the height just before
up-step number $`j+1`$. (After $`x_n`$ we add one more up-step and then down-steps to height $`2`$, so that $`x_n`$ can be read off.) After the first up-step the word has $`n`$ up-steps and $`n+k-1`$ down-steps. Let $`J`$ be the number of up-steps among the first $`2r`$ of these letters. Since $`x_r=k+r-g`$, where $`g`$ is the number of down-steps before the $`r`$-th of these up-steps, we have $`x_r\ge k`$ if and only if $`J\ge r`$.

*Removing the constraint.* Order all words with $`n`$ up-steps and $`n+k-1`$ down-steps by comparing their heights at every time. They form a distributive lattice. The events "all heights are at least $`2`$" and "$`J\ge r`$" are increasing. By the FKG inequality [7] for the uniform measure, $`P_k(x_r\ge k)\ge P(J\ge r)`$, where on the right the word is uniform without constraint. There $`J`$ is hypergeometric:
$`2r`$ letters are drawn from $`M=2n+k-1`$ letters, of which $`n`$ are up-steps and $`n+k-1`$ are down-steps.

*The hypergeometric estimate.* We have $`0\le r-EJ=\frac{r(k-1)}M\le\frac k2`$. Since $`2r\le M-1`$,

```math
\mathop{\mathrm{Var}}\nolimits{}J=2r\cdot\frac{n(n+k-1)}{M^2}\cdot\frac{M-2r}{M-1}\ \le\ \frac{M-2r}4=\frac{2m+k-1}4\ \le\ m .
```

As $`k\le\sqrt m/100`$, Chebyshev's inequality gives $`P(|J-r|>5\sqrt m)\le\frac1{24}`$. For $`1\le x\le5\sqrt m`$ with $`r-x\ge0`$,

```math
\frac{P(J=r+x)}{P(J=r-x)}=\prod_{y=r-x}^{r+x-1}\frac{n-y}{n+k-1-y}=\prod_{y=r-x}^{r+x-1}\Bigl(1-\frac{k-1}{n+k-1-y}\Bigr)\ \ge\ 1-10\sqrt m\cdot\frac{2k}m\ \ge\ \frac45,
```

because $`n+k-1-y\ge m+k-x\ge m/2`$ for $`m\ge100`$. If $`r-x<0`$, then $`P(J=r-x)=0`$. So $`P(J\ge r)\ge\frac45P(r-5\sqrt m\le J<r)`$, hence $`\frac{23}{24}\le(1+\frac54)P(J\ge r)`$ and $`P(J\ge r)\ge\frac{23}{54}>\frac25`$. $`\square`$

### 3.3 The comparison

Let $`t(n)`$ be the least integer $`k\ge1`$ with $`k2^k\ge n^{3/2}`$. It is nondecreasing in $`n`$ and $`O(\log n)`$.

**Proposition 6.** There are integers $`Q,C_0\ge1`$ such that for all $`n\ge1`$, all $`S`$ with $`|S|=n`$ and all $`k\ge t(n)`$

```math
\hat B_S(k+C_0)\ \ge\ Q\,b(n-1,k).\qquad\text{(7)}
```

*Choice of constants.* First let $`n_0\ge\max(m_0+1,100)`$ be so large that $`t(u)\le\sqrt u/100`$ and $`\frac14u^{-3/2}\exp\bigl(\frac12\lfloor\sqrt u/8\rfloor\bigr)\ge\frac{16}7`$ for all integers $`u\ge n_0`$. Then take $`Q=40`$, $`A=2n_0`$ and $`C_0=4QA`$. The choice of $`n_0`$ does not depend on $`Q`$ and $`C_0`$.

*Step 1: sizes* $`n\le A`$. Here (7) holds for all $`k\ge1`$. Let $`a=k+C_0`$. For $`n\ge2`$ we have $`C(n-1,k)=\frac{k\ (2n+k-3)!}{(n-1)!\ (n-1+k)!}\le\frac{(k+2n)^{n-1}}{(n-1)!}\le\frac{a^{n-1}}{(n-1)!}`$, and the outer inequality is true for $`n=1`$ too. So
$`Q\ b(n-1,k)\le\frac{4nQ}a\cdot\frac{a^n}{n!\ 4^n}\le\mu(n,a)`$ by (5), since $`a\ge4QA\ge4Qn`$.

*Step 2: chains on top of a tree.* For a function $`f`$ on the positive integers put $`(\mathcal Tf)(a)=\frac14\sum_{i=2}^{a+1}f(i)`$. If $`S`$ consists of a chain of $`s`$ vertices on top of a tree $`V`$, then $`\hat B_S=\mathcal T^s\hat B_V`$ by (1). Let $`f\ge0`$ and $`g\ge0`$ with $`f(i+C_0)\ge g(i)`$ for $`i\ge2`$. Keeping only the sequences that stay at least $`2`$ after the shift by $`C_0`$, we get

```math
(\mathcal T^rf)(k+C_0)\ \ge\ 4^{-r}\sum_iW_r(k,i)\,g(i)\qquad(r,k\ge1).\qquad\text{(8)}
```

By (8) and (6), if (7) holds for $`V`$ and all $`k\ge1`$, then it holds for $`S`$ and all $`k\ge1`$. In particular (7) holds for all chains and all $`k\ge1`$, by Step 1 for $`n=1`$.

*Step 3: induction for* $`n>A`$. By Step 2 we may assume that $`S`$ consists of a chain of $`s\ge0`$ vertices on top of a vertex with two nonempty subtrees $`P,P'`$ of sizes $`p\le q`$. Let $`m=p+q`$, so $`n=m+s+1`$. If $`m+1\le A`$, then Steps 1 and 2 give (7). Let $`m\ge A=2n_0`$; then $`q\ge n_0`$. We claim

```math
\hat B_P(\kappa+C_0)\,b(q-1,\kappa)\ \ge\ \tfrac52\,b(m-1,\kappa)\qquad(\kappa\ge t(q)).\qquad\text{(9)}
```

Given (9), the induction hypothesis for $`P'`$ yields $`\hat B_P(\kappa+C_0)\hat B_{P'}(\kappa+C_0)\ge\frac52Q\ b(m-1,\kappa)`$ for $`\kappa\ge t(q)`$. For smaller $`\kappa`$ we only use that the product is nonnegative. Since $`\hat B_S=\mathcal T^{s+1}(\hat B_P\hat B_{P'})`$, (8) gives for $`k\ge t(n)\ge t(q)`$

```math
\hat B_S(k+C_0)\ \ge\ \tfrac52Q\,4^{-(s+1)}\sum_{\kappa\ge t(q)}W_{s+1}(k,\kappa)\,b(m-1,\kappa)\ \ge\ Q\,b(m+s,k)=Q\,b(n-1,k)
```

by Lemma 5 with $`m-1`$, $`s+1`$, $`t(q)`$ in place of $`m`$, $`r`$, $`t`$. It applies, because $`m-1\ge q\ge n_0`$.

*Proof of (9).* The quotient $`b(m-1,\kappa)/b(q-1,\kappa)`$ is the product of $`\rho_l(\kappa)`$ over $`q\le l\le m-1`$. By (3), $`\rho_l(\kappa)\le R_l(\kappa)\le R_q(\kappa)`$, because $`R_l(\kappa)`$ decreases in $`l`$. So $`b(m-1,\kappa)\le R^p\ b(q-1,\kappa)`$ with $`R=R_q(\kappa)=1+\frac{\kappa^2}{4q(q+\kappa)}\le1+\frac\kappa{4q}`$. So it is enough to show $`\hat B_P(\kappa+C_0)\ge\frac52R^p`$.

**Case 1:** $`p<n_0`$. By (5), $`\hat B_P(\kappa+C_0)^{1/p}/R\ge\frac1{2(p+1)}\cdot\frac{\kappa+C_0}{1+\kappa/(4q)}\ge\frac{\min(4q,C_0)}{2(p+1)}\ge\frac{4n_0}{2(p+1)}`$. This is at least $`2`$, and it equals $`n_0`$ if $`p=1`$. So its $`p`$-th power is at least $`4`$.

**Case 2:** $`p\ge n_0`$ and $`\kappa\ge6p`$. By (5) and $`q\ge p`$, $`\hat B_P(\kappa+C_0)^{1/p}/R\ge\frac1{2(p+1)}\cdot\frac{4p\kappa}{4p+\kappa}\ge\frac{2.4p}{2(p+1)}\ge1.1`$, and $`1.1^p>\frac52`$.

In the remaining cases $`p\ge n_0`$ and $`t(q)\le\kappa\le6p`$. Since $`\kappa\ge t(p)`$, the induction hypothesis (or Step 1) gives $`\hat B_P(\kappa+C_0)\ge Q\ b(p-1,\kappa)`$. Let $`R'=R_p(\kappa)\ge R`$. We show $`Q\ b(p-1,\kappa)\ge\frac52R'^p`$.

**Case 3:** $`\kappa\le\sqrt p`$. Let $`e=p-1`$. Then $`\binom{2e+\kappa}e=\binom{2e}e2^\kappa\prod_{j=1}^\kappa\bigl(1-\frac j{2(e+j)}\bigr)\ge\binom{2e}e2^\kappa\bigl(1-\frac{\kappa(\kappa+1)}{4e}\bigr)\ge\frac12\binom{2e}e2^\kappa`$. With $`\binom{2e}e4^{-e}\ge\frac12p^{-1/2}`$ and $`2e+\kappa\le3p`$ this gives

```math
b(p-1,\kappa)\ \ge\ \tfrac1{12}\,\kappa2^\kappa\,p^{-3/2}\qquad(p\ge100,\ 1\le\kappa\le\sqrt p),\qquad\text{(10)}
```

which is at least $`\frac1{12}`$ because $`\kappa\ge t(p)`$. Also $`R'^p\le e^{\kappa^2/(4p)}\le e^{1/4}`$, and $`\frac{40}{12}>\frac52e^{1/4}`$.

**Case 4:** $`\sqrt p\le\kappa\le6p`$. Let $`x(y)=\frac{\kappa^2}{4y(y+\kappa)}`$, so that $`R_y(\kappa)=1+x(y)`$. Then $`x(p)\le\frac97<2`$. For $`y\le p/4`$ we have $`x(y)\ge4x(p)`$ and $`1+4x(p)\ge(1+x(p))^2`$, so $`\log R_y(\kappa)\ge2\log R'`$. For $`y\le\sqrt p/8`$ we have $`\kappa\ge8y`$, so $`x(y)\ge\frac{8\kappa}{36y}\ge\frac{16}9`$ and $`\log R_y(\kappa)>1`$.
For these $`y`$ both bounds hold, so $`\log R_y(\kappa)-\log R'\ge\max(\log R',\ 1-\log R')\ge\frac12`$. For the other $`y\le p-1`$ this difference is nonnegative. Hence $`\sum_{y\le p-1}(\log R_y(\kappa)-\log R')\ge\frac12\lfloor\sqrt p/8\rfloor`$, and by (4)

```math
b(p-1,\kappa)\ \ge\ \tfrac14p^{-3/2}\,R'^{\,p-1}\exp\bigl(\tfrac12\lfloor\sqrt p/8\rfloor\bigr)\ \ge\ R'^{\,p}
```

by the choice of $`n_0`$, since $`R'\le\frac{16}7`$. As $`Q\ge\frac52`$, this finishes the proof. $`\square`$

**Corollary 7.** If $`n\ge1`$ and $`k\ge t(n)`$, then $`\mu(n,k+C_0)\ge1`$.

*Proof.* For $`n\le A`$ this is (5), as $`C_0\ge2(A+1)`$. Let $`n>A`$. Then $`t(n)\le\sqrt n`$ and $`b(n-1,k)\ge b(n-1,t(n))\ge\frac1{12}`$ by (10), so (7) gives $`\mu(n,k+C_0)\ge Q/12\ge1`$. $`\square`$

### 3.4 Conclusion

Let $`|T|=N`$. For a vertex $`v`$ let $`d_v`$ be its depth (the root has depth $`0`$) and $`n_v`$ the size of the subtree $`S_v`$ at $`v`$. Call $`v`$ *deep* if $`d_v+1-C_0\ge t(n_v)`$, and let $`U`$ be the set of vertices that are not deep. The root is in $`U`$. A child of a deep vertex is deep, since its depth is larger and its subtree smaller. So $`U`$ contains the parent of each of its vertices other than the root, and the
remaining vertices form disjoint subtrees $`S_v`$, where $`v`$ runs over a set $`V`$. Send every vertex of $`U`$ to the root of $`T`$. Then each $`v\in V`$ may still go to itself or to any of its $`d_v`$ proper ancestors, independently for different $`v`$, and all maps obtained are distinct matching histories. By Corollary 7

```math
h(T)\ \ge\ \prod_{v\in V}B_{S_v}(d_v+1)\ \ge\ \prod_{v\in V}4^{|S_v|}=4^{N-|U|}.
```

So $`N\log4-\log h(T)\le|U|\log4`$, and it remains to bound $`|U|`$. Let $`u_d`$ be the number of vertices of $`U`$ at depth $`d`$; clearly $`u_d\le2^d`$. Let $`d\ge2C_0`$ and $`k=d+1-C_0\ge d/2`$. If $`v\in U`$ has depth $`d`$, then $`k<t(n_v)`$, so $`n_v^{3/2}>k2^k\ge2^{-C_0}d2^d`$. The subtrees at depth $`d`$ are disjoint, so

```math
u_d\ \le\ \min\bigl(2^d,\ c_1N(d2^d)^{-2/3}\bigr),\qquad c_1=2^{2C_0/3}.
```

Let $`D`$ be the largest integer with $`2^D\le N^{3/5}(\log N)^{-2/5}`$. For large $`N`$ we have $`D\ge2C_0`$ and $`D\ge\frac12\log N`$. Then

```math
|U|\ \le\ \sum_{d\le D}2^d+c_1N\sum_{d>D}(d2^d)^{-2/3}\ \le\ 2^{D+1}+c_2N\,(D2^D)^{-2/3}\ \le\ c_3N^{3/5}(\log N)^{-2/5},
```

since $`2^D>\frac12N^{3/5}(\log N)^{-2/5}`$ and $`N\cdot(\log N)^{-2/3}\cdot N^{-2/5}(\log N)^{4/15}=N^{3/5}(\log N)^{-2/5}`$. This is the right-hand inequality of Theorem 2, with $`K=c_3\log4`$. (The constant obtained in this way is enormous; no attempt was made to reduce it.) $`\square`$

## 4 Theorem 2: the upper bound for $`h^-`$

Let $`d\ge1`$, $`M=2^d`$, and let $`T_d`$ consist of the complete binary tree with $`M-1`$ vertices, below which $`M`$ chains hang, of lengths $`\ell_1,\dots,\ell_M\in\lbrace \ell,\ell+1\rbrace`$ with $`M-1+\sum\ell_i=N`$. Assume

```math
\ell\ge6\qquad\text{and}\qquad d+1\le\ell/2.\qquad\text{(11)}
```

*Step 1: $`h(T_d)\le(9/5)^{M-1}\prod_iC(\ell_i,d+1)`$.* A vertex at depth $`i`$ is used only with allowances at most $`i+1`$. For a chain of length $`l\ge\ell`$ and $`1\le k\le\ell/2`$,

```math
\frac{C(l,k+1)}{C(l,k)}=\frac{(2l+k)(k+1)}{(l+k+1)k}\ge\frac32,
```

because $`l\ge k+3`$. We claim that $`B_S(k+1)\ge\frac32B_S(k)`$ also holds for the subtree $`S`$ at a vertex of depth $`i<d`$ when $`k+1\le i+1`$. By induction from the bottom, the summands $`f(j)=B_{S_1}(j+1)B_{S_2}(j+1)`$ satisfy $`f(j+1)\ge\frac94f(j)`$ in the range used.
So $`B_S(k)\le f(k)\sum_{t\ge0}(4/9)^t=\frac95f(k)`$, and $`\frac{B_S(k+1)}{B_S(k)}=1+\frac{f(k+1)}{B_S(k)}\ge1+\frac94\cdot\frac59=\frac94`$. This proves the claim. Applying $`B_S(k)\le\frac95B_{S_1}(k+1)B_{S_2}(k+1)`$ at all $`M-1`$ upper vertices, starting from the allowance $`1`$ at the root, gives Step 1.

*Step 2.* For $`l,k\ge1`$, $`\binom{2l+k}l\le2^k\binom{2l}l\le2^k4^l/\sqrt{\pi l}`$, so $`C(l,k)\le\dfrac{k\ 2^k4^l}{2\sqrt\pi\ l^{3/2}}`$. Since $`N\log4=(M-1)\log4+\sum\ell_i\log4`$ and $`\log4>\log\frac95`$,

```math
N\log4-\log h(T_d)\ \ge\ M\Bigl[\tfrac32\log\ell-\log M-\log(d+1)+\log\sqrt\pi\Bigr].\qquad\text{(12)}
```

*Step 3.* Fix $`\delta>0`$ and let $`M`$ be the largest power of two with $`M\le\delta N^{3/5}(\log N)^{-2/5}`$, so $`M=\theta\delta N^{3/5}(\log N)^{-2/5}`$ with $`\frac12<\theta\le1`$. Then $`\ell\sim N/M`$, and

```math
\log\ell=\tfrac25\log N+\tfrac25\log\log N-\log(\theta\delta)+o(1),\quad\log M=\tfrac35\log N-\tfrac25\log\log N+\log(\theta\delta),\quad\log(d+1)=\log\log N+\log\tfrac3{5\log2}+o(1).
```

Condition (11) holds for large $`N`$. The $`\log N`$ terms cancel ($`\frac32\cdot\frac25=\frac35`$), the $`\log\log N`$ terms cancel ($`\frac35+\frac25-1=0`$), and the bracket in (12) equals $`\frac52\log\frac1{\theta\delta}+\log\sqrt\pi-\log\frac3{5\log2}+o(1)`$.
For a small fixed $`\delta`$ it is bounded below by a positive constant, which proves the left-hand inequality of Theorem 2. $`\square`$

If one takes $`M`$ of order $`N^{3/5}`$ instead, the bracket is $`-\log\log N+O(1)`$; the smaller scale used above matches the order established in Section 3.

## 5 Exact values for small trees

All computations are in exact integer arithmetic. The minima for $`m\le9`$ are contained in the tables of Rosenberg [1].

**Complete enumeration, $`2\le m\le20`$.** All unordered rooted binary shapes were generated and (1) was evaluated. Exactly one shape attains the minimum at each size.
An enumeration written independently by the reviewer reproduced every shape count, minimum, and uniqueness statement throughout this range.

| leaves m | shapes | minimum |
|---:|---:|---:|
| 2 | 1 | 1 |
| 3 | 1 | 2 |
| 4 | 2 | 4 |
| 5 | 3 | 10 |
| 6 | 6 | 25 |
| 7 | 11 | 65 |
| 8 | 23 | 169 |
| 9 | 46 | 481 |
| 10 | 98 | 1369 |
| 11 | 207 | 3922 |
| 12 | 451 | 11236 |
| 13 | 983 | 34132 |
| 14 | 2179 | 103684 |
| 15 | 4850 | 315560 |
| 16 | 10905 | 960400 |
| 17 | 24631 | 3045840 |
| 18 | 56011 | 9659664 |
| 19 | 127912 | 30657312 |
| 20 | 293547 | 97298496 |

**Dynamic programming with pruning, $`21\le m\le46`$.** These values are not complete enumerations. The reviewer's independently written pruned program reproduced
all minima for $`m\le46`$. Uniqueness of the minimiser was not examined in this range.

| leaves m | minimum |
|---:|---:|
| 21 | 312018048 |
| 22 | 1000583424 |
| 23 | 3240382080 |
| 24 | 10493953600 |
| 25 | 34247740800 |
| 26 | 111769862400 |
| 27 | 364983830400 |
| 28 | 1191852558400 |
| 29 | 3908200392320 |
| 30 | 12815368980736 |
| 31 | 42045609191936 |
| 32 | 137946340443136 |
| 33 | 461131945700352 |
| 34 | 1541488311051264 |
| 35 | 5154148595874816 |
| 36 | 17233505799496704 |
| 37 | 57718946544216192 |
| 38 | 193313933272438416 |
| 39 | 647593684757561268 |
| 40 | 2169412072056101889 |
| 41 | 7387764630501596814 |
| 42 | 25158459722205767364 |
| 43 | 85684500688291118064 |
| 44 | 291823654518944691264 |
| 45 | 994686400958646337920 |
| 46 | 3390407257708558137600 |

*Why pruning loses no minimum.* Fix a bound $`M`$ for the number of internal vertices of the trees considered. A subtree $`S`$ with $`n`$ vertices has at most $`M-n`$ vertices above it, so its allowance is at most $`M-n+1`$. Let $`P_S=(B_S(1),\dots,B_S(M-n+1))`$ be its profile.
Suppose $`|R|=|S|`$ and $`P_R\le P_S`$ in every coordinate. By (1), where all terms are nonnegative, replacing $`S`$ by $`R`$ in a tree with at most $`M`$ vertices does not increase the profile at the parent, hence, by iteration, does not increase $`h`$. So $`S`$ may be discarded. The profiles of the parents can be computed from those kept: a parent with
$`n=1+p+q`$ vertices needs its children at allowances up to $`M-n+2`$, which is at most $`M-p+1`$ and at most $`M-q+1`$. So it suffices to combine all pairs of kept profiles for every split $`p+q=n-1`$ and to keep the undominated ones. If several shapes have the same profile, at least one representative is kept; so the minimum value is preserved, but not necessarily every minimising shape. Pruning by the single number $`B_S(1)`$ would be wrong: the reviewer found that it
first fails at $`m=13`$ ($`34556`$ instead of $`34132`$).

## 6 The shape of the minimising trees

*Status: Lemmas 8 and 9 have been reviewed. The values* $`G(52)`$ *and* $`G(53)`$ *below were confirmed by a second method. The other computations of this section come from programs of one author (Claude) and have not been reproduced independently, except where stated.*

Write $`[P\ Q]`$ for the tree whose root has the subtrees $`P,Q`$ (one may be empty), and a number $`l`$ for the chain with $`l`$ internal vertices, that is, the caterpillar with $`l+1`$ leaves.

Let $`G(n)=\min_{|S|=n}B_S(2)`$ and $`G(0)=1`$; here $`n`$ counts internal vertices, so $`G(n)`$ belongs to subtrees with $`n+1`$ leaves. Since $`h([P\ Q])=B_P(2)B_Q(2)`$,

```math
h^-_{N+1}=\min_{p+q=N-1}G(p)G(q).\qquad\text{(13)}
```

We computed $`G(n)`$ for all $`n\le141`$ with the pruning of Section 5 (`programs/g_values.cpp`), and hence $`h^-_m`$ for $`m\le143`$. A *branching* is an internal vertex whose two children are both internal. A branching, or the split at the root, is *balanced* if the sizes of its two subtrees differ by at most $`1`$; the difference is the same
whether sizes are counted in internal vertices or in leaves. We write $`p|q`$ for a split into subtrees with $`p`$ and $`q`$ internal vertices, that is, with $`p+1`$ and $`q+1`$ leaves.

**Small cases.** For $`4\le m\le105`$ some minimising tree has a branching at the root and only balanced branchings. This was computed with a single implementation (`programs/g_values.cpp`); not independently reproduced, except that for $`m\le46`$ the reviewer reproduced minimising shapes, one per size. In addition, for $`4\le m\le143`$ the minimising tree found by the program (one per size) has no branching below a vertex with exactly one internal child; so it consists of branchings with chains hanging below them.

**The balanced pattern first fails at 106 leaves.** Consider the trees

```math
T_{49}=[[11\,12][11\,12]],\qquad T_{55}=[[11\,11][11\,[9\,9]]],
```

where the index is the number of internal vertices; they have $`50`$ and $`56`$ leaves. Direct evaluation of (1) gives $`B_{T_{49}}(2)=41777283377618176517388800`$ and $`B_{T_{55}}(2)=98741761308220275334495992320`$, while

```math
G(52)=2034734170336329013529400000,
```

attained by $`[[12\ 12][12\ 13]]`$, which has $`53`$ leaves. The product of the first two numbers is $`0.99638\ldots\ G(52)^2`$. A tree with $`106`$ leaves has $`105`$ internal vertices, one of which is the root. So a balanced root split is $`52|52`$ in internal vertices, that is $`53|53`$ in leaves, and gives at least $`G(52)^2`$.
The split $`49|55`$, that is $`50|56`$ in leaves, gives less. Hence *every* minimising tree with $`106`$ leaves has root subtrees whose sizes differ by at least $`2`$. This uses only the two displayed trees and the value of $`G(52)`$. That value was also certified by a search of a different kind, written by the reviewer and run at this size by Claude and again by the reviewer, which prunes by a proved lower bound for a weighted sum and not by dominance:
it finds one tree at the budget $`G(52)`$ and none at $`G(52)-1`$ (`programs/certify_g.py`). That $`106`$ is the smallest such number of leaves (from $`4`$ on) is a weaker claim: it rests on the values of $`G(n)`$, $`n\le103`$, computed with a single implementation; not independently reproduced.

In the range $`4\le m\le143`$, every minimising tree has an unbalanced root split exactly for $`106\le m\le113`$ and $`123\le m\le131`$. For $`m=108`$ the reviewer confirmed this independently: a balanced root split is $`53|53`$ ($`54|54`$ in leaves) and gives at least $`G(53)^2`$ with $`G(53)=7457077343848350697670250000`$, while
$`[[12\ 12][12\ 13]]`$ and $`[[11\ 11][11\ [8\ 9]]]`$, a split $`52|54`$ ($`53|55`$ in leaves), give $`0.99422\ldots\ G(53)^2`$.

**Lemma 8 (root split under log-convexity).** Suppose $`G(n-1)G(n+1)>G(n)^2`$ for $`1\le n\le L-1`$. Then for $`2\le N\le L+1`$ every minimiser of $`h`$ with $`N`$ internal vertices has root subtrees with sizes differing by at most $`1`$.

*Proof.* By (13) it is enough that $`G(p)G(q)>G(p+1)G(q-1)`$ for $`p+q=N-1\le L`$, $`p\le q-2`$, which follows from strict log-convexity. $`\square`$

In our computation the strict inequality $`G(n-1)G(n+1)>G(n)^2`$ holds for $`1\le n\le140`$ except at $`n=53,54,61,62,77,86,87`$. Conditional on these computed values, Lemma 8 applies with $`L=53`$, that is, up to $`N=54`$ internal vertices, or $`m=55`$ leaves.

**Lemma 9 (exchange).** Let $`P,Q,R,S`$ be trees, possibly empty, such that $`B_P(i+1)/B_P(i)\ge B_S(i+1)/B_S(i)`$ and $`B_Q(i+1)/B_Q(i)\ge B_R(i+1)/B_R(i)`$ for all $`i\ge2`$. Then $`B_{[PQ]}(a)B_{[RS]}(a)\ge B_{[PR]}(a)B_{[QS]}(a)`$ for all $`a\ge1`$.

*Proof.* Write $`P_i=B_P(i)`$, etc. With sums over $`2\le i\le a+1`$, the Binet–Cauchy identity gives

```math
\sum P_iQ_i\sum R_iS_i-\sum P_iR_i\sum Q_iS_i=\sum_{i<{}j}(P_iS_j-P_jS_i)(Q_iR_j-Q_jR_i),
```

and in every term both factors are $`\le0`$. $`\square`$

So, if $`[P\ Q]`$ and $`[R\ S]`$ are siblings in a tree, replacing them by $`[P\ R]`$ and $`[Q\ S]`$ does not increase $`h`$. Moving a single internal vertex from a larger to a smaller sibling is different: $`[1\ 3]\to[2\ 2]`$ changes $`B(a)`$ for $`a=1,2,3,4`$ from $`28,112,304,679`$ to $`25,106,302,702`$, an increase at $`a=4`$.
We have no conjecture for the exact shape for large $`m`$.

## 7 Relation to earlier work

- **Lower bounds.** Rosenberg [1, Corollary 3.16], crediting Degnan and Salter [2], has $`h(T)\ge2^{m-2}`$ for every $`T`$. Theorem 1 raises the rate from $`2`$ to $`4`$.
- **Upper bounds on the minimum.** Among bicaterpillars (two caterpillars joined at the root) the even split is smallest [1, Corollary 3.11]. Disanto and
  Rosenberg [3] use bicaterpillars to bound $`h^-_m`$ from above when they study the ratio of the largest to the smallest count.
- **Rate 4 in fixed families.** For trees obtained by adding leaves one at a time above a fixed seed tree, the count is asymptotic to a constant times a Catalan
  number, with a constant depending on the seed [4]. This gives rate 4 in each such family but no bound uniform over all trees.
- **The maximum** is treated by Parker [6], who also identifies OEIS A306422 as the sequence of maximum counts.

We identified no earlier statement of the uniform bounds in Theorems 1 and 2 in the cited sources and in bounded searches made on 2026-12-24. These included the relevant papers, web and arXiv searches, and selected GitHub repositories.
They were not an exhaustive survey of the literature citing [1]. An OEIS search for the terms $`65,169,481,1369,3922`$ returned no sequence; the reviewer could not reach OEIS and did not confirm this.

## Provenance

- Claude (an AI system made by Anthropic) formulated Theorems 1 and 2, gave the first proofs of both, wrote the programs for Sections 5 and 6, and wrote this text.
- OpenAI Codex (a different AI model) reviewed both first versions and found the statements correct. The following is due to Codex: the short proof of Theorem 1 printed here (cutting the tree at a fixed depth and mapping the upper part to the root, which makes the second half of the original induction unnecessary)
  and identity (2); in Theorem 2, the explicit constant in (4), the argument with $`(1+x)^2\le1+4x`$ (now in Case 4 of Section 3.3), and condition (11), which the first version had omitted; and in Section 5 the written proof that pruning loses no minimum, with the control at $`m=13`$.
- Claude checked these additions. Codex then reviewed the combined draft (the explicit constants, the construction, the pruning argument, Lemmas 8 and 9, the case of $`108`$ leaves and the citations) and found it correct up to small repairs, which are included here. The passage on $`106`$ leaves, the computations for $`72<m\le143`$ and the final wording of Section 6 were added after that review.
- The first version of Theorem 2 had the upper bound $`KN^{3/5}`$. Its proof used a comparison function that lost the logarithmic factor; Codex reviewed it and made its constants explicit. Claude then found the present proof (Lemma 5, Proposition 6 and Section 3.4), which replaces it. Codex reviewed it as a note (ANS-444) and found it correct. Due to that review are the form of the total positivity argument in Lemma 5 that avoids quotients with zero denominators, the details in Case 4 of Section 3.3, the explicit condition on $`n_0`$ there, and the reference [7]. The text of Section 3 was written from the note afterwards.
- Codex then compared Section 3 with the note and checked the passage on $`106`$ leaves, the wording on the computations up to $`143`$ leaves, and the programs (ANS-461). The corrected argument for total positivity in Lemma 5 is taken from that report. The changes made after it are this correction, the reference [7], the version line, and the sentences that describe the reviews; they have not been reviewed.
- The programs in `programs/` were put into their present form after ANS-421; ANS-461 ran the four Python programs again, but not `g_values.cpp`. `budget_search.py` is Codex's program from ANS-419, unchanged. The others are by Claude. The checks in `check_proofs.py` are finite and are not used in the proofs. The other programs of the reviewer are described in its reports and are not included.
- No human has verified any of this.

## References

1. N. A. Rosenberg, Counting coalescent histories, *J. Comput. Biol.* 14 (2007), 360–377.
2. J. H. Degnan and L. A. Salter, Gene tree distributions under the coalescent process, *Evolution* 59 (2005), 24–37. (Lower-bound attribution checked in [1, Corollary 3.16]; the doubling argument in Appendix 2 was inspected by the reviewer.)
3. F. Disanto and N. A. Rosenberg, Coalescent histories for lodgepole species trees, arXiv:1503.03560 (2015).
4. F. Disanto and N. A. Rosenberg, Asymptotic properties of the number of matching coalescent histories for caterpillar-like families of species trees, arXiv:1503.05791 (2015).
5. A. Fargo, C. Hazel and D. Platt, Transfer systems on trees and opposite posets, arXiv:2609.32009 (2026).
6. B. Parker, Sharp asymptotics and stability for the maximum number of matching coalescent histories, github.com/Mind37/matching-coalescent-histories (2026), doi:10.5281/zenodo.25130018.
7. C. M. Fortuin, P. W. Kasteleyn and J. Ginibre, Correlation inequalities on some partially ordered sets, *Comm. Math. Phys.* 22 (1971), 89–103. doi:10.1007/BF01651330.
