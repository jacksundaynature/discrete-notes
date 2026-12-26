# ANS-973 — Confirmation review of AMR-2026-155, version 2

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the second draft of [AMR-2026-155](../papers/temporal-path-cover-stars/paper.md), which it calls version 2; the published text is version 1, and the line numbers refer to the draft. Afterwards the record of the search in Section 6 was changed; this was not reviewed again. The programs of the reviewer are not included. In this copy the request number in the title is replaced and every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `345440f80b94b096e07c1739623cccff966cfa16b54bccf098e8e00fec516106`.

**Theorem 5 is CORRECT. Proposition 2 is CORRECT.** The revised input assumptions repair the gap identified in ANS-963. The quotation on line 18 is exact. I found no remaining mathematical gap in the requested lines. The only verification gap concerns the historical search counts on line 152.

**COMPUTED.** I verified the frozen-v2 `SHA256SUMS` prefix `368a8fc2` and all five entries. Line numbers below refer to that version of `paper.md`. I ran the frozen Python program and independently checked the one-sided reduction on its 534 test cases. The frozen folder was read-only throughout.

| Item | Lines | Verdict | Basis |
|---|---:|---|---|
| Theorem 5, one-sided hardness | 108, 112–123 | **CORRECT** | **PROVED** |
| Consequence for Par’s Theorem 5.1 | 110 | **CORRECT** | **PROVED** and checked against the source |
| Reversal and singleton-label greedy algorithm | 125–127 | **CORRECT** | **PROVED** |
| Theorem 5 checks and half-open control | 143 | **CORRECT** | **COMPUTED** and control **PROVED** for every constructed instance |
| Proposition 2, including the circuit claim | 66–78 | **CORRECT** | **PROVED** |
| Other mathematical changes and the MFCS quotation | 9, 18–32, 51, 55–64, 98–106, 131, 156 | **CORRECT** | **PROVED** or checked against the cited text |
| Review history, attribution, references and changes | 5, 163–177 | **CORRECT** | Compared with version 1, ANS-963 and the cited sources |
| Search history | 152 | **CORRECT** for the version and citation statements, **GAP** for independent reproduction of the historical counts | Documentary limitation only |

## 1. Theorem 5

### Lines 108, 112–119 — CORRECT, PROVED

Membership in NP follows as in Theorem 3. For a formula with \(m\ge1\) clauses, the construction has \(3m\) occurrence leaves and \(m\) clause leaves. There are \(2(3m)+3m=9m\) distinct incoming labels. Each segment has two middle positions reserved for occurrence leaves, and its two outer positions can each be used by at most one literal position. The cyclic shift on negative occurrences is a permutation, so repeated literals cause no collisions. Thus \(r=4m\), \(s=9m\), and the labels can be chosen positive with largest value \(O(m)\). The outgoing labels are distinct, one per outgoing arc. Variables with no occurrences require no segment. The reduction may start with nonempty 3-SAT instances.

For every legal merge, \(b\ge a+1\). Its closed occupancy therefore contains both \(a\) and \(a+1\), even if it uses an outgoing leaf intended for a much later start. This rules out equal or consecutive starts. Conversely, every set of starts spaced at least two apart can use the respective exits \(a+1\). These exits are on distinct leaves and the resulting closed intervals are disjoint. This proves the equivalence on line 119 without assuming that an arbitrary solution already uses the intended exits.

Since \(M\le r\), Lemma 1 gives minimum cover size at least \(s\), with equality exactly when \(M=r\). The reduction therefore works for both an exact target of \(s\) paths and a bound of at most \(s\) paths.

### Lines 121–123 — CORRECT, PROVED

In segment \(h\), the four possible positions in order are
\[
F_h-1,\qquad F_h,\qquad T_{h+1},\qquad T_{h+1}+1.
\]
The two outer positions, when present, represent a positive occurrence at \(h\) and a negative occurrence at \(h+1\), respectively.

