# The fastest graph for asynchronous push&pull rumour spreading

2026-12-25 (version 1)

> **Status.** AMR-2026-065, a counterpart of [AMR-2026-049](../push-pull-slowest-graph/paper.md), which is about the slowest graph. Written by an AI system (Anthropic Claude). The theorems were proved in a working note in Japanese. A second AI system (OpenAI Codex) reviewed the first version of the note in [ANS-615](../../reviews/ANS-615-codex-pushpull-fastest.md): it found the three theorems proved, asked for one repair in the proof of Theorem 1.3 for starts other than the hub, and confirmed the exact values for $`n\le8`$ with its own programs. The repaired second version of the note was reviewed in [ANS-628](../../reviews/ANS-628-codex-pushpull-confirm.md), which found the repair and the changed programs correct and asked for no further correction. **This English text has not been reviewed.** **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 7).

## Abstract

In the asynchronous push&pull protocol every vertex of a connected graph calls a uniformly random neighbour at rate one, and a rumour known to one of the two is then known to both. How small can the expected time be until all $`n`$ vertices know the rumour? For the complete graph, and for a star started at its centre, it is $`\frac{n-1}nH_{n-1}=\log n+O(1)`$. We show that this is not the minimum: over all connected graphs with $`n`$ vertices and all starts, the smallest expected time is $`\frac12\log n+\frac12\log\log n+O(1)`$. If the start is the worst one for the graph, the smallest value is $`\frac12\log n+\Theta(\log\log n)`$. So the constant $`\frac15`$ in the lower bound $`\frac15\log n`$ of Acan, Collevecchio, Mehrabian and Wormald can be replaced by $`\frac12`$ and by nothing larger. The fast graphs have one hub that is joined to all other vertices, and a sparse random graph on the other vertices. We also determine the smallest expected time and the graphs that attain it for $`n\le8`$; for $`5\le n\le8`$ there is only one such graph, and it also has a hub.

## 1. Results

Let $`G`$ be a finite connected simple graph with $`n\ge3`$ vertices, and let $`d(v)`$ be the degree of $`v`$. Every vertex has an independent Poisson clock of rate one. When the clock of $`x`$ rings, $`x`$ calls a uniformly random neighbour $`y`$, and if one of $`x,y`$ knows the rumour, then afterwards both know it. At time $`0`$ only the vertex $`s`$ knows the rumour. Let $`T`$ be the time when all vertices know it, let $`a(G,s)=\mathbb E\,T`$, and let $`a^*(G)=\max_sa(G,s)`$. So the calls along an edge $`uv`$, in both directions together, have the rate

```math
r_{uv}=\frac1{d(u)}+\frac1{d(v)} .
```

We write $`\log`$ for the natural logarithm, $`H_m=1+\frac12+\dots+\frac1m`$, $`x^+=\max(x,0)`$, and $`\gamma`$ for Euler's constant.

**Theorem 1.1.** *For all $`G`$ and $`s`$&#8203;*

```math
a(G,s)\ge\frac{n-1}{2n-1}\bigl(\log(n-1)+\gamma\bigr)\ge\tfrac12\log n-1 .
```

**Theorem 1.2.** *For all $`G`$ and $`s`$&#8203;*

```math
a(G,s)\ge\tfrac12\log n+\tfrac12\log\log n-14 .
```

**Theorem 1.3.** *There is a constant $`C`$ such that for every $`n\ge3`$ there is a connected graph $`G`$ with $`n`$ vertices and a vertex $`h`$ with*

```math
a(G,h)\le\tfrac12\log n+\tfrac12\log\log n+C,\qquad a^*(G)\le\tfrac12\log n+\log\log n+C .
```

Hence

```math
\min_{G,s}a(G,s)=\tfrac12\log n+\tfrac12\log\log n+O(1),\qquad\min_Ga^*(G)=\tfrac12\log n+\Theta(\log\log n).
```

Acan, Collevecchio, Mehrabian and Wormald [ACMW, Theorem 1] proved $`\frac15\log n<a^*(G)<4n`$ for large $`n`$, and asked for the best constants (their Open problem 3). By Theorems 1.2 and 1.3 the best constant on the left is $`\frac12`$. We say nothing here about the other constants in their question.

