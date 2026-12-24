# The minimum size of fault-tolerant identifying codes in regular graphs with a given number of vertices

2026-12-24 (version 1)

> **Status.** AMR-2026-058. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed a working note in Japanese with the same theorems ([ANS-595](../../reviews/ANS-595-codex-codes-n.md)). It found Theorems 1 (a), 2 and 3 and Lemmas 4 and 5 proved, and verified all graphs with its own program. It found a gap in our proof of Lemma 6, on which Theorem 1 (b) depends, and gave a complete repair. **The proof of Lemma 6 below is the reviewer's.** With it the review calls Theorem 1 (b) proved. This English text was written separately and was not reviewed. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed.

## Abstract

The report AMR-2026-054 gives lower bounds for the size of redundant, error-detecting and error-correcting identifying codes in graphs with $n$ vertices and maximum degree at most $\Delta$. They are attained by some $\Delta$-regular graphs, but only for special values of $n$. Here we ask for the smallest size of such a code over all $d$-regular graphs with exactly $n$ vertices. For every $d\ge3$ and all large $n$ with $nd$ even, it is the bound rounded up to an integer, except for a few residue classes of $n$, in which it is larger by one. We determine these classes. The proof writes the difference between $|S|$ and the bound as an exact sum of nonnegative terms. For cubic graphs we find the answer for every $n$. For example, an error-detecting identifying code in a cubic graph with $n\ge10$ vertices has at least $\lceil18n/25\rceil$ vertices, and at least one more if $n\equiv18\pmod{50}$, and this is best possible for every even $n\ge10$.

## 1 Definitions and results

We use the notation of [B]. Graphs are finite and simple. For a set $S$ of vertices, the *detectors*, let $N_S[v]=N[v]\cap S$, $x_v=|N_S[v]|$, $s=|S|$ and $n=|V|$. The set $S$ is

- a *redundant identifying code* (RED:IC) if $x_v\ge2$ for all $v$ and $|N_S[u]\triangle N_S[v]|\ge2$ for all $u\ne v$;
- an *error-detecting identifying code* (DET:IC) if $x_v\ge2$ for all $v$, and for all $u\ne v$ at least one of $N_S[u]\setminus N_S[v]$ and $N_S[v]\setminus N_S[u]$ has at least two elements;
- an *error-correcting identifying code* (ERR:IC) if $x_v\ge3$ for all $v$ and $|N_S[u]\triangle N_S[v]|\ge3$ for all $u\ne v$.

These are the characterizations of Jean and Seo [JS1, JS2, JS3].

Let $p/q$ be $4/(2d+1)$ for RED:IC, $18/(6d+7)$ for DET:IC and $15/(5d+3)$ for ERR:IC. By [B, Theorem 1], a code in a graph with $n$ vertices and maximum degree at most $d$ has $s\ge pn/q$. (That theorem also has a proof in Lean 4, see [B].) We call the integer $\delta=qs-pn\ge0$ the *slack*. Let $s_0=\lceil pn/q\rceil$, and let $\delta_0=qs_0-pn$, so $0\le\delta_0<q$. We call $n$ *exceptional* in the following cases.

| Code | $n$ is exceptional if |
|---|---|
| RED:IC | $d$ is odd and $\delta_0=1$, or $d=3$ and $\delta_0=3$ |
| DET:IC | $\delta_0=1$ |
| ERR:IC | $\delta_0\in\lbrace1,3\rbrace$ |

Let $F(d,n)=s_0+1$ if $n$ is exceptional and $F(d,n)=s_0$ otherwise. If $d$ is odd and $n$ is even, the slack of an ERR:IC is even, so there are no exceptional $n$ in this case.

**Theorem 1.** Let $d\ge3$, and consider one of the three kinds of codes.

- (a) Every code in a graph with $n$ vertices and maximum degree at most $d$ has at least $F(d,n)$ vertices.
- (b) There is a number $n_0(d)$ such that for every $n\ge n_0(d)$ with $nd$ even there is a connected $d$-regular graph with $n$ vertices and a code of exactly $F(d,n)$ vertices.

