# Forbidding K_n − e and a linear forest with components of at most four vertices: near optimal colorability

2026-12-26 (version 2). Version 2 adds a Lean proof of Theorem 1 and Corollary 2 (`lean/`, Section 8). The statements, the constant and the proofs in the text are those of version 1.

> **Status.** AMR-2026-130. Produced by AI systems only. Anthropic Claude found the statement and the proof. OpenAI Codex reviewed a draft ([ANS-894](../../reviews/ANS-894-codex-review-aP4-near-optimal-130.md)) and found the theorem, the corollary, all lemmas and the constant correct. The review asked for more careful words about earlier work and about the computations and for some clarifications. They were made afterwards and not reviewed again; the proof and the constant are unchanged. Theorem 1, with the same constant, and Corollary 2 are proved in Lean 4 ([lean/](lean/README.md)). A review by Codex ([ANS-924](../../reviews/ANS-924-codex-lean-fidelity-130.md)) found that the formal statements and the constant agree with the ones here; Codex did not run Lean. The comparison with known cases, the remarks on components with five or more vertices and the computations of Section 7 are not formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed; Section 7 says what was searched.

## Abstract

A class of graphs is near optimal colorable if there is a constant $`c`$ such that $`\chi(G)\le\max\{c,\omega(G)\}`$ for all its members. Ju and Huang asked for which linear forests $`H`$ the class of $`(H,K_n-e)`$-free graphs has this property for $`n\ge4`$. We show that it has the property for all $`n\ge4`$ if every component of $`H`$ has at most four vertices. The constant is explicit, but very large. The method does not work for components with five or more vertices.

## 1 The question and the result

All graphs are finite and simple. $`P_t`$ is the path with $`t`$ vertices, $`aP_4`$ is the disjoint union of $`a`$ copies of $`P_4`$, and $`K_n-e`$ is the complete graph without one edge. A linear forest is a graph whose components are paths. A graph is $`(H_1,H_2)`$-free if it has no induced subgraph isomorphic to $`H_1`$ or $`H_2`$. $`N(v)`$ is the set of neighbours of $`v`$, $`N(X)=\bigcup_{v\in X}N(v)`$, and $`G[X]`$ is the subgraph induced by $`X`$. Two sets are anticomplete if they are disjoint and there is no edge between them.

Zhao and Zhuang [1, Problem 1.2] quote the following problem of Ju and Huang [2]: "Decide whether the family of $`(H,K_n-e)`$-free graphs is near optimal colorable, when $`n\ge4`$ and $`H`$ is a linear forest which is not an induced subgraph of $`P_5`$, $`P_3+P_2`$ or $`mP_1+P_2`$ for any $`m`$."

**Theorem 1.** For all $`a\ge1`$ and $`n\ge4`$ there is a constant $`c=c(a,n)`$, given in Section 6, such that every $`(aP_4,K_n-e)`$-free graph $`G`$ satisfies $`\chi(G)\le\max\{c,\omega(G)\}`$.

**Corollary 2.** Let $`H`$ be a linear forest whose components have at most four vertices. Then for every $`n\ge4`$ the class of $`(H,K_n-e)`$-free graphs is near optimal colorable.

*Proof.* If $`H`$ has at most $`a\ge1`$ components, it is an induced subgraph of $`aP_4`$, so every $`H`$-free graph is $`aP_4`$-free. ∎

**What was known.** According to [1], the property was known for all $`n\ge4`$ if $`H`$ is an induced subgraph of $`P_5`$, $`P_3+P_2`$ or some $`mP_1+P_2`$ (Ju and Huang [2]) or of $`P_1+P_5`$ [1]. Among the forests in Corollary 2 these are exactly the ones with at most five vertices and the forests $`mP_1`$ and $`mP_1+P_2`$. So the cases of Corollary 2 that are outside this list are the forests with at least six vertices, except $`mP_1`$ and $`mP_1+P_2`$. With six vertices these are
```math
P_4+P_2,\quad P_4+2P_1,\quad 2P_3,\quad P_3+P_2+P_1,\quad P_3+3P_1,\quad 3P_2,\quad 2P_2+2P_1.
```
For $`P_4+P_2`$ and $`n=4`$ the property is also known [3]. This is a comparison with the theorems quoted in [1]; it does not show that all these cases were open. The forests $`aP_1+bP_2`$ are treated in our report AMR-2026-117, by a shorter proof and with a much smaller constant. If $`H`$ contains a claw, the property fails [2, quoted in 1]. For $`H`$ with a component of at least five vertices we show nothing.

