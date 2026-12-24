# The number of leaves that force a common subtree of caterpillars

2026-12-25 (version 6). Version 6 states Theorem 1 in the Lean file also with $`\kappa_k(m)`$ defined directly by agreement as defined in the text, the equality of the restricted trees (`lean/`, Section 8). The statements and the proofs in the text are unchanged. Version 5 extended the Lean proof (`lean/`, Section 8): it proved that an unrooted binary tree is determined by its quartets, so that agreement defined by quartets, which the Lean statements use, is agreement as defined in the text, and the Lean statements say what the text says. The statements and the proofs in the text are unchanged. Version 4 extended the Lean proof: the two consequences of the formula that are stated after Theorem 1, for $`m\to\infty`$ and for $`k\to\infty`$, were added to the Lean file, the first one with an explicit constant (`lean/`, Section 8). Version 3 added Proposition 3 as stated here and Lemma 2 as an equation, so that Theorem 1, Lemma 2 and Proposition 3 are all proved there. Version 2 added the Lean proof of Theorem 1 for all $`k\ge2`$ and $`m\ge4`$. The statements and the proofs in the text are those of version 1. The changes of versions 2 to 6 have not been reviewed.

> **Status.** AMR-2026-060. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed a draft with the same statements and proofs and found all of them proved (report [ANS-599](../../reviews/ANS-599-codex-kappa-k.md)). It also checked small cases with its own programs; no proof uses them. Theorem 1, both bounds and also for $`m=4`$, Lemma 2, Proposition 3 and the two consequences stated after Theorem 1 are also proved in Lean 4 (folder `lean`, see Section 8); since version 5 the Lean file also proves that its definition of agreement by quartets is the one of the text, and since version 6 it also states Theorem 1 with the definition of the text. The Lean file was not reviewed. The case $`m=4`$ (Snir and Yuster, 2026) and the upper bound $`(m-1)^{2^{k-1}}+1`$ (Humphries, 2008) were known before; for $`k=2`$, according to a review report, bounds that differ by 1 are in the thesis of Kleinman (2012), see Section 6. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed: Section 6 lists what was searched. What is said here about the theses of Humphries and of Kleinman is taken from the review reports; we have not read these theses ourselves.

## Abstract

Let $`\kappa_k(m)`$ be the least $`n`$ such that any $`k`$ caterpillars on the same $`n`$ labelled leaves have a common induced subtree with $`m`$ leaves. We show that for all $`k\ge2`$ and $`m\ge4`$

```math
\kappa_k(m)=(m-3)^{2^{k-1}-1}\,(m-3+2^k)+1 .
```

For $`m=4`$ this is the known value $`2^k+2`$ of Snir and Yuster, and for $`k=2`$ it is the value $`m^2-2m-2`$ of [1]. For all $`k`$ the upper bound $`(m-1)^{2^{k-1}}+1`$ was known (Humphries, 2008). For three caterpillars it gives $`\kappa_3(m)=(m-3)^3(m+5)+1`$. The formula answers two questions of [1].

**Labels.** *Proof*: a complete handwritten argument is given here. *Computation*: a finite check by the enclosed programs, not used in a proof. *Literature*: quoted from the cited source. *Lean*: also proved in the file `lean/Kappa060.lean`, see Section 8.

## 1. Definitions and result

Let $`k\ge2`$ and $`K=2^{k-1}`$. Let $`k`$ caterpillars on the same $`n`$ leaves be given by linear orders $`\pi_1,\dots,\pi_k`$ of $`n`$ points; the caterpillar with order $`x_1,\dots,x_n`$ is the unrooted binary tree in which $`x_px_q|x_rx_s`$ holds for $`p\lt q\lt r\lt s`$. Let $`E=\lbrace1,-1\rbrace^{k-1}`$ be the set of *types*. For $`\varepsilon\in E`$ we write $`x\lt_\varepsilon y`$ if $`x`$ is before $`y`$ in $`\pi_k`$, and, for each $`i\lt k`$, before $`y`$ in $`\pi_i`$ if $`\varepsilon_i=1`$ and after $`y`$ if $`\varepsilon_i=-1`$. This is a partial order, and any two points are comparable for exactly one type, the type of the pair. If $`x\lt_\varepsilon y`$, we say that $`x`$ is $`\varepsilon`$-below $`y`$ and $`y`$ is $`\varepsilon`$-above $`x`$.

