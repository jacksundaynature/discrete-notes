# Fault-tolerant identifying codes: sharp lower bounds in terms of the maximum degree

2026-12-24 (version 2). Version 2 adds a Lean proof of Theorem 1 (`lean/`). The theorems, the proofs in the text, the programs and the data are those of version 1.

> **Status.** AMR-2026-054. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed a working note in Japanese with the same theorems, proofs and constructions ([ANS-588](../../reviews/ANS-588-codex-codes-delta.md)). It found Theorems 1, 2 and 3, Lemma 5 and Corollary 4 proved, and checked the constructions with its own program. **This English text was written afterwards and was not reviewed, and Section 7.1 is new in it.** Theorem 1 is also proved in Lean 4 (folder `lean`, see Section 8); the Lean files were not reviewed. Theorems 2 and 3 are not formalized. The review calls the search of the literature incomplete. Not peer reviewed. No human has checked any proof, computation or citation. We could not read the paper [HKL], which contains a related bound (Section 7). Novelty is not claimed.

## Abstract

We consider three kinds of fault-tolerant identifying codes in graphs: redundant codes (one detector may be lost), error-detecting codes (one false negative is noticed) and error-correcting codes (one wrong report is corrected). For finite graphs with $`n`$ vertices and maximum degree at most $`\Delta`$ we prove that such codes have at least $`4n/(2\Delta+1)`$, $`18n/(6\Delta+7)`$ and $`15n/(5\Delta+3)`$ vertices, respectively. For every $`d\ge3`$ each of the three bounds is attained by infinitely many connected $`d`$-regular graphs. We also describe the codes with equality. For $`\Delta=3`$ the bounds are $`4/7`$, $`18/25`$ and $`5/6`$ of the vertices; the first and the third are theorems of Jean and Seo, and the second is Theorem 1 of the report AMR-2026-051. The proofs are short double counts.

## 1 Definitions and results

Graphs are finite and simple. $`N[v]`$ is the closed neighbourhood of $`v`$. For a set $`S`$ of vertices, the *detectors*, we write $`N_S[v]=N[v]\cap S`$, $`x_v=|N_S[v]|`$, $`s=|S|`$ and $`n=|V|`$. The symmetric difference is written $`\triangle`$. The set $`S`$ is

- a *redundant identifying code* (RED:IC) if $`x_v\ge2`$ for all $`v`$ and $`|N_S[u]\triangle N_S[v]|\ge2`$ for all $`u\ne v`$;
- an *error-detecting identifying code* (DET:IC) if $`x_v\ge2`$ for all $`v`$, and for all $`u\ne v`$ at least one of $`N_S[u]\setminus N_S[v]`$ and $`N_S[v]\setminus N_S[u]`$ has at least two elements;
- an *error-correcting identifying code* (ERR:IC) if $`x_v\ge3`$ for all $`v`$ and $`|N_S[u]\triangle N_S[v]|\ge3`$ for all $`u\ne v`$.

These are the characterizations given by Jean and Seo: [JS1, Theorem 2], [JS2, Theorem 2.1] and [JS3, Theorem 2.1]. We use them as definitions. Not every graph has such codes.

**Theorem 1.** Let $`G`$ be a graph with $`n`$ vertices and maximum degree at most $`\Delta`$, and let $`S`$ be a code of the given kind in $`G`$.

| Code | Lower bound for $`s`$ | The same bound | $`\Delta=3`$ |
|---|---|---|---|
| RED:IC | $`4n/(2\Delta+1)`$ | $`2n/(\Delta+\frac12)`$ | $`4n/7`$, known: [JS1, Theorem 11] |
| DET:IC | $`18n/(6\Delta+7)`$ | $`3n/(\Delta+\frac76)`$ | $`18n/25`$, known: [A, Theorem 1] |
| ERR:IC | $`15n/(5\Delta+3)`$ | $`3n/(\Delta+\frac35)`$ | $`5n/6`$, known: [JS3, Theorem 4.3] |

