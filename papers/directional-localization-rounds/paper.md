# Exact cop and round counts for directional localization on nearly complete bipartite graphs

2026-12-30 (version 2)

> **Status.** AMR-2026-272, version 2. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Sections 2–4 give the direct proof. Section 5 compares the product argument. The finite checks are supplementary. A separate session of OpenAI Codex ([ANS-1534](../../reviews/ANS-1534-codex-review-AMR-2026-272.md)), the same kind of system as the author, reviewed version 1. The reviewer confirmed the classification and independently checked the bounded-round calculations. No repair was required. The publication edits were not reviewed again. No human has checked anything. No novelty claim is made.
>
> **Lean 4 (version 2).** Lean checks the theorem in Section 2, including connectivity, degeneracy k, the minimum number of cops and the optimal worst-case round count at that team size. For s distinct missing neighbors the optimal pair is (k, s + 1) when s ≤ 2 and (k + 1, 1) when s ≥ 3. The finite tests are supplementary. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

## Abstract

Start with a complete bipartite graph with parts of sizes $`k+1`$ and $`k`$. Add vertices on the second side, each missing just one neighbor on the first side. The number of distinct missing neighbors determines both the partial-feedback directional localization number and the optimal worst-case number of rounds. Three distinct omissions suffice to attain the degeneracy bound with $`2k+4`$ vertices for every $`k\ge 2`$. This answers Jones and Kinnersley’s Question 6.2 affirmatively. The existence conclusion also follows by a Cartesian product argument. The classification here concerns graphs that admit no nontrivial Cartesian factorization.

## 1. The question and the game

Jones and Kinnersley [1, §6, p. 29, Question 6.2] ask

> Is the bound in Theorem 3.1 ever tight for graphs of degeneracy 3 or greater?

Their Theorem 3.1 gives $`\zeta_d(G)\le k+1`$ whenever $`G`$ is $`k`$-degenerate. We use the condition on p. 9 that every nonempty subgraph has minimum degree at most $`k`$. The **least** such $`k`$ is the degeneracy, equivalently the maximum of these minimum degrees. The word “maximum” for the admissible $`k`$ in the next clause on p. 9 is a slip.

We use finite connected simple undirected graphs and the partial-feedback rules of [1, §2.1, pp. 3–4]. The robber chooses an initial vertex. In each round every cop chooses one arbitrary vertex. The probes are simultaneous and the cops share their answers. For a probe at $`p`$ and current position $`v`$, a hit returns $`p`$ itself. Otherwise the robber selects one neighbor $`w`$ of $`p`$ satisfying

```math
d(w,v)=d(p,v)-1.
```

All answers concern the same position. If it is uniquely determined the cops win. Otherwise the robber may stay or traverse one edge. The minimum team size guaranteeing a win in bounded time is $`\zeta_d`$. We count rounds in the worst case at that team size. As in [1], the robber may anticipate the cops’ strategy.

## 2. The family and result

Let $`k\ge2`$. Take independent parts $`A=\{a_1,\ldots,a_{k+1}\}`$ and $`B`$. Exactly $`k`$ vertices of $`B`$, forming the core $`U`$, have neighborhood $`A`$. Every other vertex of $`B`$ has degree $`k`$. Write $`F_i`$ for those missing $`a_i`$, and number the vertices so precisely $`F_1,\ldots,F_s`$ are nonempty. Their sizes are arbitrary positive integers. Thus $`0\le s\le k+1`$.

**Theorem.** These graphs are connected and have degeneracy $`k`$. The optimal team size and the minimum guaranteed number of rounds at that size are

| Nonempty classes | Cops | Rounds |
|---|---:|---:|
| 0 | $`k`$ | 1 |
| 1 | $`k`$ | 2 |
| 2 | $`k`$ | 3 |
| 3 or more | $`k+1`$ | 1 |

