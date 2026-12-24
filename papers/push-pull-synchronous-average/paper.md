# The largest average time of synchronous push&pull rumour spreading: trees, and a linear bound for all graphs

2026-12-25 (version 1)

> **Status.** AMR-2026-069, a sequel of [AMR-2026-066](../push-pull-guaranteed-time/paper.md) and the synchronous counterpart of [AMR-2026-049](../push-pull-slowest-graph/paper.md). Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed a working note in Japanese in [ANS-642](../../reviews/ANS-642-codex-sync-tree.md) and found its three theorems proved. The two changes of presentation that it suggested were made (Section 7). A confirmation review, [ANS-653](../../reviews/ANS-653-codex-sync-confirm.md), of the rewritten Lemma 1, formula (3.1), the last paragraph of Section 4, which was added after the first report, and the English statements of the theorems found no error. The other parts of the English text were not reviewed separately. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 6).

## Abstract

In the synchronous push&pull protocol all vertices of a connected graph with $`n`$ vertices call a random neighbour at the same time, once in every round, and a rumour known to one of the two before the round is then known to both. Acan, Collevecchio, Mehrabian and Wormald proved that the expected number of rounds until all vertices know the rumour is less than $`4.6n`$, and asked for the best constant. In AMR-2026-066 we conjectured that the maximum is $`\frac43n-2`$, the value of the path. We prove this for trees, with equality only for a path started at an end. For all connected graphs we prove the bound $`1.651\,n`$, and for the protocol that uses only pull operations the bound $`2n-3`$, which is attained. In exact arithmetic the conjecture holds for all connected graphs with $`3\le n\le8`$. For graphs with cycles it remains open.

## 1. Results

Let $`G`$ be a connected simple graph with $`n\ge3`$ vertices, and let $`d(v)`$ be the degree of $`v`$. At the start only the vertex $`s`$ knows the rumour. In every round each vertex calls a uniformly random neighbour, all calls are independent, and they take place at the same time. In the *push&pull* protocol both ends of a call know the rumour after the round if at least one of them knew it before the round. In the *pull only* protocol only the caller can learn it. Let $`T_s`$ be the number of rounds until all vertices know the rumour.

**Theorem 1.** *If $`G`$ is a tree, then for push&pull $`\mathbb E\,T_s\le\frac43n-2`$ for every $`s`$. Equality holds exactly if $`G`$ is a path and $`s`$ is one of its ends.*

**Theorem 2.** *For every connected graph and every $`s`$, for push&pull,*

```math
\mathbb E\,T_s\le\Bigl(\frac85+\kappa\Bigr)(n-1)-\frac35d(s),\qquad\kappa=\bigl(1-\sqrt{3/5}\bigr)^2 .
```

*The coefficient of $`n-1`$ is $`\frac{16}5-2\sqrt{3/5}=1.65080\ldots`$.*

**Theorem 3.** *For every connected graph and every $`s`$, for pull only, $`\mathbb E\,T_s\le2(n-1)-d(s)\le2n-3`$. The value $`2n-3`$ is attained by a path started at an end.*

**Computation.** *For all 12,111 connected graphs with $`3\le n\le8`$, one per isomorphism class, the largest value of $`\mathbb E\,T_s`$ for push&pull is $`\frac43n-2`$, and only the path has it.* This was computed in rational arithmetic, see Section 5.

The largest value over $`s`$ is denoted by $`\mathrm{ast}_{\mathrm s}(G)`$ in [ACMW] and in AMR-2026-066. Theorem 1 and the computation confirm Conjecture 1.4 of AMR-2026-066, $`\mathrm{ast}_{\mathrm s}(G)\le\frac43n-2`$ with equality only for the path, for trees and for $`n\le8`$. In general the best constant $`c`$ in $`\mathrm{ast}_{\mathrm s}(G)\le cn`$ now lies between $`\frac43`$ and $`1.651`$, by the path and Theorem 2.

