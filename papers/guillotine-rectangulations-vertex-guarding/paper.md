# Vertex guarding of guillotine rectangulations is NP-complete

2026-12-26 (version 1)

> **Status.** AMR-2026-192. Written by AI systems (Anthropic Claude). The theorem below answers in the negative (unless P = NP) the conjecture stated at the end of Cruz and Tomás [1]. The proof is written out; its only case analysis is a table of twelve small cell types (Section 3), which can be checked by hand and is also checked by a program. It uses three results of others: NP-completeness of vertex cover on 3-connected cubic planar graphs [2] (statement read in the source), polynomial-size orthogonal grid drawings of biconnected plane graphs of maximum degree at most 4 [3] (statement read in the handbook chapter that reports it; the original paper was not read), and the 11-rectangle gadget of [1] (read in the source; the two facts needed about it are re-checked in Lemma 6). **Not peer reviewed. No human has checked any proof, computation or citation.** Nothing is formalized. Novelty is not claimed.
>
> Three AI reviews, by OpenAI Codex, are published with this text, each with an editorial note. Before publication the text was frozen several times, and these drafts were not published; below, v1, v2 and v3 are the drafts that the reviews read, and their line numbers refer to those drafts.
>
> * [ANS-1030](../../reviews/ANS-1030-codex-review-guillotine-rvg-192.md) reviewed v1. Verdict: a gap as submitted, repairable. A key step (locality of a lemma) rested on computer experiments; there were also an incorrect equivalence, an unstated assumption on cycle components and a missing argument for adjacent fillers. That step is now proved by hand (Lemmas 2 to 4) and the other points are corrected.
> * [ANS-1032](../../reviews/ANS-1032-codex-review-guillotine-rvg-192v2.md) reviewed v2 and found the theorem correct for the "at most k" formulation, subject to the corrections given there. v3 incorporates those corrections. The deterministic filler heights of Lemma 6 and the revised programs first appear in v3 and were outside the scope of both of these reviews.
> * [ANS-1034](../../reviews/ANS-1034-codex-confirm-guillotine-rvg-192v3.md) reviewed the changes from v2 to v3, including those heights and programs. Verdict: correct and proved for the "at most k" problem, with two wording gaps (the padding of a smaller cover, and the identification of the reviewed drafts).
>
> **The changes made after ANS-1034 have not been reviewed.** They are: the padding sentences in Section 1, the words "at most" before the degree 4, the version line, this account of the reviews, and one comment in `programs/check.py`.

## 1 Problem

As in [1]: a *rectangulation* is a partition of an axis-aligned rectangle into finitely many axis-aligned rectangles such that no four of them meet at a point. A *vertex guard* at a vertex of the partition covers all rectangles incident to it. **RVG**: given a rectangulation R and k, are there at most k vertex guards covering all rectangles? A rectangulation is *guillotine* if it is a single rectangle, or one full vertical or horizontal line cuts it into two guillotine rectangulations. The source says (page 14):

> "While our hole-filling gadget Φ corresponds to a guillotine partition, neither hardness nor polynomial-time tractability for general guillotine rectangulations follows immediately from our results, though we conjecture that RVG can be solved in polynomial time for this class."

**Theorem.** RVG restricted to guillotine rectangulations is NP-complete.

Membership in NP is clear. For hardness we reduce from vertex cover on a 3-connected cubic planar graph G0 of girth greater than 3 ([2], Theorem 3; [2] asks for a cover of size k. For 0 ≤ k ≤ |V(G0)| any smaller cover can be padded to size k. Larger exact-size instances are immediate no-instances and can be mapped to a fixed no-instance of the "at most" form, for example the cube graph with budget zero. So the form "at most k" is NP-complete on the same class). vc(.) denotes the vertex cover number.

## 2 The construction

**Drawing.** G0 is 3-connected, hence biconnected, and a biconnected plane graph of maximum degree at most 4 has an orthogonal grid drawing of area O(n²), computable in polynomial time ([3], Theorem 7.3). Compute a plane embedding of G0 and such a drawing of it: vertices are integer points, edges are internally disjoint paths of the grid. Regard it as a grid graph H, keeping only the grid edges that are used, with all degrees 2 or 3; suppressing the degree-2 vertices of H gives G0. Translate so that all coordinates are non-negative.

