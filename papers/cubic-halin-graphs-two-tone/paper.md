# Cubic Halin graphs are 2-tone 6-colourable

2027-01-02 (version 1)

> **Status.** AMR-2027-007, version 1. This report was first published on 2027-01-02 as AMR-2026-435; only its number was changed. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session ([CLA-008](../../reviews/CLA-008-claude-review-AMR-2027-007.md), a summary; Section 9); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** Theorem 1 is Conjecture 3.1 of Al Bazzal and Togni [AT], who proved the bound 7. We found no earlier proof. Theorem 2 extends it to subdivisions. The method (finitely many relations of pieces of a tree-like graph) is standard. Section 8 says what was searched and what could not be read.
>
> **What rests on what.** The proofs of Theorems 1 and 2 are computer-assisted. The reduction to a finite check is proved in the text. The finite check is a certificate (for Theorem 1: 14 small trees and a table with 225 entries) that two programs verify in different ways within seconds. Nothing here was formalized in a proof assistant.

## Abstract

A 2-tone $`k`$-colouring of a graph assigns to each vertex a set of two of $`k`$ colours such that adjacent vertices get disjoint sets and vertices at distance two get different sets. Al Bazzal and Togni proved that every cubic Halin graph with at least 6 vertices has a 2-tone 7-colouring, and conjectured that 6 colours suffice. We prove this conjecture, so that the 2-tone chromatic number of these graphs is exactly 6. The proof cuts the graph into plane pieces with three outgoing edges and shows by a finite computation that the sets of possible colourings at the three edges always contain one of 14 explicit ones, any two of which fit together. The same method shows that a subdivision of a cubic Halin graph has a 2-tone 6-colouring if and only if it does not contain $`K_4-e`$; the only exceptions are $`K_4`$ and the graphs obtained from $`K_4`$ by subdividing one edge.

## 1. Results

All graphs are finite and simple. A *label* is a 2-element subset of the set of colours. A *2-tone $`k`$-colouring* of $`G`$ is a map $`f`$ from $`V(G)`$ to the 2-element subsets of $`\{1,\dots,k\}`$ with
```math
|f(u)\cap f(v)|<{}d_G(u,v)\qquad\text{for all distinct } u,v\in V(G),
```
and $`\tau_2(G)`$ is the smallest $`k`$ for which one exists. A *Halin graph* is a plane graph $`H=T\cup C`$ with a plane tree $`T`$ with at least three leaves and without vertices of degree two, and a cycle $`C`$ through the leaves of $`T`$ in their plane order. It is cubic if and only if all inner vertices of $`T`$ have degree 3. If $`T`$ then has $`k`$ leaves, $`H`$ has $`2k-2`$ vertices. So $`k=3`$ gives $`K_4`$, and $`H`$ has at least 6 vertices if and only if $`k\ge4`$.

**Theorem 1.** Every cubic Halin graph with at least 6 vertices is 2-tone 6-colourable. Its 2-tone chromatic number is 6.

A *subdivision* of $`H`$ is obtained by replacing some edges (possibly none) by paths. $`K_4-e`$ is the complete graph on four vertices without one edge.

**Theorem 2.** Let $`G`$ be a subdivision of a cubic Halin graph. Then $`\tau_2(G)\le6`$ if and only if $`G`$ does not contain $`K_4-e`$ as a subgraph. The exceptions are

* $`G=K_4`$ with $`\tau_2(G)=8`$, and
* the graphs $`G`$ that arise from $`K_4`$ by subdividing exactly one edge, once or more; they have $`\tau_2(G)=7`$.

Theorem 2 includes the plane graphs $`T\cup C`$ with at least three leaves where the inner vertices of $`T`$ have degree 2 or 3, which are the subcubic Halin graphs considered in [KM].

Bickle and Phillips [BP] conjectured that a cubic graph without $`K_4-e`$ has $`\tau_2\le6`$ (as quoted in [AT, Conjecture 1.1 (3)]). By [AT], Cranston, Kim and Kinnersley [CKK] showed that the Heawood graph is a counterexample. So some hypothesis beyond the absence of $`K_4-e`$ is needed, and Theorem 2 gives a class where the statement holds.

