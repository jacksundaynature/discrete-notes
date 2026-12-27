# Game zero forcing on joins with at most eight nonuniversal vertices per factor

2026-12-27 (version 1)

> **Status.** AMR-2026-273, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Both theorems use finite computations. The proof reduces the join inequality to tests on individual factors. A separate session of OpenAI Codex ([ANS-1537](../../reviews/ANS-1537-codex-review-AMR-2026-273.md)), the same kind of system as the author, reviewed an earlier draft. The reviewer found a gap in the proof that each factor admits a force. Another separate OpenAI Codex session checked the replacement proof, the continuation and replay arguments, the use of both ownership bits and the direct examples. The full revision was not reviewed again. No human has checked anything. There is no formal proof and no novelty claim.

## Result

**Theorem 1 (computer-assisted).** Let $`G,H`$ be finite simple connected graphs of order at least three. If each has at most eight vertices that are not universal, then

```math
Z_g(G\vee H)\ge Z_g(G)+Z_g(H).
```

Here a universal vertex is adjacent to every other vertex. This includes **all pairs of orders 3 through 9** and permits arbitrarily many universal vertices on either side. Both orders can grow independently. The general question remains open in this report.

The join keeps all internal edges of disjoint copies of the factors and adds every edge across them. Annor and Howerton [1, §5.2, Question 1, p. 24] ask whether the displayed inequality holds for all connected factors of orders at least three. They report checking 3,037 unordered pairs of total order at most ten. Related work on join bounds and twin classes is listed in [2, 3]. After one factor is fully colored, we keep the actual ownership of its force sources. Two maxima over continuations then stabilize once two universal vertices are added to a fixed core. For every core of order two through eight, we compare these maxima with both parities of the initial game. The maxima include positions unreachable from the initial game.

**Theorem 2 (computer-assisted).** Let $`B`$ be the disjoint union $`P_5\sqcup 2K_1`$ of a five-vertex path and two isolated vertices. Put $`J_t=B\vee K_t`$ for integers $`t\ge1`$. Then

```math
Z_g(J_1)=4,\qquad Z_g(J_t)=t+2\quad(t\ge2).
```

Thus $`Z_g(J_1\vee K_h)=h+3=Z_g(J_1)+Z_g(K_h)`$ for every $`h\ge3`$. This is an equality case where the ordinary zero forcing bound misses by one.

## 1. Rules and scores

We use finite simple graphs. Each player owns a color. Initially all vertices are white. Players alternate, starting with Alice, until every vertex is colored. A move colors one white vertex in the mover's color. A colored vertex can force its unique white neighbor if it has exactly one. Coloring a target of such a source of the mover's color counts as a force. Every other move counts as a seed.

Let $`W`$ be the whites and $`F,T`$ the sets of force targets of the mover and opponent respectively. Put $`S=W\setminus(F\cup T)`$. All own forces are legal, including contested ones. The legal targets are $`F\cup S`$ if $`S\ne\varnothing`$, and all of $`W`$ otherwise. Indeed, a seed blocks an existing opponent force exactly when it colors its target. Among the available seeds $`W\setminus F`$, those in $`S`$ preserve every opponent force. Blocking seeds are legal only when every available seed blocks. This is the Force Preservation Rule of [1, §2].

At each position keep pairs of future force counts, mover first. Start with $`\{(0,0)\}`$ at termination. For each legal move with force indicator $`e`$, turn each child pair $`(b,a)`$ into $`(a+e,b)`$. In the union retain **all** pairs maximizing the first coordinate. With $`k`$ white vertices, the mover has $`\lceil k/2\rceil`$ turns left and the opponent $`\lfloor k/2\rfloor`$. Subtracting future forces from these counts gives future seeds. Past costs are fixed, so the recursion minimizes each mover's own seed count and preserves every tie [1, §2.1 and §3, Corollary 2]. The game zero forcing number $`Z_g(X)`$ is the minimum total seeds over retained outcomes from the all-white start. Thus the maximum retained total forces there is

