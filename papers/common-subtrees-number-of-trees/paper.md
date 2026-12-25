# Common subtrees of many trees: the dependence on the number of trees

2026-12-25 (version 6). Version 6 adds Lean proofs of Lemma 6, Proposition 7, Theorem 2, the inequality (1) and the upper bound of Corollary 3(b), with $`C=8`$ (`lean/Mk/`, end of Section 4). Version 5 added Lean proofs of Theorem 1 for the number $`M_k(m)`$ itself and of the lower bounds of Corollary 3, with $`c=1/8`$ in (b) (`lean/Mk/`, end of Sections 2 and 4). Version 4 states Theorem 1 in the Lean file also with agreement as defined in Section 1, the equality of the induced trees (`lean/`, end of Section 2). Version 3 extended the Lean proof (`lean/`, end of Section 2): it proved that an unrooted binary tree is determined by its quartets, so that agreement defined by quartets, which the Lean statements use, is agreement as defined in Section 1, and the Lean statement of Theorem 1 says what the text says. Version 2 added a Lean proof of Theorem 1 (`lean/`) and the statements about it. The theorems, the proofs in the text, the programs and the data are those of version 1.

> **Status.** AMR-2026-053. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed a draft with the present Sections 2 to 4 and found all theorems, lemmas, the proposition and the corollary proved (report [ANS-581](../../reviews/ANS-581-codex-multik.md)). It did not repeat the computations; no proof uses them. Theorem 1 is also proved in Lean 4 (folder `lean`, see the end of Section 2), by another route than in Section 2; since version 3 the Lean file also proves that its definition of agreement by quartets is the one of Section 1, and since version 4 it also states Theorem 1 with the definition of Section 1. Since version 5 the folder `lean/Mk` also proves $`M_k(m)\gt(m-3)^{2^{k-1}}`$ for $`M_k(m)`$ as defined in Section 1, and the lower bounds of Corollary 3, and since version 6 also Lemma 6, Proposition 7, Theorem 2 and the upper bound of Corollary 3(b), so that (b) is proved in Lean with $`c=1/8`$ and $`C=8`$ (end of Section 4). The Lean files were added after the review and were not reviewed. The asymptotic statements of Corollary 3(a) are not stated in Lean, and part (c) is not formalized. For two caterpillars a stronger lower bound than Theorem 1 was already known (Humphries, 2008). **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed: Section 8 lists what was searched. What is said there about Chapter 7 of the thesis of Humphries is taken from the report; we have not read that chapter ourselves.

## Abstract

Let $`M_k(m)`$ be the least $`n`$ such that any $`k`$ unrooted binary trees on the same $`n`$ labelled leaves have a common induced subtree with $`m`$ leaves. In [1] the order of $`\log M_k(m)`$ was found for fixed $`k`$; the upper bound there contains a factor $`2^{k-1}`$, and the question was left open whether it is necessary. We show that it is, already for caterpillars: $`M_k(m)\gt(m-3)^{2^{k-1}}`$ for $`m\ge5`$. Together with a new upper bound, which has a short proof, this gives $`\log\log M_k(m)=k+O_m(\log k)`$ for every fixed $`m\ge5`$, and

```math
\log\log M_k(m)=\Theta\big(k\log(2+m/k)\big)
```

uniformly for all $`k\ge2`$ and $`m\ge5`$. For $`m=4`$, a common quartet, $`M_k(4)`$ is known to be only singly exponential in $`k`$. So there is a jump between four and five leaves.

**Labels.** *Proof*: a complete handwritten argument is given here. *Computation*: a finite check by the enclosed program. *Literature*: quoted from the cited source.

## 1. Results

All logarithms are to base 2. Trees are unrooted binary trees with labelled leaves, unless a root is mentioned; trees agree on a set $`Y`$ of leaves if they induce the same tree on $`Y`$.

**Theorem 1 (proof).** For $`k\ge2`$ and $`m\ge5`$ there are $`k`$ caterpillars on $`(m-3)^{2^{k-1}}`$ leaves which do not agree on any $`m`$ leaves. So $`M_k(m)\gt(m-3)^{2^{k-1}}`$.

For $`k=2`$ this is weaker than a bound of Humphries [5, Theorem 7.3.5], $`M_2(m)\gt m^2-2m-3`$, which also holds for two caterpillars (*literature*, see Section 8).

**Theorem 2 (proof).** For $`k,m\ge2`$

