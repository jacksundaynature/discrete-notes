# The size of a smallest universal binary tree and the number of ordered factorizations

2026-12-25 (version 3). Version 3 adds a proof of Theorem 1 and Lemma 2 in the proof assistant Lean (Section 10 and the folder `lean`). The text of the theorems and proofs is unchanged. Version 2 (2026-12-24) added a reference that version 1 had missed, [M], and what follows from it: Proposition 10 and changes at Proposition 9 and in Section 9. The theorems, lemmas and corollaries are unchanged. The changes of version 2 have not been reviewed.

> **Status.** AMR-2026-045. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex, report [ANS-542](../../reviews/ANS-542-codex-univ.md)) reviewed a draft and accepted the theorems, lemmas and corollaries as correct, the finite parts as computer-assisted results. It asked for two repairs, in the proof of Lemma 1 and for the decimal number in Corollary 5. A second report by the same system, [ANS-551](../../reviews/ANS-551-codex-045-confirm.md), found these repairs and the values $`u(18)=54`$ and $`u(20)=64`$ in Theorem 7 correct. **The value $`u(19)=57`$, Proposition 9 and the count of the forms of the smallest trees in Section 5 were added after that and have not been reviewed. The same holds for everything added in version 2: Proposition 10, the comparison of $`f(n)`$ and $`v(n)`$, and the statements about [M].** Section 8 says which computations were repeated by the reviewer. **Theorem 1 and Lemma 2 have also been proved in Lean (version 3, Section 10); the Lean proof was not reviewed.** **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 9 lists what was searched.

## Abstract

Let $`u(n)`$ be the least number of leaves of a rooted binary tree that contains every rooted binary tree with $`n`$ leaves as an induced binary subtree. Clifton, Czabarka, Liu, Loeb, Okur, Székely and Wicke computed $`u(n)`$ for $`n\le11`$ and noticed that the values agree for $`n\le10`$ with the partial sums $`F(n)`$ of the numbers of ordered factorizations (A173382). They had no explanation. We point out that an inequality of Gawrychowski and Łopuszański for the same quantity gives $`u(n)\ge F(n)`$ for all $`n`$, because $`F`$ satisfies the corresponding recursion with equality. With a finite computation we show that $`u(n)=F(n)`$ exactly for $`n\le10`$ and $`n=12`$. We also compute $`u(n)`$ for $`12\le n\le20`$; the values for $`n=12,13,14`$, the bound $`u(15)\le36`$ and the number 535 of smallest trees for $`n=12`$ were published earlier, on 2026-12-01 [V1, V2], which we learned after version 3, and our computation is an independent one; all values for $`n\le20`$ are attained by a construction of Gawrychowski and Łopuszański with the best parameters. For larger $`n`$ that construction is not always the best one: for $`n=33`$ a more general construction published on 2026-11-26 [M] has fewer leaves. We show that $`u(n)\ge1.0179 F(n)`$ for all large $`n`$.

The labels in brackets say how each statement is supported.

## 1. Statement

A rooted binary tree is a rooted tree in which every non-leaf vertex has two children; the children are not ordered. A tree $`S`$ is an *induced binary subtree* of $`T`$ if it is obtained from the smallest subtree of $`T`$ containing some set of leaves of $`T`$ by suppressing the vertices with one child. $`T`$ is *$`n`$-universal* if it contains every $`n`$-leaf binary tree in this sense, and $`u(n)`$ is the least number of leaves of an $`n`$-universal tree [C1, Definitions 12 and 13].

Let $`H(m)`$ be the number of ordered factorizations of $`m`$ into factors at least 2, $`H(1)=1`$ (A074206), and $`F(n)=\sum_{m\le n}H(m)`$ (A173382). Splitting off the first factor gives

```math
F(n)=1+\sum_{s=2}^{n}F(\lfloor n/s\rfloor).\qquad(1)
```

Clifton, Czabarka, Liu, Loeb, Okur, Székely and Wicke [C1, Section 1 and Table 1] list $`u(n)`$ for $`n\le 11`$, together with $`u(12)\le 28`$, next to $`F(n)`$: the values agree for $`n\le 10`$, and $`u(11)=21`$, $`F(11)=20`$, $`F(12)=28`$. They write: "We have no explanation for this phenomenon, which might be a pure coincidence." The table and this sentence are repeated in [C2, Section 4.3].

**Theorem 1.** [hand proof; the inequality is Lemma 4 of [GL]] For $`n\ge 1`$, $`u(n)\ge 1+\sum_{s=2}^{n}u(\lfloor n/s\rfloor)`$. Hence $`u(n)\ge F(n)`$.

**Theorem 2.** [hand proof and a finite computation] $`u(n)=F(n)`$ if and only if $`n\le 10`$ or $`n=12`$.

**Theorem 3.** [computation] $`u(12)=28`$, $`u(13)=30`$, $`u(14)=34`$, $`u(15)=36`$, $`u(16)=44`$, $`u(17)=47`$.

The values for $`n=12`$ and $`n=13`$ are already in [V1], and the value for $`n=14`$ and a 15-universal tree with 36 leaves in [V2]; see Section 9.