**Cells.** Double all coordinates. A vertex (a,b) of H becomes the *vertex cell* (2a,2b), and each edge of H gets the *midpoint cell* between its two ends. The *type* of a cell is the set of directions (L, R, U, D) in which it is joined to the next cell: the directions of the H-edges at a vertex cell, and LR or UD for a midpoint cell. All other cells are empty.

**Columns.** Cell (X,Y) owns the unit columns 6X, ..., 6X+5 (column c is the strip c ≤ x ≤ c+1) and the heights [12Y, 12Y+12]. A non-empty cell puts into its columns the *target* intervals of the table below (heights relative to 12Y; j is the column number inside the cell). In odd columns every height is then raised by 0.05. The domain is [0, N] × [-2, M] with N, M just large enough (M = 12(Ymax+1)+2). Each column is cut by horizontal segments so that its targets are rectangles; the gaps are rectangles too (*fillers*). W is the set of target rectangles.

| type | j: intervals |
|---|---|
| LR | 0:[5,7]  1:[6,8]  2:[5,7]  3:[6,8]  4:[5,7]  5:[6,8] |
| LR* | 0:[5,7]  1:[6,8]  2:[3,5.5],[5.5,7]  3:[4,5.3]  4:[5,7]  5:[6,8] |
| UD | 2:[0,6],[6,12] |
| UD* | 2:[0,4],[4,8],[8,12] |
| LU | 0:[5,7]  1:[6,8]  2:[5,12] |
| LD | 0:[5,7]  1:[6,8]  2:[0,7] |
| RU | 2:[5,12]  3:[6,8]  4:[5,7]  5:[6,8] |
| RD | 2:[0,7]  3:[6,8]  4:[5,7]  5:[6,8] |
| LRU | 0:[5,7]  1:[6,8]  2:[5,7],[7,12]  3:[4,6]  4:[5,7]  5:[6,8] |
| LRD | 0:[5,7]  1:[6,8]  2:[0,7],[7,9]  3:[7.5,10]  4:[5,8]  5:[6,8] |
| LUD | 0:[5,7]  1:[6,8]  2:[0,7],[7,12] |
| RUD | 2:[0,7],[7,12]  3:[6,8]  4:[5,7]  5:[6,8] |

(The table gives the values before the 0.05 raise; `programs/templates.py` applies it.) LR* and UD* are variants of LR and UD used in midpoint cells to adjust parity.

**Lemma 1.** The partition R is a guillotine rectangulation.

*Proof.* Targets of one column have disjoint interiors (table; different cells of a column use disjoint height ranges). The lines x = 1, 2, ..., N-1 cut the domain into columns, and every column is cut by full-width horizontal segments, so R is guillotine. Four rectangles could meet only at a point of a line x = c where both columns c-1 and c have a cut at the same height. Cut heights are ends of targets. All table values are multiples of 0.1, so cut heights of even columns are multiples of 0.1 and those of odd columns are not. ∎

## 3 The contact graph

Say that two targets *touch* if they are in the same column and share an end, or are in neighbouring columns and their closed height intervals intersect. Let C be the graph on W given by touching. For a vertex v of R let tr(v) be the set of targets incident to v.

**Lemma 2.** Every tr(v) is a clique of C. Every edge and every triangle of C is contained in some tr(v).

*Proof.* v lies on a line x = c at a height y, and its incident rectangles are rectangles of columns c-1 and c whose closed height intervals contain y; two such targets touch. An edge inside a column is a shared cut, and either end of that cut is a vertex incident to both. For an edge between neighbouring columns, let y be the larger of the two lower ends; y belongs to both intervals and is the height of a cut in one of the two columns, whose end on the common line is incident to both. Three pairwise touching targets cannot lie in three different columns, nor all in one column; so two are stacked in one column with common end y, and the third, in a neighbouring column, meets both, hence contains y. The vertex at height y on the common line is incident to all three. ∎

**Lemma 3 (cells).** For each type in the table, the contact graph of its targets is: for the two-letter types, a path whose two ends are the two *ports*; for the three-letter types, one triangle with three disjoint paths starting at its corners and ending at the three ports. Here the port for L is the target in column j = 0, for R the one in j = 5, for U the one in j = 2 with top 12, for D the one in j = 2 with bottom 0, and there is no other target in j = 0 or 5 or reaching height 0 or 12.