```math
f(X)=|V(X)|-Z_g(X).
```

The question becomes $`f(G\vee H)\le f(G)+f(H)`$. A retained outcome has a realizing play whose every suffix is retained, by tracing the recursion. For a fixed legal play, trace its outcome backward from termination, keeping scores in fixed player order and adding the scores of the fixed prefix. At each step either the pair survives or a retained pair gives the current player strictly more forces. Thus a play attaining both individual upper bounds survives, and any play with a positive total guarantees some retained positive total. In the latter case each replacement has a positive coordinate since scores are nonnegative integers.

**One force always survives.** In a connected graph of order $`n\ge3`$, we have $`f\ge1`$. In a clique the last player has already moved and can force the final vertex. Otherwise choose a nonuniversal vertex $`u`$ of degree $`d\le n-2`$ and a neighbor $`v`$. Seed $`u`$ and all its neighbors except $`v`$ in any order, stopping as soon as either player has a force. Until then every seed is legal. After the prescribed $`d`$ seeds, $`u`$ would have exactly one white neighbor, $`v`$. Hence at the first opportunity at least $`n-d\ge2`$ whites remain.

Take an own force if possible. If only the opponent can force, a seed in $`S`$ preserves that force. When $`S`$ is empty, every white is an opponent target and any seed is legal. A different target remains white and its source still has it as unique white neighbor. Thus a force can be taken on this turn or the next, and the positive-total argument above applies.

## 2. Bounding the continuation in one factor

For a connected factor $`X`$, consider every assignment of its vertices to white, mover and opponent. Add colored universal sources belonging to the mover, the opponent or both. These represent a fully colored other factor. They never take turns and can force only the final white. Define $`R(X)`$ as the maximum retained total of future forces over these positions. Define $`D(X)`$ using only positions containing an **idle** colored vertex of $`X`$, one with no white neighbor in $`X`$. Either owner is allowed. Put

```math
L(X)=\max\{R(X),1+D(X)\}.
```

**Lemma 3.** For the factors of Question 1,

```math
f(G\vee H)\le\max\{L(G),L(H)\}.
```

**Proof.** Trace a retained play attaining $`f(G\vee H)`$. While both factors have whites, every colored vertex sees all whites across the join. An internal target would be a second white neighbor. A cross force colors the last white of its target factor. Let $`Y`$ be the first factor to have no whites, leaving $`X`$. If the exhausting move was a seed there have been no forces, and the retained continuation contributes at most $`R(X)`$. If it was a force its source in $`X`$ is now idle. The total is at most $`1+D(X)`$. The external ownership records exactly the extra sources available from $`Y`$. This argument includes exhaustion when just one white remains in each factor. $`\square`$

It suffices to show $`L(X)\le f(X)+1`$ for each factor, since each partner contributes at least one force. The bound uses optimal continuations and credits an external force only to a player who owns a source.

**Lemma 4.** In ordinary zero forcing, start with a colored set and clear the remaining whites by forces alone, ignoring ownership and turns. Write $`Z(X)`$ for the minimum size of such a starting set and $`c(X)=|V(X)|-Z(X)`$ for the maximum number of ordinary forces. Let $`I(X)`$ be the maximum with an idle vertex among the initially colored vertices. Then

```math
D(X)\le I(X),\qquad R(X)\le I(X)+1,\qquad I(X)+1\le c(X).
```

**Proof.** In a continuation, precolor every future seed target and replay only the forces in order. Each target is distinct from all seeds and earlier force targets. Its source and all other neighbors of that source that were colored at the move are still colored. For a final external force use a neighbor of the last white in $`X`$, available by connectedness. An initially idle vertex stays idle, giving $`D\le I`$.

