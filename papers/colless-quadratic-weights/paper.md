# Maximally balanced trees minimize weighted quadratic Colless indices when n w(n) is nondecreasing

2026-12-24 (version 1)

> **Status.** AMR-2026-034. A sequel to [AMR-2026-033](../colless-balanced-trees/paper.md). Written by an AI system (Anthropic Claude), which also found the statements and the proofs. Theorems 1 and 2 are also proved in Lean 4 (Section 5). A second AI system (OpenAI Codex, report [ANS-504](../../reviews/ANS-504-codex-treebal-sq.md)) reviewed this text item by item and accepted Theorems 1 and 2, Lemmas 4 and 5, Proposition 3, the corollary, the remarks and the bound (2) as proved. It compared the statements with the Lean file without running Lean, checked the descriptions of [CMR] and [FHW], reran the program with identical output, and wrote a separate program. It found no error in the statements or proofs. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 7 lists what was searched.

## Abstract

For a rooted binary tree let each inner vertex $`v`$ with $`a_v\ge b_v`$ leaves on its two sides and $`n_v=a_v+b_v`$ contribute $`(a_v-b_v)^2w(n_v)`$. The weight $`w=1`$ gives the quadratic Colless index of Coronado, Mir and Rosselló, who proved that the maximally balanced tree is its only minimizer. We prove that the maximally balanced tree has the least total for every number of leaves if $`w\ge0`$ and $`n w(n)`$ is nondecreasing, so the weight may decrease as fast as $`1/n`$. If $`n w(n)`$ is strictly increasing, it is the only minimizer. The same holds for contributions $`h(a_v-b_v,n_v)`$ with $`h(0,n)=0`$ and $`h(d,n)\ge d^2h(1,n)`$, if $`h(1,n)\ge0`$ and $`n h(1,n)`$ is nondecreasing. For $`w(n)=n^{-q}`$ the exponent $`q=1`$ is the limit: for every $`q>1`$ and every cost $`f(d) n^{-q}`$ with $`f(0)=0`$ and $`f(1)>0`$, no matter how fast $`f`$ grows, the maximally balanced tree fails to be optimal for infinitely many numbers of leaves.

## 1 Definitions and results

A *tree* is an unordered, unlabelled rooted binary tree shape. For an inner vertex $`v`$ let $`a_v\ge b_v`$ be the numbers of leaves below its two children; $`(a_v,b_v)`$ is the *split* of $`v`$, and $`n_v=a_v+b_v`$. In the *maximally balanced tree*, or *MB tree*, every inner vertex has $`a_v-b_v\le1`$. There is exactly one MB tree with $`n`$ leaves; its root split is $`(\lceil n/2\rceil,\lfloor n/2\rfloor)`$. A tree is *optimal* for a cost if it has the least cost among the trees with the same number of leaves.

**Theorem 1 (proof; also in Lean).** *Let $`n\ge3`$, let $`w(3)\ge0`$, and let $`j w(j)`$ be nondecreasing for $`3\le j\le n`$. Then the MB tree with $`n`$ leaves is optimal for*

```math
Q_w(T)=\sum_{v: n_v>2}(a_v-b_v)^2 w(n_v).
```

*If $`j w(j)`$ is strictly increasing for $`3\le j\le n`$, it is the only optimal tree.*

**Theorem 2 (proof; also in Lean).** *Let $`n\ge3`$ and let $`h(d,j)`$ be real numbers for $`2\le j\le n`$ and $`0\le d\le j-2`$ such that*

- *$`h(0,j)=0`$ for all $`j`$;*
- *$`h(1,3)\ge0`$, and $`j h(1,j)`$ is nondecreasing in $`j\ge3`$;*
- *$`h(d,j)\ge d^2h(1,j)`$ for $`d\ge2`$.*

*Then the MB tree with $`n`$ leaves is optimal for $`\sum_vh(a_v-b_v,n_v)`$. If $`h(d,j)>d^2h(1,j)`$ for all $`d\ge2`$, it is the only optimal tree.*

