# The largest average time of synchronous push&pull rumour spreading: trees, and a linear bound for all graphs

2026-12-25 (version 3). Version 3 adds to Section 6 an example, a chain of complete graphs, which shows that the method of Theorem 5 cannot reach maximum degree eight. The theorems and their proofs are those of version 2. Version 2 adds two theorems. Theorem 4 lowers the coefficient of the bound for all graphs from $`1.651`$ to $`3-\sqrt2=1.5857\ldots`$. Theorem 5 proves the conjectured bound $`\frac43n-2`$ for all graphs with maximum degree at most six. Theorems 1, 2 and 3 and their proofs are unchanged. See Changes.

> **Status.** AMR-2026-069, a sequel of [AMR-2026-066](../push-pull-guaranteed-time/paper.md) and the synchronous counterpart of [AMR-2026-049](../push-pull-slowest-graph/paper.md). Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed a working note in Japanese in [ANS-642](../../reviews/ANS-642-codex-sync-tree.md) and found its three theorems proved. The two changes of presentation that it suggested were made (Section 7). A confirmation review, [ANS-653](../../reviews/ANS-653-codex-sync-confirm.md), of the rewritten Lemma 1, formula (3.1), the last paragraph of Section 4, which was added after the first report, and the English statements of the theorems found no error. Theorems 4 and 5 were added in version 2. Their proofs were reviewed in two notes in Japanese, in [ANS-658](../../reviews/ANS-658-codex-sync-coef.md) and [ANS-661](../../reviews/ANS-661-codex-sync-deg6.md), and found correct, except for one sentence in the note on Theorem 5, which was corrected. A second confirmation review, [ANS-664](../../reviews/ANS-664-codex-sync-069v2-confirm.md), of the English statements of Theorems 4 and 5 and of Sections 4.1 and 4.2 found them adequate and asked for no change. The example that version 3 adds at the end of Section 6 was reviewed in [ANS-667](../../reviews/ANS-667-codex-sync-deg8.md), up to the words "not of the potential", and found correct. The upper bound for the mean and the sentence on maximum degree seven, which follow there, were written after this report. A third confirmation review, [ANS-672](../../reviews/ANS-672-codex-sync-069v3-confirm.md), found them proved and asked for no change. The other parts of the English text were not reviewed separately. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 6).

## Abstract

In the synchronous push&pull protocol all vertices of a connected graph with $`n`$ vertices call a random neighbour at the same time, once in every round, and a rumour known to one of the two before the round is then known to both. Acan, Collevecchio, Mehrabian and Wormald proved that the expected number of rounds until all vertices know the rumour is less than $`4.6n`$, and asked for the best constant. In AMR-2026-066 we conjectured that for $`n\ge3`$ the maximum is $`\frac43n-2`$, the value of the path. We prove this for trees and for all connected graphs with maximum degree at most six, with equality only for a path started at an end. For all connected graphs we prove the bound $`(3-\sqrt2)\,n`$, which is about $`1.586\,n`$, and for the protocol that uses only pull operations the bound $`2n-3`$, which is attained. In exact arithmetic the conjecture holds for all connected graphs with $`3\le n\le8`$. It remains open for graphs that have a cycle and a vertex of degree at least seven.

## 1. Results

Let $`G`$ be a connected simple graph with $`n\ge3`$ vertices, and let $`d(v)`$ be the degree of $`v`$. At the start only the vertex $`s`$ knows the rumour. In every round each vertex calls a uniformly random neighbour, all calls are independent, and they take place at the same time. In the *push&pull* protocol both ends of a call know the rumour after the round if at least one of them knew it before the round. In the *pull only* protocol only the caller can learn it. Let $`T_s`$ be the number of rounds until all vertices know the rumour.

**Theorem 1.** *If $`G`$ is a tree, then for push&pull $`\mathbb E\,T_s\le\frac43n-2`$ for every $`s`$. Equality holds exactly if $`G`$ is a path and $`s`$ is one of its ends.*

**Theorem 2.** *For every connected graph and every $`s`$, for push&pull,*

```math
\mathbb E\,T_s\le\Bigl(\frac85+\kappa\Bigr)(n-1)-\frac35d(s),\qquad\kappa=\bigl(1-\sqrt{3/5}\bigr)^2 .
```

*The coefficient of $`n-1`$ is $`\frac{16}5-2\sqrt{3/5}=1.65080\ldots`$.*

**Theorem 3.** *For every connected graph and every $`s`$, for pull only, $`\mathbb E\,T_s\le2(n-1)-d(s)\le2n-3`$. The value $`2n-3`$ is attained by a path started at an end.*

**Theorem 4.** *For every connected graph and every $`s`$, for push&pull,*

```math
\mathbb E\,T_s\le(3-\sqrt2)\,n-\frac{3+d(s)}2,\qquad3-\sqrt2=1.58578\ldots
```

Theorem 4 has the smaller coefficient of $`n`$, but also the smaller coefficient of $`d(s)`$. So Theorem 2 is stronger if $`d(s)`$ is larger than about $`0.65n`$.

**Theorem 5.** *If $`G`$ is connected and all its degrees are at most six, then for push&pull $`\mathbb E\,T_s\le\frac43n-2`$ for every $`s`$. Equality holds exactly if $`G`$ is a path and $`s`$ is one of its ends.*

**Computation.** *For all 12,111 connected graphs with $`3\le n\le8`$, one per isomorphism class, the largest value of $`\mathbb E\,T_s`$ for push&pull is $`\frac43n-2`$, and only the path has it.* This was computed in rational arithmetic, see Section 5.

The largest value over $`s`$ is denoted by $`\mathrm{ast}_{\mathrm s}(G)`$ in [ACMW] and in AMR-2026-066. Theorems 1 and 5 and the computation confirm Conjecture 1.4 of AMR-2026-066, $`\mathrm{ast}_{\mathrm s}(G)\le\frac43n-2`$ with equality only for the path, for trees, for maximum degree at most six and for $`n\le8`$. In general the best constant $`c`$ in $`\mathrm{ast}_{\mathrm s}(G)\le cn`$ now lies between $`\frac43`$ and $`3-\sqrt2`$, by the path and Theorem 4.

Theorems 1, 2 and 3 are the synchronous counterparts of Theorems 1.1, 1.3 and 1.4 of AMR-2026-049. The proof of Theorem 1 is different. The proofs of Theorems 2 and 3 have the same structure as there; what is new is that several vertices can learn the rumour in the same round (Lemma 3). The coefficient in Theorem 4 is that of Theorem 1.3 of AMR-2026-049. In its proof also sets with two boundary vertices can have a loss, which does not occur there. Theorem 5 corresponds to Theorem 1.2 of AMR-2026-049, which is about maximum degree at most four; there the proof uses a certificate found by a computer, while the proof here is by hand.

## 2. Trees: proof of Theorem 1

We take $`s`$ as the root. A vertex with a child is called internal. For an internal vertex $`u`$ let $`M_u`$ be the number of rounds from the round in which $`u`$ learns the rumour until all children of $`u`$ know it. A child learns the rumour after its parent. So the round in which a vertex learns the rumour is the sum of the waiting times along the path from the root, and each waiting time is at most the corresponding $`M_u`$. Hence

```math
T_s\le\sum_{u\ \text{internal}}M_u .\qquad\text{(2.1)}
```

We do not need that the $`M_u`$ are independent. Let $`D=d(u)`$, and let $`x_1,\dots,x_i\ge2`$ be the degrees of those children of $`u`$ that are not leaves. A child that is a leaf always calls $`u`$, so it learns the rumour one round after $`u`$. So $`M_u=1`$ if $`i=0`$, and if $`i\ge1`$, then $`M_u`$ is the number of rounds until the $`i`$ children that are not leaves know the rumour. The calls after the round in which $`u`$ learns the rumour are independent of the calls before.

Let $`R`$ be the list of the degrees of the children that are not leaves and do not know the rumour yet, $`\lvert R\rvert\le D`$. Let $`g(R)`$ be the mean number of rounds until they all know it, and for $`R\ne\varnothing`$ let

```math
\Phi(R)=\frac D3+\sum_{x\in R}\frac x3,\qquad\Phi(\varnothing)=0 .
```

**Lemma 1.** *Let $`D\ge2`$ and $`R\ne\varnothing`$.*

- *(a) If $`\lvert R\rvert=1`$, then $`g(R)\le\Phi(R)`$, with equality only for $`D=2`$, $`R=(2)`$.*
- *(b) If $`D\le20`$, then $`g(R)\le\Phi(R)`$, and the inequality is strict if $`D\ge3`$.*
- *(c) If $`D\ge21`$, then $`g(R)\le\Phi(R)+\frac D{48}`$, and if also $`\lvert R\rvert\ge3`$, then $`g(R)\le\Phi(R)+\frac D{48}-\frac{\lvert R\rvert-3}3`$.*

*Proof.* A child of degree $`x`$ learns the rumour in one round with probability $`p_x=1-(1-\frac1D)(1-\frac1x)`$, and $`x\,p_x=1+\frac{x-1}D`$.

*One child.* Here $`g=\frac1{p_x}=\frac{Dx}{D+x-1}`$, and $`g\le\frac{D+x}3`$ is equivalent to $`x^2-(D+1)x+D^2-D\ge0`$. For $`D=2`$ the left side is $`(x-1)(x-2)`$, which is zero for $`x=2`$ and positive for $`x>2`$. For $`D\ge3`$ its discriminant $`-3D^2+6D+1`$ is negative, so the inequality is strict. This is (a).

*One round.* Let $`\lvert R\rvert\ge2`$. The mean decrease of $`\Phi`$ in one round is

```math
\delta(R)=\sum_{x\in R}\frac{x\,p_x}3+\frac D3\,\mathbb P(\text{all children in }R\text{ learn the rumour}).\qquad\text{(2.2)}
```

Let $`P_0`$ be the probability that none of them learns it. Suppose that $`g(R')\le\Phi(R')+\varepsilon`$ with $`\varepsilon\ge0`$ for all lists $`R'\ne\varnothing`$ that can remain when at least one child has learned the rumour. From $`g(R)=1+P_0\,g(R)+\sum_{R'}\mathbb P(R')\,g(R')`$ we get

```math
g(R)\le\Phi(R)+\varepsilon+\frac{1-\delta(R)}{1-P_0} .\qquad\text{(2.3)}
```

