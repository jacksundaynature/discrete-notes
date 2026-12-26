# Asynchronous push&pull rumour spreading: the bound of the path for regular graphs and for graphs of large minimum degree

2026-12-24 (version 2). Version 2 adds the mean time: for minimum degree $`\delta\to\infty`$ the right constant is $`\frac12`$ (Theorem 1.6), and the bound of the path holds for the mean time if the minimum degree is at least $`28`$ (Theorem 1.7). For every order it lowers the minimum degree in Theorem 1.4 from $`45`$ to $`40`$, and it shows that the constant for orders is not $`\frac12`$ (Theorem 1.8). See Changes at the end.

> **Status.** AMR-2026-057, a sequel to [AMR-2026-049](../push-pull-slowest-graph/paper.md). Written by an AI system (Anthropic Claude) and reviewed in part by a second AI system (OpenAI Codex). *Version 1* was reviewed in four reports, [ANS-590](../../reviews/ANS-590-codex-pp6.md), [ANS-593](../../reviews/ANS-593-codex-pp7.md), [ANS-596](../../reviews/ANS-596-codex-057-confirm.md) and [ANS-597](../../reviews/ANS-597-codex-057-45-confirm.md), which found its theorems proved and its text correct; Sections 2, 3, 4, 5.1 and 6 are unchanged since then. *Version 2:* the new results were proved in two more working notes in Japanese. [ANS-604](../../reviews/ANS-604-codex-pushpull-avg.md) found Theorem 1.8 and, with a longer proof, Theorem 1.6 proved. [ANS-608](../../reviews/ANS-608-codex-pushpull-pp9.md) found Theorems 1.4 and 1.7 and the present proof of Theorem 1.6 proved. [ANS-611](../../reviews/ANS-611-codex-057v2-confirm.md) reviewed the text and the programs of version 2, found them correct, and verified the finite conditions with its own exact program. After that report only this paragraph, one sentence and the account of the reviewer's computations in Section 8, Section 10, and the README were edited. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 9).

## Abstract

In the asynchronous push&pull protocol every vertex of a connected graph calls a uniformly random neighbour at rate one, and a rumour known to one of the two is then known to both. In an earlier report we conjectured that the expected time until all $`n`$ vertices know the rumour is at most $`n-5/3`$, the value for a path started at an end, and proved this for trees and for maximum degree at most four. Here we prove it for all regular graphs, for graphs whose degrees lie in certain ranges, and for all graphs of minimum degree at least $`28`$, whatever the maximum degree is. For regular graphs, for the ranges of degrees, and for minimum degree at least $`40`$ the bound holds for every order in which the vertices can learn the rumour. For minimum degree $`\delta\to\infty`$ the expected time is at most $`(\frac12+o(1))n`$, and chains of regular graphs show that the constant $`\frac12`$ is the best possible. For a bound that holds for every order the constant is between $`0.5329`$ and $`\varphi=(\sqrt5-1)/2=0.618\dots`$. The proofs compare two cuts at different times of the process, and for the expected time they use a potential function on a spanning tree of the parts of the graph between small cuts. The results for minimum degree $`28`$ and $`40`$ also use a finite check in exact arithmetic.

## 1. The model and the results

Let $`G`$ be a finite connected simple graph with $`n\ge3`$ vertices, let $`d(x)`$ be the degree of $`x`$, and let $`\delta`$ and $`\Delta`$ be the minimum and the maximum degree. Every vertex has an independent Poisson clock of rate one. When the clock of $`x`$ rings, $`x`$ calls a uniformly random neighbour $`y`$, and if one of $`x,y`$ knows the rumour, then afterwards both know it. At time $`0`$ only $`v_1`$ knows the rumour. Let $`a(G,v_1)`$ be the expected time until all vertices know it.

An order $`v_1,\dots,v_n`$ of the vertices is *admissible* if every $`v_k`$ with $`k\ge2`$ has an earlier neighbour. Put $`S_k=\lbrace v_1,\dots,v_k\rbrace`$, let $`\partial S`$ be the set of edges between $`S`$ and its complement, and let

```math
b_k=|\partial S_k|,\qquad A_k=\sum_{uv\in\partial S_k}\Bigl(\frac1{d(u)}+\frac1{d(v)}\Bigr),\qquad F=\sum_{k=1}^{n-1}\frac1{A_k}.
```

So $`A_0=A_n=0`$, where $`S_0=\varnothing`$. If the vertices of $`S_k`$ know the rumour, the next vertex learns it at rate $`A_k`$. Hence $`a(G,v_1)=\mathbb E\,F`$, where the expectation is over the random order in which the vertices learn the rumour [P, (1.1)]. An upper bound for $`F`$ that holds for every admissible order is therefore also a bound for $`a(G,v)`$, for every $`v`$.

The conjecture of [P] is that $`F\le n-\frac53`$ for all connected graphs with $`n\ge3`$ and all admissible orders, with equality only for a path listed from one end. In [P] it is proved for trees and for $`\Delta\le4`$.

Let $`H_m=1+\frac12+\dots+\frac1m`$, and for integers $`\delta\ge2`$ let

```math
w_\delta=\max_{\beta\ge1}\Bigl[\frac1\beta+\sum_{m=1}^{\delta}\frac1{\max(\beta,\ m(\delta+1-m)-\beta)}\Bigr],
```

where $`\beta`$ runs over the integers.

**Theorem 1.1.** *Let $`G`$ be connected with minimum degree $`\delta\ge2`$ and maximum degree $`\Delta`$, where*

```math
\Delta\,w_\delta\le2(\delta+1),\qquad \Delta\le2\delta,\qquad \frac{\Delta H_\delta}{\delta+1}\le\delta-\frac23 .\qquad\text{(1.1)}
```

*Then $`F\le n-\frac53`$ for every admissible order.*

For $`2\le\delta\le60`$ the program `bounds.py` computes the largest $`\Delta`$ that (1.1) allows. Some values:

| $`\delta`$ | 3 | 4 | 5 | 6 | 7 | 8 | 10 | 20 | 40 | 60 |
|---|---|---|---|---|---|---|---|---|---|---|
| $`\Delta\le`$ | 3 | 4 | 6 | 7 | 9 | 10 | 14 | 31 | 67 | 105 |

**Theorem 1.2.** *Let $`G`$ be a connected $`d`$-regular graph, $`d\ge2`$, with $`n\ge3`$ vertices. Then for every admissible order $`F\le n-\frac53`$, and*

```math
F\le\frac{d\,w_d}{2(d+1)}\,n+d .\qquad\text{(1.2)}
```

*The coefficient $`\frac{d\,w_d}{2(d+1)}`$ is $`\frac78`$ for $`d=3`$ and tends to $`\frac12`$ for $`d\to\infty`$. For every odd $`d`$ with $`3\le d\le59`$ it is the best possible in a bound for all admissible orders.*

The last statement is about orders. We do not claim that the coefficient is the best possible for the expected time $`a(G,v)`$ for any fixed $`d`$.

**Theorem 1.3.** *Let $`G`$ be connected with minimum degree $`\delta\ge2`$, let $`0<\varepsilon<\frac12`$, and let $`\varphi=\frac{\sqrt5-1}2`$. Then for every admissible order*

```math
F\le\frac{\varphi\,n}{1-2\varepsilon}+\frac{n}{\delta+1}\Bigl(\frac1\varepsilon+8H_\delta\Bigr).
```

*So for $`\delta\to\infty`$, $`F\le(\varphi+O(\delta^{-1/2}))\,n`$, uniformly in $`\Delta`$.*

**Theorem 1.4.** *If $`G`$ is connected with minimum degree at least $`40`$, then $`F\le n-\frac53`$ for every admissible order.*

**Theorem 1.5.** *For every odd $`d\ge3`$ there are $`d`$-regular connected graphs with $`n\to\infty`$ vertices and vertices $`v`$ such that $`\liminf a(G,v)/n\ge\frac d{2(d+1)}`$.*

**Theorem 1.6.** *Let $`G`$ be connected with minimum degree $`\delta\ge2`$ and let $`0<\varepsilon<\frac12`$. Then for every vertex $`v`$&#8203;*

```math
a(G,v)\le\frac n{2(1-2\varepsilon)}+\frac n{\delta+1}\Bigl(\frac1\varepsilon+8H_\delta\Bigr).\qquad\text{(1.3)}
```

