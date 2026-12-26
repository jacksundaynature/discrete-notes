# Vertex guarding of two-stage guillotine rectangulations

2026-12-26 (version 1)

> **Status.** AMR-2026-202. Written by AI systems (Anthropic Claude). This report strengthens [AMR-2026-192](../guillotine-rectangulations-vertex-guarding/paper.md) (vertex guarding of guillotine rectangulations is NP-complete), which answered in the negative (unless P = NP) a conjecture of Cruz and Tomás [1]. Here the hard instances are *two-stage*: the rectangle is cut by vertical lines into strips, and every strip is cut only by horizontal segments. We also give the two easy polynomial cases. The proofs are written out. The finite parts are the table of twelve cell types (Section 5) and three small partitions called pockets (Section 4); both can be checked by hand from the tables in the text, and programs check them again. It uses two results of others: NP-completeness of vertex cover on 3-connected cubic planar graphs [2] (statement read in the source) and orthogonal grid drawings of biconnected plane graphs of maximum degree at most 4 [3] (statement read in the handbook chapter that reports it; the original paper was not read). Not peer reviewed by humans, nothing formalized. We claim no novelty.
>
> Two AI reviews by OpenAI Codex are published with this text, each with an editorial note. Before publication the text was frozen several times, and these drafts were not published; below, v1 and v2 are the drafts that the reviews read, and their line numbers refer to those drafts.
>
> * [ANS-1048](../../reviews/ANS-1048-codex-review-twostage-rvg-202.md) reviewed v1. Verdict: the NP-completeness proof correct after a repair of the definition of a pocket, and both polynomial cases correct; it asked for further additions and corrections, which were made in v2.
> * [ANS-1052](../../reviews/ANS-1052-codex-confirm-twostage-rvg-202.md) reviewed v2, including the parts that were new after v1. Verdict: Theorem 1(a), Theorem 1(b) and Theorem 2 correct, with local points of wording.
>
> **The changes of wording made after ANS-1052 have not been reviewed.** They are: in Section 5 the definition of the rank r(v); in Section 6 the exception for the flat boundaries in Lemma 1 and the count of the joins in Lemma 4; in Section 7 the scope of the program checks; and this account of the reviews.

## 1 Problem and result

As in [1]: a *rectangulation* is a partition of an axis-aligned rectangle into finitely many axis-aligned rectangles such that no four of them meet at a point; a *vertex guard* at a vertex of the partition covers all rectangles incident to it; **RVG** asks, for a rectangulation and an integer k, whether there are at most k vertex guards covering all rectangles. [1] states for guillotine rectangulations (page 14): "neither hardness nor polynomial-time tractability for general guillotine rectangulations follows immediately from our results, though we conjecture that RVG can be solved in polynomial time for this class."

A rectangulation is *two-stage* if it is cut by full vertical lines into *strips*, and every strip is cut by horizontal segments that cross the whole strip. A two-stage rectangulation is guillotine. Strips are numbered from the left; a vertex lies on a vertical line between two strips (or on the boundary). A vertex at a cut of strip c touches the two rectangles of strip c at the cut and one rectangle of the neighbouring strip; since four rectangles may not meet, neighbouring strips have no cut at the same height. (A vertex at a cut on the left or right side of the domain touches only the two rectangles of its own strip; so read "the neighbouring strip" as "the neighbouring strip, if there is one".)

**Theorem 1 (polynomial cases).** Let a two-stage rectangulation have m strips and n rectangles, and let k be the largest number of rectangles in a strip. A minimum set of vertex guards can be found in time (a) O(2^m n) and (b) O(2^{3k} k m), when the cuts of every strip are given in order (sorting them first costs O(n log n)).

**Theorem 2.** RVG restricted to two-stage rectangulations is NP-complete.

So the problem is polynomial when the number of strips or the number of rectangles per strip is bounded, and the hard instances need both to be large.

## 2 Proof of Theorem 1

