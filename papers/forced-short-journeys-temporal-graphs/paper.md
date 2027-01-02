# Exact lengths of forced journeys in temporal graphs

2027-01-02 (version 1)

> **Status.** AMR-2027-011, version 1. This report was first published on 2027-01-02 as AMR-2026-439; only its number was changed. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session ([CLA-012](../../reviews/CLA-012-claude-review-AMR-2027-011.md), a summary; Section 7); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** Ilcinkas, Morawietz and Toullalan [IMT] (2026) proved two upper bounds for the length of a shortest journey and gave lower bounds that do not always meet them. We show that both upper bounds are best possible whenever they are not weaker than the trivial bound $`n-1`$ (the exact ranges are in Theorem 2 and Corollary 4). New, as far as we know, are the reduction to a scheduling problem (Theorem 1), the constructions, and the fact that the same values hold when all snapshots are connected and have small diameter. The upper bounds themselves are due to [IMT]; we give another proof. Section 6 says what was searched and what could not be read.
>
> **What rests on what.** All theorems are proved in the text. The computations in Section 5 are tests; no proof depends on them. Nothing here was formalized in a proof assistant.

## Abstract

Let $`u`$ and $`v`$ be two vertices of a temporal graph on $`n`$ vertices such that each of $`S\ge n-1`$ snapshots contains a path from $`u`$ to $`v`$. Then there is a strict journey from $`u`$ to $`v`$. We determine how long a shortest one can be. If the paths have total length $`D\ge2S`$, the maximum is $`\min\{n-1,\lfloor (D-2S)/(S-n+2)\rfloor+2\}`$. If each of them has at most $`k`$ edges, where $`2\le k\le n-1`$, it is $`\min\{n-1,\lfloor (k-2)(S-k+1)/(S-n+2)\rfloor+2\}`$. The upper bounds are those of Ilcinkas, Morawietz and Toullalan, who had lower bounds that are smaller in general. In particular, for $`2\le k\le b\le n-2`$ the least number of such snapshots that forces a journey with at most $`b`$ edges is exactly $`n-1+\lfloor (n-k-1)(k-2)/(b-k+1)\rfloor`$. The maxima are already attained by temporal graphs in which every snapshot is a tree whose diameter is the distance of $`u`$ and $`v`$, so they also give the exact worst case for the temporal diameter of always connected temporal graphs with snapshots of diameter at most $`k`$. The proof translates the problem into scheduling the cells of a rectangular grid.

## 1. Results

A *temporal graph* is a sequence $`\mathcal G=(G_1,\dots,G_S)`$ of graphs (*snapshots*) on the same set $`V`$ of $`n\ge3`$ vertices. A *strict journey* from $`x`$ to $`y`$ is a walk from $`x`$ to $`y`$ whose edges $`e_1,\dots,e_\ell`$ lie in snapshots $`G_{t_1},\dots,G_{t_\ell}`$ with $`t_1<\dots<t_\ell`$; its *length* is $`\ell`$. So one may use at most one edge in every time step. All journeys here are strict. (Without strictness, a single snapshot with a path of length $`k`$ already gives a journey of length $`k`$.)

Fix two vertices $`u\ne v`$. We write $`\Lambda(\mathcal G)`$ for the length of a shortest journey from $`u`$ to $`v`$, and $`\Lambda(\mathcal G)=\infty`$ if there is none. We assume that every snapshot contains a $`u`$–$`v`$ path. This is no loss: in [IMT] the assumption is made for a set $`T`$ of time steps, and $`S`$ is our name for $`|T|`$. Omitting the other snapshots keeps the assumption and does not create journeys, and for lower bounds the other snapshots can be empty.

The *Reachability Lemma* says that $`\Lambda(\mathcal G)\le n-1`$ if $`S\ge n-1`$. Two theorems of [IMT] sharpen it. Let $`S\ge n-1`$. If the $`u`$–$`v`$ paths have average length $`\kappa`$, then [IMT, Theorem 3.4]

```math
\Lambda(\mathcal G)\le\Big\lfloor \frac{S}{S-n+2}(\kappa-2)\Big\rfloor+2. \qquad\text{(1)}
```

We use this only for $`\kappa\ge2`$; if $`\kappa<2`$, one of the paths is an edge and $`\Lambda=1`$. If the paths have at most $`k`$ edges, where $`1<k\le b<n`$, then $`\Lambda(\mathcal G)\le b`$ as soon as [IMT, Theorem 3.5]

```math
S\ge\Big\lfloor \frac{(n-k-1)(b-1)}{b-k+1}\Big\rfloor+k. \qquad\text{(2)}
```

