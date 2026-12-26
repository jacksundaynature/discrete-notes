# ANS-1048: Referee report on Report 202, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the first draft of [AMR-2026-202](../papers/two-stage-guillotine-vertex-guarding/paper.md); "version 1" and the line numbers refer to this draft. The repair and the other corrections that it asks for were made; the explicit program test of the two-stage property that it suggested was not added. The next draft was reviewed in [ANS-1052](ANS-1052-codex-confirm-twostage-rvg-202.md). The programs of the reviewer are not included. In this copy the number of the report is added to the title and every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `fd10911705c62d22cf0d3a590ed128dcba2cc2b939d0117380abfd72a0401364`.

**Verdict — The NP-completeness claim is correct after a local repair to the pocket definition.** I withdraw no claim. The words “two consecutive cuts” on line 34 exclude every intended pocket. The construction also needs to allow the bottom and top of the domain as block boundaries. With those changes, all three certificates work, outside guards cannot reach a pocket core, and the stated optimum formula holds in both directions.

**The two polynomial-time results are correct.** The \(O(2^m n)\) bound needs a short argument about event ordering and boundary vertices. The implementation’s final loop exceeds that bound when \(m\) varies. The proof also omits the NP verifier. I give repairs below.

Line numbers refer to `paper.md` unless another file is named. **PROVED** denotes a mathematical argument, including explicit finite certificates. **COMPUTED** denotes a calculation with its range stated.

## 1. Problem, source results and NP membership

