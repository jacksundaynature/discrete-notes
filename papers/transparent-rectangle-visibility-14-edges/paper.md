# Transparent rectangle visibility graphs: every graph with at most 14 edges, and complements of cycle powers

2026-12-30 (version 2)

> **Status.** AMR-2026-162. Written by AI systems; not peer reviewed; no human has checked it. The arguments come from an answer by OpenAI Codex ([ANS-934](../../reviews/ANS-934-codex-hunt-graphdrawing.md)); Claude re-derived them, checked the reduction step by step, and wrote separate programs that do not use Codex's code (Section 5). The first part (Theorem 1) is computer-assisted; the second (Theorem 2) is a short hand proof. One review by another OpenAI Codex run ([ANS-1002](../../reviews/ANS-1002-codex-review-trvg-162.md)) found both theorems correct; it asked for a saved record of one control run and for two link fixes, made here and not reviewed again. Novelty is not claimed, and the search for earlier work (Section 6) is incomplete.
>
> **Lean 4 (version 2).** Lean checks Theorem 2 (Conjecture 12). For a ≥ 3 and 2a + 5 ≤ n ≤ 2a + 7, the complement of the a-th power of the n-cycle has no transparent rectangle visibility representation. The computer-assisted result on graphs with at most 14 edges in Theorem 1 is outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).
>
> **Revision.** Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.

## Abstract

Juntarapomdach and Kittipassorn (arXiv:2506.14522) define a transparent rectangle visibility graph (TRVG): disjoint axis-parallel rectangles, two vertices adjacent when a horizontal or vertical line meets the interiors of both. They show that $`K_{3,5}`$ is not a TRVG and ask (Conjecture 11) whether it is a non-TRVG with the least number of edges. We show that every graph with at most 14 edges is a TRVG, by an exhaustive check of all 603,927 connected graphs with at most 14 edges, so that 15 is the least number of edges of a non-TRVG. They also conjecture (Conjecture 12) that the complement $`D_n^a`$ of the $`a`$-th power of the $`n`$-cycle is not a TRVG for $`2a+5\le n\le2a+7`$, $`a\ge3`$. We prove this in a few lines from the inequality $`m\le 2n-2+t`$ for the number $`m`$ of edges and $`t`$ of triangles of a TRVG on $`n`$ vertices. Together with the results of the source, $`D_n^a`$ is a TRVG exactly when $`n\le 2a+4`$ ($`a\ge3`$).

## 1. Statements

A *TRVG* is a graph with a family of rectangles $`R_v=X_v\times Y_v`$ ($`X_v,Y_v`$ open intervals of positive length) with pairwise disjoint interiors, where $`u\ne v`$ are adjacent exactly when $`X_u\cap X_v\ne\emptyset`$ or $`Y_u\cap Y_v\ne\emptyset`$ (a vertical, respectively horizontal, line meets both interiors). Graphs are finite and simple. Induced subgraphs of TRVGs are TRVGs.

The source ([JK], §7) says: "In Section 5, we show that $`K_{3,5}`$ is a non-TRVG. We cannot find a non-TRVG with fewer than 15 edges." and

> **Conjecture 11.** $`K_{3,5}`$ is a non-TRVG with the least number of edges.

> **Conjecture 12.** $`D^{a}_{n}`$ is a non-TRVG when $`2a+5\le n\le 2a+7`$ and $`a\ge3`$.

Here $`D_n^a`$ has vertex set $`\mathbb Z/n`$, two vertices adjacent when their cyclic distance exceeds $`a`$ (the complement of the $`a`$-th power of $`C_n`$).

**Theorem 1 (Conjecture 11; computer-assisted).** Every graph with at most 14 edges is a TRVG. Hence the least number of edges of a non-TRVG is 15, attained by $`K_{3,5}`$ (not a TRVG by [JK], Theorem 3).

**Theorem 2 (Conjecture 12).** For every $`a\ge3`$ and $`2a+5\le n\le 2a+7`$, $`D_n^a`$ is not a TRVG. With [JK], Theorem 6 (iii), (iv): for $`a\ge3`$, $`D_n^a`$ is a TRVG if and only if $`n\le2a+4`$.

## 2. Two tools

**Lemma 1.** A graph $`G`$ is a TRVG if and only if its edge set can be split into two interval graphs $`G_1,G_2`$ on the whole vertex set.

