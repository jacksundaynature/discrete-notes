# Graphs without an induced matching of size m and without K_n − e are near optimal colorable

2026-12-26 (version 2). Version 2 adds references to [AMR-2026-130](../near-optimal-small-paths/paper.md), which treats linear forests with components of at most four vertices. The statements and the proofs are those of version 1.

> **Status.** AMR-2026-117. Produced by AI systems only. Anthropic Claude found the statements and the proofs. OpenAI Codex reviewed a draft ([ANS-893](../../reviews/ANS-893-codex-review-mP2-near-optimal-117.md)) and found the theorem, the corollary, the lemmas and both propositions correct. The changes made afterwards are small and were not reviewed again: a word in Proposition 6, the last sentences of Proposition 7 and its proof (from the review), notes on earlier work, and the description of the search. Theorem 1, with the same constant, and Corollary 2 are proved in Lean 4 ([lean/](lean/README.md)). A review by Codex ([ANS-907](../../reviews/ANS-907-codex-lean-fidelity-117.md)) found that the formal statements agree with the ones here; Codex did not run Lean. Proposition 6 in the form given here, Proposition 7, the remark in Section 4 and the computations are not formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed; Section 5 says what was searched.

## Abstract

A class of graphs is near optimal colorable if there is a constant $`c`$ such that $`\chi(G)\le\max\{c,\omega(G)\}`$ for all its members. Ju and Huang asked for which linear forests $`H`$ the class of $`(H,K_n-e)`$-free graphs has this property for $`n\ge4`$. We show that it has the property for $`H=mP_2`$, for all $`m`$ and $`n`$, with an explicit constant. This settles all $`H=aP_1+bP_2`$. A later report, [AMR-2026-130](../near-optimal-small-paths/paper.md), treats all linear forests whose components have at most four vertices, with a much larger constant. The constant for $`mP_2`$ has to grow at least linearly with $`m`$.

## 1 The question and the result

All graphs are finite and simple. $`P_t`$ is the path with $`t`$ vertices, $`mP_2`$ is the disjoint union of $`m`$ edges, and $`K_n-e`$ is the complete graph without one edge. A graph is $`(H_1,H_2)`$-free if it has no induced subgraph isomorphic to $`H_1`$ or $`H_2`$. $`G[X]`$ is the subgraph induced by $`X`$.

Zhao and Zhuang [1, Problem 1.2] quote the following problem of Ju and Huang [2]: "Decide whether the family of $`(H,K_n-e)`$-free graphs is near optimal colorable, when $`n\ge4`$ and $`H`$ is a linear forest which is not an induced subgraph of $`P_5`$, $`P_3+P_2`$ or $`mP_1+P_2`$ for any $`m`$." According to [1], the three exceptions are positive cases from [2], the class is not near optimal colorable if $`H`$ contains a claw, and [1] itself settles $`H=P_1+P_5`$ positively for all $`n\ge4`$. The reviewer compared the quotation with the public part of [2], where these results are Theorem 3 and the question is Problem 2.

Define $`g_1(w)=1`$ and $`g_m(w)=w+\binom w2 g_{m-1}(w)`$ for $`m\ge2`$, $`w\ge1`$. This function does not decrease in $`w`$.

**Theorem 1.** Let $`m\ge2`$, $`n\ge4`$, $`d=n-3`$ and
```math
c(m,n)=\bigl((m-1)d+1\bigr)\,g_m\bigl(3(m-1)d+1\bigr).
```
Every $`(mP_2,K_n-e)`$-free graph $`G`$ satisfies $`\chi(G)\le\max\{c(m,n),\omega(G)\}`$.

For example $`c(2,4)=20`$ and $`c(3,4)=1785`$. We did not try to make the constant small.

**Corollary 2.** For all $`a,b\ge0`$ and $`n\ge4`$ the class of $`(aP_1+bP_2,K_n-e)`$-free graphs is near optimal colorable.

*Proof.* Take both ends of $`b`$ edges of $`(a+b)P_2`$ and one end of each of the other $`a`$ edges. These vertices induce $`aP_1+bP_2`$. So an $`(aP_1+bP_2)`$-free graph is $`(a+b)P_2`$-free, and Theorem 1 applies with $`m=\max\{a+b,2\}`$. ∎