**Corollary 3.** There is an algorithm that finds a 2-tone 6-colouring of a cubic Halin graph with $`n\ge6`$ vertices, given as $`T\cup C`$, in time $`O(n)`$.

## 2. Local conditions and pieces

**Lemma 4.** A map $`f`$ from $`V(G)`$ to labels is a 2-tone colouring if and only if (i) adjacent vertices have disjoint labels and (ii) any two different neighbours of a common vertex have different labels.

*Proof.* The condition for distance 1 is (i). For distance 2 it says that the labels are different, and for distance at least 3 it is empty. Two vertices at distance 2 have a common neighbour, so (i) and (ii) imply it. Conversely, two neighbours of a common vertex are at distance 1 or 2, and in both cases their labels are different. ∎

From now on the colours are $`1,\dots,6`$. A *state* is an ordered pair $`(a,b)`$ of disjoint labels; there are $`15\cdot6=90`$ states. We write $`\overline{(a,b)}=(b,a)`$.

**Pieces.** A *piece* is a graph with three additional half-edges, the *root*, the *left* and the *right* half-edge, each attached to a vertex. Pieces are built as follows.

* $`\bullet`$ is a single vertex with all three half-edges. It is a *leaf*.
* If $`A`$ and $`B`$ are pieces, $`(AB)`$ has a new vertex $`v`$, which is joined to $`A`$ and to $`B`$ at their root half-edges and carries the new root half-edge. The right half-edge of $`A`$ and the left half-edge of $`B`$ are joined to form an edge. The left half-edge is that of $`A`$ and the right one is that of $`B`$.
* $`uA`$ arises from $`A`$ by one new vertex on the root half-edge, and $`cA`$ by one new vertex on the right half-edge.

Counting half-edges, all vertices have degree 3, except the vertices introduced by $`u`$ and $`c`$, which have degree 2. All these graphs are simple, because each operation only adds edges that have a new vertex as an end or join two different parts, and in $`(AB)`$ there is only one edge between $`A`$ and $`B`$. If a piece has at least two leaves, its three half-edges are attached to three different vertices: in $`(AB)`$ these are $`v`$, a vertex of $`A`$ and a vertex of $`B`$, and the operations $`u`$ and $`c`$ preserve this property.

**Relations.** Give each half-edge a state (inner, outer): the label of the vertex to which it is attached, and a label for its missing end. The *relation* $`R(P)`$ of a piece $`P`$ is the set of all triples $`(\varepsilon,\lambda,\rho)`$ of states of the root, left and right half-edge for which $`V(P)`$ has labels such that the inner labels are the given ones, and for each vertex $`v`$ of $`P`$ the labels of the neighbours of $`v`$, including the outer labels of the half-edges at $`v`$, are pairwise different and disjoint from the label of $`v`$.

**Lemma 5.** (a) $`R(\bullet)`$ is the set of all $`((a,p),(a,x),(a,y))`$ with $`p,x,y`$ pairwise different and disjoint from $`a`$.

(b) $`((a,p),\lambda,\rho)\in R((AB))`$ if and only if there are labels $`x,y`$ disjoint from $`a`$, with $`p,x,y`$ pairwise different, and a state $`\mu`$ with $`((x,a),\lambda,\mu)\in R(A)`$ and $`((y,a),\bar\mu,\rho)\in R(B)`$.

(c) $`((a,p),\lambda,\rho)\in R(uA)`$ if and only if there is a label $`x\ne p`$ disjoint from $`a`$ with $`((x,a),\lambda,\rho)\in R(A)`$.

(d) $`(\varepsilon,\lambda,(b,q))\in R(cA)`$ if and only if there is a label $`a\ne q`$ disjoint from $`b`$ with $`(\varepsilon,\lambda,(a,b))\in R(A)`$.

