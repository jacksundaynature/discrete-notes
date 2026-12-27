# Two forces in the two-player zero forcing game

2026-12-27 (version 1)

> **Status.** AMR-2026-271, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The three sufficient conditions and the equality theorem have written proofs. The ten-vertex enumeration is supplementary. A separate session of OpenAI Codex ([ANS-1524](../../reviews/ANS-1524-codex-review-AMR-2026-271.md)), the same kind of system as the author, reviewed an earlier draft. The reviewer found that the six rows sum to 111. The earlier draft counted 112 classes. Another separate OpenAI Codex session checked the corrected count and the complement argument. The full revision was not reviewed again. No human has checked anything. There is no formal proof and no novelty claim.

## 1. Question and results

Annor and Howerton [1, §5.2, Question 2, p. 24] ask

> If $`G`$ is a connected noncomplete graph of order $`n`$ with $`\delta(G)\geqslant 2`$, is $`Z_g(G)\leqslant n-2`$?

**Theorem (proved).** Assume these hypotheses. Write $`p=\lfloor n/2\rfloor`$ and put

```math
H=\{u\in V(G): \deg z>p\text{ for every }z\ne u\text{ with }uz\notin E(G)\}.
```

The answer is yes under any one of the following conditions.

1. $`H`$ contains at least two vertices. For odd order it suffices that some $`u\in H`$ leaves $`G-u`$ noncomplete. In particular the bound holds if $`\delta(G)>p`$.
2. The vertices split into two sets of size at least two with all cross edges present.
3. Some vertex of minimum degree lies on no triangle or four-cycle. This includes graphs of girth at least five.

Under the same graph hypotheses, if each component of the complement is a clique or a complete bipartite graph, then

```math
Z_g(G)=n-2.
```

This gives equality for all complete multipartite graphs under the stated hypotheses and for two cliques of orders at least three meeting in a single vertex with no edges between the two exclusive parts.

**Computed.** The finite check in Section 6 gives the bound for all 111 isomorphism classes obtained by deleting one through six edges from $`K_{10}`$. Our answer to Question 2 is partial.

Annor and Howerton [1] already treat cycles and the bowtie. Theorem 19 of [1] gives equality for complete bipartite graphs with both parts of size at least two. With three or more parts, the other parts also interact with one another, and the available forces on one side of a partition can depend on colours within that side. Theorem 6 of [1] bounds the game parameter below by the ordinary zero forcing number. For the upper bound we must exhibit two forces surviving the players' separate optimisations.

## 2. Rules and retention

We use finite simple undirected graphs and the rules of [1, §§2, 2.1, 5.1]. Alice starts. Players alternately colour one white vertex in their own colour, starting with all vertices white. A vertex (source) of a player's colour with exactly one white neighbour can force that neighbour. Taking any own force target always counts as a force, including a contested one. Other moves are seeds. A source keeps its unique white neighbour until someone colours that neighbour. Thus a seed blocks an opposing force exactly when it takes its target.

For white set $`W`$, mover's targets $`F`$ and opponent's targets $`T`$, put $`S=W\setminus(F\cup T)`$. If $`S`$ is nonempty, the legal moves are to $`F\cup S`$. Otherwise every white vertex is legal. This is the Force Preservation Rule, including its exception for seeds.

At a leaf take the final seed pair in Alice–Bob order. At each earlier node unite the retained pairs of all legal children and keep every pair minimising the mover's own seed count. The minimum total at the root is $`Z_g(G)`$. Each player has a fixed number of turns, so equivalently maximise the mover's own force count at each node and subtract the largest retained total of forces from $`n`$ [1, Proposition 1 and Corollary 2].

**Lemma 1 (retention).** From a position, suppose one player can guarantee a force against all legal replies, and one completion consistent with that strategy has at least two forces in total. Then some retained completion has at least two forces. Here counts start at that position.

**Proof.** At every node reached under the strategy, all retained completions give that player at least one force, including forces already made since the starting position. Induct backwards, using the prescribed child on that player's turn and every child on the other turn.

If the conclusion fails, the only retained force pair in guaranteeing-player-first order is $`(1,0)`$. Follow the specified completion. On the guaranteeing player's turn all retained pairs of the prescribed child have first coordinate at least one, hence exactly one by optimality, and all survive. On the other turn the optimum is zero, so every retained pair of every child survives. Thus the singleton persists to the leaf, a contradiction. The strategy can allow arbitrary legal moves after securing the first force. ∎

