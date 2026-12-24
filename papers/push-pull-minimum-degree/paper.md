# Asynchronous push&pull rumour spreading: the bound of the path for regular graphs and for graphs of large minimum degree

2026-12-24 (version 1)

> **Status.** AMR-2026-057, a sequel to [AMR-2026-049](../push-pull-slowest-graph/paper.md). Written by an AI system (Anthropic Claude) and reviewed by a second AI system (OpenAI Codex) in four reports. [ANS-590](../../reviews/ANS-590-codex-pp6.md) is about a working note in Japanese. It found all theorems of this paper proved, but with $86$ in place of $45$ in Theorem 1.4, and it found one error, in a test and not in a proof, which is corrected here. [ANS-593](../../reviews/ANS-593-codex-pp7.md) is about a second note in Japanese. It found Theorem 1.4 with $45$ proved and repeated the finite check with its own exact program. [ANS-596](../../reviews/ANS-596-codex-057-confirm.md) is about the English text with $86$ and the older proof in Section 5.2. [ANS-597](../../reviews/ANS-597-codex-057-45-confirm.md) is about the changes from that text to the present one, with the present Section 5.2 and the programs. Both found the text correct and asked for no change. After ANS-597 only the statements about the reviews were changed. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 8).

## Abstract

In the asynchronous push&pull protocol every vertex of a connected graph calls a uniformly random neighbour at rate one, and a rumour known to one of the two is then known to both. In an earlier report we conjectured that the expected time until all $n$ vertices know the rumour is at most $n-5/3$, the value for a path started at an end, and proved this for trees and for maximum degree at most four. Here we prove it for all regular graphs, for graphs whose degrees lie in certain ranges, and for all graphs of minimum degree at least $45$, whatever the maximum degree is. As in the earlier report, the bounds hold for every order in which the vertices can learn the rumour. For minimum degree $\delta\to\infty$ we prove the bound $(\varphi+o(1))n$ with $\varphi=(\sqrt5-1)/2=0.618\dots$, and chains of regular graphs show that the constant cannot be smaller than $1/2$. The proofs compare two cuts at different times of the process. The result for minimum degree $45$ also uses a finite check in exact arithmetic.

## 1. The model and the results

Let $G$ be a finite connected simple graph with $n\ge3$ vertices, let $d(x)$ be the degree of $x$, and let $\delta$ and $\Delta$ be the minimum and the maximum degree. Every vertex has an independent Poisson clock of rate one. When the clock of $x$ rings, $x$ calls a uniformly random neighbour $y$, and if one of $x,y$ knows the rumour, then afterwards both know it. At time $0$ only $v_1$ knows the rumour. Let $a(G,v_1)$ be the expected time until all vertices know it.

An order $v_1,\dots,v_n$ of the vertices is *admissible* if every $v_k$ with $k\ge2$ has an earlier neighbour. Put $S_k=\lbrace v_1,\dots,v_k\rbrace$, let $\partial S$ be the set of edges between $S$ and its complement, and let

```math
b_k=|\partial S_k|,\qquad A_k=\sum_{uv\in\partial S_k}\Bigl(\frac1{d(u)}+\frac1{d(v)}\Bigr),\qquad F=\sum_{k=1}^{n-1}\frac1{A_k}.
```

So $A_0=A_n=0$, where $S_0=\varnothing$. If the vertices of $S_k$ know the rumour, the next vertex learns it at rate $A_k$. Hence $a(G,v_1)=\mathbb E\,F$, where the expectation is over the random order in which the vertices learn the rumour [P, (1.1)]. An upper bound for $F$ that holds for every admissible order is therefore also a bound for $a(G,v)$, for every $v$.

The conjecture of [P] is that $F\le n-\frac53$ for all connected graphs with $n\ge3$ and all admissible orders, with equality only for a path listed from one end. In [P] it is proved for trees and for $\Delta\le4$.

Let $H_m=1+\frac12+\dots+\frac1m$, and for integers $\delta\ge2$ let

```math
w_\delta=\max_{\beta\ge1}\Bigl[\frac1\beta+\sum_{m=1}^{\delta}\frac1{\max(\beta,\ m(\delta+1-m)-\beta)}\Bigr],
```

where $\beta$ runs over the integers.

**Theorem 1.1.** *Let $G$ be connected with minimum degree $\delta\ge2$ and maximum degree $\Delta$, where*

```math
\Delta\,w_\delta\le2(\delta+1),\qquad \Delta\le2\delta,\qquad \frac{\Delta H_\delta}{\delta+1}\le\delta-\frac23 .\tag{1.1}
```

*Then $F\le n-\frac53$ for every admissible order.*

For $2\le\delta\le60$ the program `bounds.py` computes the largest $\Delta$ that (1.1) allows. Some values:

| $\delta$ | 3 | 4 | 5 | 6 | 7 | 8 | 10 | 20 | 40 | 60 |
|---|---|---|---|---|---|---|---|---|---|---|
| $\Delta\le$ | 3 | 4 | 6 | 7 | 9 | 10 | 14 | 31 | 67 | 105 |

**Theorem 1.2.** *Let $G$ be a connected $d$-regular graph, $d\ge2$, with $n\ge3$ vertices. Then for every admissible order $F\le n-\frac53$, and*

```math
F\le\frac{d\,w_d}{2(d+1)}\,n+d .\tag{1.2}
```

*The coefficient $\frac{d\,w_d}{2(d+1)}$ is $\frac78$ for $d=3$ and tends to $\frac12$ for $d\to\infty$. For every odd $d$ with $3\le d\le59$ it is the best possible in a bound for all admissible orders.*