(e) Let $`A`$ and $`B`$ be pieces with at least two leaves. Let $`A|B`$ be the graph obtained by joining the two root half-edges, the right half-edge of $`A`$ with the left one of $`B`$, and the right half-edge of $`B`$ with the left one of $`A`$. It is simple, and it is 2-tone 6-colourable if and only if there is $`(\varepsilon,\lambda,\rho)\in R(A)`$ with $`(\bar\varepsilon,\bar\rho,\bar\lambda)\in R(B)`$.

*Proof.* If two half-edges are joined to an edge $`st`$, then the state of the half-edge at $`s`$ is $`(f(s),f(t))`$ and that of the half-edge at $`t`$ is $`(f(t),f(s))`$. The condition at a vertex only concerns its own label and the labels at the other ends of its edges and half-edges. So labels of the larger graph satisfy the condition at every vertex if and only if they do so at every new vertex and in each part. This gives (a)–(d). In (e) the three half-edges of $`A`$ are attached to three different vertices, so the three new edges between $`A`$ and $`B`$ are different and the graph is simple. By Lemma 4 the conditions at all vertices say that the labels form a 2-tone colouring. ∎

Note that the outer labels of two half-edges may be equal, and nothing is assumed about the distance of their missing ends. All conditions between two vertices at distance 2 are conditions at a common neighbour. Two vertices with several common neighbours, or adjacent vertices with a common neighbour, as in a triangle, cause no difficulty.

**Lemma 6.** If $`R(A')\subseteq R(A)`$ and $`R(B')\subseteq R(B)`$, then $`R((A'B'))\subseteq R((AB))`$ and $`R(uA')\subseteq R(uA)`$; and if the condition in Lemma 5 (e) holds for $`A',B'`$, it holds for $`A,B`$.

*Proof.* The conditions in Lemma 5 (b), (c), (e) only ask for the existence of elements of the relations. ∎

**Lemma 7.** Let $`G`$ be a subdivision of a cubic Halin graph $`H=T\cup C`$ with at least 4 leaves. Then $`G=A|B`$, where $`A`$ and $`B`$ have at least two leaves and are built from pieces $`u^rc^s\bullet`$ with $`r,s\ge0`$ by the operations $`(XY)`$ and $`u`$. If $`G=H`$, only $`\bullet`$ and $`(XY)`$ are needed.

*Proof.* $`T`$ has $`k-2\ge2`$ inner vertices if it has $`k`$ leaves, so it has an edge $`xy`$ between inner vertices. Delete it, and let $`T_x`$, $`T_y`$ be the components with roots $`x`$, $`y`$. In $`T_x`$ every vertex that is not a leaf of $`T`$ has exactly two children, which are ordered by the embedding, when we come from the parent (for $`x`$: from $`y`$) and go around the vertex in clockwise order. The same holds for $`T_y`$. So both are described by words in $`\bullet`$ and brackets, with at least two leaves each. A walk around $`T`$ that starts at the edge $`xy`$, turns at each vertex in the same clockwise order and visits the side of $`x`$ first, meets all leaves of $`T_x`$ from left to right and then, after it has passed $`xy`$ again, all leaves of $`T_y`$ from left to right. The order in which it meets the leaves is their order on $`C`$. Hence consecutive leaves of $`T_x`$ are neighbours on $`C`$, the same holds for $`T_y`$, and the two remaining edges of $`C`$ join the last leaf of $`T_x`$ to the first leaf of $`T_y`$ and the last leaf of $`T_y`$ to the first leaf of $`T_x`$. This is the claim for $`G=H`$.

In general, each edge of $`C`$ is the right edge of exactly one leaf, and we put its subdividing vertices there with $`c`$. Each edge of $`T`$ other than $`xy`$ is the root edge of exactly one proper planted subtree, and we put its subdividing vertices there with $`u`$; those of $`xy`$ are put at the root of $`T_x`$. ∎

## 3. Proof of Theorem 1

