# The smallest connected graph that two 1-visibility cops cannot clean has 14 vertices

2026-12-26 (version 1).

> **Status.** AMR-2026-179. Written by an AI system (Anthropic Claude), including the proofs and the programs. A computer-assisted result: it rests on exhaustive searches described in Section 4. A second AI system (OpenAI Codex) reviewed the first draft, which covered at most 12 vertices ([ANS-1016](../../reviews/ANS-1016-codex-review-cops1vis-179.md)), and then the draft that added 13 vertices ([ANS-1043](../../reviews/ANS-1043-codex-review-cops1vis-179v2.md)). Both verdicts: correct, computer-assisted. ANS-1043 did not repeat the large searches on 13 vertices for maximum degree at most 4, 5 and 6; it checked their logs and the code. It found one gap, in the instructions for repeating the runs (`README.md`). The corrections made after that review have not been reviewed again. Not peer reviewed; no human has verified the proofs or the programs. Not formalized. We claim no novelty: Section 6 says where we looked for earlier work.

## Abstract

Bašić, Davies, Džuklevski, Gvozdić and Mogge [1] ask for a smallest graph that two 1-visibility cops cannot clean (Open problem 20), note that it has between 11 and 14 vertices, and conjecture that two such cops can always clean at least 10 vertices, or else the whole graph (Conjecture 18). We show by computer, with short lemmas, that two 1-visibility cops clean every connected graph on at most 13 vertices. Since they cannot clean the Heawood graph [1], a smallest connected graph that they cannot clean has exactly 14 vertices. Conjecture 18 holds for connected graphs on at most 13 vertices; it remains open for larger ones.

## 1 The question

We follow Definition 9 of [1] with two cops and visibility 1. Let $`G`$ be a graph, $`N[v]`$ the closed neighbourhood of $`v`$, and $`N[C]`$ the union of the closed neighbourhoods of the vertices where the cops stand. The cops are placed at $`C_0`$, and every vertex outside $`N[C_0]`$ is filled with gas. In each round every cop stays or moves to a neighbour, which cleans the closed neighbourhoods of the new positions; then every vertex outside them that is adjacent to a gaseous vertex becomes gaseous. Write $`F_t`$ for the set of gaseous vertices just after the cops' move $`t`$. Then

```math
F_0=V\setminus N[C_0],\qquad F_{t+1}=\bigl(N[F_t]\setminus N[C_t]\bigr)\setminus N[C_{t+1}].
```

The cops *clean* $`G`$ if $`F_T=\emptyset`$ for some sequence of moves and some $`T`$; they clean at least $`r`$ vertices if $`|V\setminus F_T|\ge r`$ for some $`T`$. The source states:

> **Conjecture 18.** If $`G`$ is a connected graph, then two 1-visibility cops can clean at least 10 vertices, if not the whole graph.

> **Open problem 20.** What is a smallest graph that two 1-visibility cops cannot clean? More generally, what about for $`k`$ $`l`$-visibility cops?

It proves that two cops clean at least 8 vertices or everything (Theorem 17), reports a computer verification that they clean every connected graph on at most 10 vertices, and shows that they cannot clean the Heawood graph, which has 14 vertices. "Smallest" is read here as the fewest vertices, among connected graphs, as in the sentence before the problem in [1]. Connectedness matters: two disjoint 5-cycles cannot be cleaned, since one cop does not clean a 5-cycle and no cop can change components.

## 2 Result

**Theorem** (computer-assisted). Two 1-visibility cops clean every connected graph on $`n\le13`$ vertices.

**Corollary.** The smallest number of vertices of a connected graph that two 1-visibility cops cannot clean is 14, attained by the Heawood graph (that two such cops cannot clean it is Theorem 19 of [1]; `controls.cpp` confirms it). This answers Open problem 20 for two cops and visibility 1. Conjecture 18 is true for connected graphs on at most 13 vertices.

We do not claim that the Heawood graph is the only such graph on 14 vertices, and say nothing about other numbers of cops or other visibility.

## 3 Lemmas

**Lemma 0.** If $`F\subseteq F'`$, then after the same move of the cops the new gas sets are still contained in one another. This is clear from the formula for $`F_{t+1}`$.

**Lemma 1** (one cop stays). Let $`G`$ be connected, $`u`$ a vertex and $`W=V\setminus N[u]`$. If every component $`K`$ of $`G[W]`$ can be cleaned by one cop playing on the graph $`K`$, then two cops clean $`G`$.