With at least two forces, the first uses an internal source since external sources can force only on the last turn. That source becomes idle. The same replay from there bounds the remaining forces by $`I`$. With at most one force, $`R\le I+1`$ follows directly from $`I\ge0`$. Finally, in an ordinary starting set attaining $`I`$, uncolor a neighbor of an idle vertex. Such a neighbor exists and was colored. The idle vertex forces it, restoring the starting set and giving $`I+1\le c`$. $`\square`$

Thus $`I(X)\le f(X)`$ suffices. Lemma 4 also yields the ordinary bound $`f(G\vee H)\le\max\{c(G),c(H)\}`$. For $`J_1`$, one isolated core vertex and a path endpoint suffice as ordinary seeds. Force the universal vertex, traverse the path and force the other isolate. A single initial vertex can at best force the universal vertex from an isolate and then stalls. Hence $`c(J_1)=6`$, whereas Theorem 2 gives $`f(J_1)+f(K_h)=5`$ for $`h\ge3`$.

## 3. Reduction for universal vertices

Write $`Y_m=X\vee K_m`$ for a core $`X`$ of order at least two, possibly disconnected. Refer to the added vertices as the clique. Let $`t`$ count its white vertices. The state records the core coloring relative to the mover, $`t`$, and a bit $`e`$ indicating whether the player scheduled to move last already owns a colored clique vertex or an external universal source. Core vertices, even universal ones, are tracked explicitly. Denote the table of retained force pairs over all core colorings and both bits by $`C_t`$. At termination both bits give $`\{(0,0)\}`$.

This single bit suffices. Colored universal sources have no targets until the last turn. On that turn the move always colors the remaining vertex, even if only the opponent could force it. Only a source of the last mover can change the score. After a move swap the two core colors. A clique move also reduces $`t`$ by one and sets the bit if the mover is the eventual last player, equivalently if the current white count is odd. Core moves leave the bit unchanged.

**Lemma 5.** For $`m\ge2`$, $`R(Y_m)`$ is the maximum total in layers zero and one over both bit values. Likewise $`D(Y_m)`$ is the maximum in layer zero over both bits and all colorings with an idle core vertex.

**Proof.** With at least two white clique vertices every colored source sees both, so every move is a seed. From a higher layer trace a retained play until one clique vertex remains white. The retained suffix there accounts for the entire force total. For the idle condition, a colored clique vertex sees every white, and every core vertex sees every white clique vertex. Thus at a nonterminal idle position $`t=0`$ and the idle vertex lies in the core. At termination the fully colored core supplies an idle vertex.

Conversely the maxima allow arbitrary partial colorings. For $`t=0,1`$ with whites left, give all colored clique vertices and the nonempty external set to the last player for bit one or to the other player for bit zero. This realizes both bits for every core coloring and preserves the idle test. Terminal scores are zero. Hence the two maxima are independent of $`m\ge2`$. $`\square`$

**Lemma 6.** If $`C_s=C_{s-2}`$ for some $`s\ge3`$, then $`C_{t+2}=C_t`$ for every $`t\ge s-2`$.

**Proof.** For $`t\ge2`$ there are only seed moves. Each clique choice has the same effect and uses the previous layer with the two core colors exchanged. A core move uses the same layer with one fewer white core vertex. The complete update from the previous layer is deterministic in increasing order of white core size and depends on $`t`$ only through parity. For $`s\ge3`$ the updates at $`s+1`$ and $`s-1`$ both have indices at least two and the same parity. Thus $`C_{s+1}=C_{s-1}`$, and iteration proves the claim. $`\square`$

For the initial position take all core vertices white and bit zero. To bound all $`m\ge2`$, test the two inequalities $`R\le f+1`$ and $`D\le f`$ at each root from 2 through the first successful comparison $`s`$, inclusive. The test includes both eventual parities even if $`s=3`$.

## 4. Finite proof of Theorem 1

**Computed with exact integers.** The columns below record connected factors, failures of $`I\le f`$, arbitrary cores, and the largest first successful $`s`$ from Lemma 6. Each row concerns the indicated order of the factor or the core, respectively.