*Proof.* Inspection of the twelve rows (raise odd columns by 0.05 and list the touching pairs). The result, with the number of targets on the path from each corner of the triangle to its port: LR 6 targets in a path; LR* 7; UD 2; UD* 3; LU 3; LD 3; RU 4; RD 4; LRU arms L 2, R 4, U 1; LRD arms L 2, R 4, D 1; LUD arms L 2, U 1, D 1; RUD arms R 3, U 1, D 1. `programs/templates.py` verifies all of this and prints the contacts (`logs/templates.txt`). ∎

**Lemma 4.** C is the line graph of a graph G obtained from G0 by replacing every edge e by a path with L_e edges, where all L_e can be made odd by the choice of starred variants; G has no triangles.

*Proof.* Which targets of different cells touch? They are in the same or neighbouring columns. If the cells differ in X, the targets are in cell columns j = 5 and j = 0, which contain only ports; these lie strictly inside their height range, so the cells have the same Y. If the cells differ in Y only, the height intervals meet only if they reach a common boundary 12Y'; only targets with j = 2 do (all others lie in (0,12) relative to their cell), and both are then in column 6X+2 and share that end: they are the U port of the lower cell and the D port of the upper cell. Conversely, a cell has direction R exactly when its right neighbour has L, and then the two ports ([6.05,8.05] and [5,7]) touch; the same holds for U and D. Hence C consists of the cell graphs of Lemma 3, joined port to port along the drawing. This is exactly the line graph of the graph G that has a node of degree 3 for each triangle (vertex of G0) and, for each edge e of G0, a path whose edges are the targets on the corresponding chain of C. Each chain passes through at least one midpoint cell, and replacing LR by LR* (or UD by UD*) there adds exactly one target to that chain and changes nothing else; do this where needed so that L_e is odd. Every L_e is larger than 2, so G is simple and has no triangle. ∎

## 4 Conclusion

Let opt_W be the minimum number of vertex guards of R covering W. By Lemmas 2 and 4, the set covered by a guard is contained in the set of edges at one node of G (the maximal cliques of a line graph of a triangle-free graph are those sets), and for every node of G some guard covers all of its edges (they form an edge or a triangle of C). So opt_W = vc(G).

**Lemma 5 (subdivision).** vc(G) = vc(G0) + Σ_e (L_e − 1)/2.

*Proof.* Write the path of e = uv as u = p_0, ..., p_L = v. For L = 1 there is nothing to add and both ends cannot be outside a cover, so let L ≥ 3. (≤) Take a vertex cover S of G0. If u ∈ S add p_2, p_4, ..., p_{L−1}; otherwise v ∈ S and add p_1, p_3, ..., p_{L−2}. This covers the path with (L−1)/2 further nodes. (≥) Let C' cover G and let S be the set of nodes of G0 in C'. The inner nodes of each path must cover the L−2 inner edges, which needs (L−1)/2 of them. If u, v are both outside S, then p_1 and p_{L−1} are in C'; a set of (L−1)/2 inner nodes covering the inner edges has exactly one node in each pair {p_1,p_2}, {p_3,p_4}, ..., and if it contains p_1 it is forced to contain p_3, p_5, ..., p_{L−2}; so (L+1)/2 nodes are needed. Let U be the set of such edges, and S' be S plus one end of every edge in U; S' covers G0. So |C'| ≥ |S| + |U| + Σ (L_e−1)/2 ≥ vc(G0) + Σ (L_e−1)/2. ∎

(This is the classical fact that subdividing an edge twice raises the vertex cover number by one.)

**Lemma 6 (fillers).** Replace every filler of R by an affine copy of the guillotine partition Φ of [1]: in unit coordinates of side 5, the rectangles T = [0,5]×[4,5], B = [0,5]×[0,1], L = [0,1]×[1,4], R = [4,5]×[1,4], α = [1,2]×[3,4], β = [3,4]×[3,4], γ = [1,2]×[1,2], δ = [3,4]×[1,2], H_L = [1,2]×[2,3], H_R = [3,4]×[2,3], V = [2,3]×[1,4], where the two heights 1 and 4 may be moved anywhere in (0,2) and (3,5). For a filler [c, c+1] × [b, t] put d = (t − b)/5, ε = (1 + (c mod 2))/1000, and move them to the actual heights y1 = b + d + ε and y4 = t − d − ε. Then the result R' is a guillotine rectangulation, and the minimum number of vertex guards covering all of R' is opt_W + 4h, h the number of fillers.

