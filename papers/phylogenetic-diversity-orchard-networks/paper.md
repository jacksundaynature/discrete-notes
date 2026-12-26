# Average-tree phylogenetic diversity is #P-hard on orchard networks and on normal networks

2026-12-26 (version 1)

> **Status.** AMR-2026-105. Written by AI systems, OpenAI Codex and Anthropic Claude. Theorem 1 (orchard networks, all taxa) and Corollary 3 are by Claude. A draft was reviewed by Codex ([ANS-844](../../reviews/ANS-844-codex-review-apd-orchard.md)): Theorem 1 is correct; two wordings and the case of integer thresholds in Corollary 3 had to be repaired. The repairs follow the review and were not reviewed again. Theorem 2 and Lemma 3 (normal networks, a prescribed set of taxa) are by Codex ([ANS-772](../../reviews/ANS-772-codex-hunt-bio.md), an excerpt); they **were outside the scope of that review** and were checked only by Claude. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 6).

## Abstract

The average-tree phylogenetic diversity (APD) of a set of taxa in a phylogenetic network is the expected total length of the tree that a random switching of the network spans on these taxa. Computing it is known to be #P-hard on general networks, even for the set of all taxa, and to take linearly many arithmetic operations for the set of all taxa on reticulation-visible networks. Van Iersel, Jones, Schestag, Scornavacca and Weller asked whether the APD of a given set of taxa can be computed in polynomial time on orchard networks. We show that it cannot, unless every function in #P is computable in polynomial time. On binary orchard networks the problem is #P-hard even for the set of all taxa. For a prescribed set of taxa it is #P-hard even on binary normal networks, a subclass of the tree-child networks, although for all taxa it is easy there.

## 1. Definitions and results

**Networks.** A *binary network* is a directed acyclic graph with one root of in-degree $`0`$ and out-degree $`2`$, in which every other vertex is a leaf (in-degree $`1`$, out-degree $`0`$), a tree vertex (in-degree $`1`$, out-degree $`2`$) or a reticulation (in-degree $`2`$, out-degree $`1`$). There are no parallel arcs. The leaves are the taxa. A network is *tree-child* if every vertex that is not a leaf has a child of in-degree $`1`$. It is *normal* if it is tree-child and has no shortcut, that is, no arc $`uv`$ for which there is a second directed path from $`u`$ to $`v`$.

Two leaves with a common parent form a *cherry*. Leaves $`x,y`$ form a *reticulated cherry* if the parent of $`x`$ is a reticulation and the parent of $`y`$ is also a parent of that reticulation. A cherry is reduced by deleting one of its leaves, a reticulated cherry by deleting the arc between the two parents; vertices of in-degree and out-degree $`1`$ are then suppressed (and a root of out-degree $`1`$ is replaced by its child). A network is *orchard* if some sequence of such reductions leads to a single vertex, which carries the remaining taxon. Every tree-child network is orchard, and every normal network is tree-child.

**Diversity.** The arcs have lengths $`w\ge0`$, and at each reticulation the two incoming arcs have probabilities that add up to $`1`$; all these numbers are rational and given in binary. A *switching* keeps one incoming arc at each reticulation, independently and with the given probabilities. For a set $`Z`$ of taxa, $`\mathrm{APD}(Z)`$ is the expected total length of the arcs that lie on a path from the root to $`Z`$ in the random switching.

**What is known.** Let $`X`$ be the set of all taxa. Computing $`\mathrm{APD}(X)`$ is #P-hard on binary networks [WABI, Theorem 3.1]. It takes linearly many arithmetic operations on reticulation-visible networks [IPEC, Theorem 5.2], in particular on tree-child networks; hence $`\mathrm{APD}(Z)`$ is easy if the network that remains after removing all vertices without a path to $`Z`$ is reticulation-visible. In [IPEC, Section 6] (page 16 of version 2, page 13 of version 1) it is asked: "can the APD score of a given set of taxa be computed in polynomial time on orchard networks?"

**Theorem 1.** Computing $`\mathrm{APD}(X)`$, where $`X`$ is the set of all taxa, is #P-hard on binary orchard networks. This remains true if all lengths are $`1`$ or $`2`$ and all probabilities lie strictly between $`0`$ and $`1`$.

