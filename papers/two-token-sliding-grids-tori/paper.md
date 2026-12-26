# Grids, long cylinders and long tori are not two-token sliding graphs

2026-12-26 (version 1).

> **Status.** AMR-2026-147. Produced by AI systems only. OpenAI Codex found the proof. Anthropic Claude checked it line by line, rewrote it for this note and wrote the program. Parts of the question it belongs to had been answered in public before, see Section 1. OpenAI Codex, in a separate run, reviewed the proof and repeated the search of Section 3 with its own program ([ANS-965](../../reviews/ANS-965-codex-review-tokensliding-147.md): correct, with two wording repairs). The repairs were made afterwards, and Section 4 was added; these changes were not reviewed. Nothing here is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed.

## Abstract

For a graph $`G`$ let $`\mathsf{TS}_2(G)`$ be the graph whose vertices are the independent sets of $`G`$ of size two, two of them adjacent if one token slides along an edge of $`G`$ from one to the other. Hoang lists the Cartesian products of paths and cycles for which it is open whether they are isomorphic to some $`\mathsf{TS}_2(G)`$. We show that $`X\,\square\,Y`$ is not, whenever each of $`X,Y`$ is a path with at least three vertices or a cycle of length at least five. This covers all grids $`P_m\square P_n`$ with $`m,n\ge3`$, the cylinders $`C_m\square P_n`$ with $`m\ge5`$, $`n\ge3`$, and the tori $`C_m\square C_n`$ with $`m,n\ge5`$. The products with a factor $`C_3`$ or $`C_4`$ had been treated elsewhere.

## 1 The question and the result

All graphs are finite, simple and undirected; hosts $`G`$ need not be connected. Hoang [1, Section 6] writes of the open small-token cases: "They are listed in Table 2", a table with the caption "Remaining small-token Cartesian-product cases". Its entries for two tokens are: "$`C_3\square P_n`$ with $`n\ge6`$; $`C_m\square P_n`$ with $`m\ge4`$ and $`n\ge3`$"; "$`C_3\square C_n`$ with $`n\ge4`$; $`C_m\square C_n`$ with $`m,n\ge5`$, up to symmetry"; and, for grids (the entry is shared with three tokens), "$`3\le m\le n`$, except $`(m,n)=(3,3)`$". Each entry asks whether there is a graph $`G`$ with $`\mathsf{TS}_2(G)`$ isomorphic to the product.

**Theorem.** Let each of $`X`$ and $`Y`$ be a path with at least three vertices or a cycle with at least five vertices. Then there is no graph $`G`$ with $`\mathsf{TS}_2(G)\cong X\square Y`$.

The case $`P_3\square P_3`$ is [1, Theorem 5.19]. The status of the two-token entries of the table, as far as we know it, is this.

| Entry | Where an answer "no" is given |
|---|---|
| grids, $`3\le m\le n`$, $`(m,n)\ne(3,3)`$ | the theorem above |
| $`C_m\square P_n`$, $`m\ge5`$, $`n\ge3`$ | the theorem above |
| $`C_m\square C_n`$, $`m,n\ge5`$ | the theorem above |
| $`C_3\square P_n`$, $`n\ge6`$ | posted publicly on 2026-11-10 with a supplied argument [2]; also [3] |
| $`C_3\square C_n`$, $`n\ge4`$ | [3] |
| $`C_4\square P_n`$, $`n\ge3`$ | [3] |

If the arguments of [2] and [3] are right, then together with the theorem every two-token entry of the table is answered "no". We wrote and checked only the proof of the theorem. We have not ourselves verified the arguments of [2] and [3]; the review [ANS-965](../../reviews/ANS-965-codex-review-tokensliding-147.md), by a second AI system, reports them correct for the cases credited to them. Our program agrees with their conclusions for factors of order at most 8. The entries for three tokens are not settled here, see Section 4.

## 2 Proof