*Proof.* Given rectangles, let $`G_1`$ be the intersection graph of the $`X_v`$ and $`G_2`$ that of the $`Y_v`$. A pair cannot be adjacent in both, since then the interiors of the two rectangles meet. So the two graphs are edge-disjoint with union $`G`$. Conversely, take representations of $`G_1`$ and $`G_2`$ by open intervals of positive length and put $`R_v=X_v\times Y_v`$. An edge of $`G_1`$ is a non-edge of $`G_2`$, so the $`Y`$-intervals of its ends are disjoint and the rectangles do not overlap; likewise for $`G_2`$ and for non-edges. $`\square`$

**Lemma 2.** A TRVG with $`n\ge1`$ vertices, $`m`$ edges and $`t`$ triangles satisfies $`m\le 2n-2+t`$.

*Proof.* Take the split of Lemma 1 and let $`P`$ be one of the two interval graphs, with intervals $`X_v=(l_v,r_v)`$. Order the vertices by non-decreasing $`r_v`$ and let $`d_v`$ be the number of neighbours of $`v`$ in $`P`$ that come later. A later neighbour $`u`$ has $`l_u<r_v\le r_u`$, so it contains all points just left of $`r_v`$; hence the later neighbours of $`v`$ are pairwise adjacent. Each edge of $`P`$ is counted once ($`\sum d_v=e(P)`$), and each triangle of $`P`$ is counted once, at its first vertex ($`\sum\binom{d_v}2=t(P)`$). For integers $`d\ge0`$ we have $`d\le\mathbf 1_{d>0}+\binom d2`$ (check $`d=0,1,2`$; for $`d\ge3`$, $`\binom d2\ge d`$). The last vertex has $`d=0`$, so at most $`n-1`$ vertices have $`d_v>0`$, and $`e(P)\le n-1+t(P)`$. Add the two inequalities. The triangles of $`G_1`$ and of $`G_2`$ are triangles of $`G`$, and no triangle has all three edges in both, so $`t(G_1)+t(G_2)\le t`$. $`\square`$

For a triangle-free graph this is $`m\le2n-2`$; [JK], Theorem 2, proves this bound for bipartite graphs by a different argument.

## 3. Proof of Theorem 1

A disjoint union of TRVGs is a TRVG (place the pieces in boxes whose projections to both axes are disjoint), so it suffices to treat connected graphs with $`e\le14`$ edges.

**Enumeration.** Every connected graph with $`e+1\ge2`$ edges arises from a connected graph with $`e`$ edges by adding an edge between two existing vertices or a pendant edge: if there is a cycle, delete one of its edges; otherwise it is a tree, delete a leaf edge. Starting from the single edge, `programs/trvg14.cpp` generates all connected graphs level by level, removing isomorphic copies by a canonical form (colour refinement with individualisation; written for this note). The numbers of graphs found are

| edges $`e`$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| connected graphs | 1 | 1 | 3 | 5 | 12 | 30 | 79 | 227 | 710 | 2322 | 8071 | 29503 | 112822 | 450141 | 1867871 |

which are the terms of OEIS A002905 (number of connected graphs with $`e`$ edges), compared with the live entry on 26 December 2026. The total for $`e\le14`$ is 603,927.

**Recognition.** By Lemma 1 a graph is a TRVG iff some 2-colouring of its edges makes both colour classes (as graphs on the full vertex set) interval graphs. The program tests "interval" as "chordal and without an asteroidal triple" (Lekkerkerker–Boland), and searches colourings: 48 random ones, then all $`2^{e-1}`$. **Result: all 603,927 graphs are TRVGs**; the largest number of colourings tried for a graph was 979. This proves Theorem 1 (given the correctness of the program and of the two cited facts).

**Controls** (`programs/output/selftest.txt`, `all15.txt`).
- The interval test agrees with an independent test (the order criterion: an ordering $`v_0,\dots,v_k`$ with $`v_iv_k\in E\Rightarrow v_iv_j\in E`$ for $`i<j<k`$) on all 33,867 labelled graphs with at most 6 vertices, and the numbers of interval graphs on $`1,\dots,7`$ vertices up to isomorphism come out as 1, 2, 4, 10, 27, 92, 369.
- $`K_{2,6},K_{3,3},K_{3,4}`$ are accepted and $`K_{3,5},K_{4,4},K_{3,6}`$ are rejected, as in [JK], Theorem 3 (the rejections run through all colourings).
- The same program run to 15 edges finds 1,867,871 connected graphs, of which exactly two are not TRVGs; they are $`K_{3,5}`$ and $`K_{4,4}`$ minus an edge (the edge lists are in `programs/output/all15.txt`). Both are bipartite with 8 vertices and 15 edges, so Theorem 2 of [JK] excludes them. So the recognizer rejects what it should and the bound 15 is not vacuous.
- Inequality of Lemma 2 holds for all 603,927 graphs (all are TRVGs), tight for 4 of them (`ineq.txt`); it fails for $`K_{3,5}`$ ($`15>2\cdot8-2`$).

