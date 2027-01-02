# The minimum size of fault-tolerant locating-dominating sets in regular graphs

2027-01-02 (version 3). The changes are listed at the end.

> **Status.** AMR-2026-072. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed working notes in Japanese with the same results. The first review ([ANS-637](../../reviews/ANS-637-codex-ftld-regular.md)) found Theorem 1 proved, asked for a correction of an attribution, and proposed some clarifications. The second review ([ANS-652](../../reviews/ANS-652-codex-ftld-confirm.md)) found the resulting changes adequate. A third review ([ANS-671](../../reviews/ANS-671-codex-072-english.md)) compared the English text of version 1 with the note. It found the mathematics correct and asked for corrections of wording and of citations, which were made afterwards and were not reviewed again. Theorems 2, 3 and 4 are new in version 2. A fourth review ([ANS-674](../../reviews/ANS-674-codex-072-next.md)) found them proved in a working note, asked for one clarification of a definition, and contributed two arguments that are used here (Section 11). A fifth review ([ANS-679](../../reviews/ANS-679-codex-072-v2-english.md)) compared the English text of version 2 with the note. It found the mathematics correct and asked for three small corrections, two in Sections 8 and 11 and one in a test program. They were made afterwards and were not reviewed again. In version 3, OpenAI Codex added a [Lean 4 proof](lean/Bounds.lean) covering only the lower bounds in Theorem 1(a). The proof includes the full bound F(d,n) for RED:LD, DET:LD and ERR:LD, with both parity exceptions. It excludes the constructions, attainment, Theorem 1(b) and Theorems 2–4. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed. **We could not read the paper of Slater (2002), which introduced error-detecting locating-dominating sets. It may contain the general lower bound for them that is proved here** (Section 9).

## Abstract

A locating-dominating set of a graph is a set of vertices, the detectors, from whose signals the position of an intruder can be found. There are three standard variants that tolerate one fault: redundant, error-detecting and error-correcting sets. In a graph with n vertices and maximum degree at most d they have at least 2n/(d+1), 3n/(d+2) and 3n/(d+1) elements, respectively. The first and the third bound follow from known domination arguments. For every d ≥ 3 and every n ≥ 6(d+2)² with nd even, we determine the minimum size over all d-regular graphs with n vertices: it is the bound rounded up to an integer, except that for the first two kinds it is larger by one in certain cases, which are due to parity and are listed exactly. For the first kind we determine the number from which on this holds: it is the least even $`n\ge d(d+1)/2`$ if $`d`$ is odd, and $`d(d+2)/2+1`$ if $`d`$ is even. For the other two kinds it is $`\frac23d^2+O(d)`$. In the range $`n\ge6(d+2)^2`$, and for the first kind in its whole range, the minimum is attained by a connected graph.

## 1 Definitions and results

Graphs are finite and simple, and need not be connected. Let $`S`$ be a set of vertices, the *detectors*. Let $`s=|S|`$ and $`n=|V|`$, let $`B_v=N(v)\cap S`$ be the *trace* of the vertex $`v`$, and let $`x_v=|N[v]\cap S|`$. The set $`S`$ is

- a *redundant locating-dominating set* (RED:LD) if $`x_v\ge2`$ for all $`v`$; $`(B_u\triangle B_v)\setminus\lbrace u\rbrace\ne\emptyset`$ for all $`u\in S`$, $`v\notin S`$; and $`|B_u\triangle B_v|\ge2`$ for all $`u\ne v`$ outside $`S`$;
- an *error-detecting locating-dominating set* (DET:LD) if $`x_v\ge2`$ for all $`v`$; $`B_u\ne B_v`$ for all $`u\ne v`$ in $`S`$; $`|B_v\setminus B_u|\ge2`$ or $`B_u\not\subseteq B_v`$ for all $`u\in S`$, $`v\notin S`$; and $`|B_u\setminus B_v|\ge2`$ or $`|B_v\setminus B_u|\ge2`$ for all $`u\ne v`$ outside $`S`$;
- an *error-correcting locating-dominating set* (ERR:LD) if $`x_v\ge3`$ for all $`v`$, and $`|(B_u\triangle B_v)\setminus\lbrace u,v\rbrace|\ge3-|\lbrace u,v\rbrace\cap S|`$ for all $`u\ne v`$.

These are the characterizations of Jean and Seo [JS1, JS2, JS3], which we use as definitions.

Let $`p/q`$ be $`2/(d+1)`$ for RED:LD, $`3/(d+2)`$ for DET:LD and $`3/(d+1)`$ for ERR:LD, where $`p`$ and $`q`$ are the numerator and the denominator as written. Let $`s_0=\lceil pn/q\rceil`$ and $`\delta_0=qs_0-pn`$. We call $`n`$ *exceptional*

- for RED:LD if $`s_0`$ is odd and $`\delta_0=0`$, that is, if $`2n/(d+1)`$ is an odd integer;
- for DET:LD if $`s_0`$ is odd and $`\delta_0\in\lbrace0,1\rbrace`$.

There are no exceptional $`n`$ for ERR:LD. Let $`F(d,n)=s_0+1`$ if $`n`$ is exceptional and $`F(d,n)=s_0`$ otherwise.

**Theorem 1.** Let $`d\ge3`$.

(a) In a graph with $`n`$ vertices and maximum degree at most $`d`$, every set of each of the three kinds has at least $`F(d,n)`$ elements.

(b) If $`n\ge6(d+2)^2`$ and $`nd`$ is even, then there is a $`d`$-regular graph with $`n`$ vertices that has such a set with exactly $`F(d,n)`$ elements.

Thus, whenever $`n\ge6(d+2)^2`$ and $`nd`$ is even, the minimum over all $`d`$-regular graphs with $`n`$ vertices is $`F(d,n)`$. The minimum is over the graphs and the sets; we do not claim that every regular graph has such a set of this size. For cubic graphs, where $`n`$ is even, the values are as follows.

| Kind | Minimum for $`d=3`$ and $`n\ge150`$ |
|---|---|
| RED:LD | $`n/2`$ if $`n\equiv0\pmod4`$, and $`n/2+1`$ if $`n\equiv2\pmod4`$ |
| DET:LD | $`\lceil3n/5\rceil`$, but larger by one if $`n\equiv8\pmod{10}`$ |
| ERR:LD | $`\lceil3n/4\rceil`$ |

The formula can fail for small $`n`$: for $`d=3`$ and $`n=8`$ the minimum for ERR:LD is 7, while $`F(3,8)=6`$ (Section 8). For RED:LD the first row of the table holds for all even $`n\ge6`$, by Theorem 2 below.

For each kind let $`n_0(d)`$ be the least number such that for every $`n\ge n_0(d)`$ with $`nd`$ even some $`d`$-regular graph with $`n`$ vertices has a set of this kind with $`F(d,n)`$ elements. If $`d`$ is odd, we also require that $`n_0(d)`$ itself is even; without this convention the values for odd $`d`$ would be smaller by one. By Theorem 1, $`n_0(d)`$ exists and is at most the least $`n\ge6(d+2)^2`$ with $`nd`$ even, and for $`n\ge n_0(d)`$ the minimum is $`F(d,n)`$.

**Theorem 2** (RED:LD). Let $`d\ge3`$.

- If $`d`$ is odd, then $`n_0(d)`$ is the least even number $`n\ge d(d+1)/2`$.
- If $`d`$ is even, then $`n_0(d)=d(d+2)/2+1`$. The minimum is $`F(d,n)`$ also for $`d(d+1)/2\lt n\lt d(d+2)/2`$, and for $`n=d(d+2)/2`$ it is $`F(d,n)+1=d+2`$.

For all these $`n`$ the minimum is attained by a connected graph.

