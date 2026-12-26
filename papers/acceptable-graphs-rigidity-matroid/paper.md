# For which orders do acceptable graphs for the generic rigidity matroid exist?

2026-12-26 (version 1)

> **Status.** AMR-2026-108. Written by AI systems. The graphs $`H_8`$, $`H_9`$, $`H_{11}`$ and the proof of Proposition 2 are by OpenAI Codex. The verification, the exhaustive searches, Theorem 1 for the other cases and Section 6 are by Anthropic Claude. Another session of OpenAI Codex (report [ANS-957](../../reviews/ANS-957-codex-review-acceptable-108.md)) reviewed a working note with the same theorem and proofs, and found Theorem 1 and Proposition 2 correct. The reviewer had the proofs, so the review was not blind. From that report we took the certificate for the graph $`T`$ (Section 5), the direct proof for $`(d,n)=(2,7)`$ (Section 4) and the notes on the source in Section 2; we checked them. The text was edited after the review; Section 8 lists the changes. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed, and the search for earlier work is incomplete (Section 7).
>
> **Earlier work on $`n=8`$.** For $`d=2`$, $`n=8`$ the existence was already reported in a public repository [S]; see Section 1.
>
> **What rests on what.** Theorem 1 is proved by hand, with two finite exact computations: that the octahedron is a basis of $`R_{3,6}`$ (also classical), and the certificate for $`T`$. It uses results of [DV], which are quoted where they are used. The exhaustive searches of Section 5 are not used in the proof.

## Abstract

Dewar and Vermant call a graph $`G`$ on $`n`$ vertices acceptable for the generic $`d`$-dimensional rigidity matroid $`R_{d,n}`$ if its edge set is a basis, adding any nonedge gives a circuit, and no exchange of an edge for a nonedge gives a graph isomorphic to $`G`$. Such a graph gives a symmetric abstract $`d`$-rigidity matroid different from $`R_{d,n}`$. For $`d=2`$ they constructed acceptable graphs for $`n=10`$, $`n=12`$ and $`n\ge13`$, and left the cases $`n=8,9,11`$ open. We give explicit graphs for these three orders (for $`n=8`$ the existence was reported before in a public repository). We then determine all pairs $`(d,n)`$ with $`d\ge2`$ and $`n\ge d+3`$ for which an acceptable graph exists: for $`n=d+3`$ only $`d=3`$, for $`n=d+4`$ all $`d`$, for $`n=d+5`$ all $`d\ge3`$, and for $`n\ge d+6`$ all $`d`$. This extends the ranges of three results of Dewar and Vermant.

## 1. Question and result

$`R_{d,n}`$ is the generic $`d`$-dimensional rigidity matroid on the edges of $`K_n`$. Dewar and Vermant [DV, Section 3.1] call a graph $`G=([n],E)`$ with $`n\ge d+3`$ *$`R_{d,n}`$-acceptable* if

- (i) $`E`$ is a basis of $`R_{d,n}`$;
- (ii) $`E\cup\{f\}`$ is a circuit for every nonedge $`f`$;
- (iii) $`G-e+f`$ is not isomorphic to $`G`$ for any edge $`e`$ and nonedge $`f`$.

By [DV, Lemma 3.3], making all copies of $`E`$ into circuits then gives a symmetric abstract $`d`$-rigidity matroid $`M_G(R_{d,n})`$. They construct acceptable graphs for $`d=2`$ when $`n=10`$, $`n=12`$ and $`n\ge13`$, note (after Tyomkyn) that there is none for $`n=7`$, and write in Section 4.1:

> The remaining cases to check for $`d=2`$ are for $`n\in\{8,9,11\}`$.

**Theorem 1.** [hand proof with two finite exact computations; uses [DV]] Let $`d\ge2`$ and $`n\ge d+3`$. An $`R_{d,n}`$-acceptable graph exists in exactly the following cases.

| $`n`$ | exists for |
|---|---|
| $`d+3`$ | $`d=3`$ only |
| $`d+4`$ | every $`d\ge2`$ |
| $`d+5`$ | every $`d\ge3`$ (not $`d=2`$) |
| at least $`d+6`$ | every $`d\ge2`$ |