*Proof of Theorem 2 from Theorem 1.* Let $`w(j)=h(1,j)`$, and let $`C_h`$ be the cost for $`h`$. The hypotheses give $`C_h(T)\ge Q_w(T)`$ for every tree. In the MB tree $`B`$ only the differences 0 and 1 occur, so $`C_h(B)=Q_w(B)`$. By Theorem 1, $`C_h(T)\ge Q_w(T)\ge Q_w(B)=C_h(B)`$. If the inequality is strict for $`d\ge2`$ and $`T`$ is optimal, then $`C_h(T)=Q_w(T)`$, so $`T`$ has no split with $`a_v-b_v\ge2`$, and $`T=B`$. $`\square`$

**Proposition 3 (proof).** *Let $`q>1`$, let $`f(0)=0`$ and $`f(1)>0`$, and let $`h(d,j)=f(d) j^{-q}`$. Then the MB tree is not optimal for infinitely many $`n`$. More precisely, let $`m_0\ge3`$ be odd and $`k\ge0`$ such that*

```math
f(2) 2^{-(k+1)q}\le2f(1)\left[1-\frac{1}{2^q-1}\left(\frac{m_0}{m_0-1}\right)^q\right],\qquad(1)
```

*and let $`m=m_02^k`$. Then for $`n=2m`$ the tree with root split $`(m+1,m-1)`$ and two MB trees as parts has a smaller cost than the MB tree.*

Since $`2^q-1>1`$, the bracket in (1) is positive for all large $`m_0`$, and then (1) holds for all large $`k`$.

**Corollary (proof).** *Let $`p\ge2`$. The MB tree is optimal for the cost $`(a_v-b_v)^pn_v^{-q}`$ for every number of leaves if and only if $`q\le1`$.*

*Proof.* If $`q\le1`$, then $`h(d,j)=d^pj^{-q}`$ satisfies the hypotheses of Theorem 2. If $`q>1`$, use Proposition 3. $`\square`$

**Remarks.**

- *The case $`w=1`$.* This is known: by [CMR, Theorem 3] the MB tree is the only optimal tree for the quadratic Colless index. The proof there compares the index with the Colless index [CMR, Lemma 2] and uses the minimum of the Colless index from [CFHRW].
- *Uniqueness.* For $`w(j)=1/j`$ the MB tree is optimal for every $`n`$ but not the only optimal tree: for $`n=6`$ the root split $`(4,2)`$ with balanced parts and the MB tree both have cost $`\frac23`$.
- *The hypothesis is not necessary for a single $`n`$.* For $`n=5`$ and $`w\ge0`$ the MB tree is optimal if and only if $`w(3)\le8w(5)`$, while the hypothesis contains $`3w(3)\le5w(5)`$. If the MB tree is optimal for all $`n`$, then $`m w(m)\le2m w(2m)`$ for every odd $`m\ge3`$; this is Lemma 5 below with $`k=0`$, $`f(1)=1`$ and $`f(2)=4`$.
- *Exponents below 2.* For $`f(d)=d^p`$ and $`w(j)=j^{-q}`$ the split $`(4,2)`$ for $`n=6`$ shows that $`q\le p-1`$ is necessary if the MB tree is optimal for all $`n`$. For $`p=1`$ this is sufficient by AMR-2026-033, and for $`p=2`$ by Theorem 1. The range $`1\lt p\lt2`$ is not treated in this report.

## 2 Thresholds

For $`s\ge3`$ let $`w_s(j)=1/j`$ for $`j\ge s`$ and $`w_s(j)=0`$ for $`j\lt s`$. If $`w`$ satisfies the hypothesis of Theorem 1, then on $`\lbrace3,\dots,n\rbrace`$

```math
w=3w(3) w_3+\sum_{s=4}^n\bigl(s w(s)-(s-1) w(s-1)\bigr) w_s
```

with nonnegative coefficients, and $`Q_w`$ is linear in $`w`$. So for the optimality it is enough to consider the weights $`w_s`$.