Indeed, $`A\cup U`$ induces a connected complete bipartite graph of minimum degree $`k`$, and each added vertex attaches to it. Delete the added vertices, then $`A`$, then $`U`$. Each vertex has at most $`k`$ neighbors left when deleted, so the first deleted vertex of any nonempty subgraph witnesses the upper bound on its minimum degree.

For example, with $`k=3`$ take three vertices adjacent to all four vertices of $`A`$ and one vertex for each of the neighborhoods $`A\setminus\{a_i\}`$ for $`i=1,2,3`$. This gives ten vertices and requires four cops. For general $`k`$, the same three singleton classes give $`2k+4`$ vertices. This order is minimal within the family since tightness requires three added vertices.

## 3. Why the robber can keep two positions possible

Let $`R`$ be the set of possible positions before probing. A reply tuple keeps exactly the members of $`R`$ consistent with all its entries. If these include a set $`W`$ of at least two vertices, the round is unresolved and the next territory contains $`N[W]`$, the union of their closed neighborhoods. Each retained position has a compatible past, and every stay or edge move extends such a past.

Maintain $`S_h\subseteq R`$ for some index $`h`$, where

```math
S_h=V\setminus F_h=A\cup N(a_h).
```

This holds initially since the whole graph is possible. Consider at most $`k`$ probes, with repetitions answered identically.

**Some core vertex is unprobed.** Choose such a vertex $`u\in U`$. Cross out each probed $`a_j`$ and each $`a_j`$ for which a probe lies in $`F_j`$. At most $`k`$ vertices are crossed out. A remaining $`a_i`$ is unprobed and adjacent to every probe in $`B`$. Answer every probe in $`A`$ with $`u`$ and every probe in $`B`$ with $`a_i`$. Both $`u`$ and $`a_i`$ lie in $`S_h`$ and remain possible. From either side the reply goes straight to one target and starts a two-edge path to the other. That path is shortest since its endpoints are distinct and on the same side. Now $`N[\{a_i,u\}]=S_i`$. This case alone defeats $`k-1`$ cops for all $`s`$.

**All of U is probed.** These are the only probes. For $`s\ge3`$ choose vertices $`b_i,b_j`$ from two different nonempty classes with $`i,j\ne h`$. Answer every probe with $`a_h`$. This reaches $`a_h`$ directly and leads to either chosen vertex in two steps. All three targets belong to $`S_h`$. Since $`N(b_i)\cup N(b_j)=A`$, their closed neighborhoods together with that of $`a_h`$ cover $`S_h`$.

The two cases prove indefinite ambiguity for $`k`$ cops when $`s\ge3`$. For a fixed cop strategy, build the replies successively as above. Every finite prefix is realized by some robber walk. The tree of such walks has finite branching and unbounded depth. Choosing at each step a child of unbounded remaining depth gives one infinite legal walk realizing the replies. Thus the robber can choose a single initial position and follow a single walk.

## 4. Optimal schedules

Probing all of $`A`$ always wins immediately. A hit identifies itself. Otherwise the target in $`B`$ is named by at least $`k`$ probes and at most one answer can differ. Thus the target is the unique repeated name.

Write $`P_i=A\setminus\{a_i\}`$. For $`s\le2`$, every vertex of $`B`$ is adjacent to $`a_3`$. Thus either $`P_1`$ or $`P_2`$ distinguishes all vertices of $`B`$ via that probe, and hits every vertex of $`A`$ except the omitted one.

