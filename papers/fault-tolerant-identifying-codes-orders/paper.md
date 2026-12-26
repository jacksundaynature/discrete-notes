# The minimum size of fault-tolerant identifying codes in regular graphs with a given number of vertices

2026-12-25 (version 3). Version 3 extends the Lean proof (`lean/`) to Theorem 3 for the $`n`$ in its first table and to the cases $`n=4,6`$ in the column "Small $`n`$" of Theorem 2; the theorems and their proofs in the text are unchanged. Version 2 (2026-12-24) settles all $`n`$ for $`d=4,5`$ (Theorem 3) and adds Theorems 7 and 8 on how large $`n`$ has to be, with Sections 6 to 8. It also adds a Lean proof of Theorem 1 (a) and of the main rows of Theorem 2 (`lean/`). Theorems 1 and 2, Lemmas 4 to 6 and their proofs are those of version 1.

> **Status.** AMR-2026-058. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed a working note in Japanese with the contents of version 1 ([ANS-595](../../reviews/ANS-595-codex-codes-n.md)). It found Theorems 1 (a) and 2, the part of Theorem 3 contained in version 1, and Lemmas 4 and 5 proved, and verified the graphs with its own program. It found a gap in our proof of Lemma 6, on which Theorem 1 (b) depends, and gave a complete repair. **The proof of Lemma 6 below is the reviewer's.** With it the review calls Theorem 1 (b) proved. Two further reviews are about working notes in Japanese with the new results of version 2. [ANS-603](../../reviews/ANS-603-codex-codes-small.md) found the small cases of Theorem 3 (computer-assisted), Lemmas 10 and 12, a bound $`n_0(d)\le23d^2`$ and the asymptotic form $`n_0(d)=(\frac23+o(1))d^2`$ proved. [ANS-606](../../reviews/ANS-606-codex-codes-red.md) found Theorem 7 with Lemma 9 and the construction in Section 7, and Theorem 8 (b) with the error term $`O(d)`$, proved. [ANS-614](../../reviews/ANS-614-codex-058v2-confirm.md) compared this English text with the reviewed notes and found the new statements and proofs correct, including two points that are not in the notes: the constant 17 in Theorem 8 (a) and the remark on connected graphs in Section 7. After that only the passages on Lean and small wording were changed. Theorem 1 (a), Lemma 5, Theorem 2 without the value 7 for DET:IC and $`n=8`$, and Theorem 3 for the $`n`$ in its first table are also proved in Lean 4 (folder `lean`, see Section 10); the Lean files and the passages on them were not reviewed. Nothing else in this report is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed.

## Abstract

The report AMR-2026-054 gives lower bounds for the size of redundant, error-detecting and error-correcting identifying codes in graphs with $`n`$ vertices and maximum degree at most $`\Delta`$. They are attained by some $`\Delta`$-regular graphs, but only for special values of $`n`$. Here we ask for the smallest size of such a code over all $`d`$-regular graphs with exactly $`n`$ vertices. For every $`d\ge3`$ and all large $`n`$ with $`nd`$ even, it is the bound rounded up to an integer, except for a few residue classes of $`n`$, in which it is larger by one. We determine these classes. The proof writes the difference between $`|S|`$ and the bound as an exact sum of nonnegative terms. For $`d=3,4,5`$ we find the answer for every $`n`$. We also ask from which number $`n_0(d)`$ on the formula holds. For redundant codes we determine $`n_0(d)`$ for every $`d`$; it is the first admissible $`n`$ after $`d(2d+1)/4`$, with a small change if $`d\equiv7\pmod8`$ and exceptions for $`d=3,4,7`$. For the other two kinds $`n_0(d)=\frac23d^2+O(d)`$.

## 1 Definitions and results

We use the notation of [B]. Graphs are finite and simple. For a set $`S`$ of vertices, the *detectors*, let $`N_S[v]=N[v]\cap S`$, $`x_v=|N_S[v]|`$, $`s=|S|`$ and $`n=|V|`$. The set $`S`$ is

- a *redundant identifying code* (RED:IC) if $`x_v\ge2`$ for all $`v`$ and $`|N_S[u]\triangle N_S[v]|\ge2`$ for all $`u\ne v`$;
- an *error-detecting identifying code* (DET:IC) if $`x_v\ge2`$ for all $`v`$, and for all $`u\ne v`$ at least one of $`N_S[u]\setminus N_S[v]`$ and $`N_S[v]\setminus N_S[u]`$ has at least two elements;
- an *error-correcting identifying code* (ERR:IC) if $`x_v\ge3`$ for all $`v`$ and $`|N_S[u]\triangle N_S[v]|\ge3`$ for all $`u\ne v`$.

These are the characterizations of Jean and Seo [JS1, JS2, JS3].

Let $`p/q`$ be $`4/(2d+1)`$ for RED:IC, $`18/(6d+7)`$ for DET:IC and $`15/(5d+3)`$ for ERR:IC. By [B, Theorem 1], a code in a graph with $`n`$ vertices and maximum degree at most $`d`$ has $`s\ge pn/q`$. (That theorem also has a proof in Lean 4, see [B].) We call the integer $`\delta=qs-pn\ge0`$ the *slack*. Let $`s_0=\lceil pn/q\rceil`$, and let $`\delta_0=qs_0-pn`$, so $`0\le\delta_0<q`$. We call $`n`$ *exceptional* in the following cases.

| Code | $`n`$ is exceptional if |
|---|---|
| RED:IC | $`d`$ is odd and $`\delta_0=1`$, or $`d=3`$ and $`\delta_0=3`$ |
| DET:IC | $`\delta_0=1`$ |
| ERR:IC | $`\delta_0\in\lbrace1,3\rbrace`$ |

Let $`F(d,n)=s_0+1`$ if $`n`$ is exceptional and $`F(d,n)=s_0`$ otherwise. If $`d`$ is odd and $`n`$ is even, the slack of an ERR:IC is even, so there are no exceptional $`n`$ in this case.

**Theorem 1.** Let $`d\ge3`$, and consider one of the three kinds of codes.

- (a) Every code in a graph with $`n`$ vertices and maximum degree at most $`d`$ has at least $`F(d,n)`$ vertices.
- (b) There is a number $`n_0(d)`$ such that for every $`n\ge n_0(d)`$ with $`nd`$ even there is a connected $`d`$-regular graph with $`n`$ vertices and a code of exactly $`F(d,n)`$ vertices.

**Theorem 2** (cubic graphs; the constructions are computer-assisted). For even $`n`$, the minimum size of a code over all cubic graphs with $`n`$ vertices is as follows.

| Code | Minimum size | Larger by one if | Small $`n`$ |
|---|---|---|---|
| RED:IC, $`n\ge8`$ | $`\lceil4n/7\rceil`$ | $`n\equiv8`$ or $`12\pmod{14}`$ | 6 for $`n=6`$; no code for $`n=4`$ |
| DET:IC, $`n\ge10`$ | $`\lceil18n/25\rceil`$ | $`n\equiv18\pmod{50}`$ | 7 for $`n=8`$; no code for $`n\le6`$ |
| ERR:IC, $`n\ge8`$ | $`\lceil5n/6\rceil`$ | never | no code for $`n\le6`$ |

In the ranges of the first column the minimum is attained by a connected graph.

For redundant codes and $`n\le20`$ these values were known: Jean and Seo computed the least size over all connected cubic graphs [JS1, Table 2]. Their values $`6,6,8,8,10,11,12`$ for $`n=8,10,\dots,20`$ agree with Theorem 2, including the exceptional cases $`n=8`$ and $`n=12`$. Their value for $`n=6`$ is 6.

**Theorem 3** (computer-assisted). For $`d=4`$ and $`d=5`$ the minimum size over all $`d`$-regular graphs with $`n`$ vertices is $`F(d,n)`$ for the following $`n`$, where $`n`$ is even if $`d=5`$.

| Code | $`d=4`$ | $`d=5`$ |
|---|---|---|
| RED:IC | $`n\ge11`$ | $`n\ge14`$ |
| DET:IC | $`n\ge11`$ | $`n\ge20`$ |
| ERR:IC | $`n\ge13`$ and $`n=10,11`$ | $`n\ge16`$ and $`n=12`$ |

For the other $`n`$ it is larger than $`F(d,n)`$, or there is no code:

| Code | $`d=4`$ | $`d=5`$ |
|---|---|---|
| RED:IC | $`6,7,6,5,6`$ for $`n=6,7,8,9,10`$; no code for $`n=5`$ | $`8,5,6`$ for $`n=8,10,12`$; no code for $`n=6`$ |
| DET:IC | $`8,7`$ for $`n=9,10`$; no code for $`n\le8`$ | $`8,7,8,9,10`$ for $`n=10,12,14,16,18`$; no code for $`n\le8`$ |
| ERR:IC | $`8,9`$ for $`n=9,12`$; no code for $`n\le8`$ | $`8,9`$ for $`n=10,14`$; no code for $`n\le8`$ |

So the minimum size is not monotone in $`n`$.

