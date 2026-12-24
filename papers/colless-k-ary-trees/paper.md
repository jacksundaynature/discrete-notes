# The least Colless-type index of k-ary trees and Lev's generalized Takagi function

2026-12-24 (version 1)

> **Status.** AMR-2026-039. Written by an AI system (Anthropic Claude), which also found the statements about trees and their proofs. Theorem 1 is also proved in Lean 4 (Section 6). The main part of Theorem 1 follows from earlier work of V. F. Lev, see below. A second AI system (OpenAI Codex, report [ANS-517](../../reviews/ANS-517-codex-treebal-kary.md)) reviewed this text item by item and accepted Theorems 1 to 3, Lemma 5, Proposition 4 and the proofs in Section 5 as proved. It checked the results quoted from [L] in that paper, compared the statements with the Lean files without running Lean, reran the program with identical output, and wrote a separate program. It found no error in the statements or proofs. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 8 lists what was searched.

## Abstract

Let every inner vertex of a rooted tree have exactly $`k`$ children, and let its cost be the largest minus the smallest number of leaves below its children. For $`k=2`$ the total is the Colless index. We ask whether the balanced tree has the least total among all $`k`$-ary trees with the same number of leaves. The answer is yes for every size if $`k=3`$ or $`k=4`$. **This follows in a few lines from an inequality that Lev proved for a generalized Takagi function** (arXiv:1202.2566, Theorems 3 and 7). This report adds: the translation to trees with a formula for the least total; more general costs and the uniqueness of the optimal tree; explicit trees which show that the answer is no for every $`k\ge5`$, for infinitely many sizes; and a direct proof for $`k=3,4`$ that does not use Lev's results and is also formalized in Lean.

## 1 Results and their relation to earlier work

Let $`k\ge2`$. A *$`k`$-ary tree* is an unordered, unlabelled rooted tree in which every inner vertex has exactly $`k`$ children. We measure its size by the number $`m`$ of inner vertices; it has $`(k-1)m+1`$ leaves. For an inner vertex $`v`$ let $`m_1,\dots,m_k`$ be the numbers of inner vertices in the subtrees at its children, and

```math
d_v=\max_im_i-\min_im_i .
```

The numbers of leaves below the children differ by $`(k-1)d_v`$ at most, with equality for the largest and the smallest one. So $`(k-1)\sum_vd_v`$ is the total in the abstract, and we work with $`\sum_vd_v`$.

A tree is *balanced* if $`d_v\le1`$ for every inner vertex $`v`$. For every $`m`$ there is exactly one balanced tree $`B_m`$: the subtrees at the children of its root are balanced and have the sizes $`\lfloor\frac{m-1+i}k\rfloor`$ for $`0\le i\lt k`$. Let $`F(m)`$ be the value of $`\sum_vd_v`$ for $`B_m`$. A tree is *optimal* for a cost if it has the least cost among the $`k`$-ary trees of the same size.

**Theorem 1 (proof; also in Lean).** *Let $`k=3`$ or $`k=4`$. Let $`f`$ be a real function on $`\lbrace0,1,2,\dots\rbrace`$ with $`f(0)=0`$, $`f(1)\ge0`$ and $`f(d)\ge d f(1)`$ for $`d\ge2`$. Then $`B_m`$ is optimal for $`\sum_vf(d_v)`$, for every $`m`$. If $`f(d)\gt d f(1)`$ for all $`d\ge2`$, it is the only optimal tree.*

**Theorem 2 (proof).** *Let $`k\ge3`$, let $`N_j=\frac{k^j-1}{k-1}`$, and let $`h`$ be the least integer with $`N_h\ge m`$. Then*

```math
F(m)=m-N_h+\sum_{j=1}^h\min\bigl(\mathrm{dist}(m-N_j,k^j\mathbb Z), k^{j-1}\bigr).\qquad(1)
```

*For $`k=3,4`$ this is the least value of $`\sum_vd_v`$ for trees with $`m`$ inner vertices.*

**Theorem 3 (proof).** *Let $`k\ge5`$. Then $`B_m`$ is not optimal for $`\sum_vd_v`$ if $`m=2k`$, and there are infinitely many such $`m`$.*

