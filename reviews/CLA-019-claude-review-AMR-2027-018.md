# CLA-019: review of AMR-2027-018

> *Editorial note (2027-01-02).* This file is a summary, written by the author session, of one review of the first draft of [AMR-2027-018](../papers/orthogonal-average-diagonal/paper.md). It is not the text of the report. The reviewer's own programs are not included. It repeats Section 8 of the report.

Verdict: no wrong theorem, lemma or proposition; a proof in place of a computation and two simpler arguments were supplied by the reviewer and added afterwards.

One separate Anthropic Claude session read the first draft. It had no access to the session that wrote it or to the web, and was told that the draft might be wrong. So it did not check any statement about the literature, and it did not check the theorem quoted from [Fu]. It went through every proof line by line and found no wrong theorem, lemma or proposition. Before reading our programs it wrote its own, which confirmed $`h(d)`$ for $`d\le8`$, the value $`s(5)=8`$, identity (3), and the construction of Theorem 4 (a) for $`d=1,2,4,\dots,13,17,20`$; for Theorem 3 it found solutions numerically for random matrices $`\Delta(S)`$ with $`3\le d\le6`$.

It suggested several changes, which were made: in the draft the lower bound for $`s(d)`$ was only computed for $`d=5`$, and the reviewer supplied the proof of Proposition 7; it also gave the explicit solutions for $`N\ge6`$ in Theorem 4 (b) and the reduction to two summands in Section 4. The author session checked these additions, but the changed text was not reviewed again. No human has checked anything.
