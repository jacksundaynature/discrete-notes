# The guaranteed time of push&pull rumour spreading: best constants

2026-12-30 (version 4). Versions 2 and 3 refer to [AMR-2026-069](../push-pull-synchronous-average/paper.md), which proves Conjecture 1.4 for trees and for maximum degree at most six, confirms it in exact arithmetic for $`n\le8`$ and improves the general bound $`4.6n`$ for the synchronous average time to $`(3-\sqrt2)n`$, about $`1.586n`$. The theorems and their proofs are those of version 1.

> **Status.** AMR-2026-066, a sequel of [AMR-2026-049](../push-pull-slowest-graph/paper.md) and [AMR-2026-065](../push-pull-fastest-graph/paper.md). Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed a working note in Japanese in [ANS-632](../../reviews/ANS-632-codex-gst.md) and found its three theorems proved. After that report Theorem 1.1 was replaced by a stronger form whose proof is from the report, and Remark 3.1 and the computations for $`n\ge8`$ in Section 6 were added. A confirmation review, [ANS-639](../../reviews/ANS-639-codex-066-gst-confirm.md), of these changes and of the English text of the proofs found the three theorems proved and asked for one correction, in Remark 3.1, which was made. The changes of version 3 in Sections 1, 6 and 8 were checked in [ANS-664](../../reviews/ANS-664-codex-sync-069v2-confirm.md), without a request for changes. The other parts of the English text were not reviewed separately. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 8).
>
> **Lean 4 (version 4).** Lean checks both bounds of Theorem 1.1. For synchronous and asynchronous push&pull on a connected graph with n ≥ 2 vertices, a deadline at most (log n + 1) times the worst starting mean gives failure probability at most 1/n for every start. The file uses a recurrence for tail probabilities in discrete rounds and backward equations for continuous time. The other spread-time bounds are outside its scope. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

## Abstract

In the push&pull protocol every vertex of a connected graph with $`n`$ vertices calls random neighbours, and a rumour known to one of the two is then known to both. The guaranteed time is the smallest $`t`$ such that, for every start, all vertices know the rumour at time $`t`$ with probability at least $`1-\frac1n`$. Acan, Collevecchio, Mehrabian and Wormald bounded it in terms of the average time and of $`n`$, and asked for the best constants. We determine them. The guaranteed time is at most $`\log n+1`$ times the average time; it is at most $`(\frac14+o(1))\,n\log n`$, for the asynchronous and for the synchronous protocol; and for the asynchronous protocol it is at least $`\log n-1`$, while some graphs have $`\log n+O(\log\log n)`$. All three leading constants are the best possible. So the slowest graph for the guaranteed time is, up to a factor $`1+o(1)`$, the double star, whereas for the average time the path is conjectured to be the slowest one. For the synchronous average time we conjecture the maximum $`\frac43n-2`$, the value of the path, and verify this numerically for all connected graphs with at most nine vertices. The sequel [AMR-2026-069](../push-pull-synchronous-average/paper.md) proves it for trees and for maximum degree at most six.

## 1. Results

Let $`G`$ be a connected simple graph with $`n\ge2`$ vertices, and let $`d(v)`$ be the degree of $`v`$. At the start only the vertex $`v`$ knows the rumour. In the *asynchronous* protocol every vertex has an independent Poisson clock of rate one, and when its clock rings it calls a uniformly random neighbour. In the *synchronous* protocol all vertices call a uniformly random neighbour in every round $`1,2,\dots`$, at the same time. In both cases, if one of the two vertices of a call knows the rumour (in the synchronous protocol, before the round), then afterwards both know it. Let $`T_v`$ be the time, or the number of rounds, until all vertices know the rumour. As in [ACMW] let

```math
\mathrm{ast}(G)=\max_v\mathbb E\,T_v,\qquad\mathrm{gst}(G)=\min\Bigl\lbrace t:\ \mathbb P(T_v>t)\le\frac1n\ \text{for all }v\Bigr\rbrace ,
```

the *average* and the *guaranteed* spread time. The index $`\mathrm a`$ stands for asynchronous and $`\mathrm s`$ for synchronous. We write $`\log`$ for the natural logarithm.

**Theorem 1.1.** *For every connected graph with $`n\ge2`$ vertices*

```math
\mathrm{gst}_{\mathrm a}(G)\le(\log n+1)\,\mathrm{ast}_{\mathrm a}(G),\qquad\mathrm{gst}_{\mathrm s}(G)\le(\log n+1)\,\mathrm{ast}_{\mathrm s}(G).
```

**Theorem 1.2.** *For $`n\to\infty`$, uniformly for all connected graphs with $`n`$ vertices,*

```math
\mathrm{gst}_{\mathrm a}(G),\ \mathrm{gst}_{\mathrm s}(G)\le\frac n4\bigl(\log n+24\log\log n+O(1)\bigr).
```