Let $`\rho(\delta)`$ be the upper limit, for $`n\to\infty`$, of the largest value of $`a(G,v)/n`$ for connected graphs $`G`$ with $`n`$ vertices and minimum degree at least $`\delta`$. Theorem 1.5 for $`d\to\infty`$ gives $`\rho(\delta)\ge\frac12`$ for every $`\delta`$, and Theorem 1.6 with $`\varepsilon=\delta^{-1/2}`$, $`\delta\ge5`$, gives $`\rho(\delta)\le\frac12+O(\delta^{-1/2})`$. So $`\rho(\delta)\to\frac12`$.

**Theorem 1.7.** *If $`G`$ is connected with minimum degree at least $`28`$, then $`a(G,v)\le n-\frac53`$ for every vertex $`v`$.*

**Theorem 1.8.** *For every $`\delta`$ there are connected graphs of minimum degree at least $`\delta`$ with $`n\to\infty`$ vertices, and admissible orders, such that $`\liminf F/n\ge0.5329`$.*

So the bound of Theorem 1.6 is not true for every order: the mean over the random order is needed. By Theorems 1.3 and 1.8 the best constant for a bound that holds for every order is, for $`\delta\to\infty`$, between $`0.5329`$ and $`\varphi`$.

The table, and the maximum in $`w_d`$ in the last statement of Theorem 1.2, are computed exactly. The proofs of the other statements up to Theorem 1.3, and of Theorems 1.5 and 1.6, do not depend on a computation.

The proofs of Theorems 1.4 and 1.7 use an exact computation with finitely many numbers (Lemma 5.4). The number in Theorem 1.8 is computed exactly.

## 2. Two cuts

**Lemma 2.1.** *Let $`0\le k<l\le n`$, $`m=l-k`$ and $`M=S_l\setminus S_k`$. Then, with $`x^+=\max(x,0)`$,*

```math
A_k+A_l\ge\sum_{v\in M}\Bigl(1-\frac{m-1}{d(v)}\Bigr)^+,\qquad b_k+b_l\ge\sum_{v\in M}\bigl(d(v)-m+1\bigr)^+ .
```

*Proof.* A vertex $`v\in M`$ has at most $`m-1`$ neighbours in $`M`$, so at least $`d(v)-m+1`$ neighbours outside $`M`$. An edge from $`v`$ to $`S_k`$ is in $`\partial S_k`$, and an edge from $`v`$ to $`V\setminus S_l`$ is in $`\partial S_l`$. Each of these edges has only one end in $`M`$, so no edge is counted twice, and its rate is at least $`1/d(v)`$. $`\square`$

For $`1\le m\le\delta`$ put

```math
c_m=\frac{m(\delta+1-m)}\delta .
```

By Lemma 2.1, $`A_k+A_{k+m}\ge c_m`$ and $`b_k+b_{k+m}\ge\delta c_m`$ for $`1\le m\le\delta`$. We have $`c_m=c_{\delta+1-m}`$, $`c_m\ge1`$, and

```math
P:=\sum_{m=1}^\delta\frac1{c_m}=\frac{2\delta H_\delta}{\delta+1}<2H_\delta .\qquad\text{(2.1)}
```

**Windows.** We call at most $`\delta+1`$ consecutive numbers $`k`$ in $`\lbrace1,\dots,n-1\rbrace`$ a *window*. Let $`\mu`$ be the smallest $`A_k`$ in a window, attained for $`k=p`$. For another number $`k`$ of the window with $`|k-p|=m\le\delta`$ we have $`A_k\ge\max(\mu,c_m-\mu)`$. If the window is full and has $`r`$ numbers on the left of $`p`$, then the distances are $`1,\dots,r`$ and $`1,\dots,\delta-r`$. Since $`c_m=c_{\delta+1-m}`$, the values $`c_m`$ for these distances are exactly the values $`c_1,\dots,c_\delta`$. So the sum of $`1/A_k`$ over the window is at most

```math
f(\mu)=\frac1\mu+\sum_{m=1}^\delta\frac1{\max(\mu,c_m-\mu)} .\qquad\text{(2.2)}
```

For a window that is not full, the values $`c_m`$ for the distances are some of the values $`c_1,\dots,c_\delta`$, each used at most once, and (2.2) holds too.

## 3. Degrees in a range, and regular graphs

*Proof of Theorem 1.1.* Every edge has rate at least $`2/\Delta`$, so $`A_k\ge2b_k/\Delta`$. As for (2.2), if $`\beta\ge1`$ is the smallest $`b_k`$ in a window, then the sum of $`1/b_k`$ over the window is at most $`\frac1\beta+\sum_m1/\max(\beta,m(\delta+1-m)-\beta)\le w_\delta`$. Hence

```math
\sum_{k\text{ in a window}}\frac1{A_k}\le\frac{\Delta\,w_\delta}2\le\delta+1 .\qquad\text{(3.1)}
```

Since $`n\ge\delta+1`$, we can write $`n-1=\delta+q(\delta+1)+r`$ with $`q\ge0`$ and $`0\le r\le\delta`$. For the first $`\delta`$ numbers, Lemma 2.1 with $`k=0`$ gives $`b_m\ge m(\delta+1-m)`$, so by (2.1) their part of $`F`$ is at most $`\frac\Delta2\cdot\frac{2H_\delta}{\delta+1}\le\delta-\frac23`$. The next $`q(\delta+1)`$ numbers form $`q`$ windows. For the last $`r`$ numbers, Lemma 2.1 with $`l=n`$ gives $`b_{n-m}\ge m(\delta+1-m)\ge\delta`$, so each has $`1/A_{n-m}\le\frac\Delta{2\delta}\le1`$. Together

```math
F\le\delta-\frac23+q(\delta+1)+r=n-\frac53 .\qquad\square
```

*Proof of Theorem 1.2, except for the last sentence.* Let $`\delta=\Delta=d\ge2`$ and $`C_m=m(d+1-m)`$, so $`C_m\ge d`$. We use $`2H_d\le d+1`$, which holds for $`d=2`$ and then by induction. Let $`f_d(\beta)=\frac1\beta+\sum_{m=1}^d1/\max(\beta,C_m-\beta)`$ for real $`\beta\ge1`$.

- For $`\beta\ge\frac d2`$ we have $`\max(\beta,C_m-\beta)\ge\frac{C_m}2`$, so $`f_d(\beta)\le\frac2d+\frac{4H_d}{d+1}\le2+\frac2d`$.
- For $`\beta=1`$ we have $`C_m-1\ge\frac{d-1}dC_m`$, so $`f_d(1)\le1+\frac{2dH_d}{d^2-1}\le1+\frac d{d-1}=2+\frac1{d-1}\le2+\frac2d`$.
- For $`1\le\beta\le\frac d2`$ we have $`\max(\beta,C_m-\beta)=C_m-\beta`$, so $`f_d`$ is convex there, and is at most the larger one of its values at the two ends.

So $`w_d\le\frac{2(d+1)}d`$, which is the first condition in (1.1). The third one follows from $`\frac{dH_d}{d+1}\le\frac d2\le d-\frac23`$. This gives $`F\le n-\frac53`$.

For (1.2), the $`q\le\frac n{d+1}`$ windows have together at most $`\frac{dw_d}2q`$, and the first $`d`$ and the last $`r\le d`$ numbers each have at most $`\frac{dH_d}{d+1}\le\frac d2`$. The bounds above also give $`w_d=1+O(\frac{\log d}d)`$, so the coefficient tends to $`\frac12`$. Finally $`w_3=1+\frac12+\frac13+\frac12=\frac73`$: this is $`f_3(1)`$, and $`f_3(\beta)=\frac4\beta\le2`$ for $`\beta\ge2`$. $`\square`$

*Remark.* For regular graphs the inequality $`F\le n-\frac53`$ is strict, because $`\frac d2<d-\frac23`$ for $`d\ge2`$.

## 4. Weighted trees

**Lemma 4.1.** *Let $`T\ge1`$, let $`s_0,\dots,s_T>0`$, and for $`1\le j\le T`$ let $`a(j)`$ be an integer with $`0\le a(j)<j`$. For $`1\le i\le T`$ put*

```math
B_i=\sum_{j:\ a(j)<{}i\le j}\Bigl(\frac1{s_{a(j)}}+\frac1{s_j}\Bigr).
```

*Then $`\displaystyle\sum_{i=1}^T\frac1{B_i}\le\varphi\sum_{j=0}^Ts_j`$ with $`\varphi=\frac{\sqrt5-1}2`$.*