For (1) they construct, when $`k\le\sqrt{n/2}`$ is an integer and $`S>4(n-2)`$, examples where every $`u`$–$`v`$ path has length $`k`$ and $`\Lambda`$ is at least the right side of (1) minus one [IMT, Corollary 4.2]. For (2) they show that $`\lfloor\frac{n-k-1}{b-k+1}\rfloor(b-1)+r+k-1`$ steps are not sufficient, where $`r`$ is the remainder of $`n-k-1`$ modulo $`b-k+1`$ [IMT, Theorem 4.1]; this matches (2) if $`r=0`$.

Our first theorem describes completely when short journeys can be avoided. For integers $`J,B\ge0`$ let $`[J]\times[B]`$ be the set of *cells* $`(j,p)`$ with $`1\le j\le J`$, $`1\le p\le B`$ (empty if $`J=0`$ or $`B=0`$).

**Theorem 1.** Let $`n\ge3`$, $`S\ge1`$, $`1\le b\le n-1`$, let $`d_1,\dots,d_S`$ be integers with $`2\le d_t\le n-1`$, and put $`J=\max\{0,S-n+2\}`$. The following are equivalent.

* (a) There is a temporal graph with $`S`$ snapshots on $`n`$ vertices and $`\Lambda>b`$ such that $`G_t`$ contains a $`u`$–$`v`$ path of length $`d_t`$, for every $`t`$.
* (b) There is a map $`\tau:[J]\times[b-1]\to\{2,\dots,S-1\}`$ that is strictly increasing in each of the two coordinates and takes each value $`t`$ at most $`d_t-2`$ times.
* (c) There is a temporal graph as in (a) in which moreover every $`G_t`$ is a tree, and $`d_t`$ is both the distance of $`u`$ and $`v`$ in $`G_t`$ and the diameter of $`G_t`$.

One may think of $`J`$ jobs, each of which has to pass $`b-1`$ machines in the same order, and of $`d_t-2`$ workers in round $`t`$.

**Theorem 2.** Let $`n\ge3`$, $`S\ge n-1`$ and $`2S\le D\le S(n-1)`$. The maximum of $`\Lambda(\mathcal G)`$ over all temporal graphs $`\mathcal G`$ with $`S`$ snapshots on $`n`$ vertices that contain $`u`$–$`v`$ paths of total length $`D`$ (one path for each snapshot) is

```math
\min\Big\{n-1,\ \Big\lfloor\frac{D-2S}{S-n+2}\Big\rfloor+2\Big\}.
```

With $`\kappa=D/S`$ the second term is the right side of (1). So (1), together with the trivial bound $`n-1`$, is best possible for all $`n\ge3`$, all $`S\ge n-1`$ and every average $`\kappa`$ that occurs with $`2\le\kappa\le n-1`$.

**Theorem 3.** Let $`2\le k\le n-1`$ and $`S\ge n-1`$. The maximum of $`\Lambda(\mathcal G)`$ over all temporal graphs $`\mathcal G`$ with $`S`$ snapshots on $`n`$ vertices that all contain a $`u`$–$`v`$ path with at most $`k`$ edges is

```math
\min\Big\{n-1,\ \Big\lfloor\frac{(k-2)(S-k+1)}{S-n+2}\Big\rfloor+2\Big\}.
```

In both theorems the maximum is attained by a temporal graph all of whose snapshots are trees in which the diameter equals the distance of $`u`$ and $`v`$; in Theorem 3 all diameters can be chosen equal to $`k`$.

So a bound $`k`$ for every path gives a result that is never worse than that for an average $`k`$: $`S`$ in the numerator is replaced by $`S-k+1`$. Before rounding it is better if $`k\ge3`$.

**Corollary 4.** Let $`n\ge3`$, $`2\le k\le n-1`$ and $`b\ge k`$, and let $`T(n,k,b)`$ be the least $`S_0`$ such that $`\Lambda(\mathcal G)\le b`$ whenever $`\mathcal G`$ has at least $`S_0`$ snapshots on $`n`$ vertices that all contain a $`u`$–$`v`$ path with at most $`k`$ edges. Then

```math
T(n,k,b)=\begin{cases} n-1+\Big\lfloor\dfrac{(n-k-1)(k-2)}{b-k+1}\Big\rfloor & \text{if } b\le n-2,\\[2mm] n-1 & \text{if } b\ge n-1.\end{cases}
```

The first line is the right side of (2), because $`b-1=(b-k+1)+(k-2)`$. So (2) is best possible for all $`2\le k\le b\le n-2`$. The gap left by [IMT] was $`\lfloor r(k-2)/(b-k+1)\rfloor`$, which is 0 for $`k=2`$ and can be as large as $`k-3`$ for $`k\ge3`$. For $`b<k`$ no number of steps is sufficient: take the same snapshot, a tree in which $`u`$ and $`v`$ have distance $`k`$, in every step.

