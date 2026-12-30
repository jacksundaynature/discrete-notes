# The slowest graph for asynchronous push&pull rumour spreading: trees, maximum degree four, and a linear bound for all graphs

2026-12-30 (version 2)

> **Status.** AMR-2026-049. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed working notes with the proofs of all four theorems and found them proved: Theorems 1.1, 1.3 and 1.4 in [ANS-565](../../reviews/ANS-565-codex-pushpull.md), Theorem 1.2 in [ANS-574](../../reviews/ANS-574-codex-pushpull-deg4.md), where the certificate was also checked with an independent program. A confirmation review, [ANS-578](../../reviews/ANS-578-codex-049-confirm.md), found the statements, the proofs and Section 6 of this English text correct. It also found the rewritten programs correct, but could not run the script `run_all.sh`. After that report the script and the exit statuses of the programs were changed, one notation in Section 6 was clarified, and this note, parts of Section 7, Section 9 and the README were updated. These changes have not been reviewed. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 8).
>
> **Lean 4 (version 2).** Lean checks the admissible-order bound and equality case of Theorem 1.1. On a tree with n ≥ 3 vertices the sum of reciprocal transmission rates is at most n − 5/3. Equality forces a path listed from one end. The paper obtains the expected-time bound by averaging these sums in (1.1). The probabilistic reduction and Theorems 1.2–1.4 are outside this file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

## Abstract

In the asynchronous push&pull protocol every vertex of a connected graph calls a uniformly random neighbour at rate one, and a rumour known to one of the two is then known to both. Acan, Collevecchio, Mehrabian and Wormald proved that the expected time until all $`n`$ vertices know the rumour is less than $`4n`$, and asked for the best constant. For the path with $`n\ge3`$ vertices, started at an end, the expected time is $`n-5/3`$. We conjecture that this is the maximum for $`n\ge3`$. We prove this for all trees and for all connected graphs of maximum degree at most four, in a stronger form that holds for every order in which the vertices can learn the rumour, and with the path as the only case of equality. The proof for maximum degree four uses a certificate of rational numbers and a finite exact check. For all connected graphs we prove the bound $`(3-\sqrt2)(n-1)<1.586\,n`$. For the protocol with pull only we prove the sharp bound $`2n-3`$.

## 1. The model and the results

Let $`G`$ be a finite connected simple graph with $`n\ge2`$ vertices, and let $`d(x)`$ be the degree of $`x`$. Every vertex has an independent Poisson clock of rate one. When the clock of $`x`$ rings, $`x`$ calls a uniformly random neighbour $`y`$. In the *push&pull* protocol, if one of $`x,y`$ knows the rumour, then afterwards both know it. In the *pull* protocol only the caller $`x`$ can learn. At time $`0`$ only $`v_1`$ knows the rumour. Let $`a(G,v_1)`$ be the expected time until all vertices know it under push&pull, and $`a^{\rm pull}(G,v_1)`$ the same for pull. The *average spread time* of [ACMW] is $`\max_{v}a(G,v)`$. The average is over the randomness of the protocol, not over the start.

Let $`S`$ be the set of informed vertices, $`\varnothing\ne S\ne V`$. A *boundary edge* is an edge $`uv`$ with $`u\in S`$, $`v\notin S`$. It transmits the rumour at rate $`1/d(u)+1/d(v)`$. So the next vertex learns the rumour at rate

```math
A(S)=\sum_{\substack{uv\in E\\ u\in S,\ v\notin S}}\Bigl(\frac1{d(u)}+\frac1{d(v)}\Bigr).
```

Call an order $`v_1,\dots,v_n`$ of the vertices *admissible* if every $`v_k`$ with $`k\ge2`$ has an earlier neighbour, and put $`S_k=\lbrace v_1,\dots,v_k\rbrace`$. Given the current set $`S`$, the waiting time for the next vertex has mean $`1/A(S)`$. Hence

```math
a(G,v_1)=\mathbb E\sum_{k=1}^{n-1}\frac1{A(S_k)},\qquad\text{(1.1)}
```

where the expectation is over the random order in which the vertices learn the rumour. This is an identity for the mean, not for the random time itself.

For the path $`P_n`$, $`n\ge3`$, started at an end, the two end edges have rate $`3/2`$ and the other $`n-3`$ edges have rate $`1`$. So $`a=n-5/3`$ [ACMW, Section 2.3].

**Conjecture.** *Let $`G`$ be connected with $`n\ge3`$ vertices. For every admissible order,*

```math
\sum_{k=1}^{n-1}\frac1{A(S_k)}\le n-\frac53,\qquad\text{(1.2)}
```

*with equality only for a path listed from one end. In particular $`a(G,v)\le n-5/3`$ for every $`v`$.*

**Theorem 1.1.** *The conjecture holds for all trees.*

**Theorem 1.2.** *The conjecture holds for all connected graphs of maximum degree at most four.*

**Theorem 1.3.** *For every connected graph with $`n\ge2`$ vertices and every vertex $`v`$,*

```math
a(G,v)\le(3-\sqrt2)(n-1)-\frac{d(v)}2<1.586\,n .
```

**Theorem 1.4.** *For every connected graph with $`n\ge2`$ vertices and every vertex $`v`$, $`a^{\rm pull}(G,v)\le2(n-1)-d(v)\le2n-3`$. For $`n\ge3`$ the value $`2n-3`$ is attained exactly by the path $`x_1\dots x_n`$ started at $`x_1`$ and, if $`n\ge4`$, by this path with the additional edge $`x_{n-2}x_n`$, started at $`x_1`$.*