## 2 Two lemmas

Fix $`a\ge1`$, $`n\ge4`$, $`d=n-3\ge1`$ and an $`(aP_4,K_n-e)`$-free graph $`G`$ with vertex set $`V`$.

**Lemma 3** (also in [1, Lemma 2.2]). A vertex $`x`$ outside a maximal clique $`Q`$ has at most $`d`$ neighbours in $`Q`$. Two different maximal cliques have at most $`d`$ common vertices. So a set of $`d+1`$ vertices is contained in at most one maximal clique.

*Proof.* $`x`$ has a non-neighbour $`q\in Q`$. If $`x`$ had $`n-2`$ neighbours in $`Q`$, they would induce $`K_n-e`$ together with $`x`$ and $`q`$. If $`Q'\neq Q`$ is a maximal clique, a vertex of $`Q'\setminus Q`$ is adjacent to all of $`Q\cap Q'`$. ∎

Let $`h_1(w)=w`$, $`h_a(1)=1`$ and $`h_a(w)=4h_a(w-1)+h_{a-1}(w)`$ for $`a,w\ge2`$. This does not decrease in $`a`$ or $`w`$, and $`h_a(w)\ge w`$.

**Lemma 4.** An $`aP_4`$-free graph $`F`$ with $`\omega(F)\le w`$, $`w\ge1`$, has $`\chi(F)\le h_a(w)`$.

*Proof.* Induction on $`a+w`$. $`P_4`$-free graphs are perfect [4], so we may assume that $`a\ge2`$ and that $`F`$ has an induced $`P_4`$ with vertex set $`P`$; then $`w\ge2`$. For each of the four $`p\in P`$ the graph $`F[N(p)]`$ has clique number at most $`w-1`$ and needs at most $`h_a(w-1)`$ colours. $`P\subseteq N(P)`$. The vertices outside $`N(P)`$ induce an $`(a-1)P_4`$-free graph, which needs at most $`h_{a-1}(w)`$ colours. ∎

If $`a=1`$, then $`\chi(G)=\omega(G)`$. From now on let $`a\ge2`$.

## 3 Rounds and exceptional cliques

**Rounds.** Let $`L=3d+1`$ and $`z=4(a-1)L`$. For $`i=1,\dots,L`$ let $`P_i`$ be the vertex set of a maximal collection of pairwise anticomplete induced $`P_4`$'s in $`G-(P_1\cup\dots\cup P_{i-1})`$. Since $`G`$ is $`aP_4`$-free, $`|P_i|\le4(a-1)`$. Let $`Z=P_1\cup\dots\cup P_L`$; then $`|Z|\le z`$. By maximality:

(1) For every $`i`$, every induced $`P_4`$ of $`G-Z`$ has a vertex in $`N(P_i)`$.

**Large cliques.** Let $`s=z(d+1)+4d+1`$. A *large* clique is a maximal clique of $`G`$ with at least $`s`$ vertices. It is *exceptional* if it meets at least $`d+1`$ of the sets $`P_i`$, and *ordinary* otherwise. An exceptional clique contains $`d+1`$ vertices of $`Z`$, so by Lemma 3 there are at most $`e_0=\binom z{d+1}`$ exceptional cliques. Three ordinary cliques together meet at most $`3d<L`$ of the sets $`P_i`$. So for any three (or fewer) ordinary cliques there is an $`i`$ such that all of them are disjoint from $`P_i`$. We say that they *avoid* $`P_i`$.

For an ordinary clique $`Q`$ let $`Q^1`$ be the set of vertices of $`Q\setminus Z`$ that have no neighbour in $`Z\setminus Q`$. By Lemma 3, $`|Q\setminus Q^1|\le z+zd`$, so $`|Q^1|\ge4d+1`$. If $`Q`$ avoids $`P_i`$, then $`Q^1\cap N(P_i)=\emptyset`$.

## 4 Cores

**Lemma 5.** Let $`Q,Q'`$ be different ordinary cliques.