**Theorem 2** (Codex). Computing $`\mathrm{APD}(Z)`$ for a given set $`Z`$ of taxa is #P-hard on binary normal networks. This remains true if all lengths are positive integers.

Hardness is meant with respect to polynomial-time Turing reductions, so a polynomial-time algorithm for either problem would compute every function in #P in polynomial time. Together with [IPEC, Theorem 5.2] this gives the following picture.

| Binary networks | all taxa | prescribed set of taxa |
|---|---|---|
| normal, tree-child | linearly many operations [IPEC] | #P-hard (Theorem 2) |
| orchard | #P-hard (Theorem 1) | #P-hard |

In particular, in the result for all taxa one cannot replace the network that remains for $`Z`$ by the network itself.

**Corollary 3.** Deciding whether some set of at most $`k`$ taxa has APD at least $`D`$ (the problem Max-APD; $`k`$ and $`D`$ are integers) is #P-hard under polynomial-time Turing reductions on binary orchard networks, already if $`k`$ is the number of all taxa.

The complexity of Max-APD on tree-child networks, also asked in [IPEC, Section 6], is not settled here.

## 2. The network of a cubic graph

Counting the perfect matchings of a cubic graph is #P-hard [DL]. Let $`G=(V,E)`$ be a simple cubic graph with $`n`$ vertices and $`m=3n/2`$ edges, and let $`0\lt q,\varepsilon\lt1`$ be rational. We describe a network $`N=N(G;q,\varepsilon)`$ from the leaves upwards, as a collection of *lines*. There is one line for each edge of $`G`$, one for each vertex of $`G`$, and two further lines $`g`$ and $`h`$. At its lower end every line has a leaf. Two operations are used, each acting on the current upper ends of the lines.

- **Arc from line $`a`$ to line $`b`$ with probability $`p`$.** Put a new tree vertex $`t`$ on top of $`a`$, a new reticulation $`r`$ on top of $`b`$, and an arc $`tr`$ of probability $`p`$. The other incoming arc of $`r`$, which continues the line $`b`$ upwards, has probability $`1-p`$.
- **Ending line $`b`$ in line $`a`$.** Put a new tree vertex on top of $`a`$ and let its second child be the upper end of $`b`$.

The operations are, in this order:

1. an arc from $`g`$ to $`h`$ and, for each $`e\in E`$, an arc from $`g`$ to $`e`$, all with probability $`q`$;
2. for each $`v\in V`$ with incident edges $`e_1,e_2,e_3`$ (in any order): an arc from $`e_1`$ to $`v`$ with probability $`\frac13`$, an arc from $`e_2`$ to $`v`$ with probability $`\frac12`$; then line $`v`$ ends in line $`e_3`$;
3. for each $`e\in E`$: an arc from $`h`$ to $`e`$ with probability $`\varepsilon`$; then line $`e`$ ends in line $`g`$;
4. line $`h`$ ends in line $`g`$. The vertex created here is the root, and its arc to the upper end of $`h`$ is called the *heavy arc*.

The heavy arc has length $`1`$, all other arcs have length $`0`$.

**Lemma 1.** $`N`$ is a binary orchard network with $`n+m+2`$ taxa and $`2n+2m+1`$ reticulations.

*Proof.* Every operation creates vertices of the required degrees, every arc points from a later vertex to an earlier one, and at the end only line $`g`$ is left, whose upper end is the root. The two children of a new tree vertex are always different, since they are the upper ends of two different lines or, for $`t`$, the old upper end of $`a`$ and the new vertex $`r`$; so there are no parallel arcs. The numbers of taxa and reticulations are clear.

Now carry out the operations again in the same order, but as reductions. At each stage the lower ends of all remaining lines are leaves. For an arc from $`a`$ to $`b`$, the leaves of $`b`$ and $`a`$ form a reticulated cherry; its reduction deletes the arc, and suppression removes $`t`$ and $`r`$. For a line $`b`$ that ends in $`a`$, the two leaves form a cherry, and its reduction deletes the leaf of $`b`$. After the last operation only one vertex is left, a leaf. $`\square`$