For $`m\ge4`$ an *$`m`$-configuration* of type $`\varepsilon`$ is a set of $`m`$ points divided into groups $`K_1,\dots,K_{m-2}`$, of which $`K_1`$ and $`K_{m-2}`$ have two points and the others one, such that $`x\lt_\varepsilon y`$ whenever $`x\in K_i`$, $`y\in K_j`$, $`i\lt j`$. The $`k`$ caterpillars agree on a set of $`m\ge4`$ leaves if and only if it is an $`m`$-configuration of some type [1, Lemma 5]. So $`\kappa_k(m)-1`$ is the largest number of points with $`k`$ linear orders without an $`m`$-configuration.

**Theorem 1 (proof; for $`m=4`$ literature; also in Lean).** $`\kappa_k(m)=(m-3)^{2^{k-1}-1}(m-3+2^k)+1`$ for all $`k\ge2`$ and $`m\ge4`$.

For example $`\kappa_3(5)=81`$, $`\kappa_3(6)=298`$ and $`\kappa_4(5)=2305`$. With $`q=m-3`$ the number $`\kappa_k(m)-1=q^K+2Kq^{K-1}`$ consists of the first two terms of the expansion of $`(q+2)^K=(m-1)^K`$, which is the bound for monotone subsets from the theorem of Erdős and Szekeres. The bound $`\kappa_k(m)\le(m-1)^K+1`$ is due to Humphries [4, Corollary 7.2.10] (*literature*, see Section 6). For fixed $`k`$ and $`m\to\infty`$ we get $`\kappa_k(m)=m^K-Km^{K-1}+O_k(m^{K-2})`$, and the ratio $`\kappa_k(m)/(m-3)^K`$ is $`1+2^k/(m-3)+(m-3)^{-K}`$, so it is unbounded for fixed $`m`$ and $`k\to\infty`$ (both statements also in Lean). These were the first two questions in [1, Section 6].

**Patterns.** The proof reduces the problem to a smaller one. A *pattern* is a map $`\sigma:E\to\lbrace L,H,M\rbrace`$. We say that $`k`$ linear orders of a finite set *satisfy* $`\sigma`$ if for every $`\varepsilon\in E`$

* if $`\sigma(\varepsilon)=L`$, every point has at most one point $`\varepsilon`$-below it;
* if $`\sigma(\varepsilon)=H`$, every point has at most one point $`\varepsilon`$-above it;
* if $`\sigma(\varepsilon)=M`$, no pair has type $`\varepsilon`$.

Let $`s(\sigma)`$ be the largest number of points with $`k`$ orders that satisfy $`\sigma`$, and let $`j(\sigma)`$ be the number of $`\varepsilon`$ with $`\sigma(\varepsilon)\ne M`$.

**Lemma 2 (proof; also in Lean).** $`s(\sigma)=1+j(\sigma)`$ for every pattern $`\sigma`$.

**Proposition 3 (proof; also in Lean).** For $`k\ge2`$, $`m\ge5`$ and $`q=m-3`$ we have $`\kappa_k(m)-1=\sum_\sigma(q-2)^{K-j(\sigma)}\,s(\sigma)`$, where the sum is over all $`3^K`$ patterns and $`0^0=1`$.

*Proof of Theorem 1 from these.* Let $`m\ge5`$. There are $`\binom Kj2^j`$ patterns with $`j(\sigma)=j`$, so

```math
\kappa_k(m)-1=\sum_{j=0}^K\binom Kj2^j(q-2)^{K-j}(1+j)=q^K+2Kq^{K-1}=q^{K-1}(q+2^k).
```

For $`m=4`$ the formula is $`\kappa_k(4)=2^k+2`$ (*literature*: Snir and Yuster [5, Section 5], see also [2, Corollary 4.3]; at the end of Section 2 we show how the upper bound also follows from the present argument, and the lower bound is contained in [1, Theorem 3]). ∎

## 2. Proof of Lemma 2

*Lower bound.* Let $`\varepsilon_1,\dots,\varepsilon_j`$ be the types with $`\sigma(\varepsilon)\ne M`$. Start with one point $`p_0`$. For $`i=1,\dots,j`$ add a point $`p_i`$ such that all pairs of $`p_i`$ with $`p_0,\dots,p_{i-1}`$ have type $`\varepsilon_i`$, with $`p_i`$ below the others if $`\sigma(\varepsilon_i)=L`$ and above the others if $`\sigma(\varepsilon_i)=H`$. This is possible: $`p_i`$ is put at the beginning or at the end of each of the $`k`$ orders. The pairs of type $`\varepsilon_i`$ are those of $`p_i`$ with $`p_0,\dots,p_{i-1}`$, so the orders satisfy $`\sigma`$.