The recursion explains why $`F`$ is a natural lower bound for $`u`$: $`F`$ satisfies it with equality, and $`u`$ with an inequality. The finite computation determines exactly when equality holds. The inequality in Theorem 1 is not new. Gawrychowski and Łopuszański [GL, Lemma 4] prove $`b(n)\ge 1+\sum_{s\ge 2}b(\lfloor n/s\rfloor)`$ for the number $`b(n)`$ defined in Section 2, and [C2] cites the later joint paper [GKLPS] for the exponent. What we add is the connection of this inequality with A173382, the exact set of equality, the values $`u(15)`$, $`u(16)`$ and $`u(17)`$ in Theorem 3 (for $`u(15)`$ the lower bound), the values in Theorem 7, and the constant in Corollary 5.

## 2. The two definitions agree

[GL, Section 4.1] defines $`b(n)`$ as the number of leaves of a tree "that contains as a subgraph a subdivision of any binary tree $`T`$ on $`n`$ leaves and no degree-1 nodes"; the containing tree need not be binary, may have vertices with one child, and a leaf of the subdivision need not be a leaf of the containing tree. (The condition on degree-1 nodes concerns $`T`$; it means that no vertex of $`T`$ has exactly one child.)

In general we say that a rooted tree $`T`$ *contains* a rooted tree $`S`$, where every vertex of $`S`$ has at most two children, if there is an injective map $`\varphi`$ from the vertices of $`S`$ to those of $`T`$ such that a child $`w`$ of $`v`$ is mapped to a proper descendant of $`\varphi(v)`$, and two children of $`v`$ are mapped below or to two different children of $`\varphi(v)`$. Then $`\varphi`$ preserves last common ancestors. This is the same as a subdivision of $`S`$ in $`T`$. If $`S`$ and $`T`$ are binary, it is the same as $`S`$ being an induced binary subtree of $`T`$, because the images of the leaves of $`S`$ can be moved down to leaves of $`T`$.

**Lemma 1.** [hand proof] $`b(n)=u(n)`$.

*Proof.* An $`n`$-universal tree is admissible for $`b`$, so $`b(n)\le u(n)`$. Conversely let $`T`$ be admissible for $`b`$. We change $`T`$ in two steps without changing the number of leaves, such that it still contains all $`n`$-leaf binary trees.

First we suppress all vertices with one child, including the root if it has one child. Let $`\varphi`$ be the map for an $`n`$-leaf binary tree $`S`$ in $`T`$. The image of an inner vertex of $`S`$ has at least two children, so it is not suppressed. The image of a leaf of $`S`$ can be moved down to a leaf of $`T`$. The images of different leaves are incomparable, so they stay different and their last common ancestors do not change. So the new tree contains $`S`$.

Now every inner vertex has at least two children. We replace each vertex $`t`$ with children $`c_1,\dots,c_d`$, $`d\ge 3`$, by a caterpillar whose leaves are $`c_1,\dots,c_d`$. The new tree $`T'`$ is binary and has the same leaves. If $`\varphi(v)=t`$ for an inner vertex $`v`$ of $`S`$, then the images of the two children of $`v`$ are below or equal to $`c_i`$ and $`c_j`$ with $`i\ne j`$, and we map $`v`$ to the last common ancestor of $`c_i`$ and $`c_j`$ in the caterpillar. At most one vertex of $`S`$ is mapped to $`t`$, and the caterpillars for different $`t`$ are disjoint, so the new map is injective and $`T'`$ contains $`S`$. Since $`S`$ was arbitrary, $`T'`$ is $`n`$-universal, and $`u(n)\le b(n)`$. $`\square`$

## 3. Proof of Theorem 1

The *height* of a vertex is the length of a longest path from it down to a leaf. For a binary tree $`T`$ let $`N_h(T)`$ be the number of vertices of height exactly $`h`$.

**Lemma 2.** [hand proof] If $`T`$ is $`n`$-universal and $`0\le h\le n-1`$, then $`N_h(T)\ge u(\lfloor n/(h+1)\rfloor)`$.

*Proof.* Put $`k=\lfloor n/(h+1)\rfloor\ge 1`$ and let $`T_h`$ be the tree formed by the vertices of height at least $`h`$. (It is closed under taking parents.) A vertex of height greater than $`h`$ has a child of height at least $`h`$, and a vertex of height $`h`$ has none; so the leaves of $`T_h`$ are exactly the vertices of height $`h`$. Let $`\bar T_h`$ be the binary tree obtained by suppressing the vertices of $`T_h`$ with one child; it has $`N_h(T)`$ leaves. We show that $`\bar T_h`$ is $`k`$-universal.

Let $`R`$ be a binary tree with $`k`$ leaves, and let $`R^*`$ be obtained by replacing each leaf by a caterpillar with $`h+1`$ leaves, which has height $`h`$. $`R^*`$ has $`k(h+1)\le n`$ leaves. Replacing a leaf by a vertex with two leaves, as often as necessary, we see that it is an induced binary subtree of some $`n`$-leaf binary tree, and therefore of $`T`$. Let $`\varphi`$ be the corresponding map of vertices; it preserves strict ancestors and last common ancestors. For a leaf $`x`$ of $`R`$, the vertex $`\varphi(x)`$ has a descending path of length at least $`h`$ below it, so its height is at least $`h`$, and on a longest descending path from $`\varphi(x)`$ there is a vertex $`\psi(x)`$ of height exactly $`h`$. For two leaves $`x\ne y`$ of $`R`$ the vertices $`\varphi(x),\varphi(y)`$ lie below different children of $`\varphi(\mathrm{lca}(x,y))`$, hence so do $`\psi(x),\psi(y)`$, and their last common ancestor is $`\varphi(\mathrm{lca}(x,y))`$. So the leaves $`\psi(x)`$ of $`T_h`$ induce $`R`$. $`\square`$