**Theorem 2.** For every $`d\ge3`$ and each of the three kinds there are infinitely many connected $`d`$-regular graphs with a code that attains the bound of Theorem 1 with $`\Delta=d`$.

So the three factors of $`n`$ are the exact minimum densities over all finite $`d`$-regular graphs. For $`d=3`$, graphs with equality were known before: [JS1] and [JS3] give infinite families for RED:IC and ERR:IC, and the project trureturing [T] gave one for DET:IC.

**Theorem 3.** Let $`S`$ be a code of the given kind in a graph with maximum degree at most $`\Delta`$, and let $`H`$ be the subgraph induced by $`S`$. Equality holds in Theorem 1 if and only if every detector has degree $`\Delta`$ in $`G`$ and the following is true.

- *RED:IC.* Every component of $`H`$ is a star $`K_{1,3}`$, and $`x_v=2`$ for every non-detector $`v`$.
- *DET:IC.* Every component of $`H`$ consists of a cycle of length $`2\ell`$ with $`\ell\ge3`$ and one pendant vertex at every second vertex of the cycle. Every non-detector $`v`$ has $`x_v\in\lbrace2,3\rbrace`$. The sets $`N_S[v]`$ of all vertices $`v`$ with $`x_v=2`$, detectors included, form a partition of $`S`$.
- *ERR:IC.* $`H`$ is obtained from a simple cubic graph, not necessarily connected, by subdividing every edge once, and $`x_v=3`$ for every non-detector $`v`$.

**Corollary 4.** If equality holds for a DET:IC, then $`n`$ is a multiple of $`6\Delta+7`$. For $`n\ge1`$ there is a cubic graph with $`n`$ vertices and a DET:IC of exactly $`\frac{18}{25}n`$ vertices if and only if $`n`$ is a positive multiple of 50.

For comparison, an ordinary identifying code in a graph of maximum degree $`\Delta`$ has at least $`2n/(\Delta+2)`$ vertices. This is a theorem of Karpovsky, Chakrabarty and Levitin; we cite it from [FP].

## 2 Proof of Theorem 1

Count the pairs $`(v,u)`$ with $`u\in N_S[v]`$ in two ways:

```math
\sum_{v\in V}x_v=\sum_{u\in S}(\deg u+1)\le(\Delta+1)s. \qquad\text{(1)}
```

A detector $`u`$ has degree $`x_u-1`$ in $`H`$. This degree is at least 1, because $`x_u\ge2`$.

### 2.1 Redundant codes

*Every component of $`H`$ has $`t\ge4`$ vertices.* The case $`t=1`$ contradicts $`x_u\ge2`$. If the component is an edge or a triangle, two adjacent vertices have the same set $`N_S`$. If it is a path with three vertices, the set $`N_S`$ of the middle vertex has only one element more than that of an end.

A component with $`t`$ vertices has at least $`t-1`$ edges. So the sum of $`x_u-2=\deg_H u-1`$ over its vertices is at least $`2(t-1)-t=t-2\ge t/2`$. Together, $`\sum_{u\in S}(x_u-2)\ge s/2`$. Since $`x_v\ge2`$ for the non-detectors, $`\sum_v x_v\ge2n+s/2`$. With (1), $`s(\Delta+\frac12)\ge2n`$. ∎

### 2.2 Error-detecting codes

(i) For two vertices with $`A=N_S[u]`$ and $`B=N_S[v]`$ the condition says $`\max(|A|,|B|)-|A\cap B|\ge2`$. In particular, if $`x_u=x_v=2`$ then $`A`$ and $`B`$ are disjoint. So the number $`n_2`$ of vertices $`v`$ with $`x_v=2`$ is at most $`s/2`$.

(ii) If $`u`$ and $`u'`$ are adjacent detectors, both sets contain $`u`$ and $`u'`$. By (i), $`x_u\ge4`$ or $`x_{u'}\ge4`$.