For the complete graph the rate at which the next vertex learns the rumour is $`\frac{2k(n-k)}{n-1}`$ if $`k`$ vertices know it, and for a star started at its centre this rate is $`\frac{(n-k)n}{n-1}`$. In both cases the sum of the reciprocals over $`1\le k\le n-1`$ is $`\frac{n-1}nH_{n-1}`$. Section 5 gives the exact minimum for $`n\le8`$.

The proofs of Theorems 1.1 to 1.3 do not depend on a computation.

## 2. Two clocks at every edge, and Theorem 1.1

For a vertex $`v`$ let

```math
\ell_v=\sum_{u\sim v}\frac1{d(u)},\qquad q_v=\sum_{u\sim v}r_{uv}=1+\ell_v .
```

Then $`\sum_v\ell_v=\sum_ud(u)\frac1{d(u)}=n`$ and $`\sum_vq_v=2n`$.

**Two clocks** [ACMW, Proposition 16]**.** Put two independent Poisson clocks of rate $`r_{uv}`$ on every edge $`uv`$, one near $`u`$ and one near $`v`$. When the clock near $`u`$ rings and $`v`$ knows the rumour, $`u`$ learns it. If exactly one end of the edge knows the rumour, only the clock near the other end has an effect, and its rate is $`r_{uv}`$. So the set of the vertices that know the rumour has the same law as in the original process, and we use this form from now on.

**Lemma 2.1.** *Let $`W`$ be a set of vertices that is determined by the history up to a fixed time $`t_0`$, let $`t\ge0`$ and $`m=\sum_{v\in W}e^{-q_vt}`$. Given this history, the probability that for every $`v\in W`$ a clock near $`v`$ rings in $`(t_0,t_0+t]`$ is at most $`e^{-m}`$.*

*Proof.* The clocks near $`v`$ together form a Poisson process of rate $`q_v`$. For different $`v`$ these processes are independent, and after $`t_0`$ they are independent of the history. So the probability is $`\prod_{v\in W}(1-e^{-q_vt})\le e^{-m}`$. $`\square`$

With only one clock at each edge the first calls at neighbouring vertices are not independent, and the product formula is false in general.

*Proof of Theorem 1.1.* A vertex $`v\ne s`$ can learn the rumour only when a clock near $`v`$ rings. We use Lemma 2.1 with $`t_0=0`$ and $`W=V\setminus\lbrace s\rbrace`$. Since $`q_s\ge1`$, we have $`\sum_{v\ne s}q_v\le2n-1`$. So by the inequality of the arithmetic and the geometric mean $`m\ge(n-1)e^{-ct}`$ with $`c=\frac{2n-1}{n-1}`$, and

```math
\mathbb P(T\le t)\le\exp\bigl(-(n-1)e^{-ct}\bigr)\qquad(t\ge0).
```

The right side is the distribution function of $`\frac{\log(n-1)+Z}c`$, where $`Z`$ has the standard Gumbel distribution, with mean $`\gamma`$. Since $`T\ge0`$, $`a(G,s)\ge\mathbb E\bigl(\frac{\log(n-1)+Z}c\bigr)^+\ge\frac{\log(n-1)+\gamma}c`$. The second inequality of the theorem holds because $`\frac{\log(n-1)}{2(2n-1)}+\frac12\log\frac n{n-1}<1`$. $`\square`$

The tools in this proof are those of [ACMW, Section 3.3]: independent first rings, $`\sum_vq_v=2n`$, and the product with the inequality of the means. There one time is fixed and the mean of the $`q_v`$ is bounded by $`3`$. Here the bound is kept for all $`t`$ and integrated, and the mean is bounded by $`c`$.

*Remark (ANS-615).* The function $`q\mapsto\log(1-e^{-qt})`$ is concave. So $`\mathbb P(T\le t)\le(1-e^{-ct})^{n-1}`$, which gives $`a(G,s)\ge\frac{n-1}{2n-1}H_{n-1}`$. We do not use this.

## 3. The start of the process, and Theorem 1.2

A graph in which the rumour spreads fast at the start must have vertices with large $`\ell_v`$. Then other vertices have $`\ell_v<1`$, and these are slow at the end. We measure this by $`\eta`$, where

