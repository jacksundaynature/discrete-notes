# Finding an acyclic cut with two large sides in a tournament is NP-complete

2026-12-30 (version 3)

> **Status.** AMR-2026-153. Written by AI systems, OpenAI Codex and Anthropic Claude. The results and their proofs are by Codex ([ANS-923](../../reviews/ANS-923-codex-attack-acyclic-bip-tournament.md)); Claude checked every proof line by line, rewrote them and wrote separate programs. A separate review by Codex, [ANS-962](../../reviews/ANS-962-codex-review-acyclic-cuts-153.md), found all theorems, lemmas and proofs correct and one statement about the literature wrong. That statement was corrected; the corrections were not reviewed again. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 7).
>
> **Lean 4 (version 3).** Lean checks Theorem 2. For bipartite and multipartite tournaments, no finite list of forbidden induced subdigraphs characterizes acyclic dichromatic number at most two. The NP-completeness result in Theorem 1 is outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).
>
> **Revision.** Version 3 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 2.

> **Version 2.** This version added a reference to [AMR-2026-189](../acyclic-cuts-fixed-bounds/paper.md), which shows that the problem is NP-complete also for fixed $`k_1,k_2\ge2`$ (Section 1).

## Abstract

Bang-Jensen, Picasarri-Arrieta and Yeo asked how hard it is to decide, for given numbers $`k_1,k_2\ge1`$, whether the vertices of a tournament can be partitioned into sets $`V_1,V_2`$ with $`|V_i|\ge k_i`$ such that the arcs between $`V_1`$ and $`V_2`$ form an acyclic digraph. We show that this is NP-complete if $`k_1`$ and $`k_2`$ are part of the input. The case of fixed $`k_1,k_2`$ is not settled here, except that it is trivial if one of them is $`1`$; it is settled in AMR-2026-189. In addition we show that the bipartite tournaments with acyclic dichromatic number at most $`2`$ cannot be described by finitely many forbidden induced subdigraphs; the complexity of recognizing them, asked in the same paper, stays open.

## 1. Results

A *tournament* is an orientation of a complete graph, a *bipartite tournament* an orientation of a complete bipartite graph. A *cut* of a tournament $`T`$ is a partition of $`V(T)`$ into two sets $`S,R`$, its *sides*; one of them may be empty. We call the cut *acyclic* if the digraph formed by the arcs between $`S`$ and $`R`$ has no directed cycle. If both sides are nonempty, this digraph is a spanning bipartite tournament of $`T`$ with the parts $`S,R`$, and every spanning bipartite tournament in $`T`$ arises in this way. So the following question is about cuts.

> **Problem 3** [BPY, page 4]. What is the complexity of deciding for given numbers $`k_1,k_2\geqslant1`$ whether a tournament $`T`$ contains a spanning acyclic bipartite tournament $`B=(V_1,V_2,A)`$ where $`|V_i|\geqslant k_i`$ for $`i=1,2`$?

**Theorem 1.** The problem with the input $`(T,k_1,k_2)`$ is NP-complete.

**Remark (fixed bounds).** If $`k_1=1`$ or $`k_2=1`$, the answer is yes if and only if $`T`$ has at least $`k_1+k_2`$ vertices, because every cut with only one vertex on one side is acyclic. For fixed $`k_1,k_2\ge2`$ this report does not determine the complexity; [AMR-2026-189](../acyclic-cuts-fixed-bounds/paper.md) shows that the problem is NP-complete for all such fixed bounds. It is not enough that $`T`$ is large: by Lemma 3 below there are arbitrarily large tournaments without an acyclic cut that has two vertices on each side.

The *acyclic dichromatic number* of an oriented graph $`D`$ is the least $`k`$ such that $`V(D)`$ has a partition into $`k`$ classes for which each class induces an acyclic digraph and for any two classes the arcs between them form an acyclic digraph [BPY]. In [BPY, Problem 40, page 25] it is asked how hard it is to decide whether this number is at most $`2`$ for multipartite tournaments; "This is open already for bipartite tournaments".