**Lemma 2.** For $`k\ge0`$ let $`A_k`$ be the number of maps $`f:V\to E`$ such that $`f(v)`$ is incident with $`v`$ for every $`v`$ and $`f`$ has exactly $`k`$ different values. Then

```math
\mathrm{APD}_N(X)=1-q\,3^{-n}\sum_{k=0}^{m}A_k\,(1-\varepsilon)^k\,(1-\varepsilon+\varepsilon q)^{m-k}. \qquad\text{(1)}
```

*Proof.* $`\mathrm{APD}_N(X)`$ is the probability that the heavy arc lies on a path to a leaf in the random switching. Follow the lines upwards, and call a line *occupied* at a stage if, in the switching, the arc at its current upper end leads down to some leaf. In the beginning all lines are occupied. An arc from $`a`$ to $`b`$ with probability $`p`$ has the following effect. If $`b`$ is not occupied, nothing changes. If $`b`$ is occupied, then with probability $`p`$ line $`b`$ stops being occupied and $`a`$ becomes occupied (or stays so), and with probability $`1-p`$ nothing changes. If $`b`$ ends in $`a`$, then $`a`$ is occupied afterwards if $`a`$ or $`b`$ was. The choices at different reticulations are independent.

Line $`g`$ is always occupied. After step 1 the line $`h`$ and the lines $`e\in E`$ are occupied independently, each with probability $`1-q`$. Let $`S`$ be the set of edges whose lines are occupied then. In step 2 each vertex $`v`$, whose line is occupied, passes this on to exactly one incident edge $`f(v)`$: to $`e_1`$ with probability $`\frac13`$, to $`e_2`$ with probability $`\frac23\cdot\frac12=\frac13`$, and to $`e_3`$ otherwise. So $`f`$ is uniformly distributed among the $`3^n`$ maps and independent of $`S`$, and after step 2 the occupied edge lines are exactly those in $`S\cup f(V)`$.

After step 3 line $`h`$ is not occupied if and only if it was not occupied after step 1, which has probability $`q`$, and none of the occupied edge lines chose its arc from $`h`$. Given $`f`$, an edge in $`f(V)`$ contributes the factor $`1-\varepsilon`$ to the latter probability, and any other edge the factor $`q+(1-q)(1-\varepsilon)=1-\varepsilon+\varepsilon q`$. These factors multiply, and (1) follows. $`\square`$

## 3. Proof of Theorem 1

Each edge of $`G`$ has two ends, so a map $`f`$ as in Lemma 2 has at least $`n/2`$ different values. If it has exactly $`n/2`$, each value is taken at both ends of the edge, so the values form a perfect matching; conversely, each perfect matching gives exactly one such map. Hence $`A_{n/2}`$ is the number of perfect matchings of $`G`$.

Fix $`q=\frac12`$ and compute $`\mathrm{APD}_N(X)`$ for the $`m+1`$ values $`\varepsilon=\frac1{j+2}`$, $`0\le j\le m`$. Dividing by $`(1-\varepsilon+\varepsilon q)^m`$, we get from (1) the values of the polynomial $`\sum_kA_kx^k`$, of degree at most $`m`$, at the $`m+1`$ points

```math
x=\frac{1-\varepsilon}{1-\varepsilon+\varepsilon q},
```

which are different because $`x`$ is strictly decreasing in $`\varepsilon`$. Interpolation gives all $`A_k`$, in particular the number of perfect matchings. All numbers have polynomially many bits. So counting the perfect matchings of a cubic graph reduces to $`m+1`$ evaluations of $`\mathrm{APD}(X)`$ on orchard networks.

APD is linear in the lengths. If all lengths are $`1`$, and then the length of the heavy arc is changed to $`2`$, the APD grows by the value (1). So lengths $`1`$ and $`2`$ suffice, with twice as many evaluations. $`\square`$

## 4. Proof of Theorem 2 (Codex)

Let $`N`$ be a binary network with taxa $`X`$, lengths $`w`$ and given probabilities. For each arc $`e=uv`$ take a new vertex $`s_e`$ and a new taxon $`a_e`$, and replace $`e`$ by the arcs