*Proof.* Cop A stands on $`u`$ and never moves. Then no vertex of $`N[u]`$ is ever gaseous, so $`F_t\subseteq W`$, and gas cannot pass from one component of $`G[W]`$ to another. Take a component $`K`$ and a sequence of positions with which one cop cleans $`K`$. Cop B walks in $`G`$ to its first position $`p`$. On arrival the gas in $`K`$ lies in $`K\setminus N_G[p]`$, which is contained in $`K\setminus N_K[p]`$, the initial gas of the game on $`K`$. Now B follows the sequence. Its moves are moves of $`G`$, B sees in $`G`$ at least what a cop sees in $`K`$, and by Lemma 0 the gas in $`K`$ stays inside the gas of the game on $`K`$, so it vanishes. It does not come back, since gas enters $`K`$ only from $`K`$. Repeat for the other components. ∎

**Lemma 2** (edges inside $`N(u)`$). Let $`G_0`$ be a graph, $`u`$ a vertex, $`N=N(u)`$, $`W=V\setminus N[u]`$, and let $`G`$ be obtained from $`G_0`$ by adding edges with both ends in $`N`$. Suppose that on $`G_0`$ there are positions $`C_0,\dots,C_T`$ with $`F_t\subseteq W`$ for all $`t`$ and $`F_T=\emptyset`$. Then the same positions clean $`G`$.

*Proof.* All moves are legal in $`G`$. Let $`\hat F_t`$ be the gas sets in $`G`$; we show $`\hat F_t\subseteq F_t`$ by induction. First, $`N_{G_0}[C_0]\subseteq N_G[C_0]`$. Let $`v\in\hat F_{t+1}`$. Then $`v`$ is equal or adjacent in $`G`$ to some $`w\in\hat F_t`$, and $`v`$ lies neither in $`N_G[C_t]`$ nor in $`N_G[C_{t+1}]`$. By induction $`w\in F_t\subseteq W`$. No added edge has an end in $`W`$, so $`v\in N_{G_0}[w]`$. The closed neighbourhoods of $`C_t`$, $`C_{t+1}`$ in $`G_0`$ are contained in those in $`G`$. Hence $`v\in F_{t+1}`$. ∎

The same argument does not allow adding edges between $`N`$ and $`W`$. For one special kind of run it is allowed:

**Lemma 3** (one cop stays). Let $`G`$ be obtained from $`G_0`$ by adding edges between $`N=N(u)`$ and $`W`$. If on $`G_0`$ cop A stays on $`u`$ and the moves of cop B clean the graph, the same moves clean $`G`$.

*Proof.* With A on $`u`$, no vertex of $`N[u]`$ is gaseous in either graph, so gas spreads only along edges inside $`W`$, which are the same in both. The moves stay legal in $`G`$ and B sees at least as much. By induction the gas sets in $`G`$ are contained in those in $`G_0`$. ∎

## 4 Proof of the theorem

Let $`n\le13`$, $`\Delta`$ the maximum degree, $`u`$ a vertex of degree $`\Delta`$, and $`m=n-1-\Delta=|W|`$.

1. **$`\Delta\le4`$.** `gen.cpp` generates all connected graphs with maximum degree at most 4 up to isomorphism, adding one vertex at a time (every connected graph has a vertex whose removal leaves it connected, so none is missed). The numbers found for $`n=7,\dots,12`$ are 353, 1929, 12207, 89402, 739335, 6800637, as in OEIS A121941. Every graph with $`9\le n\le12`$ is searched, and all are cleaned (graphs with at most 8 vertices are cleaned by Theorem 17 of [1]).
2. **$`m\le4`$.** Every connected graph on at most 4 vertices is cleaned by one cop (`one.cpp`), so Lemma 1 applies. This covers $`\Delta\ge5`$ for $`n\le10`$, $`\Delta\ge6`$ for $`n=11`$ and $`\Delta\ge7`$ for $`n=12`$.
3. **The remaining cases** $`(n,\Delta)=(11,5),(12,5),(12,6)`$. Put $`H=G[W]`$. If every component of $`H`$ is cleaned by one cop, Lemma 1 applies. Otherwise, $`G`$ arises by adding edges inside $`N(u)`$ to a graph $`G_0`$ made of the edges from $`u`$ to $`N(u)`$, the graph $`H`$, and for each of the $`\Delta`$ neighbours $`a_i`$ of $`u`$ a set of neighbours of $`a_i`$ in $`W`$. The numbering of the $`a_i`$ is free, so these sets form a multiset, taken up to the automorphisms of $`H`$; $`G`$ is connected exactly if every component of $`H`$ meets one of them. `lemma.cpp` looks on each such $`G_0`$ for a run with $`F_t\subseteq W`$: first with one cop staying on $`u`$, and if that fails, with both cops free. By Lemma 2 such a run cleans every $`G`$ above $`G_0`$. A run was found in every case:

| $`n`$ | $`\Delta`$ | graphs $`H`$ | graphs $`G_0`$ | one cop staying on $`u`$ fails | no run with $`F_t\subseteq W`$ |
|---|---|---|---|---|---|
| 11 | 5 | 1 | 39,131 | 5,607 | 0 |
| 12 | 5 | 6 | 17,842,672 | 1,663,084 | 0 |
| 12 | 6 | 1 | 236,909 | 23,739 | 0 |

**13 vertices.**

- $`\Delta\ge8`$: $`m\le4`$, Lemma 1.
- $`\Delta\le4`$: `genaug.cpp` uses canonical augmentation. Among the vertices of a graph whose removal leaves it connected, one orbit is chosen by an isomorphism-invariant rule; a graph on 13 vertices is kept only when built from a 12-vertex parent by adding a vertex of that orbit, and copies from the same parent are removed. So each graph arises exactly once. The 6,800,637 parents give 68,531,618 graphs, the value of OEIS A121941 at 13, and all are cleaned (200 parts).
- $`\Delta=5,6,7`$: as in step 3, with `lemma13.cpp`. It enumerates the neighbourhood sets of $`a_1,\dots,a_\Delta`$ one after another, larger sets first. When cop A on $`u`$ and a cop B already clean the graph in which the remaining $`a_i`$ have no neighbour in $`W`$, the branch is cut: by Lemma 3 every completion is cleaned. A complete choice not cut off is treated as in step 3.

| $`\Delta`$ | graphs $`H`$ | complete choices reached | one cop staying on $`u`$ fails | no run with $`F_t\subseteq W`$ |
|---|---|---|---|---|
| 5 | 61 | 597,939,312 | 492,058,350 | 0 |
| 6 | 6 | 12,718,743 | 11,998,532 | 0 |
| 7 | 1 | 90,403 | 90,403 | 0 |

This proves the theorem. ∎

## 5 Checks

- **The rules.** `controls.cpp` reproduces statements of [1]: one cop cleans $`C_4`$ and not $`C_5`$, two cops clean $`C_5`$; two cops cannot clean the Heawood graph and clean at most 10 of its vertices.
- **A second implementation.** `check.py` implements Definition 9 with Python sets. It agrees with the C++ search on the smallest reachable gas set for 400 random graphs on 4 to 10 vertices with one or two cops, and for the Heawood graph.
- **Samples.** 100,000 random connected graphs on 12 vertices and 100,000 on 13 vertices, with maximum degree at least 5, were searched directly; all are cleaned.
- **The cut-off.** For 12 vertices `lemma13.cpp`, with cutting, finds the same numbers of choices where one cop staying on $`u`$ fails (1,663,084 and 23,739) as `lemma.cpp` without it.
- **Canonical augmentation.** `genaug.cpp` reproduces the counts for 10 and 11 vertices.
- **The generator.** A graph is stored as its adjacency bits under a canonical numbering. Two different graphs cannot receive the same bits, so in `gen.cpp` an error in the numbering could only produce duplicates, never lose a graph. `genaug.cpp` also relies on it to recognise orbits; there the check is that the count equals the published one.

## 6 Earlier work

On 26 December 2026 (twice) we looked for work after [1] (version 1 on arXiv): the Semantic Scholar list of papers citing it (two: a paper on a patrolling cop, arXiv:2603.08052, and one on a Maker–Breaker game, arXiv:2507.22519; neither was found to treat this question by a keyword search of its text), DataCite, Zenodo and web search. We found no progress on Conjecture 18 or Open problem 20. This does not show that the result is new.

## References

1. B. Bašić, A. Davies, A. Džuklevski, S. Gvozdić and Y. Mogge, *Seeing is not believing in limited visibility cops and robbers*, [arXiv:2507.00941v1](https://arxiv.org/abs/2507.00941v1).