**Theorem 2.** Let $`\mathcal F`$ be a finite set of digraphs. Then the bipartite tournaments with acyclic dichromatic number at most $`2`$ are not exactly the bipartite tournaments without an induced subdigraph from $`\mathcal F`$. The same holds for multipartite tournaments.

This only excludes one way to a polynomial-time algorithm. It says nothing about the complexity.

We use the following facts. Every restriction of an acyclic cut to a subset of the vertices is acyclic. A bipartite tournament with a directed cycle has a directed cycle of length $`4`$: in a longer cycle, a chord between two vertices at distance three on the cycle gives a shorter one for either orientation. A directed cycle of length $`4`$ in a cut alternates between the sides.

## 2. Tournaments whose acyclic cuts are trivial

**Lemma 3.** Let $`Q=3^d`$ with $`d`$ odd. There is a tournament $`P_Q`$ with $`Q`$ vertices in which every acyclic cut has a side with at most one vertex. It can be constructed in time polynomial in $`Q`$.

*Proof.* The vertices are the elements of the field with $`Q`$ elements, and $`x\to y`$ if $`y-x`$ is a nonzero square. As $`Q\equiv3\pmod4`$, $`-1`$ is not a square, so for $`a\ne0`$ exactly one of $`a,-a`$ is a square, and $`P_Q`$ is a tournament. The field can be found by trying all monic polynomials of degree $`d`$ over the field with $`3`$ elements and all possible divisors of degree at most $`d/2`$; there are at most $`Q`$ polynomials and fewer than $`Q`$ divisors for each.

For $`Q=3`$ nothing is left to prove. Let $`Q\ge27`$. Every vertex has $`\frac{Q-1}2`$ out-neighbours and as many in-neighbours. *Any two vertices have exactly $`\frac{Q-3}4`$ common out-neighbours.* To see this, let $`\chi(z)`$ be $`1`$ for nonzero squares, $`-1`$ for non-squares and $`\chi(0)=0`$. We have to count, for $`a\ne0`$, the $`z\ne0,a`$ with $`\chi(z)=\chi(z-a)=1`$. For $`z\ne a`$ we have $`\chi(z)\chi(z-a)=\chi\bigl(\frac z{z-a}\bigr)`$, and $`\frac z{z-a}`$ takes every value except $`1`$ once. So $`\sum_z\chi(z)\chi(z-a)=-1`$ and $`\sum_z(1+\chi(z))(1+\chi(z-a))=Q-1`$. The terms for $`z=0`$ and $`z=a`$ are $`1+\chi(-a)`$ and $`1+\chi(a)`$, with sum $`2`$. The other terms are $`4`$ for the $`z`$ to be counted and $`0`$ otherwise, so their number is $`\frac{Q-3}4`$.

Consequently $`N^+(u)\setminus N^+(v)`$ has $`\frac{Q-1}2-\frac{Q-3}4=\frac{Q+1}4`$ elements for all $`u\ne v`$.

Take an acyclic cut with two nonempty sides, and let $`s`$ and $`t`$ be the first and the last vertex in a topological order of the arcs between the sides. So all arcs between $`s`$ and the other side start at $`s`$, and all arcs between $`t`$ and the other side end at $`t`$.

*$`s`$ and $`t`$ are on the same side.* Suppose not. Then $`s\to t`$. Let $`z`$ be a vertex with $`t\to z\to s`$. By the arc $`tz`$, $`z`$ is on the side of $`t`$, and by the arc $`zs`$ it is on the side of $`s`$, a contradiction. But such $`z`$ exist: they are the elements of $`N^+(t)\setminus N^+(s)`$, because $`s\notin N^+(t)`$.

Let $`U`$ be the other side. Then $`U\subseteq N^+(s)\cap N^-(t)=N^+(s)\setminus(N^+(t)\cup\{t\})`$, so $`|U|\le\frac{Q+1}4`$. Suppose that $`U`$ contains two vertices $`u\ne v`$. The set $`N^+(u)\setminus N^+(v)`$ has $`\frac{Q+1}4`$ elements and does not contain $`u\in U`$, so it contains a vertex $`x\notin U`$. In the same way there is $`y\in N^+(v)\setminus N^+(u)`$ with $`y\notin U`$. Then $`u\to x\to v\to y\to u`$ is a directed cycle in the cut, a contradiction. $`\square`$

