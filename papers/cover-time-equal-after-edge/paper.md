# Adding an edge can leave the cover time unchanged

2026-12-26 (version 1)

> **Status.** AMR-2026-131. Written by AI (Claude); not peer reviewed; no human has checked it. One review by another AI (OpenAI Codex, [ANS-912](../../reviews/ANS-912-codex-review-cover-time-131.md), not blind) found both theorems and the example with 12 vertices correct; the changes made after it are listed in Section 6 and were not reviewed. Both theorems and the failure of both conjectures are also proved in Lean ([`lean/`](lean/README.md)); Codex compared the Lean statements with the report ([ANS-920](../../reviews/ANS-920-codex-lean-fidelity-131.md) for Theorem 2, [ANS-949](../../reviews/ANS-949-codex-lean-fidelity-131-family.md) for Theorem 1) and found them adequate. Novelty is not claimed.

## Abstract

For a connected graph $`G`$ let $`t_{\rm cov}(G,s)`$ be the expected time for simple random walk from $`s`$ to visit every vertex. Si conjectured that adding a missing edge always changes this number, for every start, and also always changes its maximum over the starts. Both conjectures are false. In the path with 15 vertices, join the two neighbours of the middle vertex: from the middle vertex the cover time is $`245`$ before and after, and this is the maximum over the starts in both graphs. For the first conjecture we give an infinite family of trees, with a short proof by hand, and a tree with only 12 vertices. Both theorems are also proved in Lean.

## 1. Statement

All graphs are finite, simple and connected, with unit edge weights. Write $`t_{\rm cov}(G)=\max_s t_{\rm cov}(G,s)`$. The following are Conjectures 6.2 and 6.3 of [S]: for every $`G`$, every nonadjacent pair $`u,v`$ and every $`s`$,

```math
t_{\rm cov}(G+uv,s)\ne t_{\rm cov}(G,s),\qquad\text{and}\qquad t_{\rm cov}(G+uv)\ne t_{\rm cov}(G).
```

For $`R\ge2`$ and $`\ell\ge0`$ let $`T_{R,\ell}`$ be the tree with a centre $`c`$ and three legs $`a_1\dots a_R`$, $`b_1\dots b_R`$ and $`c_1\dots c_\ell`$ (paths attached to $`c`$ at $`a_1`$, $`b_1`$, $`c_1`$). Let $`s=c_\ell`$ be the end of the third leg, and $`s=c`$ if $`\ell=0`$. The added edge is $`a_1b_1`$.

**Theorem 1.** We have $`t_{\rm cov}(T_{R,\ell},s)=\ell^2+3\ell R+5R^2`$ and

```math
t_{\rm cov}(T_{R,\ell}+a_1b_1,\,s)-t_{\rm cov}(T_{R,\ell},\,s)=\frac{R-7-4\ell}{3}.
```

So for every $`\ell\ge0`$ and $`R=4\ell+7`$ the two cover times from $`s`$ are equal, and the first conjecture fails for infinitely many graphs.

**Theorem 2.** Let $`G=T_{7,0}`$, the path with 15 vertices. Then $`t_{\rm cov}(G)=t_{\rm cov}(G+a_1b_1)=245`$, attained at the middle vertex in both graphs. So the second conjecture fails.

## 2. Proof of Theorem 1

Let $`G`$ be $`T_{R,\ell}`$ or $`T_{R,\ell}+a_1b_1`$. The walk from $`s`$ reaches $`c`$ after expected time $`\ell^2`$ and has then visited the whole third leg. Let $`\sigma`$ be the time, counted from this moment, at which the walk first visits $`a_R`$ or $`b_R`$. By the symmetry that exchanges $`a_j`$ and $`b_j`$ we may assume it is at $`a_R`$. It has visited $`a_1,\dots,a_R`$. To finish it must still visit $`b_R`$, and on the way it visits all $`b_j`$. So the remaining time is the hitting time of $`b_R`$ from $`a_R`$, and

```math
t_{\rm cov}(G,s)=\ell^2+\mathbb E_c\,\sigma+\mathbb E_{a_R}\tau_{b_R}.
```