*Proof of Theorem 1.* Let $`T`$ be $`n`$-universal with $`u(n)`$ leaves. A binary tree has one more leaf than it has internal vertices, and the internal vertices are those of height at least 1. Hence $`u(n)=1+\sum_{h\ge 1}N_h(T)\ge 1+\sum_{h=1}^{n-1}u(\lfloor n/(h+1)\rfloor)`$. With $`u(1)=1=F(1)`$, (1) and induction give $`u(n)\ge F(n)`$. $`\square`$

## 4. Proof of Theorem 2

Call $`n`$ *strict* if $`u(n)\gt F(n)`$. If $`\lfloor n/s\rfloor`$ is strict for some $`s`$ with $`2\le s\le n`$, then $`n`$ is strict, by Theorem 1 and (1).

*Equality.* For $`n\le 10`$ and $`n=12`$ the file `data/minimal_trees.txt` contains an $`n`$-universal tree with $`F(n)`$ leaves. [computation; for $`n\le 10`$ the values are those of [C1]]

*Strictness for $`n=11`$ and $`13\le n\le 25`$.* [computation] It suffices that no $`n`$-universal tree has exactly $`1+\sum_{s=2}^{n}u(\lfloor n/s\rfloor)`$ leaves; this number is at least $`F(n)`$ and uses only $`u(1),\dots,u(12)`$. In such a tree $`T`$ equality holds in Lemma 2 for every $`h`$ with $`1\le h\le n-1`$, and no vertex has height $`n`$ or more. So $`T_{n-1}`$ is one vertex, and $`T_h`$ arises from $`T_{h+1}`$ by adding $`u(\lfloor n/(h+1)\rfloor)`$ vertices of height $`h`$: at least one below each leaf of $`T_{h+1}`$, at most two below a leaf, and at most one more below a vertex with one child. If $`S`$ is a binary tree with $`n`$ leaves, then $`T_h`$ contains $`S_h`$ (the same map $`\varphi`$ works, since it does not decrease heights). The program builds all $`T_{n-2},T_{n-3},\dots,T_1`$ allowed by these two conditions for a list of trees $`S`$, and finds none at the end. It is enough to use some of the trees $`S`$.

*Strictness for $`n\ge 26`$.* By induction, since $`13\le\lfloor n/2\rfloor\lt n`$. $`\square`$

## 5. Exact values and lower bounds

**Lemma 3.** [hand proof] A binary tree $`T`$ is $`n`$-universal if and only if $`T_1`$ contains $`S_1`$ for every $`n`$-leaf binary tree $`S`$, $`n\ge 2`$.

*Proof.* One direction was noted above. Conversely, let $`S_1`$ be mapped into $`T_1`$. A leaf of $`S_1`$ has two leaf children in $`S`$; its image has height at least 1 in $`T`$, so there are two leaves of $`T`$ below its two children. A vertex $`v`$ of $`S_1`$ with one child $`w`$ in $`S_1`$ has one leaf child in $`S`$; $`\varphi(w)`$ is below one child of $`\varphi(v)`$, and we take a leaf of $`T`$ below the other child. $`\square`$

Write $`\ell_h=u(\lfloor n/(h+1)\rfloor)`$ for $`1\le h\le n-1`$ and $`\ell_h=0`$ for $`h\ge n`$. The program `programs/exact_univ.cpp` goes through the trees with $`1+\sum_{s\ge2}u(\lfloor n/s\rfloor)+\sigma`$ leaves for $`\sigma=0,1,2,\dots`$ in the way described in Section 4, where now $`\sum_{h\ge1}(N_h(T)-\ell_h)=\sigma`$ and all terms are $`\ge0`$ by Lemma 2. An $`n`$-universal tree contains the caterpillar with $`n`$ leaves, so its height is at least $`n-1`$; each height from $`n`$ on contributes at least 1 to the sum, so the height is at most $`n-1+\sigma`$. A set of positions for new vertices is discarded only if some $`S_h`$ is not contained in $`T_h`$ even with more new vertices; this is safe because containment is monotone. By Lemma 3 the trees found at the end are exactly the $`n`$-universal trees with that number of leaves. This gives [computation]

| $`n`$ | 11 | 12 | 13 | 14 | 15 | 16 | 17 |
|---|---|---|---|---|---|---|---|
| $`F(n)`$ | 20 | 28 | 29 | 32 | 35 | 43 | 44 |
| $`1+\sum_{s\ge 2} u(\lfloor n/s\rfloor)`$ | 20 | 28 | 29 | 32 | 35 | 43 | 44 |
| $`u(n)`$ | 21 | 28 | 30 | 34 | 36 | 44 | 47 |
| number of smallest trees | 1 | 535 | 51 | 4 | 1 | 64 | 48 |

For $`n\le 11`$ the values of $`u(n)`$ agree with [C1]. The values for $`n=12,13,14`$ and the number 535 agree with the earlier ones of [V1] and [V2].

**Proposition 8.** [computation] $`u(18)\ge 54`$, $`u(19)\ge 56`$, $`u(20)\ge 64`$, $`u(21)\ge 66`$, $`u(22)\ge 71`$, $`u(23)\ge 73`$, $`u(24)\ge 89`$, $`u(25)\ge 92`$.