The cases $`b\le1`$ are in [2] (as quoted in [1]). This includes $`5P_1`$, which [4] lists as open for $`n=4`$. $`2P_2`$ and $`P_1+2P_2`$ are induced subgraphs of $`P_1+P_5`$, so they are in [1]. The other cases, which are $`b\ge3`$ and $`b=2,a\ge2`$, are not induced subgraphs of $`P_5`$, $`P_3+P_2`$, $`P_1+P_5`$ or any $`mP_1+P_2`$. The smallest are $`3P_2`$ and $`2P_1+2P_2`$. Our later report [AMR-2026-130](../near-optimal-small-paths/paper.md) shows the property for all linear forests whose components have at most four vertices. This contains Corollary 2, but the proof there is longer and the constant is much larger.

## 2 Large cliques

Let $`G`$ be $`(K_n-e)`$-free, $`n\ge4`$, $`d=n-3\ge1`$.

**Lemma 3** (also in [1, Lemma 2.2]). Let $`Q`$ be a maximal clique. A vertex $`x\notin Q`$ has at most $`d`$ neighbours in $`Q`$. If $`Q'\ne Q`$ is another maximal clique, then $`|Q\cap Q'|\le d`$.

*Proof.* $`Q`$ is maximal, so $`x`$ has a non-neighbour $`q\in Q`$. If $`x`$ had $`n-2`$ neighbours in $`Q`$, they would induce $`K_n-e`$ together with $`x`$ and $`q`$. For the second statement take $`x\in Q'\setminus Q`$; it is adjacent to all of $`Q\cap Q'`$. ∎

**Lemma 4.** If $`m\ge2`$ and $`G`$ has $`m`$ distinct maximal cliques with at least $`3(m-1)d+2`$ vertices each, then $`G`$ contains an induced $`mP_2`$.

*Proof.* Let $`Q_1,\dots,Q_m`$ be the cliques. For $`i=1,\dots,m`$ we choose two vertices of $`Q_i`$ that are in no other $`Q_j`$ and have no neighbour among the $`2(i-1)`$ vertices chosen before. By Lemma 3 at most $`(m-1)d`$ vertices of $`Q_i`$ are in another $`Q_j`$. The vertices chosen before are not in $`Q_i`$, so each has at most $`d`$ neighbours in $`Q_i`$; this excludes at most $`2(m-1)d`$ vertices. At least two vertices remain. The $`m`$ chosen edges induce $`mP_2`$. ∎

## 3 Colouring

**Lemma 5.** If $`G`$ is $`mP_2`$-free and $`\omega(G)\le w`$, $`w\ge1`$, then $`\chi(G)\le g_m(w)`$.

This is Wagon's argument [3]; we include it to have an explicit constant. *Proof.* Induction on $`m`$. If $`m=1`$, there is no edge. Let $`m\ge2`$ and let $`K=\{v_1,\dots,v_q\}`$ be a clique with $`q=\omega(G)\le w`$ (the null graph is trivial). Every $`x\notin K`$ has a non-neighbour in $`K`$. The vertices whose only non-neighbour in $`K`$ is $`v_i`$ form an independent set together with $`v_i`$: two adjacent ones would give a clique $`(K\setminus\{v_i\})\cup\{x,y\}`$ with $`q+1`$ vertices. This uses $`q`$ colours. Every other vertex is non-adjacent to two vertices $`v_i,v_j`$; assign it to one such pair. The set assigned to $`\{i,j\}`$ has no edge to the edge $`v_iv_j`$, so it induces an $`(m-1)P_2`$-free graph and needs at most $`g_{m-1}(w)`$ colours. ∎

**Proposition 6.** Let $`G`$ be $`(K_n-e)`$-free and let $`Q_1,\dots,Q_\ell`$, $`\ell\ge1`$, be different maximal cliques of $`G`$ with union $`U`$. Let $`R=V(G)\setminus U`$ and suppose $`\chi(G[R])\le r`$. If
```math
k\ge\max\Bigl\{\omega(G),\ \tbinom\ell2d,\ 3(\ell-1)d,\ r(\ell d+1)\Bigr\},
```
then $`\chi(G)\le k`$.

*Proof.* **The shared vertices.** Let $`S`$ be the set of vertices that are in at least two of the $`Q_i`$. By Lemma 3, $`|S|\le\binom\ell2d\le k`$. Give the vertices of $`S`$ different colours from $`\{1,\dots,k\}`$. Let $`S_i=S\cap Q_i`$; then $`|S_i|\le(\ell-1)d`$. The sets $`Q_i'=Q_i\setminus S`$ are disjoint.

**The rest of the large cliques.** We colour $`Q_1',\dots,Q_\ell'`$ one after another. When $`Q_i'`$ is to be coloured, we have a proper colouring of $`S`$ and the earlier $`Q_j'`$. Let $`C_i`$ be the set of colours not used on $`S_i`$. Then $`|C_i|=k-|S_i|\ge|Q_i|-|S_i|=|Q_i'|`$. Call $`c\in C_i`$ *allowed* for $`v\in Q_i'`$ if no coloured neighbour of $`v`$ has colour $`c`$. We need an injective choice of allowed colours. Put $`D'=(\ell-1)d`$.