*The last term.* By the symmetry it is half of the commute time, that is, the number of edges times the effective resistance between $`a_R`$ and $`b_R`$. Without the added edge this is $`(2R+\ell)\cdot2R`$. With it, the resistance between $`a_1`$ and $`b_1`$ is $`\frac{2\cdot1}{2+1}=\frac23`$ and the total is

```math
(2R+\ell+1)\Bigl(2(R-1)+\frac23\Bigr)=(2R+\ell)\,2R+\frac{-2R-4\ell-4}{3}.
```

*The middle term.* Let $`h(x)`$ be the expected time to reach $`\{a_R,b_R\}`$ from $`x`$, so $`h(a_j)=h(b_j)=:h_j`$, $`h_0:=h(c)`$, $`h_R=0`$. If $`\ell\gt0`$, then from $`c_1`$ the walk returns to $`c`$ after expected time $`2\ell-1`$. The equation at $`c`$ is therefore, in both graphs and also for $`\ell=0`$,

```math
h_0-h_1=\ell+1 .
```

Without the added edge, $`h_j=h_0(1-\frac jR)+j(R-j)`$, so $`h_0-h_1=\frac{h_0}R-(R-1)`$ and $`h_0=R^2+\ell R`$. With the added edge put $`r=R-1`$. On the leg beyond $`a_1`$ in the same way $`h_1-h_2=\frac{h_1}r-(r-1)`$. At $`a_1`$, with neighbours $`c,b_1,a_2`$, the equation $`3h_1=3+h_0+h_1+h_2`$ gives $`h_1-h_2=3+(h_0-h_1)=\ell+4`$. (For $`r=1`$ read $`h_2=0`$.) Hence $`h_1=r(r+3+\ell)`$ and

```math
h_0=r(r+3+\ell)+\ell+1=R^2+\ell R+(R-1).
```

*Sum.* Without the edge, $`\ell^2+(R^2+\ell R)+(4R^2+2\ell R)`$ as claimed. The edge changes the middle term by $`R-1`$ and the last by $`-\frac{2R+4\ell+4}3`$; the sum is $`\frac{R-7-4\ell}3`$. $`\blacksquare`$

The two effects are visible here. The edge delays the first visit to an end and shortens the crossing from one end to the other. The sign of the change is negative for $`R\lt4\ell+7`$ and positive for $`R\gt4\ell+7`$.

## 3. Proof of Theorem 2

Number the path $`0,1,\dots,14`$; the middle is $`7`$ and the added edge is $`\{6,8\}`$. For the path, $`t_{\rm cov}(G,s)=14^2+s(14-s)`$ (first exit from the interval, then a crossing), with maximum $`245`$ at $`s=7`$. With the edge, the value at $`7`$ is $`245`$ by Theorem 1. We show that all other starts give less.

Let $`G'=T_{R,0}+a_1b_1`$ and start at $`a_j`$, $`1\le j\le R`$. The cover time is the sum of three parts.

- *The time to the first end.* As in Section 2 with $`\ell=0`$, $`h_1=(R-1)(R+2)`$, and on the leg $`h_j=(R-j)(R+j+1)`$.
- *The crossing to the other end:* $`(2R+1)(2R-\frac43)`$, as in Section 2.
- *The centre.* When both ends have been visited, only $`c`$ can be missing. The probability to reach one of the two ends before $`c`$ is $`\frac jR`$: the function with value $`\frac iR`$ at $`a_i`$ and $`b_i`$ and $`0`$ at $`c`$ is harmonic at the other vertices. From $`a_R`$, let $`A`$ and $`B`$ be the probabilities, seen from $`a_1`$ and $`b_1`$, to reach $`b_R`$ before $`c`$. Then $`2A=B`$ and $`2B=A+\frac{1-B}{R-1}`$, so $`A=\frac1{3R-1}`$, and this is also the probability from $`a_R`$. If $`c`$ is missing at the end, the expected time to reach it from there is $`(R-1)^2+2R=R^2+1`$: first to $`b_1`$, then, by the first-step equation at the two symmetric vertices $`a_1,b_1`$, time $`2R`$ to $`c`$.

Together,

