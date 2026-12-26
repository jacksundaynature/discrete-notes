# Referee report on report 192, frozen v1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the first draft (v1) of [AMR-2026-192](../papers/guillotine-rectangulations-vertex-guarding/paper.md); line, lemma and file references are to it. Its main point, a gap in the proof, was repaired in the next draft, which is the subject of [ANS-1032](ANS-1032-codex-review-guillotine-rvg-192v2.md). The programs of the reviewer are not included. In this copy every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `488ab1c254b3ae02f63ecec00a11c2c25579af61726dcf64e02ba4bc3509573a`.

**Verdict — GAP as submitted, repairable.** The small-grid experiments do not establish Lemma 4 for arbitrary drawings. A hand proof is given below. I also found a false equivalence in Lemma 2, an omitted hypothesis concerning cycle components, and a missing argument for perturbing adjacent fillers. All three have short repairs. **With these repairs and the corrected references, the NP-completeness reduction is PROVED.** The formula for the optimum is correct on the instances produced by the reduction.

I verified the manifest SHA-256 `5943367cbea70bf8f31c0721fb3d9ca495376101c218b7084d4aec74d220b60c` and all 16 entries. Line numbers below refer to `paper.md` unless a program or log is named.

## 1. Verdicts by item

| Lines | Verdict | Finding |
|---|---|---|
| 7, 19, 86 | **CORRECT** | The conditional theorem and partial-result label are appropriate for v1. The title and the description of the finite verification need qualification. |
| 9–15, 21 | **CORRECT** | The problem, incidence convention, guillotine cuts and conjecture agree with [1]. The conjecture concerns polynomial time, so the consequence of NP-completeness requires the qualification “unless P = NP.” |
| 25–31 | **CORRECT** | Lemma 1 and both inequalities hold. Treat length one separately in line 31. |
| 36, 55 | **GAP** | Specify the bounding box and exclude components consisting entirely of degree-two vertices. The guillotine construction itself is correct. |
| 38–53, 71–74 | **CORRECT** | The templates implement the required subdivision under the clarified hypothesis. The hand proof below also justifies the parity algorithm before it is run. |
| 59–63 | **WRONG** | The “if and only if” for a given set of guards fails under enlargement. The equality of the two minima is **CORRECT**. |
| 65–67, 89 | **GAP** | The source assumes disjoint holes. Adjacent fillers require coordinated offsets. Four suitably chosen guards suffice. Arbitrary four guards hitting the cores need not cover the gadget. |
| 76, 78 | **GAP** | The local incidence observation is sound. Coverage of all local configurations by the tested grids and the global subdivision conclusion do not follow from it. |
| 82 | **CORRECT** | Both directions of the optimum and threshold formulas follow after the repairs. |
| 87, 100–101 | **WRONG** | The claimed identity of the source restrictions is false. Reference 3 alone gives insufficient support for cubic hardness. The drawing theorem needed here is available. |
| 76, 88–89 | **COMPUTED** | The stated zero-failure totals are reproducible. The size range is wrong, the control changes two things, and the frozen logs omit the retry count. |

## 2. Lemma 1 and the guard graph

### Lemma 1, lines 25–31 — CORRECT, PROVED

Assume, as usual for a subdivision, that the internal vertices of different replacement paths are fresh and disjoint. Write \(L=2r+1\). If the first endpoint is selected, take \(p_2,p_4,\ldots,p_{2r}\). If only the last endpoint is selected, take \(p_1,p_3,\ldots,p_{2r-1}\). These choices also work when both endpoints are selected.

For the lower bound the \(r\) disjoint edges \(p_1p_2,\ldots,p_{2r-1}p_{2r}\) require \(r\) internal vertices. If neither endpoint is selected, the \(r+1\) disjoint edges
\[
p_0p_1,\ p_2p_3,\ \ldots,\ p_{2r}p_{2r+1}
\]
must all be covered internally. This proves the extra unit directly. For \(L=1\) the uncovered-endpoints case is impossible and the internal cost is zero. Line 31's “\(L-2\) inner edges” needs this exception. The manuscript's forcing argument works for \(L\ge3\).