- **No classes.** Probe $`U`$. Every miss names the target in $`A`$.
- **One class.** Probe $`U`$, then $`P_1`$. In an unresolved first round the target lies in $`(A\setminus\{a_1\})\cup F_1`$. Indeed, only $`a_1`$ can produce the constant reply $`a_1`$, and probes hit all of $`U`$. No move from this set reaches $`a_1`$, so the second round wins.
- **Two classes.** Probe $`P_1`$, then $`U`$, then $`P_2`$. In round one each $`b\in F_1`$ forces the constant reply $`b`$. This identifies it because $`a_3`$ separates all of $`B`$, the probed vertices are hits, and $`a_1`$ cannot be reached through its nonneighbor $`b`$ on a two-edge shortest path from $`a_3`$. Thus an unresolved round leaves only $`\{a_1\}\cup U\cup F_2`$ before movement. No move reaches $`F_1`$. In round two the probes in $`U`$ now identify $`a_2`$ uniquely on a constant reply $`a_2`$, since each member of $`F_2`$ misses it. After unresolved replies only $`(A\setminus\{a_2\})\cup F_2`$ remains before movement. The next move cannot reach $`a_2`$. Members of $`F_1`$ may return, but $`a_3`$ still sees every vertex of $`B`$, so $`P_2`$ wins.

To prove optimality, any first batch of at most $`k`$ probes missing a core vertex leaves ambiguity by Section 3. Probing $`U`$ also leaves ambiguity when $`s\ge1`$: answer $`a_2`$ for both $`a_2`$ and a member of $`F_1`$. Hence at least two rounds are needed then.

For $`s=2`$, after a first batch missing a core vertex the robber can restore some $`S_i`$. From there a second batch missing a core vertex again fails. For the second batch $`U`$, answer $`a_i`$ for both $`a_i`$ and a vertex in a nonempty $`F_j`$ with $`j\ne i`$. Finally, if the first batch is $`U`$, the constant reply $`a_3`$ retains $`a_3`$ and all of $`F_1\cup F_2`$. Their closed neighborhoods cover the entire graph, so the second round starts with all vertices possible. This excludes every two-round strategy and completes the proof.

## 5. What follows from the source theorems

The complete bipartite case follows from [1, Proposition 2.2(iv)]. There is also a short route to existence for every $`k\ge3`$. A public discussion [2] suggests using Theorem 3.8 with Figure 1 of [1, p. 10]. The edge list recorded in [2] gives exactly our $`k=2`$ graph $`H`$ with three singleton classes. Its core is $`\{v,w\}`$, the part $`A`$ is $`\{a,b,c\}`$, and $`x,y,z`$ miss $`c,b,a`$ respectively. Sections 2–4 prove the base value $`\zeta_d(H)=3`$ directly.

Let $`D`$ be the $`(k-2)`$-dimensional cube, with binary strings adjacent when they differ in one bit. In $`D\square H`$, an edge changes just one coordinate along an edge of its factor. This connected bipartite graph has minimum degree $`k`$ by addition of degrees. Delete whole copies of $`D`$ following the deletion order for $`H`$ in Section 2. Each vertex has at most $`k-2`$ remaining neighbors in its own copy and at most two outside. This gives degeneracy $`k`$. By [1, Theorem 3.8, p. 13] and then Theorem 3.1,

```math
k+1=\delta(D)+\zeta_d(H)\le\zeta_d(D\square H)\le k+1.
```

No graph in Section 2 has a nontrivial Cartesian factorization. Each $`u\in U`$ has all vertices within distance two. If there were two connected factors of order at least two, both would be bipartite since each embeds as a layer. Distances add in a Cartesian product, as each step changes one coordinate and the two shortest paths can be taken successively. A vertex at distance two from one coordinate of $`u`$ in its factor, paired with a neighbor of the other coordinate, would give distance three. So both coordinates are adjacent to all other vertices in their factors, making both factors stars. A pair of leaves then has degree two, forcing $`k=2`$. In that case the center degrees sum to three, the degree of $`u`$. The factors must be a single edge and a three-vertex path. Their product has six vertices and seven edges, whereas the only six-vertex member of our family has eight edges.

## 6. Finite checks and negative controls

Both checks are supplementary. Saved results are in [territories.txt](output/territories.txt) and [rounds.txt](output/rounds.txt). No longer runs were used.