For $`d=2`$ this says: $`n=6`$ and all $`n\ge8`$, but not $`n=5`$ or $`n=7`$.

**Earlier work on $`n=8`$.** The public repository [S] (file `cloud/run/r09.json`, commit `83464d355091a33a271fb4bd113aeb0c2c2cf06c`) already reports an enumeration: for $`n=8`$ exactly 2 of the 608 Laman graphs satisfy the conditions, and for $`n=7`$ none. We cite it for the existence at $`n=8`$; our own exhaustive search gives the same counts. That entry does not mention $`n=9`$ or $`n=11`$.

## 2. Tools

[DV, Section 3.2]: for $`d=2`$ and $`n\ge4`$, $`G`$ is acceptable if and only if it has $`2n-3`$ edges, every vertex set $`W`$ with $`|W|\ge2`$ spans $`e(W)\le2|W|-3`$ edges, $`e(W)\le2|W|-4`$ for $`4\le|W|<n`$, and (iii) holds.

[DV, Lemma 3.4]: if no two degrees of $`G`$ differ by exactly 1, then (iii) holds.

[DV, Lemma 3.5] (coning): if $`G`$ is $`R_{d,n}`$-acceptable and has no vertex of degree $`n-2`$, then its cone is $`R_{d+1,n+1}`$-acceptable and has no vertex of degree $`n-1`$. So one such graph for $`(d,n)`$ gives one for every $`(d+j,n+j)`$ with $`j\ge0`$.

[DV, Sections 3.2 and 3.3]: for $`d=2`$ and $`n=10`$, $`n=12`$ and all $`n\ge13`$ there is an acceptable graph with no vertex of degree $`n-2`$.

**Notes for readers of [DV], Section 3.2** (arXiv version 1; these notes are from ANS-957). They do not change the results used here.

1. At the end of Section 3.2, the bipartite graph on $`n`$ vertices with minimum degree at least 2 and a vertex of degree $`n-2`$ is $`K_{2,n-2}`$, where the text prints $`K_{2,n}`$.
2. In the proof of Lemma 3.7, the sets $`A`$ and $`B`$ are to be taken in the two sides of the new graph, $`X\cup\{a\}`$ and $`Y\cup\{b\}`$.
3. Lemma 3.7 needs $`|X|+|Y|\ge4`$, to leave out the graph $`K_2`$. The construction starts from a graph with 10 vertices.

The graphs that are used from this section satisfy the condition on the degree $`n-2`$: both sides have $`n/2`$ vertices, so no degree is larger than $`n/2<n-2`$.

## 3. The plane, n = 8, 9, 11

**Graphs.** For $`t\in\{2,3\}`$ take vertices $`z,u,v`$, $`x_i,y_i`$ $`(1\le i\le t)`$ and $`w_j`$ $`(1\le j\le3-t)`$, with the edges $`zx_i,zy_i,ux_i,vy_i,x_iy_i`$ and $`zw_j,uw_j,vw_j`$. This gives $`H_8`$ for $`t=2`$ (13 edges, degrees $`5,3^7`$) and $`H_9`$ for $`t=3`$ (15 edges, degrees $`6,3^8`$). The graph $`H_{11}`$ is $`H_9`$ without the edge $`x_1y_1`$, with new vertices $`a,b`$ and new edges $`x_1b,ba,ay_1,zb,ua`$ (19 edges, degrees $`7,4,3^9`$).

**Proposition 2.** [hand proof] $`H_8`$, $`H_9`$ and $`H_{11}`$ are $`R_{2,n}`$-acceptable for $`n=8,9,11`$, and none of them has a vertex of degree $`n-2`$.

*Proof.* The edge counts are $`2n-3`$. Let $`e(W)`$ be the number of edges inside $`W`$.