*Upper bound.* For $`0\le i\le k-1`$ and $`\delta\in\lbrace1,-1\rbrace^i`$ let $`l_\delta`$ and $`h_\delta`$ be the numbers of types $`\varepsilon`$ with $`(\varepsilon_1,\dots,\varepsilon_i)=\delta`$ and $`\sigma(\varepsilon)=L`$ or $`\sigma(\varepsilon)=H`$, respectively. For disjoint sets $`A,B`$ of points we write $`A\to_\delta B`$ if all points of $`A`$ are before all points of $`B`$ in $`\pi_k`$, and for each $`i'\le i`$ they are before them in $`\pi_{i'}`$ if $`\delta_{i'}=1`$ and after them if $`\delta_{i'}=-1`$.

*Claim.* If $`A\to_\delta B`$, $`|A|\ge l_\delta+1`$ and $`|B|\ge h_\delta+1`$, then the orders do not satisfy $`\sigma`$.

We prove this by induction on $`k-1-i`$. Let $`i=k-1`$. Then $`\delta`$ is a type and all points of $`A`$ are $`\delta`$-below all points of $`B`$. If $`\sigma(\delta)=M`$, there is a pair of type $`\delta`$, as $`A,B`$ are not empty. If $`\sigma(\delta)=L`$, then $`|A|\ge2`$ and a point of $`B`$ has two points $`\delta`$-below it. If $`\sigma(\delta)=H`$, then $`|B|\ge2`$ and a point of $`A`$ has two points $`\delta`$-above it. In each case $`\sigma`$ is not satisfied.

Let $`i\lt k-1`$, and let $`\delta^+`$ and $`\delta^-`$ be $`\delta`$ followed by $`1`$ and $`-1`$. Then $`l_\delta=l_{\delta^+}+l_{\delta^-}`$ and $`h_\delta=h_{\delta^+}+h_{\delta^-}`$. We use the order $`\pi_{i+1}`$. Let $`A^+`$ be the set of the first $`l_{\delta^+}+1`$ points of $`A`$ and $`a`$ the last of them; let $`A^-`$ be the set of the last $`l_{\delta^-}+1`$ points of $`A`$ and $`a'`$ the first of them. As $`|A|\ge l_{\delta^+}+l_{\delta^-}+1`$, the point $`a`$ is equal to $`a'`$ or before it. Let $`B^+`$ be the set of the last $`h_{\delta^+}+1`$ points of $`B`$ and $`b`$ the first of them; let $`B^-`$ be the set of the first $`h_{\delta^-}+1`$ points of $`B`$ and $`b'`$ the last of them. In the same way $`b'`$ is equal to $`b`$ or before it. If $`a`$ is before $`b`$, all points of $`A^+`$ are before all points of $`B^+`$, so $`A^+\to_{\delta^+}B^+`$. Otherwise $`b`$ is before $`a`$, so $`b'`$ is before $`a'`$, all points of $`B^-`$ are before all points of $`A^-`$, and $`A^-\to_{\delta^-}B^-`$. In both cases the induction hypothesis applies. This proves the claim.

Now suppose that $`k`$ orders on at least $`j(\sigma)+2`$ points satisfy $`\sigma`$. Let $`l`$ and $`h`$ be the numbers of types with $`L`$ and $`H`$, so $`l+h=j(\sigma)`$. Let $`A`$ be the set of the first $`l+1`$ points in $`\pi_k`$ and $`B`$ the set of the last $`h+1`$ points. They are disjoint, and the claim with $`i=0`$ gives a contradiction. ∎

*Remark (the case $`m=4`$).* If the claim is changed so that $`|A|`$ and $`|B|`$ are at least $`1`$ plus the number of types that begin with $`\delta`$, the same induction gives sets $`A',B'`$ with two points each and a type $`\varepsilon`$ such that all points of $`A'`$ are $`\varepsilon`$-below all points of $`B'`$. This is a 4-configuration. For $`i=0`$ it needs $`2(K+1)=2^k+2`$ points. This is the argument of Snir and Yuster for $`m=4`$ [5, Section 5]: they separate two sets by one permutation after the other, as in the proof of their Proposition 5.2, and refer for a similar proof to Alon and Maass [6, Lemma 2.1]. The proof of Lemma 2 above is a type-dependent weighted refinement of this induction.

## 3. Proof of Proposition 3