**Theorem 2** (cubic graphs; the constructions are computer-assisted). For even $n$, the minimum size of a code over all cubic graphs with $n$ vertices is as follows.

| Code | Minimum size | Larger by one if | Small $n$ |
|---|---|---|---|
| RED:IC, $n\ge8$ | $\lceil4n/7\rceil$ | $n\equiv8$ or $12\pmod{14}$ | 6 for $n=6$; no code for $n=4$ |
| DET:IC, $n\ge10$ | $\lceil18n/25\rceil$ | $n\equiv18\pmod{50}$ | 7 for $n=8$; no code for $n\le6$ |
| ERR:IC, $n\ge8$ | $\lceil5n/6\rceil$ | never | no code for $n\le6$ |

In the ranges of the first column the minimum is attained by a connected graph.

For redundant codes and $n\le20$ these values were known: Jean and Seo computed the least size over all connected cubic graphs [JS1, Table 2]. Their values $6,6,8,8,10,11,12$ for $n=8,10,\dots,20$ agree with Theorem 2, including the exceptional cases $n=8$ and $n=12$. Their value for $n=6$ is 6.

**Theorem 3** (computer-assisted). For $d=4$ and $d=5$ the minimum size over all $d$-regular graphs with $n$ vertices is $F(d,n)$ for the following $n$, where $n$ is even if $d=5$.

| Code | $d=4$ | $d=5$ |
|---|---|---|
| RED:IC | $n\ge11$ | $n\ge14$ |
| DET:IC | $n\ge11$ | $n\ge20$ |
| ERR:IC | $n\ge13$ and $n=10,11$ | $n\ge16$ and $n=12$ |

For some smaller $n$ we do not know the minimum (Section 8).

Theorem 2 answers a question left open in [A] and [B]: what happens for error-detecting codes in cubic graphs if $n$ is not a multiple of 50. It also explains the case $n=18$, which needed a separate argument in [A].

## 2 The slack as a sum

Let $G$ be a graph with $n$ vertices and maximum degree at most $\Delta$, and let $S$ be a code. In the formulas for $q$ we write $\Delta$ for $d$. Let $H$ be the subgraph induced by $S$, and

- $D=\sum_{u\in S}(\Delta-\deg u)$;
- $X=\sum(x_v-2)$ for RED:IC and $X=\sum\max(x_v-3,0)$ for the other two kinds, the sums over the non-detectors $v$.

Counting pairs in two ways gives $\sum_vx_v=(\Delta+1)s-D$. For DET:IC and ERR:IC, a detector is *high* if its degree $x_u-1$ in $H$ is at least 3, and *low* otherwise. Let $h$ be the number of high detectors, $K$ the sum of their degrees in $H$, $e$ the number of edges of $H$ between high detectors, $a$ the number of detectors of degree 1 in $H$ and $n_2$ the number of vertices $v$ of $G$ with $x_v=2$.

**Lemma 4.** The slack is

```math
\begin{aligned}
\text{RED:IC:}\quad&\delta=2D+2X+\sum_C(4e_C-3t_C),\\
\text{DET:IC:}\quad&\delta=6D+3(s-2n_2)+5(K-3h)+(h-a)+2e+6X,\\
\text{ERR:IC:}\quad&\delta=5D+4(K-3h)+2e+5X,
\end{aligned}
```

where $C$ runs over the components of $H$, and $t_C$ and $e_C$ are the numbers of vertices and edges of $C$. All terms are nonnegative integers.

*Proof.* RED:IC. We have $\sum_vx_v=2n+X+\sum_{u\in S}(x_u-2)=2n+X+\sum_C(2e_C-t_C)$. Insert this into $\delta=2(\Delta+1)s-s-4n$ and use $s=\sum_Ct_C$. By [B, Section 2.1], $t_C\ge4$. If $e_C=t_C-1+j$ with $j\ge0$, then $4e_C-3t_C=t_C-4+4j\ge0$.