- (i) There is no edge $`qu`$ with $`q\in Q^1\setminus Q'`$ and $`u\in Q'^1\setminus Q`$.
- (ii) Let $`Q''`$ be a third ordinary clique. There are no $`v\in(Q^1\cap Q')\setminus Q''`$ and $`v'\in(Q^1\cap Q'')\setminus Q'`$.

*Proof.* (i) Let $`qu`$ be such an edge, and let $`Q,Q'`$ avoid $`P_i`$. Choose $`q'\in Q^1`$ that is not in $`Q'`$ and not adjacent to $`u`$; at most $`2d`$ vertices are excluded, and $`q'\ne q`$. Choose $`u'\in Q'^1`$ that is not in $`Q`$ and not adjacent to $`q`$ or $`q'`$; at most $`3d`$ vertices are excluded, and $`u'\ne u`$. Then $`q',q,u,u'`$ is an induced $`P_4`$ in $`G-Z`$ without a vertex in $`N(P_i)`$. This contradicts (1).

(ii) Let $`v,v'`$ be such vertices, and let the three cliques avoid $`P_i`$. $`v`$ and $`v'`$ are different and adjacent. Choose $`w'\in Q'^1\setminus Q''`$ not adjacent to $`v'`$ (at most $`2d`$ excluded), and $`w''\in Q''^1`$ not adjacent to $`v`$ or $`w'`$ (at most $`2d`$ excluded; $`v,w'\notin Q''`$). Then $`w',v,v',w''`$ is an induced $`P_4`$ in $`G-Z`$. The vertices $`v,v'\in Q^1`$, $`w'\in Q'^1`$ and $`w''\in Q''^1`$ are not in $`N(P_i)`$, a contradiction to (1). ∎

By (ii), for a fixed ordinary $`Q`$ the sets $`Q^1\cap Q'`$, where $`Q'`$ runs over the other ordinary cliques, form a chain with respect to inclusion. Each has at most $`d`$ elements, so their union $`M_Q`$ has at most $`d`$ elements. The *core* of $`Q`$ is $`Q^\circ=Q^1\setminus M_Q`$. Let $`t_0=z(d+1)+d`$. Then

(2) $`|Q\setminus Q^\circ|\le t_0<s`$. The cores of different ordinary cliques are anticomplete. A vertex of $`Q\setminus Q^\circ`$ is in no core.

The cores are disjoint by the definition of $`M_Q`$, and there is no edge between them by (i). For the last statement, a vertex of $`Q\cap Q'^\circ`$ with $`Q'\neq Q`$ would be in $`Q'^1\cap Q\subseteq M_{Q'}`$, a contradiction.

## 5 The rest and bad cliques

Let $`R`$ be the set of vertices that are not in $`Z`$, not in an exceptional clique and not in a core.

**Lemma 6.** $`\chi(G[R])\le r:=h_a(s-1)`$.

*Proof.* By Lemma 4 it is enough that $`G[R]`$ has no clique with $`s`$ vertices. Such a clique would be contained in a large clique $`Q`$, which is not exceptional by the definition of $`R`$. So it would be contained in $`Q\setminus Q^\circ`$, which has fewer than $`s`$ vertices by (2). ∎

Fix a partition of $`R`$ into independent sets $`I_1,\dots,I_r`$. Let $`T=(a-1)d+4a^2d`$. An ordinary clique $`Q`$ is *bad for* $`I_j`$ if more than $`T`$ vertices of $`Q^\circ`$ have a neighbour in $`I_j\setminus Q`$.

**Lemma 7.** For every $`j`$ at most $`a-1`$ ordinary cliques are bad for $`I_j`$.

*Proof.* Let $`Q_1,\dots,Q_a`$ be bad for $`I=I_j`$. Each $`Q_l`$ contains at most one vertex of $`I`$, and if this vertex is not in $`Q_i`$, it has at most $`d`$ neighbours in $`Q_i`$. So the set $`W_i`$ of all vertices of $`Q_i^\circ`$ with a neighbour in $`I\setminus(Q_1\cup\dots\cup Q_a)`$ has more than $`4a^2d`$ elements. For $`x\in W_i`$ let $`f(x)`$ be such a neighbour. It has at most $`d`$ neighbours in each $`Q_l`$.