*Proof.* We regard $`a(j)`$ as the parent of $`j`$ in a tree with the nodes $`0,\dots,T`$. Let $`x`$ be a node with weight $`s`$ and with the children $`x_1<\dots<x_c`$, which have weights $`D_1,\dots,D_c`$. For $`i=x_l`$ the sum $`B_i`$ contains the terms of all $`j\in\lbrace x_l,\dots,x_c\rbrace`$. So $`B_{x_l}\ge r_{c-l+1}`$, where

```math
r_1=\frac1s+\frac1{D_c},\qquad r_{m+1}=r_m+\frac1s+\frac1{D_{c-m}} .
```

Let $`0<\beta<1`$ and $`\alpha=\frac{(1-\beta)^2}{4\beta}`$. Then $`\sqrt\alpha+\sqrt\beta=\frac{1+\beta}{2\sqrt\beta}`$, so $`(\sqrt\alpha+\sqrt\beta)^2=1+\alpha`$, and by the Cauchy–Schwarz inequality

```math
\alpha X+\beta Y\ge\frac{1+\alpha}{\frac1X+\frac1Y}\qquad(X,Y>0).\qquad\text{(4.1)}
```

We show by induction on $`m`$ that

```math
\sum_{i=1}^m\frac1{r_i}\le\alpha s+\beta\,(D_c+\dots+D_{c-m+1})-\frac\alpha{r_m}\qquad(1\le m\le c).\qquad\text{(4.2)}
```

For $`m=1`$ this is (4.1) with $`X=s`$, $`Y=D_c`$. For the step from $`m`$ to $`m+1`$ let $`D=D_{c-m}`$. By (4.1) with $`X=1/r_m`$ and $`Y=D`$,

```math
\frac\alpha{r_m}+\beta D\ge\frac{1+\alpha}{r_m+\frac1D}\ge\frac{1+\alpha}{r_{m+1}},
```

and this is what has to be added. Every $`i\ge1`$ is a child of exactly one node. So the sum of (4.2) with $`m=c`$ over all nodes that have children gives $`\sum_i1/B_i\le(\alpha+\beta)\sum_js_j`$. Here $`\alpha+\beta=\frac1{4\beta}+\frac{5\beta}4-\frac12`$, and for $`\beta=\frac1{\sqrt5}`$ this is $`\frac{\sqrt5-1}2`$, the smallest value. $`\square`$

**The constant cannot be $`\frac12`$.** Take 41 nodes of weight $`1`$ in a row, and give each of the first 40 one more child of weight $`\frac{13}{100}`$, which comes before the next node of the row. Then $`\sum_i1/B_i=\frac{500}{973}\sum_js_j`$, and $`\frac{500}{973}>\frac12`$. This is an exact computation; see also Section 9 for a numerical search.

## 5. Large minimum degree

Let $`0<\varepsilon\le\frac12`$. Call $`k\in\lbrace1,\dots,n-1\rbrace`$ *small* if $`A_k<\varepsilon`$. Let $`t_1<\dots<t_T`$ be the small numbers, $`T\ge0`$, and put $`t_0=0`$, $`t_{T+1}=n`$, $`I_i=S_{t_{i+1}}\setminus S_{t_i}`$ and $`s_i=|I_i|`$ for $`0\le i\le T`$. So $`\sum_is_i=n`$.

### 5.1 Small numbers, and the bound for every $`\delta`$

**Lemma 5.1.**

* (i) *$`s_i\ge\delta+1`$ for all $`i`$.*
* (ii) *If $`x\in I_i`$, then $`(1-2\varepsilon)\,d(x)<s_i`$.*
* (iii) *For $`1\le j\le T`$ let $`w_j=v_{t_j+1}`$, let $`u_j`$ be an earlier neighbour of $`w_j`$, and let $`a(j)`$ be the index with $`u_j\in I_{a(j)}`$. Then $`a(j)<j`$, $`w_j\in I_j`$, and for $`1\le i\le T`$&#8203;*

```math
A_{t_i}\ge\sum_{j:\ a(j)<{}i\le j}\Bigl(\frac1{d(u_j)}+\frac1{d(w_j)}\Bigr).
```

*Proof.* (i) The two cuts at the ends of $`I_i`$ have $`A_{t_i}+A_{t_{i+1}}<2\varepsilon\le1`$; this is also true for the ends $`0`$ and $`n`$, where $`A=0`$. If $`s_i\le\delta`$, the sum would be at least $`c_{s_i}\ge1`$.

(ii) An edge from $`x`$ to $`S_{t_i}`$ is in $`\partial S_{t_i}`$ and has rate at least $`1/d(x)`$. So $`x`$ has at most $`A_{t_i}d(x)`$ neighbours in $`S_{t_i}`$, and in the same way at most $`A_{t_{i+1}}d(x)`$ neighbours outside $`S_{t_{i+1}}`$. In $`I_i`$ it has at most $`s_i-1`$. So $`d(x)\le s_i-1+2\varepsilon d(x)`$.

(iii) The edges $`u_jw_j`$ are different, because the $`w_j`$ are different and come later than the $`u_j`$. The edge $`u_jw_j`$ is in $`\partial S_{t_i}`$ if and only if $`a(j)<i\le j`$. $`\square`$

*Proof of Theorem 1.3.* *Small numbers.* By (ii), $`\frac1{d(x)}>\frac{1-2\varepsilon}{s_i}`$ for $`x\in I_i`$. So by (iii) $`A_{t_i}\ge(1-2\varepsilon)B_i`$ with the $`B_i`$ of Lemma 4.1, and

```math
\sum_{i=1}^T\frac1{A_{t_i}}\le\frac{\varphi\,n}{1-2\varepsilon}.\qquad\text{(5.1)}
```

*Other numbers.* Consider the $`s_i-1`$ numbers $`k`$ with $`t_i<k<t_{i+1}`$; they have $`A_k\ge\varepsilon`$. For the first $`\delta`$ of them, Lemma 2.1 gives $`A_{t_i+m}\ge c_m-\varepsilon\ge(1-\varepsilon)c_m`$, so their sum of $`1/A_k`$ is at most $`\frac P{1-\varepsilon}\le2P`$. The rest can be cut into fewer than $`\frac{s_i}{\delta+1}`$ windows. In each window the smallest rate $`\mu`$ is at least $`\varepsilon`$, and the sum is at most $`f(\mu)`$ by (2.2). For $`\varepsilon\le\mu\le\frac12`$ all maxima in $`f`$ are $`c_m-\mu`$, because $`c_m\ge1`$. So $`f`$ is convex there, and it is at most the larger one of

```math
f(\varepsilon)\le\frac1\varepsilon+\frac P{1-\varepsilon}\qquad\text{and}\qquad f(\tfrac12)\le2+2P,\qquad\text{(5.2)}
```

where the second bound uses $`c_m-\frac12\ge\frac{c_m}2`$. For $`\mu\ge\frac12`$ we use $`\max(\mu,c_m-\mu)\ge\frac{c_m}2`$ and get $`f(\mu)\le2+2P`$ again. All these values are at most $`\frac1\varepsilon+2P`$. Since $`s_i\ge\delta+1`$, the sum over the $`s_i-1`$ numbers is at most

```math
2P+\frac{s_i}{\delta+1}\Bigl(\frac1\varepsilon+2P\Bigr)\le\frac{s_i}{\delta+1}\Bigl(\frac1\varepsilon+4P\Bigr).\qquad\text{(5.3)}
```

Now add over $`i`$ and use $`P<2H_\delta`$. For the last statement take $`\varepsilon=\delta^{-1/2}`$. $`\square`$

### 5.2 Minimum degree at least 40

This section proves Theorem 1.4. Lemmas 5.3 and 5.4 are used again in Section 7. The number $`\delta`$ is used only as a lower bound for the degrees. So we put $`\delta=40`$ for Theorem 1.4, and this covers every larger minimum degree. In (5.4) to (5.9) let

```math
\varepsilon=\frac{33}{500},\qquad\beta=\frac1{\sqrt5},\qquad\alpha=\frac{(1-\beta)^2}{4\beta}=\varphi-\beta,\qquad\theta=\frac\varphi{1-\varepsilon}.
```

Then $`\varepsilon\delta>1`$, and

```math
(\beta-\theta\varepsilon)\,\delta\ge\frac1\varepsilon-\theta ,\qquad\text{(5.4)}
```

because the left side is greater than $`16.1`$ and the right side is less than $`14.5`$.