*Sets $`W`$ without $`z`$, $`|W|\ge3`$.* The graph $`H_n-z`$ has no triangle, and every vertex other than $`u,v,a`$ has degree at most 2 in it. Remove those vertices first; what is left has at most the edge $`ua`$. So $`H_n-z`$ is 2-degenerate. A triangle-free 2-degenerate graph on $`s\ge3`$ vertices has at most $`2s-4`$ edges: this is true for $`s=3`$, and for larger $`s`$ one removes a vertex of degree at most 2. So $`e(W)\le2|W|-4`$.

*Sets $`W`$ with $`z`$, $`4\le|W|<n`$.* Let $`N(z)`$ be the set of neighbours of $`z`$, $`Q=W\cap N(z)`$, $`k=|Q|`$, $`S=W\setminus(N(z)\cup\{z\})`$, $`r=|S|`$ and $`\delta=e(S)`$. The set $`N(z)`$ splits into *pieces*: pairs of adjacent vertices, where each of the two has one more neighbour outside $`N(z)\cup\{z\}`$, called its hub; and single vertices with two hubs. For a pair let $`h`$ be the number of ends in $`Q`$ whose hub is in $`S`$, minus the number of ends in $`Q`$, plus 1 if both ends are in $`Q`$. For a single vertex in $`Q`$ let $`h`$ be the number of its hubs in $`S`$, minus 1; if the vertex is not in $`Q`$ let $`h=0`$. Let $`H`$ be the sum of all $`h`$. Then $`e(W)=2k+H+\delta`$ and $`|W|=1+k+r`$, so $`e(W)\le2|W|-4`$ is equivalent to

```math
H+\delta\le2r-2.\qquad(1)
```

Always $`h\le1`$, with equality only if the whole piece is in $`Q`$ and both hubs are in $`S`$. If $`r=0`$, then $`h=-1`$ for every piece that meets $`Q`$; since $`k\ge3`$ there are at least two such pieces, so $`H\le-2`$. If $`r=1`$, then all $`h\le0`$ and $`\delta=0`$.

For $`H_8`$ and $`H_9`$ there are three pieces, all with the hubs $`u,v`$, and $`\delta=0`$. If $`r=2`$, then $`H=3`$ only for $`W=V`$, so $`H\le2`$ otherwise. This is (1).

For $`H_{11}`$ the pieces are $`x_1b`$ with hubs $`u,a`$; $`x_2y_2`$ and $`x_3y_3`$ with hubs $`u,v`$; and $`y_1`$ with hubs $`v,a`$. The only edge among $`u,v,a`$ is $`ua`$. For $`r=2`$: $`S=\{u,v\}`$ gives $`H+\delta\le2+0`$, $`S=\{u,a\}`$ gives at most $`1+1`$, and $`S=\{v,a\}`$ gives at most $`1+0`$. For $`r=3`$ we have $`H+\delta\le4+1`$ with equality only for $`W=V`$, so $`H+\delta\le4`$ otherwise. This is (1).

Sets with 2 or 3 vertices satisfy $`e(W)\le2|W|-3`$. This proves (i) and (ii).

*(iii) for $`H_8`$ and $`H_9`$.* No two degrees differ by exactly 1, so [DV, Lemma 3.4] applies.

*(iii) for $`H_{11}`$.* Suppose that $`H'=H_{11}-e+f`$ is isomorphic to $`H_{11}`$. An end of $`e`$ that is not in $`f`$ loses one degree. The degrees 2 and 6 do not occur, so that end is $`u`$, the only vertex of degree 4. As $`e\ne f`$ there is such an end, and only one. So $`e=ux`$ and $`f=xw`$. Here $`x\ne z`$, since $`uz`$ is not an edge, so $`x`$ has degree 3. The vertex $`w`$ gains one degree and has to restore the degree 4, so $`w`$ had degree 3. An isomorphism $`\varphi`$ from $`H_{11}`$ to $`H'`$ fixes $`z`$, the only vertex of degree 7, and sends $`u`$ to $`w`$. As $`u`$ is not adjacent to $`z`$, neither is $`w`$ in $`H'`$, and $`f`$ does not contain $`z`$; so $`w\in\{v,a\}`$. Both $`e`$ and $`f`$ have an end outside $`N(z)`$, so $`N(z)`$ induces the same graph in $`H_{11}`$ and in $`H'`$. Its only isolated vertex is $`y_1`$, so $`\varphi(y_1)=y_1`$. But $`u`$ is not adjacent to $`y_1`$, while $`w\in\{v,a\}`$ is adjacent to $`y_1`$ in $`H'`$. This is a contradiction. $`\square`$