```math
\log M_k(m)\ \le\ 1+2^{k-1}\,(10+3\log k+\log m)\,\binom{k+\lfloor m/2\rfloor-1}{k}.
```

**Corollary 3 (proof, with literature in (c)).**

(a) For fixed $`m\ge5`$ we have $`\log\log M_k(m)=k+O_m(\log k)`$ as $`k\to\infty`$. More generally $`\log\log M_k(m)=(1+o(1))k`$ if $`k\to\infty`$, $`m\ge5`$ and $`m/k\to0`$.

(b) There are absolute constants $`c,C\gt0`$ with $`ck\log(2+m/k)\le\log\log M_k(m)\le Ck\log(2+m/k)`$ for all $`k\ge2`$, $`m\ge5`$.

(c) For $`m=4`$, on the other hand, $`\log\log M_k(4)=\log k+O(1)`$.

For comparison (*literature*): the upper bound of Currie, Czabarka, Fischer, Simmons, Székely and Wicke [2, Theorem 2] is $`\mathrm{tw}_3(2^k(k-1)m+O(\log k))`$ with $`\mathrm{tw}_3(x)=2^{2^{2^x}}`$, for $`k\ge3`$ and $`m\ge6`$, where $`O(\log k)`$ refers to $`k\to\infty`$. In [1] the bound $`\log\log M_k(m)=O(k\log(km))`$ is proved. For fixed $`k`$ the bound of [1], which gives the exact order of $`\log M_k(m)`$ in $`m`$, is better than Theorem 2.

## 2. Caterpillars

A caterpillar with order $`x_1,\dots,x_n`$ is the tree in which $`x_px_q|x_rx_s`$ holds for $`p\lt q\lt r\lt s`$. Reversing the order gives the same tree, and so does exchanging $`x_1,x_2`$ or $`x_{n-1},x_n`$. For $`n\ge5`$ these are the only changes that give the same tree: the pairs at the two ends are the two cherries, and the order of the other leaves is determined by the path between them.

**Lemma 4 (proof; the underlying patterns of orders are in [5, Lemma 7.3.3]).** If $`k`$ caterpillars with orders $`\pi_1,\dots,\pi_k`$ agree on $`m\ge5`$ leaves, there are $`m-2`$ leaves on which any two of the orders are equal or reverse to each other.

*Proof.* The common subtree is a caterpillar with some order $`z_1,\dots,z_m`$. For each $`i`$ the order $`\pi_i`$ restricted to these leaves is $`z_1,\dots,z_m`$ or its reverse, up to exchanges in the pairs $`z_1,z_2`$ and $`z_{m-1},z_m`$. On $`z_1,z_3,z_4,\dots,z_{m-2},z_m`$ these exchanges have no effect. ∎

**Lemma 5 (proof; a standard extremal example for the theorem of Erdős and Szekeres).** For $`q\ge1`$ there are $`k`$ linear orders on $`q^{2^{k-1}}`$ elements such that no $`q+1`$ elements have the property that any two of the orders are equal or reverse to each other on them.

*Proof.* The elements are the words $`(w_\varepsilon)`$ over $`\lbrace1,\dots,q\rbrace`$ whose positions are the sign vectors $`\varepsilon\in\lbrace1,-1\rbrace^{k-1}`$, in some fixed order of the positions. Let $`\pi_k`$ be the lexicographic order. For $`1\le i\lt k`$ let $`\pi_i`$ be the lexicographic order in which the order of the letters is reversed at all positions $`\varepsilon`$ with $`\varepsilon_i=-1`$. If two words first differ at position $`\varepsilon`$, they have the same order in $`\pi_i`$ and in $`\pi_k`$ if and only if $`\varepsilon_i=1`$. So in a set with the stated property all pairs first differ at the same position. Then the words have different letters at this position, and there are at most $`q`$ of them. ∎

Theorem 1 follows with $`q=m-3\ge2`$: agreement on $`m`$ leaves would give $`m-2=q+1`$ elements with the property in Lemma 5.