**The large vertices.** Suppose that $`T\ge1`$, and take $`u_j`$, $`w_j`$, $`a(j)`$ from Lemma 5.1 (iii). For $`0\le i\le T`$ let $`x_i`$ be a vertex of the largest degree in $`I_i`$. Put $`D_i=d(x_i)`$. Let $`p_i`$ be the number of neighbours of $`x_i`$ in $`S_{t_i}`$, let $`q_i`$ be the number of its neighbours outside $`S_{t_{i+1}}`$, and let $`\bar p_i=\max(p_i,1)`$. Each edge has rate greater than $`1/D_i`$ if $`x_i`$ is one of its ends, so $`p_i\le D_iA_{t_i}<\varepsilon D_i`$, and in the same way $`q_i<\varepsilon D_i`$; here $`A_0=A_n=0`$. All other neighbours of $`x_i`$ are in $`I_i`$. Hence

```math
h_i:=s_i-1+\bar p_i-(1-\varepsilon)D_i\ge0 .\qquad\text{(5.5)}
```

These definitions, and (5.5), are used below also for other values of $`\varepsilon<\frac12`$.

**Lemma 5.2.** *With these numbers, $`\displaystyle\sum_{j=1}^T\frac1{A_{t_j}}\le\theta\sum_{i=0}^T(s_i-h_i)\le\theta n`$.*

*Proof.* We regard $`a(j)`$ as the parent of $`j`$, as in Section 4. Let $`a`$ be a node with children, let $`j`$ be the $`m`$-th child of $`a`$ counted from the last one, and let $`r_m`$ be the sum of $`\frac1{D_a}+\frac1{D_l}`$ over $`j`$ and the $`m-1`$ later children $`l`$ of $`a`$. We give one half of the rate of an edge, namely $`\frac1{d(v)}`$, to each of its ends $`v`$. For $`j`$ and the later children $`l`$ the edges $`u_lw_l`$ are in $`\partial S_{t_j}`$. Their ends $`u_l`$ get together at least $`\frac m{D_a}`$, and the ends $`w_l`$ with $`l\ne j`$ get at least $`\sum_{l\ne j}\frac1{D_l}`$. The edges from $`S_{t_j}`$ to $`x_j`$, together with the edge $`u_jw_j`$, are at least $`\bar p_j`$ edges, and their ends in $`I_j`$ get at least $`\frac1{D_j}`$ each, because no vertex of $`I_j`$ has a larger degree than $`x_j`$. No end of an edge is used twice, because $`w_l\in I_l`$. So

```math
A_{t_j}\ge r_m+\frac{\bar p_j-1}{D_j}.\qquad\text{(5.6)}
```

Put $`\frac\alpha{r_0}:=\alpha D_a`$. We show

```math
\frac1{A_{t_j}}+\theta(\bar p_j-1)+\frac\alpha{r_m}\le\frac\alpha{r_{m-1}}+\beta D_j .\qquad\text{(5.7)}
```

Let $`D=D_j`$, $`r=r_m`$ and $`\pi=\bar p_j-1`$. By (5.6) and $`A_{t_j}<\varepsilon`$ we have $`0\le\pi\le D(\varepsilon-r)`$, and the left side is at most $`\frac1{r+\pi/D}+\theta\pi+\frac\alpha r`$. This is convex in $`\pi`$, so we need only the two ends. For $`\pi=0`$ it is $`\frac{1+\alpha}{r_m}`$, and (5.7) follows from (4.1) with $`X=\frac1{r_{m-1}}`$ (or $`X=D_a`$ if $`m=1`$) and $`Y=D`$. For $`\pi=D(\varepsilon-r)`$ we use $`Dr\ge1`$ and then (5.4) with $`D\ge\delta`$, where $`\beta-\theta\varepsilon>0`$:

```math
\frac1\varepsilon+\theta D(\varepsilon-r)+\frac\alpha r\le\frac1\varepsilon-\theta+\theta\varepsilon D+\frac\alpha r\le\beta D+\frac\alpha{r_m}\le\beta D+\frac\alpha{r_{m-1}} .
```

The sum of (5.7) over the children of $`a`$ telescopes. Then we add over all nodes $`a`$ that have children. Every $`j\ge1`$ is a child of exactly one node, the terms $`\alpha D_a`$ for the other nodes and $`\beta D_0`$ are positive, $`\alpha+\beta=\varphi`$ and $`\bar p_0=1`$. So

```math
\sum_{j=1}^T\frac1{A_{t_j}}+\theta\sum_{i=0}^T(\bar p_i-1)\le\varphi\sum_{i=0}^TD_i .\qquad\text{(5.8)}
```

By (5.5), $`\varphi D_i=\theta(1-\varepsilon)D_i=\theta(s_i-1+\bar p_i-h_i)`$. We insert this and obtain

```math
\sum_{j=1}^T\frac1{A_{t_j}}\le\theta\sum_{i=0}^T(s_i-h_i).\qquad\square\qquad\text{(5.9)}
```

**Lemma 5.3.** *Let $`0<\varepsilon<\frac12`$, let $`\delta`$ be a lower bound for all degrees with $`\varepsilon\delta>1`$, let $`T\ge1`$, $`0\le i\le T`$, $`s=s_i`$, and let $`h=h_i`$ be the number in (5.5). Let $`0<m<s`$ and $`k=t_i+m`$. Then $`s-1-h>0`$ and $`A_k\ge\max\bigl(\varepsilon,\min(L_1,L_2)\bigr)`$, where*

```math
L_1=\min\Bigl(\frac{(1-\varepsilon)(2(m-h)+1)}{s-h},\ \varepsilon+\frac{2(1-2\varepsilon)(m-h)}{s-1-h}\Bigr),\qquad L_2=\varepsilon+\frac{2(1-2\varepsilon)(s-m-h)}{s-1-h}.\qquad\text{(5.10)}
```

*Proof.* Write $`x,D,p,q,\bar p`$ without the index $`i`$. Since $`p<\varepsilon D`$ and $`1<\varepsilon D`$, we have $`\bar p<\varepsilon D`$. Let $`b=s-1-h`$. By (5.5), $`b=(1-\varepsilon)D-\bar p>(1-2\varepsilon)D>0`$ and $`D=\frac{b+\bar p}{1-\varepsilon}`$; with $`\bar p<\varepsilon D`$ this gives $`1\le\bar p<p^*:=\frac{\varepsilon b}{1-2\varepsilon}`$. The number $`k`$ is not small, so $`A_k\ge\varepsilon`$. No vertex of $`I_i`$ has a larger degree than $`x`$. So an edge from $`x`$ to a vertex of $`I_i`$ has rate at least $`\frac2D`$, and every other edge at $`x`$ has rate at least $`\frac1D`$.

Let $`x\notin S_k`$. At most $`s-m-1`$ neighbours of $`x`$ are in $`I_i\setminus S_k`$. So the number $`y`$ of neighbours in $`I_i\cap S_k`$ is at least $`D-p-q-(s-m-1)`$, and by $`q<\varepsilon D`$ and (5.5)

```math
D\,A_k\ge2y+p\ge2(1-\varepsilon)D-p-2(s-m-1)=2(m+\bar p-h)-p\ge2(m-h)+\bar p .
```

Hence $`A_k\ge(1-\varepsilon)\frac{2(m-h)+\bar p}{b+\bar p}`$. This is a monotone function of $`\bar p`$, so it is at least the smaller one of its values for $`\bar p=1`$ and for $`\bar p=p^*`$. These are the two numbers in $`L_1`$.

Let $`x\in S_k`$. At most $`m-1`$ neighbours of $`x`$ are in $`I_i\cap S_k`$. So the number $`y`$ of neighbours in $`I_i\setminus S_k`$ is at least $`D-p-q-(m-1)`$, and

```math
A_k\ge\frac{2y+q}D\ge2-\varepsilon-\frac{2(\bar p+m-1)}D=2-\varepsilon-2(1-\varepsilon)\frac{\bar p+m-1}{b+\bar p}.
```

If $`m-1\ge b`$, then $`L_2\le\varepsilon`$. If $`m-1<b`$, the right side decreases in $`\bar p`$, and for $`\bar p=p^*`$ it is $`2-3\varepsilon-\frac{2(1-2\varepsilon)(m-1)}b=L_2`$. $`\square`$

**The cost of a window.** Consider $`\ell\le\delta+1`$ consecutive numbers $`k`$ with $`A_k\ge\lambda`$. As in (2.2), the sum of $`1/A_k`$ over them is at most

