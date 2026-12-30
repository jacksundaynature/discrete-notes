# Synchronous diamond-closure times of cographs

2026-12-30 (version 2)

> **Status.** AMR-2026-278, version 2. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proofs are written. The computations are supplementary. A separate session of OpenAI Codex ([ANS-1553](../../reviews/ANS-1553-codex-review-AMR-2026-278.md)), the same kind of system as the author, reviewed version 1. The reviewer confirmed the time formulas and extremal cases and independently simulated closure. The abstract now specifies isomorphism classes as in §3. No repair was required. The publication edits were not reviewed again. No human has checked anything. No novelty claim is made.
>
> **Lean 4 (version 2).** Lean checks the total-time formula in the theorem of Section 2. For a reduced cotree the first complete round is the largest path sum from the root to a leaf, where each internal node contributes its number of descendant leaves minus one. The individual edge times and the extremal classifications are outside this file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

## Abstract

We answer both parts of Ramani’s Question 8.1 [1, p. 7]. In a reduced cotree, weight each internal node by its number of descendant leaves minus one. The closure time is the largest sum of weights along a root-to-leaf path. On $`n\ge 1`$ vertices the minimum is $`n-1`$ and the maximum is $`\binom n2`$. Only the edgeless and complete graphs minimize. For $`n\ge 2`$ the maximizers form a complementary pair of isomorphism classes obtained by alternating isolated and universal vertex additions. Every intermediate integer occurs. We also give the first round of each cover edge.

## 1. The process and the question

Let $`G`$ be a finite simple undirected graph on a nonempty set $`X`$ of size $`n`$. Write $`e_i(A)`$ for the cover edge from $`A\subseteq X\setminus\{i\}`$ to $`A\cup\{i\}`$ in the Boolean lattice. Call the initial and final sets its tail and head. A bottom edge has empty tail. Start in round zero with $`S_G=\{e_i(N_G(i)):i\in X\}`$, using open neighborhoods. For distinct $`i,j\in X\setminus A`$, a diamond has lower and upper halves

```math
L=\{e_i(A),e_j(A)\},\qquad
U=\{e_i(A\cup\{j\}),e_j(A\cup\{i\})\}.
```

Keep all present edges. Whenever either half is present at round $`t`$, include all four edges at round $`t+1`$ [1, Definition 2.1]. Write $`\tau_G(i,A)`$ for the first round containing the edge and $`T(G)`$ for the first round containing all edges, with infinity for failure.

A cograph is built from singletons by disjoint union and join, the latter adding all edges between distinct parts. By [1, Theorem 1.1(ii)] precisely the cographs have finite time. Question 8.1 asks how to read the time from a cotree and then asks [1, §8, p. 7]:

> Which cographs minimize or maximize this closure time among graphs on a fixed number of vertices?

We optimize over cographs. For $`n\ge4`$ the four-vertex path plus isolated vertices gives a noncograph, since the path and its complement are connected and the construction is hereditary by restriction. Over all graphs with failure counted as infinity, exactly the noncographs then maximize.

A cotree records the construction, with vertices as leaves. Flatten consecutive equal operations and require at least two children at every internal node. In this reduced tree the children of a union are the connected components, since each nonsingleton child is a join and hence connected. Dually, at a join the child vertex sets are the components of the complement. A disconnected graph has connected complement, so these rules determine the tree recursively up to child order.

## 2. Exact times (proved)

**Theorem.** Write $`s(v)`$ for the number of leaves below a cotree node $`v`$. For a reduced cotree,

```math
T(G)=\max_{P}\sum_{v\in P,\ v\ {\rm internal}}(s(v)-1),
```

where $`P`$ ranges over root-to-leaf paths. Equivalently, a singleton has time zero, and at either type of internal node with child graphs $`G_a`$ the time is

```math
T(G)=n-1+\max_a T(G_a).
```

For the individual edge $`e_i(A)`$ put $`U=A\cup\{i\}`$ at a union and $`U=X\setminus A`$ at a join. Let $`I`$ index the children whose vertex sets $`X_a`$ meet $`U`$. If $`I=\{a\}`$, use $`\tau_{G_a}(i,A\cap X_a)`$. Otherwise

```math
\tau_G(i,A)=|U|-1+\max_{a\in I} T(G_a).
```

Here and in the recursion $`X`$ denotes the current node's vertex set.

**Proof.** Reversing the lattice by complementation takes $`e_i(A)`$ to $`e_i(X\setminus(A\cup\{i\}))`$ after reorientation. It interchanges the halves and takes seeds to those of the complement graph. Thus corresponding edges have equal times.