**Theorem 3** (DET:LD and ERR:LD). For both kinds $`n_0(d)=\frac23d^2+O(d)`$. The lower bounds are explicit: for $`d\ge4`$ we have $`n_0(d)\gt(d+2)(2d-6)/3`$ for DET:LD and $`n_0(d)\gt(d+1)(2d-6)/3`$ for ERR:LD.

The upper bound in Theorem 3 uses a theorem of Glock, Kühn, Lo and Osthus on decompositions of graphs into triangles [GKLO], and its constant is not explicit. The other proofs are elementary.

**Theorem 4.** In Theorem 1 (b) the graph can be chosen connected, for each of the three kinds.

## 2 The lower bounds

Let $`H`$ be the subgraph induced by $`S`$. Every detector is in at most $`d+1`$ of the sets $`N[v]`$, so $`\sum_vx_v\le(d+1)s`$.

**ERR:LD.** Since $`x_v\ge3`$ for all $`v`$, we have $`3n\le(d+1)s`$.

**RED:LD.** Since $`x_v\ge2`$ for all $`v`$, we have $`2n\le(d+1)s`$. If equality holds, then $`x_v=2`$ for all $`v`$. In particular every vertex of $`H`$ has degree 1, and $`s`$ is even. So $`s=s_0`$ is impossible if $`\delta_0=0`$ and $`s_0`$ is odd.

**DET:LD.** Let $`P`$ be the number of vertices $`v\notin S`$ with $`x_v=2`$, and let $`r`$ be the number of detectors with $`x_v=2`$, which are the vertices of degree 1 (*leaves*) of $`H`$. Then $`3n-P-r\le\sum_vx_v\le(d+1)s`$.

- $`H`$ has no isolated vertex. The neighbours of different leaves are different, since detectors have different traces. Let $`W`$ be the set of all neighbours of leaves; so $`|W|=r`$.
- Let $`v\notin S`$ have a trace $`\lbrace a,b\rbrace`$ with two elements. If $`a\in W`$, then $`a`$ is the neighbour of a leaf $`u`$, and $`B_u=\lbrace a\rbrace\subset B_v`$ with $`|B_v\setminus B_u|=1`$, which is not allowed. So these traces are disjoint from $`W`$.
- If two traces with two elements had a common element, both differences would have at most one element, which is not allowed. So these traces are pairwise disjoint.

Hence $`2P\le s-r`$, and

$$(d+2)s-3n\ge s-P-r\ge\left\lceil\frac{s-r}2\right\rceil\ge0.$$

This is the bound $`s\ge3n/(d+2)`$. Now we show that $`s-r\ge3`$ if $`s`$ is odd.

- If $`s-r=0`$, then all vertices of $`H`$ have degree 1, and $`s`$ is even.
- If $`s-r=1`$, then the only vertex that is not a leaf has at least two neighbours, and all of them are leaves. These leaves have the same neighbour, a contradiction.
- If $`s-r=2`$, then each of the two vertices that are not leaves has degree at least 2 and at most one leaf as a neighbour. So they are adjacent, and each has exactly one leaf as a neighbour. All other components of $`H`$ are single edges, and $`s`$ is even.

So $`(d+2)s-3n\ge2`$ if $`s`$ is odd, and $`s=s_0`$ is impossible if $`s_0`$ is odd and $`\delta_0\le1`$. This proves (a). ∎

## 3 The construction: detectors and traces

Let $`n\ge6(d+2)^2`$ with $`nd`$ even, $`s=F(d,n)`$ and $`\delta=qs-pn`$. Then $`0\le\delta\le q+1`$. From $`s\ge pn/q`$ we get $`s\ge12d+36`$ for RED:LD, $`s\ge18d+36`$ for DET:LD and $`s\ge18d+54`$ for ERR:LD.

### 3.1 The graph on the detectors

Let $`P_l`$ be the path with $`l`$ vertices, and let $`M`$ be a perfect matching of the remaining detectors. We choose the graph $`H`$ on $`S`$ as follows.

| | $`s`$ even | $`s`$ odd |
|---|---|---|
| RED:LD | $`M`$ | $`P_3`$ and $`M`$; here $`\delta\ge1`$ |
| DET:LD, $`d\ge4`$ | $`M`$ | $`P_5`$ and $`M`$; here $`\delta\ge2`$ |
| DET:LD, $`d=3`$ | $`\delta/2`$ copies of $`P_4`$, and $`M`$ | $`P_5`$ and $`M`$; here $`\delta=3`$ |
| ERR:LD | the cycle $`C_s`$ | the cycle $`C_s`$ |

For ERR:LD with $`d=3`$ and $`\delta=2`$ we add one chord to the cycle $`0,1,\dots,s-1`$, namely $`\lbrace0,\lfloor s/2\rfloor\rbrace`$.

If $`d=3`$, then $`n`$ is even. For DET:LD then $`\delta=5s-3n\equiv s\pmod2`$. So $`\delta\in\lbrace0,2,4,6\rbrace`$ if $`s`$ is even. If $`s`$ is odd, then $`s=s_0`$, so $`2\le\delta\le4`$ and $`\delta=3`$. For ERR:LD we have $`\delta=4s-3n\in\lbrace0,2\rbrace`$.

For DET:LD with $`d\ge4`$ and $`s`$ odd, one vertex outside $`S`$ gets the trace $`\lbrace a,b\rbrace`$, where $`a`$ and $`b`$ are the ends of $`P_5`$. We call this the *special pair*.

### 3.2 The traces of the other vertices

There remain $`N`$ vertices outside $`S`$, where $`N=n-s-1`$ if there is a special pair and $`N=n-s`$ otherwise. We look for traces $`A_1,\dots,A_N`$ with the following properties.

1. Every detector $`u`$ is in exactly $`g(u)`$ of them, where $`g(u)=d-\deg_H(u)`$, reduced by 1 if $`u`$ is in the special pair.
2. Every trace has $`c`$ or $`c+1`$ elements, where $`c=2`$ for RED:LD and $`c=3`$ for the other two kinds. For DET:LD and ERR:LD with $`d=3`$ all traces have exactly 3 elements.
3. Two traces have at most one common element.
4. No trace contains a *forbidden pair*. The forbidden pairs are the pairs of detectors with distance 1 or 2 in $`H`$, and the special pair.

**The sums.** The number $`\sum_ug(u)-cN`$ is $`\delta`$ or $`\delta-1`$ for RED:LD with $`s`$ even or odd, $`\delta`$ or $`\delta-2`$ for DET:LD with $`d\ge4`$ and $`s`$ even or odd, and $`\delta`$ for ERR:LD with $`d\ge4`$. It is 0 for DET:LD and ERR:LD with $`d=3`$; the number of edges of $`H`$ was chosen for this. In all cases it is between 0 and $`q+1`$.

**The size of N.** We have $`s\le pn/q+2`$ and $`p/q\le3/4`$, and there is at most one special pair. So

$$N\ge\frac n4-3\ge\frac32(d+2)^2-3\ge d+9.$$

Hence $`q+1\le d+3\lt N`$, and sizes as in property 2 with the right sum exist. Also $`g(u)\le d-1\lt N`$.

**Lemma 2.** There are traces with the properties 1 to 4.

*Proof.* Let $`g`$ be the maximum of the numbers $`g(u)`$, let $`k`$ be the maximum size of a trace minus 1, and let $`f`$ be the maximum number of forbidden pairs that contain a given detector.

List every detector $`u`$ exactly $`g(u)`$ times in a row, and deal this list cyclically to $`A_1,\dots,A_N`$. Since $`g\le N`$, no detector comes twice into the same trace. The sizes are the average size rounded up or down. So properties 1 and 2 hold.

For a pair $`e`$ of detectors let $`\mu(e)`$ be the number of traces that contain $`e`$. Let

$$\Phi=\sum_e\max(\mu(e)-1,0)+\sum_{e\text{ forbidden}}\mu(e).$$