**What follows from earlier work.** For $`k=2`$ the least Colless index, its connection with the Takagi function and all optimal trees are determined in [CFHRW]. For $`k=3,4`$ and $`f(d)=d`$, Theorem 1 follows from Theorems 3 and 7 in Lev's paper [L]; Section 2 gives the derivation. Lev's Theorem 7 also has a dichotomy between $`k\le4`$ and $`k\ge5`$. His paper is about edge-isoperimetric problems in Cayley graphs and about functions with a relaxed convexity; it does not mention trees.

**What this report adds.**

- The translation to $`k`$-ary trees, and formula (1) (Section 2).
- General $`f`$ and the uniqueness in Theorem 1 (Section 2). This is a short step.
- The explicit trees for $`k\ge5`$ (Section 3).
- A direct proof of Theorem 1 without Lev's results, and its formalization (Sections 4 and 6).
- Remarks on other measures of spread (Section 5).

For $`f(d)=d`$ the balanced tree is in general not the only optimal tree. By the computation in Section 7 the first size with another optimal split at the root is $`m=6`$ for $`k=3`$ and $`m=7`$ for $`k=4`$.

## 2 Proof of Theorem 2 and of Theorem 1 from Lev's inequality

**Lev's function.** For real $`x`$ let $`\lVert x\rVert`$ be the distance to the nearest integer and $`\lVert x\rVert_{1/k}=\min(\lVert x\rVert,\frac1k)`$. Lev defines

```math
\omega_k(x)=\sum_{j\ge0}k^{-j}\lVert k^jx\rVert_{1/k}.
```

This function has period 1, and $`\omega_2`$ is the Takagi function. We use two facts from [L].

- (Lemma 1) If $`t,\rho`$ are integers with $`0\lt\rho\lt k`$ and $`r\ge1`$, then $`\omega_k(\frac{kt+\rho}{k^r})=(1-\frac\rho k)\omega_k(\frac t{k^{r-1}})+\frac\rho k\omega_k(\frac{t+1}{k^{r-1}})+\frac1{k^r}`$.
- (Theorems 3 and 7) For $`k=3,4`$ and $`x_1,\dots,x_k\in[0,1]`$,

```math
\omega_k\Bigl(\frac{x_1+\dots+x_k}k\Bigr)\le\frac{\omega_k(x_1)+\dots+\omega_k(x_k)}k+\frac1k\bigl(\max_ix_i-\min_ix_i\bigr).\qquad(2)
```

For $`k=3`$, (2) is Theorem 3. For $`k=4`$ it is the statement $`F_4=4\omega_4`$ of Theorem 7, because $`F_4`$ satisfies inequality (12) of [L].

**Change of scale.** For integers $`r\ge0`$ and $`x`$ let

```math
W_r(x)=k^r\omega_k(x/k^r)=\sum_{j=1}^r\min\bigl(\mathrm{dist}(x,k^j\mathbb Z),k^{j-1}\bigr).
```

It has period $`k^r`$. Lemma 1 says that for integers $`y_1,\dots,y_k`$ with $`\max y_i-\min y_i\le1`$ and $`r\ge1`$

```math
W_r(y_1+\dots+y_k)=W_{r-1}(y_1)+\dots+W_{r-1}(y_k)+\max_iy_i-\min_iy_i,\qquad(3a)
```

which is clear if all $`y_i`$ are equal. For $`k=3,4`$, (2) with $`x_i=y_i/k^{r-1}`$ says that

```math
W_r(y_1+\dots+y_k)\le W_{r-1}(y_1)+\dots+W_{r-1}(y_k)+\max_iy_i-\min_iy_i\qquad(3)
```

if $`0\le y_i\le k^{r-1}`$ for all $`i`$. By periodicity (3) also holds if $`-k^{r-1}\le y_i\le0`$ for all $`i`$: add $`k^{r-1}`$ to every $`y_i`$.

**Trees.** Let $`k\ge3`$ and $`V_r(m)=W_r(m-N_r)`$. Let $`m_1,\dots,m_k`$ be the sizes of the subtrees at the children of a vertex $`v`$ whose subtree has size $`m`$. Since $`N_r=kN_{r-1}+1`$ and $`m=1+\sum m_i`$, we have $`m-N_r=\sum_i(m_i-N_{r-1})`$. A tree of height at most $`r`$ has at most $`N_r`$ inner vertices. So if the subtree at $`v`$ has height at most $`r`$, then $`-N_{r-1}\le m_i-N_{r-1}\le0`$, and for $`k=3,4`$ (3) gives