- (a) At most $`D'`$ colours of $`C_i`$ are not allowed for a given $`v`$: the coloured vertices with colours in $`C_i`$ are outside $`Q_i`$ and in the other cliques $`Q_j`$, and $`v\notin Q_j`$ has at most $`d`$ neighbours in each of them.
- (b) A given $`c\in C_i`$ is not allowed for at most $`D'`$ vertices $`v\in Q_i'`$: at most one vertex of each $`Q_j`$, $`j\ne i`$, has colour $`c`$. None of these vertices is in $`Q_i`$, so each has at most $`d`$ neighbours in $`Q_i`$.

We check Hall's condition for a non-empty $`X\subseteq Q_i'`$. If $`|X|>D'`$, then by (b) every colour of $`C_i`$ is allowed for some vertex of $`X`$, and $`|C_i|\ge|Q_i'|\ge|X|`$. If $`|X|\le D'`$, then by (a) a single vertex of $`X`$ has at least $`|C_i|-D'\ge k-2(\ell-1)d\ge(\ell-1)d=D'\ge|X|`$ allowed colours. So the choice exists, and $`U`$ gets a proper colouring with $`k`$ colours.

**The remaining vertices.** This step is as in [1, proof of Theorem 1.3]. Partition $`R`$ into independent sets $`I_1,\dots,I_r`$ and choose disjoint sets $`A_1,\dots,A_r`$ of $`\ell d+1`$ colours each. A vertex $`u\in I_j`$ has at most $`\ell d`$ neighbours in $`U`$ by Lemma 3, so some colour of $`A_j`$ does not occur on them; give it to $`u`$. Two adjacent vertices of $`R`$ are in different sets $`I_j`$ and get different colours. ∎

*Proof of Theorem 1.* Let $`w=3(m-1)d+1`$ and let $`Q_1,\dots,Q_\ell`$ be all maximal cliques of $`G`$ with at least $`w+1`$ vertices. By Lemma 4, $`\ell\le m-1`$. A clique of $`G[R]`$ with $`w+1`$ vertices would be contained in one of the $`Q_i`$; so $`\omega(G[R])\le w`$ and $`\chi(G[R])\le r:=g_m(w)`$ by Lemma 5. If $`\ell=0`$, then $`\chi(G)\le r\le c(m,n)`$. Let $`\ell\ge1`$ and $`k=\max\{c(m,n),\omega(G)\}`$. Then $`k\ge r((m-1)d+1)\ge r(\ell d+1)`$. Also $`r\ge w+\binom w2=\binom{w+1}2\ge\frac12w^2\ge\frac92(m-1)^2d^2`$, which is at least $`\binom\ell2d`$, and $`r\ge w\ge3(\ell-1)d`$. So Proposition 6 gives $`\chi(G)\le k`$. ∎

## 4 The constant depends on m

**Proposition 7.** For odd $`t\ge1`$ let $`B_t`$ be the graph obtained from the cycle $`C_5`$ by replacing every vertex by $`t`$ independent vertices, and let $`G_t`$ be its line graph. Then $`G_t`$ is $`(K_4-e)`$-free, hence $`(K_n-e)`$-free for all $`n\ge4`$, $`\omega(G_t)=2t`$ and $`\chi(G_t)\ge2t+1`$. $`G_t`$ contains no induced $`mP_2`$ if $`3m>5t`$. In fact $`\chi(G_t)=2t+1`$, and the largest $`m`$ such that $`G_t`$ contains an induced $`mP_2`$ is $`\lfloor5t/3\rfloor`$.

*Proof.* $`B_t`$ is triangle-free and $`2t`$-regular with $`5t`$ vertices and $`5t^2`$ edges. A clique of $`G_t`$ is a set of pairwise intersecting edges of $`B_t`$; since there is no triangle, they have a common vertex, so $`\omega(G_t)=2t`$. If $`K_4-e`$ were induced in $`G_t`$, its two triangles would be sets of three edges with a common vertex each. They share two edges, which have only one vertex in common, so all four edges would meet in it, a contradiction. A colour class of $`G_t`$ is a matching of $`B_t`$ and has at most $`(5t-1)/2`$ edges, because $`5t`$ is odd. Since $`2t(5t-1)/2=5t^2-t<5t^2`$, $`2t`$ colours are not enough. An induced $`mP_2`$ in $`G_t`$ is a set of $`m`$ pairwise vertex-disjoint paths with three vertices in $`B_t`$, so $`3m\le5t`$. The two equalities were pointed out by the reviewer: $`\chi(G_t)\le2t+1`$ is Vizing's theorem for $`B_t`$, and $`B_t`$ has a Hamilton cycle (go around $`C_5`$ once for each of the $`t`$ copies), which contains $`\lfloor5t/3\rfloor`$ disjoint paths with three vertices. ∎