For each kind of code let $`n_0(d)`$ be the least number such that for every $`n\ge n_0(d)`$ with $`nd`$ even some $`d`$-regular graph with $`n`$ vertices has a code of size $`F(d,n)`$. If $`d`$ is odd, we also require that $`n_0(d)`$ itself is even; without this convention the values for odd $`d`$ would be smaller by one. By Theorem 1 (a) this is then the minimum size, and by Theorem 1 (b) $`n_0(d)`$ exists. Theorems 2 and 3 give the values for $`d=3,4,5`$: they are $`8,11,14`$ for RED:IC, $`10,11,20`$ for DET:IC and $`8,13,16`$ for ERR:IC.

**Theorem 7** (RED:IC; computer-assisted for small $`d`$). Let $`d\ge5`$ and $`d\ne7`$. If $`d\equiv7\pmod8`$, then $`n_0(d)=(d(2d+1)-1)/4`$. Otherwise $`n_0(d)`$ is the least $`n`$ with $`nd`$ even and $`n>d(2d+1)/4`$. Moreover $`n_0(7)=24`$, $`n_0(4)=11`$ and $`n_0(3)=8`$.

**Theorem 8** (DET:IC and ERR:IC). For both kinds

- (a) $`n_0(d)\le17d^2`$ for all $`d\ge3`$;
- (b) $`n_0(d)=\frac23d^2+O(d)`$ as $`d\to\infty`$.

The upper bound in (b) uses a theorem of Glock, Kühn, Lo and Osthus on decompositions of graphs into triangles [GKLO], and its constant is not explicit. The other parts are elementary.

Theorem 2 answers a question left open in [A] and [B]: what happens for error-detecting codes in cubic graphs if $`n`$ is not a multiple of 50. It also explains the case $`n=18`$, which needed a separate argument in [A].

For $`d=3`$, connected cubic graphs with $`50t`$ vertices and error-detecting codes of $`36t=18\cdot50t/25`$ vertices, for every $`t\ge1`$, were given before this work by the project trureturing [T] (issue 19618, 20 October 2026); see also [A].

## 2 The slack as a sum

Let $`G`$ be a graph with $`n`$ vertices and maximum degree at most $`\Delta`$, and let $`S`$ be a code. In the formulas for $`q`$ we write $`\Delta`$ for $`d`$. Let $`H`$ be the subgraph induced by $`S`$, and

- $`D=\sum_{u\in S}(\Delta-\deg u)`$;
- $`X=\sum(x_v-2)`$ for RED:IC and $`X=\sum\max(x_v-3,0)`$ for the other two kinds, the sums over the non-detectors $`v`$.

Counting pairs in two ways gives $`\sum_vx_v=(\Delta+1)s-D`$. For DET:IC and ERR:IC, a detector is *high* if its degree $`x_u-1`$ in $`H`$ is at least 3, and *low* otherwise. Let $`h`$ be the number of high detectors, $`K`$ the sum of their degrees in $`H`$, $`e`$ the number of edges of $`H`$ between high detectors, $`a`$ the number of detectors of degree 1 in $`H`$ and $`n_2`$ the number of vertices $`v`$ of $`G`$ with $`x_v=2`$.

**Lemma 4.** The slack is

```math
\begin{aligned}
\text{RED:IC:}\quad&\delta=2D+2X+\sum_C(4e_C-3t_C),\\
\text{DET:IC:}\quad&\delta=6D+3(s-2n_2)+5(K-3h)+(h-a)+2e+6X,\\
\text{ERR:IC:}\quad&\delta=5D+4(K-3h)+2e+5X,
\end{aligned}
```

where $`C`$ runs over the components of $`H`$, and $`t_C`$ and $`e_C`$ are the numbers of vertices and edges of $`C`$. All terms are nonnegative integers.

*Proof.* RED:IC. We have $`\sum_vx_v=2n+X+\sum_{u\in S}(x_u-2)=2n+X+\sum_C(2e_C-t_C)`$. Insert this into $`\delta=2(\Delta+1)s-s-4n`$ and use $`s=\sum_Ct_C`$. By [B, Section 2.1], $`t_C\ge4`$. If $`e_C=t_C-1+j`$ with $`j\ge0`$, then $`4e_C-3t_C=t_C-4+4j\ge0`$.

DET:IC. By [B, Section 2.2], low detectors are adjacent only to high detectors, $`n_2\le s/2`$ and $`a\le h`$. Let $`b`$ be the number of low detectors of degree 2 in $`H`$. Then $`a+2b=K-2e`$ and $`s=h+a+b`$, so $`2s=2h+a+K-2e`$. Moreover $`(\Delta+1)s-D=3n-n_2+(K-2h)+X`$. Insert this into $`\delta=6(\Delta+1)s+s-18n`$ to get $`\delta=s+6D-6n_2+6K-12h+6X`$. On the other hand, the formula for $`2s`$ gives

```math
3(s-2n_2)+5(K-3h)+(h-a)+2e=s-6n_2+6K-12h .
```

ERR:IC. By [B, Section 2.3], low detectors have degree 2 in $`H`$ and are adjacent only to high detectors. If $`b`$ is their number, $`2b=K-2e`$, so $`2s=2h+K-2e`$. Moreover $`(\Delta+1)s-D=3n+(K-2h)+X`$. Insert both into $`\delta=5(\Delta+1)s-2s-15n`$. ∎

## 3 Proof of Theorem 1 (a)

A code with $`s<s_0`$ would have $`\delta<0`$. We show that a code with $`s=s_0`$ does not exist if $`n`$ is exceptional, that is, that the exceptional values of $`\delta`$ do not occur.

*DET:IC, $`\delta=1`$.* Since $`\delta\equiv(6\Delta+7)s\equiv s\pmod2`$, $`s`$ is odd. So $`s-2n_2\ge1`$ and $`\delta\ge3`$, a contradiction.

*ERR:IC, $`\delta\in\lbrace1,3\rbrace`$.* By Lemma 4, $`\delta`$ is a sum of numbers 2, 4 and 5. This is impossible for 1 and 3.

*RED:IC, $`\Delta`$ odd, $`\delta=1`$.* Then $`D=X=0`$, one component of $`H`$ has $`4e_C-3t_C=1`$ and all others have 0. By the formula $`t_C-4+4j`$, one component has 5 vertices and all others have 4. So $`s\equiv1`$ and $`\delta=(2\Delta+1)s-4n\equiv2\Delta+1\equiv3\pmod4`$, a contradiction.

*RED:IC, $`\Delta=3`$, $`\delta=3`$.* First, no component has $`4e_C-3t_C=1`$. It would be a tree with 5 vertices and maximum degree at most 3. In such a tree some leaf $`l`$ is adjacent to a vertex $`c`$ of degree 2. Let $`y`$ be the other neighbour of $`c`$. Then $`N_S[l]=\lbrace l,c\rbrace`$ and $`N_S[c]=\lbrace l,c,y\rbrace`$ differ in only one element. Therefore $`D=X=0`$, one component has the value 3 and all others have 0. The former is a tree with 7 vertices, so $`s\equiv7\equiv3`$ and $`\delta\equiv7s\equiv1\pmod4`$, a contradiction. ∎

## 4 Gluing, and the proof of Theorems 2 and 3

**Lemma 5.** Let $`G_1,G_2`$ be disjoint connected $`d`$-regular graphs with codes $`S_1,S_2`$ of the same kind. In $`G_i`$ let $`x_i`$ be a non-detector and $`y_i`$ a detector adjacent to it; for DET:IC let also $`|N_{S_i}[x_i]|\ge3`$. Suppose that $`x_2y_2`$ is not a bridge of $`G_2`$. Remove the edges $`x_1y_1`$ and $`x_2y_2`$ and add $`x_1y_2`$ and $`x_2y_1`$. The new graph is connected and $`d`$-regular, and $`S_1\cup S_2`$ is a code of the same kind in it.

*Proof.* Only the sets of $`x_1`$ and $`x_2`$ change, and they keep their sizes. The set of $`x_1`$ has at most as many elements in common with the set of another vertex of $`G_1`$ as before. It has at most $`y_2`$ in common with the set of a vertex of $`G_2`$ other than $`x_2`$, and nothing with that of $`x_2`$. The same holds for $`x_2`$. If two sets share at most one element, the condition holds: for RED:IC the symmetric difference is at least $`2+2-2=2`$; for ERR:IC it is at least $`3+3-2=4`$; for DET:IC the larger set has at least 3 elements, so at least two are not in the other. The graph $`G_2-x_2y_2`$ is connected. Every component of $`G_1-x_1y_1`$ contains $`x_1`$ or $`y_1`$, and is therefore joined to it. ∎

Suppose that $`G_2`$ has $`N`$ vertices and slack 0. Then $`n`$ and $`n+N`$ have the same $`\delta_0`$, and $`F(d,n+N)=F(d,n)+|S_2|`$. So if $`F(d,n)`$ is attained by a graph with an edge as required for $`x_1y_1`$, then $`F(d,n+N)`$ is attained too. The new graph contains the edge $`x_1y_2`$, so the step can be repeated.

*Proof of Theorems 2 and 3.* The lower bounds are Theorem 1 (a). The file `data/graphs.json` contains 289 connected graphs with codes of size $`F(d,n)`$. For each $`d\in\lbrace3,4,5\rbrace`$ and each kind there is one with slack 0 and $`N`$ vertices:

| $`N`$ | RED:IC | DET:IC | ERR:IC |
|---|---|---|---|
| $`d=3`$ | 14 | 50 | 12 |
| $`d=4`$ | 18 | 31 | 23 |
| $`d=5`$ | 22 | 74 | 28 |

There is also one for each of the first $`N`$ consecutive values of $`n`$ in the ranges of the theorems (only even $`n`$ if $`d`$ is odd), and for the additional values $`n=10,11,12`$ in Theorem 3. With one exception they contain an edge as required for $`x_1y_1`$. The exception is $`n=10`$ for DET:IC and $`d=3`$; there we use the graph with 60 vertices in the file to continue. The program `check.py` verifies all these statements. For $`n\le8`$ and $`d=3`$, `small.py` examines all cubic graphs.

For the second table of Theorem 3 we determine the minimum for $`d=4`$, $`5\le n\le12`$ and for $`d=5`$ and even $`n`$ with $`6\le n\le18`$. These are 45 cases, some of them already settled above. The file `data/minima.json` contains, for each case in which there is a code, a graph with a code of the claimed minimum size $`m`$. A code stays a code if detectors are added. So it is enough to show that there is no code of size $`m-1`$, or none of size $`n`$ if the claim is that there is no code. The program `exact.cpp` does this by a complete search. A code of size $`s`$ is determined, as far as the conditions are concerned, by the graph $`H`$ on the detectors and the sets $`A_1,\dots,A_{n-s}`$ of detectors adjacent to the non-detectors. The program lists all graphs $`H`$ with $`s`$ vertices and maximum degree at most $`d`$ up to isomorphism, and for each of them all families of sets that satisfy the conditions, in which every detector $`u`$ is in $`d-\deg_Hu`$ sets and the numbers $`d-|A_i|`$ are the degrees of a simple graph. ∎

## 5 Proof of Theorem 1 (b)

This section treats all three kinds and shows only that some $`n_0(d)`$ exists. Sections 7 and 8 contain other constructions that work for smaller $`n`$.

Let $`n`$ be large, $`s=F(d,n)`$ and $`\delta=qs-pn`$. Then $`0\le\delta<2q`$, and $`\delta`$ is not one of the exceptional values: if $`n`$ is exceptional, $`\delta=\delta_0+q\ge q+1`$. So $`s`$ is large and $`\delta`$ is bounded. We construct a $`d`$-regular graph, so $`D=0`$.

**Step 1: the graph $`H`$.**

*RED:IC.* If $`d`$ or $`\delta`$ is even, let $`X=0`$ and $`r=\delta`$. If both are odd, let $`X=1`$ and $`r=\delta-2`$; then $`r\ge1`$, and $`r\ge3`$ if $`d=3`$. Note that $`d`$ even gives $`s\equiv\delta`$ and $`d`$ odd gives $`s\equiv-\delta\pmod4`$. In all cases $`s\equiv r\pmod4`$.

- If $`d\ge4`$, let $`H`$ consist of $`r`$ stars $`K_{1,4}`$ and otherwise stars $`K_{1,3}`$.
- If $`d=3`$, use the tree $`T_6`$, two adjacent vertices with two leaves each, and the tree $`T_7`$, a path $`c,m,c'`$ with two leaves at $`c`$ and two at $`c'`$. If $`r`$ is odd take one $`T_7`$ and $`(r-3)/2`$ copies of $`T_6`$. If $`r`$ is even take $`r/2`$ copies of $`T_6`$. The other components are stars $`K_{1,3}`$.

The values $`4e_C-3t_C=t_C-4`$ of the components have the sum $`r`$, and the number of vertices is $`s`$ for a suitable number of stars $`K_{1,3}`$, because $`s\equiv r\pmod4`$.

*DET:IC.* We have $`\delta\equiv s`$ modulo 2 and modulo 3. Let $`e=\delta/2`$ if $`s`$ is even and $`e=(\delta-3)/2`$ if $`s`$ is odd; $`e\ge0`$ because $`\delta\ne1`$. Then $`2e\equiv s\pmod3`$, so $`s+e\equiv0\pmod3`$. Let $`h=(s+e)/3`$. Take a cycle with the vertices $`c_1,\dots,c_h`$ and choose $`e`$ of its edges that are far from each other. Subdivide each of the other $`h-e`$ edges by a vertex, called a *middle vertex*. Add a leaf at every $`c_i`$. This graph $`H`$ has $`2h+(h-e)=s`$ vertices. Divide the middle vertices into pairs of vertices that are far from each other in $`H`$; if $`s`$ is odd, one middle vertex is left over. Let $`X=0`$.

*ERR:IC.* If $`\delta`$ is even let $`X=0`$ and $`e=\delta/2`$. If $`\delta`$ is odd let $`X=1`$ and $`e=(\delta-5)/2`$; $`e\ge0`$ because $`\delta\ne1,3`$, and $`d`$ is even, so $`d\ge4`$. Since $`\delta\equiv3s\pmod5`$, $`h=2(s+e)/5`$ is an even integer. Take a connected cubic graph with $`h`$ vertices, choose $`e`$ of its edges that are far from each other, and subdivide each of the other edges by a middle vertex. This graph $`H`$ has $`h+\frac32h-e=s`$ vertices.

**Step 2: the conditions between detectors.** A set $`N_S[u]`$ with $`u\in S`$ depends only on $`H`$.

- *RED:IC.* The sets of two leaves are different, and the set of a leaf is contained in the set of its neighbour, which has at least 4 elements. The sets of the two centres in $`T_6`$ have symmetric difference 4, and in $`T_7`$ those of $`m`$ and $`c`$ have symmetric difference 3.
- *DET:IC.* The sets of the vertices $`c_i`$ have 4 elements and share at most 2 with every other set. The sets of the middle vertices have 3 elements and share at most one with each other and with those of the leaves. The sets of the leaves are disjoint.
- *ERR:IC.* The sets of two middle vertices have 3 elements each and share at most one. All other pairs of sets share at most two elements, and at least one of the two has 4 elements. So the symmetric difference is at least 3.

**Step 3: the sets of the non-detectors.** We assign a size to each of the $`n-s`$ non-detectors. For RED:IC the size is 2. For DET:IC the pairs of middle vertices are sets of size 2, and all other sizes are 3. For ERR:IC the size is 3. If $`X=1`$, one size is larger by one. The sum of these sizes is $`\sum_{u\in S}(d-\deg_Hu)`$, because the identity of Lemma 4 holds with $`D=0`$. Let $`g(u)`$ be $`d-\deg_Hu`$, minus 1 if $`u`$ is in one of the pairs of middle vertices. Then $`g(u)\ge0`$.

**Lemma 6.** If $`s`$ is large enough, there are sets of detectors with the prescribed sizes (without the pairs of middle vertices) such that each $`u`$ is in exactly $`g(u)`$ of them, two different sets share at most one element, and no set contains two elements of a set $`N_S[w]`$ with $`w\in S`$ or a pair of middle vertices chosen in Step 1.

*Proof* (taken from the review ANS-595, Section 3, with the notation adapted). We call the sets to be filled *rows*. The pairs of middle vertices are fixed before and are not among the rows. At first a row may contain a detector several times. Let $`L\le4`$ be a bound for the sizes of the rows, and let $`T=\sum_ug(u)`$ be the total number of memberships $`(A,x)`$, where $`x`$ is an entry of the row $`A`$. Call a pair of detectors *forbidden* if it is contained in some $`N_S[w]`$ with $`w\in S`$ or is one of the chosen pairs of middle vertices.

For a given allocation, let $`\Gamma`$ be the graph on $`S`$ in which two different detectors are adjacent if they form a forbidden pair or occur together in a row. A detector is in at most $`d+1`$ sets $`N_S[w]`$, each with at most $`d`$ other elements, and in at most one chosen pair. So it is in at most $`d(d+1)+1`$ forbidden pairs. The rows add at most $`d(L-1)\le3d`$ neighbours. Hence the degrees in $`\Gamma`$ are at most $`\beta=d^2+4d+1`$. For a row $`A`$, at most $`L(1+\beta^2)`$ detectors have distance at most 2 from some element of $`A`$, and they account for at most $`Ld(1+\beta^2)`$ memberships. So if $`T>Ld(1+\beta^2)`$, there is a membership $`(B,z)`$ such that $`z`$ has distance at least 3 from every detector in $`A`$. We call it *far* from $`A`$. Then $`z`$ is not in $`A`$, and no element of $`A`$ is in $`B`$.

*First step: no repeated entries.* Take an allocation that minimizes $`\sum_A\sum_u\binom{m_A(u)}2`$, where $`m_A(u)`$ is the number of times $`u`$ occurs in $`A`$. Suppose that $`m_A(x)\ge2`$. Let $`(B,z)`$ be far from $`A`$, and exchange one $`x`$ in $`A`$ with one $`z`$ in $`B`$. Since $`z`$ was not in $`A`$ and $`x`$ was not in $`B`$, the sum changes by $`-(m_A(x)-1)-(m_B(z)-1)<0`$, a contradiction. So there are allocations without repeated entries.