```math
V_r(m)\le V_{r-1}(m_1)+\dots+V_{r-1}(m_k)+d_v.\qquad(4)
```

For all $`k\ge3`$, (4) is an equality if $`d_v\le1`$, by (3a).

For a leaf we have $`V_s(0)=W_s(-N_s)=N_s`$. Indeed $`N_s\equiv N_j`$ modulo $`k^j`$ for $`j\le s`$, and $`k^{j-1}\le N_j\le\frac{k^j-1}2`$, so also $`k^j-N_j\ge k^{j-1}`$. Hence every minimum in $`W_s(-N_s)`$ is $`k^{j-1}`$, and their sum is $`N_s`$.

Let $`T`$ be a tree with $`m`$ inner vertices and height at most $`r`$. We apply (4) at all inner vertices, from the root down, with $`r`$ reduced by 1 at each level. This gives

```math
V_r(m)\le\sum_vd_v+\sum_{\ell}N_{r-\mathrm{depth}(\ell)},
```

where $`\ell`$ runs over the leaves. Since $`\sum_\ell k^{-\mathrm{depth}(\ell)}=1`$ and there are $`(k-1)m+1`$ leaves, the last sum is $`\frac{k^r-(k-1)m-1}{k-1}=N_r-m`$. So

```math
\sum_vd_v\ge V_r(m)-N_r+m\qquad(5)
```

if $`k=3,4`$, and for all $`k\ge3`$ the balanced tree satisfies (5) with equality.

*Proof of Theorem 2.* Let $`h`$ be as in the theorem. Then $`B_m`$ has height at most $`h`$: this is clear for $`h=0`$, and for $`h\ge1`$ the subtrees at the children of the root have at most $`\lceil\frac{m-1}k\rceil\le N_{h-1}`$ inner vertices. So equality in (5) for $`r=h`$ gives $`F(m)=V_h(m)-N_h+m`$. This is (1), because $`m-N_h\equiv m-N_j`$ modulo $`k^j`$ for $`j\le h`$. The last statement of the theorem is Theorem 1 for $`f(d)=d`$. $`\square`$

*Proof of Theorem 1.* Let first $`f(d)=d`$. Let $`T`$ have $`m`$ inner vertices, and let $`r`$ be at least the height of $`T`$ and at least the height of $`B_m`$. Then (5) holds for $`T`$, with equality for $`B_m`$. So $`\sum_vd_v\ge F(m)`$ for $`T`$.

For general $`f`$ we have $`f(d)\ge d f(1)`$ for all $`d\ge0`$, with equality for $`d\le1`$. So the cost of $`T`$ is at least $`f(1)\sum_vd_v\ge f(1)F(m)`$, and this is the cost of $`B_m`$. If the inequality is strict for all $`d\ge2`$ and $`T`$ is optimal, then $`d_v\le1`$ for every $`v`$, so $`T=B_m`$. $`\square`$

## 3 The case $`k\ge5`$

*Proof of Theorem 3.* Let $`m=2k`$. The root of $`B_{2k}`$ has $`k-1`$ children with subtrees $`B_2`$ and one with $`B_1`$, because $`2(k-1)+1=2k-1`$. We have $`F(1)=0`$ and $`F(2)=1`$, so $`F(2k)=1+(k-1)=k`$.

Let $`a=\lceil\frac{k+1}2\rceil`$ and $`b=\lfloor\frac{k+1}2\rfloor`$. Let $`T`$ be the tree whose root has children with the subtrees $`B_a`$, $`B_b`$ and $`k-2`$ times $`B_1`$. Its size is $`1+a+b+(k-2)=2k`$. For $`2\le j\le k`$ the root of $`B_j`$ has $`j-1`$ children with $`B_1`$, and its other children are leaves, so $`F(j)=1`$. Hence $`T`$ has the total $`(a-1)+1+1=a+1`$. For $`k=5`$ this is $`4\lt5`$, and for $`k\ge6`$ we have $`a+1\le\frac{k+2}2+1=\frac k2+2\lt k`$. So $`B_{2k}`$ is not optimal.