Properties 3 and 4 hold if and only if $`\Phi=0`$. Let $`\Phi\gt0`$. Then some trace $`A`$ contains a pair $`\lbrace x,y\rbrace`$ that is forbidden or is contained in another trace too. We choose a trace $`A'`$ and $`z\in A'`$, and exchange $`x`$ in $`A`$ with $`z`$ in $`A'`$. This keeps properties 1 and 2. Call two detectors *related* if they are equal, form a forbidden pair, or are together in some trace. Every detector is related to at most $`L=1+kg+f`$ detectors. We avoid the following pairs $`(z,A')`$:

- $`z`$ is related to an element of $`A\setminus\lbrace x\rbrace`$; these are at most $`kLg`$ pairs;
- an element of $`A'\setminus\lbrace z\rbrace`$ is related to $`x`$; these are at most $`Lgk`$ pairs.

The first condition excludes $`z=x`$, since $`x`$ is related to $`y`$, and $`A'=A`$, since every element of $`A\setminus\lbrace x\rbrace`$ is related to itself. There are $`\sum_ug(u)`$ pairs $`(z,A')`$ with $`z\in A'`$. So there is a choice that avoids both conditions if

$$\sum_ug(u)\gt2kLg.\qquad(1)$$

The new pairs are $`\lbrace z,a'\rbrace`$ with $`a'\in A\setminus\lbrace x\rbrace`$ and $`\lbrace x,c'\rbrace`$ with $`c'\in A'\setminus\lbrace z\rbrace`$. They are different from each other, they are not forbidden, and before the exchange they were in no trace. So they contribute nothing to $`\Phi`$. The contribution of $`\lbrace x,y\rbrace`$ decreases by at least 1, and no other contribution increases. After finitely many exchanges $`\Phi=0`$.

It remains to check (1). In the table the entries for $`k`$, $`g`$, $`f`$ and $`L`$ are upper bounds, and those for $`\sum_ug(u)`$ are lower bounds.

| | $`k`$ | $`g`$ | $`f`$ | $`L`$ | $`\sum_ug(u)`$ | (1) holds if |
|---|---|---|---|---|---|---|
| RED:LD | 2 | at most $`d-1`$ | at most 2 | at most $`2d+1`$ | at least $`s(d-1)-1`$ | $`s\ge8d+5`$ |
| DET:LD, $`d\ge4`$ | 3 | at most $`d-1`$ | at most 4 | at most $`3d+2`$ | at least $`s(d-1)-5`$ | $`s\ge18d+14`$ |
| ERR:LD, $`d\ge4`$ | 3 | $`d-2`$ | 4 | $`3d-1`$ | $`s(d-2)`$ | $`s\gt18d-6`$ |
| DET:LD, $`d=3`$ | 2 | 2 | at most 4 | at most 9 | at least $`2s-6`$ | $`s\ge40`$ |
| ERR:LD, $`d=3`$ | 2 | 1 | at most 7 | at most 10 | at least $`s-2`$ | $`s\ge43`$ |

The bounds for $`s`$ at the beginning of this section are larger. ∎

### 3.3 The conditions for the three kinds

We check the definitions of Section 1 for these traces and the graph $`H`$.

**Domination.** The degrees in $`H`$ are at least 1 for RED:LD and DET:LD and at least 2 for ERR:LD. The traces of the vertices outside $`S`$ have at least 2 elements for RED:LD and DET:LD and at least 3 for ERR:LD. So the conditions on $`x_v`$ hold.

**Two vertices outside S.** Their traces have at most one common element. For RED:LD they have at least 2 elements each, so the symmetric difference has at least 2. For DET:LD at least one of the two has 3 or more elements, since there is only one special pair; so one difference has at least 2 elements. For ERR:LD the symmetric difference has at least 4 elements.

**A vertex outside S with trace A, and a detector u.** Two elements of $`B_u`$ have distance at most 2 in $`H`$. So $`|A\cap B_u|\le1`$ by property 4; for the special pair this holds since its elements have distance 4.

- RED:LD: if $`A\triangle B_u\subseteq\lbrace u\rbrace`$, then $`A\subseteq B_u\cup\lbrace u\rbrace`$, and two elements of $`A`$ have distance at most 2, a contradiction.
- DET:LD: if $`|A|\ge3`$, then $`|A\setminus B_u|\ge2`$. Let $`A=\lbrace a,b\rbrace`$ be the special pair. We need $`B_u\not\subseteq A`$. This holds if $`B_u`$ contains neither $`a`$ nor $`b`$, since $`B_u\ne\emptyset`$. Otherwise $`u`$ is the neighbour of $`a`$ or of $`b`$ on $`P_5`$, and $`B_u`$ also contains the middle vertex of $`P_5`$.
- ERR:LD: $`|A\triangle B_u|\ge3+2-2=3`$, and at least 2 elements remain without $`u`$.

**Two detectors.** For RED:LD there is no condition. For DET:LD the vertices of each of the paths $`P_2,P_4,P_5`$ have different nonempty neighbourhoods, and so have vertices in different components. For ERR:LD we need $`(B_u\triangle B_v)\not\subseteq\lbrace u,v\rbrace`$. The graph $`H`$ has minimum degree at least 2 and no cycle of length 3 or 4: if there is a chord, both arcs between its ends have length at least 4, so every cycle through the chord has length at least 5. Suppose that $`(B_u\triangle B_v)\subseteq\lbrace u,v\rbrace`$. If $`u`$ and $`v`$ are adjacent, then $`N_H[u]=N_H[v]`$, which gives a triangle. If not, then $`N_H(u)=N_H(v)`$, which gives a cycle of length 4. Both are impossible.

## 4 The construction: the remaining edges

We still need edges between the vertices outside $`S`$. A vertex with trace $`A`$ needs $`d-|A|`$ of them. This number is not negative, since for $`d=3`$ a trace with 4 elements does not occur. The sum of these numbers is $`d(n-s)-(ds-2e)=dn-2ds+2e`$, where $`e`$ is the number of edges of $`H`$. So it is even.

**Lemma 3** (Zverovich and Zverovich [ZZ]). Let $`m`$ positive integers between $`\beta`$ and $`\alpha`$ with even sum be given, where $`1\le\beta\le\alpha`$. If $`m\ge(\alpha+\beta+1)^2/(4\beta)`$, then they are the degrees of the vertices of a simple graph.

*Proof* (by the reviewer). We check the inequalities of Erdős and Gallai. Since $`(\alpha+\beta+1)^2\ge4\beta(\alpha+1)`$, we have $`m\ge\alpha+1`$. The sum of the $`k`$ largest numbers is at most $`k\alpha`$. If $`k\le\beta`$, the right side of the inequality is $`k(k-1)+(m-k)k=k(m-1)\ge k\alpha`$. If $`k\gt\beta`$, the right side is at least $`k(k-1)+(m-k)\beta`$. This minus $`k\alpha`$ is $`k^2-(\alpha+\beta+1)k+m\beta`$, which is not negative, since its discriminant as a polynomial in $`k`$ is at most 0. ∎

If the needed degrees are only 0 and 1, the number of ones is even, and a matching suffices. This is the case for RED:LD with $`d=3`$ and for ERR:LD with $`d=4`$. For DET:LD and ERR:LD with $`d=3`$ all needed degrees are 0. In the other cases we use Lemma 3 for the degrees that are not 0.

| | $`\beta`$ and $`\alpha`$ | $`(\alpha+\beta+1)^2/(4\beta)`$ |
|---|---|---|
| RED:LD, $`d\ge4`$ | $`d-3`$ and $`d-2`$ | $`d-1+\frac1{d-3}\le d`$ |
| DET:LD, $`d\ge5`$ | $`d-4`$ and $`d-2`$ | $`d-1+\frac9{4(d-4)}\le d+2`$ |
| DET:LD, $`d=4`$ | 1 and 2 | 4 |
| ERR:LD, $`d\ge5`$ | $`d-4`$ and $`d-3`$ | $`d-2+\frac1{d-4}\le d-1`$ |

