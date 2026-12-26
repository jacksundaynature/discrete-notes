# A linear-time graph transformation that increases the tree-independence number by exactly one

2026-12-26 (version 1).

> **Status.** AMR-2026-100. Produced by AI systems only. Anthropic Claude found the construction and the proofs. OpenAI Codex reviewed a draft ([ANS-764](../../reviews/ANS-764-codex-alpha-treewidth.md)), found Theorems 1 and 2 correct (the reviewer had read the draft before deriving the proofs, so the review was not blind), and recommended some explanations and a remark on an earlier construction. They were added after the review, together with the remark on hardness and another proof of the lower bound for the α-treedepth, and were not reviewed again. Lemma 3 and Theorem 1 are proved in Lean 4 ([lean/](lean/README.md)); a review by Codex ([ANS-810](../../reviews/ANS-810-codex-alpha-widths-lean.md)) found that the formal statements agree with the ones here, but Codex did not run Lean and had written a draft of a part of the file. Theorem 2, the number of edges, the running time and the remarks of Section 5 are not formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed; Section 5 says what was searched.

## Abstract

The tree-independence number, or α-treewidth, of a graph is the minimum over all tree decompositions of the largest independence number of a bag. Bešter Štorgel, Dallard, Lozin, Milanič and Zamaraev asked for an efficiently computable graph transformation that increases it by a fixed constant. We give one. Add a new vertex $`w`$ to a graph $`G`$ and join $`w`$ to every vertex of $`G`$ by two paths of length two. This increases the α-treewidth, the α-pathwidth and the α-treedepth of every graph by exactly one. With one path instead of two, the α-treewidth increases by exactly one if and only if $`G`$ has an edge.

## 1 Results

All graphs are finite, simple and have at least one vertex. A tree decomposition of $`G`$ is a tree $`T`$ with a bag $`B_t\subseteq V(G)`$ for every node $`t`$, such that every edge lies in a bag and for every vertex $`v`$ the nodes whose bags contain $`v`$ form a non-empty subtree $`T_v`$. The *α-treewidth* $`\alpha\text{-tw}(G)`$ is the minimum over all tree decompositions of $`\max_t\alpha(G[B_t])`$. If $`T`$ must be a path, we get the *α-pathwidth*. A treedepth decomposition is a rooted forest on $`V(G)`$ in which the ends of every edge of $`G`$ are comparable; the *α-treedepth* is the minimum over these of the largest independence number of the vertex set of a root-to-leaf path. There is no "minus one" in these definitions.

For $`m\ge1`$ let $`C_m(G)`$ be the graph obtained from $`G`$ by adding a vertex $`w`$ and, for every $`v\in V(G)`$, new vertices $`x_v^1,\dots,x_v^m`$, each adjacent to exactly $`v`$ and $`w`$. In particular $`w`$ has no neighbour in $`G`$.

Question 6.4 of [1] is: "Is there an efficiently computable graph transformation that increases α-treewidth by a fixed constant?" Theorem 1 answers it.

**Theorem 1.** For every graph $`G`$, the α-treewidth, the α-pathwidth and the α-treedepth of $`C_2(G)`$ are larger than those of $`G`$ by exactly one.

If $`G`$ has $`n`$ vertices and $`e`$ edges, then $`C_2(G)`$ has $`3n+1`$ vertices and $`e+4n`$ edges, and it can be written down in linear time without knowing any of the three numbers. Applying it $`c`$ times increases them by $`c`$.

**Theorem 2.** $`\alpha\text{-tw}(C_1(G))=\alpha\text{-tw}(G)+1`$ if and only if $`G`$ has an edge. If $`G`$ has no edge, both numbers are 1.

So for graphs with an edge the smaller graph $`C_1(G)`$, with $`2n+1`$ vertices, is enough. It has an edge again, so it can be iterated.

**Known before.** Theorem 4.1 of [1] gives a transformation that increases the α-pathwidth by exactly one: three copies of $`G`$ are substituted for the leaves of a subdivided claw. The authors state that it also increases the α-treedepth by one, and that they do not know a transformation with this property for the α-treewidth that does not rely on computing it.

Both the gadget and the argument of the lower bound are close to earlier ones. In the proof of Theorem 3.8 of [2] every edge $`ij`$ of a complete graph with $`k`$ vertices is replaced by $`k`$ paths of length two. If $`i`$ and $`j`$ have no common bag, the subtrees of their $`k`$ common neighbours must cross the part of the tree between $`T_i`$ and $`T_j`$, so these neighbours lie in one bag. Lemma 3 below uses the same argument. The graphs obtained there have tree-independence number $`k`$; the number of paths depends on $`k`$, and no transformation of arbitrary graphs is considered.