Fix $`s\ge3`$ and let $`M(n)`$ be the value of $`Q_{w_s}`$ for the MB tree with $`n`$ leaves. Put $`M(0)=0`$, and $`g(j)=1/j`$ for $`j\ge s`$, $`g(j)=0`$ for $`j\lt s`$. Then for all $`x\ge0`$:

- $`M(n)=0`$ for $`n\lt s`$;
- $`M(2x)=2M(x)`$;
- $`M(2x+1)=M(x)+M(x+1)+g(2x+1)`$.

For integers $`a\ge b\ge0`$ with $`a+b>0`$ let

```math
S(a,b)=M(a)+M(b)+\frac{(a-b)^2}{a+b}-M(a+b).
```

**Lemma 4.** *Let $`a\ge b\ge0`$ and $`a+b>0`$.*

- *(P) $`S(a,b)\ge0`$.*
- *(Q) If $`b\lt s`$ and $`a-b\ge3`$, then $`S(a,b)\ge\dfrac4{a+b}`$.*

*Proof of Theorem 1 from Lemma 4.* *Optimality.* We show $`Q_{w_s}(T)\ge M(n)`$ by induction on the number $`n`$ of leaves of $`T`$. For $`n\lt s`$ the right side is 0. Let $`n\ge s`$ and let $`(a,b)`$ be the root split of $`T`$. By induction and (P), $`Q_{w_s}(T)\ge M(a)+M(b)+(a-b)^2/n\ge M(n)`$.

*Uniqueness.* Now all coefficients of $`w_s`$ with $`4\le s\le n`$ are positive. Let $`T`$ be a tree with $`n`$ leaves that is not the MB tree. It has a vertex $`v`$ whose two parts are MB trees and with $`a_v-b_v\ge2`$; let $`s=n_v\ge4`$. For this $`s`$ the part of $`T`$ below $`v`$ has the cost $`(a_v-b_v)^2/s\ge4/s`$, and the MB tree with $`s`$ leaves has a cost of at most $`1/s`$. The induction above, applied to the vertices from $`v`$ up to the root, keeps the strict inequality, so $`Q_{w_s}(T)>M(n)`$. The other $`w_{s'}`$ contribute at least as much for $`T`$ as for the MB tree. Hence $`T`$ is not optimal. $`\square`$

## 3 Proof of Lemma 4

We use induction on $`n=a+b`$. If $`n\lt s`$, then $`M(n)=0`$, so $`S(a,b)\ge(a-b)^2/n`$, and both statements are clear. Let $`n\ge s`$ and put

```math
x=\lfloor a/2\rfloor,\quad y=\lfloor b/2\rfloor,\quad D=x-y\ge0,\quad T=x+y,\quad
L(z)=\frac1n\left(1+\frac{4z^2}{T(T+1)}\right).
```

If $`a`$ and $`b`$ have different parity, then $`n=2T+1`$ and $`T\ge1`$. The recursion for $`M`$ gives:

| $`a`$ | $`b`$ | $`n`$ | $`S(a,b)`$ |
|---|---|---|---|
| even | even | $`2T`$ | $`2S(x,y)`$ |
| odd | odd | $`2T+2`$ | $`S(x+1,y)+S(x,y+1)+g(a)+g(b)-\frac4n`$ if $`a>b`$; 0 if $`a=b`$ |
| odd | even | $`2T+1`$ | $`S(x,y)+S(x+1,y)+g(a)-L(y)`$ |
| even | odd | $`2T+1`$ | $`S(x,y)+S(x,y+1)+g(b)-L(x)`$ if $`a>b+1`$; 0 if $`a=b+1`$ |

The $`M`$-terms on both sides agree except for $`g(a)`$, $`g(b)`$ and $`g(n)=1/n`$. For the squares one needs the identities

```math
\frac{(2D)^2}{2T+2}=\frac{(D+1)^2+(D-1)^2}{T+1}-\frac4{2T+2},
```