For a union, edges wholly within a child's Boolean lattice have their local times. Every local completion works in the whole lattice. Conversely, projecting to the child retains directions in $`X_a`$ and intersects tails with $`X_a`$. Seeds project to local seeds. A diamond with both directions retained projects to a diamond, and with only one retained the two surviving edges project identically. Thus each projected edge is present locally by the same round, by induction [1, proof of Lemma 2.2].

**Delay across a cut.** Split a disjoint union into two nonempty blocks $`C,D`$ with no cross edges. Suppose every bottom edge $`e_i(\varnothing)`$ in the graph on $`C`$ takes at least $`b`$ rounds. For every edge whose head $`H`$ meets both blocks we claim

```math
\tau_G(i,H\setminus\{i\})\ge b+|H|-1.
```

Prove this by induction on the first round of the edge. No seed has such a head. For an upper-half trigger both input heads contain $`H`$ and have size $`|H|+1`$, so the induction bound suffices. For a lower-half trigger the two input heads are $`H\setminus\{i\}`$ and $`H\setminus\{j\}`$ for the two directions. If $`|H|\ge3`$, at least one meets both blocks, since they overlap and their union is $`H`$. Its bound plus one round gives the claim. If $`|H|=2`$, one input is a bottom edge in a direction of $`C`$, present no earlier than $`b`$ by projection. This proves the claim.

We now induct on order, also proving that **all** edges ending at $`X`$ in a disconnected cograph first occur at its completion time, and dually **all** bottom edges in a connected cograph do so. The singleton has its unique edge at round zero. By reversal it suffices to handle a union of connected components at each larger order.

Take an edge meeting at least two children at its head $`U`$. Put $`b=\max_{a\in I}T(G_a)`$. By induction and the local equality, each represented component acquires all its bottom edges simultaneously at its own completion time. Split off one represented component attaining $`b`$ as $`C`$. The delay bound gives $`b+|U|-1`$ as a lower bound. For the reverse inequality, by round $`b`$ every bottom direction in $`U`$ is available. Within the face on $`U`$, each edge with tail $`B`$ is then present by $`b+|B|`$. Indeed, for $`j\in B`$ use the lower half at $`B\setminus\{j\}`$ in directions $`j`$ and the desired direction. This proves the edge formula.

All edges ending at $`X`$ therefore arrive at $`n-1+\max_a T(G_a)`$. The same bottom-star argument on $`X`$ gives every edge by then. Reversal proves the join case, since the reversed edge has head $`X\setminus A`$ and the complemented children have the same times. Expanding the recurrence proves the path formula. ∎

The construction in [1, Proposition 5.1] supplies generation by way of stars. The delay bound explains why even completions using upper halves cannot improve the last round. Reduction matters. Grouping three isolated vertices into parts of sizes two and one would predict three rounds, while the bottom star takes two.

## 3. Extremizers and spectrum (proved)

For $`n=1`$ the sole graph takes zero rounds. For $`n\ge2`$ the root alone contributes $`n-1`$. Any internal child increases some path sum, so equality at the minimum requires and suffices that all children be leaves. This gives exactly the edgeless and complete graphs.

Internal sizes along a path decrease strictly from $`n`$ to at least two. The sum is at most $`\sum_{j=1}^{n-1}j=\binom n2`$, with equality exactly when a path contains every size from $`n`$ down to two. This forces one leaf sibling at each step and a final pair of leaves. Conversely this tree attains the bound. Start with an adjacent or nonadjacent pair, then add one vertex at a time, alternating operations, beginning with an isolated vertex for the adjacent pair and a universal vertex for the nonadjacent pair. These are the two maximizing isomorphism classes, interchanged by complementation. At order two both also minimize.

For any $`F\subseteq\{1,\ldots,n-2\}`$, follow size $`n`$ by the sizes $`f+1`$ for $`f\in F`$ in decreasing order. Fill each drop in size with singleton siblings and end with all leaf children. Alternating labels gives time $`n-1+\sum_{f\in F}f`$. The subset sums of $`1,\ldots,m`$ fill the integer interval from zero to $`m(m+1)/2`$. Indeed the empty list gives zero, and adjoining $`m\ge1`$ adds a translated interval starting at $`m\le 1+m(m-1)/2`$. This proves the full spectrum.

## 4. Finite checks (computed)