**Theorem 1.3.** *For every connected graph with $`n\ge3`$ vertices $`\mathrm{gst}_{\mathrm a}(G)\ge\log n-1`$. There is a constant $`C`$ such that for every $`n\ge3`$ there is a connected graph $`G`$ with $`n`$ vertices and $`\mathrm{gst}_{\mathrm a}(G)\le\log n+3\log\log n+C`$.*

**The double star.** Let $`DS_n`$ consist of two adjacent vertices of degrees $`\lceil\frac n2\rceil`$ and $`\lfloor\frac n2\rfloor`$, whose other neighbours are leaves. By [ACMW, Section 2.4], where $`n`$ is even (for odd $`n`$ the calculation is the same),

```math
\mathrm{ast}_{\mathrm a}(DS_n)\sim\mathrm{ast}_{\mathrm s}(DS_n)\sim\frac n4,\qquad\mathrm{gst}_{\mathrm a}(DS_n)\sim\mathrm{gst}_{\mathrm s}(DS_n)\sim\frac{n\log n}4 .\qquad\text{(1.1)}
```

So the constant $`1`$ in Theorem 1.1 and the constant $`\frac14`$ in Theorem 1.2 cannot be made smaller. The reason for (1.1) is that the rumour crosses the edge between the two centres at the rate $`\frac4n(1+o(1))`$, and that the leaves need only a time $`O(\log n)`$, also for the probability $`1-\frac1n`$.

**Open problem 3 of [ACMW]** asks for the best constants in their Theorems 1 and 2. The table shows what is known. "Best" means the best constant for $`n\to\infty`$.

| Statement in [ACMW] | there | best constant | reason |
|---|---|---|---|
| (1), (4): $`c\,\mathrm{ast}\le\mathrm{gst}`$ | $`1-\frac1n`$ | $`1`$ | the path, by [ACMW, Section 2.3] |
| (1), (4): $`\mathrm{gst}\le c\,\mathrm{ast}\log n`$ | $`e`$ | $`1`$ | Theorem 1.1 and (1.1) |
| (2): $`c\log n\lt\mathrm{ast}_{\mathrm a}`$ | $`\frac15`$ | $`\frac12`$ | AMR-2026-065 |
| (2): $`\mathrm{ast}_{\mathrm a}\lt cn`$ | $`4`$ | open, in $`\lbrack1,\,3-\sqrt2\rbrack`$ | the path; AMR-2026-049 |
| (3): $`c\log n\le\mathrm{gst}_{\mathrm a}`$ | $`\frac15`$ | $`1`$ | Theorem 1.3 |
| (3): $`\mathrm{gst}_{\mathrm a}\le c\,n\log n`$ | $`4e`$ | $`\frac14`$ | Theorem 1.2 and (1.1) |
| (5): $`\mathrm{ast}_{\mathrm s}\lt cn`$ | $`4.6`$ | open, in $`\lbrack\frac43,\,3-\sqrt2\rbrack`$ | the path; AMR-2026-069 |
| (6): $`\mathrm{gst}_{\mathrm s}\lt c\,n\log n`$ | $`4.6e`$ | $`\frac14`$ | Theorem 1.2 and (1.1) |

So only the constants for the largest average time remain open. For the asynchronous protocol AMR-2026-049 conjectures the maximum $`n-\frac53`$. For the synchronous one we have the following.

**Conjecture 1.4.** *For every connected graph with $`n\ge3`$ vertices $`\mathrm{ast}_{\mathrm s}(G)\le\frac43n-2`$, with equality only for the path.*

In [AMR-2026-069](../push-pull-synchronous-average/paper.md) this is proved for trees and for connected graphs with maximum degree at most six, and confirmed in exact arithmetic for all connected graphs with $`n\le8`$. For $`n=9`$ it is supported by a computation in double precision, see Section 6. For graphs with $`n\ge9`$ that have a cycle and a vertex of degree at least seven we have no proof.

The path has $`\mathrm{gst}_{\mathrm a}\sim n`$ and $`\mathrm{gst}_{\mathrm s}\sim\frac43n`$ [ACMW, Section 2.3]. So the conjectured slowest graph for the average time is far from the slowest one for the guaranteed time. The complete graph has $`\mathrm{gst}_{\mathrm a}\sim\frac32\log n`$ and the star $`\mathrm{gst}_{\mathrm a}\sim2\log n`$ [ACMW, Sections 2.1 and 2.2]. So these are not the fastest graphs for the guaranteed time.

The proofs of Theorems 1.1 to 1.3 do not depend on a computation.

## 2. Two lemmas

For an edge $`uv`$ let $`r_{uv}=\frac1{d(u)}+\frac1{d(v)}`$, and for a set $`S`$ of vertices with $`\emptyset\ne S\ne V`$ let $`A(S)`$ be the sum of $`r_{uv}`$ over the edges between $`S`$ and $`V\setminus S`$. In the asynchronous protocol, if exactly the vertices of $`S`$ know the rumour, then the time until the next vertex learns it is exponential with rate $`A(S)`$.

