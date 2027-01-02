# CLA-013: review of AMR-2026-440

> *Editorial note (2027-01-02).* This file is a summary, written by the author session, of one review of the first draft of [AMR-2026-440](../papers/skirting-words-q-plus-log-q/paper.md). It is not the text of the report, and the reviewer's own programs are not included. It repeats Section 9 of the report.

Verdict: no error in the theorems, lemmas, claims and proofs; one result for q = 5 that was partly known, missing conditions in two statements and imprecise remarks, corrected afterwards.

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong and worked without the web. So the statements about the literature were not checked by it.

It read every proof and found no error in a theorem, lemma or claim. Before it opened our programs it wrote its own, from the definitions. With these it tested the eight words for $`q=5`$ and the construction of Section 3 for $`q\le8`$ against all words, reproduced the numbers of isomorphism classes for $`r=2`$ and $`r=3`$, confirmed the lower bounds for $`q=4,\dots,10`$, and compared Lemma 5 (a), (b) with the definition on 6000 random lists of words. All results agreed with the text.

It pointed out that $`f(5,5)\ge8`$ already follows from [V], that Lemma 5 has to be stated for lists of words, that the torus statement needs half-open cubes or an additional remark, and that $`Q(2)=3`$ has a short proof, which we took over; and it noted several imprecise remarks. These points were corrected. The result $`Q(4)=10`$ and the values for $`11\le q\le15`$ were added after the review, and the corrected text was not reviewed again. No human has checked anything.