The last statement is about orders. We do not claim that the coefficient is the best possible for the expected time $a(G,v)$ for any fixed $d$.

**Theorem 1.3.** *Let $G$ be connected with minimum degree $\delta\ge2$, let $0<\varepsilon<\frac12$, and let $\varphi=\frac{\sqrt5-1}2$. Then for every admissible order*

```math
F\le\frac{\varphi\,n}{1-2\varepsilon}+\frac{n}{\delta+1}\Bigl(\frac1\varepsilon+8H_\delta\Bigr).
```

*So for $\delta\to\infty$, $F\le(\varphi+O(\delta^{-1/2}))\,n$, uniformly in $\Delta$.*

**Theorem 1.4.** *If $G$ is connected with minimum degree at least $45$, then $F\le n-\frac53$ for every admissible order.*

**Theorem 1.5.** *For every odd $d\ge3$ there are $d$-regular connected graphs with $n\to\infty$ vertices and vertices $v$ such that $\liminf a(G,v)/n\ge\frac d{2(d+1)}$.*

By Theorems 1.3 and 1.5 the largest value of $a(G,v)/n$ for graphs of minimum degree at least $\delta$ has, for $\delta\to\infty$ and $n\to\infty$, its upper limit between $\frac12$ and $\varphi$.

The table, and the maximum in $w_d$ in the last statement of Theorem 1.2, are computed exactly. The proofs of the other statements up to Theorem 1.3, and of Theorem 1.5, do not depend on a computation.

The proof of Theorem 1.4 uses an exact computation with finitely many numbers (Section 5.2).

## 2. Two cuts

**Lemma 2.1.** *Let $0\le k<l\le n$, $m=l-k$ and $M=S_l\setminus S_k$. Then, with $x^+=\max(x,0)$,*

```math
A_k+A_l\ge\sum_{v\in M}\Bigl(1-\frac{m-1}{d(v)}\Bigr)^+,\qquad b_k+b_l\ge\sum_{v\in M}\bigl(d(v)-m+1\bigr)^+ .
```

*Proof.* A vertex $v\in M$ has at most $m-1$ neighbours in $M$, so at least $d(v)-m+1$ neighbours outside $M$. An edge from $v$ to $S_k$ is in $\partial S_k$, and an edge from $v$ to $V\setminus S_l$ is in $\partial S_l$. Each of these edges has only one end in $M$, so no edge is counted twice, and its rate is at least $1/d(v)$. $\square$

For $1\le m\le\delta$ put

```math
c_m=\frac{m(\delta+1-m)}\delta .
```

By Lemma 2.1, $A_k+A_{k+m}\ge c_m$ and $b_k+b_{k+m}\ge\delta c_m$ for $1\le m\le\delta$. We have $c_m=c_{\delta+1-m}$, $c_m\ge1$, and

```math
P:=\sum_{m=1}^\delta\frac1{c_m}=\frac{2\delta H_\delta}{\delta+1}<2H_\delta .\tag{2.1}
```

**Windows.** We call at most $\delta+1$ consecutive numbers $k$ in $\lbrace1,\dots,n-1\rbrace$ a *window*. Let $\mu$ be the smallest $A_k$ in a window, attained for $k=p$. For another number $k$ of the window with $|k-p|=m\le\delta$ we have $A_k\ge\max(\mu,c_m-\mu)$. If the window is full and has $r$ numbers on the left of $p$, then the distances are $1,\dots,r$ and $1,\dots,\delta-r$. Since $c_m=c_{\delta+1-m}$, the values $c_m$ for these distances are exactly the values $c_1,\dots,c_\delta$. So the sum of $1/A_k$ over the window is at most

```math
f(\mu)=\frac1\mu+\sum_{m=1}^\delta\frac1{\max(\mu,c_m-\mu)} .\tag{2.2}
```

For a window that is not full, the values $c_m$ for the distances are some of the values $c_1,\dots,c_\delta$, each used at most once, and (2.2) holds too.

## 3. Degrees in a range, and regular graphs

*Proof of Theorem 1.1.* Every edge has rate at least $2/\Delta$, so $A_k\ge2b_k/\Delta$. As for (2.2), if $\beta\ge1$ is the smallest $b_k$ in a window, then the sum of $1/b_k$ over the window is at most $\frac1\beta+\sum_m1/\max(\beta,m(\delta+1-m)-\beta)\le w_\delta$. Hence

```math
\sum_{k\text{ in a window}}\frac1{A_k}\le\frac{\Delta\,w_\delta}2\le\delta+1 .\tag{3.1}
```

Since $n\ge\delta+1$, we can write $n-1=\delta+q(\delta+1)+r$ with $q\ge0$ and $0\le r\le\delta$. For the first $\delta$ numbers, Lemma 2.1 with $k=0$ gives $b_m\ge m(\delta+1-m)$, so by (2.1) their part of $F$ is at most $\frac\Delta2\cdot\frac{2H_\delta}{\delta+1}\le\delta-\frac23$. The next $q(\delta+1)$ numbers form $q$ windows. For the last $r$ numbers, Lemma 2.1 with $l=n$ gives $b_{n-m}\ge m(\delta+1-m)\ge\delta$, so each has $1/A_{n-m}\le\frac\Delta{2\delta}\le1$. Together

```math
F\le\delta-\frac23+q(\delta+1)+r=n-\frac53 .\qquad\square
```

*Proof of Theorem 1.2, except for the last sentence.* Let $\delta=\Delta=d\ge2$ and $C_m=m(d+1-m)$, so $C_m\ge d$. We use $2H_d\le d+1$, which holds for $d=2$ and then by induction. Let $f_d(\beta)=\frac1\beta+\sum_{m=1}^d1/\max(\beta,C_m-\beta)$ for real $\beta\ge1$.

