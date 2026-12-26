# LinkStones on cactus graphs and on graphs with one cycle

2026-12-26 (version 1)

> **Status.** AMR-2026-200. Written by AI systems. Statements, proofs, program and text are by Anthropic Claude. OpenAI Codex reviewed a draft ([ANS-1039](../../reviews/ANS-1039-codex-review-linkstones-200.md)): the main results correct, one repairable gap for the graph with one vertex, one wrong description of a computation. The changes made after the review (Section 8) were not reviewed again. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 7).
>
> **What rests on what.** All statements are proved by hand, including those that we also attribute to the source. The program compares them with brute force on small graphs; no proof depends on it.

## Abstract

LinkStones is a game of Oginuma and Shinoda. On a connected graph the first player occupies a vertex; then the players in turn occupy one or more free vertices that have occupied neighbours. Who occupies the last vertex wins. The authors show that on a tree the second player wins exactly if the tree has a perfect matching, and name other classes of graphs as a direction for further research. We show that the game can be analysed block by block: seen from a block, the rest of the graph matters only through a set of "poisoned" vertices, which nobody can afford to take. This gives simple rules for graphs whose blocks are edges, cycles and complete graphs, among them all cactus graphs, and a polynomial algorithm that finds all winning openings. For connected graphs with exactly one cycle we describe the graphs on which the second player wins by perfect matchings and the pattern around the cycle.

## 1. The game and the question

Graphs are finite, simple and connected. A position is the set $`S`$ of occupied vertices. The *opening* is a single vertex, chosen freely by the first player. After that the player to move chooses a non-empty set $`X`$ of free vertices, each with a neighbour in $`S`$, and occupies them. The player who occupies the last vertex wins. So a player who has no move has lost. A position is N if the player to move wins, and P otherwise.

[OS, Section 6] write: "Many problems concerning LinkStones remain open." and "For games on graphs, determining the winner on higher-dimensional hypercubes and extending the characterization obtained for trees to other classes of graphs are natural directions for further research." We treat the second direction. We say nothing about hypercubes or about rectangular boards.

**Sums.** If the free vertices form several components, a move is a choice of a non-empty set of components and a move in each of them (*selective sum*). The following is well known and is [OS, Theorem 4].

**Lemma 1.** A selective sum is P if and only if all its components are P. (The empty sum is P.)

*Proof.* Induction on the number of free vertices. If some components are N, move in exactly these, each to a P-position. If all are P, every move changes some component into an N-position. ∎

## 2. Blocks and poison

A *block* is a maximal connected subgraph with at least two vertices and without a cut vertex of its own. So the blocks are the bridges (two vertices) and the maximal 2-connected subgraphs. The graph with one vertex has no blocks; its only opening wins, in agreement with Theorem 2, where the sum is then empty. Two blocks have at most one common vertex. For a vertex $`v`$ the components of $`G-v`$ correspond to the blocks that contain $`v`$. For a block $`B\ni v`$ let $`(v,B)`$ be the position after the opening $`v`$, restricted to the component of $`G-v`$ that contains $`B-v`$.

**Theorem 2.** The opening $`v`$ wins if and only if $`(v,B)`$ is P for every block $`B\ni v`$.

*Proof.* The position after the opening is the selective sum of these positions; use Lemma 1. ∎

Let $`y\in B`$. We call $`y`$ *poisoned for $`B`$&#8203;* if there is a block $`B'\ne B`$ with $`y\in B'`$ such that $`(y,B')`$ is N.

**The block game.** Let $`B`$ be a block, $`v\in B`$, and $`T\subseteq B\setminus\lbrace v\rbrace`$ a set of poisoned vertices. The game is played as LinkStones on $`B`$ after the opening $`v`$, except that a player who takes a vertex of $`T`$ (alone or with others) loses at once.

**Lemma 3 (poison).** Let $`B`$ be a block of any connected graph and $`v\in B`$. Then $`(v,B)`$ is P if and only if the block game on $`B`$ with opening $`v`$, in which $`T`$ is the set of vertices of $`B\setminus\lbrace v\rbrace`$ that are poisoned for $`B`$, is lost for the player to move.

*Proof.* For $`y\in B\setminus\lbrace v\rbrace`$ let $`H_y`$ be the set of vertices outside $`B`$ that $`y`$ separates from $`B`$. For $`v\in S\subseteq B`$ let $`\Pi(S)`$ be the position in which, within the part belonging to $`(v,B)`$, the free vertices are $`B\setminus S`$ and all vertices of $`H_y`$ for $`y\in B\setminus S`$, and the occupied vertices relevant for them are $`S`$. Then $`(v,B)=\Pi(\lbrace v\rbrace)`$. In $`\Pi(S)`$ no vertex of any $`H_y`$ has an occupied neighbour, so a move is a set $`X\subseteq B\setminus S`$ of vertices with neighbours in $`S`$, exactly as in the block game. After it the position is the selective sum of $`\Pi(S\cup X)`$ and of the positions $`(y,B')`$ for all $`y\in X`$ and all blocks $`B'\ne B`$ with $`y\in B'`$. (The position $`\Pi(S\cup X)`$ may itself be a sum of several components.)