If $`B_m`$ is not optimal, then $`B_{km+1}`$ is not optimal: all $`k`$ subtrees at the children of its root are $`B_m`$, and we can replace them by $`k`$ copies of a better tree without changing the cost at the root. $`\square`$

The first cases, with the totals in numbers of leaves, that is, $`(k-1)\sum_vd_v`$:

| $`k`$ | inner vertices | leaves | sizes at the root of $`T`$ (inner vertices) | balanced tree | $`T`$ |
|---|---|---|---|---|---|
| 5 | 10 | 41 | 3, 3, 1, 1, 1 | 20 | 16 |
| 6 | 12 | 61 | 4, 3, 1, 1, 1, 1 | 30 | 25 |
| 7 | 14 | 85 | 4, 4, 1, 1, 1, 1, 1 | 42 | 30 |

By computation the least $`m`$ for which $`B_m`$ is not optimal is 10 for $`k=5`$, 11 for $`k=6`$ and 12 for $`k=7`$. So $`m=2k`$ is not always the least one.

**Remark (proof, from the report ANS-517).** For every $`k\ge5`$ the balanced tree is not optimal for $`m=k+5`$ either. The root of $`B_{k+5}`$ has 4 children with $`B_2`$ and $`k-4`$ with $`B_1`$, so $`F(k+5)=1+4=5`$. The tree whose root has 2 children with $`B_3`$ and $`k-2`$ with $`B_1`$ has the same size and the total $`2+1+1=4`$. For $`k=5,6,7`$ this is the least $`m`$ by the computation above. We do not know whether it is the least one for all $`k\ge5`$.

## 4 A direct proof for $`k=3,4`$

This section proves Theorem 1 for $`f(d)=d`$ without Section 2. The idea is to rearrange the children of the children of a vertex.

**The recursion.** Put $`F(-1)=-1`$. Let $`k\ge3`$. If $`n\ge-1`$ is an integer and $`n-1=kq+r`$ with $`0\le r\lt k`$, then

```math
F(n)=(k-r)F(q)+rF(q+1)+\lbrack r\ne0\rbrack,\qquad(6)
```

where $`\lbrack\cdot\rbrack`$ is 1 if the statement is true and 0 otherwise. For $`n\ge1`$ this is the definition of $`B_n`$. For $`n=0`$ we have $`q=-1`$ and $`r=k-1`$, and the right side is $`-1+0+1`$. For $`n=-1`$ we have $`q=-1`$ and $`r=k-2\ge1`$, and the right side is $`-2+0+1`$.

**Proposition 4 (proof; also in Lean).** *Let $`k=3`$ or $`k=4`$, let $`x_1,\dots,x_k\ge-1`$ be integers, and let $`n=1+\sum x_i\ge-1`$. Then*

```math
F(n)\le\sum_iF(x_i)+\max_ix_i-\min_ix_i.
```

For $`x_i\ge0`$ this gives Theorem 1 for $`f(d)=d`$ by induction on the size. The proof uses a statement about finite sets.

**Lemma 5 (proof; also in Lean for the arrangement used below).** *Let $`k=3`$ or $`k=4`$. For $`1\le i\le k`$ let $`E_i\subset\lbrace1,\dots,k\rbrace`$ be a set with $`r_i\le k-1`$ elements. Let $`P,Q\subset\lbrace1,\dots,k\rbrace`$ be nonempty, and either disjoint or both equal to $`\lbrace1,\dots,k\rbrace`$. Let*

```math
U=\Bigl|\bigcup_{i\in P}E_i\Bigr|-\max_{i\in P}r_i,\qquad I=\min_{i\in Q}r_i-\Bigl|\bigcap_{i\in Q}E_i\Bigr|,
```

*let $`\delta=0`$ if $`k`$ divides $`\sum r_i`$ and $`\delta=1`$ otherwise, and let $`p`$ be the number of $`i`$ with $`r_i\ne0`$. Then $`U+I+\delta\le p`$.*

*Proof.* Let $`R=\max_{i\in P}r_i`$, and let $`t`$ be the number of $`i\in P`$ with $`r_i\ne0`$. Then $`U=0`$ if $`t\le1`$. In general $`U\le k-R`$, and $`U`$ is at most the sum of the $`r_i`$ with $`i\in P`$, one maximal $`r_i`$ omitted.