**Corollary 5.** Let $`a\ge2`$ be a real number and $`b`$ an integer with $`a-1<b\le n-2`$. The least $`S_0`$ such that $`\Lambda(\mathcal G)\le b`$ whenever $`\mathcal G`$ has $`S\ge S_0`$ snapshots on $`n`$ vertices that contain $`u`$–$`v`$ paths of average length at most $`a`$ is

```math
\Big\lfloor\frac{(n-2)(b-1)}{b+1-a}\Big\rfloor+1 .
```

Before rounding, this exceeds the number in Corollary 4 for $`a=k`$ by $`(k-1)(k-2)/(b-k+1)`$.

**Always connected temporal graphs.** If all snapshots are connected, let the *temporal diameter* be the largest length of a shortest journey from $`x`$ to $`y`$, over all ordered pairs $`x\ne y`$, as in [IMT, Section 5].

**Corollary 6.** Let $`2\le k\le n-1`$ and $`S\ge n-1`$. The largest temporal diameter of a temporal graph with $`S`$ snapshots on $`n`$ vertices that are all connected and have diameter at most $`k`$ is the number in Theorem 3.

For $`S=(1+c)(n-1)`$ with $`c>0`$, [IMT, Lemma 5.1] gives the upper bound $`(1+\frac1c)k`$. The value in Corollary 6 is smaller than $`(1+\frac1c)(k-2)+2`$ if $`k\ge3`$, since $`c(S-k+1)<(1+c)(S-n+2)`$; and for fixed $`c`$ and $`k`$ and $`n\to\infty`$ the quotient $`(k-2)(S-k+1)/(S-n+2)`$ tends to $`(1+\frac1c)(k-2)`$.

**Example.** The smallest case not settled by the bounds of [IMT] is $`n=8`$, $`k=4`$, $`b=5`$. They give $`9\le T\le10`$, and Corollary 4 gives $`T(8,4,5)=10`$. The following nine paths with four edges, on the vertices $`u,v,A,\dots,F`$, contain no journey from $`u`$ to $`v`$ with fewer than six edges.

| step | path | step | path | step | path |
|---|---|---|---|---|---|
| 1 | u–A–D–C–v | 4 | u–A–B–D–v | 7 | u–D–E–F–v |
| 2 | u–A–B–C–v | 5 | u–B–C–E–v | 8 | u–C–E–F–v |
| 3 | u–A–B–C–v | 6 | u–C–E–F–v | 9 | u–D–E–F–v |

## 2. Proof of Theorem 1

We call the $`n-2`$ vertices other than $`u`$ and $`v`$ *inner*. For a temporal graph, let $`h_t(w)`$ be the least length of a journey from $`u`$ to $`w`$ in $`(G_1,\dots,G_t)`$, or $`\infty`$. Then $`h_t(u)=0`$, $`h_0(w)=\infty`$ for $`w\neq u`$, and

```math
h_t(w)=\min\big(\{h_{t-1}(w)\}\cup\{h_{t-1}(x)+1: xw\in E(G_t)\}\big).
```

The *level* of $`w`$ at time $`t`$ is $`\lambda_t(w)=\min\{b,h_t(w)\}`$. Since $`\min\{b,\cdot\}`$ commutes with this recursion, we have $`\lambda_t(w)=\min(\{\lambda_{t-1}(w)\}\cup\{\lambda_{t-1}(x)+1:xw\in E(G_t)\})`$ for every $`w`$. Inner vertices have levels in $`\{1,\dots,b\}`$. For $`0\le p\le b-1`$ let

```math
a_p(t)=\#\{w\text{ inner}:\lambda_t(w)\le p\},\qquad c_p(t)=t-a_p(t).
```

So $`c_0(t)=t`$, $`c_p(0)=0`$, and for $`1\le p\le b-1`$ the number of inner vertices of level exactly $`p`$ is $`c_{p-1}(t)-c_p(t)`$.

**(a) ⇒ (b).** If $`J=0`$ or $`b=1`$, there are no cells. Let $`J=S-n+2\ge1`$ and $`b\ge2`$, and let $`\mathcal G`$ be as in (a). Let $`1\le t\le S`$ and let $`u=x_0,x_1,\dots,x_d=v`$ be a path in $`G_t`$ with $`d=d_t`$. Put $`g_i=\lambda_{t-1}(x_i)`$ for $`0\le i\le d-1`$. Then $`g_0=0`$, and $`g_{d-1}=b`$, since otherwise $`h_t(v)\le b`$. Let $`1\le p\le b-1`$, and let $`i`$ be the largest index with $`g_i\le p-1`$. Then $`i\le d-2`$ and $`g_{i+1}\ge p`$, while $`\lambda_t(x_{i+1})\le g_i+1\le p`$. We draw three conclusions.