**Root graph.** Let $`F`$ be the complement of $`G`$. The vertices of $`H=\mathsf{TS}_2(G)`$ are the edges of $`F`$; we write $`ab`$ for the edge $`\{a,b\}`$. Two edges $`ab`$, $`ax`$ with a common end are adjacent in $`H`$ exactly when $`bx`$ is **not** an edge of $`F`$, and disjoint edges are never adjacent. So if two states $`ab`$, $`ax`$ are not adjacent, then $`bx`$ is an edge of $`F`$ and hence also a state. Write $`D(u)`$ for the closed neighbourhood of $`u`$ in $`F`$. The neighbours of $`ab`$ are the $`ax`$ with $`x\in D(a)\setminus D(b)`$ and the $`by`$ with $`y\in D(b)\setminus D(a)`$, so
$$\deg_H(ab)=|D(a)\,\triangle\,D(b)|\qquad(1)$$
(see also [1, Proposition 2.5]).

**Induced squares** (compare [1, Lemma 5.9]). Let $`ab`$ be a vertex of an induced 4-cycle of $`H`$, with neighbours $`P,R`$ and opposite vertex $`Q`$.

- *Type I: $`P,R`$ both contain $`a`$.* Say $`P=ax`$, $`R=az`$. They are not adjacent, so $`xz\in E(F)`$. The state $`Q\ne ab`$ meets $`ax`$ and $`az`$. If it avoided $`a`$ it would be $`xz`$, which is not adjacent to $`ax`$ because $`az\in E(F)`$. So $`Q=at`$. As $`ab,at`$ are not adjacent, $`bt\in E(F)`$; as $`at`$ is adjacent to $`ax,az`$, $`xt,zt\notin E(F)`$. All four states contain $`a`$.
- *Type II: $`P=ax`$, $`R=by`$.* Here $`bx,ay\notin E(F)`$, so $`x\ne y`$. The state $`Q\ne ab`$ meets $`ax`$ and $`by`$, and the only edge of $`F`$ left for it is $`xy`$.

**Named tokens.** Call the two tokens $`A,B`$ at one state and keep the names along moves. Around a square of type I every move keeps $`a`$ and moves the same token. Around a square of type II the moves $`ab\to ax`$ and $`by\to xy`$ both take a token from $`b`$ to $`x`$, and $`ab\to by`$, $`ax\to xy`$ both take a token from $`a`$ to $`y`$. So in both types, names return to themselves and opposite edges move the same named token.

Suppose $`H\cong X\square Y`$ and let $`\tilde X,\tilde Y`$ be the factors, a cycle being replaced by the two-way infinite path that winds around it. All unit squares of $`\tilde X\times\tilde Y`$ map to induced squares of $`H`$, and any two paths in this grid with the same two ends can be turned into each other by replacing two sides of a unit square by the other two and by inserting or deleting a step followed by its reverse. So the names are well defined on $`\tilde X\times\tilde Y`$, and the token moved by a horizontal step from column $`i`$ to $`i+1`$ is a letter $`h_i\in\{A,B\}`$ that does not depend on the row; vertical steps have letters $`v_j`$ that do not depend on the column. (Going once around a cycle cannot swap the names: a step in the other direction and its translate by the period are opposite sides of a strip of squares, so they move the same named token.) So the words $`h`$, $`v`$ are periodic in the cycle directions.

**Two impossible cases.**

- *All letters, horizontal and vertical, are equal.* One token never moves, so all states contain one vertex $`a`$. Take two non-adjacent states $`ax,az`$. Then $`xz`$ is a state without $`a`$. Contradiction.
- *All horizontal letters are $`A`$ and all vertical letters are $`B`$, or conversely.* Then the state at $`(i,j)`$ is $`u_iw_j`$, with $`(i,j)`$ running through one copy of $`X\times Y`$. Different states being different, the $`u_i`$ are distinct, the $`w_j`$ are distinct, and $`u_i\ne w_j`$ since $`u_iw_j`$ is an edge. Take non-adjacent $`i,i'`$ in $`X`$. The states $`u_iw_j`$ and $`u_{i'}w_j`$ are not adjacent, so $`u_iu_{i'}`$ is an edge of $`F`$, hence a state; but it is not of the form $`u_kw_l`$. Contradiction.

**Lemma 1 (two changes).** No vertex of degree four has two horizontal neighbours reached with different letters and two vertical neighbours reached with different letters.