**A formal proof of Theorem 1 (versions 2 to 4).** The file `lean/Caterpillars.lean` proves Theorem 1 in Lean 4 with Mathlib, without `sorry` and with the standard axioms only. It also covers $`m=4`$, where the theorem is trivial. The caterpillars are given there by their orders, and in the proofs agreement on a set $`Y`$ means that every quartet of four leaves of $`Y`$ is the same in all of them. This is agreement as defined in Section 1, by `agree_iff_ueq` (version 3, see below); in version 2 this was taken from the standard fact that a binary tree is determined by its quartets, which is now proved as well. The Lean proof does not use Lemmas 4 and 5. It proves the larger lower bound of [AMR-2026-055](../common-subtrees-of-caterpillars/paper.md), Theorem 3, and then restricts the caterpillars to $`(m-3)^{2^{k-1}}`$ of the leaves. Theorem 2 and Corollary 3 are proved in the folder `lean/Mk` (versions 5 and 6); see the end of Section 4.

*Quartets and induced trees (version 3).* Version 3 adds to the file a proof that an unrooted binary tree is determined by its quartets (`Trees.qt_determ`, both directions in `Trees.ueq_iff_qt`); this part is taken from the Lean proof for [AMR-2026-062](../common-subtrees-caterpillars-and-a-tree/paper.md). Being the same unrooted tree with the leaf names kept is written `UEq`: it is generated by exchanging children anywhere in the tree (`Iso`) and by moving the root to a neighbouring edge, `node (node X Y) Z ~ node X (node Y Z)`; the second step is used only at the root of the whole tree, never inside a subtree. The tree that the caterpillar with order $`\pi_i`$ induces on $`Y`$ is the caterpillar on $`Y`$ in the order of $`\pi_i`$; the file builds it directly (`catS`, on the positions $`\pi_i(x)`$, $`x\in Y`$, where the leaf $`\pi_i(x)`$ stands for the leaf $`x`$). With it, the definition of Section 1 is stated as it stands: all quartets of leaves of $`Y`$ are the same in all caterpillars if and only if, for all $`i`$ and $`j`$, the caterpillars with orders $`\pi_i`$ and $`\pi_j`$ induce the same unrooted tree on $`Y`$, with the leaves keeping their names (`Caterpillars.agree_iff_ueq`). So the Lean statement of Theorem 1, which is written with quartets, is that of the text, and it no longer rests on an unproved fact. The proof of Theorem 1 in the file is unchanged.

That `UEq` is the right notion is seen in two steps. *It is not too coarse:* each generating step gives the same unrooted tree with the same leaf names (exchanging children is an isomorphism, and the second step only moves the root to another edge), so `UEq` identifies only trees that are the same unrooted tree; in particular they have the same quartets (`ueq_qt`). *It is not too fine:* two trees that are the same unrooted tree with the same leaf names have the same quartets, since a quartet $`ab|cd`$ is a property of the unrooted tree, and by `qt_determ` they are related by `UEq`. Directly, moving the root along any path of edges is a sequence of the two steps (`reroot`). The proof of `qt_determ` moves the root of both trees next to a leaf $`c`$; then the quartets $`ab|dc`$ are the rooted triples $`ab|d`$, and rooted binary trees with the same rooted triples are isomorphic (`determ`, the same proof as in the Lean files of AMR-2026-045 and AMR-2026-062).

*Theorem 1 with the definition of Section 1 (version 4).* `AgreeT` is agreement as defined in Section 1, written out: for all $`i`$ and $`j`$, the caterpillar with order $`\pi_i`$ on $`Y`$, with its leaves renamed from $`\pi_i(x)`$ to $`\pi_j(x)`$, and the caterpillar with order $`\pi_j`$ on $`Y`$ are the same unrooted tree (`UEq`), as on the right-hand side of `agree_iff_ueq`; for empty $`Y`$ there is nothing to compare. The file proves that `AgreeT` is equivalent to the quartet form (`agreeT_iff`) and states Theorem 1 with it (`amr053_theorem1T`): there are $`k`$ caterpillars on $`(m-3)^{2^{k-1}}`$ leaves that induce the same unrooted tree on no set of $`m`$ leaves.

*Theorem 1 for $`M_k(m)`$ (version 5).* The statements above are about caterpillars given by their orders. Version 5 adds the folder `lean/Mk`, which states Theorem 1 for the number $`M_k(m)`$ itself: `thm1_Mk` says $`(m-3)^{2^{k-1}}\lt M_k(m)`$ for $`k\ge2`$ and $`m\ge4`$. Here $`M_k(m)`$ is `Mk` of the Lean file of [1] (version 5, copied unchanged into the folder): the least $`n\ge1`$ such that any $`k`$ trees with distinct leaves $`0,\dots,n-1`$ induce the same unrooted tree on some $`m`$ leaves. The folder also proves that this is the least $`n\ge1`$ with $`\mathrm{mast}_k(n)\ge m`$, as $`M_k(m)`$ is defined in [1] (`mk_least`). The proof takes the caterpillars of `amr053_theorem1`, builds each of them as a tree with the leaves $`0,\dots,n-1`$ (`catOrd`), and uses that two trees agree on a set exactly when they have the same quartets on it (`agreeTT_iff`, from the Lean file of [1]). The README of `lean/Mk` describes the files.