*Upper bound.* Let $`k`$ orders of $`n`$ points without an $`m`$-configuration be given. As in [1, Section 5], for a type $`\varepsilon`$ and a point $`x`$ let $`A_\varepsilon(x)`$ be the largest $`r\ge3`$ for which there are points $`u\ne u'`$ and $`c_3,\dots,c_r=x`$ with $`u,u'\lt_\varepsilon c_3\lt_\varepsilon\dots\lt_\varepsilon c_r`$, and $`A_\varepsilon(x)=1`$ if there are none. Then:

1. $`A_\varepsilon(x)=1`$ if and only if at most one point is $`\varepsilon`$-below $`x`$.
2. If $`x\lt_\varepsilon y`$ and $`A_\varepsilon(x)\ge3`$, then $`A_\varepsilon(y)\ge A_\varepsilon(x)+1`$.
3. $`A_\varepsilon(x)\le m-1`$, because otherwise there is an $`m`$-configuration.
4. If $`A_\varepsilon(x)=m-2`$, there is at most one point $`\varepsilon`$-above $`x`$; with two such points $`y,y'`$ the groups $`\lbrace u,u'\rbrace,c_3,\dots,c_{m-2},\lbrace y,y'\rbrace`$ would form an $`m`$-configuration.

Identify the values $`m-2`$ and $`m-1`$, and call this value *top*. The possible values are $`1`$, the $`q-2=m-5`$ numbers $`3,\dots,m-3`$, and top. Let $`C`$ be the set of points with a given vector of values $`(a_\varepsilon)_{\varepsilon\in E}`$. Let $`\sigma(\varepsilon)`$ be $`L`$ if $`a_\varepsilon=1`$, $`H`$ if $`a_\varepsilon`$ is top, and $`M`$ otherwise. We claim that the orders on $`C`$ satisfy $`\sigma`$. For $`L`$ this is 1. For $`M`$ it is 2. Let $`\sigma(\varepsilon)=H`$ and $`x\lt_\varepsilon y`$ in $`C`$. By 2 and 3 we have $`A_\varepsilon(x)=m-2`$, and then $`y`$ is the only point $`\varepsilon`$-above $`x`$ by 4. So $`|C|\le s(\sigma)`$. A pattern $`\sigma`$ belongs to $`(q-2)^{K-j(\sigma)}`$ vectors, and the upper bound follows.

*Lower bound.* We construct orders with this number of points. Fix a linear order of the set $`E`$. Consider all words $`a=(a_\varepsilon)_{\varepsilon\in E}`$ over $`\lbrace1,\dots,q\rbrace`$; here $`q\ge2`$. Let $`\sigma_a(\varepsilon)`$ be $`L`$ if $`a_\varepsilon=1`$, $`H`$ if $`a_\varepsilon=q`$, and $`M`$ otherwise. Let the block $`B_a`$ be a set of $`s(\sigma_a)`$ points with $`k`$ orders which satisfy $`\sigma_a`$. The order $`\pi_i`$ of the union of all blocks is defined as follows. Inside a block it is the given one. If $`a\ne b`$ first differ at the position $`\varepsilon`$ and $`a_\varepsilon\lt b_\varepsilon`$, all points of $`B_a`$ are before those of $`B_b`$ if $`i=k`$ or $`\varepsilon_i=1`$, and after them otherwise. This is a lexicographic order of the blocks, in which the order of the letters is reversed at some positions. So $`\pi_i`$ is a linear order, and $`x\lt_\varepsilon y`$ for $`x\in B_a`$, $`y\in B_b`$ in this case. Each pattern $`\sigma`$ occurs for $`(q-2)^{K-j(\sigma)}`$ words, so the number of points is the one in the proposition.

Suppose there is an $`m`$-configuration $`K_1,\dots,K_{m-2}`$ of type $`\varepsilon`$. Choose $`x_i\in K_i`$. For $`i\lt i'`$ the points $`x_i\lt_\varepsilon x_{i'}`$ are in the same block, or their words first differ at $`\varepsilon`$ and $`x_i`$ has the smaller letter there. So the letters of $`x_1,\dots,x_{m-2}`$ at the position $`\varepsilon`$ do not decrease. As $`m-2=q+1`$, there is an $`i`$ such that $`x_i`$ and $`x_{i+1}`$ have the same letter $`\ell`$ at $`\varepsilon`$. As $`x_i\lt_\varepsilon x_{i+1}`$, they are then in the same block $`B_a`$; in different blocks their letters at $`\varepsilon`$ would be different. This block has a pair of type $`\varepsilon`$, so $`\ell=1`$ or $`\ell=q`$.

