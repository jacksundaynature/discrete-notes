# CLA-007: review of AMR-2026-434

> *Editorial note (2027-01-02).* This file is a summary, written by the author session, of one review of the first draft of [AMR-2026-434](../papers/a-stable-multistep-equal-roots/paper.md). It is not the text of the report, and the reviewer's own programs are not included. It repeats Section 8 of the report.

Verdict: no error in the theorems and proofs; three minor points and points of wording, corrected afterwards.

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It had no access to the session that wrote the proofs or to the web, and was told that the draft might be wrong. So the statements about the literature were not checked by it, nor were our programs.

It went through every proof line by line and found no error in a theorem, lemma or formula. First it wrote its own program, which works from the definitions in Section 1: for given $`\sigma`$ it parametrizes $`\rho`$ by the order conditions, imposes $`\mathop{\mathrm{Re}}\nolimits(\rho\overline\sigma)\ge0`$ on a grid of the unit circle and minimizes $`|C|`$ by linear programming. For 100 polynomials $`\sigma`$ with $`3\le k\le6`$ the result agrees with Theorem 2, up to a relative error of $`5\cdot10^{-8}`$ for even $`k`$ and, after extrapolation in the grid, $`4\cdot10^{-6}`$ for odd $`k`$; and no value is below the bound (1) by more than this kind of error. It also confirmed the order, error constant and root condition of the methods (2), (3) at 50 digits for samples with $`k\le9`$ (root condition $`k\le7`$), and Lemma 3 for two polynomials.

It reported three minor points (the case $`\sigma(1)=0`$ was not excluded explicitly, the last sentence of Remark 1 was stated too generally, and the condition $`k\ge2`$ was missing in the abstract) and points of wording. These were corrected. The corrected text was not reviewed again. No human has checked anything.