Order | Connected | Failures | All cores | Latest equality
---|---:|---:|---:|---:
2 | — | — | 2 | 5
3 | 2 | 0 | 4 | 5
4 | 6 | 0 | 11 | 5
5 | 21 | 0 | 34 | 5
6 | 112 | 0 | 156 | 5
7 | 853 | 0 | 1,044 | 5
8 | 11,117 | 3 | 12,346 | 6
9 | 261,080 | 4 | — | —

For every one of the 273,191 connected factors, $`f\ge1`$. For the seven failures the exact continuation test gives the following values. The first column specifies the open neighborhoods in vertex order from zero, with bit $`j`$ for neighbor $`j`$. These maxima agree separately for each nonempty choice of external owners.

Neighborhoods | $`f`$ | $`I`$ | $`R`$ | $`D`$
---|---:|---:|---:|---:
`96 160 192 128 128 131 133 126` | 4 | 5 | 5 | 4
`224 160 192 128 128 131 133 127` | 4 | 5 | 5 | 4
`160 160 192 64 128 131 12 55` | 4 | 5 | 5 | 4
`400 160 192 384 129 2 4 287 137` | 5 | 6 | 6 | 5
`336 416 448 128 257 130 261 302 215` | 5 | 6 | 6 | 5
`176 416 448 320 129 131 268 311 206` | 5 | 6 | 5 | 5
`328 336 416 65 386 132 267 308 215` | 5 | 6 | 6 | 5

For all 13,597 cores the calculation gives $`f(Y_m)\ge1`$, $`R(Y_m)\le f(Y_m)+1`$ and $`D(Y_m)\le f(Y_m)`$ throughout the finite interval above. Lemmas 5 and 6 extend these inequalities to all $`m\ge2`$.

**Conclusion.** A connected graph with at most eight nonuniversal vertices and order at least ten has at least two universal vertices. Delete all universal vertices to obtain the core. With fewer than two vertices left the graph is complete, so one may instead leave two adjacent vertices as core. The other orders from three to nine were checked directly. Lemmas 3 and 4 now give Theorem 1. For orders three through nine this proves the result for $`273191\cdot273192/2=37{,}316{,}797{,}836`$ unordered pairs of isomorphism types with repetition. $`\square`$

### How to check the finite steps

1. Start from one vertex. Through order eight append a vertex with every possible neighborhood. At order nine use connected parents and nonempty neighborhoods. Deleting a leaf of a spanning tree leaves a connected graph, proving coverage. To remove repetitions, order cells by degree and sum of neighbor degrees. Try each vertex in the first cell as next, split the remaining cells into neighbors then nonneighbors, and append its adjacency row to the remaining vertices in that order. Minimize the resulting upper triangle over the branches. Isomorphisms preserve the branching, and equal codes give identical ordered adjacency matrices.
2. For each white subset, mark the empty set clearable. Mark a nonempty set clearable if some colored vertex has a unique white neighbor whose removal gives a clearable set. Maximize the size of a clearable set with an idle vertex outside it to compute $`I`$. For $`f`$ and the exceptional continuations use §1. To compute just the maximum retained total one can store the lexicographically largest retained pair. The child's own score is constant over its ties. Its largest other score therefore gives the best parent score via that child and leaves the parent's other score fixed. Induction proves the compression. For residual games only external ownership on the last turn matters, as in §3.
3. For the clique calculation store **all** ties. At $`t=0`$ use internal targets. At $`t=1`$ a colored core vertex with no white core neighbor targets the clique vertex. At $`t\ge2`$ there are no targets. On the last turn a set bit guarantees a force, and with bit zero one checks the mover's core sources. For $`R`$ take the largest total among retained pairs for either bit at each coloring in layers zero and one, then maximize over colorings and layers. For $`D`$ do the same in layer zero with an idle core vertex. No monotonicity in the bit is assumed. Compare the two tables at distance two on every core coloring and both bits. There are $`2\cdot 3^k`$ entries per layer for core order $`k`$. At most nine forces occur since only the last clique vertex can be forced. This justifies the ten-bit set of opponent counts in the code.