*Second step: no bad memberships.* Among the allocations without repeated entries take one with the least number of *bad* memberships, where $`(A,x)`$ is bad if for another element $`y`$ of $`A`$ the pair $`\lbrace x,y\rbrace`$ is forbidden or contained in another row. Suppose that $`(A,x)`$ is bad. Let $`(B,z)`$ be far from $`A`$ and exchange $`x`$ and $`z`$. There are still no repeated entries. The new pairs are $`\lbrace z,y\rbrace`$ with $`y\in A\setminus\lbrace x\rbrace`$ and $`\lbrace x,y'\rbrace`$ with $`y'\in B\setminus\lbrace z\rbrace`$. By the distance condition they are not forbidden and were in no row before. The two changed rows do not contain a common new pair, because $`x`$ is no longer in $`A`$ and $`z`$ is no longer in $`B`$. So the two new memberships are not bad, no other membership becomes bad, and the bad membership $`(A,x)`$ has disappeared. This contradicts the choice of the allocation.

Finally, $`T\to\infty`$ for fixed $`d`$ and $`s\to\infty`$. For RED:IC, if $`H`$ has $`c`$ components, $`T=ds-2(s-c)\ge s`$. For DET:IC, each of the $`h`$ leaves has $`g(u)=d-1\ge2`$. For ERR:IC, each of the $`\frac32h-e`$ middle vertices has $`g(u)=d-2\ge1`$, and $`e`$ is bounded. ∎

The set of a non-detector now shares at most one element with every other set $`N_S[v]`$, and the pairs of middle vertices are disjoint from each other and from the sets of the leaves. As in the proof of Lemma 5, all conditions of the code follow.

**Step 4: the edges between non-detectors.** A non-detector whose set has $`k`$ elements needs $`d-k`$ further edges. The sum of these numbers is $`d(n-s)-(ds-2|E(H)|)`$, which is even because $`nd`$ is even. For ERR:IC and $`d=3`$ all these numbers are 0. In all other cases the number $`t`$ of positive ones tends to infinity with $`n`$, because there are many sets with two elements (RED:IC, DET:IC) or many sets with three elements and $`d\ge4`$ (ERR:IC). A sequence of nonnegative integers with an even sum, all at most $`R`$, with $`t\ge R(R+1)`$ positive entries, is the degree sequence of a simple graph. This follows from the theorem of Erdős and Gallai: for $`k\le R`$ the right side of their inequality is at least $`t-k\ge R^2\ge kR`$, and for $`k\ge R+1`$ it is at least $`k(k-1)\ge kR`$. The sets $`N_S[v]`$ do not change.

**Step 5: connectedness.** For DET:IC and ERR:IC, $`H`$ is connected and every non-detector is adjacent to a detector. For RED:IC, take a graph as constructed with the least number of components and suppose that there are at least two. Contract each component of $`H`$ to a point and delete the edges between non-detectors. Every tree in $`H`$ has at least three leaves, and each leaf is adjacent to $`d-1\ge2`$ non-detectors. Each non-detector is adjacent to at least two detectors. So all degrees of the resulting multigraph are at least 2, and each of its components contains a cycle, possibly one that consists of two parallel edges. Through the trees of $`H`$, which are connected, this cycle gives a cycle in the original graph. So an edge on it is an edge between a non-detector and a detector that is not a bridge. By Lemma 5, two components can be joined, and the new graph is again $`d`$-regular with a code of the same size. This is a contradiction. ∎

## 6 Codes of size F(d,n) do not exist if n is too small

In this section $`G`$ is $`d`$-regular, so $`D=0`$.

**Lemma 9.** Every RED:IC with $`s`$ vertices and slack $`\delta`$ in a $`d`$-regular graph satisfies $`s(d+1-s)\le\frac32\delta`$.

*Proof.* By Lemma 4, $`\delta=2X+R`$ with $`R=\sum_C(4e_C-3t_C)=\sum_{u\in S}(2\deg_Hu-3)`$. Let $`I`$ be the number of edges of $`H`$ whose two ends both have degree at least 3 in $`H`$.

(1) *We have $`2I\le R`$.* No vertex is isolated in $`H`$, because $`x_u\ge2`$. The neighbour $`c`$ of a leaf $`l`$ of $`H`$ has degree at least 3: if its degree is 1, then $`N_S[l]=N_S[c]`$, and if it is 2, these sets differ in one element. For a vertex $`u`$ with $`\deg_Hu\ge3`$ let $`i(u)`$ be the number of its neighbours of degree at least 3. Then $`H`$ has at most $`\sum_u(\deg_Hu-i(u))`$ leaves, where $`u`$ runs over the vertices of degree at least 3. A leaf contributes $`-1`$ to $`R`$ and a vertex of degree 2 contributes $`+1`$. So $`R\ge\sum_u(2\deg_Hu-3-\deg_Hu+i(u))\ge\sum_ui(u)=2I`$.

(2) Let $`P`$ be the number of non-detectors $`v`$ with $`x_v=2`$. Their sets are different 2-element sets. None of them is an edge $`uw`$ of $`H`$ with $`\deg_Hu\le2`$, because $`N_S[u]`$ would be equal to it or have one more element. So $`P\le\frac{s(s-1)}2-(|E(H)|-I)`$.

(3) If $`x_v\ge3`$, then $`x_v\le3(x_v-2)`$. Therefore

```math
ds-2|E(H)|=\sum_{v\notin S}x_v\le2P+3X\le s(s-1)-2|E(H)|+2I+3X,
```

and $`s(d+1-s)\le3X+2I\le3X+R\le\frac32\delta`$. ∎

**Lemma 10.** Let $`S`$ be a code with $`s`$ vertices and slack $`\delta<2q`$ in a $`d`$-regular graph. Then $`(6d+7)(s-8)<3s(s+8)`$ for a DET:IC, and $`(5d+3)(s-8)<\frac52s(s+5)`$ for an ERR:IC.

*Proof.* From $`\delta<2q`$ we get $`pn>q(s-2)`$. For both kinds two different 3-element sets of non-detectors share at most one element: if they share two, each of the two differences has one element. So there are at most $`s(s-1)/6`$ non-detectors with $`x_v=3`$.

*DET:IC.* By Lemma 4, $`6X\le\delta`$, so $`X<q/3`$, and at most $`s/2`$ vertices have $`x_v=2`$. So at least $`n-\frac32s-X`$ non-detectors have $`x_v=3`$, and $`\frac{q(s-2)}{18}-\frac q3<\frac32s+\frac{s(s-1)}6`$. Multiply by 18.

*ERR:IC.* Here $`5X\le\delta`$, so $`X<2q/5`$, and at least $`n-s-X`$ non-detectors have $`x_v=3`$. So $`\frac{q(s-2)}{15}-\frac{2q}5<s+\frac{s(s-1)}6`$. Multiply by 15. ∎

*Proof of the lower bound in Theorem 8 (b).* The slack of a code of size $`F(d,n)`$ is less than $`2q`$. By Lemma 10, and the addition after this proof, there is a constant $`C`$ such that such a code satisfies $`s\ge2d-C`$. Let $`n`$ be the largest number with $`nd`$ even and $`F(d,n)<2d-C`$. Then $`n_0(d)>n`$. For the next number $`n'\le n+2`$ with $`n'd`$ even we have $`2d-C\le F(d,n')\le\frac pqn'+2`$. So $`n\ge\frac qp(2d-C-2)-2`$. Since $`q/p=\frac d3+O(1)`$, this gives $`n_0(d)\ge\frac23d^2-O(d)`$. ∎

*Addition to this proof (2026-12-26), pointed out by the audit [ANS-794](../../reviews/ANS-794-codex-audit-055.md).* Lemma 10 gives no information if $`s\le8`$, and the first version of this proof did not exclude this case. The report supplies the argument; the following is its text.

> All identifying signatures $`N_S[v]`$ are distinct nonempty subsets of $`S`$. Consequently,
>
> ```math
> d+1\le n\le2^s-1.
> ```
>
> Thus $`s\to\infty`$ whenever $`d\to\infty`$; in particular, $`s\ge9`$ for $`d\ge255`$.
>
> For DET:IC, Lemma 10 then gives
>
> ```math
> 6d+7 <\frac{3s(s+8)}{s-8} =3s+48+\frac{384}{s-8} \le3s+432.
> ```
>
> Hence $`s>2d-425/3`$.
>
> For ERR:IC,
>
> ```math
> 5d+3 <\frac{(5/2)s(s+5)}{s-8} =\frac52s+\frac{65}{2}+\frac{260}{s-8} \le\frac52s+\frac{585}{2}.
> ```
>
> Again $`s\ge2d-O(1)`$. The finitely many smaller degrees can be absorbed into the constant.