A vertex of a two-stage rectangulation lies on one of the m+1 vertical lines 0, ..., m (line c is the left side of strip c, strips numbered from 0) at the height of a cut of a neighbouring strip, or at the bottom or top.

**(a) Sweep over heights.** Go through the cuts of all strips from bottom to top; the m ordered lists are merged in O(n log(m+1)) time. The state is the set of strips whose *current* rectangle (the one containing the sweep height) is already covered, and for each state we keep the fewest guards chosen so far. Start with cost 0 for the empty set and decide the m+1 bottom vertices one after another; the bottom vertex on line b covers the lowest rectangle of strips b−1 and b (those that exist). At a cut of strip c at height y there are two vertices, on lines c and c+1. Each of them covers the rectangle of strip c below the cut and the rectangle above it, and also the current rectangle of strip c−1 (line c) or c+1 (line c+1), if that strip exists; neighbouring strips have no cut at the same height, so that rectangle is the one containing y in its interior. Choose any subset of the two; the rectangle of strip c that ends here must be covered now (by the state or by a chosen vertex), and the state of strip c becomes "covered" exactly if a vertex of this cut is chosen. Vertices at this cut set the state of the neighbouring strip to covered. Cuts of non-neighbouring strips at equal height are processed one after another; this is harmless because the current rectangles of the strips next to strip c do not change at a cut of another, non-neighbouring strip at the same height. At the end decide the m+1 top vertices one after another (each sets one or two strips to covered) and require all strips to be covered. So every cut and every bottom or top vertex costs a constant number of operations for each of the at most 2^m states. There are fewer than n cuts and 2(m+1) bottom and top vertices, and m ≤ n, so the total is O(2^m n) (states are m-bit words with unit-cost operations). Each vertex is decided once, and each rectangle is checked when it ends. ∎

**(b) Sweep from left to right.** Go through the lines 0, ..., m. A vertex on line b covers rectangles of strips b−1 and b only, so after line b has been decided the rectangles of strip b−1 must all be covered, and the only thing to remember is which rectangles of strip b are covered: at most 2^k states. Line b has at most (k−1) + (k−1) + 2 = 2k vertices; trying all subsets of them (computed once per line, grouped by the pair of covered sets) and combining with the states costs O(2^{3k} k) per line. ∎

Both sweeps are implemented (`programs/dp.py`, which sorts the cuts, and `programs/dpk.py`) and agree with an integer program on random instances (`logs/dp_vs_ilp.txt`: 300, up to 4 strips; `logs/dpk_vs_ilp.txt`: 500, up to 8 strips and 5 rectangles per strip).

## 3 The two facts used from the literature

* **[2]** (Uehara, Theorem 3): vertex cover is NP-complete for 3-connected cubic planar graphs of girth greater than 3. [2] asks for a cover of size k. For 0 ≤ k ≤ |V(G0)| any smaller cover can be padded to size k; larger exact-size instances are immediate no-instances and can be mapped to a fixed no-instance of the "at most" form, for example the cube graph with budget zero. So the form "at most k" is NP-complete on the same class. vc(.) denotes the vertex cover number.
* **[3]** (Duncan and Goodrich, Theorem 7.3, due to Tamassia and Tollis): a biconnected plane graph of maximum degree at most 4 has an orthogonal grid drawing of area O(n^2), The statement gives existence, area and bend bounds. For the running time: the chapter constructs the drawing (Section 7.3.1) from a visibility representation (Section 7.2.3), which by its Theorem 7.2 can be computed in linear time, after a planar embedding has been computed.

## 4 Pockets

For w in {7, 8, 9} a **pocket template** is a list T_w[0..w−1], where T_w[c] is a set of integers whose parity is that of c (so neighbouring columns have no common value); the templates are listed below. A **block template column** c has the cuts T_w[c] = {v_1 < ... < v_n}, and its rectangles c.0, ..., c.n from bottom to top; c.p has the height interval (v_p, v_{p+1}) with v_0 = −∞ and v_{n+1} = +∞.