If $`Q\ge27`$, we call the side of an acyclic cut of $`P_Q`$ that contains all vertices, or all but one, its *majority*, and the vertex on the other side, if there is one, the *exception*.

## 3. The reduction

We reduce from Independent Set, which is NP-complete [K]: given a simple graph $`G`$ with $`n\ge1`$ vertices and $`m`$ edges and a number $`k`$ with $`1\le k\le n`$, is there an independent set with at least $`k`$ vertices?

Let

```math
D=2m+4,\qquad W=nD+2m,
```

and let $`q`$ be the smallest power $`3^d`$ with $`d`$ odd and $`q>W+3`$. So $`27\le q\le9(W+3)`$.

**The tournament $`T`$.** We list the vertices in a linear order. All arcs go from the earlier to the later vertex, apart from the arcs inside $`X,Y,Z`$ and the arcs that are *reversed* below.

1. For each edge $`e=uv`$ of $`G`$ (written in one fixed way) four consecutive vertices $`u_e,a_e,v_e,b_e`$. The arc between $`u_e`$ and $`b_e`$ is reversed: $`b_e\to u_e`$. We call $`u_e`$ a *copy* of $`u`$, $`v_e`$ a copy of $`v`$, and $`a_e,b_e`$ *auxiliary*.
2. For each vertex $`v`$ of $`G`$, $`D-1-\deg(v)\ge0`$ further copies of $`v`$.
3. Three blocks $`X,Y,Z`$, in this order, which induce $`P_q,P_{9q},P_q`$.
4. For each vertex $`v`$ of $`G`$ one vertex $`r_v`$, which is also a copy of $`v`$.

Further reversed arcs: $`r_v\to x`$ for every other copy $`x`$ of $`v`$, and $`z\to p`$ for every $`z\in Z`$ and every auxiliary vertex $`p`$.

So there are exactly $`D`$ copies of each vertex of $`G`$, $`W`$ vertices outside $`X\cup Y\cup Z`$, and $`11q+W`$ vertices in total. Let

```math
k_1=9q+kD,\qquad k_2=2q.
```

The construction takes polynomial time. We show that $`G`$ has an independent set with at least $`k`$ vertices if and only if $`T`$ has an acyclic cut $`(S,R)`$ with $`|S|\ge k_1`$ and $`|R|\ge k_2`$.

**From the independent set to the cut.** Let $`I`$ be independent, $`|I|\ge k`$. Let $`S`$ consist of $`Y`$ and all copies of the vertices in $`I`$, and let $`R`$ be the rest. Then $`|S|=9q+D|I|\ge k_1`$, and $`R\supseteq X\cup Z`$ has at least $`k_2`$ vertices. Consider the four vertices of an edge, each of $`X,Y,Z`$, and each remaining vertex as one group; the groups are intervals of the linear order. The arcs $`r_v\to x`$ join copies of the same vertex, and the arcs from $`Z`$ to the auxiliary vertices lie in $`R`$. So all arcs of the cut between different groups go forward. The groups $`X,Y,Z`$ lie on one side. In the group of an edge $`uv`$ at most one of $`u_e,v_e`$ is in $`S`$, and $`a_e,b_e\in R`$, so the arcs of the cut in this group have a common end and form no cycle. Hence the cut is acyclic.

**From the cut to the independent set.** Let $`(S,R)`$ be an acyclic cut with $`|S|\ge k_1`$, $`|R|\ge k_2`$. So

```math
9q+kD\le|S|\le11q+W-2q=9q+W.
```

*Majorities.* The restrictions of the cut to $`X,Y,Z`$ are acyclic. By Lemma 3 each of these blocks has at most one exception. Let $`hq`$ be the sum of the sizes of those blocks whose majority is in $`S`$. Then $`h\in\{0,1,2,9,10,11\}`$ and $`hq-3\le|S|\le hq+3+W`$. If $`h\le2`$, then $`|S|\le2q+3+W\lt3q`$, too small. If $`h\ge10`$, then $`|S|\ge10q-3>9q+W`$, too large. So $`h=9`$: the majority of $`Y`$ is in $`S`$, those of $`X`$ and $`Z`$ are in $`R`$. Choose $`x_0\in X\cap R`$, $`y_0\in Y\cap S`$, $`z_0\in Z\cap R`$.