- For $\beta\ge\frac d2$ we have $\max(\beta,C_m-\beta)\ge\frac{C_m}2$, so $f_d(\beta)\le\frac2d+\frac{4H_d}{d+1}\le2+\frac2d$.
- For $\beta=1$ we have $C_m-1\ge\frac{d-1}dC_m$, so $f_d(1)\le1+\frac{2dH_d}{d^2-1}\le1+\frac d{d-1}=2+\frac1{d-1}\le2+\frac2d$.
- For $1\le\beta\le\frac d2$ we have $\max(\beta,C_m-\beta)=C_m-\beta$, so $f_d$ is convex there, and is at most the larger one of its values at the two ends.

So $w_d\le\frac{2(d+1)}d$, which is the first condition in (1.1). The third one follows from $\frac{dH_d}{d+1}\le\frac d2\le d-\frac23$. This gives $F\le n-\frac53$.

For (1.2), the $q\le\frac n{d+1}$ windows have together at most $\frac{dw_d}2q$, and the first $d$ and the last $r\le d$ numbers each have at most $\frac{dH_d}{d+1}\le\frac d2$. The bounds above also give $w_d=1+O(\frac{\log d}d)$, so the coefficient tends to $\frac12$. Finally $w_3=1+\frac12+\frac13+\frac12=\frac73$: this is $f_3(1)$, and $f_3(\beta)=\frac4\beta\le2$ for $\beta\ge2$. $\square$

*Remark.* For regular graphs the inequality $F\le n-\frac53$ is strict, because $\frac d2<d-\frac23$ for $d\ge2$.

## 4. Weighted trees

**Lemma 4.1.** *Let $T\ge1$, let $s_0,\dots,s_T>0$, and for $1\le j\le T$ let $a(j)$ be an integer with $0\le a(j)<j$. For $1\le i\le T$ put*

```math
B_i=\sum_{j:\ a(j)<i\le j}\Bigl(\frac1{s_{a(j)}}+\frac1{s_j}\Bigr).
```

*Then $\displaystyle\sum_{i=1}^T\frac1{B_i}\le\varphi\sum_{j=0}^Ts_j$ with $\varphi=\frac{\sqrt5-1}2$.*

*Proof.* We regard $a(j)$ as the parent of $j$ in a tree with the nodes $0,\dots,T$. Let $x$ be a node with weight $s$ and with the children $x_1<\dots<x_c$, which have weights $D_1,\dots,D_c$. For $i=x_l$ the sum $B_i$ contains the terms of all $j\in\lbrace x_l,\dots,x_c\rbrace$. So $B_{x_l}\ge r_{c-l+1}$, where

```math
r_1=\frac1s+\frac1{D_c},\qquad r_{m+1}=r_m+\frac1s+\frac1{D_{c-m}} .
```

Let $0<\beta<1$ and $\alpha=\frac{(1-\beta)^2}{4\beta}$. Then $\sqrt\alpha+\sqrt\beta=\frac{1+\beta}{2\sqrt\beta}$, so $(\sqrt\alpha+\sqrt\beta)^2=1+\alpha$, and by the Cauchy–Schwarz inequality

```math
\alpha X+\beta Y\ge\frac{1+\alpha}{\frac1X+\frac1Y}\qquad(X,Y>0).\tag{4.1}
```

We show by induction on $m$ that

```math
\sum_{i=1}^m\frac1{r_i}\le\alpha s+\beta\,(D_c+\dots+D_{c-m+1})-\frac\alpha{r_m}\qquad(1\le m\le c).\tag{4.2}
```

For $m=1$ this is (4.1) with $X=s$, $Y=D_c$. For the step from $m$ to $m+1$ let $D=D_{c-m}$. By (4.1) with $X=1/r_m$ and $Y=D$,

```math
\frac\alpha{r_m}+\beta D\ge\frac{1+\alpha}{r_m+\frac1D}\ge\frac{1+\alpha}{r_{m+1}},
```

and this is what has to be added. Every $i\ge1$ is a child of exactly one node. So the sum of (4.2) with $m=c$ over all nodes that have children gives $\sum_i1/B_i\le(\alpha+\beta)\sum_js_j$. Here $\alpha+\beta=\frac1{4\beta}+\frac{5\beta}4-\frac12$, and for $\beta=\frac1{\sqrt5}$ this is $\frac{\sqrt5-1}2$, the smallest value. $\square$

**The constant cannot be $\frac12$.** Take 41 nodes of weight $1$ in a row, and give each of the first 40 one more child of weight $\frac{13}{100}$, which comes before the next node of the row. Then $\sum_i1/B_i=\frac{500}{973}\sum_js_j$, and $\frac{500}{973}>\frac12$. This is an exact computation; see also Section 8 for a numerical search.

## 5. Large minimum degree

Let $0<\varepsilon\le\frac12$. Call $k\in\lbrace1,\dots,n-1\rbrace$ *small* if $A_k<\varepsilon$. Let $t_1<\dots<t_T$ be the small numbers, $T\ge0$, and put $t_0=0$, $t_{T+1}=n$, $I_i=S_{t_{i+1}}\setminus S_{t_i}$ and $s_i=|I_i|$ for $0\le i\le T$. So $\sum_is_i=n$.

### 5.1 Small numbers, and the bound for every $\delta$

**Lemma 5.1.**

* (i) *$s_i\ge\delta+1$ for all $i$.*
* (ii) *If $x\in I_i$, then $(1-2\varepsilon)\,d(x)<s_i$.*
* (iii) *For $1\le j\le T$ let $w_j=v_{t_j+1}$, let $u_j$ be an earlier neighbour of $w_j$, and let $a(j)$ be the index with $u_j\in I_{a(j)}$. Then $a(j)<j$, $w_j\in I_j$, and for $1\le i\le T$*

