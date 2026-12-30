# Five lines suffice in rank three with no six-point arc

2026-12-27 (version 1)

> **Status.** AMR-2026-417, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The upper bound uses a computer-assisted exterior lemma. The example gives the lower bound. Nothing in Lean. A separate OpenAI Codex session ([ANS-3392](../../reviews/ANS-3392-codex-review-AMR-2026-417.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer independently reproduced all four histograms and checked the exterior argument. The publication edits received no further referee review. Van der Pol, Walsh and Wigal bound the exterior of long lines. The overlap with Yiming Liu’s density result could be assessed only from its indexed abstract. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## 1. Question and result

Jorn van der Pol, Zach Walsh and Michael C. Wigal [1, Problem 7.4, §7.2, p. 21] ask

> Find the maximum 2-covering number for rank-3 matroids with no $`U_{3,t}`$-restriction.

Write $`f(t)`$ for this maximum. The 2-covering number $`\tau_2`$ is the minimum number of sets of rank at most two whose union is the ground set.

**Theorem (proved with a finite computation).** $`f(6)=5`$. Five lines always suffice, and the projective plane of order three with one extra point needs all five. The general maximum remains undetermined here.

We work with finite matroids. Delete loops and retain one representative per parallel class. Covers restrict to the representatives and lift by including entire classes and all loops. A uniform restriction of rank three uses distinct nonloop classes, and parallel substitutions preserve it.

In a simple rank-three matroid each pair determines a unique line, its rank-two closure. Distinct lines meet in at most one point. Every set of rank at most two extends to a line. An **arc** is a set with no three collinear, so an arc of size $`t\ge3`$ induces exactly $`U_{3,t}`$. We also cover subsets by the original lines, allowing singletons. Conversely, proper lines covering every pair exactly once define a simple rank-three matroid. Declare all sets of size at most two and all noncollinear triples independent. For augmentation from a pair to a triple, the triple has a point off the pair's line. Smaller augmentation steps are immediate.

## 2. Three preliminary bounds

**No five-point arc.** Four lines suffice. We give the argument of [1, Lemma 6.4]. Suppose two lines have respectively at least four and at least two points outside each other. If a point lies off their union, take it with two points of the second line outside the first. Of the three joining lines only two can meet the first line outside the second. We can add two points of the first line to make a five-point arc, a contradiction. Thus such a pair covers the space.

Assume no such pair exists. A line of size at least five leaves at most one point outside, by joining any two outside points. Otherwise suppose a point is on five distinct lines. Take one further point from each. A four-point arc among the representatives would extend by the original point. So the five contain a collinear triple. If its line contains just three representatives, the other two with two of the triple form a four-point arc by avoiding the intersection with their join. Thus four representatives lie on a line, and joining the fifth to the original point gives the excluded pair. Every pencil therefore has at most four lines, which cover the space. Rank at most two requires at most one set.

**At most ten points with no six-point arc.** Four lines suffice. While at least six points remain, remove a line containing at least three remaining points. Two steps leave at most four points. Stopping earlier leaves at most five, coverable in pairs with a possible singleton.

**Lines of size at most three.** Assume there is no six-point arc. If there is no five-point arc we are done. Fix a five-point arc $`A`$. Every outside point lies on a secant (a line joining two arc points), and each of the ten secants carries at most one outside point. With at least thirteen points there must be at least six outside points on exactly one secant each, since eight or more outside points using ten secants allow at most two extra incidences.

Mark the corresponding pairs as edges of a graph on $`A`$ with $`m\ge6`$ edges and degrees $`d_v`$. For two edges $`ij,ik`$ the associated outside points together with $`A\setminus\{i\}`$ must contain a collinear triple. It uses both outside points, by uniqueness of their secants, and a vertex other than $`i,j,k`$, by uniqueness of the line through a pair. At each vertex $`v`$, the $`d_v`$ incident outside points are already on lines of size three through $`v`$ and another arc point. The remaining outside points associated with edges can only be paired disjointly through $`v`$. Consequently

```math
\sum_v \binom{d_v}{2} \le \sum_v \left\lfloor\frac{m-d_v}{2}\right\rfloor \le 3m/2.
```

For $`m\ge7`$, Cauchy gives a left side at least $`2m^2/5-m>3m/2`$. For $`m=6`$ the minimum is nine, attained only by degrees $`3,3,2,2,2`$ by balancing, and then the middle sum is eight. Thus there are at most twelve points. Greedy removal of triples now uses at most three lines followed by two pairs, or at most two lines followed by three pairs.

## 3. A long line and a five-point arc

**Exterior lemma (computer-assisted).** Let $`L`$ be a longest line of size at least four in a simple rank-three matroid without a six-point arc. If a five-point arc $`A`$ lies outside $`L`$, then at most five further points lie outside $`L`$.

**Reduction.** Mark $`s=\min(5,\lvert L\rvert)`$ points on $`L`$. The marks and $`A`$ form the core. For each mark record the pairs of $`A`$ whose secants pass through it. This row is a matching of size one or two. An empty row would extend $`A`$, and two pairs sharing a vertex would violate uniqueness of their line. No pair occurs in two rows. For every $`v\in A`$, at most one row loses all its pairs upon deletion of $`v`$, since two such marks together with $`A\setminus\{v\}`$ would form a six-point arc. These tests cover all possible six-point arcs in the core. Take as core lines the marked line, each recorded pair with its mark, and every pair still uncovered as a two-point line.

For each additional point $`x`$ outside $`L`$ record the core lines whose extensions contain $`x`$. Call this collection its **profile**. Its lines are pairwise disjoint on the core, since two distinct lines through $`x`$ cannot share a core point. The profile omits the marked line and contains a secant of $`A`$, or else $`A\cup\{x\}`$ would be an arc. Enumerate every such collection. Retain it exactly when each five-point arc of the core contains two points of some selected line. This tests all six-sets containing $`x`$ and five core points.

Two distinct extra points cannot share two selected lines. When $`s=4`$ they cannot even share one selected three-point line, since the longest line has size four. The computation also checks that every retained profile selects at least two lines or consists of a single three-point line with $`s=4`$. Hence profiles cannot repeat.

**Pair test.** Make a graph on the retained profiles. First apply the shared-line exclusions above to $`x,y`$. Consider every four-point arc $`T`$ of the core meeting each line selected by either profile in at most one point. The six points $`T\cup\{x,y\}`$ require a triple containing both $`x,y`$.

- If they share a selected line, every such $`T`$ must meet it.
- Otherwise their join contains at most one core point. If any such $`T`$ exists, all of them must have a common point unused by both profiles. Indeed a point already on a selected line through $`x`$ would force $`y`$ onto that line, and conversely.

Join profiles passing these tests. The actual extra points give a clique, since each pair meets these necessary conditions. The graph allows the choices for different pairs to be mutually inconsistent, which can only increase the upper bound.

**Finite check (numerical).** The table counts configurations by the largest clique in their graph. The first program takes the lexicographically least sorted list of rows under all permutations of the arc. The second fixes a distinguished two-pair row to $`01,23`$ and lists every unordered collection of the other rows on the labelled arc. Such a row exists because the one-pair rows are disjoint. The second program chooses the secants through an extra point first, then assigns unused arc points to distinct available marks or leaves them unassigned. It tests collinear triples by bit masks.

| Enumeration | Marks | Cores | Size 1 | Size 2 | Size 3 | Size 4 | Size 5 | Size at least 6 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| [Permutation minimum](programs/extensions.py) | 4 | 16 | 0 | 0 | 0 | 1 | 15 | 0 |
| Permutation minimum | 5 | 7 | 1 | 4 | 1 | 1 | 0 | 0 |
| [Fixed matching](programs/crosscheck.py) | 4 | 198 | 0 | 0 | 0 | 8 | 190 | 0 |
| Fixed matching | 5 | 122 | 12 | 54 | 24 | 32 | 0 | 0 |

Both programs branch on including a candidate vertex, restricting later choices to its neighbors, or excluding it. This exhausts all cliques. Thus at most five points can be added, proving the lemma.

## 4. Sharpness and conclusion

Take a longest line of size at least four if one exists. Its exterior is covered by four lines by Section 2, using the exterior lemma when there is a five-point arc. Adding the chosen line proves the upper bound. Section 2 already handles maximum line size at most three.

For equality take the projective plane over the field of three elements and add one point whose joins with the old points are all two-point lines. The plane has thirteen points and four points on each line, with four lines through each point, by counting one- and two-dimensional subspaces of a three-dimensional vector space. Suppose the plane contained a five-point arc. The other four arc points would occupy the four lines through any arc point, one per line. Thus every line meeting the arc would meet it twice. The lines through any external point would partition five points into pairs, which is impossible. The three coordinate points and the point represented by $`(1,1,1)`$ form a four-point arc. Thus the enlarged space has arc number five.

The four old lines through a point and one new line cover everything. A four-line cover would use at least one new line. With $`1\le k\le3`$ old lines it covers at most $`1+3k+(4-k)\le11`$ old points, since old lines meet pairwise. With no old lines it covers at most four old points. Hence five lines are necessary. This proves $`f(6)=5`$.

## 5. Sources and scope

1. Jorn van der Pol, Zach Walsh and Michael C. Wigal, [*Turán densities for matroid basis hypergraphs*](https://arxiv.org/pdf/2502.03673v2#page=21), §7.2, Problem 7.4. Lemma 6.4 on p. 19 and the plane above give $`f(5)=4`$. Theorem 6.3 bounds the size after removal of long lines for six forbidden points. Section 3 uses the incidences of individual secants with a longest line to control the remaining cover.

Searches on 2026-12-30 JST covered the paper identifier, question wording, uniform restrictions, six-point arcs and line covers on the web and arXiv, the [matroid archive](https://research.luminaryoddities.org/list/math/matroids), GitHub code and issue searches for the source identifier in [the-omega-institute/trureturing](https://github.com/the-omega-institute/trureturing), [RyGuy108/conjecture-lab](https://github.com/RyGuy108/conjecture-lab), [lefttosolve2/open-math-agents](https://github.com/lefttosolve2/open-math-agents), and web searches targeting OEIS. I found no matching answer in the material inspected. I could read only an indexed abstract of Yiming Liu's [*Exact bounds for rank-three matroid basis densities*](https://doi.org/10.5281/zenodo.23256180). It describes a density result and a cover in high-density cases. I could not check the full text for further results. The search was not exhaustive.

The computation concerns one- and two-point extensions of the stated cores. It does not classify global realizations or extremizers. The general maximum, higher ranks and the real-representable variant are outside the result.

## Changes

Version 1, 2026-12-27. First version. The exact case $`t=6`$ of Problem 7.4 is proved with a finite exterior bound.