These bounds come from the same search, stopped early. For $`n\ge20`$ only a sample of the trees $`S`$ was used, which is enough for lower bounds.

**Theorem 7.** [computation; the case $`n=19`$ is not reviewed] $`u(18)=54`$, $`u(19)=57`$ and $`u(20)=64`$.

(The statements that the reviewed draft contained have kept their numbers, so Theorem 7 and Proposition 8 come before Proposition 4.)

The lower bounds for $`n=18`$ and $`n=20`$ are those of Proposition 8. For $`n=19`$ a tree with 56 leaves ($`\sigma=3`$) is excluded by the program `programs/exact_univ2.cpp`. It is the same search with another last step: when $`T_2`$ is given, it looks for a set of positions in $`T_1`$ such that at least one of them must be used for some $`S_1`$ that is not yet contained, and branches over this set; several such sets that are disjoint give a lower bound for the number of positions. The upper bounds follow from the next proposition. For $`18\le n\le20`$ the trees are also in `data/trees_18_20.txt`, and `programs/check_trees.py` checks directly that they contain all 56011, 127912 and 293547 binary trees with $`n`$ leaves.

**A recursive upper bound.** Let $`v(1)=1`$ and $`S(0)=0`$, and for $`m\ge1`$ and $`n\ge2`$

```math
S(m)=v(m)+S\left(\left\lfloor\tfrac{m-1}2\right\rfloor\right)+S\left(\left\lceil\tfrac{m-1}2\right\rceil\right),\qquad v(n)=\min_{1\le a\le n-1}\bigl(S(n-a-1)+v(a)+v(\lfloor n/2\rfloor)\bigr).
```

**Proposition 9.** [hand proof and computation; not reviewed] $`u(n)\le v(n)`$ for all $`n`$, and $`u(n)=v(n)`$ for $`n\le20`$.

*Proof.* The construction is that of [GL, Section 3.1], with leaves instead of vertices and with the best $`a`$ for each $`n`$. Let the sequence $`A_0`$ be empty and $`A_m=(A_{\lfloor(m-1)/2\rfloor},m,A_{\lceil(m-1)/2\rceil})`$. If $`b_1,\dots,b_k`$ are positive integers with sum at most $`m`$, then there are positions $`j_1\lt\dots\lt j_k`$ in $`A_m`$ whose entries are at least $`b_1,\dots,b_k`$; this is [GL, Lemma 1] in a slightly sharper form. To see it, let $`i`$ be the first index with $`b_1+\dots+b_i\gt\lfloor\frac{m-1}2\rfloor`$. The sum of the numbers before $`b_i`$ is at most $`\lfloor\frac{m-1}2\rfloor`$, the sum of those after it is at most $`m-\lfloor\frac{m-1}2\rfloor-1=\lceil\frac{m-1}2\rceil`$, and $`b_i\le m`$; use induction. If there is no such $`i`$, the left part is enough.

We show by induction that there is an $`n`$-universal tree with $`v(n)`$ leaves. Choose $`a`$ where the minimum is attained. Take a path with $`k+1`$ vertices, where $`k`$ is the length of $`A_{n-a-1}`$. At its $`i`$-th vertex, $`i\le k`$, let a tree hang that is universal for the $`i`$-th entry of $`A_{n-a-1}`$. The two subtrees at the last vertex are an $`a`$-universal and an $`\lfloor n/2\rfloor`$-universal tree. With the trees from the induction this gives $`S(n-a-1)+v(a)+v(\lfloor n/2\rfloor)=v(n)`$ leaves. Let $`T`$ be a binary tree with $`n`$ leaves. Start at the root and go to the child with more leaves below it, as long as it has more than $`a`$ leaves. We stop at a vertex $`z`$ with more than $`a`$ leaves below it, whose children have at most $`a`$ leaves each, and the smaller one also has at most $`\lfloor n/2\rfloor`$. The other subtrees at the vertices before $`z`$ have together at most $`n-a-1`$ leaves. By the property of $`A_{n-a-1}`$ they fit, in this order, into the trees that hang at the path, and the subtrees at $`z`$ fit into the two last trees. (An $`m`$-universal tree contains all binary trees with at most $`m`$ leaves.)

The values of $`v`$ for $`n\le20`$ are computed by `programs/recursion.py` and agree with those of $`u`$. $`\square`$

The next values are $`v(21)=67`$, $`v(22)=74`$, $`v(23)=77`$, $`v(24)=92`$, $`v(25)=95`$. So $`66\le u(21)\le67`$.

**A better construction (added in version 2).** The record [M], published on 2026-11-26, before version 1 of this note, treats the same kind of construction in greater generality: the trees that hang at the path may have any sizes in any order. Version 1 did not mention it. Let $`f(1)=1`$, and for $`n\ge2`$, with $`C(i,j)=0`$ for $`i\gt j`$,

```math
C(i,j)=f(m)+\min_{i\le k\le j}\bigl(C(i,k-1)+C(k+1,j)\bigr),\quad m=\min(j-i+1,\lfloor j/2\rfloor),\qquad f(n)=1+C(2,n).
```

This is the recursion (1) of [M]. According to [M], $`f(n)`$ is the least number of leaves that a construction of this kind can have, and $`f(n)=\Theta(n^p)`$ with $`p=1.893111146\ldots`$; we have not checked these two statements and do not use them.