We show by induction on $`|B\setminus S|`$ that $`\Pi(S)`$ is P if and only if the block game at $`S`$ is lost for the player to move. For $`S=B`$ there is no move in either game. Let $`S\ne B`$. If $`X`$ contains a poisoned vertex, one of the positions $`(y,B')`$ is N, so the sum is N by Lemma 1, and the move $`X`$ loses in both games. If not, all these $`(y,B')`$ are P, so by Lemma 1 the sum is P if and only if $`\Pi(S\cup X)`$ is P, and by induction this is the case if and only if the block game at $`S\cup X`$ is lost for the player to move there. So the same moves win in both games. ∎

The definition of poison is recursive, but not circular: $`(v,B)`$ depends on pairs $`(y,B')`$ whose part of the graph is strictly smaller.

## 3. Edges, cycles and complete graphs

Consider a path $`y_1\dots y_m`$, $`m\ge0`$, of free vertices, some of them poisoned, whose first and last vertex have occupied neighbours and whose other vertices have none. A move takes $`y_1`$, or $`y_m`$, or both.

**Lemma 4 (paths).** If no vertex is poisoned, the player to move loses if and only if $`3`$ divides $`m`$. Otherwise let $`a`$ be the number of vertices before the first poisoned vertex and $`b`$ the number after the last one. The player to move loses if and only if $`a`$ and $`b`$ are both even.

*Proof.* Without poison, a move shortens the path by one or two vertices if $`m\ge2`$ and by one if $`m=1`$, and leaves a path of the same kind. So the player to move loses exactly for $`m\equiv0\pmod3`$: from other $`m`$ she can reach a multiple of 3, and from a multiple of 3 she cannot.

With poison, a move that does not lose at once takes $`y_1`$, which is possible if $`a\gt0`$, or $`y_m`$, possible if $`b\gt0`$, or both. It lowers $`a`$ or $`b`$ or both by one, and the poisoned vertices stay. We use induction on $`a+b`$. If $`a`$ or $`b`$ is odd, the player to move takes the end vertex on each side whose number is odd. Then both numbers are even, and the opponent loses. If both are even, every move that does not lose at once makes at least one number odd, and then the opponent wins; if $`a=b=0`$, every move loses at once. ∎

**Theorem 5.** Let $`v`$ be a vertex of a block $`B`$, and let poisoned mean poisoned for $`B`$.

(a) If $`B`$ is a bridge $`vy`$, then $`(v,B)`$ is P if and only if $`y`$ is poisoned.

(b) If $`B`$ is a cycle, then $`(v,B)`$ is P if and only if the path $`B-v`$ is lost for the player to move by Lemma 4.

(c) If $`B`$ is a complete graph, then $`(v,B)`$ is P if and only if all other vertices of $`B`$ are poisoned.

So for a connected graph all of whose blocks are edges, cycles or complete graphs, in particular for every cactus graph, all winning openings can be found in polynomial time.

*Proof.* We use Lemma 3. (a) is a special case of (c). (b) After $`v`$ is taken, $`B-v`$ is a path as in Lemma 4, and every move leaves such a path. (c) All other vertices are available at once. If some are not poisoned, the player to move takes all of these; then the opponent has no move, or only moves that lose at once. If all are poisoned, every move loses at once.

For the last sentence, compute $`(v,B)`$ for all pairs with $`v\in B`$, beginning with the smallest parts of the graph. There are at most $`2(n-1)`$ pairs, since the numbers $`|B|-1`$ add up to $`n-1`$. Each pair needs the poisoned vertices of $`B`$ and one of the rules. Then use Theorem 2. ∎

By Lemma 3 the same holds for every class of graphs in which the block game can be solved in polynomial time.

## 4. Trees

**Corollary 6** ([OS, Theorem 12])**.** On a tree the second player wins if and only if the tree has a perfect matching.

*Proof.* For an edge $`vy`$ write $`v\to y`$ if $`(v,\lbrace v,y\rbrace)`$ is N. By Theorem 5(a) and the definition of poison,

$$v\to y\quad\Longleftrightarrow\quad y\not\to z\ \text{ for all neighbours } z\ne v \text{ of } y. \qquad (1)$$

By Theorem 2 the second player wins if and only if for every vertex $`v`$ there is a $`y`$ with $`v\to y`$.