*Proof of the lower bound in Theorem 7 for $`d\ge8`$.* The number $`F(d,n)`$ does not decrease if $`n`$ grows. Indeed, at an exceptional $`n`$ we have $`\delta_0=1`$, and for the next admissible number the rounded bound is larger by one. Let $`n`$ be the largest admissible number with $`F(d,n)\le d`$. If $`d`$ is even, $`n=\lfloor d(2d+1)/4\rfloor`$ and the slack for $`s=d`$ is 0 or 2. If $`d`$ is odd, $`n`$ is even and $`d(2d+1)-4n\equiv d+2\pmod8`$. So the slack for $`s=d`$ is $`3,5,7,9`$ for $`d\equiv1,3,5,7\pmod8`$; for $`d\equiv7`$ the next even number has $`\delta_0=1`$, is exceptional, and has $`F=d+1`$. In all cases $`F(d,n)=d`$. A code of this size would satisfy $`d\le\frac32\delta`$ by Lemma 9. This is false for even $`d\ge8`$, and for $`d\ge9,11,13,15`$ in the four classes of odd $`d`$. So $`n_0(d)`$ is at least the next admissible number, which is the number in the theorem. ∎

## 7 Redundant codes: proof of Theorem 7

**Lemma 11.** Let $`d\ge6`$. A sequence of $`t\ge2(d-2)`$ integers with an even sum and all terms in $`\lbrace d-4,d-3,d-2\rbrace`$ is the degree sequence of a simple graph.

*Proof.* Let $`a=d-4\ge2`$ and $`b=d-2`$. In the inequality of Erdős and Gallai for the $`k`$ largest terms, the left side is at most $`kb`$. If $`k\le a`$, the right side is $`k(k-1)+(t-k)k=k(t-1)\ge kb`$. If $`a<k\le b`$, it is at least $`k(k-1)+(t-k)a`$, and $`(t-k)a\ge2(t-b)\ge2b\ge k(b-k+1)`$ because $`b-k+1\le2`$. If $`k>b`$, it is at least $`k(k-1)\ge kb`$. ∎

**Proposition.** Let $`d\ge6`$, let $`nd`$ be even and $`s=F(d,n)\ge d+1`$. Then some $`d`$-regular graph with $`n`$ vertices has a RED:IC of size $`s`$.

*Proof.* Let $`\delta`$ be the slack. If $`n`$ is not exceptional, $`\delta\le2d`$; otherwise $`d`$ is odd and $`\delta=2d+2`$. Let $`r\in\lbrace0,1,2,3\rbrace`$ with $`r\equiv\delta\pmod4`$ if $`d`$ or $`\delta`$ is even and $`r\equiv-\delta\pmod4`$ if both are odd. Let $`X=(\delta-r)/2`$. This is an integer, and $`X\le d+1`$. Also $`X\ge0`$, that is, $`r\le\delta`$: if $`d`$ or $`\delta`$ is even, $`r`$ is the remainder of $`\delta`$ modulo 4; if both are odd, then $`\delta\ne1`$, so $`\delta\ge3\ge r`$. (For even $`d`$ the slack $`\delta=1`$ can occur; then $`r=1`$ and $`X=0`$.) As in Section 5, $`s\equiv r\pmod4`$.

*The graph $`H`$.* Let $`S=\lbrace0,\dots,s-1\rbrace`$, read modulo $`s`$. The *length* of a pair $`\lbrace x,y\rbrace`$ is the smaller of the residues of $`x-y`$ and $`y-x`$ in $`\lbrace0,\dots,s-1\rbrace`$. The first $`4+r`$ elements form a star $`K_{1,3+r}`$, the *first star*, with centre $`1,2,2,3`$ for $`r=0,1,2,3`$. The others are divided into blocks $`o,o+1,o+2,o+3`$, each a star $`K_{1,3}`$ with centre $`o+1`$. This is possible because $`s\ge7`$ and $`s\equiv r\pmod4`$, and the degrees are at most $`6\le d`$. All edges of $`H`$ have length at most 3, and $`\sum_C(4e_C-3t_C)=r`$.

*The large sets.* The non-detectors will have sets with 2, 3 or 4 elements. If $`X`$ is even there are $`j=X/2`$ sets $`Q`$ with 4 elements, and no set with 3. If $`X`$ is odd there are $`j=(X-1)/2`$ sets $`Q`$ with 4 elements, and one set $`T`$ with 3. So $`j\le(d+1)/2`$.

*The graph $`M`$.* Let $`k=s-1-d\ge0`$. We need a graph $`M`$ on $`S`$ without edges of $`H`$, in which all degrees are $`k`$, except that for odd $`X`$ the three elements of $`T`$ have degree $`k+1`$ and the three pairs in $`T`$ are edges of $`M`$. Lemma 4 gives $`ds\equiv X\pmod2`$. So $`ks`$ is even if $`X`$ is even, and $`d`$, $`s`$ and $`k`$ are odd if $`X`$ is odd.

- *$`X`$ even.* Take all pairs of the $`\lfloor k/2\rfloor`$ greatest lengths less than $`s/2`$, and if $`k`$ is odd (then $`s`$ is even) also the pairs of length $`s/2`$. Since $`k\le s-7`$, all these lengths are at least 4.
- *$`X`$ odd.* Then $`r\in\lbrace1,3\rbrace`$ and $`k\le s-8`$. Take all pairs of the $`(k-1)/2`$ greatest lengths; these are at least 5. Add the following pairs of length at most 4: for each block $`\lbrace o-1,o+1\rbrace`$ and $`\lbrace o,o+2\rbrace`$; the pair of $`s-1`$ and the centre of the first star; if $`r=3`$ the pair $`\lbrace4,5\rbrace`$; and the three pairs in $`T`$, where $`T=\lbrace0,1,3\rbrace`$ if $`r=1`$ and $`T=\lbrace0,1,2\rbrace`$ if $`r=3`$. The added pairs are not in $`H`$. Each element outside $`T`$ is in one of them and each element of $`T`$ in two.

*The sets $`Q`$.* Let $`E'`$ be the set of all pairs in $`S`$ that are neither in $`H`$ nor in $`M`$. Choose $`j`$ times two disjoint pairs $`e,e'\in E'`$ and let $`Q=e\cup e'`$, such that no pair is used twice, all $`Q`$ are different and, if $`r=1`$, no $`Q`$ consists of the four leaves of the first star. This is possible: we have $`|E'|\ge\frac{ds-3}2-(s-1)`$, and at most $`d-1`$ pairs of $`E'`$ contain a given element. When $`e`$ is chosen, $`e'`$ must avoid at most $`2d`$ pairs that meet $`e`$ and at most $`j+1`$ pairs that give a set $`Q`$ which is not allowed. At every step at least $`|E'|-2(j-1)`$ pairs are left. So $`\frac{ds-3}2-s+1-2(j-1)>2d+j+2`$ is sufficient. This holds for $`d\ge10`$ because $`s\ge d+1`$ and $`j\le(d+1)/2`$. For $`6\le d\le9`$ it holds except for $`(d,s)`$ with $`d=6`$, $`s\le10`$; $`d=7`$, $`s\le10`$; and $`d=8`$, $`s=9`$. For these pairs, and all $`\delta`$ that occur, `red.py` carries out the construction and checks the result.

*The sets with 2 elements* are the pairs in $`E'`$ that were not used for the sets $`Q`$. If $`u`$ is in $`b(u)`$ of the sets $`Q`$, it is in $`s-1-\deg_Hu-\deg_Mu-b(u)`$ sets with 2 elements and in $`b(u)`$ or, if $`u\in T`$, $`b(u)+1`$ large sets. This makes $`d-\deg_Hu`$ in all cases. By Lemma 4 the number of all sets is $`n-s`$.

*The conditions.* All sets have at least two elements. It remains to show that the sets of the non-detectors together with the sets $`N_S[u]`$, $`u\in S`$, are different, and that no two of them differ in exactly one element. The set $`N_S[u]`$ of a leaf is an edge of $`H`$, and that of a centre is the whole star.

- The sets with 2 elements are different from each other and are not edges of $`H`$. The only set with 3 elements is $`T`$. The pairs in $`T`$ are in $`M`$, so they are not among our sets; and $`T`$ contains no centre, so it contains no edge of $`H`$.
- The sets with 4 elements are the sets $`Q`$ and the stars $`K_{1,3}`$. A set $`Q=e\cup e'`$ containing $`T`$ would have two elements of $`T`$ in $`e`$ or in $`e'`$, but these pairs are in $`M`$. The stars $`K_{1,3}`$ do not contain $`T`$. A set $`Q`$ is not a star, because all pairs of the centre with other elements of its star are in $`H`$.
- The only set with 5 elements is the first star for $`r=1`$. A set $`Q`$ contained in it does not contain the centre, for the same reason, and the set of the four leaves was excluded.

*The edges between non-detectors.* A non-detector whose set has $`i`$ elements needs $`d-i`$ further edges, and $`d-i\in\lbrace d-4,d-3,d-2\rbrace`$. The sum of these numbers is even because $`nd`$ is even. From $`4n=(2d+1)s-\delta`$ and $`s\ge d+1`$ we get $`4(n-s)\ge(2d-3)(d+1)-(2d+2)=(2d-5)(d+1)\ge8(d-2)`$. So Lemma 11 gives the edges. ∎