## 4. Proof of Theorem 1

A basis of $`R_{d,n}`$ has $`\binom{n-d}2`$ nonedges.

We also use that an acceptable graph has minimum degree at least $`d+1`$. A basis has minimum degree at least $`d`$. If $`v`$ has degree $`d`$, then $`n-d-1`$ nonedges contain $`v`$, and this is less than $`\binom{n-d}2`$ because $`n\ge d+3`$. So some nonedge $`f`$ avoids $`v`$. For an edge $`g`$ at $`v`$ the set $`E+f-g`$ has degree $`d-1`$ at $`v`$ and is not a basis, against (ii).

**$`n=d+3`$.** There are three nonedges. Suppose that two of them share a vertex $`c`$, and let $`f`$ be the third. Then $`G+f`$ contains $`K_n-c=K_{d+2}`$, which is a circuit, and $`G+f`$ has further edges, at $`c`$. This contradicts (ii). So $`G`$ is $`K_n`$ without three disjoint edges $`ab,a'b',a''b''`$, and $`n\ge6`$. If $`n\ge7`$, take a vertex $`c`$ outside these edges: adding $`ab`$ and deleting $`ac`$ gives an isomorphic graph, against (iii). So $`n=6`$ and $`d=3`$.

Conversely let $`G`$ be $`K_6`$ without a perfect matching, the octahedron. It is a basis of $`R_{3,6}`$ (classical; computed exactly in Section 5). Let $`f`$ be a nonedge and $`g`$ an edge of $`G`$. The edge $`g`$ meets a nonedge other than $`f`$, so the complement of $`G+f-g`$ is a path of three edges, or a path of two edges and a disjoint edge. In both cases some vertex of $`G+f-g`$ has degree 3, and deleting it leaves $`K_5`$ without an edge, which is a basis of $`R_{3,5}`$. So $`G+f-g`$ is a basis for every $`g`$, and $`G+f`$ is a circuit. If $`G-e+f`$ is isomorphic to $`G`$, then its three nonedges are disjoint and include two of the original ones, so $`e=f`$, which is impossible.

**$`n=d+4`$.** The triangular prism is $`R_{2,6}`$-acceptable (Tyomkyn; [DV, Section 1.1]). It is 3-regular, so it has no vertex of degree 4. Cone it $`d-2`$ times.

**$`n=d+5`$, $`d=2`$.** There is no acceptable graph [DV, Section 4.1]. The following direct proof is from ANS-957. Suppose that $`G`$ is acceptable for $`(2,7)`$. It has 11 edges and minimum degree at least 3, so the degrees are $`4,3^6`$. Let 6 be the vertex of degree 4, let 0 and 1 be its nonneighbours, and 2, 3, 4, 5 its neighbours. In $`G-6`$ the vertices 0, 1 have degree 3 and the others degree 2. This graph is connected, since otherwise it consists of two triangles. So it consists of three paths between 0 and 1, or of two cycles joined by a path. In the second case it is two triangles joined by an edge, and one of the triangles together with 6 is a set of four vertices with 5 edges, against Section 2. In the first case the lengths of the three paths have sum 7 and at most one is 1, so they are $`1,2,4`$ or $`1,3,3`$ or $`2,2,3`$. In each case an exchange gives an isomorphic graph, against (iii). In the table a word lists the vertices of a path, and the permutation maps $`G`$ to $`G-e+f`$.

| paths | permutation | $`e`$ | $`f`$ |
|---|---|---|---|
| 01, 021, 03451 | (4 6) | 26 | 24 |
| 01, 0231, 0451 | (1 2)(5 6) | 36 | 35 |
| 021, 031, 0451 | (1 6) | 46 | 14 |