Theorems 1.1 and 1.2 also give the case of equality for the mean: every admissible order has positive probability, so $`a(G,v)=n-5/3`$ only for a path started at an end.

For comparison, [ACMW] proves $`\max_va(G,v)<4n`$. The proof uses pull only.

Sections 2 to 6 contain the proofs. Section 7 describes the programs and the tests. Section 8 is about earlier work and open questions.

## 2. Two remarks used below

**Potentials for a fixed order.** Fix an admissible order. If $`\Phi_1,\dots,\Phi_n`$ are numbers with $`\Phi_n=0`$ and $`\Phi_k-\Phi_{k+1}\ge1/A(S_k)`$ for all $`k<n`$, then $`\sum_k1/A(S_k)\le\Phi_1`$.

**Potentials for the mean.** Let $`\Phi`$ be a function of the informed set with $`\Phi(V)=0`$. Let $`r_v(S)`$ be the rate at which $`v\notin S`$ learns the rumour and $`A(S)=\sum_vr_v(S)`$. Put

```math
D(S)=\sum_{v\notin S}r_v(S)\bigl(\Phi(S)-\Phi(S\cup\{v\})\bigr).
```

Given $`S`$, the mean decrease of $`\Phi`$ at the next step is $`D(S)/A(S)`$. Summing over the steps gives

```math
\mathbb E\,(\text{completion time})=\Phi(\{v_1\})+\mathbb E\sum_{S}\frac{1-D(S)}{A(S)},\qquad\text{(2.1)}
```

where the sum is over the sets $`S\ne V`$ that occur.

## 3. Trees: proof of Theorem 1.1

Root the tree at $`v_1`$. Let $`u`$ be a vertex of degree $`d`$ with $`c\ge1`$ children $`x_1,\dots,x_c`$, listed in the order in which they are informed, and let $`D_j=d(x_j)`$. Just before $`x_m`$ is informed, the edges from $`u`$ to $`x_m,\dots,x_c`$ are boundary edges. So the term $`1/A`$ of this step is at most $`1/\sum_{j\ge m}(1/d+1/D_j)`$. We sum over the children of $`u`$. The sum of $`1/D_j`$ over a set of $`m`$ children is smallest for the $`m`$ largest degrees. Hence, with the degrees renamed so that $`D_1\ge\dots\ge D_c`$, the children of $`u`$ together cost at most

```math
S(d;D)=\sum_{m=1}^{c}\frac1{\frac md+\sum_{i\le m}\frac1{D_i}} .
```

**Lemma 3.1.** *Let $`c\ge1`$, $`d=c+1`$, and let $`D_1\ge\dots\ge D_c\ge1`$ be integers. Then $`S(d;D)\le\frac13\sum_i(D_i+1)`$. Equality holds only for $`c=1`$, $`D_1\in\lbrace1,2\rbrace`$, and for $`c=2`$, $`D=(3,1)`$.*

**Proof of Theorem 1.1 from the lemma.** A vertex $`u\ne v_1`$ with $`c\ge1`$ children has $`d=c+1`$. By the lemma its children cost at most $`\frac13\sum(D_i+1)`$. For the root $`d=c`$, and we claim that its children cost at most

```math
\frac13\sum_i(D_i+1)+\frac{c-2}3 .\qquad\text{(3.1)}
```

If $`c\ge2`$, then $`1/c>1/(c+1)`$, so $`S(c;D)<S(c+1;D)\le\frac13\sum(D_i+1)`$. If $`c=1`$, then $`D_1\ge2`$ because $`n\ge3`$, and $`S=D_1/(D_1+1)\le D_1/3`$, with equality only for $`D_1=2`$; and $`D_1/3`$ is (3.1). Every vertex except $`v_1`$ is a child once. With $`c=d(v_1)`$,

```math
\sum_{k=1}^{n-1}\frac1{A(S_k)}\le\frac13\sum_{x\ne v_1}(d(x)+1)+\frac{c-2}3=\frac{2(n-1)-c+n-1}3+\frac{c-2}3=n-\frac53 .
```

Suppose equality holds. Then the root has one child, and this child has degree $`2`$. A vertex of degree $`2`$ other than the root has $`c=1`$, so its child has degree $`1`$ or $`2`$. Therefore no vertex of degree at least $`3`$ occurs, and the tree is a path listed from an end. $`\square`$

**Proof of Lemma 3.1, $`c=1`$.** The claim $`2D/(D+2)\le(D+1)/3`$ is $`(D-1)(D-2)\ge0`$.

**$`c=2`$.** Let $`a\ge b\ge1`$ be the degrees and $`q=\frac23+\frac1a`$. Then $`S=\frac{3a}{a+3}+\frac1{q+1/b}`$. For $`b\ge2`$,

```math
\frac1{q+1/b}-\frac1{q+1}=\frac{b-1}{(bq+1)(q+1)}<\frac{b-1}3,
```

because $`(bq+1)(q+1)\ge\frac73\cdot\frac53>3`$. So it is enough to take $`b=1`$, and equality is possible only there. For $`b=1`$,

```math
\frac{a+3}3-\frac{3a}{a+3}-\frac{3a}{5a+3}=\frac{(a-3)(5a^2-6a-9)}{3(a+3)(5a+3)} .
```

The numerator is $`20,1,0`$ for $`a=1,2,3`$ and positive for $`a\ge4`$. (For real $`a`$ slightly below $`3`$ it is negative, so the lemma uses that the degrees are integers.)