An order $`v_0,v_1,\dots,v_{n-1}`$ of the vertices is *admissible* if every $`v_k`$ with $`k\ge1`$ has a neighbour before it. For $`1\le k\le n-1`$ let $`S_k=\lbrace v_0,\dots,v_{k-1}\rbrace`$ and $`A_k=A(S_k)`$. So $`v_k`$ is the vertex that learns the rumour after $`S_k`$.

**Lemma 2.1.** *If $`|S|=s`$, then $`A(S)\ge\frac1s+\frac1{n-s}\ge\frac4n`$.*

*Proof.* If $`u\in S`$ has $`j\ge1`$ neighbours outside $`S`$, then $`d(u)\le s-1+j`$. So $`\frac j{d(u)}\ge\frac j{s-1+j}\ge\frac1s`$, because $`(j-1)(s-1)\ge0`$. There is at least one such $`u`$. The same holds for $`V\setminus S`$. $`\square`$

**Lemma 2.2.** *For every admissible order $`\sum_{k=1}^{n-1}\frac1{A_k}\le6(n-1)`$.*

*Proof.* Since $`v_k`$ has a neighbour in $`S_k`$, $`A_k\ge\frac1{d(v_k)}`$. We call $`k`$ *slow* if $`A_k\le\frac14`$. Let $`k`$ be slow and $`d=d(v_k)`$. Every neighbour of $`v_k`$ in $`S_k`$ adds at least $`\frac1d`$ to $`A_k`$. So there are at most $`\frac d4`$ of them. Let $`l`$ be the next slow index. Then $`v_k\in S_l`$, and every neighbour of $`v_k`$ outside $`S_l`$ adds at least $`\frac1d`$ to $`A_l`$. So there are at most $`\frac d4`$ of these, too, and at least $`\frac d2`$ neighbours of $`v_k`$ are in $`S_l\setminus S_k`$. If $`k`$ is the last slow index, this holds with $`V`$ in place of $`S_l`$. For different slow $`k`$ these sets are disjoint, and they do not contain $`v_0`$. So the sum of $`\frac12d(v_k)`$ over the slow $`k`$ is at most $`n-1`$, and the sum of $`\frac1{A_k}\le d(v_k)`$ over the slow $`k`$ is at most $`2(n-1)`$. The other $`k`$ have $`\frac1{A_k}\lt4`$. $`\square`$

The constant $`6`$ is not optimized. [AMR-2026-057](../push-pull-minimum-degree/paper.md) has better bounds for every order under conditions on the minimum degree. Here we only need a bound $`O(n)`$ without conditions.

## 3. Proof of Theorem 1.1

We fix $`v`$ and write $`T=T_v`$, $`S(t)=\mathbb P(T>t)`$ and $`\mu=\mathbb E\,T`$. At time $`s`$ the vertex $`v`$ knows the rumour. If more vertices know the rumour at some time, then with the same later calls more vertices know it at every later time. So starting again from $`v`$ alone at time $`s`$ makes $`T`$ at most larger, and

```math
S(s+t)\le S(s)\,S(t),\qquad\text{(3.1)}
```

for all $`s,t\ge0`$ in the asynchronous protocol, and for all integers $`s,t\ge0`$ in the synchronous one. This is the argument for (15) and (16) in [ACMW]. In reliability theory a distribution with (3.1) is called *new better than used*. We show

```math
S(t)\le e^{1-t/\mu}\qquad(t\ge0).\qquad\text{(3.2)}
```

Let $`H(t)=\int_t^\infty S(u)\,du`$. First,

```math
H(t)\le\mu\,S(t)\qquad(t\ge0).\qquad\text{(3.3)}
```

In the asynchronous protocol this follows from $`S(t+u)\le S(t)S(u)`$ by integration over $`u`$. In the synchronous one $`S`$ is constant between integers. For an integer $`k`$ we have $`S(k+u)\le S(k)S(u)`$ for all real $`u\ge0`$, so $`H(k)\le\mu S(k)`$. For $`t=k+r`$ with $`0\le r\lt1`$ we get $`H(t)=H(k)-rS(k)\le\mu S(k)=\mu S(t)`$.

By (3.3) the derivative of $`e^{t/\mu}H(t)`$, which exists except at jumps of $`S`$, is $`e^{t/\mu}\bigl(\frac{H(t)}\mu-S(t)\bigr)\le0`$. So $`H(t)\le H(0)e^{-t/\mu}=\mu e^{-t/\mu}`$. For $`t\ge\mu`$, since $`S`$ does not increase,

```math
\mu\,S(t)\le\int_{t-\mu}^tS(u)\,du\le H(t-\mu)\le\mu\,e^{1-t/\mu}.
```

For $`t\lt\mu`$ the right side of (3.2) is larger than $`1`$. This proves (3.2).

For $`t=(\log n+1)\,\mathrm{ast}(G)`$ and every $`v`$ we have $`t\ge(\log n+1)\,\mathbb E\,T_v`$, so $`\mathbb P(T_v>t)\le\frac1n`$ by (3.2). Hence $`\mathrm{gst}(G)\le t`$. $`\square`$