```math
\eta n=\sum_v(\ell_v-1)^+=\sum_v(1-\ell_v)^+,\qquad0\le\eta\le1 .
```

The two sums are equal because $`\sum_v(\ell_v-1)=0`$. Let $`I(t)`$ be the set of the vertices that know the rumour at time $`t`$.

**Lemma 3.1.** $`\mathbb E|I(t)|\le(1+\frac{\eta n}2)e^{2t}`$ *for $`t\ge0`$.*

*Proof.* If $`I`$ is the set of the vertices that know the rumour, the next vertex learns it at a rate of at most $`\sum_{u\in I}q_u\le2|I|+\sum_u(\ell_u-1)^+=2|I|+\eta n`$. So $`f(t)=\mathbb E|I(t)|`$ satisfies $`f'\le2f+\eta n`$ and $`f(0)=1`$. $`\square`$

**Lemma 3.2.** *Let $`n\ge9`$, $`n^{-1/2}\le\kappa\le\frac12`$ and $`-1\le\delta\le1`$, and suppose that $`1-\ell_v\ge\delta`$ for at least $`2\kappa n`$ vertices $`v`$. Then*

```math
a(G,s)\ge\frac12\log^+\frac\kappa{4(\eta+2/n)}+\frac{\log(\kappa n)-\log3}{2-\delta}-\frac12 .\qquad\text{(3.1)}
```

*Proof.* Let $`t_0`$ and $`t_1`$ be the first and the second term on the right side, and let $`\tau=t_0+t_1`$. Since $`\kappa n\ge\sqrt n\ge3`$, both are at least $`0`$. We show

```math
\mathbb P(T\le\tau-2x)\le\tfrac14e^{-x}\qquad(x\ge0).\qquad\text{(3.2)}
```

