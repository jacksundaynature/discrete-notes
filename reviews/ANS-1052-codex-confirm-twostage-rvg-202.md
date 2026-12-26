# ANS-1052: Confirmation review of Report 202, frozen v2

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the second draft of [AMR-2026-202](../papers/two-stage-guillotine-vertex-guarding/paper.md); "v2" and the line numbers refer to this draft. The points of wording that it raises were changed afterwards and not reviewed again. The programs of the reviewer are not included. In this copy the number of the report is added to the title and every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `e195a5e550db151a3e20f9b49901662a40afec2478b599a93ac48049c94b3491`.

**Verdict — Theorem 1(a), Theorem 1(b) and Theorem 2 are CORRECT. I withdraw no claim from ANS-1048.** The revision repairs every previous GAP and WRONG item. The pocket certificates prove the exact costs \(10,12,11\), and the common-window calculation works even at the flat domain boundaries. Two local wording issues remain in Lemmas 1 and 4. Neither affects the reduction.

Line numbers below refer to frozen-v2 `paper.md` unless a different file is named. **PROVED** includes finite arguments checkable from the printed tables. **COMPUTED** identifies the range of each numerical check. I verified the supplied manifest against all its listed files. Its SHA-256 begins `8a2d5f62`.

## 1. Disposition of ANS-1048

| Previous finding, v1 lines | Verdict | Revised lines and grounds |
|---|---|---|
| **WRONG** — Consecutive cuts excluded all intended pockets, 28–36 | **REPAIRED** | 38–44. The two designated levels allow the corresponding domain boundaries. The prescribed cuts lie strictly between them. Strip indices are local, and the lowest and highest rectangles are relative to the block. |
| **GAP** — An arbitrary multiple of four could put cuts outside the slabs, 87, 95–97 | **REPAIRED** | 121, 140–156, 166. The base is the least multiple strictly above the largest lower boundary. The proof supplies a common window. The doubled bounding box includes empty cells and has flat outer horizontal boundaries. See §3 below for the rank convention and boundary wording. |
| **GAP** — Missing NP verifier, 13, 17, 119 | **REPAIRED** | 190. The certificate size, incidence check, acceptance condition and recognition of two-stage inputs are supplied. |
| **GAP** — Running time attributed to the drawing theorem’s displayed statement, 9, 24 | **REPAIRED** | 5, 34, 119, 213. The revision attributes the drawing bound to Theorem 7.3 and the algorithm to the accompanying construction using Theorem 7.2. |
| **GAP** — Uniform \(O(2^m n)\) proof, 19 | **REPAIRED** | 15, 23–25. Ordered-list merging, individual decisions at both boundaries, equal-height events and the unit-cost mask model are explicit. |
| **WRONG** — Exponential boundary loop in the old implementation, `dp.py` 47–57 | **REPAIRED** | `dp.py` 17–32, 33–51. Both boundaries now use the same one-vertex transition. The sorting qualification appears at `dp.py` 3 and paper 15, 29. |
| **GAP** — Missing \(3\times3\) row, 127 | **REPAIRED** | 200 and `logs/pexh.txt` 1–5. The first row now gives four admissible subgraphs and zero failures. I reproduced it. |
| **WRONG** — “up to about 4000 rectangles,” 128 | **REPAIRED** | 201 and `logs/pbig.txt` 24, 31. The maximum is **5,400**. Trial 24 gives \(1,910\) for both objective values. |

### Smaller points

- **REPAIRED — Lines 5, 11–13, 33, 119.** The text includes the \(P\ne NP\) qualification, the outside-strip exception, the exact-size to at-most conversion and the girth hypothesis. The cube with budget zero is a valid fixed no-instance.
- **REPAIRED — Lines 40–48, 192.** The proof now argues directly from a core rectangle’s two sides and closed height interval. It allows extra internal vertices on the domain boundary. The lower bound counts disjoint sets of internal guards and preserves the full target cost.
- **REPAIRED — Lines 158, 166, 172–180.** The text specifies disjoint interiors, counts targets along paths, says the program checks contacts, excludes cross-row and diagonal contacts, constructs \(G\) with targets as successive edges, and explains how to choose \(P\) before placing pockets.
- **NOT REPAIRED as an optional program check — Line 200, `pexh.py` 16–20, `pcheck.py` 9–16.** `valid` still checks area, maximum incidence, vertex count and guillotine structure. It has no explicit test that the intervals of each strip tile the full height in order. This was a suggested strengthening in ANS-1048. Lemma 1 proves the property. I checked it separately for all four admissible \(3\times3\) cases.
- **NEW PROBLEM — Minor counting error in the wording of line 178.** The phrase “one edge added between the two matching ports for every unit edge of H” counts the joins before doubling. Each unit edge of \(H\) gives **two** joins, one at either side of its midpoint cell. Read “one edge for every adjacent pair of linked cells in the doubled drawing.” Lines 119 and 180 already use the correct construction.

