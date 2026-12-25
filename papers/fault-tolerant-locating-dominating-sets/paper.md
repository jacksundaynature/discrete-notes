# The minimum size of fault-tolerant locating-dominating sets in regular graphs

2026-12-25 (version 1).

> **Status.** AMR-2026-072. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed a working note in Japanese with the same results. The first review ([ANS-637](../../reviews/ANS-637-codex-ftld-regular.md)) found Theorem 1 proved, asked for a correction of an attribution, and proposed some clarifications. The second review ([ANS-652](../../reviews/ANS-652-codex-ftld-confirm.md)) found the resulting changes adequate. A third review ([ANS-671](../../reviews/ANS-671-codex-072-english.md)) compared this English text with the note. It found the mathematics correct and asked for corrections of wording and of citations, which were made afterwards and were not reviewed again. Nothing here is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed. **We could not read the paper of Slater (2002), which introduced error-detecting locating-dominating sets. It may contain the general lower bound for them that is proved here** (Section 6).

## Abstract

A locating-dominating set of a graph is a set of vertices, the detectors, from whose signals the position of an intruder can be found. There are three standard variants that tolerate one fault: redundant, error-detecting and error-correcting sets. In a graph with n vertices and maximum degree at most d they have at least 2n/(d+1), 3n/(d+2) and 3n/(d+1) elements, respectively. The first and the third bound follow from known domination arguments. For every d ≥ 3 and every n ≥ 6(d+2)² with nd even, we determine the minimum size over all d-regular graphs with n vertices: it is the bound rounded up to an integer, except that for the first two kinds it is larger by one in certain cases, which are due to parity and are listed exactly.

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

The formula can fail for small $`n`$: for $`d=3`$ and $`n=8`$ the minimum for ERR:LD is 7, while $`F(3,8)=6`$ (Section 5). We did not try to find the best bound on $`n`$ in (b).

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

## 5 Computations

None of the computations is used in the proof. They use only the standard library of Python 3 and a C++17 compiler.

- `brute.cpp` finds the three minima for 14 pairs $`(d,n)`$ with $`3\le d\le6`$ and $`n\le10`$ from all $`d`$-regular graphs. No value is below $`F(d,n)`$, and ten are equal to it. For $`d=3`$ these are RED:LD for $`n=6,8,10`$, DET:LD for $`n=8,10`$ and ERR:LD for $`n=6,10`$. For ERR:LD with $`d=3`$ and $`n=8`$ the minimum is 7.
- `known_values.py` compares our form of the definitions with values in the literature. For the Petersen graph the least sizes of RED:LD, DET:LD and ERR:LD are 6, 6 and 9, as in [JS2]. For the cycle with 8 vertices RED:LD and DET:LD have 6 and 7 elements, as in [SS].
- `construct.py` carries out the construction of Sections 3 and 4 and checks the result from the definitions. A case consists of a kind, $`d`$ and $`n`$ with $`nd`$ even. All 168 cases with $`3\le d\le7`$ and $`6(d+2)^2\le n\le6(d+2)^2+2d+5`$ succeed, and so do all 2058 cases with $`3\le d\le6`$ and $`2(d+2)^2\le n\lt7(d+2)^2`$. The last range contains many $`n`$ that are smaller than Theorem 1 requires.
- `saved.py` checks 183 sets in `data/found.txt` from the definitions. They have $`F(d,n)`$ elements and were found with simulated annealing (`find.cpp`, `sweep.py`), which does not use the construction. The search covered $`3\le d\le5`$ and $`6\le n\le40`$. It found no set of size $`F(d,n)`$ in some cases with $`n\le14`$ for RED:LD and DET:LD and $`n\le16`$ for ERR:LD. For the exceptional $`n`$ it also looked for sets with $`s_0`$ elements and found none, as Theorem 1 (a) predicts.

As a control, the last detector is removed from every set that `construct.py` and `saved.py` check. The result never satisfied the definitions. This is not a test of minimality, which follows from Section 2.

The reviewer ran our programs, tested several steps of the proof with separately written programs (ANS-637, Section 6), and checked the 183 sets with a separately written program (ANS-671). The unsuccessful searches were not repeated.

## 6 Earlier work and searches

