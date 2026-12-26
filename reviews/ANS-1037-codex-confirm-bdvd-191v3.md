# Confirmation review of report 191, frozen version 3

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the third draft of [AMR-2026-191](../papers/bounded-density-vertex-deletion-feedback-edge/paper.md); "version 3" and the line numbers refer to this draft. The two local corrections it asks for were made afterwards and not reviewed again. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `119cc9f177ea16b94c5dd45f17459d9468a7e89d64e1d6d5af541dcbe707b7a5`.

**Verdict — CORRECT for the requested theorem-level changes and Lemmas A.1–A.4.** Two local corrections remain. Line 149 needs a nonempty set of bins for its strict inequality. Line 151 repeats the broader literature claim about \(f+k\) that the abstract and Section 1 now avoid.

Line numbers refer to frozen-v3 `paper.md`. The SHA-256 digest of `SHA256SUMS` begins `d8401b9f`, and the paper matches its manifest entry.

## 1. Corrections requested in ANS-1033

| Item | Verdict | Verification |
|---|---|---|
| Lemma 1(c), lines 45, 51–53, 69 | **CORRECT** | The end pieces are measured before attachment. The intervening order is \(c+1-p_{i+1}+q_j\), which fits exactly when \(j\le i\). The backward direction uses only this local implication after normalization. For precision, line 45 could say “exactly \(d\) deletions, one spine vertex per block” to exclude additional pendant deletions explicitly. |
| Empty arc domains and constants, lines 75–85 | **CORRECT** | Empty domains are rejected before taking extrema. Constant arcs contribute zero shifted load and remain in \(B_v\). Since \(B_v\le\sum_e M_e\), the chosen \(c\) leaves at least \(\lvert A\rvert+2\) hub vertices and satisfies \(c\ge2T_e\). The budget sums only over nonconstant arcs and is zero when all are constant. |
| Cap on \(c\), lines 19, 91 | **CORRECT** | After handling the empty graph, replacing \(c\) by \(\min(c,\lvert V\rvert)\) preserves feasibility. Line 91 accounts separately for the rational input encoding. |
| Forced core deletions, line 93 | **CORRECT** | The exchange fixes earlier greedy deletions and restores only residual child pieces of order at most \(c\). In the triangle example, deleting the other two triangle vertices and one leaf leaves \(v\) and its remaining leaf, of order two. |
| Chain tables and budget, lines 95–99 | **CORRECT** | Sentinel jumps enforce the run bounds and required positions. First and last cuts determine the loads. The zero-cut entry tests the whole interior once. The lower and upper costs are \(\sum_e t_e\) and \(H+\sum_e t_e\), including \(H=0\). The guessed surpluses are nonnegative by minimality of \(t_e\). |
| Gluing and rejection, lines 99–101 | **CORRECT** | With two, one or zero surviving ends, an uncut interior is counted once in the common tree, once at the surviving end, or as a checked detached piece. Empty tables, cycles and overweight fixed trees are rejected. Both ends of a cut chain use the same table choice, with separate charges even in one tree. Initial sums, unary domains and clique padding are explicit. |
| Gadget versus maximal chain, lines 63–71, 107 | **CORRECT** | The block lower bound and constant-index cuts give minimum \(d\) between the gadget’s own attachment vertices. The reduction budget forces equality in every gadget. A maximal core chain can contain several gadgets. |
| Conditional hub exchange, lines 107, 135, 141–143 | **CORRECT** | In Section 5 normal form, the previously charged pendant deletions cancel in \(q_e-t_e\). Deleting a set \(T\) of surviving hubs changes the cost by \(\lvert T\rvert-\sum_{e\text{ internal to }T}(q_e-t_e)\). Equality improves the hub tie-break. For clarity, carry “both end hubs surviving” from A.2 and A.3 into both forest statements on line 107. |
| Sampling and control, lines 113–125 | **CORRECT** | The description matches `verify1022.py`, lines 110–113 and 191–213, including the repeated 3 in ordinary mode, mandatory cycle incidences in cyclic mode, divisibility rejection and the core-degree assertion. The ordinary and control counts agree with `logs/verify1022.log`, lines 2, 4, 6 and 8. |
| Literature wording for \(f+k\), lines 9, 21, 129, 151 | **GAP** | Lines 9 and 21 scope the conclusion to this work, and line 129 limits the search result to the places examined. Line 151 still says “the \(f+k\) question is open.” Replace that clause with “these bounds leave the classification for \(f+k\) unresolved.” |