## 3. Splitting

We use plane rooted trees and types of triples as in [1, Section 2]: a set $`X`$ of leaves has a left-to-right order; for $`i\lt j\lt l`$ the triple is of type L if it is $`i|jl`$ and of type R if it is $`ij|l`$. If all triples of $`Z`$ have type L, or all have type R, we say that the tree is a *comb* on $`Z`$. It is then a comb on every subset of $`Z`$, and it induces on $`Z`$, as an unrooted tree, the caterpillar with the order of $`Z`$. Sets of leaves are *separated* in a tree if they lie in pairwise disjoint clades.

**Lemma 6 (proof).** Let $`k\ge2`$ and $`q,M\ge1`$ be integers, let $`1\le u\le k`$, let $`t_1,\dots,t_u`$ be plane trees with the same leaf order on a set $`X`$, and let $`|X|\ge256k^3qM`$. Then at least one of the following holds.

* (C) Some $`t_i`$ is a comb on a set $`Z\subseteq X`$ with $`|Z|\ge M`$.
* (D) There are $`q`$ pairwise disjoint intervals $`Y_1,\dots,Y_q`$ of $`X`$, with at least two leaves each, which are separated in every $`t_i`$.

*Proof.* Put $`\tau=|X|/(2kq)`$, so $`1\le\tau\lt|X|`$. As in [1, Section 5], call a vertex of $`t_i`$ heavy if its clade has more than $`\tau`$ leaves, and let the classes of $`t_i`$ be the maximal clades with at most $`\tau`$ leaves. The classes partition $`X`$ into intervals. It is shown there that the classes are divided into fewer than $`4|X|/\tau=8kq`$ groups, such that $`t_i`$ is a comb on any set that contains at most one leaf from each class of one group. (The heavy vertices without heavy children span disjoint clades, so their number $`b`$ is less than $`|X|/\tau`$; the heavy vertices with at most one heavy child form at most $`2b-1`$ descending chains; every class is spanned by a child of a vertex in a chain; a group consists of the left children, or of the right children, along one chain.)

Call a class tiny if it has fewer than $`8k`$ leaves.

*Case 1: for some $`i`$ the tiny classes of $`t_i`$ contain together more than $`|X|/(4k)`$ leaves.* Then the tiny classes in one group contain more than $`|X|/(32k^2q)`$ leaves, so there are more than $`|X|/(256k^3q)\ge M`$ of them. One leaf from each gives (C).

*Case 2: for every $`i`$ the tiny classes contain at most $`|X|/(4k)`$ leaves.* Let $`W`$ be the set of leaves that are in no tiny class of any $`t_i`$; so $`|W|\ge\frac34|X|`$. The non-empty intersections of $`u`$ non-tiny classes, one from each tree, are called cells. They are intervals and partition $`W`$. The first leaf of a cell is the first leaf of one of the classes, so the number of cells is at most the number of all non-tiny classes, which is at most $`k|X|/(8k)=|X|/8`$. So the cells with only one leaf contain together at most $`|X|/8`$ leaves, and the cells with at least two leaves contain together at least $`\frac58|X|`$ leaves. Choose such cells one after another, each in a different class from the earlier ones in every tree. A chosen cell excludes only cells inside the classes that contain it, and these have together at most $`k\tau=|X|/(2q)`$ leaves. After fewer than $`q`$ choices less than $`|X|/2`$ leaves are excluded, so another choice is possible. The $`q`$ cells chosen are separated in every $`t_i`$, because the classes of a tree are disjoint clades. This is (D). ∎

## 4. The upper bound

Fix $`k\ge2`$ and put $`D=10+3\log k`$. For $`0\le u\le k`$ and $`m\ge2`$ define $`F(0,m)=\log m`$, $`F(u,m)=\log m`$ for $`m\le3`$, and

```math
F(u,m)=F(u-1,m)+F(u,m-2)+D\qquad(u\ge1,\ m\ge4).
```

