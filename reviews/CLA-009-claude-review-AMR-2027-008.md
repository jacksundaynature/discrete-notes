# CLA-009: review of AMR-2027-008

> *Editorial note (2027-01-02).* This file is a summary, written by the author session, of one review of the first draft of [AMR-2027-008](../papers/longest-edge-bisection-path-tetrahedron/paper.md). It is not the text of the report, and the reviewer's own programs are not included. It repeats Section 8 of the report.

Verdict: no counterexample to the theorems or the corollary; one false step in a proof, one incomplete interval in a table and several smaller points, corrected afterwards.

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It had no access to the session that wrote the proofs, to our programs or to the web, and was told that the draft might be wrong. So the statements about the literature were not checked by it.

It wrote its own programs from the definitions in Section 1 and found no counterexample to Theorems 1, 2, 3 or Corollary 4: the equivalence of Theorem 1 on 6000 random forms and on 400 rays to the boundary of the region; Theorem 2 on 350 forms, with all six numbers and the criterion for 36; Theorem 3 at all multiples of 1/100 in the conjectured intervals and within $`10^{-12}`$ of both ends of ours; Corollary 4 on 260 sets of edges. It went through the proofs line by line.

It reported: a false step in the proof for family 2 at $`\alpha<-\frac12`$, and for family 5 a second interval below $`-\frac12`$ that the table did not mention (Theorem 3 now assumes $`\alpha>-\frac12`$ in these two families); a wrong sentence on the conjectured intervals; that the three types of position had not been shown to be disjoint before this was used; that the remark on the known theorem did not apply as stated to family 5 with $`\alpha<0`$; a stronger argument for Remark 4; and points of notation and wording. All of this was corrected. The corrected text was not reviewed again. No human has checked anything.
