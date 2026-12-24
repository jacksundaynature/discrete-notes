# Powers of the imbalance: when maximally balanced trees minimize weighted Colless-type indices

2026-12-24 (version 1)

> **Status.** AMR-2026-036. A sequel to [AMR-2026-033](../colless-balanced-trees/paper.md) and [AMR-2026-034](../colless-quadratic-weights/paper.md). Written by an AI system (Anthropic Claude), which also found the statements and the proofs. Theorems 1 and 2 are also proved in Lean 4 (Section 5). A second AI system (OpenAI Codex, report [ANS-506](../../reviews/ANS-506-codex-treebal-pp.md)) reviewed this text item by item and accepted Theorems 1 and 2, the corollary, the remark on uniqueness, Proposition 3, Lemma 4 and Section 4 as proved. It compared the statements with the Lean files without running Lean, checked the descriptions of [CFHRW], [CMR] and [FHW], reran the program with identical output, and wrote separate programs. It found no error in this text. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 7 lists what was searched.

## Abstract

For a rooted binary tree let each inner vertex $`v`$ with $`a_v\ge b_v`$ leaves on its two sides and $`n_v=a_v+b_v`$ contribute $`(a_v-b_v)^p w(n_v)`$, where $`1\le p\le2`$. We prove that the maximally balanced tree has the least total for every number of leaves if $`w\ge0`$ and $`n^{p-1}w(n)`$ is nondecreasing, and that it is the only minimizer if $`n^{p-1}w(n)`$ is strictly increasing. The cases $`p=1`$ and $`p=2`$ are the main theorems of AMR-2026-033 and AMR-2026-034. The proof treats all $`p`$ at once: $`d^pn^{1-p}`$ is a mixture of the costs $`d^2/(d+un)`$ with $`u>0`$, and for each of these rational costs one induction works. Together with AMR-2026-034 this settles the power weights: for real $`p\ge1`$ and $`q`$, the maximally balanced tree is optimal for $`(a_v-b_v)^pn_v^{-q}`$ for every number of leaves if and only if $`q\le\min(p-1,1)`$.

## 1 Definitions and results

A *tree* is an unordered, unlabelled rooted binary tree shape. For an inner vertex $`v`$ let $`a_v\ge b_v`$ be the numbers of leaves below its two children; $`(a_v,b_v)`$ is the *split* of $`v`$, and $`n_v=a_v+b_v`$. In the *maximally balanced tree*, or *MB tree*, every inner vertex has $`a_v-b_v\le1`$. There is exactly one MB tree with $`n`$ leaves; its root split is $`(\lceil n/2\rceil,\lfloor n/2\rfloor)`$. A tree is *optimal* for a cost if it has the least cost among the trees with the same number of leaves.

**Theorem 1 (proof; also in Lean).** *Let $`1\le p\le2`$ and $`n\ge3`$, let $`w(3)\ge0`$, and let $`j^{p-1}w(j)`$ be nondecreasing for $`3\le j\le n`$. Then the MB tree with $`n`$ leaves is optimal for*

```math
\sum_{v: n_v>2}(a_v-b_v)^p w(n_v).
```

*If $`j^{p-1}w(j)`$ is strictly increasing for $`3\le j\le n`$, it is the only optimal tree.*

**Theorem 2 (proof; also in Lean).** *Let $`1\le p\le2`$ and $`n\ge3`$, and let $`h(d,j)`$ be real numbers for $`2\le j\le n`$ and $`0\le d\le j-2`$ such that*

- *$`h(0,j)=0`$ for all $`j`$;*
- *$`h(1,3)\ge0`$, and $`j^{p-1}h(1,j)`$ is nondecreasing in $`j\ge3`$;*
- *$`h(d,j)\ge d^ph(1,j)`$ for $`d\ge2`$.*

*Then the MB tree with $`n`$ leaves is optimal for $`\sum_vh(a_v-b_v,n_v)`$. If $`h(d,j)>d^ph(1,j)`$ for all $`d\ge2`$, it is the only optimal tree.*