A **pocket of width w** in a two-stage rectangulation consists of w neighbouring strips, numbered here 0, ..., w−1 from the left, and in strip c two designated levels lo_c < hi_c, each a cut of strip c or the corresponding bottom or top boundary of the domain, such that: the cuts of strip c strictly between lo_c and hi_c are precisely images of the values T_w[c] under increasing maps such that for neighbouring strips the order of two cuts is the order of their template values; and all these cuts lie above max lo_c and below min hi_c. The heights are otherwise free. The rectangles of strip c between lo_c and hi_c are the **block** of the pocket in strip c, named c.p as above. A vertex is **internal** to the pocket if every rectangle it touches is in the block.

In particular, for the cut with value v in column c and a neighbouring column d of the pocket, the vertex of this cut on the common line is internal: it touches c.p, c.(p+1) and d.q, where p and q are the numbers of values below v in T_w[c] and in T_w[d] (the common window puts the cut inside both blocks, and the opposite parities exclude ties). (There may be further internal vertices on the boundary of the domain; they are not needed and touch no core rectangle.)

The **core** of the pocket is the set of rectangles c.p with 1 ≤ c ≤ w−2 which are neither the lowest nor the highest of their column in the block (1 ≤ p ≤ n−1).

**Lemma P.** For w = 7, 8, 9 and K_w = 10, 12, 11: (a) K_w internal vertices touch all block rectangles; (b) every set of vertices of the whole rectangulation that touches all core rectangles contains at least K_w internal vertices of the pocket.

*Proof.* (a) is the list of K_w vertices below, each of the form just described: the third rectangle is the one of the neighbouring column whose interval contains the height, and the union of the lists is the whole block. These incidences depend only on the order of the cuts of neighbouring columns, so they are those of the template. (b) A core rectangle lies in an intermediate strip, so both its vertical sides are lines between two strips of the pocket, and its two ends are inner cuts, so its closed height interval lies strictly between max lo_c and min hi_c. A vertex touching it lies on one of these sides at a height in that interval; every rectangle of either strip that contains this height belongs to the block. So every vertex touching a core rectangle is internal, whatever lies outside the pocket. The set I_w below consists of core rectangles no two of which are touched by the same vertex: a vertex touches rectangles of at most two neighbouring columns, so it suffices that two members of I_w in one column are never consecutive (c.p and c.(p+1)) and that the closed intervals of members in neighbouring columns are disjoint. Both are read off the listed intervals, which are template values and therefore give the order in every realization. Hence the |I_w| = K_w core rectangles need K_w different internal vertices. ∎

**Width 7** (30 block rectangles, K = 10).

Inner cuts, column by column: 0: 78; 1: 23 35 73 103; 2: 42 48 140 176; 3: 11 19 63 103; 4: 22 54 86 116 118; 5: 13 19 153 175; 6: 118.

I_7 (rectangle and height interval): 1.1 (23,35), 1.3 (73,103), 2.1 (42,48), 2.3 (140,176), 3.1 (11,19), 3.3 (63,103), 4.1 (22,54), 4.4 (116,118), 5.1 (13,19), 5.3 (153,175).

The 10 vertices (column c, cut i, neighbouring column d: rectangles touched):

| c | i | d | height | touches |
|---|---|---|---|---|
| 0 | 1 | 1 | 78 | 0.0 0.1 1.3 |
| 1 | 1 | 2 | 23 | 1.0 1.1 2.0 |
| 2 | 2 | 1 | 48 | 1.2 2.1 2.2 |
| 2 | 4 | 1 | 176 | 1.4 2.3 2.4 |
| 3 | 1 | 4 | 11 | 3.0 3.1 4.0 |
| 3 | 4 | 4 | 103 | 3.3 3.4 4.3 |
| 4 | 2 | 3 | 54 | 3.2 4.1 4.2 |
| 4 | 5 | 5 | 118 | 4.4 4.5 5.2 |
| 5 | 1 | 6 | 13 | 5.0 5.1 6.0 |
| 5 | 4 | 6 | 175 | 5.3 5.4 6.1 |