Adding one endpoint for each uncovered original edge costs at most the sum of the extra units, even if several additions coincide. This proves exactly the displayed identity in line 25.

### Lemma 2, lines 59–63 — WRONG as stated, equality PROVED

Line 61 says that “a set of vertices covers all targets if and only if the corresponding maximal traces … form a vertex cover of G.” Enlarging a trace can add a missing target.

For a counterexample, use three consecutive targets \(a,b,c\) in a straight horizontal run, with the two maximal traces at \(b\) equal to \(\{a,b\}\) and \(\{b,c\}\). Take \(b\) in column 2 of ordinary LR. Columns 1 and 3 have singleton traces at their upper endpoints \(8.1\), above their adjacent columns' targets. Take guards realizing all maximal traces except the two at \(b\), and add guards with traces \(\{a\}\) and \(\{c\}\). They miss \(b\). Enlarge those singletons to \(\{a,b\}\) and \(\{b,c\}\). The resulting set contains every node of \(G\).

Replace the equivalence by these two statements.

* From a guard cover, enlarge each trace to a maximal trace and discard duplicates. Every target remains covered, giving a vertex cover of no greater size.
* From a vertex cover, choose one **realizing vertex** for each selected maximal trace. Every target has a selected endpoint, giving a guard cover of the same size.

Thus \(\mathrm{opt}_W(R)=\mathrm{vc}(G)\). The graph uses distinct traces as sets, so multiple realizations of one trace give one node.

## 3. Hand proof of Lemma 4

**GAP in the justification at lines 76–78. PROVED below for the reduction.**

At lines 36 and 71 require that **every component of \(H\) contains a branch vertex**, or simply start with a connected cubic graph. Equivalently, specify that \(H\) is a subdivision of the simple cubic graph \(H_0\). This also fixes the meaning of suppression on cycle components.

### Geometry and slicing, lines 36–55 and 72 — CORRECT

Translate the minimum grid coordinates to zero. Take all consecutive columns from 0 through \(6(X_{\max}+1)-1\), optionally with the program's extra empty column, and set \(\mathrm{top}=12(Y_{\max}+1)+2\). Include columns without targets as single fillers. This supplies the missing bounds in line 36. For arbitrary disconnected inputs of widely separated coordinates, compact unused coordinate gaps first or state the size bound in terms of the bounding grid. For the drawing used in line 82 the grid already has polynomial span.

Use closed rectangles, with the tabulated numbers giving their endpoints. Fill only **positive** gaps. In one column the listed interiors are disjoint. At a row boundary only offset 2 can carry targets up to or down from that boundary. These targets meet exactly along a prescribed vertical connection. Every horizontal cut is an endpoint of a target. Before shifting, all endpoints are multiples of \(1/2\) except \(5.3\) in odd offset 3. After shifting, even columns have multiples of \(1/2\), and odd columns have multiples of \(1/2\) plus \(0.1\), or \(5.4\) modulo 12. Thus neighboring columns have no common interior cut height. Four-way meetings are impossible.

Cut off columns successively by full vertical cuts, then cut each column at the ordered horizontal endpoints. This is a guillotine tree. Every cut adds one rectangle and two new vertices, since it ends away from existing side vertices. Starting with four vertices gives \(2n+2\).

### All maximal traces, lines 38–51 and 73–74 — CORRECT

Here is a smaller hand check than a table of \(3\times3\) neighborhoods. Denote the target in offset \(i\) by \(i\), and stacked targets in offset 2 by \(A,B,C\) from bottom to top. A word such as \(01A345\) lists consecutive targets. An external letter \(L,R,U,D\) denotes the continuation into the corresponding neighboring cell. A dash between consecutive targets represents a maximal pair trace, except at a displayed triple.

The complete incidence rule is as follows.