DET:IC. By [B, Section 2.2], low detectors are adjacent only to high detectors, $n_2\le s/2$ and $a\le h$. Let $b$ be the number of low detectors of degree 2 in $H$. Then $a+2b=K-2e$ and $s=h+a+b$, so $2s=2h+a+K-2e$. Moreover $(\Delta+1)s-D=3n-n_2+(K-2h)+X$. Insert this into $\delta=6(\Delta+1)s+s-18n$ to get $\delta=s+6D-6n_2+6K-12h+6X$. On the other hand, the formula for $2s$ gives

```math
3(s-2n_2)+5(K-3h)+(h-a)+2e=s-6n_2+6K-12h .
```

ERR:IC. By [B, Section 2.3], low detectors have degree 2 in $H$ and are adjacent only to high detectors. If $b$ is their number, $2b=K-2e$, so $2s=2h+K-2e$. Moreover $(\Delta+1)s-D=3n+(K-2h)+X$. Insert both into $\delta=5(\Delta+1)s-2s-15n$. ∎

## 3 Proof of Theorem 1 (a)

A code with $s<s_0$ would have $\delta<0$. We show that a code with $s=s_0$ does not exist if $n$ is exceptional, that is, that the exceptional values of $\delta$ do not occur.

*DET:IC, $\delta=1$.* Since $\delta\equiv(6\Delta+7)s\equiv s\pmod2$, $s$ is odd. So $s-2n_2\ge1$ and $\delta\ge3$, a contradiction.

*ERR:IC, $\delta\in\lbrace1,3\rbrace$.* By Lemma 4, $\delta$ is a sum of numbers 2, 4 and 5. This is impossible for 1 and 3.

*RED:IC, $\Delta$ odd, $\delta=1$.* Then $D=X=0$, one component of $H$ has $4e_C-3t_C=1$ and all others have 0. By the formula $t_C-4+4j$, one component has 5 vertices and all others have 4. So $s\equiv1$ and $\delta=(2\Delta+1)s-4n\equiv2\Delta+1\equiv3\pmod4$, a contradiction.

*RED:IC, $\Delta=3$, $\delta=3$.* First, no component has $4e_C-3t_C=1$. It would be a tree with 5 vertices and maximum degree at most 3. In such a tree some leaf $l$ is adjacent to a vertex $c$ of degree 2. Let $y$ be the other neighbour of $c$. Then $N_S[l]=\lbrace l,c\rbrace$ and $N_S[c]=\lbrace l,c,y\rbrace$ differ in only one element. Therefore $D=X=0$, one component has the value 3 and all others have 0. The former is a tree with 7 vertices, so $s\equiv7\equiv3$ and $\delta\equiv7s\equiv1\pmod4$, a contradiction. ∎

## 4 Gluing, and the proof of Theorems 2 and 3

**Lemma 5.** Let $G_1,G_2$ be disjoint connected $d$-regular graphs with codes $S_1,S_2$ of the same kind. In $G_i$ let $x_i$ be a non-detector and $y_i$ a detector adjacent to it; for DET:IC let also $|N_{S_i}[x_i]|\ge3$. Suppose that $x_2y_2$ is not a bridge of $G_2$. Remove the edges $x_1y_1$ and $x_2y_2$ and add $x_1y_2$ and $x_2y_1$. The new graph is connected and $d$-regular, and $S_1\cup S_2$ is a code of the same kind in it.

*Proof.* Only the sets of $x_1$ and $x_2$ change, and they keep their sizes. The set of $x_1$ has at most as many elements in common with the set of another vertex of $G_1$ as before. It has at most $y_2$ in common with the set of a vertex of $G_2$ other than $x_2$, and nothing with that of $x_2$. The same holds for $x_2$. If two sets share at most one element, the condition holds: for RED:IC the symmetric difference is at least $2+2-2=2$; for ERR:IC it is at least $3+3-2=4$; for DET:IC the larger set has at least 3 elements, so at least two are not in the other. The graph $G_2-x_2y_2$ is connected. Every component of $G_1-x_1y_1$ contains $x_1$ or $y_1$, and is therefore joined to it. ∎