**$`c=3`$.** Each term of $`S`$ has the form $`1/(\alpha+\sum_iD_i^{-1})`$ with $`\alpha>0`$ and is concave in $`D`$ on $`D_i>0`$, by the Cauchy–Schwarz inequality. So $`S`$ is at most its tangent plane at $`p=(\frac72,\frac{13}{10},1)`$. The slopes of this plane are less than $`0.329,\ 0.320,\ 0.128`$, hence less than $`\frac13`$, and its value at $`(1,1,1)`$ is less than $`1.95`$. Since $`D_i\ge1`$, we get $`S<2+\frac13\sum(D_i-1)=\frac13\sum(D_i+1)`$.

**$`c\ge4`$.** For $`x_j>0`$ and weights $`\lambda_j\ge0`$ with sum $`1`$ we have $`1/\sum x_j\le\sum\lambda_j^2/x_j`$. Put

```math
e_i=\frac{9i^2-9i+11}{10},\qquad s_m=m+\sum_{i\le m}e_i=\frac{3m(m^2+6)}{10}.
```

In the $`m`$-th term of $`S`$ give the weight $`1/s_m`$ to each of the $`m`$ summands $`1/d`$ and the weight $`e_i/s_m`$ to $`1/D_i`$. This gives

```math
S\le(c+1)\sum_{m\le c}\frac m{s_m^2}+\sum_{i\le c}k_iD_i,\qquad k_i=e_i^2\sum_{m=i}^{c}\frac1{s_m^2}.
```

*(a) $`k_i<\frac13`$ for all $`i`$ and $`c`$.* For $`i\le8`$ this is an exact computation, in which the sum over $`m\le60`$ is computed and the rest is at most $`\frac{100}{9}\cdot\frac1{5\cdot60^5}`$. For $`i\ge9`$ we use $`9i^2-9i+11\le9i^2`$, $`s_m\ge\frac3{10}m^3`$ and $`\sum_{m\ge i}m^{-6}\le i^{-6}+\frac15i^{-5}`$, and get $`k_i\le9(i^{-2}+\frac15i^{-1})\le\frac{14}{45}`$.

By (a) and $`D_i\ge1`$ we have $`\frac13\sum D_i-\sum k_iD_i\ge\frac c3-\sum k_i`$. Put $`t_m=s_m^{-2}\sum_{i\le m}e_i^2`$. Then $`\sum_{i\le c}k_i=\sum_{m\le c}t_m`$, and it is enough that

```math
g(c)=\frac{2c}3-(c+1)\sum_{m\le c}\frac m{s_m^2}-\sum_{m\le c}t_m>0\qquad(c\ge4).
```

*(b)* $`g(4)=\frac{7739341}{192099600}>0`$.

*(c)* For $`m\ge5`$,

```math
g(m)-g(m-1)=\frac23-\sum_{j\le m}\frac j{s_j^2}-\frac{m^2}{s_m^2}-t_m>0 .
```

For $`m=5,\dots,8`$ this is an exact computation. For $`m\ge9`$, $`t_m\le9\bigl(\frac1{5m}+\frac1{2m^2}+\frac1{3m^3}\bigr)+\frac{40}{9m^6}`$. This bound and $`m^2/s_m^2`$ decrease in $`m`$, and with the bound for $`m=9`$ and an upper bound for $`\sum_{j\ge1}j/s_j^2`$ the difference is greater than $`0.096`$. $`\square`$

The exact computations in this proof are done by `lemma_exact.py`.

## 4. Pull only: proof of Theorem 1.4

Let $`B`$ be the set of vertices outside $`S`$ with a neighbour in $`S`$, and $`R`$ the set of the other vertices outside $`S`$. For $`v\in B`$ let $`i(v)\ge1`$, $`b(v)`$, $`N(v)`$ be the numbers of its neighbours in $`S`$, $`B`$, $`R`$. Under pull, $`v`$ learns the rumour at rate $`r_v=i(v)/d(v)`$.

Let $`\Phi(S)=|B|+2|R|`$ and $`k=|B|`$. When $`v`$ is informed, it leaves $`B`$, and its $`N(v)`$ neighbours in $`R`$ move to $`B`$. So $`\Phi`$ decreases by $`1+N(v)`$. Since $`b(v)\le k-1`$ and $`i/(i+x)\ge1/(1+x)`$ for $`i\ge1`$, $`x\ge0`$,

```math
r_v\,(1+N(v))\ge\frac{1+N(v)}{1+b(v)+N(v)}\ge\frac{1+N(v)}{k+N(v)}\ge\frac1k .
```

Summing over $`v\in B`$ gives $`D(S)\ge1`$. By (2.1) the mean completion time is at most $`\Phi(\lbrace v_1\rbrace)=d(v_1)+2(n-1-d(v_1))=2(n-1)-d(v_1)`$.

**Equality.** If the value is $`2n-3`$, then $`d(v_1)=1`$ and $`D(S)=1`$ for every set $`S`$ that can occur. So for every $`v\in B`$: $`b(v)=k-1`$; $`i(v)=1`$ or $`b(v)+N(v)=0`$; and $`k=1`$ or $`N(v)=0`$. Suppose $`k\ge2`$. Then $`R=\varnothing`$ because $`G`$ is connected, $`B`$ is a clique, and $`i(v)=1`$ for all $`v\in B`$. After one more step the other $`k-1`$ vertices of $`B`$ have two informed neighbours, so the condition $`i=1`$ or $`b+N=0`$ forces $`k=2`$. Before such a state, $`B`$ is a single vertex, and the next set $`B`$ consists of its $`N(v)`$ neighbours in $`R`$. So $`N(v)=1`$ in every step, except that $`N(v)=2`$ is possible when the two new vertices are the last ones and are adjacent. These are the two graphs of the theorem. Both attain $`2n-3`$; for the second one the mean waiting times are $`n-4`$ times $`2`$, then $`3,1,1`$. $`\square`$