Let $`P_1,\dots,P_{14}`$ be the following pieces. The size is the number of pairs $`(\lambda,\rho)`$ with $`(\varepsilon,\lambda,\rho)\in R(P_i)`$ for a fixed $`\varepsilon`$. It does not depend on $`\varepsilon`$, since the permutations of the colours act transitively on the states and preserve the relations.

| No. | piece | leaves | size | | No. | piece | leaves | size |
|---|---|---|---|---|---|---|---|---|
| 1 | (••) | 2 | 64 | | 8 | (((••)•)(••)) | 5 | 2720 |
| 2 | ((••)•) | 3 | 440 | | 9 | ((•(••))(••)) | 5 | 2744 |
| 3 | (•(••)) | 3 | 440 | | 10 | ((••)((••)•)) | 5 | 2744 |
| 4 | ((•(••))•) | 4 | 1416 | | 11 | ((••)(•(••))) | 5 | 2720 |
| 5 | ((••)(••)) | 4 | 736 | | 12 | (•((••)(••))) | 5 | 1774 |
| 6 | (•((••)•)) | 4 | 1416 | | 13 | (((••)(••))(••)) | 6 | 3280 |
| 7 | (((••)(••))•) | 5 | 1774 | | 14 | ((••)((••)(••))) | 6 | 3280 |

**Claim 8** (computation). Put $`P_0=\bullet`$.

(a) For $`0\le i,j\le14`$ the relation $`R((P_iP_j))`$ contains $`R(P_m)`$, where $`m=m(i,j)`$ is the entry in row $`i`$ and column $`j`$ of the following table.

| | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| **0** | 1 | 3 | 6 | 1 | 3 | 12 | 1 | 3 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **1** | 2 | 5 | 10 | 11 | 5 | 14 | 2 | 5 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| **2** | 1 | 8 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **3** | 4 | 9 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **4** | 1 | 3 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **5** | 7 | 13 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **6** | 2 | 5 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **7** | 1 | 3 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **8** | 1 | 3 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **9** | 1 | 3 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **10** | 1 | 3 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **11** | 1 | 3 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **12** | 2 | 5 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **13** | 1 | 3 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **14** | 1 | 3 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |

(b) For $`1\le i,j\le14`$ the graph $`P_i|P_j`$ is 2-tone 6-colourable.

*Verification.* The 15 relations are computed from Lemma 5 (a), (b). Then 225 inclusions are checked for (a) and 196 pairs for (b). Section 7 describes the two programs that do this.

*Proof of Theorem 1.* Every piece with at least two leaves that is built from $`\bullet`$ by $`(XY)`$ has a relation that contains one of $`R(P_1),\dots,R(P_{14})`$. This follows by induction on the number of leaves: if the piece is $`(XY)`$, then each of $`R(X)`$, $`R(Y)`$ is $`R(P_0)`$ or contains some $`R(P_i)`$, $`i\ge1`$, by induction, and Lemma 6 and Claim 8 (a) give the claim. By Lemma 7 our graph is $`A|B`$ with two such pieces, and it is 2-tone 6-colourable by Claim 8 (b), Lemma 6 and Lemma 5 (e).

For the lower bound, take a longest path in $`T`$. Its second vertex $`z`$ is an inner vertex all of whose neighbours except one are leaves. So $`z`$ has two neighbours that are leaves, and because $`z`$ has degree 3 these are consecutive on $`C`$. Hence $`H`$ contains a triangle, whose vertices need three disjoint labels. ∎

**Remark.** Of the 225 entries of the table 188 are equal to 1. One of them is $`(P_0P_0)=P_1`$ itself. In the other cases the piece can be replaced by the smaller piece $`P_1=(\bullet\bullet)`$, a triangle with three outgoing edges: every 2-tone 6-colouring of the smaller graph gives one of the larger graph with the same labels outside the piece. In this language the proof says that a minimal counterexample would be composed of very small pieces.

The list was found by starting with $`\bullet`$, forming all $`(XY)`$ and keeping only the relations that are minimal under inclusion. Every relation of a piece with at least two leaves contains one of the 14, and none of the 14 contains another one (the first program checks this too). So they are exactly the minimal relations.