So a constant that is valid in Theorem 1 for $`m\ge2`$ and any $`n\ge4`$ is at least $`2t+1`$ for every odd $`t<3m/5`$, and this is at least $`6m/5-3`$ for the largest such $`t`$. The gap to $`c(m,n)`$ is large. The graphs $`G_t`$ together also show that the assumption on $`mP_2`$ cannot be dropped: $`\chi>\omega`$ happens there for arbitrarily large $`\omega`$.

**Remark.** Proposition 6 shows what is needed for other linear forests $`H`$. The $`(H,K_n-e)`$-free graphs are $`\chi`$-bounded, because $`H`$ is an induced subgraph of a path. So the class is near optimal colorable if there are $`s`$ and $`\ell`$ such that its members have at most $`\ell`$ maximal cliques with at least $`s`$ vertices; as in [1], it is enough to consider members without a clique cutset. We do not know whether such a bound holds for the linear forests with a component $`P_3`$ or longer that are not covered by [1, 2]. For components with at most four vertices, [AMR-2026-130](../near-optimal-small-paths/paper.md) shows near optimal colorability in another way, without a bound for the number of large cliques.

## 5 Computation and search

`programs/check_np.py` is not used in the proof. For $`t=1,3,5`$ it confirms that $`G_t`$ is $`(K_4-e)`$-free and that $`\omega(G_t)=2t`$, and finds a colouring with $`2t+1`$ colours, so $`\chi(G_t)=2t+1`$ in these cases. For $`t=1,3`$ it finds that the largest induced $`mP_2`$ has $`m=\lfloor5t/3\rfloor`$. It runs the colouring procedure of Proposition 6 on 270 random graphs that satisfy the conclusion of Lemma 3 for the chosen cliques, with $`\ell\le3`$, $`d\le2`$, $`r\le3`$; these graphs need not be $`mP_2`$-free. In two controls, where one set of colours is used for all $`I_j`$, or where Lemma 3 is violated, the procedure fails, as it should.

On 2026-12-26 we searched DataCite and arXiv for "near optimal colorable" and its variants, looked at the titles of the papers that OpenAlex and Semantic Scholar list as citing [2] and the earlier paper of Ju and Huang, found no paper that these two services list as citing [1], and searched GitHub for the number of [1] and the same phrases. We found no treatment of $`3P_2`$ or $`2P_1+2P_2`$ for this problem. The reviewer searched separately, without access to DataCite, OpenAlex and Semantic Scholar, and found none. We have not read [2] itself; its results are quoted from [1]. The proof is short, and we may have missed an earlier source.

## 6 Formal proof

The folder `lean/` contains a proof of Theorem 1, with the constant $`c(m,n)`$, and of Corollary 2 in Lean 4 with Mathlib. It uses only the axioms `propext`, `Classical.choice` and `Quot.sound`. Anthropic Claude wrote the file after the proof given here; [lean/README.md](lean/README.md) lists the differences. Lemmas 3, 4 and 5 are contained in the forms needed for the proof.

Not formalized are Proposition 6 in the form given here (the file has its steps with stronger assumptions on $`k`$, which hold in Theorem 1), Proposition 7 and the lower bound for the constant, the remark at the end of Section 4, the statements on which cases were known, and the computations. This section was not reviewed.

**Versions.** Version 1 (2026-12-26): first version. Version 2 (2026-12-26): the references to AMR-2026-130 in the abstract and in Sections 1 and 4. These additions were not reviewed.

## References

[1] Y. Zhao, M. Zhuang, *$`(P_1+P_5,K_n-e)`$-free graphs are near optimal colorable*, arXiv:2612.18147v1.

[2] Y. Ju, S. Huang, *Near optimal colourability on $`(H,K_n-e)`$-free graphs*, Discrete Appl. Math. 367 (2025), 1–7. Not read; quoted from [1].

[3] S. Wagon, *A bound on the chromatic number of graphs without certain induced subgraphs*, J. Combin. Theory Ser. B 29 (1980), 345–346. Not read.

[4] C. U. Angeliya, A. Char, T. Karthick, *On near optimal colorable graphs*, arXiv:2505.13932v3.
