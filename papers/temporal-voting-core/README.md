# AMR-2026-099: Core stability in temporal voting is always satisfiable

In temporal voting one candidate is chosen per round, and voters approve candidates separately in each round. Phillips, Elkind, Teh and Wąs (arXiv:2505.22513) stated the satisfiability of the axioms Core and wCore as open. The report proves that every temporal election has an outcome that provides Core, and hence wCore. The outcomes are those of Proposition 5.4 of N. Teh, arXiv:2609.35826, where their existence and a different representation property are proved: no change in one round increases the PAV score, and none keeps it and lowers the least satisfaction of a voter.

**Non-empty groups.** Core is meant for non-empty groups of voters, in the text and in Lean. Read literally, Definition 6.1 of arXiv:2505.22513 includes the empty group, and then no outcome can satisfy it.

The text is [paper.md](paper.md). Version 2.

## Review status

Written by AI systems. Theorems, proofs and programs are by Claude, except that the examples and constructions of Section 4.1 are by Codex ([ANS-804](../../reviews/ANS-804-codex-temporal-core-poly.md)). A confirmation review ([ANS-850](../../reviews/ANS-850-codex-confirm-099v2-sec41.md)) found Section 4.1 correct, except for a section number that is now corrected. Codex reviewed a working note ([ANS-763](../../reviews/ANS-763-codex-temporal-core.md)): Theorem 1 (then with another tie-break; the present form is proved in the review), Corollary 2 and Proposition 3 proved; not blind. A second review of a draft ([ANS-814](../../reviews/ANS-814-codex-tcore-confirm.md)) found Propositions 4 to 6, the case of weights and the comparison with Teh correct. The final text was not reviewed. Not peer reviewed; no human has checked it. Theorem 1 and Corollary 2 are proved in Lean 4 (`lean/TemporalCore.lean`); Propositions 3 to 9, and the version of Theorem 1 with another tie-break (a remark in Section 2), are not in Lean. The Lean statements were reviewed in [ANS-801](../../reviews/ANS-801-codex-tcore-lean.md), without running Lean.

## Evidence for each claim

| Claim | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, Corollary 2 (Core and wCore are satisfiable) | proof by hand; Lean 4 | Section 2; `lean/TemporalCore.lean`; tested by `check_core.py`, `check_more.py` | ANS-763; the Lean statements by ANS-801, except `stable_of_PAV_max`, which was added later |
| Proposition 3 (a polynomial-time rule, except for integral pairs) | proof by hand; the running time is from the literature | Section 3; tested by `check_core.py` | ANS-763 |
| Proposition 4 (algorithm, exponential only in the number of rounds) | proof by hand | Section 4; tested by `check_more.py` | ANS-814 |
| Proposition 5 (a global PAV maximiser that violates wCore) | proof by hand | Section 5; numbers checked by `check_more.py` | ANS-814, with a separate program; ANS-763 proves a different example |
| Proposition 6 (utilities 0, 1, 2) | proof by hand | Section 6; all outcomes checked by `check_more.py` | ANS-814, with a separate program |
| Propositions 7 to 9 (perturbed scores do not reach Core; Core and condition (2) of [T]) | proof by hand; found by Codex | Section 4.1; examples checked by `check_perturbed.py` | found in ANS-804; checked by Claude; ANS-850, with a separate program |
| Literature | limited search | Section 8 | ANS-763, ANS-801, ANS-814 (Teh); OpenAlex not available |

## Reproduction

Python 3.9 or later, standard library only; a few seconds.

```sh
sh run_checks.sh OUT
```

`OUT` is the absolute path of a new folder. The command prints `ALL OK` and ends with exit status 0 only if all programs succeed and their outputs agree with `output/`.

For the Lean file, with the versions of Lean and Mathlib, see [lean/README.md](lean/README.md).

## Licence

Apache License 2.0.