At least $`N\ge d+9`$ of the degrees are not 0, except for DET:LD with $`d=4`$. There the degree 0 belongs to the traces with 4 elements. Their number is at most $`q+1=7`$, so at least $`N-7\ge6`$ degrees are not 0. So Lemma 3 applies.

The edges added in this step do not change any trace. The result is a $`d`$-regular graph with $`n`$ vertices in which $`S`$ is a set of the required kind with $`F(d,n)`$ elements. This proves (b). ∎

## 5 Connected graphs

We prove Theorem 4. Let $`G`$ be a graph from Sections 3 and 4 that is not connected. A *cross edge* is an edge between a detector and a vertex outside $`S`$. Every component contains detectors, since $`x_v\ge2`$ for all $`v`$. Let $`w`$ be the vertex whose trace is the special pair, if there is one.

*(i) Every component has a cross edge that is not a bridge.* Delete all cross edges of the component and contract each remaining connected piece to a point. If all cross edges were bridges, the result would be a tree, so there would be a piece with exactly one cross edge. But a vertex outside $`S`$ has at least 2 cross edges. For RED:LD and DET:LD a component of $`H`$ is a path $`P_2`$, $`P_3`$, $`P_4`$ or $`P_5`$, and each of its two ends has $`d-1\ge2`$ cross edges. For ERR:LD the graph $`H`$ is connected and every vertex outside $`S`$ has a neighbour in $`S`$, so $`G`$ is connected from the beginning.

*(ii) The exchange.* Take two components $`K_1`$ and $`K_2`$ such that $`w`$ is not in $`K_1`$. Let $`uv`$ be a cross edge of $`K_1`$ that is not a bridge, with $`u\in S`$, and let $`u'v'`$ be a cross edge of $`K_2`$ with $`u'\in S`$ and $`v'\ne w`$. The latter exists: if $`w`$ is in $`K_2`$, then $`d\ge4`$, and the end $`a`$ of $`P_5`$ has $`d-2\ge2`$ cross edges that do not lead to $`w`$. Replace $`uv`$ and $`u'v'`$ by $`uv'`$ and $`u'v`$. The degrees do not change. The graph $`K_1-uv`$ is connected, and each of the at most two parts of $`K_2-u'v'`$ contains $`u'`$ or $`v'`$ and so is joined to $`K_1`$. So the number of components decreases by 1.

*(iii) The properties 1 to 4 of Section 3.2 still hold.* The sizes of the traces and the number of traces that contain a given detector are the same. Each pair that is new in a trace consists of a detector in $`K_1`$ and one in $`K_2`$. It was in no trace before, its elements have infinite distance in $`H`$, and it is not the special pair. The new pairs in the traces of $`v`$ and $`v'`$ are different from each other, because the first contain $`u'`$ and a detector of $`K_1`$ other than $`u`$, and the second contain $`u`$ and a detector of $`K_2`$ other than $`u'`$. The graph $`H`$ and the trace of $`w`$ are not changed. So Section 3.3 applies.

After finitely many exchanges the graph is connected. ∎

## 6 The exact range for RED:LD

We prove Theorem 2. In this section $`\delta=(d+1)s-2n`$.

### 6.1 A reformulation

Let $`Q`$ be a simple graph on $`S`$ and $`H`$ a subgraph of $`Q`$ that contains all vertices of $`S`$. For each edge $`xy`$ of $`Q`$ that is not in $`H`$ take one vertex outside $`S`$ with the trace $`\lbrace x,y\rbrace`$. The edges between detectors are those of $`H`$. The conditions for RED:LD hold if

- every vertex has degree at least 1 in $`H`$, and
- $`(*)`$ if $`u`$ has degree 2 in $`H`$ and its neighbours in $`H`$ are $`x`$ and $`y`$, then $`xy`$ is not an edge of $`Q`$ outside $`H`$.

Indeed, two different pairs have a symmetric difference of at least 2. If $`A\triangle B_u\subseteq\lbrace u\rbrace`$ for a pair $`A`$ and a detector $`u`$, then $`A=B_u`$, which $`(*)`$ excludes, or $`A=B_u\cup\lbrace u\rbrace`$, and then $`A`$ is an edge of $`H`$.

If $`Q`$ is $`d`$-regular, then the detectors have degree $`d`$, and $`2|E(H)|-s=\sum_u(\deg_Hu-1)`$. If this number is $`\delta`$, then the number of vertices outside $`S`$ is $`(ds-s-\delta)/2=n-s`$. We write $`N=n-s`$.

### 6.2 The construction

For $`n`$ as in Theorem 2 let $`s=F(d,n)`$, but $`s=d+2`$ if $`d`$ is even and $`n=d(d+2)/2`$. We construct a graph with a RED:LD of size $`s`$. We have $`s\ge d+1`$: this holds if $`2n/(d+1)\gt d`$, and if $`d`$ is odd and $`n=d(d+1)/2`$ is even, then $`2n/(d+1)=d`$ is odd, $`n`$ is exceptional and $`s=d+1`$. Moreover $`0\le\delta\le d+1`$, and $`\delta=d+2`$ in the special case $`n=d(d+2)/2`$, $`s=d+2`$. If $`\delta=0`$, then $`s`$ is even, since otherwise $`n`$ would be exceptional.

**The case d = 3.** Here $`n`$ is even, so $`\delta=4s-2n`$ is divisible by 4 and $`\delta\in\lbrace0,4\rbrace`$. If $`s_0`$ is odd, then $`\delta_0=0`$, $`n`$ is exceptional and $`s=s_0+1`$. So $`s`$ is always even. By the *prism* with $`2m\ge6`$ vertices we mean two cycles of length $`m`$ and a perfect matching between corresponding vertices, the *rungs*.

- $`\delta=0`$: let $`Q`$ be $`K_4`$ or the prism with $`s`$ vertices, and $`H`$ a perfect matching.
- $`\delta=4`$, $`s=4`$: let $`Q=K_4`$ and let $`H`$ consist of the edges $`01,02,03,12`$.
- $`\delta=4`$, $`s=6`$: let $`Q`$ be the prism with the triangles $`012`$ and $`345`$ and the rungs $`03,14,25`$, and let $`H`$ consist of $`01,02,12,03,45`$.
- $`\delta=4`$, $`s\ge8`$: let $`Q`$ consist of $`K_4`$ and a disjoint cubic graph with $`s-4`$ vertices, $`K_4`$ or a prism. Let $`H`$ be as for $`s=4`$ on the first part and a perfect matching on the second.

In each case $`H`$ has the right number of edges, and $`(*)`$ holds, because the neighbours of a vertex of degree 2 are adjacent in $`H`$. The vertices outside $`S`$ need one further edge each. Their number $`N=n-s`$ is even, since $`n`$ and $`s`$ are even. So we add a perfect matching.

**The case that d ≥ 4 and d or s is even.** Then $`s+\delta=(d+2)s-2n`$ is even. Let $`h=\lfloor d/2\rfloor\ge2`$. Let $`S=\mathbb Z_s`$, and let $`Q`$ have the edges $`xy`$ with $`x-y\in\lbrace\pm1,\dots,\pm h\rbrace`$. If $`d`$ is odd, then $`s`$ is even, and we add the edges $`xy`$ with $`x-y=s/2`$. Since $`s\ge d+1`$, the graph $`Q`$ is $`d`$-regular. Two different elements of a block of $`h+1`$ consecutive elements are adjacent.

We choose the graph $`H`$ as follows. The first column contains all possible values of $`\delta`$. The elements that are not used in the second column form a block of consecutive elements of even size, except for $`\delta=1`$. We match them in consecutive pairs. A star has centre 0; its leaves are the other elements of the block in the third column.