Theorems 1, 2 and 3 are the synchronous counterparts of Theorems 1.1, 1.3 and 1.4 of AMR-2026-049. The proof of Theorem 1 is different. The proofs of Theorems 2 and 3 have the same structure as there; what is new is that several vertices can learn the rumour in the same round (Lemma 3).

## 2. Trees: proof of Theorem 1

We take $`s`$ as the root. A vertex with a child is called internal. For an internal vertex $`u`$ let $`M_u`$ be the number of rounds from the round in which $`u`$ learns the rumour until all children of $`u`$ know it. A child learns the rumour after its parent. So the round in which a vertex learns the rumour is the sum of the waiting times along the path from the root, and each waiting time is at most the corresponding $`M_u`$. Hence

```math
T_s\le\sum_{u\ \text{internal}}M_u .\tag{2.1}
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
\delta(R)=\sum_{x\in R}\frac{x\,p_x}3+\frac D3\,\mathbb P(\text{all children in }R\text{ learn the rumour}).\tag{2.2}
```

Let $`P_0`$ be the probability that none of them learns it. Suppose that $`g(R')\le\Phi(R')+\varepsilon`$ with $`\varepsilon\ge0`$ for all lists $`R'\ne\varnothing`$ that can remain when at least one child has learned the rumour. From $`g(R)=1+P_0\,g(R)+\sum_{R'}\mathbb P(R')\,g(R')`$ we get