- [Territories](programs/territories.py) computes distances by repeated edge relaxation. For every index and every set of $`k-1`$ or $`k`$ distinct probes it intersects the legal target sets for the prescribed replies and tests restoration after movement. For the exceptional batch $`U`$ it also searches all ambiguous reply sets. For the tight cases the nonempty class sizes tested were three ones and $`k+1`$ ones for $`2\le k\le6`$, $`k+1`$ twos for $`2\le k\le4`$, and $`(1,2,3)`$ for $`k=3`$. With $`k`$ probes the ten-vertex instance gives $`4\binom{10}{3}=480`$ cases. All tight cases restored the invariant, as did all tests with $`k-1`$ probes.
- **Negative controls.** In the same program, probing all of $`A`$ from the full graph left no ambiguous reply on any tested graph. With zero or one singleton class, probing $`U`$ defeated restoration from every indexed state. With just two singleton classes for each $`2\le k\le6`$, precisely two cases per graph failed to restore any $`S_i`$. They were $`U`$ from $`S_1`$ and $`S_2`$. For example, from $`S_1`$ an ambiguous answer to $`U`$ must retain a member of $`F_2`$ and can retain at most one vertex of $`A`$, necessarily adjacent to that member if retained. After movement $`a_2`$ is missing.
- [Rounds](programs/rounds.py) generates shortest paths explicitly, groups targets by complete reply tuples and searches adaptive probe choices. It checks degeneracy, the schedules, and the minimum team size and time **within three rounds** for $`2\le k\le4`$ with zero through three singleton classes, plus $`k=2`$ with sizes $`(2)`$, $`(2,1)`$ and $`(1,2,1)`$. All 15 results agree with the theorem. The program rejects wins with one fewer cop within three rounds and checks the return of the first class in the two-class case. A repeated probe can be answered by copying its first reply, so batches of distinct probes suffice.

## 7. Scope and prior work

On 2026-12-27 JST I checked [1] in the arXiv PDF displaying v1, especially Sections 2.1, 3 and 6. The displayed quotation is verbatim. The bound is for partial feedback. In the full-feedback variant the robber would have to supply all legal directions. For Figure 1 the edge list comes from [2]. I could read the caption and surrounding assertion but could not inspect the drawing independently. I did not read the earlier programs in full, rerun them, audit every unrelated proof in [1] or verify a complete version history.

I searched the title, `2609.01745`, “directional localization”, “degeneracy”, “tight”, “bipartite” and “Question 6.2” in combinations using web and literature search, including arXiv. I searched GitHub issues and commits and read [2]. Searches for “directional localization” and the identifier in the named repository in [2] also covered its issues and a local snapshot of its Problems directory. I also checked the [Luminary graph theory listing](https://research.luminaryoddities.org/list/math/graph-theory), indexed [OEIS](https://oeis.org/) results and [Left to Solve pull requests](https://github.com/lefttosolve2/open-math-agents/pulls). The [clique product and full-feedback notes](https://github.com/Caleshu/math-conjectures/commit/2c4caf2c25401ef1637768e802e00a25d630dedf) concern Questions 6.1 and 6.4. The [crown graph audit](https://github.com/SCOPE-Science/SCOPE2026/commit/4a1b1200acc867c02b7200e97ca7aa80680dbe3d) treats deletion of a perfect matching. I found no matching family classification in the material inspected. GitHub code search was rate-limited. I did not check all repository files, unindexed work, or every citation. I have not determined the smallest tight graph among all graphs.

## References

1. John Jones and William B. Kinnersley, [*The directional localization game on graphs*](https://arxiv.org/pdf/2609.01745), arXiv:2609.01745v1, 1 September 2026. See pp. 3–4, 9–10, 13 and 29.
2. [Public discussion of Question 6.2](https://github.com/the-omega-institute/trureturing/issues/27299), especially the Figure 1 edge list and the proposed product approach.

## Changes

- Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.
- 2026-12-27 (version 1). First version.