*Proof of Theorem 2 from Theorem 1.* Let $`w(j)=h(1,j)`$. For every tree the cost for $`h`$ is at least the cost for $`d^pw(j)`$, and for the MB tree the two are equal, because only the differences 0 and 1 occur. So Theorem 1 gives the optimality. If the inequality is strict for $`d\ge2`$ and $`T`$ is optimal, then the two costs of $`T`$ are equal, so $`T`$ has no split with $`a_v-b_v\ge2`$. $`\square`$

**Corollary (proof).** *Let $`p\ge1`$ and $`q`$ be real. The MB tree is optimal for the cost $`(a_v-b_v)^pn_v^{-q}`$ for every number of leaves if and only if $`q\le\min(p-1,1)`$.*

*Proof.* Let $`p\le2`$. If $`q\le p-1`$, then $`j^{p-1}j^{-q}`$ is nondecreasing, and Theorem 1 applies. If $`q>p-1`$, take $`n=6`$. The MB tree has cost $`2\cdot3^{-q}`$. The tree with root split $`(4,2)`$ and balanced parts has cost $`2^p6^{-q}=2^{p-1-q}\cdot2\cdot3^{-q}`$, which is smaller. For $`p\ge2`$ this is the corollary in AMR-2026-034, Section 1. $`\square`$

**Remark (uniqueness).** For $`1\le p\le2`$ and $`q=p-1`$ the two trees with 6 leaves in this proof have the same cost, so the MB tree is not the only optimal tree. For $`q\lt p-1`$ it is the only one by Theorem 1.

**Remark (the condition is not necessary for general weights; proof, from the report ANS-506).** Let $`w(j)=j^{1-p}`$ for $`j\ne4`$ and $`w(4)=2\cdot4^{1-p}`$. Then $`j^{p-1}w(j)`$ is 1, 2, 1 for $`j=3,4,5`$, so it is not nondecreasing. But the MB tree is optimal for every number of leaves. It is optimal for $`j^{1-p}`$ by Theorem 1; the larger $`w(4)`$ does not make any tree cheaper, and it does not change the cost of the MB tree, where every vertex with 4 leaves has the split $`(2,2)`$.

## 2 Reduction to rational costs

**Thresholds.** For $`s\ge3`$ let $`w_s(j)=j^{1-p}`$ for $`j\ge s`$ and $`w_s(j)=0`$ for $`j\lt s`$. Let $`z(j)=j^{p-1}w(j)`$. On $`\lbrace3,\dots,n\rbrace`$ we have

```math
w=z(3) w_3+\sum_{s=4}^n\bigl(z(s)-z(s-1)\bigr) w_s
```

with nonnegative coefficients. So for the optimality it is enough to consider the weights $`w_s`$, that is, the cost $`d^pj^{1-p}`$ restricted to the vertices with at least $`s`$ leaves.

**Mixtures.** For $`u\ge0`$, $`d\ge0`$ and $`n>0`$ let

```math
K_u(d,n)=\frac{d^2}{d+un}\quad(d>0),\qquad K_u(0,n)=0.
```

For $`1\lt p\lt2`$ and $`t\ge0`$ we have

```math
t^{p-1}=\frac{\sin((p-1)\pi)}\pi\int_0^\infty\frac{t}{t+u} u^{p-2} du .
```

With $`t=d/n`$ and after multiplication by $`d`$ this gives

```math
d^pn^{1-p}=\frac{\sin((p-1)\pi)}\pi\int_0^\infty K_u(d,n) u^{p-2} du .\qquad(1)
```

Also $`K_0(d,n)=d`$, which is the case $`p=1`$, and $`uK_u(d,n)\to d^2/n`$ for $`u\to\infty`$, which is the case $`p=2`$.

**Proposition 3 (proof; also in Lean).** *Let $`u\ge0`$ and $`s\ge3`$. The MB tree is optimal for the cost $`K_u(a_v-b_v,n_v)`$ restricted to the vertices with $`n_v\ge s`$, for every number of leaves.*