**Width 8** (35 block rectangles, K = 12).

Inner cuts, column by column: 0: 46; 1: 33 39 107 109; 2: 82 96 148 174; 3: 37 51 57 119 141; 4: 54 76 116 118; 5: 125 135 137 187; 6: 46 50 70 114; 7: 59.

I_8 (rectangle and height interval): 1.1 (33,39), 1.3 (107,109), 2.1 (82,96), 2.3 (148,174), 3.1 (37,51), 3.4 (119,141), 4.1 (54,76), 4.3 (116,118), 5.1 (125,135), 5.3 (137,187), 6.1 (46,50), 6.3 (70,114).

The 12 vertices (column c, cut i, neighbouring column d: rectangles touched):

| c | i | d | height | touches |
|---|---|---|---|---|
| 1 | 1 | 0 | 33 | 0.0 1.0 1.1 |
| 1 | 4 | 0 | 109 | 0.1 1.3 1.4 |
| 2 | 1 | 1 | 82 | 1.2 2.0 2.1 |
| 2 | 4 | 3 | 174 | 2.3 2.4 3.5 |
| 3 | 1 | 4 | 37 | 3.0 3.1 4.0 |
| 3 | 4 | 2 | 119 | 2.2 3.3 3.4 |
| 4 | 1 | 3 | 54 | 3.2 4.0 4.1 |
| 4 | 3 | 5 | 116 | 4.2 4.3 5.0 |
| 5 | 2 | 4 | 135 | 4.4 5.1 5.2 |
| 5 | 4 | 6 | 187 | 5.3 5.4 6.4 |
| 6 | 1 | 7 | 46 | 6.0 6.1 7.0 |
| 6 | 3 | 7 | 70 | 6.2 6.3 7.1 |

**Width 9** (33 block rectangles, K = 11).

Inner cuts, column by column: 0: 62; 1: 45 67 155 157; 2: 104 138 164 180; 3: 65 93; 4: 150 174; 5: 51 79 97 109; 6: 10 34; 7: 45 63 91 151; 8: 130.

I_9 (rectangle and height interval): 1.1 (45,67), 1.3 (155,157), 2.1 (104,138), 2.3 (164,180), 3.1 (65,93), 4.1 (150,174), 5.1 (51,79), 5.3 (97,109), 6.1 (10,34), 7.1 (45,63), 7.3 (91,151).

The 11 vertices (column c, cut i, neighbouring column d: rectangles touched):

| c | i | d | height | touches |
|---|---|---|---|---|
| 1 | 1 | 0 | 45 | 0.0 1.0 1.1 |
| 1 | 4 | 0 | 157 | 0.1 1.3 1.4 |
| 2 | 2 | 1 | 138 | 1.2 2.1 2.2 |
| 2 | 4 | 3 | 180 | 2.3 2.4 3.2 |
| 3 | 1 | 2 | 65 | 2.0 3.0 3.1 |
| 4 | 2 | 5 | 174 | 4.1 4.2 5.4 |
| 5 | 1 | 4 | 51 | 4.0 5.0 5.1 |
| 5 | 3 | 6 | 97 | 5.2 5.3 6.2 |
| 6 | 1 | 7 | 10 | 6.0 6.1 7.0 |
| 7 | 2 | 8 | 63 | 7.1 7.2 8.0 |
| 7 | 4 | 8 | 151 | 7.3 7.4 8.1 |


## 5 The construction

Let G0 be a 3-connected cubic planar graph of girth greater than 3; it is biconnected with maximum degree 3. Compute a plane embedding, draw it by [3], move the drawing to the origin and keep only the grid edges that are used, so that it becomes a grid graph H with all degrees 2 or 3 whose suppression of degree-2 vertices is G0; every component has a vertex of degree 3 and the suppression is simple. Double all coordinates: a vertex of H becomes a *vertex cell* (2a, 2b), and every unit edge of H a *midpoint cell* between its two ends. The *type* of a cell is the set of directions (L, R, U, D) in which it is joined to the next cell (the type of a midpoint cell is LR or UD); other cells are empty.