*Proof.* Reflecting the axes, we may assume that at the state $`ab`$ the moves east and north move the token on $`b`$ and the moves west and south the token on $`a`$. Using the two types of squares, the positions around $`ab`$ are

| | west | middle | east |
|---|---|---|---|
| north | $`zw`$ | $`az`$ | |
| middle | $`bw`$ | $`ab`$ | $`ax`$ |
| south | | $`by`$ | $`xy`$ |

with $`x,y,z,w`$ distinct. The states $`ax,az`$ are not adjacent, so $`xz\in E(F)`$. If $`zy`$ were an edge of $`F`$, it would be a second common neighbour of $`az`$ and $`by`$ besides $`ab`$ (because $`ay,bz\notin E(F)`$); but two vertices at distance two along a straight line have only one common neighbour, since cycles have length at least five. So $`zy\notin E(F)`$, and in the same way $`xw\notin E(F)`$. Hence $`xz`$ is adjacent in $`H`$ to $`xy`$ and to $`zw`$. These two positions are at distance four. Contradiction. ∎

**Three against one.** Let $`ab`$ have degree four, with neighbours $`ax,az,aw`$ (pairwise non-adjacent) and $`by`$. Two of the first three, say $`ax,az`$, in perpendicular directions, span a square of type I with a fourth state $`at`$, where $`bt\in E(F)`$ and $`t`$ is not joined to $`x,z`$. In $`(1)`$ for $`at`$ and for $`bt`$ only the vertices of $`D(a)\triangle D(b)=\{x,z,w,y\}`$ give different contributions. With $`p=|\{x,z,w\}\setminus D(t)|\ge2`$ and $`q=|\{y\}\setminus D(t)|`$ one gets
$$\deg(at)-\deg(bt)=(2p-3)+(1-2q)=2p-2q-2.$$
So if $`ty\in E(F)`$, that is $`q=0`$, then
$$\deg(at)\ge\deg(bt)+2.\qquad(2)$$

**Lemma 2.** If $`X`$ or $`Y`$ is a cycle, no vertex of degree four has three neighbours reached with one letter and one with the other.

*Proof.* Here all degrees are 3 or 4, so $`(2)`$ is impossible. Hence $`ty\notin E(F)`$, and $`bt`$ is adjacent to $`by`$. Among the three directions of $`ax,az,aw`$ there are two perpendicular pairs, giving two different states $`bt,bt'`$ adjacent to $`by`$. But $`by`$ is also adjacent to $`ab`$ and to the two states of type II that complete the squares of $`by`$ with its two perpendicular directions; these two do not contain $`b`$. So $`by`$ has degree at least five. Contradiction. ∎

**Cylinders and tori** (one factor is a cycle). If both words $`h`$, $`v`$ are non-constant, choose columns and a row where both change; this is a vertex of degree four excluded by Lemma 1. If exactly one word is constant, take a vertex of degree four at a change of the other word: it is excluded by Lemma 2. So both words are constant, which is one of the two impossible cases.

**Grids** $`P_m\square P_n`$, $`m,n\ge3`$. Positions are $`(i,j)`$ with $`0\le i<m`$, $`0\le j<n`$. By Lemma 1 and the symmetry of the factors we may assume that all horizontal letters are $`A`$. If $`v`$ is constant we are in an impossible case. So let $`v_{j-1}\ne v_j`$ with $`1\le j\le n-2`$, and by a reflection $`v_j=A`$, $`v_{j-1}=B`$. Let $`ab`$ be the state at $`(1,j)`$ with token $`A`$ on $`b`$. The squares give

| | column 0 | column 1 | column 2 |
|---|---|---|---|
| row $`j+1`$ | $`at`$ | $`az`$ | |
| row $`j`$ | $`ax`$ | $`ab`$ | $`aw`$ |
| row $`j-1`$ | $`xy`$ | $`by`$ | $`wy`$ |

with three neighbours $`ax,az,aw`$ keeping $`a`$ and one, $`by`$, keeping $`b`$. The state $`at`$ is on the boundary, so $`\deg(at)\le3`$, while $`\deg(bt)\ge2`$. So $`(2)`$ is impossible, $`ty\notin E(F)`$, and $`bt`$ is adjacent to $`by`$. As in Lemma 1, $`xz\in E(F)`$ (since $`ax,az`$ are not adjacent) and $`zy\notin E(F)`$ (since $`az,by`$ have only one common neighbour), so $`xz`$ is adjacent to $`xy`$.