Push only increases the rates $`r_v`$, and $`\Phi`$ decreases at every step. So the same argument gives $`a(G,v)\le2(n-1)-d(v)`$ for push&pull. Theorem 1.3 improves this.

## 5. All graphs: proof of Theorem 1.3

We keep $`B,R,k,i(v),b(v),N(v)`$ from Section 4. Now $`r_v=\frac{i(v)}{d(v)}+\sum_{u\in S,\,u\sim v}\frac1{d(u)}`$. Let

```math
\Phi(S)=|B|+\tfrac32|R| .
```

When $`v`$ is informed, $`\Phi`$ decreases by $`1+\frac12N(v)`$. Let $`L(S)=(1-D(S))/A(S)`$ be the *loss* at $`S`$. By (2.1),

```math
a(G,v_1)=\Phi(\{v_1\})+\mathbb E\sum_SL(S),\qquad\Phi(\{v_1\})=\tfrac32(n-1)-\tfrac12d(v_1).\qquad\text{(5.1)}
```

Put $`\kappa=\frac32-\sqrt2`$. We show that the positive losses along every admissible order have sum at most $`\kappa(n-1)`$. This proves the theorem.

**States with $`k\ge2`$.** The pull part of the rates alone gives $`D(S)\ge\sum_{v\in B}\frac{1+N(v)/2}{k+N(v)}\ge1`$, since each term is at least $`1/k`$. So $`L(S)\le0`$.

**States with $`k=1`$.** Let $`B=\lbrace v\rbrace`$, $`i=i(v)`$, $`N=N(v)`$. All boundary edges go to $`v`$, so $`L(S)=\frac1{A(S)}-1-\frac N2`$. If $`i\ge2`$, then $`A(S)\ge\frac i{i+N}`$ and $`L(S)\le\frac Ni-\frac N2\le0`$. If $`i=1`$, let $`u`$ be the neighbour of $`v`$ in $`S`$, $`\delta=d(u)`$ and $`M=N+1=d(v)`$. Then

```math
L(S)=\frac{M\delta}{M+\delta}-\frac M2-\frac12\le\kappa\delta-\frac12,\qquad\text{(5.2)}
```

because $`\kappa\delta-\bigl(\frac{M\delta}{M+\delta}-\frac M2\bigr)=\frac{(M-(\sqrt2-1)\delta)^2}{2(M+\delta)}\ge0`$.

**Charging the losses.** Fix an admissible order. Let $`S_1\subsetneq S_2\subsetneq\cdots`$ now denote those informed sets of the order for which $`B`$ is a single vertex, and let $`v_j`$ be this vertex for $`S_j`$. Put $`S_0=\varnothing`$, $`D_j=S_j\setminus S_{j-1}`$ and $`m_j=|D_j|`$. The blocks $`D_j`$ are disjoint, and $`\sum m_j\le n-1`$. For $`j\ge2`$ the only vertex outside $`S_{j-1}`$ with a neighbour in $`S_{j-1}`$ is $`v_{j-1}`$, and $`v_{j-1}\in S_j`$, since it is the next vertex to be informed. Let $`L(S_j)>0`$. Then $`v_j`$ has exactly one neighbour $`u`$ in $`S_j`$; let $`\delta=d(u)`$.

1. *$`j=1`$ or $`u\ne v_{j-1}`$.* Then $`u\in D_j`$ and $`u`$ has no neighbour in $`S_{j-1}`$. All neighbours of $`u`$ are in $`(D_j\setminus\lbrace u\rbrace)\cup\lbrace v_j\rbrace`$. So $`\delta\le m_j`$ and $`L(S_j)\le\kappa m_j`$. We charge the loss to $`D_j`$.
2. *$`u=v_{j-1}`$ and $`i(v_{j-1})=1`$.* Here $`i(v_{j-1})`$ is counted at the state $`S_{j-1}`$. The neighbours of $`u`$ are one vertex of $`S_{j-1}`$ and vertices of $`(D_j\setminus\lbrace u\rbrace)\cup\lbrace v_j\rbrace`$. So $`\delta\le1+m_j`$ and $`L(S_j)\le\kappa m_j+\kappa-\frac12<\kappa m_j`$. We charge the loss to $`D_j`$.
3. *$`u=v_{j-1}`$ and $`i(v_{j-1})\ge2`$.* The neighbours of $`v_{j-1}`$ in $`S_{j-1}`$ are not in $`S_{j-2}`$: for $`j\ge3`$ the only vertex outside $`S_{j-2}`$ with a neighbour in it is $`v_{j-2}`$, which lies in $`S_{j-1}`$ and so differs from $`v_{j-1}`$. Hence $`i(v_{j-1})\le m_{j-1}`$, $`\delta\le m_{j-1}+m_j`$ and $`L(S_j)\le\kappa(m_{j-1}+m_j)`$. We charge the loss to $`D_{j-1}`$ and $`D_j`$.

A block $`D_h`$ can be charged by the loss at $`S_h`$ and, in case 3, by the loss at $`S_{h+1}`$. In case 3 we have $`i(v_h)\ge2`$, so $`L(S_h)\le0`$, and $`S_h`$ charges nothing. So every block is charged at most once, and the positive losses have sum at most $`\kappa\sum m_j\le\kappa(n-1)`$. $`\square`$