## 2 Upper bounds

Let $`k`$ be one of the three numbers for $`G`$, and $`m\in\{1,2\}`$. We show that the number for $`C_m(G)`$ is at most $`k+1`$. An independent set that contains some $`x_v^i`$ does not contain $`w`$.

*Treewidth.* Add $`w`$ to every bag of an optimal decomposition of $`G`$. For every $`x_v^i`$ add a new leaf with the bag $`\{v,w,x_v^i\}`$, attached to a node whose bag contains $`v`$. The independence numbers are at most $`k+1`$ and equal to $`2\le k+1`$.

*Pathwidth.* Add $`w`$ to every bag $`A`$ of an optimal path decomposition of $`G`$. For every $`x_v^i`$ choose a bag $`A\ni v`$, and insert directly after $`A\cup\{w\}`$, one after another, the bags $`A\cup\{w,x_v^i\}`$ for all $`x_v^i`$ that chose $`A`$. An independent set in this bag contains at most $`k`$ vertices of $`G`$ and at most one of the adjacent vertices $`w,x_v^i`$.

*Treedepth.* Take an optimal treedepth decomposition of $`G`$, put $`w`$ above all its roots, and add the $`x_v^i`$ as leaves below $`v`$. A root-to-leaf path contains $`w`$, vertices of one root-to-leaf path of the decomposition of $`G`$, and at most one $`x_v^i`$. The same count applies.

## 3 Proof of Theorem 1

**Lemma 3.** Let $`(T,(B_t))`$ be a tree decomposition of $`C_2(G)`$, and let some bag contain an independent set of $`k`$ vertices of $`G`$, where $`k\ge1`$. Then some bag contains an independent set of $`k+1`$ vertices of $`C_2(G)`$.

*Proof.* Call a node *big* if its bag contains $`k`$ independent vertices of $`G`$. If a big node lies in $`T_w`$, we add $`w`$ to these vertices and are done. Otherwise let $`t`$ be a big node with the smallest distance from $`T_w`$, and let $`t'`$ be the next node on the path from $`t`$ to $`T_w`$. Then $`t'`$ is not big. Let $`I\subseteq B_t\cap V(G)`$ be independent with $`|I|=k`$. There is a vertex $`v\in I\setminus B_{t'}`$. Delete the edge $`tt'`$ from $`T`$. Then $`T_v`$ lies in the component that contains $`t`$, and $`T_w`$ lies in the component that contains $`t'`$, because it does not contain $`t`$. For $`i=1,2`$ the vertex $`x_v^i`$ is adjacent to $`v`$ and to $`w`$, so $`T_{x_v^i}`$ meets both components, and therefore contains $`t`$. So $`x_v^1,x_v^2\in B_t`$. These two vertices are not adjacent to each other, and $`v`$ is their only neighbour in $`G`$. Hence $`(I\setminus\{v\})\cup\{x_v^1,x_v^2\}`$ is an independent set of size $`k+1`$ in $`B_t`$. ∎

*Lower bounds.* Let $`k`$ be the α-treewidth of $`G`$. If we intersect the bags of a tree decomposition of $`C_2(G)`$ with $`V(G)`$, we get a tree decomposition of $`G`$. So some bag contains $`k`$ independent vertices of $`G`$, and by Lemma 3 some bag has independence number at least $`k+1`$. For the α-pathwidth the same argument applies to path decompositions.

Let $`k`$ be the α-treedepth of $`G`$, and let $`F`$ be a treedepth decomposition of $`C_2(G)`$. We say that $`a`$ is *above* $`b`$ if $`a`$ is a proper ancestor of $`b`$. Restricting the ancestor order of $`F`$ to $`V(G)`$, that is, attaching every vertex of $`G`$ to its nearest ancestor in $`V(G)`$, gives a treedepth decomposition of $`G`$, whose root-to-leaf paths are contained in root-to-leaf paths of $`F`$. So some root-to-leaf path of $`F`$ contains a set $`I`$ of $`k`$ independent vertices of $`G`$. Let $`v`$ be the element of $`I`$ farthest from the root. If $`w`$ is comparable to $`v`$, then $`I\cup\{w\}`$ lies on a root-to-leaf path and is independent. Let $`w`$ not be comparable to $`v`$. Each vertex $`x=x_v^i`$ is comparable to $`v`$ and to $`w`$. If $`x`$ were below $`v`$, then $`w`$ would be below $`x`$, and so below $`v`$, or above $`x`$. In the second case $`v`$ and $`w`$ would both be above $`x`$, and so comparable. Both are impossible. So $`x_v^1`$ and $`x_v^2`$ are above $`v`$, and $`(I\setminus\{v\})\cup\{x_v^1,x_v^2\}`$ is an independent set of $`k+1`$ vertices on the path from the root to $`v`$. ∎