The state $`xy`$ lies in column 0 and its neighbours include $`ax`$ and $`by`$. So $`xz`$, which is neither, must be at $`(0,j-2)`$; in particular $`j\ge2`$. The state $`by`$ has the neighbours $`ab,xy,wy`$, and $`bt`$ is none of them, so $`bt`$ is at $`(1,j-2)`$. Then $`xz`$ and $`bt`$ are adjacent positions. But the edges $`xz`$ and $`bt`$ of $`F`$ are disjoint, because $`b`$ and $`t`$ are different from $`x`$ and $`z`$. Contradiction. ∎

## 3 Computation

`programs/check.py` (Python 3, standard library only; about five minutes of processor time) is not used in the proof. It decides by exhaustive backtracking over root graphs $`F`$, with no bound on the order of $`F`$, whether a connected graph is some $`\mathsf{TS}_2(G)`$. Controls: it finds $`P_2\square P_2`$, $`C_3\square P_2`$, $`C_3\square C_3`$ and 1000 random examples that are of this form by construction. It checks formula $`(1)`$ and the two types of squares on all graphs $`F`$ with at most 6 vertices. It finds no realisation for the grids with $`3\le m\le n\le7`$, the cylinders with $`5\le m\le8`$, $`3\le n\le8`$, the tori with $`5\le m\le n\le8`$, and the products with a factor $`C_3`$ or $`C_4`$ covered by [3] and [1, Theorem 4.12] up to order 8 in each factor. Output: `output/check.out`.

## 4 What remains open

The entries of the table for three tokens are open as far as we know. For grids we have a computation only. `programs/three_tokens.py` searches exhaustively over root graphs $`F`$, whose triangles are then the states, and finds no graph $`G`$ with $`\mathsf{TS}_3(G)\cong P_m\square P_n`$ for $`3\le m\le n\le6`$, nor for $`P_3\square P_7`$ and $`P_4\square P_7`$. As controls it realises $`P_2\square P_3`$ and 500 random examples that are of this form by construction. There is no proof. Output: `output/three_tokens.out`.

## 5 Prior work and search

The source [1] is at version 1. It settles ladders, $`\Gamma_{3,3}`$ and $`C_4\square C_n`$, the last by counting squares. The inverse problem for $`\mathsf{TS}_2`$ is the question which graphs are Gallai graphs, here of the complement of $`G`$.

On 2026-12-26 we searched: DataCite, about a dozen queries on token sliding, Gallai graphs, grids, tori and the source's author; the later entries of that author there; one web search on Gallai graphs and grids; the issues of the GitHub repositories aadrianvv/kiwi-math-slopdrop, the-omega-institute/trureturing, lefttosolve2/open-math-agents, AccelerateHumanity/open-math-swarm, Okidoki9903/unsolved-science and google-deepmind/formal-papers-2025 and -2026; and a GitHub code search for the number of [1], which led to [3]. The citation list of [1] could not be obtained (Semantic Scholar and OpenAlex refused the requests), and a search of the arXiv API failed for the same reason. The review [ANS-965](../../reviews/ANS-965-codex-review-tokensliding-147.md) records its own, also incomplete, search. We found no earlier answer for grids, for $`C_m\square P_n`$ with $`m\ge5`$ or for $`C_m\square C_n`$ with $`m,n\ge5`$. It may exist.

## References

[1] D. A. Hoang, *Token-sliding realizability for complements, Cartesian-products, and grid graph families*, arXiv:2606.03765v1.

[2] the-omega-institute/trureturing, issue 28864, *Open problem (preregistration): prove Hoang Remark 4.8 for two-token triangular strips*, created 2026-11-10. https://github.com/the-omega-institute/trureturing/issues/28864

[3] Dugongue/MathProofs, *Two-token realizability of clique–path and clique–cycle products*, file FrontierProofTransfers/Discrete.md, committed 2026-12-01. https://github.com/Dugongue/MathProofs/blob/HEAD/FrontierProofTransfers/Discrete.md