Case 3 does occur. Take a clique of six vertices, a vertex $`w`$ adjacent to all of them, and edges $`wv`$ and $`vz`$. When exactly the clique is informed, the loss is $`-\frac{25}{26}`$; when $`w`$ is informed too, it is $`\frac1{18}`$.

## 6. Maximum degree four: proof of Theorem 1.2

Let $`G`$ be connected with $`n\ge3`$ vertices and all degrees at most four, and fix an admissible order. We give a potential as in the first remark of Section 2. It has a local part, which depends on the states of vertices and edges, and a global part, which depends on the number of boundary edges and on whether they all leave the same vertex.

**States.** The *state* of a vertex $`x\notin S`$ is $`(\mathrm o,i,d)`$, where $`d=d(x)`$ and $`i`$ is the number of its neighbours in $`S`$. The state of $`x\in S`$ is $`(\mathrm s,o,d)`$, where $`o`$ is the number of its neighbours outside $`S`$.

**Classes.** For $`S\ne V`$ we use two kinds of statements about $`S`$:

* $`\mathrm t(o,e)`$: there are $`o`$ boundary edges, and all of them leave the same vertex $`u\in S`$, which has degree $`e`$;
* $`\mathrm g(b)`$: there are $`b`$ boundary edges.

We attach to every $`S_k`$, $`k<n`$, a class $`c_k`$, which is a true statement about $`S_k`$. We start with $`c_1=\mathrm t(d(v_1),d(v_1))`$. Suppose that $`v=v_{k+1}`$ has degree $`d`$ and $`i`$ neighbours in $`S_k`$, and that $`k+1<n`$. Then $`c_{k+1}`$ is given by these rules:

* (T1) if $`c_k`$ is $`\mathrm t(1,e)`$ or $`\mathrm g(1)`$, then $`c_{k+1}=\mathrm t(d-1,d)`$;
* (T2) if $`c_k=\mathrm t(o,e)`$ with $`o\ge2`$ and $`d=1`$, then $`c_{k+1}=\mathrm t(o-1,e)`$;
* (T3) if $`c_k=\mathrm t(o,e)`$ with $`o\ge2`$ and $`d\ge2`$, then $`c_{k+1}=\mathrm g(o+d-2)`$;
* (T4) if $`c_k=\mathrm g(b)`$ with $`b\ge2`$, then $`c_{k+1}=\mathrm g(b+d-2i)`$.

These are true statements. When $`v`$ is informed, $`i`$ boundary edges disappear and $`d-i`$ new ones, which leave $`v`$, appear. This gives (T4). In (T1) the only boundary edge ends at $`v`$, so $`i=1`$ and all boundary edges of $`S_{k+1}`$ leave $`v`$. In (T2) and (T3) all informed neighbours of $`v`$ are equal to $`u`$, so $`i=1`$. A class $`\mathrm g(b)`$ does not say that the boundary edges leave different vertices, so it stays true when they happen to leave the same one, and no further rule is needed.

**Potential.** For numbers $`f(\cdot)`$ on states, symmetric numbers $`g(\cdot,\cdot)`$ on pairs of states and numbers $`\chi(\cdot)`$ on classes, with $`f(\mathrm s,0,d)=0`$ and $`\chi(\mathrm g(b))=\chi(\mathrm g(4))`$ for $`b\ge4`$, let

```math
\Phi_k=\sum_{x\in V}f(\text{state of }x)+\sum_{\substack{xy\in E\\ \{x,y\}\not\subseteq S_k}}g(\text{state of }x,\text{state of }y)+\chi(c_k)\quad(k<{}n),\qquad\Phi_n=0,\qquad\text{(6.1)}
```

where the states are those for $`S_k`$. It is enough to show $`\Phi_k-\Phi_{k+1}\ge1/A(S_k)`$ for $`k<n`$ and $`\Phi_1\le n-\frac53`$.

**The step condition.** Let $`v=v_{k+1}`$. Only the states of $`v`$ and its neighbours change. Let $`A_{\rm loc}`$ and $`b_{\rm loc}`$ be the sum of the rates and the number of the boundary edges with an end in $`\lbrace v\rbrace\cup N(v)`$. All degrees are at most four, so every other boundary edge has rate at least $`\frac12`$. In a class $`\mathrm t(o,e)`$ there is no other boundary edge, because $`u`$ is a neighbour of $`v`$. So $`0<A'\le A(S_k)`$ for

```math
A'=A_{\rm loc}\ \text{ in class }\mathrm t(o,e),\qquad A'=A_{\rm loc}+\tfrac12(b-b_{\rm loc})\ \text{ in class }\mathrm g(b),
```

and it is enough that

```math
\Phi_k-\Phi_{k+1}\ge\frac1{A'} .\qquad\text{(6.2)}
```

*Large $`b`$.* We check (6.2) for $`b=1,\dots,7`$ separately, and for all $`b\ge8`$ together. If $`b\ge8`$, then $`b+d-2i\ge b-d\ge4`$, so $`\chi`$ has the value $`\chi(\mathrm g(4))`$ before and after the step. And $`b\ge\max(8,b_{\rm loc})`$, so it is enough to check (6.2) with $`\frac12\max(0,8-b_{\rm loc})`$ in place of $`\frac12(b-b_{\rm loc})`$.