1. *$`c_p(t)\le c_{p-1}(t-1)`$.* The inner vertex $`x_{i+1}`$ is counted in $`a_p(t)`$ and not in $`a_{p-1}(t-1)`$. All vertices counted in $`a_{p-1}(t-1)`$ are counted in $`a_p(t)`$, as levels never increase. So $`a_p(t)\ge a_{p-1}(t-1)+1`$.
2. *$`c_p(t)\le c_p(t-1)+1`$, and equality holds for at most $`d_t-2`$ numbers $`p\in\{1,\dots,b-1\}`$.* The inequality is clear. If equality holds, $`a_p(t)=a_p(t-1)`$, so $`x_{i+1}`$ was counted in $`a_p(t-1)`$, that is, $`g_{i+1}=p`$. Hence one of $`x_1,\dots,x_{d-2}`$ has level $`p`$ at time $`t-1`$ (not $`x_{d-1}`$, whose level is $`b`$). Different $`p`$ need different vertices.
3. *$`c_{b-1}(t-1)\ge t-1-(n-3)`$.* The inner vertex $`x_{d-1}`$ has level $`b`$ at time $`t-1`$.

The numbers $`c_p(t)`$ can decrease in $`t`$. Let $`C_p(t)=\max_{0\le s\le t}c_p(s)`$. Then $`C_0(t)=t`$ and $`C_p(0)=0`$. By 1, $`C_p(t)\le C_{p-1}(t-1)`$ for $`1\le p\le b-1`$ and $`1\le t\le S`$ (the term $`c_p(0)=0`$ causes no problem). If $`C_p(t)>C_p(t-1)`$, then $`c_p(t)>C_p(t-1)\ge c_p(t-1)`$, so by 2 equality holds there and $`C_p(t)=C_p(t-1)+1`$; this happens for at most $`d_t-2`$ numbers $`p\geq 1`$. By 3 with $`t=S`$, $`C_{b-1}(S-1)\ge S-n+2=J`$, and therefore $`C_p(S-1)\ge J`$ for all $`p`$.

So $`\tau(j,p)=\min\{t:C_p(t)\ge j\}`$ is defined for all cells, and $`\tau(j,p)\le S-1`$. As $`C_p`$ grows by steps of one, $`\tau(j,p)<\tau(j+1,p)`$, and $`\tau`$ takes each value $`t`$ at most once for every $`p`$ and at most $`d_t-2`$ times in total. From $`C_p(t)\le C_{p-1}(t-1)`$ we get $`\tau(j,p-1)\le\tau(j,p)-1`$ for $`p\ge2`$, and $`C_1(t)\le t-1`$ gives $`\tau(j,1)\ge j+1\ge2`$. This proves (b).

**(b) ⇒ (c).** For $`1\le p\le b-1`$ let $`T_p(t)`$ be the number of $`j`$ with $`\tau(j,p)\le t`$, and let $`T_0(t)=t`$. We construct the snapshots one after the other such that for all $`t`$

```math
c_p(t)\ge T_p(t)\quad(0\le p\le b-1)\qquad\text{and}\qquad h_t(v)>b. \qquad\text{(3)}
```

This holds for $`t=0`$. Let $`1\le t\le S`$ and assume (3) for $`t-1`$. Let $`R`$ be the set of all $`p\in\{1,\dots,b-1\}`$ with $`T_p(t)>c_p(t-1)`$.

*If $`p\in R`$, then some inner vertex has level exactly $`p`$ at time $`t-1`$, and $`|R|\le d_t-2`$.* As $`\tau`$ is strictly increasing in $`j`$, we have $`T_p(t)\le T_p(t-1)+1\le c_p(t-1)+1`$. So $`T_p(t)=T_p(t-1)+1=:j`$, $`c_p(t-1)=j-1`$ and $`\tau(j,p)=t`$. This gives $`|R|\le d_t-2`$. Further, $`T_{p-1}(t-1)\ge j`$: for $`p\ge2`$ because $`\tau(j',p-1)<\tau(j',p)\le t`$ for $`j'\le j`$, and for $`p=1`$ because $`t=\tau(j,1)\ge j+1`$. So $`c_{p-1}(t-1)\ge j>c_p(t-1)`$.