## 4. Subdivisions: two lemmas

**Lemma 9.** Let $`k\ge6`$, let $`G`$ be a graph with a 2-tone $`k`$-colouring, and let $`G'`$ arise from $`G`$ by replacing an edge by a path of length 4 (three new vertices). Then $`G'`$ has a 2-tone $`k`$-colouring.

*Proof.* Let $`vw`$ be the edge, $`a=f(v)`$, $`b=f(w)`$, and let $`c`$ be a label disjoint from $`a\cup b`$. Give the new vertices, from $`v`$ to $`w`$, the labels $`b,c,a`$, so that the path has the labels $`a,b,c,a,b`$. Adjacent vertices have disjoint labels, and the two neighbours of each new vertex have different labels. The vertex $`v`$ has lost a neighbour with label $`b`$ and has a new one with label $`b`$, and the same holds for $`w`$ and $`a`$. Lemma 4 gives the claim. ∎

**Lemma 10.** Let $`G`$ be a subdivision of a cubic Halin graph $`H`$.

(a) If $`H\ne K_4`$, then $`G`$ does not contain $`K_4-e`$. If $`H=K_4`$, then $`G`$ contains $`K_4-e`$ if and only if at most one edge of $`H`$ is subdivided.

(b) A graph that contains $`K_4-e`$ is not 2-tone 6-colourable.

*Proof.* (a) A triangle of $`G`$ contains no subdividing vertex: otherwise it would contain the whole path of a subdivided edge, and $`H`$ would have a cycle of length at most 2. So a copy of $`K_4-e`$ in $`G`$, which consists of two triangles with a common edge, is a copy in $`H`$ with no subdivided edge. This gives the statement for $`H=K_4`$.

Let $`H=T\cup C`$ have at least 4 leaves. A triangle of $`H`$ has an edge of $`C`$, since $`T`$ has no cycle; let $`\ell,m`$ be the ends, which are leaves, and let $`z`$ be the third vertex. Two leaves are adjacent only by an edge of $`C`$. So if $`z`$ were a leaf, $`C`$ would be the triangle $`\ell mz`$, which is impossible. So $`z`$ is the neighbour of $`\ell`$ and $`m`$ in $`T`$. Now suppose that two triangles $`z\ell m`$ and $`z'\ell'm'`$ of this kind have a common edge. Since a leaf has only one neighbour in $`T`$, we get $`z=z'`$, and $`z`$ has three neighbours that are leaves. Then $`T`$ has only three leaves, a contradiction.

(b) Let $`u,v`$ be adjacent and both adjacent to $`x`$ and $`y`$. The labels of $`u`$ and $`v`$ use four colours, so $`x`$ and $`y`$ both have the label that consists of the other two. By Lemma 4 (ii) their labels must be different. ∎

## 5. Proof of Theorem 2

Let $`L_{r,s}=u^rc^s\bullet`$ for $`0\le r,s\le2`$.

**Claim 11** (computation). There is a list $`\mathcal F`$ of 67 pieces with at least two and at most five leaves, given in the file `programs/certificate2.json`, with the following properties.

(a) If each of $`X`$, $`Y`$ is one of the nine pieces $`L_{r,s}`$ or belongs to $`\mathcal F`$, then $`R((XY))`$ contains $`R(Z)`$ for some $`Z\in\mathcal F`$.

(b) If $`X\in\mathcal F`$, then $`R(uX)`$ contains $`R(Z)`$ for some $`Z\in\mathcal F`$.

(c) If $`X,Y\in\mathcal F`$, then $`X|Y`$ is 2-tone 6-colourable.

*Verification.* As for Claim 8, with $`76^2=5776`$ inclusions for (a), 67 for (b) and $`67^2=4489`$ pairs for (c). The file gives $`Z`$ in each case.

*Proof of Theorem 2.* Let $`G`$ be a subdivision of $`H`$, with $`n_e\ge0`$ new vertices on the edge $`e`$ of $`H`$. The "only if" part is Lemma 10 (b).