**Proposition 7 (proof).** Let $`c`$ be the caterpillar with order $`1,\dots,N`$ and let $`t_1,\dots,t_u`$ be plane trees with this leaf order, $`0\le u\le k`$. Let $`X`$ be a set of leaves with $`\log|X|\ge F(u,m)`$. Then $`c,t_1,\dots,t_u`$ agree, as unrooted trees, on $`m`$ leaves of $`X`$.

*Proof.* Induction on $`u+m`$. For $`u=0`$ any $`m`$ leaves will do, and for $`m\le3`$ as well. Let $`u\ge1`$, $`m\ge4`$. Let $`q`$ and $`M`$ be the least integers with $`\log q\ge F(u,m-2)`$ and $`\log M\ge F(u-1,m)`$. Then $`\log(256k^3qM)\le8+3\log k+F(u,m-2)+F(u-1,m)+2=F(u,m)`$, and Lemma 6 applies.

*Case (C).* On $`Z`$ the tree $`t_i`$ induces the same unrooted tree as $`c`$. By induction $`c`$ and the other $`u-1`$ trees agree on $`m`$ leaves of $`Z`$, because $`\log|Z|\ge F(u-1,m)`$.

*Case (D).* Number the sets $`Y_1,\dots,Y_q`$ from left to right and take one leaf from each. By induction $`c,t_1,\dots,t_u`$ agree on $`m-2`$ of these leaves, say $`z_1\lt\dots\lt z_{m-2}`$; the common tree is the caterpillar with this order. Let $`z_1'`$ be a second leaf of the set $`Y_c`$ that contains $`z_1`$, and $`z_{m-2}'`$ a second leaf of the set that contains $`z_{m-2}`$; as $`m-2\ge2`$, these are different sets. In every $`t_i`$ the sets are separated, so adding $`z_1'`$ and $`z_{m-2}'`$ to the common tree replaces the leaf $`z_1`$ by the cherry $`z_1z_1'`$ and the leaf $`z_{m-2}`$ by the cherry $`z_{m-2}z_{m-2}'`$. The result is the caterpillar with the order $`z_1,z_1',z_2,\dots,z_{m-3},z_{m-2},z_{m-2}'`$. The sets are disjoint intervals, so $`z_1`$ and $`z_1'`$ are the first two of the $`m`$ leaves in the order of $`X`$, and $`z_{m-2},z_{m-2}'`$ are the last two. So $`c`$ induces the same tree. This gives agreement on $`m`$ leaves. ∎

*Proof of Theorem 2.* Put $`G=F+D`$ and $`s(m)=\lfloor m/2\rfloor-1`$, so $`s(m)=0`$ for $`m=2,3`$ and $`s(m-2)=s(m)-1`$. Then $`G(u,m)=G(u-1,m)+G(u,m-2)`$ for $`u\ge1`$, $`m\ge4`$. By induction

```math
G(u,m)\ \le\ (D+\log m)\binom{u+s(m)}{u}:
```

this is an equality for $`u=0`$ and for $`m\le3`$, and the recursion is the one of the binomial coefficients. So $`F(k,m)\le(10+3\log k+\log m)\binom{k+\lfloor m/2\rfloor-1}{k}`$.

Let $`k`$ trees on $`n`$ leaves be given. Root each one by subdividing an edge and draw it in the plane. By the theorem of Erdős and Szekeres, applied $`k-1`$ times, and after reflecting some of the trees, there are $`N\ge n^{1/2^{k-1}}`$ leaves on which all $`k`$ trees have the same leaf order. If $`\log n\ge2^{k-1}F(k,m)`$, Proposition 7 with $`u=k`$ gives $`m`$ leaves on which the $`k`$ trees agree. There is such an $`n`$ with $`\log n\le2^{k-1}F(k,m)+1`$. ∎

*Proof of Corollary 3.* Put $`s=\lfloor m/2\rfloor-1`$. By Theorem 2, as $`1+x\le2x`$ for $`x\ge1`$,

```math
\log\log M_k(m)\ \le\ k+\log(10+3\log k+\log m)+\log\binom{k+s}{k}.\qquad(1)
```

By Theorem 1, $`\log\log M_k(m)\ge k-1+\log\log(m-3)\ge k-1`$.

(a) For fixed $`m`$ we have $`\binom{k+s}{k}\le(k+s)^s`$, so (1) gives $`k+O_m(\log k)`$. If $`m/k\to0`$, then $`\log\binom{k+s}{s}\le s\log(e(k+s)/s)=o(k)`$, and the second term of (1) is $`O(\log\log k)`$.