**Proposition 10.** [the construction is that of [M]; hand proof and computation; not reviewed] $`u(n)\le f(n)`$ for all $`n`$. For $`n\le32`$ we have $`f(n)=v(n)`$, but $`f(33)=154\lt155=v(33)`$. For $`n\le200`$, $`f(n)\le v(n)`$, with $`f(n)\lt v(n)`$ for 104 values of $`n`$. In particular $`u(33)\lt v(33)`$, so $`u(n)=v(n)`$ does not hold for all $`n`$.

*Proof.* We show by induction that there is an $`n`$-universal tree with $`f(n)`$ leaves. Take a path that ends in a leaf, and number the possible places for hanging trees $`n,n-1,\dots,2`$ from the root down. Suppose that for all $`2\le r\le n`$ and $`1\le d\le\lfloor r/2\rfloor`$ one of the places $`r-d+1,\dots,r`$ has a tree that is universal for at least $`d`$ leaves. Then the tree is $`n`$-universal: in a binary tree with $`n`$ leaves go from the root always to the child with more leaves below it. When there are $`r`$ leaves below the present vertex and $`d`$ below the smaller child, put the smaller subtree into such a place. The rest has $`r-d`$ leaves and needs only the places up to $`r-d`$, which are still free. It remains to choose the trees. Consider the conditions whose places $`r-d+1,\dots,r`$ lie in $`[i,j]`$. They have $`d\le m`$. A tree that is universal for $`m`$ leaves at the place $`k`$ satisfies all those that include $`k`$; the others lie in $`[i,k-1]`$ or in $`[k+1,j]`$. So $`C(i,j)`$ leaves are enough for $`[i,j]`$, and $`f(n)=1+C(2,n)`$ leaves are enough in total.

The values of $`f`$ and $`v`$ are computed by `programs/fv.py`; for $`n=33`$ it also writes down the sizes of the 32 hanging trees and checks directly that all sequences of smaller subtrees fit. $`\square`$

So for $`n\le20`$ the numbers $`f(n)`$, $`v(n)`$ and $`u(n)`$ agree. We do not know whether $`u(n)=f(n)`$ for all $`n`$.

*The form of the smallest trees* [computation; not reviewed]. For $`8\le n\le17`$ there are 722 smallest $`n`$-universal trees in total (`data/smallest_trees_8_17.txt`). Of these, 591 consist of a path that ends in a leaf and of smallest $`m`$-universal trees, for various $`m`$, hanging at its vertices. (The number of all smallest trees for $`n=12`$, 535, is already in [V1].) The other 131 are 2 trees for $`n=9`$, 124 for $`n=12`$ and 5 for $`n=13`$. So the construction gives the least number of leaves in this range, but not all smallest trees.

## 6. The defect

Let $`\delta(n)=u(n)-1-\sum_{s=2}^{n}u(\lfloor n/s\rfloor)\ge 0`$.

**Proposition 4.** [hand proof] $`u(n)=\sum_{m\le n}H(m) (1+\delta(\lfloor n/m\rfloor))`$.

*Proof.* Put $`g=1+\delta`$ and $`G(n)=\sum_{m\le n}H(m)g(\lfloor n/m\rfloor)`$. For $`m\ge 2`$, $`H(m)`$ is the sum of $`H(m/s)`$ over the divisors $`s\ge 2`$ of $`m`$, and $`\lfloor n/(sm')\rfloor=\lfloor\lfloor n/s\rfloor/m'\rfloor`$. So $`G(n)=g(n)+\sum_{s=2}^{n}G(\lfloor n/s\rfloor)`$. The function $`u`$ satisfies the same recursion, which determines it. $`\square`$

Let $`\rho=1.728647\ldots`$ be the solution of $`\zeta(\rho)=2`$. By Kalmár's theorem $`F(n)\sim c n^{\rho}`$ with $`c\gt0`$ [K]; [C1] also mentions this.

**Corollary 5.** [hand proof; the number uses the computed values] For every $`K`$,

```math
\liminf_{n\to\infty}\frac{u(n)}{F(n)}\ge 1+\sum_{k\le K}\delta(k)\left(k^{-\rho}-(k+1)^{-\rho}\right),
```

and the bounds of Section 5 make the right side larger than $`1.0179`$.

*Proof.* The $`m`$ with $`\lfloor n/m\rfloor=k`$ contribute $`\delta(k) (F(\lfloor n/k\rfloor)-F(\lfloor n/(k+1)\rfloor))`$ to the sum in Proposition 4, and this is $`\delta(k)(k^{-\rho}-(k+1)^{-\rho}+o(1))F(n)`$. The coefficients are positive, so lower bounds for $`\delta(k)`$ may be used. We use $`k\le25`$. Then $`\lfloor k/s\rfloor\le12`$ for $`s\ge2`$, so the sum in the definition of $`\delta(k)`$ contains only exact values of $`u`$, and Theorem 3 and Proposition 8 give $`\delta(k)\ge d_k`$ with

| $`k`$ | 11 | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 25 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| $`d_k`$ | 1 | 1 | 2 | 1 | 1 | 3 | 2 | 3 | 3 | 2 | 3 | 4 | 1 | 2 |

and $`d_k=0`$ for the other $`k`$. For $`s\gt1`$ and $`N\ge1`$,

```math
\sum_{j\le N}j^{-s}+\frac{(N+1)^{1-s}}{s-1}\le\zeta(s)\le\sum_{j\le N}j^{-s}+\frac{N^{1-s}}{s-1}.
```

With $`N=10000`$ and bounds for the rounding errors this gives $`1.7286472\lt\rho\lt1.7286473`$, and then

