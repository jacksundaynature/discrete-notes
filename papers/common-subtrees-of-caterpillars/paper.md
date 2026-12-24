# Common subtrees of caterpillars

2026-12-25 (version 6). Version 6 extends the Lean file of this note (`lean/`, Section 9): it now proves that an unrooted binary tree is determined by its quartets, so that agreement defined by quartets, which the Lean statements use, is agreement as defined in the text, and the Lean statements say what the text says. The statements and the proofs in the text are unchanged. Version 5 said that the limit of $`\log\log\kappa_k(m)-k`$ at the end of Section 1 is now also proved in the Lean file of [AMR-2026-060](../common-subtrees-of-caterpillars-exact/paper.md) (Section 9). Version 4 said which results of this note are also derived in the Lean file of [AMR-2026-060](../common-subtrees-of-caterpillars-exact/paper.md), from the exact value of $`\kappa_k(m)`$ (Section 9). Version 3 added to the comparison with earlier work bounds of Kleinman (2012) for two caterpillars, which we know only from review reports (Sections 1 and 7), and to the Lean file the recursion behind Corollary 4(b) (Section 9). Version 2 added a Lean proof of Lemma 5, Theorems 2 and 3 and Proposition 8 (`lean/`, Section 9), referred to [AMR-2026-060](../common-subtrees-of-caterpillars-exact/paper.md), which determines $`\kappa_k(m)`$ for all $`k\ge2`$, $`m\ge4`$ and answers questions 1 and 2 of Section 6, and compared the upper bounds with the one of Humphries for all $`k`$. The statements and the proofs in the text are those of version 1. The changes of versions 2 to 6 have not been reviewed.