Let $`\ell=1`$. Every point $`\varepsilon`$-below $`x_{i+1}`$ is in $`B_a`$, because otherwise it would have a smaller letter at $`\varepsilon`$. As $`\sigma_a(\varepsilon)=L`$, there is at most one such point. But both points of $`K_1`$ are $`\varepsilon`$-below $`x_{i+1}`$, because $`i+1\ge2`$. This is a contradiction. If $`\ell=q`$, in the same way at most one point is $`\varepsilon`$-above $`x_i`$, but both points of $`K_{m-2}`$ are, because $`i\le m-3`$. ∎

## 4. Computation

None of this is used in a proof. The outputs are in `data/`.

* `programs/check_classes.c` (C, exhaustive): $`s(\sigma)`$ for $`k=3`$. All pairs of orders $`\pi_1,\pi_2`$ of $`s\le6`$ points are tried (533417 pairs), with $`\pi_3`$ the natural order. For all 81 patterns the largest $`s\le6`$ is $`1+j(\sigma)`$; since the conditions are inherited by subsets, this confirms Lemma 2 for $`k=3`$.
* `programs/check_descent.py` (Python 3) follows the proof of the claim in Section 2 for 20000 random patterns and orders on $`j(\sigma)+2`$ points, $`k=2,3,4,5`$; it always ends with a violated condition. Control: with one point less in $`A`$ the descent fails in 6089 of 17324 cases.
* `programs/check_blocks.py` (Python 3) builds the orders of Section 3, with the blocks of Section 2, for $`k=2`$, $`m=5,6,7,8`$, for $`k=3`$, $`m=5,6,7`$ and for $`k=4`$, $`m=5`$, up to 2304 points. The number of points is $`(m-3)^{K-1}(m-3+2^k)`$ and the largest configuration has $`m-1`$ points in each case; it is computed with the program of [1]. Control: if the points $`p_i`$ are always put below, also for the letter $`H`$, there are configurations with $`m=5`$ points for $`k=2`$ and $`k=3`$.

The reviewer did not run these programs. With separate programs it repeated the enumeration for $`k=3`$ (the same 533417 pairs and 81 patterns), built the orders of Section 3 for ten pairs $`(k,m)`$, namely those above and $`k=2`$, $`m=9,10`$, and checked the classes in the proof of the upper bound for random orders; it found no exception.

## 5. What remains open here

The same question for arbitrary binary trees in the place of caterpillars, see [3]; there $`\log\log M_k(m)=k+O_m(\log k)`$ is known for the corresponding number $`M_k(m)\ge\kappa_k(m)`$ and fixed $`m\ge5`$.

## 6. Earlier work and searches

This note continues [1], where $`(m-3)^{2^{k-1}}\lt\kappa_k(m)\le2^k(m-3)^{2^{k-1}}+1`$ for $`m\ge5`$ and the value of $`\kappa_2(m)`$ were shown; the present proof for $`k=2`$ is different and does not use Greene's theorem. The labels $`A_\varepsilon`$ are those of [1].

*Snir and Yuster [5].* We have read Section 5 of the arXiv version, and so has the reviewer. Proposition 5.2 separates two sets of vertices in $`k`$ paths and determines the constant there, $`f(2,k)=2^{-k}`$. In the discussion after it, $`h^*(k)`$ is the least $`n`$ such that any $`k`$ caterpillars on the same $`n`$ leaves have a common quartet, that is, $`h^*(k)=\kappa_k(4)`$; the value $`h^*(k)=2^k+2`$ is stated, with a proof of one bound and a remark on the construction for the other. We found no statement about common subtrees with $`m\ge5`$ leaves in that section. The method of Section 2 comes from there. Snir and Yuster say that their proof is similar to that of Lemma 2.1 of Alon and Maass [6]; we have not read [6].

*Humphries [4].* We have not read this thesis. The following is taken from the review reports [ANS-581](../../reviews/ANS-581-codex-multik.md) (on [3]), [ANS-587](../../reviews/ANS-587-codex-kappa.md) (on [1]) and [ANS-599](../../reviews/ANS-599-codex-kappa-k.md) (on this note). Corollary 7.2.10 is the bound $`\kappa_k(m)\le(m-1)^K+1`$ for all $`k\ge2`$ and $`m\ge4`$. By the binomial theorem it is larger than the value in Theorem 1 by $`\sum_{j=2}^K\binom Kj2^j(m-3)^{K-j}`$, so for fixed $`k`$ and $`m\to\infty`$ the two agree up to $`O_k(m^{K-2})`$. For $`k=2`$ there are further bounds and the value $`\kappa_2(5)=13`$, see [1, Section 7]. The reviewer found no exact value for $`k\ge3`$ and $`m\ge5`$ in Chapter 7 or by searching the text of the thesis.