Call a detector *high* if $`x_u\ge4`$ and *low* if $`x_u\in\lbrace2,3\rbrace`$. Let $`h`$ be the number of high detectors and $`k_1,\dots,k_h\ge3`$ their degrees in $`H`$, with sum $`K`$. Let $`a`$ and $`b`$ be the numbers of low detectors with degree 1 and 2 in $`H`$. By (ii), low detectors are adjacent only to high detectors.

- $`a\le h`$. If two low detectors of degree 1 were adjacent to the same high detector $`c`$, their sets $`N_S`$ would have two elements each and share $`c`$, against (i).
- $`a+2b\le K`$. The left side counts the edges between low and high detectors.

Hence $`s=h+a+b\le h+\frac a2+\frac K2\le\frac32h+\frac12K`$. Let $`E=\sum(x_u-3)`$ over the high detectors, so $`E=K-2h`$. Because $`K\ge3h`$,

```math
3E-s\ \ge\ 3K-6h-\tfrac32h-\tfrac12K\ =\ \tfrac52(K-3h)\ \ge\ 0 ,
```

that is, $`E\ge s/3`$. All vertices other than the $`n_2`$ vertices with $`x_v=2`$ have $`x_v\ge3`$. Therefore

```math
\sum_{v}x_v\ \ge\ 3n-n_2+E\ \ge\ 3n-\tfrac s2+\tfrac s3\ =\ 3n-\tfrac s6 .
```

With (1), $`s(\Delta+\frac76)\ge3n`$. ∎

### 2.3 Error-correcting codes

If two adjacent detectors both had $`x=3`$, their sets would share two elements and the symmetric difference would have at most $`6-4=2`$ elements. So detectors with $`x=3`$ are adjacent only to detectors with $`x\ge4`$. Let $`b`$ be the number of the former and $`h`$ that of the latter, with degrees $`k_1,\dots,k_h\ge3`$ in $`H`$ and sum $`K`$. Then $`2b\le K`$, so $`s=h+b\le h+\frac K2`$. Now $`\sum_{u\in S}(x_u-3)=K-2h`$, and

```math
5(K-2h)-2s\ \ge\ 5K-10h-2h-K\ =\ 4(K-3h)\ \ge\ 0 .
```

So $`\sum_{u\in S}(x_u-3)\ge\frac25s`$. Non-detectors have $`x_v\ge3`$, hence $`\sum_vx_v\ge3n+\frac25s`$. With (1), $`s(\Delta+\frac35)\ge3n`$. ∎

## 3 Proof of Theorem 3 and Corollary 4

Equality in Theorem 1 holds if and only if it holds in every step of the proof. In (1) this means that all detectors have degree $`\Delta`$.

*RED:IC.* Non-detectors have $`x_v=2`$. Each component of $`H`$ has $`t-2=t/2`$, so $`t=4`$, and it has $`t-1=3`$ edges, so it is a tree. The path with four vertices is impossible: the set of an end has one element less than that of its neighbour and is contained in it. The star $`K_{1,3}`$ remains.

*DET:IC.* Non-detectors have $`x_v\le3`$, and $`n_2=s/2`$, $`K=3h`$, $`a=h`$ and $`a+2b=K`$. So all $`k_i`$ are 3. By the last equation, no two high detectors are adjacent. By $`a=h`$, every high detector has exactly one neighbour of degree 1 in $`H`$, and therefore two neighbours of degree 2. Both neighbours of a detector of degree 2 are high. So in a component, high detectors and detectors of degree 2 alternate on a cycle of length $`2\ell`$, and each high detector has one pendant neighbour. The case $`\ell=1`$ does not occur in a simple graph. For $`\ell=2`$, the two detectors of degree 2 would be adjacent to the same two high detectors. Their sets have three elements and share two, against (i). Finally, the sets $`N_S[v]`$ with $`x_v=2`$ are pairwise disjoint and there are $`s/2`$ of them, so they form a partition of $`S`$.

