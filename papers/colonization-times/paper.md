# Colonization times: the star is the slowest tree, the slowest graph of diameter two, and the slowest large graph

2026-12-24 (version 4). Version 4 only adds references to [AMR-2026-038](../colonization-complete-graphs-leaves/paper.md), which proves statement (II) for complete graphs with any numbers of pendant leaves; the theorems and proofs are those of version 3. Version 3 of the same day added Section 8: statement (II) for complete graphs with pendant leaves at which at most one core vertex has more than $`m-1`$ leaves. The old Sections 8 to 11 became Sections 9 to 12. Version 2 of the same day added Section 7, and Theorem 6.4 to Corollary 6.6. Version 1 was not published separately; it had the title "Colonization times on trees and on graphs of diameter two: the star is the slowest".

> **Status.** AMR-2026-024. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed its parts in eight reports. The first report ([ANS-407](../../reviews/ANS-407-codex-colonization.md)) checked an earlier note, found its proofs for trees correct, and contributed Theorem 4.1, the uniqueness argument in Section 5 for diameter at most two, and the constant 2 in Theorem 6.1. The second report ([ANS-420](../../reviews/ANS-420-codex-colon.md)) found the proofs in Sections 2 to 5 correct, including the bridge decomposition and Theorem 1.1. The changes made after it are listed in Section 12; the third report ([ANS-430](../../reviews/ANS-430-codex-colon-L.md)) found them correct, and also Theorem 6.4 and Corollary 6.5. The fourth and the fifth report ([ANS-443](../../reviews/ANS-443-codex-colon-Lprime.md), [ANS-446](../../reviews/ANS-446-codex-colon-Lsecond.md)) found the proof of Theorem 7.1 correct, first for $`n>1{,}500{,}000`$ and then for $`n>300{,}000`$; the fifth filled a small gap in Section 7.8. These reports were about notes from which the new parts were written. The sixth report ([ANS-452](../../reviews/ANS-452-codex-colon-v2-confirm.md)) confirmed the version 2 text, including Corollary 6.6, the simplified condition (7.6), and the interval programs. The seventh report ([ANS-464](../../reviews/ANS-464-codex-colon-conjII.md)) reviewed a note with the results of Section 8. It found them proved after repairs, which it supplied, among them a rigorous certificate for the finite computation; the repairs are in the text. The eighth report ([ANS-489](../../reviews/ANS-489-codex-colon-024v3.md)) checked four points of the text of version 3 and found them correct: Sections 8.1 to 8.3 with the repairs; Section 8.4 with Corollary 8.4 and Theorem 1.3; the control of the rounding errors in the second program, `pendant_product_second.py`; and the statement of the cases that stay open. The other changes of version 3 were not part of this check. After it only one comment in that program and the statements about the review were changed. Version 4 changes no theorem, proof, program or number. It only states, in the first paragraph, the abstract, and Sections 1, 6, 8.5 and 12, that the case of two or more core vertices with at least $`m`$ leaves is settled in AMR-2026-038, and adds the reference. These changes have not been reviewed. The sum bound for trees (the outer inequality of Proposition 3.4) and Theorem 4.1 are also proved in Lean 4. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 11 lists what was searched.

## Abstract

One vertex of a connected graph with $`n`$ vertices is occupied. In each step a uniformly random vertex is chosen; if it is occupied, it occupies a uniformly random neighbour. The colonization time is the expected number of steps until all vertices are occupied. Kopfová and Tkadlec observed that among undirected graphs the star was the slowest they found, and left the identification of the slowest graph open. We prove that the star is the unique slowest graph among all trees, among all graphs of diameter at most two, and in a common generalization of the two classes: all graphs whose pieces, after cutting at bridges, have diameter at most two. The bound holds for every starting vertex. In the continuous-time version of the process it holds for the distribution of the completion time, not only for its mean. For the mean, we also prove that the star is the unique slowest graph among all connected graphs with more than 300,000 vertices, for every starting vertex; the proof uses a few numerical inequalities that were checked in interval arithmetic. For all connected graphs we state a combinatorial conjecture that would give the bound for every number of vertices. By computation it holds for all graphs with at most eight vertices (at most seven in exact arithmetic), and we prove it for complete graphs $`K_m`$ with pendant leaves in which at most one vertex of $`K_m`$ has more than $`m-1`$ leaves, and for all graphs that are composed of such pieces and pieces of diameter at most two by bridges. For these graphs the bound again holds for the distribution of the completion time in continuous time. The case of two or more vertices with at least $`m`$ leaves is settled in the separate report AMR-2026-038. For the mean on general graphs, the range from 9 to 300,000 vertices remains open.

## 1. The model and the results

Let $`G`$ be a connected simple graph with $`n\ge2`$ vertices, $`N=n-1`$, $`d(x)`$ the degree of $`x`$, and $`H_k=\sum_{i=1}^k1/i`$. Let $`T(G,v)`$ be the expected number of steps until all vertices are occupied, when only $`v`$ is occupied at the start. This is the Moran birth–death process in the limit of infinite fitness [KT], and also the sequential push protocol for spreading a rumour.

In continuous time every occupied vertex sends to a uniformly random neighbour at rate one. Let $`\tau(G,v)`$ be the completion time. Letting all $`n`$ vertices ring at rate one gives $`T(G,v)=n\,\mathbb E\,\tau(G,v)`$.

For the star $`K_{1,N}`$ and every starting vertex, $`T=nNH_N`$. This value is displayed in the proof of [KT, Theorem 12].

A *bridge* is an edge whose removal disconnects $`G`$. Remove all bridges, and let $`B`$ be a component of what remains. The *piece* of $`B`$ is the graph $`B^+`$ formed by $`B`$ and one pendant leaf for every bridge at a vertex of $`B`$. Let $`\mathcal D`$ be the class of connected graphs all of whose pieces have diameter at most two. The leaves count here: it is not enough that the components $`B`$ have diameter at most two.

- Every tree is in $`\mathcal D`$: its pieces are stars.
- Every graph of diameter at most two is in $`\mathcal D`$ (Lemma 3.3).

**Theorem 1.1.** *Let $`G\in\mathcal D`$ have $`n\ge2`$ vertices, and let $`v`$ be a vertex. Then*

1. *$`\tau(G,v)\le_{\rm st}\max(E_1,\dots,E_N)`$ with independent exponential variables $`E_i`$ of mean $`N`$. The right side has the law of $`\tau(K_{1,N},\cdot)`$.*
2. *$`T(G,v)\le n(n-1)H_{n-1}`$, with equality if and only if $`G`$ is a star.*

Part 1 is about the continuous-time variable $`\tau`$. The relation $`T=n\,\mathbb E\,\tau`$ carries over the mean, but not the stochastic order, to the number of discrete steps.

In particular the star is the unique slowest tree and the unique slowest graph of diameter at most two, for every starting vertex.

**Theorem 1.2.** *Let $`G`$ be a connected graph with $`n>300{,}000`$ vertices that is not a star. Then $`T(G,v)<n(n-1)H_{n-1}`$ for every vertex $`v`$.*

This is proved in Section 7 (as Theorem 7.1). Unlike Theorem 1.1 it concerns only the mean.

**Theorem 1.3.** *Let $`G`$ be a connected graph with $`n\ge2`$ vertices in which every piece has diameter at most two or is a complete graph $`K_m`$, $`m\ge3`$, with pendant leaves, where at most one vertex of $`K_m`$ has more than $`m-1`$ leaves. Then the stochastic bound of Theorem 1.1(1) and the inequality $`T(G,v)\le n(n-1)H_{n-1}`$ hold for $`G`$ and every vertex $`v`$.*

This is part of Corollary 8.4. The proof uses a finite computation with rigorous rounding. We do not discuss equality here. The condition on the number of leaves is not needed: the separate report [AMR-2026-038](../colonization-complete-graphs-leaves/paper.md) proves (II) for every complete graph $`K_m`$, $`m\ge3`$, with any numbers of pendant leaves, and so the bounds of Theorem 1.3 without this condition. Its proof uses Proposition 8.1 and Corollary 8.3 below.

## 2. Occupation orders

Write $`o_S(x)`$ for the number of neighbours of $`x`$ outside $`S`$, and

```math
A(S)=\sum_{x\in S}\frac{o_S(x)}{d(x)}
```

for the total rate at which the occupied set $`S`$ grows. An *admissible order* is an order $`v_1,\dots,v_n`$ of the vertices in which each $`v_k`$ with $`k\ge2`$ has an earlier neighbour. Put $`S_k=\lbrace v_1,\dots,v_k\rbrace`$ and $`A_k=A(S_k)`$ for $`1\le k\le N`$. The vertex $`v_{k+1}`$ is *born at stage* $`k`$.

Given the order in which the vertices are occupied, the waiting times are independent and exponential with rates $`A_1,\dots,A_N`$. We consider two statements about a graph $`G`$.

- **(I)** For every admissible order, $`\displaystyle\sum_{k=1}^N\frac1{A_k}\le NH_N`$.
- **(II)** For every admissible order and every set $`J`$ of $`j`$ stages, $`\displaystyle\prod_{k\in J}A_k\ge\frac{j!}{N^j}`$.

**Lemma 2.1.** *Let $`a_1\ge\dots\ge a_h>0`$ and $`b_1\ge\dots\ge b_h>0`$ satisfy $`\prod_{i\le k}a_i\le\prod_{i\le k}b_i`$ for all $`k\le h`$. Let $`Z_i`$ be independent exponential variables of mean one. Then $`\sum a_iZ_i\le_{\rm st}\sum b_iZ_i`$, and $`\sum a_i\le\sum b_i`$.*

*Proof.* First let $`h=2`$ and fix the product $`a_1a_2=P`$. Put $`a_1=\sqrt P e^s`$, $`a_2=\sqrt Pe^{-s}`$, $`w=t/\sqrt P`$ with $`s,t>0`$. Then

```math
\Pr(a_1Z_1+a_2Z_2>t)=e^{-w\cosh s}\,\frac{\sinh(s+\delta)}{\sinh s},\qquad\delta=w\sinh s,
```

and the derivative of its logarithm in $`s`$ is $`(\delta\cosh\delta-\sinh\delta)/(\sinh(s+\delta)\sinh s)\ge0`$. So the sum decreases stochastically when the two logarithms are averaged with weights $`\lambda,1-\lambda`$. It increases when a mean increases, and both facts survive adding independent variables. The hypothesis says that $`(\log a_i)`$ is weakly majorized by $`(\log b_i)`$. Hence $`(\log a_i)`$ is reached from $`(\log b_i)`$ by finitely many such averagings followed by decreases [MO]. The last claim follows by taking means. $`\square`$

This is a known type of result for the so-called $`p`$-larger order; we include the short proof.

**Lemma 2.2.** *(II) implies (I), and (II) implies $`\tau(G,v)\le_{\rm st}\max(E_1,\dots,E_N)`$ for every $`v`$.*

*Proof.* The maximum of $`N`$ independent exponential variables of mean $`N`$ is a sum of independent exponential variables of means $`N/1,\dots,N/N`$. The product of the $`k`$ largest of these means is $`N^k/k!`$. By (II) the product of any $`k`$ of the means $`1/A_i`$ is at most this. Apply Lemma 2.1 to every order, and average over the orders. $`\square`$

## 3. Cutting at bridges

**Lemma 3.1.** *Let $`M\ge1`$ and $`c\ge1`$ be integers.*

1. *$`MH_M+(c+1)H_c\le(M+c)H_{M+c}`$, with equality only for $`M=1`$.*
2. *For $`0\le a\le M`$ and $`0\le b\le c`$, $`\displaystyle\binom{a+b}{b}M^a(c+1)^b\le(M+c)^{a+b}`$.*

*Proof.* (1) Let $`D(M)`$ be the right side minus the left side. Then $`D(1)=0`$ and $`D(M+1)-D(M)=H_{M+c}-H_M>0`$.

(2) The cases $`a=0`$ and $`b=0`$ are clear, so let $`a,b\ge1`$. For real $`M>0`$ the quotient $`(M+c)^{a+b}/M^a`$ is smallest at $`M=ac/b`$, with value $`c^b(a+b)^{a+b}/(a^ab^b)`$. So it suffices that

```math
\Bigl(1+\frac1c\Bigr)^b\,p(a)\le1,\qquad p(a)=\binom{a+b}b\frac{a^ab^b}{(a+b)^{a+b}} .
```