* Two successive targets in a column give a pair at their common cut on either side. If a target across the cut contains that height, the trace on that side is a triple.
* Two targets in neighboring columns with positive vertical overlap occur together at an endpoint of their overlap. A pair contained in a triple is discarded. Adjacent columns have no coincident endpoint.
* Every trace of size at least two comes from one of these events. Every vertex is on a column boundary, with at most one column cut there. Outer boundaries give only same-column incidences.

The cross-cell events are especially simple. Across a horizontal connection, offset 5 at \([6.1,8.1]\) meets the next offset 0 at \([5,7]\). Across a vertical connection the last and first offset-2 targets meet at the row boundary, with no target in offsets 1 or 3 at that height. All other contacts across cells are excluded by the table. In particular, any target at offset 0 or 5 requires the corresponding horizontal direction, and only a vertical port reaches height 0 or 12. The scale-two construction gives matching ports, including after a toggle.

The internal lists below give all maximal incidences. At a branch the three words are read **from the triple outward**. The first target of each word belongs to that triple. Adjacent letters within a word give pairs, and its last target connects to the indicated neighboring cell.

| Type | Chain or arms | Triple |
|---|---|---|
| LR | \(L-012345-R\) | — |
| LR* | \(L-01BA345-R\) | — |
| UD | \(D-AB-U\) | — |
| UD* | \(D-ABC-U\) | — |
| LU, LD | \(L-012-U\) or \(L-012-D\) | — |
| RU, RD | \(U-2345-R\) or \(D-2345-R\) | — |
| LRU | \(10-L,\ A345-R,\ B-U\) | \(\{1,A,B\}\) |
| LRD | \(10-L,\ B345-R,\ A-D\) | \(\{1,A,B\}\) |
| LUD | \(10-L,\ B-U,\ A-D\) | \(\{1,A,B\}\) |
| RUD | \(345-R,\ B-U,\ A-D\) | \(\{A,B,3\}\) |

For clarity, the nonuniform overlaps that determine the table can all be checked at the two sides of offset 2.

* In LR*, offset 1 starts at \(6.1>5.5\), and offset 3 ends at \(5.4<5.5\). They meet only \(B\) and \(A\), respectively. Offset 3 reaches past 5, so it meets 4. The split \(A,B\) gives a pair on both sides.
* In LRU and LRD, offset 1 straddles 7. Offset 3 is respectively \([4.1,6.1]\) or \([7.6,10.1]\), meeting only \(A\) or only \(B\). It meets offset 4 because \(6.1>5\) or \(7.6<8\), respectively. Offset 4 meets 5 in both cases.
* In LUD and RUD exactly one neighboring target straddles 7. The other side has no horizontal arm. In all four branch types the bare pair \(\{A,B\}\) and both pairs with the straddling target are contained in the triple. The realizing triple is at local \((2,7)\) for LRU, LRD and LUD, and \((3,7)\) for RUD.
* In UD and UD* the adjacent columns are empty at the internal splits. The remaining ordinary horizontal overlaps are \([5,7]\) with \([6.1,8.1]\), or a turn interval \([5,12]\) or \([0,7]\) with \([6.1,8.1]\). Each overlap has positive length.

These checks exhaust the same-column contacts and adjacent-column overlaps. No singleton is maximal because every target occurs in the lists. Each target occurs in exactly two distinct maximal traces, counting the continuation at a port. Each pair gives a degree-two node and each triple a degree-three node. Reading the lists across cell boundaries shows that each arm continues uniquely along its grid edge, and a degree-two cell passes it through to its other port. Every target is used. Thus following the paths of \(H\) gives precisely the paths of \(G\), with no additional component under the stated component hypothesis.

### Parity and locality, lines 53, 74, 78 — CORRECT construction, GAP in the finite inference

The table holds **for every choice of starred midpoint cells**. It first identifies the paths with no stars. Each path contains a midpoint because each original edge uses at least one unit grid edge. LR* changes six targets to seven and UD* changes two to three, preserving both ports. Different suppressed edges have disjoint midpoint sets. Toggle one midpoint of each even path. This proves oddness simultaneously and removes any apparent circularity in defining \(P\).