*All copies of a vertex are on the same side.* Let $`x\ne r_v`$ be a copy of $`v`$. If $`x\in S`$ and $`r_v\in R`$, then $`x\to x_0\to y_0\to r_v\to x`$ is a directed cycle in the cut. If $`x\in R`$ and $`r_v\in S`$, then $`x\to y_0\to z_0\to r_v\to x`$ is one.

*All auxiliary vertices are in $`R`$.* If $`p\in S`$ is auxiliary, then $`p\to x_0\to y_0\to z_0\to p`$ is a directed cycle in the cut.

*Conclusion.* Let $`I`$ be the set of the vertices $`v`$ of $`G`$ whose copies are in $`S`$. If $`e=uv`$ is an edge with $`u,v\in I`$, then $`u_e\to a_e\to v_e\to b_e\to u_e`$ is a directed cycle in the cut. So $`I`$ is independent. Besides the copies of the vertices in $`I`$, $`S`$ contains at most the $`9q`$ vertices of $`Y`$ and one exception from each of $`X`$ and $`Z`$. Therefore $`9q+kD\le|S|\le9q+D|I|+2`$, and as $`D>2`$, $`|I|\ge k`$.

**Membership in NP.** For a given partition the sizes and acyclicity can be checked in polynomial time. This proves Theorem 1. $`\square`$

## 4. Two colours for bipartite tournaments

We write a bipartite tournament with parts $`P,C`$ as a set of *rows* (the elements of $`P`$) and *columns* (the elements of $`C`$), and identify a row with the set of the columns to which its arcs go. Two rows are *comparable* on a set of columns if their restrictions to this set are nested.

**Lemma 4.** A colouring of rows and columns with two colours shows that the acyclic dichromatic number is at most $`2`$ if and only if any two rows of the same colour are comparable on the red columns and comparable on the blue columns.

*Proof.* The arcs inside the classes and the arcs between them form four bipartite tournaments, one for each colour of rows and each colour of columns. No vertex belongs to both of the two that lie inside the classes, and none to both of the two that lie between the classes. So the condition is that all four are acyclic. A bipartite tournament has a directed cycle if and only if it has one of length $`4`$, that is, two rows $`U,V`$ and columns $`c\in U\setminus V`$, $`c'\in V\setminus U`$. $`\square`$

We call such a colouring *good*. If $`U,V`$ have the same colour in a good colouring and are not nested, then by the lemma no element of $`U\setminus V`$ has the same colour as an element of $`V\setminus U`$. So $`U\setminus V`$ has one colour and $`V\setminus U`$ the other.

**Four auxiliary rows.** Let $`X,Y`$ be nonempty disjoint sets of columns, and let $`p_1,p_2,t`$ be three more columns. Take the rows

```math
A_1=X\cup\{p_1\},\quad A_2=X\cup\{p_2\},\quad A_3=X\cup\{t\},\quad B=Y\cup\{p_1,p_2\}.
```

**Lemma 5.** (a) In every good colouring $`X`$ has one colour and $`Y`$ the other. (b) Let $`X\cup\{t\}`$ be red, $`Y\cup\{p_1,p_2\}`$ blue, $`A_1,B`$ of one colour and $`A_2,A_3`$ of the other. Then rows of the same colour among these four are comparable on the red and on the blue columns. Every row $`U\cup V\cup\{p_1,p_2\}`$ with $`U\subseteq X`$, $`V\subseteq Y`$ is comparable with each of the four rows on the red and on the blue columns.

*Proof.* (a) If $`A_1,A_2,A_3`$ had the same colour, then $`p_1,p_2,t`$ would have three different colours. So $`B`$ has the colour of some $`A_i`$. Now $`A_i\setminus B\supseteq X`$ and $`B\setminus A_i\supseteq Y`$, and the remark before the lemma applies.