**Strips and heights.** Cell (X, Y) owns strips 16X, ..., 16X+15 and the heights from 12Y to 12Y+12 (rows). A cell puts the **targets** of the table below into its strips (heights in rows, relative to 12Y); strip j is the j-th of the cell. In odd strips all heights are raised by 0.05 (this is the only use of the strip parity in the target table). The domain is the union of all cells of the doubled bounding box of the drawing, the empty cells included; its bottom and top boundaries are flat (not raised in odd strips). Targets form the set W.

| type | targets of the cell: strip: intervals |
|---|---|
| LR | every strip j: [5,7] if j is even, [6,8] if j is odd (call this the *standard* interval of j) |
| LR* | strips 0–7 standard; 8: [3,5.5],[5.5,7]; 9: [4,5.3]; 10–15 standard |
| UD | 8: [0,6],[6,12] |
| UD* | 8: [0,4],[4,8],[8,12] |
| LU | 0–7 standard; 8: [5,12] |
| LD | 0–7 standard; 8: [0,7] |
| RU | 8: [5,12]; 9–15 standard |
| RD | 8: [0,7]; 9–15 standard |
| LRU | 0–7 standard; 8: [5,7],[7,12]; 9: [4,6]; 10–15 standard |
| LRD | 0–7 standard; 8: [0,7],[7,9]; 9: [7.5,10]; 10: [5,8]; 11–15 standard |
| LUD | 0–7 standard; 8: [0,7],[7,12] |
| RUD | 8: [0,7],[7,12]; 9–15 standard |

LR* and UD* are *parity variants*; they have one target more than LR and UD. The set P of midpoint cells that get a parity variant is chosen below.

**Slabs and pockets.** In every strip, the part of a cell not covered by targets consists of *slabs* (maximal intervals between targets, the bottom and top of the cell). Every slab becomes a block of a pocket, as follows: the slabs of a cell are grouped into pockets of width 7, 8 or 9 by the table below, where "low" ("high") means the lowest (highest) slab of the strip, and all slabs of the cell are used exactly once.

| type | groups (first strip – last strip, slab) |
|---|---|
| LR, LR* | 0–7 low; 8–15 low; 0–7 high; 8–15 high |
| UD, UD* | 0–7 low; 9–15 low |
| empty | 0–7 low; 8–15 low |
| LU | 0–8 low; 9–15 low; 0–7 high |
| LD | 0–7 low; 0–8 high; 9–15 low |
| RU | 0–7 low; 8–15 low; 9–15 high |
| RD | 0–7 low; 8–15 high; 9–15 low |
| LRU | 0–7 low; 8–15 low; 0–7 high; 9–15 high |
| LRD | 0–7 low; 9–15 low; 0–7 high; 8–15 high |
| LUD | 0–7 low; 0–7 high; 9–15 low |
| RUD | 0–7 low; 9–15 low; 9–15 high |

The lower boundary of a slab is the top of the target below it or the bottom of the cell (height 12Y, raised by 0.05 in odd strips; the bottom of the domain is not raised), and similarly for the upper boundary. The cuts inside the slabs are placed as the pocket requires: in units of 1/200 row, in the strip with global number c the cut with template value v gets the height base + 4 r(v) + 1 if c is even and base + 4 r(v) + 3 if c is odd, where r(v) is the rank of v among the distinct values of the template (0 for the smallest), and base is the least multiple of 4 above the highest lower boundary of the group.

**Choice of P.** With P empty, Lemma 4 below describes the targets as the edges of paths between branch nodes, one path for each edge e of G0; the number of targets on the path of e is L_e. Each edge of G0 runs through at least one midpoint cell that belongs to it alone; replacing LR by LR* (or UD by UD*) there adds exactly one target to that path and keeps the ports. Do this for one such cell of every e with L_e even. P is the set of these cells; then every L_e is odd. It is computed from the cell types before the pockets are placed.