**CORRECT — Problem and restriction, lines 9, 13–17. PROVED.** The decision problem requires coverage of every rectangle, including every filler rectangle. Full vertical cuts followed by full-width horizontal cuts in each strip give a guillotine partition. At an interior strip boundary, equal cut heights on the two sides would create a four-way meeting. At the left or right domain boundary, a cut endpoint touches just the two rectangles of its own strip. Add “if there is one” after “neighbouring strip” on line 15. The conjecture quoted on line 13 concerns general guillotine rectangulations. The stronger restriction here is sufficient to address it, subject to the usual \(P\ne NP\) qualification. [Cruz and Tomás, pp. 2–3 and 14](https://arxiv.org/abs/2611.36704)

**CORRECT — Source problem [2], lines 23, 50, 109, 139. PROVED using the cited theorem.** Uehara’s Theorem 3 asks for a cover of size \(k\) on a 3-connected cubic planar graph of girth greater than three. For \(0\le k\le |V|\), padding proves equivalence to the at-most version. For \(k>|V|\), send the exact-size no-instance to a fixed no-instance of the at-most problem, for example the cube with threshold one. Carry the girth hypothesis into line 50 explicitly. In fact, the subdivision lengths established on line 109 already exclude triangles. [Uehara, Theorem 3](https://www.jaist.ac.jp/~uehara/pdf/triangle.pdf)

**CORRECT — Drawing used by the reduction, lines 24, 50, 119, 140. GAP — Attribution of the running time, lines 9 and 24.** Theorem 7.3 gives the required orthogonal grid drawing and quadratic area for a biconnected 4-plane graph. Its displayed statement gives existence, area and bend bounds. Line 9 says the result is cited “as stated there,” while line 24 adds “computable in polynomial time.” Attribute the algorithmic assertion to the accompanying construction or cite the linear-time algorithm directly. The chapter discusses the visibility construction in §§7.2.3 and 7.3.1. [Duncan and Goodrich, Theorems 7.2–7.3 and §7.3.1](https://cs.brown.edu/people/rtamassi/gdhandbook/chapters/orthogonal.pdf) · [Tamassia and Tollis, *Planar grid embedding in linear time*](https://doi.org/10.1109/31.34669)

A 3-connected cubic planar graph is biconnected and has maximum degree three. Compute a plane embedding first, then draw it. Translate the bounding box to the origin and retain only the unit grid edges used by the drawing. Orthogonal drawing paths have disjoint interiors and avoid other vertices. Each added grid point or bend has degree two, and original vertices have degree three. Suppression therefore recovers \(G_0\). Both grid dimensions are positive for this graph class, so the area bound gives polynomially many grid points and cells, including empty cells. This is the same application as in Report 192, line 29.

**GAP — Membership in NP, lines 13, 17, 119. PROVED repair.** Line 119 proves hardness and ends without a verifier. Add the following.

> A certificate lists at most \(\min(k,2n+2)\) distinct partition vertices. Check their indices and mark all incident rectangles, accepting exactly when every rectangle is marked. This takes polynomial time in the standard incidence representation. For coordinate input one can enumerate corners and test closed-rectangle incidence in polynomial time. The two-stage condition can also be checked by grouping rectangles into full-height strips, checking the interval partitions and excluding coincident cuts in adjacent strips.

The construction uses integer coordinates after scaling, with polynomial bit length. The verifier can use vertex indices even when the input uses coordinates.

## 2. Pocket definition and Lemma P

**WRONG — Definition as written, lines 28–36, 71–87. PROVED counterexample and repair.** Line 34 requires “two consecutive cuts \(lo_c<hi_c\)” and then prescribes cuts strictly between them. Already \(T_7[0]=\{78\}\) requires such a cut. Every column of every template is nonempty. Thus the definition as written admits no pocket, and Lemma P cannot be applied to the constructed slabs.

Replace the offending phrase by

> two designated levels \(lo_c<hi_c\), each a cut of strip \(c\) or the corresponding bottom or top boundary of the domain, with precisely the prescribed inner cuts strictly between them.

Use local strip indices \(0,\ldots,w-1\) in line 36 and say “neither the lowest nor the highest **in its block**.” This includes pockets against the domain boundary and fixes the meaning of the certificate labels.

**CORRECT — Isolation of the core, lines 34–46, with that repair. PROVED.** A core rectangle is in an intermediate strip. Both its vertical sides are therefore on interfaces between pocket strips. Its entire closed height interval is contained in
\[
\left(\max_c lo_c,\ \min_c hi_c\right),
\]
since its two endpoints are inner cuts. At any vertex on either side, every incident rectangle in either strip belongs to the block. This includes a T-junction coming from the other strip. Hence every vertex touching a core rectangle is internal. No rectangle or guard outside the pocket can change this conclusion.

Line 46 should restrict “a vertex that is not internal” to a vertex **touching the block**. Also, on a lateral boundary it is only the *block rectangles* touched there that belong to the first or last strip. The open-interval argument above handles both qualifications directly.

**CORRECT — Internal incidence and certificates, lines 28–46 and `logs/pocket_certificates.txt` lines 1–45. PROVED with the corrected definition.** On an interface inside the pocket, an inner cut of local strip \(i\) at template value \(v\), facing strip \(j\), gives the triple
\[
(i,p),\quad(i,p+1),\quad(j,q),\qquad
p=\#\{u\in T_w[i]:u<v\},\quad
q=\#\{u\in T_w[j]:u<v\}.
\]
The common window puts the cut inside both blocks. Opposite template parities exclude ties across the interface. The displayed triples suffice for the upper certificate. For the lower certificate, two selected core rectangles in the same strip must be nonconsecutive, and selected rectangles in adjacent strips must have disjoint closed height intervals. Rectangles farther apart cannot share a vertex.

If domain boundaries are allowed, an extra vertex on the domain boundary can itself be internal. The assertion on line 46 that *all* internal incidences are fixed by the template is then too broad. Only the indicated inner-cut triples and the incidences involving core rectangles are needed. Extra boundary vertices cannot touch the core.

### Hand check for width 7

**CORRECT — Lines 30, 40, 44–46 and certificate lines 1–14. PROVED.** I use the certificate’s zero-based `strip.position` notation. The selected core intervals in strips 1 through 5, in template order, are

| Strip | First interval | Second interval |
|---|---:|---:|
| 1 | \([23,35]\) | \([73,103]\) |
| 2 | \([42,48]\) | \([140,176]\) |
| 3 | \([11,19]\) | \([63,103]\) |
| 4 | \([22,54]\) | \([116,118]\) |
| 5 | \([13,19]\) | \([153,175]\) |

The two intervals in each strip are separated. Comparing each row with the next gives no intersection across adjacent strips. Only comparisons within a strip and between neighbours are used, so the argument works for every permitted realization. These ten rectangles require ten distinct internal guards.

For the upper bound, the following table locates each triple in certificate lines 5–14. The first column gives the strip making the cut, its template value and the strip it faces.

| Cut and neighbour | Three incident block rectangles |
|---|---|
| \(4,54\to3\) | `3.2 4.1 4.2` |
| \(4,118\to5\) | `4.4 4.5 5.2` |
| \(5,175\to6\) | `5.3 5.4 6.1` |
| \(3,11\to4\) | `3.0 3.1 4.0` |
| \(1,23\to2\) | `1.0 1.1 2.0` |
| \(2,176\to1\) | `1.4 2.3 2.4` |
| \(3,103\to4\) | `3.3 3.4 4.3` |
| \(0,78\to1\) | `0.0 0.1 1.3` |
| \(2,48\to1\) | `1.2 2.1 2.2` |
| \(5,13\to6\) | `5.0 5.1 6.0` |

The triples use positions \(0\) through \(1,4,4,4,5,4,1\) respectively in strips \(0\) through \(6\), each exactly once. This proves both bounds for width 7 by hand.

### Independent finite verification

**CORRECT — Lines 30–32, 36–46, 125. COMPUTED by exact incidence enumeration.** I read the templates from the paper and the lists from the certificate file. My checker constructed closed rectangles, enumerated their corners, and tested containment against every block rectangle. It checked both starting strip parities, each listed triple, full coverage, membership of the independent set in the core, and at most one selected rectangle at every tested vertex. The argument above handles arbitrary outside vertices and transfers the finite checks to every allowed ordering.

| Width | Certificate lines | Block | Core | Distinct template values | Inner-cut vertices on internal interfaces | Independent set | Cover |
|---|---|---:|---:|---:|---:|---:|---:|
| 7 | 1–14 | 30 | 16 | 20 | 44 | 10 | 10 |
| 8 | 15–30 | 35 | 19 | 26 | 52 | 12 | 12 |
| 9 | 31–45 | 33 | 15 | 23 | 46 | 11 | 11 |

All checks passed. Width 8 has 36 listed incidences for 35 rectangles. The repeated rectangle is `4.0` on certificate lines 22 and 30. The other two covers have no repeated incidence. The matching lower and upper witnesses prove the three exact costs without relying on integer-program optimality.

## 3. Construction and target graph

**GAP — Placement rule and Lemma 1, lines 50–52, 71–87, 95–97. PROVED repair.** Line 87 specifies “base is a multiple of 4 above the highest lower boundary of the group.” An arbitrarily large such multiple can put the cuts outside the slabs. Specify the **least** such multiple, as in `programs/pbuild.py` lines 89–97. State that all cells of the doubled rectangular bounding box are included, with empty cells filled by line 77, and that both outer horizontal boundaries stay flat.

Here is a direct window proof. In units of \(1/200\) row, every low group starts at the cell bottom, with offsets at most 10, and its earliest target bottom is at least 600. Every high group ends at the cell top or higher by 10, and its latest lower endpoint is at most 2010, from strip 9 of LRD. Thus every common window has width at least \(390\). With distinct values ranked from zero, the greatest inner cut is at most
\[
\max lo+4+4(26-1)+3=\max lo+107.
\]
Even a one-based rank fits. Equal template values must receive equal ranks. The factor four preserves strict comparisons despite the offsets 1 and 3.

**CORRECT — Slab assignment and four-way exclusion, lines 52–87, 95–97. PROVED and COMPUTED.** A strip with a middle stack has low and high slabs. A stack reaching just one cell boundary leaves the opposite slab. A full-height stack leaves none, and a target-free strip has one slab. Applying these rules to lines 56–67 gives exactly the groups on lines 75–85. The starred variants change no slab counts. In my enumeration of the twelve nonempty types and the empty type, with both choices at each outer horizontal boundary, all 160 group windows passed, every positive slab occurred exactly once, and the minimum window was 390 in the LRD high group 8–15.

Interior target ends and cell borders are \(0\) or \(10\bmod 20\) according to strip parity. Pocket cuts are odd, with residues \(1\) and \(3\bmod 4\) in adjacent strips. The two common outer heights are domain boundaries and create no four-way meeting. The resulting strips tile the rectangle and admit the required two-stage cutting order. On line 97, “disjoint” should mean **interior-disjoint**, since stacked targets share an end.

**CORRECT — Lemma 2, lines 93–101. PROVED.** A trace lies in at most two adjacent strips, and its targets all contain the vertex height. For two neighbours the greater lower endpoint witnesses the contact. If this is the domain bottom, the common bottom corner works. For a triangle, two targets must be stacked in one strip. The third intersects both closed intervals and therefore contains their shared endpoint. That endpoint on the common vertical line realizes the triangle. The same argument covers a shared cut between cells.

**CORRECT — Lemma 3, lines 54–69, 103–105. PROVED by inspection and independently COMPUTED.** The hand explanation is sufficient with the table. The following are the details of the exceptional comparisons. Counts include the port and, for an arm, its triangle corner. A one-target arm is allowed.

| Type | Path target count or arm counts | Contact at the centre |
|---|---|---|
| LR | 16 | Standard overlaps |
| LR* | 17 | 7 meets only upper 8, 9 meets only lower 8 and continues to 10 |
| UD, UD* | 2, 3 | Successive stacked intervals |
| LU, LD | 9 each | 7 meets the single target of 8 |
| RU, RD | 8 each | 9 meets the single target of 8 |
| LRU | \(L=8,R=8,U=1\) | 7 meets both at 7, 9 meets only lower 8 |
| LRD | \(L=8,R=8,D=1\) | 7 meets both at 7, 9 meets only upper 8 |
| LUD | \(L=8,U=1,D=1\) | 7 meets both at 7 |
| RUD | \(R=7,U=1,D=1\) | 9 meets both at 7 |

In LR* the right interval ends at \(5.35<5.5\), and the left interval begins at \(6.05>5.5\). In LRU the modified strip 9 ends at \(6.05<7\) and meets strip 10. In LRD it starts at \(7.55>7\) and overlaps strip 10 in \([7.55,8]\). Strip 10 then meets 11. These checks exhaust the exceptional horizontal joins. All other horizontal joins use consecutive standard intervals or the indicated turn. The vertical types use consecutive stacked targets. The only nonhorizontal exits occur in strip 8.

I independently formed the closed-interval contact graph for each of the twelve rows, found its ports and triangles, and traversed the arms, checking all vertices and the total edge count. The results agree with `logs/ptemplates.txt` lines 1–25. Line 105 would be clearer with “numbers of targets” in place of “path lengths,” since a path on 16 targets has 15 contact edges.

**CORRECT — Lemma 4 and parity choice, lines 50, 69, 89, 107–109. PROVED.** Two adjacent global strips in the same column of cells can belong to different rows. Line 109 should explicitly dispose of this case. At a row boundary only local strip 8 can reach the boundary, and neither 7 nor 9 comes within the \(0.05\) shift of it. Across a column boundary the only possible contact is between 15 and 0, with both intervals strictly inside their respective rows. Thus diagonal contacts are excluded. Along a horizontal join the port intervals overlap in \([6.05,7]\). Along a vertical join the two ports meet in strip 8. The join adds a contact edge between **distinct** targets.

A precise inverse line-graph construction also removes any ambiguity about a “chain” on line 89. Make each branch triangle a degree-three node of \(G\). Follow each original edge of \(G_0\) through its two endpoint arms and all intervening degree-two cells, listing the targets in order. Make this list the successive **edges** of a path between the two branch nodes, with a fresh degree-two node between each consecutive pair. Each corner target belongs to its own arm. Every target occurs once, and the only adjacencies are consecutive pairs and the three pairs at each branch. This proves \(C=L(G)\).

Each original edge uses a unit grid edge and hence a midpoint cell exclusive to its chain. The starred replacement preserves its ports and adds exactly one target. Choose one such midpoint for each initially even target count. Every resulting path has odd length at least three, so \(G\) is simple and triangle-free. This argument also explains how to compute \(P\) before constructing the pockets.

**COMPUTED.** I tested all \(13^2\) ordered type pairs, including empty cells, at offsets \((1,0),(0,1),(1,1),(-1,1)\). All 676 comparisons gave exactly the matching-port contacts. This check included incompatible port combinations as negative cases.

## 4. Reduction and exact optimum

**CORRECT — Lemma 5, lines 111–113. PROVED.** For \(uv\mapsto uabv\), extend an old cover containing \(u\) by \(b\), and otherwise by \(a\) since \(v\) is selected. In reverse, if only \(a\) is selected among the two new vertices, \(v\) is forced. Delete \(a\). The symmetric case forces \(u\). If both are selected, replace them by \(u\). Each reverse operation saves at least one guard in the corresponding cover count. Iteration gives the stated sum.

**CORRECT — Lemma 6, lines 115–117. PROVED.** Discard empty traces. Two distinct incident edges \(ua,ub\) of a simple graph force any edge meeting both to contain \(u\) or to be \(ab\). Triangle-freeness excludes the latter. Hence each nonempty trace can be charged to a single node covering its edges, and singleton traces can be charged to either end. Conversely every degree-two or degree-three star is realized by Lemma 2. The reverse construction needs at most one guard per selected node. If two choices coincide, counting the union only improves the upper bound. For a minimum cover the opposite inequality forces equality.

**CORRECT — Both directions of the guard formula, line 119, after the pocket repair. PROVED.** Write \(B_Q\) for the internal vertices of pocket \(Q\). The \(B_Q\) are pairwise disjoint because the blocks partition the filler rectangles and every partition vertex touches at least one rectangle. They are also disjoint from all vertices touching targets. Thus every full solution \(X\) satisfies
\[
|X|=\left|X\setminus\bigcup_Q B_Q\right|+\sum_Q|X\cap B_Q|
\ \ge\ \mathrm{vc}(G)+\sum_Q K_{w(Q)}.
\]
External guards may cover peripheral block rectangles. They save no term of this lower bound. Conversely, take guards for a minimum node cover of \(G\) and the internal certificate of every pocket. This covers the entire partition at the displayed cost. Since the paths partition \(E(G)\) and their edges correspond bijectively to \(W\),
\[
\boxed{\mathrm{OPT}(R)=\mathrm{vc}(G_0)
+\frac{|W|-|E(G_0)|}{2}+\sum_Q K_{w(Q)}.}
\]
The numerator is even by the individual odd path lengths. The threshold uses only the original budget, target and edge counts, and pocket widths. Computing a minimum cover is unnecessary for the reduction. The drawing bound, constant-size cell data and scaled coordinates give a polynomial-size output. These arguments establish both implications for the decision threshold.

## 5. Dynamic programs

**CORRECT — Height-sweep invariant, line 19 and `programs/dp.py` lines 14–46. PROVED.** Store the least cost for each mask with all departed rectangles covered and precisely the indicated current rectangles covered. At a cut in strip \(c\), choose either, both or neither endpoint. A selected endpoint covers both successive rectangles of \(c\) and the current rectangle of its neighbour, when present. Reject if the ending rectangle was uncovered and neither endpoint was chosen. Replace bit \(c\) by the OR of the two choices and update the neighbouring bits. Equal-height cuts occur only in nonadjacent strips. They can share a neighbouring rectangle, but both updates to that rectangle are OR operations and commute. Every guard decision appears once.

**GAP — Uniform \(O(2^m n)\) bound on line 19. WRONG — That bound for the implementation as written, `dp.py` lines 3, 17, 21–29, 47–57. PROVED repair.** The code sorts events and at the top tries all \(2^{m+1}\) boundary subsets for each surviving mask. Even with one rectangle per strip, selecting arbitrary disjoint pairs of bottom strips gives at least \(2^{\lfloor m/2\rfloor}\) distinct reachable masks. The nested top loop already exceeds \(O(2^m n)\) on this family. For each fixed \(m\) its boundary cost is constant in \(n\).

The following implementation gives the claimed uniform bound in the usual unit-cost mask model.

1. Start with cost zero for the empty mask. Process the \(m+1\) bottom vertices one at a time. For each mask, either skip the vertex or OR in its incident strips at cost one. Use the same procedure at the top and read the all-covered mask. Both boundaries together cost \(O(m2^m)\).
2. Use the ordered cuts of each strip. Merge the lists in \(O(n\log(m+1))\) time, or order events by the precedence constraints from merging each adjacent pair of lists. The latter gives a linear-size acyclic graph. A topological order suffices because each cut sees exactly the correct two neighbouring rectangles. The standard ordered subdivision representation supplies the required local orders. State the preprocessing cost separately if input consists of unordered coordinates.
3. There are \(n-m\) interior cuts, four choices per mask and constant work per choice. Since \(m\le n\), the total is \(O(2^m n)\).

**CORRECT — Bounded number \(k\) of rectangles per strip, line 19. PROVED.** On an interface between strips of sizes \(a,b\), there are \(a+b\) vertices including bottom and top. On an outside line there are \(a+1\). Initialize by enumerating choices on the left outside line. At each interface enumerate subsets of its vertices, require the old mask together with the chosen incidences to cover the entire departing strip, and pass only the mask induced on the entering strip. Minimize accumulated cost for each resulting mask. Finish with the right outside line. All vertices of a strip lie on its two bounding lines, so the state captures everything that can affect future feasibility. There are at most \(2^k\) states and \(2^{2k}\) choices per interior line. Even with \(O(k)\) work per choice this gives \(2^{O(k)}m\) for strips in order.

**COMPUTED — Height sweep, line 19, `programs/test_dp.py` lines 5–17 and `logs/dp_vs_ilp.txt` line 1.** I reproduced the supplied 300-instance comparison with seed 1, one to four strips and zero to five interior cuts per strip. I also compared the supplied sweep against an independent exact set-cover recursion using all rectangle corners and closed containment. For every strip I allowed every subset of heights \(\{1,2,3,4\}\) with domain heights 0 and 5, rejecting shared cuts of adjacent strips. The counts for \(m=1,2,3,4,5\) were \(16,81,625,4096,28561\), respectively. All **33,379** optima agreed. This tests the recurrence and the implemented boundary handling. The running-time assessment follows from the loops.

## 6. Computations and presentation

- **CORRECT — Lines 123–126.** The finite lists suffice for Lemma P, and the interval table suffices for Lemma 3. `programs/pcert.py` lines 23–54 searches for witnesses. Checking the witnesses directly avoids reliance on the solver. `programs/ptemplates.py` lines 33–52 checks connectivity, edge counts, ports and triangle arms. The log reports target intervals and arm summaries. Line 105 should say that the program *checks* the contacts, since the log gives no full edge list.
- **GAP — Line 127 and `logs/pexh.txt` lines 1–4.** The log contains \(3\times4,4\times3,3\times5,4\times4\), with counts \(54,54,423,1782\). The claimed \(3\times3\) row is missing. I independently enumerated its \(2^{12}\) edge subsets and found four admissible graphs. I also ran `pexh.py 3 3` and obtained four checks and zero failures. Add this row. `programs/pcheck.py` lines 9–16 checks area, vertex incidence, vertex count and guillotine structure. For an explicit two-stage test, also check that each strip’s intervals tile the full height in order. The construction proof already supplies this property.
- **WRONG — Line 128, “up to about 4000 rectangles.”** `logs/pbig.txt` lines 24 and 31 give **5,400** rectangles. Trial 24 reports 1,910 for both optima. The two logs report 40 and 30 trials with zero failures. I inspected the logs and the objective comparison in `programs/pcheck.py` lines 84–95. I did not rerun the larger grid enumerations or those 70 optimization trials.
- **CORRECT as a reported control — Line 129.** `programs/pctrl.py` line 9 removes the last inner cut from local strip 3 of width 8. The control log reports six detections in six trials. This finite experiment supports the stated failure on the tested instances. It supplies no universal claim about damaged pockets.
- **CORRECT — Scope of [1], lines 13 and 134.** The conjecture concerns general guillotine rectangulations. The proof here addresses the all-rectangles version. The prior-work search history is outside the mathematical verdict. [Cruz and Tomás, open questions](https://arxiv.org/abs/2611.36704)

**Final assessment.** The indispensable correction is line 34. With the designated block boundaries, the explicit placement rule on line 87 and the NP verifier, the proof establishes NP-completeness for two-stage rectangulations. The pocket costs \(10,12,11\), the twelve contact types, the odd subdivision and the exact additive reduction all survive independent checking. Both bounded-parameter algorithms are valid. The uniform height-sweep bound requires the boundary processing described above.