**Configurations.** Both sides of (6.2) depend only on the class and the following data, which we call a *configuration*: the state of $`v`$; the states of its neighbours; the edges between two neighbours of $`v`$ of which at least one is outside $`S`$; and for every neighbour $`w`$ of $`v`$ the states of the *further neighbours* of $`w`$, that is, of those that are neither $`v`$ nor joined to $`w`$ by one of these edges, where for $`w\in S`$ only neighbours outside $`S`$ are listed. Edges inside $`S`$ contribute nothing to either side. A vertex may be a further neighbour of several $`w`$. This does no harm, because its state does not change and both sides are sums over edges. So the list below may contain configurations that no graph has, but every step in a graph is in the list.

The numbers in a configuration satisfy the following restrictions. If $`w\in S`$ has state $`(\mathrm s,o,e)`$ and is joined to $`k`$ neighbours of $`v`$ outside $`S`$, then it has $`o-1-k`$ further neighbours, all outside $`S`$ and each with at least one neighbour in $`S`$. If $`w\notin S`$ has state $`(\mathrm o,j,e)`$ and is joined to $`a`$ neighbours of $`v`$ in $`S`$ and $`a'`$ neighbours of $`v`$ outside $`S`$, then it has $`j-a`$ further neighbours in $`S`$, each with at least one neighbour outside $`S`$, and $`e-1-a'-j`$ further neighbours outside $`S`$, each with at least one neighbour outside $`S`$.

Along an admissible order $`S`$ induces a connected graph. So if $`|S|\ge2`$, every vertex of $`S`$ has a neighbour in $`S`$, and no state $`(\mathrm s,d,d)`$ occurs. This state occurs only for $`S=\lbrace v_1\rbrace`$; then the class is $`\mathrm t(d,d)`$ and $`i=1`$. In a class $`\mathrm g(b)`$ with $`b\le7`$ we have $`b_{\rm loc}\le b`$, and always $`i\le b`$ and $`b+d-2i\ge0`$. In the classes $`\mathrm t(o,e)`$ and $`\mathrm g(1)`$ all boundary edges leave one vertex $`u`$. So $`u`$ is the only informed neighbour of $`v`$; every other neighbour of $`v`$ has one informed neighbour if it is adjacent to $`u`$ and none otherwise; and every vertex outside $`S`$ has at most one informed neighbour. If there is only one boundary edge, all vertices outside $`S`$ except $`v`$ have none. We use only these restrictions.

The program lists the data without the further neighbours. It writes the informed neighbours of $`v`$ first and then the others, with the states sorted in each of the two groups; every set of edges is tried, so this loses nothing. There are $`20{,}446`$ such lists, and $`58{,}208`$ pairs of a class and a list that satisfy the restrictions.

**Further neighbours.** Each further neighbour adds one term to $`\Phi_k-\Phi_{k+1}`$ and one non-negative term to $`A'`$, and these terms do not depend on the other further neighbours. Call the pair $`(\Phi_k-\Phi_{k+1},A')`$ of a configuration *minimal* if no other choice of the further neighbours gives a different pair that is at most as large in both coordinates. It is enough to check (6.2) for the minimal pairs: there $`A'>0`$, so (6.2) implies that the first coordinate is positive too, and then (6.2) holds for all pairs that are larger. Pairs that are not minimal can be discarded each time a further neighbour is added. This leaves $`331{,}017`$ pairs.

**The start condition.** We use further numbers $`h(d,e)`$, $`1\le d,e\le4`$, and $`m(e)`$, $`2\le e\le4`$, with the following properties. We put $`m(1)=0`$; this value is only used with the factor $`0`$.

* (a) $`f(\mathrm o,0,d)+\sum_{j=1}^dh(d,e_j)\le1`$ for all $`d`$ and $`e_1,\dots,e_d`$;
* (b) $`g((\mathrm o,0,d),(\mathrm o,0,e))\le h(d,e)+h(e,d)`$ for all $`d,e`$;
* (c) $`g((\mathrm o,1,e),(\mathrm o,0,d))\le h(d,e)+m(e)`$ for all $`d`$ and all $`e\ge2`$.

Let $`S=\lbrace v_1\rbrace`$, $`W=N(v_1)`$, and let $`R`$ be the set of the remaining vertices. Sum (a) over $`y\in R`$, with the degrees of the neighbours of $`y`$ as $`e_j`$, and use (b) for the edges inside $`R`$ and (c) for the edges between $`R`$ and $`W`$. Every term $`h`$ of an edge at $`y\in R`$ occurs once on each side, and we get

```math
\sum_{y\in R}f(\mathrm o,0,d(y))+\sum_{yz\in E(R)}g((\mathrm o,0,d(y)),(\mathrm o,0,d(z)))+\sum_{\substack{yw\in E\\ y\in R,\,w\in W}}g((\mathrm o,1,d(w)),(\mathrm o,0,d(y)))\le|R|+\sum_{w\in W}r_w\,m(d(w)),
```

where $`r_w`$ is the number of neighbours of $`w`$ in $`R`$, which is $`0`$ if $`d(w)=1`$. So $`\Phi_1\le n-\frac53`$ follows from the condition

* (d) $`f(\mathrm s,d,d)+\chi(\mathrm t(d,d))+\sum_{w\in W}\bigl[f(\mathrm o,1,d(w))+g((\mathrm s,d,d),(\mathrm o,1,d(w)))+r_w\,m(d(w))\bigr]+\sum_{ww'\in E(W)}g((\mathrm o,1,d(w)),(\mathrm o,1,d(w')))\le d+1-\frac53`$, where $`d=d(v_1)`$.