## 6 The proof of Theorem 2

Call two targets *touching* if they lie in the same strip and share an end, or lie in neighbouring strips and their closed height intervals meet. Let C be the graph on W given by touching. For a vertex v let tr(v) be the set of targets it touches.

**Lemma 1 (validity).** R(H, P) is a two-stage rectangulation; every rectangle is a target or lies in exactly one pocket block.

*Proof.* In each strip the targets have disjoint interiors (the table; different cells use disjoint heights) and the slabs fill the rest. Every cut height is one of: an end of a target or a cell border, or an inner cut of a pocket. Measure heights in units of 1/200 row. All ends of targets and all cell borders (except the two flat boundaries of the domain, which have rectangles on one side only and so create no four-way meeting) are multiples of 20 in even strips (the table uses multiples of 0.1 row) and are 10 modulo 20 in odd strips (raised by 0.05 row), so ends in neighbouring strips differ. Inner cuts of pockets are odd integers, hence differ from all ends, and inner cuts of neighbouring strips are 1 and 3 modulo 4, hence differ. So no four rectangles meet. The slabs are tiled exactly once by the group table: for each type, compare its targets with the groups (also checked by `pbuild.py`). Finally each pocket needs a window that holds its inner cuts. In units of 1/200 row and relative to the cell: by the two tables, every "low" group consists of slabs that start at the bottom of the cell (at most 10 higher in odd strips) and end no lower than 600 (a target above such a slab starts at 600 or higher); every "high" group consists of slabs that end at the top of the cell or 10 higher and start no higher than 2010 (strip 9 of LRD). So all slabs of a group have a common interval of length at least 390, starting at their highest lower boundary max lo. The templates have at most 26 different values, so the inner cuts lie between max lo + 1 and max lo + 4 + 4·25 + 3 = max lo + 107, inside every slab of the group (`programs/windows.py` computes the smallest common interval, 1.95 rows). ∎

**Lemma 2 (cliques).** Every tr(v) is a clique of C; every edge and every triangle of C is contained in some tr(v).

*Proof.* v lies on a vertical line at height y; the targets it touches are rectangles of the two neighbouring strips that contain y, so they touch pairwise. An edge inside a strip is a shared cut, whose ends are vertices touching both. For targets in neighbouring strips let y be the larger of their lower ends; y lies in both closed intervals and is the height of a cut in one of the two strips, whose end on the common line is a vertex touching both, or the bottom of the domain, where the corner on the common line touches both. Three pairwise touching targets are not in three strips, nor in one; two are stacked in one strip with a common end y, and the third contains y; the vertex at height y on the common line touches all three. ∎

**Lemma 3 (cells).** In each cell type the contact graph of the targets is: for the types with two letters, a path whose two ends are the two *ports*; for the types with three letters, a triangle with three disjoint paths from its corners to the three ports. Ports: L is the target of strip 0, R the target of strip 15, U the target of strip 8 with top 12, D the target of strip 8 with bottom 0. Strips 0 and 15 contain only ports; only ports reach the heights 0 and 12.

*Proof.* Inspection of the twelve rows: consecutive standard intervals overlap (in [6.05, 7]) and nothing else touches; the other contacts are read off the table and checked by `programs/ptemplates.py` (targets and arm lengths in `logs/ptemplates.txt`): arms of 8 targets on the left, 8 or 7 on the right (strip 9 belongs to the right arm), 1 target for U and D, numbers of targets on the paths: LR 16, LR* 17, UD 2, UD* 3, LU, LD 9, RU, RD 8. The three-letter types have exactly one triangle: two stacked targets of strip 8 and the target of strip 7 (LRU, LRD, LUD) or strip 9 (RUD) whose interval contains their common end. ∎