*Three or more children.* By (2.2), $`\delta(R)\ge\frac{\lvert R\rvert}3+\sum_{x\in R}\frac{x-1}{3D}>\frac{\lvert R\rvert}3\ge1`$. So the last term of (2.3) is negative, and it is smaller than $`-\frac{\lvert R\rvert-3}3`$. By induction on $`\lvert R\rvert`$ it is enough to prove (b) and the first bound of (c) for two children.

*Two children,* of degrees $`a\le b`$. Both learn the rumour in the same round if both call $`u`$, or if one of them calls $`u`$ and $`u`$ calls the other one. This has probability $`\frac1{ab}\bigl(1+\frac{a+b-2}D\bigr)`$. With $`\sigma=a+b-2\ge2`$ this gives

```math
\delta(R)=\frac{2+F}3,\qquad F=\frac\sigma D+\frac{D+\sigma}{ab} .
```

If $`F\ge1`$, then (2.3) with $`\varepsilon=0`$, which is allowed by (a), gives $`g(R)\le\Phi(R)`$.

Let $`F\lt1`$. Since $`ab\le\frac{(\sigma+2)^2}4`$, the inequality between the arithmetic and the geometric mean gives

```math
F\ge\frac\sigma D+\frac{4D}{(\sigma+2)^2}+\frac{4\sigma}{(\sigma+2)^2}\ge2y+y^2,\qquad y=\frac{2\sqrt\sigma}{\sigma+2} .
```

For $`\sigma\ge2`$ the number $`y`$ decreases when $`\sigma`$ grows. So for $`2\le\sigma\le19`$ we would have $`F\ge\frac{4\sqrt{19}}{21}+\frac{76}{441}=\frac{84\sqrt{19}+76}{441}>1`$, because $`84^2\cdot19=134064>133225=365^2`$. Hence $`\sigma\ge20`$. Also $`\frac\sigma D\lt F\lt1`$, so $`D\ge21`$. This proves (b) for two children, except for the strictness.

For (c) we use $`1-P_0\ge1-(1-\frac1a)(1-\frac1b)=\frac{\sigma+1}{ab}`$ and put $`r=\frac\sigma D\in(0,1)`$. Then

```math
\frac{1-\delta(R)}{1-P_0}\le\frac{(1-F)\,ab}{3(\sigma+1)}=\frac{ab\,(1-r)-D-\sigma}{3(\sigma+1)}\le\frac13\Bigl(\frac{(\sigma+2)^2}{4(\sigma+1)}(1-r)-\frac{D+\sigma}{\sigma+1}\Bigr).
```

Since $`\frac{(\sigma+2)^2}{4(\sigma+1)}=\frac\sigma4+\frac34+\frac1{4(\sigma+1)}\lt\frac\sigma4+1`$ and $`\frac{D+\sigma}{\sigma+1}\ge1`$, the right side is at most $`\frac{\sigma(1-r)}{12}=\frac{D\,r(1-r)}{12}\le\frac D{48}`$.

*Strictness in (b).* Let $`D\ge3`$. For one child the inequality is strict by (a). For two children exactly one of them learns the rumour in the next round with positive probability, and the inequality for the other one is strict; so the inequality for both is strict. For three or more children the last term of (2.3) is negative. $`\square`$

**Lemma 2.** *Let $`u`$ be an internal vertex, with $`D`$, $`i`$ and $`x_1,\dots,x_i`$ as above.*

- *(a) If $`u`$ is not the root, then $`\mathbb E M_u\le\frac D3+\sum_j\frac{x_j}3+\frac23(D-1-i)`$. For $`i\ge1`$ equality holds only for $`D=2`$, $`i=1`$, $`x_1=2`$. For $`i=0`$ the right side is larger than the left side by $`D-\frac53\ge\frac13`$.*
- *(b) If $`u`$ is the root and $`i\ge1`$, then $`\mathbb E M_u\le\frac{2D}3+\sum_j\frac{x_j}3+\frac23(D-i)-\frac13`$, with equality only for $`D=1`$, $`i=1`$, $`x_1=2`$.*

*Proof.* (a) Here $`D\ge2`$ and $`i\le D-1`$. For $`i=0`$ we have $`M_u=1`$, and the right side is $`D-\frac23`$. For $`i=1`$, and for $`i\ge1`$ and $`D\le20`$, the claim follows from Lemma 1 (a) and (b); note that $`i=1`$ if $`D=2`$. Let $`D\ge21`$. For $`i=2`$ it follows from $`\frac23(D-3)>\frac D{48}`$ and Lemma 1 (c). For $`i\ge3`$ it follows from Lemma 1 (c) and

```math
\frac23(D-1-i)+\frac{i-3}3=\frac{2D-5-i}3\ge\frac{D-4}3>\frac D{48} .
```

(b) If $`D=1`$, then $`i=1`$ and $`M_u=1`$, and the right side is $`\frac{1+x_1}3\ge1`$, with equality only for $`x_1=2`$. If $`D\ge2`$, then the right side is at least $`\Phi(R)+\frac{D-1}3`$. Here $`\frac{D-1}3>0`$, and $`\frac{D-1}3>\frac D{48}`$ if $`D\ge21`$. So the claim follows from Lemma 1, with strict inequality. $`\square`$

**Proof of Theorem 1.** If all children of the root are leaves, then $`G`$ is a star started at its centre and $`T_s=1\lt\frac43n-2`$. Otherwise we add the bounds of Lemma 2 over all internal vertices. A vertex $`v`$ that is neither the root nor a leaf contributes $`\frac{d(v)}3`$ to its own bound and $`\frac{d(v)}3`$ to the bound of its parent. A leaf that is not the root contributes $`\frac23`$ to the bound of its parent. The root contributes $`\frac{2d(s)}3-\frac13`$. So the sum of the bounds is

```math
\frac23\sum_vd(v)-\frac13=\frac43(n-1)-\frac13=\frac43n-\frac53 .
```

An internal vertex with the largest distance from the root is not the root and has $`i=0`$. There the bound is too large by at least $`\frac13`$. With (2.1) this gives $`\mathbb E\,T_s\le\frac43n-2`$.

Suppose that equality holds. Then exactly one internal vertex that is not the root has $`i=0`$, it has degree two, and all other bounds are equalities. So the root has degree one and all other internal vertices have degree two. Hence $`G`$ is a path and $`s`$ is one of its ends. Conversely, let $`G`$ be a path and $`s`$ an end. The first and the last edge need one round each, because an end of the path always calls its only neighbour. Each of the other $`n-3`$ edges is used in a round with probability $`1-\frac12\cdot\frac12=\frac34`$, so it needs $`\frac43`$ rounds in the mean. The sum is $`\frac43n-2`$ [ACMW, Section 2.3]. $`\square`$

## 3. A potential for all graphs

Let $`S\ne V`$ be the set of the vertices that know the rumour. Let $`B`$ be the set of the vertices outside $`S`$ with a neighbour in $`S`$, let $`R`$ be the set of the other vertices outside $`S`$, and $`k=\lvert B\rvert`$. For $`v\in B`$ let $`i(v)\ge1`$ and $`N(v)`$ be the numbers of its neighbours in $`S`$ and in $`R`$. Let $`H\subseteq B`$ be the set of the vertices that learn the rumour in the next round, $`p(S)=\mathbb P(H\ne\varnothing)`$, and for $`0\le c\le1`$

```math
\Phi_c(S)=\lvert B\rvert+(1+c)\lvert R\rvert .
```

In this round $`\Phi_c`$ decreases by $`\lvert H\rvert+c\,\lvert N(H)\cap R\rvert`$, where $`N(H)`$ is the set of all neighbours of vertices in $`H`$. Let $`D_c(S)`$ be the mean of this decrease. The process stays in $`S`$ for $`\frac1{p(S)}`$ rounds in the mean. So

```math
\mathbb E\,T_s=\Phi_c(\lbrace s\rbrace)+\mathbb E\sum_S\frac{1-D_c(S)}{p(S)},\qquad\Phi_c(\lbrace s\rbrace)=(1+c)(n-1)-c\,d(s),\qquad\text{(3.1)}
```

where the sum is over the distinct sets $`S\ne V`$ that occur; a set in which the process stays for several rounds is counted once.

**Lemma 3.** *For push&pull and for pull only, $`D_1(S)\ge1`$ for all $`S`$, and $`D_{3/5}(S)\ge1`$ if $`k\ge2`$.*

*Proof.* If we use the same calls for both protocols, then $`H`$ is for push&pull at least as large as for pull only. So we consider pull only. Then the vertices $`v\in B`$ learn the rumour independently, with probability $`\frac{i(v)}{d(v)}\ge\frac1{k+N(v)}`$, because $`v`$ has at most $`k-1`$ neighbours in $`B`$. The mean decrease does not become larger if these probabilities become smaller. So we may assume that they are $`p_v=\frac1{k+N(v)}`$.

A vertex $`w\in R`$ is in $`N(H)`$ with probability $`1-\prod(1-p_v)`$, where the product is over the neighbours $`v`$ of $`w`$ in $`B`$. It has at most $`k`$ factors, and $`p_v\le\frac1k`$. By the inequality between the arithmetic and the geometric mean and by concavity this probability is at least $`q_k\sum p_v`$, with the sum over the same $`v`$ and $`q_k=1-(1-\frac1k)^k`$. Summation over $`w`$ gives

```math
D_c\ge\sum_{v\in B}\frac{1+c\,q_kN(v)}{k+N(v)} .
```

If $`c\,k\,q_k\ge1`$, then each term is at least $`\frac1k`$, and $`D_c\ge1`$. For $`k=1`$ this holds with $`c=1`$. For $`k\ge3`$ it holds with $`c=\frac35`$, because $`k\,q_k\ge3q_3=\frac{19}9`$.

Let $`k=2`$ and $`c=\frac35`$. Let $`p_1\le p_2`$ be the two probabilities, $`p_j=\frac1{2+N_j}`$, and let $`m`$ be the number of common neighbours in $`R`$ of the two vertices of $`B`$. Since $`N_jp_j=1-2p_j`$ and $`m\le N_2=\frac1{p_2}-2`$,