Under a satisfying assignment, a true variable selects the third position in each segment and permits the first. A false variable selects the second and permits the fourth. Each clause selects a true literal, so every selected outer position is compatible with the selected middle position. The separation between segments precludes further conflicts.

Conversely, selecting \(F_h\) excludes \(T_{h+1}\), forcing \(F_{h+1}\). On a cycle, any \(F\) choice forces all \(F\) choices. Otherwise all choices are \(T\). For a variable occurring once, the two alternatives belong to the same leaf, and the conclusion still holds. A chosen positive clause label excludes \(F_h\), and a chosen negative clause label excludes \(T_h\). Thus the uniform choices give a satisfying assignment. The argument also covers repeated variables and opposite signs within one clause.

### Line 125 — CORRECT, PROVED

Reversing the arcs and negating the labels takes \(a<b\) to \(-b<-a\) and reflects the closed occupancy interval to \([-b,-a]\). This is an involution preserving distinct leaves, disjointness and the number of merges. It exchanges the label bounds. If positive labels are desired, \(C-t\) for \(C\) greater than the largest label works equally well.

### Line 127 — CORRECT, PROVED

There are at most \(rs\) candidate intervals. Any two using the same leaf contain its unique label, so disjoint closed intervals automatically satisfy leaf uniqueness. In an optimal schedule, replace the first interval by a candidate of minimum finishing time. Every later start remains strictly greater than that finish. Repeating on the remaining candidates proves the greedy rule, including ties and the case of no available merge. Lemma 1 then gives the optimum cover size.

### Lines 56, 110 and 131 — CORRECT, PROVED

