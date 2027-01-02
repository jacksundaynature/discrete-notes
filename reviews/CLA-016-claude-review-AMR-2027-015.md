# CLA-016: review of AMR-2027-015

> *Editorial note (2027-01-02).* This file is a summary, written by the author session, of one review of the first draft of [AMR-2027-015](../papers/exchangeable-xi-beta/paper.md). It is not the text of the report. The reviewer's own programs are not included. It repeats the end of Section 9 of the report.

Verdict: no error in the theorems, lemmas and proofs; a wrong third decimal of a numerical constant, a missing remark on existence and points of wording, corrected afterwards.

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong and worked without the web. So the facts cited from [OR], the quotation and the statements about the literature were not checked by it.

It read every proof line by line and found no error in a theorem, lemma or proof. Before it opened our programs it wrote its own quadratic program, without using symmetry, and got upper bounds for $`x(\beta)`$ that agree with the table for $`\beta=1,\,0.6,\,0.2,\,0.01`$, and it computed $`\gamma`$ from the planar problem with another boundary condition. Then it compared (6.1), with $`R_p`$ and $`|h|`$ in place of $`R_0`$ and $`|\beta|/4`$, with numerical minima at two points away from the centre, $`(0.3,0.4)`$ and $`(0.15,0.7)`$, for $`h`$ between $`10^{-2}`$ and $`10^{-6}`$; the differences were at most $`0.12\%`$. It tested Lemma 5 on 2000 random functions, and checked our lower bounds by rebuilding $`s`$ and $`\lambda`$.

It asked for a correction of the third decimal of $`\gamma`$ (the draft had $`2.058`$, a value biased by the grid), for the missing remark in Proposition 3 (a) that admissible copulas exist, for the remark in Section 7 on the jumps of $`\lambda`$, for stricter tolerances in `compare.py`, and for more careful wording in several places. All this was changed. The corrected version was not reviewed again, and no human has checked anything.
