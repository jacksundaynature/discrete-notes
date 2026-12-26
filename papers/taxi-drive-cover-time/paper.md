# The cover time of the taxi drive: exact values on trees, the slowest graphs, and the cycle

2026-12-26 (version 1)

> **Status.** AMR-2026-093. Written by AI systems, OpenAI Codex and Anthropic Claude. The exact mean and variance for the path (Theorem 2) were found and proved by Codex ([ANS-739](../../reviews/ANS-739-codex-research-probability.md)); Claude checked the proof and confirmed the values with a separate program. The other results are by Claude; Codex reviewed them, found all statements proved, and asked for corrections, which are made here and were not reviewed again ([ANS-753](../../reviews/ANS-753-codex-taxi-review.md), Section 8). **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 7).

## Abstract

In the taxi drive of O'Keeffe, Santi, Wang and Ratti a taxi on a connected graph repeatedly chooses a uniformly random other vertex and drives there on a shortest path. They studied numerically the time until all vertices are visited (their program completes the last trip; we stop at the last new vertex, which is the same on trees), and left open its exact value on the path, its order on the cycle, and which graphs make it largest. We give an exact formula for the mean on every tree, from the Wiener index, the number of leaves and the distances from the leaves; for the path with $`n`$ vertices and a uniform start it is $`n(n-1)/2`$. Among trees the path is fastest for $`4\le n\le9`$ and the star for $`n\ge10`$. The largest mean over all trees with $`n`$ vertices is $`\frac{n^2}3\left(\ln n-\frac12\ln\ln n+O(1)\right)`$, attained up to the $`O(1)`$ by a long path with many leaves at both ends, and over all connected graphs it is $`(1+o(1))\frac{n^2}3\ln n`$. On the cycle the mean has the order $`n`$.

## 1. Results

**The process.** Let $`G`$ be a connected graph with $`n\ge2`$ vertices. A taxi at a vertex chooses a destination uniformly among the other $`n-1`$ vertices, independently of the past, drives there on a shortest path, one edge per unit of time, and at once chooses the next destination. If there are several shortest paths, any rule may be used; in [OSWR] one is chosen at random. The *cover time* $`T`$ is the first time at which all vertices have been visited, the start included. Only vertices count: to drive along every edge can take longer. The clock stops at once when the last vertex is reached. In the program of [OSWR] it stops at the end of the trip that completes the cover; that time $`\widehat T`$ satisfies $`T\le\widehat T\le T+\max_{u,v}d(u,v)`$, and for trees $`\widehat T=T`$, since the last vertex reached is a leaf and so a destination. $`\mathbb E_v`$ is the mean for the start $`v`$, and $`\mathbb E`$ the mean for a uniformly random start.

**Notation.** $`d`$ is the distance, $`s_v=\sum_u d(u,v)`$, and $`S=\sum_v s_v=2W(G)`$, twice the Wiener index. $`H_m=1+\frac12+\dots+\frac1m`$. For a tree, $`L`$ is the set of leaves, $`\ell=|L|`$, and for a set $`M`$ of vertices $`\bar s_M`$ is the mean of $`s_v`$ over $`v\in M`$.

**Theorem 1.** For every tree with $`n\ge2`$ vertices

```math
\mathbb E\,T=\frac{S\,H_\ell-\bar s_L}n,\qquad \mathbb E_v T=\frac{s_v+S\,H_{|M|}-\bar s_M}n\quad\text{with }M=L\setminus\lbrace v\rbrace.
```

**Theorem 2** (Codex, ANS-739). For the path with $`n`$ vertices

```math
\mathbb E\,T=\frac{n(n-1)}2,\qquad \mathop{\mathrm{Var}}\nolimits{}T=\frac{(n-2)(n-1)(n+1)(25n^2-22n-24)}{180\,n}.
```

The mean is the case $`\ell=2`$ of Theorem 1. The fit to simulations in [OSWR, (6)] is $`(0.501\pm0.001)n^2+(-0.49\pm2.0)n`$. The variance is $`\sim\frac5{36}n^4`$, so $`\mathop{\mathrm{Var}}\nolimits{}T/(\mathbb E\,T)^2\to\frac59`$. Moreover, $`T/\mathbb E\,T`$ does not converge to $`1`$ in probability (Section 3).