Suppose that $G_2$ has $N$ vertices and slack 0. Then $n$ and $n+N$ have the same $\delta_0$, and $F(d,n+N)=F(d,n)+|S_2|$. So if $F(d,n)$ is attained by a graph with an edge as required for $x_1y_1$, then $F(d,n+N)$ is attained too. The new graph contains the edge $x_1y_2$, so the step can be repeated.

*Proof of Theorems 2 and 3.* The lower bounds are Theorem 1 (a). The file `data/graphs.json` contains 289 connected graphs with codes of size $F(d,n)$. For each $d\in\lbrace3,4,5\rbrace$ and each kind there is one with slack 0 and $N$ vertices:

| $N$ | RED:IC | DET:IC | ERR:IC |
|---|---|---|---|
| $d=3$ | 14 | 50 | 12 |
| $d=4$ | 18 | 31 | 23 |
| $d=5$ | 22 | 74 | 28 |

There is also one for each of the first $N$ consecutive values of $n$ in the ranges of the theorems (only even $n$ if $d$ is odd), and for the additional values $n=10,11,12$ in Theorem 3. With one exception they contain an edge as required for $x_1y_1$. The exception is $n=10$ for DET:IC and $d=3$; there we use the graph with 60 vertices in the file to continue. The program `check.py` verifies all these statements. For $n\le8$ and $d=3$, `small.py` examines all cubic graphs. ∎

## 5 Proof of Theorem 1 (b)

Let $n$ be large, $s=F(d,n)$ and $\delta=qs-pn$. Then $0\le\delta<2q$, and $\delta$ is not one of the exceptional values: if $n$ is exceptional, $\delta=\delta_0+q\ge q+1$. So $s$ is large and $\delta$ is bounded. We construct a $d$-regular graph, so $D=0$.

**Step 1: the graph $H$.**

*RED:IC.* If $d$ or $\delta$ is even, let $X=0$ and $r=\delta$. If both are odd, let $X=1$ and $r=\delta-2$; then $r\ge1$, and $r\ge3$ if $d=3$. Note that $d$ even gives $s\equiv\delta$ and $d$ odd gives $s\equiv-\delta\pmod4$. In all cases $s\equiv r\pmod4$.

- If $d\ge4$, let $H$ consist of $r$ stars $K_{1,4}$ and otherwise stars $K_{1,3}$.
- If $d=3$, use the tree $T_6$, two adjacent vertices with two leaves each, and the tree $T_7$, a path $c,m,c'$ with two leaves at $c$ and two at $c'$. If $r$ is odd take one $T_7$ and $(r-3)/2$ copies of $T_6$. If $r$ is even take $r/2$ copies of $T_6$. The other components are stars $K_{1,3}$.

The values $4e_C-3t_C=t_C-4$ of the components have the sum $r$, and the number of vertices is $s$ for a suitable number of stars $K_{1,3}$, because $s\equiv r\pmod4$.

*DET:IC.* We have $\delta\equiv s$ modulo 2 and modulo 3. Let $e=\delta/2$ if $s$ is even and $e=(\delta-3)/2$ if $s$ is odd; $e\ge0$ because $\delta\ne1$. Then $2e\equiv s\pmod3$, so $s+e\equiv0\pmod3$. Let $h=(s+e)/3$. Take a cycle with the vertices $c_1,\dots,c_h$ and choose $e$ of its edges that are far from each other. Subdivide each of the other $h-e$ edges by a vertex, called a *middle vertex*. Add a leaf at every $c_i$. This graph $H$ has $2h+(h-e)=s$ vertices. Divide the middle vertices into pairs of vertices that are far from each other in $H$; if $s$ is odd, one middle vertex is left over. Let $X=0$.

*ERR:IC.* If $\delta$ is even let $X=0$ and $e=\delta/2$. If $\delta$ is odd let $X=1$ and $e=(\delta-5)/2$; $e\ge0$ because $\delta\ne1,3$, and $d$ is even, so $d\ge4$. Since $\delta\equiv3s\pmod5$, $h=2(s+e)/5$ is an even integer. Take a connected cubic graph with $h$ vertices, choose $e$ of its edges that are far from each other, and subdivide each of the other edges by a middle vertex. This graph $H$ has $h+\frac32h-e=s$ vertices.