*Some inner vertex has level $`b`$ at time $`t-1`$.* We need $`a_{b-1}(t-1)\le n-3`$, that is, $`c_{b-1}(t-1)\ge t-n+2`$. This is clear if $`t\le n-2`$, by (3), and if $`b=1`$, because $`c_0(t-1)=t-1`$ and $`n\ge3`$. Otherwise $`S\ge t\geq n-1`$, so $`J=S-n+2`$ and $`1\le t-n+2\le J`$. For $`j\le t-n+2`$ we have $`\tau(j,b-1)\le S-1-(J-j)=n-3+j\le t-1`$. So $`T_{b-1}(t-1)\ge t-n+2`$.

Now choose one inner vertex of level $`p`$ for every $`p\in R\cup\{b\}`$, and add arbitrary inner vertices until there are $`d_t-1\le n-2`$. Order them such that their levels do not decrease, $`g_1\le\dots\le g_{d-1}=b`$ with $`d=d_t`$, and let $`u,x_1,\dots,x_{d-1},v`$ be a path in $`G_t`$. Put $`g_0=0`$. Join each remaining inner vertex $`w`$ to the first $`x_i`$ with $`g_i\ge\lambda_{t-1}(w)`$. Then $`G_t`$ is a tree. In it, $`u`$ and $`v`$ have distance $`d_t`$, and since all additional leaves are attached to $`x_1,\dots,x_{d-1}`$, the diameter is $`d_t`$.

*New levels.* We claim $`\lambda_t(x_i)=\min\{g_i,g_{i-1}+1\}`$, and that all other inner levels do not change. The neighbour $`x_{i+1}`$ of $`x_i`$ has level at least $`g_i`$. A leaf $`w`$ attached to $`x_i`$ satisfies $`g_{i-1}<\lambda_{t-1}(w)\le g_i`$. So neither gives $`x_i`$ a smaller level than $`\min\{g_i,g_{i-1}+1\}`$, and $`w`$ keeps its level. The vertex $`v`$ has level $`b`$ and is only adjacent to $`x_{d-1}`$; therefore it has no influence, and $`h_t(v)>b`$ because $`h_{t-1}(x_{d-1})\ge b`$.

*Counting.* Let $`1\le p\le b-1`$. The vertex $`x_i`$ is newly counted in $`a_p(t)`$ if and only if $`g_i>p`$ and $`g_{i-1}\le p-1`$. As the sequence $`g`$ is nondecreasing from $`0`$ to $`b`$, there is exactly one such $`i`$ if no $`g_i`$ is equal to $`p`$, and none otherwise. So $`c_p(t)=c_p(t-1)+1`$ if $`p`$ is the level of a vertex on the path, and $`c_p(t)=c_p(t-1)`$ otherwise. If $`p\in R`$, then $`c_p(t)=c_p(t-1)+1\ge T_p(t)`$. If $`p\notin R`$, then $`c_p(t)\ge c_p(t-1)\ge T_p(t)`$. This proves (3) for $`t`$.

After $`S`$ steps we have $`\Lambda(\mathcal G)=h_S(v)>b`$. The implication (c) ⇒ (a) is trivial. ∎

*The Reachability Lemma* is contained in Theorem 1: if $`S\ge n-1`$ and $`b=n-1`$, a strictly increasing map on $`[J]\times[n-2]`$ has at least $`J+n-3=S-1`$ values, but only $`S-2`$ are allowed. (If some path has length 1, then $`\Lambda=1`$.)

## 3. Theorem 2 and Corollary 5

Let $`S\ge n-1`$, so that $`J=S-n+2\ge1`$.

**Lemma 7.** Let $`1\le b\le n-2`$ and $`2S\le D\le S(n-1)`$. There is a temporal graph with $`S`$ snapshots on $`n`$ vertices that contain $`u`$–$`v`$ paths of total length $`D`$ and with $`\Lambda>b`$ if and only if $`J(b-1)\le D-2S`$. If it exists, it can be chosen as in Theorem 1 (c).

*Proof.* If it exists, no path has length 1, because then $`\Lambda=1\le b`$. So Theorem 1 applies, and by (b) the number of cells satisfies $`J(b-1)\le\sum_t(d_t-2)=D-2S`$. Conversely, let this inequality hold. The map $`\tau(j,p)=j+p`$ is strictly increasing in both coordinates, and its values are between $`2`$ and $`J+b-1\le J+n-3=S-1`$. It takes each value at most once for each $`p`$, so at most $`b-1\le n-3`$ times. So with $`d_t=2+|\tau^{-1}(t)|\le n-1`$, condition (b) holds and $`\sum_td_t=2S+J(b-1)\le D`$. Condition (b) remains true if some $`d_t`$ are made larger, and as $`D\le S(n-1)`$ we can do so until the sum is $`D`$. ∎