```math
A_{t_i}\ge\sum_{j:\ a(j)<i\le j}\Bigl(\frac1{d(u_j)}+\frac1{d(w_j)}\Bigr).
```

*Proof.* (i) The two cuts at the ends of $I_i$ have $A_{t_i}+A_{t_{i+1}}<2\varepsilon\le1$; this is also true for the ends $0$ and $n$, where $A=0$. If $s_i\le\delta$, the sum would be at least $c_{s_i}\ge1$.

(ii) An edge from $x$ to $S_{t_i}$ is in $\partial S_{t_i}$ and has rate at least $1/d(x)$. So $x$ has at most $A_{t_i}d(x)$ neighbours in $S_{t_i}$, and in the same way at most $A_{t_{i+1}}d(x)$ neighbours outside $S_{t_{i+1}}$. In $I_i$ it has at most $s_i-1$. So $d(x)\le s_i-1+2\varepsilon d(x)$.

(iii) The edges $u_jw_j$ are different, because the $w_j$ are different and come later than the $u_j$. The edge $u_jw_j$ is in $\partial S_{t_i}$ if and only if $a(j)<i\le j$. $\square$

*Proof of Theorem 1.3.* *Small numbers.* By (ii), $\frac1{d(x)}>\frac{1-2\varepsilon}{s_i}$ for $x\in I_i$. So by (iii) $A_{t_i}\ge(1-2\varepsilon)B_i$ with the $B_i$ of Lemma 4.1, and

```math
\sum_{i=1}^T\frac1{A_{t_i}}\le\frac{\varphi\,n}{1-2\varepsilon}.\tag{5.1}
```

*Other numbers.* Consider the $s_i-1$ numbers $k$ with $t_i<k<t_{i+1}$; they have $A_k\ge\varepsilon$. For the first $\delta$ of them, Lemma 2.1 gives $A_{t_i+m}\ge c_m-\varepsilon\ge(1-\varepsilon)c_m$, so their sum of $1/A_k$ is at most $\frac P{1-\varepsilon}\le2P$. The rest can be cut into fewer than $\frac{s_i}{\delta+1}$ windows. In each window the smallest rate $\mu$ is at least $\varepsilon$, and the sum is at most $f(\mu)$ by (2.2). For $\varepsilon\le\mu\le\frac12$ all maxima in $f$ are $c_m-\mu$, because $c_m\ge1$. So $f$ is convex there, and it is at most the larger one of

```math
f(\varepsilon)\le\frac1\varepsilon+\frac P{1-\varepsilon}\qquad\text{and}\qquad f(\tfrac12)\le2+2P,\tag{5.2}
```

where the second bound uses $c_m-\frac12\ge\frac{c_m}2$. For $\mu\ge\frac12$ we use $\max(\mu,c_m-\mu)\ge\frac{c_m}2$ and get $f(\mu)\le2+2P$ again. All these values are at most $\frac1\varepsilon+2P$. Since $s_i\ge\delta+1$, the sum over the $s_i-1$ numbers is at most

```math
2P+\frac{s_i}{\delta+1}\Bigl(\frac1\varepsilon+2P\Bigr)\le\frac{s_i}{\delta+1}\Bigl(\frac1\varepsilon+4P\Bigr).\tag{5.3}
```

Now add over $i$ and use $P<2H_\delta$. For the last statement take $\varepsilon=\delta^{-1/2}$. $\square$

### 5.2 Minimum degree at least 45

This section proves Theorem 1.4. No other theorem depends on it. The number $\delta$ is used only as a lower bound for the degrees. So we put $\delta=45$, and this covers every larger minimum degree. Let

```math
\varepsilon=\frac{29}{500},\qquad\beta=\frac1{\sqrt5},\qquad\alpha=\frac{(1-\beta)^2}{4\beta}=\varphi-\beta,\qquad\theta=\frac\varphi{1-\varepsilon}.
```

Then $\varepsilon\delta>1$, and

```math
(\beta-\theta\varepsilon)\,\delta\ge\frac1\varepsilon-\theta ,\tag{5.4}
```

because the left side is greater than $18.4$ and the right side is less than $16.6$.

**The large vertices.** Suppose that $T\ge1$, and take $u_j$, $w_j$, $a(j)$ from Lemma 5.1 (iii). For $0\le i\le T$ let $x_i$ be a vertex of the largest degree among $w_i$ (if $i\ge1$) and the $u_j$ with $a(j)=i$. There is such a vertex for $i=0$ too, because $a(1)=0$. Put $D_i=d(x_i)$. Let $p_i$ be the number of neighbours of $x_i$ in $S_{t_i}$, let $q_i$ be the number of its neighbours outside $S_{t_{i+1}}$, and let $\bar p_i=\max(p_i,1)$. Each edge has rate greater than $1/D_i$ if $x_i$ is one of its ends, so $p_i\le D_iA_{t_i}<\varepsilon D_i$, and in the same way $q_i<\varepsilon D_i$; here $A_0=A_n=0$. All other neighbours of $x_i$ are in $I_i$. Hence

```math
h_i:=s_i-1+\bar p_i-(1-\varepsilon)D_i\ge0 .\tag{5.5}
```

**Lemma 5.2.** *With these numbers, $\displaystyle\sum_{j=1}^T\frac1{A_{t_j}}\le\theta\sum_{i=0}^T(s_i-h_i)\le\theta n$.*