**The notions.** Slater [Sl] introduced fault-tolerant locating-dominating sets, which are now called error-detecting (DET:LD). Jean and Seo introduced RED:LD and ERR:LD and characterized all three kinds; see [JS3, Section 2 and Theorems 1.2 to 1.4].

**The bounds for RED:LD and ERR:LD.** That $`2n/(d+1)`$ and $`3n/(d+1)`$ are lower bounds follows directly from double and triple domination, and the argument is known. Jean and Seo use it for RED:LD in the hexagonal grid ($`d=3`$, density 1/2, attained), in the square grid ($`d=4`$, lower bound 2/5) and in infinite complete $`k`$-ary trees, for which they give the density $`2/(k+2)`$ for all $`k\ge2`$ [JS1, Theorems 16, 18 and 20]. In these trees all vertices except the root have degree $`k+1`$. For ERR:LD they give the lower bounds 3/4 for cubic graphs, attained by the hexagonal grid, and 3/5, 3/7 and 1/3 for the square, the triangular and the king grid, which have degrees 4, 6 and 8 [JS2]. Seo and Slater state the corresponding bound $`2n/r`$ for redundant open-locating-dominating sets in finite $`r`$-regular graphs [SS, Observation 9].

**Cubic graphs.** The constants of Theorem 1 for $`d=3`$ are known. For RED:LD and ERR:LD see the preceding paragraph. For DET:LD, the abstract of [JS4] reports the lower bound 3/5 for cubic graphs and an infinite family attaining it. The abstract of [JS5] says that the paper is about extremal cubic graphs for RED:LD and ERR:LD, but we have not verified its precise bounds. Neither full text was seen by us or by the reviewer.

**The square grid.** The best density of a DET:LD in the square grid is between 12/23 [Sl] and 7/12, according to [JS3]; a preprint of Tsujimura [Ts] states the better lower bound 168/295. This does not contradict our bound, which is 1/2 for $`d=4`$; the square grid does not attain it.

**What we did not find.** In the sources listed below we did not find

- the lower bound $`3n/(d+2)`$ for DET:LD with $`d\ge4`$, or that it is best possible;
- the exact minimum over finite $`d`$-regular graphs for every large $`n`$, with the exceptional cases, for any of the three kinds.

This does not show that they are new. Neither we nor the reviewer could read the full text of [Sl]. According to [AG], that paper states the lower bound $`2/(d+3)`$ for the density of ordinary locating-dominating sets in infinite $`d`$-regular graphs. So it may also contain a general lower bound for DET:LD. Its abstract mentions only the square grid. The full texts of [JS4] and [JS5] may contain results for other degrees or for individual $`n`$.

On 2026-12-25 we searched arXiv, Crossref, DataCite (which covers Zenodo), the web, issues, pull requests and code on GitHub, the passages in which later papers cite [Sl] (from Semantic Scholar), and the earlier reports of this series. The reviewer made a separate search. We read the relevant parts of [AG], [JS1], [JS2], [JS3] and [SS].

**Infinite graphs.** Theorem 1 is about finite graphs. For infinite graphs, statements about densities need care: according to [AG], the bound $`2/(d+3)`$ fails for the infinite 3-regular tree with the usual definition of density by balls. We did not examine whether this matters for the statements about infinite trees quoted above.

**This series.** AMR-2026-054 and 058 treat the same questions for fault-tolerant identifying codes, and AMR-2026-064 treats identifying codes and ordinary locating-dominating sets without fault tolerance. Lemma 3 is also used there.

## 7 What is not shown

- *Small n.* We do not determine the minimum for $`n\lt6(d+2)^2`$, nor the number from which on the formula holds.
- *Connected graphs.* We do not show here that the minimum is attained by a connected graph.
- *A formal proof.* Nothing in this report has been checked in a proof assistant.

## 8 Provenance

- The choice of the problem, the proofs except that of Lemma 3, the programs and this text: Claude.
- The proof of Lemma 3 given here, the explicit chord in Section 3.1, the direct estimate of $`N`$ in Section 3.2, and the count of the nonzero degrees for DET:LD with $`d=4`$ in Section 4: Codex (ANS-637).

## References

- [AG] R. M. Sampaio, Identifying codes of Archimedean grids, arXiv:2610.32192 (2026).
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