**Theorem 3** (fastest trees). Among the trees with $`n`$ vertices, $`\mathbb E\,T`$ is smallest exactly for the path if $`4\le n\le9`$, and exactly for the star if $`n\ge10`$. For the star it is $`\left(2(n-1)^2H_{n-1}-2n+3\right)/n\sim2n\ln n`$.

**Theorem 4** (slowest graphs). For $`n\to\infty`$:

(a) the largest $`\mathbb E\,T`$ over all trees with $`n`$ vertices is $`\frac{n^2}3\left(\ln n-\frac12\ln\ln n+O(1)\right)`$;

(b) for every connected graph with $`n`$ vertices $`\mathbb E\,T\le\frac{n^2-1}3H_n`$, so the largest $`\mathbb E\,T`$ over all connected graphs with $`n`$ vertices is $`(1+o(1))\frac{n^2}3\ln n`$.

In (a) the value is attained up to the $`O(1)`$ by the *dumbbells* $`D(n,\ell)`$: a path with $`n-\ell`$ vertices, with $`\lfloor\ell/2\rfloor`$ further leaves at one end and $`\lceil\ell/2\rceil`$ at the other, where $`\ell=\lfloor n/\sqrt{\ln n}\rfloor`$. So one asymptotically extremal obstacle is a large number of leaves in two groups at a large distance from each other: every leaf except possibly the start must be chosen as a destination, and trips are long. We do not know all graphs with this property.

**Proposition 5** (cycle). For the cycle with $`n\ge5`$ vertices $`n-1\le\mathbb E\,T\le\mathbb E\,\widehat T\le8192\,n`$.

This proves the conjecture $`O(n)`$ of [OSWR, (9)]. The authors call the different orders for the path and the cycle puzzling. The reason is that an end of the path is reached only as a destination, which takes about $`n`$ trips, while a vertex of the cycle is passed by many trips. The constant in the proof is not meant to be good. Section 6 has exact values for $`n\le9`$ and numerical values for $`n\le160`$.

## 2. The taxi drive and the coupon collector

Let $`Y_0,Y_1,Y_2,\dots`$ be independent uniformly random vertices, and let the taxi drive from $`Y_{t-1}`$ to $`Y_t`$ for $`t=1,2,\dots`$. If $`Y_t=Y_{t-1}`$, the trip has length $`0`$ and takes no time. Given that $`Y_t\ne Y_{t-1}`$, $`Y_t`$ is uniform among the other vertices. So this is the taxi drive, with trips of length $`0`$ inserted that change nothing.

**Lemma 6.** Let $`M`$ be a non-empty set of $`m`$ vertices, and let $`T_M`$ be the time at which each vertex of $`M`$ has been a destination or the start. For a uniform start $`\mathbb E\,T_M=(S\,H_m-\bar s_M)/n`$. For a start $`v\notin M`$, $`\mathbb E_v T_M=(s_v+S\,H_m-\bar s_M)/n`$.

*Proof.* Let $`\tau`$ be the least $`t`$ with $`M\subseteq\lbrace Y_0,\dots,Y_t\rbrace`$. Then $`T_M=\sum_{t=1}^\tau d(Y_{t-1},Y_t)`$. The event $`\tau\ge t`$ depends only on $`Y_0,\dots,Y_{t-1}`$, and the mean of $`d(y,Y_t)`$ is $`s_y/n`$. So

```math
\mathbb E\,T_M=\frac1n\,\mathbb E\sum_{t=0}^{\tau-1}s(Y_t)=\frac1n\left(\mathbb E\sum_{t=0}^{\tau}s(Y_t)-\mathbb E\,s(Y_\tau)\right),
```

where $`s(y)=s_y`$. By symmetry the vertex of $`M`$ that is collected last is uniform in $`M`$, so $`\mathbb E\,s(Y_\tau)=\bar s_M`$. For a uniform start, $`\tau+1`$ is the number of draws until $`m`$ given coupons out of $`n`$ are collected; its mean is $`nH_m`$. By Wald's identity the first mean is $`\frac Sn\cdot nH_m=S\,H_m`$. For a fixed start $`v\notin M`$ the term $`t=0`$ is $`s_v`$, and $`\mathbb E\,\tau=nH_m`$, so the first mean is $`s_v+S\,H_m`$. ∎