This is one condition for each choice of $`d`$, the degrees of the vertices in $`W`$ and the edges inside $`W`$. The case that $`v_1`$ and its only neighbour both have degree one is the graph with two vertices, which is excluded. In total (a) to (d) are $`373`$ conditions.

**The certificate.** The file `programs/certificate.json` contains rational numbers $`f,g,\chi,h,m`$ with common denominator $`100800`$. The program `check_certificate.py` verifies (6.2) for all $`331{,}017`$ minimal pairs, and (a) to (d), in integer arithmetic. This proves (1.2).

**Equality.** Suppose equality holds in (1.2). Then it holds in (d) and in (6.2) at every step. With this certificate, equality holds in (d) only if $`d(v_1)=1`$ and the neighbour of $`v_1`$ has degree $`2`$. So $`c_1=\mathrm t(1,1)`$. Equality in (6.2) in the classes $`\mathrm t(1,1)`$ and $`\mathrm t(1,2)`$ holds only in the following cases:

* $`v`$ has degree $`2`$, and its neighbour other than $`u`$ has no informed neighbour and degree $`1`$ or $`2`$;
* the class is $`\mathrm t(1,2)`$ and $`v`$ has degree $`1`$; then the order ends with $`v`$, because $`v`$ is the end of the only boundary edge.

In the first case (T1) gives the class $`\mathrm t(1,2)`$ again. So by induction the class is $`\mathrm t(1,2)`$ for $`2\le k<n`$, every $`v_k`$ has degree at most $`2`$, and each $`v_{k+1}`$ is a neighbour of $`v_k`$. So $`G`$ is a path listed from an end. $`\square`$

(Equality in (6.2) also holds for some configurations in the classes $`\mathrm t(1,3)`$ and $`\mathrm t(2,3)`$. They do not occur here.)

**How the certificate was found.** For fixed configurations the conditions are linear in $`f,g,\chi,h,m`$. We solved the linear program in floating-point arithmetic, determined the conditions that are equalities in every solution, solved these exactly, and rounded the remaining freedom to rational numbers. The proof uses only the resulting numbers.

## 7. Programs and tests

### 7.1 Computations that are part of the proofs

| Program | Used for |
|---|---|
| `lemma_exact.py` | Lemma 3.1: the cases $`i\le8`$ of (a), (b), $`m=5,\dots,8`$ and the constant in (c), the tangent plane for $`c=3`$, the identity for $`c=2`$ |
| `check_certificate.py` with `configurations.py`, `certificate.json` | Section 6: (6.2) for all $`331{,}017`$ minimal pairs, the $`373`$ conditions (a) to (d), and the lists of equalities |

Both use exact rational or integer arithmetic. Every program ends with exit status 3 if a statement that it checks is false. `run_all.sh` runs all programs and stops if a check fails or if a control does not end with this status.

### 7.2 Tests

These are not part of the proofs. "Control" means a run with a deliberately changed statement, which should fail.

| Program | What is tested | Range | Violations | Control |
|---|---|---|---|---|
| `lemma_enumerate.py` (exact) | Lemma 3.1 | $`c=1,\dots,6`$ with $`D_i\le200,120,40,20,14,10`$ | 0; equality as stated | – |
| `tree_check.py` (exact) | every inequality in Section 3 | 4,000 random trees, $`3\le n\le40`$, one order each | 0 | $`\frac{33}{100}`$ for $`\frac13`$: 45,158 and 1,058 failures of the two intermediate bounds; (1.2) itself is not affected |
| `drift.cpp` | Theorem 1.4, and $`a(G,v)\le n-5/3`$ | all connected graphs with $`3\le n\le8`$, all trees with $`9\le n\le13`$ | 0 | weight $`1.95`$ for $`2`$ in $`\Phi`$: fails for every $`n`$ from 3 to 8 |
| `loss.cpp` | the bounds of Section 5 | the same graphs, all orders; 6,000 random chains of blocks, 3 orders each | 0 | $`0.07`$ for $`\kappa`$: 8,359 failures of (5.2), none of the bound for the sum |
| `charge.py` | the charging in Section 5 | 396 chains of blocks with up to 93,031 vertices; 4,334 positive losses | 0 | see below |
| `check_certificate.py` (exact) | whether the check finds a wrong certificate | all minimal pairs | 0 | $`f(\mathrm o,0,4)`$ lowered by $`\frac1{100}`$: 70 violations of (6.2) |
| `check_graphs.py` (exact) | (6.2) with $`A(S_k)`$ for $`A'`$, $`\Phi_1\le n-\frac53`$ and the truth of the classes, with $`\Phi`$ and the classes computed on the graph | the 2,389 connected graphs with $`3\le n\le8`$ and degrees at most 4, all starts, sets and classes: 795,280 steps | 0 | the same change of $`f(\mathrm o,0,4)`$: 2 violations |
| | the same | the 1,426 trees with $`9\le n\le13`$ and degrees at most 4: 1,230,693 steps | 0 | – |
| | the same | 1,500 random connected graphs, $`10\le n\le60`$, degrees at most 4, 3 orders each: 153,609 steps | 0 | the same change, 300 graphs: 5 violations |
| | whether the steps in the random graphs are in the list of Section 6 | 14,816 types of steps met, of 35,960 in the list | 0 missing | list without the types in a class $`\mathrm g(b)`$ with $`i=1`$, $`d=3`$ and one edge between neighbours: 861 missing |
| `conjecture.cpp` | (1.2) for all orders | all connected graphs with $`3\le n\le8`$, all trees with $`9\le n\le13`$ | 0; equality only for paths | the bound lowered by $`0.15`$ fails, from $`n=6`$ on also for graphs that are not paths |