For example, in a star with centre $`c`$ and leaves 1 through 5, the moves $`1,2,3,2\to c,4,c\to5`$ are legal. Yet Alice can ensure a force by opening at a leaf and taking the centre on turn three. Only taking the centre can give her a force, since the centre can force only on the last turn, Bob's. If Alice takes it, Bob has no force. Thus the sole retained seed pair is $`(2,3)`$.

**Lemma 2 (reserving two vertices).** If a coloured vertex is adjacent to one white vertex and nonadjacent to another, some legal completion contains a further force. If the distinguishing vertex belongs to the penultimate player, a force can be taken before the final turn.

**Proof.** Reserve that pair and seed other whites while neither side has a force. A force exists by the time the pair alone remains, since the distinguishing source then has exactly one white neighbour. At the first such position, take an own force if possible. Otherwise seed outside the opponent's targets if possible. If all whites are opponent targets, seed any one. In either case an opponent target survives, since there were at least two whites and a source keeps its unique white neighbour until that target is taken. The opponent can force next. With at least three whites at discovery this is still before the last turn. With two whites and the distinguishing vertex owned by the penultimate player, that player can force immediately. ∎

## 3. The final move

Let $`L`$ move last and $`P`$ penultimately. Player $`P`$ has $`p`$ moves. If $`L`$ owns $`u\in H`$, the final white vertex is adjacent to $`u`$ or has more than $`p`$ neighbours, at least one owned by $`L`$. Thus the last move is a force.

We use the following argument whenever $`L`$ can secure a force on the last turn by choosing an opening or a reply. The first two moves are unrestricted seeds because the minimum degree is at least two. For odd order, $`L`$ opens. It suffices to choose a guaranteeing opening and a reply giving $`P`$ a vertex distinguishing two whites. Lemmas 2 and 1 then apply. For even order, $`P`$ opens. Suppose every opening has a guaranteeing reply by $`L`$. Then each opening retains only outcomes giving $`L`$ at least one force by backward induction. If the bound fails, the root optimum for $`P`$ is zero. All retained outcomes of all openings survive. Thus even a single opening with a guaranteeing reply and a distinguishing $`P`$-vertex suffices, by Lemmas 2 and 1 applied after that opening.

**Condition 1.** For odd order take the specified $`u`$ and let $`P`$ seed an endpoint $`v`$ of a missing edge $`vy`$ in $`G-u`$. Vertex $`v`$ has a white neighbour by minimum degree and misses $`y`$. If two choices of $`u`$ in $`H`$ both leave complete graphs upon deletion, the only missing edge joins them. Any other vertex is then universal and works as $`u`$.

For even order at least two choices in $`H`$ ensure an unused reply to every opening. Choose a missing edge $`vy`$ avoiding some $`u\in H`$ by the same deletion argument (if both deletions leave cliques, use a third, universal vertex). Open at $`v`$ and reply at $`u`$. Again $`v`$ distinguishes two whites.

**Condition 2.** For sides of sizes $`2\leq a\leq b`$ with $`b>p`$, every vertex on the smaller side belongs to $`H`$. Otherwise $`a=b=p`$. Reply on the opening side. A last vertex across the partition sees the reply. A last vertex on the opening side leaves room there for at most $`p-2`$ of the $`p-1`$ vertices already owned by $`L`$, so it too sees that colour. When $`p\geq3`$, open at an endpoint of a missing edge and reply on that side away from both endpoints. The other endpoint and any opposite vertex are distinguished by the opener.

For $`p=2`$, open at an endpoint of a missing edge and reply on the opposite side. The opener forces the other opposite vertex and the responder forces the remaining vertex on the opening side. Each player has used just one seed, individually minimum since each first move must be a seed. Both coordinates therefore survive every step of backward induction. ∎

## 4. Equality

Consider the first force from a vertex $`v`$. Every white vertex left afterwards belongs to the neighbourhood $`M`$ of $`v`$ in the complement. In a clique component of the complement, $`M`$ consists of all component vertices except $`v`$ and is independent in $`G`$. In a complete bipartite component, $`M`$ is the part opposite $`v`$ and is a clique in $`G`$, while the part containing $`v`$ misses all of $`M`$. Vertices in other components see all of $`M`$ in $`G`$. Thus every coloured vertex, including each newly coloured member of $`M`$, sees all or none of the remaining whites. A second force therefore requires exactly one white vertex. Every play therefore uses at least $`n-2`$ seeds.