```math
D_c=p_1+p_2+c\,(N_1p_1+N_2p_2-m\,p_1p_2)\ge f(p_1,p_2)=\frac65-\frac45p_1-\frac15p_2+\frac65p_1p_2 .
```

For fixed $`p_2`$ the function $`f`$ is affine in $`p_1`$. So it is enough to look at $`p_1=0`$ and at $`p_1=p_2`$. We have $`f(0,p_2)\ge\frac{11}{10}`$, and

```math
f(p,p)-1=\frac{(3p-1)(2p-1)}5 .
```

This is not negative, because $`p_2=\frac1{2+N_2}`$ is $`\frac12`$, $`\frac13`$ or at most $`\frac14`$. (For real numbers $`p`$ between $`\frac13`$ and $`\frac12`$ it is negative.) Finally $`D_1\ge D_{3/5}`$, so $`D_1\ge1`$ also for $`k\ge2`$. $`\square`$

## 4. Proofs of Theorems 2 and 3

**Theorem 3.** By (3.1) with $`c=1`$ and Lemma 3, $`\mathbb E\,T_s\le\Phi_1(\lbrace s\rbrace)=2(n-1)-d(s)`$. For a path started at an end, the first $`n-2`$ vertices that learn the rumour need two rounds each in the mean, and the last one needs one round. The sum is $`2n-3`$. $`\square`$

**Theorem 2.** We use (3.1) with $`c=\frac35`$. By Lemma 3 the terms with $`k\ge2`$ are at most $`0`$. Let $`k=1`$ and $`B=\lbrace v\rbrace`$. Then the term is the *loss*

```math
L(S)=\frac1{p(S)}-1-\frac35N(v) .
```

If $`i(v)\ge2`$, then $`p(S)\ge\frac{i(v)}{i(v)+N(v)}\ge\frac2{2+N(v)}`$, and $`L(S)\le\frac12N(v)-\frac35N(v)\le0`$. If $`i(v)=1`$, let $`u`$ be the neighbour of $`v`$ in $`S`$, $`e=d(u)-1`$ and $`N=N(v)`$. Then $`p(S)=1-\frac e{e+1}\cdot\frac N{N+1}`$, and

```math
L(S)=\frac{eN}{e+N+1}-\frac35N\le\kappa e,\qquad\kappa=\max_{x\ge0}\Bigl(\frac x{1+x}-\frac35x\Bigr)=\bigl(1-\sqrt{3/5}\bigr)^2 .\qquad\text{(4.1)}
```

We show that the positive losses along every possible course of the process have sum at most $`\kappa(n-1)`$. With (3.1) this proves the theorem.

Let $`S_1\subsetneq S_2\subsetneq\cdots`$ be the sets of the course for which $`B`$ is a single vertex, and let $`v_j`$ be this vertex for $`S_j`$. Put $`S_0=\varnothing`$, $`D_j=S_j\setminus S_{j-1}`$ and $`m_j=\lvert D_j\rvert`$. The blocks $`D_j`$ are disjoint, and $`\sum m_j\le n-1`$. For $`j\ge2`$ the only vertex outside $`S_{j-1}`$ with a neighbour in $`S_{j-1}`$ is $`v_{j-1}`$. It is the next vertex that learns the rumour, so $`v_{j-1}\in S_j`$.

Let $`L(S_j)>0`$, and let $`u`$ be the only neighbour of $`v_j`$ in $`S_j`$. The only neighbour of $`u`$ outside $`S_j`$ is $`v_j`$. Moreover $`u\in D_j`$: this is clear for $`j=1`$, and if $`j\ge2`$ and $`u\in S_{j-1}`$, then $`v_j=v_{j-1}\in S_j`$, a contradiction.

1. *$`j=1`$ or $`u\ne v_{j-1}`$.* Then $`u`$ has no neighbour in $`S_{j-1}`$. So $`d(u)\le(m_j-1)+1`$ and $`L(S_j)\le\kappa m_j`$. We charge the loss to $`D_j`$.
2. *$`u=v_{j-1}`$, and $`i(v_{j-1})=1`$ at the set $`S_{j-1}`$.* Then $`d(u)\le1+(m_j-1)+1`$ and $`L(S_j)\le\kappa m_j`$. We charge the loss to $`D_j`$.
3. *$`u=v_{j-1}`$, and $`i(v_{j-1})\ge2`$ at the set $`S_{j-1}`$.* The neighbours of $`v_{j-1}`$ in $`S_{j-1}`$ are not in $`S_{j-2}`$: for $`j=2`$ this set is empty, and for $`j\ge3`$ a neighbour there would give $`v_{j-1}=v_{j-2}\in S_{j-1}`$. So $`d(u)\le m_{j-1}+(m_j-1)+1`$ and $`L(S_j)\le\kappa(m_{j-1}+m_j)`$. We charge the loss to $`D_{j-1}`$ and $`D_j`$.

A block $`D_h`$ can be charged by the loss at $`S_h`$ and, in case 3, by the loss at $`S_{h+1}`$. But in case 3 we have $`i(v_h)\ge2`$, so $`L(S_h)\le0`$, and $`S_h`$ charges nothing. So every block is charged at most once, and the positive losses have sum at most $`\kappa\sum m_j\le\kappa(n-1)`$. $`\square`$

Case 3 is needed. Take a complete graph with six vertices, a vertex $`w`$ adjacent to all of them, and edges $`wv`$ and $`vz`$. When exactly the complete graph and $`w`$ know the rumour, the loss is $`\frac68-\frac35=\frac3{20}`$, while the last block is only $`\lbrace w\rbrace`$ and $`\kappa\lt\frac3{20}`$.

**Other graphs with equality in Theorem 3.** The path is not the only graph with the value $`2n-3`$ for pull only. For $`n\ge4`$ add the edge $`x_{n-2}x_n`$ to the path $`x_1\dots x_n`$ and start at $`x_1`$. The vertices $`x_2,\dots,x_{n-3}`$ need two rounds each in the mean, and $`x_{n-2}`$, which has degree three, needs three rounds. After that let $`E`$ be the mean number of rounds for the last two vertices. Each of them learns the rumour with probability $`\frac12`$; if exactly one does, the other one needs exactly one more round. So $`E=1+\frac12\cdot1+\frac14E`$ and $`E=2`$. The sum is $`2(n-4)+3+2=2n-3`$. In AMR-2026-049 it is proved that for the asynchronous pull only protocol these two graphs are the only ones. We do not know whether this is true here. The bound $`2(n-1)-d(s)`$ is also attained by the complete graph with three vertices.

### 4.1. A smaller coefficient: proof of Theorem 4

We use (3.1) with $`c=\frac12`$. In this subsection $`L(S)=\frac{1-D_{1/2}(S)}{p(S)}`$, and we put

```math
\kappa'=\frac32-\sqrt2=0.0857\ldots,\qquad\beta(e)=\frac{\sqrt2}{1+\sqrt{1+1/e}}-\frac12 .
```

The function $`\beta`$ is increasing, $`\beta(3)>0.156`$ and $`\beta(8)>0.186`$. We show that the positive terms $`L(S)`$ along every possible course of the process have sum at most $`\kappa'n`$. The new point is that now also sets with $`k=2`$ can have a positive term.

We call $`S`$ a *double* set if $`B=\lbrace v_1,v_2\rbrace`$, $`v_1`$ and $`v_2`$ are adjacent, $`i(v_1)=i(v_2)=1`$, and the set $`W`$ of the common neighbours of $`v_1`$ and $`v_2`$ in $`R`$ is not empty. We do not require that $`L(S)>0`$. For a double set let

```math
m=\lvert W\rvert\ge1,\qquad Q_S=\lbrace v_1,v_2\rbrace\cup W,\qquad\lambda(S)=\frac m{2(N(v_1)+N(v_2)+3)}\le\frac m{2(2m+3)}\lt\frac14 .
```

**Lemma 4.** *If $`L(S)>0`$, then one of the following holds.*

- *(a) $`B=\lbrace v\rbrace`$ and $`i(v)=1`$. If $`u`$ is the neighbour of $`v`$ in $`S`$ and $`e=d(u)-1`$, then $`e\ge3`$ and $`L(S)\le\kappa'e-\beta(e)`$.*
- *(b) $`S`$ is a double set, and $`L(S)\le\lambda(S)`$.*

*Proof.* For $`k\ge3`$ the proof of Lemma 3 gives $`D_{1/2}\ge1`$, because $`\frac12k\,q_k\ge\frac{19}{18}>1`$.

Let $`k=1`$, $`B=\lbrace v\rbrace`$ and $`N=N(v)`$. Then $`L(S)=\frac1{p(S)}-1-\frac N2`$. If $`i(v)\ge2`$, then $`p(S)\ge\frac2{2+N}`$ and $`L(S)\le0`$. If $`i(v)=1`$, then as in the proof of Theorem 2

```math
L(S)=\frac{eN}{e+N+1}-\frac N2=\frac{3e+1}2-\Bigl(\frac{e(e+1)}{e+N+1}+\frac{e+N+1}2\Bigr)\le\frac{3e+1}2-\sqrt{2e(e+1)}=\kappa'e-\beta(e),
```

where the last step uses $`\sqrt{e(e+1)}-e=\frac1{1+\sqrt{1+1/e}}`$. If $`L(S)>0`$, then $`N\ge1`$ and $`e>N+1\ge2`$.

Let $`k=2`$ and $`L(S)>0`$. Without the push operations $`D_{1/2}`$ and $`p`$ do not become larger, so $`L`$ does not become smaller, and we may consider pull only. Let $`b\in\lbrace0,1\rbrace`$ be the number of edges between $`v_1`$ and $`v_2`$, $`N_j=N(v_j)`$, and let $`m\ge0`$ be the number of their common neighbours in $`R`$. The two vertices learn the rumour independently with the probabilities $`p_j=\frac{i(v_j)}{i(v_j)+b+N_j}`$, and

```math
D_{1/2}=p_1\Bigl(1+\frac{N_1}2\Bigr)+p_2\Bigl(1+\frac{N_2}2\Bigr)-\frac m2\,p_1p_2 .
```

This is increasing in $`p_1`$ and in $`p_2`$, because $`m\le N_1,N_2`$. So we may replace the $`p_j`$ by lower bounds.