*At least 4 leaves.* Here $`G`$ does not contain $`K_4-e`$, and we have to show that it is 2-tone 6-colourable. By Lemma 9 we may replace $`n_e`$ by its remainder modulo 3, so let $`n_e\le2`$ for all $`e`$. By Lemma 7, $`G=A|B`$, and $`A,B`$ are built from the pieces $`L_{r,s}`$ with $`r,s\le2`$ by $`(XY)`$ and $`u`$; here $`u`$ is applied only to pieces with at least two leaves, since for the leaves it is already contained in $`L_{r,s}`$. By induction, with Lemma 6 and Claim 11 (a), (b), the relation of each such piece with at least two leaves contains $`R(Z)`$ for some $`Z\in\mathcal F`$. The claim follows from Claim 11 (c), Lemma 6 and Lemma 5 (e).

*Three leaves.* Here $`H=K_4`$. By Lemma 10 we have to show: if $`n_e>0`$ for at least two edges, then $`G`$ is 2-tone 6-colourable. By Lemma 9 we may replace any $`n_e\ge4`$ by $`n_e-3\ge1`$, which does not change the number of subdivided edges. So let $`n_e\le3`$. The program `small_graphs.cpp` colours all these graphs (of all $`4^6=4096`$ choices of the $`n_e`$, the 4077 with at least two positive entries).

*The exceptions.* By Lemma 10 they are $`K_4`$, where the four labels must be disjoint, so that $`\tau_2=8`$, and $`K_4`$ with exactly one subdivided edge. The latter contain $`K_4-e`$, so $`\tau_2\ge7`$. For a 2-tone 7-colouring, let $`xy`$ be the subdivided edge and $`u,v`$ the other two vertices. By Lemma 9 with $`k=7`$ we may assume that there are $`n\le3`$ new vertices. We take the labels $`12,34,56,57`$ for $`u,v,x,y`$, and for the new vertices from $`x`$ to $`y`$
```math
13\quad(n=1);\qquad 13,\ 24\quad(n=2);\qquad 13,\ 24,\ 36\quad(n=3).
```
The conditions of Lemma 4 are easy to check. ∎

## 6. Proof of Corollary 3

Choose an inner edge $`xy`$ of $`T`$ as in Lemma 7. Going from the leaves to the roots, assign to every planted subtree a number: 0 to a leaf, and $`m(i,j)`$ from the table of Claim 8 to a tree $`(XY)`$ whose parts have the numbers $`i`$ and $`j`$. By the proof of Theorem 1 the relation of a subtree with number $`i`$ contains $`R(P_i)`$. For the two roots choose $`(\varepsilon,\lambda,\rho)\in R(P_i)`$ and $`(\bar\varepsilon,\bar\rho,\bar\lambda)\in R(P_j)`$ by Claim 8 (b). Now go from the roots to the leaves. If a tree $`(XY)`$ with the parts numbered $`i,j`$ has a prescribed triple in $`R(P_{m(i,j)})\subseteq R((P_iP_j))`$, Lemma 5 (b) gives triples in $`R(P_i)`$ and $`R(P_j)`$ that we prescribe for $`X`$ and $`Y`$. At the leaves the prescribed triples belong to $`R(\bullet)`$, and all labels are determined. Each step takes a bounded time, since there are finitely many relations. ∎

## 7. Computations

All computations are exact and finite; there are no numerical approximations. `bash run_checks.sh` needs Python 3 and a C++17 compiler, runs for about 10 seconds and compares the results with `output/`.