## 2. Appendix A

- **CORRECT — A.1, lines 135–139.** Restriction to \(R(e)\) gives the lower bound. Adding the distinct interior neighbours of the hubs to a minimum local solution costs at most two and disconnects the region from the exterior. A surplus of at least three would strictly improve the optimum. An empty interior has surplus zero, and a single interior vertex need only be charged once.

- **CORRECT — A.2, lines 141–145.** The replaced regions are disjoint and become isolated upon deletion of \(T\). The cost change is \(\lvert T\rvert-\sum\delta_e\). A negative change contradicts optimality and zero contradicts maximal hub deletion. A loop, parallel pair or cycle would contribute at least \(\lvert T\rvert\) on its vertex set.

- **CORRECT — A.3, lines 147–149. WRONG — final quantifier on line 149.** With \(m_e-1\) deletions, any distribution of the survivors into \(m_e\) runs is realizable on a path. Thus failure implies \(n_e-(m_e-1)>m_ec\). Removing the middle runs leaves at least \(c\) vertices at the ends. Disjointness and one hub per bin give \(c|E[S]|\le(c-1)|S|\). The sentence “Hence \(|E[S]|<|S|\) for every \(S\)” gives \(0<0\) for \(S=\varnothing\). Insert **nonempty**. This proves the forest conclusion, including exclusion of loops and parallel pairs.

- **CORRECT — Weighted example, line 151.** The total weight is 12. Two cuts remove at most four units and leave at most three runs. To fit, both cuts must have weight two, and the first and last runs must each have weight at most three. This forces the cuts into the first two and last two positions, leaving the middle three positions of weight four intact. Cutting positions \(1,4,7\) leaves runs of weights \(0,3,3,0\).

- **CORRECT — A.4(i), lines 153–155.** Componentwise minimum and maximum preserve strict increase. For the minimum, choose the original vector supplying the smaller left boundary. The new right boundary is no farther right, so the new gap lies inside that vector’s gap. For the maximum, choose the vector supplying the larger right boundary and move the left boundary rightward. This includes the sentinel gaps.

- **CORRECT — A.4(ii), lines 153–155.** At the first failure, \(C'_{t-1}<C_t<C_{t+1}\le C'_t\), using the sentinel for \(t=1\). The splice is strictly increasing and has \(m-1\) cuts. Its junction is contained in the old gap of \(C'\), including when \(C_{t+1}=C'_t\). All other gaps are inherited. This contradicts minimality.

- **CORRECT — A.5 status, lines 133, 159–161.** The general bound is explicitly conjectural. The \(m=1\) proof works because two distinct qualifying positions would give a combined load at most \(c\), while their combined load is at least \(W>c\). The finite searches are presented as evidence only.

**Numerical check of A.4.** I independently enumerated all 25,384 weight sequences with \(1\le c\le4\), \(1\le n\le7\) and \(1\le w_i\le c\). Among the 25,358 sequences requiring a positive minimum, I checked 200,543 unordered pairs of minimum feasible vectors, including equal pairs. Both extrema were feasible and the maximum at position \(t\) was strictly below the minimum at position \(t+1\) in every case.

## 3. Abstract and Section 1

- **CORRECT — Lines 9, 15–21, 25, 91, 103.** The W[1]-completeness statement concerns input \(\tau<1\). Fixing such a threshold fixes \(c\), giving FPT by \(f\). The \(\tau\ge1\) branch is covered separately. Membership carries over to \(f+k\). The reductions give no parameter bound on \(k\) in terms of the source parameter alone, so the classification remains unresolved by these arguments.

- **CORRECT — Line 13, substance and quotations.** The main paper gives the rational input on p. 4, the threshold distinction on p. 10 and the open question on p. 14. Its conclusion already uses “BDVD” and the p. 10 remark spells out the name. The bracket explanation would be more precise if limited to the second quotation. The indexed follow-up text confirms both the quoted phrase and the rational input in §1.2. Direct retrieval of its versioned arXiv source was unavailable, so I could verify the wording through the indexed mirror only. [Raupach et al., v1](https://arxiv.org/pdf/2606.26012v1) · [Miclăuş, Popa and Popa, mirrored text](https://bytez.com/docs/arxiv/2610.20395/paper)