Taking complements gives the same for $`I`$. Let $`R'=\max_{i\in Q}(k-r_i)`$ and $`b=|Q|`$. If $`b=1`$ or $`r_i=0`$ for some $`i\in Q`$, then $`I=0`$. In general $`I\le k-R'`$, and $`I`$ is at most the sum of the $`k-r_i`$ with $`i\in Q`$, one maximal $`k-r_i`$ omitted.

*Case $`U=I=0`$.* If $`\delta=1`$, then some $`r_i\ne0`$, so $`p\ge1`$.

*Case $`U\gt0`$, $`I=0`$.* Then $`p\ge t\ge2`$. If $`R=1`$, then $`U\le t-1`$, so $`U+\delta\le p`$. If $`R\ge2`$, then $`U\le k-R\le2`$. So $`U+\delta\le p`$ except possibly if $`U=2`$, $`\delta=1`$ and $`p=2`$. Then $`k=4`$, $`R=2`$ and $`t=2`$, and the other nonzero $`r_i`$ with $`i\in P`$ is at least $`U=2`$, so it is 2. All other $`r_i`$ are 0, so $`\sum r_i=4`$ and $`\delta=0`$, a contradiction.

*Case $`U=0`$, $`I\gt0`$.* Then $`r_i\ne0`$ for $`i\in Q`$, and $`p\ge b\ge2`$. If $`R'=1`$, then $`I\le b-1`$. If $`R'\ge2`$, then $`I\le2`$, and the only possible exception is again $`I=2`$, $`\delta=1`$, $`p=2`$. Then $`k=4`$, $`R'=2`$ and $`b=2`$, and both $`r_i`$ with $`i\in Q`$ are 2. All others are 0, so $`\delta=0`$, a contradiction.

*Case $`U\gt0`$, $`I\gt0`$, $`P`$ and $`Q`$ disjoint.* Then $`t\ge2`$ and $`b\ge2`$, so $`k=4`$, $`t=b=2`$ and $`p=4`$. Let $`r\le R`$ be the two values in $`P`$. Then $`U\le\min(4-R,r)\le2`$, with equality only for $`r=R=2`$. In the same way $`I\le2`$, with equality only if both values in $`Q`$ are 2. So $`U+I\le3`$, or all $`r_i`$ are 2 and $`U+I\le4`$, $`\delta=0`$.

*Case $`U\gt0`$, $`I\gt0`$, $`P=Q=\lbrace1,\dots,k\rbrace`$.* Then all $`r_i\ne0`$, so $`p=k`$. With $`\rho=k-R'=\min r_i`$ we have $`U+I\le k-R+\rho`$. If $`R\gt\rho`$, this is at most $`k-1`$. If $`R=\rho`$, then $`\sum r_i=kR`$ and $`\delta=0`$. $`\square`$

*Proof of Proposition 4.* We use induction on $`n`$.

*Let $`n\le0`$.* Let $`c`$ be the number of $`i`$ with $`x_i=-1`$, and let $`s=c+n-1`$ be the sum of the other $`x_i`$. If $`c=0`$, then $`s\lt0`$, and if $`c=k`$, then $`s=0`$ and $`n=1-k\lt-1`$; both are impossible. Let $`M\ge0`$ be the largest $`x_i`$. Since $`F\ge0`$ on nonnegative integers, the right side is at least $`-c+M+1`$, and $`F(n)=n`$. So it is enough that $`M\ge s`$. This is clear if $`c=k-1`$, because then there is only one other $`x_i`$. If $`c\le k-2\le2`$, then $`s\le1`$, and it is also clear.

*Let $`n\ge1`$.* Write $`x_i-1=kq_i+r_i`$ with $`0\le r_i\lt k`$; then $`q_i\ge-1`$. Choose sets $`E_i\subset\lbrace1,\dots,k\rbrace`$ with $`r_i`$ elements such that the numbers $`c_j`$ of $`i`$ with $`j\in E_i`$ differ by at most 1. This is possible: go through $`1,\dots,k`$ cyclically and let each $`E_i`$ take the next $`r_i`$ elements. Let