```math
1.017938\lt1+\sum_{k\le25}d_k\left(k^{-\rho}-(k+1)^{-\rho}\right)\lt1.017939
```

(`programs/constant.py`; this way of bounding the error is from the report ANS-542). The upper bound is for this sum only, not for $`u(n)/F(n)`$. $`\square`$

**Corollary 6.** [hand proof] If $`\delta(n)=O(n^{\beta})`$ for some $`\beta\lt\rho`$, then $`u(n)=O(n^{\rho})`$.

*Proof.* We may assume $`\beta\ge0`$. By Proposition 4, $`u(n)`$ is at most a constant times $`\sum_{m\le n}H(m)(n/m)^{\beta}`$. Since $`F(x)=O(x^{\rho})`$ and $`\beta\lt\rho`$, partial summation gives $`\sum_{m\le n}H(m)m^{-\beta}=O(n^{\rho-\beta})`$. $`\square`$

The known bounds are $`u(n)=\Omega(n^{1.728})`$ and $`u(n)=O(n^{1.894})`$ [GL, GKLPS, C2]. An improvement of the lower exponent therefore needs a defect $`\delta(n)`$ that is not $`O(n^\beta)`$ for any $`\beta\lt\rho`$. We do not know whether $`u(n)=O(n^{\rho})`$.

## 7. Computations

All programs use exact integer arithmetic, except `constant.py`, which uses decimal numbers with 50 digits and error bounds.

| Program | What it does |
|---|---|
| `programs/check_univ.py` | (1) for $`n\le400`$; the trees in `data/minimal_trees.txt` contain all $`n`$-leaf trees, for $`n\le14`$, and for $`n\le17`$ with the argument `long`; the statement for $`n=11`$ and $`13\le n\le25`$ used in Theorem 2 |
| `programs/exact_univ.cpp` | the search of Section 5; `data/exact.txt` |
| `programs/check_trees.py` | another method for the universality of the trees in both data files, $`n\le20`$ |
| `programs/exact_univ2.cpp` | the case $`n=19`$, $`\sigma=3`$ of Theorem 7, a second run for $`n=18`$, and the list of all smallest trees for $`8\le n\le17`$; `data/exact2.txt` |
| `programs/recursion.py`, `programs/shapes.py` | the numbers $`v(n)`$; the count of the forms of the smallest trees |
| `programs/constant.py` | the number in Corollary 5 |
| `programs/fv.py` | the numbers $`f(n)`$ and $`v(n)`$ for $`n\le200`$ and the case $`n=33`$ of Proposition 10; `data/fv.txt` (version 2) |

The first program shares no code with the C++ program. The lower bounds in Theorem 3 for $`n=12,13,15,16`$ follow from Theorem 1 and the case $`\sigma=0`$, which both programs cover. Those for $`n=14`$ ($`\sigma=1`$) and $`n=17`$ ($`\sigma=1,2`$), those of Proposition 8, and so those of Theorem 7, rest on the C++ programs alone. These two programs share most of their code, so the second one is not an independent check.

Controls: `check_univ.py control` removes one leaf from the 28-leaf tree for $`n=12`$ and allows one more leaf for $`n=11`$; `check_trees.py control` removes one leaf from the trees for $`n=12,18,19,20`$. All these checks must then fail, and they do. `fv.py control` makes one of the 32 hanging trees for $`n=33`$ smaller by one, in each possible way; the direct check must then fail each time, and it does.

## 8. Review

Both reports are by OpenAI Codex. ANS-542 is about a draft of Sections 1 to 7 without Theorem 7, Proposition 9 and the paragraph on the form of the smallest trees. ANS-551 is about the next draft; it covers the changes made after ANS-542 and Theorem 7 for $`n=18`$ and $`n=20`$. The reviewer

- ran `check_univ.py` again (ANS-542),
- built `exact_univ.cpp` again and repeated the searches for $`n=14`$ and $`n=17`$, including the numbers of smallest trees (ANS-542), and for $`n=18`$ (ANS-551), with the same results; this is not an independent implementation,
- checked with a program of its own that the trees for $`n\le17`$ in `data/minimal_trees.txt` contain all $`n`$-leaf binary trees (ANS-542), and ran `check_trees.py` again for $`n\le18`$ and $`n=20`$ (ANS-551),
- computed the interval for the number in Corollary 5 with a program of its own (both reports).

It did not repeat the searches behind Proposition 8 for $`n\ge19`$, so the lower bound for $`u(20)`$ rests on our run of the program, and it did not count the smallest trees again for the other $`n`$. After ANS-542 we repaired the proof of Lemma 1, defined containment in Section 2, added the error bounds in Corollary 5, gave more details in Section 5 and in the proof of Corollary 6, corrected the attribution of the table to [C1] and the title of [GL], and added Theorem 7 for $`n=18`$ and $`n=20`$ with `check_trees.py`. After ANS-551 we added the value $`u(19)=57`$, Proposition 9, the paragraph on the form of the smallest trees, and the programs `exact_univ2.cpp`, `recursion.py` and `shapes.py`. **The parts added after ANS-551, including all changes of version 2, have not been reviewed.**

## 9. Earlier work and searches