* `check_certificate.py` (with `relations.py`) verifies Claims 8 and 11. It computes the relations from the names of the pieces by Lemma 5. A relation is stored for one root state only, as a $`90\times90`$ table of bits; the other root states are obtained by permuting the colours.
* `check_full.cpp` verifies the same certificates a second time. It is written in another language, shares no code with the first program, and does not use the symmetry: the relations are full subsets of $`90^3`$ triples.
* `small_graphs.cpp` works with the definition of a 2-tone colouring itself, with distances from a breadth-first search, and not with Lemma 4. It verifies the 4096 graphs in the proof of Theorem 2. As tests, which the proofs do not need, it (A) finds the relations of all 23 pieces built by $`(XY)`$ with at most five leaves by backtracking and compares them with Lemma 5 (b); (B) finds a 2-tone 6-colouring for every cubic Halin graph with 6 to 20 vertices (6916 plane trees with a marked leaf) and none for $`K_4`$; (C) finds one for all $`3^9=19683`$ subdivisions of the prism with at most two new vertices on each edge.
* `make_certificate.py` found the two lists. The proofs do not depend on it.

Both programs for the certificates were written by the author session, after it had seen an exploratory program of an earlier Claude session with the same idea, which had also found the 14 relations. The code is new.

## 8. Prior work and searches

* [AT] contains the conjecture: "Every cubic Halin graph of order $`n\ge6`$ is 2-tone 6-colorable." Its Theorem 3.1 gives 7 colours. We read the definitions, this conjecture and the facts on [BP] and [CKK] quoted above on the arXiv page (version 1 of 19 March 2026, the only version listed on 2027-01-02), and the rest through an automatic summary.
* [KM], which we read only through a summary, determines the totally 4-colourable cubic and subcubic Halin graphs by a similar computation with finitely many "palettes" of pieces. Transfer arguments of this kind are common for graphs of bounded treewidth. We do not claim that the method is new, only its application.
* Two articles by Bickle on 2-tone colourings of planar and of outerplanar graphs, and a paper on 2-tone edge colourings (arXiv:2605.24571), were searched for statements on Halin or cubic graphs in the same way; no related theorem was found.

On 2027-01-02 three sessions searched the web for a proof or a counterexample in several wordings (also for list versions, packing colourings, subdivisions and formalizations), and the author session also searched GitHub code. Nothing was found. The search pages of arXiv and Zenodo and lists of citing papers were not consulted. The finite computation is easy once one thinks of it, so an independent proof may exist that we did not find.

Not studied here: which subdivisions have a 2-tone 5-colouring, list versions, 3-tone colourings, and a proof of Theorem 1 without a computer.

## 9. Review

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong and worked without the web. So the statements about the literature were not checked by it.

It read every proof and found no error in a theorem, lemma or claim. Before it opened our programs it wrote its own, from the definitions. With these it verified all of Claim 8 (with the table typed from the text, for all 90 root states) and all of Claim 11 (for one root state, after a check of the symmetry). It also coloured graphs directly from the definition with distances: all 196 graphs $`P_i|P_j`$, 150 random cubic Halin graphs with 4 to 24 leaves, 1404 random subdivisions with at least 4 leaves, and the 4096 subdivisions of $`K_4`$ in the proof of Theorem 2; it compared 3000 sampled triples of states with Lemma 5; and it found that the Heawood graph is 7-colourable and not 6-colourable. All results agreed with the text.

It reported one wrong number in Section 7 (6917 instead of 6916), a missing reason for the simplicity of $`A|B`$ in Lemma 5 (e), a missing explanation of the orientation in Lemma 7, and points of wording. These were corrected, and a check that none of the 14 relations contains another was added to the first program. The corrected text was not reviewed again. No human has checked anything.

## References

* [AT] H. Al Bazzal, O. Togni, $`t`$-tone colorings of outerplanar and Halin graphs, arXiv:2603.18674 (2026).
* [BP] A. Bickle, B. Phillips, $`t`$-tone colorings of graphs, Util. Math. 106 (2018) 85–102.
* [CKK] D. W. Cranston, J. Kim, W. B. Kinnersley, New results in $`t`$-tone coloring of graphs, Electron. J. Combin. 20 (2013) P17.
* [KM] F. Kardoš, M. Matok, Total coloring of (sub)cubic Halin graphs, arXiv:2603.23189 (2026).

[BP] and [CKK] were not opened; they are cited through [AT].

## Changes

- Version 1 (2027-01-02): first version.