Since $`c\ge b`$, the first factor is at most $`(1+1/b)^b=1/p(1)`$. And $`p`$ is decreasing, because

```math
\frac{p(a+1)}{p(a)}=\frac{(1+1/a)^a}{(1+1/(a+b))^{a+b}}\le1 .\qquad\square
```

Let $`xw`$ be a bridge of $`G`$, and let $`G_1\ni x`$ and $`G_2\ni w`$ be the two sides, with $`m_1`$ and $`m_2`$ vertices. Let $`G_1^+`$ be the subgraph induced by $`V(G_1)\cup\lbrace w\rbrace`$, and $`G_2^+`$ the one induced by $`V(G_2)\cup\lbrace x\rbrace`$. In $`G_1^+`$ the vertex $`w`$ is a leaf, and in $`G_2^+`$ the vertex $`x`$ is a leaf.

**Proposition 3.2 (bridges).** *If (II) holds for $`G_1^+`$ and $`G_2^+`$, then it holds for $`G`$. The same is true for (I).*

*Proof.* If $`m_1=1`$ then $`G=G_2^+`$, and if $`m_2=1`$ then $`G=G_1^+`$. So let $`m_1,m_2\ge2`$. The assumptions are symmetric in the two sides, so we may let the order start in $`G_1`$. Then $`w`$ is born after $`x`$, and the first vertex of $`G_2`$ is $`w`$.

The order restricted to $`G_1^+`$ is admissible. The order restricted to $`G_2^+`$ is admissible and starts with $`x,w`$. Every vertex of $`G_1`$ has the same neighbours in $`G_1^+`$ as in $`G`$, and every vertex of $`G_2`$ has the same neighbours in $`G_2^+`$ as in $`G`$. Therefore, at every stage $`k`$ of $`G`$:

- $`A_k\ge A^{(1)}(S_k\cap V(G_1^+))`$, where $`A^{(1)}`$ is the rate in $`G_1^+`$; if $`w`$ is occupied it contributes nothing there, since $`x`$ is occupied.
- If $`w\in S_k`$, then $`A_k\ge A^{(2)}(S_k\cap V(G_2^+))`$, where $`A^{(2)}`$ is the rate in $`G_2^+`$; here $`x`$ contributes nothing.

Use the first bound when the vertex born is in $`V(G_1^+)`$. These are $`m_1`$ stages, and they correspond to all stages of $`G_1^+`$. Use the second bound when it is in $`V(G_2)\setminus\lbrace w\rbrace`$. These are $`m_2-1`$ stages, and they correspond to the stages of $`G_2^+`$ after the first. The first stage of $`G_2^+`$ has rate 1.

Put $`M=m_1`$ and $`c=m_2-1`$, so $`N=M+c`$. For (I) we get

```math
\sum_k\frac1{A_k}\le MH_M+\bigl((c+1)H_{c+1}-1\bigr)=MH_M+(c+1)H_c\le NH_N .
```

For (II), let $`J`$ contain $`a\le M`$ stages of the first kind and $`b\le c`$ of the second. Then

```math
\prod_{k\in J}A_k\ge\frac{a!}{M^a}\cdot\frac{b!}{(c+1)^b}\ge\frac{(a+b)!}{(M+c)^{a+b}}
```

by Lemma 3.1(2). $`\square`$

**Lemma 3.3.** *(a) A connected graph in which every bridge has a leaf as an endpoint is equal to one of its pieces. (b) If $`xw`$ is a bridge and $`G\in\mathcal D`$, then $`G_1^+,G_2^+\in\mathcal D`$. (c) A graph of diameter at most two is in $`\mathcal D`$.*

*Proof.* (a) For $`n=2`$ this is clear. For $`n\ge3`$, deleting the bridges cuts off only leaves, and what remains is connected; its piece is $`G`$. (b) The pieces of $`G_1^+`$ are pieces of $`G`$, and possibly the piece of the leaf $`w`$, which is a single edge. The same holds for $`G_2^+`$. (c) If a bridge $`xw`$ had no leaf as an endpoint, a neighbour of $`x`$ other than $`w`$ and a neighbour of $`w`$ other than $`x`$ would be at distance three. So $`G`$ is a piece by (a), and its other pieces are single edges. $`\square`$

**Trees directly.** For trees there is a shorter proof of (I), with a sharper bound.

**Proposition 3.4.** *Let $`G`$ be a tree, and let $`c(x)`$ be the number of children of $`x`$ when $`G`$ is rooted at $`v_1`$. For every admissible order*

```math
\sum_{k=1}^N\frac1{A_k}\le\sum_{x:\,c(x)\ge1}d(x)H_{c(x)}\le NH_N .
```

*Proof.* If $`v_{k+1}`$ is a child of $`x`$, and $`r`$ children of $`x`$ are not yet occupied at stage $`k`$, then $`A_k\ge r/d(x)`$. For the children of $`x`$ the number $`r`$ runs through $`c(x),\dots,1`$. This gives the first inequality. Here $`d(v_1)=c(v_1)`$, $`d(x)=c(x)+1`$ for $`x\ne v_1`$, and $`\sum c(x)=N`$. Starting from the term $`c(v_1)H_{c(v_1)}`$, add the other terms one at a time with Lemma 3.1(1). $`\square`$

## 4. Diameter at most two

**Theorem 4.1 (Codex).** *Let $`G`$ have diameter at most two, and let $`S`$ be a nonempty proper subset of $`V(G)`$. Then*

```math
A(S)\ge\frac{n-|S|}{n-1}.
```

*Proof.* Put $`s=|S|`$. If every vertex outside $`S`$ has a neighbour in $`S`$, each of them is occupied at rate at least $`1/N`$, and the claim follows. Otherwise some $`y\notin S`$ has no neighbour in $`S`$. Every $`x\in S`$ has a common neighbour with $`y`$, and this neighbour is not in $`S`$. So $`o_S(x)\ge1`$ for all $`x\in S`$, and $`d(x)\le s-1+o_S(x)\le s\,o_S(x)`$. Hence $`A(S)\ge\sum_{x\in S}1/s=1`$. $`\square`$

**Corollary 4.2.** *(II) holds for every graph of diameter at most two.*

*Proof.* At stage $`k`$ we have $`A_k\ge(n-k)/N`$. For $`j`$ stages the numbers $`n-k`$ are distinct positive integers, so their product is at least $`j!`$. $`\square`$

The pointwise bound is false in general: for the path with four vertices, occupied from an end, the second rate is $`1/2<2/3`$.

## 5. Proof of Theorem 1.1

**The bounds.** We show (II) for all $`G\in\mathcal D`$ by induction on $`n`$. If every bridge of $`G`$ has a leaf as an endpoint, $`G`$ is one of its pieces by Lemma 3.3(a), so it has diameter at most two, and Corollary 4.2 applies. Otherwise take a bridge without a leaf. Then $`m_1,m_2\ge2`$, so $`G_1^+`$ and $`G_2^+`$ have fewer vertices than $`G`$. They are in $`\mathcal D`$ by Lemma 3.3(b), and Proposition 3.2 applies. Lemma 2.2 gives part 1 and the inequality in part 2.

**Equality.** Stars attain the bound. Let $`G\in\mathcal D`$ not be a star; in particular $`n\ge4`$, or $`G`$ is a triangle.

*Case 1: $`G`$ has a bridge without a leaf.* Start in $`G_1`$ by naming the sides suitably. In the proof of Proposition 3.2 we have $`M=m_1\ge2`$ and $`c\ge1`$, so Lemma 3.1(1) is strict. Every order has $`\sum1/A_k<NH_N`$.

*Case 2: $`G`$ has diameter at most two.* We claim that there are two vertices of degree at least two whose removal, one at a time, leaves $`G`$ connected. If $`G`$ has no cut vertex and $`n\ge3`$, all vertices have this property. If $`c`$ is a cut vertex, two vertices in different components of $`G-c`$ can only have $`c`$ as a common neighbour, so $`c`$ is adjacent to all other vertices. Then every other vertex can be removed, and since $`G`$ is not a star, some edge joins two of them. This proves the claim.

Let $`y\ne v`$ be one of the two vertices. Some admissible order starting at $`v`$ has $`y`$ as its last vertex, and it has positive probability. Its last rate is $`\sum_{x\sim y}1/d(x)\ge2/N>1/N`$. All other rates satisfy Theorem 4.1. So this order has $`\sum1/A_k<NH_N`$, and the mean is strictly smaller than $`NH_N`$. $`\square`$

## 6. All connected graphs

**Theorem 6.1.** *For every connected graph $`G`$ and every vertex $`v`$,*

```math
T(G,v)\le n(n-1)\bigl(\ln n+2\ln\ln n+O(1)\bigr),
```

*with a constant that does not depend on $`G`$ and $`v`$. So the star is optimal up to a factor $`1+O(\ln\ln n/\ln n)`$.*

The bound in [KT] is $`4n^{5/2}+o(n^{5/2})`$. The order $`n^2\log n`$ is not new: it follows from the argument of Feige, Peleg, Raghavan and Upfal [FPRU, Theorem 2.1] for the synchronous protocol, whose main step (1) below is taken from there. For the synchronous protocol the sharp leading constant is also known: a time $`(1+o(1))\,n\ln n`$ suffices with probability $`1-o(1)`$ [S, Theorem 3.9; ES]. We give the short proof for the present process.

*Proof (the constant 2 is due to Codex).* Attach to every directed edge $`(x,y)`$ an independent exponential variable of mean $`d(x)`$. The first-passage times with these variables have the law of the occupation times. Fix $`y\ne v`$ and a shortest path $`v=x_0,\dots,x_L=y`$. The occupation time of $`y`$ is at most $`S_y=\sum_{i<L}d(x_i)Z_i`$ with independent $`Z_i`$ of mean one. A vertex outside the path has at most three neighbours on it. So

```math
\sum_{i<{}L}d(x_i)\le3(n-L-1)+2(L-1)+1\le3N. \qquad\text{(1)}
```

For independent $`Z_1,Z_2`$ and a convex increasing function $`\phi`$, the mean of $`\phi(a_1Z_1+a_2Z_2)`$ is, for fixed $`a_1+a_2`$, a convex symmetric function of $`a_1-a_2`$. All coefficients are at most $`N`$. Moving pairs of coefficients apart until one of them is $`0`$ or $`N`$, we get $`\mathbb E\phi(S_y)\le\mathbb E\phi(Z)`$, where $`Z`$ is a sum of three independent exponential variables of mean $`N`$. With $`\phi(z)=(z-t+N)_+`$ and $`t\ge N`$,

```math
\Pr(S_y>t)\le\frac{\mathbb E(Z-t+N)_+}{N}=e^{1-t/N}\Bigl(\frac{t^2}{2N^2}+\frac tN+\frac32\Bigr).
```

Sum over the $`N`$ vertices $`y`$ and integrate over $`t\ge t_0=Nx_0`$:

```math
\frac{\mathbb E\,\tau}{N}\le x_0+Ne^{1-x_0}\Bigl(\frac{x_0^2}2+2x_0+\frac72\Bigr).
```

For $`x_0=\ln N+2\ln\ln N`$ and large $`N`$ the last term is bounded. $`\square`$

For $`n>300{,}000`$ the bound $`T(G,v)\le n(n-1)H_{n-1}`$ holds without an error term, by Theorem 7.1.

**Conjecture 6.2.** *(II) holds for every connected graph.*

By Lemma 2.2 this would give Theorem 1.1(1) and the inequality of Theorem 1.1(2) for all connected graphs. Theorem 7.1 proves the inequality for the mean when $`n>300{,}000`$, but not the conjecture. Section 8 proves the conjecture for a family of graphs of diameter three. By Proposition 3.2 it is enough to prove it for graphs in which every bridge has a leaf as an endpoint, that is, for graphs without bridges to which pendant leaves are attached.

**Proposition 6.3.** *Suppose that (II) fails for some graph, order and set $`J`$, and choose these with $`j=|J|`$ as small as possible among all graphs and orders. Let $`k`$ be the first stage in $`J`$. Then $`A_k<j/N`$, at least two unoccupied vertices have a neighbour in $`S_k`$, $`j\ge3`$, and the graph has diameter at least three.*

*Proof.* If $`A_k\ge j/N`$, then $`J\setminus\lbrace k\rbrace`$ is a counterexample with $`j-1`$ stages. So $`A_k<j/N`$.