- If $`b=0`$, we take $`p_j=\frac1{1+N_j}`$ and get $`D_{1/2}\ge1+\frac12(p_1+p_2-m\,p_1p_2)\ge1`$, a contradiction.
- If $`b=1`$ and one of the numbers $`i(v_j)`$, say $`i(v_1)`$, is at least two, we take $`p_1=\frac2{3+N_1}`$ and $`p_2=\frac1{2+N_2}`$ and get $`D_{1/2}\ge\frac{2+N_1}{3+N_1}+\frac12-\frac m2\,p_1p_2`$. For $`m=0`$ this is at least $`\frac76`$. For $`m\ge1`$ it is at least $`\frac34+\frac12-\frac m{(m+3)(m+2)}\ge\frac54-\frac1{10}`$. Again this is a contradiction.
- If $`b=1`$ and $`i(v_1)=i(v_2)=1`$, then $`p_j(1+\frac{N_j}2)=\frac12`$ and $`D_{1/2}=1-\frac m2\,p_1p_2`$. So $`m\ge1`$, and with $`p=p_1+p_2-p_1p_2`$ the quotient is $`\frac m2\bigl(\frac1{p_1}+\frac1{p_2}-1\bigr)^{-1}=\lambda(S)`$. $`\square`$

From here on we consider one fixed course of the process and only sets $`S`$ that occur in it.

**Lemma 5.** *If $`S\subsetneq S'`$ are double sets, then $`Q_S\subseteq S'`$. So the sets $`Q_S`$ of the double sets are pairwise disjoint.*

*Proof.* At least one of the two vertices of $`B(S)`$, say $`v_1`$, learns the rumour in the step after $`S`$, so $`v_1\in S'`$. If $`v_2\notin S'`$, then $`v_2`$ has at least two neighbours in $`S'`$, namely $`v_1`$ and its neighbour in $`S`$. So $`v_2`$ is a vertex of $`B(S')`$ with $`i(v_2)\ge2`$, a contradiction. If a vertex $`w\in W`$ is not in $`S'`$, then it has the neighbours $`v_1`$ and $`v_2`$ in $`S'`$, and we get the same contradiction. The second statement follows because $`Q_{S'}\cap S'=\varnothing`$. $`\square`$

For the sets with $`k=1`$ we use $`S_j`$, $`v_j`$, $`D_j`$ (with $`S_0=\varnothing`$) and the cases 1 to 3 from the proof of Theorem 2. If $`L(S_j)>0`$, we write $`u_j`$ for the only neighbour of $`v_j`$ in $`S_j`$ and $`e_j=d(u_j)-1`$. We showed that $`u_j\in D_j`$ and that $`v_j`$ is the only neighbour of $`u_j`$ outside $`S_j`$; this did not depend on $`c`$. Let $`N[u]`$ be the set of $`u`$ and its neighbours.

- In the cases 1 and 3 let $`A_j=N[u_j]\setminus\lbrace v_j\rbrace`$. Then $`\lvert A_j\rvert=e_j+1`$.
- In case 2 the vertex $`u_j=v_{j-1}`$ has exactly one neighbour in $`S_{j-1}`$. Let $`A_j`$ be $`N[u_j]\setminus\lbrace v_j\rbrace`$ without this neighbour. Then $`\lvert A_j\rvert=e_j`$.

In the cases 1 and 2 we have $`A_j\subseteq D_j`$. In case 3 we have $`A_j\subseteq D_{j-1}\cup D_j`$, and $`L(S_{j-1})\le0`$. So the sets $`A_j`$, which are defined only for $`L(S_j)>0`$, are pairwise disjoint.

**Lemma 6.** *Let $`L(S_j)>0`$ and $`u=u_j`$. Suppose that a double set occurs before $`S_j`$. Let $`S`$ be the last one, with $`B(S)=\lbrace v_1,v_2\rbrace`$ and $`W`$ as above.*

- *(a) $`u\notin S`$, $`v_j\notin Q_S`$ and $`Q_S\subseteq S_j`$.*
- *(b) If $`u\in\lbrace v_1,v_2\rbrace`$, let $`x`$ be the only neighbour of $`u`$ in $`S`$. Then $`S_j`$ is not in case 2, and $`A_j\cap Q_{S^-}\subseteq\lbrace x\rbrace`$ for every double set $`S^-\subsetneq S`$.*
- *(c) If $`u\notin\lbrace v_1,v_2\rbrace`$, then $`A_j\cap Q_{S^-}=\varnothing`$ for every double set $`S^-\subsetneq S`$.*
- *(d) $`A_j\cap Q_{S^+}=\varnothing`$ for every double set $`S^+\supsetneq S_j`$.*

*Proof.* (a) One of $`v_1,v_2`$ is in $`S_j`$. As in Lemma 5, a vertex of $`Q_S`$ outside $`S_j`$ would have two neighbours in $`S_j`$; it would be in $`B(S_j)`$, so it would be $`v_j`$, but $`i(v_j)=1`$. So $`Q_S\subseteq S_j`$ and $`v_j\notin Q_S`$. If $`u\in S`$, then $`v_j\notin S`$ has a neighbour in $`S`$, so $`v_j\in B(S)\subseteq Q_S`$, a contradiction.

(b) Suppose that $`S_j`$ is in case 2. Then $`u=v_{j-1}`$. If $`S_{j-1}\subsetneq S`$, then $`v_{j-1}\in S`$, because $`v_{j-1}`$ is the next vertex that learns the rumour after $`S_{j-1}`$; this contradicts (a). So $`S\subsetneq S_{j-1}`$. The set $`S_{j-1}`$ contains $`x`$, and it contains the other vertex of $`B(S)`$, because at least one of the two learns the rumour in the step after $`S`$ and $`u\notin S_{j-1}`$. So $`i(v_{j-1})\ge2`$ at $`S_{j-1}`$, which contradicts case 2. By Lemma 5, $`Q_{S^-}\subseteq S`$, and so $`A_j\cap Q_{S^-}\subseteq N[u]\cap S=\lbrace x\rbrace`$.

(c) By (a), $`u\notin S\cup B(S)`$. So $`N[u]\cap S=\varnothing`$, and $`Q_{S^-}\subseteq S`$.

(d) $`A_j\subseteq S_j\subseteq S^+`$ and $`Q_{S^+}\cap S^+=\varnothing`$. $`\square`$

**The groups.** We assign to every $`S_j`$ with $`L(S_j)>0`$ the last double set before it, if there is one. If this is $`S`$ and $`u_j\in B(S)`$, let $`x_j`$ be the vertex $`x`$ of Lemma 6 (b). For a double set $`S`$ we define $`Q_S^\ast`$ as follows. If exactly one $`S_h`$ is assigned to the next double set $`S'`$ after $`S`$, and $`x_h`$ exists and is in $`Q_S`$, then $`Q_S^\ast=Q_S\setminus\lbrace x_h\rbrace`$. Otherwise $`Q_S^\ast=Q_S`$. We form these groups of vertices:

1. for every $`S_j`$ without an assigned double set the group $`A_j`$, which pays $`L(S_j)`$;
2. for every double set $`S`$ to which two or more sets $`S_j`$ are assigned the union of their sets $`A_j\setminus\lbrace x_j\rbrace`$ (or $`A_j`$ if there is no $`x_j`$), which pays the terms $`L(S_j)`$ of all of them and $`\lambda(S)`$;
3. for every double set $`S`$ to which exactly one $`S_j`$ is assigned the group $`A_j\cup Q_S^\ast`$, which pays $`L(S_j)+\lambda(S)`$;
4. for every double set $`S`$ to which no $`S_j`$ is assigned the group $`Q_S^\ast`$, which pays $`\lambda(S)`$.

By Lemma 4 every positive term is paid by a group.

**The groups are pairwise disjoint.** The sets $`A_j`$ are pairwise disjoint, and so are the sets $`Q_S`$. Let $`S'`$ be the double set assigned to $`S_j`$. By Lemma 6, $`A_j`$ can meet $`Q_S`$ for a double set $`S\ne S'`$ only if $`S\subsetneq S'`$, and then only in $`x_j`$. (If no double set is assigned to $`S_j`$, all double sets are later, and (d) applies.) If two or more sets are assigned to $`S'`$, then $`x_j`$ was removed from $`A_j`$. Suppose that only $`S_j`$ is assigned to $`S'`$ and $`x_j\in Q_S`$. Then $`S`$ is the last double set before $`S'`$. Indeed, if $`S\subsetneq S''\subsetneq S'`$ for a double set $`S''`$, then $`x_j\in Q_S\subseteq S''`$, so the neighbour $`u_j`$ of $`x_j`$, which is not in $`S'`$ by Lemma 6 (a), is in $`B(S'')\subseteq Q_{S''}\subseteq S'`$, a contradiction. Hence $`x_j`$ was removed from $`Q_S`$. It remains to see that $`x_j`$ does not come back into the group of $`S`$ through a set $`A_h`$ with $`S_h`$ assigned to $`S`$: this is so because $`x_j\in A_j`$ and $`A_h\cap A_j=\varnothing`$.

**Every group pays at most $`\kappa'`$ times its number of vertices.** We use $`\kappa'>0.0857`$, $`\lambda(S)\lt\frac14`$ and $`e_j\ge3`$.

*Group 1.* $`L(S_j)\le\kappa'e_j-\beta(e_j)\lt\kappa'\lvert A_j\rvert`$.

*Group 2.* If $`x_j`$ exists, $`S_j`$ is not in case 2, so every $`S_j`$ contributes at least $`e_j`$ vertices. There are at least two of them, and $`2\beta(3)>0.312>\lambda(S)`$.

*Group 4.* The group has at least $`m+1`$ vertices. For $`m=1`$ we have $`\lambda(S)\le\frac1{10}\lt2\kappa'`$, and for $`m\ge2`$ we have $`\lambda(S)\lt\frac14\lt3\kappa'\le(m+1)\kappa'`$.

*Group 3.* Let $`g`$ be the number of vertices of the group, $`u=u_j`$ and $`e=e_j`$. We claim that $`g\ge e+2`$, or $`g\ge e+1`$ and $`e\ge m`$. This is enough. In the first case $`2\kappa'+\beta(3)>0.327>\lambda(S)`$. In the second case $`\kappa'+\beta(3)>0.241`$, while $`\lambda(S)\le\frac7{34}\lt0.206`$ for $`m\le7`$; and for $`m\ge8`$ we have $`e\ge8`$ and $`\kappa'+\beta(8)>0.271>\lambda(S)`$. So $`L(S_j)+\lambda(S)\le\kappa'e-\beta(e)+\lambda(S)\le\kappa'g`$.