## 5. The equality case

**Finite certificate.** In the example of Theorem 2 the initial retained force sets are

```math
C_1^*=\{(2,2)\},\qquad C_2^*=C_4^*=\{(3,2)\},\qquad
C_3^*=C_5^*=\{(2,2),(2,3)\}.
```

The star denotes the all-white core and bit zero. Across **all** core colorings the numbers of discrepancies for bits zero and one are $`(74,23)`$ at layers 4 versus 2 and $`(0,0)`$ at 5 versus 3. The first comparison shows why equal roots alone do not suffice. The second proves periodicity from layer 3 by Lemma 6. Thus the maximum total is four at $`t=1`$ and five for every $`t\ge2`$. Subtraction from $`7+t`$ proves Theorem 2. For $`h\ge3`$, a clique has no force until the final turn, when the mover owns a source. Hence $`Z_g(K_h)=h-1`$ and $`J_1\vee K_h=J_{h+1}`$ gives the stated equality. $`\square`$

### Two direct checks for other factors

**Odd stars.** For odd $`s\ge3`$ and $`h\ge3`$ the star $`K_{1,s}`$ joined to $`K_h`$ has game number $`s+h-1`$, giving equality. After Alice seeds a leaf, the center is her target and other leaves are safe. Bob must seed another leaf. Alice can now force the center, whatever Bob chose. A leaf can be forced only by the center, on the last turn, which belongs to Bob. Thus Alice can score at most one. After she forces the center any retained continuation preserves her force. Every reply to her opening allows this, so the recursion gives her one. In every retained play she owns the center, leaving Bob with zero forces. Thus $`Z_g(K_{1,s})=s`$.

In the join there are $`h+1`$ universal vertices and $`s`$ independent leaves. Every source sees all white universal vertices, and only a universal vertex can force a leaf. Thus only the last universal vertex and the last leaf can be forced. Seed one leaf on turn one or two of the same parity as $`h+2`$, and seed universal vertices on all other turns through $`h+1`$. Until that sequence ends at least two universal vertices remain white before each move. Force the last universal vertex on turn $`h+2`$, seed leaves down to one, and force it. Each player has at least two turns through turn $`h+1`$ and only one turn goes to a leaf, so both own universal vertices. The force turns have opposite parity, so both get one. If the pair is discarded at some backward step, the improving player gets at least two, still attaining the cap on the total. Such a total survives all earlier steps by the same argument.

**Cycle powers.** Let $`X=C_n^r`$ join vertices at cyclic distances one through $`r`$, where $`r\ge1`$ and $`n\ge2r+2`$. For a connected graph $`H`$ of order $`h\ge3`$ with $`h-\delta(H)\le n-2r`$,

```math
Z_g(X)=2r,\qquad Z_g(X\vee H)=h+2r.
```

The first force requires at least the minimum degree in colored vertices, counting the source and its neighbors other than the target. The minima are $`2r`$ in the cycle power and $`\min\{h+2r,n+\delta(H)\}=h+2r`$ in the join. Seed the other factor first if present. Choose a block of $`2r`$ consecutive cycle vertices. On the next $`2r`$ turns let one player seed its left half and the other its right half, alternating turns. No force is possible before this is done. Each player now owns the first $`r`$ vertices from their end inward. On each turn the mover uses the **$`r`$-th vertex from their end**, counting the endpoint as first. Its $`r`$ neighbors toward the interior are colored and the other direction contains exactly one white neighbor, just outside the block. Extending there preserves both monochromatic end intervals of length $`r`$. Thus each player forces on every possible turn after the degree threshold, attaining simultaneous individual maxima. The values follow by counting the initial seeds. Since $`Z_g(H)\le h`$, they imply the join inequality.