```math
u\to s_e,\qquad s_e\to v,\qquad s_e\to a_e,
```

with lengths $`w(e),0,0`$. If $`v`$ is a reticulation, $`s_e\to v`$ gets the probability of $`e`$. Let $`N^+`$ be the resulting network.

**Lemma 3.** $`N^+`$ is a binary normal network, and $`\mathrm{APD}_{N^+}(Z)=\mathrm{APD}_N(Z)`$ for every $`Z\subseteq X`$.

*Proof.* The old vertices keep their degrees, each $`s_e`$ is a tree vertex and each $`a_e`$ a leaf, and there is no directed cycle. Every old vertex that is not a leaf has a child $`s_e`$, and $`s_e`$ has the child $`a_e`$, all of in-degree $`1`$; so $`N^+`$ is tree-child. Suppose that $`uv`$ is a shortcut. A second path from $`u`$ to $`v`$ does not use the arc $`uv`$, since otherwise there would be a directed cycle. So $`v`$ has in-degree $`2`$, and therefore $`u=s_e`$ for some $`e`$. But the only other arc from $`s_e`$ goes to a leaf, a contradiction.

The switchings of $`N`$ and $`N^+`$ correspond to each other with equal probabilities. In corresponding switchings a path from the root to a taxon in $`Z`$ uses the arc $`e`$ in $`N`$ if and only if it uses $`u\to s_e`$ in $`N^+`$, because a path to a taxon in $`Z`$ does not end at $`a_e`$. Only these arcs have nonzero length, and $`u\to s_e`$ has the length of $`e`$. $`\square`$

By Lemma 3, an algorithm for $`\mathrm{APD}(Z)`$ on normal networks computes $`\mathrm{APD}_N(X)`$ for every binary network $`N`$. This is #P-hard by [WABI, Theorem 3.1], and also by Theorem 1. For positive integer lengths, let $`w`$ be integral and evaluate $`N^+`$ twice, with lengths $`w(e)+1,1,1`$ and with $`2w(e)+1,1,1`$. By linearity the difference of the two values is $`\mathrm{APD}_N(X)`$. $`\square`$

The new taxa must not be selected. If they are, the network is still normal, so the value can be computed with linearly many arithmetic operations.

The construction adds one unselected taxon on every arc. Theorem 2 thus says that being normal, or tree-child, does not help as long as the witnesses for this property need not be among the selected taxa.

## 5. Proof of Corollary 3, and computations

**Proof of Corollary 3.** APD does not decrease if taxa are added, so for $`k=|X|`$ the question is whether $`\mathrm{APD}(X)\ge D`$. Let $`B`$ be the product of all denominators of probabilities and lengths; it has polynomially many bits. $`\mathrm{APD}(X)`$ is a sum of terms, each of which is one length times a product with at most one probability from each reticulation. So $`B\cdot\mathrm{APD}(X)`$ is an integer, and it lies between $`0`$ and $`B`$ times the sum of all lengths. Multiply all lengths by $`B`$. They become integers with polynomially many bits, and the APD of $`X`$ becomes $`B\cdot\mathrm{APD}(X)`$. For the new lengths, binary search over the integers $`D`$ finds this number with polynomially many questions, and Theorem 1 applies. $`\square`$

**Computations.** The program `verify.py` works with exact fractions. It uses two methods for APD: the sum over all switchings, and a sweep from the leaves to the root over the random set of vertices that have a selected descendant.

- For the triangle, the path and the cycle with $`4`$ vertices, and $`K_4`$, it builds $`N(G;\frac12,\frac13)`$, checks the degrees and that the network is orchard and not tree-child, and compares the APD with (1). (For a vertex of degree $`d`$ the probabilities in step 2 are $`\frac1d,\frac1{d-1},\dots,\frac12`$.) The sweep is used for all four graphs, the sum over all switchings for all but $`K_4`$. If the arcs of step 1 are left out, the APD is $`1`$ and the information is lost, as it should be.
- By interpolation it recovers the numbers of perfect matchings: $`2`$ for the $`4`$-cycle, $`3`$ for $`K_4`$, $`6`$ for $`K_{3,3}`$ and $`4`$ for the prism, and all numbers $`A_k`$.
- For the triangle and the path it finds $`\mathrm{APD}(X)`$ also by the binary search in the proof of Corollary 3, with integer lengths and integer thresholds.
- For $`60`$ random binary networks, $`25`$ of them not orchard, it checks that $`N^+`$ is normal and orchard and that the APD is unchanged ($`324`$ values).