**Step 2: the conditions between detectors.** A set $N_S[u]$ with $u\in S$ depends only on $H$.

- *RED:IC.* The sets of two leaves are different, and the set of a leaf is contained in the set of its neighbour, which has at least 4 elements. The sets of the two centres in $T_6$ have symmetric difference 4, and in $T_7$ those of $m$ and $c$ have symmetric difference 3.
- *DET:IC.* The sets of the vertices $c_i$ have 4 elements and share at most 2 with every other set. The sets of the middle vertices have 3 elements and share at most one with each other and with those of the leaves. The sets of the leaves are disjoint.
- *ERR:IC.* The sets of two middle vertices have 3 elements each and share at most one. All other pairs of sets share at most two elements, and at least one of the two has 4 elements. So the symmetric difference is at least 3.

**Step 3: the sets of the non-detectors.** We assign a size to each of the $n-s$ non-detectors. For RED:IC the size is 2. For DET:IC the pairs of middle vertices are sets of size 2, and all other sizes are 3. For ERR:IC the size is 3. If $X=1$, one size is larger by one. The sum of these sizes is $\sum_{u\in S}(d-\deg_Hu)$, because the identity of Lemma 4 holds with $D=0$. Let $g(u)$ be $d-\deg_Hu$, minus 1 if $u$ is in one of the pairs of middle vertices. Then $g(u)\ge0$.

**Lemma 6.** If $s$ is large enough, there are sets of detectors with the prescribed sizes (without the pairs of middle vertices) such that each $u$ is in exactly $g(u)$ of them, two different sets share at most one element, and no set contains two elements of a set $N_S[w]$ with $w\in S$ or a pair of middle vertices chosen in Step 1.

*Proof* (taken from the review ANS-595, Section 3, with the notation adapted). We call the sets to be filled *rows*. The pairs of middle vertices are fixed before and are not among the rows. At first a row may contain a detector several times. Let $L\le4$ be a bound for the sizes of the rows, and let $T=\sum_ug(u)$ be the total number of memberships $(A,x)$, where $x$ is an entry of the row $A$. Call a pair of detectors *forbidden* if it is contained in some $N_S[w]$ with $w\in S$ or is one of the chosen pairs of middle vertices.

For a given allocation, let $\Gamma$ be the graph on $S$ in which two different detectors are adjacent if they form a forbidden pair or occur together in a row. A detector is in at most $d+1$ sets $N_S[w]$, each with at most $d$ other elements, and in at most one chosen pair. So it is in at most $d(d+1)+1$ forbidden pairs. The rows add at most $d(L-1)\le3d$ neighbours. Hence the degrees in $\Gamma$ are at most $\beta=d^2+4d+1$. For a row $A$, at most $L(1+\beta^2)$ detectors have distance at most 2 from some element of $A$, and they account for at most $Ld(1+\beta^2)$ memberships. So if $T>Ld(1+\beta^2)$, there is a membership $(B,z)$ such that $z$ has distance at least 3 from every detector in $A$. We call it *far* from $A$. Then $z$ is not in $A$, and no element of $A$ is in $B$.

*First step: no repeated entries.* Take an allocation that minimizes $\sum_A\sum_u\binom{m_A(u)}2$, where $m_A(u)$ is the number of times $u$ occurs in $A$. Suppose that $m_A(x)\ge2$. Let $(B,z)$ be far from $A$, and exchange one $x$ in $A$ with one $z$ in $B$. Since $z$ was not in $A$ and $x$ was not in $B$, the sum changes by $-(m_A(x)-1)-(m_B(z)-1)<0$, a contradiction. So there are allocations without repeated entries.