```math
g(R)\le\Phi(R)+\varepsilon+\frac{1-\delta(R)}{1-P_0} .\tag{2.3}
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
\mathbb E\,T_s=\Phi_c(\lbrace s\rbrace)+\mathbb E\sum_S\frac{1-D_c(S)}{p(S)},\qquad\Phi_c(\lbrace s\rbrace)=(1+c)(n-1)-c\,d(s),\tag{3.1}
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
L(S)=\frac{eN}{e+N+1}-\frac35N\le\kappa e,\qquad\kappa=\max_{x\ge0}\Bigl(\frac x{1+x}-\frac35x\Bigr)=\bigl(1-\sqrt{3/5}\bigr)^2 .\tag{4.1}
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
| `pull_equality.py`, rational | the value $`2n-3`$ for the two graphs of Sections 1 and 4, $`4\le n\le8`$ | the start $`x_2`$: not the value $`2n-3`$ |

The largest values of the exact computation are as follows. The second row is the largest value of $`\mathrm{ast}_{\mathrm s}`$ for a graph that is not a path.

| $`n`$ | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|
| path | $`2`$ | $`\frac{10}3`$ | $`\frac{14}3`$ | $`6`$ | $`\frac{22}3`$ | $`\frac{26}3`$ |
| largest other value | $`\frac32`$ | $`\frac{29}{11}`$ | $`\frac{91}{22}`$ | $`\frac{361}{66}`$ | $`\frac{449}{66}`$ | $`\frac{179}{22}`$ |

**Limits of these tests.** The control of `local.py` detects only the two cases of equality. Graphs with at most seven vertices hardly test the charging argument; `charge.py` does, but there the sum of the positive losses was at most $`0.0280(n-1)`$, while $`\kappa=0.0508\ldots`$. The programs do not compute $`\mathbb E M_u`$ for $`D\ge21`$. The reviewer did this with a separate exact program and another formula, for 29,665 lists of two children, partly with $`D\ge21`$, and for 200 further lists with $`D\ge21`$, and found no failure (ANS-642, Section 4.3). They also compared `exact.py` with a separate program that lists all calls of a round, for all 141 connected graphs with $`3\le n\le6`$ and eight graphs with eight vertices, without a difference. They did not repeat the whole computation for $`n=8`$, and nobody has checked separately that the list of graphs is complete; it is the file of AMR-2026-049, and its numbers of graphs are $`2,6,21,112,853,11117`$.

## 6. Earlier work and open questions

[ACMW, Theorem 2] states $`\mathrm{ast}_{\mathrm s}(G)\lt4.6n`$, and their Open problem 3 asks for the best constants. The value $`\frac43n-2`$ of the path is also from [ACMW]. The sentence there that "this is the worst case" is about the start vertex in the path, not about the path among all graphs. The thesis [M] has the bound as $`O(n)`$ and the same question as Open problem 6.5.

Theorem 3 is close to the proof in [ACMW, Section 3.5]. That proof uses only pull operations, too. It shows that the mean remaining time is at most $`(2+\alpha)m-2b`$ if $`m`$ vertices do not know the rumour and $`b`$ of them have a neighbour that knows it, with $`\alpha=\frac{\sqrt e}{\sqrt e-1}=2.5414\ldots`$. Theorem 3 replaces this by $`2m-b`$. The difference in the proof is that we take the mean decrease over all vertices of $`B`$.

On 2026-12-25 we made ten web searches, for results on the slowest graph, for trees, for improvements of $`4.6n`$ and for pull only. In the database OpenAlex we looked at the 44 works that cite one of the three versions of [ACMW] there: we read all titles, and for the 32 works with an abstract the sentences with words such as "tree", "worst case" or "linear". We also searched the arXiv by titles, and searched the theses [M] and [N] and eight sets of slides and notes by Mehrabian for such words. We found no result that contains one of the three theorems, and no better general bound than $`4.6n`$. The search was not exhaustive. We did not read the journal version of [ACMW] or the text of [GNW], only their abstracts, and we did not use Google Scholar. We do not claim novelty.

**What remains open.**

- Conjecture 1.4 of AMR-2026-066 for graphs with cycles and at least nine vertices. For $`n=9`$ there is only the floating-point computation in AMR-2026-066.
- In Lemma 3 the number $`\frac35`$ is the best possible for pull only: if both vertices of $`B`$ have one neighbour in $`S`$, are adjacent, and have one common neighbour in $`R`$ and no other neighbours, then $`D_c=\frac23+\frac59c`$. So a better constant needs the push operations, or several rounds at once.
- The sum (2.1) has no direct analogue for graphs with cycles. For a spanning tree the degrees are still those of $`G`$, and their sum need not be linear in $`n`$.
- All graphs with equality in Theorem 3.

## 7. Provenance

- Claude: the theorems, the proofs, the programs and this text, except as stated next.
- [ACMW]: the question, the value for the path, and a potential of the same form for pull only.
- Codex, report [ANS-642](../../reviews/ANS-642-codex-sync-tree.md): the review of the working note. It found the three theorems proved. From this report are the exact argument for $`\sigma\ge20`$ in Lemma 1, the factorisation of $`f(p,p)-1`$, the words after (3.1) about the sets that are counted, the explicit form of the equality argument in Theorem 1, the value $`\frac3{20}`$ in the example after the proof of Theorem 2, and the complete graph with three vertices in Section 4. It ran the programs again, except `exact.py` for $`n=8`$ and `pull_equality.py`, which was added later, and obtained the saved outputs.
- Codex, report [ANS-653](../../reviews/ANS-653-codex-sync-confirm.md): the confirmation review. It found Lemma 1 in its new form, formula (3.1) and the last paragraph of Section 4 proved, and the statements of the three theorems the same as in the reviewed note. It obtained the saved output of `pull_equality.py` and confirmed the values with a separate program. It asked for no change.

## References

- [ACMW] H. Acan, A. Collevecchio, A. Mehrabian, N. Wormald, On the push&pull protocol for rumour spreading, arXiv:1411.0948.
- [GNW] G. Giakkoupis, Y. Nazari, P. Woelfel, How asynchrony affects rumor spreading time, *PODC 2016*. Only the abstract was read.
- [M] A. Mehrabian, *Diameter and Rumour Spreading in Real-World Network Models*, PhD thesis, University of Waterloo, 2015.
- [N] Y. Nazari, *Analysis of Asynchronous and Synchronous Rumor Spreading Protocols*, thesis, University of Calgary, 2016.
