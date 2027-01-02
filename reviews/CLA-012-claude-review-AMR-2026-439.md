# CLA-012: review of AMR-2026-439

> *Editorial note (2027-01-02).* This file is a summary, written by the author session, of one review of the first draft of [AMR-2026-439](../papers/forced-short-journeys-temporal-graphs/paper.md). It is not the text of the report, and the reviewer's own programs are not included. It repeats Section 7 of the report.

Verdict: no error in the theorems, lemmas, corollaries and proofs; missing hypotheses in the abstract and in Section 1, missing explanations in two lemmas and an inexact description of two tests, corrected afterwards.

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong and worked without the web. So the statements about the literature were not checked by it.

It read every proof and found no error in a theorem, lemma, corollary or proof. Before it opened our programs it wrote its own from the definitions. With these it compared (a), (b) and (c) of Theorem 1 for all sequences $`d_t`$ and all $`b`$ for $`n=3,4,5,6`$ and $`S\le14,12,9,9`$, and (a) and (b) for random sequences with $`6\le n\le9`$. It tested Theorems 2 and 3 for $`n\le9`$ (all graphs for $`n\le6`$), Corollaries 4–6 for $`n\le6`$, Lemma 8 for $`J,B\le14`$ and its minimality for $`J,B\le6`$, the construction in the proof of Theorem 1 in 1500 random cases, and the example. All results agreed with the text.

It reported missing hypotheses in the abstract and with (1) ($`D\ge2S`$, $`2\le k\le n-1`$, $`S\ge n-1`$), two statements that were too broad for the same reason, missing explanations in Lemmas 7 and 8, and an inexact description of two tests in Section 5. These were corrected. The corrected text was not reviewed again. No human has checked anything.