*Second step: no bad memberships.* Among the allocations without repeated entries take one with the least number of *bad* memberships, where $(A,x)$ is bad if for another element $y$ of $A$ the pair $\lbrace x,y\rbrace$ is forbidden or contained in another row. Suppose that $(A,x)$ is bad. Let $(B,z)$ be far from $A$ and exchange $x$ and $z$. There are still no repeated entries. The new pairs are $\lbrace z,y\rbrace$ with $y\in A\setminus\lbrace x\rbrace$ and $\lbrace x,y'\rbrace$ with $y'\in B\setminus\lbrace z\rbrace$. By the distance condition they are not forbidden and were in no row before. The two changed rows do not contain a common new pair, because $x$ is no longer in $A$ and $z$ is no longer in $B$. So the two new memberships are not bad, no other membership becomes bad, and the bad membership $(A,x)$ has disappeared. This contradicts the choice of the allocation.

Finally, $T\to\infty$ for fixed $d$ and $s\to\infty$. For RED:IC, if $H$ has $c$ components, $T=ds-2(s-c)\ge s$. For DET:IC, each of the $h$ leaves has $g(u)=d-1\ge2$. For ERR:IC, each of the $\frac32h-e$ middle vertices has $g(u)=d-2\ge1$, and $e$ is bounded. ∎

The set of a non-detector now shares at most one element with every other set $N_S[v]$, and the pairs of middle vertices are disjoint from each other and from the sets of the leaves. As in the proof of Lemma 5, all conditions of the code follow.

**Step 4: the edges between non-detectors.** A non-detector whose set has $k$ elements needs $d-k$ further edges. The sum of these numbers is $d(n-s)-(ds-2|E(H)|)$, which is even because $nd$ is even. For ERR:IC and $d=3$ all these numbers are 0. In all other cases the number $t$ of positive ones tends to infinity with $n$, because there are many sets with two elements (RED:IC, DET:IC) or many sets with three elements and $d\ge4$ (ERR:IC). A sequence of nonnegative integers with an even sum, all at most $R$, with $t\ge R(R+1)$ positive entries, is the degree sequence of a simple graph. This follows from the theorem of Erdős and Gallai: for $k\le R$ the right side of their inequality is at least $t-k\ge R^2\ge kR$, and for $k\ge R+1$ it is at least $k(k-1)\ge kR$. The sets $N_S[v]$ do not change.

**Step 5: connectedness.** For DET:IC and ERR:IC, $H$ is connected and every non-detector is adjacent to a detector. For RED:IC, take a graph as constructed with the least number of components and suppose that there are at least two. Contract each component of $H$ to a point and delete the edges between non-detectors. Every tree in $H$ has at least three leaves, and each leaf is adjacent to $d-1\ge2$ non-detectors. Each non-detector is adjacent to at least two detectors. So all degrees of the resulting multigraph are at least 2, and each of its components contains a cycle, possibly one that consists of two parallel edges. Through the trees of $H$, which are connected, this cycle gives a cycle in the original graph. So an edge on it is an edge between a non-detector and a detector that is not a bridge. By Lemma 5, two components can be joined, and the new graph is again $d$-regular with a code of the same size. This is a contradiction. ∎

## 6 Examples of exceptional numbers

- *DET:IC.* $n$ is exceptional if and only if $18n\equiv-1\pmod{6d+7}$. This is one residue class modulo $6d+7$. For $d=3$ and even $n$ it is $18$ modulo $50$.
- *RED:IC, $d$ odd.* The condition $\delta_0=1$ means $4n\equiv-1\pmod{2d+1}$. For $d=3$ and even $n$ this is $12$ modulo $14$, and $\delta_0=3$ is $8$ modulo $14$.
- *ERR:IC, $d$ even.* The condition is $15n\equiv-1$ or $-3\pmod{5d+3}$.

## 7 Computations

The checks are exact, use only the standard library of Python 3 and take about 13 seconds together on an Apple M4 Max.