Suppose that $`w`$ is the only unoccupied vertex with a neighbour in $`S=S_k`$. Let $`s=|S|`$, let $`U`$ be the complement of $`S`$, $`u=|U|`$, and let $`E\ge1`$ be the number of neighbours of $`w`$ in $`S`$. These neighbours have degree at most $`s`$, so $`A_k\ge E/s`$. The next vertex born is $`w`$, and afterwards the vertices of $`S`$ contribute nothing. Let $`G'`$ be the graph induced by $`U`$ with $`E`$ leaves attached to $`w`$. It is connected and has $`a+1`$ vertices, where $`a=u+E-1`$. Occupy $`G'`$ in the order: one leaf, $`w`$, the other leaves, then the rest of $`U`$ as in the given order. The degree of $`w`$ is the same in $`G'`$ as in $`G`$, so the later rates in $`G`$ are the rates of $`G'`$ after this prefix. Since $`j`$ is smallest, the product of $`A_i`$ over $`J\setminus\lbrace k\rbrace`$ is at least $`(j-1)!/a^{j-1}`$.

Put $`\delta=s-E\ge0`$. Then $`N=a+\delta`$, and $`N^j\ge a^{j-1}(a+j\delta)`$. All stages of $`J`$ are among the last $`u`$ stages, so $`j\le u`$ and $`a\ge j+E-1`$. Hence

```math
E(a+j\delta)-js\ge E(j+E-1)+Ej\delta-jE-j\delta=(E-1)(E+j\delta)\ge0 .
```

So $`EN^j\ge js\,a^{j-1}`$, and the product over $`J`$ is at least $`\frac Es\cdot\frac{(j-1)!}{a^{j-1}}\ge\frac{j!}{N^j}`$, a contradiction.

An unoccupied vertex with an occupied neighbour is occupied at rate at least $`1/N`$. So $`A_k\ge2/N`$, and $`j\ge3`$. The last claim is Corollary 4.2. $`\square`$

### Complete graphs with pendant leaves

By Proposition 3.2 the open cases of (I) are graphs without bridges to which pendant leaves are attached. We settle (I) for part of the simplest family of this kind. Let $`m\ge3`$, and attach $`c_1\ge c_2\ge\dots\ge c_m\ge0`$ leaves to the vertices of the complete graph $`K_m`$. We call the vertices of $`K_m`$ the *core*. If $`c_2\ge1`$, the graph has diameter three and is its own piece, so it is not in $`\mathcal D`$. Put

```math
M=m-1,\qquad D=M+c_1,\qquad d_2=M+c_2,\qquad C'=c_2+\dots+c_m,\qquad N=n-1=D+C'.
```

**Theorem 6.4.** *Statement (I) holds for this graph if $`c_2=0`$ or*

```math
\frac{M+c_2}{M-1}+\frac{2H_M}{M+1}\le H_D+1. \qquad\text{(6.1)}
```

**Corollary 6.5.** *If $`c_2\le m-1`$, then (I) holds, for every $`c_1`$. In particular $`T(G,v)\le n(n-1)H_{n-1}`$ for every vertex $`v`$.*

So at most one core vertex may have more than $`m-1`$ leaves, and this one may have any number. For fixed $`m`$ and $`c_2`$, condition (6.1) also holds for all large $`c_1`$. The proof of the corollary uses a finite computation in rational arithmetic. This part gives nothing about (II). Section 8 proves (II) for the graphs of Corollary 6.5, by a different argument, and so contains Corollaries 6.5 and 6.6; Theorem 6.4 is not contained in it.

*Proof of Theorem 6.4.* If $`c_2=0`$, the diameter is at most two, and Corollary 4.2 and Lemma 2.2 apply. Let $`c_2\ge1`$. We may assume that the order starts in the core: if it starts with a leaf and then its neighbour, we exchange these two vertices; the first rate is $`1`$ in both orders, and all later occupied sets are the same.

Let $`h`$ be a core vertex with $`c_1`$ leaves. The other core vertices have degree at most $`d_2`$. Put $`\kappa=D/d_2\ge1`$ and $`a=1+\kappa(M-1)\ge M`$. At a given stage let $`p`$ be the number of occupied core vertices, $`b=m-p`$, $`r`$ the number of unoccupied leaves at $`h`$, and $`R`$ the number of unoccupied leaves at the occupied core vertices other than $`h`$. If $`h`$ is occupied, the rate $`A`$ satisfies

```math
D\,A\ge(b+r)+\kappa\bigl((p-1)b+R\bigr). \qquad\text{(6.2)}
```

We use that $`pb\ge M`$ for $`1\le p\le M`$, and $`(p-1)b\ge M-1`$ for $`2\le p\le M`$. The *final phase* consists of the stages with $`b=0`$. Let $`r_0`$ and $`R_0`$ be the values of $`r`$ and $`R`$ when it begins. Let $`h`$ be the $`p_0`$-th core vertex in the order; if $`p_0=m`$, then $`r_0=c_1`$. We bound the cost $`1/A`$ of each stage.

1. *A core vertex is born, and $`h`$ is not yet occupied* ($`p=1,\dots,p_0-1`$). Here $`A\ge pb/d_2`$, so the cost is at most $`1+c_2/(pb)`$. Since $`\sum_{p=1}^M\frac1{p(m-p)}=\frac{2H_M}m`$, these costs add up to at most $`(p_0-1)+2c_2H_M/m`$.
2. *A core vertex is born, and $`h`$ is occupied.* If $`p=1`$, the cost is at most $`D/(M+r_0)`$. If $`p\ge2`$, it is at most $`D/(r_0+a)`$, by (6.2) and $`b\ge1`$.
3. *A leaf at $`h`$ is born, and $`b\ge1`$.* Then $`DA\ge pb+r\ge M+r`$. Here $`r`$ runs through $`c_1,\dots,r_0+1`$, and the costs add up to at most $`D(H_D-H_{M+r_0})`$.
4. *Another leaf is born, and $`b\ge1`$.* If $`h`$ is not occupied, $`A\ge(pb+1)/d_2`$. If $`h`$ is occupied, then $`p\ge2`$ and $`A\ge((p-1)b+1)/d_2`$. In both cases the cost is at most $`d_2/M`$.
5. *Final phase.* Here $`DA\ge r+\kappa R`$, and we bound the sum of $`D/(r+\kappa R)`$. If a leaf at $`h`$ is born immediately before another leaf, exchange the two. The value of $`r+\kappa R`$ between them changes from $`r-1+\kappa R`$ to $`r+\kappa(R-1)`$, which is not larger. So the sum is largest when the other leaves come first, and it is at most $`\sum_{R=1}^{R_0}\frac D{r_0+\kappa R}+DH_{r_0}`$.

*Case (i): $`p_0=1`$.* The costs in 2 and 3 and the term $`DH_{r_0}`$ in 5 add up to at most

```math
DH_D-\sum_{j=1}^{M-1}\Bigl(\frac D{r_0+j}-\frac D{r_0+a}\Bigr).
```

Let $`t=\min(R_0,M-1)`$. For $`R\le t`$ we have $`\frac D{r_0+\kappa R}\le\frac D{r_0+R}`$, and this is cancelled by the term $`j=R`$. What remains of these terms is $`t\cdot\frac D{r_0+a}\le t\,\frac{d_2}{M-1}`$, since $`a\ge\kappa(M-1)`$. The terms with $`j>t`$ in the sum are not negative, since $`j\le a`$. For $`R\ge M`$ the cost is at most $`\frac D{\kappa R}\le\frac{d_2}M`$. Together with 4, each of the $`C'`$ leaves that are not at $`h`$ contributes at most $`d_2/(M-1)`$, so

```math
\sum_k\frac1{A_k}\le DH_D+C'\,\frac{d_2}{M-1}.
```

*Case (ii): $`p_0\ge2`$.* There are $`M+1-p_0`$ stages in 2, all with $`p\ge2`$. The costs in 1, 2 and 3 and the term $`DH_{r_0}`$ in 5 add up to at most

```math
DH_D-\sum_{j=1}^M\frac D{r_0+j}+(M+1-p_0)\,q+(p_0-1)+\frac{2c_2H_M}m,\qquad q=\frac D{r_0+a}.
```

Let $`t=\min(R_0,M)`$. As before, for $`R\le t`$ the cost $`\frac D{r_0+\kappa R}`$ is cancelled by the term $`j=R`$. The other $`M-t`$ terms $`\frac D{r_0+j}`$ are at least $`q`$, since $`j\le M\le a`$, and at least $`1`$, since $`r_0+j\le c_1+M=D`$. The positive terms $`(M+1-p_0)q+(p_0-1)`$ are a list of $`M`$ numbers, each equal to $`q`$ or $`1`$. So $`M-t`$ of them are cancelled, and at most $`t`$ remain. Each is at most $`\max(q,1)\le\frac{d_2}{M-1}`$. For $`R>M`$ the cost is at most $`d_2/M`$. With 4 we get

```math
\sum_k\frac1{A_k}\le DH_D+C'\,\frac{d_2}{M-1}+\frac{2c_2H_M}m. \qquad\text{(6.3)}
```

So (6.3) holds in both cases. Finally $`NH_N-DH_D=\sum_{j=D+1}^N(H_{j-1}+1)\ge C'(H_D+1)`$. Since $`c_2\le C'`$ and $`m=M+1`$, condition (6.1) shows that the right side of (6.3) is at most $`NH_N`$. $`\square`$

*Proof of Corollary 6.5.* Let $`1\le c_2\le M`$. Condition (6.1) gets weaker when $`c_1`$ grows. If $`c_1=c_2=x`$, the left side minus the right side increases with $`x`$, by $`\frac1{M-1}-\frac1{M+x+1}>0`$ in each step. So for $`M\ge4`$ it is enough to check $`c_1=c_2=M`$, that is,

```math
\frac{2M}{M-1}+\frac{2H_M}{M+1}\le H_{2M}+1 .
```

The left side decreases with $`M`$ and the right side increases, and for $`M=4`$ the two sides are $`\frac72`$ and $`\frac{1041}{280}`$. For $`M=3`$, $`c_2=1`$ and $`c_1=1`$ the two sides of (6.1) are $`\frac{35}{12}`$ and $`\frac{37}{12}`$. The remaining cases in which (6.1) fails are the following.

| $`M`$ | $`c_2`$ | $`c_1`$ | number of graphs |
|---|---|---|---|
| 2 | 1 | 1 to 8 | 16 |
| 2 | 2 | 2 to 28 | 81 |
| 3 | 2 | 2 | 6 |
| 3 | 3 | 3 to 6 | 40 |

For these 143 graphs the largest value of $`\sum1/A_k`$ over all admissible orders was computed in rational arithmetic, and it is at most $`NH_N`$ in each case. The last claim is the mean over the orders. $`\square`$

**Corollary 6.6.** *Let $`G`$ be a connected graph in which every piece has diameter at most two or is a complete graph $`K_m`$, $`m\ge3`$, with pendant leaves and $`c_2\le m-1`$. Then (I) holds for $`G`$, and $`T(G,v)\le n(n-1)H_{n-1}`$ for every vertex $`v`$.*

*Proof.* Induction on $`n`$, as in Section 5. If every bridge of $`G`$ has a leaf as an endpoint, then $`G`$ is one of its pieces by Lemma 3.3(a), and (I) holds by Corollary 4.2 with Lemma 2.2, or by Corollary 6.5. Otherwise take a bridge without a leaf. The pieces of $`G_1^+`$ and $`G_2^+`$ are pieces of $`G`$ or single edges, as in Lemma 3.3(b), so (I) holds for both by induction. Proposition 3.2 gives (I) for $`G`$. $`\square`$

**What is missing in this family.** The case in which two or more core vertices have more than $`m-1`$ leaves and (6.1) fails is not settled for (I) by the results of this paper, apart from the graphs covered by condition (8.1) in Section 8. It is settled in [AMR38]. The constants in (6.3) are not optimal: in the 380 graphs that we computed, the largest value of $`\sum1/A_k`$ minus $`DH_D`$ was at most $`0.45`$ times the sum of the last two terms.

### Two shortcuts that fail