*Proof of Theorem 2.* Let $`b_0=\lfloor(D-2S)/J\rfloor+1\ge1`$. By Lemma 7, for $`1\le b\le n-2`$ the value $`\Lambda>b`$ is possible if and only if $`b\le b_0`$. By the Reachability Lemma $`\Lambda\le n-1`$ always. So the maximum is $`\min\{n-1,b_0+1\}`$. ∎

*Proof of Corollary 5.* Since $`b+1>a\geq 2`$, we have $`b\ge2`$. Let $`D`$ be the total length, so the condition is $`D\le aS`$. We claim that for every $`S\ge1`$, $`\Lambda>b`$ is possible if and only if $`S(b+1-a)\le(n-2)(b-1)`$; this gives the statement. If $`S\ge n-1`$, then by Lemma 7 it is possible if and only if some integer $`D`$ with $`2S+J(b-1)\le D\le\min\{aS,S(n-1)\}`$ exists. The left side is an integer, and it is at most $`S(n-1)`$ as shown in the proof of Lemma 7. So the condition is $`2S+(S-n+2)(b-1)\le aS`$, which is the claimed inequality. If $`S\le n-2`$, take $`d_t=2`$ for all $`t`$; as $`J=0`$, Theorem 1 shows that $`\Lambda>b`$ is possible. The inequality also holds, because $`b+1-a\le b-1`$. ∎

## 4. Theorem 3 and Corollaries 4 and 6

**Lemma 8.** Let $`1\le K<\min\{J,B\}`$. There is a map $`\sigma:[J]\times[B]\to\{1,\dots,M\}`$ with $`M=K-1+\lceil JB/K\rceil`$ that is strictly increasing in each coordinate and takes each value at most $`K`$ times.

*Proof.* Let $`A_e`$ be the set of cells with $`j+p=e+1`$, for $`1\le e\le J+B-1`$. Put $`m=\min\{J,B\}`$. The sizes $`|A_e|`$ are $`1,2,\dots,m-1`$, then $`m`$ (at least once), then $`m-1,\dots,2,1`$. Since $`m>K`$, the sets $`A_e`$ with at least $`K`$ cells are $`A_K,\dots,A_{J+B-K}`$; call them *large*. The first $`K-1`$ and the last $`K-1`$ sets have sizes $`1,\dots,K-1`$ and $`K-1,\dots,1`$.

The first $`K-1`$ values of $`\sigma`$ are given to $`A_1,\dots,A_{K-1}`$, one to each set, and the last $`K-1`$ values to $`A_{J+B-K+1},\dots,A_{J+B-1}`$. The large sets contain $`JB-K(K-1)`$ cells. List them in the order $`A_K,A_{K+1},\dots`$, and inside each $`A_e`$ by increasing $`p`$. Cut the list into consecutive pieces of $`K`$ cells, where the last piece may be shorter, and give one value to each piece, in this order. The number of values is $`2(K-1)+\lceil (JB-K(K-1))/K\rceil=M`$.

Let two cells be given, one in $`A_{e+1}`$ and the other, a predecessor of it, in $`A_e`$. If $`A_e`$ or $`A_{e+1}`$ is not large, the value of $`\sigma`$ increases by construction. So it remains to show for large $`A_e`$ and $`A_{e+1}`$ that in the list a cell $`(j,p)\in A_{e+1}`$ and a cell $`(j,p-1)`$ or $`(j-1,p)`$ of $`A_e`$ are at least $`K`$ places apart, because then they lie in different pieces. Let $`q\in\{p-1,p\}`$ be the second coordinate of the earlier cell. The cells of $`A_e`$ have second coordinates from $`l_e=\max\{1,e+1-J\}`$ on. So the distance of the two places is

```math
|A_e|+(p-l_{e+1})-(q-l_e)=|A_e|+(p-q)-(l_{e+1}-l_e)\ge|A_e|-1 .
```

If $`|A_e|>K`$, this is at least $`K`$. If $`|A_e|=K`$, then, as $`A_{e+1}`$ is large and $`K<m`$, we are in the increasing part, $`e=K`$. There $`l_{e+1}=l_e=1`$, because $`K+2-J\le1`$. So the distance is at least $`|A_e|=K`$. ∎

Conversely, $`M`$ cannot be made smaller. This follows from the count in Case 2 of the next proof, which only uses $`M_0\ge J+B-1\ge2K+1`$; the first inequality holds for every such map into $`\{1,\dots,M_0\}`$.

**Lemma 9.** Let $`2\le k\le n-1`$, $`K=k-2`$, $`S\ge n-1`$, $`J=S-n+2`$ and $`1\le b\le n-2`$. There is a temporal graph with $`S`$ snapshots on $`n`$ vertices that all contain a $`u`$–$`v`$ path with at most $`k`$ edges and with $`\Lambda>b`$ if and only if