*Proof.* Φ is guillotine (cut off T and B, then L and R, then the three columns), so R' is guillotine. Only the two moved cuts of a copy reach the sides of its filler. Cut heights of R are multiples of 0.05, so d ≥ 0.01 is a multiple of 0.01 and y1, y4 stay inside the allowed ranges; counted in thousandths, y1 and y4 end in 1 and 9 in even columns and in 2 and 8 in odd columns, while the cut heights of R end in 0. Hence no cut of a copy has the same height as a cut of a neighbouring column, and no four rectangles meet. In each copy α, β, γ, δ are pairwise disjoint and do not reach the boundary of the filler, so any solution has at least four guards strictly inside every copy; four suffice to cover the copy, at the vertices (1,3), (4,4'), (2,1'), (3,2), where 1' and 4' are the moved heights. Thus opt(R') ≤ opt_W + 4h: a solution for W uses vertices of R, which are still vertices of R'. For ≥, delete from a solution of R' all guards strictly inside copies (at least 4h of them; they are incident to no target). The remaining guards cover W. Such a guard is either a vertex of R, or a new vertex on the side of a filler, incident to at most one target, and then can be replaced by a corner of that target. ∎

**Proof of the theorem.** R' is built in polynomial time and has |W| + 11h rectangles, polynomially many. By Lemmas 4, 5, 6, G0 has a vertex cover of size at most k if and only if R' has a set of at most k + Σ_e (L_e−1)/2 + 4h vertex guards covering all rectangles. ∎

The same construction shows that the variant where only a given set of rectangles must be covered is NP-complete already for rectangulations made of vertical strips, each cut into rectangles.

## 5 Computer checks

These are consistency checks of the construction; the proof does not depend on them. All in `programs/`, outputs in `logs/`.

* `templates.py`: the twelve cell types of Lemma 3, including connectivity.
* `exhaustive.py`: builds R for every subgraph of the w×h grid with all degrees 2 or 3 in which every component has a vertex of degree 3 and suppression gives a simple graph (grids 3×3, 3×4, 4×3, 3×5, 4×4: 4, 54, 54, 423, 1782 graphs) and checks guillotine, valence, number of vertices 2n+2, that each target lies in exactly two maximal traces, that the branch nodes sit at the degree-3 vertices, that the paths between them are odd and match the edges of G0, and that they use every target: no failure.
* `bigrandom.py`: the same for 150 random such subgraphs of grids up to 7×6: no failure.
* `check.py`: the minimum from an integer program equals vc(G0) + (|W| − |E(G0)|)/2 in 300 trials; with all fillers replaced by Φ with the heights of Lemma 6 (60 trials, 1063 to 1763 rectangles) the minimum for all rectangles equals that number plus 4h.
* `brute.py`: the integer program agrees with exhaustive search on 200 small guillotine rectangulations.
* `ctrl.py`: with one type deliberately broken (LRU, column 3 set to [6,8]) some target does not lie in exactly two maximal traces in 30 of 30 inputs that use this type; with the intact type this happens in none of them.

## 6 Earlier work

[1] proves NP-completeness for general rectangulations, gives a linear algorithm when every rectangle touches the boundary, and states the guillotine case as open. On 2026-12-26 we searched DataCite (the arXiv number of [1]; guillotine, guard, rectangulation; author names), the arXiv API, the web, and GitHub repositories and issues for the topic words, and found no later work on the guillotine case. OpenAlex returned no record for [1], so we do not know which papers cite it.

## References

1. V. Cruz, A. P. Tomás, Complete Rectangulations are no Easier to Guard, arXiv:2611.36704v1, 2026.
2. R. Uehara, NP-complete problems on a 3-connected cubic planar graph and their applications, Technical Report TWCU-M-0004, 1996 (Theorem 3).
3. C. A. Duncan, M. T. Goodrich, Planar Orthogonal and Polyline Drawing Algorithms, chapter 7 of the Handbook of Graph Drawing and Visualization (ed. R. Tamassia), Theorem 7.3, which is due to R. Tamassia and I. G. Tollis, Planar grid embedding in linear time, IEEE Trans. Circuits Syst. 36 (1989) (not read).