To prove the claim, note that $`Q_S^\ast`$ misses at most one vertex of $`Q_S`$.

- Let $`u\in\lbrace v_1,v_2\rbrace`$. By Lemma 6 (b), $`g\ge\lvert A_j\rvert=e+1`$. The vertex $`u`$ has the neighbours $`x_j`$, the other vertex of $`B(S)`$, all vertices of $`W`$, and $`v_j`$, which is not in $`Q_S\cup S`$. So $`d(u)\ge m+3`$ and $`e\ge m`$.
- Let $`u\in W`$. Suppose that $`S_j`$ is in case 2. As in the proof of Lemma 6 (b), $`S\subsetneq S_{j-1}`$ and $`u=v_{j-1}`$. Here $`v_1`$ and $`v_2`$ are in $`S_{j-1}`$: one of them is, and if the other one were not, it would be in $`B(S_{j-1})=\lbrace u\rbrace`$. So $`i(v_{j-1})\ge2`$, a contradiction. Hence $`\lvert A_j\rvert=e+1`$. Let $`r`$ be the number of vertices of $`W`$ outside $`N[u]`$. These are not in $`A_j`$, so $`g\ge e+1+\max(r-1,0)`$. The neighbours $`v_1`$, $`v_2`$, $`v_j`$ and $`m-1-r`$ vertices of $`W`$ give $`e\ge m+1-r`$. If $`r\le1`$, then $`e\ge m`$; if $`r\ge2`$, then $`g\ge e+2`$.
- Let $`u\notin Q_S`$. By Lemma 6 (a), $`u\in R(S)`$, and since $`u\notin W`$, at least one of $`v_1,v_2`$ is not a neighbour of $`u`$. Let $`q=\lvert Q_S\setminus A_j\rvert\ge1`$. If $`S_j`$ is in case 2, then again $`S\subsetneq S_{j-1}`$, and $`Q_S\subseteq S_{j-1}`$, because a vertex of $`Q_S`$ outside $`S_{j-1}`$ would be in $`B(S_{j-1})=\lbrace u\rbrace`$. Since $`A_j\subseteq D_j`$, the sets $`A_j`$ and $`Q_S`$ are disjoint, and $`g\ge e+(m+2)-1\ge e+2`$. In the cases 1 and 3 we have $`g\ge e+1+(q-1)`$. If $`q\ge2`$, then $`g\ge e+2`$. If $`q=1`$, then $`u`$ is adjacent to one of $`v_1,v_2`$, to all vertices of $`W`$ and to $`v_j`$, so $`d(u)\ge m+2`$ and $`e\ge m`$.

**End of the proof.** The groups are disjoint subsets of $`V`$. So the positive terms have sum at most $`\kappa'n`$, and by (3.1)

```math
\mathbb E\,T_s\le\frac32(n-1)-\frac12d(s)+\Bigl(\frac32-\sqrt2\Bigr)n=(3-\sqrt2)\,n-\frac{3+d(s)}2 .\qquad\square
```

Double sets with $`L(S)>0`$ exist. The following example is from the report [ANS-658](../../reviews/ANS-658-codex-sync-coef.md). Take a vertex $`u`$ with 31 neighbours of degree one and two further neighbours $`a,b`$, which are adjacent, and a vertex $`w`$ adjacent to $`a`$ and $`b`$. When exactly $`u`$ and the 31 vertices of degree one know the rumour, $`p=\frac{173}{297}`$, $`D_{1/2}=\frac{593}{594}`$ and $`L=\frac1{346}`$. The report also shows that no such set exists for $`n\le8`$.

### 4.2. Maximum degree six: proof of Theorem 5

Let all degrees be at most six. We use (3.1) with $`c=\frac13`$. In this subsection $`D(S)=D_{1/3}(S)`$ and $`L(S)=\frac{1-D(S)}{p(S)}`$. We call $`L(S)`$ the *loss* of $`S`$ if it is positive, and $`-L(S)=\frac{D(S)-1}{p(S)}`$ the *gain* of $`S`$ if $`L(S)\le0`$. Since $`p(S)\le1`$, the gain is at least $`D(S)-1`$. By (3.1) it is enough to show that along every possible course of the process

```math
\sum_SL(S)\le\frac{d(s)-2}3 ,\qquad\text{(4.2)}
```

because $`\frac43(n-1)-\frac13d(s)+\frac{d(s)-2}3=\frac43n-2`$.

**Lower bounds for the probabilities.** Let $`v\in B`$, $`d=d(v)`$ and $`i=i(v)`$. The call of $`v`$ goes to a vertex of $`S`$ with probability $`\frac id`$, each of the $`i`$ neighbours of $`v`$ in $`S`$ calls $`v`$ with probability at least $`\frac16`$, and these calls are independent. So

```math
\mathbb P(v\in H)\ge\pi(d,i)=1-\Bigl(1-\frac id\Bigr)\Bigl(\frac56\Bigr)^i .
```

If $`v`$ has at most $`t`$ neighbours outside $`S`$, then $`\mathbb P(v\in H)\ge\rho(t)=1-\frac56\cdot\frac t{t+1}`$, because $`\pi(t+i,i)`$ increases with $`i`$ and $`\rho`$ decreases.

| $`t`$ | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| $`\rho(t)`$ | $`1`$ | $`\frac7{12}`$ | $`\frac49`$ | $`\frac38`$ | $`\frac13`$ | $`\frac{11}{36}`$ |

Always $`t\le5`$, so $`\mathbb P(v\in H)\ge\frac{11}{36}`$. For $`A\subseteq B`$ we have $`\mathbb P(H\cap A=\varnothing)\le\prod_{a\in A}\mathbb P(a\notin H)`$. Indeed, the calls of the vertices of $`A`$ are independent, and an informed vertex of degree $`f`$ with $`j`$ neighbours in $`A`$ calls none of them with probability $`1-\frac jf\le(1-\frac1f)^j`$. Except for type 3 with $`k=2`$ in Lemma 9, where we give the argument, all lower bounds below are increasing functions of the probabilities $`\mathbb P(v\in H)`$. So we may insert lower bounds for these.

**Lemma 7.** *Let $`B=\lbrace v\rbrace`$. If $`i(v)\ge2`$, then $`L(S)\le0`$. If $`i(v)=1`$, let $`u`$ be the neighbour of $`v`$ in $`S`$ and $`h=d(u)`$. Then $`L(S)=-\frac{d(v)-1}3`$ for $`h=1`$, and $`L(S)\le\frac{h-2}6`$ for $`2\le h\le6`$.*

*Proof.* Let $`N=N(v)`$. Then $`L(S)=\frac1{p(S)}-1-\frac N3`$. Let $`i(v)\ge2`$. If $`N=0`$, then $`p(S)=1`$ and $`L(S)=0`$. If $`N\ge1`$, then $`1-p(S)\le\frac N{N+2}\cdot\frac{25}{36}\lt\frac N{N+3}`$, and so $`L(S)\lt0`$. Let $`i(v)=1`$ and $`M=d(v)=N+1`$. Then $`p(S)=\frac{M+h-1}{Mh}`$ and

```math
L(S)=\frac{Mh}{M+h-1}-\frac{M+2}3 .\qquad\text{(4.3)}
```

For $`h=1`$ this is $`-\frac{M-1}3`$. The inequality $`L(S)\le\frac{h-2}6`$ is equivalent to $`(M-h+1)(2M-h-2)\ge0`$. This fails only if $`M`$ lies strictly between $`h-1`$ and $`\frac{h+2}2`$, and for $`2\le h\le6`$ there is no such integer. $`\square`$

**Lemma 8.** *If $`k\ge2`$, then $`D(S)>1`$.*

*Proof.* A vertex $`v\in B`$ has at most $`N(v)+k-1`$ neighbours outside $`S`$. For $`k\ge4`$ we have $`D(S)\ge4\cdot\frac{11}{36}>1`$. Let $`k=3`$. If $`N(v)=0`$ for all $`v\in B`$, then $`D(S)\ge3\rho(2)=\frac43`$. Otherwise a vertex of $`R`$ is in $`N(H)`$ with probability at least $`\frac{11}{36}`$, and $`D(S)\ge\frac{10}3\cdot\frac{11}{36}=\frac{55}{54}`$.

Let $`k=2`$, $`B=\lbrace v_1,v_2\rbrace`$ and $`N_1=N(v_1)\ge N_2=N(v_2)`$. If we count only the neighbours of $`v_1`$, then $`\mathbb E\lvert N(H)\cap R\rvert\ge N_1\,\mathbb P(v_1\in H)`$. This gives the following lower bounds for $`D(S)`$:

- $`2\rho(1)=\frac76`$ for $`N_1=0`$, and $`\frac73\rho(2)=\frac{28}{27}`$ for $`N_1=1`$;
- $`\frac53\rho(3)+\rho(2)=\frac{77}{72}`$ for $`N_1=2`$ and $`N_2\le1`$, and $`2\rho(4)+\rho(3)=\frac{25}{24}`$ for $`N_1=3`$ and $`N_2\le2`$;
- $`\frac{10}3\cdot\frac{11}{36}=\frac{55}{54}`$ for $`N_1\ge4`$.

There remains $`N_1=N_2=N\in\lbrace2,3\rbrace`$. Let $`p_j=\mathbb P(v_j\in H)`$ and $`p=p(S)`$. We have $`1-(1-p_1)(1-p_2)\le p\le p_1+p_2`$. A common neighbour of $`v_1`$ and $`v_2`$ in $`R`$ contributes $`p`$ to $`\mathbb E\lvert N(H)\cap R\rvert`$, and two vertices of $`R`$ that are neighbours of only $`v_1`$ and of only $`v_2`$ contribute $`p_1+p_2\ge p`$ together. So $`\mathbb E\lvert N(H)\cap R\rvert\ge Np`$. With $`x=\rho(N+1)`$ we get $`D(S)\ge2x+\frac N3(1-(1-x)^2)`$, which is $`\frac{37}{32}`$ for $`N=2`$ and $`\frac{11}9`$ for $`N=3`$. $`\square`$