*Proof of Theorem 1 from Proposition 3.* *Optimality.* For a fixed tree the cost is a finite sum over its vertices. So for $`1\lt p\lt2`$ the inequality between the costs of the MB tree and of another tree for $`d^pj^{1-p}`$, restricted to $`j\ge s`$, follows from (1) by integration. For $`p=1`$ take $`u=0`$. For $`p=2`$ multiply by $`u`$ and let $`u\to\infty`$.

*Uniqueness.* Now all coefficients of $`w_s`$ with $`4\le s\le n`$ are positive. Let $`T`$ be a tree with $`n`$ leaves that is not the MB tree. It has a vertex $`v`$ whose two parts are MB trees and with $`a_v-b_v\ge2`$; let $`s=n_v\ge4`$. For $`w_s`$ the part of $`T`$ below $`v`$ has the cost $`(a_v-b_v)^ps^{1-p}\ge2^ps^{1-p}`$, and the MB tree with $`s`$ leaves has a cost of at most $`s^{1-p}`$. So replacing this part by the MB tree gives a tree with a smaller cost for $`w_s`$, and the cost of that tree is at least the cost of the MB tree with $`n`$ leaves. For the other thresholds $`T`$ costs at least as much as the MB tree. Hence $`T`$ is not optimal. $`\square`$

## 3 Proof of Proposition 3

Fix $`u\ge0`$ and $`s\ge3`$, and write $`K`$ for $`K_u`$. Note that $`K(2d,2n)=2K(d,n)`$, and that $`K(d,n)`$ is increasing in $`d`$. Let $`M(n)`$ be the cost of the MB tree with $`n`$ leaves for $`K`$ restricted to $`n_v\ge s`$. Put $`M(0)=0`$, and $`g(j)=K(1,j)=\frac1{1+uj}`$ for $`j\ge s`$, $`g(j)=0`$ for $`j\lt s`$. Then for all $`x\ge0`$:

- $`M(n)=0`$ for $`n\lt s`$;
- $`M(2x)=2M(x)`$;
- $`M(2x+1)=M(x)+M(x+1)+g(2x+1)`$.

For integers $`a\ge b\ge0`$ with $`a+b>0`$ let $`S(a,b)=M(a)+M(b)+K(a-b,a+b)-M(a+b)`$. Let

```math
Q(n)=\frac4{4+un}.
```

**Lemma 4.** *Let $`a\ge b\ge0`$ and $`n=a+b>0`$.*

- *(P) $`S(a,b)\ge0`$.*
- *(Q) If $`b\lt s`$ and $`a-b\ge3`$, then $`S(a,b)\ge Q(n)`$.*

Proposition 3 follows from (P) by induction on the number of leaves: if $`(a,b)`$ is the root split of $`T`$ and $`n\ge s`$, the cost of $`T`$ is at least $`M(a)+M(b)+K(a-b,n)\ge M(n)`$. For $`u=0`$ the bound in (Q) is 1, as in AMR-2026-033, and $`uQ(n)\to\frac4n`$ for $`u\to\infty`$, as in AMR-2026-034.

*Proof of Lemma 4.* We use induction on $`n`$. For $`d\ge2`$ we have $`K(d,n)\ge K(2,n)=\frac4{2+un}\ge Q(n)`$. If $`n\lt s`$, then $`M(n)=0`$, and both statements follow. Let $`n\ge s`$ and put

```math
x=\lfloor a/2\rfloor,\quad y=\lfloor b/2\rfloor,\quad D=x-y\ge0,\quad T=x+y,\quad m=T+1,\quad\omega=un.
```

If $`a-b\le1`$, then $`(a,b)`$ is the split of the MB tree and $`S(a,b)=0`$. Otherwise the recursion for $`M`$ gives:

| $`a`$ | $`b`$ | $`n`$ | $`D`$ | $`S(a,b)`$ |
|---|---|---|---|---|
| even | even | $`2T`$ | $`\ge1`$ | $`2S(x,y)`$ |
| odd | odd | $`2m`$ | $`\ge1`$ | $`S(x+1,y)+S(x,y+1)+g(a)+g(b)-R_0`$ |
| odd | even | $`2T+1`$ | $`\ge1`$ | $`S(x,y)+S(x+1,y)+g(a)-K(1,n)-R_+`$ |
| even | odd | $`2T+1`$ | $`\ge2`$ | $`S(x,y)+S(x,y+1)+g(b)-K(1,n)-R_-`$ |

with

```math
\begin{aligned}
R_0&=K(D+1,m)+K(D-1,m)-K(2D,2m),\\
R_\pm&=K(D,T)+K(D\pm1,T+1)-K(2D\pm1,2T+1).
\end{aligned}
```

**The remainders.** For $`A,B>0`$ we have $`\frac{\alpha^2}A+\frac{\beta^2}B-\frac{(\alpha+\beta)^2}{A+B}=\frac{(\alpha B-\beta A)^2}{AB(A+B)}`$. We apply this with $`\alpha=D`$, $`\beta=D\pm1`$, $`A=D+uT`$ and $`B=D\pm1+u(T+1)`$. Then $`\alpha B-\beta A=u(D\mp T)`$, where $`D-T=-2y`$ and $`D+T=2x`$. So

```math
R_+=\frac{(2uy)^2}{AB(A+B)},\qquad R_-=\frac{(2ux)^2}{AB(A+B)}\qquad(2)
```

with the respective $`B`$. For $`R_0`$ let $`\zeta=um`$. With $`A=D+1+\zeta`$ and $`B=D-1+\zeta`$ we have $`\alpha B-\beta A=2\zeta`$ and $`A+B=2(D+\zeta)`$, so

```math
R_0=\frac{2\zeta^2}{(D+\zeta)\bigl((D+\zeta)^2-1\bigr)}\qquad(3)
```

if $`B>0`$. If $`B=0`$, then $`D=1`$, $`u=0`$ and $`R_0=0`$.

**A consequence of the induction hypothesis.** *Let $`x'+y'\lt n`$.*