```math
G_\ell(\lambda)=\max_{\mu\ge\lambda}\Bigl[\frac1\mu+\sum_{c}\frac1{\max(\mu,c-\mu)}\Bigr],
```

where $`c`$ runs over the $`\ell-1`$ smallest numbers of the list $`c_1,\dots,c_\delta`$, because these give the largest terms. The bracket is the largest one of the sums over $`\ell-1`$ numbers of the list. Between two consecutive points of the form $`\frac{c_m}2`$ each of these sums is convex in $`\mu`$, so the bracket is convex there. After the last such point it decreases. So the maximum is attained for $`\mu=\lambda`$ or for one of the points $`\frac{c_m}2\ge\lambda`$. Let $`G=G_{\delta+1}`$ and $`P_\varepsilon=\sum_{m=1}^\delta\frac1{c_m-\varepsilon}`$.

**Lemma 5.4.** *Let $`(\delta,\varepsilon,\theta,\kappa)`$ be one of*

```math
\Bigl(40,\ \frac{33}{500},\ \frac\varphi{1-\varepsilon},\ \frac53\Bigr),\qquad\Bigl(28,\ \frac9{100},\ \frac1{2(1-\varepsilon)},\ \theta\Bigr).
```

*Let $`G`$ be a connected graph with minimum degree at least $`\delta`$, take any admissible order, and let $`R_i`$ be the sum of $`1/A_k`$ over $`t_i<k<t_{i+1}`$. If $`T\ge1`$, then $`\theta(s_i-h_i)+R_i+\kappa\le s_i`$ for all $`i`$. If $`T=0`$, then $`F\le n-\frac53`$.*

*Proof of Theorem 1.4.* If $`T=0`$, this is Lemma 5.4. If $`T\ge1`$, then by (5.9) and Lemma 5.4 $`F\le\sum_i\bigl(\theta(s_i-h_i)+R_i\bigr)\le n-\frac53(T+1)`$. $`\square`$

*Proof of Lemma 5.4.* In both cases $`\varepsilon\delta>1`$. *No small numbers.* If $`T=0`$ and $`n\ge2\delta+2`$, we take the first $`\delta`$ and the last $`\delta`$ of the numbers $`1,\dots,n-1`$ and cut the others into $`N`$ windows, where $`1\le N\le\frac n{\delta+1}-1`$. By Lemma 2.1 the numbers at each end have together at most $`P_\varepsilon`$. So $`F\le2P_\varepsilon+N\,G(\varepsilon)`$, and this is at most $`n-\frac53`$ if

```math
G(\varepsilon)\le\delta+1\qquad\text{and}\qquad2P_\varepsilon+G(\varepsilon)+\frac53\le2(\delta+1).\qquad\text{(5.11)}
```

For $`T=0`$ and $`n\le2\delta+1`$ see (5.12).

*The conditions for $`T\ge1`$.* We omit the index $`i`$. By Lemma 2.1, a number $`k`$ with distance $`m\le\delta`$ from $`t_i`$ or from $`t_{i+1}`$ has $`A_k\ge c_m-\varepsilon`$.

*Short intervals.* If $`\delta+1\le s\le2\delta+1`$, every $`k`$ has distance at most $`\delta`$ from one of the ends. So it is enough that

```math
\theta s+\sum_{m=1}^{s-1}\min\Bigl(\frac1{c_m-\varepsilon},\frac1{c_{s-m}-\varepsilon}\Bigr)+\kappa\le s\qquad(\delta+1\le s\le2\delta+1),\qquad\text{(5.12)}
```

where a term with an index greater than $`\delta`$ is omitted. For $`T=0`$ and $`n=s\le2\delta+1`$ it is enough that this holds with $`\frac53`$ in place of $`\theta s+\kappa`$.

*Long intervals.* Let $`s\ge2\delta+2`$. We take $`\delta`$ numbers at each end. The numbers $`t_i+m`$ with $`\delta+1\le m\le s-1-\delta`$ are cut from the left into windows of $`\delta+1`$ numbers, where the last one can be shorter. There are $`N=\lfloor\frac s{\delta+1}\rfloor-1`$ windows. In a window $`m_1\le m\le m_2`$ we have $`A_k\ge\lambda`$, where $`\lambda=\max(\varepsilon,\min(L_1,L_2))`$ with $`L_1`$ for $`m=m_1`$ and $`L_2`$ for $`m=m_2`$, because $`L_1`$ increases and $`L_2`$ decreases in $`m`$. So it is enough that

```math
\theta(s-h)+2P_\varepsilon+\sum_{\text{windows}}G_\ell(\lambda)+\kappa\le s .\qquad\text{(5.13)}
```

Both $`L_1`$ and $`L_2`$ decrease in $`h`$. So for all $`h`$ with $`h_0\le h<h_0+1`$ we may use $`h_0+1`$ in $`L_1`$ and $`L_2`$, and $`h_0`$ in $`\theta(s-h)`$. When (5.13) holds for some $`h_0`$ with $`\lambda=\varepsilon`$ in all windows, it holds for all $`h\ge h_0`$. So for each $`s`$ there are finitely many conditions.

*Very long intervals.* Let $`\varepsilon=\lambda_0<\lambda_1<\dots<\lambda_K=1-\varepsilon`$ be the multiples of $`\frac1{1000}`$ in this range, and let $`u_j=\frac{\lambda_j}{2(1-\varepsilon)}`$, $`v_j=\frac{\lambda_j-\varepsilon}{2(1-2\varepsilon)}`$ and $`\Delta_j=G(\lambda_{j-1})-G(\lambda_j)\ge0`$. Since $`\lambda_j\le1-\varepsilon`$, we have $`v_j\le u_j`$. If $`L_1<\lambda_j`$ for the first number $`m_1`$ of a window, then by (5.10) $`m_1-h<u_j(s-h)`$ or $`m_1-h<v_j(s-1-h)`$, so $`m_1<h+u_j(s-h)`$ in both cases; these $`m_1`$ are positive multiples of $`\delta+1`$, so there are at most $`\frac{h+u_j(s-h)}{\delta+1}`$ such windows. If $`L_2<\lambda_j`$ for the last number $`m_2`$, then $`s-m_2<h+v_j(s-1-h)`$. The numbers $`s-m_2`$ are at least $`\delta+1`$, and those of all windows except the last one differ by multiples of $`\delta+1`$; so there are at most $`\frac{h+v_j(s-1-h)}{\delta+1}+1`$ such windows. In all there are at most $`\frac s{\delta+1}-1`$ windows. Hence

```math
R\le2P_\varepsilon+\Bigl(\frac s{\delta+1}-1\Bigr)G(\lambda_K)+\sum_{j=1}^K\Delta_j\Bigl(\frac{(u_j+v_j)s+(2-u_j-v_j)h-v_j}{\delta+1}+1\Bigr)=:C_0+C_ss+C_hh .
```

If

```math
C_h\le\theta,\qquad C_s<1-\theta,\qquad\text{(5.14)}
```

then (5.13), with this bound for $`R`$, holds for all $`h\ge0`$ and all $`s\ge s_0`$ as soon as

```math
C_0+\kappa\le(1-\theta-C_s)\,s_0 .\qquad\text{(5.15)}
```

*The computation.* The program `min_degree.py` verifies (5.11), (5.12) and (5.14) in both cases, and (5.4) in the first case. It finds a number $`s_0`$ that satisfies (5.15), and it verifies (5.13) for all $`s`$ with $`2\delta+2\le s\le s_0`$. It uses integers and fractions only. Costs are rounded up, values of $`\lambda`$ above $`1-\varepsilon`$ are replaced by $`1-\varepsilon`$, and lower bounds for $`A_k`$ and the right sides are rounded down. In the first case $`\varphi`$ and $`\beta`$ are replaced by $`\frac{6181}{10000}>\varphi`$ and $`\frac{4472}{10000}<\beta`$. The larger $`\varphi`$ is allowed in $`\theta(s-h)`$ because $`s-h>0`$.

| $`\delta`$ | $`\varepsilon`$ | $`\theta`$ | $`\kappa`$ | $`s_0`$ | smallest difference in (5.12) | in (5.13) |
|---|---|---|---|---|---|---|
| 40 | $`\frac{33}{500}`$ | $`\frac\varphi{1-\varepsilon}`$ | $`\frac53`$ | 4290 | $`3.61\dots`$ | $`1.60\dots`$ |
| 28 | $`\frac9{100}`$ | $`\frac1{2(1-\varepsilon)}`$ | $`\theta`$ | 1107 | $`4.59\dots`$ | $`2.99\dots`$ |