- `ident.py` tests Lemma 4 on random graphs of maximum degree 3 to 6, regular or not, with random codes: 2597 codes of the first kind, 857 of the second and 817 of the third. There was no failure.
- `small.py` examines all cubic graphs with at most 8 vertices and compares $F(3,n)$ for RED:IC with [JS1, Table 2]. The only difference is at $n=6$, where $F(3,6)=4$ and the minimum is 6, as stated in Theorem 2.
- `check.py` verifies the graphs used in Section 4 from the definitions, for all pairs of vertices, carries out one gluing step for each residue class and checks the result. As a control it removes the detector 0 from each code; the result was never a code. This is not a test of minimality, which follows from Theorem 1 (a). The program was written separately from the search. The reviewer verified the 289 graphs, two successive gluing steps for each residue class and the results of `small.py` with a separate program (ANS-595).
- `construct.py` carries out the steps of Section 5 for $d=3,4,5$, all three kinds and all suitable $n$ in an interval of $2q$ numbers, and checks the graphs, also for connectedness. No $n$ failed. A longer run with $d=6$ gave the same result. This is a test of the text and is not used in the proofs.

The graphs in `data/graphs.json` were found with simulated annealing over $d$-regular graphs with a fixed set of detectors (`sa.cpp`).

## 8 What is not proved

- *Small $n$ for $d=4$ and $d=5$.* We did not find codes of size $F(d,n)$ for $d=4$ and $n=6,\dots,10$ (RED:IC), $n=8,9,10$ (DET:IC), $n=8,9,12$ (ERR:IC), nor for $d=5$ and $n=8,10,12$ (RED:IC), even $n$ from 10 to 18 (DET:IC), $n=8,10,14$ (ERR:IC). This was a heuristic search. It does not show that there are none. We did not search for smaller $n$.
- *The size of $n_0(d)$.* The proof gives no explicit value.
- *Infinite graphs.* All statements are about finite graphs.
- *A formal proof.* Nothing in this report has been checked in a proof assistant. Only the bound $s\ge pn/q$ from [B] has.

## 9 Earlier work and searches

The bounds for cubic graphs in the redundant and error-correcting case, and Table 2 mentioned above, are due to Jean and Seo [JS1, JS3]. The bounds for general degree are from our report [B]. Honkala, Karpovsky and Levitin [HKL] have a bound of a similar type for a related kind of code; we could not read their paper, see [B, Section 7.1].

On 2026-12-24 we searched issues, pull requests and code on GitHub, DataCite (which covers Zenodo), arXiv, the web and the earlier reports of this series for the three kinds of codes together with "cubic graphs", "regular graphs", "minimum" and similar words. We found no formula for the minimum size for given $n$. The searches were not exhaustive, and we do not claim that the results are new.

## 10 Provenance

- The choice of the problem, the proofs except that of Lemma 6, the programs, the graphs and this text: Claude.
- The characterizations of the codes and [JS1, Table 2]: Jean and Seo.
- The proof of Lemma 6, which replaces an incomplete proof of ours, the argument with the theorem of Erdős and Gallai in Step 4, the review of the working note and separate checks of all graphs: Codex (ANS-595).

## References

- [A] Error-detecting identifying codes: the minimum density in cubic graphs and in four infinite grids, AMR-2026-051, 2026. [paper.md](../error-detecting-identifying-codes/paper.md).
- [B] Fault-tolerant identifying codes: sharp lower bounds in terms of the maximum degree, AMR-2026-054, version 2, 2026. [paper.md](../fault-tolerant-identifying-codes-degree/paper.md).
- [HKL] I. Honkala, M. G. Karpovsky, L. B. Levitin, On robust and dynamic identifying codes, *IEEE Transactions on Information Theory* 52 (2006), 599–612, <https://doi.org/10.1109/TIT.2005.862097>. Not seen by us.
- [JS1] D. C. Jean, S. J. Seo, Fault-tolerant identifying codes in special classes of graphs, arXiv:2112.01685 (2021).
- [JS2] D. C. Jean, S. J. Seo, Optimal error-detection system for identifying codes, arXiv:2208.06052v1 (2022).
- [JS3] D. C. Jean, S. J. Seo, Error-correcting identifying codes, arXiv:2204.11362 (2022).

## Changes

- 2026-12-24 (version 1): first version.