## 4 Proof of Theorem 2

Write $`x_v`$ for $`x_v^1`$, and let $`k=\alpha\text{-tw}(G)`$. We use that a graph has α-treewidth 1 if and only if it is chordal [2].

If $`G`$ has no edge, then $`C_1(G)`$ is a tree, and both numbers are 1.

Let $`G`$ have an edge $`uv`$. By Section 2 it is enough to show $`\alpha\text{-tw}(C_1(G))\ge k+1`$. If $`k=1`$, this holds because $`u,x_u,w,x_v,v`$ is an induced cycle of length five in $`C_1(G)`$.

Let $`k\ge2`$, and suppose that $`C_1(G)`$ has a tree decomposition $`(T,(B_t))`$ in which every bag has independence number at most $`k`$. Let $`A_t=B_t\cap V(G)`$, and call $`t`$ big if $`\alpha(G[A_t])=k`$. Big nodes exist by the definition of $`k`$. A big node is not in $`T_w`$, since otherwise $`w`$ and $`k`$ vertices of $`A_t`$ would be independent. For a node $`t`$ outside $`T_w`$, we say that a node $`s\ne t`$ is *behind* $`t`$ if the path from $`s`$ to $`T_w`$ contains $`t`$.

*(a) If $`t`$ is big, every vertex of $`G`$ that lies in a bag behind $`t`$ lies in $`A_t`$.* Let $`b\notin A_t`$ be a vertex of $`G`$ in a bag behind $`t`$. Then $`T_b`$ lies entirely behind $`t`$, so $`T_{x_b}`$ contains $`t`$. The only neighbour of $`x_b`$ in $`G`$ is $`b\notin A_t`$. So $`x_b`$ and $`k`$ vertices of $`A_t`$ form an independent set in $`B_t`$, a contradiction.

Let $`M`$ be the set of big nodes that are not behind another big node. Delete from $`T`$ all nodes that are behind a node of $`M`$. The remaining tree $`T'`$ contains $`T_w`$. By (a), a bag $`A_s`$ with $`s`$ behind $`t\in M`$ is contained in $`A_t`$. So every vertex and every edge of $`G`$ in a deleted bag is also in a remaining bag, and a subtree $`T_v`$ that loses nodes keeps the node $`t`$ and stays connected. Hence $`(T',(A_t))`$ is still a tree decomposition of $`G`$. Its big nodes are the nodes of $`M`$, and these are leaves of $`T'`$.

Let $`t\in M`$, let $`t'`$ be its neighbour in $`T'`$, and let $`U=A_t\setminus A_{t'}`$ and $`W=A_t\cap A_{t'}`$.

*(b) $`U`$ is not empty.* Otherwise $`A_t\subseteq A_{t'}`$, so $`t'`$ is big. Then $`t`$ is behind the big node $`t'`$, a contradiction.

*(c) $`U`$ is independent and $`\alpha(G[W])\le k-|U|`$.* As in Lemma 3, $`x_u\in B_t`$ for every $`u\in U`$. The vertices $`x_u`$, $`u\in U`$, together with an independent subset of $`W`$ are independent. So $`|U|+\alpha(G[W])\le k`$. Also $`k=\alpha(G[A_t])\le\alpha(G[U])+\alpha(G[W])`$. Together we get $`\alpha(G[U])\ge|U|`$.