```math
J(b-1)\le K(S-k+1). \qquad\text{(4)}
```

If it exists, it can be chosen as in Theorem 1 (c) with $`d_t=k`$ for all $`t`$.

*Proof.* Put $`B=b-1`$. By Theorem 1 the existence is equivalent to the existence of a strictly increasing map $`\tau`$ from $`[J]\times[B]`$ to $`\{2,\dots,S-1\}`$ that takes each value at most $`K`$ times: if all path lengths are at most $`k`$ and none is 1, (a) ⇒ (b) gives such a map, and in the other direction we use (b) ⇒ (c) with $`d_t=k`$. We have $`J+b-1\le S-1`$ and $`S-k+1=(n-2)+J-K-1`$.

*Case 1: $`J\le K`$ or $`B\le K`$.* Then $`\tau(j,p)=j+p`$ is such a map. We show that (4) holds. Note $`B\le n-3`$ and $`K\le n-3`$. If $`J\le K`$, then

```math
K(S-k+1)-JB\ge K(n-3-K+J)-J(n-3)=(K-J)(n-3-K)\ge0 .
```

If $`B\le K`$, then $`K(S-k+1)-JB\ge K(n-3-K+J)-JK=K(n-3-K)\ge0`$.

*Case 2: $`J>K`$ and $`B>K`$.* If $`K=0`$, there is no such map, since there are cells, and (4) is false. Let $`K\ge1`$. Put $`M_0=S-2`$; then $`M_0\ge J+B-1\ge2K+1`$ and $`S-k+1=M_0-K+1`$. Suppose $`\tau`$ exists and let $`\sigma=\tau-1`$, with values in $`\{1,\dots,M_0\}`$. If $`\sigma(j,p)=x`$, then $`x\ge j+p-1`$ and $`M_0-x\ge(J-j)+(B-p)`$, by strict monotonicity. As $`\sigma`$ takes the value $`x`$ at most once for each $`p`$, and $`p\le x`$ and $`B-p\le M_0-x`$, it takes this value at most $`\min\{K,x,M_0+1-x\}`$ times. Hence

```math
JB\le\sum_{x=1}^{M_0}\min\{K,x,M_0+1-x\}=KM_0-K(K-1)=K(M_0-K+1),
```

which is (4). Conversely, if (4) holds, then $`\lceil JB/K\rceil\le M_0-K+1`$, and Lemma 8 gives $`\sigma`$ with values at most $`K-1+\lceil JB/K\rceil\le M_0`$. Take $`\tau=\sigma+1`$. ∎

*Proof of Theorem 3.* As for Theorem 2, with $`b_0=\lfloor K(S-k+1)/J\rfloor+1`$, where $`S-k+1\geq n-k\ge1`$. ∎

*Proof of Corollary 4.* Let $`b\le n-2`$. If $`S\ge n-1`$, we insert $`S-k+1=J+n-k-1`$ in (4). It becomes $`J(b-k+1)\le(k-2)(n-k-1)`$. So $`\Lambda>b`$ is possible if and only if $`J\le J_0:=\lfloor(k-2)(n-k-1)/(b-k+1)\rfloor`$. For $`J_0\geq 1`$, the largest $`S`$ for which $`\Lambda>b`$ is possible is thus $`n-2+J_0`$. This is also true for $`J_0=0`$, because for $`S=n-2`$ (and $`d_t=2`$) Theorem 1 with $`J=0`$ gives $`\Lambda>b`$. Hence $`T(n,k,b)=n-1+J_0`$. If $`b\ge n-1`$, then $`S\ge n-1`$ is sufficient by the Reachability Lemma. For $`S=n-2`$, $`d_t=2`$ and $`b=n-1`$, Theorem 1 gives $`\Lambda>n-1`$, and then there is no journey at all, as a shortest journey does not repeat a vertex. ∎

*Proof of Corollary 6.* In each snapshot any two vertices are joined by a path with at most $`k`$ edges. So Theorem 3, applied to each ordered pair, gives the upper bound. The temporal graph that attains the maximum in Theorem 3 has connected snapshots of diameter $`k`$. ∎

## 5. Computations

The proofs do not depend on these tests. `bash run_checks.sh` runs them in about 10 seconds and compares the results with `output/`. All computations are exact.