**$`n=d+5`$, $`d\ge3`$.** For $`d=3`$ let $`T`$ be $`K_{4,4}`$ together with two disjoint edges inside one side. It has 18 edges and degrees $`5^4,4^4`$. Conditions (i) and (ii) hold by an exact computation (Section 5). For (iii), the complement of $`T`$ is a 4-cycle and a disjoint $`K_4`$. Suppose that we delete an edge of the complement, add a different one, and get a 4-cycle and a disjoint $`K_4`$ again. The new edge cannot join the two components, because the result would be connected. If the deleted edge was in the 4-cycle, then the new edge lies on the four vertices of the remaining path, and the result is a 4-cycle there only if the new edge is the deleted one. If the deleted edge was in $`K_4`$, then the result must again contain a $`K_4`$. A $`K_4`$ without an edge is completed only by the same edge, and a 4-cycle with one more edge is not $`K_4`$. So (iii) holds. No vertex of $`T`$ has degree 6, so coning gives all $`d\ge3`$.

**$`n\ge d+6`$.** Put $`m=n-d+2\ge8`$. There is an $`R_{2,m}`$-acceptable graph with no vertex of degree $`m-2`$: Proposition 2 for $`m=8,9,11`$, and [DV, Sections 3.2 and 3.3] for the other $`m`$. Cone it $`d-2`$ times. $`\square`$

## 5. Computation

**The graph $`T`$.** `certificate_T.py` checks the certificate given in ANS-957: a placement of the 8 vertices with integer coordinates, for which the $`18\times18`$ minors of the rigidity matrix that belong to $`E`$ and to all sets $`E+f-g`$ are nonzero modulo 1009. There are $`1+180=181`$ such sets. A minor that is nonzero modulo a prime at one placement is a nonzero polynomial, so all these sets are independent for generic placements. This proves (i) and (ii).

**All named graphs.** `verify.py` tests (i) to (iii) from the definition for $`H_8`$, $`H_9`$, $`H_{11}`$, the prism, the octahedron, $`T`$ and three cones. Independence is certified by the rank at an integer placement modulo the prime $`2^{61}-1`$; full rank implies generic independence. There are no isomorphic exchanges among 195, 315 and 684 for $`H_8`$, $`H_9`$, $`H_{11}`$, and none among 180 for $`T`$. Four graphs that should fail do fail: $`K_4`$ without an edge, a graph with 7 vertices, the cone of the octahedron, and a damaged $`H_8`$.

**The table for $`(2,7)`$.** `seven.py` checks the three permutations.

**Exhaustive search.** `search_d.py` enumerates all complements up to isomorphism with maximum degree at most $`n-d-2`$, which loses nothing by the bound on the minimum degree in Section 4. It rejects graphs by ranks at one random placement modulo $`2^{61}-1`$, so by itself it makes the negative counts certain only up to that random choice.

| $`(d,n)`$ | acceptable graphs | without a vertex of degree $`n-2`$ |
|---|---:|---:|
| $`(2,5)`$ | 0 | 0 |
| $`(2,6)`$ | 2 | 2 |
| $`(2,7)`$ | 0 | 0 |
| $`(2,8)`$ | 2 | 2 |
| $`(3,6)`$ | 1 | 0 |
| $`(3,7)`$ | 3 | 2 |
| $`(3,8)`$ | 6 | 3 |

The reviewer obtained the same numbers with separate programs, which are not included here, and with exact reasons for all rejections in the planar rows and in the row $`(3,8)`$ (ANS-957, Section 5).

`even.py` finds acceptable graphs for $`d=2`$ and $`n=10,12`$ independently of [DV].

## 6. Consequences for the results of [DV]