> **Status.** AMR-2026-055. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed a draft with the same statements and proofs and found all of them proved (report [ANS-587](../../reviews/ANS-587-codex-kappa.md)). It also checked small cases with its own program; no proof uses them. Lemma 5, Theorems 2 and 3 and Proposition 8, which is the lower bound of Theorem 1, are also proved in Lean 4 (folder `lean`, see Section 9); the Lean file was not reviewed. The recursion behind Corollary 4(b) is proved there too, and since version 6 also that the definition of agreement by quartets used there is the one of the text. Theorems 1 to 3, Corollary 4 and the limit stated at the end of Section 1 are derived from the exact value of $`\kappa_k(m)`$ in the Lean file of [AMR-2026-060](../common-subtrees-of-caterpillars-exact/paper.md); the proof of the upper bound of Theorem 1 in Section 3 (Lemma 6 and Proposition 7, with Greene's theorem) is not formalized. The lower bound for two caterpillars and an upper bound close to it were known before (Humphries, 2008); according to a review report, an upper bound larger by only 1 is in the thesis of Kleinman (2012). **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed: Section 7 lists what was searched. What is said there about the theses of Humphries and of Kleinman is taken from the review reports; we have not read these theses ourselves.

## Abstract

Let $`\kappa_k(m)`$ be the least $`n`$ such that any $`k`$ caterpillars on the same $`n`$ labelled leaves have a common induced subtree with $`m`$ leaves. We show $`\kappa_2(m)=m^2-2m-2`$ for all $`m\ge4`$; the lower bound, the values for $`m=4,5`$ and upper bounds that differ from this by at most 4 for $`m\ge6`$ were known before (Humphries, 2008). *Added in version 3:* according to a review report, an upper bound that differs from the value by only 1 is in the thesis of Kleinman (2012), see Section 1. For $`k\ge2`$ and $`m\ge5`$ we show

```math
(m-3)^{2^{k-1}}\lt\kappa_k(m)\le 2^k(m-3)^{2^{k-1}}+1,
```

where the lower bound is known from [1]. So $`\log\kappa_k(m)=2^{k-1}\log(m-3)+O(k)`$, uniformly in $`m\ge5`$. We also give a slightly better lower bound, which for $`m=4`$ is the known bound $`\kappa_k(4)\ge2^k+2`$. *Added in version 2:* the exact value for all $`k\ge2`$ and $`m\ge4`$ is in [5].

**Labels.** *Proof*: a complete handwritten argument is given here. *Computation*: a finite check by the enclosed programs. *Literature*: quoted from the cited source. *Lean*: also proved in the file `lean/Caterpillars.lean`; *Lean in [5]*: derived in the Lean file of [5] from the exact value of $`\kappa_k(m)`$; see Section 9 for both.

## 1. Results

All logarithms are to base 2. A caterpillar with order $`x_1,\dots,x_n`$ is the unrooted binary tree in which $`x_px_q|x_rx_s`$ holds for $`p\lt q\lt r\lt s`$.

**Theorem 1 (proof; the lower bound also in Lean; Lean in [5]).** $`\kappa_2(m)=m^2-2m-2`$ for all $`m\ge4`$.

**Theorem 2 (proof; also in Lean).** $`\kappa_k(m)\le2^k(m-3)^{2^{k-1}}+1`$ for $`k\ge2`$ and $`m\ge5`$.

**Theorem 3 (proof; also in Lean).** For $`k\ge2`$ and $`m\ge4`$ let $`N_2=(m-3)(m+1)`$ and $`N_{j+1}=(m-3)N_j+2`$. Then $`\kappa_k(m)\gt N_{2^{k-1}}`$. For $`m=4`$ this is $`\kappa_k(4)\ge2^k+2`$, and for $`m=5`$ it is $`\kappa_k(5)\ge14\cdot2^{2^{k-1}-2}-1`$.

**Corollary 4 (proof; the recursion behind (b) also in Lean; Lean in [5]).** (a) $`2^{k-1}\log(m-3)\lt\log\kappa_k(m)\le2^{k-1}\log(m-3)+k+1`$ for $`k\ge2`$, $`m\ge5`$.

(b) $`\kappa_k(m)\le\big((m-3)(m+1)\big)^{2^{k-2}}+1`$ for $`k\ge2`$, $`m\ge4`$.

Bound (b) is better than Theorem 2 when $`m`$ is large compared with $`k`$, and Theorem 2 when $`k`$ is large. For example $`55\le\kappa_3(5)\le129`$ (Theorem 2) and $`198\le\kappa_3(6)\le442`$ (from (b)).

*Added in version 2:* [5] shows $`\kappa_k(m)=(m-3)^{2^{k-1}-1}(m-3+2^k)+1`$ for all $`k\ge2`$, $`m\ge4`$. For $`m\ge5`$ this implies the bounds of Theorems 1 to 3 and Corollary 4; for example $`\kappa_3(5)=81`$ and $`\kappa_3(6)=298`$. (It uses Lemma 5 above, and for $`m=4`$ the lower bound is that of Theorem 3.)

For comparison (*literature*, see Section 7): $`\kappa_k(m)\le(m-1)^{2^{k-1}}+1`$, $`\kappa_2(m)\gt m^2-2m-3`$, $`\kappa_2(m)\le m^2-m-7`$ for $`m\ge5`$ and $`\kappa_2(5)=13`$ are due to Humphries [2]. Compared with these results the new part for two caterpillars is the exact upper bound for $`m\ge6`$.

*Added in version 3:* according to two review reports by OpenAI Codex on a later note, [AMR-2026-062](../common-subtrees-caterpillars-and-a-tree/paper.md) ([ANS-616](../../reviews/ANS-616-codex-onecat-pell.md) and [ANS-622](../../reviews/ANS-622-codex-onecat-v3.md), 24 December 2026), Theorem 4.1.8 in the thesis of Kleinman [6] (2012) states $`m^2-2m-2\le f_C(m)\le m^2-2m-1`$, where $`f_C`$, by the definition quoted in the second report, is $`\kappa_2`$; see Section 7. We have not been able to read this thesis. So $`\kappa_2(m)`$ was known up to 1 in 2012, and compared with [2] and [6] the new part of Theorem 1 is only that the upper bound is lowered by this last 1 for $`m\ge6`$, which determines the value.

*Added in version 2:* the first of the bounds of Humphries above holds for all $`k\ge2`$, $`m\ge4`$. Bound (b) is smaller for all these $`k`$ and $`m`$, because $`(m-3)(m+1)=(m-1)^2-4`$. The bound of Theorem 2 is smaller if and only if $`2^k\lt\big((m-1)/(m-3)\big)^{2^{k-1}}`$; this is the case for every fixed $`m\ge5`$ if $`k`$ is large, for $`m=5`$ from $`k=3`$ on, but not for fixed $`k`$ and large $`m`$. Let $`M_k(m)`$ be the corresponding number for arbitrary binary trees. Then $`M_k(m)\ge\kappa_k(m)`$. In [1] it is shown that $`\log\log M_k(m)=k+O_m(\log k)`$ for fixed $`m\ge5`$, and it is asked how large $`\log\log M_k(m)-k`$ is. By (a), $`\log\log\kappa_k(m)-k`$ converges to $`-1+\log\log(m-3)`$ as $`k\to\infty`$, for every fixed $`m\ge5`$ (*Lean in [5]*).

## 2. Configurations

Let $`k`$ caterpillars be given by linear orders $`\pi_1,\dots,\pi_k`$ of the same $`n`$ points. For a sign vector $`\varepsilon\in\lbrace1,-1\rbrace^{k-1}`$ write $`x\lt_\varepsilon y`$ if $`x`$ is before $`y`$ in $`\pi_k`$, and for each $`i\lt k`$ the point $`x`$ is before $`y`$ in $`\pi_i`$ if $`\varepsilon_i=1`$ and after $`y`$ if $`\varepsilon_i=-1`$. This is an intersection of linear orders, so it is a partial order. For any two points $`x\ne y`$ there is exactly one $`\varepsilon`$ with $`x\lt_\varepsilon y`$ or $`y\lt_\varepsilon x`$; we call it the type of the pair.

For $`m\ge4`$ an *$`m`$-configuration* of type $`\varepsilon`$ is a set of $`m`$ points divided into groups $`K_1,\dots,K_{m-2}`$, where $`K_1`$ and $`K_{m-2}`$ have two points and the others one, such that $`x\lt_\varepsilon y`$ whenever $`x\in K_i`$, $`y\in K_j`$, $`i\lt j`$. Nothing is required of the pairs inside $`K_1`$ and $`K_{m-2}`$.

**Lemma 5 (proof; also in Lean).** The $`k`$ caterpillars agree on a set $`S`$ of $`m\ge4`$ points if and only if $`S`$ is an $`m`$-configuration.

*Proof.* Two orders of $`S`$ give the same caterpillar if and only if they are equal up to reversal and exchanges of the first two and of the last two elements. (For $`m\ge5`$ the two cherries and the path between them determine the order up to these changes; for $`m=4`$ the tree is $`ab|ce`$, and it says that $`a,b`$ are both before or both after $`c,e`$.) So the caterpillars agree on $`S`$ if and only if there are groups as above such that in each $`\pi_i`$ the groups appear in the order $`K_1,\dots,K_{m-2}`$ or in the reverse order. Number the groups by their order in $`\pi_k`$. ∎

If a chain $`c_1\lt_\varepsilon\dots\lt_\varepsilon c_r`$ is given, we get a configuration with $`r`$ points for $`r\ge4`$, and with $`r+1`$ or $`r+2`$ points if there are further points that can be added to the first or last group.

## 3. Two caterpillars: the upper bound

Let $`k=2`$. The points are $`(x,y)`$, where $`x`$ is the position in $`\pi_2`$ and $`y`$ the position in $`\pi_1`$. We call the two types increasing and decreasing. Put $`t=m-1\ge3`$ and suppose that there is no $`(t+1)`$-configuration. In particular every monotone chain has at most $`t`$ points. We write $`p\lt q`$ if $`p`$ is to the left of and below $`q`$.

**Lemma 6 (proof).** There are no $`t-1`$ pairwise disjoint increasing chains of which $`t-2`$ have $`t`$ points and one has $`t-1`$ points.

*Proof.* Suppose there are. Let $`c^1,\dots,c^{t-2}`$ be the chains with $`t`$ points and put $`e_j=c^j_1`$, $`g_j=c^j_2`$. Let $`b_1\lt\dots\lt b_{t-1}`$ be the remaining chain.

(i) *$`e_j`$ is the only point $`\lt g_j`$.* If $`p\ne e_j`$ and $`p\lt g_j`$, then $`\lbrace p,e_j\rbrace,c^j_2,\dots,c^j_{t-2},\lbrace c^j_{t-1},c^j_t\rbrace`$ is a $`(t+1)`$-configuration (for $`t=3`$ the groups are $`\lbrace p,e_j\rbrace,\lbrace c^j_2,c^j_3\rbrace`$).

(ii) *If $`i\ne j`$, each of $`e_i,g_i`$ is incomparable to each of $`e_j,g_j`$, and all four pairs have the same direction.* If $`e_i\lt e_j`$, then $`e_i\lt g_j`$, against (i). If $`e_i\lt g_j`$, this contradicts (i) directly. If $`g_i\lt g_j`$, then $`e_i\lt g_j`$, and if $`g_i\lt e_j`$ then $`e_i\lt e_j`$. So there are no comparable pairs. Let $`e_i`$ be to the left of and above $`e_j`$. If $`g_i`$ were to the right of and below $`e_j`$, then $`g_i`$ would be below $`e_i`$, but $`g_i\gt e_i`$. If $`g_j`$ were to the left of and above $`e_i`$, then $`g_j`$ would be to the left of $`e_j`$, but $`g_j\gt e_j`$. So $`g_i`$ is to the left of and above $`e_j`$, and $`e_i`$ to the left of and above $`g_j`$. Then $`g_i`$ is to the left of $`e_j`$, hence of $`g_j`$, and as they are incomparable, it is above $`g_j`$.

We number the chains so that $`e_1,\dots,e_{t-2}`$ goes from the upper left to the lower right. By (ii) the sets $`\lbrace e_j,g_j\rbrace`$ are then in this order as well.

(iii) *There is a point $`e\in\lbrace e_1,\dots,e_{t-2}\rbrace`$ with $`e\lt b_2`$.* Suppose not. Then no $`e_j`$ is below $`b_1`$. For $`b\in\lbrace b_1,b_2\rbrace`$: $`b\lt g_j`$ is impossible by (i), as $`b\ne e_j`$, and so is $`b\lt e_j`$; and $`b\gt g_j`$ would give $`b\gt e_j`$. So $`b_1`$ and $`b_2`$ are incomparable to all $`e_j`$ and $`g_j`$. Consider the position of $`b_1`$ in the decreasing sequence $`e_1,\dots,e_{t-2}`$. If $`b_1`$ is between $`e_i`$ and $`e_{i+1}`$ (this needs $`t\ge4`$), it is, by the argument in (ii), also between the sets $`\lbrace e_i,g_i\rbrace`$ and $`\lbrace e_{i+1},g_{i+1}\rbrace`$: if $`g_i`$ were to the right of and below $`b_1`$, it would be below $`e_i`$; if $`g_{i+1}`$ were to the left of and above $`b_1`$, it would be to the left of $`e_{i+1}`$. Then

```math
\lbrace e_1,g_1\rbrace,\ e_2,\ \dots,\ b_1,\ \dots,\ e_{t-3},\ \lbrace e_{t-2},g_{t-2}\rbrace
```

is a decreasing configuration with $`(t-2)+2+1=t+1`$ points, a contradiction. So $`b_1`$ is at an end, say to the left of and above $`e_1`$; the other case is symmetric (reflection in the diagonal). As $`b_2\gt b_1`$ is above $`b_1`$, it is above $`e_1`$, so it is to the left of $`e_1`$, because it is incomparable to $`e_1`$. As $`g_j`$ is to the right of $`e_j`$, the points $`b_1,b_2`$ are to the left of all $`e_j,g_j`$, and so also above them. Now $`\lbrace b_1,b_2\rbrace,e_1,\dots,e_{t-3},\lbrace e_{t-2},g_{t-2}\rbrace`$ is a decreasing configuration with $`2+(t-2)+1=t+1`$ points, a contradiction.

(iv) By (iii), applied also after a rotation by 180 degrees, there are $`e=c^i_1\lt b_2`$ and $`v=c^l_t\gt b_{t-2}`$. If $`t\ge4`$, then $`\lbrace e,b_1\rbrace,b_2,\dots,b_{t-2},\lbrace b_{t-1},v\rbrace`$ is an increasing configuration with $`t+1`$ points. If $`t=3`$, then $`i=l=1`$, $`e\lt b_2`$, $`v\gt b_1`$ and $`e\lt v`$, so $`\lbrace e,b_1\rbrace,\lbrace b_2,v\rbrace`$ is one with 4 points. This is a contradiction. ∎

**Proposition 7 (proof).** If there is no $`(t+1)`$-configuration, $`t\ge3`$, then $`n\le t^2-4`$.

*Proof.* Let $`\lambda`$ be the shape of the permutation under the Robinson–Schensted correspondence, with rows $`\lambda_1\ge\lambda_2\ge\dots`$. By Greene's theorem [3], $`\lambda_1+\dots+\lambda_j`$ is the largest number of points in a union of $`j`$ increasing chains, and the column lengths have the same property for decreasing chains. So $`\lambda`$ has at most $`t`$ rows and at most $`t`$ columns.

If $`\lambda_1+\dots+\lambda_{t-1}\ge t(t-1)-1`$, there are $`t-1`$ disjoint increasing chains with at least $`t(t-1)-1`$ points together. Each has at most $`t`$ points, so at least $`t-2`$ of them have $`t`$ points and the last one at least $`t-1`$. After removing one point if necessary, this contradicts Lemma 6. So $`\lambda_1+\dots+\lambda_{t-1}\le t(t-1)-2`$. By symmetry (reflection) the same holds for the columns. In particular there are at most $`t-2`$ columns with $`t`$ points, that is, $`\lambda_t\le t-2`$. Together $`n\le t(t-1)-2+t-2=t^2-4`$. ∎

With Lemma 5 this gives $`\kappa_2(m)\le(m-1)^2-4+1=m^2-2m-2`$.

## 4. Two caterpillars: the lower bound

Let $`t\ge3`$ and let $`G`$ be the set of pairs $`(a,b)\in\lbrace1,\dots,t\rbrace^2`$ without the four corners. It has $`t^2-4`$ elements. Let $`\pi_2`$ order $`G`$ by $`a+b`$, and $`\pi_1`$ by $`a-b`$. In both cases elements with the same value are ordered by $`a`$, except that among them the elements with $`a=1`$ and $`a=2`$, if both are present, are exchanged, and so are those with $`a=t-1`$ and $`a=t`$. (In such a line the values of $`a`$ are consecutive, so an exchange concerns neighbours and changes only the order of these two. For $`t=3`$ no line contains elements with $`a=1,2,3`$, because of the missing corners.)

Let $`(a,b)\ne(a',b')`$ and $`\Delta a=a'-a`$, $`\Delta b=b'-b`$. If $`|\Delta a|\gt|\Delta b|`$, the pair is increasing, and if $`|\Delta a|\lt|\Delta b|`$, it is decreasing. If $`|\Delta a|=|\Delta b|`$, the elements are tied in one of the two orders, and the pair is increasing, unless $`\lbrace a,a'\rbrace`$ is $`\lbrace1,2\rbrace`$ or $`\lbrace t-1,t\rbrace`$; then it is decreasing. In an increasing pair the later element of $`\pi_2`$ has the larger $`a`$, and in a decreasing pair it has the larger $`b`$. (For a decreasing pair with $`|\Delta a|=|\Delta b|`$: if $`\Delta a=\Delta b`$, the larger $`b`$ has the larger $`a+b`$; if $`\Delta a=-\Delta b`$, the elements are tied in $`\pi_2`$ and exchanged, so the one with the smaller $`a`$ is later.)

**Proposition 8 (proof; also in Lean).** $`\pi_1,\pi_2`$ have no $`(t+1)`$-configuration.

*Proof.* *Increasing type.* Let $`K_1,\dots,K_{t-1}`$ be the groups. The values of $`a`$ increase strictly from group to group. There are $`t-1`$ groups and $`t`$ values, so at most one of $`K_1`$, $`K_{t-1}`$ has two different values of $`a`$. The definition is symmetric under $`a\mapsto t+1-a`$, which exchanges the two orders up to reversal and keeps the types of pairs. So we may assume that $`K_1=\lbrace(\alpha,b),(\alpha,b')\rbrace`$ with $`b\ne b'`$.

If $`\alpha=1`$ and some element $`(2,b'')`$ is in $`K_2`$, the pairs $`(1,b),(2,b'')`$ and $`(1,b'),(2,b'')`$ are increasing. For $`|\Delta a|=1`$ and the rows 1 and 2 this requires $`\Delta b=0`$, so $`b=b''=b'`$, a contradiction. In the remaining cases ($`\alpha\ge2`$, or $`\alpha=1`$ and all elements of $`K_2`$ have $`a\ge3`$) the $`t-2`$ groups $`K_2,\dots,K_{t-1}`$ have their values of $`a`$ in $`\lbrace3,\dots,t\rbrace`$. So all elements of $`K_i`$ have $`a=i+1`$ for $`2\le i\le t-1`$. Then $`K_{t-1}`$ has two elements with $`a=t`$. This is impossible for $`t=3`$, because row 3 has only one element. For $`t\ge4`$ the group $`K_{t-2}`$ consists of an element with $`a=t-1`$, and we get the same contradiction in the rows $`t-1`$ and $`t`$.

*Decreasing type.* Now $`b`$ increases strictly from group to group, and the definition is symmetric under $`b\mapsto t+1-b`$. As before we may assume $`K_1=\lbrace(a,\beta),(a',\beta)\rbrace`$ with $`a\ne a'`$. Suppose first $`\beta=1`$ and $`(c,2)\in K_2`$. Then $`2\le a,a'\le t-1`$. A decreasing pair $`(a,1),(c,2)`$ has $`a=c`$, or $`|a-c|=1`$ and $`\lbrace a,c\rbrace`$ is $`\lbrace1,2\rbrace`$ or $`\lbrace t-1,t\rbrace`$. So if $`2\le c\le t-1`$, then $`a=c`$ and in the same way $`a'=c`$; if $`c=1`$, then $`a=a'=2`$; if $`c=t`$, then $`a=a'=t-1`$. This is a contradiction. In the remaining cases $`K_{t-1}`$ has two elements with $`b=t`$, which is impossible for $`t=3`$, and for $`t\ge4`$ the element of $`K_{t-2}`$ has $`b=t-1`$, which gives the same contradiction by symmetry. ∎

So $`\kappa_2(m)\gt(m-1)^2-4`$, and Theorem 1 is proved. ∎

## 5. Several caterpillars

*Proof of Theorem 2.* Let $`m\ge5`$ and suppose that $`\pi_1,\dots,\pi_k`$ have no $`m`$-configuration. For a type $`\varepsilon`$ and a point $`x`$ let $`A_\varepsilon(x)`$ be the largest $`r\ge3`$ for which there are points

```math
\lbrace u,u'\rbrace\lt_\varepsilon c_3\lt_\varepsilon c_4\lt_\varepsilon\dots\lt_\varepsilon c_r=x,
```

where $`u\ne u'`$ and both are $`\lt_\varepsilon c_3`$; if there are none, put $`A_\varepsilon(x)=1`$. So $`A_\varepsilon(x)=1`$ if and only if at most one point is $`\lt_\varepsilon x`$. We have:

1. If $`x\lt_\varepsilon y`$ and $`A_\varepsilon(x)\ge3`$, then $`A_\varepsilon(y)\ge A_\varepsilon(x)+1`$.
2. $`A_\varepsilon(x)\le m-1`$, because $`r\ge m`$ would give an $`m`$-configuration.
3. If $`A_\varepsilon(x)=m-2`$, then $`x\lt_\varepsilon y`$ for at most one $`y`$. Otherwise $`\lbrace u,u'\rbrace,c_3,\dots,c_{m-2}=x,\lbrace y,y'\rbrace`$ is an $`m`$-configuration.

Identify the values $`m-2`$ and $`m-1`$. Then $`A_\varepsilon`$ has at most $`m-3`$ values, namely $`1`$, the numbers $`3,\dots,m-3`$, and $`\lbrace m-2,m-1\rbrace`$. Divide the points into classes by the vector of these values for all $`2^{k-1}`$ types. There are at most $`(m-3)^{2^{k-1}}`$ classes.

Let $`C`$ be a class with $`s`$ points. We count the pairs in $`C`$ of type $`\varepsilon`$. By 1, if $`x\lt_\varepsilon y`$ in $`C`$, then either both have the value 1, or one has $`m-2`$ and the other $`m-1`$. If the common value of $`C`$ for $`\varepsilon`$ is 1, every $`y\in C`$ has at most one $`x\in C`$ with $`x\lt_\varepsilon y`$, and a minimal element has none; so there are at most $`s-1`$ pairs. If the common value is $`\lbrace m-2,m-1\rbrace`$, then $`A_\varepsilon(x)=m-2`$ for the smaller element $`x`$ of each pair, so by 3 each $`x`$ is the smaller element of at most one pair, and a maximal element of none; again there are at most $`s-1`$ pairs. Otherwise there are none. Every pair in $`C`$ has one of the $`2^{k-1}`$ types, so $`\binom s2\le2^{k-1}(s-1)`$ and $`s\le2^k`$. Together $`n\le2^k(m-3)^{2^{k-1}}`$. ∎

*Proof of Theorem 3.* Put $`n_2=(m-3)(m+1)=(m-1)^2-4`$. Take the two orders of Section 4 with $`t=m-1`$ as $`\pi_1`$ and $`\pi_k`$, and put $`\pi_i=\pi_k`$ for $`1\lt i\lt k`$. Then there is no $`m`$-configuration, and only two types occur, $`(1,1,\dots,1)`$ and $`(-1,1,\dots,1)`$. Now we add the other $`2^{k-1}-2`$ types one after another. Suppose we have orders $`\pi_1,\dots,\pi_k`$ on a set $`P`$ without an $`m`$-configuration, and no pair of type $`\varepsilon`$. Take blocks $`B_1,\dots,B_{m-1}`$, where $`B_1`$ and $`B_{m-1}`$ are single points and the other $`m-3`$ are copies of $`P`$. In the new order $`\pi_i`$ the blocks appear in the order $`B_1,\dots,B_{m-1}`$ if $`i=k`$ or $`\varepsilon_i=1`$, and in the reverse order otherwise; inside a block the order is the old $`\pi_i`$. So pairs in different blocks have type $`\varepsilon`$, and pairs in the same block have other types. The number of points is $`(m-3)|P|+2`$.

Suppose there is an $`m`$-configuration of type $`\delta`$. If $`\delta\ne\varepsilon`$, points in different groups are in the same block. As there are at least two groups, all points are in the same block, which is impossible. If $`\delta=\varepsilon`$, points in different groups are in different blocks, and the numbers of the blocks increase from group to group. The two points of $`K_1`$ are in different blocks, or in the same block, which is then not $`B_1`$. So the largest block number in $`K_1`$ is at least 2. In the same way the smallest block number in $`K_{m-2}`$ is at most $`m-2`$. The $`m-4`$ groups between them need $`m-4`$ different block numbers from $`3`$ to $`m-3`$, but there are only $`m-5`$ of these (for $`m=4`$: the block number 2 would have to be less than 2). This is a contradiction. ∎

For $`m=4`$ we get $`N_{2^{k-1}}=5+2(2^{k-1}-2)=2^k+1`$, and for $`m=5`$, as $`N_{j+1}+2=2(N_j+2)`$, $`N_{2^{k-1}}=14\cdot2^{2^{k-1}-2}-2`$.

*Proof of Corollary 4.* (a) The lower bound follows from Theorem 3, because $`N_{2^{k-1}}\ge(m-3)^{2^{k-1}-1}(m+1)`$; it is also [1, Theorem 1]. The upper bound follows from Theorem 2 and $`x+1\le2x`$. (b) Let $`f_k`$ be the largest number of points without an $`m`$-configuration for $`k`$ orders. By the theorem of Erdős and Szekeres, among more than $`f_k^2`$ points there are $`f_k+1`$ on which $`\pi_{k+1}`$ is equal or reverse to $`\pi_k`$; on these, $`\pi_1,\dots,\pi_k`$ have an $`m`$-configuration, and it is one for all $`k+1`$ orders. So $`f_{k+1}\le f_k^2`$, and $`f_2=(m-3)(m+1)`$ by Theorem 1. ∎

## 6. What remains open here, and computation

1. The factor between Theorems 2 and 3. For fixed $`m\ge5`$, is $`\kappa_k(m)/(m-3)^{2^{k-1}}`$ bounded as $`k\to\infty`$? *Answered in version 2:* no; the quotient is $`1+2^k/(m-3)+(m-3)^{-2^{k-1}}`$ [5].
2. For fixed $`k\ge3`$ and $`m\to\infty`$, the second term. With $`K=2^{k-1}`$, the difference $`m^K-\kappa_k(m)`$ is between $`(K+o(1))m^{K-1}`$ and $`(3K-4+o(1))m^{K-1}`$, by Corollary 4(b) and Theorem 3. For $`k=2`$ the two coefficients are equal. *Answered in version 2:* $`m^K-\kappa_k(m)=(K+o(1))m^{K-1}`$ [5].
3. Whether $`\log\log M_k(m)-k`$ is bounded for arbitrary binary trees and fixed $`m\ge5`$ [1].

*Computation.* `programs/check_kappa.py` and `programs/check_kappa_k.py` (Python 3, integers only) check small cases, and `programs/compare_quartets.py` compares two examples (Section 7); the outputs are in `data/`. They are not part of any proof.

* The function that computes the largest configuration for $`k=2`$ agrees with the definition by quartets for 300 random permutations of 4 to 8 points; a second program for general $`k`$ agrees with it for 300 random permutations of 4 to 39 points.
* Proposition 7: all 720 permutations of 6 points have a 4-configuration ($`t=3`$); there is one of 5 points without. For $`t=4,5,6,7`$ we took random permutations of $`t^2-3`$ points for each of the three possible shapes in the square, 4500, 1200, 360 and 120 in all; each has a $`(t+1)`$-configuration.
* Lemma 6: random permutations of shape $`(t^{t-2},t-1)`$ for $`3\le t\le7`$, 3990 in all; each has a $`(t+1)`$-configuration. Control: with last row $`t-2`$ there are permutations without one, for $`t=3`$ and $`t=4`$.
* Proposition 8, for $`3\le t\le14`$: the largest configuration has exactly $`t`$ points. Control: without the exchanges of the rows 1, 2 and $`t-1,t`$ there are configurations with $`t+2`$ points for $`4\le t\le14`$.
* Theorem 3, for $`k=2`$, $`m=4,5,6`$; $`k=3`$, $`m=4,5,6,7`$; $`k=4`$, $`m=4,5`$, up to 894 points: the largest configuration has exactly $`m-1`$ points.
* The classes in the proof of Theorem 2, for these examples with $`m\ge5`$ and for 400 random tuples with $`k=2,3,4`$: never more than $`2^k`$ points; the largest numbers found were 3, 5 and 9 for $`k=2,3,4`$.

The reviewer did not run these programs, but checked all permutations of 5 and 6 points, random permutations with the shapes above for $`3\le t\le7`$, the grids for $`3\le t\le14`$ and the nine examples of Theorem 3 with a separate program, and found no exception.


## 7. Earlier work and searches

*The thesis of Humphries [2] (2008), Chapter 7.* We have not read it; automatic retrieval was refused to us. The following is taken from two review reports by OpenAI Codex, [ANS-581](../../reviews/ANS-581-codex-multik.md) (on [1]) and [ANS-587](../../reviews/ANS-587-codex-kappa.md) (on this note). The reviewer read extracted text of the thesis.

* *Any $`k`$.* Corollary 7.2.10: $`\kappa_k(m)\le g^{k-1}(m)`$ with $`g(x)=x^2-2x+2`$, which is $`(m-1)^{2^{k-1}}+1`$. (*Version 2:* the later report [ANS-599](../../reviews/ANS-599-codex-kappa-k.md), on [5], confirms this for $`k\ge2`$, $`m\ge4`$ and found no exact value for $`k\ge3`$, $`m\ge5`$ in the chapter. See Section 1 for the comparison.)
* *Two caterpillars, lower bound.* Theorem 7.3.5: $`\kappa_2(m)\gt m^2-2m-3`$. This is the lower bound of Theorem 1.
* *Two caterpillars, upper bounds.* Theorem 7.3.6: $`\kappa_2(5)=13`$. Lemma 7.3.7: $`\kappa_2(m)\le m^2-m-7`$ for $`m\ge5`$. Table 7.1 leaves the intervals $`[22,23]`$, $`[33,35]`$, $`[46,49]`$ for $`m=6,7,8`$, and $`[m^2-2m-2,\ m^2-2m+2]`$ for $`m\ge9`$. By Theorem 1 the lower end is the value in each case.
* *The value for general $`m`$.* The reviewer found neither the equality of Theorem 1 nor a matching upper bound in the thesis. Section 7.3 of the thesis informally expects a value below $`m^2-2m+1`$, but does not conjecture this equality.
* *The examples.* Those of Section 4 are not the ones of the thesis in general: for $`m=5`$ both are pairs of caterpillars on 12 leaves without a common subtree on 5 leaves, but the grid has 143 common quartets and the example in the proof of Theorem 7.3.6 has 243. (Counted by the reviewer, and again by `programs/compare_quartets.py`, with the example as quoted in the report.)
* Lemma 7.3.3 describes the patterns of orders in Lemma 5.

*The thesis of Kleinman [6] (2012), Chapter 4, added in version 3.* We have not read it; we could not retrieve its text. The following is taken from two review reports by OpenAI Codex on a later note, [AMR-2026-062](../common-subtrees-caterpillars-and-a-tree/paper.md) ([ANS-616](../../reviews/ANS-616-codex-onecat-pell.md) and [ANS-622](../../reviews/ANS-622-codex-onecat-v3.md), 24 December 2026). The second one quotes from page 54: "Define $`f_C(n)`$ to be the smallest number such that if $`|X|\ge f_C(n)`$ and $`T_1,T_2`$ are caterpillar $`X`$-trees, then $`\mathrm{MAST}(T_1,T_2)\ge n`$." The trees are unrooted and binary, so by this definition $`f_C=\kappa_2`$. Theorem 4.1.8 on the same page states $`n^2-2n-2\le f_C(n)\le n^2-2n-1`$, without a range for $`n`$; for $`n=3`$ the upper bound is false, as $`f_C(3)=3`$, and we use it for $`n\ge4`$. The reviewer found no exact formula for general $`n`$ in Sections 4.1 and 4.3 of the thesis. See Section 1 for the comparison.

*The case $`m=4`$.* $`M_k(4)\ge2^k+2`$ is known (*literature*: [4, Theorem 1.2], where it is credited to Snir and Yuster, with caterpillars).

*Searches on 24 December 2026 (JST).* DataCite: caterpillars with permutations and subtrees; Erdős–Szekeres with several or simultaneous orders, with nearly monotone sequences, and in titles; layered or monotone patterns with longest or largest; agreement or common subtrees with caterpillars; and the searches listed in [1]. We read the titles and the abstracts of the candidates. In these places we found neither the value of $`\kappa_2(m)`$ for general $`m`$ nor an upper bound as in Theorem 2. The searches of the reviewer concerned the thesis and Greene's theorem. None of this shows that there is no earlier result. Novelty is not claimed.

## 8. Review

A second AI system (OpenAI Codex) reviewed Draft 1 of this note (report [ANS-587](../../reviews/ANS-587-codex-kappa.md), 24 December 2026).

* *Found proved:* Theorems 1 to 3, Lemmas 5 and 6, Propositions 7 and 8 and Corollary 4. No mathematical change was asked for.
* *Corrected after the report:* the comparison with [2], where Lemma 7.3.7 and Table 7.1 were missing.
* *Computation:* the reviewer checked small cases with a separate program (Section 6) and did not run ours.
* *Open point of the report:* priority is neither established nor excluded.

After the report we changed the status, one sentence of the abstract, the comparison in Section 1, a remark in part (iii) of the proof of Lemma 6 ("this needs $`t\ge4`$", as the report suggests), the description of the programs in Section 6, Section 7 and this section, and added `programs/compare_quartets.py`. The statements and proofs are otherwise unchanged. These changes have not been reviewed.

Versions 2 to 6 (see the list of changes at the end) have not been reviewed. The results quoted from [5] were found proved in a separate report on that note, [ANS-599](../../reviews/ANS-599-codex-kappa-k.md).

## 9. The Lean proof (versions 2 to 6)

The file `lean/Caterpillars.lean` contains proofs in Lean 4 with Mathlib, without `sorry` and with the standard axioms only, of

* Lemma 5 (`lemma5`),
* Theorem 2 (`kappa_upper`),
* Proposition 8, the lower bound of Theorem 1 (`prop8`),
* Theorem 3 (`theorem3`),
* the recursion $`f_{k+1}\le f_k^2`$ in the proof of Corollary 4(b) (`forces_sq`), with the theorem of Erdős and Szekeres (`erdos_szekeres`), and its iteration: if $`\kappa_2(m)\le B+1`$, then $`\kappa_k(m)\le B^{2^{k-2}}+1`$ for $`k\ge2`$, $`m\ge4`$ (`forces_pow`); new in version 3.

Lemma 6, Proposition 7 and with them the upper bound of Theorem 1 (which uses Greene's theorem), and Corollary 4(a) are not formalized in this file. Corollary 4(b) is proved in it only up to its input $`\kappa_2(m)\le(m-3)(m+1)+1`$, the upper bound of Theorem 1.

The Lean file of [5] proves the value of $`\kappa_k(m)`$ for all $`k\ge2`$, $`m\ge4`$ in another way. That file also contains the following results of this note, for the number $`\kappa_k(m)`$, which is defined there as an infimum:

* Theorem 1 (`kappa2_eq`), Theorem 2 (`kappa_upper_bound`) and Theorem 3 (`kappa_gt_N`);
* Corollary 4(a), with logarithms to base 2 as in Section 1 (`cor4a`), and Corollary 4(b) (`cor4b`);
* new in version 5 (and in version 4 of [5]): for every fixed $`m\ge5`$, $`\log\log\kappa_k(m)-k`$ converges to $`-1+\log\log(m-3)`$ as $`k\to\infty`$, with logarithms to base 2 (`loglog_limit`). As in Section 1, it is derived from Corollary 4(a).

The theorems and the corollary are derived there from the exact value by arithmetic, Theorem 3 with the construction of Section 5. This is not a formalization of the proofs in Section 3: Lemma 6, Proposition 7 and Greene's theorem are not in Lean. The two files are separate; from version 3 to version 5 the file of this note was unchanged, and version 6 only adds to it the part on quartets and restricted trees described below.

The file of this note also contains Theorem 1 of [1], which follows from Theorem 3 (`amr053_theorem1`).

*The form of the statements.* The number $`\kappa_k(m)`$ is not defined in the file of this note. Upper bounds say that any $`k`$ caterpillars on more than a given number of points agree on some $`m`$ points, and lower bounds that there are $`k`$ caterpillars on a given number of points that agree on no $`m`$ points. Caterpillars are given by their orders, and in the proofs "agree on $`S`$" means that all quartets of points of $`S`$ are the same. This is the equality of the restricted trees, by `agree_iff_ueq` (version 6, see below); up to version 5 this was taken from the standard fact that a binary tree is determined by its quartets, which is now proved as well.

*Quartets and restricted trees (version 6).* Version 6 adds to the file a proof that an unrooted binary tree is determined by its quartets (`Trees.qt_determ`, both directions in `Trees.ueq_iff_qt`); this part is taken from the Lean proof for [AMR-2026-062](../common-subtrees-caterpillars-and-a-tree/paper.md). Being the same unrooted tree with the leaf names kept is written `UEq`: it is generated by exchanging children anywhere in the tree (`Iso`) and by moving the root to a neighbouring edge, `node (node X Y) Z ~ node X (node Y Z)`; the second step is used only at the root of the whole tree, never inside a subtree. The tree that the caterpillar with order $`\pi_i`$ induces on $`S`$ is the caterpillar on $`S`$ in the order of $`\pi_i`$; the file builds it directly (`catS`, on the positions $`\pi_i(x)`$, $`x\in S`$, where the leaf $`\pi_i(x)`$ stands for the point $`x`$). With it, agreement as defined in the text is stated as it stands: all quartets of points of $`S`$ are the same in all caterpillars if and only if, for all $`i`$ and $`j`$, the caterpillars with orders $`\pi_i`$ and $`\pi_j`$ induce the same unrooted tree on $`S`$, with the leaves named by the points (`Caterpillars.agree_iff_ueq`). So the theorems of the file, which are stated with quartets, are those of the text, and they no longer rest on an unproved fact. The other theorems of the file and their proofs are unchanged.

That `UEq` is the right notion is seen in two steps. *It is not too coarse:* each generating step gives the same unrooted tree with the same leaf names (exchanging children is an isomorphism, and the second step only moves the root to another edge), so `UEq` identifies only trees that are the same unrooted tree; in particular they have the same quartets (`ueq_qt`). *It is not too fine:* two trees that are the same unrooted tree with the same leaf names have the same quartets, since a quartet $`ab|cd`$ is a property of the unrooted tree, and by `qt_determ` they are related by `UEq`. Directly, moving the root along any path of edges is a sequence of the two steps (`reroot`). The proof of `qt_determ` moves the root of both trees next to a leaf $`c`$; then the quartets $`ab|dc`$ are the rooted triples $`ab|d`$, and rooted binary trees with the same rooted triples are isomorphic (`determ`, the same proof as in the Lean files of AMR-2026-045 and AMR-2026-062).

*Differences from the text.* Lemma 5 is proved directly with quartets, and the proof of Proposition 8 uses another case distinction instead of the symmetry. The proofs of Theorems 2 and 3 and of the recursion follow Section 5.

The Lean proof was written by Claude and compiled twice by Claude. It was not reviewed. The folder `lean` has its own README, with the correspondence of the definitions and the versions of Lean and Mathlib.

## References

1. [*Common subtrees of many trees: the dependence on the number of trees*](../common-subtrees-number-of-trees/paper.md), AMR-2026-053 (2026).
2. P. J. Humphries, *Combinatorial aspects of leaf-labelled trees*, PhD thesis, University of Canterbury (2008), doi:10.26021/1326.
3. C. Greene, *An extension of Schensted's theorem*, Adv. Math. 14 (1974), 254–265.
4. V. Jandhyala, *Common quartets of several phylogenetic trees: h(3) = 14 and exponential bounds for h(k)*, doi:10.5281/zenodo.24406672 (2026).
5. [*The number of leaves that force a common subtree of caterpillars*](../common-subtrees-of-caterpillars-exact/paper.md), AMR-2026-060 (2026).
6. A. D. Kleinman, *Combinatorial phylogenetics of reconstruction algorithms*, PhD thesis, University of California, Berkeley (2012), <https://escholarship.org/uc/item/6cp9n3nj>; quoted from review reports, not read by us.

## Changes

- Version 6 (2026-12-25): the Lean file of this note now proves that an unrooted binary tree is determined by its quartets, and that agreement by quartets, which its statements use, is agreement as defined in the text (`lean/`, Section 9); the notes on it in the status and in Section 9. The other theorems of the Lean file, the statements, the proofs in the text, the programs and the data are unchanged.
- Version 5 (2026-12-25): the limit of $`\log\log\kappa_k(m)-k`$ stated at the end of Section 1 is in the Lean file of version 4 of [5]; the notes on it in the status and in Sections 1 and 9, and in the pointer in `lean/README.md`. `lean/Caterpillars.lean`, the statements, the proofs in the text, the programs and the data are unchanged.
- Version 4 (2026-12-25): the description of the results of this note that are derived in the Lean file of version 3 of [5], in the status, the labels, the headings of Theorem 1 and Corollary 4 and Section 9. In Sections 1 and 7 the two review reports on AMR-2026-062, which were not yet published at the time of version 3, are linked. `lean/README.md` has a pointer to the other file; `lean/Caterpillars.lean`, the statements, the proofs in the text, the programs and the data are unchanged.
- Version 3 (2026-12-25): bounds of Kleinman (2012) for two caterpillars, from review reports, in the status, the abstract and Sections 1 and 7, with reference 6, and a corrected description of what is new in Theorem 1. The Lean file now also contains the recursion behind Corollary 4(b) and Theorem 1 of AMR-2026-053 (Section 9). The statements, the proofs in the text, the programs and the data are unchanged.
- Version 2 (2026-12-24): Lean proof of Lemma 5, Theorems 2 and 3 and Proposition 8 (`lean/`, Section 9). References to AMR-2026-060 in the status, the abstract and Sections 1 and 6, with the answers to questions 1 and 2. Comparison of the upper bounds with Corollary 7.2.10 of [2] in Sections 1 and 7. The statements, the proofs in the text, the programs and the data are unchanged.
- Version 1 (2026-12-24): first public version.