Let $`t_0'=(t_0-x)^+`$ and $`t_1'=t_1-x`$. If $`t_0'>0`$, then $`t_0>0`$, and by Lemma 3.1 $`\mathbb E|I(t_0')|\le\frac n2(\eta+\frac2n)e^{2t_0}e^{-2x}=\frac{\kappa n}8e^{-2x}`$. So by Markov's inequality $`|I(t_0')|>\kappa n`$ has probability at most $`\frac18e^{-2x}`$. If $`t_0'=0`$, then $`|I(t_0')|=1\le\kappa n`$.

*The case $`t_1'\ge0`$.* If $`|I(t_0')|\le\kappa n`$, then $`W=\lbrace v:1-\ell_v\ge\delta\rbrace\setminus I(t_0')`$ has at least $`\kappa n`$ elements, and $`q_v\le2-\delta`$ for $`v\in W`$. If $`T\le t_0'+t_1'`$, then for every $`v\in W`$ a clock near $`v`$ rings in $`(t_0',t_0'+t_1']`$. By Lemma 2.1 this has probability at most $`e^{-m}`$ with $`m\ge\kappa n\,e^{-(2-\delta)t_1'}=3e^{(2-\delta)x}\ge3e^x`$. Since $`\tau-2x\le t_0'+t_1'`$, the probability in (3.2) is at most $`\frac18e^{-2x}+e^{-3e^x}`$. Here $`e^{-3e^x}\le\frac18e^{-x}`$, because this holds for $`x=0`$ and the logarithm of the left side decreases faster. This gives (3.2).

*The case $`t_1'<0`$.* Then $`\tau-2x<t_0-x`$. If $`t_0-x\le0`$, the probability is $`0`$. Otherwise $`T\le\tau-2x`$ implies $`|I(t_0')|=n>\kappa n`$, which has probability at most $`\frac18e^{-2x}`$.

Finally $`a(G,s)\ge\mathbb E\min(T,\tau)\ge\tau-\int_0^\infty\mathbb P(T\le\tau-y)\,dy\ge\tau-\int_0^\infty\frac14e^{-y/2}\,dy=\tau-\frac12`$. $`\square`$

*Proof of Theorem 1.2.* Let $`L=\log n`$ and $`y=(\eta+\frac2n)L`$. If $`\frac12\log L\le13`$, the claim follows from Theorem 1.1. So let $`L>e^{26}`$. We have $`\frac12\log\frac1{\eta+2/n}=\frac12\log L-\frac12\log y`$.

(i) *Let $`y\le16.5`$.* Then $`\eta\le\frac{16.5}L<\frac12`$. Fewer than $`\frac n2`$ vertices have $`\ell_v-1>2\eta`$. So we can use Lemma 3.2 with $`\kappa=\frac14`$ and $`\delta=-2\eta`$. Since $`\frac1{2+2\eta}\ge\frac12-\frac\eta2`$, the second term of (3.1) is at least $`\frac12L-\frac12\log4-\frac{\eta L}2-\log3`$. The first term is at least $`\frac12\log L-\frac12\log y-\frac12\log16`$. Together

```math
a(G,s)\ge\tfrac12L+\tfrac12\log L-\Bigl(\tfrac12\log y+\tfrac y2+\log8+\log3+\tfrac12\Bigr)\ge\tfrac12L+\tfrac12\log L-14 .
```

(ii) *Let $`y>16.5`$.* We order the numbers $`(1-\ell_v)^+`$ by size, the largest first, and let $`\delta_i`$ be the number at place $`\lceil2^{-i}n\rceil`$. Let $`J`$ be the largest integer with $`2^{-J-2}\ge n^{-1/2}`$. For $`0\le j\le J`$ with $`\delta_{j+1}>0`$ we can use Lemma 3.2 with $`\kappa=2^{-j-2}`$ and $`\delta=\delta_{j+1}`$. Since $`\frac1{2-\delta}\ge\frac12+\frac\delta4`$ and $`\log(\kappa n)\ge\frac L2`$, we get

```math
a(G,s)\ge\tfrac12L+\tfrac12\log L+\Bigl[\log\kappa+\frac{\delta L}8-\tfrac12\log y\Bigr]-2.3 .
```

If there is a $`j`$ with $`0\le j\le J`$ and $`\delta_{j+1}>0`$ for which the bracket is at least $`-11`$, we are done. Suppose that there is none. Then for all $`0\le j\le J`$

```math
\delta_{j+1}\le\frac8L\Bigl(\tfrac12\log y+(j+2)\log2-11\Bigr)^+ ,
```

which is trivial if $`\delta_{j+1}=0`$. The numbers at the places from $`\lceil2^{-j-1}n\rceil+1`$ to $`\lceil2^{-j}n\rceil`$ are at most $`\delta_{j+1}`$, and there are at most $`2^{-j}n`$ of them. The first $`\lceil2^{-J-1}n\rceil\le2^{-J}n`$ numbers are at most $`1`$, and $`2^{-J}<8n^{-1/2}`$. We add all numbers and get

```math
\eta L\le8\sum_{j\ge0}2^{-j}\Bigl(\tfrac12\log y+(j+2)\log2-11\Bigr)^++\frac{8L}{\sqrt n}.
```

The last term is less than $`1`$. Since $`y>16.5>\frac{4L}n`$, we have $`\eta L=y-\frac{2L}n\ge\frac y2`$. So

```math
\frac y2\le f(y):=1+8\sum_{j\ge0}2^{-j}\Bigl(\tfrac12\log y+(j+2)\log2-11\Bigr)^+ .\qquad\text{(3.3)}
```

- For $`16.5\le y\le150`$ we have $`\frac12\log y\le2.51`$. Only the terms with $`j\ge11`$ are positive, and $`f(y)\le1+8\sum_{j\ge11}2^{-j}\cdot0.7\,(j-10)<1.1<\frac y2`$.
- For $`y\ge150`$ we omit $`-11`$. Since $`\sum_j2^{-j}=2`$ and $`\sum_j(j+2)2^{-j}=6`$, we get $`f(y)\le8\log y+34.3`$. This is less than $`75`$ for $`y=150`$, and $`\frac8y<\frac12`$ for $`y\ge150`$. So $`f(y)<\frac y2`$.

Both contradict (3.3). $`\square`$

The constant $`14`$ is not optimized.

## 4. A fast graph, and Theorem 1.3

Let $`N`$ be even, $`D=\lceil\log N\rceil`$, and let $`H`$ be the union of $`D`$ independent uniformly random perfect matchings on $`[N]=\lbrace1,\dots,N\rbrace`$. An edge that is in several matchings is taken once in $`H`$. The graph $`G`$ is $`H`$ together with a vertex $`h`$, the *hub*, that is joined to all vertices of $`[N]`$. So $`n=N+1`$. For even $`n`$ we take $`N=n-2`$ and add one more vertex $`w`$ that is joined only to $`h`$.

The vertices of $`[N]`$ have degree at most $`D+1`$. So the edges of $`H`$ have rate at least $`\frac2{D+1}`$, and the edges from $`h`$ to $`[N]`$ have rate at least $`\frac1{D+1}`$. Let $`u_0=\frac N{20D^2}`$ and $`\varepsilon=\frac1{\log D}`$. "With multiplicity" means that an edge is counted once for each matching that contains it.

**Lemma 4.1.** *For $`N\to\infty`$ the following holds with probability $`1-o(1)`$.*

* (a) *Every vertex has degree at least $`D-1`$ in $`H`$.*
* (b) *Every $`U\subset[N]`$ with $`2\le|U|\le u_0`$ contains, with multiplicity, at most $`2|U|`$ edges.*
* (c) *For every $`U\subset[N]`$ with $`u_0\le|U|=u\le\frac N2`$ there are, with multiplicity, at least $`(1-\varepsilon)D\,\frac{u(N-u)}N`$ edges between $`U`$ and its complement.*

*Proof.* (a) For a fixed vertex the probability that its degree in $`H`$ is at most $`D-2`$ is $`O(D^4/N^2)`$. We add over the $`N`$ vertices.

(b) Suppose that $`U`$ has $`u`$ elements and contains at least $`2u`$ edges. Then we can choose $`2u`$ different pairs of a matching and an edge in $`U`$ that are all present. For $`j`$ given disjoint edges in $`U`$ the probability that one matching contains all of them is $`\frac1{(N-1)(N-3)\cdots(N-2j+1)}\le(\frac2N)^j`$, because $`2j\le u\le\frac N2`$. So $`2u`$ given pairs are all present with probability at most $`(\frac2N)^{2u}`$. There are at most $`(\frac{eDu}4)^{2u}`$ choices of the pairs and at most $`(\frac{eN}u)^u`$ sets $`U`$. The product of the three numbers is at most $`\bigl(\frac{e^3D^2u}{4N}\bigr)^u`$. For $`u\le u_0`$ the base is less than $`0.26`$, and for $`u\le\sqrt N`$ it tends to $`0`$ uniformly. So the sum over $`2\le u\le u_0`$ tends to $`0`$.

(c) Let $`e_M`$ be the number of edges of the matching $`M`$ in $`U`$. Then $`\mathbb E\,e_M=\frac{u(u-1)}{2(N-1)}`$, and $`M`$ has $`u-2e_M`$ edges between $`U`$ and its complement, with mean $`\frac{u(N-u)}{N-1}`$. We reveal the partners of the vertices of $`U`$ one after the other. Given what is already revealed, the matchings in which the next vertex $`x`$ has the partner $`y`$ and those in which it has the partner $`y'`$ are in bijection: if $`z`$ is the partner of $`y'`$, we replace $`\lbrace x,y\rbrace,\lbrace y',z\rbrace`$ by $`\lbrace x,y'\rbrace,\lbrace y,z\rbrace`$. This changes $`e_M`$ by at most $`2`$. So the conditional expectation of $`e_M`$ changes by at most $`2`$ in each step. There are at most $`Du`$ steps for all $`D`$ matchings, and the inequality of Azuma and Hoeffding gives

```math
\mathbb P\Bigl(\sum_M(e_M-\mathbb E\,e_M)\ge\lambda\Bigr)\le\exp\Bigl(-\frac{\lambda^2}{8Du}\Bigr).
```

For $`\lambda=\frac{\varepsilon Du}4`$ we have $`2\lambda=\frac{\varepsilon Du}2\le\varepsilon D\frac{u(N-u)}N`$. So (c) fails for $`U`$ with probability at most $`\exp(-\frac{\varepsilon^2Du}{128})`$. For $`u\ge u_0`$ there are at most $`(20eD^2)^u`$ sets $`U`$, and $`\frac{\varepsilon^2D}{128}>\log(20eD^2)+1`$ for large $`D`$. So the sum over all these $`U`$ tends to $`0`$. $`\square`$

*Proof of Theorem 1.3.* By a suitable choice of $`C`$ we may assume that $`N`$ is large. We fix a graph $`H`$ with the properties (a), (b), (c). Suppose that $`k`$ vertices of $`[N]`$ know the rumour, let $`x=\min(k,N-k)`$, and let $`b`$ be the number of edges of $`H`$ between these $`k`$ vertices and the other vertices of $`[N]`$. By (a) each vertex loses at most one edge when multiple edges are taken once. So for the smaller side of the cut at most $`x`$ edges are lost, and

```math
b\ge(D-5)x\quad(1\le x\le u_0),\qquad b\ge(1-\varepsilon')D\,\frac{k(N-k)}N\quad(x\ge u_0),\qquad\varepsilon'=\varepsilon+\frac2D .\qquad\text{(4.1)}
```

The first bound follows from (b), and for $`x=1`$ from (a). The second one follows from (c) and $`\frac{k(N-k)}N\ge\frac x2`$.

*Start at the hub.* If $`h`$ knows the rumour, the next vertex of $`[N]`$ learns it at a rate $`A\ge\frac{2b+(N-k)}{D+1}`$. So the expected time until all of $`[N]`$ knows the rumour is at most the sum of the largest possible $`\frac1A`$ over $`0\le k\le N-1`$.

- For $`0\le k\le\frac ND`$ we use $`A\ge\frac{N-k}{D+1}\ge\frac N{2(D+1)}`$. The sum is $`O(1)`$.
- For $`\frac ND<k\le\frac N2`$ we have $`\frac1A\le\frac{1+O(\varepsilon)}2\bigl(\frac1k+\frac1{N-k}\bigr)`$. The sum is $`\frac12\log D+O(1)`$, because $`\varepsilon\log D=1`$.
- For $`\frac N2<k\le N-u_0`$ the same bound gives $`\frac12\log\frac N{u_0}+O(1)`$, because $`\varepsilon\log\frac N{u_0}=O(1)`$.
- For $`1\le N-k\le u_0`$ we have $`\frac1A\le\frac{D+1}{2(D-5)(N-k)}`$. The sum is $`\frac12\log u_0+O(1)`$, because $`\frac{\log N}D\le1`$.

Together this is $`\frac12\log N+\frac12\log D+O(1)=\frac12\log n+\frac12\log\log n+O(1)`$. The vertex $`w`$, if there is one, learns the rumour from $`h`$ after a mean time of at most $`1`$.

*Other starts.* Let the start be in $`[N]`$, and let $`\tau_h`$ be the time when $`h`$ learns the rumour. Before $`\tau_h`$ the vertex $`w`$ does not know it. Suppose that $`h`$ does not know the rumour and that $`k`$ vertices of $`[N]`$ know it, $`1\le k\le N`$, and let $`A`$ be the rate at which the next vertex learns it. By (a) the vertices of $`[N]`$ have degree at least $`D`$ in $`G`$. So $`q_v\le1+D\cdot\frac1D+\frac1N\le3`$ for $`v\in[N]`$, and $`A\le3k`$. The hub learns the rumour at a rate of at least $`\frac k{D+1}`$. Therefore, for every history, the next vertex is $`h`$ with probability at least $`p=\frac1{3(D+1)}`$, and the probability that $`k`$ vertices of $`[N]`$ know the rumour before $`h`$ is at most $`(1-p)^{k-1}`$. We use two bounds for $`\frac1A`$. For $`k\le u_0`$, (4.1) gives $`\frac1A\le\frac{D+1}{2b}\le\frac{D+1}{2(D-5)k}`$. For every $`k`$, also for $`k=N`$, where $`b=0`$, the rate of the hub alone gives $`\frac1A\le\frac{D+1}k`$. Hence

```math
\mathbb E\,\tau_h\le\frac{D+1}{2(D-5)}\sum_{k\ge1}\frac{(1-p)^{k-1}}k+(D+1)\sum_{k>u_0}\frac{(1-p)^{k-1}}k .
```

The first term is $`\bigl(\frac12+O(\frac1D)\bigr)\frac{-\log p}{1-p}=\frac12\log D+O(1)`$. The second one is at most $`\frac{3(D+1)^2}{u_0}(1-p)^{\lfloor u_0\rfloor}=o(1)`$.

If more vertices know the rumour at the start, then with the same clocks all vertices know it at the same time or earlier. So by the strong Markov property the mean time after $`\tau_h`$ is at most the time for the start at the hub. This gives $`\frac12\log n+\log\log n+O(1)`$ for every start in $`[N]`$. From $`w`$ the rumour reaches $`h`$ after a mean time of at most $`1`$. $`\square`$

## 5. The fastest graphs with at most eight vertices

The expected remaining time $`E(S)`$, if exactly the vertices of $`S`$ know the rumour, satisfies $`E(V)=0`$ and

```math
E(S)=\frac{1+\sum_{v\notin S}\lambda_v(S)\,E(S\cup\lbrace v\rbrace)}{\sum_{v\notin S}\lambda_v(S)},\qquad\lambda_v(S)=\sum_{u\in S,\ u\sim v}r_{uv}.
```

The program `small.py` solves this with fractions for all connected graphs with $`3\le n\le8`$ vertices, one per isomorphism class, and all starts.

| $`n`$ | graphs | $`\frac{n-1}nH_{n-1}`$ | minimum of $`a(G,s)`$ | graphs and starts with the minimum |
|---|---|---|---|---|
| 3 | 2 | $`1`$ | $`1`$ | star from its centre; $`K_3`$ |
| 4 | 6 | $`\frac{11}8`$ | $`\frac{11}8`$ | star from its centre; $`K_4`$ |
| 5 | 21 | $`\frac53=1.6666\dots`$ | $`\frac{9819}{5957}=1.6483\dots`$ | hub joined to a cycle $`C_4`$ (wheel) |
| 6 | 112 | $`\frac{137}{72}=1.9027\dots`$ | $`\frac{180611}{96096}=1.8794\dots`$ | hub joined to a cycle $`C_5`$ (wheel) |
| 7 | 853 | $`\frac{21}{10}`$ | $`\frac{71088}{34615}=2.0536\dots`$ | hub joined to $`K_{3,3}`$ |
| 8 | 11117 | $`\frac{363}{160}=2.2687\dots`$ | $`2.2155\dots`$ | hub joined to $`K_{3,3}`$ with one edge subdivided once |

For $`5\le n\le8`$ the graph is unique up to isomorphism, and the start is the hub. The exact minimum for $`n=8`$ is in the output of the program. We do not know whether the fastest graphs with more vertices have a hub.

## 6. Programs and tests

`small.py` computes the table of Section 5. Report ANS-615 generated all connected graphs again and confirmed the minima and the uniqueness with its own programs, which use integer intervals for all starts and fractions for the remaining candidates.

The other programs are not part of the proofs. `steps.py` tests steps of the lower bound. There was no failure.

| Statement | Range | Changed statement (control) and number of failures |
|---|---|---|
| $`\sum_vq_v=2n`$ | the 141 connected graphs with 3 to 6 vertices, exact | none, so this is a weak test |
| the rate is at most $`2\lvert I\rvert+\eta n`$ (Lemma 3.1) | the 7,670 proper non-empty subsets in these graphs, exact | without $`\eta n`$: 514 |
| Theorem 1.1 | the same 141 graphs, best start, floating point | factor increased by $`0.4`$: 7 |
| the product in Lemma 2.1 | wheel, star, path and complete graph with 12 vertices, two times, 4,000 simulations each | one clock at each edge: 6 of 8 |
| $`f(y)<\frac y2`$ in the proof of Theorem 1.2 | $`y=16.5\cdot1.01^k`$, $`0\le k<3000`$, floating point | $`1`$ in place of $`11`$: 193 |

Theorem 1.2 and Lemma 3.2 were not tested on graphs, because with their constants they are trivial for graphs of the size that we can handle.

`sets.py` tests the first bound in (4.1) on 63 random graphs with $`N=1000,10000,100000`$, for 16,920 connected sets that were grown greedily so that the boundary is small. The sets have up to $`\max(\lfloor u_0\rfloor,2)`$ vertices, that is 2, 5 and 34. There was no failure. The control $`b\ge(D-1)x`$ failed in 9,443 cases. Some of these graphs have a vertex that loses two edges, so property (a) cannot be assumed for these $`N`$; the program counts the edges of $`H`$ itself. Property (c) was not tested, because its proof needs a very large $`D`$.

`simulate.py` is a simulation in floating point. For each $`n`$ it draws one graph $`G`$ of Section 4 and starts the process at the hub many times. The errors are standard errors.

| $`n`$ | runs | mean time | $`\frac12\log n+\frac12\log\log n`$ | difference | $`\frac{n-1}nH_{n-1}`$ |
|---|---|---|---|---|---|
| 101 | 4,000 | $`4.448\pm0.012`$ | $`3.072`$ | $`1.376`$ | $`5.136`$ |
| 1,001 | 600 | $`5.792\pm0.030`$ | $`4.421`$ | $`1.371`$ | $`7.478`$ |
| 10,001 | 60 | $`7.027\pm0.095`$ | $`5.715`$ | $`1.311`$ | $`9.787`$ |
| 100,001 | 8 | $`8.188\pm0.325`$ | $`6.978`$ | $`1.210`$ | $`12.090`$ |

## 7. Earlier work and open questions

[ACMW, Theorem 1] is quoted in Section 1. Their lower bound is proved with the two clocks of Section 2, and their example for its order is the star. We read the text of [ACMW] in an HTML version. It does not name the best constant or a fastest graph.

On 2026-12-24 we made six web searches, for the fastest graph, for the constant in the lower bound, for graphs with a hub and an expander, and for later work on Open problem 3. In the database OpenAlex we looked at the 24 works that cite [ACMW]: all titles, and the abstracts of the 19 works that have one there, most of them only by searching for words. The searches of the reviewer are listed in ANS-615 and ANS-628. We did not find the constant $`\frac12`$ or a result about the fastest graph. These searches were not exhaustive, and we do not claim novelty.

The title of [PR] can suggest a contradiction to Theorem 1.1. According to its abstract, which is all that we read, it is about complete graphs in which the clocks of the vertices have different rates. This is another model.

**What remains open.**

- By Theorems 1.2 and 1.3, $`\min_Ga^*(G)-\frac12\log n`$ is between $`\frac12\log\log n-14`$ and $`\log\log n+C`$. We do not know the coefficient of $`\log\log n`$, or whether there is a limiting coefficient.
- Which graphs are the fastest ones for $`n\ge9`$?
- The best constant in the upper bound $`a^*(G)<4n`$ of [ACMW]. In [P] we conjecture that the largest value is $`n-\frac53`$.

## 8. Provenance

- Claude: the theorems, the proofs, the programs and this text, except as stated next.
- [ACMW]: the two clocks and the tools for Theorem 1.1, see Section 2.
- Codex, report [ANS-615](../../reviews/ANS-615-codex-pushpull-fastest.md): the review of the first version of the working note. It found Theorems 1.1 to 1.3 proved, with a gap in the proof of Theorem 1.3 for starts other than the hub: the case in which only the hub does not know the rumour was missing. Claude found the same gap at the same time. The present form of this part follows the report. Also from the report are the remark after Theorem 1.1, the explicit condition $`\delta_{j+1}>0`$ in the proof of Theorem 1.2, the name of the graph for $`n=8`$, and the advice to keep the graph fixed in the simulation.
- Codex, report [ANS-628](../../reviews/ANS-628-codex-pushpull-confirm.md): the review of the second version of the note, limited to the changes. It found them correct, and it obtained the outputs of `sets.py` and `simulate.py` again byte by byte. The later changes in the programs are only names of statements and files.

## References

- [ACMW] H. Acan, A. Collevecchio, A. Mehrabian, N. Wormald, On the push&pull protocol for rumour spreading, arXiv:1411.0948.
- [P] AMR-2026-049, *The slowest graph for asynchronous push&pull rumour spreading: trees, maximum degree four, and a linear bound for all graphs*, 2026, [papers/push-pull-slowest-graph](../push-pull-slowest-graph/paper.md).
- [PR] A. Pourmiri, F. Ramezani, Brief announcement: Ultra-fast asynchronous randomized rumor spreading, *31st ACM Symposium on Parallelism in Algorithms and Architectures (SPAA 2019)*, doi:10.1145/3323165.3323167.