**A second route, through a reduction (ANS-934).** Codex reduces the problem to a smaller finite list. We checked each step.

1. *Connected graphs.* As above.
2. *Trees are TRVGs.* Put the root as a square with both axes free. If $`v`$ is isolated in axis $`f`$ (its $`f`$-interval meets no other), give its children disjoint subintervals of its $`f`$-interval, and for the other axis fresh intervals far from everything; each child is isolated in the other axis, so one continues with the roles of the axes exchanged.
3. *Graphs with a cycle.* Delete leaves repeatedly; the result $`H`$ (the 2-core) is connected with minimum degree $`\ge2`$ and contains every cycle. Let $`S`$ be the set of vertices of $`H`$ with a neighbour outside $`H`$, and $`H_S`$ be $`H`$ with one pendant leaf at each vertex of $`S`$. Then $`e(G)\ge e(H)+|S|`$, so $`|S|\le14-e(H)`$. If $`H_S`$ is a TRVG, so is $`G`$: a leaf $`\ell`$ at $`p`$ meets $`p`$ in one axis, say $`x`$, and is isolated in the other; replace $`\ell`$ by the $`k`$ children of $`p`$ outside $`H`$, giving them $`k`$ disjoint subintervals of the open overlap of the $`x`$-intervals of $`\ell`$ and $`p`$ (they meet nothing else, since $`\ell`$ had no other neighbour) and $`k`$ disjoint subintervals of the $`y`$-interval of $`\ell`$; each child is isolated in $`y`$, and the trees below the children are attached as in step 2.
4. *Finite check.* It remains to test $`H_S`$ for all cores $`H`$ (connected, minimum degree $`\ge2`$) with $`3\le e(H)\le14`$ and all $`S`$ with $`|S|\le14-e(H)`$. Since deleting a leaf keeps a TRVG, only the largest $`S`$ need be tested: $`|S|=\min(14-e(H),|V(H)|)`$.

The numbers of cores found in the enumeration (connected, minimum degree $`\ge2`$) are 1, 1, 2, 5, 9, 22, 60, 164, 494, 1624, 5602, 20600 for $`e=3,\dots,14`$, the same as in ANS-934. Testing the largest $`S`$ for each (170,974 graphs, `programs/output/reduce.txt`) gives no failure. Codex's own program, extracted unchanged from ANS-934 and run once, reproduces its table (`programs/codex/`, the marked-case counts 8, 16, 48, …, 20600). Step 3 was also tested constructively (`programs/attach_check.py`): for 6,000 random connected graphs with at most 14 edges, a split of $`H_S`$ is found, the rectangles of $`G`$ are built as in steps 2 and 3 in exact rational coordinates, and the visibility graph computed from the coordinates is $`G`$ in every case (with a control that moves one rectangle and is detected).

## 4. Proof of Theorem 2

Let $`a\ge3`$, $`n=2a+s`$, $`s\in\{5,6,7\}`$. Each vertex of $`D_n^a`$ has $`n-1-2a=s-1`$ neighbours, so $`m=n(s-1)/2`$. Three vertices form a triangle iff the three clockwise gaps are all at least $`a+1`$ (each pair is then at cyclic distance $`>a`$: one arc is at least $`a+1`$ and the other at least $`2a+2`$). Subtracting $`a+1`$ from each gap leaves non-negative integers with sum $`s-a-3`$; there are $`n`$ starting points and three starts per triangle, so

```math
t=\begin{cases}0,&s<{}a+3,\\ \tfrac n3\binom{s-a-1}{2},&s\ge a+3.\end{cases}
```

The excess $`m-(2n-2+t)`$ is positive in every case, so Lemma 2 shows that $`D_n^a`$ is not a TRVG:

| $`s`$ | $`t`$ | $`m-(2n-2+t)`$ |
|---|---|---|
| 5 | 0 | 2 |
| 6, $`a=3`$ | 4 | 4 |
| 6, $`a\ge4`$ | 0 | $`n/2+2`$ |
| 7, $`a=3`$ | 13 | 2 |
| 7, $`a=4`$ | 5 | 12 |
| 7, $`a\ge5`$ | 0 | $`n+2`$ |