A single complement component of either allowed type would disconnect $`G`$, so there are at least two components. If one has size between two and $`n-2`$, use it and its complement as the two sides of condition 2. Otherwise, since some edge is missing and $`n\geq4`$, the sizes are one and $`n-1`$. A clique of order $`n-1`$ would give a star, contrary to $`\delta(G)\geq 2`$. The other possibility gives two disjoint cliques $`A,B`$ joined to a universal vertex $`c`$, with $`2\leq a=\#A\leq b=\#B`$. For odd order use condition 1 with $`u=c`$.

For even order $`b\geq3`$. After any opening away from $`c`$, player $`L`$ takes $`c`$. After an opening at $`c`$, player $`L`$ takes a vertex in $`A`$ and then one in $`B`$. Indeed, after the third move $`c`$ sees at least two whites and any third-move vertex in $`B`$ sees at least two whites there. A third-move vertex in $`A`$ cannot target $`B`$. Thus the fourth move is legal. The last white lies in one of the two cliques and is adjacent to the representative there, so the last move is a force.

As in Section 3, failure would let every opening's retained outcomes survive. Choose the opening at $`c`$ and the strategy just described, with the third move in $`B`$ (legal since $`c`$ sees at least three whites before it). After four moves both cliques have whites. The third-move vertex of $`P`$ distinguishes whites across them. Lemma 2 supplies a pre-final force and Lemma 1 after the opening gives the contradiction. ∎

For instance, the complement of a complete multipartite graph is a union of cliques. Deleting from $`K_n`$ the edges of a star with $`1\leq r\leq n-3`$ leaves also gives equality, since the missing edges form a complete bipartite component with the other vertices isolated.

## 5. A vertex off short cycles

Assume condition 3. Choose the indicated vertex $`v`$, write $`d=\delta(G)`$, $`D=N(v)`$ and $`R=V(G)\setminus N[v]`$. The set $`D`$ is independent and the sets $`N(x)\cap R`$ for $`x\in D`$ are disjoint, each of size at least $`d-1`$. Indeed any failure of independence or disjointness gives a triangle or a four-cycle through $`v`$. In particular $`n\geq 1+d^2`$.

Alice opens at $`v`$. She takes a force whenever available, otherwise seeding in $`D`$ until her first force. Before this force, a Bob source targeting a white vertex of $`D`$ would have to be in $`R`$ and have at least $`d-1`$ other neighbours in $`R`$, all coloured by Bob. That requires at least $`d`$ Bob moves. So long as at least two whites remain in $`D`$, Alice can keep seeding there in the absence of an own force. At latest on her $`d`$-th turn she leaves at most one white there, since each of her seeds after the opening removes one.

More explicitly, if Bob first reduces the number to one, Alice forces immediately. If Alice first leaves one, Bob has at most $`d-1`$ vertices before replying and cannot force that target. At least

```math
n-(2d-1)\geq (d-1)^2+1\geq 2
```

vertices are still white. If Bob leaves the target, Alice takes it. It remains to treat a blocking seed.

If Bob has no force, he can seed the protected vertex only if every white is an Alice target. Then a second target survives for Alice. This observation handles all replies with at most $`d-2`$ Bob vertices. In fact each Bob vertex sees at most one Alice vertex, by independence in $`D`$ and the absence of four-cycles through $`v`$. It sees at most $`d-3`$ other Bob vertices in this case, leaving at least two white neighbours.

With $`d-1`$ Bob vertices before the reply, Alice has taken $`d-1`$ vertices in $`D`$ besides the opening at $`v`$, so all Bob vertices lie in $`R`$. For $`d=2`$ his only vertex sees at most one Alice vertex and has no force. For $`d\geq4`$ the number of whites exceeds $`2d-1`$, the number of coloured vertices. A white outside both target sets makes a blocking seed illegal.

For $`d=3`$ specify that Alice prefers, when seeding in $`D`$, a vertex whose neighbours in $`R`$ are all white. Her first such choice has this property since Bob has made only one move and the three external neighbourhoods are disjoint. If Bob's second move touches that chosen neighbourhood, at most one of the other two has been touched, so Alice can and does choose an untouched one. Otherwise her first choice still has all its external neighbours white. Thus at least one Alice source has at least two white neighbours. The two players together have at most four targets among at least five whites. Again a blocking seed is illegal. This finishes the guarantee.