*ERR:IC.* Non-detectors have $`x_v=3`$, all $`k_i`$ are 3, and $`2b=K=3h`$. So no two detectors with $`x=4`$ are adjacent, and every detector of degree 2 in $`H`$ joins two of them. If two detectors of degree 2 joined the same pair, their sets would have symmetric difference 2. So $`H`$ is a simple cubic graph with every edge subdivided once.

Conversely, under the conditions of the theorem all these steps are equalities. ∎

*Corollary 4.* Equality means $`s/n=18/(6\Delta+7)`$. The number $`6\Delta+7`$ is odd and leaves the remainder 1 modulo 3, so it is coprime to 18 and divides $`n`$. For a cubic graph, $`n`$ is also even, so $`50\mid n`$. For every multiple $`50m`$ there is a graph with equality by [T] and [A, Theorem 1]. ∎

## 4 A lemma on families of triples

In the constructions the detectors are arranged in *layers*. A layer is a copy of the cyclic group $`\mathbb Z_g`$, and $`g`$ is large. A pair of detectors has a *type*: the two layers and the difference of the positions, up to sign if the layers are equal. A family of sets is *invariant* if it is invariant under adding the same number to all positions.

**Lemma 5.** Let $`L_1,\dots,L_k`$ be layers and $`r_1,\dots,r_k\ge0`$ integers. Let $`R=\sum r_j`$, let $`\sigma\in\lbrace0,1,2\rbrace`$ be the remainder of $`R`$ modulo 3, and suppose that at least $`\sigma`$ of the $`r_j`$ are positive. Let a set of forbidden types of pairs be given whose size is bounded independently of $`g`$ and which contains no pair in one layer with difference $`\pm g/3`$. If $`3\mid g`$ and $`g`$ is large enough, there is an invariant family of $`Rg/3`$ triples of detectors such that every point of $`L_j`$ lies in exactly $`r_j`$ triples, two different triples share at most one point, and no triple contains a pair of a forbidden type.

*Proof.* Choose $`\sigma`$ layers with $`r_j\ge1`$. In each of them take the $`g/3`$ triples $`\lbrace i,\,i+g/3,\,i+2g/3\rbrace`$, and reduce $`r_j`$ by 1. The sum of the remaining numbers is a multiple of 3. Write each layer $`L_j`$ as often as its remaining number says, and divide this list into groups of three. For a group $`(L,L',L'')`$ take the $`g`$ translates of a triple with the positions $`0`$, $`p`$, $`q`$ in these layers. We choose the groups one after the other, and in each group first $`p`$, then $`q`$. The three types of pairs that arise must be different from each other, from all types used before and from the forbidden ones, and a pair within one layer must not have the difference $`0`$ or $`g/2`$. This excludes a number of values of $`p`$, and then of $`q`$, that is bounded independently of $`g`$. So the choice is possible for large $`g`$. The $`g`$ translates of the triple are different from each other, because otherwise the triple would be a set $`\lbrace i,i+g/3,i+2g/3\rbrace`$ in one layer and its three types would be equal. If two different triples shared two points, one type would have been used twice. ∎

## 5 Proof of Theorem 2

We describe a graph by $`H`$ and by the sets $`N_S[v]`$ of the non-detectors $`v`$. Each non-detector is joined to the detectors in its set. Let $`m_k`$ be the number of non-detectors whose set has $`k`$ elements. We join these by the edges of a $`(d-k)`$-regular circulant graph. It exists if $`m_k`$ is even and larger than $`d-k`$. These edges do not change any set $`N_S[v]`$, so they do not matter for the conditions on the code. In each case we check that the detectors have degree $`d`$, that $`S`$ is a code and that $`n/s`$ has the right value.

**RED:IC.** Let $`h\ge d+1`$ be even. The detectors are $`c_i`$ and $`l^0_i,l^1_i,l^2_i`$ for $`i\in\mathbb Z_h`$. In $`H`$, $`c_i`$ is adjacent to $`l^0_i,l^1_i,l^2_i`$. The sets of the non-detectors are the pairs