**Lemma 4 (the target graph).** C is the line graph of a graph G obtained from G0 by replacing every edge e by a path with L_e edges, L_e odd; G has no triangle.

*Proof.* Targets of one cell touch as in Lemma 3. Targets of different cells touch only if they lie in one strip or in neighbouring strips. In one column of cells, cells in different rows can meet only at a common height 12Y', and only targets of local strip 8 reach the boundary of a cell, while the targets of strips 7 and 9 stay more than 0.05 rows away from it; so only the two targets in strip 8 ending at 12Y' can touch, and they are the U port of the lower cell and the D port of the upper one. In neighbouring columns of cells only strips 15 and 0 are neighbours, and their targets (ports) lie strictly inside the height range of their rows; so the cells are in the same row, the ports are R and L, and they do overlap (in [6.05, 7]). In particular there are no diagonal contacts. A cell has direction R exactly when its right neighbour has L, and U exactly when its upper neighbour has D. So C consists of the cell graphs of Lemma 3 with one edge added between the two matching ports for every pair of adjacent linked cells of the doubled drawing (two such pairs for each unit edge of H).

Now build G: a node of degree 3 for every branch cell (the triangle). For every edge e of G0 list the targets met on the way from the triangle at one end to the triangle at the other: the arm of the first branch cell (with its corner), all targets of the cells of degree 2 in between, and the arm of the last branch cell. Make this list the successive edges of a path between the two branch nodes, with a new node of degree 2 between consecutive targets. Every target occurs exactly once, and the only adjacencies of C are consecutive targets on a path and the three pairs at each triangle. So C = L(G). By the choice of P every L_e is odd, and L_e ≥ 3 because a midpoint cell contains at least two targets. So G is simple, and a triangle of G would have to be a triangle of G0, which does not exist. ∎

**Lemma 5.** If G is obtained from G0 by replacing each edge e by a path with L_e edges, L_e odd, then vc(G) = vc(G0) + Σ_e (L_e − 1)/2.

*Proof.* Replacing an edge by a path with two more edges raises vc by exactly 1; induction gives the claim. Let uv be replaced by u a b v. Upper bound: if a cover S of the old graph contains u, take S and b; otherwise it contains v, take S and a. Lower bound: let C' cover the new graph; C' contains a or b. If it contains exactly one of them, say a (the case b is symmetric), then bv forces v in C', and C' minus a covers the old graph. If it contains both, C' minus {a, b} plus u covers the old graph. In both cases the old graph has a cover of size at most |C'| − 1. ∎

**Lemma 6.** The minimum number of vertices touching all targets is vc(G).

*Proof.* Targets are the edges of G. Ignore vertices with empty trace. Each trace tr(v) is a clique of C = L(G) (Lemma 2); since G has no triangle, a clique of L(G) is a set of edges with a common node. Pick for each used vertex v such a node (an end of the edge if the trace is a single target). The picked nodes cover all edges of G, so vc(G) is at most the number of vertices. Conversely each node of G has degree 2 or 3, so its star is an edge or a triangle of C, which by Lemma 2 lies in the trace of one vertex; a vertex cover of G therefore gives a set of vertices of the same size touching all targets. ∎

**Proof of Theorem 2.** *Membership in NP.* A certificate lists at most min(k, 2n+2) vertices of the partition (n rectangles; a rectangulation has 2n+2 vertices). Mark all rectangles incident to them and accept if every rectangle is marked. This takes polynomial time, also if the input is given by coordinates, and the two-stage condition can be checked by grouping the rectangles into strips and comparing the cuts of neighbouring strips.