**Proof of Theorem 1.** For $`n=2`$ both formulas give $`1`$. Let $`n\ge3`$. A leaf is not an inner vertex of a shortest path, so it is visited only as the start or as a destination. The set of visited vertices is connected, so it is the whole tree if and only if it contains all leaves. So $`T=T_L`$, and for the start $`v`$ also $`T=T_M`$ with $`M=L\setminus\lbrace v\rbrace`$. ∎

## 3. The path: proof of Theorem 2

Let the vertices be $`0,1,\dots,n-1`$ and $`n\ge3`$; for $`n=2`$, $`T=1`$. Here $`S=\frac{n(n^2-1)}3`$, $`\ell=2`$ and $`s_0=s_{n-1}=\frac{n(n-1)}2`$, and Theorem 1 gives $`\mathbb E\,T=\frac{n^2-1}2-\frac{n-1}2=\frac{n(n-1)}2`$.

*The variance* (the proof of ANS-739). Let $`A`$ be the time at which the first end is reached, and $`B`$ the time from then until the other end is reached. At the time $`A`$ a trip ends, the future choices are independent of the past, and the reflection exchanges the ends. So $`A`$ and $`B`$ are independent, and $`B`$ is distributed as the time to reach $`n-1`$ from $`0`$. For a non-empty set $`K`$ of ends let $`h_K(i)`$ and $`f_K(i)`$ be the first and the second moment of the time to reach $`K`$ from $`i\notin K`$. The condition on the next destination gives, with $`r_i=\sum_j(i-j)^2`$,

```math
n\,h_K(i)=s_i+\sum_{j\notin K}h_K(j),\qquad n\,f_K(i)=r_i+2\sum_{j\notin K}|i-j|\,h_K(j)+\sum_{j\notin K}f_K(j).
```

Summation over $`i\notin K`$ gives $`|K|\sum_{j\notin K}h_K(j)=\sum_{i\notin K}s_i`$, and in the same way the sum of the $`f_K(j)`$. With $`m=n-1`$ this gives

```math
\begin{aligned}
a_j&:=h_{\lbrace0,m\rbrace}(j)=\tfrac{n^2-1}6-\tfrac{j(m-j)}n\quad(1\le j\le m-1), & \mathbb E\,A&=\tfrac{(n-1)(n-2)}6,\\
b_j&:=h_{\lbrace m\rbrace}(j)=\tfrac{n^2-1}3-\tfrac{j(m-j)}n\quad(0\le j\le m-1), & \mathbb E\,B&=\tfrac{n^2-1}3,
\end{aligned}
```

and

```math
\begin{aligned}
\mathbb E\,A^2&=\frac1{2n}\sum_{j=1}^{m-1}\bigl(r_j+2a_j(s_j-m)\bigr)=\frac{(n-2)(n-1)(5n^3-12n^2+4n+6)}{90n},\\
\mathbb E\,B^2&=\frac{n(n^2-1)}6+\frac2n\sum_{j=0}^{m-1}b_j(s_j-m+2j)=\frac{2(n-1)(n+1)(5n^3-6n^2-5n+9)}{45n}.
\end{aligned}
```

The formula for the variance follows from $`\mathop{\mathrm{Var}}\nolimits{}T=\mathbb E\,A^2-(\mathbb E\,A)^2+\mathbb E\,B^2-(\mathbb E\,B)^2`$. The evaluations of the two sums are identities between polynomials of degree at most $`6`$ after multiplication by $`n`$; `path_var.py` confirms them for $`3\le n\le40`$, which is more than enough points. ∎

*No concentration* (the argument of ANS-753). In the description of Section 2 let $`N`$ be the number of draws until both ends are collected. In each block of $`n`$ draws both ends occur with a probability that is bounded below for all $`n\ge2`$, so all moments of $`N/n`$ are bounded in $`n`$. As $`T\le(n-1)N`$, the fourth moments of $`T/n^2`$ are bounded, and the squares of $`T/\mathbb E\,T`$ are uniformly integrable. If $`T/\mathbb E\,T`$ converged to $`1`$ in probability, its variance would tend to $`0`$, but it tends to $`\frac59`$.

## 4. The fastest trees: proof of Theorem 3