- $`\lbrace c_i,l^0_{i+t}\rbrace`$ for $`1\le t\le d-3`$, and $`\lbrace l^1_i,l^2_{i+j}\rbrace`$ for $`0\le j\le d-3`$,
- $`\lbrace l^0_i,l^1_{i+1}\rbrace`$ and $`\lbrace l^0_i,l^2_i\rbrace`$.

A vertex $`c_i`$ has degree $`3+(d-3)`$, and each $`l^j_i`$ has degree $`1+(d-1)`$. The pairs differ from each other and from the sets $`\lbrace c_i,l^j_i\rbrace`$ of the detectors $`l^j_i`$. Two different pairs have symmetric difference at least 2, so do a pair and a set with four elements, and the sets $`N_S[c_i]`$ are disjoint. There are $`(2d-3)h`$ non-detectors, so $`n=(2d+1)h`$ and $`s=4h`$. The graph is connected: $`l^0_i`$ and $`l^1_{i+1}`$ have a common neighbour, which links the stars with the centres $`c_i`$ and $`c_{i+1}`$.

**DET:IC.** For $`d=3`$ see [T] and [A, Theorem 1]. Let $`d\ge4`$, let $`h`$ be a large multiple of 12, and let the detectors be $`c_i,a_i,m_i`$ for $`i\in\mathbb Z_h`$. The edges of $`H`$ are $`c_ia_i`$, $`c_im_i`$ and $`c_im_{i+1}`$. The sets of the non-detectors are

- the $`h/2`$ pairs $`\lbrace m_i,m_{i+h/2}\rbrace`$, and
- the triples from Lemma 5 with $`g=h`$, the numbers $`d-3`$, $`d-1`$, $`d-3`$ for the layers of $`c`$, $`a`$, $`m`$, and as forbidden types those of the pairs above and of all pairs contained in a set $`N_S[u]`$ with $`u\in S`$.

Here $`R=3d-7`$ and $`\sigma=2`$, and all three numbers are positive. Forbidden pairs within one layer have the differences $`\pm1`$ or $`h/2`$, so the lemma applies. The degrees are $`3+(d-3)`$ for $`c_i`$, $`1+(d-1)`$ for $`a_i`$ and $`2+1+(d-3)`$ for $`m_i`$. The sets with two elements are $`\lbrace a_i,c_i\rbrace`$ and $`\lbrace m_i,m_{i+h/2}\rbrace`$. The sets with three elements are $`\lbrace m_i,c_{i-1},c_i\rbrace`$ and the triples of the lemma. The sets with four elements are $`\lbrace c_i,a_i,m_i,m_{i+1}\rbrace`$. We check (i) of Section 2.2:

- two sets with two elements are disjoint;
- a set with three elements shares at most one point with another set with two or three elements;
- a set with four elements shares at most two points with any other set.

There are $`(3d-7)h/3`$ triples, so $`n=3h+\frac h2+\frac{(3d-7)h}3=\frac{(6d+7)h}6`$, and $`s=3h`$. The numbers $`h/2`$ and $`(3d-7)h/3`$ are even because $`12\mid h`$. The vertices $`c_i`$ and $`m_i`$ lie on one cycle and $`a_i`$ is adjacent to $`c_i`$, so the graph is connected.

**ERR:IC.** Let $`g`$ be a large multiple of 6 and $`(e_0,e_1,e_2)=(0,1,3)`$. The detectors are $`c_i,c'_i`$ and $`m^t_i`$ for $`i\in\mathbb Z_g`$ and $`t=0,1,2`$. In $`H`$, $`m^t_i`$ is adjacent to $`c_i`$ and $`c'_{i+e_t}`$. The sets of the non-detectors are the triples from Lemma 5 with the number $`d-3`$ for the layers of $`c`$ and $`c'`$ and $`d-2`$ for the three layers of $`m^t`$. The forbidden types are those of all pairs contained in a set $`N_S[u]`$ with $`u\in S`$; no such pair lies in one layer. Here $`R=5d-12`$, and at least three of the numbers are positive. The degrees are $`3+(d-3)`$ and $`2+(d-2)`$. The sets have three or four elements.