*Proof.* We regard $a(j)$ as the parent of $j$, as in Section 4. Let $a$ be a node with children, let $j$ be the $m$-th child of $a$ counted from the last one, and let $r_m$ be the sum of $\frac1{D_a}+\frac1{D_l}$ over $j$ and the $m-1$ later children $l$ of $a$. We give one half of the rate of an edge, namely $\frac1{d(v)}$, to each of its ends $v$. For $j$ and the later children $l$ the edges $u_lw_l$ are in $\partial S_{t_j}$. Their ends $u_l$ get together at least $\frac m{D_a}$, and the ends $w_l$ with $l\ne j$ get at least $\sum_{l\ne j}\frac1{D_l}$. The edges from $S_{t_j}$ to $x_j$, together with the edge $u_jw_j$, are at least $\bar p_j$ edges, and their ends in $I_j$ get at least $\frac1{D_j}$ each. No end of an edge is used twice, because $w_l\in I_l$. So

```math
A_{t_j}\ge r_m+\frac{\bar p_j-1}{D_j}.\tag{5.6}
```

Put $\frac\alpha{r_0}:=\alpha D_a$. We show

```math
\frac1{A_{t_j}}+\theta(\bar p_j-1)+\frac\alpha{r_m}\le\frac\alpha{r_{m-1}}+\beta D_j .\tag{5.7}
```

Let $D=D_j$, $r=r_m$ and $\pi=\bar p_j-1$. By (5.6) and $A_{t_j}<\varepsilon$ we have $0\le\pi\le D(\varepsilon-r)$, and the left side is at most $\frac1{r+\pi/D}+\theta\pi+\frac\alpha r$. This is convex in $\pi$, so we need only the two ends. For $\pi=0$ it is $\frac{1+\alpha}{r_m}$, and (5.7) follows from (4.1) with $X=\frac1{r_{m-1}}$ (or $X=D_a$ if $m=1$) and $Y=D$. For $\pi=D(\varepsilon-r)$ we use $Dr\ge1$ and then (5.4) with $D\ge\delta$, where $\beta-\theta\varepsilon>0$:

```math
\frac1\varepsilon+\theta D(\varepsilon-r)+\frac\alpha r\le\frac1\varepsilon-\theta+\theta\varepsilon D+\frac\alpha r\le\beta D+\frac\alpha{r_m}\le\beta D+\frac\alpha{r_{m-1}} .
```

The sum of (5.7) over the children of $a$ telescopes. Then we add over all nodes $a$ that have children. Every $j\ge1$ is a child of exactly one node, the terms $\alpha D_a$ for the other nodes and $\beta D_0$ are positive, $\alpha+\beta=\varphi$ and $\bar p_0=1$. So

```math
\sum_{j=1}^T\frac1{A_{t_j}}+\theta\sum_{i=0}^T(\bar p_i-1)\le\varphi\sum_{i=0}^TD_i .\tag{5.8}
```

By (5.5), $\varphi D_i=\theta(1-\varepsilon)D_i=\theta(s_i-1+\bar p_i-h_i)$. We insert this and obtain

```math
\sum_{j=1}^T\frac1{A_{t_j}}\le\theta\sum_{i=0}^T(s_i-h_i).\qquad\square\tag{5.9}
```

**Lemma 5.3.** *Let $T\ge1$, $0\le i\le T$, $s=s_i$, $h=h_i$, $0<m<s$ and $k=t_i+m$. Then $s-1-h>0$ and*

```math
A_k\ge\max\bigl(\varepsilon,\min(L_1,L_2)\bigr),\qquad L_1=\frac{(1-\varepsilon)(m+1-h)}{s-h},\qquad L_2=\varepsilon+\frac{(1-2\varepsilon)(s-m-h)}{s-1-h}.\tag{5.10}
```

*Proof.* Write $x,D,p,q,\bar p$ without the index $i$. Since $p<\varepsilon D$ and $1<\varepsilon D$, we have $\bar p<\varepsilon D$. So $s-1-h=(1-\varepsilon)D-\bar p>(1-2\varepsilon)D>0$. The number $k$ is not small, so $A_k\ge\varepsilon$.

Let $x\notin S_k$. At most $s-m-1$ neighbours of $x$ are in $I_i\setminus S_k$, and $q<\varepsilon D$ are outside $S_{t_{i+1}}$. So at least $(1-\varepsilon)D-(s-m-1)=m+\bar p-h$ neighbours are in $S_k$, and

```math
A_k\ge\frac{m+\bar p-h}D=(1-\varepsilon)\frac{m+\bar p-h}{s-1+\bar p-h}.
```

The right side does not decrease in $\bar p$, because $m\le s-1$. For $\bar p=1$ it is $L_1$.

Let $x\in S_k$. At least $D-p-(m-1)$ neighbours of $x$ are outside $S_k$, so

```math
A_k\ge1-\frac{\bar p+m-1}D=1-(1-\varepsilon)\frac{\bar p+m-1}{s-1+\bar p-h}.
```

If $m\ge s-h$, then $L_2\le\varepsilon$. If $m<s-h$, the right side decreases in $\bar p$. By $\bar p<\varepsilon D$ and (5.5), $\bar p<\frac{\varepsilon(s-1-h)}{1-2\varepsilon}$. For this limit the right side is $1-\varepsilon-\frac{(1-2\varepsilon)(m-1)}{s-1-h}=L_2$. $\square$

**The cost of a window.** Consider $\ell\le\delta+1$ consecutive numbers $k$ with $A_k\ge\lambda$. As in (2.2), the sum of $1/A_k$ over them is at most

```math
G_\ell(\lambda)=\max_{\mu\ge\lambda}\Bigl[\frac1\mu+\sum_{c}\frac1{\max(\mu,c-\mu)}\Bigr],
```