For the star $`S=2(n-1)^2`$ and $`s_v=2n-3`$ for a leaf $`v`$. Put $`m=n-1`$. For a tree with $`\ell`$ leaves put $`e=m-\ell`$; the star is the only tree with $`e=0`$. Let $`1\le e\le m-2`$ and

```math
\Gamma=n\left(\mathbb E\,T-\mathbb E\,T_{\text{star}}\right)=S\,H_\ell-\bar s_L-2m^2H_m+(2n-3).
```

**Bounds.** (i) *For a leaf $`v`$, $`s_v\le\frac12(e+2)(2n-3-e)`$.* The $`e+1`$ vertices that are not leaves form a tree to which $`v`$ is attached, so the sum of their distances from $`v`$ is at most $`1+2+\dots+(e+1)`$, and each of the $`\ell-1`$ other leaves has distance at most $`e+2`$.

(ii) *For $`j\ge1`$ at most $`\ell`$ vertices have distance $`j`$ from a given vertex*, since the paths to them can be continued to different leaves. *There are $`2m`$ ordered pairs at distance $`1`$ and at most $`\ell(\ell-1)+2(n-\ell-1)`$ at distance $`2`$.* The second number is $`\sum_v\deg v(\deg v-1)`$. The $`n-\ell`$ degrees that are at least $`2`$ have the sum $`2m-\ell`$, and by convexity the sum over them is largest if one of them is $`\ell`$ and the others are $`2`$.

All other pairs have distance at least $`3`$, so by (ii)

```math
S\ge3nm-4m-\ell(\ell-1)-2(n-\ell-1)=2m^2+\Delta,\qquad \Delta=e(2m-3-e). \qquad\text{(1)}
```

By (i), $`\bar s_L-(2n-3)\le\frac12\Delta`$. From the first statement of (ii), $`s_v\ge\frac m2\left(\frac m\ell+1\right)`$ for each $`v`$, so

```math
S\ge\frac{m^2}2\left(\frac m\ell+1\right). \qquad\text{(2)}
```

**Large $`n`$.** Let $`m\ge400`$ and $`\lambda=\ell/m`$, and let $`\gamma=0.577\ldots`$ be Euler's constant.

*Case $`\lambda\ge1/6`$.* We have $`H_m-H_\ell\le\ln\frac1\lambda\le\frac{1-\lambda}{\sqrt\lambda}`$ and $`e=(1-\lambda)m`$. By (1)

```math
\frac\Gamma{em}\ge\frac{\Delta(H_\ell-\frac12)-2m^2(H_m-H_\ell)}{em}\ge\left(1+\lambda-\frac3m\right)\left(H_\ell-\frac12\right)-\frac2{\sqrt\lambda}.
```

As $`H_\ell\ge\ln(\lambda m)+\gamma`$, the right side is positive if $`\sqrt\lambda\left(1+\lambda-\frac3m\right)\left(\ln(\lambda m)+\gamma-\frac12\right)\gt2`$. This product is increasing in $`\lambda`$ and in $`m`$, and for $`\lambda=1/6`$, $`m=400`$ it is larger than $`2.02`$. So $`\Gamma\gt0`$.

*Case $`\lambda\le1/6`$.* By (i), $`\bar s_L\le\frac12m(m+1)`$. By (2)

```math
\frac\Gamma{m^2}\ge\frac12\left(\frac m\ell+1\right)H_\ell-\frac12-\frac1{2m}-2H_m.
```

The function $`(\ln x+\gamma)/x`$ is decreasing for $`x\ge2`$, so $`\frac m\ell H_\ell\ge6\left(\ln\frac m6+\gamma\right)`$. With $`H_\ell\ge\frac32`$ and $`H_m\le\ln m+\gamma+\frac1{2m}`$ the right side is at least $`\ln m-3\ln6+\gamma+\frac14-\frac3{2m}`$. This is larger than $`\ln m-4.56\gt0`$.

**Small $`n`$.** For $`16\le n\le401`$ and $`2\le\ell\le n-2`$ a lower bound for $`S`$ is obtained from (ii): fill the $`nm`$ ordered pairs into the distances $`1,2,3,\dots`$, with $`2m`$ pairs at distance $`1`$, at most $`\ell(\ell-1)+2(n-\ell-1)`$ at distance $`2`$ and at most $`n\ell`$ at each larger distance. With this bound and (i), $`\Gamma\gt0`$ in all 79,323 cases (`min_check.py`, rational arithmetic). For $`4\le n\le15`$ the same program computes $`\mathbb E\,T`$ by Theorem 1 for all trees. The only minimum is the path for $`n\le9`$ and the star for $`n\ge10`$. ∎

