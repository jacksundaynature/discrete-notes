# Exact metric dimension throttling on paths and cycles

2026-12-27 (version 1)

> **Status.** AMR-2026-309, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Written proof. The computations are supplementary. A separate session of OpenAI Codex ([ANS-1730](../../reviews/ANS-1730-codex-review-AMR-2026-309.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The reviewer reproduced all subset, budget and cost comparisons and identified a bibliographic error. A second OpenAI Codex session checked the corrected bibliography and proofs. It independently reproduced the fixed-radius minima and optimized costs through order 12 and verified the sample size for the larger test. It did not rerun the large-order comparison. The journal and singleton clarifications and the other publication edits were not reviewed again. The fixed-radius vertex formulas also appear in [Geneson and Yi, Theorems 5.12 and 5.16](https://arxiv.org/pdf/2106.08303#page=9). The edge and mixed arguments build on [1, Theorems 6.3 and 7.3]. The question is taken from the preprint. The full conclusion of the journal article was not checked. See the [publication record](https://scholarworks.sjsu.edu/faculty_rsca/6999/) for [3]. No human has checked anything. There is no formal proof and no novelty claim.

## Question and conventions

Brimkov et al. ask for the exact standard, edge and mixed throttling numbers on paths and cycles [1, §8, p. 27]. We give all six values for each of two lower limits on the radius.

A landmark is a vertex $`z`$. At integer radius $`r`$ its reading on an object $`X`$ is $`\min\{r+1,\min_{u\in X}d(z,u)\}`$, where $`d`$ is graph distance. Objects are singleton vertices for standard resolution, endpoint pairs for edge resolution and both together for mixed resolution. A set of landmarks resolves the family if every two distinct objects have different reading vectors. We follow the distinct-pair formulation preceding Definition 1.5 of [1]. We allow all vertices as landmarks, as in the proof of Proposition 7.2 there. The empty set resolves exactly when there is at most one object, since all its vectors are empty.

Throttling minimizes the number of landmarks plus $`r`$ over integer radii $`r\ge s`$. Definitions 1.1–1.3 and 1.5 of [1] use $`s=1`$. The journal version [3, Definitions 1–3 and 5] uses $`s=0`$ for all three variants. Radius zero also occurs in the proof of Proposition 6.5 of [1].

## Exact values

For $`N\ge2`$ define

```math
a=\left\lceil\frac{\sqrt{6N+3}-3}{6}\right\rceil,\qquad
H_c(N)=2a+\max\left\{s,\left\lceil\frac{N-1+ca}{3a}\right\rceil-1\right\},
\qquad L(N)=1+\max\{s,N-2\}.
```

**Theorem.** For the path of order $`n\ge2`$ and the simple cycle of order $`n\ge3`$ the minimum costs are as follows. The path edge entry applies from $`n=3`$. On $`P_1`$ every family has at most one object, as does the edge family on $`P_2`$. In these cases zero landmarks and radius $`s`$ give the minimum $`s`$.

| Objects | Path | Cycle |
|---|---|---|
| Vertices | $`\min\{L(n),H_1(n)\}`$ | $`H_1(n)`$ |
| Edges | $`\min\{L(n-1),H_0(n-1)\}`$ | $`H_0(n)`$ |
| Mixed | $`\max\{2+s,\lceil2\sqrt{n-1}\rceil\}`$ | $`3+s`$ if $`n=3`$, otherwise $`\max\{4,\lceil2\sqrt n\rceil-1\}`$ |

For positive radii the fixed-radius standard values on nontrivial paths and cycles are known [2, Theorem 3.1 and Corollary 3.2], also stated in [1, Theorems 5.11–5.12]. To compare, put $`D=3r+2`$ and write $`n=jD+u`$ with $`0\le u<D`$. The path capacities below for $`2j`$ and $`2j+1`$ landmarks are $`1+jD`$ and $`1+jD+r+1`$. Thus the path minimum is $`2j`$ for $`u\le1`$, $`2j+1`$ for $`2\le u\le r+2`$ and $`2j+2`$ otherwise. On cycles take the larger of two and this path minimum. This agrees with [2, Theorem 3.1 and Corollary 3.2] on their common nontrivial domain. For $`P_1`$, the introduction of [2] specifies a nonempty truncated resolving set and Theorem 3.1 gives one. Definition 2.1 omits the nonemptiness requirement. Under our distinct-pair convention the empty set suffices.

The proof of Theorem 6.3 in [1] bounds individual gaps for edges. The exact count below allows only one unseen object across **all** gaps, handles path ends, and proves attainability. For example, with radius one and four landmarks, alternating cycle gaps of lengths five and two satisfy the individual edge bounds but leave two edges with identical reports. The maximum cycle order is thirteen, attained with gaps five, two, four and two.

## Vertices and edges at a prescribed radius

Write $`c=1`$ for vertices and $`c=0`$ for edges. Let $`N`$ count the objects, so $`N=n`$ except that a path has $`n-1`$ edges. Put $`b=r+1`$ and $`q=b-c`$. We claim a budget of at most $`m`$ landmarks suffices exactly when

```math
N\le 1+mb+\lfloor m/2\rfloor q,
```

with the additional requirement $`m\ge2`$ on a cycle. Zero landmarks give precisely the path cases $`N\le1`$. On a cycle a reflection fixing a single landmark, or fixing two antipodal landmarks individually, exchanges the two neighbors and the two incident edges at that landmark. Hence neither placement resolves either family.

### Which sets work?

For a nonempty set, measure gaps between successive landmarks in edges, including the closing gap on a cycle. On a path include the two tails from its ends to the outermost landmarks. Mark a gap if it exceeds $`b`$ and a tail if it is positive. Apart from the cycle exclusions above, resolution is equivalent to two conditions.

1. At most one object is unseen, meaning that every reading on it is $`b`$.
2. No two marked intervals meet at a landmark.

Two unseen objects have identical vectors. In a gap of length $`d`$ there are $`d-c`$ objects, counting only interior vertices in the vertex case. From each end the first $`q`$ of these, or all if fewer, are within radius $`r`$. Any route to a landmark must hit a boundary landmark first. Thus the gap contributes $`\max(0,d-b-q)`$ unseen objects since $`c+2q=b+q`$. A tail of length $`e`$ similarly contributes $`\max(0,e-q)`$. Landmark vertices are seen and these counts are disjoint.

If two marked intervals meet at $`A`$, consider its two neighboring vertices or its two incident edges. Their readings at $`A`$ agree. To reach any other landmark, a route must traverse a marked gap of length at least $`b+1`$, saving at most one step by starting at a neighbor of $`A`$. A tail has no further landmark. Thus every other reading is $`b`$, proving necessity of condition 2.

Conversely, suppose two objects have equal vectors. By condition 1 some landmark $`A`$ sees both. View vertices as points and edges as midpoints on the path or circle with unit edge lengths. A midpoint has geometric distance half a unit more than the edge reading before truncation. The two points therefore lie in opposite directions at equal distance $`x`$ from $`A`$. Write $`h=(1-c)/2`$, so $`1-h\le x\le r+h`$. Both sides are occupied, so neither side can be a zero tail. By condition 2 at least one incident interval is an unmarked gap, giving another landmark $`B`$ within $`b`$ steps. On a cycle choose a nearest other landmark, necessarily at distance strictly below half the circumference by the exclusions.

If $`k=d(A,B)`$, then $`1\le k\le b`$. The point on that side lies within $`\lvert k-x\rvert`$ of $`B`$, and

```math
k-x\le b-(1-h)=r+h,\qquad x-k\le r+h-1.
```

Thus $`B`$ sees that object. On a line only $`A`$ is equidistant from the two points. On a circle the only such positions are the two arc midpoints, $`A`$ and its antipode, since equal shortest routes in opposite directions bisect an arc. Hence the two true distances at $`B`$ differ, and at least one reading is below the cap. This proves sufficiency.

### Maximum length and construction

On a cycle with $`m`$ landmarks, at most $`\lfloor m/2\rfloor`$ gaps are marked. By the unseen counts, each gap gets $`b`$ units, each marked gap gets $`q`$ more, and at most one extra unit is available in total. On a path with $`m\ge1`$ landmarks, the $`m+1`$ intervals in order have at most $`\lceil(m+1)/2\rceil`$ marks. Tails start at zero, and the object count is the total length plus $`c`$. Thus

```math
N\le c+(m-1)b+\lceil(m+1)/2\rceil q+1
=1+mb+\lfloor m/2\rfloor q.
```

These bounds increase with the budget. For a positive path budget or a cycle budget of at least two, suppose the bound holds. If $`m>n`$, take every vertex. Each object is then identified by the coordinates with reading zero. Otherwise use the following lengths.

* On a path start all gaps at $`b`$ and tails at zero. Add $`q`$ to the first, third and subsequent odd intervals, starting with the left tail. Add one more to the left tail.
* On a cycle with $`m\ge3`$ start all gaps at $`b`$. Add $`q`$ to gaps $`2,4,\ldots,2\lfloor m/2\rfloor`$ and one more to gap two.

In both constructions only the selected intervals can be marked. They are nonconsecutive, and the extra unit gives exactly one unseen object, even when $`q=0`$. Shortening one unit at a time down to one per gap and zero per tail can only remove marks and decrease unseen counts. This realizes every required smaller length down to $`m-1`$ on paths and $`m`$ on cycles.

For two cycle landmarks use gaps $`d=\max\{1,n-b-q-1\}`$ and $`n-d`$. The bound on $`n`$ gives $`d\le b`$, and $`n-d\le b+q+1`$. If $`d=1`$ the second gap is larger since $`n\ge3`$, and otherwise it equals $`b+q+1>b`$. This avoids antipodes and completes the claim.

## Minimizing the standard and edge costs

For $`N\ge2`$ on a path the one-landmark bound $`N\le1+b`$ gives $`L(N)`$. The capacity with $`m`$ landmarks is $`1+cm+\lfloor3m/2\rfloor q`$. At odd $`m=2j+1\ge3`$ decrease the budget by one and increase the radius by one. The gain in capacity is $`3j-q-c`$, nonnegative if $`q\le2`$. For $`q\ge3`$ increasing the budget by one and decreasing the radius by one is also allowed since $`r-1\ge s`$. Its gain is $`2q-3j-3+c`$. For this second case the two gains sum to $`q-3\ge0`$, so one move has nonnegative gain. Thus any feasible odd budget of at least three can be replaced by an even one without increasing cost. Budgets above the order are allowed since they only impose an upper limit.

With $`m=2j`$, $`j\ge1`$, the bound becomes $`N-1\le 3j(r+1)-cj`$. Solving for the integer radius, the least cost is the larger of $`2j+s`$ and the ceiling of

```math
f(j)=2j+\frac{N-1}{3j}+\frac c3-1.
```

Since $`f(j+1)-f(j)=2-(N-1)/(3j(j+1))`$, its first minimum occurs at the least positive $`a`$ with $`6a(a+1)\ge N-1`$, as displayed above. Taking ceilings preserves a minimum there. If $`a=1`$ the other term is also minimized there. Otherwise $`(N-1)/(3a)>2(a-1)\ge2`$, so $`f(a)>2a+1+c/3\ge2a+s`$. This proves the formula for $`H_c`$.

## Mixed resolution

For $`n\ge2`$ on a path and $`n\ge3`$ on a cycle the exact minimum sizes are

```math
1+\left\lceil\frac{n-1}{b}\right\rceil
\quad\text{and}\quad
\max\left\{3,\left\lceil\frac n b\right\rceil\right\},
```

respectively. To distinguish $`u`$ from $`uv`$, a landmark must be strictly closer to $`v`$ than to $`u`$ and within $`r`$ of $`v`$. For a leaf $`v`$ with neighbor $`u`$, only $`v`$ works, so both path endpoints are required. A cycle needs at least two landmarks by reflection and the empty-vector test. In a gap from $`A`$ to $`B`$ of length $`d`$, take $`u=A`$ and $`v`$ the first vertex towards $`B`$. A shortest path from $`v`$ to such a landmark avoids $`A`$, since going through $`A`$ would make $`v`$ farther away. With no landmark inside the gap it must reach $`B`$ first, using $`d-1`$ steps to get there. Hence $`d\le b`$. On a cycle, if $`d>n/2`$, the other arc from $`A`$ to $`B`$ takes at most $`d-1`$ steps. Following it and then the same suffix would contradict strict closeness. Thus $`d\le n/2`$. Two cycle landmarks would have to be antipodal and fail. Summing proves the lower bounds.

Choose the indicated number of landmarks with gaps differing by at most one, including both path endpoints. Divide the total length by the number of gaps, using the quotient plus one for as many gaps as the remainder and the quotient elsewhere. The indicated counts are at most $`n`$, so gaps are positive. All gaps have length at most $`b`$, and on a cycle at most $`\lceil n/3\rceil\le\lfloor n/2\rfloor`$. There are no marks or unseen objects. The two single-family criteria already separate vertices from vertices and edges from edges. Each gap is a shortest path, as is each of its subpaths. For the edge joining positions $`i`$ and $`i+1`$ in a gap of length $`d`$, the boundary landmarks therefore read $`i`$ and $`d-1-i`$, both at most $`r`$. A vertex with the same readings would have true distances summing to less than $`d`$, violating the triangle inequality.

For a path put $`x=m-1`$, $`y=r+1`$. For a fixed sum, moving one unit from the larger part to the smaller increases the product whenever they differ by at least two. At cost $`t=x+y\ge2+s`$, the largest product is $`\lfloor t^2/4\rfloor`$, by balancing with the larger part assigned to $`y`$. It must reach $`n-1`$.

For a cycle put $`x=m`$, $`y=r+1`$, so $`x+y=t+1`$ and the product must reach $`n`$. At $`t\ge4`$ balancing with the larger part assigned to $`x`$ respects $`x\ge3`$ and $`y\ge1+s`$. At smaller cost the only possibility is $`t=3`$, $`s=0`$, $`x=3`$, $`y=1`$, which reaches only the triangle. Each product test uses a budget, so a split reaching the target gives cost at most $`t`$ even if the budget exceeds the order. For integers $`w,D\ge1`$, $`\lfloor w^2/4\rfloor\ge D`$ exactly when $`w\ge\lceil2\sqrt D\rceil`$. Applying this with $`w=t`$ and $`w=t+1`$, respectively, proves the mixed row and completes the theorem.

## Finite checks

These are numerical checks of the preceding proof. For both families through order 12 and $`0\le r\le n`$, the programs compared every subset with the interval conditions and all budgets from zero to $`n+1`$ with the predicted minima. All 589,776 subset decisions and 5,394 budget decisions agreed. A separate radius search using the capacities agreed with the closed costs in 101,652 cases, covering all orders through 5,000 and selected transition neighborhoods through 376,504. Five false placements and four false costs were rejected. The [README](README.md) specifies the ranges and controls.

## References and scope

1. B. Brimkov et al., [Throttling for metric dimension and its variants](https://arxiv.org/pdf/2510.00530#page=27), arXiv:2510.00530v1, §§1, 5–8.
2. R. C. Tillquist, R. M. Frongillo and M. E. Lladser, [Truncated Metric Dimension for Finite Graphs](https://arxiv.org/abs/2106.14314), arXiv:2106.14314v1, §3.
3. B. Brimkov et al., [*Throttling for metric dimension and its variants*](https://www.sciencedirect.com/science/article/abs/pii/S0304397526001623), **Theoretical Computer Science 1073** (22 May 2026), 115903.

The question refers to the preprint [1]. Reference [14] of [1] lists a five-author journal article by R. M. Frongillo, J. Geneson, M. E. Lladser, R. C. Tillquist and E. Yi, [*Discrete Applied Mathematics* **320** (2022), 150–169](https://scholarworks.sjsu.edu/faculty_rsca/3346/). The theorem numbers in our comparison refer to the three-author preprint [2]. We checked the relevant preprint passages and the bibliography of [1]. We did not read the full journal articles, investigate their version histories or repeat the earlier literature search. Exhaustive subset testing stops at order 12.

## Changes

2026-12-27 (version 1). Corrected the authors of [2] and removed its identification with reference [14] of [1]. Made the residue comparison, collision arguments, constructions and integer minimization explicit. Retained all six formulas for both radius conventions.
