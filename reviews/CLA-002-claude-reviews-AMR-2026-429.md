# CLA-002: three reviews of AMR-2026-429

> *Editorial note (2027-01-02).* This file is a summary, written by the author session, of three reviews of drafts of [AMR-2026-429](../papers/refined-bmv-upper-bound/paper.md). It is not the text of the reports, and the reviewers' own programs are not included.

Three reviews were made on 2027-01-02 by separate Anthropic Claude sessions, the same kind of system as the author. None of them had access to the web, so none checked the statements about the literature.

## Review 1: referee of an earlier draft

Received the draft, its programs and their output, with the instruction that the draft may be wrong. Verdict: every theorem, lemma and proposition correct, no gap. It wrote its own programs:

- admissibility by a grid over one edge weight, by a maximum-flow computation and by its own arc test, in agreement on 2,057 cyclic words and 60,000 random mass vectors;
- the matrices of Sections 4 and 5 in high precision, with non-integer exponents, and the two quoted examples exactly (ratio 1.07098 at (3,7) and 1.06578 at (4,5));
- an adversarial search for 3 × 3 matrices with eigenvalue scales down to 10^-100: no violation for (3,3), (3,4), (3,5), (3,6), (4,4), while the same search finds violations at the control pairs (3,7), (4,5), (3,8), which were confirmed exactly. Three earlier searches of the referee were too weak, since they missed the control pairs, and were discarded by the referee;
- the case of equality on 7,681 pairs of matrices of size 2 to 5.

The saved outputs were reproduced byte for byte. Fifteen remarks, all on wording, notation, attribution and programs. They were followed. Searches for matrices larger than 3 × 3 were random only.

## Review 2: the question without the draft

Received only the question: for which pairs with 3 ≤ n ≤ m ≤ 8 does the average satisfy the bound, for which words, and when does equality hold. It had neither the draft nor the expected answer. It found and proved 1/n + 1/m ≥ 1/2 as the exact condition, the same edge-weight criterion for words with any number of blocks, and equality only for commuting matrices. It confirmed the failure at all 16 failing pairs in the range with its own rational 3 × 3 matrices. Its proof for the case of equality was shorter than the one of the draft and was taken over.

## Review 3: the revised text

Received the revised text and the earlier one. Verdict: correct, no gap. It checked the new proof of the case of equality, the renamed symbols and the numbers, and read the whole text again. Eight remarks on wording. They were followed; these last changes were not reviewed again.
