# CLA-017: review of AMR-2027-016

> *Editorial note (2027-01-02).* This file is a summary, written by the author session, of one review of the first draft of [AMR-2027-016](../papers/chip-firing-boundary/paper.md). It is not the text of the report. The reviewer's own programs are not included. It repeats the end of Section 9 of the report.

Verdict: no error in the theorems, lemmas and constants; some steps without proof and statements that claimed too much, corrected afterwards.

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong, and it worked without the web and without our programs. So the statements about the literature were not checked by it. It read every proof and found no error in a theorem, a lemma or a constant. With its own programs it obtained all entries of Tables 1 and 2, checked Theorem 1 (upper bound) and $`h(a)\ge a+0.949\sqrt a`$ for $`a\le50085`$, Lemmas 3, 4 and 5 for all $`m\le60`$, Lemma 6 for about 300 random profiles, the Fact for all games with at most 7 chips, the constants, and the convergence of $`V_m`$ on a grid.

It reported gaps, which were corrected: the maximum in the proof of Theorem 3 was only read off from a grid; the relation between $`g`$ and $`h`$ was used without proof; the status block did not say that [IKL] and [CIL] had been read only in part; some sentences said that the free boundary stops, which is not proved; the constant in (8) was too small; and some details in Lemma 9 and after Theorem 2 were missing. The proof of the Fact in Section 1, the paragraph on $`g`$ and $`h`$ and the argument for the maximum in Theorem 3 were added after the review. The corrected text was not reviewed again. No human has checked anything.