| $`\delta`$ | Part of $`H`$ | Block |
|---|---|---|
| 0 | nothing; $`s`$ is even | |
| 1, with $`d`$ even, $`s`$ odd and $`s\ge d+3`$ | the path with the edges $`\lbrace-1,0\rbrace`$ and $`\lbrace0,h\rbrace`$ | see below |
| $`2\le\delta\le2h-1`$ | a star with $`\delta+1`$ leaves | from $`-\lfloor(\delta+1)/2\rfloor`$ to $`\lceil(\delta+1)/2\rceil`$ |
| $`\delta=2h`$ | a star with $`2h-1`$ leaves, and the edge $`\lbrace1,2\rbrace`$ | from $`-h+1`$ to $`h`$ |
| $`\delta=d+1`$, with $`d`$ odd | a star with $`d-2`$ leaves, and the edges $`\lbrace1,2\rbrace`$ and $`\lbrace-1,-2\rbrace`$ | from $`-h+1`$ to $`h`$ |
| $`\delta=d+2`$, with $`d\ge6`$ even | a star with $`d-1`$ leaves, and the edges $`\lbrace1,2\rbrace`$ and $`\lbrace-1,-2\rbrace`$ | from $`-h+1`$ to $`h`$ |
| $`\delta=6`$, with $`d=4`$ and $`s=6`$ | the triangles $`\lbrace0,1,2\rbrace`$ and $`\lbrace3,4,5\rbrace`$ | all elements |

- *The table is complete.* If $`d`$ is even, then $`d=2h`$, and $`\delta=d+1`$ does not occur: it would need $`s=s_0+1`$ and $`(d+1)s_0=2n`$ with $`s_0`$ odd, so $`d`$ would be odd. If $`d`$ is odd, then $`s`$ is even in this case, so $`\delta`$ is even, and $`\delta\le d-1=2h`$ or $`\delta=d+1`$. If $`\delta=1`$, then $`s`$ is odd and $`d`$ is even. If then $`s=d+1`$, we have $`2n=(d+1)^2-1`$, that is $`n=d(d+2)/2`$, and for this $`n`$ we use $`s=d+2`$. So $`s\ge d+3`$.
- *$`\delta=1`$.* The remaining elements are $`1,\dots,h-1`$ and $`h+1,\dots,s-2`$. If $`h`$ is odd, both blocks have even size. If $`h`$ is even, we match $`h-1`$ with $`h+1`$, and two blocks of even size remain. The ends $`-1`$ and $`h`$ of the path are not adjacent in $`Q`$, because $`h\lt h+1`$ and $`s-h-1\gt h`$. So $`(*)`$ holds.
- *$`\delta=d+1`$.* Here $`s=s_0+1`$ and $`n=(d+1)s_0/2`$ is even with $`s_0`$ odd. So $`d\equiv3\pmod4`$, $`d\ge7`$ and $`h\ge3`$, and $`2`$ and $`-2`$ are leaves. For $`\delta=d+2`$ and $`d\ge6`$ we also have $`h\ge3`$.
- *The number of edges.* A star with $`m`$ leaves contributes $`m-1`$ to $`\sum_u(\deg_Hu-1)`$, the path contributes 1, an edge between two leaves contributes 2, a matched pair contributes 0, and a triangle contributes 3. In each row the sum is $`\delta`$.
- *$`(*)`$ for stars.* The centre has degree at least 3. If a leaf $`x`$ is joined to a leaf $`y`$, then $`x`$ has the neighbours 0 and $`y`$, and $`0y`$ is an edge of $`H`$. The triangles are treated in the same way.

The vertices outside $`S`$ need the degree $`d-2`$ among themselves. A $`(d-2)`$-regular graph with $`N`$ vertices exists if $`N\ge d-1`$ and $`N(d-2)`$ is even. The second condition holds because $`N(d-2)=dn-2ds+(s+\delta)`$. For the first, $`s\le2n/(d+1)+2`$ gives

$$N\ge\frac{d-1}{d+1}n-2\ge\frac{d(d-1)}2-2\ge d-1.$$

For $`n=d(d+2)/2`$ and $`s=d+2`$ we have $`N=(d+2)(d-2)/2\ge d-1`$.

**The case that d and s are odd.** Here $`d\ge5`$ and $`n`$ is even, so $`\delta`$ is even. Since $`s`$ is odd, $`\delta\ne0`$, and $`s=s_0`$. So $`2\le\delta\le d-1`$ and $`s\ge d+2`$. Let $`d=2h+1`$ and $`s=2t+1`$; so $`t\ge h+1`$.

Take the graph on $`\mathbb Z_s`$ with the differences $`\pm1,\dots,\pm h`$. The edges with difference $`t`$ form a cycle $`0,t,2t=-1,3t,\dots`$ of length $`s`$. Without its first three vertices it is a path with $`s-3`$ vertices, an even number. Add the perfect matching of this path. Since $`t\gt h`$, its edges are new. The result is $`Q`$; its vertices have degree $`d`$, except that $`0,t,-1`$ have degree $`d-1`$. One vertex $`w`$ outside $`S`$ gets the trace $`A=\lbrace0,t,-1\rbrace`$. For the edges of $`Q`$ outside $`H`$ we proceed as before.

If $`\delta=2`$, let $`H`$ consist of the path from the case $`\delta=1`$ and matched pairs. If $`\delta\ge4`$, let $`H`$ consist of the star with centre 0 and the leaves $`-\delta/2,\dots,\delta/2`$ other than 0, and matched consecutive pairs. Here $`\delta/2\le h`$. Now $`\sum_u(\deg_Hu-1)=\delta-1`$, and the number of vertices outside $`S`$ is $`1+((ds-3)-(s+\delta-1))/2=n-s`$.

- $`(*)`$ holds for the path as before, because the added matching does not contain $`-1`$. In a star no vertex has degree 2.
- No edge of $`Q`$ outside $`H`$ is contained in $`A`$: the pair $`\lbrace-1,0\rbrace`$ is an edge of $`H`$, and $`\lbrace0,t\rbrace`$ and $`\lbrace-1,t\rbrace`$ have difference $`t`$ and are not in the matching. So the symmetric difference of $`A`$ and another trace has at least 3 elements.
- Suppose that $`A\triangle B_u\subseteq\lbrace u\rbrace`$ for a detector $`u`$. Then $`A=B_u`$ or $`A=B_u\cup\lbrace u\rbrace`$, so $`u`$ has degree 3 or 2 in $`H`$. No vertex has degree 3, since the centre of a star has degree $`\delta\ge4`$. Only the centre of the path has degree 2, and $`B_0\cup\lbrace0\rbrace=\lbrace-1,0,h\rbrace\ne A`$, since $`t\ne h`$.

The vertices outside $`S`$ need the degree $`d-3`$ (for $`w`$) and $`d-2`$ (for the others) among themselves. The sum is even, as in Section 4. Since $`(d-2)^2/(d-3)=d-1+1/(d-3)\le d`$ and $`N\ge d(d-1)/2-2\ge d`$, Lemma 3 applies.

**Connected graphs.** If $`d\ge4`$, then $`Q`$ contains the edges with difference 1 and is connected. Each edge of $`Q`$ is an edge of $`H`$ or corresponds to a path of length 2 through a vertex outside $`S`$. So all detectors are in one component, and every other vertex has a neighbour in $`S`$. The same holds for $`d=3`$, except for $`\delta=4`$ and $`s\ge8`$. There the parts of $`Q`$ with 4 and with $`s-4`$ vertices have $`6-4=2`$ and $`3(s-4)/2-(s-4)/2=s-4\ge4`$ edges outside $`H`$. These are the numbers of the corresponding vertices outside $`S`$, and both are even. We choose the perfect matching of these vertices such that it contains two edges between the two parts. ∎