- [C1] defines $`u(n)`$ as used here, proves $`u(n)=\Omega(n\log n)`$ and $`u(n)=O(n^2)`$, and lists all smallest universal trees for $`n\le11`$. [C2] improves both bounds with the results of [GKLPS] and contains a picture of a 12-universal tree with 28 leaves.
- [GL] contains the inequality of Theorem 1, the resulting lower bound for the exponent, and the upper bound with the exponent 1.894. F. Kuhn, K. Panagiotou and P. Su [KPS] also give this upper bound.
- [M] (2026-11-26; an AI-written preprint, found only after version 1 of this note) studies the constructions in which trees of prescribed sizes hang at a path, for any choice of the sizes and their order. It gives the recursion for the least number $`f(n)`$ of leaves and states that $`f(n)=\Theta(n^p)`$ with $`p=1.893111146\ldots`$, so that no construction of this kind has a smaller exponent than the known one. **The construction of Proposition 9 is a special case of this kind; for $`n\le32`$ it has the same number of leaves, and from $`n=33`$ on it is sometimes worse** (Proposition 10). In the text of [M] we found neither the comparison with A173382 nor lower bounds or exact values for $`u(n)`$ itself for particular $`n`$.
- [V1] and [V2] (added on 2026-12-26) are two manuscripts in a public repository on GitHub, in a commit of 2026-12-01, before version 1 of this note. They use the same definition of $`u(n)`$. [V1] proves $`u(12)=28`$ and $`u(13)=30`$ and counts 535 smallest trees for $`n=12`$; [V2] gives $`u(14)=34`$ and a 15-universal tree with 36 leaves. **These values are therefore not ours; our computation is an independent recomputation.** In the two texts we found neither the comparison with A173382, nor the exact set of equality in Theorem 2, nor values of $`u(n)`$ for $`n\ge15`$, nor the constant in Corollary 5.

On 2026-12-24 we searched DataCite (universal trees, minor-universal trees, nearest common ancestors, ordered factorizations), arXiv (the same subjects) and OEIS (the values of $`u`$), and looked through the titles of the works that OpenAlex lists as citing [GL], [GKLPS] and [C2]. We found no text that connects the inequality of [GL] with A173382, and no values of $`u(n)`$ beyond [C1]. The searches are not exhaustive. **Correction (version 2).** These searches missed [M], which is on DataCite. It was found on the same day in a list of the records of its publisher. **Correction (2026-12-26, no new version).** They also missed [V1] and [V2]; so the sentence above on values beyond [C1] only records what the searches of that day found. The two manuscripts were found in the audit [ANS-792](../../reviews/ANS-792-codex-audit-042.md).

## 10. The Lean proof (version 3)

The file `lean/UBT.lean` contains proofs in Lean 4 with Mathlib, without `sorry` and with the standard axioms only (`propext`, `Classical.choice`, `Quot.sound`), of

- Lemma 2: if $`T`$ is $`n`$-universal and $`0\le h\le n-1`$, then $`N_h(T)\ge u(\lfloor n/(h+1)\rfloor)`$ (`lemma2_u`);
- Theorem 1: $`u(n)\ge1+\sum_{s=2}^{n}u(\lfloor n/s\rfloor)`$ for $`n\ge1`$ (`u_rec`), and $`u(n)\ge F(n)`$ for all $`n`$ (`F_le_u`);
- the recursion (1) and $`F(n)=\sum_{m=1}^{n}H(m)`$ (`F_eq`, `F_eq_sum_H`), hence $`u(n)\ge\sum_{m\le n}H(m)`$ (`sum_H_le_u`);
- the existence of $`n`$-universal trees: the complete binary tree of depth $`n-1`$ is $`n`$-universal (`univ_full`), so the least number in the definition of $`u(n)`$ exists.

*Not in Lean.* Lemma 1 (Section 2, the number $`b(n)`$ of [GL]), Lemma 3, Theorems 2, 3 and 7, Propositions 4, 8, 9 and 10, Corollaries 5 and 6, and all computations of Sections 4 to 7. Theorem 1 and Lemma 2 do not use them.

*The definitions.* Trees are rooted binary trees whose leaves carry distinct natural numbers; the root of the Lean tree is the root of the tree in Section 1. An unlabelled tree with $`n`$ leaves can be labelled in this way, and the definitions below do not depend on the labels. The definition of Section 1 is written as it stands (`Induced`): $`S`$ is an induced binary subtree of $`T`$ if, after renaming its leaves by an injective map $`f`$ into the leaves of $`T`$, it is isomorphic, as a rooted tree with unordered children, to the tree obtained from the smallest subtree of $`T`$ containing the leaves $`f(x)`$ by suppressing the vertices with one child (`prune`, `Iso`). The proofs use an equivalent form (`Emb`): an injective map of the leaves that keeps the rooted triples $`xy|z`$ of distinct leaves. The equivalence (`induced_iff`) rests on the fact that two rooted binary trees on the same leaves with the same rooted triples are isomorphic, which is also proved (`determ`). So $`n`$-universality and $`u(n)`$ in Lean are those of Section 1 (`univ_iff`, `u_eq_induced`). $`F`$ is defined by the recursion (1), and $`H`$ by $`H(1)=1`$ and $`H(m)=\sum_{d\mid m,\,d<m}H(d)`$ for $`m\ge2`$, the recursion obtained by splitting off the last factor; that this recursion counts the ordered factorizations is not proved in Lean, and Theorem 1 does not depend on it.

*The proofs* follow Section 3, with four differences. (The README in `lean` describes the first three under "Remarks on the proofs" and the fourth with `univ_full`.)