(b) *Upper bound.* $`\log\binom{k+s}{k}\le k\log(e(k+s)/k)\le k\log(e(1+m/k))`$, and the first two terms of (1) are $`O(k\log(2+m/k))`$ as well, because $`\log m\le\log k+\log(2+m/k)`$. *Lower bound.* If $`m\lt12k`$, then $`k-1\ge k/2`$ is enough. Let $`m\ge12k`$. By [1, Proposition 3] for $`h\ge2`$ there are $`k`$ trees with $`|V_{k-1}(h)|\ge2^{h^{\lfloor k/2\rfloor}}`$ leaves which agree on at most $`k(h+1)`$ leaves. Put $`h=\lfloor(m-1)/k\rfloor-1`$. Then $`k(h+1)\lt m`$ and $`h\ge m/k-3\ge3m/(4k)`$, so $`\log\log M_k(m)\ge\lfloor k/2\rfloor\log(3m/(4k))`$. Here $`\lfloor k/2\rfloor\ge k/3`$, and $`\log(3x/4)\ge c'\log(2+x)`$ for $`x\ge12`$ with an absolute constant $`c'\gt0`$.

(c) $`2^k+2\le M_k(4)\le2\cdot3^{k-1}+1`$ (*literature*: [3, Theorem 1.2]; the lower bound was stated by Snir and Yuster; [4] states a better upper bound). ∎

**A formal proof of the lower bounds (version 5).** The folder `lean/Mk` proves the lower bound $`\log\log M_k(m)\ge k-1`$ for $`k\ge2`$, $`m\ge5`$ (`loglog_ge_k`) and the lower bound of (b) with $`c=1/8`$: $`\frac18k\log(2+m/k)\le\log\log M_k(m)`$ for all $`k\ge2`$, $`m\ge5`$ (`cor3b_lower`). The proof is the one above. For $`m\lt12k`$ it uses Theorem 1 (`thm1_Mk`, end of Section 2) and $`\log(2+m/k)\lt4`$. For $`m\ge12k`$ it uses [1, Proposition 3] and the number of leaves of $`V_{k-1}(h)`$, both from the Lean file of [1] (`G_upper`, `nV_even`, `nV_odd`), with $`\lfloor k/2\rfloor\ge k/3`$ and $`\log(3x/4)\ge\frac12\log(2+x)`$ for $`x\ge12`$.

**A formal proof of Theorem 2 and of the upper bound (version 6).** The folder `lean/Mk` also proves Lemma 6 (`lemma6`), Proposition 7 (`prop7c`), Theorem 2 as stated in Section 1 (`thm2_053`), the inequality (1) (`cor3_eq1`) and the upper bound of (b) with $`C=8`$: $`\log\log M_k(m)\le8k\log(2+m/k)`$ for all $`k,m\ge2`$ (`cor3b_upper`); `cor3b` states (b) with $`c=1/8`$ and $`C=8`$. The proofs are those of Sections 3 and 4, with two differences in form. In (D) of Lemma 6 the Lean statement does not say that the sets are intervals of $`X`$, only that no leaf of one of them lies between two leaves of another, which is what the proof of Proposition 7 uses. In Case (D) of Proposition 7 the caterpillar on the $`m`$ leaves is compared through the same unrooted tree rooted between $`z_{m-2},z_{m-2}'`$ and the other leaves, in which both pairs $`z_1z_1'`$ and $`z_{m-2}z_{m-2}'`$ are clades. The classes, groups and cells of [1, Section 5], the Erdős–Szekeres step and the agreement on unions of separated sets are taken from the Lean file of [1]. For the upper bound of (b) the file uses $`\binom{n}{k}\le n^k/k!`$ and $`k^k/k!\le e^k\le4^k`$. The asymptotic statements of (a) are not stated in Lean, and part (c) is not formalized.

## 5. What remains open here

1. For fixed $`m\ge5`$, how large is $`\log\log M_k(m)-k`$? It lies between $`-1+\log\log(m-3)`$ and $`O_m(\log k)`$; for $`m=5`$ the upper bound from (1) is $`\log k+\log\log k+O(1)`$. For $`k`$ caterpillars it is bounded: by the theorem of Erdős and Szekeres they agree on $`m`$ leaves as soon as $`n\gt(m-1)^{2^{k-1}}`$; this is also the bound of [5, Corollary 7.2.10].
2. The best constants in Corollary 3(b).