### 6.3 Smaller numbers of vertices

It remains to show that there is no set of size $`F(d,n)`$ for $`n=d(d+2)/2`$ if $`d`$ is even, and for the largest even $`n\lt d(d+1)/2`$ if $`d`$ is odd.

Let $`S`$ be a RED:LD of size $`s`$ in a $`d`$-regular graph with $`n`$ vertices, and $`N=n-s`$. Then

$$\delta=(d+1)s-2n=X+Y,\qquad X=\sum_{u\in S}(\deg_Hu-1),\qquad Y=\sum_{v\notin S}(|B_v|-2),$$

and all terms are nonnegative. The traces with two elements are different from each other. If $`xy`$ is an edge of $`H`$ and $`x`$ is a leaf of $`H`$, then $`\lbrace x,y\rbrace`$ is not a trace, since $`\lbrace x,y\rbrace\triangle B_x=\lbrace x\rbrace`$. Let $`e_1`$ be the number of these edges. At most $`Y`$ traces have more than two elements. So

$$N-Y\le\binom s2-e_1.\qquad(2)$$

**Lemma 4.** If $`s`$ is odd, then $`X+e_1\ge(s+3)/2`$.

*Proof.* Let $`t`$ be the number of vertices of $`H`$ that are not leaves. Then $`X\ge t`$ and $`e_1\ge(s-t)/2`$. For $`t\ge3`$ the sum is at least $`(s+t)/2\ge(s+3)/2`$. The case $`t=0`$ is impossible, since $`s`$ is odd. If $`t=1`$, the vertex that is not a leaf has $`k\ge2`$ neighbours, all of them leaves, and $`X+e_1=(k-1)+k+(s-1-k)/2=(s+3k-3)/2\ge(s+3)/2`$. If $`t=2`$, the number $`s-2`$ of leaves is odd, so $`e_1\ge(s-1)/2`$, and $`X\ge2`$. ∎

**d even, n = d(d+2)/2.** Since $`2n/(d+1)=d+1-1/(d+1)`$, we have $`F(d,n)=s_0=d+1`$ and $`\delta_0=1`$. Suppose that $`s=d+1`$. This is odd, and $`X\equiv s\pmod2`$. So $`X=1`$ and $`Y=0`$. Hence $`H`$ consists of a path $`P_3`$ and single edges, every edge contains a leaf, and $`e_1=(d+2)/2`$. Now $`N=(d^2-2)/2=\binom{d+1}2-e_1`$. So there is equality in (2), and all pairs that are not edges of $`H`$ are traces. One of them is $`B_u`$ for the middle vertex $`u`$ of $`P_3`$, a contradiction. By Section 6.2 the minimum is $`d+2`$.

**d odd.** For $`d=3`$ and $`n=4`$ the graph is $`K_4`$ and $`F(3,4)=2`$, but for a set of two vertices the other two have the same trace. Let $`d\ge5`$. Then $`n\ge d(d+1)/2-2\gt(d^2-1)/2`$ and $`n\lt d(d+1)/2`$. So $`s_0=d`$, $`\delta_0\gt0`$ and $`F(d,n)=d`$. Suppose that $`s=d`$. By (2) and Lemma 4,

$$d(d+1)-2n=X+Y\ge X+e_1+n-d-\binom d2\ge\frac{d+3}2+n-d-\binom d2,$$

that is $`n\le d^2/2+d/3-1/2`$. If $`d\equiv1\pmod4`$, then $`n=d(d+1)/2-1`$ and $`d\le3`$, a contradiction. If $`d\equiv3\pmod4`$, then $`n=d(d+1)/2-2`$ and $`d\le9`$, so $`d=7`$ and $`n=26`$.

*The case $`d=7`$, $`n=26`$&#8203;* (this argument is by the reviewer). Here $`s=7`$, $`N=19`$ and $`X+Y=4`$. Since $`s`$ is odd, $`X`$ is odd. We call a pair of detectors *excluded* if it is an edge of $`H`$ with a leaf or if it is $`B_u`$ for a detector $`u`$. Excluded pairs are not traces. There are 21 pairs.

- $`X=1`$, $`Y=3`$. Then $`H`$ consists of a path $`P_3`$ and two edges. The excluded pairs are the four edges of $`H`$ and the two ends of $`P_3`$. So at most 16 pairs are traces, and at least three traces have more than two elements. Since $`Y=3`$, these are exactly three traces with three elements each, and all 16 pairs that are not excluded are traces. Let $`A`$ be a trace with three elements. A pair contained in $`A`$ is not a trace, so all three pairs in $`A`$ are excluded. The excluded pairs form a triangle on the vertices of $`P_3`$ and two disjoint edges. So $`A`$ is the set of vertices of $`P_3`$, and $`A\triangle B_u=\lbrace u\rbrace`$ for its middle vertex $`u`$, a contradiction.
- $`X=3`$, $`Y=1`$. Then $`H`$ has 5 edges, one trace has three elements, and 18 pairs are traces. So at most 3 pairs are excluded. Let $`t`$ be the number of vertices that are not leaves; so $`1\le t\le3`$. At least 2 edges of $`H`$ join two vertices that are not leaves, so $`t=3`$, and these three vertices have degree 2. If they are joined by two edges, then $`H`$ consists of paths $`P_5`$ and $`P_2`$. Three edges contain a leaf, and the neighbourhoods of the three vertices of degree 2 are three further excluded pairs. If they are joined by three edges, then $`H`$ consists of a triangle and two edges. The two edges and the three pairs in the triangle are excluded. Both are contradictions.

This proves Theorem 2. ∎

## 7 The range for DET:LD and ERR:LD

We prove Theorem 3.

**The lower bounds.** Let $`d\ge4`$, and let $`s`$ be a multiple of 6 with $`2d-6\le s\le2d-2`$. It exists, since the remainder of $`2d-2`$ modulo 6 is 0, 2 or 4, and $`s\ge6`$. Let $`n=(d+2)s/3`$ for DET:LD and $`n=(d+1)s/3`$ for ERR:LD. Then $`n`$ is even, $`s_0=s`$, $`\delta_0=0`$, and $`F(d,n)=s`$, since $`s`$ is even. We show that a set of this size needs $`s\ge2d-1`$. So $`n_0(d)\gt n`$, and this gives the bounds in the theorem.

- *DET:LD.* There is equality everywhere in the proof in Section 2. So all vertices of $`H`$ are leaves, and all vertices outside $`S`$ have traces with exactly 3 elements. Their number is $`(d-1)s/3`$. For two of these traces, one difference has at least 2 elements, so they have at most one common element. Counting pairs gives $`(d-1)s\le s(s-1)/2`$.
- *ERR:LD.* All $`x_v`$ are 3. So $`H`$ is 2-regular, and there are $`(d-2)s/3`$ traces with exactly 3 elements. Two of them have a symmetric difference of at least 3, so they have at most one common element. $`H`$ has no cycle of length 3 or 4, since there two detectors would have the same closed or the same open neighbourhood in $`H`$. So there are exactly $`s`$ pairs of detectors with distance 2 in $`H`$, the pairs $`B_u`$. No trace $`A`$ contains such a pair, since otherwise $`|A\triangle B_u|=1`$. Counting pairs gives $`(d-2)s\le s(s-1)/2-s`$.

In both cases $`s\ge2d-1`$.

**The upper bound.** We follow the proof of the corresponding statement in AMR-2026-058, Section 8, and use its Lemmas 12 and 13. We show that there is a constant $`C`$ such that a set of size $`s=F(d,n)`$ exists whenever $`s\ge2d+C`$. Since $`s\ge pn/q`$ and $`q/p=d/3+O(1)`$, this gives $`n_0(d)\le\frac23d^2+O(d)`$.

