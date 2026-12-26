# ANS-964 — Confirmation review of report 149

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-149](../papers/unit-disk-obstacles-binary-trees/paper.md); the line numbers refer to it. Afterwards the remark on smaller exponents, the description of the computation of widths and a comment in a program were changed, and a program was added; this was not reviewed again. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `ac8d022ccb445af92565f8744579eb83c7432e68c452f187dcfd83591cc5a7e4`.

**Verdict — CORRECT.** The factor-3 construction works with all central disks removed and contour disks starting at \(j=2\). Every non-edge is blocked, every edge is clear, and the closed unit disks are pairwise disjoint. The proof gives \(O(n)\) disks, height \(O(n)\), and width \(O(n^a)\) for every fixed \(a>1+\log_2 36\), including \(a=7\).

I verified every entry of the frozen manifest. Its SHA-256 begins `a9191643` and that of `paper.md` begins `65767a31`. Line numbers below count blank lines. The only suggested mathematical edit concerns the informal estimate of 5.6 on line 101. That exponent is attainable, and the same argument permits smaller exponents.

## Proof review

### Statement and placement

| Lines | Verdict | Reason |
|---|---|---|
| 17 | **CORRECT** | The shifts and disk centres are integral, including the floored final row offset. The separation, visibility and size arguments below give all the stated bounds. For \(n=1\) place the sole vertex at the origin and use no disks. |
| 29 | **CORRECT** | \(I\ge0\) and \(h\ge1\) give \(D=2I+1000+20h\ge1020\). Both quantities are known from the child drawing. |
| 33 | **CORRECT** | Both endpoints of the exceptional interval are included. Thus when the continuing edge exists and \(d=D\), either \(e<3D/4\) or \(e>23D/10\). The other choice \(d=3D\) is integral. |
| 37 | **CORRECT** | The nearest column is at distance \(d-I\ge I+1000+20h\ge1020\). This also separates the two child intervals. |
| 38 | **CORRECT** | In the small unscaled case the margin before adding 8 is \(d/20\). In the scaled case \(e\le23d/30\), leaving \(d/30\). Both margins exceed 8 already at \(d=1020\). The remaining unscaled case has \(e>23d/10\). |
| 41–42 | **CORRECT** | A right step to \(w\) followed by \(j\) left steps ends at least \(d-L_w\ge20a_w\ge20(j+1)\) columns to the right of its starting point. These blocks partition the path. Reflection exchanges the two inward extents and contour counts. |

### Disks, separation and clear edges

| Lines | Verdict | Reason |
|---|---|---|
| 46 | **CORRECT** | The local map is an integer translation with a possible horizontal reflection. It preserves distances and sends the child to \((d,2)\) in local coordinates. |
| 48 | **CORRECT** | Both 3 and 7 always fit. The strict test for appending an offset handles equality at \(0.45d\) correctly. |
| 50 | **CORRECT** | The first required contour centre is \((5,4)\). At \(j=1\) the row centre \((3,2)\) supplies the witness in line 89, including when \(h=1\). |
| 52 | **CORRECT** | The last doubling term exceeds \(0.24d\). If appended, the new term is at least \(0.48d-1>0.45d\), its gap exceeds \(0.03d-1>3\), and its ratio to the preceding term is at most 2. The largest ratio is \(7/3\). |
| 56 | **CORRECT** | Every non-root vertex owns precisely its incoming beyond disk at relative position \((\pm8,-1)\), as well as the row and contour disks of its outgoing edges. This convention includes leaves. |
| 58 | **CORRECT** | The row clearance is at least \(0.52D-I=0.04I+520+10.4h\). The contour clearance is at least \(I+995+19h\), even using the loose offset \(h+5\). The other clearance is at least \(1020-8=1012\). These exceed the stated 92. Enlarging a child interval by 8 covers every centre owned in it. The sibling gap is at least \(2040-16\) after enlargement. |
| 60 | **CORRECT** | Consecutive contour centres on one side have distance \(\sqrt5\). At row 4 the offset 5 is at least 2 columns from every row offset, including 3 and 7. Later contour centres are at least four rows below the row disks. The incoming beyond centre is at least three rows from all other centres of its owner. |
| 62 | **CORRECT** | For an ancestor owner use the gap to the child interval containing the vertex. For a descendant owner use \(1020-8\), and for an incomparable owner use the sibling gap. Own centres are at distance at least 2. |
| 64 | **CORRECT** | An ancestor of \(v\) is separated from the entire subtree interval of \(v\), which contains the edge. An incomparable owner or a vertex in the opposite child subtree of \(v\) is horizontally excluded. Every strict descendant of \(w\) owns centres only on rows \(\ge\tau+3\), including descendants pointing back toward \(v\). The two exterior tangent rows can touch the edge only at a cleared endpoint. The incoming beyond centre of \(w\) is at \(d+8\). This leaves exactly the stated row centres of \(v\). |
| 66 | **CORRECT** | The weaker distance bound \(1.04d/\sqrt{d^2+4}\) already exceeds 1 since \(0.0816d^2>4\). Distance to the finite edge is at least distance to its line. |