where $c$ runs over the $\ell-1$ smallest numbers of the list $c_1,\dots,c_\delta$, because these give the largest terms. The bracket is the largest one of the sums over $\ell-1$ numbers of the list. Between two consecutive points of the form $\frac{c_m}2$ each of these sums is convex in $\mu$, so the bracket is convex there. After the last such point it decreases. So the maximum is attained for $\mu=\lambda$ or for one of the points $\frac{c_m}2\ge\lambda$. All these points are at least $\frac12$. Let $G=G_{\delta+1}$ and $P_\varepsilon=\sum_{m=1}^\delta\frac1{c_m-\varepsilon}$.

*Proof of Theorem 1.4.* *No small numbers.* If $T=0$ and $n\ge2\delta+2$, we take the first $\delta$ and the last $\delta$ of the numbers $1,\dots,n-1$ and cut the others into $N$ windows, where $1\le N\le\frac n{\delta+1}-1$. By Lemma 2.1 the numbers at each end have together at most $P_\varepsilon$. So $F\le2P_\varepsilon+N\,G(\varepsilon)$, and this is at most $n-\frac53$ if

```math
G(\varepsilon)\le\delta+1\qquad\text{and}\qquad2P_\varepsilon+G(\varepsilon)+\frac53\le2(\delta+1).\tag{5.11}
```

For $T=0$ and $n\le2\delta+1$ see (5.12).

*The conditions for $T\ge1$.* Let $R_i$ be the sum of $1/A_k$ over $t_i<k<t_{i+1}$. By (5.9) it is enough to show $\theta(s_i-h_i)+R_i\le s_i-\frac53$ for all $i$, because then $F\le n-\frac53(T+1)$. We omit the index $i$. By Lemma 2.1, a number $k$ with distance $m\le\delta$ from $t_i$ or from $t_{i+1}$ has $A_k\ge c_m-\varepsilon$.

*Short intervals.* If $\delta+1\le s\le2\delta+1$, every $k$ has distance at most $\delta$ from one of the ends. So it is enough that

```math
\theta s+\sum_{m=1}^{s-1}\min\Bigl(\frac1{c_m-\varepsilon},\frac1{c_{s-m}-\varepsilon}\Bigr)+\frac53\le s\qquad(\delta+1\le s\le2\delta+1),\tag{5.12}
```

where a term with an index greater than $\delta$ is omitted. This also gives the case $T=0$, $n=s\le2\delta+1$.

*Long intervals.* Let $s\ge2\delta+2$. We take $\delta$ numbers at each end. The numbers $t_i+m$ with $\delta+1\le m\le s-1-\delta$ are cut from the left into windows of $\delta+1$ numbers, where the last one can be shorter. There are $N=\lfloor\frac s{\delta+1}\rfloor-1$ windows. In a window $m_1\le m\le m_2$ we have $A_k\ge\lambda$, where $\lambda=\max(\varepsilon,\min(L_1,L_2))$ with $L_1$ for $m=m_1$ and $L_2$ for $m=m_2$, because $L_1$ increases and $L_2$ decreases in $m$. So it is enough that

```math
\theta(s-h)+2P_\varepsilon+\sum_{\text{windows}}G_\ell(\lambda)+\frac53\le s .\tag{5.13}
```

Both $L_1$ and $L_2$ decrease in $h$. So for all $h$ with $h_0\le h<h_0+1$ we may use $h_0+1$ in $L_1$ and $L_2$, and $h_0$ in $\theta(s-h)$. When (5.13) holds for some $h_0$ with $\lambda=\varepsilon$ in all windows, it holds for all $h\ge h_0$. So for each $s$ there are finitely many conditions.

*Very long intervals.* Let $\varepsilon=\lambda_0<\lambda_1<\dots<\lambda_K=\frac12$ be the multiples of $\frac1{1000}$ in this range, and let $u_j=\frac{\lambda_j}{1-\varepsilon}$, $v_j=\frac{\lambda_j-\varepsilon}{1-2\varepsilon}$ and $\Delta_j=G(\lambda_{j-1})-G(\lambda_j)\ge0$. If $L_1<\lambda_j$ for the first number $m_1$ of a window, then $m_1<h+u_j(s-h)$; these $m_1$ are positive multiples of $\delta+1$, so there are at most $\frac{h+u_j(s-h)}{\delta+1}$ such windows. If $L_2<\lambda_j$ for the last number $m_2$, then $s-m_2<h+v_j(s-1-h)$. The numbers $s-m_2$ are at least $\delta+1$, and those of all windows except the last one differ by multiples of $\delta+1$; so there are at most $\frac{h+v_j(s-1-h)}{\delta+1}+1$ such windows. In all there are at most $\frac s{\delta+1}-1$ windows. Hence

```math
R\le2P_\varepsilon+\Bigl(\frac s{\delta+1}-1\Bigr)G(\lambda_K)+\sum_{j=1}^K\Delta_j\Bigl(\frac{(u_j+v_j)s+(2-u_j-v_j)h-v_j}{\delta+1}+1\Bigr)=:C_0+C_ss+C_hh .
```

If

```math
C_h\le\theta,\qquad C_s<1-\theta,\tag{5.14}
```

then (5.13), with this bound for $R$, holds for all $h\ge0$ and all $s\ge s_0$ as soon as

```math
C_0+\frac53\le(1-\theta-C_s)\,s_0 .\tag{5.15}
```