Let $`M`$ be a perfect matching. We show for all edges $`vy`$ that $`v\to y`$ if and only if $`vy\in M`$, by induction on the size of the component of $`y`$ in $`T-v`$. If $`vy\in M`$, then $`yz\notin M`$ for all $`z\ne v`$, so $`y\not\to z`$ by induction, and $`v\to y`$. If $`vy\notin M`$, then $`y`$ is matched to some $`z\ne v`$, so $`y\to z`$ by induction, and $`v\not\to y`$. So every $`v`$ has a $`y`$ with $`v\to y`$, and the second player wins.

Conversely, let every vertex $`v`$ have such a $`y`$.

(2) *It is unique.* Let $`v\to u_1`$ and $`v\to u_2`$ with $`u_1\ne u_2`$. By (1), $`u_1\not\to z`$ for all $`z\ne v`$, and $`u_1\not\to v`$ because $`v\to u_2`$. So $`u_1`$ has no arrow, a contradiction.

Write $`v\to m(v)`$. If $`u=m(v)`$, then $`u\not\to z`$ for all $`z\ne v`$ by (1), so $`m(u)=v`$. So the edges $`v\,m(v)`$ form a perfect matching. ∎

## 5. Graphs with one cycle

Let $`G`$ be connected with exactly one cycle $`C`$, of length $`L\ge3`$. For $`v\in C`$ let $`T_v`$ be the tree that contains $`v`$ when the edges of $`C`$ are deleted.

**Theorem 7.** The second player wins on $`G`$ if and only if the following two conditions hold.

(A) For each $`v\in C`$, one of $`T_v`$ and $`T_v-v`$ has a perfect matching. (The empty graph has one.) They cannot both have one, because the numbers of their vertices differ by one. We give $`v`$ the letter 1 if it is $`T_v`$, and 0 if it is $`T_v-v`$.

(B) Let $`k`$ be the number of letters 1 around $`C`$.

- If $`k=0`$, then $`L\not\equiv1\pmod3`$.
- If $`k=1`$, then $`L\equiv1\pmod6`$.
- If $`k\ge2`$, then between any two consecutive letters 1 there is an even number of letters 0.

For $`k\ge2`$ the condition says, together with (A), that $`G`$ has a perfect matching in which every $`v`$ with letter 1 is matched inside $`T_v`$. For $`k\le1`$ perfect matchings of $`G`$ do not decide: on the triangle ($`k=0`$, $`L=3`$) the second player wins although there is no perfect matching, and on the cycle with four vertices the first player wins although there is one.

*Proof.* Let $`T'_v=T_v`$ if $`(v,C)`$ is P. If $`(v,C)`$ is N, let $`T'_v`$ be $`T_v`$ with a new leaf $`\ell`$ attached to $`v`$. In $`T'_v`$ the position $`(v,\lbrace v,\ell\rbrace)`$ is N, since $`\ell`$ is in no other block. So the blocks at $`v`$ have the same outcomes in $`G`$ and $`T'_v`$ if $`C`$ corresponds to the edge $`v\ell`$ or, if $`(v,C)`$ is P, is left out. A block with outcome P changes neither poison nor the condition in Theorem 2. So, by the recursion, $`(u,\lbrace u,y\rbrace)`$ has the same outcome in $`G`$ and in $`T'_v`$ for every edge $`uy`$ of $`T_v`$, and an opening $`u\in T_v`$ wins in $`G`$ if and only if it wins in $`T'_v`$.

*Claim.* No opening in $`T_v`$ wins in $`G`$ if and only if $`T'_v`$ has a perfect matching. If $`T'_v`$ has one, no opening wins in $`T'_v`$ by Corollary 6. Conversely, let no opening in $`T_v`$ win. If $`T'_v=T_v`$, use Corollary 6. Otherwise we have $`v\to\ell`$. If also $`v\to u`$ for a $`u\ne\ell`$, then, as in (2), $`u`$ has no arrow, and the opening $`u`$ wins, a contradiction. So $`v\not\to u`$ for all $`u\ne\ell`$, and $`\ell\to v`$ by (1). So the opening $`\ell`$ does not win either, and Corollary 6 applies.

The tree $`T_v`$ with the leaf $`\ell`$ has a perfect matching if and only if $`T_v-v`$ has one. So the second player wins on $`G`$ if and only if for every $`v\in C`$

- (i) $`(v,C)`$ is P and $`T_v`$ has a perfect matching, or
- (ii) $`(v,C)`$ is N and $`T_v-v`$ has a perfect matching.

So (A) is necessary. Let (A) hold. We show that $`v`$ is poisoned for $`C`$ if and only if its letter is 1. This depends only on $`T_v`$: $`v`$ is poisoned if and only if $`v\to u`$ in $`T_v`$ for some $`u`$. If $`T_v`$ has a perfect matching, there is such a $`u`$ by the proof of Corollary 6. If $`T_v-v`$ has one, then $`T_v`$ with the leaf $`\ell`$ has one that contains $`v\ell`$, and by the same proof $`v\not\to u`$ for all $`u\ne\ell`$; the outcomes $`(v,\lbrace v,u\rbrace)`$ with $`u\ne\ell`$ do not depend on $`\ell`$.