```math
y_{ij}=q_i+\lbrack j\in E_i\rbrack,\qquad z_j=1+\sum_iy_{ij}.
```

By (6), $`\sum_jF(y_{ij})=F(x_i)-\lbrack r_i\ne0\rbrack`$. The $`z_j`$ differ by at most 1, and $`\sum_jz_j=k+\sum_i(x_i-1)=n-1`$. So they are the sizes at the children of the root of $`B_n`$. In particular $`0\le z_j\lt n`$, and $`F(n)=\sum_jF(z_j)+\delta`$ with $`\delta`$ as in Lemma 5, because $`n-1\equiv\sum r_i`$ modulo $`k`$. By the induction hypothesis for $`y_{1j},\dots,y_{kj}`$,

```math
F(n)\le\delta+\sum_i\bigl(F(x_i)-\lbrack r_i\ne0\rbrack\bigr)+\sum_j\bigl(\max_iy_{ij}-\min_iy_{ij}\bigr).
```

Let $`P`$ be the set of $`i`$ for which $`q_i`$ is maximal and $`Q`$ the set of $`i`$ for which it is minimal, and let $`q^+,q^-`$ be these values. Then $`P`$ and $`Q`$ are as in Lemma 5. We have $`\max_iy_{ij}\le q^++1`$, and $`\max_iy_{ij}\le q^+`$ if $`j\notin E_i`$ for all $`i\in P`$. Also $`\min_iy_{ij}\ge q^-`$, and $`\min_iy_{ij}\ge q^-+1`$ if $`j\in E_i`$ for all $`i\in Q`$. So the last sum is at most

```math
k(q^+-q^-)+\Bigl|\bigcup_{i\in P}E_i\Bigr|-\Bigl|\bigcap_{i\in Q}E_i\Bigr|=k(q^+-q^-)+\max_{i\in P}r_i-\min_{i\in Q}r_i+U+I=\max_ix_i-\min_ix_i+U+I.
```

Lemma 5 gives $`U+I+\delta-p\le0`$, and the proposition follows. $`\square`$

**Where $`k\ge5`$ fails.** For $`k=5`$ and $`(r_i)=(2,2,0,0,0)`$ with $`E_1=\lbrace1,2\rbrace`$, $`E_2=\lbrace3,4\rbrace`$ and $`P=\lbrace1,2\rbrace`$ we have $`U=2`$, $`\delta=1`$ and $`p=2`$, so Lemma 5 is false.

## 5 Remarks on other measures of spread

*Squares (proof).* For every $`k\ge2`$ the balanced tree is the only optimal tree for the cost $`\sum_v\sum_{i\lt j}(m_i-m_j)^2`$, where $`m_1,\dots,m_k`$ belong to $`v`$ as in Section 1. This is easier than Theorem 1. Let $`m_v`$ be the size of the subtree at $`v`$. The cost of $`v`$ is $`k\sum_im_i^2-(m_v-1)^2`$. In the sum over all $`v`$ each inner vertex except the root occurs once as a child. So the total is $`\sum_v\varphi(m_v)-km^2`$ with $`\varphi(x)=kx^2-(x-1)^2`$, and we have to minimize $`\sum_v\varphi(m_v)`$. Let $`H(m)`$ be its least value, with $`H(0)=0`$. We show by induction that $`H`$ is strictly convex on $`\lbrace0,\dots,m\rbrace`$ and that $`B_{m}`$ is the only optimal tree. If $`H`$ is strictly convex on $`\lbrace0,\dots,m-1\rbrace`$, the least value of $`\sum_iH(m_i)`$ with $`\sum_im_i=m-1`$ occurs only for the balanced split. When the size grows from $`j`$ to $`j+1`$, the balanced split changes in one part, from $`\lfloor\frac{j-1}k\rfloor`$ to $`\lfloor\frac{j-1}k\rfloor+1`$. So with $`\Delta H(j)=H(j+1)-H(j)`$ we have

```math
\Delta H(0)=\varphi(1)=k,\qquad\Delta H(j)=\Delta\varphi(j)+\Delta H\bigl(\lfloor\tfrac{j-1}k\rfloor\bigr)\quad(1\le j\le m-1).
```