*Proof of Theorem 7.* For $`d\ge8`$ the lower bound is in Section 6. All admissible $`n`$ from the claimed value on have $`F(d,n)\ge d+1`$, and the Proposition applies. For $`d=3,4,5`$ see Theorems 2 and 3; the value $`n_0(5)=14`$ agrees with the general formula. Let $`d=6`$. For $`n\ge20`$ we have $`F(6,n)\ge7`$, and the Proposition applies. For $`n=19`$ we have $`F=6`$ and $`\delta=2`$, which contradicts Lemma 9. Let $`d=7`$. For even $`n\ge26`$ we have $`F(7,n)\ge8`$. For $`n=24`$ we have $`F=7`$ and $`\delta=9`$, and there is a code of size 7, see below. For $`n=22`$ we have $`F=6`$ and $`\delta=2`$, and $`6\cdot2>3`$ contradicts Lemma 9. ∎

*A code with $`d=7`$, $`n=24`$, $`s=7`$.* We found such a code with `exact.cpp`. The following description is from the review ANS-606. Let $`S=\lbrace0,\dots,6\rbrace`$, and let $`H`$ have the edges $`01,02,03,04,15,16`$. The sets of the leaves are $`02,03,04,15,16`$, and those of the centres are $`\lbrace0,1,2,3,4\rbrace`$ and $`\lbrace0,1,5,6\rbrace`$. The non-detectors have the other 16 pairs in $`S`$ and the set $`Q=\lbrace2,3,4,5,6\rbrace`$. So every two-element subset of $`S`$ occurs exactly once as the whole set $`N_S[v]`$ of a vertex $`v`$, and the only set with 4 elements is not contained in one with 5. The two sets with 5 elements are different. Hence $`S`$ is a RED:IC, and every detector $`u`$ is in $`7-\deg_Hu`$ sets of non-detectors. For the remaining edges take the circulant graph with differences 1, 2 and 8 on the 16 non-detectors with two detectors; it is 5-regular. Subdivide one of its edges by the non-detector with the set $`Q`$. The program `red.py` checks this graph.

*Connected graphs.* The graph in the Proposition can be chosen connected, by Step 5 of Section 5: every component of $`H`$ is a tree with at least three leaves, and two components of the graph can be joined by Lemma 5 without changing $`H`$. For $`d=7`$ and $`n=24`$ the graph $`H`$ of our code is connected. So the numbers $`n_0(d)`$ are the same if only connected graphs are allowed; for $`d=3,4,5`$ this is contained in Section 4.

For $`n<n_0(d)`$ the size $`F(d,n)`$ is sometimes attained: a complete search shows that this happens for $`d=6`$ exactly for $`n=17,18`$, and for $`d=7`$ and $`n<24`$ never. We do not know for which $`n`$ it happens in general.

## 8 Error-detecting and error-correcting codes: proof of Theorem 8

For $`d\le5`$ Theorem 8 (a) follows from the values of $`n_0(d)`$ in Section 1. Let $`d\ge6`$, $`s=F(d,n)`$ and $`\delta=qs-pn<2q`$. We first change Step 1 of Section 5. There the slack is absorbed by edges of $`H`$ between high detectors. If $`s`$ is about $`2d`$, there is no room for them. Now the slack is absorbed by $`X`$ non-detectors with 4 detectors each.

**Step 1.**

- *DET:IC.* Let $`e_0=\delta/2`$ if $`s`$ is even and $`e_0=(\delta-3)/2`$ if $`s`$ is odd. Let $`e\in\lbrace0,1,2\rbrace`$ with $`e\equiv e_0\pmod3`$, $`X=(e_0-e)/3`$ and $`h=(s+e)/3`$.
- *ERR:IC.* Let $`X_0\in\lbrace0,1\rbrace`$ with $`X_0\equiv\delta\pmod2`$ and $`e_0=(\delta-5X_0)/2`$. Let $`e\in\lbrace0,\dots,4\rbrace`$ with $`e\equiv e_0\pmod5`$, $`X=X_0+\frac25(e_0-e)`$ and $`h=\frac25(s+e)`$.

As in Section 5, $`e_0\ge0`$, and $`h`$ is an integer, which is even for ERR:IC. Construct $`H`$ as there: from a cycle (DET:IC) or a connected cubic graph (ERR:IC) with $`h`$ vertices, in which $`e`$ pairwise non-adjacent edges are kept, the other edges are subdivided, and for DET:IC a leaf is added at every $`c_i`$. For DET:IC choose the pairs of middle vertices such that the two have distance at least 3 in $`H`$. By Lemma 4 the slack is $`\delta`$ if $`X`$ non-detectors have 4 detectors, all others have 3 and, for DET:IC, one for each pair of middle vertices has 2. We have $`X\le2d+2`$. Step 2 of Section 5 remains valid; it uses only that the $`e`$ edges are pairwise non-adjacent and that $`s`$ is not very small.

Call a pair of detectors *forbidden* if it is contained in some $`N_S[w]`$ with $`w\in S`$ or is a chosen pair of middle vertices. A detector is in at most 9 forbidden pairs: in $`H`$ all degrees are at most 3, so at most $`3+6`$ detectors have distance 1 or 2 from it; for a middle vertex there are at most $`2+4`$, and one chosen pair. Let $`g(u)\le d-1`$ be the number of sets with 3 or 4 elements that must contain $`u`$, as in Step 3 of Section 5. It is enough to find sets with the prescribed sizes, $`g(u)`$ of them through $`u`$ for every $`u`$, such that two of them share at most one element and none contains a forbidden pair. The remaining edges exist by Lemma 11 or a similar count: the degrees needed are in $`\lbrace d-4,d-3,d-2\rbrace`$, and $`n-s\ge2(d-2)`$ in the cases below. The graph is connected because $`H`$ is connected and every non-detector is adjacent to a detector.

**Proof of (a).** Let $`n\ge17d^2-1`$; this covers the case that $`17d^2`$ is odd and $`n_0(d)`$ has to be even. Since $`42q/p`$ is $`14d+\frac{49}3`$ for DET:IC and $`14d+\frac{42}5`$ for ERR:IC, $`42d\cdot\frac qp\le17d^2-1`$ for $`d\ge6`$, and so $`s\ge pn/q\ge42d`$. We follow the proof of Lemma 6 and count more carefully. Rows have at most 4 entries. The graph $`\Gamma`$, in which two detectors are adjacent if they form a forbidden pair or occur together in a row, has degrees at most $`\beta=3(d-1)+9=3d+6`$. Let $`(A,x)`$ be a bad membership. In the second step of that proof it is enough that the membership $`(B,z)`$ has two properties:

- (i) $`z`$ is not equal or adjacent in $`\Gamma`$ to any element of $`A\setminus\lbrace x\rbrace`$;
- (ii) $`B`$ contains neither $`x`$ nor a neighbour of $`x`$ in $`\Gamma`$.

At most $`3(\beta+1)(d-1)`$ memberships violate (i). At most $`(\beta+1)(d-1)`$ rows violate (ii), and these have at most $`4(\beta+1)(d-1)`$ memberships. In the first step of the proof it is enough that $`z\notin A`$ and $`x\notin B`$, and at most $`8(d-1)`$ memberships violate this. So it is sufficient that $`T=\sum_ug(u)>7(3d+7)(d-1)`$. For DET:IC, $`T=(d-3)s+2h\ge(d-\frac73)s`$; here one middle vertex that is not in a pair only makes $`T`$ larger. For ERR:IC, $`T=(d-3)s+(\frac32h-e)\ge(d-\frac{12}5)s-2`$. Since $`\frac{d-1}{d-12/5}\le\frac{25}{18}`$ for $`d\ge6`$, the condition holds if $`s\ge\frac{25}{18}(21d+49)+1`$, and this is less than $`42d`$. ∎

**Lemma 12.** Let $`0<P<1`$ and let $`C`$ and $`k`$ be constants. Let $`S`$ be a set of $`s`$ elements, $`\Phi`$ a graph on $`S`$ with degrees at most $`C`$, and $`t(u)`$, $`u\in S`$, integers with an even sum that differ from each other by at most $`C`$, with $`t(u)=(P+o(1))s`$. If $`s`$ is large enough, there is a graph $`\Gamma`$ on $`S`$ without edges of $`\Phi`$ and with the degrees $`t(u)`$, such that every set $`A`$ of at most $`k`$ elements has $`(1+o(1))P^{|A|}s`$ common neighbours in $`\Gamma`$.

*Proof.* Take a random graph with edge probability $`p'=\min_ut(u)/s-s^{-1/3}`$ and remove the edges of $`\Phi`$. We have $`p'\to P`$. With probability $`1-o(1)`$ the following holds for all elements and sets at the same time. The degrees are $`p's+O(s^{0.6})`$. Every set $`A`$ of at most $`k`$ elements has $`(1+o(1))P^{|A|}s`$ common neighbours. For any two elements $`u\ne v`$ there are at least $`\kappa s^2`$ ordered pairs $`(x,y)`$ such that $`u,v,x,y`$ are different, $`xy`$ is an edge, $`x`$ is not adjacent to $`u`$ and $`y`$ is not adjacent to $`v`$; here $`\kappa>0`$ depends only on $`P`$. For the last statement fix the edges at $`u`$ and $`v`$. The sets of elements not adjacent to $`u`$ and to $`v`$ have $`(1-P+o(1))s`$ elements each, the edges between them are still independent, and the expected number of pairs is $`(P(1-P)^2+o(1))s^2`$; use concentration and the union bound. Removing $`\Phi`$ changes the degrees and the numbers of common neighbours by $`O(1)`$ and the numbers of pairs $`(x,y)`$ by $`O(s)`$.