Choose in each $`W_i`$ an ordered pair of different vertices, uniformly and independently. For two of the $`2a`$ chosen vertices $`x,y`$, given $`x`$, the vertex $`y`$ is uniformly distributed on a set of at least $`4a^2d`$ vertices of one $`Q_l`$. So $`f(x)`$ is adjacent to $`y`$ with probability at most $`d/(4a^2d)=1/(4a^2)`$. There are $`2a(2a-1)<4a^2`$ ordered pairs $`(x,y)`$. Hence there is a choice $`q_i,p_i\in W_i`$, $`1\le i\le a`$, such that $`f(x)`$ is not adjacent to $`y`$ for all chosen $`x\ne y`$. In particular the $`2a`$ vertices $`f(x)`$ are different. Then $`f(q_i),q_i,p_i,f(p_i)`$ is an induced $`P_4`$ for every $`i`$. These $`P_4`$'s are pairwise anticomplete, because $`I`$ is independent and the cores are anticomplete, and because $`f(x)\in R`$ is in no core. So $`G`$ contains an induced $`aP_4`$, a contradiction. ∎

## 6 The colouring

Call a clique an *X-clique* if it is exceptional, or ordinary and bad for some $`I_j`$. Their number is at most $`e:=e_0+(a-1)r`$. Let $`X`$ be the union of $`Z`$ and all X-cliques, and let $`B=z+ed`$. By Lemma 3:

(3) A vertex outside $`X`$ has at most $`B`$ neighbours in $`X`$.

Define
```math
c(a,n)=\max\Bigl\{z+\tbinom e2d,\;\; t_0+T+B+(2e+1)d+r(B+1)\Bigr\}.
```

| symbol | value | meaning |
|---|---|---|
| $`d`$ | $`n-3`$ | neighbours of an outside vertex in a maximal clique |
| $`L`$ | $`3d+1`$ | number of rounds |
| $`z`$ | $`4(a-1)L`$ | bound for $`\lvert Z\rvert`$ |
| $`s`$ | $`z(d+1)+4d+1`$ | size of a large clique |
| $`e_0`$ | $`\binom z{d+1}`$ | exceptional cliques |
| $`t_0`$ | $`z(d+1)+d`$ | vertices of an ordinary clique outside its core |
| $`r`$ | $`h_a(s-1)`$ | colours for $`G[R]`$ |
| $`T`$ | $`(a-1)d+4a^2d`$ | threshold for bad cliques |
| $`e`$ | $`e_0+(a-1)r`$ | X-cliques |
| $`B`$ | $`z+ed`$ | neighbours in $`X`$ |

For $`a=2,n=4`$: $`L=4`$, $`z=16`$, $`s=37`$, $`e_0=120`$, $`t_0=33`$, $`T=17`$ and $`r=h_2(36)>4^{35}`$. We made no effort to get a small constant.

Let $`k\ge\max\{c(a,n),\omega(G)\}`$. We construct a proper colouring with $`k`$ colours; this proves Theorem 1. Since $`r\ge s-1\ge2`$, we have $`k\ge r(B+1)+B\ge3B`$. We use Hall's theorem in this form:

(4) Let $`Y`$ be a finite set and $`C`$ a set of colours with $`|C|\ge|Y|`$. Suppose that every $`y\in Y`$ has at most $`\beta`$ forbidden colours in $`C`$, that every colour of $`C`$ is forbidden for at most $`\gamma`$ elements of $`Y`$, and that $`|C|\ge\beta+\gamma`$. Then there is an injective choice of colours that are not forbidden.

Indeed, a set $`Y'\subseteq Y`$ with more than $`\gamma`$ elements has all of $`C`$ as the set of its possible colours. A non-empty set $`Y'`$ with at most $`\gamma`$ elements has at least $`|C|-\beta\ge\gamma\ge|Y'|`$ possible colours.