## 6. Computation

`programs/check_k.py` and `programs/check_split.py` (Python 3, integers only) check small cases; the outputs are in `data/`. They are not part of any proof.

* Lemma 5, for $`(k,q)=(2,2),(2,3),(2,4),(3,2),(3,3),(4,2)`$, up to 256 elements: the largest set with the property has exactly $`q`$ elements. Control: with one of the three orders left out, $`k=3`$, $`q=2`$, there is a set of 4 elements.
* Theorem 1, for $`(k,q)=(2,2),(2,3),(2,4),(3,2)`$: the largest common subtree of the caterpillars has exactly $`q+2`$ leaves, that is, $`m-1`$.
* Lemma 6, for $`k=u=2`$, $`qM\le4`$ and 150 pairs of trees with $`256k^3qM`$ leaves (random trees, combs, nested combs): the inequalities of the proof are asserted and the result, (C) or (D), is tested directly; (C) occurred 93 times, (D) 57 times. Control: for two opposite combs no cell has two leaves, so (C) cannot be left out.
* Proposition 7 for $`m=5`$: 200 tuples of 2 to 4 trees with 32768 leaves. The argument was followed with $`q=3`$ and without a condition on the size of $`X`$. In 166 cases it gave five leaves, after 0 to 4 trees had become combs, and all quartets of the five leaves agreed in all trees and in the caterpillar. In the other 34 cases the leaves ran out; for these sizes the proposition claims nothing.

## 7. Review

A second AI system (OpenAI Codex) reviewed Draft 2 of this note (report [ANS-581](../../reviews/ANS-581-codex-multik.md), 24 December 2026).

* *Found proved:* Theorems 1 and 2, Lemmas 4 to 6, Proposition 7 and Corollary 3; part (c) from the quoted literature. The report also derives Corollary 3(b) with the explicit constants $`c=1/8`$ and $`C=8`$.
* *Corrected after the report:* the description of [5], which we had not been able to read, and the range of the bound quoted from [2, Theorem 2].
* *Not repeated:* the computations of Section 6. The reviewer did not run our programs, and its own program stopped before its first test.
* *Open point of the report:* priority. The comparison with the named sources does not show that there is no earlier result.

After the report we changed the status, the remark after Theorem 1, the sentence on [2] in Section 1, the reference in the heading of Lemma 4, item 1 of Section 5, the place of the output files in Section 6, this section, Section 8 and the references. The statements and proofs are unchanged. These changes have not been reviewed. The Lean files and the statements about them were added in version 2 and extended in versions 3, 4, 5 and 6, and have not been reviewed either.

## 8. Earlier work and searches

*The thesis of Humphries [5] (2008).* Automatic retrieval of the text was refused to us; the reviewer could read the extracted text of Chapter 7 (printed pages 75 to 86), and the following is taken from the report. Humphries writes $`\tau_k(m)`$ for $`M_k(m)`$ and $`\kappa_k(m)`$ for the corresponding number for $`k`$ caterpillars.

* For $`k=2`$ the thesis has a stronger result than Theorem 1: $`\kappa_2(m)\gt m^2-2m-3`$ [5, Theorem 7.3.5], which exceeds $`(m-3)^2`$ by $`4m-12`$. Also $`\kappa_2(5)=13`$ [5, Theorem 7.3.6].
* Lemma 7.3.3 there records the patterns of equivalent orders that are behind Lemma 4.
* Corollary 7.2.10 there is an upper bound for caterpillars, $`\kappa_k(m)\le g^{k-1}(m)`$, the $`(k-1)`$-fold iterate of $`g(x)=x^2-2x+2`$. As $`g(x)-1=(x-1)^2`$, this is $`(m-1)^{2^{k-1}}+1`$. So with Theorem 1, $`(m-3)^{2^{k-1}}\lt\kappa_k(m)\le(m-1)^{2^{k-1}}+1`$ for $`m\ge5`$.
* The reviewer did not find a lower bound for general $`k`$, such as Theorem 1, in this chapter. We do not know whether it is stated elsewhere.

*Two trees.* Martin and Thatte [6] treat $`k=2`$, and separately the case that one of the two trees is a caterpillar or balanced; they show that every binary tree contains a large balanced subtree or a large caterpillar.