The raw target incidences are local. Testing maximality also requires considering competing traces containing a common target. The interval argument above handles that comparison explicitly. Choosing \(P\) and identifying the other end of a path involve arbitrarily long paths. Line 78 gives no extension theorem showing that every required local pattern occurs in a tested small graph, no enumeration of independently prescribed star states, and no proof that all targets occur on the compared paths. Exhaustion of those boxes alone cannot supply those implications.

There is a concrete reason to specify the component hypothesis. Take the perimeter of a \(3\times3\) vertex grid and join its center to the left, right and upper side midpoints. Suppression gives \(K_4\). Add a disjoint unit square. If suppression silently drops pure cycles, the branch-pair comparison still gives \(K_4\), but the square contributes an extra cycle to \(G\). With no stars it has \(3+3+4+4+2\cdot6+2\cdot2=30\) targets and costs 15 guards. The formula happens to absorb this even cycle, but the claimed subdivision inference needs an argument. Requiring every component to have a branch eliminates the issue entirely.

## 4. Filling the rectangles, lines 55, 65–67, 89

**CORRECT guillotine property and optimum. GAP in the perturbation argument. WRONG if “these four guards cover all of Phi” means any four core guards.**

[Cruz and Tomás, §2.1–2.2, Lemmas 1–2 and Theorem 2](https://arxiv.org/abs/2611.36704) use pairwise disjoint holes. Here even two adjacent empty columns can be fillers. Their unperturbed shell cuts can coincide. The source's independent choice for disjoint holes needs the following extension.

Process the \(h\) fillers in any order. For each new gadget forbid the heights of all old vertices and all previously introduced boundary endpoints on its two vertical sides. Choose the two shell heights in disjoint small bands around normalized heights 1 and 4, for example \((1,1.25)\) and \((3.75,4)\), with the adjoining rectangles extended or shortened consistently. Only those two cuts reach the vertical boundary. No cut ends on the top or bottom except at old corners. The later gadget in any adjacent pair avoids the earlier one's endpoints. This excludes all new four-way meetings. With \(F\) forbidden heights, \(F+1\) evenly spaced interior candidates per band suffice. The original coordinates have bounded denominators, and these choices have polynomial bit length. This gives a deterministic polynomial construction.

For slicing, first isolate each filler by the original tree. Cut off the top and bottom shells, then cut the middle band vertically at normalized \(x=1,2,3,4\). Cut the two core-bearing strips horizontally at 2 and 3. This tree works with the perturbed shell heights. Replacing each filler leaf by its tree proves the final guillotine property.

The four cores are pairwise disjoint and strictly interior. Each requires a distinct interior guard. For sufficiency use the four specific triple points of [1, Lemma 1], in its notation
\[
(\alpha,L,H_L),\quad(\beta,T,R),\quad
(\gamma,V,B),\quad(\delta,V,H_R).
\]
They cover all eleven rectangles. Four guards chosen at the four core corners nearest the four outside corners can miss \(V\), so line 67 should distinguish necessity from this explicit choice.

All old vertices survive. A new boundary endpoint sees at most one old target because it avoids every old vertex. Replace such a guard, when needed, by any old corner of that target. Interior gadget guards see no target. Consequently any full cover of size \(q\) gives an old target cover of size at most \(q-4h\), and an old target optimum extends by four per filler. This proves the equality even when fillers touch.

## 5. Hardness, drawing and assembly

**Lines 21, 82, 87, 100 — CORRECT hardness fact, GAP in reference 3, WRONG attribution to [1].** Garey and Johnson's *The rectilinear Steiner tree problem is NP-complete*, SIAM J. Appl. Math. 32(4), 826–834 (1977), Lemma 1, is cited for planar vertex cover of **maximum degree three**. Line 87's “in the same form” is false. Section 2.1 of [1] starts with a non-bipartite, 3-connected cubic planar graph of girth greater than three. A directly sufficient source is Eric Seo, Christopher-Lloyd Simon and Ben Stucky, *The complexity of pinning simple multiloops*, Lemma 3.1, p. 15, which states NP-completeness for 3-connected cubic planar vertex cover and credits Uehara. Start with that class. [Seo–Simon–Stucky, Lemma 3.1 and bibliography](https://arxiv.org/pdf/2602.07344#page=15) · [Cruz–Tomás, §2.1](https://arxiv.org/abs/2611.36704)

There is also a short way to bridge the degree restriction using only the maximum-degree-three result. For each missing unit of degree at a vertex \(v\), attach a fresh \(K_4\) with one edge \(ab\) subdivided by \(s\), and add \(vs\). The gadget needs at least three vertices since its independence number is two. It has a three-cover containing \(s\) and the other two original vertices besides \(a,b\). Hence each attachment adds exactly three regardless of the choice at \(v\). Draw it in a free sector at \(v\) with \(s\) on its outer face. This produces a simple cubic planar graph, possibly with bridges. The 3-connected source above makes the drawing citation especially straightforward.

**Lines 82, 87, 101 — CORRECT drawing result.** Use R. Tamassia and I. G. Tollis, *Planar grid embedding in linear time*, IEEE Trans. Circuits Syst. 36(9), 1230–1234 (1989). Duncan and Goodrich, Theorem 7.3, explicitly give the biconnected maximum-degree-four plane case with \(O(n^2)\) area and at most \(2n+4\) bends. An embedding is computable in polynomial time. Rank-compress the vertex and bend coordinates separately in each axis to obtain \(O(n)\times O(n)\) directly. Strict order and equality of coordinates are preserved. Subdivide every segment into unit edges, retaining only the drawn edges. The resulting grid subgraph has the desired suppression. Kant's *Drawing planar graphs using the canonical ordering*, Algorithmica 16, 4–32 (1996), is correctly titled but unnecessary here. [Duncan–Goodrich, §7.3.1, Theorem 7.3 and references](https://cs.brown.edu/people/rtamassi/gdhandbook/chapters/orthogonal.pdf#page=12)

**Lines 19–21, 55, 82 — CORRECT after the repairs, PROVED.** The grid contains \(O(n^2)\) lattice points. Each occupied cell contributes constantly many targets, and each column has at most one more filler than targets. Filling adds ten rectangles per filler. The construction, path walks, coordinate output and threshold computation are polynomial. In NP, a certificate can include the slicing tree as well as the guards if recognition of the input restriction is required.

Write \(D=(|W|-|E(H_0)|)/2\). The path decomposition partitions \(W\) and all lengths are odd, so \(D=\sum_e(L_e-1)/2\) is integral. A cover of size \(k\) extends along the paths, realizes its traces and fills the gadgets using at most \(k+D+4h\) guards. In reverse, remove all interior gadget guards, move any new boundary guards as above, enlarge traces, then apply the lower-bound construction of Lemma 1. A full cover of size \(q\) yields a cover of \(H_0\) of size at most \(q-4h-D\). Therefore
\[
\boxed{\mathrm{opt}_{\rm RVG}(R')
=\mathrm{vc}(H_0)+\frac{|W|-|E(H_0)|}{2}+4h.}
\]

## 6. Checks and controls — COMPUTED

I independently generated edge subsets row by row using open vertical edges and degree constraints. I built target intervals in integer tenths, intersected target endpoints with adjacent columns, removed pairs contained in triples, and compared branch locations and endpoint/length multisets with counts obtained by walking \(H\). I tested the unstarred construction and then starred the first midpoint on each even branch path. I also checked that the branch walks account for all targets whenever every component has a branch. This check used target geometry directly and omitted fillers.

| Grid | Degree-filtered instances | Simple suppression, every component branched | Discrepancies in independent trace/path check |
|---|---:|---:|---:|
| \(3\times3\) | 22 | 4 | 0 |
| \(3\times4\) | 287 | 54 | 0 |
| \(4\times3\) | 287 | 54 | 0 |
| \(3\times5\) | 3,081 | 423 | 0 |
| \(4\times4\) | 8,885 | 1,782 | 0 |

**Line 76, `exhaustive.py` lines 14–59, 66–78 — CORRECT counts, GAP in scope.** The five counts total 12,562. Degrees are tested on endpoints of selected edges. The program includes nonsimple suppressions and separate cycles. Its line 72 tests duplicate grid edges, which cannot occur in the mask enumeration. Lines 38–58 start walks only at branches. Line 23 checks an upper degree bound, and the walks reject reachable leaves. A detached degree-two cycle escapes the path comparison. Add an assertion that all target edges were traversed, counting each twice in the directed walks. Report the five boxes explicitly. The logs do not enumerate every smaller dimension separately or all possible parity assignments.

**Line 76, `bigrandom.py` lines 3–12, `brute.py` lines 20–41 — CORRECT.** I reproduced the frozen outputs with seeds 21 and 1 respectively. The 150 large trials had zero failures and maximum 905 rectangles. The 200 small trials had zero mismatches. The brute-force test shares the incidence routine with the integer program, so it checks optimization on that incidence data.

**Lines 76, 88, `check.py` lines 8–21, 112–145, 149–196 — CORRECT equalities, WRONG size range.** I reproduced both logs exactly with `check.py 3 300 0` and `check.py 11 60 1`, instrumenting the trial loop to count inputs and filling attempts. There were 33 and 19 distinct accepted grid edge sets respectively. All 300 partial and 60 full comparisons agreed. The full log spans **1,063–1,763** rectangles, with 1,063 already at `check_full_rvg.txt:10`. All 60 records satisfy both the \(4h\) cost increment and the \(10h\) rectangle increment. The solver uses floating-point MILP with optimal status and rounding. These are numerical comparisons. The `wl` comparison at line 162 cannot distinguish cubic graphs of equal order because all colors stay uniform. The branch-pair test in `exhaustive.py` is stronger. The optimum comparison tests the combined formula, so line 88 should avoid describing each trial as a separate verification of Lemma 1.

**Line 76, `ctrl.py` lines 3–11, `check.py` lines 141–150 — CORRECT detection, GAP in control design.** I reproduced 30/30 failures, all at `check.py:145`, the two-endpoint assertion. `bad=True` also disables parity selection. Holding parity off for both templates on the same 30 inputs, I found zero offending targets in every intact instance. The broken template produced one offending target in 23 cases and two in seven. This isolates the template defect. At the modified LRU split both neighbors straddle 7, so two triples absorb the pair between the stacked targets and disrupt the intended incidences. The control catches a structural failure before the objective comparison.

**Line 89, `check.py` lines 63–72, 165–173 — GAP in reproducibility.** The log records successful trials and omits rejected offsets. My seed-11 replay reproduced the full log with **62 filling attempts for 60 successes**, hence two rejected attempts. The claimed “once in 61 attempts” cannot be recovered from the frozen log. Record the seed and retry counts or drop that sentence. The deterministic construction in §4 removes dependence on random retries.

## 7. Status and earlier-work check

**Lines 1, 7, 19, 76, 78, 86, 94 — GAP in wording.** Keep **partial result, conditional on Lemma 4** for frozen v1. “Computer-verified local lemma” in the title suggests complete coverage of a sufficient finite family. The programs establish the specified finite tests. Line 7 also lists a Lemma 5 absent from the text and overstates the completeness of Lemmas 2 and 3. With the hand proof and repairs above, the reduction establishes NP-completeness. A polynomial-time algorithm as conjectured would then imply \(P=NP\). [Cruz and Tomás, concluding paragraph, p. 14](https://arxiv.org/abs/2611.36704)

I made one plain web search on 2026-12-26 JST using `"guillotine" "rectangulations" vertex guarding NP-complete "Complete Rectangulations" OR "RVG" OR "guarding rectangular partitions"`. The results included the source paper, presentations of it and indexed formalization fragments about guillotine trees and guards. I found no resolution of the general guillotine question in the returned results. The formalization pages were inaccessible on direct opening. I checked the cited results separately through the source text and the linked theorem statements. No novelty claim follows from this search. [Source paper](https://arxiv.org/abs/2611.36704) · [Indexed guard definition](https://rainwangphy.github.io/aftd-platform/d/guillotine_min_guards/)