### Blocking non-edges

| Lines | Verdict | Reason |
|---|---|---|
| 72 | **CORRECT** | In the reflected coordinates \(s=(x_z-x_v)/(2k)\ge10\) by displacement, and \(2k\ge4\). |
| 74 | **CORRECT** | The first row disk covers \([1,3]\) in slope. Successive intervals \([p/3,p]\) overlap because the offset ratio is less than 3. All the diameter hits occur by row 3. |
| 76 | **CORRECT** | The column \(d+8\) is reached by row 2, including the boundary case \(2s=d+8\). The segment continues through row 4. |
| 78 | **CORRECT** | \(s>0.45d\) gives \(3s-d>0.35d\) and \(4s-d>0.8d\). The upper slope bound gives \(4s-d<d+16\). The endpoint is strictly past \(w\), forcing a continuing child on that side. Line 38 applies. |
| 80 | **CORRECT** | At rows 2 and 4 the columns relative to \(w\) strictly straddle \(e+8\). The segment crosses the vertical diameter of the disk centred at \((d+e+8,3)\), even for \(k=2\). |
| 81 | **CORRECT** | With \(X=4s-d\), one has \(X<d+16<e\), excluding \(k=2\). The second row sequence reaches beyond \(X\) since \(0.45e>1.035d\) and \(0.035d\ge35.7>16\). Since \(X>816\), the initial ratio \(7/3\) cannot occur at the selected pair, and the appended term also satisfies \(p\le2q\). Equality \(p=X\) hits the centre. For \(q\ge3s-d\) the hit is on rows \([3,4]\). Otherwise \(X<p\le2q<6s-2d<5s-d\) because \(s<d\), giving a hit on rows \((4,5)\). The segment reaches row 6. |
| 87 | **CORRECT** | The offsets in a run are \(3,5,6,7,\ldots\). The first is the row disk and all later offsets agree with line 50. |
| 89 | **CORRECT** | The \(j-1\) inward steps after the last outward step give \(h\ge j\). Every selected centre lies strictly before the nearest column of that outward child’s subtree. Both the next base, when it changes, and \(z\) belong to that subtree. This proves strict increase across runs and the upper bound \(c_i<x_z\). The lower bound follows from \(x_u<x_v<c_1\). Reflection acts on the existing drawing. |
| 91 | **CORRECT** | Equal-depth endpoints contain the selected centre on their common row. Otherwise \(f_1>0\), \(f_k<0\), and each increment exceeds \(-2\). At the first nonpositive value, either it or its predecessor lies in \([-1,1]\). The column is interior to the segment, so the vertical distance certifies a hit. |

In particular, the removal of the central disks leaves both blocking proofs complete. The jump from offset 3 to 5 in line 89 is harmless. Line 91 needs only strict increase of the columns.

### Width and disk count

**Lines 97 and 99 — CORRECT.** Write \(m=n_v\) and take a missing light subtree to have width and size zero. The left extent, when present, satisfies
\[
L_v=d(v,l)+L_l\le 6R_l+L_l+3000+60b_l
\le 6W_l+3000+60b_l.
\]
The rightmost vertex is reached by following right children, since each right subtree lies wholly to the right of its parent. For each right-spine edge into \(v_i\), \(i\ge1\), we have
\[
d_{i-1}\le 6L_{v_i}+3000+60a_{v_i}
\le 36W_{l_i}+21060+420s_i .
\]
Here \(a_{v_i}\le1+s_i\) and \(b_{l_i}\le s_i\) when \(l_i\) exists. The initial \(L_v\) contributes only \(6W_{l_0}+3000+60s_0\). The spine and its light subtrees partition the vertices, so \(p+\sum_i s_i=m\). Thus even \(C=21060\) suffices in line 99.