**The set that pays for a loss.** Let $`C`$ be a set of the course with a loss. By Lemmas 7 and 8, $`B(C)=\lbrace v\rbrace`$, $`v`$ has only one neighbour $`u`$ in $`C`$, and $`h=d(u)\ge3`$. The only neighbour of $`u`$ outside $`C`$ is $`v`$. So $`u`$ has $`h-1\ge2`$ neighbours in $`C`$, and $`C\ne\lbrace s\rbrace`$. Let $`C^-`$ be the set of the course before $`C`$. We use that a vertex of $`B(C^-)`$ that is not in $`C`$ is in $`B(C)`$, and that a neighbour in $`R(C^-)`$ of a vertex of $`C\setminus C^-`$ is in $`B(C)`$. We define a set $`X`$ of the course as follows.

*Case A: $`B(C^-)`$ has at least two vertices.* Then $`X=C^-`$. Since $`u\in C`$, either $`u\in B(X)`$ or $`u\in X`$.

- Let $`u\in B(X)`$. If $`v`$ were in $`B(X)`$, it would have a neighbour in $`X`$ and the neighbour $`u`$ in $`C`$, a contradiction. So $`v\in R(X)`$, and all vertices of $`B(X)`$ are in $`C`$. A neighbour in $`R(X)`$ of a vertex of $`B(X)`$ is in $`B(C)=\lbrace v\rbrace`$, and the only neighbour of $`v`$ in $`C`$ is $`u`$. So $`u`$ is the only vertex of $`B(X)`$ with a neighbour in $`R(X)`$, and it has only one, $`v`$. We call this *type 1*.
- Let $`u\in X`$. Then $`v\in B(X)`$, and $`C=X\cup B(X)\setminus\lbrace v\rbrace`$. At $`X`$ the only informed neighbour of $`v`$ is $`u`$, $`v`$ has no neighbour in $`B(X)`$, and no other vertex of $`B(X)`$ has a neighbour in $`R(X)`$. We call this *type 2*.

*Case B: $`B(C^-)`$ has only one vertex.* Let $`Y=C^-`$. The vertex of $`B(Y)`$ is in $`C`$, so it is not $`v`$, and $`v`$ is a neighbour of it. So it is $`u`$. At $`Y`$ it has the same $`h-1\ge2`$ informed neighbours as at $`C`$. So $`L(Y)\le0`$ by Lemma 7. Moreover $`Y\ne\lbrace s\rbrace`$. Let $`X`$ be the set of the course before $`Y`$. If $`B(X)`$ had only one vertex, this vertex would be the only neighbour of $`u`$ in $`Y`$, a contradiction. So $`B(X)`$ has at least two vertices. Since $`u\notin Y`$, either $`u\in B(X)`$ or $`u\in R(X)`$.

- Let $`u\in B(X)`$. Then $`Y=X\cup B(X)\setminus\lbrace u\rbrace`$, no other vertex of $`B(X)`$ has a neighbour in $`R(X)`$, and the only neighbour of $`u`$ in $`R(X)`$ is $`v`$. These are the conditions of type 1.
- Let $`u\in R(X)`$. Then $`Y=X\cup B(X)`$, exactly $`h-1`$ vertices of $`B(X)`$ are neighbours of $`u`$, and no vertex of $`B(X)`$ has another neighbour in $`R(X)`$. We call this *type 3*.

*Different losses have different sets $`X`$.* If the next set after $`X`$ in the course has a loss, it is $`C`$; otherwise $`C`$ is the set after the next one. So $`X`$ determines $`C`$. No set $`X`$ has a loss itself, by Lemma 8.

**Lemma 9.** *The gain of $`X`$ is larger than the loss of $`C`$.*

*Proof.* Let $`k\ge2`$ be the number of vertices of $`B(X)`$. The loss is at most $`\frac{h-2}6\le\frac23`$.

*Type 1.* The $`k-1`$ vertices of $`B(X)`$ other than $`u`$ have neighbours only in $`X\cup B(X)`$, so each is in $`H`$ with probability at least $`\rho(k-1)`$. The vertex $`u`$ has at most $`k`$ neighbours outside $`X`$, and at least one in $`X`$. So the gain is at least

```math
(k-1)\,\rho(k-1)+\frac43\,\pi(h,\max(1,h-k))-1 .
```

The values are in the following table, and each of them is larger than the bound for the loss in the first row.

| | $`h=3`$ | $`h=4`$ | $`h=5`$ | $`h=6`$ |
|---|---|---|---|---|
| loss at most | $`\frac16`$ | $`\frac13`$ | $`\frac12`$ | $`\frac23`$ |
| $`k=2`$ | $`\frac{19}{108}`$ | $`\frac{49}{108}`$ | $`\frac{197}{324}`$ | $`\frac{512}{729}`$ |
| $`k=3`$ | $`\frac{13}{27}`$ | $`\frac7{18}`$ | $`\frac23`$ | $`\frac{271}{324}`$ |
| $`k=4`$ | $`\frac{155}{216}`$ | $`\frac58`$ | $`\frac{41}{72}`$ | $`\frac{545}{648}`$ |
| $`k=5`$ | $`\frac{25}{27}`$ | $`\frac56`$ | $`\frac79`$ | $`\frac{20}{27}`$ |

For $`k\ge6`$ the gain is at least $`5\cdot\frac{11}{36}+\frac43\cdot\frac{11}{36}-1=\frac{101}{108}>\frac23`$.

*Type 2.* Each of the $`k-1`$ vertices of $`B(X)`$ other than $`v`$ has at most $`k-2`$ neighbours outside $`X`$. The sum of their probabilities is at least $`1`$, $`\frac76`$, $`\frac43`$ for $`k=2,3,4`$, and at least $`4\cdot\frac{11}{36}`$ for $`k\ge5`$. So it is at least one. The vertex $`v`$ is in $`H`$ with the same probability $`\frac{M+h-1}{Mh}`$ as in the proof of Lemma 7, and it has $`M-1`$ neighbours in $`R(X)`$. So the gain is at least

```math
\frac{M+2}3\cdot\frac{M+h-1}{Mh}\ge\frac{(M+2)(M+5)}{18M}\ge\frac{7+2\sqrt{10}}{18}>\frac23 ,
```

where the first inequality holds because the left side does not increase with $`h`$.

*Type 3.* Here $`k\ge h-1`$, and every vertex of $`B(X)`$ has at most $`k`$ neighbours outside $`X`$. Let $`k=2`$. Then $`h=3`$, both vertices of $`B(X)`$ are neighbours of $`u`$, and $`u\in N(H)`$ is equivalent to $`H\ne\varnothing`$. If $`\sigma`$ is the sum of the two probabilities and $`p=p(X)`$, the gain is $`\frac{\sigma+p/3-1}p=\frac13-\frac{1-\sigma}p`$. This is at least $`\frac13`$ if $`\sigma\ge1`$. If $`\sigma\lt1`$, then $`\sigma\ge2\rho(2)=\frac89`$ and $`p\ge1-(\frac59)^2=\frac{56}{81}`$, and the gain is at least $`\frac13-\frac9{56}=\frac{29}{168}>\frac{28}{168}=\frac16`$.

Let $`k\ge3`$, and let $`\rho=\rho(k)`$ for $`k\le5`$ and $`\rho=\frac{11}{36}`$ for $`k\ge6`$. The gain is at least $`k\rho-1+\frac13(1-(1-\rho)^{h-1})`$. For $`k=3`$ this is $`\frac{21}{64}>\frac16`$ for $`h=3`$ and $`\frac{193}{512}>\frac13`$ for $`h=4`$. For $`k=4`$ we have $`k\rho-1=\frac13`$, which is enough for $`h=3,4`$, and for $`h=5`$ the bound is $`\frac{146}{243}>\frac12`$. For $`k\ge5`$ we have $`k\rho-1\ge\frac{19}{36}>\frac12`$, which is enough for $`h\le5`$, and for $`h=6`$ the bound is at least $`\frac{19}{36}+\frac13(1-(\frac{25}{36})^5)>\frac23`$. $`\square`$

**Proof of Theorem 5.** Every loss together with the gain of its set $`X`$ gives a negative sum, the sets $`X`$ are different, and all other terms are at most $`0`$. So the sum of all $`L(S)`$ along a course is at most $`0`$. This remains true if we leave out one set that has no loss and is not one of the sets $`X`$.

Let $`d(s)\ge2`$. Then $`L(\lbrace s\rbrace)\lt0`$ by Lemma 8. Whether $`\lbrace s\rbrace`$ is one of the sets $`X`$ or not, the sum of all terms is negative, and (4.2) holds with strict inequality.

Let $`d(s)=1`$, and let $`M`$ be the degree of the neighbour of $`s`$. Since $`n\ge3`$, we have $`M\ge2`$, and $`L(\lbrace s\rbrace)=-\frac{M-1}3\le-\frac13`$ by Lemma 7. The set $`\lbrace s\rbrace`$ has no loss, and it is not one of the sets $`X`$, because $`B(\lbrace s\rbrace)`$ has only one vertex. The other terms have sum at most $`0`$. So the sum of all terms is at most $`-\frac13=\frac{d(s)-2}3`$.

Suppose that $`\mathbb E\,T_s=\frac43n-2`$. Then $`d(s)=1`$, $`M=2`$, and for every course of positive probability the other terms have sum $`0`$. Hence there is no loss and no set with $`k\ge2`$. So in every course the vertices learn the rumour one after the other, and at each time the last one has at most one neighbour outside $`S`$, and the earlier ones have none. So $`G`$ is a path and $`s`$ is one of its ends. The converse is in the proof of Theorem 1. $`\square`$

**The limit of this argument.** For maximum degree seven the gain of the set $`X`$ is in general too small. Take a complete graph with six vertices, let $`u`$ be one of them, and add a vertex $`a`$ of degree one adjacent to $`u`$, and a vertex $`v`$ adjacent to $`u`$ and to four further vertices of degree one. This graph has 12 vertices, $`d(u)=7`$ and $`d(v)=5`$. Let $`X`$ be the set of the six vertices of the complete graph. In the next round $`a`$ learns the rumour with probability one and $`v`$ with probability $`\frac{11}{35}`$, so the gain of $`X`$ is $`\frac{11}{35}\cdot\frac73=\frac{11}{15}`$. If $`v`$ does not learn it, the next set has the loss $`\frac{35}{11}-\frac73=\frac{28}{33}`$, which is larger. So for larger degrees a loss has to be paid by more sets, or in another way. This is not a counterexample to Conjecture 1.4: by a computation, for this graph and every start the largest sum of the terms $`L(S)`$ along a course is smaller than $`\frac{d(s)-2}3`$ by more than $`4.8`$.