- Two sets with three elements share at most one point. For $`m^t_i`$ and $`m^u_j`$ this holds because $`e_0,e_1,e_2`$ are different. The symmetric difference has at least 4 elements.
- A set with three and a set with four elements share at most two points. The symmetric difference has at least 3 elements.
- Two sets with four elements share at most one point.

There are $`(5d-12)g/3`$ non-detectors, an even number, so $`n=5g+\frac{(5d-12)g}3=\frac{(5d+3)g}3`$, and $`s=5g`$. The graph $`H`$ is connected, because $`c_i`$ is joined by paths to $`c'_i`$ and $`c'_{i+1}`$, and every non-detector is adjacent to a detector. ∎

## 6 Computations

No computation is used in the proofs. The checks are exact and were run on 2026-12-24.

- *Graphs with equality.* For every $`d`$ from 3 to 16 and each of the three kinds, `programs/dump.py` builds one graph as in Section 5 and stores it in `data/extremal.json`. For error-detecting codes the program divides each layer into two, so that $`d=3`$ is covered too. The 42 graphs have at most 824 vertices. A separate program, `programs/check_extremal.py`, checks for all pairs of vertices that they are simple, connected and $`d`$-regular, that the sets are codes, and that equality holds. As a control it removes one detector; then all 42 sets fail.
- *The construction as written.* `programs/check_text.py` was written from the text of Sections 4 and 5 without using the other programs. For $`d\le12`$ it builds the graphs for all three kinds (for error-detecting codes with $`d\ge4`$) and checks the same properties, with the same control. The reviewer also wrote a program for the constructions of Section 5 and checked graphs for $`d\le8`$ (ANS-588).
- *Theorem 3.* `programs/structure.py` confirms the described structure for these 42 graphs and for the graph with 50 vertices in [A]. We also ran it on the graph with 50 vertices in the Lean file of [T], with the same result. That file is not included here; the README says how to repeat the check.
- *Attempts to violate Theorem 1.* `programs/attack.py` takes random graphs with 8 to 19 vertices and maximum degree 3, 4 or 5, regular or not. It tests the bounds and the intermediate inequalities on 188 minimal codes and on codes of minimum size found with an integer programming solver. No violation was found. This is a weak test for error-detecting and error-correcting codes: there were only 30 minimum codes of each kind, and none attained the bound. For redundant codes and $`\Delta=3`$ the bound $`4/7`$ was reached.

The checks together take about 6 seconds on an Apple M4 Max.

## 7 Earlier work and searches

**Known cases.** For cubic graphs, the bounds for redundant and error-correcting codes and graphs attaining them are due to Jean and Seo [JS1, JS3]. Cubic graphs with error-detecting codes of density $`18/25`$ are due to trureturing [T]. The matching lower bound was proved in our earlier report [A] by a longer argument.

**The bound $`2n/(\Delta+1)`$.** Counting only the condition $`x_v\ge2`$ gives at least $`2n/(\Delta+1)`$ detectors for the first two kinds of codes. For $`\Delta=4`$ this is $`2n/5`$. This value appears in [JS1, Theorem 10] as a lower bound for redundant codes in tori $`C_i\square C_j`$, and in the Lean version of that paper [F] for all finite graphs of maximum degree at most 4. Theorem 1 gives the stronger bound $`4n/9`$.

### 7.1 Robust identifying codes

Honkala, Karpovsky and Levitin [HKL] study robust identifying codes. **We could not read their paper.** The following two statements come from the review ANS-588. The reviewer found the passages in text of the manuscript shown by a search engine, and could not open the full paper either.