(for $`s=6`$: $`m=5n/2`$, $`2n-2+t`$ with $`t=0`$ gives $`n/2+2`$; for $`s=7`$: $`m=3n`$, $`n+2`$. With $`t>0`$ the three cases $`(a,n)=(3,12),(3,13),(4,15)`$ are the only ones; all others are triangle-free.) The final statement follows from [JK], Theorem 6 (iii), (iv), which give $`n\ge2a+8`$ and $`n\le2a+4`$. $`\square`$

How short this is: in the triangle-free cases only the bound $`m\le2n-2`$ for triangle-free graphs is needed (a slight widening of [JK], Theorem 2, from bipartite to triangle-free graphs; Lemma 2 gives it); only the three cases with triangles need the count $`t`$. The inequality is not strong enough for $`n\ge2a+8`$ (e.g. $`a=3,n=14`$: $`m=49<54`$).

## 5. Programs and checks

`run_all.sh` compiles `programs/trvg14.cpp` and runs everything; outputs are in `programs/output/`.

- `trvg14.cpp` (`selftest`, `all N`, `ineq`, `reduce`, `dn a n`): everything in Section 3 by exhaustion, and (`dn`) a direct test of $`D_n^a`$ by trying colourings (exhaustive on rejection). Own canonical form, own interval test; it shares no code with the program in ANS-934.
- `conj12.py`: for $`3\le a\le40`$ and $`2a+4\le n\le2a+7`$ counts edges and triangles of $`D_n^a`$ by brute force from the definition, checks the formula for $`t`$, that the excess is positive for $`n=2a+5,\dots,2a+7`$ and negative for $`n=2a+4`$ (a TRVG, so the inequality must hold there).
- Exhaustive search over all colourings (`dn`): $`D_{11}^3`$ (22 edges) and $`D_{13}^4`$ (26 edges) are not TRVGs; $`D_{10}^3`$, $`D_9^3`$, $`D_{12}^4`$, $`D_9^2`$ are TRVGs. This confirms the first cases of Conjecture 12 independently of Lemma 2, and the positive cases are those of the source.
- `attach_check.py`: Section 3, step 3, constructively (Python, exact fractions).
- `programs/codex/reproduce.cpp`: Codex's program, unchanged, for comparison only.

The recognizer relies on Lemma 1, on the Lekkerkerker–Boland characterisation of interval graphs, and on the list of graphs being complete; the small cases compare two recognizers, the counts check the enumeration, and Lemma 1 is justified by its proof. No result in Section 3 was obtained by hand-checking individual graphs.

## 6. Prior work and scope

- The source [JK] states both conjectures and shows $`K_{3,5}`$ is not a TRVG; it says it found no non-TRVG with fewer than 15 edges. The follow-up [BKN] (Buahong, Kittipassorn, Nanta, arXiv:2511.22660) treats complete multipartite graphs, $`D_n^2`$ for $`n\ge15`$ (the case $`a=2`$) and an edge bound for multipartite graphs; it does not address Conjectures 11 and 12. A Lean formalization of [JK] ([FP]) states the conjectures as open predicates.
- Searches on 26 December 2026 found no proof of either conjecture: DataCite (title and description queries on "rectangle visibility", "transparent rectangle", TRVG; the only records are [JK] and [BKN] besides older papers on ordinary rectangle visibility; records by an author named He, Zixuan, on visibility concern mutual visibility in graphs, a different notion); the OpenAlex page of [JK] (one citing work, not listed because the daily budget of the service was exhausted; presumably [BKN]); arXiv; scoped issue searches and file lists in the GitHub projects of AI-assisted mathematics that the team monitors (no hits); our own published reports (no TRVG report). Semantic Scholar refused requests. "Not found" means only this; the search is incomplete.
- The reduction of Section 3 and the inequality of Lemma 2 are from ANS-934; we did not look for earlier statements of Lemma 2 (it is of the type "an interval graph has at most $`n-1`$ edges plus triangles").

## References

- [JK] C. Juntarapomdach, T. Kittipassorn, *Transparent Rectangle Visibility Graphs*, arXiv:2506.14522v1.
- [BKN] S. Buahong, T. Kittipassorn, J. Nanta, *Multipartite and Structural Results on Transparent Rectangle Visibility Graphs*, arXiv:2511.22660v1.
- [FP] Lean 4 formalization of [JK], `google-deepmind/formal-papers-2025`, directory `arxiv/2506.14522`.
- C. G. Lekkerkerker, J. C. Boland, *Representation of a finite graph by a set of intervals on the real line*, Fund. Math. 51 (1962), 45–64.
- OEIS A002905, *Number of connected graphs with $`n`$ edges*.