*The computation.* The program `min_degree.py` verifies (5.4), (5.11), (5.12) and (5.14) for $\delta=45$. It finds that $s_0=6207$ satisfies (5.15), and it verifies (5.13) for all $s$ with $92\le s\le6207$. It uses integers and fractions only. Costs are rounded up, lower bounds for $A_k$ and the right sides are rounded down, and $\varphi$ and $\beta$ are replaced by $\frac{6181}{10000}>\varphi$ and $\frac{4472}{10000}<\beta$. The larger $\varphi$ is allowed in $\theta(s-h)$ because $s-h>0$. The smallest differences between the two sides are $5.34\dots$ in (5.12) and $6.19\dots$ in (5.13). $\square$

*Remark.* The inequality in Theorem 1.4 is strict. For $T\ge1$ this follows from $F\le n-\frac53(T+1)$. For $T=0$ the program finds $2P_\varepsilon+G(\varepsilon)+\frac53<46$ in place of $92$, and for $n\le91$ condition (5.12) has the additional term $\theta s$.

**The number 45.** For $\delta=44$ and $\varepsilon=\frac{29}{500}$ or $\varepsilon=\frac3{50}$ the second condition in (5.14) fails. This is a limit of these conditions for these $\varepsilon$. It says nothing against the conjecture for smaller minimum degree, and we do not claim that $45$ is the best number that this method can give.

## 6. Chains of regular graphs

Let $d\ge3$ be odd. A *block* is $K_{d+1}$ without one edge $ae$. An *end block* is the complement, on $d+2$ vertices, of a path $xzy$ and a matching of the other $d-1$ vertices. So $z$ has degree $d-1$, and all other vertices of the end block have degree $d$. Take an end block, then $q$ blocks, then an end block, in a row, and join neighbours by bridges: from $z$ of the first end block to $a$ of the first block, from $e$ of each block to $a$ of the next one, and from $e$ of the last block to $z$ of the last end block. The graph is connected and $d$-regular, with $n=q(d+1)+2(d+2)$ vertices.

*Proof of the last statement of Theorem 1.2.* Take the order that fills the end blocks and the blocks one after the other. In a block, $a$ is the first and $e$ the last vertex. In the first end block $z$ is the last vertex, and in the last end block $z$ is the first one, followed by a neighbour other than $x$ and $y$; the end blocks can be filled in this way. When $m$ vertices of a block are informed, $1\le m\le d$, there are $m(d+1-m)-1$ boundary edges: the missing edge $ae$ would be one, and the bridge at $e$ is not yet one. When the block is full, there is one boundary edge. So the part of a block in $F$ is $\frac d2f_d(1)$, and $F/n\to\frac{d\,f_d(1)}{2(d+1)}$ for $q\to\infty$. For $2\le d\le60$ the program `bounds.py` finds $w_d=f_d(1)$. $\square$

*Proof of Theorem 1.5.* Start at a vertex of the first end block. The rumour has to cross the $q+1$ bridges one after the other. When it arrives at the near end of a bridge, the far end does not know it yet, and the bridge transmits at rate $\frac2d$. So the mean waiting time at each bridge is $\frac d2$, and $a(G,v)\ge(q+1)\frac d2$. $\square$

## 7. Programs and tests

`bounds.py` is part of the proofs. It uses integers and fractions only. It computes the table after Theorem 1.1 and the values $w_d=f_d(1)$ for $d\le60$.

The control multiplies every $w_\delta$ by $\frac{21}{20}$; then the bound for $\delta=2$ fails, as it should.

For Theorem 1.4, `min_degree.py` verifies the conditions listed at the end of Section 5.2. For $s_0=6207$ this needs 564,341,851 evaluations of window costs and about 90 seconds. There are three controls: $\frac{63}{100}$ in place of $\frac{6181}{10000}$, and $\delta=44$ with $\varepsilon=\frac{29}{500}$ and with $\varepsilon=\frac3{50}$. In all three the second condition in (5.14) fails, as it should. No control tests the part of the program for (5.13); that part was repeated by the reviewer with a separate program.

`check_steps.py` tests the steps of the proofs on graphs. It is not part of the proofs. There was no failure. All orders that were used are checked to be admissible.

| Statement | Range | Changed statement (control) and number of failures |
|---|---|---|
| Theorem 1.1 | 4,423 orders: the 17 graphs with 3 to 7 vertices that satisfy (1.1), with all admissible orders for $n\le6$ and random ones for $n=7$, and the graphs of Section 6 with $d=3,5,7,9$ and $q=12$ | $\frac n2$ in place of $n-\frac53$: 4 |
| Lemma 2.1 for $b_k$, with $\delta$ in place of $d(v)$ | 92,473 pairs in these orders | right side increased by $1$: 24,575 |
| (3.1) | 5,112 windows | $0.9\,w_\delta$: 361 |
| Lemma 5.1 (i) | 450 cases: 150 random trees of cliques, some with additional edges, $\varepsilon=\frac12,\frac14,\frac18$ | $\delta+3$: 200 |
| Lemma 5.1 (ii), with $1-A_{t_i}-A_{t_{i+1}}$ in place of $1-2\varepsilon$ | 42,684 vertices | inverted factor: 22,319 |
| Lemma 5.1 (iii); (5.1) | 945; 450 | none, so these are weak tests |
| Lemma 4.1 | 20,000 random trees, and 3 rows with leaves as in Section 4 | $\frac12$ in place of $\varphi$: 2 of the 3 rows |
| (4.2) for $m=c$ and $s=1$, floating point | 20,000 random cases | $\alpha=0.13$: 667 |

`check_min_degree.py` tests the steps of Section 5.2 on 250 random trees of cliques with one admissible order each, minimum degree at least 15, and $\varepsilon=\frac15,\frac14$, for which (5.4) holds. In 463 cases there were small numbers. It is not part of the proofs. There was no failure.