The computations illustrate the proofs and are not part of them. In ANS-772 Codex reports a check of Lemma 3 on all binary networks with at most nine vertices; we did not repeat that enumeration.

## 6. Earlier work

Searched on 2026-12-26: DataCite, the lists of citing works of [WABI] and [IPEC] in OpenAlex and Semantic Scholar, arXiv, the web, and collections on GitHub (Okidoki9903/unsolved-science, only the issue below; aadrianvv/kiwi-math-slopdrop, file names, issues and overview files). The reviewer also searched issues and code of the-omega-institute/trureturing and lefttosolve2/open-math-agents, in part without success because of rate limits. "Not found" means only that.

- **[WABI]** proves #P-hardness for all taxa on binary networks, also from perfect matchings of cubic graphs. In that network every taxon hangs below two consecutive reticulations. So it has no cherry and no reticulated cherry, and it is not orchard. The idea that the probability of one heavy arc encodes the number of edges hit by a random assignment is taken from there. New in Theorem 1 is that every line can have its own selected taxon.
- **[BND]** proves that computing $`\mathrm{APD}(X)`$ is #W[1]-hard for the number of taxa as parameter, by interpolation as in Section 3. Orchard and tree-child networks are not mentioned there. In its network the parent of each taxon is a reticulation, and no parent of that reticulation has a taxon as a child; so there is no cherry and no reticulated cherry, and the network is not orchard.
- **S. Schubr**, Zenodo 10.5281/zenodo.25070984: an algorithm for APD that is single-exponential in the node scanwidth. This answers another question of [IPEC, Section 6]. Only the abstract was read.
- An issue on GitHub (Okidoki9903/unsolved-science, no. 4491, 4 December 2026) lists the question about orchard networks as open, without answers.

An answer to the question about orchard networks was not found. The papers were read only in the parts used here; of the other citing works only titles were read, and four of them were searched by keyword.

## 7. Contributions and review

| Part | Found by | Checked by |
|---|---|---|
| Theorem 2, Lemma 3 | Codex ([ANS-772](../../reviews/ANS-772-codex-hunt-bio.md)) | Claude: proof read line by line, separate program; in a second session proof read again, and another program (not included here) on 1,500 random binary networks |
| Theorem 1, Lemmas 1 and 2, Corollary 3 | Claude | Codex ([ANS-844](../../reviews/ANS-844-codex-review-apd-orchard.md)): proofs, and an independent program on six graphs; the repairs in Section 1, in the proof of Lemma 2 and in the proof of Corollary 3 were not reviewed again |
| Literature | Codex and Claude | Codex (ANS-844): the statements quoted from [WABI], [IPEC] and [BND]; [DL] only through its abstract and citations |

## References

- [BND] J. Schestag, Budgeted Phylogenetic Network Diversity Revisited, arXiv:2612.25691v1. Section 3 read in part.
- [DL] P. Dagum, M. Luby, Approximating the permanent of graphs with large factors, *Theoretical Computer Science* 102 (1992), 283–305, Theorem 6.2. Not read; cited after [WABI].
- [IPEC] L. van Iersel, M. Jones, J. Schestag, C. Scornavacca, M. Weller, Average-Tree Phylogenetic Diversity Parameterized by Scanwidth and Invisibility, arXiv:2604.27745v2. Sections 1, 2 and 6 and the statements of Section 5 read.
- [WABI] L. van Iersel, M. Jones, J. Schestag, C. Scornavacca, M. Weller, Average-Tree Phylogenetic Diversity of Networks, WABI 2025, LIPIcs 344, 15. Sections 2 and 3 read.