* `exhaustive.cpp` works from the definition. It determines for each $`S`$ all pairs of a vector $`(h_S(w))_w`$ and a total length $`D`$ that are possible, and from these the maximum of $`\Lambda`$. For $`3\le n\le6`$ and $`S\le14`$ it uses all graphs with a $`u`$–$`v`$ path as snapshots, with the distance of $`u`$ and $`v`$ as path length (longer paths in the same graph only give a larger $`D`$, and the formula does not decrease in $`D`$), and a second time only the connected graphs, with the diameter in place of the distance. For $`6\le n\le9`$ and $`S\le20`$ it uses all snapshots that consist of one $`u`$–$`v`$ path. The results agree with the formulas of Theorems 2 and 3 in all cases. The same was found for $`n=10`$ in a longer run (two minutes, not part of `run_checks.sh`; `output/exhaustive_n10.txt`).
* `construct.py` carries out the constructions of Theorem 1 and Lemmas 7 and 8, and checks from the definitions that the snapshots are trees with the prescribed diameter. It finds that $`\Lambda`$ has the value claimed for 881 triples $`(n,k,S)`$ with $`n\le16`$ and for 550 random triples $`(n,S,D)`$ with $`n\le24`$, and that $`\Lambda>b`$ for 1096 triples $`(n,k,b)`$ with $`k\ge3`$, $`n\le22`$, $`T(n,k,b)\le70`$ and $`S=T(n,k,b)-1`$. It also prints the example of Section 1.

These programs do not test Theorem 1 for arbitrary sequences $`d_t`$, the minimality in Lemma 8, or Corollary 5; the reviewer's programs did (Section 7).

An earlier Claude session had found the formula for $`T(n,k,b)`$ by a dynamic program in 35 cases and suggested it as a question. The proofs and programs here are new.

## 6. Prior work and searches

* [IMT] was published on 24 June 2026. We could read it only through an automatic reading tool that answers questions about the text, not in the original layout. The statements quoted in Section 1 were obtained in this way, with agreement of two or three separate readings (web and PDF version). The tool reported that the article calls its bounds for (2) "nearly tight", and that it does not discuss the difference of one edge in (1). No other version of the article was found.
* The remark that the same values hold for connected snapshots of bounded diameter was not found in [IMT] by the tool; it reported no lower bounds in Section 5 there.
* Balev et al. [B], as read by the same tool, contains a weaker form of the case $`b=k`$: $`kn`$ snapshots with $`u`$–$`v`$ paths of at most $`k`$ edges give a journey with at most $`k`$ edges. Corollary 4 gives the exact number $`n-1+(n-k-1)(k-2)`$ for $`k\le n-2`$.
* Work on flooding with a bounded number of hops in dynamic networks [VP] treats random graphs; we read only its summary.
* A paper on temporal exploration (arXiv:2612.34952) appeared in a search and could not be opened. Its title suggests no overlap, but this was not checked.
* Lemma 8 is a statement on scheduling unit tasks whose precedence order is a product of two chains. We expect that it, or something very similar, is known, and do not claim it as new. One search did not show it.

On 2027-01-02 four sessions searched the web for a later paper that closes the gaps, in several wordings. Nothing was found. Lists of citing papers were not consulted. The arguments are short, so the authors of [IMT] or others may know them.

Not studied here: a simple criterion for (b) in Theorem 1 for arbitrary $`d_1,\dots,d_S`$; several targets or sources at once; and the exact values for the average distance and the closeness centrality in [IMT, Section 5].

## 7. Review

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong and worked without the web. So the statements about the literature were not checked by it.

It read every proof and found no error in a theorem, lemma, corollary or proof. Before it opened our programs it wrote its own from the definitions. With these it compared (a), (b) and (c) of Theorem 1 for all sequences $`d_t`$ and all $`b`$ for $`n=3,4,5,6`$ and $`S\le14,12,9,9`$, and (a) and (b) for random sequences with $`6\le n\le9`$. It tested Theorems 2 and 3 for $`n\le9`$ (all graphs for $`n\le6`$), Corollaries 4–6 for $`n\le6`$, Lemma 8 for $`J,B\le14`$ and its minimality for $`J,B\le6`$, the construction in the proof of Theorem 1 in 1500 random cases, and the example. All results agreed with the text.

It reported missing hypotheses in the abstract and with (1) ($`D\ge2S`$, $`2\le k\le n-1`$, $`S\ge n-1`$), two statements that were too broad for the same reason, missing explanations in Lemmas 7 and 8, and an inexact description of two tests in Section 5. These were corrected. The corrected text was not reviewed again. No human has checked anything.

## References

* [B] S. Balev et al., The shortest temporal exploration problem, arXiv:2504.06652 (2025).
* [IMT] D. Ilcinkas, N. Morawietz, A. Toullalan, On sufficient conditions for short journeys in temporal graphs, SAND 2026, LIPIcs 373, 16:1–16:17, doi:10.4230/LIPIcs.SAND.2026.16.
* [VP] M. Vojnović, A. Proutière, Hop limited flooding over dynamic networks, IEEE INFOCOM 2011.

## Changes

- Version 1 (2027-01-02): first version.