*Kleinman [7] (added in version 2).* We have not been able to read this thesis. The following is taken from two review reports by OpenAI Codex on a later note, [AMR-2026-062](../common-subtrees-caterpillars-and-a-tree/paper.md) ([ANS-616](../../reviews/ANS-616-codex-onecat-pell.md) and [ANS-622](../../reviews/ANS-622-codex-onecat-v3.md), 24 December 2026). The second one quotes from page 54: "Define $`f_C(n)`$ to be the smallest number such that if $`|X|\ge f_C(n)`$ and $`T_1,T_2`$ are caterpillar $`X`$-trees, then $`\mathrm{MAST}(T_1,T_2)\ge n`$." The trees are unrooted and binary, so by the definition quoted in the report $`f_C`$ is $`\kappa_2`$. Theorem 4.1.8 on the same page states $`n^2-2n-2\le f_C(n)\le n^2-2n-1`$, without a range for $`n`$; for $`n=3`$ the upper bound is false, as $`f_C(3)=3`$, and we use it for $`n\ge4`$. So $`\kappa_2(m)`$ was known up to 1 in 2012, and the value $`m^2-2m-2`$, which is Theorem 1 for $`k=2`$, is the lower one of these bounds. The reviewer found no exact formula for general $`n`$ in Sections 4.1 and 4.3 of the thesis.

*Searches on 24 December 2026 (JST).* DataCite: caterpillars with subtrees or phylogenetic trees and exact, polynomial or extremal; Erdős–Szekeres with three, several or linear orders; star arboricity or star forests with permutations or orders; the names Snir and Yuster with titles on quartets and trees; and the searches listed in [1] and [3]. We read the titles. In these places we found no value of $`\kappa_k(m)`$ for $`k\ge3`$ and $`m\ge5`$. None of this shows that there is no earlier result. Novelty is not claimed.

## 7. Review

A second AI system (OpenAI Codex) reviewed Draft 2 of this note (report [ANS-599](../../reviews/ANS-599-codex-kappa-k.md), 24 December 2026).

* *Found proved:* Theorem 1, Lemma 2, Proposition 3 and the consequences for the two questions of [1]. No mathematical change was asked for.
* *Corrected after the report:* the comparison with earlier work. The draft did not name Corollary 7.2.10 of [4], and it quoted Snir and Yuster only through [2].
* *Computation:* the reviewer checked small cases with separate programs (Section 4) and did not run ours.
* *Limits of the report:* it was not a blind review, and it draws no conclusion on priority.

After the report we changed the status, one sentence of the abstract, one sentence after Theorem 1 and the source for $`m=4`$, the remark at the end of Section 2, one sentence in the proof of the lower bound in Section 3 (why $`x_i`$ and $`x_{i+1}`$ are in the same block, as the report suggests), a paragraph in Section 4, Section 6, this section and the references. The statements and proofs are otherwise unchanged. These changes have not been reviewed.

## 8. The Lean proof (versions 2 to 6)

The file `lean/Kappa060.lean` contains proofs in Lean 4 with Mathlib, without `sorry` and with the standard axioms only (`propext`, `Classical.choice`, `Quot.sound`), of

* Theorem 1 for all $`k\ge2`$ and $`m\ge4`$ (`kappa_eq`), where $`\kappa_k(m)`$ is defined as the infimum of the numbers $`n`$ such that any $`k`$ caterpillars on $`n`$ leaves agree on some $`m`$ leaves; the two bounds are also stated separately (`kappa060`); since version 6 also with agreement defined as in the text (`kappaT_eq`, see below);
* Lemma 2, both bounds (`lemma2_upper`, `lemma2_lower`), and as the equation $`s(\sigma)=1+j(\sigma)`$, where $`s(\sigma)`$ is defined as a supremum (`sval_eq`; new in version 3);
* Proposition 3 as stated, for all $`k\ge2`$ and $`m\ge5`$, with the sum over all $`3^K`$ patterns (`prop3`; new in version 3);
* the bound $`\kappa_k(4)\le2^k+2`$ of the remark at the end of Section 2 (`upper4_config`);
* Lemma 5 and Theorem 3 of [1], which are used here (`lemma5`, `theorem3`);
* Theorems 1 to 3 and Corollary 4 of [1] for $`\kappa_k(m)`$, derived from Theorem 1 (new in version 3), see Section 9 of [1];
* the consequences stated after Theorem 1 (new in version 4). With $`N=2^{k-1}`$, for all $`k\ge2`$ and $`m\ge4`$,