## 5. The slowest graphs and the cycle

**Lemma 7.** For a tree with $`n\ge4`$ vertices and $`\ell`$ leaves

```math
W\le U(n,\ell):=(n-1)^2+\sum_{j=2}^{\lfloor n/2\rfloor}\bigl(n-1-\max(\ell,2(j-1))\bigr)(n-2j+1),
```

and so, uniformly in $`\ell`$, with $`\beta=\ell/n`$, $`S\le n^3\left(\frac13-\frac{\beta^2}2+\frac{\beta^3}6\right)+O(n^2)`$. For the dumbbell $`D(n,\ell)`$ the second relation holds with equality.

That dumbbells have the largest Wiener index among trees with given $`n`$ and $`\ell`$ is known (see Wang [W]); we give a proof of what we need.

*Proof.* For an edge let $`k`$ be the number of vertices in the smaller part of the tree without the edge. Then $`W=\sum k(n-k)`$ over all edges. Let $`E_j`$ be the number of edges with $`k\ge j`$. As $`j(n-j)-(j-1)(n-j+1)=n-2j+1`$, $`W=(n-1)^2+\sum_{j\ge2}E_j(n-2j+1)`$. For $`j\ge2`$ the $`\ell`$ edges at leaves are not counted, so $`E_j\le n-1-\ell`$. If $`E_j\gt0`$, the edges with $`k\ge j`$ form a subtree: an edge between two of them has at least $`j`$ vertices on both sides. This subtree has at least two leaves, and behind each of them there are at least $`j-1`$ vertices that are not in the subtree. So it has at most $`n-2(j-1)`$ vertices, and $`E_j\le n-1-2(j-1)`$. If $`E_j=0`$ this holds too, since $`j\le n/2`$. This proves the first bound. With $`y=2j/n`$ the sum is $`\frac{n^3}2\int_0^1(1-\max(\beta,y))(1-y)\,dy+O(n^2)`$, and the integral is $`\frac13-\frac{\beta^2}2+\frac{\beta^3}6`$.

In $`D(n,\ell)`$ the path has $`(1-\beta)n`$ vertices. Up to $`O(n^2)`$, the ordered pairs of vertices of the path contribute $`\frac{(1-\beta)^3}3n^3`$ to $`S`$, those of a vertex of the path and a leaf $`\beta(1-\beta)^2n^3`$, and those of two leaves at different ends $`\frac{\beta^2(1-\beta)}2n^3`$. The sum is the same polynomial. ∎

**Proof of Theorem 4.** (a) *Upper bound.* By Theorem 1, $`\mathbb E\,T\le S\,H_\ell/n`$. By Lemma 7 and $`\beta\le1`$, $`S\le\frac{n^3}3(1-\beta^2)+O(n^2)`$, and $`H_\ell\le1+\ln n+\ln\beta`$. So

```math
\mathbb E\,T\le\frac{n^2}3(1-\beta^2)(1+\ln n+\ln\beta)+O(n\ln n)\le\frac{n^2}3\left(\ln n+\ln\beta-\beta^2\ln n+O(1)\right),
```

because $`\beta^2\ln\beta`$ is bounded. The maximum of $`\ln\beta-\beta^2\ln n`$ over $`\beta\gt0`$ is $`-\frac12\ln(2\ln n)-\frac12`$.

*Lower bound.* For $`D(n,\ell)`$ with $`\ell=\lfloor n/\sqrt{\ln n}\rfloor`$, $`S=\frac{n^3}3\left(1+O(1/\ln n)\right)`$ and $`H_\ell=\ln n-\frac12\ln\ln n+O(1)`$, and $`\bar s_L/n\le n`$. So $`\mathbb E\,T=\frac{n^2}3\left(\ln n-\frac12\ln\ln n+O(1)\right)`$.

(b) All vertices are visited at the latest when each has been the start or a destination. By Lemma 6 with all vertices as $`M`$, $`\mathbb E\,T\le S\,H_n/n`$. The distances in a spanning tree are at least those in $`G`$, and among trees the path has the largest Wiener index, so $`S\le\frac{n(n^2-1)}3`$. The lower bound is (a). ∎