The proof of (3.2) is the one in ANS-632. The inequality is known: the report cites [BCo, Section 5.1], where it is stated for a larger class of distributions and attributed to earlier work of Brown. We have not read [BCo].

In (3.2) the factor $`e`$ cannot be omitted. The tail of $`T`$ need not be below the tail of the exponential distribution with the same mean. For example, for the path with three vertices, started at an end, $`T`$ is the sum of two exponential times with rate $`\frac32`$, so $`\mu=\frac43`$, but $`S(1)=\frac52e^{-3/2}=0.557\dots`$ is larger than $`e^{-3/4}=0.472\dots`$ (ANS-632).

**Remark 3.1 (a sharper form that depends on the literature).** The set of the vertices that know the rumour is a Markov chain on the subsets of $`V`$, ordered by inclusion. It only grows, and by the argument above it is stochastically monotone. For such processes the time until an increasing set is reached is known to have an *increasing failure rate average*, that is, $`S(t)^{1/t}`$ does not increase for real $`t>0`$ in continuous time, and for positive integers $`t`$ in discrete time: see Brown and Chaganty [BCh] for discrete time and Shaked and Shanthikumar [SS] for Markov jump processes. **We have read only the abstracts of these two papers and have not checked their exact assumptions.** If they apply here, then for $`n\ge2`$

```math
\mathrm{gst}_{\mathrm a}(G)\le\frac n{n-1}\,\log n\cdot\mathrm{ast}_{\mathrm a}(G),\qquad\mathrm{gst}_{\mathrm s}(G)\le\frac n{n-1}\,\log n\cdot\mathrm{ast}_{\mathrm s}(G)+1 .
```

Indeed, in the asynchronous case let $`t=\mathrm{gst}_{\mathrm a}(G)`$, and choose $`v`$ with $`S(t)=\frac1n`$. Then $`S(u)\ge n^{-u/t}`$ for $`0\lt u\le t`$, and $`\mu\ge\int_0^tn^{-u/t}du=\frac{t(1-1/n)}{\log n}`$. In the synchronous case let $`t=\mathrm{gst}_{\mathrm s}(G)-1`$, which is an integer, and choose $`v`$ with $`S(t)>\frac1n`$. If $`t\ge1`$, then $`S(u)\ge n^{-u/t}`$ for the integers $`0\le u\le t`$, and $`\mu\ge\sum_{u=0}^{t-1}n^{-u/t}\ge\frac{t(1-1/n)}{\log n}`$. We use this remark nowhere.

## 4. Proof of Theorem 1.2

Let $`n\ge3`$, $`\delta=\frac1{\log n}\lt1`$ and $`\theta=\frac{4(1-\delta)}n`$. By Lemma 2.1 $`\frac\theta{A(S)}\le1-\delta`$ for all $`S`$.

*Asynchronous protocol.* The waiting time $`X`$ in the state $`S`$ is independent of the vertex that learns the rumour next, and $`\mathbb E\,e^{\theta X}=\bigl(1-\frac\theta{A(S)}\bigr)^{-1}`$. So $`\mathbb E\,e^{\theta T}`$ is at most the maximum of $`\prod_k\bigl(1-\frac\theta{A_k}\bigr)^{-1}`$ over all admissible orders. The function $`-\log(1-x)`$ is convex, so it is at most $`\frac{x\log(1/\delta)}{1-\delta}`$ for $`0\le x\le1-\delta`$. By Lemma 2.2

```math
\sum_{k=1}^{n-1}-\log\Bigl(1-\frac\theta{A_k}\Bigr)\le\frac{\log(1/\delta)}{1-\delta}\,\theta\cdot6(n-1)\le24\log\frac1\delta .
```

So $`\mathbb P(T>t)\le\delta^{-24}e^{-\theta t}`$. This is $`\frac1n`$ for

```math
t=\frac n4\cdot\frac{\log n+24\log\log n}{1-1/\log n}=\frac n4\bigl(\log n+24\log\log n+O(1)\bigr).
```

*Synchronous protocol.* If exactly the vertices of $`S`$ know the rumour, let $`c(x)`$ be the number of edges at $`x`$ between $`S`$ and $`V\setminus S`$. The calls are independent. So the probability that no vertex learns the rumour in one round is

```math
\pi=\prod_x\Bigl(1-\frac{c(x)}{d(x)}\Bigr)\le\exp\Bigl(-\sum_x\frac{c(x)}{d(x)}\Bigr)=e^{-A(S)}.
```

The number $`X\ge1`$ of rounds until the set changes is geometric and independent of the next set. With $`A=A(S)`$

```math
\mathbb E\,e^{\theta X}=\frac{e^\theta(1-\pi)}{1-\pi e^\theta}\le\frac{e^\theta(1-e^{-A})}{1-e^{-(A-\theta)}}\le\frac{e^\theta}{1-\theta/A}.
```