```math
\Big|\kappa_k(m)-\big(m^N-N\,m^{N-1}\big)\Big|\le 11\,N^2m^{N-2},\qquad \frac{\kappa_k(m)}{(m-3)^N}=1+\frac{2^k}{m-3}+\frac1{(m-3)^N},
```

  and for fixed $`m\ge4`$ this ratio tends to infinity as $`k\to\infty`$ (`kappa_expansion`, `ratio_eq`, `ratio_unbounded`);
* the limit of $`\log\log\kappa_k(m)-k`$ for fixed $`m\ge5`$, which is stated in [1] after its Corollary 4 (`loglog_limit`; new in version 4).

The text has $`O_k(m^{K-2})`$ with $`K=N`$ and no explicit constant; the constant $`11N^2`$ is that of the Lean proof, and we did not try to make it small. Not in the file are the comparison with the bounds of the literature in Section 6 and the computations.

*Quartets and restricted trees (version 5).* Version 5 of the file proves that an unrooted binary tree is determined by its quartets (`Trees.qt_determ`, both directions in `Trees.ueq_iff_qt`); this part is taken from the Lean proof for [AMR-2026-062](../common-subtrees-caterpillars-and-a-tree/paper.md). Being the same unrooted tree with the leaf names kept is written `UEq`: it is generated by exchanging children anywhere in the tree (`Iso`) and by moving the root to a neighbouring edge, `node (node X Y) Z ~ node X (node Y Z)`; the second step is used only at the root of the whole tree, never inside a subtree. The tree that the caterpillar with order $`\pi_i`$ induces on $`S`$ is the caterpillar on $`S`$ in the order of $`\pi_i`$; the file builds it directly (`catS`, on the positions $`\pi_i(x)`$, $`x\in S`$, where the leaf $`\pi_i(x)`$ stands for the point $`x`$). With it, agreement as defined in the text is stated as it stands: all quartets of points of $`S`$ are the same in all caterpillars if and only if, for all $`i`$ and $`j`$, the caterpillars with orders $`\pi_i`$ and $`\pi_j`$ induce the same unrooted tree on $`S`$, with the leaves named by the points (`Caterpillars.agree_iff_ueq`). So the theorems of the file, which are stated with quartets, are those of the text, and they no longer rest on an unproved fact.

That `UEq` is the right notion is seen in two steps. *It is not too coarse:* each generating step gives the same unrooted tree with the same leaf names (exchanging children is an isomorphism, and the second step only moves the root to another edge), so `UEq` identifies only trees that are the same unrooted tree; in particular they have the same quartets (`ueq_qt`). *It is not too fine:* two trees that are the same unrooted tree with the same leaf names have the same quartets, since a quartet $`ab|cd`$ is a property of the unrooted tree, and by `qt_determ` they are related by `UEq`. Directly, moving the root along any path of edges is a sequence of the two steps (`reroot`). The proof of `qt_determ` moves the root of both trees next to a leaf $`c`$; then the quartets $`ab|dc`$ are the rooted triples $`ab|d`$, and rooted binary trees with the same rooted triples are isomorphic (`determ`, the same proof as in the Lean files of AMR-2026-045 and AMR-2026-062).

*Theorem 1 with the definition of the text (version 6).* `AgreeT` is agreement as defined in the text, written out: for all $`i`$ and $`j`$, the caterpillar with order $`\pi_i`$ on $`S`$, with its leaves renamed from $`\pi_i(x)`$ to $`\pi_j(x)`$, and the caterpillar with order $`\pi_j`$ on $`S`$ are the same unrooted tree (`UEq`), as on the right-hand side of `agree_iff_ueq`; for empty $`S`$ there is nothing to compare. `kappaT` is $`\kappa_k(m)`$ defined with `AgreeT` in place of the quartet form. The file proves `kappaT = kappa` (`kappaT_eq_kappa`, from `agreeT_iff`) and states Theorem 1 for it (`kappaT_eq`). So the other statements about $`\kappa_k(m)`$ in the list above hold for `kappaT` as well; they are not stated again.

