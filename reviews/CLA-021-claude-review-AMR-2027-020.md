# CLA-021: review of AMR-2027-020

> *Editorial note (2027-01-02).* This file is a summary, written by the author session, of one review of the first draft of [AMR-2027-020](../papers/lpt-one-server/paper.md). It is not the text of the report. The reviewer's own programs are not included. It repeats Section 8 of the report.

Verdict: no error in the theorems and lemmas; one missing step, a wrong reason in one sentence and points of wording, corrected afterwards.

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong, and it worked without the web and without our programs. So the statements about the literature, and whether our description of LPT agrees with [HW], were not checked by it. It read every proof and found no error in a theorem or a lemma. With its own program, whose optimum search uses no lemma of this report, it tested Theorem 1 on about 295,000 instances, among them instances with $`p_j=0`$ and about 15,000 in the case $`L>4s`$ of Section 5.2, Lemma 2 on about 141,000, inequality (2) on about 1.2 million and the states and transitions of Lemma 3 on several million states. It confirmed Table 1 and found no violation.

It reported one missing step (that $`C^*`$ is an integer for integer data, used in Corollary 3), a wrong reason in one sentence of the proof of Lemma 3(d), and several places where the wording was too short or claimed too much. These were corrected. The corrected text was not reviewed again. No human has checked anything.