For a compatible play, let the players jointly colour $`d-1`$ vertices of $`D`$ in succession after the opening, leaving one white there. Until the last such seed there is no force, since the external neighbourhoods are intact. If Alice placed that last seed, Bob seeds in $`R`$ beside an already coloured member of $`D`$. Here $`d`$ is odd and at least three, so only $`v`$ had a force immediately before this seed. Alice now forces the last member $`y`$ of $`D`$ from $`v`$. Every external group still has a white vertex, since for even $`d`$ none was touched and for odd $`d`$ at most one vertex was removed from a group of size at least two. Vertex $`y`$ distinguishes a white in its own group from one in another. By Lemma 2 there can be a further force. Lemma 1 proves the bound. ∎

## 6. Finite checks (computed)

The program uses the recurrence in Section 2 on ternary colourings, storing future seed pairs. The colouring determines the turn by the number of coloured vertices. Past costs add a fixed pair to every continuation of a history and hence preserve all comparisons and ties. We enumerate graphs obtained from $`K_{10}`$ by deleting one through six edges. All are noncomplete and have minimum degree at least three. They are connected since separating a set of $`k`$ vertices from the rest costs $`k(10-k)\geq9`$ deletions for $`1\leq k\leq9`$.

Starting with ten isolated vertices, the program successively adds one edge to the missing graph, discarding isomorphic copies by exhaustive adjacency-preserving matching within degree classes. Every nonempty missing graph has a predecessor by deleting one edge. Extending an isomorphic copy of that predecessor at the corresponding pair recovers its class.

The five outcome columns count isomorphism classes by their entire retained seed set in Alice–Bob order. We write $`ab`$ for $`(a,b)`$.

| Deleted edges | Classes | {44} | {43,44} | {34} | {43} | {33} |
|---|---|---|---|---|---|---|
| 1 | 1 | 1 | 0 | 0 | 0 | 0 |
| 2 | 2 | 2 | 0 | 0 | 0 | 0 |
| 3 | 5 | 4 | 1 | 0 | 0 | 0 |
| 4 | 11 | 7 | 3 | 1 | 0 | 0 |
| 5 | 26 | 10 | 6 | 6 | 4 | 0 |
| 6 | 66 | 17 | 11 | 16 | 21 | 1 |
| **Total** | **111** | **41** | **21** | **23** | **25** | **1** |

All $`1+2+5+11+26+66=111`$ classes with one through six deleted edges satisfy $`Z_g(G)\leq8`$, since each listed set contains a pair of sum at most eight. Deleting the edges of a four-vertex path gives $`\{(4,3),(4,4)\}`$, while deleting a triangle gives $`\{(4,4)\}`$. With zero deletions each coloured vertex sees every white vertex, so only the last move is a force. The excluded graph $`K_{10}`$ has seed pair $`(5,4)`$ and value nine.

Additional checks through order ten gave $`n-2`$ for the 30 unordered positive tripartitions of orders 4 through 10 and the 12 pairs of cliques of orders at least three sharing just one vertex. Joining two disjoint cliques of orders at least three by a single edge gave $`n-3`$ for all nine unordered size pairs of total at most ten. The Petersen graph gave $`\{(3,2)\}`$.

The proposed inequality fails as expected on complete graphs of orders 4 through 10 and even-order stars in that range, all giving $`n-1`$. Deleting one edge from $`K_5`$ gives $`\{(2,1),(2,2)\}`$ [1, Example 4]. Changing the rule to maximise the opponent's seeds on ties changes the value on $`K_{2,4}`$ from 4 to 5 [1, discussion following Corollary 20].

## 7. Sources and limits

[1] D. Y. B. Annor and B. Howerton, [A Two-Player Zero Forcing Game](https://arxiv.org/abs/2608.04579v1), [rules](https://arxiv.org/html/2608.04579v1#S2), [question](https://arxiv.org/pdf/2608.04579v1#page=24). The authors report a check through order nine (§5.1).

For this revision we used the earlier report and its review by a separate OpenAI Codex session. We did not reread [1] directly, rerun the authors' archive, reproduce the reviewer's separate computations, repeat the earlier literature search or check later citations. The supplied program covers the cases in Section 6. The remaining ten-vertex graphs were not exhaustively checked. The three sufficient conditions and the complement equality theorem give a partial answer to Question 2. The general case remains unresolved here.

## Changes

- 2026-12-27 (version 1). Corrected the draft's count from 112 to 111 in Section 6. The six rows cover one through six deleted edges. Explained the zero-deletion case, added a total row and made the checker verify the class and outcome totals. Clarified the complement argument in Section 4 and the scope of verification.