The differences are those between the two sides. $`\square`$

*Remark.* The inequality in Theorem 1.4 is strict. For $`T\ge1`$ this follows from $`F\le n-\frac53(T+1)`$. For $`T=0`$ the program finds $`2P_\varepsilon+G(\varepsilon)+\frac53<43`$ in place of $`82`$, and for $`n\le81`$ condition (5.12) has the additional term $`\theta s`$.

**The numbers 40 and 28.** For $`\delta=39`$ in the first case, and $`\delta=27`$ in the second case, the conditions fail for the values of $`\varepsilon`$ that we tried. We do not claim that $`40`$ and $`28`$ are the best numbers that this method can give. For $`\delta=27`$ and $`\varepsilon=\frac{87}{1000}`$ only (5.13) fails, by $`0.36`$ for $`s=112`$, and the intervals for $`h`$ in the check could be made shorter. A failure of these conditions says nothing against the conjecture.

## 6. Chains of regular graphs

Let $`d\ge3`$ be odd. A *block* is $`K_{d+1}`$ without one edge $`ae`$. An *end block* is the complement, on $`d+2`$ vertices, of a path $`xzy`$ and a matching of the other $`d-1`$ vertices. So $`z`$ has degree $`d-1`$, and all other vertices of the end block have degree $`d`$. Take an end block, then $`q`$ blocks, then an end block, in a row, and join neighbours by bridges: from $`z`$ of the first end block to $`a`$ of the first block, from $`e`$ of each block to $`a`$ of the next one, and from $`e`$ of the last block to $`z`$ of the last end block. The graph is connected and $`d`$-regular, with $`n=q(d+1)+2(d+2)`$ vertices.

*Proof of the last statement of Theorem 1.2.* Take the order that fills the end blocks and the blocks one after the other. In a block, $`a`$ is the first and $`e`$ the last vertex. In the first end block $`z`$ is the last vertex, and in the last end block $`z`$ is the first one, followed by a neighbour other than $`x`$ and $`y`$; the end blocks can be filled in this way. When $`m`$ vertices of a block are informed, $`1\le m\le d`$, there are $`m(d+1-m)-1`$ boundary edges: the missing edge $`ae`$ would be one, and the bridge at $`e`$ is not yet one. When the block is full, there is one boundary edge. So the part of a block in $`F`$ is $`\frac d2f_d(1)`$, and $`F/n\to\frac{d\,f_d(1)}{2(d+1)}`$ for $`q\to\infty`$. For $`2\le d\le60`$ the program `bounds.py` finds $`w_d=f_d(1)`$. $`\square`$

*Proof of Theorem 1.5.* Start at a vertex of the first end block. The rumour has to cross the $`q+1`$ bridges one after the other. When it arrives at the near end of a bridge, the far end does not know it yet, and the bridge transmits at rate $`\frac2d`$. So the mean waiting time at each bridge is $`\frac d2`$, and $`a(G,v)\ge(q+1)\frac d2`$. $`\square`$

## 7. The mean time

In this section the order is the random order in which the vertices learn the rumour, started at $`v_1=v`$. So if $`S_k=S`$, the next step uses the edge $`e\in\partial S`$ with probability $`w_e/A_k`$, where $`w_e=\frac1{d(x)}+\frac1{d(y)}`$ for $`e=xy`$. For $`S\subset V`$ let $`A(S)`$ be the sum of $`w_e`$ over $`\partial S`$.

### 7.1 Classes

Let $`0<\varepsilon<\frac12`$. Call a set $`S`$ with $`\varnothing\ne S\ne V`$ *thin* if $`A(S)<\varepsilon`$. So $`k`$ is small if and only if $`S_k`$ is thin. Call two vertices equivalent if no thin set contains exactly one of them. This is an equivalence relation. Its classes are called *classes*, and every thin set is a union of classes. For a class $`C`$ let $`D_C`$ be the largest degree of a vertex of $`C`$.

Since $`G`$ is connected, we can choose a set $`Q`$ of edges of $`G`$ between different classes that is a spanning tree if each class is regarded as one node. We say that a class $`C\subset S`$ is *active* for the thin set $`S`$ if an edge of $`Q`$ joins $`C`$ to a class outside $`S`$. There is always an active class.

### 7.2 Payments

Let $`t_1<\dots<t_T`$, $`I_i`$ and $`s_i`$ be as in Section 5, for the random order. Let $`z_i`$ be the largest degree of a vertex of $`I_i`$. This is the number $`D_i`$ of Section 5.2, and $`x_i`$, $`p_i`$, $`\bar p_i`$, $`h_i`$ are as there. Every $`I_i`$ is a union of classes.

**Lemma 7.1.** *Let $`0<\varepsilon<\frac12`$, and let $`\chi=1`$ if $`T\ge1`$ and $`\chi=0`$ if $`T=0`$. Then*

```math
\mathbb E\sum_{j=1}^T\Bigl(\frac1{A_{t_j}}+\frac{(p_j-2)^+}{4\varepsilon}\Bigr)\le\mathbb E\Bigl[\chi\Bigl(\frac{z_0}4+\frac12\sum_{j=1}^Tz_j\Bigr)\Bigr].\qquad\text{(7.1)}
```

*Proof.* Let $`S=S_{t_j}`$, let $`M_j`$ be the largest $`D_C`$ of an active class $`C`$ for $`S`$, let $`C'`$ be the class of the next vertex $`w_j`$, and let $`y_j=D_{C'}`$. We define a payment $`g_j`$.

- Case 1: exactly one edge of $`Q`$ is in $`\partial S`$, and $`C'`$ is the class at its outer end. Then $`g_j=\frac{M_j+y_j}4`$.
- Case 2: all other cases. Then $`g_j=\frac{y_j}2-\frac{(y_j-M_j)^+}4`$.

(a) *Let $`b`$ be the number of edges in $`\partial S`$. Then $`\mathbb E(g_j\mid S)\ge\bigl(1+\frac{(b-2)^+}4\bigr)/A(S)`$.* An edge $`e\in\partial S`$ that joins $`C\subset S`$ to $`C'`$ is used with probability $`w_e/A(S)`$, and $`w_e\ge\frac1{D_C}+\frac1y`$ with $`y=D_{C'}`$. Write $`M=M_j`$. We have $`g_j\ge\frac y4`$ in both cases, so $`w_eg_j\ge\frac14`$ for every $`e\in\partial S`$. Let $`r\ge1`$ be the number of edges of $`Q`$ in $`\partial S`$. If $`r=1`$, then $`D_C=M`$ for the edge of $`Q`$, and $`w_eg_j\ge(\frac1M+\frac1y)\frac{M+y}4\ge1`$. So the sum of $`w_eg_j`$ over $`\partial S`$ is at least $`1+\frac{b-1}4`$. If $`r\ge2`$, then $`D_C\le M`$ for each edge of $`Q`$ in $`\partial S`$. For $`y\le M`$ we have $`w_eg_j\ge(\frac1{D_C}+\frac1y)\frac y2\ge\frac12`$, and for $`y>M`$ we have $`w_eg_j\ge(\frac1M+\frac1y)\frac{M+y}4\ge1`$. So the sum is at least $`\frac r2+\frac{b-r}4\ge1+\frac{b-2}4`$.

(b) *For every order with $`T\ge1`$, $`\sum_{j=1}^Tg_j\le\frac{z_0}4+\frac12\sum_{j=1}^Tz_j`$.* Let $`M_j'=y_j`$ in case 1 and $`M_j'=\max(M_j,y_j)`$ in case 2. Then $`g_j=\frac{y_j}2+\frac{M_j-M_j'}4`$ and $`M_j'\ge y_j`$. Let $`j<T`$. A class that is active for $`S_{t_{j+1}}`$ is in $`I_j`$, or it was active for $`S_{t_j}`$. In case 1 the second is impossible: the only edge of $`Q`$ in $`\partial S_{t_j}`$ has its outer end in $`C'\subset I_j`$. So $`M_{j+1}\le\max(M_j',z_j)`$, and since $`y_j\le z_j`$, we get $`M_{j+1}-M_j'\le z_j-y_j`$. Also $`M_1\le z_0`$. Hence

```math
\sum_{j=1}^Tg_j\le\frac{M_1}4+\sum_{j=1}^T\Bigl(\frac{y_j}2+\frac{z_j-y_j}4\Bigr)\le\frac{z_0}4+\frac12\sum_{j=1}^Tz_j .
```