Suppose that there is no such $`C`$. Then there are $`d`$ and $`n`$ without such a set for which $`s-2d`$ is arbitrarily large. By Theorem 1, $`n\lt6(d+2)^2`$, so $`s=O(d)`$ and $`d\to\infty`$. We pass to a sequence for which $`2d/s`$ converges to a number $`P`$. Then $`0\lt P\le1`$. We take $`H`$, the special pair and the forbidden pairs from Section 3; each detector is in at most 4 forbidden pairs. We look for traces with the properties 1 to 4 of Section 3.2. Let $`X`$ of them have 4 elements and the others 3; so $`X\le q+1\le d+3`$.

*The traces with 4 elements.* We choose them one after the other, such that two of them have at most one common element, none contains a forbidden pair, and every detector is in at most 8 of them. At each step at most $`4X/8\le(d+3)/2`$ detectors are already in 8 of them. For each of the four elements a bounded number of further detectors is excluded: those that form a forbidden pair with an element already chosen, or are together with it in an earlier trace. Since $`s-(d+3)/2\to\infty`$, the choice is possible.

*The graph to be decomposed.* Let $`\Phi`$ be the graph on $`S`$ whose edges are the forbidden pairs and the pairs contained in the chosen traces. Its degrees are at most $`4+8\cdot3=28`$. Let $`g'(u)`$ be $`g(u)`$ minus the number of chosen traces that contain $`u`$. Then $`d-11\le g'(u)\le d-1`$, and $`\sum_ug'(u)`$ is three times the number of traces with 3 elements that we still need. We want a graph $`\Gamma`$ on $`S`$ with the degrees $`2g'(u)`$ and without edges of $`\Phi`$, such that for a fixed number $`k`$ every set $`A`$ of at most $`k`$ detectors has $`(1+o(1))P^{|A|}s`$ common neighbours.

- If $`P\lt1`$, Lemma 12 of AMR-2026-058 gives $`\Gamma`$. It needs a graph $`\Phi`$ of bounded degree and prescribed degrees that have an even sum, differ from each other by a bounded amount and are $`(P+o(1))s`$.
- If $`P=1`$, let $`m(u)=s-1-2g'(u)-\deg_\Phi(u)`$. These numbers are at least $`s-2d-27\ge1`$, they are $`o(s)`$, they differ by a bounded amount, and their sum $`s(s-1)-2\sum_ug'(u)-2|E(\Phi)|`$ is even. Lemma 13 of AMR-2026-058 gives a graph $`M'`$ with these degrees and without edges of $`\Phi`$. Let $`\Gamma`$ consist of all pairs that are in neither $`\Phi`$ nor $`M'`$. Every detector is adjacent in $`\Gamma`$ to all but $`o(s)`$ others.

*Triangles.* The degrees of $`\Gamma`$ are even, and the number $`\sum_ug'(u)`$ of its edges is divisible by 3. By [GKLO, Theorem 1.1], with a suitable $`k`$ that depends only on $`P`$, the graph $`\Gamma`$ has a decomposition into triangles if $`s`$ is large enough. The triangles are the traces with 3 elements. Each detector $`u`$ is in $`g'(u)`$ of them. Two of them have at most one common element, they have at most one common element with each trace with 4 elements, and they contain no forbidden pair. So the properties 1 to 4 hold.

*The remaining edges.* Section 4 uses only that the number of vertices outside $`S`$ without the special pair is at least $`d+9`$. This holds for large $`d`$, because $`s\ge2d`$ implies that $`n`$ is at least a constant times $`d^2`$, and $`s=O(d)`$. So the required set exists, a contradiction. ∎

## 8 Computations

None of the computations is used in the proofs. They use only the standard library of Python 3 and a C++17 compiler.

- `brute.cpp` finds the three minima for 14 pairs $`(d,n)`$ with $`3\le d\le6`$ and $`n\le10`$ from all $`d`$-regular graphs. No value is below $`F(d,n)`$, and ten are equal to it. For $`d=3`$ these are RED:LD for $`n=6,8,10`$, DET:LD for $`n=8,10`$ and ERR:LD for $`n=6,10`$. For ERR:LD with $`d=3`$ and $`n=8`$ the minimum is 7.
- `known_values.py` compares our form of the definitions with values in the literature. For the Petersen graph the least sizes of RED:LD, DET:LD and ERR:LD are 6, 6 and 9, as in [JS2]. For the cycle with 8 vertices RED:LD and DET:LD have 6 and 7 elements, as in [SS].
- `construct.py` carries out the construction of Sections 3 and 4 and checks the result from the definitions. A case consists of a kind, $`d`$ and $`n`$ with $`nd`$ even. All 168 cases with $`3\le d\le7`$ and $`6(d+2)^2\le n\le6(d+2)^2+2d+5`$ succeed, and so do all 2058 cases with $`3\le d\le6`$ and $`2(d+2)^2\le n\lt7(d+2)^2`$. The last range contains many $`n`$ that are smaller than Theorem 1 requires.
- `saved.py` checks 183 sets in `data/found.txt` from the definitions. They have $`F(d,n)`$ elements and were found with simulated annealing (`find.cpp`, `sweep.py`), which does not use the construction. The search covered $`3\le d\le5`$ and $`6\le n\le40`$. It found no set of size $`F(d,n)`$ in some cases with $`n\le14`$ for RED:LD and DET:LD and $`n\le16`$ for ERR:LD. For the exceptional $`n`$ it also looked for sets with $`s_0`$ elements and found none, as Theorem 1 (a) predicts.

- `red.py` carries out the construction of Section 6.2 for $`3\le d\le14`$ and all $`n`$ of Theorem 2 with $`n\le d(d+1)/2+160`$. In all 1443 cases the set satisfies the definition and the graph is connected. Six of them are the cases $`n=d(d+2)/2`$ with $`d`$ even.
- `below.py` confirms Section 6.3 for $`(d,n)=(4,10)`$, $`(4,12)`$, $`(5,14)`$, $`(6,24)`$ and $`(7,26)`$. It runs through all graphs $`H`$, up to isomorphism, and all choices of the traces with at least 3 elements, and finds that too few pairs remain for the other traces. For $`(7,26)`$ these are 7258 configurations. As a control, $`(4,11)`$ and $`(5,16)`$ are not excluded. It also confirms Lemma 4 for $`s=3,5,7`$.
- `connect.py` tests Section 5. It starts from 69 disjoint unions of three graphs of `construct.py`. After 139 exchanges all are connected, and the sets satisfy the definitions.

As a control, the last detector is removed from every set that `construct.py`, `red.py` and `saved.py` check. The result never satisfied the definitions. These deletion checks are controls, not proofs of minimality. Minimality follows from Section 2, together with Section 6.3 for RED:LD when $`d`$ is even and $`n=d(d+2)/2`$.

The reviewer ran our programs, tested several steps of the proof with separately written programs (ANS-637, Section 6), and checked the 183 sets with a separately written program (ANS-671). For Theorem 2 the reviewer checked the 1443 graphs of `red.py` and the case $`d=7`$, $`n=26`$ with separately written programs (ANS-674, Section 7). The unsuccessful searches were not repeated.

## 9 Earlier work and searches

**The notions.** Slater [Sl] introduced fault-tolerant locating-dominating sets, which are now called error-detecting (DET:LD). Jean and Seo introduced RED:LD and ERR:LD and characterized all three kinds; see [JS3, Section 2 and Theorems 1.2 to 1.4].