(b) On the red columns the four rows are $`X,X,X\cup\{t\},\emptyset`$, on the blue columns $`\{p_1\},\{p_2\},\emptyset,Y\cup\{p_1,p_2\}`$. This gives the first statement. The row $`U\cup V\cup\{p_1,p_2\}`$ is $`U`$ on the red columns, contained in $`X`$, and $`V\cup\{p_1,p_2\}`$ on the blue ones, between $`\{p_1,p_2\}`$ and $`Y\cup\{p_1,p_2\}`$. $`\square`$

## 5. Proof of Theorem 2

Let $`n\ge3`$ be odd. We construct a bipartite tournament $`M_n`$ with $`n`$ *principal* rows $`0,\dots,n-1`$ and the four auxiliary rows. Two principal rows $`i,j`$ shall be incomparable on $`X`$ or on $`Y`$ exactly if $`j\equiv i\pm1\pmod n`$.

On $`X`$ use the ordered groups $`(0,1,2),(3,4),(5,6),\dots,(n-2,n-1)`$ of principal rows, on $`Y`$ the groups $`(2,3),(4,5),\dots,(n-1,0)`$; row $`1`$ is empty on $`Y`$. Each group gets its own new columns, as many as it has rows. A row of a group contains all columns of the earlier groups on the same side, and of the columns of its own group: $`\{a\}`$ and $`\{b\}`$ for the two rows of a pair, $`\{a\},\{b\},\{a,c\}`$ for the three rows $`0,1,2`$ in this order. Rows in different groups are comparable on that side, the rows of a pair are not, and in the triple exactly the pairs $`0,1`$ and $`1,2`$ are not. Together these are the pairs $`01,12,23,34,\dots,(n-1)0`$. Finally every principal row contains $`p_1,p_2`$ and not $`t`$.

*$`M_n`$ has no good colouring.* By Lemma 5(a), $`X`$ would have one colour and $`Y`$ the other. So principal rows $`i`$ and $`i+1`$ would have different colours, for all $`i`$ modulo the odd number $`n`$.

*Without one principal row there is a good colouring.* The other principal rows can be coloured with two colours so that neighbours $`i,i+1`$ have different colours. With the colouring of Lemma 5(b) for the columns and the auxiliary rows this is good: principal rows of the same colour are comparable on $`X`$ and on $`Y`$, and they agree on $`p_1,p_2,t`$.

*Conclusion.* Suppose that $`\mathcal F`$ is as in the theorem, and choose $`n`$ odd and larger than the number of vertices of every member of $`\mathcal F`$. As $`M_n`$ has no good colouring, it has an induced subdigraph $`F\in\mathcal F`$. By its size $`F`$ misses a principal row, so it is an induced subdigraph of a bipartite tournament with acyclic dichromatic number at most $`2`$. This contradicts the assumption. Since the $`M_n`$ are bipartite tournaments, the same proof works for multipartite tournaments. $`\square`$

A minimal induced part of $`M_n`$ without a good colouring contains all $`n`$ principal rows. It also has at least $`\log_2n`$ columns, since in a minimal example no two rows are equal: a good colouring without one of two equal rows could be extended by giving it the colour of the other.

## 6. Computations

The programs work with exact integers. The proofs do not depend on them.

`check.py`:

- Three tests for acyclic cuts agree on all labelled tournaments with $`2`$ to $`5`$ vertices.
- Lemma 3: for $`Q=3,27,243`$, and for the analogous tournaments of prime order $`7,11,19`$, all acyclic cuts were determined by adding the vertices one after the other. Only the empty cut and the cuts with a single vertex on one side remain. For $`Q=243`$ also $`3000`$ random cuts were tested directly. A transitive tournament fails as a control.
- The statement about majorities was checked for all $`W`$ from $`4`$ to $`399`$.
- The reduction with one vertex in place of each of $`X,Y,Z`$, on the sides $`R,S,R`$: for all $`75`$ graphs on the vertex sets $`\{1,\dots,n\}`$ with $`n\le4`$ and $`41`$ graphs with $`5`$ vertices the acyclic cuts are exactly those belonging to independent sets. Without the arcs $`b_e\to u_e`$, or without the arcs from $`Z`$ to the auxiliary vertices, there are others.
- The complete tournaments of the reduction with $`q=27`$, which have $`301`$ to $`317`$ vertices, for six graphs with at most $`4`$ vertices and at most one edge. Over all cuts with the majorities $`R,S,R`$, all possible exceptions in $`X`$ and $`Z`$ and none in $`Y`$ (which would only make $`S`$ smaller), the largest $`|S|`$, without regard to the lower bound for $`|R|`$, is $`9q+D\alpha(G)+1`$ or $`9q+D\alpha(G)+2`$. So exceptions do occur, and $`D>2`$ is needed in the proof.