The missing degrees $`t(u)-\deg u`$ lie between $`\frac12s^{2/3}`$ and $`2s^{2/3}`$ and have an even sum. Since none is larger than the sum of the others, they can be divided into pairs $`(u,v)`$ with $`u\ne v`$, where the same pair may occur several times. For each such pair choose $`(x,y)`$ as above for the present graph, with $`ux,vy\notin\Phi`$. Remove $`xy`$ and add $`ux`$ and $`vy`$. The degrees of $`u`$ and $`v`$ grow by one and the others remain.

There are at most $`s^{5/3}`$ such steps. We do not choose an element as $`x`$ or $`y`$ if it was chosen $`s^{3/4}`$ times before. This excludes at most $`2s^{11/12}`$ elements at any time. So the neighbourhood of every element changes by $`O(s^{3/4})`$ elements in total, and at every step $`\kappa s^2-o(s^2)`$ pairs $`(x,y)`$ are left. The numbers of common neighbours change by $`O(s^{3/4})`$. ∎

**Lemma 13.** Let $`C`$ be a constant, $`S`$ a set of $`s`$ elements, $`\Phi`$ a graph on $`S`$ with degrees at most $`C`$ and $`m(u)\ge1`$, $`u\in S`$, integers with an even sum that differ from each other by at most $`C`$, with $`m(u)=o(s)`$. If $`s`$ is large enough, there is a graph on $`S`$ without edges of $`\Phi`$ and with the degrees $`m(u)`$.

*Proof.* Let $`m_0`$ be the least of the $`m(u)`$ and $`D=m_0+C`$. So $`m_0\le m(u)\le D`$, and every multigraph with these degrees, loops allowed, has at least $`sm_0/2`$ edges. First take one with the least number of loops. If there is a loop at $`u`$, there is an edge $`xy`$ that does not contain $`u`$, possibly a loop, because $`sm_0/2>D`$. Replace the loop and $`xy`$ by $`ux`$ and $`uy`$. This gives fewer loops, a contradiction. So there are multigraphs without loops.

Among these take one for which the number of superfluous copies of parallel edges plus the number of edges in $`\Phi`$ is least. Suppose that this number is not 0, and let $`uv`$ be an edge that contributes to it. We look for an edge $`xy`$ such that $`x`$ is not $`u`$ or $`v`$ and not adjacent to $`u`$ in the multigraph or in $`\Phi`$, and $`y`$ is not $`u`$ or $`v`$ and not adjacent to $`v`$ in this sense. At most $`2(D+C+2)D`$ edges do not have this property. Since $`m_0\ge1`$ and $`m_0=o(s)`$, this is less than $`sm_0/2`$ for large $`s`$. So there is such an edge. Replace $`uv`$ and $`xy`$ by $`ux`$ and $`vy`$. These are two different new edges that are not in $`\Phi`$ and not parallel to others. There is no new loop, and the number has become smaller, a contradiction. ∎

**Proof of the upper bound in (b).** It is enough to find a constant $`C`$ such that there is a code of size $`s=F(d,n)`$ whenever $`s\ge2d+C`$, because $`s\ge pn/q`$ and $`q/p=\frac d3+O(1)`$. Suppose that there is none. Then there is a sequence of pairs $`(d,n)`$ without a code of size $`s=F(d,n)`$ and with $`s-2d\to\infty`$. By the proof of (a), $`s<42d`$, so $`d\to\infty`$. We may assume that $`2d/s`$ converges to a number $`P`$, and $`0<P\le1`$.

*The sets with 4 elements.* Choose the $`X\le2d+2`$ sets one after another such that two of them share at most one element, none contains a forbidden pair, and each detector is in at most 8 of them. At any time at most $`4X/8\le d+1`$ detectors are in 8 sets, so at least $`s-d-1\ge d-1`$ are available. The four elements are chosen one by one, and each time only a bounded number of detectors is excluded. So this is possible for large $`d`$. Let $`\Phi`$ be the graph of the forbidden pairs and of all pairs in these sets. Its degrees are at most $`9+8\cdot3=33`$. Let $`g'(u)`$ be the number of sets with 3 elements that must contain $`u`$; it is $`g(u)`$ minus the number of sets with 4 elements containing $`u`$. So $`d-12\le g'(u)\le d-1`$, and $`\sum_ug'(u)`$ is 3 times the number of these sets.

*A graph $`\Gamma`$ with the degrees $`2g'(u)`$ and without edges of $`\Phi`$.* If $`P<1`$, Lemma 12 gives such a graph, with the number $`k`$ from the theorem used below. Let $`P=1`$. Put $`m(u)=s-1-2g'(u)-\deg_\Phi u`$. These numbers differ by a bounded amount, are $`o(s)`$, and are at least 1 for large $`d`$, because $`s-2d\to\infty`$. Their sum is $`s(s-1)-2\sum_ug'(u)-2|E(\Phi)|`$, an even number. Let $`M'`$ be the graph of Lemma 13, and let $`\Gamma`$ consist of all pairs that are neither in $`\Phi`$ nor in $`M'`$. Every element is adjacent in $`\Gamma`$ to all but $`o(s)`$ others. So a set $`A`$ of bounded size has $`(1-o(1))s`$ common neighbours.

*Triangles.* In both cases the degrees of $`\Gamma`$ are even, and the number $`\sum_ug'(u)`$ of its edges is divisible by 3. The number $`P\in(0,1]`$ is fixed. By [GKLO, Theorem 1.1] for triangles ($`r=2`$, $`f=3`$, $`\lambda=1`$) there are numbers $`k`$ and $`c>0`$, which depend only on $`P`$, such that every such graph with sufficiently many vertices has a decomposition into triangles if every set $`A`$ of at most $`k`$ elements has $`(1\pm c)P^{|A|}s`$ common neighbours. We use the triangles of a decomposition of $`\Gamma`$ as the sets with 3 elements. Each $`u`$ is in $`g'(u)`$ of them. Two of them share at most one element, they share at most one element with each set with 4 elements, and they contain no forbidden pair. So there is a code of size $`s`$ after all, a contradiction. ∎

## 9 Examples of exceptional numbers

- *DET:IC.* $`n`$ is exceptional if and only if $`18n\equiv-1\pmod{6d+7}`$. This is one residue class modulo $`6d+7`$. For $`d=3`$ and even $`n`$ it is $`18`$ modulo $`50`$.
- *RED:IC, $`d`$ odd.* The condition $`\delta_0=1`$ means $`4n\equiv-1\pmod{2d+1}`$. For $`d=3`$ and even $`n`$ this is $`12`$ modulo $`14`$, and $`\delta_0=3`$ is $`8`$ modulo $`14`$.
- *ERR:IC, $`d`$ even.* The condition is $`15n\equiv-1`$ or $`-3\pmod{5d+3}`$.

## 10 Computations

The checks are exact, use only the standard library of Python 3 and a C++17 compiler, and take about 80 seconds together on an Apple M4 Max, except for `second.py`.

- `ident.py` tests Lemma 4 on random graphs of maximum degree 3 to 6, regular or not, with random codes: 2597 codes of the first kind, 857 of the second and 817 of the third. There was no failure.
- `small.py` examines all cubic graphs with at most 8 vertices and compares $`F(3,n)`$ for RED:IC with [JS1, Table 2]. The only difference is at $`n=6`$, where $`F(3,6)=4`$ and the minimum is 6, as stated in Theorem 2.
- `check.py` verifies the graphs used in Section 4 from the definitions, for all pairs of vertices, carries out one gluing step for each residue class and checks the result. As a control it removes the detector 0 from each code; the result was never a code. This is not a test of minimality, which follows from Theorem 1 (a). The program was written separately from the search. The reviewer verified the 289 graphs, two successive gluing steps for each residue class and the results of `small.py` with a separate program (ANS-595).
- `construct.py` carries out the steps of Section 5 for $`d=3,4,5`$, all three kinds and all suitable $`n`$ in an interval of $`2q`$ numbers, and checks the graphs, also for connectedness. No $`n`$ failed. A longer run with $`d=6`$ gave the same result. This is a test of the text and is not used in the proofs.