**Proof of Proposition 5.** At most one new vertex is visited in a unit of time, so $`T\ge n-1`$. From every vertex there are at least $`\lceil n/2\rceil-\lceil n/4\rceil\ge\frac{n-3}4\ge\frac{n-1}8`$ destinations at a clockwise distance $`x`$ with $`\frac n4\le x\lt\frac n2`$, and the taxi drives to them clockwise. So the next trip is of this kind with probability at least $`\frac18`$. Four such trips in a row cover the cycle. Divide the trips into successive blocks of four. Each block consists of such trips with probability at least $`8^{-4}`$, whatever happened before. So the mean number of blocks until this happens is at most $`4096`$, and each block takes a time of at most $`4\cdot\frac n2`$. The bound counts complete trips, so it holds for $`\widehat T`$ too. ∎

## 6. Computations

| Program | What it checks | Arithmetic |
|---|---|---|
| `taxi.py` | from the definition, with unit steps and sets of visited vertices: Theorem 1 for every start and for the uniform start, for all 47 trees with $`2\le n\le8`$; Theorem 2 for $`2\le n\le8`$ | rational |
| `path_var.py` | the two sums and the variance in Section 3, $`3\le n\le40`$ | rational |
| `min_check.py` | Section 4: all trees with $`4\le n\le15`$; the 79,323 cases with $`16\le n\le401`$; samples of the inequalities for $`m\ge400`$; the same bounds for $`n=9`$ as a control, where they must fail for some $`\ell`$ and do | rational, the samples in floating point |
| `max_check.py` | $`W\le U(n,\ell)`$ for all trees with $`4\le n\le14`$, with equality for the dumbbells with $`n\le40`$; the maximum of the leading term over $`\ell`$ | integers; floating point |
| `ring_exact.py` | the means of $`T`$ and $`\widehat T`$ for the cycle from the definition, $`3\le n\le9`$, against `ring.py` | rational |
| `ring.py` | the means of $`T`$ and $`\widehat T`$ for the cycle for some $`n\le160`$, from linear systems for the covered arc and the position in it | floating point |

The proofs of Theorems 1 and 4 and of Proposition 5 do not depend on a computation, and the proof of Theorem 2 only for the two polynomial identities. The proof of Theorem 3 uses `min_check.py` for $`n\le401`$.

**The cycle.** If there are two shortest paths, each is taken with probability $`\frac12`$. The exact means for $`n=3,\dots,9`$ are $`3,\ \frac{107}{22},\ \frac{29}4,\ \frac{9619}{1036},\ \frac{3293}{279},\ \frac{88936903}{6394378},\ \frac{1699073}{103227}`$. Numerically $`\mathbb E\,T=90.008,\ 185.305,\ 280.592,\ 375.876`$ for $`n=40,80,120,160`$. The last two values differ by $`2.382`$ per vertex.

With the convention of the program of [OSWR], where the last trip is completed, the exact means for $`n=4,5,6`$ are $`\frac{56}{11},\ \frac{15}2,\ \frac{5049}{518}`$, and numerically $`\mathbb E\,\widehat T=95.545,\ 196.862,\ 298.166,\ 399.464`$ for $`n=40,80,120,160`$; here the last two values differ by $`2.532`$ per vertex. The fit to simulations in [OSWR, (7)] is $`(1.0\times10^{-6}\pm0.1\times10^{-7})n^2+(2.52\pm0.01)n`$; if it was made with the published program, it is for $`\widehat T`$, and the coefficient is close to this increment. The reviewer found this difference of the conventions in the published program (file `funcs.py` in the repository `Khev/the_taxi_drive`, commit 2125e6e), and we confirmed it there. We have no exact formula for the cycle and no proof that $`\mathbb E\,T/n`$ or $`\mathbb E\,\widehat T/n`$ has a limit.

## 7. Earlier work and open questions

