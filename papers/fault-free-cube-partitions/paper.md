# The minimum interface of a fault-free cube partition for five through 2n+1 boxes

2026-12-27 (version 1)

> **Status.** AMR-2026-302, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Written proof. The computations are supplementary. A separate session of OpenAI Codex ([ANS-1705](../../reviews/ANS-1705-codex-review-AMR-2026-302.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The reviewer confirmed the interface law and independently reproduced the side-three counts. The error concerns the suggested floating-area bound in the source. The revision clarifies the layer count and the equality cases and extends the counterexample to every side n ≥ 3. Another separate OpenAI Codex session checked the repairs and independently reproduced all 27 nonzero histogram entries. The final source credit and publication edits were not reviewed again. [Diego Lago Gómez, Theorem 2](https://arxiv.org/pdf/2607.15894v1#page=3) gives the six-box law. [Open problems (4), p. 12](https://arxiv.org/pdf/2607.15894v1#page=12) gives the seven- and eight-box upper bounds and reports the minima 22, 37, 38 and 24 for (n, k) = (3, 7), (4, 7), (4, 8) and (3, 8), respectively. The overlap search had incomplete citation coverage. No human has checked anything. There is no formal proof and no novelty claim.

## 1. Question and result

Partition $`[0,n]^3`$ into $`k`$ closed axis-aligned boxes with disjoint interiors and positive integer side lengths. The fault-free problem allows repeated dimension triples [1, §4]. A **fault plane** is a plane perpendicular to a coordinate axis, strictly between the corresponding faces of the cube, that meets the interior of no box. A partition is **fault-free** if it has no such plane. Let $`I`$ be the total area of internal interfaces counted once. The box surfaces count the exterior once and each interface twice, giving total surface area $`6n^2+2I`$. Write $`I_{\rm ff}(n,k)`$ for the least $`I`$ among fault-free partitions when they exist.

Diego Lago Gómez proved the six-box law and gave upper bounds for seven and eight boxes. He also reported $`I_{\rm ff}(3,7)=22`$, $`I_{\rm ff}(4,7)=37`$, $`I_{\rm ff}(4,8)=38`$ and the exceptional value $`I_{\rm ff}(3,8)=24`$. He conjectured that for fixed $`k`$ and sufficiently large $`n`$ the minimum is $`2n^2+n+k-6`$. We determine the exact range of attainment for $`n\ge3`$ and $`k\ge2`$, and give a direct proof of the exceptional value. [Theorem 2 and §4](https://arxiv.org/pdf/2607.15894v1#page=3) · [Open problems (4), p. 12](https://arxiv.org/pdf/2607.15894v1#page=12)

**Theorem (proved).** For integers $`n\ge3`$ and $`k\ge2`$, every fault-free partition satisfies
```math
I\ge 2n^2+n+k-6.
```
Equality is attainable precisely for $`5\le k\le 2n+1`$. There are no fault-free partitions for $`2\le k\le4`$. Also $`I_{\rm ff}(3,8)=24`$.

Thus for each fixed $`k\ge5`$ the formula holds exactly from $`n=\max(3,\lceil(k-1)/2\rceil)`$ onward among sides at least three. In particular seven boxes give $`2n^2+n+1`$ for every $`n\ge3`$, and eight give $`2n^2+n+2`$ for every $`n\ge4`$.

## 2. Accounting for corners and interior cells

All endpoints are integral. For any box and axis choose a parallel line through the box interior avoiding all transverse face coordinates. The successive intervals on this line have integer lengths and start the tiling at zero. This proves integrality for that box along the chosen axis. Thus every nonintegral internal plane perpendicular to an axis crosses a box interior. It suffices to test the integer cuts.

Work with unit cells, ignoring shared boundaries. Index a unit interval by its lower endpoint, with boundary indices $`0,n-1`$ and interior indices $`1,\ldots,n-2`$. A box **spans** a direction if its interval fills that axis, and **floats** in a direction if its interval touches neither end. No box spans two directions. Such a slab would have an internal face since $`k\ge2`$, and no other box could cross that face without overlapping the slab.

Use the column count of [1, Lemma 8]. Let $`U`$ be the sum of the transverse areas of spanning boxes. Each such box has volume $`n`$ times its transverse area. For each box $`P`$ let $`e(P)`$ sum its projection areas perpendicular to the directions in which it floats. Put
```math
D=n^2-U=\frac{1}{n}\sum_{P\ {\rm nonspanning}}\mathrm{vol}(P),
\qquad E=\sum_P e(P).
```
In each direction count changes of box along the $`n^2`$ unit columns. Each internal unit face is counted once, and the columns through a box in a given direction number exactly its projection area perpendicular to that direction. A spanning column costs zero. Otherwise the two end boxes differ and each additional interval floats, so the column costs one plus the number of floating intervals. Thus
```math
I=3n^2-U+E=2n^2+D+E.
```

Call a spanning box a span. Let $`a`$ count spans containing cube corners, $`t`$ count other spans, and $`f`$ count all boxes missing the corners. Each corner belongs to exactly one box since two boxes there would overlap near it. A box owns two corners if it spans and contains a corner, one if it contains a corner without spanning, and zero exactly when it floats in at least one direction. The $`8-2a`$ corners left by the corner spans thus require as many nonspanning corner boxes. Hence $`a\le4`$ and $`k=8-a+f`$. Put
```math
R=E-f=\sum_{P\ {\rm missing\ corners}}(e(P)-1)\ge0.
```
Consequently $`I-(2n^2+n+k-6)=D+R-(n+2-a)`$. We must prove
```math
D+R\ge n+2-a. \qquad (1)
```
Each floating projection has positive integer area. Thus $`R=0`$ exactly when every box missing the corners floats in exactly one direction, with unit lengths anchored at the boundary in both others. Call it an **edge box**.

We use one counting rule repeatedly. If a box of length $`\ell`$ in $`x`$ floats in a transverse direction, it contributes at least $`\ell`$ to $`e(P)`$. If it also floats in $`x`$, add at least one more. Otherwise it meets at most $`\ell-1`$ interior $`x`$-layers, where the first and last unit layers are excluded. Thus $`e(P)-1`$ pays for every interior $`x`$-layer it meets. Summing over boxes therefore bounds the number of distinct such layer indices by $`R`$.

### Spans missing the corners

Since $`D=n^2-U`$ is integral, any nonspanning box forces $`D\ge1`$. In particular this holds for $`a<4`$. Each span missing the corners floats transversely and contributes at least $`n-1`$ to $`R`$. For $`t\ge1`$ and $`a\ge3`$ this gives strict inequality in (1), using $`D\ge1`$ when $`a=3`$ because two corners remain. For $`t\ge1`$ and $`a=2`$ we again have $`D\ge1`$, and equality needs $`D=t=1`$. Then the nonspanning volume is $`n`$, so $`k\le n+3`$.

For $`a\le1`$ and $`t=1`$ write the transverse sides of the cornerless span as $`u,v`$ with $`u`$ floating. Then
```math
D+R\ge n^2-a(n-1)^2-uv+nv-1>n+2-a,
```
since $`(n-u)v\ge2`$, giving at least $`2n`$ for $`a=1`$ and $`n^2+1`$ for $`a=0`$. For $`a\le1`$ and $`t\ge2`$ we get $`D+R\ge1+2(n-1)`$. Since $`2n-1\ge n+2`$, equality in (1) would require $`n=3,a=0,D=1`$, leaving volume three for eight corner boxes.

Henceforth $`t=0`$. For $`a\le1`$ already $`D\ge n^2-a(n-1)^2>n+2-a`$.

## 3. Two spans

Two parallel spans separate in some transverse coordinate. Perpendicular spans separate in their common transverse coordinate. The separating lengths sum to at most $`n`$ and both remaining transverse lengths are at most $`n-1`$. Thus $`U\le n(n-1)`$, proving (1). Assume equality for the rest of this section. Then $`R=0`$, the separating lengths sum to $`n`$ and both other lengths equal $`n-1`$.

For parallel spans, if the two length-$`n-1`$ intervals touch the same end, the spans fill a slab whose interior boundary gives a fault. If they touch opposite ends, the intervals together cover $`[0,n]`$. A box crossing the separating plane would have to avoid both interval interiors in that coordinate, again impossible.

For perpendicular spans, after symmetries the two boxes are
```math
[0,n]\times[1,n]\times[0,c],\qquad
[1,n]\times[0,n]\times[c,n],\qquad 1\le c<n.
```
Fault-freeness supplies a box crossing $`z=c`$. Its footprint must lie in the intersection of the two free strips, namely $`[0,1]^2`$. Integral positive widths force this entire footprint, and the box occupies both adjacent unit layers there.

**The upper strip.** Suppose $`n-c\ge2`$. The cell indexed by $`(0,1,c)`$ is interior in both $`y`$ and $`z`$. An edge box needs two boundary indices, so by $`R=0`$ the cell's box owns a corner. The lower span prevents extension below $`c`$ and the crossing box prevents extension below $`y=1`$. To own a corner it must therefore reach both $`z=n`$ and $`y=n`$. The upper span confines its width in $`x`$ to one. Thus the box is exactly $`[0,1]\times[1,n]\times[c,n]`$. Exchanging $`x,y`$ and reversing $`z`$ similarly forces $`[1,n]\times[0,1]\times[0,c]`$ if $`c\ge2`$.

If both thicknesses are at least two, only the common column with footprint $`[0,1]^2`$ remains for edge boxes. Each uses at least one distinct interior height, so $`f\le n-2\le2n-5`$. Otherwise take $`c=1`$ by symmetry. Outside the spans and the forced upper strip, the bottom layer has only the row with $`y`$-index zero, and higher layers have only the common column. Thus no edge box floats in $`y`$. Those floating in $`x`$ use distinct interior positions in the bottom row, at most $`n-2`$. Those floating in $`z`$ must use the common column, where the crossing box already covers indices zero and one. Only indices $`2,\ldots,n-2`$ are available as interior positions, at most $`n-3`$ even for $`n=3`$. Hence $`f\le2n-5`$ and $`k=6+f\le2n+1`$.

## 4. Three or four spans

With four spans the corner edges form a perfect matching of the cube vertices. Each direction occurs an even number of times, since the four vertices on a face perpendicular to that direction are paired within the face or matched across it. Thus the multiplicities are four or two plus two. For three spans they are three, two plus one, or one in each direction.

### Parallel spans

Suppose all spans run along $`x`$. Their transverse rectangles leave the same complement of area $`D`$ in every layer. If it were empty, four corner rectangles would tile the square and their full cut would give a fault plane. For three spans the missing corner alone forces $`D>0`$.

Four corner rectangles tiling a square have a full cut [1, Lemma 10]. Indeed, let the bottom widths be $`b,n-b`$ and the top widths $`b',n-b'`$ from left to right. The heights on the left and right measured from below are $`c,d`$, with complementary heights above. The area equation reduces to $`(b-b')(c-d)=0`$, giving the cut.

In every unit layer perpendicular to the spans some box floats transversely. Otherwise all rectangles contain corners, so the only possibility is three spans plus one rectangle filling the fixed complement. The full cut then persists through the cube, since every other box projects inside that complement. The counting rule of §2 gives $`R\ge n-2`$. For four spans this gives $`D+R\ge n-1>n-2`$. For three, $`D=1`$ would itself make the complement a single rectangle at the remaining corner, again giving a cut. Thus for three spans $`D+R\ge n>n-1`$.

### One span along each axis

Each pair separates along its common transverse axis. If needed, reflect $`z`$ to put the $`x`$-span below the $`y`$-span, $`y`$ to put the $`x`$-span below the $`z`$-span in that coordinate, and $`x`$ to put the $`y`$-span below the $`z`$-span in that coordinate. These independent choices put the spans inside
```math
[0,n]\times[0,b]\times[0,c],\quad
[0,p]\times[0,n]\times[c,n],\quad
[p,n]\times[b,n]\times[0,n].
```
Take $`b,c`$ from the first box and $`p`$ from the second. Each parameter is between one and $`n-1`$. The enlarged boxes are disjoint in their interiors. Thus
```math
D\ge n^2-bc-p(n-c)-(n-p)(n-b)=b(n-c-p)+pc.
```
For $`c+p\le n`$ this is at least $`n-1+(p-1)(c-1)`$ by taking $`b=1`$. Otherwise taking $`b=n-1`$ gives $`n-1+(n-1-p)(n-1-c)`$. This proves (1).

At equality $`R=0`$ and no enlargement occurred. The two remaining blocks are
```math
[0,p]\times[b,n]\times[0,c],\qquad
[p,n]\times[0,b]\times[c,n].
```
Indeed, splitting at $`p,b,c`$ leaves precisely these two of the eight products uncovered in their interiors. Their closures share only a point. The open interior of any remaining box is connected and lies in the union of their disjoint interiors, so its closure lies in one block. Each block has just one cube corner. If an edge box floats along an axis, both block lengths perpendicular to that axis must be one. Indeed, if one is larger, step one cell inward in that direction at an interior position along the edge box. The new cell has two interior coordinates, so its box must own the block's corner. By rectangularity it would cover the original cell too. Two pairs of axes share an axis, and corresponding block lengths sum to $`n\ge3`$. Thus at most one block can have two unit sides. Such a block has at most $`n-2`$ interior positions along the remaining axis. Hence $`k\le5+n-2=n+3`$.

### Exactly two spanning directions

Take two $`x`$-spans and one or two $`y`$-spans. Every perpendicular pair must separate in $`z`$. Fixing one member in each group forces all members of the other group to be anchored at the opposite end from that member. After reflection the first group is below and the second above. Within each group the thickness intervals overlap in their interiors, so the widths in $`y`$ below and $`x`$ above start at opposite ends within each pair. Let $`c,d`$ be the maximum thicknesses below and above, and $`g,h`$ the total unused widths in the respective groups. Then $`c+d\le n`$ and
```math
U\le (n-g)c+(n-h)d.
```
Thus $`D\ge n(n-c-d)+gc+hd`$. If $`c+d<n`$ the first term is at least $`n`$. If $`c+d=n`$ and both gaps are positive, the last two terms give at least $`c+d=n`$. Both cases are strict in (1). Otherwise $`c+d=n`$ and we may take $`g=0`$ by exchanging groups if necessary, since a singleton has positive gap.

Equal bottom thicknesses would fill the lower slab and give a fault at $`z=c`$. Thus the shorter span has thickness $`c'<c`$. Write $`b'`$ for its width. Let $`m`$ be the total width of the top spans reaching down to $`c`$. The missing transverse areas give
```math
D\ge b'(c-c')+(n-m)\ge 1+n-m,
```
since each top width short of depth $`d`$ loses at least one per unit width, and uncovered widths lose $`d`$ each.

Fix one $`y`$-cell over the shorter bottom span in the layer just below $`c`$. At every $`x`$-cell under a top span reaching $`c`$, the covering box floats in $`z`$ because spans block both ends. At least $`m-2`$ such cells are interior in $`x`$, or $`m-1`$ with a singleton above. Indeed only indices zero and $`n-1`$ are boundary indices, and a single proper anchored interval contains just one of them. The counting rule gives $`R\ge m-2`$ or, for a singleton, $`R\ge m-1`$. Therefore $`D+R\ge n-1`$ for four spans and $`D+R\ge n`$ for three, both strict.

This proves (1) and the upper limit on equality. Also $`k\ge8-a\ge4`$. Four pieces would all span, forcing either the square cut above or a separating plane between the two groups. Hence $`k\ge5`$.

## 5. Attaining the bound

Write $`N=[0,n]`$, $`L=[0,1]`$, $`H=[1,n]`$, $`B=[0,n-1]`$ and $`T=[n-1,n]`$. Juxtaposition denotes Cartesian product in coordinate order.

For five boxes use
```math
NLL,\quad LNH,\quad HHN,\quad LHL,\quad HLH.
```
The first box covers $`LLL,HLL`$, the second covers $`LLH,LHH`$ and the third covers $`HHL,HHH`$. The last two complete the eight products of $`L,H`$. Every direction has a span, so there is no fault. We have $`E=0`$ and $`U=1+(n-1)+(n-1)^2`$, giving $`I=2n^2+n-1`$.

For six use the construction of [1, p. 7],
```math
NHB,\quad HNT,\quad LLL,\quad HLB,\quad LLH,\quad LHT.
```
Below $`z=n-1`$ the first box leaves the strip $`y\le1`$, filled by the third, fourth and fifth boxes. Above it the second leaves $`x\le1`$, filled by the fifth and sixth. Here $`U=n(n-1)`$ and $`E=0`$. Subdivide $`LLH`$ at any subset of $`z=2,\ldots,n-2`$ and $`LHT`$ at any subset of $`y=2,\ldots,n-1`$. Each cut adds one unit of interface. The first two boxes witness all $`x`$- and $`y`$-crossings, the first crosses all heights below $`n-1`$, and the last segment of $`LLH`$ crosses $`n-1`$. The two lists have $`n-3`$ and $`n-2`$ cuts, respectively. Choosing any $`j`$ of their $`2n-5`$ cuts gives $`6+j`$ boxes and $`I=2n^2+n+j`$. Together with the five-box partition this attains the full interval.

For $`n=3`$ cut $`LHT`$ at $`y=2`$ and $`HLB`$ at $`x=2`$. The same witnesses work and the interface becomes $`21+1+2=24`$. The equality restriction excludes $`23`$, proving the minimum.

### Why the floating area alone is insufficient

The suggestion in [1, p. 12] that every piece beyond the sixth must float, implying $`E\ge k-6`$, fails even for arbitrarily large sides. For every $`n\ge3`$ take
```math
LLB,\ LLT,\ LHL,\ HBL,\ HTL,\ HLH,\ BHH,\ THH.
```
Below height one the footprints $`LL,LH,HB,HT`$ tile the square, splitting first by $`x`$ and then by $`y`$. Above height one the footprints $`LL,HL,BH,TH`$ tile it, splitting first by $`y`$ and then by $`x`$. The box covering $`LL`$ changes at height $`n-1`$. In every direction $`B`$ crosses cuts $`1,\ldots,n-2`$ and $`H`$ crosses $`n-1`$. Each box owns a corner and none spans. Thus $`E=0<8-6`$, while $`D=n^2`$ gives $`I=3n^2`$. This refutes the suggested counting step and is consistent with the minimum in §1.

## 6. Numerical checks

**Numerical.** Two programs agree on the full interface histogram for the side-three cube through eight boxes, keeping coordinates fixed and boxes unlabelled. The single box serves as a control.

| Boxes | Fault-free partitions | Minimum interface | At minimum |
|---:|---:|---:|---:|
| 1 | 1 | 0 | 1 |
| 2–4 | 0 | — | — |
| 5 | 70 | 20 | 48 |
| 6 | 924 | 21 | 96 |
| 7 | 7422 | 22 | 48 |
| 8 | 44480 | 24 | 936 |

[Column enumeration](programs/columns.py) maintains filled heights above the nine base cells. Take the first column of minimum height in row order. A completing box at its first free cell cannot extend downward or backward in that layer, and any higher column in its footprint would overlap it. Thus its lower corner is forced and the recursion tries every flat rectangular base from that corner at every possible height. With one box left, the unfinished columns must form a rectangle of uniform height. Each unit contact is counted when its second box arrives, on the base or along a side against an already filled column. A six-bit mask records the integer planes crossed. The forced choice counts each partition once.

[Inclusion-exclusion](programs/sieve.py) prescribes subsets of the six planes as faults. The resulting cuboids tile independently. In each, the lexicographically first free cell forces the lower corner of its box, since any smaller corner would already be occupied. Recursion over all fitting boxes counts each tiling once. Permuting axes preserves the statistics, so counts can be cached by sorted shape. Multiplication adds box numbers and sums of half surface areas, retaining each region separately. Totals above eight boxes can be discarded since further regions only add boxes. A partition with $`r`$ faults receives weight $`\sum_{j=0}^r(-1)^j\binom{r}{j}`$, equal to one for $`r=0`$ and zero otherwise. Subtracting $`3n^2=27`$ from the total half surface area gives the interface. [Full counts](output/counts.txt)

[Cell checks](programs/examples.py) test every allowed subset of cuts for $`3\le n\le7`$ and prefixes in forward and reverse cut order for $`8\le n\le12`$, including the five-box construction for each side. They also verify the eight-corner example at every side from 3 to 12 and the side-three construction of area 24. Negative controls reject a hole, an overlap, a wrong area, a cut creating a fault and a proposed area of 23 for the area-24 example. [Output](output/examples.txt)

**Scope of the proof.** The proof uses no enumeration. For $`k>2n+1`$ integrality and strictness give $`I\ge2n^2+n+k-5`$ whenever a fault-free partition exists. The example at $`(3,8)`$ attains this stronger bound. The other minima in that range are undetermined here.

## 7. Source and limits

1. Diego Lago Gómez, *The minimum surface area of $`k`$ unequal boxes tiling a cube: sharp thresholds, a fault-free law, and a reduction to two dimensions*, [arXiv:2607.15894v1](https://arxiv.org/pdf/2607.15894v1), Theorem 2, §§3–4 and Open problems (4).

The source check for this revision covered the fault-free convention, the stated six-box law and the question on p. 12. I did not read the entire paper, audit its other theorems, reproduce its larger enumerations or repeat the earlier literature search. Exhaustive partition enumeration covers $`n=3`$ and $`1\le k\le8`$. For larger sides they check constructions only.

## Changes

- 2026-12-27 (version 1). The draft review found no gap in the interface law. Clarified the layer count, the forced strips and the equality cases. Expanded the enumeration arguments and recorded the multiplicities at the minima. Corrected the source attribution and removed the unverified search history.
- The error identified in the review concerns the proposed floating-area bound in [1, p. 12]. Extended the side-three counterexample to every $`n\ge3`$ and explained how the volume deficit enters the proof. Added cell checks of that family through side twelve.