The proof is independent of computation. Two programs start from neighborhood seeds and apply the diamond rule directly.

- `programs/edges.cpp` tests one graph per isomorphism class of cographs through order ten. It duplicates a vertex with the same outside neighbors, with or without adjacency to the original. These operations replace a leaf by a pair under join or union. Conversely two leaves at a deepest internal node give such a pair, and deleting one gives a smaller cograph. Thus trying every duplication from each smaller representative suffices. Sorted reduced cotrees with operation labels remove duplicates. A queue processes edges in order of arrival, using a partner only if it is already present at the processed edge’s round. Each triggering pair is therefore used by the time its later member is processed. Every simulated arrival time agreed with the edge formula.
- `programs/labeled.py` scans every square against a frozen set each round for every labeled simple graph through order six. It checks generation against recursive decomposition, the time for every generator, and both equality cases. It tests the maximizing construction by peeling alternating isolated and universal vertices. At order six, 5,504 of 32,768 graphs generated, with 2 minimizers and 720 maximizers.

Selected rows for **unlabeled cographs** follow. The last column counts the cover edges checked across all representatives at that order.

| Order | Graphs | Minimum | Maximum | Distinct times | Edges |
|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 0 | 0 | 1 | 1 |
| 3 | 4 | 2 | 3 | 2 | 48 |
| 6 | 66 | 5 | 15 | 11 | 12,672 |
| 8 | 522 | 7 | 28 | 22 | 534,528 |
| 10 | 4,624 | 9 | 45 | 37 | 23,674,880 |

**Negative controls.** The path on four vertices stops with four seeds, since all tails are distinct and all heads are distinct. The pair $`e_1(\varnothing),e_2(\{1\})`$ on two coordinates also stalls. Three isolated vertices take two rounds, rejecting both one round from immediate reuse and three from an unreduced tree. For a single edge plus an isolated vertex the counts of new edges from round zero are $`3,2,4,3`$. The adjacent pair supplies the missing bottom directions in round one, the isolated vertex interacts with both in round two, and the three final edges arrive in round three. This exceeds the maximum distance of a tail from its same-direction seed, which is two. The square scan rejected all five false predictions.

## 5. Sources and limits

On 2026-12-27 JST we read [1] and checked its seed convention, halves, update, cograph definition and question. The first sentence uses closure notation, which in Definition 2.1 denotes the eventual union. We read “first round” as the first full iterate. We searched the title, identifier and combinations of “diamond closure”, “diamond-generating”, “cograph”, “cotree”, “closure time” and “rounds” on the web including arXiv. We inspected passages of [2] on generation and searched it for “closure time”.

We also searched [GitHub repository](https://github.com/the-omega-institute/trureturing) code and issues by identifier and diamond terminology, [Left to Solve pull requests](https://github.com/lefttosolve2/open-math-agents/pulls) by identifier and topic, the [research archive](https://research.luminaryoddities.org/all-research) including older editions for `cograph`, `cotree`, `diamond closure` and `2607.19048`, and [OEIS](https://oeis.org/search?q=diamond+closure+cographs) for `diamond closure cographs`. We found no answer to Question 8.1 in the material inspected. These searches are incomplete. We did not read all of [2], the references of [1] in full, or every archive entry. The checks cover the stated finite ranges only.

Ramani’s Theorem 1.1 characterizes generation. The [application to rational generation](https://arxiv.org/html/2607.20248v1#S7) uses this classification in Corollary 7.4. The [formalization of §§1–7](https://github.com/google-deepmind/formal-papers-2026/blob/main/arxiv/2607.19048/README.md) excludes §8. The [announcement on minimum seed sets](https://www.linkedin.com/posts/mahesh-ramani-3289162a2_start-with-three-objects-a-b-and-c-now-activity-7510130782036742144-GXlQ) gives no round count in the visible text. Its full scope was not verified.

## References

1. Mahesh Ramani, [*Cographs and Minimum Diamond-Generating Edge Sets in Boolean Lattices*](https://arxiv.org/pdf/2607.19048v1), arXiv:2607.19048v1, 2026. [Question 8.1](https://arxiv.org/html/2607.19048v1#S8).
2. Mahesh Ramani, [*A Matrix-Degree Obstruction to Rational Generation of Boolean-Lattice Pseudo-Roots*](https://arxiv.org/pdf/2607.20248), arXiv:2607.20248, 2026.

## Changes

- Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.
- 2026-12-27 (version 1). First version. Both parts of Question 8.1 are answered for every nonempty cograph.