Adding an edge can increase $`T`$: for the cycle with four vertices $`T=12`$, and with one chord, started at an end of the chord, $`T=89/7`$. And there is a graph with six vertices, and a starting vertex, for which no spanning tree, with the degrees of $`G`$ kept as means, gives the bound $`NH_N`$ (the only such pair with $`n\le6`$; there are two with $`n=7`$). So the conjecture cannot be reduced to trees in these ways.

## 7. Large graphs

**Theorem 7.1.** *Let $`G`$ be a connected graph with $`n>300{,}000`$ vertices that is not a star. Then $`T(G,v)<n(n-1)H_{n-1}`$ for every vertex $`v`$.*

So for these $`n`$ the star is the unique slowest graph, for every starting vertex. This is a statement about the mean. It does not give (I) or (II), and it does not give the stochastic order of Theorem 1.1(1). For $`n\le8`$ the same statement is a computation (Section 9). The range $`9\le n\le300{,}000`$ is open. The number $`300{,}000`$ comes from the method: with the division into cases used below, the conditions first hold near $`N=263{,}000`$, and we did not find a way to bring this proof near the range of the computations.

**Plan.** Let $`h`$ be a vertex of largest degree $`D`$. If $`D`$ is close to $`N`$, we wait until $`h`$ is occupied and compare the time after that with a star with $`D`$ leaves; the comparison gains about $`\ln N`$ for each vertex that is not a neighbour of $`h`$, and this pays for the time to reach $`h`$ and for these vertices. If $`D\le0.6N`$, a union bound over shortest paths is enough.

### 7.1 Notation

We use the first-passage times of Section 6: independent exponential variables $`W_{xy}`$ of mean $`d(x)`$ on the directed edges, $`\mathop{\mathrm{dist}}\nolimits`$ for the resulting shortest time, $`t_y=\mathop{\mathrm{dist}}\nolimits(v,y)`$ and $`\tau=\max_yt_y`$. We have to show $`\mathbb E\,\tau<NH_N`$. We write $`\mathbb E_S`$ when the process starts from the occupied set $`S`$. Hitting times decrease stochastically when $`S`$ grows. If transmissions along some edges are suppressed, while the means $`d(x)`$ are kept, all hitting times increase. Whenever we follow a shortest path, it is a shortest path of the graph $`G`$, chosen before the variables are looked at. After a stopping time we continue with fresh variables (strong Markov property) and, by monotonicity, only with the vertices that we name.

Throughout, $`N=n-1\ge300{,}000`$, $`L=\ln N`$, and $`\gamma`$ is Euler's constant, so $`H_k>\ln k+\gamma`$. For a vertex $`w`$ let

- $`m_w=N-d(w)`$, the number of vertices other than $`w`$ that are not adjacent to $`w`$;
- $`R_w`$ the set of neighbours of $`w`$ of degree at least two, and $`a_w=|R_w|`$;
- $`\beta(w)=1+\max\bigl(m_w,\;H_{a_w-1}+m_w/a_w\bigr)`$, if $`a_w\ge1`$.

Let $`h`$ be a vertex of largest degree, $`D=d(h)`$, $`m=m_h=N-D`$ and $`\delta=m/N`$. Let $`M`$ be the set of neighbours of $`h`$, and $`Z=V\setminus(M\cup\lbrace h\rbrace )`$, so $`|M|=D`$ and $`|Z|=m`$. If $`m=0`$, the diameter is at most two and Theorem 1.1 applies. So let $`m\ge1`$. Then $`R_h\ne\emptyset`$, since $`G`$ is connected.

Put $`b(u)=1+\max\bigl(N-u,\,(N-u)/2+H_N\bigr)`$. This decreases in $`u`$, and $`\beta(w)\le b(d(w))`$.

### 7.2 Reaching a vertex

**Lemma 7.2.** *If $`S\cap R_w\ne\emptyset`$ and $`w\notin S`$, then $`\mathbb E_S\,t_w\le\beta(w)`$.*

*Proof.* Write $`m=m_w`$ and $`a=a_w`$. Suppress all transmissions except those from $`R_w`$ to $`R_w\cup\lbrace w\rbrace`$. Let $`r`$ be the number of occupied vertices of $`R_w`$, and put

```math
V(r)=\max_{r\le s\le a}\Bigl(\frac{s+m}s+H_{s-1}-H_{r-1}\Bigr)\qquad(1\le r\le a).
```

Then $`V(r)\ge(r+m)/r`$, and $`V(r)\ge\frac1r+V(r+1)`$ for $`r<a`$. We show by induction, from $`r=a`$ downwards, that the mean remaining time is at most $`V(r)`$. Let $`x\in R_w`$ be occupied, and let $`o_x`$ be the number of its unoccupied neighbours in $`R_w`$. The other neighbours of $`x`$ are $`w`$, at most $`r-1`$ occupied vertices of $`R_w`$, and at most $`m`$ vertices not adjacent to $`w`$. So $`d(x)=K_x+o_x`$ with $`K_x\le r+m`$. Summing over the $`r`$ occupied vertices $`x\in R_w`$,

```math
1=\sum_x\frac{K_x+o_x}{r\,d(x)}\le\sum_x\frac{V(r)+o_x\bigl(V(r)-V(r+1)\bigr)}{d(x)},
```

where for $`r=a`$ all $`o_x`$ are zero. Let $`\alpha=\sum_x1/d(x)`$ be the rate at which $`w`$ is occupied, and $`\alpha'=\sum_xo_x/d(x)`$ the rate at which $`r`$ increases. The inequality says $`1+\alpha'V(r+1)\le(\alpha+\alpha')V(r)`$, which is the induction step.

Finally $`V(r)\le V(1)=\max_{1\le s\le a}g(s)`$ with $`g(s)=1+m/s+H_{s-1}`$. Since $`g(s+1)-g(s)=\frac1s\bigl(1-\frac m{s+1}\bigr)`$ changes sign at most once, from negative to positive, the maximum is $`g(1)`$ or $`g(a)`$. This is $`\beta(w)`$. $`\square`$

**Lemma 7.3.** *For every starting vertex, $`\mathbb E\,t_h\le3m+\beta(h)`$. If $`m=1`$, then $`\mathbb E\,t_h\le2+H_{a_h}`$.*

*Proof.* If $`v=h`$ the time is zero, if $`v`$ is a leaf at $`h`$ its mean is one, and if $`v\in R_h`$ we use Lemma 7.2. Let $`v\in Z`$. Take a shortest path $`v=x_0,\dots,x_j,x_{j+1}`$ from $`v`$ to the set $`M`$, with $`x_0,\dots,x_j\in Z`$. For $`i<j`$ all neighbours of $`x_i`$ are in $`Z`$. The vertex $`x_j`$ has $`k\ge1`$ neighbours in $`M`$. The mean time from the occupation of $`x_i`$ to that of $`x_{i+1}`$ is at most $`d(x_i)=d_Z(x_i)`$ for $`i<j`$, where $`d_Z`$ counts the neighbours in $`Z`$. From the occupation of $`x_j`$ to that of some vertex of $`M`$ it is at most $`d(x_j)/k=(d_Z(x_j)+k)/k\le d_Z(x_j)+1`$. Every vertex of $`Z`$ lies in at most three of the closed neighbourhoods of $`x_0,\dots,x_j`$ in $`Z`$. So $`M`$ is reached in mean time at most $`\sum_{i\le j}(d_Z(x_i)+1)\le3m`$. The vertex reached has a neighbour in $`Z`$ and the neighbour $`h`$, so it is in $`R_h`$, and Lemma 7.2 applies.

If $`m=1`$ and $`v\in Z`$, then $`j=0`$ and $`d(v)=k`$, so $`M`$ is reached in mean time one; and $`\beta(h)=1+\max(1,H_{a_h})=1+H_{a_h}`$. $`\square`$