- `minima.py` checks the 31 codes in `data/minima.json` from the definitions and runs `exact.cpp` for the 45 cases of Section 4. As a control it removes one detector from each code; the result was never a code.
- `brute.cpp` finds the least sizes for $`d=3,4,5`$ and $`n\le10`$ from all $`d`$-regular graphs, without theory. The 27 values for $`d=4,5`$ agree with Theorem 3.
- `second.py` is a second proof of the 18 cases with $`n>10`$. It uses Lemma 4 to list the possible graphs $`H`$ and another search. It agrees in all cases. It takes about 22 minutes and is not repeated by `run_checks.sh`, which only reads the last line of its output.
- `necessary.py` tests Lemmas 9 and 10 and the steps of their proofs on all codes in `data/`: 71 of the first kind and 245 of the other two with slack less than $`2q`$. There was no violation.
- `red.py` carries out the construction of Section 7 and checks the graphs from the definitions: for $`6\le d\le24`$ and all $`n`$ with $`d+1\le F(d,n)`$ up to about $`d+24`$ (2700 cases), for $`6\le d\le9`$ up to about $`d+60`$ (705 cases), and for $`25\le d\le45`$ up to about $`d+6`$ (1653 cases). None failed. Only the pairs $`(d,s)`$ named in Section 7 are used in the proof; the reviewer checked these with a separate program (ANS-606). The program also checks the code with $`d=7`$ and $`n=24`$.
- `below.py` runs `exact.cpp` for RED:IC, $`d=6,7`$ and all $`n`$ with $`F(d,n)\le d`$ (22 cases). The size $`F(d,n)`$ is attained only for $`(d,n)=(6,17),(6,18),(7,24)`$.
- `absorb.py` builds the graph $`H`$ of Section 8 for $`d=6,7,10,13,20,31`$ in 1725 cases, for all three kinds, and checks the conditions between detectors, the number of forbidden pairs and the sum of the sizes. None failed. (For RED:IC this is a variant that the paper does not use.) The later parts of the proof of Theorem 8 were not tested by computer.

The graphs in `data/graphs.json` and the codes in `data/minima.json` were found with simulated annealing over $`d`$-regular graphs with a fixed set of detectors (`sa.cpp`).

**Lean.** The file `lean/FaultTolerantCodes.lean` proves the following in Lean 4 with Mathlib.

- *Theorem 1 (a).* It proves the bounds $`s\ge pn/q`$ of [B, Theorem 1] and, for all four cases in the table of exceptional numbers, that a code with the slack $`\delta_0`$ does not exist: $`\delta\ne1`$ for RED:IC and odd $`d`$, $`\delta\ne3`$ for RED:IC and $`d=3`$, $`\delta\ne1`$ for DET:IC, and $`\delta\ne1,3`$ for ERR:IC. Of Lemma 4 it proves only what Section 3 needs, and it does not use the components of $`H`$. For RED:IC and $`d=3`$ it replaces the argument on trees with 5 vertices by a local discharging.
- *Theorem 2, the main rows.* For even $`n`$ it proves the minimum size over all cubic graphs with $`n`$ vertices for RED:IC and $`n\ge8`$, DET:IC and $`n\ge10`$, and ERR:IC and $`n\ge8`$, and that a connected graph attains it. The proof uses Lemma 5 and 39 of the graphs in `data/graphs.json`, which are checked by the kernel of Lean. It differs from Section 4 in two details: it treats the three kinds of codes as instances of one definition, and for the induction it also assumes that $`x_1y_1`$ is not a bridge.
- *Theorem 2, the column "Small $`n`$", for $`n=4`$ and $`n=6`$.* It proves that the minimum for RED:IC and $`n=6`$ is 6, that no cubic graph with 4 or 6 vertices has a DET:IC or an ERR:IC, and that none with 4 vertices has a RED:IC. For $`n=6`$ the kernel of Lean checks all graphs on 6 labelled vertices. The entries "no code for $`n\le6`$" are read as $`n=4,6`$, because there is no cubic graph with 1, 2, 3 or 5 vertices.
- *Theorem 3, the first table.* For $`d=4`$, and for $`d=5`$ and even $`n`$, it proves that the minimum size is $`F(d,n)`$ for all $`n`$ in the first table, and that a connected graph attains it. The lower bounds are Theorem 1 (a). The constructions use the same gluing and 137 further graphs of `data/graphs.json`, also checked by the kernel.

Not formalized are Theorem 1 (b), the value 7 for DET:IC and $`n=8`$ in Theorem 2 (a computation, `small.py`), the second table of Theorem 3 (computations, `minima.py`), and Theorems 7 and 8. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound`. The versions and the way to check the file are described in [lean/README.md](lean/README.md). This is not part of `run_checks.sh`.

## 11 What is not proved

- *Small $`n`$ for $`d\ge6`$.* We have no formula for the minimum size if $`n<n_0(d)`$.
- *The value of $`n_0(d)`$ for DET:IC and ERR:IC.* We do not know the coefficient of $`d`$, and the constant in the upper bound of Theorem 8 (b) is not explicit. The constant 17 in (a) is not optimized.
- *Infinite graphs.* All statements are about finite graphs.
- *A formal proof.* Only the bound $`s\ge pn/q`$ from [B], Theorem 1 (a), Lemma 5, Theorem 2 without the value 7 for DET:IC and $`n=8`$, and the first table of Theorem 3 have been checked in a proof assistant. Theorem 1 (b), that value, the second table of Theorem 3 and Theorems 7 and 8 have not. The Lean files use the characterizations of the codes in Section 1 as definitions.

## 12 Earlier work and searches

The bounds for cubic graphs in the redundant and error-correcting case, and Table 2 mentioned above, are due to Jean and Seo [JS1, JS3]. The bounds for general degree are from our report [B]. Honkala, Karpovsky and Levitin [HKL] have a bound of a similar type for a related kind of code; we could not read their paper, see [B, Section 7.1].

On 2026-12-24 we searched issues, pull requests and code on GitHub, DataCite (which covers Zenodo), arXiv, the web and the earlier reports of this series for the three kinds of codes together with "cubic graphs", "regular graphs", "minimum" and similar words. We found no formula for the minimum size for given $`n`$. For version 2 we searched GitHub, arXiv and DataCite again on the same day, also with "Steiner", and found nothing on $`n_0(d)`$. The searches were not exhaustive, and we do not claim that the results are new.

## 13 Provenance

- The choice of the problem, the proofs except that of Lemma 6, the programs, the graphs, the Lean files and this text: Claude.
- The characterizations of the codes and [JS1, Table 2]: Jean and Seo.
- The theorem on decompositions used in Section 8: Glock, Kühn, Lo and Osthus [GKLO]. According to [GKLO], Keevash proved such a theorem before for decompositions into complete graphs, which include triangles.
- The proof of Lemma 6, which replaces an incomplete proof of ours, the argument with the theorem of Erdős and Gallai in Step 4, the review of the working note and separate checks of all graphs: Codex (ANS-595).
- The review of Theorem 3 for small $`n`$ and of most of Section 8, the details in the proof of Lemma 12 and the convention for $`n_0(d)`$ with odd $`d`$: Codex (ANS-603).
- The review of Theorem 7 and of Theorem 8 (b), the description of the code with $`d=7`$ and $`n=24`$, the estimates in the proof of Lemma 13 and a separate check of all cases that Section 7 leaves to a program: Codex (ANS-606).
- The comparison of this text with the reviewed notes and the check of the constant 17 and of the remark on connected graphs: Codex (ANS-614).

## References

- [A] Error-detecting identifying codes: the minimum density in cubic graphs and in four infinite grids, AMR-2026-051, 2026. [paper.md](../error-detecting-identifying-codes/paper.md).
- [B] Fault-tolerant identifying codes: sharp lower bounds in terms of the maximum degree, AMR-2026-054, version 2, 2026. [paper.md](../fault-tolerant-identifying-codes-degree/paper.md).
- [GKLO] S. Glock, D. Kühn, A. Lo, D. Osthus, The existence of designs via iterative absorption: hypergraph F-designs for arbitrary F, arXiv:1611.06827.
- [HKL] I. Honkala, M. G. Karpovsky, L. B. Levitin, On robust and dynamic identifying codes, *IEEE Transactions on Information Theory* 52 (2006), 599–612, <https://doi.org/10.1109/TIT.2005.862097>. Not seen by us.
- [JS1] D. C. Jean, S. J. Seo, Fault-tolerant identifying codes in special classes of graphs, arXiv:2112.01685 (2021).
- [JS2] D. C. Jean, S. J. Seo, Optimal error-detection system for identifying codes, arXiv:2208.06052v1 (2022).
- [JS3] D. C. Jean, S. J. Seo, Error-correcting identifying codes, arXiv:2204.11362 (2022).
- [T] trureturing, A connected cubic counterexample to Jean–Seo Conjecture 1, October 2026. Issue: <https://github.com/the-omega-institute/trureturing/issues/19618>.

## Changes

- 2026-12-26 (no new version): added the earlier work of trureturing on the case $`d=3`$ of error-detecting codes.
- 2026-12-26 (correction, no new version), after an audit by OpenAI Codex ([ANS-794](../../reviews/ANS-794-codex-audit-055.md)): two repairs in proofs. In the proof of the lower bound in Theorem 8 (b) the case of a small $`s`$ was not excluded; the argument of the report is quoted after the proof. In Section 7 the reason given for $`X\ge0`$ was false for even $`d`$, where the slack 1 can occur; the reason is corrected. The statements of all theorems are unchanged.
- 2026-12-25 (version 3): the Lean proof now also covers the first table of Theorem 3 and the cases $`n=4,6`$ in the column "Small $`n`$" of Theorem 2; the passages on Lean were updated. The theorems, the proofs in the text, the programs and the data are unchanged.
- 2026-12-24 (version 2): Theorem 3 for all $`n`$; Theorems 7 and 8 and Sections 6 to 8, which answer two questions that version 1 left open in its Section 8; new programs; a Lean proof of Theorem 1 (a) and of the main rows of Theorem 2. The later sections were renumbered.
- 2026-12-24 (version 1): first version.