The $`p_j`$ edges from $`S_{t_j}`$ to $`x_j`$ are in $`\partial S_{t_j}`$, so $`b\ge p_j`$, and $`A_{t_j}<\varepsilon`$. So by (a) the conditional mean of $`g_j`$ is at least the conditional mean of $`\frac1{A_{t_j}}+\frac{(p_j-2)^+}{4\varepsilon}`$. We add over $`j`$ and use (b); for $`T=0`$ both sums are empty. $`\square`$

### 7.3 Proofs of Theorems 1.6 and 1.7

*Proof of Theorem 1.6.* By Lemma 5.1 (ii), $`(1-2\varepsilon)z_i<s_i`$. So by (7.1) the mean of the sum of $`1/A_k`$ over the small numbers is at most $`\frac n{2(1-2\varepsilon)}`$. For every order, the sum over the other numbers is at most $`\frac n{\delta+1}(\frac1\varepsilon+8H_\delta)`$, by (5.3) and (2.1). Since $`a(G,v)=\mathbb E\,F`$, the theorem follows. $`\square`$

*Proof of Theorem 1.7.* Let $`\delta=28`$, $`\varepsilon=\frac9{100}`$ and $`\theta=\frac1{2(1-\varepsilon)}`$, the second case of Lemma 5.4. By (5.5), $`\frac{z_i}2=\theta(s_i-1+\bar p_i-h_i)`$. We have $`\bar p_i-1\le1+(p_i-2)^+`$ and $`\theta<\frac1{4\varepsilon}`$. So

```math
\frac{z_i}2-\frac{(p_i-2)^+}{4\varepsilon}\le\theta(s_i-h_i)+\theta .\qquad\text{(7.2)}
```

For $`i=0`$ we have $`p_0=0`$ and $`\frac{z_0}4=\theta(s_0-h_0)-\frac{z_0}4`$. By (7.1) and (7.2),

```math
a(G,v)\le\mathbb E\Bigl[\chi\Bigl(\sum_{i=0}^T\theta(s_i-h_i)+T\theta-\frac{z_0}4\Bigr)+\sum_{i=0}^TR_i\Bigr].\qquad\text{(7.3)}
```

By Lemma 5.4 the expression in brackets is at most $`n-\theta-\frac{z_0}4<n-\frac{28}4`$ if $`T\ge1`$, and at most $`n-\frac53`$ if $`T=0`$. $`\square`$

### 7.4 Orders

*Proof of Theorem 1.8.* Take $`q+1`$ nodes of weight $`1`$, called hubs, in a row. Give each of the first $`q`$ hubs five more neighbours, called leaves, of weights

```math
x_1,\dots,x_5=\frac1{1000},\ \frac3{1000},\ \frac{11}{1000},\ \frac{39}{1000},\ \frac{71}{500}.
```

Let $`N\ge\delta+1`$ be an integer. Replace a node of weight $`x`$ by a complete graph with $`1000Nx`$ vertices, and each edge of the tree by an edge between these complete graphs, such that no vertex is used by two of these edges. This is possible, because a hub has at most seven neighbours. The vertices that are used have as degree the number of vertices of their complete graph, and all degrees are at least $`N-1\ge\delta`$.

Take the order that fills the first hub, its leaves $`x_1,\dots,x_5`$ one after the other, the second hub, its leaves, and so on, where each complete graph is entered through its edge to an earlier one. This order is admissible. When a hub and its first $`i`$ leaves are full, the boundary consists of the edges to the other leaves and to the next hub, and $`1000N\,A_k=2+\sum_{j>i}(1+\frac1{x_j})`$. So

```math
\liminf_{q\to\infty}\frac Fn\ge\frac{\sum_{i=0}^5\bigl(2+\sum_{j>i}(1+\frac1{x_j})\bigr)^{-1}}{1+x_1+\dots+x_5}=0.53299\dots,
```

where the program `order_constant.py` computes the right side as a fraction. $`\square`$

## 8. Programs and tests

`bounds.py` is part of the proofs. It uses integers and fractions only. It computes the table after Theorem 1.1 and the values $`w_d=f_d(1)`$ for $`d\le60`$.

The control multiplies every $`w_\delta`$ by $`\frac{21}{20}`$; then the bound for $`\delta=2`$ fails, as it should.

For Theorems 1.4 and 1.7, `min_degree.py` verifies the conditions of Lemma 5.4. In the first case this needs 222,534,727 evaluations of window costs and about 90 seconds, and in the second case 5,006,974 evaluations and about 2 seconds. There are five controls. In four of them the second condition in (5.14) fails, as it should: $`\frac{16}{25}`$ in place of $`\frac{6181}{10000}`$ in the first case, $`\frac{63}{100}`$ in place of $`\frac12`$ in the second case, $`\delta=39`$ with $`\varepsilon=\frac8{125}`$ in the first case, and $`\delta=27`$ with $`\varepsilon=\frac9{100}`$ in the second case. In the fifth one, $`\delta=27`$ with $`\varepsilon=\frac{87}{1000}`$ in the second case, only (5.13) fails.

`order_constant.py` is part of the proof of Theorem 1.8. The control omits the leaves and gives $`\frac12`$.

`check_steps.py` tests the steps of the proofs on graphs. It is not part of the proofs. There was no failure. All orders that were used are checked to be admissible.

| Statement | Range | Changed statement (control) and number of failures |
|---|---|---|
| Theorem 1.1 | 4,423 orders: the 17 graphs with 3 to 7 vertices that satisfy (1.1), with all admissible orders for $`n\le6`$ and random ones for $`n=7`$, and the graphs of Section 6 with $`d=3,5,7,9`$ and $`q=12`$ | $`\frac n2`$ in place of $`n-\frac53`$: 4 |
| Lemma 2.1 for $`b_k`$, with $`\delta`$ in place of $`d(v)`$ | 92,473 pairs in these orders | right side increased by $`1`$: 24,575 |
| (3.1) | 5,112 windows | $`0.9\,w_\delta`$: 361 |
| Lemma 5.1 (i) | 450 cases: 150 random trees of cliques, some with additional edges, $`\varepsilon=\frac12,\frac14,\frac18`$ | $`\delta+3`$: 200 |
| Lemma 5.1 (ii), with $`1-A_{t_i}-A_{t_{i+1}}`$ in place of $`1-2\varepsilon`$ | 42,684 vertices | inverted factor: 22,319 |
| Lemma 5.1 (iii); (5.1) | 945; 450 | none, so these are weak tests |
| Lemma 4.1 | 20,000 random trees, and 3 rows with leaves as in Section 4 | $`\frac12`$ in place of $`\varphi`$: 2 of the 3 rows |
| (4.2) for $`m=c`$ and $`s=1`$, floating point | 20,000 random cases | $`\alpha=0.13`$: 667 |

`check_min_degree.py` tests the steps of Section 5.2 on 250 random trees of cliques with one admissible order each, minimum degree at least 15, and $`\varepsilon=\frac15,\frac14`$, for which (5.4) holds. In 464 cases there were small numbers. It is not part of the proofs. There was no failure.

| Statement | Range | Changed statement (control) and number of failures |
|---|---|---|
| (5.5) | 1,526 intervals | $`\varepsilon=0`$: 97 |
| (5.7), floating point | 198,778 random cases | $`\beta-0.05`$: 5,255 |
| (5.8); (5.9) | 464; 464 | $`\frac n4`$ in place of the right side of (5.9): 105 |
| (5.10), and the bounds by neighbours of $`x`$ in its proof | 52,906 numbers $`k`$ | bounds by neighbours, right side increased by $`2\varepsilon`$: 13,578 |
| Cost $`G_\ell(\lambda)`$ of a window | 1,526 windows | half of the cost: 1,315 |

`check_mean.py` tests Lemma 7.1, (7.2) and (5.10) on 300 random graphs with $`\varepsilon=\frac14,\frac16,\frac1{10}`$, three random orders each. The graphs are made of cliques and have minimum degree at least 13. The classes are computed with maximum flows. In 1,493 of the 2,700 cases there were small numbers, and in 1,031 of them an interval with several classes. It is not part of the proofs. There was no failure.

| Statement | Range | Changed statement (control) and number of failures |
|---|---|---|
| Lemma 7.1 (a) | 2,470 thin sets | payment $`\frac y2`$: 843 |
| Lemma 7.1 (b) | 1,493 orders | $`0.45`$ in place of $`\frac12`$: 25 |
| (5.5); (7.2) | 3,963; 3,963 intervals | none, so these are weak tests |
| (5.10), and the bounds in its proof | 239,117 numbers $`k`$ | bounds in the proof, right side increased by $`2\varepsilon`$: 31,918 |