It remains to see when $`(v,C)`$ is P for all letters 1 and N for all letters 0. By Theorem 5(b) this is decided by the letters on the path $`C-v`$ with $`L-1`$ vertices.

- *$`k=0`$.* All paths have $`L-1`$ letters 0 and must be N: $`3\nmid L-1`$.
- *$`k=1`$.* For the letter 1 the path has only letters 0 and must be P: $`3\mid L-1`$. For a letter 0 the path has one letter 1, with $`a`$ letters before and $`b`$ after it, $`a+b=L-2`$, and must be N: $`a`$ or $`b`$ is odd. All $`a`$ from 0 to $`L-2`$ occur. If $`L`$ is odd, $`a+b`$ is odd and this is always true. If $`L`$ is even, it fails for $`a=0`$. So $`L`$ must be odd, and with $`3\mid L-1`$ this is $`L\equiv1\pmod6`$.
- *$`k\ge2`$.* For a letter 1 at $`v`$, the numbers $`a`$ and $`b`$ are the lengths of the two runs of letters 0 next to $`v`$, and both must be even. For all letters 1 together this is the condition in (B). It is also sufficient for the letters 0: such a $`v`$ lies in a run of even length $`r\ge2`$, and on the path $`C-v`$ we have $`a+b=r-1`$, which is odd, so $`(v,C)`$ is N.

Finally the remark for $`k\ge2`$: given (A), if every $`v`$ with letter 1 is matched inside $`T_v`$, a vertex $`v`$ with letter 0 cannot be matched inside $`T_v`$, since $`T_v`$ has an odd number of vertices. So it is matched along $`C`$, and this is possible if and only if all runs of letters 0 are even. ∎

**Examples.** For $`k=0`$ and $`T_v=\lbrace v\rbrace`$ this is the result of [OS, Theorem 2(i)] for circular boards with one row, for $`L\ge3`$. A cycle with exactly one leaf attached is won by the second player exactly for $`L=7,13,19,\dots`$. If every vertex of the cycle has a leaf, the second player wins for every $`L`$.

## 6. Computation

This section is only a test. `programs/check_linkstones.py` compares the rules with brute force, which uses only the rules of the game. The output is in `output/check_linkstones.txt`; `sh run_checks.sh` runs the program again and compares.

- *Lemma 3 with Theorem 2, any blocks*, where the block game is solved by search: the sets of winning openings agree for all 27,476 connected labelled graphs with at most 6 vertices.
- *Theorem 5:* the sets of winning openings agree for 4,000 random cactus graphs with at most 13 vertices, of which 1,031 have two or more cycles, and for 3,000 random graphs with blocks that are edges, cycles and complete graphs. In a further 1,500 random graphs we allowed chords. In 281 of them at least one block required the general search. All sets of winning openings agreed with brute force.
- *Corollary 6:* 3,000 random trees with at most 14 vertices.
- *Theorem 7:* 12,000 random graphs with one cycle and at most 14 vertices; the second player wins on 3,685 of them. Also all cycles of length 3 to 9 with a leaf at any set of vertices, compared with brute force up to 14 vertices and with Theorem 5 beyond.
- *Control:* if the number 3 in Lemma 4 is replaced by 2, the sets differ for 149 of 500 random cactus graphs.

## 7. Earlier work

The game, Lemma 1 for this use, the tree theorem and the result for cycles are from [OS]. Our proof of the tree theorem uses the same recursion as theirs. [OS] is a revised English version of a paper in Japanese in the Proceedings of the 30th Game Programming Workshop (2025), and it cites a master's thesis of Oginuma in Japanese (Nara Women's University, January 2025). We have not seen these two texts, and they may contain more on graphs. On 2026-12-26 we searched DataCite for LinkStones, where only [OS] was found; the web (one search); and GitHub for "LinkStones", "Oginuma", "cactus LinkStones" and, in three forms, the arXiv number of [OS], with no hits. We found nothing on other classes of graphs. We read titles and short descriptions only.

## 8. Changes after the review

The review [ANS-1039](../../reviews/ANS-1039-codex-review-linkstones-200.md) is about a draft. Afterwards we changed: the definition of a block, which now has at least two vertices (the draft left the graph with one vertex unclear); the description of the 1,500 graphs with chords in Section 6, which had said that the search was used for all of them; the program, which now counts the graphs for which the search was used; Section 7; a line on `run_checks.sh`; and the status lines. These changes were not reviewed again.

## References

- [OS] H. Oginuma, M. Shinoda, A new combinatorial game, LinkStones: definition and properties, arXiv:2612.31793v1 (2026).