- Definition 2 of [HKL] requires $`x_v\ge t+1`$ for all $`v`$ and $`|N_S[u]\triangle N_S[v]|\ge2t+1`$ for all $`u\ne v`$.
- For $`t=1`$, Theorem 11 of [HKL] says that such a code in a $`d`$-regular graph with $`n`$ vertices has at least $`30n/(10d+11)`$ vertices. The proof there also uses classes of low and high detectors and counts incidences.

So a lower bound in terms of the degree, for a closely related kind of code and with a similar method, was known since 2006. For $`t=1`$ we call these codes *1-robust*. They need $`x_v\ge2`$, while an ERR:IC needs $`x_v\ge3`$. The definitions give

```math
\text{ERR:IC}\ \Rightarrow\ \text{1-robust}\ \Rightarrow\ \text{DET:IC}\ \Rightarrow\ \text{RED:IC},
```

because a symmetric difference of at least 3 elements has at least 2 elements on one side. Written with the numerator 3, the bounds for the first three are $`3n/(d+\frac35)`$, $`3n/(d+\frac{11}{10})`$ and $`3n/(d+\frac76)`$. So the bound of [HKL] also holds for error-correcting codes, but the bound in Theorem 1 is larger. It does not apply to error-detecting or redundant codes, because these need not be 1-robust. In the other direction, our bound for DET:IC holds for 1-robust codes, but is smaller than the bound of [HKL].

*The same number from Section 2.* As a check of the second statement we derive its bound with our method, for maximum degree at most $`\Delta`$. This derivation was not reviewed. Let $`S`$ be 1-robust, and use the notation of Section 2.2. Sets $`N_S[v]`$ with two elements are disjoint, so $`n_2\le s/2`$. If two adjacent detectors both had $`x\le3`$, the symmetric difference would have at most 2 elements; so low detectors are adjacent only to high ones. The set of a low detector of degree 1 in $`H`$ is contained in the set of its neighbour $`c`$, so $`x_c\ge5`$. Two such detectors cannot have the same neighbour, because their sets are disjoint. Hence $`a`$ is at most the number of high detectors with $`k_i\ge4`$, which is at most $`K-3h`$. With $`a+2b\le K`$ and $`E=K-2h`$ we get $`5E-2s\ge4(K-3h)-a\ge0`$. Therefore $`\sum_vx_v\ge3n-\frac s2+\frac25s=3n-\frac s{10}`$, and (1) gives $`s\ge30n/(10\Delta+11)`$.

Ray and others [R] call a code $`r`$-robust if every symmetric difference has at least $`2r+1`$ elements (Definition 1 and Theorem 3 there). This is again different from the three kinds of codes above. We read the authors' version of [R] and saw no lower bound in terms of the degree.

### 7.2 Searches

On 2026-12-24 we searched issues and pull requests on GitHub, DataCite (which covers Zenodo), arXiv, Crossref, the web, and the earlier reports of this series, for the three kinds of codes and for fault-tolerant and robust identifying codes together with "regular graphs", "maximum degree" and "lower bound". We found no bound for general $`\Delta`$ for any of the three kinds. Before publication we also searched code on GitHub; this gave [F] and pages on the cubic case, but no bound for general $`\Delta`$ either. After the first searches we had not found the bound of [HKL]; it was pointed out by the reviewer. The searches were not exhaustive, and we do not claim that the results are new.

## 8 What is not proved