For maximum degree six the estimate for type 3 with $`k=2`$ is attained. Take two vertices of degree six with five common neighbours, two adjacent vertices $`a,b`$ of degree three, each joined to one of the two vertices of degree six, a common neighbour $`w`$ of $`a`$ and $`b`$, and a path with two further vertices that starts at $`w`$. If $`B(X)=\lbrace a,b\rbrace`$, the gain of $`X`$ is $`\frac{29}{168}`$, and the loss two steps later is $`\frac16`$.

## 5. Programs and tests

The programs are not part of the proofs. All numbers are from the saved outputs. There was no failure in the following tests.

| Program | Statement and range | Changed statement (control) and number of failures |
|---|---|---|
| `exact.py`, rational | $`\mathbb E\,T_s\le\frac43n-2`$, equality only for the path: all 12,111 connected graphs with $`3\le n\le8`$, all starts | the bound lowered by $`\frac35`$, $`n\le7`$: 9 |
| `local.py`, rational | Lemma 2 with $`i\ge1`$, for $`D\le7`$ and $`x_j\le7`$; only the two stated equalities | the bounds lowered by $`\frac1{10}`$: 1 for the root, 1 for other vertices |
| `region.py`, integers | two children with $`3\le D\le200`$: for the 430,653 cases with $`F\lt1`$, $`\sigma\ge20`$, $`D\ge21`$ and the bound $`\frac D{48}`$ | $`\frac D{80}`$ in place of $`\frac D{48}`$: 67,433 |
| `treesum.py`, rational | $`\sum_u\mathbb E M_u\le\frac43n-2`$, equality only for a path started at an end: all 434 trees with $`3\le n\le11`$, all starts | the bound lowered by $`\frac1{10}`$: 2 for every $`n`$, the two ends of the path |
| `drift.py`, rational and floating point | Lemma 3 for all 115,148 sets in the connected graphs with $`n\le7`$; Theorems 2 and 3 for all 6,778 starts | $`D_{9/10}\ge1`$: 878; $`D_{59/100}\ge1`$ for $`k\ge2`$: 85; $`1.2`$ in place of $`\frac85+\kappa`$: 42; Theorem 3 with the bound lowered by $`0.01`$: 17 |
| `charge.py`, floating point | (4.1) for $`0\le e,N\lt400`$; the sum of the positive losses for 2,880 random orders in chains of complete graphs | $`0.95\kappa`$ in (4.1): 9,576; $`0.5\kappa`$ for the sum: 3 |
| `states.py`, rational | Lemma 4: 300,000 random configurations with at most 7 vertices outside $`S`$; 12,318 sets with a positive loss and $`k=1`$, 10,363 with $`k=2`$ | $`0.95\,\lambda(S)`$ in place of $`\lambda(S)`$: 1,903 |
| `losses.py`; for $`n\le7`$ the numbers $`D_{1/2}`$ and $`p`$ are rational, all other steps are in floating point | Lemma 4 for all sets in the 12,111 connected graphs with $`n\le8`$; the sum of the positive losses is at most $`\kappa'(n-1)`$; for $`n\le7`$ also $`\mathbb E\,T_s\le(3-\sqrt2)(n-1)-\frac12d(s)`$ | $`0.2\kappa'`$ in place of $`\kappa'`$: 71 for $`n\le7`$, 851 for $`n=8`$; the coefficient $`1.2`$: 23; $`\beta(e)+0.05`$: all |
| `charge_half.py`, floating point | Lemmas 5 and 6 and the groups of Section 4.1, for 598,270 random courses in 60,000 random graphs; the losses are the upper bounds of Lemma 4 | $`\frac12\kappa'`$ for the groups: 47,720; $`0.4\kappa'n`$ for the sum: 5,683 |
| `degree6_bounds.py`, rational | the inequalities of Lemmas 7, 8 and 9 for all $`h`$, $`M`$, $`k`$; the smallest margin is $`\frac1{168}`$ (type 3, $`h=3`$, $`k=2`$) | probability $`\frac17`$ in place of $`\frac16`$ for the calls of informed vertices: 6 inequalities |
| `degree6_local.py`, rational | all sets with $`k=2`$ and degrees at most six: 24,070 cases contain the extreme ones; the smallest $`D`$ is $`\frac{272}{243}`$, the smallest gain $`\frac{29}{168}>\frac16`$ | degrees at most seven: the smallest gain is $`\frac4{33}\lt\frac16`$ |
| `degree6_courses.py`, rational | (4.2) for all courses of positive probability in the 12,111 connected graphs with $`n\le8`$, all starts, with equality only for ends of paths; it holds also for the 1,044 graphs with maximum degree seven | the bound in (4.2) lowered by $`0.47`$, $`n\le7`$: 12, of which 10 are ends of paths |
| `degree6_charge.py`, floating point | the types and Lemma 9 for all steps of positive probability: the same graphs, 54,004 pairs of $`X`$ and $`C`$; 6,000 random graphs with maximum degree three to six and at most 13 vertices, 134,730 pairs; the second example at the end of Section 4.2 | maximum degree seven: 35 pairs in the first example at the end of Section 4.2, 927 in 1,500 random graphs |
| `pull_equality.py`, rational | the value $`2n-3`$ for the two graphs of Sections 1 and 4, $`4\le n\le8`$ | the start $`x_2`$: not the value $`2n-3`$ |
| `degree8_chain.py`, rational | the chain in Section 6: the difference between 34 and 35 complete graphs, computed from the definition, is $`\frac{324107}{3858720}`$; the same for three and four complete graphs with seven vertices and $`-\frac{42050}{784927}`$ | none |
| `degree8_mean.py`, rational | the bound for the mean in Section 6, for chains of complete graphs with $`3\le m\le16`$ vertices; for nine chains with at most 11 vertices a comparison with $`\mathbb E\,T_s`$ from the definition: equal for $`r=1`$, not smaller for $`r\ge2`$ | $`\sigma\le\frac34m`$ in place of $`\sigma\le\frac43m`$: 9 of the 14 values of $`m`$ |

The largest values of the exact computation are as follows. The second row is the largest value of $`\mathrm{ast}_{\mathrm s}`$ for a graph that is not a path.

| $`n`$ | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|
| path | $`2`$ | $`\frac{10}3`$ | $`\frac{14}3`$ | $`6`$ | $`\frac{22}3`$ | $`\frac{26}3`$ |
| largest other value | $`\frac32`$ | $`\frac{29}{11}`$ | $`\frac{91}{22}`$ | $`\frac{361}{66}`$ | $`\frac{449}{66}`$ | $`\frac{179}{22}`$ |

**Limits of these tests.** The control of `local.py` detects only the two cases of equality. Graphs with at most seven vertices hardly test the charging argument; `charge.py` does, but there the sum of the positive losses was at most $`0.0280(n-1)`$, while $`\kappa=0.0508\ldots`$. For Theorem 5 the tests contain few pairs of type 3, namely 623 for $`n\le8`$ and 281 in the random graphs. `degree6_charge.py` does not test that the sets $`X`$ are different, and `degree6_courses.py` computes the sums in (4.2), not $`\mathbb E\,T_s`$. For Theorem 4 there is no set with $`k=2`$ and a positive loss if $`n\le8`$, so the exhaustive test does not reach this part of the proof. `charge_half.py` tests the charging for all double sets, whether their loss is positive or not; it chooses the vertices that learn the rumour at random, not with the probabilities of the process, and does not compute the actual losses of double sets. In it the sum of the losses was at most $`0.0628(n-1)`$, while $`\kappa'=0.0857\ldots`$. The programs do not compute $`\mathbb E M_u`$ for $`D\ge21`$. The reviewer did this with a separate exact program and another formula, for 29,665 lists of two children, partly with $`D\ge21`$, and for 200 further lists with $`D\ge21`$, and found no failure (ANS-642, Section 4.3). They also compared `exact.py` with a separate program that lists all calls of a round, for all 141 connected graphs with $`3\le n\le6`$ and eight graphs with eight vertices, without a difference. They did not repeat the whole computation for $`n=8`$, and nobody has checked separately that the list of graphs is complete; it is the file of AMR-2026-049, and its numbers of graphs are $`2,6,21,112,853,11117`$.

## 6. Earlier work and open questions

[ACMW, Theorem 2] states $`\mathrm{ast}_{\mathrm s}(G)\lt4.6n`$, and their Open problem 3 asks for the best constants. The value $`\frac43n-2`$ of the path is also from [ACMW]. The sentence there that "this is the worst case" is about the start vertex in the path, not about the path among all graphs. The thesis [M] has the bound as $`O(n)`$ and the same question as Open problem 6.5.

Theorem 3 is close to the proof in [ACMW, Section 3.5]. That proof uses only pull operations, too. It shows that the mean remaining time is at most $`(2+\alpha)m-2b`$ if $`m`$ vertices do not know the rumour and $`b`$ of them have a neighbour that knows it, with $`\alpha=\frac{\sqrt e}{\sqrt e-1}=2.5414\ldots`$. Theorem 3 replaces this by $`2m-b`$. The difference in the proof is that we take the mean decrease over all vertices of $`B`$.

For version 1, on 2026-12-25, we made ten web searches, for results on the slowest graph, for trees, for improvements of $`4.6n`$ and for pull only. In the database OpenAlex we looked at the 44 works that cite one of the three versions of [ACMW] there: we read all titles, and for the 32 works with an abstract the sentences with words such as "tree", "worst case" or "linear". We also searched the arXiv by titles, and searched the theses [M] and [N] and eight sets of slides and notes by Mehrabian for such words. We found no result that contains one of the Theorems 1 to 3, and no better general bound than $`4.6n`$. For version 2 we made four more web searches on 2026-12-25, three at 06:50 JST and one at 06:58 JST: for improvements of $`4.6n`$, for the constants $`3-\sqrt2`$ and $`1.586`$, and two for the slowest graph and graphs of bounded degree. We looked at the titles and summaries of the results, and at two abstracts. The results were [ACMW], other works on rumour spreading, and slides by Mehrabian with the bounds $`5n`$ and $`4.6n`$. None of them showed a better general bound or the bound $`\frac43n-2`$ for a class of graphs. The search was not exhaustive. We did not read the journal version of [ACMW] or the text of [GNW], only their abstracts, and we did not use Google Scholar. We do not claim novelty.