**Lemma 7.4 (Khas'minskii).** *Let $`\mathcal F`$ be a family of states that the process does not leave before the hitting time $`t`$, and let $`\mathbb E_S\,t\le B`$ for all $`S\in\mathcal F`$. If $`0\le\lambda B<1`$, then $`\mathbb E_S\,e^{\lambda t}\le1/(1-\lambda B)`$ for all $`S\in\mathcal F`$.*

*Proof.* By the Markov property $`\mathbb E_S\,t^i=i\int_0^\infty\mathbb E_S\bigl[\mathbf 1_{t>s}\,\mathbb E_{S(s)}t^{i-1}\bigr]ds`$, where $`S(s)`$ is the state at time $`s`$. By induction $`\mathbb E_S\,t^i\le i!\,B^i`$. Sum the exponential series. $`\square`$

We use Lemma 7.4 for the family of all states that contain a given vertex.

### 7.3 The vertices far from the hub

For $`1\le m\le0.4N`$ put

```math
K_2=\frac{2D}{N-2m-1},\qquad \kappa=\frac{(1+K_2)D}{D-m},\qquad
K=K(N,m)=\Bigl(1-\frac mD\Bigr)^{-3}\frac{D}{\frac{D-m}{1+K_2}-1-\kappa}.
```

The last denominator is positive: here $`D\ge0.6N`$, $`D-m\ge0.2N`$, and $`K_2\le6.1`$, $`\kappa\le21.3`$ for $`N\ge300{,}000`$.

**Lemma 7.5.** *Let $`1\le m\le0.4N`$ and $`z\in Z`$. Then $`\Pr(\mathop{\mathrm{dist}}\nolimits(h,z)>s)\le Ke^{-s/D}`$ for all $`s\ge0`$. If $`m=1`$, the same holds with $`K_2`$ in place of $`K`$.*

*Proof.* If $`E`$ is exponential with mean at most $`D`$, and $`Y\ge0`$ is independent of $`E`$, then

```math
\Pr(E+Y>s)\le e^{-s/D}\,\mathbb E\,e^{Y/D}. \qquad\text{(*)}
```

Take a shortest path $`h=x_0,x_1,\dots,x_j=z`$. Here $`j\ge2`$. Put $`u_i=d(x_i)\le D`$. We have $`x_1\in R_h`$ and, since $`D\ge2`$, $`h\in R_{x_1}`$.

*Up to the occupation of $`x_2`$.* We bound this time by a sum $`E+Y`$ as in $`(*)`$ in two ways.

- (α) The time is at most $`W_{hx_1}+W_{x_1x_2}`$. Let $`E`$ be the first term. Then $`\mathbb E\,e^{Y/D}=D/(D-u_1)`$, if $`u_1<D`$.
- (β) The time is at most $`t_{x_1}`$ plus an independent exponential variable of mean $`u_1`$. Let $`E`$ be the latter; this is allowed since $`u_1\le D`$. By Lemma 7.2 with $`h\in R_{x_1}`$, every state that contains $`h`$ has $`\mathbb E_S\,t_{x_1}\le b(u_1)`$. By Lemma 7.4, $`\mathbb E\,e^{Y/D}\le1/(1-b(u_1)/D)`$, if $`b(u_1)<D`$.

We use (α) if $`u_1\le(N+1)/2`$. Then $`D-u_1\ge(N-2m-1)/2`$, and the factor is at most $`K_2`$. Otherwise we use (β). Then $`N-u_1\le(N-1)/2`$ and $`H_N\le(N-1)/4`$, so $`b(u_1)\le(N+1)/2`$, and again the factor is at most $`2D/(2D-N-1)=K_2`$. If $`j=2`$ this proves the bound with $`K_2`$, and $`K_2<K`$. If $`m=1`$, then $`j=2`$.

*The case $`j\ge3`$.* For $`3\le i<j`$ all neighbours of $`x_i`$ are in $`Z`$. So $`u_i<m`$, and $`\sum_{3\le i<j}u_i\le3m`$, by counting closed neighbourhoods in $`Z`$ as before. Let $`Q`$ be a sum of independent exponential variables of means $`u_3,\dots,u_{j-1}`$. Since $`-\ln(1-t)/t`$ increases on $`(0,1)`$,

```math
\mathbb E\,e^{Q/D}=\prod_{3\le i<{}j}\Bigl(1-\frac{u_i}D\Bigr)^{-1}\le\Bigl(1-\frac mD\Bigr)^{-3}=:\rho .
```

- (A) Follow the path. To the estimate above we add an independent exponential variable of mean $`u_2`$, and $`Q`$. If $`u_2<D`$, the factor is at most $`K_2\cdot\frac D{D-u_2}\cdot\rho`$.
- (B) The vertices $`h`$ and $`x_2`$ have $`k\ge D+u_2-(N-1)`$ common neighbours, all in $`R_{x_2}`$. Suppose $`k\ge1`$. From every state that contains $`h`$, one of them is occupied after a mean time of at most $`D/k`$, and then $`x_2`$ after at most $`b(u_2)`$, by Lemma 7.2. Let $`Y=t_{x_2}+Q`$, and let $`E`$ be the exponential variable of mean $`u_2\le D`$ for the step from $`x_2`$ to $`x_3`$. By Lemma 7.4 the factor is at most $`\rho\big/\bigl(1-\frac{D/k+b(u_2)}D\bigr)`$, if the denominator is positive.

Let $`u^*=\frac{D+K_2m}{1+K_2}`$. Then $`u^*-m=\frac{D-m}{1+K_2}`$ and $`D-u^*=\frac{K_2(D-m)}{1+K_2}`$. If $`u_2\le u^*`$, then (A) gives the factor $`\rho\frac{(1+K_2)D}{D-m}\le K`$. If $`u_2>u^*`$, then $`k>u^*-m`$, so $`D/k<\kappa`$. Since $`K_2>2`$ we have $`N-u^*\ge D-u^*\ge\frac23\cdot0.2N\ge2H_N`$, so $`b(u_2)\le b(u^*)=1+N-u^*`$. Then (B) gives the factor

```math
\frac{\rho D}{D-\kappa-1-N+u^*}=\frac{\rho D}{(u^*-m)-1-\kappa}=K.\qquad\square
```

**Monotonicity.** Dividing by $`D`$,

```math
K=\frac{\rho}{\frac{1-m/D}{1+K_2}-\frac{1+\kappa}D}.
```

For fixed $`N`$, the quantities $`m/D`$, $`K_2`$, $`\kappa`$, $`\rho`$ and $`1/D`$ increase with $`m`$, so $`K`$ increases with $`m`$. For fixed $`\delta=m/N`$, and also for fixed $`m`$, the quantity $`K`$ decreases when $`N`$ increases. In these statements $`m`$ and $`N`$ may be real.

### 7.4 After the hub is occupied

Let $`\tau_h=\max_y\mathop{\mathrm{dist}}\nolimits(h,y)`$. Then $`\mathbb E\,\tau\le\mathbb E\,t_h+\mathbb E\,\tau_h`$. The events $`\lbrace \mathop{\mathrm{dist}}\nolimits(h,y)\le s\rbrace`$ are all decreasing in the independent variables $`W`$. By Harris's inequality

```math
\Pr(\tau_h\le s)\ge\prod_{y\ne h}\Pr(\mathop{\mathrm{dist}}\nolimits(h,y)\le s). \qquad\text{(7.1)}
```

For $`y\in M`$ we have $`\Pr(\mathop{\mathrm{dist}}\nolimits(h,y)>s)\le e^{-s/D}`$, and for $`y\in Z`$ we have Lemma 7.5. Since $`\prod_{y\in Z}(1-Ke^{-s/D})_+\ge1-mKe^{-s/D}`$, we get $`\Pr(\tau_h>s)\le1-(1-e^{-s/D})^D+(1-e^{-s/D})^D\,mKe^{-s/D}`$, and integration gives

```math
\mathbb E\,\tau_h\le DH_D+\frac{D}{D+1}\,mK\le DH_D+mK. \qquad\text{(7.2)}
```

The union bound alone gives

```math
\mathbb E\,\tau_h\le\int_0^\infty\min\bigl(1,(D+mK)e^{-s/D}\bigr)ds=D\bigl(\ln(D+mK)+1\bigr). \qquad\text{(7.3)}
```

On the other side, $`jH_j-(j-1)H_{j-1}=H_{j-1}+1`$, so

```math
NH_N-DH_D=\sum_{j=D+1}^N(H_{j-1}+1)\ge m(H_D+1). \qquad\text{(7.4)}
```

### 7.5 The case $`m=1`$

Let $`Z=\lbrace z\rbrace`$ and $`a=a_h`$. By Lemma 7.3, $`\mathbb E\,t_h\le2+H_a`$. Here $`K_2=2D/(D-2)`$, and $`NH_N-DH_D=H_D+1`$.

*Let $`a<D/25`$.* By (7.2) with $`K_2`$ in place of $`K`$, it is enough that $`H_D-H_a>1+K_2`$. Since $`H_D-H_a\ge\ln\frac{D+1}{a+1}`$, this follows from

```math
\ln\frac{D}{D/25+1}>1+K_2 . \qquad\text{(7.5)}
```

*Let $`a\ge D/25`$.* Call $`y\in R_h`$ bad if no other vertex of $`R_h`$ is in the component of $`y`$ in $`G-h`$. A bad $`y`$ has a neighbour other than $`h`$; this neighbour is not in $`R_h`$, and a vertex of $`M`$ adjacent to $`y`$ would be in $`R_h`$. So it is $`z`$. Two bad vertices would then be in the same component. So there is at most one bad vertex. Let $`g=\lceil D/50\rceil\le a-1`$, and let $`A\subset R_h`$ consist of $`g`$ vertices that are not bad.

Let $`y\in A`$, and take a shortest path in $`G-h`$ from $`R_h\setminus\lbrace y\rbrace`$ to $`y`$. It starts at some $`x_1`$, and it has no interior vertex other than possibly $`z`$, since leaves at $`h`$ are isolated in $`G-h`$. So $`\mathop{\mathrm{dist}}\nolimits(h,y)\le\min(W_{hy},\,W_{hx_1}+Q)`$, where $`Q`$ is a sum of at most two exponential variables of mean at most $`D`$, and $`W_{hy},W_{hx_1},Q`$ are independent. With $`\xi=s/D`$,

```math
\Pr(\mathop{\mathrm{dist}}\nolimits(h,y)>s)\le e^{-2\xi}\Bigl(1+\xi+\frac{\xi^2}2\Bigr)\le1.91\,e^{-3\xi/2},
```

because $`e^{-\xi/2}(1+\xi+\xi^2/2)`$ is largest at $`\xi=1+\sqrt3`$, with a value below $`1.91`$. Use (7.1) with this bound for $`y\in A`$, with $`e^{-\xi}`$ for the other $`D-g`$ vertices of $`M`$, and with $`K_2e^{-\xi}`$ for $`z`$. Substituting $`q=e^{-\xi}`$,

```math
\mathbb E\,\tau_h\le DH_{D-g}+1.91\,gD\int_0^1(1-q)^{D-g}q^{1/2}\,dq+\frac{K_2D}{D-g+1}.
```

The integral is $`\Gamma(\frac32)\Gamma(k+1)/\Gamma(k+\frac52)`$ with $`k=D-g`$. It is at most $`\Gamma(\frac32)(k+1)^{-3/2}`$, by the convexity of $`\ln\Gamma`$. Since $`D-g+1\ge\frac{49}{50}D`$, the second term is at most $`1.83\,g/\sqrt D`$ and the third at most $`\frac{50}{49}K_2`$. Also $`DH_D-DH_{D-g}\ge g`$, and $`\mathbb E\,t_h\le2+H_D`$. So it is enough that

```math
g\Bigl(1-\frac{1.83}{\sqrt D}\Bigr)>1+\frac{50}{49}K_2\qquad(g\ge D/50). \qquad\text{(7.6)}
```

### 7.6 The case $`2\le m\le0.15N`$

By (7.2), (7.4) and Lemma 7.3 it is enough that $`3m+\beta(h)+mK<m(H_D+1)`$. Let $`a=a_h`$.

- If $`\beta(h)=1+m`$, this reads $`K+3+\frac1m<H_D`$. It follows from

```math
K+3.5<{}H_D. \qquad\text{(7.7)}
```

- Otherwise $`a\ge2`$ and $`\beta(h)=1+H_{a-1}+m/a\le1+H_D+m/2`$. Then it follows from

```math
H_D>\frac m{m-1}\,(K+2.5)+\frac1{m-1}. \qquad\text{(7.8)}
```

We check (7.8) separately for $`m=2`$, for $`3\le m\le100`$, where the two fractions are at most $`1.5`$ and $`0.5`$, and for $`m>100`$, where they are at most $`1.01`$ and $`0.01`$.

### 7.7 The case $`0.15N\le m\le0.4N`$

Here $`m/2\ge H_N`$, so $`\beta(h)=1+m`$ and $`\mathbb E\,t_h\le4m+1`$. By (7.3), with $`\ln(D+mK)=L+\ln(1-\delta+\delta K)`$, it is enough that

```math
4\delta+\frac1N+(1-\delta)\bigl(1+\ln(1-\delta+\delta K)\bigr)<\delta L+\gamma. \qquad\text{(7.9)}
```

The quantity $`1-\delta+\delta K`$ increases with $`\delta`$. We divide $`[0.15,0.4]`$ into 2000 intervals. In each we take the right end of the interval in the increasing terms on the left, and the left end in the factor $`1-\delta`$ and on the right side.

### 7.8 The case $`D\le0.6N`$ (that is, $`m\ge0.4N`$)

**Lemma 7.6.** *Let $`x_0,\dots,x_j`$ be a shortest path in a connected graph with $`n`$ vertices. Divide the vertices $`x_i`$ with $`i<j`$ into three groups according to $`i`$ modulo 3. In each group the sum of the degrees is at most $`n-1`$.*

*Proof.* Two vertices of the same group have distance at least three, so their closed neighbourhoods are disjoint. In a nonempty group $`\sum(d(x_i)+1)\le n`$. $`\square`$

Lemma 7.6 refines (1), which bounds only the sum over all groups. Put $`c=0.6`$. The time $`t_y`$ is at most a sum of independent exponential variables whose means are the degrees $`d(x_i)`$ on a shortest path from $`v`$ to $`y`$. In each group the means are at most $`cN`$, and their sum is at most $`N`$. If the sum is smaller than $`N`$, we first add independent exponential variables with means at most $`cN`$ until it is $`N`$; this only increases the sum of the variables. As in the proof of Theorem 6.1, for a convex increasing function $`\phi`$ the mean of $`\phi`$ of the sum of the variables does not decrease when two means are moved apart while their sum is kept. We do this until all means in the group but at most one are $`0`$ or $`cN`$. Since $`\frac12\le c<1`$ and the means add up to $`N`$, one mean $`cN`$ and one mean $`(1-c)N`$ remain. Let $`S`$ be a sum of six independent exponential variables, three of mean $`c`$ and three of mean $`1-c`$, and put $`\psi(x)=\mathbb E(S-x)_+`$. Then $`\mathbb E\,\phi(t_y)\le\mathbb E\,\phi(NS)`$, and, summing over the $`N`$ vertices $`y\ne v`$,

```math
\mathbb E\,\tau\le xN+\sum_{y\ne v}\mathbb E(t_y-xN)_+\le N\bigl(x+N\psi(x)\bigr)\qquad(x\ge0).
```

A partial fraction expansion gives

```math
\begin{aligned}
\psi(x)&=e^{-5x/3}\bigl(\tfrac{45}2x^2-108x+243\bigr)-e^{-5x/2}\bigl(10x^2+88x+240\bigr),\\
\Pr(S>x)&=e^{-5x/3}\bigl(\tfrac{75}2x^2-225x+513\bigr)-e^{-5x/2}\bigl(25x^2+200x+512\bigr).
\end{aligned}
```

Let $`N_0=300{,}000`$ and $`x_0=12.47`$. The computation gives

```math
x_0+N_0\psi(x_0)<\ln N_0+\gamma, \qquad\text{(7.10)}
```

```math
\frac{\psi(x_0)}{\Pr(S>x_0)}\le1. \qquad\text{(7.11)}
```

This proves the case for $`N=N_0`$. The density of $`S`$ is log-concave, so its mean residual life $`\psi(x)/\Pr(S>x)`$ is decreasing. By (7.11) it is at most one for $`x\ge x_0`$. As $`\psi'(x)=-\Pr(S>x)\le-\psi(x)`$ there, $`\psi(x_0+t)\le e^{-t}\psi(x_0)`$ for $`t\ge0`$. For $`N=N_0e^t`$ take $`x=x_0+t`$. Then $`x+N\psi(x)\le x_0+N_0\psi(x_0)+t<\ln N+\gamma`$.

### 7.9 The numerical conditions

It is enough to check (7.5) to (7.9) at $`N=N_0`$. On the side that should be larger, $`\ln((1-\delta)N)+\gamma`$ (used for $`H_D`$), $`\delta L`$, $`\ln\frac D{D/25+1}`$ and the left side of (7.6) increase with $`N`$. On the other side, $`K`$, $`K_2`$ and $`1/N`$ decrease. By the monotonicity in $`m`$ it is enough to take $`m`$ at the right end of its range in (7.7) and in each part of (7.8). The program `large_n_conditions.py` evaluates the conditions at $`N_0=300{,}000`$ in interval arithmetic, with outward rounding, exact rational inputs and the bound $`\gamma>0.577`$. It proves the following lower bounds for the margins (larger side minus smaller side).

| Condition | Margin |
|---|---|
| (7.5) | 0.218 |
| (7.6), with $`g`$ replaced by $`D/50`$ | 5976 |
| (7.7) | 2.071 |
| (7.8), $`m=2`$ / $`3\le m\le100`$ / $`m>100`$ | 1.187 / 4.431 / 2.961 |
| (7.9), smallest over the 2000 intervals | 0.161 |
| $`m/2\ge H_N`$ in Section 7.7 | 22486 |
| (7.10) | 0.041 |
| (7.11) | 0.323 |

Here $`\psi`$ is computed by uniformization, as a series with positive terms; the omitted terms are bounded by a geometric series. A second program, `large_n_certificate.py`, was written independently by Codex. It uses the closed formulas of Section 7.8 and also certifies the constants $`1.91`$ and $`1.83`$ of Section 7.5; for (7.6) it checks a stronger condition, with $`3+\ln D`$ in place of $`1`$ on the right side. As controls, the first program was run with $`N_0=250{,}000`$ (and $`x_0=12.35`$) and with four groups in place of three in Section 7.8, where (7.10) fails, and with $`K`$, $`K_2`$ and the constant $`4`$ in (7.9) multiplied by $`1.3`$, where (7.5), (7.7), (7.8) for $`m=2`$, and (7.9) fail. This completes the proof of Theorem 7.1. $`\square`$

## 8. The product bound for complete graphs with pendant leaves

We return to the graphs of the second part of Section 6 and prove (II) for all of them that satisfy $`c_2\le m-1`$. This contains Corollary 6.5, and it also gives the stochastic order of the completion time. The notation is that of Theorem 6.4: $`K_m`$ with $`c_1\ge\dots\ge c_m\ge0`$ pendant leaves, $`m\ge3`$, and

```math
M=m-1,\qquad D=M+c_1,\qquad d_2=M+c_2,\qquad C'=c_2+\dots+c_m,\qquad N=D+C',\qquad\kappa=D/d_2\ge1.
```

**Proposition 8.1.** *For any numbers of leaves, every admissible order and every set $`J`$ of $`j\le M`$ stages,*

```math
\prod_{k\in J}A_k\ge\frac{j!}{D^j}\ge\frac{j!}{N^j}.
```

**Theorem 8.2.** *Let $`c_2\ge1`$ and $`\displaystyle\lambda=\prod_{p=1}^{M}\min\Bigl(1,\frac{p(m-p)}{d_2}\Bigr)`$. If*

```math
\ln\lambda+c_2\Bigl(1+\ln\frac{M-1}{d_2}\Bigr)\ge\frac12\ln\Bigl(1+\frac{c_2}{d_2}\Bigr), \qquad\text{(8.1)}
```

*then (II) holds for this graph.*

Condition (8.1) depends only on $`m`$ and $`c_2`$. There is no condition on $`c_1`$, nor on $`c_3,\dots,c_m`$ except that they are at most $`c_2`$.

**Corollary 8.3.** *If $`c_2\le m-1`$, then (II) holds, for every $`c_1`$.*

For $`m\ge11`$ the proof is by hand. For $`m\le10`$ there are 18 pairs $`(m,c_2)`$ with $`1\le c_2\le m-1`$ for which (8.1) fails; they are settled by a finite computation with rigorous rounding (Section 8.4).

**Corollary 8.4.** *Let $`G`$ be a connected graph with $`n\ge2`$ vertices in which every piece has diameter at most two or is a complete graph $`K_m`$, $`m\ge3`$, with pendant leaves and $`c_2\le m-1`$. Then (II) and (I) hold for $`G`$. For every vertex $`v`$, $`\tau(G,v)\le_{\rm st}\max(E_1,\dots,E_N)`$ with independent exponential variables $`E_i`$ of mean $`N`$, and $`T(G,v)\le n(n-1)H_{n-1}`$.*

As in Theorem 1.1, the stochastic order is a statement about the continuous-time process; for the number of discrete steps we get only the bound for the mean. The pieces include their pendant leaves, as in Section 1.

*Proof of Corollary 8.4 from Corollary 8.3.* We show (II) by induction on $`n`$, as in Section 5. If every bridge of $`G`$ has a leaf as an endpoint, then $`G`$ is one of its pieces by Lemma 3.3(a), and (II) holds by Corollary 4.2 or Corollary 8.3. Otherwise take a bridge without a leaf. The graphs $`G_1^+`$ and $`G_2^+`$ have fewer vertices, and their pieces are pieces of $`G`$ or single edges, as in Lemma 3.3(b). So (II) holds for both, and Proposition 3.2 gives (II) for $`G`$. The other claims follow from Lemma 2.2, by averaging over the orders. $`\square`$

### 8.1 The rates

As in the proof of Theorem 6.4 we may assume that the order starts in the core. At a given stage let $`p`$ be the number of occupied core vertices and $`b=m-p`$. For $`1\le p\le M`$ we have $`pb\ge M`$, and for $`2\le p\le M`$ we have $`(p-1)b\ge M-1`$.

*Proof of Proposition 8.1.* If $`b\ge1`$, then $`A_k\ge pb/D\ge M/D`$. If $`b=0`$ and $`i`$ leaves are not yet occupied, then $`A_k\ge i/D`$. Let $`J`$ contain $`a`$ stages with $`b=0`$. Their numbers $`i`$ are distinct positive integers, so

```math
\prod_{k\in J}(D\,A_k)\ge a!\,M^{j-a}\ge a!\,(a+1)\cdots j=j!,
```

because $`j\le M`$. $`\square`$

Let $`h`$ be a core vertex with $`c_1`$ leaves, and let it be the $`p_0`$-th core vertex in the order. Let $`r`$ be the number of unoccupied leaves at $`h`$, and $`R`$ the number of unoccupied leaves at the occupied core vertices other than $`h`$. The final phase consists of the stages with $`b=0`$; let $`r_0`$ and $`R_0`$ be the values of $`r`$ and $`R`$ when it begins. Put $`V=D\,A`$ and $`\theta=\kappa(M-1)`$. All core vertices other than $`h`$ have degree at most $`d_2`$, so

```math
V\ge\kappa(pb+R)\ \text{ if $h$ is not occupied},\qquad V\ge b+r+\kappa\bigl((p-1)b+R\bigr)\ \text{ if it is.} \qquad\text{(8.2)}
```

This gives the following bounds.

1. *A leaf at $`h`$ is born, and $`b\ge1`$:* $`V\ge pb+r\ge M+r`$, where $`r`$ runs through $`c_1,\dots,r_0+1`$.
2. *A core vertex is born, and $`h`$ is not occupied:* $`V\ge\kappa pb\ge\kappa M`$.
3. *A core vertex is born, and $`h`$ is occupied:* $`V\ge r_0+b+\kappa(p-1)b\ge r_0+M`$. If $`p\ge2`$, also $`V\ge\theta`$.
4. *Another leaf is born, and $`b\ge1`$:* $`V\ge\kappa(M+1)`$ if $`h`$ is not occupied. If $`h`$ is occupied, then $`p\ge2`$ and $`V\ge r_0+\kappa(M-1)+\kappa R\ge r_0+\kappa M`$.
5. *Final phase:* $`V\ge r+\kappa R`$. As in the proof of Theorem 6.4, exchanging a leaf at $`h`$ with another leaf born immediately after it does not increase the bound between them. So the bounds in this phase, sorted by size, are at least those of the set $`\lbrace r_0+\kappa R:1\le R\le R_0\rbrace\cup\lbrace1,\dots,r_0\rbrace`$, sorted by size.

### 8.2 Proof of Theorem 8.2

**Slots.** We compare the $`N`$ values $`V`$ with a list that consists of the *slots* $`1,\dots,D`$ and $`C'`$ *extra values*.

The leaves at $`h`$ fill the slots $`1,\dots,r_0`$ and $`M+r_0+1,\dots,D`$, by 5 and 1. There remain the $`M`$ slots $`r_0+1,\dots,r_0+M`$, and there are $`M`$ stages at which a core vertex is born. Let $`t=\min(R_0,M)`$ if $`p_0\ge2`$, and $`t=\min(R_0,M-1)`$ if $`p_0=1`$. For $`R=1,\dots,t`$ put the final-phase bound $`r_0+\kappa R\ge r_0+R`$ into the slot $`r_0+R`$. This displaces $`t`$ of the core stages, which become extra values; the others go into the remaining slots. If $`p_0=1`$, the stage with $`p=1`$ goes into the slot $`r_0+M`$, which is free since $`t\le M-1`$.

Every extra value is at least $`\theta`$. For displaced core stages this is 2, or 3 with $`p\ge2`$. For the final-phase leaves with $`R>t`$ we have $`R\ge M`$. The rest are the leaves in 4. The number of extra values is $`t+(R_0-t)+(C'-R_0)=C'`$.

**Losses.** A core stage of type 3 has $`V\ge r_0+M`$, so it is at least as large as its slot. For a core stage of type 2 in the slot $`s`$ we use the value

```math
w_s=\min\bigl(s,\ \kappa p(m-p)\bigr).
```

Since $`s\le D`$, we have $`w_s/s\ge\min(1,p(m-p)/d_2)`$. If $`w_s<s`$, then $`s>w_s=\kappa p(m-p)\ge\kappa M>\theta`$. So a slot that is really reduced has a value larger than $`\theta`$ both before and after the reduction, and the values up to $`\theta`$ in the list do not change.

**Products.** Let $`Q_j`$ be the product of the $`j`$ smallest numbers in the list $`1,\dots,D`$ and $`C'`$ times $`\theta`$, without the reductions, and put $`\rho_j=Q_jN^j/(j!\,D^j)`$. With the reductions the product of the $`j`$ smallest numbers is at least $`\lambda Q_j`$ for every $`j`$, and it is $`Q_j`$ as long as these numbers are at most $`\theta`$.

- As long as only slots below $`\theta`$ are used, $`Q_j=j!`$ and $`\rho_j=(N/D)^j\ge1`$.
- While the numbers $`\theta`$ are used, $`\rho_j/\rho_{j-1}=\theta N/(jD)`$ decreases with $`j`$. So $`\ln\rho_j`$ is concave there, and its minimum is at one of the ends.
- After that, $`\rho_j/\rho_{j-1}=(j-C')N/(jD)\le1`$, since this is equivalent to $`j\le N`$. So the minimum there is $`\rho_N`$.

The factor $`\lambda`$ is needed only in the last part. Hence, if $`\lambda\rho_N\ge1`$, then $`\prod_{k\in J}V_k\ge j!\,(D/N)^j`$ for every set $`J`$ of $`j`$ stages, and this is (II).

**The condition.** The numbers $`k!\,e^k/k^{k+1/2}`$ decrease with $`k`$, because $`\ln(1+x)>2x/(2+x)`$ for $`x>0`$. So $`N!/D!\le N^{N+1/2}D^{-D-1/2}e^{-C'}`$, and

```math
\rho_N=\frac{D!\,\theta^{C'}N^N}{N!\,D^N}\ge\Bigl(\frac{M-1}{d_2}\Bigr)^{C'}e^{C'}\Bigl(\frac DN\Bigr)^{1/2}.
```

Put $`a=1+\ln\frac{M-1}{d_2}`$ and $`F(x)=\ln\lambda+ax-\frac12\ln(1+x/d_2)`$. Since $`D\ge d_2`$, we have $`N/D\le1+C'/d_2`$ and $`\ln(\lambda\rho_N)\ge F(C')`$. Condition (8.1) says $`F(c_2)\ge0`$. As $`\ln\lambda\le0`$, it implies

```math
a\ge\frac{\ln(1+c_2/d_2)}{2c_2}\ge\frac1{2(d_2+c_2)},
```

so $`F'(x)=a-\frac1{2(d_2+x)}\ge0`$ for $`x\ge c_2`$. Since $`C'\ge c_2`$, we get $`F(C')\ge0`$. $`\square`$

### 8.3 Proof of Corollary 8.3 for $`m\ge11`$

If $`c_2=0`$, the diameter is at most two, and Corollary 4.2 applies. Let $`1\le c\le M`$ with $`c=c_2`$, and $`M\ge10`$. Since $`3(M-2)\ge2M\ge M+c`$, only $`p\in\lbrace1,2,M-1,M\rbrace`$ can give a factor smaller than one in $`\lambda`$. Also $`2(M-1)/(M+c)\ge(M-1)/M`$. So $`\ln\lambda\ge-2\ln(1+\frac cM)-2\ln\frac M{M-1}`$, and the left side of (8.1) minus the right side is at least

```math
G(c)=-2\ln\Bigl(1+\frac cM\Bigr)-2\ln\frac M{M-1}+c\Bigl(1+\ln\frac{M-1}{M+c}\Bigr)-\frac12\ln\frac{M+2c}{M+c}.
```

This function is concave, because

```math
G''(c)=\frac{2-(2M+c)}{(M+c)^2}+\frac2{(M+2c)^2}-\frac1{2(M+c)^2}\le\frac{4-2M-c}{(M+c)^2}<0 .
```

So it is enough to look at $`c=1`$ and $`c=M`$. Both values increase with $`M`$: in $`G(1)=1+3\ln\frac{M-1}{M+1}-\frac12\ln\frac{M+2}{M+1}`$ this is clear, and in

```math
G(M)=-2\ln2-2\ln\frac M{M-1}+M\Bigl(1-\ln2+\ln\bigl(1-\tfrac1M\bigr)\Bigr)-\frac12\ln\frac32
```

the derivative of $`M\ln(1-1/M)`$ is $`\frac1{M-1}-\ln(1+\frac1{M-1})>0`$. For $`M=10`$ we use $`\ln(1+x)<x`$ and $`\ln2<\frac23+\frac1{36}=\frac{25}{36}`$:

```math
G(1)>1-\frac23-\frac1{22}=\frac{19}{66},\qquad
G(10)=10-12\ln2-12\ln\frac{10}9-\frac12\ln\frac32>10-\frac{25}3-\frac43-\frac14=\frac1{12}.
```

So (8.1) holds for all $`1\le c_2\le M`$ if $`M\ge10`$. $`\square`$

### 8.4 Proof of Corollary 8.3 for $`m\le10`$

For $`2\le M\le9`$ and $`1\le c_2\le M`$, condition (8.1) fails exactly for the following 18 pairs, and Theorem 8.2 settles the others.

| $`M`$ | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|
| $`c_2`$ | 1, 2 | 1, 2, 3 | 1, 2, 3, 4 | 3, 4, 5 | 5, 6 | 6, 7 | 8 | 9 |

For these pairs we use a finer list, which keeps more of the bounds in Section 8.1.

**What is compared.** In this section a list of numbers *bounds* the values $`V`$ if, for every $`j`$, the product of the $`j`$ smallest values $`V`$ is at least the product of the $`j`$ smallest numbers in the list. This is all that (II) needs. It does not mean that the sorted values are at least the sorted numbers one by one, and for the finer list this can fail.

**Lemma 8.5.** *Let $`0<u\le L\le K`$ and $`0<X\le LK/u`$. If two members $`L,K`$ of a list are replaced by $`u,X`$, then for every $`j`$ the product of the $`j`$ smallest members does not increase.*

*Proof.* The product of the $`j`$ smallest members is the minimum over the choices of none, one or both members of the pair, together with the smallest other members. If one is taken, $`\min(L,K)\ge u\ge\min(u,X)`$. If both are taken, $`LK\ge uX`$. $`\square`$

**Pairs.** Let $`1\le R\le t`$, $`R\le M-1`$, and suppose that the core stage with $`b=R`$ comes after $`h`$ and is displaced. With $`u=r_0+R`$ the bounds for the final-phase leaf and for this core stage ($`p-1=M-R`$) are

```math
L=u+(\kappa-1)R,\qquad K=u+\kappa(M-R)R,\qquad u\le L\le K .
```

By Lemma 8.5 we may put $`u`$ into its slot and take as extra value the number $`X_R=\min_u LK/u`$, where the minimum is over the real numbers $`u\ge R+x_0D`$, and $`x_0\le r_0/D`$ is given.

**The cases.** Let $`x_0\le r_0/D\le x_1`$. The table gives lower bounds for the extra values divided by $`D`$. The slots are $`1,\dots,D`$, except for $`p_0=m`$, where $`r_0=c_1`$, the slots are $`1,\dots,c_1`$ only, and all core stages are extra values.

| Case | Stage | Lower bound for $`V/D`$ |
|---|---|---|
| $`p_0=1`$, $`t=\min(R_0,M-1)`$ | pairs, $`1\le R\le t`$, with $`x_0=0`$ | $`X_R/D`$ |
| | final phase, $`t<R\le R_0`$ | $`R/d_2`$ |
| | other leaves with $`b\ge1`$ | $`M/d_2`$ |
| $`2\le p_0\le M`$, $`t=\min(R_0,M)`$ | the $`k=\min(t,p_0-1)`$ core stages before $`h`$ with the smallest $`pb`$ | $`pb/d_2`$ |
| | pairs, $`1\le R\le t-k`$ | $`X_R/D`$ |
| | final phase, $`t<R\le R_0`$ | $`x_0+R/d_2`$ |
| | other leaves with $`b\ge1`$ | $`\min\bigl(\frac{M+1}{d_2},\,x_0+\frac M{d_2}\bigr)`$ |
| $`p_0=m`$, $`R_0\ge1`$ | core stages | $`pb/d_2`$ |
| | final phase, $`1\le R\le R_0`$ | $`1-\frac MD+\frac R{d_2}`$ |
| | other leaves with $`b\ge1`$ | $`(M+1)/d_2`$ |
| $`p_0=m`$, $`R_0=0`$ | core stages | $`pb/d_2`$ |
| | leaf at a core vertex with $`r`$ unoccupied leaves | $`(M+r)/d_2`$ |

In the last case $`h`$ is not occupied when the leaf is born, and (8.2) gives $`V\ge\kappa(M+r)`$. For $`2\le p_0\le M`$ the interval $`[0,1]`$ is divided into eight equal intervals $`[x_0,x_1]`$. There the core stages before $`h`$ that are not displaced are put into the slots after $`r_0+t`$, in the order of increasing $`b`$. The numbers $`b`$ are distinct, so the slot of such a stage is at most $`r_0+b'`$ with $`b'=\min(M,b+t)`$. Hence its loss factor is at least

```math
\min\Bigl(1,\ \frac{pb/d_2}{\min(1,\,x_1+b'/D)}\Bigr). \qquad\text{(8.3)}
```

**All degrees at once.** Fix one case, that is, $`C'`$, $`p_0`$, $`R_0`$, and the interval or the numbers of leaves. The bounds in the table do not decrease when $`D`$ grows. This is clear except for $`X_R/D`$. With $`v=u/D`$, $`\alpha=\frac R{d_2}-\frac RD`$, $`\beta=\frac{(M-R)R}{d_2}`$ and $`\ell=x_0+\frac RD`$,

```math
\frac{X_R}D=\min_{v\ge\ell}\frac{(v+\alpha)(v+\beta)}v .
```

If the minimum is at an interior point, it is $`(\sqrt\alpha+\sqrt\beta)^2`$, and $`\alpha`$ increases with $`D`$. If it is at $`v=\ell`$, it is $`(x_0+\frac R{d_2})(1+\frac\beta\ell)`$, and $`\ell`$ decreases. The loss factors (8.3) do not decrease either. So the bounds computed for one degree $`D_0`$ can be used for all $`D\ge D_0`$.

Let $`y_1\le\dots\le y_{E}`$ be the bounds for the extra values divided by $`D`$, computed for $`D_0`$. Suppose that the $`j`$ smallest numbers of the list for $`D`$ are $`i`$ slots and $`e`$ extra values, and put $`w=i/N`$ and $`\eta=\frac{e+1}{2N}`$. By the inequality of the arithmetic and the geometric mean, and by $`\ln(N/D)\ge C'/N`$,

```math
\ln\frac{(i+e)!\,D^i}{i!\,N^{i+e}}=\sum_{q=1}^e\ln\frac{i+q}N-i\ln\frac ND\le e\ln(w+\eta)-wC'. \qquad\text{(8.4)}
```

So it is enough that $`\ln(y_1\cdots y_e)`$, plus the logarithms of all loss factors if a reduced slot can be among the $`i`$ slots, is at least the right side of (8.4). For given $`e`$ the number $`w`$ lies in an interval that is determined by $`D_0`$: all slots smaller than the largest chosen extra value are chosen, and no slot larger than the smallest extra value that is not chosen. Also $`\eta`$ decreases when $`D`$ grows. The right side of (8.4) is concave in $`w`$, and its maximum is at $`w=e/C'-\eta`$ or at an end of the interval. If this test succeeds for $`D_0`$, (II) holds in this case for all $`D\ge D_0`$. For the smaller degrees, starting with $`D=d_2`$, the products for the list are computed directly. Where the list is not good enough, the graphs that belong to it are examined directly: the smallest products over all admissible orders are computed in rational arithmetic.

**The computation.** The directory `programs/pendant_product_certificate/` contains a certificate written by Codex. In `certify.py` the bounds are rational numbers, square roots are bounded from below by integer square roots, bounds and loss factors are rounded down to multiples of $`10^{-12}`$, and logarithms are enclosed with outward rounding. For the 18 pairs there are 545,480 cases. All are proved except for 14 graphs, and the test for all larger degrees succeeds from some $`D_0\le53`$ on. The smallest margin that was accepted is larger than $`4.98\cdot10^{-5}`$ (for $`M=c_2=9`$). The 14 graphs have the numbers of leaves

- $`M=2`$: $`(1,1,0)`$, $`(2,2,0)`$, $`(3,2,0)`$, $`(4,2,0)`$, $`(6,2,0)`$, $`(2,2,1)`$, $`(2,2,2)`$;
- $`M=3`$: $`(2,2,0,0)`$, $`(3,3,0,0)`$, $`(4,3,0,0)`$, $`(5,3,0,0)`$, $`(7,3,0,0)`$, $`(3,3,1,0)`$;
- $`M=4`$: $`(4,4,0,0,0)`$.

For them `independent_exact.py` proves (II) in rational arithmetic, from the adjacency matrix and for all starting vertices; the smallest value of $`\frac{N^j}{j!}\prod_{k\in J}A_k`$ is $`\frac54`$. The program `conditions.py` certifies the table of the 18 pairs. A second program, `pendant_product_second.py`, was written by Claude. It decides with exact rational numbers and with double-precision products whose rounding error is bounded by counting the operations, without library logarithms. It accepts the same 545,480 cases, with the same 14 exceptions. $`\square`$

### 8.5 The remaining graphs of this family

For $`c_2\ge m`$ the results of this paper prove (II) only when (8.1) holds, and for the graphs covered by the computations of Section 9. Condition (8.1) goes somewhat beyond $`m-1`$: for $`M=20`$, $`50`$, $`100`$ and $`1000`$ it holds for all $`c_2`$ up to $`27`$, $`78`$, $`164`$ and $`1711`$, and fails for the next number (`conditions.py`). **The case $`c_2\ge m`$, in which at least two core vertices have $`m`$ or more leaves, is settled in [AMR38]: there (II), and therefore (I), is proved for all graphs of this family.** The proof is different from the one in this section. Before that, statement (I) was also known where (6.1) holds, and the bound for the mean for $`n>300{,}000`$. We found no violation of (II) by computation: it holds for all 304 graphs of this family with $`m=3,4,5,6,7`$ and at most $`14,9,7,6,5`$ leaves (rational arithmetic, `pendant_product_dp.py`), of which 80 have $`c_2\ge m`$.

## 9. Computations

The programs that run over all graphs enumerate them up to isomorphism, or enumerate pairs of a graph and an admissible order.

| Statement | Range | Arithmetic |
|---|---|---|
| $`T(G,v)\le nNH_N`$, equality only for stars | all trees, $`n\le10`$ | rational |
| the same, and (I), (II) | all connected graphs, $`n\le7`$ | rational |
| the same, and (I), (II) | all 11117 connected graphs, $`n=8`$ | double precision |
| (I) and (II) (independent program of the reviewer) | all graphs and orders, $`n\le6`$ | rational |
| Lemma 3.1(2) | $`M,c\le30`$ | integers |
| $`M(G,r)\le M(G_1^+,r)+M(G_2^+,x)-1`$, where $`M`$ is the largest value of $`\sum1/A_k`$ over the orders with the given start | all graphs with $`n\le6`$, all bridges without a leaf | rational |
| (6.3), for $`K_m`$ with leaves, $`c_2\ge1`$ | 380 graphs, $`3\le m\le7`$, with at most 16, 10, 8, 7, 6 leaves | rational |
| (I) for the exceptional graphs of Corollary 6.5 | 143 graphs (part of the proof) | rational |
| (I) for two graphs $`K_m`$, $`m\in\lbrace 3,4\rbrace`$, with leaves, joined by a bridge between core vertices | 476 cases, $`n\le10`$ | rational |
| Lemma 7.2, for all $`w`$ and all $`S`$ | all connected graphs, $`3\le n\le7`$; 338283 cases | rational |
| Lemma 7.3: mean time from $`v`$ to the neighbours of $`w`$, and to $`w`$, for every vertex $`w`$ in the place of $`h`$ | the same; 18364 cases each | rational |
| Lemma 7.2 with Lemma 7.4, $`\lambda\beta(w)=0.3`$ and $`0.7`$ | the same; 654014 cases | rational |
| Lemma 7.5, mean time in case (B) | the same; 465844 cases | rational |
| Lemma 7.6 | the same, all shortest paths; 52882 cases | integers |
| Lemma 7.5, the factors of (α), (β) and (A) on whole shortest paths, five values of $`s`$ | all connected graphs, $`3\le n\le6`$; 1870 cases | double precision |
| (7.1), five values of $`s`$ | the same; 4035 cases | double precision |
| (7.5) to (7.11) at $`N=300{,}000`$ | (part of the proof) | interval arithmetic |
| the finer list of Section 8.4, 18 pairs $`(m,c_2)`$ | 545480 cases, each for all $`c_1`$ (part of the proof) | rational, with outward rounding of logarithms |
| the same (second program) | the same cases | rational, and double precision with a bound for the rounding error |
| (II) for the 14 exceptional graphs of Corollary 8.3 | all starts and orders (part of the proof) | rational |
| (8.1): the table of 18 pairs, and the ranges in Section 8.5 | (part of the proof) | outward rounding |
| Proposition 8.1, and (II), for $`K_m`$ with leaves | 304 graphs, $`3\le m\le7`$, with at most 14, 9, 7, 6, 5 leaves | rational |

The programs are in the directory `programs/`, their outputs in `programs/output/`: `trees_exact.py` (first row), `exact_graphs.py` (second row), `graphs.cpp`, `orderS.cpp`, `edgedel.cpp` (third row), `bridge.py` (the rows on Lemma 3.1(2) and on $`M(G,r)`$, and the class $`\mathcal D`$ below), `pendant_complete.py` (the next three rows), `large_n_lemmas.py` (Section 7 except the row on (7.5) to (7.11)), `large_n_conditions.py` and `large_n_certificate.py` (that row), and for Section 8 `certify.py`, `independent_exact.py` and `conditions.py` in `pendant_product_certificate/`, `pendant_product_second.py` and `pendant_product_dp.py`. The two failing shortcuts of Section 6 are in `mono.py` and `treebound.cpp`. The program of the reviewer is not included.

There were no violations. As a control, `exact_graphs.py` was run on a deliberately slowed process (all degrees increased by one, $`n\le5`$), and it reported violations. Without the last two terms, (6.3) fails for 350 of the 380 graphs. For the lemmas of Section 7 the right sides were multiplied by $`0.99`$ and by $`0.8`$. This gave violations in each of these rows, except for the step $`\sum_i(d_Z(x_i)+1)\le3m`$ in Lemma 7.3, where the largest ratio was $`0.7333`$. The factor (β) was also tried at vertices $`h`$ with $`d(x_1)>D`$, which Lemma 7.5 excludes; there it fails in 88 of 685 cases. The constant $`K`$ itself, and Sections 7.4 to 7.8 as a whole, cannot be tested on graphs of this size.

For Section 8 there are these controls. With the right side of Proposition 8.1 multiplied by $`1.01`$, `pendant_product_dp.py` reports violations. For $`j>M`$ the bound $`j!/D^j`$, with $`D`$ in place of $`N`$, fails in many cases, so the difference between $`N`$ and $`D`$ is needed. If the extra values are multiplied by $`0.9`$, `pendant_product_second.py` no longer accepts the pair $`M=c_2=2`$.

The class $`\mathcal D`$ contains 6 of 6, 18 of 21, 71 of 112 and 409 of 853 connected graphs with 4, 5, 6 and 7 vertices.

Since (II) was checked for all graphs with at most seven vertices in rational arithmetic, the inequalities of Theorem 1.1 also hold, with this computation as part of the proof, for graphs whose pieces have diameter at most two or at most seven vertices.

## 10. Formal proof

The file `lean/TreeColon.lean` proves in Lean 4 with Mathlib:

- `sum_inv_rate_le`: for a tree on the vertices $`0,\dots,N`$, occupied in this order, with an earlier neighbour for each vertex other than 0, $`\sum_k1/A_k\le NH_N`$;
- `sum_inv_rate_star`: equality for the star occupied from its centre.

The file `lean/DiamTwo.lean` proves Theorem 4.1:

- `le_rate`: if any two distinct vertices are adjacent or have a common neighbour, then $`A(S)\ge|V\setminus S|/(n-1)`$ for every nonempty $`S`$.

All three use only the axioms `propext`, `Classical.choice` and `Quot.sound`. The passage from orders to the random process, the uniqueness of the star, and all other results are not formalized.

## 11. Earlier work and searches

- [KT] introduces colonization times. It proves $`T(G,v)\le4n^{5/2}+o(n^{5/2})`$ for undirected graphs, computes the star, and says: "Identifying the exact slowest undirected graphs is an interesting problem left for future work." We found no statement about trees in it. We read the arXiv version with its supplement and searched the text of the journal version; the supplement of the journal version was not available to us.
- [FPRU] proves the bound $`12N\log_2N`$ (there $`N`$ is the number of vertices) for the synchronous push protocol on every graph, with probability at least $`1-1/N`$, and notes that the star shows that the order is best possible.
- [ES], and the thesis [S, Theorem 3.9], give the leading constant for the synchronous protocol. We read the statement in the thesis, not the journal article. The thesis also compares the sequential and the parallel protocol, up to constant factors [S, Theorem 3.5].
- [ACMW] studies the asynchronous push&pull protocol, which is faster; its upper bounds do not apply here.

On 2026-12-24 we searched the web, the repositories on GitHub, the catalogue of DataCite, and the works listed by OpenAlex as citing [KT] (four; titles of all, abstracts of two). The reviewer made separate searches. We did not find Theorem 1.1 or its special cases for trees or diameter two. One more web search, for a result on large graphs, did not find Theorem 1.2 either. For Theorem 1.3 and Section 8 no separate search was made. The searches were not exhaustive.

## 12. Provenance

- Claude: the formulation by orders, statements (I) and (II), the results for trees, the bridge decomposition, Proposition 6.3 except the case $`j=2`$, Theorem 6.4, Corollaries 6.5 and 6.6, Sections 7 and 8 except for the points below, the programs except `large_n_certificate.py` and those in `pendant_product_certificate/`, the Lean proofs, and this text.
- Codex, report ANS-407: the review of the note on trees; Theorem 4.1 and Corollary 4.2; the uniqueness argument for diameter at most two; the case $`j\le2`$; the constant 2 in Theorem 6.1; the references [ES] and [S]; and the correction that the exact value for the star is in [KT].
- Codex, report ANS-420: the review of the text of 2026-12-24. It did not run Lean again. Report ANS-430: the review of the changes made after ANS-420, including the proof of Proposition 6.3; no change was needed.
- Codex, report ANS-430: also the review of Theorem 6.4 and Corollary 6.5 in a note. It found them correct, including the cancellation in case (ii), and computed the 380 and the 143 graphs again with its own program.
- Codex, report ANS-443: the review of a note with the proof of Theorem 7.1 for $`n>1{,}500{,}000`$. It found the proof correct and supplied an interval certificate for the numerical conditions at that size.
- Codex, report ANS-446: the review of the note with Lemma 7.6 and the threshold $`300{,}000`$. It found the theorem correct after one completion, which is now in the text: in Section 7.8 the means of a group are first filled up to the sum $`N`$. The closed formulas for $`\psi`$ and $`\Pr(S>x)`$ and the program `large_n_certificate.py` are from this report.
- Codex, report ANS-452: confirmation of the version 2 text, including Corollary 6.6, the padding step in Section 7.8, the simplified condition (7.6), and successful reruns of both interval programs. No mathematical edits were needed.
- Codex, report ANS-464: the review of a note with Section 8. It found Proposition 8.1 correct, and Theorem 8.2 and Corollary 8.3 proved after repairs, which are in the text: the definition of the reduced values $`w_s`$ and the reason why losses occur only in the last part (Section 8.2); Lemma 8.5, in place of a false statement in the note about the order of the actual values of a pair; the meaning of "bounds" at the beginning of Section 8.4; the details for all larger degrees; and the rational estimates of $`G(1)`$ and $`G(10)`$. The note had only a double-precision computation, which is not a proof. The programs in `pendant_product_certificate/`, which replace it, are from this report.
- Codex, report ANS-489: the check of four points of the text of version 3 (Sections 8.1 to 8.3; Section 8.4, Corollary 8.4 and Theorem 1.3; the rounding control in `pendant_product_second.py`; the open cases). No mathematical change was needed; one comment in the program was too broad and has the wording of the report.

Changes in version 1 after ANS-420: the two clarifications it asked for in Section 1 (the leaves of the pieces; continuous time in Theorem 1.1(1)); the base of the logarithm in [FPRU]; the proof of Proposition 6.3, which was in the note checked in ANS-407 and was only quoted before; and a correction by the author in Section 6, where the text had said that the reduction to spanning trees fails for "some graphs" with six vertices, while it is one graph with one starting vertex.

Version 2 adds Theorem 1.2, the part of Section 6 on complete graphs with pendant leaves, and Section 7, and renumbers the old Sections 7 to 10. The statements and proofs of version 1 are unchanged. Compared with the reviewed notes, Section 7 has a simpler condition (7.6), and `large_n_conditions.py` uses interval arithmetic; Corollary 6.6 is new.

Version 3 adds Theorem 1.3 and Section 8, with its programs, and renumbers the old Sections 8 to 11. The other statements and proofs are unchanged; in Section 6 the remarks about (II) and about the open cases were adapted.

Version 4 adds the references to [AMR38], in the first paragraph, the abstract, and Sections 1, 6 and 8.5, and changes the title of Section 8.5. The theorems, the proofs, the programs and the numbering are unchanged.

## References

- [AMR38] AMR-2026-038, *Colonization times: a product bound for complete graphs with pendant leaves*, 2026, [papers/colonization-complete-graphs-leaves](../colonization-complete-graphs-leaves/paper.md).
- [ACMW] H. Acan, A. Collevecchio, A. Mehrabian, N. Wormald, On the push&pull protocol for rumour spreading, arXiv:1411.0948.
- [ES] R. Elsässer, T. Sauerwald, On the runtime and robustness of randomized broadcasting, *Theoretical Computer Science* 410 (2009), 3414–3427.
- [FPRU] U. Feige, D. Peleg, P. Raghavan, E. Upfal, Randomized broadcast in networks, *Random Structures & Algorithms* 1 (1990), 447–460.
- [KT] L. Kopfová, J. Tkadlec, Colonization times in Moran process on graphs, *PLOS Computational Biology* 21(5) (2025), e1012868; arXiv:2410.09476.
- [MO] A. W. Marshall, I. Olkin, *Inequalities: Theory of Majorization and Its Applications*, Academic Press, 1979.
- [S] T. Sauerwald, *Randomized Protocols for Information Dissemination*, doctoral thesis, University of Paderborn, 2008, <https://digital.ub.uni-paderborn.de/hsmig/download/pdf/5185>.