A vertex $`u\in U`$ lies in no bag of $`T'`$ except $`A_t`$, because $`t`$ is a leaf. So all its neighbours in $`G`$ are in $`A_t`$, and by (c) they are in $`W`$. We replace the bag $`A_t`$ by $`W`$ and attach to $`t`$, for every $`u\in U`$, a leaf with the bag $`\{u\}\cup N_G(u)`$. The result is again a tree decomposition of $`G`$: the vertex $`u`$ lies only in its new leaf, all its edges are covered there, and the vertices of $`N_G(u)\subseteq W`$ lie in the bag of the neighbour $`t`$ of the new leaf. By (b) and (c) the independence number of $`W`$ is at most $`k-1`$, and that of $`\{u\}\cup N_G(u)`$ is at most $`\max(1,\alpha(G[W]))\le k-1`$, since $`k\ge2`$.

We do this for all $`t\in M`$. The changes do not interfere: the nodes of $`M`$ are leaves of $`T'`$, and their neighbours are not in $`M`$, since a node of $`M`$ is not behind another big node. So the bags of the neighbours are not changed, and the sets $`U`$ of different nodes are disjoint. Then no bag has independence number $`k`$, which contradicts $`\alpha\text{-tw}(G)=k`$. ∎

## 5 Computation, search and remarks

*Computation.* The proofs do not use a computer. As a test, `programs/widths.c` computes the three numbers exactly for $`G`$ and $`C_m(G)`$, for all 208 graphs $`G`$ with at most six vertices up to isomorphism, by dynamic programming over vertex subsets. For $`m=2`$ the α-treewidth and the α-pathwidth increase by exactly one for all 208 graphs, and the α-treedepth for all 18 graphs with at most four vertices, where it was computed. For $`m=1`$ the α-treewidth fails to increase by one for exactly six graphs, the edgeless graph on each of $`1,\dots,6`$ vertices, as Theorem 2 says. The reviewer wrote a separate program, which confirms these results, computes the α-treedepth for $`m=2`$ also for the graphs with five and six vertices, and confirms Theorem 2 for all 1252 graphs with at most seven vertices. These failures also show that the test can detect a wrong construction.

*Clique number.* $`C_m(G)`$ has clique number $`\max(\omega(G),2)`$. So the iterated graphs $`C_2(C_2(\cdots C_2(K_1)))`$ are triangle-free, and after $`c`$ steps their α-treewidth is $`c+1`$.

*Formal proof.* The folder `lean/` contains a proof of Lemma 3 and of all three parts of Theorem 1 in Lean 4 with Mathlib, for all finite graphs with at least one vertex. It uses only the axioms `propext`, `Classical.choice` and `Quot.sound`. OpenAI Codex wrote a draft for the α-treewidth; Anthropic Claude corrected it, added the other two parameters and compiled it. The proof above of the lower bound for the α-treedepth is taken from there. In the reviewed draft this bound was derived from Lemma 3. The formal proof of the upper bound for the α-pathwidth arranges the new bags in a slightly different way. Not formalized are Theorem 2, the number of edges, the running time and the remarks of this section.

*Hardness.* The map $`G\mapsto C_2(G)`$ reduces the question "is $`\alpha\text{-tw}(G)\le k`$?" to the same question for $`k+1`$. So if it is NP-hard for one fixed $`k`$, it is NP-hard for every larger one. For the α-treewidth this gives nothing new: NP-completeness is known for every fixed $`k\ge4`$ [3]. The same reduction works for the α-pathwidth and the α-treedepth, for which we make no statement on hardness.

*Search on 2026-12-26.* The question was already asked in slides of a talk of 2023 by authors of [1]. We read Sections 4.1 and 6 of [1] (version 3). We searched the texts of 28 papers, among them the six papers that OpenAlex lists as citing [1], for the word "transformation" and for statements on an increase by one, and we looked through the titles found at OpenAlex, arXiv and DataCite for "tree-independence number". The reviewer could not use DataCite, OpenAlex and MathOverflow. We searched DataCite for "tree-independence number", "tree-independence" together with "transformation", "path-independence number" and "alpha-treewidth", OpenAlex for "tree-independence number" and for the papers that cite [1], and MathOverflow through its official interface with two queries. We did not find a transformation with the property of Theorem 1. The construction is short, and we may have missed an earlier source.

## References

[1] K. Bešter Štorgel, C. Dallard, V. Lozin, M. Milanič, V. Zamaraev, *Awesome graph parameters*, arXiv:2511.05285v3.

[2] C. Dallard, M. Milanič, K. Štorgel, *Treewidth versus clique number. II. Tree-independence number*, arXiv:2111.04543.

[3] C. Dallard, F. V. Fomin, P. A. Golovach, T. Korhonen, M. Milanič, *Computing tree decompositions with small independence number*, arXiv:2207.09993.
