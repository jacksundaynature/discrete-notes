# Referee report on report 192, frozen version 2

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the second draft (v2) of [AMR-2026-192](../papers/guillotine-rectangulations-vertex-guarding/paper.md); the line references are to it. The corrections it asks for were made in the third draft, which is the subject of [ANS-1034](ANS-1034-codex-confirm-guillotine-rvg-192v3.md). The programs of the reviewer are not included. In this copy every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `aec08d3dc2094fda61c5995947a730aeedd2654f9a8469c58f50f063567efb7d`.

**Verdict — CORRECT, PROVED for the standard “at most \(k\)” decision problem.** The hand proof in lines 50–66 closes the main gap in version 1. The twelve cell types suffice for arbitrary drawing sizes. The revised filler argument also works when fillers share sides. I found no counterexample to the reduction or the optimum formula.

Two wording corrections matter for the theorem. Specify **at most \(k\)** in line 11 and **start with Uehara’s 3-connected cubic planar instances** in lines 17–21. The latter makes the drawing theorem’s hypotheses explicit. I give the remaining corrections and the changes to the previous review below.

I checked the requested frozen-v2 manifest and all 17 entries. The manifest and paper hashes begin `eea7f08a` and `59ff39af`. Line numbers refer to `paper.md` unless a program is named.

## 1. Construction and hand proof — PROVED

| Lines | Verdict | Finding |
|---|---|---|
| 11–17 | **GAP** | “Are there \(k\) vertex guards” leaves the budget ambiguous. Line 78 and [1], Definition 2, use at most \(k\). With distinct guards, a single rectangle and \(k=5\) distinguish the readings. Insert “at most” in line 11. Membership in NP is correct. A certificate may include the slicing tree if the restriction itself must be verified. |
| 21–25, 42, 44–46 | **CORRECT** | The drawing supplies a subdivision with no separate cycle component. The \(0.05\) shift separates adjacent cut heights for every size. Full vertical cuts followed by full-width cuts within each column give a slicing tree. |
| 50–54, Lemma 2 | **CORRECT** | The revised clique statement and both realization claims hold, including at T-junctions. |
| 27–42, 56–58, Lemma 3 | **CORRECT** | All twelve contact graphs, port identities and arm sizes agree with the table. One-target arms include their triangle corner. |
| 60–62, Lemma 4 | **CORRECT** | The only intercell contacts are the prescribed port pairs. The line-graph identification and independent parity choices hold for arbitrary drawings. |
| 66 | **CORRECT** | Both guard-to-cover and cover-to-guard conversions work. This resolves the false equivalence about individual guard sets in version 1. |
| 68–72, Lemma 5 | **CORRECT** | The odd-path argument gives the exact additive cost, including the extra unit for an uncovered original edge. |
| 74–76, Lemma 6 | **CORRECT** | The sequential height choice, four specified guards, preservation of old vertices and replacement of new boundary guards close the earlier gaps. |
| 78–80 | **CORRECT** | The full and target-only reductions follow with polynomial output size. A fixed-denominator choice of heights is given below. |

### Lemmas 2–4 and the guard equality