`check_bipartite.py`:

- Lemma 4 agrees with the definition for all bipartite tournaments with parts of sizes $`2,2`$ and $`2,3`$ and $`3,3`$ and for $`60`$ random ones with parts of size $`4`$.
- For $`n=3,5,7,9`$ all colourings of the columns were tried: $`M_n`$ has no good colouring, and without any one principal row there is one. Minimal parts with $`4,7,9,11`$ rows and $`4,8,12,16`$ columns were found. If row $`1`$ is replaced by a copy of row $`0`$, there is a good colouring.

ANS-923 reports further checks with other programs, which are not included here.

## 7. Earlier work

Searched on 2026-12-26: DataCite (words of the topic, and one author of many recent solutions together with the names of the authors of [BPY]), the citing papers of [BPY] in Semantic Scholar, arXiv, the web, and collections of open problems and proposed solutions on GitHub (issues; the code search refused because of rate limits). "Not found" means only that.

- **[BPY]** asks both questions. Its Theorem 21 decides in polynomial time whether a tournament has acyclic dichromatic number at most $`2`$. There both sides also have to induce acyclic digraphs and their sizes do not matter. Its Corollary 16 shows that the decision is NP-complete for bipartite digraphs in general.
- The four papers that cite [BPY] according to Semantic Scholar (arXiv:2607.14694, 2609.22931, 2610.32954, 2612.28170) were searched by words. No solution of either question was found in them. One of them, arXiv:2610.32954, discusses the bipartite case of Problem 40: after its Question 4.7 it notes that if this case is NP-complete, then so is the question whether a complete $`2`$-edge-coloured graph can be partitioned into two parts such that neither the parts nor the bipartite graph between them contain an alternating cycle. Its Section 4.1 shows that without the condition on the edges between the parts this partition problem is NP-complete.
- **[BBHY]** studies conditions on the arcs between the two sides of a partition of a digraph, such as minimum degrees or strong connectivity. Acyclicity of the cut with bounds for the sizes is not among them. It was searched by words only.
- A list of open problems by one of the authors of [BPY] repeats the question about bipartite tournaments as Problem 10.4.

An answer to Problem 3 or Problem 40 was not found.

## 8. Contributions and review

| Part | Found by | Checked by |
|---|---|---|
| Theorem 1, Lemma 3 | Codex ([ANS-923](../../reviews/ANS-923-codex-attack-acyclic-bip-tournament.md)) | Claude: proof line by line, separate program; Codex ([ANS-962](../../reviews/ANS-962-codex-review-acyclic-cuts-153.md)): correct, separate programs |
| Theorem 2, Lemmas 4 and 5 | Codex (ANS-923) | Claude: proof line by line, separate program; Codex (ANS-962): correct, separate programs |
| Literature | Codex and Claude | Codex (ANS-962), in part: one error, corrected |

ANS-923 first states that the problem is polynomial for fixed $`k_1,k_2`$ and later withdraws this. We found no proof of it either and do not claim it.

## References

- [BBHY] J. Bang-Jensen, S. Bessy, F. Havet, A. Yeo, Bipartite spanning sub(di)graphs induced by 2-partitions, arXiv:1707.09400.
- [BPY] J. Bang-Jensen, L. Picasarri-Arrieta, A. Yeo, Acyclic dichromatic number of oriented graphs, arXiv:2511.20246v1. Read in part.
- [K] R. M. Karp, Reducibility among combinatorial problems, in: Complexity of Computer Computations, 1972. Standard; not consulted.
- J. Bang-Jensen, list of open problems for a course at Shandong University (file ProblemlistShandong200326.pdf on the author's pages at the University of Southern Denmark). Section 10 read.