### NP membership and drawing time

**CORRECT — Lines 33–34, 119, 190–192. PROVED using the cited source results.** For a two-stage instance the \(m+1\) vertical lines contribute \(2(m+1)\) bottom and top vertices. The \(n-m\) inner cuts contribute two distinct endpoints each, giving \(2n+2\) vertices. A verifier checks the listed indices and budget, then marks incident rectangles. With coordinate input, closed containment at the listed partition corners suffices. Grouping equal horizontal spans, checking full-height interval partitions and excluding common cuts across adjacent strips takes polynomial time.

I rechecked the chapter cited on line 34. Theorem 7.2 gives linear-time visibility construction. Section 7.3.1 describes the conversion to an orthogonal drawing, and Theorem 7.3 gives the quadratic area bound for the biconnected case. The cubic source graph meets the degree and connectivity hypotheses. Polynomial drawing time and polynomially many cells suffice for line 192. [Duncan and Goodrich, §§7.2.3 and 7.3.1, Theorems 7.2–7.3](https://cs.brown.edu/people/rtamassi/gdhandbook/chapters/orthogonal.pdf)

## 2. Pocket tables and Lemma P

**CORRECT — Lines 38–48, 50–114. PROVED.** The paper now contains both witnesses for each width. Their validity follows from adjacent-column order alone.

For the upper bound, let \(i\) be the one-based cut index of the row in column \(c\), let \(v=T_w[c]_i\), and let \(d\) be the indicated neighbour. The three incident rectangles are
\[
c.(i-1),\qquad c.i,\qquad d.q,\qquad
q=\#\{u\in T_w[d]:u<v\}.
\]
The common window puts \(v\)'s realized height inside both blocks, and opposite parities exclude an adjacent tie. Thus every listed vertex is internal. For example, line 88 uses \(v=116\) in column 4 of width 8. Column 5 starts at template value 125, so the third rectangle is \(5.0\). The first two are \(4.2,4.3\).

For the lower bound, each listed \(c.p\) lies in an intermediate column and has both ends at inner cuts. Its **closed** interval lies strictly inside the common window. At any vertex touching it, all incident rectangles belong to the block, including at a junction made by a cut from the opposite side. Within one column distinct selected rectangles must have index difference at least two. Across adjacent columns their closed intervals must be disjoint. More distant columns cannot share a vertex. These comparisons persist under all the allowed increasing maps. In particular, the open intervals printed on line 38 serve as labels, and line 48 correctly tests their closures.

**COMPUTED — Independent check of the printed paper itself.** I parsed the template values, interval lists and vertex rows directly from the Markdown. I checked parity, strict ordering within columns, every core index and interval, every relevant pair of selected rectangles, every cut index and height, all three closed incidences per row and the union of the covers.

| Width | Cuts / core list / vertex rows, lines | Distinct values | Block rectangles | Core rectangles | Selected core rectangles | Cover vertices | Distinct rectangles covered |
|---|---|---:|---:|---:|---:|---:|---:|
| 7 | 52 / 54 / 60–69 | 20 | 30 | 16 | 10 | 10 | 30 |
| 8 | 73 / 75 / 81–92 | 26 | 35 | 19 | 12 | 12 | 35 |
| 9 | 96 / 98 / 104–114 | 23 | 33 | 15 | 11 | 11 | 33 |

All 33 rows have the stated triples. Each triple contains exactly one selected core rectangle. The only repeated coverage is \(4.0\) at width 8, lines 85 and 87. This accounts for all 36 incidences on 35 rectangles. The results agree with `logs/pocket_tables_check.txt` 1–3 and `logs/pocket_certificates.txt` 1–45. The independent sets and covers give matching bounds for every permitted realization.

## 3. Common window and placement

**CORRECT — Lines 121, 125–136, 140–156, 164–166. PROVED.** Work in units of \(1/200\) row relative to the cell. Write \(L=\max_c lo_c\) and \(U=\min_c hi_c\) for one group.

- A low slab begins at the cell bottom with shift 0 or 10. The earliest possible target above it begins at 600, in strip 8 of LR*. A target-free strip reaches at least 2400. Thus \(U-L\ge590\).
- A high slab ends at 2400 or 2410. The largest target top below such a slab is \(2000+10=2010\), in strip 9 of LRD. Thus \(U-L\ge390\). The high group 8–15 of LRD attains 390 because an even strip ends at 2400.
- Flattening the domain bottom can only decrease a low group’s \(L\). Flattening the domain top leaves every high endpoint at least 2400. Strip 8, the only strip with vertical ports, is even.

A target-free strip gives one slab. A stack touching one cell boundary gives only the opposite slab, a full-height stack gives none, and an interior stack gives two. These cases give precisely the groups in lines 144–154, including both starred variants.

The placement on line 156 uses \(B=4(\lfloor L/4\rfloor+1)\). Hence \(1\le B-L\le4\). With zero-based ranks among **distinct** template values, the maximum rank is 25, so every inner height satisfies
\[
L < B+4r(v)+\delta_c
   \le L+4+4\cdot25+3=L+107<U,
\qquad \delta_c\in\{1,3\}.
\]
A rank increase of one gives a height increase of at least \(4-2=2\) across neighbouring columns. Inner cuts are odd and have different residues modulo four across each interface. Interior cell borders and target ends are even and staggered across adjacent strips. This proves the required order, containment and exclusion of four-way meetings.

**Two wording qualifications — Lines 156, 166.** The bound 107 uses the zero-based distinct-value convention implemented in `pbuild.py` 91–97. Line 156 says only “rank.” One-based distinct ranks give the equally sufficient bound 111. Also, the phrase “all cell borders” on line 166 needs the exception for the two flat outer boundaries already specified on lines 121 and 156. Those heights have rectangles on only one vertical side of the horizontal boundary, so no four-way meeting arises there.

**COMPUTED — Lines 125–154, 166, 196.** I reconstructed the slabs from the target intervals and compared their multiset with the group assignments. For each of 13 types including empty, I tested all four choices of bottom and top flattening. Each choice gives 26 low and 14 high groups. All **160** windows passed, with each positive slab used exactly once. The minimum was 390 units, or 1.95 rows. I also reran `windows.py` 1–22 and reproduced `logs/windows.txt` 1. Its printed 0.56 rows is a conservative allowance of 112 units.

## 4. The two sweeps

### Theorem 1(a)

**REPAIRED and CORRECT — Lines 15, 23–25, 29 and `dp.py` 14–51. PROVED.** After each event, all departed rectangles are covered, and the mask records exactly the covered current rectangles. At a cut, the old rectangle must be covered before departure. The new bit is the OR of the two endpoint choices. The corresponding neighbouring bits are set for the chosen endpoints. Equal-height events in nonadjacent strips can share a neighbour, where the two OR updates commute.

Each boundary vertex now has two choices per state. Lines 21–32 and 50–51 of `dp.py` remove the former nested enumeration at the top. The two boundaries cost \(O((m+1)2^m)\), and the \(n-m\) cuts cost \(O(2^m n)\). Merging ordered lists fits the bound since \(\log(m+1)=O(2^m)\). The paper distinguishes the preprocessing sort, and `dp.py` 17 uses a global sort. The claimed algorithmic bound holds in the stated mask model. The Python routines return the optimum value. Keeping a minimizing predecessor and local choice at every update recovers a minimum guard set within the same time bound.

### Theorem 1(b)

**CORRECT — Lines 15, 23, 27. PROVED.** Immediately before deciding line \(b\), let \(D_b(S)\) be the least cost on lines \(0,\ldots,b-1\) covering every strip strictly left of \(b-1\) and exactly the set \(S\) in strip \(b-1\). Use an empty dummy strip at each outside boundary. Initially \(D_0(\varnothing)=0\).

For a subset \(A\) of the vertices on line \(b\), write \(L(A),R(A)\) for its two incident sets. If \(F_{b-1}\) is the whole departing strip, the update is
\[
D_{b+1}(R(A))
=\min_{\substack{S,A'\,:\ R(A')=R(A)\\ S\cup L(A')=F_{b-1}}}
\bigl(D_b(S)+|A'|\bigr).
\]
All vertices capable of covering the departing strip have now been considered. Only the newly covered set on the entering strip can affect later choices. This proves the invariant in both directions. After line \(m\) the answer is \(D_{m+1}(\varnothing)\).

An internal line between strips of sizes \(a,b'\) has \(a+b'\le2k\) vertices including bottom and top. An outside line has at most \(k+1\le2k\). There are at most \(2^k\) incoming masks and \(2^{2k}\) subsets. Computing incidences and testing a combination costs \(O(k)\) even with explicit bit vectors. The \(m+1\) lines therefore cost \(O(2^{3k}km)\). Grouping by the pair of masks is valid because only the cheapest representative can improve a state. Retaining its chosen vertices and the minimizing predecessor suffices for reconstruction.

**CORRECT — `dpk.py` 8–31, 33–44, paper 29. PROVED recurrence and COMPUTED comparison.** Lines 10–18 use closed containment on both sides. Lines 19–23 snapshot the previous choices before considering each vertex, so each vertex is available once. Lines 24–31 enforce departure and minimize the cost for the entering mask. The empty outside masks handle \(m=1\) and \(k=1\) as well. The code assumes ordered cuts and valid input. Both programs use `10**9` as a finite sentinel (`dp.py` 20, `dpk.py` 9), so the implementation assessment assumes costs below that sentinel. The theorem can use \(n+1\) as infinity since one guard per rectangle always suffices.

**COMPUTED — Independent and supplied checks.**

- I reran `dpk.py 1 500` and `test_dp.py 1 300` using the commands in `README.md` 6. Both reproduced the success lines in `logs/dpk_vs_ilp.txt` 1 and `logs/dp_vs_ilp.txt` 1. The ILP uses closed vertex incidence and binary covering variables with solver status checked in `build.py` 104–116 and `check.py` 8–17.
- I regenerated the 500 accepted seed-1 column-sweep instances and compared `dpk_opt` with an independent exact recursion. It enumerates all rectangle corners, tests closed containment, and branches over guards incident to an uncovered rectangle. All 500 agreed, including 48 instances with both eight strips and maximum strip size five.
- I compared **both** revised sweeps with that recursion for every valid choice of interior cuts from \(\{1,2,3,4\}\), with bottom 0, top 5 and \(m=1,\ldots,5\). The counts were \(16,81,625,4096,28561\). All **33,379** comparisons agreed.

## 5. Logs and final reduction

**REPAIRED — Lines 196–202. COMPUTED.** `logs/pexh.txt` 1–5 now reports \(4,54,54,423,1782\) cases in the stated grid order, all with zero failures. I reran `pexh.py 3 3`. Separately, I enumerated all \(2^{12}\) edge subsets of the \(3\times3\) grid, suppressed degree-two vertices while excluding loops and repeated edges, and obtained four admissible cases. For their constructed outputs I checked contiguous full-height tilings in all 80 strips and disjoint adjacent cut sets. The rectangle counts were \(2550,2728,2728,2552\).

I parsed all 40 rows of `logs/pcheck_ilp.txt` and all 30 rows of `logs/pbig.txt`. Every recorded optimum equalled its predicted value. The respective maxima were 2,728 and 5,400. I inspected the comparison in `pcheck.py` 84–95. The larger exhaustive runs and the 70 construction ILPs are log checks in this round. `logs/pocket_control.txt` 1–4 records six detections in six damaged-pocket trials, with the modification at `pctrl.py` 9.

**CORRECT — Lines 158, 168–192. PROVED.** Each original edge gets a private midpoint at which its target count can increase by one. The ordered target lists give the edges of odd subdivision paths. The branch triangles represent degree-three stars, and all other joins represent consecutive path edges. Every trace with a target therefore has a common endpoint in the triangle-free root graph. Conversely every degree-two or degree-three star has a realizing guard. Internal pocket guards are disjoint across pockets and touch no target. The two bounds consequently agree at
\[
\boxed{\mathrm{OPT}(R)=
\mathrm{vc}(G_0)+\frac{|W|-|E(G_0)|}{2}
+\sum_Q K_{w(Q)}.}
\]
The reduction computes the additive offset from the construction. Together with the verifier on line 190, this establishes Theorem 2. The two dynamic programs establish Theorem 1 independently of the computational evidence.