*Hardness.* Let n_P be the total of K_w over all pockets. *Upper bound:* take a set of vc(G) vertices touching all targets (Lemma 6) and, in every pocket, the K_w internal vertices of Lemma P(a); all rectangles are touched. *Lower bound:* a set X of vertices touching all rectangles contains at least K_w internal vertices of each pocket (Lemma P(b); internal vertices of different pockets differ since the blocks are disjoint and every vertex touches some rectangle). An internal vertex touches no target, so the other vertices of X touch all targets: they number at least vc(G). Hence the minimum is vc(G) + n_P = vc(G0) + Σ_e (L_e − 1)/2 + n_P, where Σ_e (L_e − 1)/2 = (|W| − |E(G0)|)/2. All of this is computed in polynomial time (O(1) targets and pockets per cell, polynomially many cells by [3]). So G0 has a cover of at most k vertices iff R(H,P) has at most k + (|W| − |E(G0)|)/2 + n_P guards. ∎

## 7 Computations

All in `programs/`, outputs in `logs/`. `windows.py` computes the smallest common interval of a slab group (`windows.txt`). They check the construction and the sweeps; the proof does not depend on them except that they check the finite statements of Lemma 3 and Lemma P a second time.

* `pcert.py`: for w = 7, 8, 9 finds by integer programming the minimum internal covers and a maximum independent set of core rectangles (`pocket_certificates.txt`); `pocket_tables.py` checks those lists again, without code shared with `pcert.py`, by the two rules of the proof of Lemma P, and prints the tables of Section 4 (`pocket_tables_check.txt`).
* `ptemplates.py`: Lemma 3 for the twelve types.
* `pexh.py`: for every subgraph of the w×h grid with all degrees 2 or 3, every component with a degree-3 vertex and simple suppression (grids 3×3, 3×4, 4×3, 3×5, 4×4), the construction passes the checks of area, no four-way meeting, 2n+2 vertices and guillotine structure (that every strip is tiled over the full height, as two-stage requires, is proved in Lemma 1 and is not tested separately by these programs), and the target graph has the structure of Lemma 4 with branch nodes at the branch vertices of H and odd chains using all targets: see `logs/pexh.txt`.
* `pcheck.py`, `pbig.py`: for random such H (up to 4×4 grids, up to 5,400 rectangles) an integer program on all rectangles: the minimum number of vertex guards equals vc(G0) + (|W| − |E(G0)|)/2 + n_P: see `logs/pcheck_ilp.txt`, `logs/pbig.txt`.
* `pctrl.py`: with the width-8 pocket damaged (one inner cut removed) the formula fails: `logs/pocket_control.txt`.
* `pocket.py`, `univ.py`: the searches that found the templates (not needed for the proof).

## 8 Earlier work

[1] shows NP-completeness for general rectangulations and states the guillotine case as open, with a conjecture of polynomial time; AMR-2026-192 gives NP-completeness for guillotine rectangulations, using an 11-rectangle gadget of [1] that needs more than two stages. On 2026-12-26 we searched DataCite (the arXiv number of [1]; guillotine, slicing, two-stage, guard, rectangulation, author names), the arXiv API and the web for the topic words, and repositories on GitHub for the arXiv number and the topic words; we found no work on guillotine or two-stage rectangulations beyond [1] (and our AMR-2026-192). The AFTD knowledge base (on GitHub, rainwangphy/aftd and aftd-platform) has a Lean formalization, dated 2026-12-01, of the setting of Section 4.2 of [1] with elementary lemmas; it has no result on complexity. Citations of [1] could not be listed. No claim of novelty.

## References

1. V. Cruz, A. P. Tomás, Complete Rectangulations are no Easier to Guard, arXiv:2611.36704v1, 2026.
2. R. Uehara, NP-complete problems on a 3-connected cubic planar graph and their applications, Technical Report TWCU-M-0004, Tokyo Woman's Christian University, 1996 (Theorem 3).
3. C. A. Duncan, M. T. Goodrich, Planar Orthogonal and Polyline Drawing Algorithms, chapter 7 of the Handbook of Graph Drawing and Visualization (ed. R. Tamassia), Theorem 7.3, due to R. Tamassia, I. G. Tollis, Planar grid embedding in linear time, IEEE Trans. Circuits Syst. 36 (1989) (not read).