The first inequality holds because the fraction increases with $`\pi`$, and the second one because $`\frac{1-e^{-x}}x`$ decreases. All vertices that learn the rumour in one round have a neighbour that knew it before. So if we list them one after the other, in any order, we get an admissible order, and the sets that occur in the process are some of its sets $`S_k`$. The factor $`e^\theta(1-\frac\theta{A_k})^{-1}`$ of a set that is skipped is at least $`1`$. So $`\mathbb E\,e^{\theta T}`$ is at most the maximum of $`e^{\theta(n-1)}\prod_k\bigl(1-\frac\theta{A_k}\bigr)^{-1}`$, which is at most $`e^4\delta^{-24}`$. The rest is as before. The factor $`e^4`$ and the rounding to an integer are in the $`O(1)`$. $`\square`$

## 5. Proof of Theorem 1.3

*Lower bound.* Let $`c=\frac{2n-1}{n-1}`$. In the proof of [F, Theorem 1.1] it is shown that $`\mathbb P(T\le t)\le\exp(-(n-1)e^{-ct})`$ for every start. For $`t=\mathrm{gst}_{\mathrm a}(G)`$ the left side is at least $`1-\frac1n`$. So $`(n-1)e^{-ct}\le-\log(1-\frac1n)\le\frac1{n-1}`$, and

```math
t\ge\frac{2\log(n-1)}c=\log(n-1)-\frac{\log(n-1)}{2n-1}\ge\log n-1 .
```

The last step holds because $`\log\frac n{n-1}\le\frac1{n-1}\le\frac12`$ and $`\frac{\log(n-1)}{2n-1}\lt\frac12`$.

*The graph.* Let $`N`$ be even, $`D=\lceil\log N\rceil`$, $`u_0=\frac N{20D^2}`$ and $`\varepsilon=\frac1{\log D}`$. By [F, Lemma 4.1] there is for all large $`N`$ a union $`H`$ of $`D`$ perfect matchings on $`[N]=\lbrace1,\dots,N\rbrace`$, where an edge in several matchings is taken once, such that

* (a) every vertex has degree at least $`D-1`$ in $`H`$;
* (b) every $`U\subset[N]`$ with $`2\le|U|\le u_0`$ contains at most $`2|U|`$ edges;
* (c) for every $`U\subset[N]`$ with $`u_0\le|U|=u\le\frac N2`$ there are at least $`(1-\varepsilon)D\frac{u(N-u)}N`$ edges between $`U`$ and $`[N]\setminus U`$.

In (b) and (c) an edge is counted once for each matching that contains it. If $`n`$ is odd, let $`N=n-1`$ and join a new vertex $`h`$, the *hub*, to all vertices of $`[N]`$. Let $`K=[N]`$. If $`n`$ is even, let $`N=n`$, choose a vertex $`h`$ of $`[N]`$ as the hub, and join it to all other vertices. Let $`K=[N]\setminus\lbrace h\rbrace`$. In both cases let $`G`$ be the graph obtained and $`M=|K|=n-1`$.

(In [F] the case of even $`n`$ was treated with a leaf at the hub. Here this would not be good enough. If the start is this leaf, then it is still the only vertex that knows the rumour at time $`s`$ with probability about $`e^{-s}`$, and afterwards about $`\frac12\log n`$ is needed. So the guaranteed time would be about $`\frac32\log n`$ at least.)

By a suitable choice of $`C`$ we may assume that $`N`$ is large. The constants in $`O(\cdot)`$ and $`C_1,C_2,\dots`$ do not depend on $`n`$. A vertex $`v\in K`$ has $`c(v)`$ neighbours in $`K`$ with $`D-2\le c(v)\le D`$, and its degree in $`G`$ is $`c(v)+1`$, which is at least $`D-1`$ and at most $`D+1`$. Suppose that $`k`$ vertices of $`K`$ know the rumour, let $`x=\min(k,M-k)`$, and let $`b`$ be the number of edges between these $`k`$ vertices and the rest of $`K`$. When we count multiple edges once and remove the edges to $`h`$, each vertex on the smaller side loses at most two edges. So by (a), (b) and (c)

```math
b\ge(D-6)x\quad(1\le x\le u_0),\qquad b\ge\Bigl(1-\varepsilon-\frac4D\Bigr)D\,\frac{k(M-k)}M\quad(x\ge u_0).\qquad\text{(5.1)}
```

For the second bound we use $`\frac{x(N-x)}N\ge\frac{x(M-x)}M`$ and $`\frac{N-x}N\ge\frac12`$. Edges in $`K`$ have rate at least $`\frac2{D+1}`$, and edges between $`K`$ and $`h`$ have rate at least $`\frac1{D+1}`$. Let

```math
\theta=2-\frac4{D+1}.
```

*One vertex.* If a vertex $`v\in K`$ is the only one that knows the rumour, or the only one that does not know it, then the rate at which the next vertex learns it is $`\sum_{u\sim v}r_{uv}\ge1+\frac{c(v)}{D+1}\ge2-\frac3{D+1}`$. So for this rate $`A`$ we have $`A-\theta\ge\frac1{D+1}`$ and $`\bigl(1-\frac\theta A\bigr)^{-1}\le2(D+1)`$.

