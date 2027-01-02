# CLA-018: review of AMR-2027-017

> *Editorial note (2027-01-02).* This file is a summary, written by the author session, of one review of the first draft of [AMR-2027-017](../papers/several-delays-constant/paper.md). It is not the text of the report. The reviewer's own programs are not included. It repeats the end of Section 9 of the report.

Verdict: no mathematical error in the theorems, lemmas and constants; a missing line for a boundary case, a misleading comparison and unclear descriptions, corrected afterwards.

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It saw only the draft and, later, the programs, was told that the draft might be wrong, and worked without the web. So the statements about the literature were not checked by it.

It checked every proof step by hand and found no mathematical error in the theorems, lemmas and constants. Before it opened our programs it wrote its own. It computed $`c_1,\dots,c_5`$ by two other methods, with the same results. It looked for counterexamples with window bounds $`c_n`$ for $`n=2,3,4`$: by an exhaustive search on a coarse grid of masses in which any subset of the terms can act at the same time, by annealing on exact solutions with several simultaneous terms and arbitrary admissible old values, and by maximising the spectral radius for random periodic equations. No overshoot reached $`1`$ (the best were $`0.9901`$, $`0.9901`$ and $`0.9998`$), and no periodic equation was unstable. Some of the exhaustive runs were cut off by time limits. It confirmed the instability slightly above $`c_n`$ for $`n\le5`$, with windows computed from $`a_j`$ and $`h_j`$.

It found a missing line for the case $`\tau=0`$, and it pointed out that our comparison with Krisztin's condition was misleading, since Theorem 3 contains a test with the constant $`1`$ when the upper limits are taken separately. This led to Remark 4 (ii) in its present form and to Corollary 10. It also asked for a more exact description of the test programs and for several clarifications. All this was changed. The corrected version was not reviewed again. No human has checked anything.