**What remains open.**

- Conjecture 1.4 of AMR-2026-066 for graphs that have a cycle, a vertex of degree at least seven and at least nine vertices. The argument for Theorem 5 is not sufficient for them, because one earlier set does not always pay for a loss (end of Section 4.2). For maximum degree eight no way to pay along a course can be sufficient, as the example at the end of this section shows. For $`n=9`$ there is only the floating-point computation in AMR-2026-066.
- In Lemma 3 the number $`\frac35`$ is the best possible for pull only: if both vertices of $`B`$ have one neighbour in $`S`$, are adjacent, and have one common neighbour in $`R`$ and no other neighbours, then $`D_c=\frac23+\frac59c`$. So for smaller $`c`$ also sets with $`k=2`$ have losses. Theorem 4 takes $`c=\frac12`$ and pays for them.
- The coefficient in Theorem 4. For $`0\lt c\lt1`$ the losses of the sets with $`k=1`$ and $`i(v)=1`$ alone lead to the coefficient $`1+c+(1-\sqrt c)^2=2+2c-2\sqrt c`$, which is at least $`\frac32`$. So with this potential and this estimate one cannot expect less than $`\frac32`$; this is a remark on the method, not a lower bound for $`\mathrm{ast}_{\mathrm s}`$. In the tests also $`\kappa'(n-1)`$ in place of $`\kappa'n`$ was enough.
- The sum (2.1) has no direct analogue for graphs with cycles. For a spanning tree the degrees are still those of $`G`$, and their sum need not be linear in $`n`$.
- All graphs with equality in Theorem 3.

**A chain of complete graphs.** Take $`r`$ complete graphs with eight vertices, joined to a chain by edges between them that have no common vertex, with a vertex of degree one at each end, and start at one of these two vertices. The graph has $`n=8r+2`$ vertices and maximum degree eight. Consider the course in which in every complete graph first the entrance and then the other seven vertices together learn the rumour. Along it the sum of the terms $`L(S)`$ grows by $`\frac{324107}{3858720}\gt0`$ with every further complete graph (`degree8_chain.py`, rational), and for $`r=35`$ it is larger than $`\frac{d(s)-2}3`$. So (4.2) is false for this graph. Since (3.1) is an equality, this is a limit of (4.2), where the mean is replaced by a bound for every course, and not of the potential.

The chain is not a counterexample to Conjecture 1.4 for this start: $`\mathbb E\,T_s\lt\frac43n-2`$ for every $`r\ge1`$. To see this, divide the time into stages, one for each complete graph $`K`$. A stage begins when all vertices before $`K`$ and the entrance of $`K`$ know the rumour. It ends when also all vertices of $`K`$ and the next entrance know it; for the last $`K`$ the other vertex of degree one takes the place of the next entrance. If we let all other vertices forget the rumour at the beginning of each stage, the process does not become faster, because with the same calls a larger set of informed vertices remains larger. The vertices behind the next entrance have no influence on the length of the stage. So the mean lengths are two fixed numbers, $`\sigma`$ for each of the first $`r-1`$ stages and $`\sigma'`$ for the last one. The first stage begins after one round, because $`s`$ calls its only neighbour. Therefore

```math
\mathbb E\,T_s\le1+(r-1)\sigma+\sigma'.
```

The state of a stage is given by the number of informed vertices among the six vertices of $`K`$ without a neighbour outside $`K`$, and by whether the vertex of $`K`$ adjacent to the next entrance, and this entrance, know the rumour. From this `degree8_mean.py` computes $`\sigma=6.5762\ldots`$ and $`\sigma'=3.5514\ldots`$ as rational numbers. The claim follows, since $`1+\sigma'\lt\frac43\cdot10-2`$, and each further complete graph adds $`\sigma\lt\frac{32}3`$ on the left and $`\frac{32}3`$ on the right. The course above is rare: when only the entrance of $`K`$ and the vertices before it know the rumour, the next vertices that learn it are all other seven vertices of $`K`$ together with probability $`\frac{51}{7202944}`$.

For complete graphs with seven vertices the same sum decreases by $`\frac{42050}{784927}`$ with every further complete graph. So this example does not exclude the method for maximum degree seven.

## 7. Provenance

- Claude: the theorems, the proofs, the programs and this text, except as stated next.
- [ACMW]: the question, the value for the path, and a potential of the same form for pull only.
- Codex, report [ANS-642](../../reviews/ANS-642-codex-sync-tree.md): the review of the working note. It found the three theorems proved. From this report are the exact argument for $`\sigma\ge20`$ in Lemma 1, the factorisation of $`f(p,p)-1`$, the words after (3.1) about the sets that are counted, the explicit form of the equality argument in Theorem 1, the value $`\frac3{20}`$ in the example after the proof of Theorem 2, and the complete graph with three vertices in Section 4. It ran the programs again, except `exact.py` for $`n=8`$ and `pull_equality.py`, which was added later, and obtained the saved outputs.
- Codex, report [ANS-653](../../reviews/ANS-653-codex-sync-confirm.md): the confirmation review. It found Lemma 1 in its new form, formula (3.1) and the last paragraph of Section 4 proved, and the statements of the three theorems the same as in the reviewed note. It obtained the saved output of `pull_equality.py` and confirmed the values with a separate program. It asked for no change.
- Codex, report [ANS-658](../../reviews/ANS-658-codex-sync-coef.md): the review of the note with Theorem 4. It found the theorem proved. From this report are the example at the end of Section 4.1, the statement about $`n\le8`$ there, and three points of the presentation: $`S_0=\varnothing`$, the reason why $`x_j`$ does not come back into the group of $`S`$, and the description of what `charge_half.py` tests. It ran the new programs again, also for $`n=8`$, and obtained the saved outputs, and it checked Lemma 4 for $`k=1`$ and the bounds for $`n\le7`$ with a separate exact program.
- Codex, report [ANS-661](../../reviews/ANS-661-codex-sync-deg6.md): the review of the note with Theorem 5. It found the theorem proved, corrected a sentence in the last step (the sum over an arbitrary part of the sets of a course can be positive), and found that a program for sets with $`k=2`$ left out the cases with two or more common informed neighbours. `degree6_local.py` is a new program; its method, to look only at the smallest and largest degrees, is from the report, and the number of cases and the two smallest values agree with those of the reviewer. With a separate exact program the reviewer computed $`\mathbb E\,T_s`$ and the sums in (4.2) for the 994 graphs with $`n\le7`$, for 28 graphs with nine vertices and for two of the examples, without a failure. They did not repeat the computation for $`n=8`$.
- Codex, report [ANS-664](../../reviews/ANS-664-codex-sync-069v2-confirm.md): the confirmation review of the English statements of Theorems 4 and 5, of Sections 4.1 and 4.2, of `degree6_local.py`, and of the status and the README. It asked for no change. With separate exact programs the reviewer confirmed the three examples in Sections 4.1 and 4.2, the number $`4.8`$ at the end of Section 4.2 and all 24,070 cases of `degree6_local.py`.
- After the reports ANS-658 and ANS-661 we found that `states.py` and the program that is now `degree6_courses.py` used floating-point numbers for the sets with $`R=\varnothing`$, although they were described as rational. This was corrected, and both programs were run again completely. The numbers of failures did not change; only last digits of some printed values did. The reviewer of ANS-667 confirmed the correction and obtained the saved outputs of both programs again, also for $`n=8`$.
- Codex, report [ANS-667](../../reviews/ANS-667-codex-sync-deg8.md): the review of the chain of complete graphs. It confirmed the value $`\frac{324107}{3858720}`$ and the number 35 by a proof and with a separate exact program. The draft also had the mean of 200 simulated runs. The reviewer found that the simulation left out some callers. The simulation, which was never published, was removed; the upper bound for the mean replaces it.
- Codex, report [ANS-672](../../reviews/ANS-672-codex-sync-069v3-confirm.md): the confirmation review of the end of Section 6, from the upper bound for the mean on, of `degree8_mean.py`, and of the other sentences that version 3 adds. It found the bound and the statement on maximum degree seven proved, computed the values of $`\sigma`$ and $`\sigma'`$ again with a separate exact program, for complete graphs with three to eight vertices, and asked for no change.

## Changes

- 2026-12-26 (correction, no new version), after an audit by OpenAI Codex ([ANS-796](../../reviews/ANS-796-codex-audit-067.md)): the abstract and `README.md` state the condition $`n\ge3`$, which the text assumes from Section 1 on. For $`n=2`$ one round is needed, more than $`\frac43n-2=\frac23`$. No theorem or proof changed.
- Version 3 (2026-12-25): the chain of complete graphs at the end of Section 6, with the programs `degree8_chain.py` and `degree8_mean.py`; one sentence in the first open question; two rows of the table in Section 5; the status, Section 7 and `README.md`. The theorems, the proofs, Sections 1 to 4 and the older programs are unchanged.
- Version 2 (2026-12-25): Theorem 4 with its proof in Section 4.1, Theorem 5 with its proof in Section 4.2, seven programs with their outputs, four more web searches. The abstract, the text after the theorems and the range for the best constant in Section 1, the limits of the tests, and the open questions were changed accordingly. Theorems 1, 2 and 3, their proofs and the older programs are unchanged.
- Version 1 (2026-12-25): first public version.

## References

- [ACMW] H. Acan, A. Collevecchio, A. Mehrabian, N. Wormald, On the push&pull protocol for rumour spreading, arXiv:1411.0948.
- [GNW] G. Giakkoupis, Y. Nazari, P. Woelfel, How asynchrony affects rumor spreading time, *PODC 2016*. Only the abstract was read.
- [M] A. Mehrabian, *Diameter and Rumour Spreading in Real-World Network Models*, PhD thesis, University of Waterloo, 2015.
- [N] Y. Nazari, *Analysis of Asynchronous and Synchronous Rumor Spreading Protocols*, thesis, University of Calgary, 2016.