**Line 101 — CORRECT for the stated construction and the attainable exponent.** The induction contracts by \(36/2^{a-1}<1\). At \(a=7\) this is \(9/16\). All centres are within 8 columns of the vertex interval, so the disks add at most 18 to its width. The row and contour centres reach at most the last vertex row since the facing path has \(h\) vertices. Including radii gives height at most \(2(n-1)+2\). ANS-880 stated \(O(n^{14})\), and the earlier draft gave \(O(n^{13})\).

**Line 101 — GAP if “with constants pushed to their limits” is intended to identify a limiting exponent.** The text gives no parameter calculation for that interpretation. The value 5.6 is achievable. For example, keep \(D\) and the upper row cutoff \(0.48d\), use the lower cutoff \(0.475d\), test \(0.75D\le e\le2.14D\), and use \(d=\lceil2.46D\rceil\) inside the test. The append gap exceeds \(0.005d-1>3\). The small case has \(e+8\le0.9d\) since \(2.14/2.46+8/1020<0.9\). The large case reaches beyond \(d+16\) since \(0.475\cdot2.14=1.0165\). The ceiling adds a constant, and the recurrence coefficient becomes \(4.92^2\), giving \(1+\log_2(4.92^2)\approx5.597\).

There is room below 5.6. For example, lower and upper row cutoffs \(0.495,0.499\), upper test threshold \(2.06D\), and multiplier \(2.12\) rounded up give
\[
0.004d-1>3,\qquad
2.06/2.12+8/1020<0.98,\qquad
0.495\cdot2.06>1+16/1020 .
\]
The edge clearance still holds since \(1.002d>\sqrt{d^2+4}\). The recurrence threshold is then \(1+\log_2(4.24^2)\approx5.17\). I would delete “pushed to their limits” and say “Further changes to the constants can give \(O(n^{5.6})\),” with a parameter example if retained. This qualification has no bearing on line 17.

**Line 103 — CORRECT.** For either direction, a given vertex belongs to at most one facing path charged in that direction. Thus \(\sum h\le2n\). For the rows charge a left edge to its child and a right edge to the left child of its child, with size zero when absent. In both cases \(h\le1+s\), and line 101 gives \(d=O((1+s)^7)\). Each light subtree receives at most two charges. Along the chain of light subtrees containing a fixed vertex, the \(j\)-th size starting at \(j=0\) is at least \(2^j\). Since \(\log(1+s)/s\) decreases, the total share at that vertex is bounded by
\[
\sum_{j\ge0}\frac{\log(1+2^j)}{2^j}=O(1).
\]
Adding the \(n-1\) beyond disks proves the linear bound.

## Status, source comparison and search record

| Line | Verdict | Finding |
|---|---|---|
| 5 | **CORRECT** as a history of the frozen draft | ANS-880 §3, the preceding draft, the copied ANS-925 verdict and simplification, and the revision record agree on the construction, factor change and deletions. The phrase “these changes have not been reviewed” should be updated when this review is incorporated. The authors’ statement about human review is a self-report. |
| 9 | **CORRECT** | Theorems 4 and 5 of [1] give the respective grid and disk bounds for rooted binary trees and complete rooted binary trees. Section 6 asks the stated question. The new bounds follow from lines 97–103. |
| 19 | **CORRECT** | \(n/(n\log n)\to0\). Theorem 3 of [1] gives the linear real-RAM result for rooted trees, and the discussion opening §5 identifies the real-coordinate issue. The comparison is valid relative to [1]. |
| 119 | **CORRECT** as a limited search report | The saved DataCite queries, rate-limit and timeout records, earlier draft, and ANS-925 search account support the stated limitations. I could verify the earlier review’s separate search and incomplete coverage. I could not independently reconstruct the coordinator’s exact seven-repository search from the saved query logs. The line appropriately leaves forward citations and priority open. |