Par’s Theorem 5.1 treats singleton outgoing arcs, and Corollary 5.1 treats singleton incoming arcs. In the matching-to-merges direction, later starts satisfy \(a_\ell\ge\beta_k\). Under half-open occupancy this gives \(a_\ell+1>\beta_k\), exactly the separation needed. Closed occupancy requires \(a_\ell>\beta_k\). [Par, §§5–5.2, pp. 10–11](https://arxiv.org/pdf/2609.13877#page=11)

For example, take two incoming singleton labels \(1,2\) and two outgoing singleton labels \(2,3\). Par’s matching has size two. The merges \((1,2),(2,3)\) occupy \(\{2\},\{3\}\) under the half-open convention. Under the closed convention they meet at 2, and the maximum is one. Thus the matching formula fails unconditionally for closed occupancy. The extension of the polynomial-time conclusion to the full one-sided closed class would imply \(P=NP\) by Theorem 5. The example and the hardness result are consistent with the closed greedy algorithm when both sides have singleton labels.

### Lines 143–144 — CORRECT, COMPUTED

I ran `programs/check.py` with bytecode generation disabled. It exited successfully, printed `ALL OK`, and reproduced the Python portion of `output/run_checks.out` exactly. I also used the frozen formula list and generated stars with a separate truth-table evaluator and a recursive search over incoming labels. At each step the search selected a leaf with the fewest remaining choices and excluded a chosen time and its two neighbours. It used neither the program’s merge sweep nor its satisfiability routine.

| Check | Instances | Result |
|---|---:|---|
| Theorem 5, closed | 534 formulas, 1–8 clauses | 277 satisfiable, 257 unsatisfiable, zero discrepancies |
| Theorem 5, half-open | Same 534 | All 534 admit all incoming leaves, including all 257 unsatisfiable cases |
| One label on both sides, closed | 3,000 random stars, 1–5 leaves per side, labels from 1 to 9 | Zero greedy discrepancies |
| Theorem 3 rerun | 522 formulas with at most five clauses, 251 unsatisfiable | Zero discrepancies |

The 534 are test instances, with repetitions. I counted 361 distinct ordered clause lists. The independent search agreed with satisfiability on all 534. I checked that incoming labels were globally distinct and that the outgoing singletons were exactly their successors.

**PROVED — half-open control.** Choose any one label \(a\) per incoming leaf and use its exit \(a+1\). The occupied integer interval is \([a+1,a+1]\). Global distinctness makes all these intervals and outgoing leaves distinct. Hence \(M=r\) for every formula in this construction under half-open occupancy. The 257 failures of the satisfiability equivalence follow from this fact and the unsatisfiable count.

## 2. Proposition 2

The revised proposition is on **lines 66–76**, with its specialization on line 78. Lines 59–64 finish Remarks 3 and 4.

### Lines 66–72 — CORRECT, PROVED

Explicit binary arrivals, binary rational weights, nonnegative integral capacities, and polynomial-time point and open-gap minimum queries suffice. Only event times and nonempty gaps between consecutive events require queries. The examples work over the relevant finite horizon, with the constant intervals covering that horizon. An empty gap needs no minimum query.

The eligibility rule explicitly replaces \(a<b\) by \(b\ge\alpha(i,a)\). Thus an arrival and departure at the same time use one capacity slot, and no additional strict-label test is required. The objective asks for exactly \(k\) merges, which matters with negative weights. For \(k=0\) the optimum is zero. For \(k>\min(r,s)\) feasibility is impossible, even if the binary encoding of \(k\) represents a very large number.

### Line 74 — CORRECT, PROVED

Given a Boolean formula \(\varphi\) on \(n\) variables, take one prescribed merge with arrival 1 and exit \(2^n+2\). Give the endpoints capacity 1. For \(2\le t\le 2^n+1\), set
\[
\kappa(t)=1-\varphi\bigl(\mathrm{bits}_n(t-2)\bigr),
\]
and set it to 1 elsewhere. A polynomial-size circuit implements the range test, subtraction and evaluation. The merge is feasible precisely when \(\varphi\) is unsatisfiable. This proves coNP-hardness even for Boolean capacities, one leaf on each side and a fixed candidate merge.

### Lines 76–78 — CORRECT, PROVED

- **Event and gap capacities.** A unit entering at \(\alpha\) and leaving at \(b\) crosses exactly the node arcs for event times in \([\alpha,b]\). Between consecutive events no unit can enter or leave. The minimum interior capacity is therefore necessary and sufficient. For an empty gap, \(r\) is a valid upper bound on all flow.
- **Parallel arcs and decomposition.** Keep the unit source-to-\(p_i\) and \(q_j\)-to-sink arcs of Theorem 1. Two labels of the same incoming leaf can yield equal arrivals and different costs. Keeping separate labelled arcs preserves both choices, while the source arc limits their total use to one. Decomposing an integral flow recovers merges with distinct leaves. Different decompositions can pair entries and exits differently. Each has the same total weight because the costs are additive at the leaves. A bijection is unnecessary.
- **Negative costs and bit complexity.** The initial directed network is acyclic, so zero flow is optimal at value zero. Starting there, augment one unit along a shortest residual source-to-sink path. A minimum-cost flow of the current value has no negative residual cycle. The difference to any flow of value one more decomposes into one residual path and cycles, proving optimality of the shortest augmentation. Residual networks can have cycles, so a shortest-path algorithm allowing negative edges, such as Bellman–Ford, suffices. At most \(\min(r,s)\) augmentations are needed. Scaling by the product of the rational denominators has polynomial bit length, and capacities may be capped at \(\min(r,s)\). This proves the claimed polynomial bound and integrality.
- **Specialization.** For integer labels, \(b\ge a+1\) is exactly \(a<b\), and capacity one on \([a+1,b]\) gives the half-open convention.

**COMPUTED — line 139.** The frozen check found zero discrepancies on 1,500 stars with 1–3 leaves per side, weights from \(-3\) through 5, arrival offsets 0–3 and capacities 0–2, for every feasible merge count. The proof above also covers coincident arrivals, arbitrary explicitly listed arrivals and binary rational weights.

## 3. Other changed lines

### Lines 5, 9, 18, 20, 24 and 131 — CORRECT

**Source check — line 18.** The quotation is exact, including the word “during” and both square brackets, with mathematical typography normalized. The printed text is “occupies vertex \(v_i\) during the time interval \([t_{i-1},t_i]\)”. The following sentences define intersection using overlapping occupancy intervals at a common vertex. The preceding paragraph allows a one-vertex path. The endpoint completion is correctly identified as the report’s choice. [Chakraborty, Dailly, Foucaud and Klasing, MFCS 2024, p. 38:6](https://drops.dagstuhl.de/storage/00lipics/lipics-vol306-mfcs2024/LIPIcs.MFCS.2024.38/LIPIcs.MFCS.2024.38.pdf#page=6)

**PROVED — line 20.** With distinct leaves the four incident labels \(1,4,2,3\) are all different, yet the closed intervals overlap at 2 and 3. The preprint presents the two tests as equivalent. The published definition uses the interval test. [Preprint v1, p. 5](https://arxiv.org/pdf/2403.04589#page=5) · [MFCS 2024, p. 38:6](https://drops.dagstuhl.de/storage/00lipics/lipics-vol306-mfcs2024/LIPIcs.MFCS.2024.38/LIPIcs.MFCS.2024.38.pdf#page=6)

**Lines 9, 24 and 131.** Par explicitly gives \([a+1,b]\) for a merge and leaves the unrestricted case open in §5.4. The singleton usage is supported by both papers. The abstract’s two hardness restrictions are separate statements, as proved by Theorems 3 and 5. The polynomial statement for few common times follows from Proposition 4, in particular for bounded \(\mu\). [Par, pp. 10 and 13](https://arxiv.org/pdf/2609.13877#page=10) · [Par, §5.4](https://arxiv.org/pdf/2609.13877#page=13)

**Line 5.** The account of the previous verdicts agrees with ANS-963. Version 2 repairs Proposition 2, and Theorem 5 was absent from version 1. The statements about human review and authorship are the authors’ disclosures.

### Lines 28–32 — CORRECT, PROVED

When \(M\ge1\), the upper bound gives a cover smaller than \(r+s\), so an optimum contains a merge. This justifies applying Par’s Proposition 5.1 to an optimum. When \(M=0\), at least one leaf exists and its arc covers the centre at no extra path cost. [Par, Proposition 5.1](https://arxiv.org/pdf/2609.13877#page=10)

In an inclusion-minimal edge cover of \(U\), every edge has an endpoint of degree one, since otherwise it could be deleted. This excludes parallel copies and makes each nonempty component a star, including a single edge. Hence \(|F|=|U|-f\). One edge from each component gives \(f\le M\), and \(|H|\ge |F|\) yields the claimed lower bound. The empty edge set has \(f=0\). Endpoint occupancy cannot affect the constructed upper bound or the centre-only obstruction in the lower bound.

### Lines 51 and 55–64 — CORRECT, PROVED

- **Line 51.** With comparisons counted as one step, sorting and successor lookup take \(O(L\log L)\). Each residual search costs \(O(L)\), with at most \(\min(r,s)\) successful searches and one final search. The zero-side case is immediate.
- **Line 55.** A non-strict successor admits \(a=b\). The instance \(A_1=B_1=\{1\}\) gives erroneous flow one and true merge count zero. **COMPUTED:** the frozen control produced 1,684 mismatches in 6,000 stars.
- **Line 56.** The two orientations correspond to Theorem 5.1 and Corollary 5.1 respectively. Theorem 1 supplies the runtime conclusion. [Par, §5.2](https://arxiv.org/pdf/2609.13877#page=11)
- **Lines 57–63.** The three restricted columns are \((1,0,1)^T,(1,1,0)^T,(0,1,1)^T\), so the determinant is \(2\). The fractional routing respects each time arc, and every connector carries at most the load of its preceding time arc. The fractional optimum is therefore at most the integral maximum-flow value \(M\). A maximum merge family attains \(M\) in the relaxation. **COMPUTED:** the frozen program reconstructed the matrix and returned determinant \(2\).
- **Line 64.** A vertex cover of size one forces every edge to meet its sole vertex. Removing isolates leaves an oriented star in the DAG setting. Isolates each add one path, and the edgeless case is immediate. The hardness conclusion is explicitly conditional on the cited theorem, whose statement matches the report. [Par, Theorem 1.2](https://arxiv.org/pdf/2609.13877#page=2)

### Lines 98–106 — CORRECT, PROVED

- **Line 98.** With all blocks filled, the global event sequence is entry, exit, entry, exit, and so on. Each consecutive block contains exactly two events, so they are paired internally. For \(n\ge2\), taking a successor block forces the next leaf forward around the cycle. For \(n=1\), the two labels in the same block determine the assignment by the stated sign rule. An exit at \(t_2\) forces an entry at \(t_1\), which certifies a true literal.
- **Line 100.** The preprint’s Theorem 4 states the tree hardness result. Its bin gadgets attach leaves to multiple vertices, so the construction uses trees beyond stars. [Chakraborty et al., preprint, p. 12](https://arxiv.org/pdf/2403.04589#page=12)
- **Lines 102–106.** A closed packing uses each common time on at most one side as an endpoint. Reserve it for that side, choosing arbitrarily if unused. Every closed packing survives some branch. Within a branch the only extra intersection possible on closing two disjoint half-open intervals would require an exit equal to another entry, now excluded. Empty label sets contribute no merge, and the original \(r+s\) still counts their leaves. This also handles branches with no surviving merge. The claimed bound follows by scanning the original label lists per branch.

### Lines 152 and 156

**Line 152 — CORRECT for the checkable source statements.** ANS-963 §4 records a separate incomplete search and the access failures. The version records support Par v1 and Cioni et al. v7. The latter cites Par in footnote 5 on p. 16 via reference [35]. Its discussion of a forest of stars on p. 15 gives no separate algorithm for the oriented-star question. [Par, version history](https://arxiv.org/abs/2609.13877) · [Cioni et al., version history](https://arxiv.org/abs/2607.00118) · [Cioni et al., pp. 15–16](https://arxiv.org/pdf/2607.00118#page=16)

**Line 152 — GAP in independent reproducibility only.** The phrase “among the records that Semantic Scholar lists as citing [P], [CKNPPV] and [CDFK] (one, three and none)” reports a historical snapshot. The frozen files contain no dated result lists identifying the records or specifying which version of [CDFK] was queried. ANS-963 §4 records different queries and cannot certify those counts. I could verify the attribution to ANS-963, but could not independently reconstruct the original search. A repair is to cite the dated query results with record identifiers, or omit the parenthetical counts. This has no bearing on the proofs.

**Line 156 — CORRECT.** Theorem 3 permits two labels on each side. Theorem 5 uses three on the clause leaves and one on the opposite side. Neither proof settles the stated one-versus-at-most-two restriction. “Remains open here” accurately describes the scope of the report.

### Lines 163–177 — CORRECT

The attribution of merges agrees with Par’s definition. ANS-963 supplies the input-model repair, the determinant example and the published-definition reference. The change list agrees with the frozen version comparison. The publication and preprint identifiers on line 169 are correct. The preprint has the additional subtitle *When is Dilworth dynamic?* The report gives the published title and identifies the preprint separately. The remaining bibliographic entries agree with the linked records. Authorship and first-publication history are provenance statements by the authors. [MFCS article 38](https://doi.org/10.4230/LIPIcs.MFCS.2024.38) · [Preprint v1](https://arxiv.org/abs/2403.04589v1) · [Cioni et al. v7](https://arxiv.org/abs/2607.00118v7) · [Kunz, Molter and Zehavi, IJCAI 2023](https://www.ijcai.org/proceedings/2023/21) · [Par v1](https://arxiv.org/abs/2609.13877v1)

**Final verdict.** Theorem 5 and the revised Proposition 2 pass this confirmation review. The closed-interval quotation is exact, and the half-open control has a direct proof for every instance of the new reduction. The outstanding documentary gap is confined to the historical search counts on line 152.