- **[DV, Theorem 1.2]**, stated for $`n\ge d+11`$, holds for every $`d\ge2`$ and $`n\ge d+6`$, and for $`n=d+4`$; for $`d\ge3`$ also for $`n=d+5`$; for $`d=3`$ also for $`n=6`$.
- **[DV, Corollary 1.3]** is stated for $`n\ge2d+9`$: there is a symmetric abstract $`d`$-rigidity matroid on $`K_n`$ that is different from $`R_{d,n}`$, $`H_{d,n}`$ and $`C_{d,n}`$ and whose restriction to each $`K_{n-1}`$ is $`R_{d,n-1}`$. It holds for $`n\ge8`$ if $`d\in\{2,3\}`$ and for $`n\ge2d+4`$ if $`d\ge4`$. The proof is that of [DV]. Let $`M=M_G(R_{d,n})`$. It is different from $`R_{d,n}`$. A dependent set of $`M`$ that is independent in $`R_{d,n}`$ contains a copy of $`E`$, so it has at least $`dn-\binom{d+1}2`$ edges. $`K_{d+1,d+1}`$ has $`(d+1)^2`$ edges, which is less for the stated $`n`$, so it is independent in $`M`$, and $`M\ne H_{d,n}`$. For $`d\le3`$ the matroid $`M`$ is strictly below $`R_{d,n}`$ in the weak order, and $`R_{d,n}`$ is below or equal to $`C_{d,n}`$. For $`d\ge4`$ and $`n\ge2d+4`$ the graph $`K_{d+2,d+2}`$ is dependent in $`R_{d,n}`$, hence in $`M`$, but independent in $`C_{d,n}`$.
- **[DV, Corollary 1.4]** is stated for $`n\ge13`$: there is a symmetric abstract 2-rigidity matroid on $`K_n`$ that is in no abstract 2-rigidity matroid family. It holds for $`n=6`$ (with the prism as $`G`$) and for all $`n\ge8`$, by the same proof: $`K_{3,3}`$ is independent in $`M_G(R_{2,n})`$.

What this does not settle:

- [DV, Lemma 3.3] is a sufficient condition. The cases without an acceptable graph, such as $`d=2`$, $`n=7`$, do not show that no such matroid exists there. So we do not claim that the ranges for the three results are best possible.
- The questions of [DV, Section 4.1] for hyperconnectivity matroids, and for cofactor matroids where $`C_{d,n}\ne R_{d,n}`$, are not touched.
- [DV, Conjecture 4.1] (Corollary 1.4 in every dimension $`d\ge2`$) is not proved here for $`d\ge3`$, and [DV, Conjecture 4.3] (non-realisability) is not tested. The repository [S] contains a claim about Conjecture 4.1, which we have not checked.

## 7. Search for earlier work (26 December 2026)

We searched DataCite ("abstract rigidity" with matroid, "acceptable graph" with rigidity, "symmetric abstract rigidity", "rigidity matroid" since October 2026, and 2610.12036) and the names of GitHub repositories. The more recent preprint arXiv:2612.32313 on Graver's maximality conjecture does not mention [DV] or acceptable graphs. Apart from the record [S] for $`n=8`$ we found no treatment of $`n=9,11`$ or of the cases $`n=d+3`$ and $`n=d+5`$.

**The search is incomplete.** The code search of GitHub was refused because of a rate limit, for us and for the reviewer. The reviewer could not reach DataCite. The lists of papers that cite [DV] were not available. So later or parallel work may have been missed.

## 8. Changes after the review

The review was made on a working note. Theorem 1, Proposition 2 and their proofs are the same here, except for the following. Added from ANS-957 and checked by us: the certificate for $`T`$, the direct proof for $`(2,7)`$ and the notes on [DV, Section 3.2]. The bound on the minimum degree was moved from Section 5 to Section 4. The commit of [S] is now cited by its hash, because its date depends on the time zone. A sentence about an earlier check with other code was removed. The notation $`T`$ for a vertex set in the proof of Proposition 2 is now $`S`$. The programs `certificate_T.py` and `seven.py` are new. These changes have not been reviewed.

## References

- [DV] S. Dewar, J. Vermant, *Constructing pathological symmetric abstract rigidity matroids*, arXiv:2610.12036v1, 8 October 2026. The results of Tyomkyn are quoted from there.
- [S] AccelerateHumanity/open-math-swarm, GitHub repository, file `cloud/run/r09.json`, commit [83464d35](https://github.com/AccelerateHumanity/open-math-swarm/commit/83464d355091a33a271fb4bd113aeb0c2c2cf06c).