Searched on 2026-12-26 with a web search engine, arXiv, DataCite and OpenAlex, and by Codex with the queries listed in ANS-739. "Not found" means only that. In DataCite, which also covers Zenodo, the searches were for titles with "taxi" together with cover, graph, tree or random; titles with "cover time" and descriptions with "tree"; and records with the pairs "taxi drive" and "cover time", "coupon collector" and "shortest path", "coupon collector" and "Wiener index", "Wiener index" and "harmonic number", "cover time" and "random destination", "cover time" and "Wiener index", "cover time" and "shortest path" and "tree", "random destinations" and "graph". No record on the cover time of the taxi drive was found except the preprint [OSWR]; where a search had many hits, only the first titles were read.

- **O'Keeffe, Santi, Wang and Ratti [OSWR]** (the parts of the preprint on the model and on cover times, and its discussion, were read). They found the fits (6) and (7), conjectured $`O(n^2)`$ for the path and $`O(n)`$ for the cycle, and wrote that the proofs are open problems. In the discussion they say that an exact solution for the cycle and the path might be findable, and they ask which graph topology maximizes the cover time of the taxi drive. Theorem 2, Proposition 5 and Theorem 4 are about these questions, for the cover of the vertices. On trees the two stopping conventions of Section 1 agree, and Proposition 5 holds for both. So does Theorem 4(b): its upper bound is for the end of a trip, and its lower bound comes from trees. The question on the topology is answered only asymptotically; an exact solution for the cycle and the exact slowest graph are not found here.
- OpenAlex lists nine works that cite [OSWR]. By their titles none is about cover times; they were not read.
- Lemma 6 combines the coupon collector with Wald's identity, both standard. For the simple random walk on a tree, Georgakopoulos and Wagner [GW, Theorem 1] show $`\sum_w\left(H_{vw}+d(v,w)\right)=2W`$ for each vertex $`v`$, where $`H_{vw}`$ is the mean hitting time. This is another process, but the same two quantities, $`s_v`$ and $`S=2W`$, occur. The random target lemma for Markov chains is also about random destinations, but weights hitting times of the chain by its stationary distribution; it does not give Theorem 1. We did not find the formula of Theorem 1, but it is short and may be known in another form.
- That dumbbells maximize the Wiener index for a given number of leaves is known, see Wang [W], of which only a search summary was seen; the reviewer saw the abstract.
- Graphs that are covered by a given number of shortest paths are studied by Dumas, Foucaud, Perez and Todinca [DFPT] (abstract seen); this is a question about graphs without a random process.

Open here: covering each vertex several times, as in [OSWR]; an exact formula or the limit of $`\mathbb E\,T/n`$ for the cycle; the exact slowest tree for each $`n`$; whether the slowest connected graph is a tree; the variance for trees other than the path; destinations with preferential return, as in [OSWR].

## 8. Reviews and contributions

[ANS-739](../../reviews/ANS-739-codex-research-probability.md) is not a review but the result of Codex: the mean for the path for each start, the variance, and their proofs and tests. Claude read the proof, found no error, and confirmed both formulas for $`n\le8`$ with a separately written program and the sums for $`n\le40`$. Theorem 1, which contains the mean for the path, with its shorter proof, Theorems 3 and 4 and Proposition 5 are by Claude.

[ANS-753](../../reviews/ANS-753-codex-taxi-review.md) is a review by Codex of the first text of this report, not blind. It finds all theorems, Lemma 7 and Proposition 5 proved, and confirms the finite computations with separately written programs. It found that the program of [OSWR] stops the clock later than our definition, which we had not noticed; that the variance alone does not prove that $`T/\mathbb E\,T`$ does not concentrate; that the remark after Theorem 4 said too much; and that the discussion of earlier work was thin. The corresponding changes, the values of $`\mathbb E\,\widehat T`$ from our own programs, and the statement on $`\widehat T`$ in Proposition 5 were made afterwards. They were not reviewed again.

## References

- [DFPT] M. Dumas, F. Foucaud, A. Perez, I. Todinca, On graphs coverable by $`k`$ shortest paths, arXiv:2206.15088.
- [GW] A. Georgakopoulos, S. Wagner, Hitting times, cover cost, and the Wiener index of a tree, arXiv:1302.3212.
- [OSWR] K. O'Keeffe, P. Santi, B. Wang, C. Ratti, Urban sensing as a random search process, *Physica A* 562 (2021), 125307; arXiv:1901.08678. The numbers of formulas are those of the preprint.
- [W] H. Wang, Trees with given number of pendant edges and their Wiener indices, *Advances and Applications in Mathematical Sciences* 2 (2010), 167–175.