*A similar case distinction.* According to its abstract, a note of He [7] on networks that display three rooted trees distinguishes whether a tree has many disjoint clades of a given size or can be divided into a controlled number of caterpillar pieces, and then takes a large common cell of three such partitions. This resembles Lemma 6. The abstract has no statement on the size of common subtrees or on the dependence on $`k`$. We have not read the text of the note.

*Searches on 24 December 2026 (JST).* DataCite, first search: caterpillars with Erdős–Szekeres, monotone subsequences or permutations; doubly exponential bounds for common subtrees; agreement subtree; common subtree. DataCite, second search, nine queries: agreement with subtree or forest in the title; in the abstract agreement subtree, caterpillar with agreement, caterpillar with Erdős–Szekeres or monotone subsequence, common subtree of phylogenetic or leaf-labelled trees, quartets with Ramsey, extremal or agree, induced subtree with "$`k`$ trees"; the titles on trees of one automated author; and Humphries as an author. This gave 160 different titles; we read all titles and the abstracts of the candidates only. arXiv abstracts: agreement subtree. We read [2, 3] and parts of [4]. The searches of the reviewer are listed in the report. In these places neither we nor the reviewer found a bound for the dependence on $`k`$ of this kind for $`m\ge5`$, apart from [2] and the results of [5] quoted above. Lemma 5 is a standard example. Novelty is not claimed.

## References

1. [*Common subtrees of several leaf-labelled binary trees*](../common-subtrees-of-several-trees/paper.md), AMR-2026-052 (2026).
2. B. Currie, É. Czabarka, M. Fischer, H. Simmons, L. Székely, K. Wicke, *On agreement subtrees in multiple phylogenetic trees*, arXiv:2607.12778v2 (2026).
3. V. Jandhyala, *Common quartets of several phylogenetic trees: h(3) = 14 and exponential bounds for h(k)*, doi:10.5281/zenodo.24406672 (2026).
4. H. Yorke and Valyu DeepResearch, *Three phylogenetic trees on fourteen leaves always share a quartet*, preprint (2026), github.com/valyuAI/research.
5. P. J. Humphries, *Combinatorial aspects of leaf-labelled trees*, PhD thesis, University of Canterbury (2008), doi:10.26021/1326.
6. D. M. Martin, B. D. Thatte, *The maximum agreement subtree problem*, Discrete Appl. Math. 161 (2013), 1805–1817; arXiv:1201.5168.
7. Z. He, *A uniform reticulation saving for three rooted phylogenetic trees and a four-leaf counterexample*, doi:10.5281/zenodo.24914908 (2026).

## Changes

- Version 6 (2026-12-25): Lean proofs, in the folder `lean/Mk`, of Lemma 6, Proposition 7, Theorem 2, the inequality (1) and the upper bound of Corollary 3(b), with $`C=8`$, so that (b) is proved in Lean with $`c=1/8`$ and $`C=8`$. The notes on it in the status, at the end of Sections 2 and 4, in Section 7 and in `README.md`. The theorems, the proofs in the text, the programs, the data and `lean/Caterpillars.lean` are unchanged.
- Version 5 (2026-12-25): Lean proofs, in the new folder `lean/Mk`, of Theorem 1 for the number $`M_k(m)`$ itself and of the lower bounds of Corollary 3, with $`c=1/8`$ in (b); they use the Lean file of [1], version 5. The notes on it in the status, at the end of Sections 2 and 4, in Section 7 and in `README.md`. The theorems, the proofs in the text, the programs, the data and `lean/Caterpillars.lean` are unchanged.
- Version 4 (2026-12-25): the Lean file now also states Theorem 1 with agreement as defined in Section 1, the equality of the induced trees (`amr053_theorem1T`, `lean/`, end of Section 2); the notes on it in the status, at the end of Section 2 and in Section 7. The theorems, the proofs in the text, the programs and the data are unchanged.
- Version 3 (2026-12-25): the Lean file now proves that an unrooted binary tree is determined by its quartets, and that agreement by quartets, which its statements use, is agreement as defined in Section 1 (`lean/`, end of Section 2); the notes on it in the status, at the end of Section 2, in Section 7 and in `README.md`. The proof of Theorem 1 in the Lean file, the theorems, the proofs in the text, the programs and the data are unchanged.
- Version 2 (2026-12-24): only adds a Lean proof of Theorem 1 (`lean/`) and the statements about it in the status, at the end of Section 2, in Section 7 and in `README.md`.
- Version 1 (2026-12-24): first public version.