*Start at the hub.* If $`h`$ and $`k`$ vertices of $`K`$ know the rumour, $`0\le k\le M-1`$, the rate is $`A\ge\frac{2b+M-k}{D+1}`$. By (5.1), for large $`N`$,

* if $`k\le\frac MD`$, then $`\frac\theta A\le\frac{4(D+1)}M`$, and the sum over these $`k`$ is $`O(1)`$;
* if $`k>\frac MD`$ and $`M-k\ge u_0`$, then $`\frac\theta A\le(1+O(\varepsilon))\bigl(\frac1k+\frac1{M-k}\bigr)`$. The sum is $`\log D+O(1)`$ over $`k\le\frac M2`$ and $`\log\frac M{u_0}+O(1)=2\log D+O(1)`$ over $`k>\frac M2`$, because $`\varepsilon\log D=1`$;
* if $`2\le M-k\le u_0`$, then $`\frac\theta A\le\frac{1+O(1/D)}{M-k}`$, and the sum is $`\log u_0+O(1)=\log n-2\log D+O(1)`$, because $`\frac{\log N}D\le1`$.

In these three cases $`\frac\theta A\le0.6`$, and the sum of the squares $`(\frac\theta A)^2`$ is $`O(1)`$. Since $`-\log(1-y)\le y+y^2`$ for $`0\le y\le0.6`$, the sum of $`-\log(1-\frac\theta A)`$ over all these $`k`$ is at most $`\log n+\log D+O(1)`$. For $`M-k=1`$ we have the factor $`2(D+1)`$. All these bounds hold for every order of the vertices. So for the start at $`h`$

```math
\mathbb E\,e^{\theta T_h}\le C_1\,nD^2 .\qquad\text{(5.2)}
```

*Start in $`K`$.* Let $`J=D^3`$, and let $`\tau`$ be the first time when $`h`$ knows the rumour or $`J`$ vertices of $`K`$ know it. For large $`N`$ we have $`J\le u_0`$. Before $`\tau`$ the hub does not know the rumour, and $`k`$ vertices of $`K`$ know it, $`1\le k\lt J`$. For $`k=1`$ we have the factor $`2(D+1)`$, and for $`2\le k\lt J`$ we have $`\frac\theta A\le\frac{\theta(D+1)}{2b}\le\frac{1+O(1/D)}k`$. So $`\mathbb E\,e^{\theta\tau}\le C_2DJ=C_2D^4`$.

For $`v\in K`$ we have $`\sum_{u\sim v}r_{uv}\le1+\frac D{D-1}+\frac1{n-1}\le3`$. So before $`\tau`$ the rate at which the next vertex learns the rumour is at most $`3k`$, and the rate for $`h`$ is at least $`\frac k{D+1}`$. Therefore, for every history, the next vertex is $`h`$ with probability at least $`p=\frac1{3(D+1)}`$. The probability that $`J`$ vertices of $`K`$ know the rumour before $`h`$ is at most $`(1-p)^{J-1}\le\exp\bigl(-\frac{D^3-1}{3(D+1)}\bigr)\le\frac1{2n}`$ for large $`N`$.

If $`h`$ knows the rumour at time $`\tau`$, then the time after $`\tau`$ is stochastically at most $`T_h`$. By the strong Markov property, Markov's inequality and (5.2)

```math
\mathbb P(T>t)\le\frac1{2n}+C_1nD^2\,\mathbb E\,e^{-\theta(t-\tau)}\le\frac1{2n}+C_3\,nD^6e^{-\theta t}.
```

This is at most $`\frac1n`$ if $`\theta t\ge2\log n+6\log D+\log(2C_3)`$. Since $`\log n\le D+1`$, this holds for some

```math
t=\frac{2\log n+6\log D+O(1)}{2-4/(D+1)}=\log n+3\log\log n+O(1).
```

By (5.2) the bound for the start at $`h`$ is smaller. $`\square`$

## 6. The largest synchronous average time

For the path, $`\mathrm{ast}_{\mathrm s}=\frac43n-2`$ for $`n\ge3`$ [ACMW, Section 2.3]. The program `sync.cpp` computes $`\mathrm{ast}_{\mathrm s}(G)`$ by a recursion over the sets of vertices that know the rumour. For each set it computes the probability of every possible next set by inclusion and exclusion.

| Range | Graphs | Graphs above $`\frac43n-2`$ | Graphs with the largest value | Distance to the next value |
|---|---|---|---|---|
| $`3\le n\le8`$ | all 12,111 connected graphs, one per isomorphism class | 0 | the path only | at least $`0.5`$ |
| $`n=9`$ | 2,834,835 graphs, which contain every connected graph at least once | 0 | the path only | $`0.530`$ |
| $`10\le n\le14`$ | all 5,352 trees, one per isomorphism class | 0 | the path only | $`1.000`$ |