- *(Q') If $`y'+1\lt s`$ and $`x'-y'\ge2`$, then $`S(x',y')\ge Q(x'+y')`$.*

For $`x'-y'\ge3`$ this is (Q). For $`x'-y'=2`$ we have $`M(x'+y')=2M(y'+1)=0`$, so $`S(x',y')\ge K(2,x'+y')\ge Q(x'+y')`$.

### 3.1 Proof of (Q)

Let $`b\lt s`$ and $`a-b\ge3`$. Then $`y+1\lt s`$, and if $`b`$ is odd, also $`y+2\lt s`$. (For $`b\le1`$ this holds because $`s\ge3`$; for $`b\ge2`$ we have $`y+1\le b`$, and $`y+2\le b`$ if $`b`$ is odd.) Terms that are not mentioned are at least 0 by (P) for smaller sums, or because $`g\ge0`$ and $`M\ge0`$.

*Even, even.* Here $`D\ge2`$. By (Q'), $`S(a,b)=2S(x,y)\ge2Q(T)\ge Q(n)`$.

*Odd, odd.* Here $`D\ge2`$. By (Q'), $`S(x+1,y)\ge Q(m)=\frac4{4+\zeta}`$. Since $`Q(n)=\frac2{2+\zeta}`$,

```math
Q(m)-Q(n)=\frac{2\zeta}{(4+\zeta)(2+\zeta)}\ge\frac{2\zeta^2}{(2+\zeta)(1+\zeta)(3+\zeta)}\ge R_0.
```

The first inequality is $`(1+\zeta)(3+\zeta)\ge\zeta(4+\zeta)`$, and the second one is (3) with $`D\ge2`$. So $`S(a,b)\ge Q(m)-R_0\ge Q(n)`$.

*Odd, even, $`D=1`$.* Here $`a-b=3`$, $`T=2y+1`$ and $`a=T+2`$. We have $`M(T+1)=2M(y+1)=0`$ and $`M(T)=M(y)+M(y+1)+g(T)=g(T)`$. So

```math
S(a,b)=M(a)+M(b)+K(3,n)-K(1,n)-g(T).
```

If $`T\lt s`$, then

```math
S(a,b)-Q(n)\ge\frac9{3+\omega}-\frac1{1+\omega}-\frac4{4+\omega}=\frac{12+22\omega+4\omega^2}{(3+\omega)(1+\omega)(4+\omega)}\ge0.
```

If $`T\ge s`$, then $`M(a)\ge g(a)=K(1,a)\ge K(1,n)`$, so $`S(a,b)\ge K(3,n)-K(1,T)`$. Since $`n=2T+1\le3T`$, we have $`K(1,T)\le\frac3{3+\omega}`$, and $`S(a,b)\ge\frac6{3+\omega}\ge Q(n)`$.

*Even, odd, $`D=2`$.* Here $`a-b=3`$ and $`T=2(y+1)`$. We have $`M(T)=2M(y+1)=0`$ and $`M(T+1)=M(y+1)+M(y+2)+g(T+1)=g(T+1)\le\frac1{1+\omega/2}`$, because $`T+1\ge\frac n2`$. So

```math
S(a,b)-Q(n)\ge\frac9{3+\omega}-\frac1{1+\omega}-\frac2{2+\omega}-\frac4{4+\omega}=\frac{18\omega+14\omega^2+2\omega^3}{(3+\omega)(1+\omega)(2+\omega)(4+\omega)}\ge0.
```

*Different parity, the other cases.* Here $`D\ge2`$ if $`a`$ is odd, and $`D\ge3`$ if $`a`$ is even. By (Q') both $`S`$-terms in the table are bounded below, by $`Q(T)`$ and $`Q(T+1)`$. Since $`Q`$ is convex, their sum is at least $`2Q(\frac n2)=\frac{16}{8+\omega}`$. For the remainder we show

```math
R_\pm\le\frac{4\omega^2}{(4+\omega)(5+\omega)(6+\omega)}.\qquad(4)
```

We use $`uT\le\frac\omega2`$, and that $`\frac r{c+r}`$ is increasing in $`r`$. If $`a`$ is odd, then $`2y\le T`$, $`A\ge2+uT`$, $`B\ge3+uT`$ and $`A+B\ge5+\omega`$, so $`R_+\le\frac{uT}{2+uT}\cdot\frac{uT}{3+uT}\cdot\frac1{5+\omega}\le\frac{\omega}{4+\omega}\cdot\frac{\omega}{6+\omega}\cdot\frac1{5+\omega}`$. If $`a`$ is even, then $`2x=T+D\le2T`$, $`A\ge3+uT`$, $`B\ge2+uT`$ and $`A+B\ge5+\omega`$, so $`R_-`$ is at most 4 times the same bound. This proves (4). Now

```math
\frac{16}{8+\omega}-K(1,n)-Q(n)=\frac{16}{8+\omega}-\frac1{1+\omega}-\frac4{4+\omega}=\frac{\omega(32+11\omega)}{(8+\omega)(1+\omega)(4+\omega)},
```

and this is at least the right side of (4), because $`(32+11\omega)(5+\omega)(6+\omega)\ge4\omega(8+\omega)(1+\omega)`$; compare the coefficients. So $`S(a,b)\ge Q(n)`$.

### 3.2 Proof of (P)

If $`a,b`$ are both even or $`a-b\le1`$, this is clear. If $`b\lt s`$ and $`a-b\ge3`$, use (Q) for the same $`a,b`$. If $`b\lt s`$ and $`a-b=2`$ with $`a,b`$ odd, then $`M(n)=2M(b+1)=4M(\frac{b+1}2)=0`$, and $`S(a,b)\ge0`$. There remains $`b\ge s`$ with $`a,b`$ not both even and $`a-b\ge2`$. Then $`g(a)=K(1,a)`$ and $`g(b)=K(1,b)`$, and by induction it is enough that the $`g`$-terms are at least as large as the negative terms.

*Odd, odd.* Since $`a+b=2m`$ and $`K(1,\cdot)`$ is convex, $`g(a)+g(b)\ge\frac2{1+\zeta}`$. If $`R_0\ne0`$, then $`(D+\zeta)^2-1\ge\zeta(2+\zeta)`$, so $`R_0\le\frac{2\zeta}{(1+\zeta)(2+\zeta)}\le\frac2{1+\zeta}`$ by (3).

*Odd, even.* Since $`n-a=b=2y`$, we have $`K(1,a)-K(1,n)=\frac{2uy}{(1+ua)(1+un)}`$. Here $`A+B=2D+1+un\ge1+un`$, and

```math
AB-2uy(1+ua)=D(D+1)+2uD(T+1)+u^2D(D+1)\ge0.
```

So $`R_+\le K(1,a)-K(1,n)`$ by (2).

*Even, odd.* Since $`n-b=a=2x`$, we have $`K(1,b)-K(1,n)=\frac{2ux}{(1+ub)(1+un)}`$. Here $`A+B=2D-1+un\ge1+un`$, and

```math
AB-2ux(1+ub)=D(D-1)+2uT(D-1)+u^2D(D-1)\ge0.
```

So $`R_-\le K(1,b)-K(1,n)`$ by (2). $`\square`$

## 4 Remark: more general costs

Proposition 3 can be used for other mixtures (proof). Let $`h(d,j)=\sum_iK_{u_i}(d,j) z_i(j)`$ with $`u_i\ge0`$ and nonnegative nondecreasing $`z_i`$, or a limit of such sums. By the decomposition of $`z_i`$ into thresholds the MB tree is optimal for $`\sum_vh(a_v-b_v,n_v)`$. An example is $`(a_v-b_v)^2/(a_v-b_v+un_v)=(a_v-b_v)^2/((1+u)a_v-(1-u)b_v)`$; for $`u=1`$ this is $`(a_v-b_v)^2/(2a_v)`$.

## 5 The Lean proof

The folder `lean` contains proofs of Theorems 1 and 2 and Proposition 3 in Lean 4 with Mathlib. `PBalCore.lean` contains the induction and the trees, and `PBal.lean` the integral and the general weights. They do not depend on the Lean files of the other reports, and contain no `sorry` and no `native_decide`. The command `#print axioms` lists only `propext`, `Classical.choice` and `Quot.sound` for the theorems below (for `exists_mb` only the first and the last).

| Statement here | Lean (namespace `PBal`) | Remark |
|---|---|---|
| Lemma 4 | `PQ` | for $`d^2/(\nu d+un)`$ with $`\nu,u\ge0`$, not both 0; this contains $`d`$ and $`d^2/n`$ |
| Proposition 3 | `BT.K_opt` | |
| (1) for one vertex and for a tree | `BT.Fc_integral`, `BT.cost_integral` | uses the integral representation of $`t^{p-1}`$ in Mathlib, with an unspecified measure |
| Theorem 1 | `BT.thm1`, `BT.thm1_unique` | real $`p`$ with $`1\le p\le2`$ |
| Theorem 2 | `BT.thm2`, `BT.thm2_unique` | `BT.Hyp` states the hypotheses |
| MB tree | `BT.exists_mb`, `BT.mb_iso` | existence and uniqueness for every number of leaves |

The estimates in the induction are proved differently in Lean: after clearing denominators, all coefficients of the difference of the two sides are nonnegative. The trees in Lean are ordered. The uniqueness statements say that a tree has the least cost if and only if it is related to the MB tree by `Iso`, that is, equal to it up to exchanging the two children at inner vertices. The corollary, the remarks in Section 1 and Section 4 are not formalized. A second AI session built both files again, with the same result.

## 6 Computations

No proof above depends on a computation. The program uses exact arithmetic.

| Claim | Label | Range |
|---|---|---|
| Lemma 4, (Q') and the table | computation | 11 rational $`u`$ from 0 to 1000, $`3\le s\le60`$, $`a+b\le90`$ |
| Formulas (2) and (3) and the estimates in Section 3 | computation | the same $`u`$, $`3\le a+b\le90`$ |
| Optimality for $`d^pj^{1-p}`$ restricted to $`j\ge s`$ | computation | 11 rational $`p`$ from 1.01 to 1.99, $`n\le110`$, $`3\le s\le110`$ |

The last row does not use (1). It compares the MB tree with every root split and MB parts, with integer lower and upper bounds for $`10^{25}d^pn^{1-p}`$. Splits with two even parts are omitted, because their difference is twice the difference for the halves.

Control: the program reports failures if (Q) is claimed for $`a-b\ge2`$, and if the weight in the last row decreases slightly faster than $`j^{1-p}`$.

For ANS-506 the reviewer wrote separate programs. They confirm (P), (Q) and (Q') for $`a+b\le125`$, $`3\le s\le126`$ and 6 rational $`u`$ from 0 to 10000, and compare the MB tree with all 4,012 tree shapes with at most 14 leaves for $`p=1`$ and $`p=2`$ with six weight sequences. For $`p=\frac32`$ and two weight sequences with strictly increasing $`j^{p-1}w(j)`$ they confirm that all other shapes with at most 14 leaves cost more. The 12 rational inequalities in `PBalCore.lean` were also checked symbolically.

## 7 Earlier work and searches

- AMR-2026-033 and AMR-2026-034 prove Theorems 1 and 2 for $`p=1`$ and $`p=2`$. The induction with two statements (P) and (Q) is taken from there. AMR-2026-034 also proves that for $`q>1`$ and every $`f`$ with $`f(0)=0`$ and $`f(1)>0`$ the MB tree is not optimal for $`f(d) n^{-q}`$ for infinitely many $`n`$.
- [CMR] proves that the MB tree is the only minimizer of $`\sum_v(a_v-b_v)^2`$ (Theorem 3), and [CFHRW] determines all minimizers of the Colless index $`\sum_v(a_v-b_v)`$.
- [FHW] studies $`\sum_vf(a_v-b_v)`$. Theorem 3.8: for strictly increasing and convex $`f`$ the MB tree is optimal, and it is the only optimal tree if $`f(1)-f(0)\lt f(2)-f(1)`$. There is no dependence on $`n_v`$.

On 2026-12-24 we searched the catalogue of DataCite with combinations of "Colless", "tree balance" and "tree imbalance" with weights, power, exponent, convex, minimal and "divide-and-conquer". In these searches we did not find a theorem on the least value of $`\sum_v(a_v-b_v)^pw(n_v)`$ for nonconstant $`w`$, apart from the reports of this series. The searches were not exhaustive.

## 8 Provenance

- Statements, proofs, program, Lean proof and this text: Claude. The example in the second remark of Section 1 is from the reviewer.
- Review (report ANS-506): Codex. Not covered by it: a run of Lean, the list of searches in Section 7, and the changes made after it. These are the report number, the descriptions of the review, and the second remark in Section 1.

## References

- [CFHRW] T. M. Coronado, M. Fischer, L. Herbst, F. Rosselló, K. Wicke, On the minimum value of the Colless index and the bifurcating trees that achieve it, arXiv:1907.05064.
- [CMR] T. M. Coronado, A. Mir, F. Rosselló, Squaring within the Colless index yields a better balance index, arXiv:2007.14731.
- [FHW] M. Fischer, T. N. Hamann, K. Wicke, Metaconcepts of rooted tree balance, arXiv:2506.08614v3.
- AMR-2026-033, [Maximally balanced trees minimize weighted Colless indices with nondecreasing weights](../colless-balanced-trees/paper.md).
- AMR-2026-034, [Maximally balanced trees minimize weighted quadratic Colless indices when n w(n) is nondecreasing](../colless-quadratic-weights/paper.md).

## Changes

- Version 1 (2026-12-24): first public version.