The last line for `check_graphs.py` compares types only: the class, $`i`$, $`d`$, the states of the neighbours of $`v`$ and the number of edges between them. It is a test of the list, not a proof that the list is complete; 21,144 types were not met. The completeness is proved in Section 6.

The programs in C++ and `charge.py` use floating-point numbers. For $`n\le8`$ no state has a positive loss, so the exhaustive run of `loss.cpp` for these graphs says nothing about the charging. The constructions in `charge.py` were made for this purpose. The sum of the positive losses reaches $`0.9656\,\kappa(n-1)`$ there. The controls are: $`\delta\le m_j-1`$ in case 1 (361 of 361 fail); $`\delta\le m_j`$ in case 2 (821 of 821 fail); charging only $`D_j`$ in case 3 (2,537 of 3,152 fail); $`0.95\,\kappa`$ in the bound for the sum (12 of 396 fail). With $`0.97\,\kappa`$ nothing fails in this range.

## 8. Earlier work and open questions

The bound $`4n`$ and the value for the path are from [ACMW]. Its Open problem 3 asks for the best constants in its Theorems 1 and 2; the thesis [M] states the same question as Open problem 6.5, and also states the bound $`4n`$ for pull only. The proof there uses induction with the quantity $`2|B|+4|R|`$. Theorems 1.3 and 1.4 use potentials of the same form, but average over all boundary vertices.

On 2026-12-24 we looked at the titles of the 36 papers listed by Semantic Scholar as citing [ACMW], and searched DataCite, the arXiv API and the web for related records. We did not find Theorems 1.1 to 1.4. The search was not exhaustive: we judged the citing papers by their titles, did not use Google Scholar, and did not read [ACMW] in full. We do not claim novelty.

**What remains open.** The conjecture is open for connected graphs that are not trees and have a vertex of degree at least five; there the best bound proved here is Theorem 1.3. The restriction to degree four in Theorem 1.2 comes from the method, which needs a new certificate for every maximum degree.

Weights of vertices and edges alone, that is, the potential (6.1) without $`\chi`$, are not enough for maximum degree four. In a floating-point linear program for graphs without triangles, the best bound of the form $`sn+O(1)`$ that they gave had $`s`$ about $`1.042`$. This is a limit of such weights and says nothing against the conjecture. The global quantities in $`\chi`$, the number of boundary edges and whether they all leave the same vertex, remove this obstacle for degree four: with them Theorem 1.2 has the exact bound, also for graphs with triangles. For maximum degree five the same kind of linear program, with $`\chi`$ and again without triangles, gave $`s=1`$ up to rounding. We have no exact certificate for degree five, so we claim nothing there.

## 9. Provenance

- Claude: the conjecture, the proofs, the programs and this text.
- Codex, report [ANS-565](../../reviews/ANS-565-codex-pushpull.md): the review of the notes with Theorems 1.1, 1.3 and 1.4. It found them proved, repeated the computations for Lemma 3.1 with an independent program, and contributed the identity after (5.2), the explicit form of the argument that no block is charged twice, and the example at the end of Section 5.
- Codex, report [ANS-571](../../reviews/ANS-571-codex-pushpull-deg3.md): the review of an earlier note, which proved Theorem 1.2 for maximum degree three with another certificate. That proof is replaced by Section 6. The report supplied the detailed argument that the list of configurations is complete, on which the description in Section 6 is based, and checked the charging of `charge.py` with exact arithmetic and a record of the charged blocks.
- Codex, report [ANS-574](../../reviews/ANS-574-codex-pushpull-deg4.md): the review of the note with Theorem 1.2. It found the theorem proved, including the completeness of the list, the rules (T1) to (T4) and the treatment of $`b\ge8`$; it checked the certificate with an independent program (the same numbers of configurations, pairs and equalities), and supplied the argument about positive drops in the paragraph on further neighbours. The certificate in `programs/` is the reviewed file, with SHA-256 `617f35f0c9175f38dbff20bc08428324e8a03ff2a1dc6d65dfd265d790796789`.
- Codex, report [ANS-578](../../reviews/ANS-578-codex-049-confirm.md): the confirmation review of this text and of the programs `configurations.py`, `check_certificate.py` and `check_graphs.py`. It found no error. It compared the list of configurations and the classes with those of the program reviewed in ANS-574, ran these programs and `lemma_exact.py` again with the same outputs, and proposed the remark on $`m(1)`$. It did not run the programs in C++, `lemma_enumerate.py`, `tree_check.py` and `charge.py`; earlier versions of `loss.cpp` (random part), `tree_check.py` and `charge.py` were run in ANS-565 and ANS-571.

## References

- [ACMW] H. Acan, A. Collevecchio, A. Mehrabian, N. Wormald, On the push&pull protocol for rumour spreading, arXiv:1411.0948.
- [M] A. Mehrabian, *Diameter and Rumour Spreading in Real-World Network Models*, PhD thesis, University of Waterloo, 2015.

## Changes

- Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.
- 2026-12-26 (correction, no new version), after an audit by OpenAI Codex ([ANS-793](../../reviews/ANS-793-codex-audit-048.md)): the abstract and `README.md` say that the value $`n-5/3`$ and the conjecture are for $`n\ge3`$. For $`n=2`$ the expected time is $`1/2`$. The theorems had this restriction; no theorem or proof changed.