*The form of the statements.* Caterpillars are given by their orders, and in the proofs "agree on $`S`$" means that all quartets of points of $`S`$ are the same. This is the equality of the restricted trees, by `agree_iff_ueq` (version 5 of the file); up to version 4 this was taken from the standard fact that a binary tree is determined by its quartets, which is now proved as well. The number of caterpillars is written $`k=K+1`$ in the file, so $`K`$ is $`k-1`$ there and not $`2^{k-1}`$. There $`q-2`$ is $`m-5`$.

*Differences from the text.* In the text Theorem 1 follows from Lemma 2 and Proposition 3. In Lean the order is different: the two bounds of Theorem 1 are proved first, for the value $`q^{2^{k-1}-1}(q+2^k)`$ of the sum, and Proposition 3 is then derived from Theorem 1, Lemma 2 and the identity for the sum over the patterns. The proof of the two bounds follows Sections 2 and 3 with four differences: the claim in Section 2 is proved with arbitrary weights of the types, the classes in the upper bound are counted by a double count instead of the sum over patterns, the orders in the lower bound are built one letter of the words at a time, and for $`m=4`$ both bounds are proved instead of quoted; `lean/README.md` has the details.

The Lean proof was written by Claude and compiled twice by Claude. It was not reviewed. The folder `lean` has its own README, with the correspondence of the definitions and the versions of Lean and Mathlib.

## References

1. [*Common subtrees of caterpillars*](../common-subtrees-of-caterpillars/paper.md), AMR-2026-055 (2026).
2. V. Jandhyala, *Common quartets of several phylogenetic trees: h(3) = 14 and exponential bounds for h(k)*, doi:10.5281/zenodo.24406672 (2026).
3. [*Common subtrees of many trees: the dependence on the number of trees*](../common-subtrees-number-of-trees/paper.md), AMR-2026-053 (2026).
4. P. J. Humphries, *Combinatorial aspects of leaf-labelled trees*, PhD thesis, University of Canterbury (2008), doi:10.26021/1326.
5. S. Snir and R. Yuster, *Simultaneous separation in bounded degree trees*, arXiv:2602.23096v1 (2026).
6. N. Alon and W. Maass, *Meanders, Ramsey theory and lower bounds for branching programs*, 27th Annual Symposium on Foundations of Computer Science (1986), 410–417, doi:10.1109/SFCS.1986.31.
7. A. D. Kleinman, *Combinatorial phylogenetics of reconstruction algorithms*, PhD thesis, University of California, Berkeley (2012), <https://escholarship.org/uc/item/6cp9n3nj>; quoted from review reports, not read by us.

## Changes

- Version 6 (2026-12-25): the Lean file now also states Theorem 1 with $`\kappa_k(m)`$ defined by agreement as defined in the text, the equality of the restricted trees, and proves that this is the same number (`lean/`, Section 8); the notes on it in the status and in Section 8. The URL in reference 7 is now enclosed in angle brackets. The statements, the proofs in the text, the programs and the data are unchanged.
- Version 5 (2026-12-25): the Lean file now proves that an unrooted binary tree is determined by its quartets, and that agreement by quartets, which its statements use, is agreement as defined in the text (`lean/`, Section 8); the notes on it in the status and in Section 8. The statements, the proofs in the text, the programs and the data are unchanged.
- Version 4 (2026-12-25): the Lean file now also contains the two consequences stated after Theorem 1, the first one with an explicit constant, and the limit stated in [1] after its Corollary 4 (`lean/`, Section 8); the notes on it in the status and after Theorem 1. The statements, the proofs in the text, the programs and the data are unchanged.
- Version 3 (2026-12-25): the Lean file now also contains Proposition 3, Lemma 2 as an equation, and the results of [1] for $`\kappa_k(m)`$ derived from Theorem 1 (`lean/`, Section 8); the notes on it in the status and in the heading of Proposition 3. In Section 6 the two review reports on AMR-2026-062, which were not yet published at the time of version 2, are linked. The statements, the proofs in the text, the programs and the data are unchanged.
- Version 2 (2026-12-25): Lean proof of Theorem 1 and Lemma 2 (`lean/`, Section 8), and the notes on it in the status, the labels and the headings of Theorem 1 and Lemma 2. The bounds of Kleinman (2012) for $`k=2`$, from review reports, in the status and in Section 6, with reference 7. The statements, the proofs in the text, the programs and the data are unchanged.
- Version 1 (2026-12-24): first public version.