- *Infinite graphs.* All statements are about finite graphs.
- *Smallest graphs with equality.* For $`d\ge4`$ we did not look for the smallest number of vertices.
- *Other numbers of vertices.* If the bound is not an integer or is not attained, we do not know the minimum.
- *Which structures extend.* Theorem 3 describes the codes with equality but does not count them.
- *Formal proofs.* Only Theorem 1 is proved in Lean 4 with Mathlib, in the folder `lean`, without `sorry` and with the standard axioms only. Theorems 2 and 3, Corollary 4, Lemma 5 and Section 7.1 are not formalized. The Lean definitions of the three kinds of codes are those of Section 1, that is, the characterizations of Jean and Seo; their equivalence with the original definitions is not proved in Lean. For redundant codes the Lean proof takes another route than Section 2.1: it does not use the components of $`H`$, but that a detector with $`x_v=2`$ has no neighbouring detector with $`x_v\le3`$. For the other two kinds it is the count of Sections 2.2 and 2.3, written vertex by vertex.

## 9 Provenance

- The choice of the problem, the proofs, the constructions, the programs, the derivation in Section 7.1 and this text: Claude.
- The Lean proof of Theorem 1 (version 2): Claude.
- The characterizations of the codes and the cubic cases for redundant and error-correcting codes: Jean and Seo.
- Cubic graphs with error-detecting codes of density $`18/25`$: trureturing.
- Review of the working note, a separate program for the constructions of Section 5, and the statements about [HKL] in Section 7.1: Codex (ANS-588).

## References

- [A] Error-detecting identifying codes: the minimum density in cubic graphs and in four infinite grids, AMR-2026-051, 2026. [paper.md](../error-detecting-identifying-codes/paper.md).
- [F] google-deepmind/formal-papers-2021, folder `arxiv/2112.01685`, a formalization of [JS1] in Lean 4, 2026. <https://github.com/google-deepmind/formal-papers-2021/tree/main/arxiv/2112.01685>. Read at commit `44d59df0aa601f2129f6a1eab8d44caedfddbccc`. The bound is the theorem `two_mul_card_le_five_mul_card_of_maxDeg_le_four`.
- [FP] F. Foucaud, G. Perarnau, Bounds for identifying codes in terms of degree parameters, *Electronic Journal of Combinatorics* 19 (2012), P32, arXiv:1103.3756.
- [HJL] O. Hudry, V. Junnila, A. Lobstein, On Iiro Honkala's contributions to identifying codes, *Fundamenta Informaticae* 191 (2024), 165–196, arXiv:2402.08264v3.
- [HKL] I. Honkala, M. G. Karpovsky, L. B. Levitin, On robust and dynamic identifying codes, *IEEE Transactions on Information Theory* 52 (2006), 599–612, <https://doi.org/10.1109/TIT.2005.862097>. Not seen by us.
- [JS1] D. C. Jean, S. J. Seo, Fault-tolerant identifying codes in special classes of graphs, arXiv:2112.01685 (2021).
- [JS2] D. C. Jean, S. J. Seo, Optimal error-detection system for identifying codes, arXiv:2208.06052v1 (2022).
- [JS3] D. C. Jean, S. J. Seo, Error-correcting identifying codes, arXiv:2204.11362 (2022).
- [R] S. Ray, R. Ungrangsi, F. De Pellegrini, A. Trachtenberg, D. Starobinski, Robust location detection in emergency sensor networks, *Proceedings of INFOCOM 2003*, 1044–1053, <https://doi.org/10.1109/INFCOM.2003.1208941>. Authors' version: <https://people.bu.edu/staro/robust-location.pdf>.
- [T] trureturing, A connected cubic counterexample to Jean–Seo Conjecture 1, October 2026. Issue: <https://github.com/the-omega-institute/trureturing/issues/19618>. Pull request with the Lean proof: <https://github.com/the-omega-institute/trureturing/pull/19719>.

## Changes

- 2026-12-26 (correction, no new version), after an audit by OpenAI Codex ([ANS-793](../../reviews/ANS-793-codex-audit-048.md)): the second sentence of Corollary 4 is restricted to $`n\ge1`$, because the empty graph satisfies the conditions trivially. The proof is unchanged.
- 2026-12-24 (version 2): Lean proof of Theorem 1 (`lean/`); the statements about it in the status note, in Sections 8 and 9, and in `README.md`.
- 2026-12-24 (version 1): first version.