Here $`\Delta\varphi(j)=(k-1)(2j+1)+2`$ is strictly increasing and positive, and $`\Delta H(\lfloor\frac{j-1}k\rfloor)`$ is nondecreasing in $`j`$ by induction. Also $`\Delta H(1)\gt\Delta H(0)`$. So $`H`$ is strictly convex on $`\lbrace0,\dots,m\rbrace`$. For $`k=2`$ this is the theorem of [CMR] on the squares in the Colless index.

*Colless-like indices (proof).* Mir, Rosselló and Rotger [MRR] define indices for arbitrary rooted trees. A vertex $`v`$ contributes $`D(\delta_1,\dots,\delta_c)`$, where $`\delta_i`$ is the sum of $`g(\deg u)`$ over the vertices $`u`$ of the $`i`$-th subtree, for a fixed function $`g\ge0`$, and $`D`$ is the mean deviation from the median, the variance or the standard deviation. For $`k`$-ary trees $`\delta_i=(g(k)+(k-1)g(0))m_i+g(0)`$. Let $`g(k)+(k-1)g(0)\gt0`$. The variance is a constant multiple of $`\sum_{i\lt j}(m_i-m_j)^2`$, so for every $`k`$ the balanced tree is the only $`k`$-ary tree with the least index. For $`k=3`$ the mean deviation from the median is a constant multiple of $`\max m_i-\min m_i`$, so the balanced tree is optimal among ternary trees by Theorem 1.

*Other sums for $`k=4`$ (computation).* For $`k=4`$ the balanced tree is not always optimal for the mean deviation from the median. The first exception is $`m=11`$, with $`\sum_v\sum_i|m_i-\mathrm{median}|`$ equal to 8 for $`B_{11}`$ and 6 for the best tree. For $`\sum_v\sum_{i\lt j}|m_i-m_j|`$ the first exception is $`m=16`$, with the values 16 and 15.

## 6 The Lean proof

The folder `lean` contains a proof of Theorem 1 in Lean 4 with Mathlib. It follows Section 4 and does not use Lev's results. It contains no `sorry` and no `native_decide`. The command `#print axioms` lists only `propext`, `Classical.choice` and `Quot.sound`.

| Statement here | Lean (namespace `KBal`) | Remark |
|---|---|---|
| Lemma 5 | `good3`, `good4` | only for the cyclic arrangement `E`; proved by evaluation of all cases in the kernel (`decide +kernel`) |
| The $`c_j`$ differ by at most 1 | `good3'`, `good4'` | in the same way |
| Recursion (6) | `B_rec`, `G_rec` | `B` is $`F`$, `G` is its extension by $`F(-1)=-1`$ |
| Proposition 4 | `ineq` | `base3`, `base4` for $`n\le0`$, `step` for $`n\ge1`$ |
| Theorem 1 | `KT.thm1`, `KT.thm1_unique` | real-valued $`f`$ |
| Balanced trees | `KT.exists_bal`, `KT.bal_iso` | existence and uniqueness for every size, for all $`k\ge1`$ |
| Numbers of leaves | `KT.leaves_eq`, `KT.rg_leaves` | the factor $`k-1`$ in Section 1 |

The trees in Lean are ordered. The uniqueness statement says that a tree has the least cost if and only if it is related to the balanced tree by `Iso`, that is, equal to it up to permutations of the children at inner vertices. Theorems 2 and 3, the derivation from Lev's results and Section 5 are not formalized. A second AI session built both files again, with the same result.

## 7 Computations

No proof above depends on a computation, except that the Lean proof evaluates the finite cases of Lemma 5. The program uses integers only. "All splits" means that the least cost is computed by recursion over all possible sizes at the root.

| Claim | Range |
|---|---|
| Theorem 1 for $`f(d)=d`$ and for $`f(d)=d^2`$ with uniqueness, all splits | $`k=3`$, $`m\le250`$; $`k=4`$, $`m\le90`$ |
| Formula (1), and equality in (5) for three values of $`r`$ | $`3\le k\le12`$, $`m\lt5000`$ |
| Inequality (3) at integers | $`k=3`$, $`r=4`$, $`0\le y_i\le27`$; $`k=4`$, $`r=4`$, $`0\le y_i\le32`$ |
| Theorem 3, with the trees built and their leaves counted | $`5\le k\le20`$ |
| The least $`m`$ in Section 3, all splits | $`k=5`$, $`m\le40`$; $`k=6`$, $`m\le30`$; $`k=7`$, $`m\le24`$ |
| Lemma 5 | all sets, for $`r_1\ge\dots\ge r_k`$ |
| Proposition 4 | $`k=3`$, $`x_i\le45`$; $`k=4`$, $`x_i\le20`$ |
| Squares in Section 5 with uniqueness, all splits | $`k=2,\dots,6`$ and $`m\le80,60,40,30,26`$ |
| The exceptions for $`k=4`$ in Section 5, all splits | $`m\le20`$ |