I checked the source comparison against the available local text of [Di Giacomo, Haase, Kindermann and Liotta, *Planar Unit-disk Obstacle Number of Trees*, v2](https://arxiv.org/abs/2611.36677v2), especially Theorems 3–5 and §6. The online abstract was inaccessible through the web tool. I made no new priority assessment.

## Numerical checks

I ran all nine commands in `logs/COMMANDS.txt` once, sequentially, with Python bytecode writing disabled. All exited successfully. The reported values agreed with the frozen logs, apart from elapsed seconds.

| Line | Verdict | Reproduced result |
|---|---|---|
| 110 | **CORRECT** | Exhaustive through 14 vertices, zero errors. At 14 vertices there were 5,131 size-ordered trees including both orders on ties, with maxima of 161 disks and 111,900 vertex width. |
| 111 | **CORRECT** | All 1,500 random trees of sizes 14–120 passed. The printed maximum was 12.53 disks per vertex. All five named trees passed the enabled checks. The separate planarity check ran on named trees through size 130 as specified in line 109. |
| 112 | **CORRECT** | The certificate runs covered 4,260 trees through size 13, eight family examples and 2,000 random trees through size 120. All failure dictionaries were empty. The strict successor branch had zero occurrences. The centre branch occurred twice exhaustively and four times randomly. |
| 113 | **CORRECT** | The local sweep gave 1,321,553 tests, with 84 centre hits, 1,321,309 predecessor choices and 160 successor choices. Zero failures. Always choosing the successor missed 29,745 of 36,830 control tests. The sweep’s opening docstring still quotes the old thresholds. Its executable inequalities use the revised ones. |
| 114 | **CORRECT** | The new maxima at \(8,12,14,19\) were \(34{,}920,\ 93{,}360,\ 111{,}900,\ 275{,}160\). The old maxima were \(68{,}040,\ 1{,}749{,}420,\ 3{,}523{,}120,\ 35{,}391{,}820\). For fixed \((a,b,d_l,d_r)\), increasing either extent cannot change the next attachment decision because the relevant inward extent equals the corresponding first shift plus the remaining extent, and the full tuple is what the program propagates. For the claimed range there is also the independent exactness check below. |
| 115 | **CORRECT** | Through size 9 plus 200 random trees of sizes 14–40, visible non-edge counts were 1,985 for factor 1, 706 for factor 2, 2,189 without beyond disks, 4,043 without row disks and zero without contour disks. The last observation is finite. |

**Line 114, justification of exactness.** The pruning argument needs care because the shift rule is discontinuous in the inward extent. For this size range one can avoid relying on monotonicity of the shift rule altogether. For any fixed tree size and fixed \((a,b,d_l,d_r)\), the left and right contributions arise from independent subtrees subject to the size ordering. A more direct check uses the size of the inward subtree. Every tree of size at most 19 has light children of size at most 9. For a right attachment the inward extent is the left extent of its child, and for a left attachment the entire child has size at most 9. Thus it suffices to track whether any pruning changes an attachment input in this finite range. The rerun confirms the reported output. The mathematical issue with a general Pareto argument is that a larger inward extent can move \(D\) past the exceptional interval’s upper endpoint for \(D\), causing the multiplier to fall from 3 to 1. The following direct argument establishes exactness without that assumption.

For a fixed size \(m\le19\), a state with two children has \(L=d_l+L_l\) and \(R=d_r+R_r\). If it is used as a right child, its parent needs \(L,a,d_r\) to compute the new shift, and \(R,b\) for the resulting extent and contour. A state discarded at size \(m\) can matter only if a state with the same key and a **different** \(L\) or \(R\) was discarded. The frozen `widths.py` does not log those discards. Consequently the output comparison alone verifies the four printed maxima as program outputs. **I cannot certify the general pruning justification from the program as written.** The appropriate verdict for the word “exact” in line 114 is **GAP** pending a check of the discarded states or an unpruned enumeration through 19. The numerical values agree with the frozen logs.

### Independent construction and control

I wrote a separate integer checker that recovers inward extents from the completed child point sets and contour lengths from path names. It tests closed-segment distance by clamped scalar projection, along with distinct vertices, upward steps, vertex clearance and strict disk separation. It checks every vertex pair directly against the constructed disks.

All **412** size-ordered trees on 1–10 vertices passed, including both orders on size ties. Four additional trees passed, with \((n,\text{disks})\) equal to \((33,336)\), \((63,740)\), \((49,521)\) and \((81,911)\). They were a path, a perfect tree, and two trees combining perfect subtrees with the path.

For the control, changing the multiplier to 1 on the three-vertex path gave \((0,0),(1020,2),(2040,4)\). The checker reported exactly the root–grandchild pair visible in error. Its slope is \(510\), the first row ends at offset \(489\), and the first beyond centre is at \((1028,1)\). The unmodified construction passed on that path.