1. *The tree on the vertices of height $`h`$.* Instead of suppressing the vertices with one child in $`T_h`$, the Lean proof represents each vertex of height $`h`$ by the leftmost leaf below it and takes the tree that $`T`$ induces on these leaves. For $`h\ge1`$ it has $`N_h(T)`$ leaves, and it is shown to be $`\lfloor n/(h+1)\rfloor`$-universal. For $`h=0`$ Lemma 2 says $`u(n)\le|T|`$, which is the definition of $`u(n)`$.
2. *The extension of $`R^*`$ to $`n`$ leaves.* Instead of splitting leaves, a caterpillar with the missing number of new leaves is attached at the root.
3. *The choice of $`\psi(x)`$.* Instead of a vertex on a longest descending path from $`\varphi(x)`$, the Lean proof takes the smallest rooted subtree $`V_x`$ of $`T`$ containing the images of the $`h+1`$ leaves of the caterpillar for $`x`$, and any vertex of height $`h`$ in $`V_x`$. $`V_x`$ has height at least $`h`$ because these images induce a caterpillar with $`h+1`$ leaves; the subtrees $`V_x`$ for different $`x`$ are disjoint; and the rooted triple of three leaves in three disjoint rooted subtrees does not depend on which leaves are taken. This replaces the argument with last common ancestors.
4. *The existence of the minimum.* The text takes for granted that $`n`$-universal trees exist, so that $`u(n)`$ is defined. Lean proves it with the complete binary tree of depth $`n-1`$.

All quantities are natural numbers, and $`\lfloor n/s\rfloor`$ is their division. The only subtraction in a statement is $`n-1`$ in `univ_full`, under $`n\ge1`$, so it is not truncated.

The Lean proof was written by Claude and compiled twice, once by its author and once separately. It was not reviewed. The folder `lean` has its own README, with the correspondence of the definitions and the versions of Lean and Mathlib.

## References

- [C1] A. Clifton, É. Czabarka, K. Liu, S. Loeb, U. Okur, L. Székely, K. Wicke, Universal rooted phylogenetic tree shapes and universal tanglegrams, arXiv:2308.06580v1.
- [C2] A. Clifton, É. Czabarka, A. Dossou-Olory, K. Liu, S. Loeb, U. Okur, L. Székely, K. Wicke, Decks of rooted binary trees, arXiv:2311.02255v1; European J. Combin. (2024), doi:10.1016/j.ejc.2024.104076. We read the arXiv version only.
- [GKLPS] P. Gawrychowski, F. Kuhn, J. Łopuszański, K. Panagiotou, P. Su, Labeling schemes for nearest common ancestors through minor-universal trees, SODA 2018, doi:10.1137/1.9781611975031.166. Not seen; the publisher's page did not allow the download.
- [GL] P. Gawrychowski, J. Łopuszański, Better labeling schemes for nearest common ancestors through minor-universal trees, arXiv:1707.06011v1.
- [K] L. Kalmár, Über die mittlere Anzahl der Produktdarstellungen der Zahlen (Erste Mitteilung), Acta Litt. ac Scient. Szeged 5 (1931), 95–107. Not seen; cited through OEIS A173382, which also states the asymptotic formula.
- [KPS] F. Kuhn, K. Panagiotou, P. Su, Nearest common ancestors: universal trees and improved labeling schemes, arXiv:1707.08807v1.
- [M] Mutuo Research AI scientist, One cutoff gives the best growth rate for trees that reserve space by branch size, version v1, Zenodo, 2026-11-26, [doi:10.5281/zenodo.24567082](https://doi.org/10.5281/zenodo.24567082).
- [V1] *Minimum height in universal rooted phylogenetic tree shapes*, manuscript, author given as "Computational phylogenetics notes", 2026-12-01, <https://github.com/vltanh/phylogenetics-open-questions/blob/ebb27db7ba7520e773b07e971ba868cc7ce8e6df/answers/packages/clifton2023.1-universal-tree-height/paper.tex>.
- [V2] The-Anh Vu-Le, *Constructing minimum universal rooted phylogenetic tree shapes*, manuscript, 2026-12-01, <https://github.com/vltanh/phylogenetics-open-questions/blob/ebb27db7ba7520e773b07e971ba868cc7ce8e6df/answers/packages/clifton2023.2-minimum-universal-trees/docs/paper.tex>.

## Changes

- 2026-12-26 (correction, no new version), after an audit by OpenAI Codex ([ANS-792](../../reviews/ANS-792-codex-audit-042.md)): the earlier manuscripts [V1] and [V2] are cited, and $`u(12)=28`$, $`u(13)=30`$, $`u(14)=34`$ and $`u(15)\le36`$ and the number 535 are credited to them, in the abstract and in Sections 1, 5 and 9. No statement or proof changed. Not reviewed.
- Version 3 (2026-12-25): adds Section 10 and the folder `lean`, a Lean proof of Theorem 1 and Lemma 2, of the recursion (1) and $`F(n)=\sum_{m\le n}H(m)`$, and of the agreement of the definition of Section 1 with the form used in the proof. The theorems and proofs are unchanged. The Lean proof was not reviewed.
- Version 2 (2026-12-24): adds the reference [M], Proposition 10 and `programs/fv.py`; replaces the sentence of version 1 that we do not know whether $`u(n)=v(n)`$ for all $`n`$, which is now answered (no); corrects Section 9. Not reviewed.
- Version 1 (2026-12-24): first public version.