**The bounds for RED:LD and ERR:LD.** That $`2n/(d+1)`$ and $`3n/(d+1)`$ are lower bounds follows directly from double and triple domination, and the argument is known. Jean and Seo use it for RED:LD in the hexagonal grid ($`d=3`$, density 1/2, attained), in the square grid ($`d=4`$, lower bound 2/5) and in infinite complete $`k`$-ary trees, for which they give the density $`2/(k+2)`$ for all $`k\ge2`$ [JS1, Theorems 16, 18 and 20]. In these trees all vertices except the root have degree $`k+1`$. For ERR:LD they give the lower bounds 3/4 for cubic graphs, attained by the hexagonal grid, and 3/5, 3/7 and 1/3 for the square, the triangular and the king grid, which have degrees 4, 6 and 8 [JS2]. Seo and Slater state the corresponding bound $`2n/r`$ for redundant open-locating-dominating sets in finite $`r`$-regular graphs [SS, Observation 9].

**Cubic graphs.** The constants of Theorem 1 for $`d=3`$ are known. For RED:LD and ERR:LD see the preceding paragraph. For DET:LD, the abstract of [JS4] reports the lower bound 3/5 for cubic graphs and an infinite family attaining it. The abstract of [JS5] says that the paper is about extremal cubic graphs for RED:LD and ERR:LD, but we have not verified its precise bounds. Neither full text was seen by us or by the reviewer.

**The square grid.** The best density of a DET:LD in the square grid is between 12/23 [Sl] and 7/12, according to [JS3]; a preprint of Tsujimura [Ts] states the better lower bound 168/295. This does not contradict our bound, which is 1/2 for $`d=4`$; the square grid does not attain it.

**What we did not find.** In the sources listed below we did not find

- the lower bound $`3n/(d+2)`$ for DET:LD with $`d\ge4`$, or that it is best possible;
- the exact minimum over finite $`d`$-regular graphs for every large $`n`$, with the exceptional cases, for any of the three kinds;
- the range of $`n`$ in which it is attained (Theorems 2 and 3), or the statement about connected graphs (Theorem 4).

This does not show that they are new. Neither we nor the reviewer could read the full text of [Sl]. According to [AG], that paper states the lower bound $`2/(d+3)`$ for the density of ordinary locating-dominating sets in infinite $`d`$-regular graphs. So it may also contain a general lower bound for DET:LD. Its abstract mentions only the square grid. The full texts of [JS4] and [JS5] may contain results for other degrees or for individual $`n`$.

On 2026-12-25 we searched arXiv, Crossref, DataCite (which covers Zenodo), the web, issues, pull requests and code on GitHub, the passages in which later papers cite [Sl] (from Semantic Scholar), and the earlier reports of this series. The reviewer made a separate search. We read the relevant parts of [AG], [JS1], [JS2], [JS3] and [SS].

**Double domination.** The lower bound for RED:LD is the one for double domination, where only $`x_v\ge2`$ is required. A theorem on double domination in regular graphs could contain a part of Theorem 2, but not the case $`n=d(d+2)/2`$ with $`d`$ even. The reviewer noted that there the double domination number can be $`d+1`$: in Section 6.1 take $`Q=K_{d+1}`$ and for $`H`$ a path $`P_3`$ and single edges (ANS-674, Section 6.2). We did not find such a theorem. The paper [HM] is about the related notion of 2-domination, in which the condition is required only for the vertices outside the set; neither we nor the reviewer could read its full text.

**Infinite graphs.** Theorem 1 is about finite graphs. For infinite graphs, statements about densities need care: according to [AG], the bound $`2/(d+3)`$ fails for the infinite 3-regular tree with the usual definition of density by balls. We did not examine whether this matters for the statements about infinite trees quoted above.

**This series.** AMR-2026-054 and 058 treat the same questions for fault-tolerant identifying codes, and AMR-2026-064 treats identifying codes and ordinary locating-dominating sets without fault tolerance. Lemma 3 is also used there.

## 10 What is not shown

- *Small n.* For RED:LD we do not determine the minimum below the range of Theorem 2, except for single values. For DET:LD and ERR:LD we do not know $`n_0(d)`$ exactly, and the constant in the upper bound is not explicit.
- *Connected graphs.* For DET:LD and ERR:LD and $`n\lt6(d+2)^2`$ we do not show here that the minimum is attained by a connected graph.
- *A formal proof.* Nothing in this report has been checked in a proof assistant.

## 11 Provenance

- The choice of the problem, the programs and this text, and the proofs apart from the contributions credited below: Claude.
- The proof of Lemma 3 given here, the explicit chord in Section 3.1, the direct estimate of $`N`$ in Section 3.2, and the count of the nonzero degrees for DET:LD with $`d=4`$ in Section 4: Codex (ANS-637).
- The argument for $`d=7`$ and $`n=26`$ in Section 6.3, which replaces a computation, the statement about connected graphs in Theorem 2, and the convention for $`n_0(d)`$ with odd $`d`$: Codex (ANS-674).
- The method for the upper bound in Section 7: AMR-2026-058 and the theorem of Glock, Kühn, Lo and Osthus [GKLO].

## References

- [AG] R. M. Sampaio, Identifying codes of Archimedean grids, arXiv:2610.32192 (2026).
- [GKLO] S. Glock, D. Kühn, A. Lo, D. Osthus, The existence of designs via iterative absorption: hypergraph F-designs for arbitrary F, arXiv:1611.06827.
- [HM] C. Hoppen, G. Mansan, Minimum 2-dominating sets in regular graphs, *Discrete Applied Mathematics* (2022), <https://doi.org/10.1016/j.dam.2022.01.002>. Full text not seen by us.
- [JS1] D. C. Jean, S. J. Seo, On redundant locating-dominating sets, *Discrete Applied Mathematics* 329 (2023), 106–125, <https://doi.org/10.1016/j.dam.2023.01.023>, arXiv:2209.04500. We used the arXiv version.
- [JS2] D. C. Jean, S. J. Seo, Fault-tolerant locating-dominating sets with error-correction, arXiv:2212.08193. We have not seen the journal version, <https://doi.org/10.1142/S1793830925500491>.
- [JS3] D. C. Jean, S. J. Seo, Fault-tolerant locating-dominating sets on the infinite king grid, arXiv:2201.09399.
- [JS4] D. C. Jean, S. J. Seo, Progress on fault-tolerant locating-dominating sets, *Discrete Mathematics, Algorithms and Applications* 15(2) (2023), 2250080, <https://doi.org/10.1142/S179383092250080X>. Full text not seen by us.
- [JS5] D. C. Jean, S. J. Seo, Extremal cubic graphs for fault-tolerant locating domination, *Theoretical Computer Science* 917 (2022), 94–106, <https://doi.org/10.1016/j.tcs.2022.03.014>. Full text not seen by us.
- [Sl] P. J. Slater, Fault-tolerant locating-dominating sets, *Discrete Mathematics* 249 (2002), 179–189, <https://doi.org/10.1016/S0012-365X(01)00244-8>. Full text not seen by us; we have seen the abstract.
- [SS] S. J. Seo, P. J. Slater, Fault tolerant detectors for distinguishing sets in graphs, *Discussiones Mathematicae Graph Theory* 35 (2015), 797–818, <https://doi.org/10.7151/dmgt.1838>.
- [Ts] Y. Tsujimura, An improved lower bound for error-detecting locating-dominating sets in the square grid, Zenodo (2026), <https://doi.org/10.5281/zenodo.23978919>. Only the abstract seen by us.
- [ZZ] I. E. Zverovich, V. E. Zverovich, Contributions to the theory of graphic sequences, *Discrete Mathematics* 105 (1992), 293–303, <https://doi.org/10.1016/0012-365X(92)90152-6>. Not seen by us.

## Changes

- 2026-12-25 (version 1): first version.
- 2026-12-25 (version 2): Theorems 2, 3 and 4 with Sections 5 to 7, three programs, and the paragraph on double domination are new. The old Sections 5 to 8 are now Sections 8 to 11. Theorem 1 and its proof are not changed.
- 2027-01-02 (version 3): added a Lean proof covering only the lower bounds in Theorem 1(a) and instructions for checking it. The mathematical statements and written proofs are unchanged.