```math
\frac{(2D+1)^2}{2T+1}=\frac{D^2}{T}+\frac{(D+1)^2}{T+1}-\frac{4y^2}{T(T+1)(2T+1)},\qquad
\frac{(2D-1)^2}{2T+1}=\frac{D^2}{T}+\frac{(D-1)^2}{T+1}-\frac{4x^2}{T(T+1)(2T+1)}.
```

They follow from $`\frac{\alpha^2}{T}+\frac{\beta^2}{T+1}-\frac{(\alpha+\beta)^2}{2T+1}=\frac{((T+1)\alpha-T\beta)^2}{T(T+1)(2T+1)}`$ with $`\alpha=D`$ and $`\beta=D\pm1`$, because $`(T+1)D-T(D+1)=D-T=-2y`$ and $`(T+1)D-T(D-1)=D+T=2x`$. If $`a-b=1`$, then $`(a,b)`$ is the split of the MB tree, and $`S(a,b)=0`$ by the recursion for $`M(n)`$; in the third row this is the case $`D=0`$. The pairs on the right satisfy the conditions of the lemma and have a smaller sum than $`n`$.

**A consequence of the induction hypothesis.** *Let $`x'+y'\lt n`$.*

- *(Q') If $`y'+1\lt s`$ and $`x'-y'\ge2`$, then $`S(x',y')\ge\dfrac4{x'+y'}`$.*

For $`x'-y'\ge3`$ this is (Q). For $`x'-y'=2`$ we have $`M(x'+y')=2M(y'+1)=0`$, and the square contributes $`\frac4{x'+y'}`$.

**Proof of (Q).** Let $`b\lt s`$ and $`a-b\ge3`$. Then $`y+1\lt s`$, and if $`b`$ is odd, also $`y+2\lt s`$. (For $`b\le1`$ this holds because $`s\ge3`$; for $`b\ge2`$ we have $`y+1\le b`$, and $`y+2\le b`$ if $`b`$ is odd.) Terms that are not mentioned are at least 0 by (P) for smaller sums, or because $`g\ge0`$.

*Even, even.* Here $`D\ge2`$. By (Q'), $`S(a,b)=2S(x,y)\ge\frac8T\ge\frac4n`$.

*Odd, odd.* Here $`D\ge2`$. By (Q'), $`S(x+1,y)\ge\frac4{T+1}=\frac8n`$, so $`S(a,b)\ge\frac8n-\frac4n=\frac4n`$.

*Odd, even.* Here $`D\ge1`$. By (Q'), $`S(x+1,y)\ge\frac4{T+1}\ge\frac6n`$, where the last step is $`4(2T+1)\ge6(T+1)`$. Since $`2y\le T`$, we have $`L(y)\le\frac2n`$. So $`S(a,b)\ge\frac4n`$.

*Even, odd.* Here $`a-b=2D-1`$, so $`D\ge2`$. By (Q'), $`S(x,y)\ge\frac4T\ge\frac8n`$.

- If $`D=2`$, then $`2x=T+2`$ and $`T\ge2`$, so $`4x^2=(T+2)^2\le3T(T+1)`$ and $`L(x)\le\frac4n`$. So $`S(a,b)\ge\frac4n`$.
- If $`D\ge3`$, then (Q') also gives $`S(x,y+1)\ge\frac4{T+1}\ge\frac1n`$. Since $`x\le T`$, we have $`L(x)\le\frac5n`$. So $`S(a,b)\ge\frac8n+\frac1n-\frac5n=\frac4n`$.

**Proof of (P).** The first row is clear by induction. If $`a-b\le1`$, then $`S(a,b)=0`$. If $`b\lt s`$ and $`a-b\ge3`$, use (Q), which has just been proved for the same $`a,b`$. If $`b\lt s`$ and $`a-b=2`$ with $`a,b`$ odd, then $`M(n)=2M(b+1)=4M(\frac{b+1}2)`$, and $`\frac{b+1}2\lt s`$, so $`M(n)=0`$ and $`S(a,b)\ge0`$. There remains $`b\ge s`$ with $`a,b`$ not both even and $`a-b\ge2`$. Then $`g(a)=\frac1a`$ and $`g(b)=\frac1b`$, and by induction it is enough that the $`g`$-terms are at least as large as the negative term.

*Odd, odd.* $`\frac1a+\frac1b\ge\frac4{a+b}`$.

*Odd, even.* $`\frac1a\ge L(y)`$ means $`\frac ba\ge\frac{4y^2}{T(T+1)}`$, that is, $`T(T+1)\ge2y(2x+1)`$. The difference of the two sides is $`D(D+1)\ge0`$.

*Even, odd.* $`\frac1b\ge L(x)`$ means $`\frac ab\ge\frac{4x^2}{T(T+1)}`$, that is, $`T(T+1)\ge2x(2y+1)`$. The difference of the two sides is $`D(D-1)\ge0`$. $`\square`$

## 4 Proof of Proposition 3

**Lemma 5.** *Let $`w`$ be any weight and $`h(d,j)=f(d) w(j)`$ with $`f(0)=0`$. Let $`m_0\ge3`$ be odd, $`k\ge0`$ and $`m=m_02^k`$. The cost of the tree with $`2m`$ leaves, root split $`(m+1,m-1)`$ and MB trees as parts, minus the cost of the MB tree with $`2m`$ leaves, is*

```math
\Delta=f(2) w(2m)+f(1)\left[\sum_{i=1}^k\bigl(w(m_02^i+1)+w(m_02^i-1)\bigr)-2w(m_0)\right].
```

*Proof.* Let $`B(j)`$ be the cost of the MB tree with $`j`$ leaves, and $`A_k=B(m+1)+B(m-1)-2B(m)`$ for $`m=m_02^k`$. Since $`f(0)=0`$, the MB tree with $`2m`$ leaves has cost $`2B(m)`$, so $`\Delta=f(2) w(2m)+A_k`$.

For $`k=0`$ the number $`m_0`$ is odd. With $`u=\frac{m_0-1}2`$ we have $`B(m_0+1)=2B(u+1)`$, $`B(m_0-1)=2B(u)`$ and $`B(m_0)=B(u)+B(u+1)+f(1) w(m_0)`$, so $`A_0=-2f(1) w(m_0)`$.

For $`k\ge1`$ the number $`m`$ is even. With $`u=\frac m2=m_02^{k-1}`$ we have $`B(m+1)=B(u+1)+B(u)+f(1) w(m+1)`$, $`B(m-1)=B(u)+B(u-1)+f(1) w(m-1)`$ and $`B(m)=2B(u)`$, so $`A_k=A_{k-1}+f(1)(w(m+1)+w(m-1))`$. $`\square`$

*Proof of Proposition 3.* Let $`w(j)=j^{-q}`$. For $`i\ge1`$ we have $`m_02^i-1\ge(m_0-1)2^i`$, so

```math
\sum_{i=1}^k\bigl(w(m_02^i+1)+w(m_02^i-1)\bigr)\le2(m_0-1)^{-q}\sum_{i=1}^k2^{-iq}\lt\frac{2(m_0-1)^{-q}}{2^q-1}\quad(k\ge1),
```

and for $`k=0`$ the sum is 0. Since $`w(2m)=m_0^{-q}2^{-(k+1)q}`$, Lemma 5 gives

```math
m_0^q\Delta\lt f(2) 2^{-(k+1)q}-2f(1)\left[1-\frac1{2^q-1}\left(\frac{m_0}{m_0-1}\right)^q\right]\le0
```

by (1). $`\square`$

**Examples (computation, exact).** For $`q=2`$ the program evaluates $`\Delta`$ as a rational number.

| $`f(d)`$ | $`m_0`$ | $`k`$ | $`n`$ | root split | $`\Delta`$ |
|---|---|---|---|---|---|
| $`d^2`$ | 3 | 0 | 6 | $`(4,2)`$ | $`-\frac19`$ |
| $`d^4`$ | 3 | 1 | 12 | $`(7,5)`$ | $`-\frac{559}{11025}`$ |
| $`d^4`$ | 5 | 1 | 20 | $`(11,9)`$ | $`-\frac{4751}{245025}`$ |

In each row $`k`$ is the least value with $`\Delta\lt0`$ for this $`m_0`$.

**How large $`n`$ has to be.** For $`q`$ close to 1 and large $`f(2)/f(1)`$ these examples are large. Let $`\rho=f(2)/f(1)`$ and $`X=2^q>2`$. Since $`j\mapsto j^{-q}`$ is convex, $`w(j+1)+w(j-1)\ge2w(j)`$, and Lemma 5 gives

```math
\frac{m_0^q\Delta}{f(1)}\ge\rho X^{-(k+1)}-2+\frac{2(1-X^{-k})}{X-1}.
```

So $`\Delta\lt0`$ is possible only if

```math
2^{(k+1)q}>\frac{\rho(X-1)-2X}{2(X-2)}.\qquad(2)
```

For fixed $`\rho>4`$ the right side tends to infinity as $`q\to1`$. For $`f(d)=d^4`$ and $`q=1.01`$ we have $`\rho=16`$ and $`X\lt2.014`$, so the right side is $`7+\frac6{X-2}>435`$. This requires $`k\ge8`$ and $`n=m_02^{k+1}\ge1536`$. So a search over $`n\le1500`$ cannot find an example of this kind, although by Proposition 3 the MB tree is not optimal for infinitely many $`n`$. The program determines the first one:

| cost | least $`n`$ for which the MB tree is not optimal | better root split |
|---|---|---|
| $`(a_v-b_v)^3n_v^{-1.01}`$ | 1280 | $`(641,639)`$ |
| $`(a_v-b_v)^4n_v^{-1.01}`$ | 4608 | $`(2305,2303)`$ |

These two values are a computation. It covers all root splits, not only those of Proposition 3, and it uses integer lower and upper bounds for $`10^{30}n^{-1.01}`$ and no floating point numbers.

## 5 The Lean proof

The file `lean/SQ.lean` contains proofs of Theorems 1 and 2 in Lean 4 with Mathlib. It does not depend on the Lean files of the other reports. It has no `sorry` and no `native_decide`. The command `#print axioms` lists only `propext`, `Classical.choice` and `Quot.sound` for the theorems below (for `exists_mb` only the first and the last).

| Statement here | Lean (namespace `SqBal`) | Remark |
|---|---|---|
| $`M(n)`$ and its recursion | `M`, `M_small`, `M_even`, `M_odd` | |
| Lemma 4 | `PQ` | (P) and (Q) in one induction |
| $`Q_{w_s}(T)\ge M(n)`$, with equality for the MB tree | `BT.le_ci`, `BT.ci_mb` | |
| a strict inequality for some $`s\ge4`$ if $`T`$ is not the MB tree | `BT.lt_ci` | |
| Theorem 1 | `BT.thm1`, `BT.thm1_unique` | |
| Theorem 2 | `BT.thm2`, `BT.thm2_unique` | `BT.Hyp` states the hypotheses |
| MB tree | `BT.exists_mb`, `BT.mb_iso` | existence and uniqueness for every number of leaves |

The trees in Lean are ordered. The uniqueness statements say that a tree has the least cost if and only if it is related to the MB tree by `Iso`, that is, equal to it up to exchanging the two children at inner vertices. The file also checks that $`w=1`$ satisfies the strict hypothesis and $`w(j)=1/j`$ the other one. Proposition 3, the corollary, Lemma 5 and the remarks are not formalized. A second AI session built the file again, with the same result.

## 6 Computations

No proof above depends on a computation. The program uses exact arithmetic.

| Claim | Label | Range |
|---|---|---|
| Lemma 4, (Q'), the table and the estimates in Section 3 | computation | $`1\le a+b\le130`$, $`3\le s\le131`$ |
| Theorem 1 for the weights $`w_s`$, by the minimum over all splits | computation | $`n\le100`$, $`3\le s\le100`$ |
| Theorems 1 and 2 with uniqueness | computation | 200 pseudorandom weights and 200 pseudorandom $`h`$, $`n\le36`$ |
| Remarks for $`n=5`$ and $`n=6`$ | computation | $`n=5`$: integers $`w(3)\le29`$, $`w(5)\le4`$ |
| Lemma 5 | computation | 10 pseudorandom weights, odd $`m_0\le39`$, $`k\le5`$, $`n\le840`$ |
| (1) implies $`\Delta\lt0`$ | computation | $`q=2`$, $`f(2)\in\lbrace4,16,1024\rbrace`$, $`m_0\in\lbrace3,5\rbrace`$, $`k\le19`$ |
| The two tables in Section 4 and the bound 435 | computation | $`q=1.01`$: all $`n\le4608`$ |

Control: the program reports failures if (Q) is claimed for $`a-b\ge2`$, if the weight in Theorem 1 is $`1/n^2`$, and if the factor 2 of $`w(m_0)`$ in Lemma 5 is replaced by 1.

For ANS-504 the reviewer wrote a separate program. It confirms (P), (Q) and (Q') for $`a+b\le160`$, Theorem 1 over all 4,012 tree shapes with at most 14 leaves for 24 weight sequences, with uniqueness for the 12 strictly increasing ones, Lemma 5 in 1,140 cases, the three examples for $`q=2`$, and the two values 1280 and 4608 for $`q=1.01`$ with its own integer bounds.

## 7 Earlier work and searches

- [CMR] introduces the quadratic Colless index $`\sum_v(a_v-b_v)^2`$. Theorem 3 there: the MB tree is its only minimizer. This is Theorem 1 for $`w=1`$. We did not find weights depending on $`n_v`$ in that paper.
- [CFHRW] determines the least Colless index and all trees that attain it.
- [FHW] studies $`\sum_vf(a_v-b_v)`$. Theorem 3.8: for strictly increasing and convex $`f`$ the MB tree is optimal, and it is the only optimal tree if $`f(1)-f(0)\lt f(2)-f(1)`$. There is no dependence on $`n_v`$.
- AMR-2026-033 proves the corresponding statements for $`\sum_v(a_v-b_v) w(n_v)`$ with nondecreasing $`w`$ and for $`h(d,j)\ge d h(1,j)`$. Its Section 5 reports a computation for $`(a_v-b_v)^2/n_v`$ and $`n\le300`$; Theorem 1 proves this case for all $`n`$. The induction with two statements (P) and (Q) is taken from there.

On 2026-12-24 we searched the catalogue of DataCite with combinations of "quadratic Colless index", "Colless", "Colless-like", "maximally balanced", "tree balance", "clade size", "normalized", "weighted" and "minimal", and looked for the word weight in the HTML version of [CMR]. Of two recent hits we read only the abstracts: arXiv:2610.40894 (means, variances and covariances of balance indices) and doi:10.5281/zenodo.25128305 (merging trees with weighted leaves); they describe other questions. In these searches we did not find a theorem on the least value of $`\sum_v(a_v-b_v)^2w(n_v)`$ for nonconstant $`w`$. The searches were not exhaustive.

## 8 Provenance

- Statements, proofs, program, Lean proof and this text: Claude.
- Review (report ANS-504): Codex. Not covered by it: a run of Lean, the list of searches in Section 7, and the changes made after it. These are the descriptions of the review, one corrected label in the output of the program, and the last sentence of the remarks in Section 1, which said before that we do not know the answer for $`1\lt p\lt2`$.

## References

- [CFHRW] T. M. Coronado, M. Fischer, L. Herbst, F. Rosselló, K. Wicke, On the minimum value of the Colless index and the bifurcating trees that achieve it, arXiv:1907.05064.
- [CMR] T. M. Coronado, A. Mir, F. Rosselló, Squaring within the Colless index yields a better balance index, arXiv:2007.14731.
- [FHW] M. Fischer, T. N. Hamann, K. Wicke, Metaconcepts of rooted tree balance, arXiv:2506.08614v3.
- AMR-2026-033, [Maximally balanced trees minimize weighted Colless indices with nondecreasing weights](../colless-balanced-trees/paper.md).

## Changes

- Version 1 (2026-12-24): first public version.