**Lines 50–54.** A trace consists of intervals containing the guard height in at most two consecutive columns. Within either column two such intervals share an endpoint. Across columns the larger lower endpoint of an intersecting pair provides a partition vertex. In a triangle, two intervals must be stacked in one column. The third interval contains their common endpoint because it meets both. This gives a single vertex realizing the triple. The argument uses closed incidence, including a point in the relative interior of a rectangle side, as required by [1]. [Cruz and Tomás, §1.1](https://arxiv.org/pdf/2611.36704#page=3)

**Lines 29–40, 56–58.** Number targets from zero in table order, lower first within a column. The following lists give all contacts by consecutive entries along each path, together with the three edges of each indicated triangle.

| Type | Path or triangle | Arms from triangle corners to ports |
|---|---|---|
| LR | \(0,1,2,3,4,5\) | |
| LR* | \(0,1,3,2,4,5,6\) | |
| UD | \(0,1\) | |
| UD* | \(0,1,2\) | |
| LU, LD | \(0,1,2\) | |
| RU, RD | \(0,1,2,3\) | |
| LRU | \(\{1,2,3\}\) | \(L:1,0\quad R:2,4,5,6\quad U:3\) |
| LRD | \(\{1,2,3\}\) | \(L:1,0\quad R:3,4,5,6\quad D:2\) |
| LUD | \(\{1,2,3\}\) | \(L:1,0\quad U:3\quad D:2\) |
| RUD | \(\{0,1,2\}\) | \(R:2,3,4\quad U:1\quad D:0\) |

The sensitive comparisons are in column 3. In LR* its raised top \(5.35\) lies below \(5.5\), while column 1 starts at \(6.05\). In LRU the raised top \(6.05\) lies below \(7\). In LRD the raised bottom \(7.55\) lies above \(7\) and below the next column’s top \(8\). These inequalities select the proper member of each stacked pair. In the three-way cells the other straddling neighbour creates exactly the displayed triangle.

**Lines 21–23, 62.** Horizontal contact across a cell boundary requires columns 5 and 0. Their intervals overlap in \([6.05,7]\) relative to the same row and stay strictly inside it, excluding diagonal contacts. Vertical contact requires both targets to reach the common row boundary. Only column 2 reaches it, and this column is even. Doubling the drawing puts a midpoint between the endpoints of each used unit edge. Thus the facing directions agree even where two drawn paths run close together. Empty cells contribute no targets.

For each original edge, concatenate its two endpoint arms and the intervening paths, keeping the two targets at every port join distinct. Make these targets successive **edges** of a fresh path in \(G\). At each original vertex the three first edges are pairwise adjacent in the line graph, precisely the cell triangle. All remaining adjacencies are consecutive pairs on paths. This accounts for every target because suppressing \(H\) gives \(G_0\). Each path contains at least two endpoint targets and two midpoint targets. Starring one midpoint toggles only that path’s parity. The internal nodes are private to their paths, so no triangle survives in \(G\).

**Line 66.** Two incident edges \(ab,ac\) in a clique of \(L(G)\) force any further edge in it to contain \(a\) or to be \(bc\). Triangle-freeness excludes \(bc\). A singleton can use either endpoint and an empty trace can be dropped. Hence every guard solution yields a vertex cover of at most its size. Conversely, every node has degree two or three, so Lemma 2 realizes its whole star with one guard. This proves \(\mathrm{opt}_W=\mathrm{vc}(G)\).

### Lemmas 5–6 and the threshold

**Lines 68–72.** For \(L=2t+1\), the \(t\) disjoint internal pairs force at least \(t\) internal cover vertices. If both endpoints are omitted, equality would force the odd-indexed choices from \(p_1\) onward and leave \(p_{2t}\) unchosen, contradicting the last edge. Charging one additional vertex for each such path pays for extending the selected original vertices to a cover of \(G_0\). The alternating choices in line 70 attain the upper bound starting from any cover of \(G_0\).

**Lines 74–76.** The eleven rectangles and four guard incidences agree with [1]. The displayed guards cover respectively \((\alpha,L,H_L)\), \((\beta,T,R)\), \((\gamma,V,B)\) and \((\delta,V,H_R)\). The four closed cores stay disjoint and strictly interior. Each filler replaces a leaf of the original slicing tree. Inside it, the middle vertical rectangle separates the two stacks, and no internal vertical cut reaches the filler’s top or bottom. The sequential choice deals with adjacent fillers because the later copy avoids the earlier side cuts as well as all original cuts. A new side guard covering zero targets can simply be discarded. [Cruz and Tomás, §2.2, Fig. 2 and Lemmas 1–2](https://arxiv.org/pdf/2611.36704#page=5)

A deterministic implementation also settles the coordinate-size detail in line 78. For a filler with actual bottom \(b\), top \(t\), and column \(c\), put \(d=(t-b)/5\) and choose

\[
y_1=b+d+\varepsilon_c,\qquad
y_4=t-d-\varepsilon_c,\qquad
\varepsilon_c=\frac{1+(c\bmod 2)}{1000}.
\]

Original heights lie in \(\frac1{20}\mathbb Z\), so \(d\ge 1/100\) and the unperturbed fifths lie in \(\frac1{100}\mathbb Z\). In thousandths, the new side heights have residues \(1,9\) modulo 10 in even columns and \(2,8\) in odd columns. Original cuts have residue zero. This excludes every collision across columns and preserves the required order inside each copy. The formula uses a common denominator of 1000.

**Lines 66–80.** Put \(D=\sum_e(L_e-1)/2=(|W|-|E(G_0)|)/2\). A size-\(k\) cover extends to a cover of \(G\) using \(D\) additional vertices, then to target guards and four guards per filler. Conversely, from \(q\) full guards, deleting interior guards and moving or discarding new side guards gives at most \(q-4h\) original target guards. The star conversion and Lemma 5 give a cover of \(G_0\) of size at most \(q-4h-D\). Thus

\[
\boxed{\mathrm{opt}(R')=\mathrm{vc}(G_0)+D+4h.}
\]

Stopping at \(R\) gives line 80. The construction uses constantly many targets per occupied cell, at most \(|W|+N\) fillers and \(|W|+11h\) final rectangles.

## 2. Citations and scope

- **Lines 17, 21, 100 — CORRECT hardness result.** Uehara’s Theorem 3 explicitly includes 3-connectivity, cubicity, planarity and girth greater than three. Its size-\(k\) formulation gives the required budget problem by padding a cover for \(k\le |V|\) and handling larger exact-size instances separately. The reduction needs no additional non-bipartiteness assumption. The new primary citation resolves the earlier source issue. [Uehara, Theorem 3, p. 2](https://www.jaist.ac.jp/~uehara/pdf/triangle.pdf#page=2)
- **Lines 17–21, 101 — CORRECT drawing result, GAP in the stated application of the biconnected case.** “A cubic planar graph” alone need not be biconnected. For example, join the subdivision vertices of two separately subdivided copies of \(K_4\) by a bridge. Write “Take a 3-connected cubic planar graph of girth greater than three from [2], compute a plane embedding, and apply [3].” It is biconnected and has maximum degree at most four. Duncan and Goodrich, Theorem 7.3, attribute the \(O(n^2)\)-area, at-most-\(2n+4\)-bend result to Tamassia and Tollis. The handbook also describes the construction. Retain only drawn grid edges when subdividing. [Duncan–Goodrich, §7.3.1, p. 234](https://cs.brown.edu/people/rtamassi/gdhandbook/chapters/orthogonal.pdf#page=12)
- **Line 7 — WRONG as a general statement.** “Orthogonal grid drawings of planar graphs” needs the degree restriction. \(K_{1,5}\) has only four possible grid directions at its center. The gadget cross-reference should read **Lemma 6**. Line 3 still says “version 1” in the requested frozen-v2 package.
- **Lines 7, 11–15, 95, 99 — CORRECT for the source’s results and conjecture.** The conjecture concerns the full guillotine class. The negative answer is conditional on \(P\ne NP\). I checked the statements of the cited theorems and the source gadget. I did not audit Uehara’s underlying hardness proof or reread the original 1989 article. [Cruz and Tomás, pp. 5, 12 and 14](https://arxiv.org/pdf/2611.36704)

## 3. Checks and controls — COMPUTED

The following results concern frozen v2. I parsed the manuscript table independently, used integer twentieths, and computed closed-rectangle contacts. I also replayed the supplied checks.

| Lines | Verdict | Result |
|---|---|---|
| 58, 86 | **CORRECT** | All 116 within-cell pairs gave the 47 contacts described above. All \(12^2\cdot8=1,152\) ordered type and neighbour-offset cases gave exactly the expected facing-port contacts. `templates.py` reproduced its log. |
| 87 | **CORRECT** for the listed tests | Independent row-by-row generation followed by the frozen `strict` check passed on 22, 287, 287, 3,081 and 8,885 instances respectively, totaling 12,562. |
| 88 | **CORRECT** | The seed-21 replay reproduced 150 successes and a maximum of 905 rectangles. |
| 89 | **CORRECT** | Seeds 3 and 11 reproduced the 300 target-only and 60 filled trials. The revised upper-size description fits the log. All 60 filled records satisfy both cost and rectangle-count increments. These are numerical MILP results. |
| 90 | **CORRECT** | Seed 1 reproduced 200 agreements on small instances. |
| 91 | **CORRECT** | The broken LRU produced 30 detections in 30 trials. Holding parity selection off for both versions on matched inputs gave zero offending targets with the intact type and one or two with the broken type in every trial. |

**Lines 58, 86 — GAP in the standalone path assertion, repaired by the printed contacts and hand check.** `templates.py:35–39` accepts a disjoint path and four-cycle under its degree, edge-count and triangle tests. Add a connectivity test or walk from one port and require all targets to be visited. The actual twelve rows pass the stronger test.

**Lines 87–88 — GAP only if interpreted as testing the entire subdivision on every accepted input.** The revised scope correctly lists the boxes. The branch walks in `exhaustive.py:36–58` still omit separate cycle components. A \(3\times2\) ladder plus a disjoint unit square in the next two rows passes `strict` with 91 targets, including 30 on the separate cycle. The drawing in line 21 excludes such components, and line 84 now makes the experiments supplementary.

**Additional independent check.** On a \(3\times3\) perimeter with three spokes from the center to the left, right and top side midpoints, I reconstructed maximal traces directly from corner incidence for all 64 choices of starring the first midpoint on each of the six \(K_4\) paths. Exactly one choice made all lengths odd, giving \(5,11,13,15,17,31\). With the deterministic offsets above, the resulting 92 targets and 100 fillers gave 1,192 rectangles, \(2n+2\) vertices and maximum incidence three. This tests the geometry on one drawing. The general result follows from the hand proof.

## 4. Earlier-work check

I made one plain web search on 2026-12-26 JST using `"guillotine" "rectangulations" vertex guarding complexity Cruz Tomás RVG NP-complete 2611.36704`. The returned results included the source paper and presentations of it. I found no resolution of the general guillotine question in those results. The authors’ separate search history in line 95 was outside this check. [Source paper](https://arxiv.org/abs/2611.36704) · [Concluding conjecture, p. 14](https://arxiv.org/pdf/2611.36704#page=14)