| Statement | Range | Changed statement (control) and number of failures |
|---|---|---|
| (5.5) | 1,526 intervals | $\varepsilon=0$: 105 |
| (5.7), floating point | 198,785 random cases | $\beta-0.05$: 5,237 |
| (5.8); (5.9) | 463; 463 | $\frac n4$ in place of the right side of (5.9): 122 |
| (5.10), and the bounds by neighbours of $x$ in its proof | 52,966 numbers $k$ | bounds by neighbours, right side increased by $0.03$: 2,730 |
| Cost $G_\ell(\lambda)$ of a window | 1,526 windows | half of the cost: 1,298 |

No graph of minimum degree $45$ was tested by our programs. Theorem 1.4 rests on the proof and on `min_degree.py`.

**The corrected test.** In the version that ANS-590 reviewed, the last end block of the four chains was filled in an order in which its second vertex had no earlier neighbour. So these four orders were not admissible. The new program uses an admissible order and keeps the old one as a control, which is detected in all four cases. The theorem was not affected: its proof does not use that the order is admissible.

**Computations of the reviewer.** Report ANS-590 computed the table for $2\le\delta\le60$ again with its own exact program. It also tested the statements of Sections 2 to 4 and 5.1 on 1,808 admissible orders, Lemma 4.1 on 5,913 trees, and the blocks of Section 6 for all odd $d$ from 3 to 59. Report ANS-593 verified the conditions of Section 5.2 with its own exact program, not only for $\delta=45$ but for each $\delta$ from 45 to 90, and found the same $s_0=6207$ for $\delta=45$. It also tested the steps of Section 5.2 on 100 admissible orders, 50 of them on graphs of minimum degree at least 45. Report ANS-597 ran the programs of this paper again, with the same outputs. It also verified the conditions of Section 5.2 for $\delta=45$ with another exact program of its own, including (5.13) for all $s$ from 92 to 6207, and found the same failures in the three controls.

## 8. Earlier work and open questions

Acan, Collevecchio, Mehrabian and Wormald [ACMW] proved $a(G,v)<4n$ for all connected graphs, and asked for the best constant (their Open problem 3). The value $n-\frac53$ for the path is also from [ACMW]. In [P] we proved $a(G,v)<1.586\,n$ for all connected graphs, and the conjecture for trees and for maximum degree at most four. Report ANS-590 names three further papers, [AMP], [MP] and [PS], and says that their conclusions are different from the bounds proved here. We have not read these three papers.

On 2026-12-24 we made two web searches for bounds of this kind for regular graphs or in terms of the minimum degree. We did not find any. The reviewer's searches, recorded in ANS-590, name no such bound either. These searches were not exhaustive, and we do not claim novelty.

**What remains open.**

- The conjecture is open for graphs that are not trees, have maximum degree at least five, minimum degree at most $44$, and degrees outside the ranges of Theorem 1.1.
- The right constant for $\delta\to\infty$ is not known. For the expected time it is between $\frac12$ and $\varphi$, and this is also all that we have proved for the sum $F$.
- *Numerical and heuristic.* A floating-point search (`explore.py`) found rows of nodes as in Section 4, with six leaves at every node, for which $\sum_i1/B_i$ is about $0.533044\sum_js_j$. This suggests that there are graphs of large minimum degree and orders with $F$ about $0.533\,n$: trees of cliques in place of the nodes. We have not proved this. The same search suggests that an estimate for each parent alone, as in (4.2), cannot give a constant below about $0.594$.

## 9. Provenance

- Claude: the theorems, the proofs, the programs and this text, except as stated next.
- Codex, report [ANS-590](../../reviews/ANS-590-codex-pp6.md): the review of the first working note. It found all theorems proved and `bounds.py` (then `constants_w.py`) correct, found the error in the orders of the test, and asked for the exact range $3\le d\le59$ in Theorem 1.2 and for a clear separation of the numerical statements in Section 8. The proof of $w_d\le\frac{2(d+1)}d$ for all $d\ge2$ without a table is from the report.
- Codex, report [ANS-593](../../reviews/ANS-593-codex-pp7.md): the review of the second working note, with the proof of Section 5.2. It found the theorem proved and `min_degree.py` (then `constants_b.py`) correct. The observation that the check for $\delta=45$ covers every larger minimum degree is from the report, and so are several details in Section 5.2: that the denominators in Lemma 5.3 are positive, the count of the windows, and why the rational bounds may be inserted.
- Codex, reports [ANS-596](../../reviews/ANS-596-codex-057-confirm.md) and [ANS-597](../../reviews/ANS-597-codex-057-45-confirm.md): the reviews of the English text, first in the form with $86$ and then in the present form. They found the text and the programs correct and asked for no change.

## References

- [ACMW] H. Acan, A. Collevecchio, A. Mehrabian, N. Wormald, On the push&pull protocol for rumour spreading, arXiv:1411.0948.
- [AMP] O. Angel, A. Mehrabian, Y. Peres, The string of diamonds is nearly tight for rumour spreading, arXiv:1704.00874.
- [MP] B. Mans, A. Pourmiri, Asynchronous rumor spreading in dynamic graphs, *25th International Conference on Principles of Distributed Systems (OPODIS 2021)*, LIPIcs, article 31, doi:10.4230/LIPIcs.OPODIS.2021.31.
- [P] AMR-2026-049, *The slowest graph for asynchronous push&pull rumour spreading: trees, maximum degree four, and a linear bound for all graphs*, 2026, [papers/push-pull-slowest-graph](../push-pull-slowest-graph/paper.md).
- [PS] K. Panagiotou, L. Speidel, Asynchronous rumor spreading on random graphs, arXiv:1608.01766.