For $`n=9`$ the graphs are obtained from every connected graph with eight vertices by adding a vertex with every non-empty neighbourhood. This gives every connected graph, because a connected graph has a vertex whose removal leaves it connected.

**This is not a proof, not even for these $`n`$.** The program uses floating-point numbers in double precision, without interval arithmetic and without a bound for the rounding errors. The largest values agree with $`\frac43n-2`$ in all ten printed decimals, and the next values are smaller by much more than the rounding errors that we expect. For $`n\le7`$ a separate program in another language (`small.py`) also finds no graph above $`\frac43n-2`$ and the same largest values. For $`n\le5`$ report ANS-639 confirmed the largest values, and that only the path has them, in exact arithmetic. As a control, the bound lowered by $`0.6`$ fails for 11 of the graphs with at most eight vertices. For $`n\ge10`$ we tested only trees. Later, [AMR-2026-069](../push-pull-synchronous-average/paper.md) computed the values for all connected graphs with $`n\le8`$ in exact arithmetic, with the same result, and proved the conjecture for all trees.

The bound in [ACMW] for all graphs is $`4.6n`$. In [AMR-2026-069](../push-pull-synchronous-average/paper.md) it is improved to $`(3-\sqrt2)n`$, about $`1.586n`$. A second bound there has the larger coefficient $`1.651`$, but it depends more on the degree of the start and is stronger if this degree is larger than about $`0.65n`$.

## 7. Programs and tests

The programs are not part of the proofs. There was no failure in the following tests.

| Statement | Range | Changed statement (control) and number of failures |
|---|---|---|
| Lemma 2.1 | all 115,148 sets in the 994 connected graphs with 3 to 7 vertices, exact | $`\frac{4.5}n`$ in place of $`\frac4n`$: 28 |
| $`\pi\le e^{-A}`$ | the same sets, floating point | $`e^{-1.3A}`$: 472 |
| Lemma 2.2 | the maximum over all orders in these 994 graphs, exact | $`0.7`$ in place of $`6`$: 73 |
| Theorem 1.1, asynchronous | the same graphs, floating point | $`\log n-0.25`$ in place of $`\log n+1`$: 29 (only $`n\le5`$) |
| Theorem 1.1, synchronous | the same graphs, floating point | $`\log n-0.5`$ in place of $`\log n+1`$: 34 |
| Theorem 1.3, lower bound | the same graphs, floating point | $`\log n+1`$ in place of $`\log n-1`$: 9 |
| Remark 3.1: $`S(t)^{1/t}`$ does not increase | the 141 connected graphs with 3 to 6 vertices, all starts, on a grid of times, floating point | $`S(t)^{1/t^{1.2}}`$: 169 asynchronous, 963 synchronous |
| Remark 3.1: the two bounds | the same graphs and starts | factor $`0.65`$: 807 asynchronous, 29 synchronous (there also without the summand $`1`$) |

Graphs with at most seven vertices have small degrees and do not test the main step in the proof of Lemma 2.2. So `orders.py` tests it on 1,596 orders of graphs that are made of complete graphs and stars, joined by single edges; there 912 slow indices occurred. The sum of $`\frac12d(v_k)+1`$ over the slow $`k`$ was never larger than $`n-1`$ (the set in the proof also contains $`v_k`$), and Lemma 2.2 held. The controls, with $`2d(v_k)`$ in place of $`\frac12d(v_k)+1`$ and with $`0.7`$ in place of $`6`$, failed for 169 and 6 orders.

`doublestar.py` computes the time that suffices with probability $`1-\frac1n`$ for the double star, started at a centre, by numerical integration. Divided by $`\frac14n\log n`$ it is $`1.0384`$, $`1.0039`$, $`1.0004`$ and $`1.0000`$ for $`n=10^2,10^3,10^4,10^5`$. The difference is $`4.4`$, $`6.8`$, $`9.1`$ and $`11.4`$, which is much smaller than the second term in Theorem 1.2. That term was not tested.

`simulate.py` simulates the graph of Section 5 for $`n=101`$ and $`n=401`$, one graph for each $`n`$, with 40,000 runs from the hub and from one other vertex. The empirical quantiles for the probability $`1-\frac1n`$ are $`6.76`$ and $`8.88`$ for $`n=101`$, and $`8.20`$ and $`10.86`$ for $`n=401`$, while $`\log n`$ is $`4.62`$ and $`5.99`$. For such small $`n`$ the term $`3\log\log n`$ is large. So this does not show the constant $`1`$; it is only weak evidence.

## 8. Earlier work and open questions

The bounds in [ACMW] for the guaranteed time follow from those for the average time by (3.1) and Markov's inequality. This gives the factor $`e`$ there. The double star, with its values (1.1), is from the same paper, as an example that the order of the bounds is right.

The step from (3.1) to (3.2) belongs to reliability theory, see Section 3. Only its application to this question is made here.