Control: with $`k=5`$ the program reports failures of Theorem 1, Lemma 5, Proposition 4 and (3). With $`F(-1)=0`$ instead of $`-1`$ it reports a failure of (6).

For ANS-517 the reviewer wrote a separate program, before looking at ours. It confirms every row of the table in the same ranges, Lemma 5 for all ordered choices of the sets, and the remark in Section 3 for $`5\le k\le100`$.

## 8 Earlier work and searches

- [L] is the source of (2) and of Lemma 1 in Section 2. The function $`\omega_k`$, the inequality for $`k=3,4`$ and the dichotomy at $`k=5`$ are his. For $`k=2`$ the inequality is due to Boros and was conjectured by Páles; see the references in [L]. We read the paper in the HTML version of ar5iv.
- The sum over the vertices of the largest minus the smallest number of leaves below the children was used before as an extension of the Colless index to trees that are not binary: it is proposed with code in a public discussion of the software tskit from 9 May 2022 [T]. We found no statement about its least value there. The reference was pointed out in the report ANS-517.
- [CFHRW] gives formulas for the least Colless index of binary trees, one of them with the Takagi function, and determines all optimal trees. Theorem 2 is an analogue for $`k\ge3`$.
- [CMR] proves for binary trees that the balanced tree is the only optimal one for the squares.
- [MRR] determines the trees with the largest Colless-like indices and shows that for suitable $`g`$ the index is 0 exactly for the fully symmetric trees.
- The survey [FHKKW] treats many balance indices. In its preprint version we found no statement about trees with a fixed number $`k\ge3`$ of children. We did not see the later book version.

On 2026-12-24 we searched the catalogue of DataCite for "Colless" and "tree balance" with "k-ary", "m-ary", "d-ary" and "ternary", for "Colless" with "Takagi" and with "multifurcating", and arXiv for titles and abstracts with "Colless" and with "k-ary trees" or "m-ary trees" and "balance". In these searches we did not find a theorem on the least value of $`\sum_vd_v`$ or of a Colless-like index for $`k`$-ary trees with $`k\ge3`$. The searches were not exhaustive.

## 9 Provenance

- Statements about trees, proofs, program, Lean proof and this text: Claude. The remark in Section 3 is from the reviewer. The proof in Section 4 was found first; the connection with [L] was noticed afterwards, in a search of the literature.
- Review (report ANS-517): Codex. Not covered by it: a run of Lean, and the changes made after it. These are the descriptions of the review, the remark in Section 3, the paragraph on [T] in Section 8, and the order of the authors of [MRR].

## References

- [CFHRW] T. M. Coronado, M. Fischer, L. Herbst, F. Rosselló, K. Wicke, On the minimum value of the Colless index and the bifurcating trees that achieve it, arXiv:1907.05064.
- [CMR] T. M. Coronado, A. Mir, F. Rosselló, Squaring within the Colless index yields a better balance index, arXiv:2007.14731.
- [FHKKW] M. Fischer, L. Herbst, S. Kersting, L. Kühn, K. Wicke, Tree balance indices: a comprehensive survey, arXiv:2109.12281.
- [L] V. F. Lev, Edge-isoperimetric problem for Cayley graphs and generalized Takagi function, arXiv:1202.2566.
- [MRR] A. Mir, F. Rosselló, L. Rotger, Sound Colless-like balance indices for multifurcating trees, arXiv:1805.01329.
- [T] Topology indices (balance and imbalance), discussion 2245 of tskit-dev/tskit on GitHub, 2022, https://github.com/tskit-dev/tskit/discussions/2245.

## Changes

- Version 1 (2026-12-24): first public version.