**Step 1: $`X`$.** Let $`S`$ consist of $`Z`$ and all vertices that are in at least two X-cliques. By Lemma 3, $`|S|\le z+\binom e2d\le k`$. Give the vertices of $`S`$ different colours. Then colour the sets $`Y=Q\setminus S`$ for the X-cliques $`Q`$ one after another. These sets are disjoint. Let $`C`$ be the set of colours that do not occur on $`Q\cap S`$. We have $`|C|=k-|Q\cap S|\ge|Q|-|Q\cap S|=|Y|`$, and $`|Q\cap S|\le z+(e-1)d\le B`$. A colour of $`C`$ is forbidden for $`y\in Y`$ if it occurs on a neighbour of $`y`$. The coloured vertices with colours in $`C`$ are outside $`Q`$, and they are in $`Z`$ or in one of the at most $`e-1`$ other X-cliques. So $`y`$ has at most $`\beta=z+(e-1)d\le B`$ forbidden colours. A colour occurs at most once on $`Z`$ and at most once on each other X-clique, that is on at most $`e`$ vertices outside $`Q`$, and each of them has at most $`d`$ neighbours in $`Q`$. So $`\gamma=ed\le B`$. Since $`|C|\ge k-B\ge2B\ge\beta+\gamma`$, (4) applies.

**Step 2: $`R\setminus X`$.** This is the method of [1, proof of Theorem 1.3]. Choose disjoint sets $`A_1,\dots,A_r`$ of $`B+1`$ colours each; this is possible because $`k\ge r(B+1)`$. By (3) every $`u\in I_j\setminus X`$ can get a colour of $`A_j`$ that does not occur on its neighbours in $`X`$. Vertices of different sets $`I_j`$ get different colours, and $`I_j`$ is independent.

**Step 3: the other cores.** The uncoloured vertices are those of the sets $`Y=Q^\circ\setminus X`$, where $`Q`$ is an ordinary clique that is not an X-clique. There is no edge between two of these sets by (2), so we can treat them one after another. By (2) a vertex of $`Q\setminus Q^\circ`$ is in no core, so it is in $`X\cup R`$. The set $`Q\setminus Y`$ is the union of $`Q\setminus Q^\circ`$ and $`Q^\circ\cap X`$. Hence all of it was coloured in Steps 1 and 2, with different colours. Let $`C`$ be the set of the other colours; then $`|C|=k-|Q\setminus Y|\ge|Q|-|Q\setminus Y|=|Y|`$. We have $`|Q\setminus Y|\le|Q\setminus Q^\circ|+|Q^\circ\cap X|\le t_0+ed`$, because $`Q^\circ\cap Z=\emptyset`$ and $`Q`$ has at most $`d`$ common vertices with each X-clique.

- Forbidden colours of $`y\in Y`$: at most $`B`$ from its neighbours in $`X`$, by (3), and at most $`r(B+1)`$ from its neighbours in $`R\setminus X`$. So $`\beta=B+r(B+1)`$.
- Vertices for which $`c\in C`$ is forbidden: $`c`$ occurs on at most $`e+1`$ vertices of $`X`$ (once on $`Z`$ and once on each X-clique). They are not in $`Q`$, so they have together at most $`(e+1)d`$ neighbours in $`Q`$. In $`R\setminus X`$ the colour $`c`$ occurs only on vertices of one set $`I_j`$, and these are not in $`Q`$. Since $`Q`$ is not bad for $`I_j`$, they have together at most $`T`$ neighbours in $`Q^\circ`$. So $`\gamma=(e+1)d+T`$.

Finally
```math
|C|\ge k-t_0-ed\ \ge\ T+B+(e+1)d+r(B+1)=\beta+\gamma ,
```
and (4) applies. ∎

**Where the method stops.** Let the components be $`P_5`$ instead of $`P_4`$. An edge between two cores gives an induced $`P_4`$, but in general no induced $`P_5`$, and the same holds for the paths in Lemmas 5 (ii) and 7. So the cores need not be anticomplete, and the number of bad cliques is not bounded by this argument. The review gives examples for $`n=4`$ in which the statements of Lemmas 5 and 7 fail after this replacement. This concerns only the method; we do not know a counterexample to near optimal colorability. $`P_5`$ and $`P_1+P_5`$ for all $`n\ge4`$, and $`P_6`$ for $`n=4`$, are known positive cases, by other arguments [1].

## 7 Computation and search

`programs/check_ap4.py` is not used in the proof. The bounds in the proof are far too large for a direct test of Theorem 1, so the program tests the single steps in small cases:

- Lemma 4 for $`a=1`$: all labelled graphs with at most 6 vertices.
- Lemma 5 for $`d=1`$ and cliques with 5 vertices: all sets of cross edges that satisfy Lemma 3, for two cliques as in (i), and for three cliques with two given vertices $`v,v'`$ as in (ii).
- Lemma 7: 1000 random systems with $`a\le3`$, $`d\le2`$ and $`|W_i|=4a^2d+1`$.
- Sections 3 and 4 for $`a=2,n=4`$: 24 random $`(2P_4,K_4-e)`$-free graphs with 14 to 16 cliques of 7 vertices; the rounds, statement (1), $`M_Q`$ and (2) are computed. The cliques are smaller than $`s`$, but satisfy $`|Q^1|>4d`$, which is what is used.
- Section 6: 48 random graphs with prescribed $`Z`$, X-cliques, cores and sets $`I_j`$ that satisfy Lemma 3 for these cliques, (2) and the bound $`T`$; the number of colours is $`k=\omega`$, given by the formula for $`c(a,n)`$ with the small prescribed values of the parameters. These graphs need not be $`aP_4`$-free.
- The comparison with the list in Section 1: all linear forests with 1 to 12 vertices and components of at most four vertices. The program tests only whether a forest is an induced subgraph of one in the list.

For most of these tests there is a control in which one assumption is removed; the statement then fails, as it should.

On 2026-12-26 we searched DataCite and arXiv for "near optimal colorable" and its variants, looked at the titles of the papers that OpenAlex and Semantic Scholar list as citing [2] and the earlier paper of Ju and Huang, found no paper that these two services list as citing [1], and searched GitHub for the number of [1] and the same phrases. In these results we found no treatment of the forests outside the list in Section 1, apart from the exceptions mentioned there. The reviewer searched separately, without the citation list of Semantic Scholar, and found none. We have not read [2] and [3]; their results are quoted from [1]. We may have missed an earlier source.

## 8 Formal proof (added in version 2)

The folder `lean/` contains a proof of Theorem 1, with the constant $`c(a,n)`$ of Section 6, and of Corollary 2 in Lean 4 with Mathlib. It uses only the axioms `propext`, `Classical.choice` and `Quot.sound`. Anthropic Claude wrote the file after the proof given here. The writing of the file showed no error in this proof. Lemmas 3, 4, 5 and 7 are separate theorems of the file; Lemma 6 is a step in the proof of Theorem 1.

The formal proof differs from the text mainly in two places.

- *$`P_4`$-free graphs.* The text quotes from [4] that they are perfect. The file does not use this theorem; it proves what is needed, that a $`P_4`$-free graph $`F`$ has a colouring with $`\omega(F)`$ colours. In a greedy colouring one finds a clique with one vertex of each colour. So the formal proof does not depend on [4].
- *Lemma 7.* The text chooses the pairs $`q_i,p_i`$ at random. The file chooses the $`2a`$ vertices one after another. At each step it restricts the sets of candidates to equal size, and after each choice it removes the vertices that are in conflict with the chosen one. The threshold $`T`$ is the same.

The case $`a=1`$ is not treated separately in the formal proof of Theorem 1. [lean/README.md](lean/README.md) has the details and a table of the corresponding statements.

Not formalized are the statements in Section 1 on which cases were known, the remarks on components with five or more vertices, and the computations and the search in Section 7.

**Versions.** Version 1 (2026-12-26): first version. Version 2 (2026-12-26): the Lean proof, this section and the corresponding sentences in the status. These additions to the text were not reviewed.

## References

[1] Y. Zhao, M. Zhuang, *$`(P_1+P_5,K_n-e)`$-free graphs are near optimal colorable*, arXiv:2612.18147v1.

[2] Y. Ju, S. Huang, *Near optimal colourability on $`(H,K_n-e)`$-free graphs*, Discrete Appl. Math. 367 (2025), 1–7. Not read; quoted from [1].

[3] C. U. Angeliya, T. Karthick, S. Huang, *Tight chromatic bounds for $`(P_2+P_4,K_4-e)`$-free graphs*, Discrete Appl. Math. 389 (2026), 308–322. Not read; quoted from [1].

[4] D. Seinsche, *On a property of the class of n-colorable graphs*, J. Combin. Theory Ser. B 16 (1974), 191–193. Not read.