On 2026-12-25 we made six web searches, for the constants of the guaranteed time and for the inequalities of reliability theory. In the list of 24 works that cite [ACMW] in the database OpenAlex we read all titles, and in the 19 abstracts that are available there we read the sentences with words such as "constant", "tight" or "high probability". We did not find the constants of Theorems 1.2 and 1.3. This was mostly a search in titles, abstracts and summaries, so we cannot say that the papers themselves do not contain them. This also holds for the comparison of the two protocols by Giakkoupis, Nazari and Woelfel [GNW], of which we read only the abstract. The searches of the reviewer are listed in ANS-632. None of these searches was exhaustive, and we do not claim novelty.

**What remains open.**

- The best constants for the largest average time: Conjecture 1.4 for graphs with at least nine vertices that have a cycle and a vertex of degree at least seven, see AMR-2026-069, and the conjecture in AMR-2026-049.
- The second terms in Theorems 1.2 and 1.3. We do not know whether $`\log\log n`$ is needed.
- Whether the assumptions of [BCh] and [SS] are satisfied here, see Remark 3.1.

## 9. Provenance

- Claude: Theorems 1.2 and 1.3 and their proofs, Theorem 1.1 with $`\log n+2`$ in the working note, Remark 3.1, the conjecture, the programs and this text, except as stated next.
- [ACMW]: the inequality (3.1), the double star, and the question.
- Codex, report [ANS-632](../../reviews/ANS-632-codex-gst.md): the review of the working note. It found the three theorems proved. The form of Theorem 1.1 with $`\log n+1`$, its proof, the reference to [BCo], the example after the proof, and the advice to be careful with papers of which we read only the abstract are from this report. It also reproduced the outputs of `orders.py`, `doublestar.py` and an earlier version of `small.py` byte by byte, and confirmed the results with its own programs.
- Codex, report [ANS-639](../../reviews/ANS-639-codex-066-gst-confirm.md): the confirmation review. It found that Remark 3.1 must be restricted to integer times for the synchronous protocol, and it confirmed Conjecture 1.4 for $`n\le5`$ in exact arithmetic.

## Changes

- Version 4 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 3.
- 2026-12-26 (correction, no new version), after an audit by OpenAI Codex ([ANS-795](../../reviews/ANS-795-codex-audit-061.md)): `README.md` says that the lower bound $`\log n-1`$ is for the asynchronous protocol. The text itself is unchanged.
- Version 3 (2026-12-25): the results on the synchronous average time are now quoted from version 2 of AMR-2026-069. Conjecture 1.4 is proved there also for maximum degree at most six; the first lines, the abstract, the text after the conjecture in Section 1 and an open question in Section 8 say so. The upper end of the range for the constant in (5) is $`3-\sqrt2`$ in place of $`1.651`$, and the sentence on this bound in Section 6 was changed accordingly. The status and `README.md` were adapted. Everything else is unchanged. The changes in Sections 1, 6 and 8 were checked in ANS-664.
- Version 2 (2026-12-25): references to AMR-2026-069 in the abstract, in the table and after Conjecture 1.4 in Section 1, in Section 6 and in Section 8, with the reference [S]; the upper end $`4.6`$ of the range for the constant in (5) is now $`1.651`$. The sentences that we have no proof of Conjecture 1.4 and have not tried to improve $`4.6n`$ were replaced. The status and `README.md` were changed accordingly. In the formulas the sign $`\lt`$ is now typed as a TeX command, for the display in browsers. The theorems, the proofs, the conjecture, the programs and the data are unchanged. Not reviewed.
- Version 1 (2026-12-25): first public version.

## References

- [ACMW] H. Acan, A. Collevecchio, A. Mehrabian, N. Wormald, On the push&pull protocol for rumour spreading, arXiv:1411.0948.
- [BCh] M. Brown, N. R. Chaganty, On the first passage time distribution for a class of Markov chains, *Ann. Probab.* 11 (1983), 1000–1008, doi:10.1214/aop/1176993448. Only the abstract was read.
- [BCo] M. Brown, J. E. Cohen, Markov's inequality: sharpness, renewal theory, finite samples, reliability theory, 2023. Cited from ANS-632, where a link is given; not read.
- [F] AMR-2026-065, *The fastest graph for asynchronous push&pull rumour spreading*, 2026, [papers/push-pull-fastest-graph](../push-pull-fastest-graph/paper.md).
- [GNW] G. Giakkoupis, Y. Nazari, P. Woelfel, How asynchrony affects rumor spreading time, *PODC 2016*. Only the abstract was read.
- [S] AMR-2026-069, *The largest average time of synchronous push&pull rumour spreading: trees, and a linear bound for all graphs*, 2026, [papers/push-pull-synchronous-average](../push-pull-synchronous-average/paper.md).
- [SS] M. Shaked, J. G. Shanthikumar, IFRA properties of some Markov jump processes with general state space, *Math. Oper. Res.* 12 (1987), 562–568, doi:10.1287/moor.12.3.562. Only the abstract was read.