`simulate.py` is a simulation in floating point, not part of the proofs. For six trees of cliques with minimum degree from 28 to 999 the observed mean time divided by $`n`$ was between $`0.16`$ and $`0.55`$. It was smaller than the bound (1.3), with the best $`\varepsilon`$, and smaller than $`1-\frac5{3n}`$.

The universal conclusions of Theorems 1.4 and 1.7 were not tested directly over all graphs in their respective ranges. They rest on the proofs and on `min_degree.py`.

**The corrected test.** In the note that ANS-590 reviewed, the last end block of the four chains was filled in an order in which its second vertex had no earlier neighbour. So these four orders were not admissible. The new program uses an admissible order and keeps the old one as a control, which is detected in all four cases. The theorem was not affected: its proof does not use that the order is admissible.

**Computations of the reviewer.** Report ANS-590 computed the table for $`2\le\delta\le60`$ again with its own exact program. It also tested the statements of Sections 2 to 4 and 5.1 on 1,808 admissible orders, Lemma 4.1 on 5,913 trees, and the blocks of Section 6 for all odd $`d`$ from 3 to 59. Report ANS-593 verified the conditions of version 1 for Theorem 1.4 with its own exact program, not only for $`\delta=45`$ but for each $`\delta`$ from 45 to 90, and found the same $`s_0=6207`$ for $`\delta=45`$. It also tested the steps of Section 5.2 of version 1 on 100 admissible orders, 50 of them on graphs of minimum degree at least 45. Report ANS-597 ran the programs of version 1 again, with the same outputs, and verified the conditions for $`\delta=45`$ with another exact program of its own. Report ANS-604 computed the number in Theorem 1.8 again as a fraction, and tested the longer proof of Theorem 1.6 on 2,261 weighted trees and 9 cases of chains of cliques. Reports ANS-608 and ANS-611 verified the conditions of Lemma 5.4 in both cases with separate exact programs, with the same $`s_0`$ and the same numbers of evaluations. ANS-608 also tested Lemma 5.3 and the payments of Lemma 7.1 on 80 admissible orders of graphs with minimum degree at least 28 or 40, and ANS-611 ran the programs of version 2 again, with the same outputs.

## 9. Earlier work and open questions

Acan, Collevecchio, Mehrabian and Wormald [ACMW] proved $`a(G,v)<4n`$ for all connected graphs, and asked for the best constant (their Open problem 3). The value $`n-\frac53`$ for the path is also from [ACMW]. In [P] we proved $`a(G,v)<1.586\,n`$ for all connected graphs, and the conjecture for trees and for maximum degree at most four. Report ANS-590 names three further papers, [AMP], [MP] and [PS], and says that their conclusions are different from the bounds proved here. We have not read these three papers.

On 2026-12-24 we made two web searches for bounds of this kind for regular graphs or in terms of the minimum degree. We did not find any. For version 2 we made three more searches, for the expected time in terms of the minimum degree, for the best constant in place of $`4`$ in $`4n`$, and for first passage percolation with the rates $`\frac1{d(x)}+\frac1{d(y)}`$. We did not find a bound as in Theorems 1.6 and 1.7. The reviewer's searches, recorded in ANS-590, name no such bound either. These searches were not exhaustive, and we do not claim novelty.

**What remains open.**

- For the expected time, the conjecture is open for graphs that are not trees, have maximum degree at least five, minimum degree at most $`27`$, and degrees outside the ranges of Theorem 1.1. For the sum $`F`$ and every admissible order, the same holds with $`39`$ in place of $`27`$.
- How fast does $`\rho(\delta)`$ tend to $`\frac12`$?
- The best constant for a bound that holds for every order is, for $`\delta\to\infty`$, between $`0.5329`$ and $`\varphi`$. We do not know it.
- *Numerical and heuristic.* A floating-point search (`explore.py`) found rows of nodes as in Section 7.4, with six leaves at every hub, for which the number in Theorem 1.8 is about $`0.533044`$. The same search suggests that an estimate for each parent alone, as in (4.2), cannot give a constant below about $`0.594`$.

## 10. Provenance

- Claude: the theorems, the proofs, the programs and this text, except as stated next.
- Codex, report [ANS-590](../../reviews/ANS-590-codex-pp6.md): the review of the first working note. It found all theorems proved and `bounds.py` (then `constants_w.py`) correct, found the error in the orders of the test, and asked for the exact range $`3\le d\le59`$ in Theorem 1.2 and for a clear separation of the numerical statements in Section 9. The proof of $`w_d\le\frac{2(d+1)}d`$ for all $`d\ge2`$ without a table is from the report.
- Codex, report [ANS-593](../../reviews/ANS-593-codex-pp7.md): the review of the second working note, with the proof of Theorem 1.4 of version 1. It found the theorem proved and the program for the finite conditions correct. The observation that the check for one $`\delta`$ covers every larger minimum degree is from the report, and so are several details in Section 5.2: that the denominators in Lemma 5.3 are positive, the count of the windows, and why the rational bounds may be inserted.
- Codex, reports [ANS-596](../../reviews/ANS-596-codex-057-confirm.md) and [ANS-597](../../reviews/ANS-597-codex-057-45-confirm.md): the reviews of the English text of version 1, first in a form with $`86`$ in place of $`45`$ and then in the published form. They found the text and the programs correct and asked for no change.
- Codex, report [ANS-604](../../reviews/ANS-604-codex-pushpull-avg.md): the review of the third working note, with Theorems 1.6 and 1.8. It found both proved. It also corrected a remark of the note on a possible minimum degree in Theorem 1.7, which is not used here. The proof of Theorem 1.6 in that note used a Gomory–Hu tree.
- Codex, report [ANS-608](../../reviews/ANS-608-codex-pushpull-pp9.md): the review of the fourth working note, with Theorems 1.4 and 1.7, Lemmas 5.3 and 7.1 and the present proof of Theorem 1.6. It found all of them proved. It corrected a comment in a program of the note; the comment is not in the present programs. It also gave in detail the argument for separating the cases $`T=0`$ and $`T\ge1`$ in (7.3).
- Codex, report [ANS-611](../../reviews/ANS-611-codex-057v2-confirm.md): the review of the English text and the programs of version 2. It found them correct. One sentence in Section 8 was made clearer at its suggestion.

## Changes

- 2026-12-26 (correction, no new version), after an audit by OpenAI Codex ([ANS-794](../../reviews/ANS-794-codex-audit-055.md)): `README.md` states the condition $`n\ge3`$, which the text assumes from Section 1 on. The text itself is unchanged.
- Version 2 (2026-12-24): Theorems 1.6, 1.7 and 1.8 and Section 7 are new. Theorem 1.4 has $`40`$ in place of $`45`$; for this, $`x_i`$ in Section 5.2 is a vertex of the largest degree in the whole interval $`I_i`$, Lemma 5.3 has better bounds, and the finite conditions are stated as Lemma 5.4 for two cases. The programs `min_degree.py` and `check_min_degree.py` were changed accordingly, and `order_constant.py`, `check_mean.py` and `simulate.py` are new. Sections 7 to 9 of version 1 are now Sections 8 to 10. Sections 2, 3, 4, 5.1 and 6 are unchanged, except for one section number in Section 4.
- Version 1 (2026-12-24): first public version.

## References

- [ACMW] H. Acan, A. Collevecchio, A. Mehrabian, N. Wormald, On the push&pull protocol for rumour spreading, arXiv:1411.0948.
- [AMP] O. Angel, A. Mehrabian, Y. Peres, The string of diamonds is nearly tight for rumour spreading, arXiv:1704.00874.
- [MP] B. Mans, A. Pourmiri, Asynchronous rumor spreading in dynamic graphs, *25th International Conference on Principles of Distributed Systems (OPODIS 2021)*, LIPIcs, article 31, doi:10.4230/LIPIcs.OPODIS.2021.31.
- [P] AMR-2026-049, *The slowest graph for asynchronous push&pull rumour spreading: trees, maximum degree four, and a linear bound for all graphs*, 2026, [papers/push-pull-slowest-graph](../push-pull-slowest-graph/paper.md).
- [PS] K. Panagiotou, L. Speidel, Asynchronous rumor spreading on random graphs, arXiv:1608.01766.