## 6. Reproduction and scope

Run `sh run_checks.sh` in the report directory. The C++17 program generates the graphs, solves the root games, checks the bounds and writes a temporary table for Theorem 2. The Python program computes full sets of future seed-count pairs on individually labeled vertices. It checks each exceptional graph and every residual assignment there, using simultaneous ordinary closure for $`I`$. For the example it adds one precolored universal vertex per represented owner, allowing either, both or neither. All $`5\cdot4\cdot3^7=43{,}740`$ labeled tests agree with the compressed table for layers 1 through 5, and a separate initial game with six clique vertices checks the next prediction.

The four-cycle test distinguishes opposite whites (no force) from adjacent whites (a force for each player when each owns one colored vertex). On the square of the six-cycle with vertices zero through three colored, vertex zero sees both four and five, while vertex one can force five. The endpoint rule would fail here. Three changes to the rules each fail a control. Keeping only the lexicographically largest tied seed pair on $`K_5`$ minus one edge drops $`(2,1)`$ from $`\{(2,1),(2,2)\}`$. Allowing every seed lets a player block the center of the claw despite two safe leaves. Forbidding every blocking seed eliminates the only move on the final turn of $`K_2`$. The programs also check a contested center, the excluded pair of two edges, and the value five for the join of two four-vertex paths [1, Examples 1, 4, 5].

The second implementation checks the seven exceptional rows and the indicated example. The full enumeration uses the C++ program alone. The pair count follows by deduction. We did not solve billions of individual joins or rerun the source authors' archive. The factor test is sufficient. A factor failing it would still require analysis of reachable optimal continuations.

### Sources and limits of verification

1. Dickson Y. B. Annor and Ben Howerton, [*A Two-Player Zero Forcing Game*, v1](https://arxiv.org/pdf/2608.04579v1), §§2–3 and 5.2. See §2.1 for the tie convention, Corollary 2 for force counts and Question 1 for the join inequality.
2. [*Join inequality: factor-local alternating-suffix certificate*](https://github.com/FlareZ123/sniper/commit/4fefb957e102814861608088f1e2b419312c953f).
3. [*Twin-class stabilization and an exact join-game reduction*](https://github.com/FlareZ123/sniper/commit/4c7b5d8bb2e4f2a4eddbeeabf75ba6cbfbe7bdc1).

For this revision we read the rules, scoring convention, examples and join question in [1]. A separate OpenAI Codex session subsequently checked [2], [3] and the [join discussion](https://github.com/FlareZ123/sniper/issues/209). The first-exhaustion argument and compression in [2] give a certificate for both orders from three through eight. Reference [3] gives ownership flags and eventual period two for a homogeneous twin class of size at least four times the core order plus nine. It also reports a different eight-vertex example attaining equality against cliques. Here we compare the complete tied outcomes for the specified cores. We did not repeat the earlier literature search.

## Changes

Version 1, 2026-12-27. Theorem 1 covers connected factors of orders at least three with at most eight nonuniversal vertices each. Theorem 2 gives the stated equality family.

- **§1, positive force count.** On $`C_4`$ with opposite vertices white, both colored vertices see two whites. Reserving a nonadjacent pair can therefore fail. The new proof seeds a nonuniversal vertex and all but one of its neighbors, stopping at the first force opportunity. It handles both the case with a nonblocking seed and the case where every seed blocks. The Python controls include the four-cycle counterexample.
- **§§3–4, continuation maxima.** The earlier loop used only bit one for the maxima. Both bits now enter both maxima explicitly, as required by Lemma 5. The full table comparison also uses both bits.
- **§§1, 2 and 5.** Corrected the citation to Corollary 2 and expanded the arguments for score retention, replay and the direct examples. Removed unverified numerical comparisons with [2, 3].

Question 1 for unrestricted connected factors remains open here.