```math
t_{\rm cov}(G',a_j)=(R-j)(R+j+1)+(2R+1)\Bigl(2R-\frac43\Bigr)+\frac{j\,(R^2+1)}{R(3R-1)}\qquad(1\le j\le R).
```

For $`R=7`$ this is $`246-j^2-\frac{9j}{14}`$, which decreases in $`j`$ and is $`245-\frac9{14}`$ for $`j=1`$. $`\blacksquare`$

The values, which were also computed exactly by two programs, are

| start | 0, 14 | 1, 13 | 2, 12 | 3, 11 | 4, 10 | 5, 9 | 6, 8 | 7 |
|---|---|---|---|---|---|---|---|---|
| path | 196 | 209 | 220 | 229 | 236 | 241 | 244 | 245 |
| with the edge | 385/2 | 1443/7 | 3049/14 | 1592/7 | 3291/14 | 1685/7 | 3421/14 | 245 |

For $`\ell=1,2,3`$ and $`R=4\ell+7`$ the start $`s`$ is not the worst one, and the maxima over the starts differ (exact computation). We know only this one counterexample to the second conjecture.

## 4. Smaller cases and searches

**A tree with 12 vertices.** Take the tree with centre $`0`$ and legs $`1,4,7,9,11`$; $`2,5,8,10`$; $`3,6`$. Add the edge $`\{0,4\}`$. From $`s=11`$, the end of the longest leg, the cover time is $`\frac{347}3`$ in both graphs (exact computation; the review contains a verification by hand). The maxima over the starts differ.

The rest of this section is floating-point search (`programs/small_cases.sh`) and proves nothing about the cases without equality.

| graphs with one added edge | pairs (graph, edge) | equality for some start | equality of the maxima |
|---|---|---|---|
| all connected graphs with 9 vertices | 10,227,088 (isomorphic copies included) | none | none |
| all trees with 8 to 14 vertices | 378,763 | only the tree above | none |
| all paths with 3 to 166 vertices, every edge | 47,250,409 triples (graph, edge, start), one orientation of each edge up to reflection, with all starts; the edge joining the two ends is left out, since the cycle always has the smaller cover time | only Theorem 2 | only Theorem 2 |

Equality means a relative difference below $`10^{-10}`$. The cases with a difference below $`10^{-7}`$ (graphs with 9 vertices, paths) or $`10^{-6}`$ (trees), 215 in all, were computed again in exact arithmetic; only the two examples of this report are equalities. The smallest relative difference for 9 vertices is $`1.0\cdot10^{-9}`$. The same search over all graphs with 8 vertices (360,793 pairs) found no equality either; its near-equal cases were not computed again. So we expect, but have not proved, that the smallest counterexample to the first conjecture has 10, 11 or 12 vertices, and that the smallest one to the second has between 10 and 15.

## 5. The Lean proof

The folder `lean` contains proofs of Theorems 1 and 2 in Lean 4 with Mathlib, in two files that do not depend on each other. They have no `sorry` and no `native_decide`. The command `#print axioms` lists only `propext`, `Classical.choice` and `Quot.sound`. The walk is a probability measure on sequences of vertices, and the cover time is an expected value for this measure, not the solution of a system of equations.

In `CoverTime.lean`:

| Statement here | Lean (namespace `CoverTime`) | Remark |
|---|---|---|
| $`t_{\rm cov}(G,s)`$ | `srw`, `coverTime`, `tcov` | `isSRW_srw` shows that `srw` is simple random walk |
| table, first row | `path_tcov` | $`14^2+s(14-s)`$ |
| table, second row | `edge_tcov` | the values multiplied by 28 are the list `edgeValues` |
| Theorem 2 | `iSup_tcov_path`, `iSup_tcov_edge` | both maxima are 245 |
| | `path_tcov_seven`, `edge_tcov_seven` | the value from the middle vertex is 245 |
| Conjecture 6.2 of [S] is false | `not_conjecture_6_2` | |
| Conjecture 6.3 of [S] is false | `not_conjecture_6_3` | |

In `CoverTimeFamily.lean`, for all $`R\ge2`$ and $`\ell\ge0`$:

| Statement here | Lean (namespace `CoverTimeFamily`) | Remark |
|---|---|---|
| $`T_{R,\ell}`$, $`a_1`$, $`b_1`$, $`s`$ | `spider`, `vA`, `vB`, `start` | |
| Theorem 1, the value for the tree | `tcov_spider` | $`\ell^2+3\ell R+5R^2`$ |
| Theorem 1, the difference | `tcov_spider_edge`, `tcov_diff` | $`\frac{R-7-4\ell}3`$ |
| equality | `tcov_eq_iff` | exactly for $`R=4\ell+7`$ |
| infinitely many counterexamples to Conjecture 6.2 | `counterexample`, `infinitely_many_counterexamples` | one with $`9\ell+15`$ vertices for every $`\ell`$ |

**Not formalized:** the formula of Section 3 for general $`R`$, the tree with 12 vertices, and the searches of Section 4. The Lean proofs do not follow Sections 2 and 3. For Theorem 2, Lean checks a table of $`8\times15`$ expected remaining times for each of the two graphs; for Theorem 1, it checks an explicit solution of the one-step equations, which is quadratic in the distance from the centre along each leg, with a separate value at the centre. A second instance of Claude built both files again without errors. Two reviews by OpenAI Codex compare the Lean statements with this report and with the two conjectures, by reading: [ANS-920](../../reviews/ANS-920-codex-lean-fidelity-131.md) on `CoverTime.lean` finds them adequate, and [ANS-949](../../reviews/ANS-949-codex-lean-fidelity-131-family.md) on `CoverTimeFamily.lean` does so too.

## 6. Checks, review, prior work, origin

**Checks.** `visited_sets.py` solves the linear equations over pairs (visited set, position) in exact arithmetic. `inclusion_exclusion.py` shares no code with it and uses another principle: the cover time is the alternating sum over nonempty $`A`$ of the expected hitting times of $`A`$. It first reproduces the values that [S] prints for the star $`K_{1,3}`$ with and without a chord. Both programs give the table of Section 3; the second also gives the example with 12 vertices. As a control, the path with 13 vertices gives $`180`$ and $`\frac{539}3`$, which differ. `family.py` confirms Theorem 1 exactly for 22 pairs $`(R,\ell)`$, with equality exactly at $`R=4\ell+7`$. `table_formula.py` confirms the formula of Section 3 for every start and $`2\le R\le10`$.

**Review.** [ANS-912](../../reviews/ANS-912-codex-review-cover-time-131.md) is a review by OpenAI Codex of the first text, not blind. It finds both theorems and the example with 12 vertices correct, with its own exact program for all starts. It also recomputed the 215 near-equal comparisons of Section 4 exactly and found the same equalities. It reported that the searches of Section 4 could not be repeated from the files of the first text, and one unclear phrase. After the review we made these changes: the proof of Theorem 2 by hand in Section 3, which is taken from the review (the first text used the computed table); the scripts and data for Section 4, and an error in `treescan.c` at the end of the input that did not change the output; the wording of the row on paths; the condition $`\ell\gt0`$ in Section 2; and Section 5. These changes were not reviewed.

**What [S] had checked.** By Theorem 6.4 of [S] there is no equality for graphs with at most 7 vertices and for trees with 8 or 9 vertices. This agrees with our searches.

**Not addressed.** The other question that [S] leaves open, on nonlocality for graphs of equal order, is not touched here.

**Prior work.** Searches on 26 December 2026 in DataCite (also by author name for frequent authors of such notes), arXiv and several GitHub repositories of AI-produced proofs found no answer to the two conjectures. Entries on the same paper in one of these repositories concern its Theorem 4.1. Semantic Scholar lists one citing paper, [H]; it cites [S] twice, for other matters, and does not treat the conjectures. The list in OpenAlex could not be read (request limit). "Not found" means only that.

**Origin.** Problem selection, search, proof of Theorem 1, programs, Lean and text: Claude (Anthropic). Review and the proof by hand of Theorem 2: Codex (OpenAI).

## References

- [S] I. M. Si, *Nonlocality of Cover-Time Changes Under Edge Addition*, arXiv:2608.27474 (version 1 read).
- [H] *How Hard Is It to Compute Cover Time?*, arXiv:2610.38998 (version 2 read, only the places that cite [S]).
