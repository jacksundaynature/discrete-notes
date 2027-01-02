# AMR-2027-005: status and reproduction

This report was first published on 2027-01-02 as AMR-2026-433; only its number was changed.

*The expansions of 1 do not determine a Cantor real base* ([paper.md](paper.md)). For non-periodic Cantor real bases, left open by Charlier, Kreczman, Masáková and Pelantová (arXiv:2603.17819) and by Šťovíček and Pelantová (arXiv:2604.22344): different bases can have the same expansions of 1 (Theorem 1); uniqueness holds among uniformly expanding bases (Theorem 3); a one-sided base exists for every list with the Parry condition, a two-sided one not always (Theorem 4). Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-006](../../reviews/CLA-006-claude-review-AMR-2027-005.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.** The periodic case is known.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemmas 1, 2 | proof | Section 2; `lists.py` (finite words only) | review, with its own programs |
| Lemma 3 | proof with a cited rule | Section 2 | review |
| Theorems 1, 2 | proof | Section 3; `example.py` | review, with its own programs |
| Theorem 3 | proof | Section 4 | review |
| Theorem 4 | proof | Section 5; `lists.py` for (b) | review, with its own programs for (b) |
| Corollary 5 | proof | Section 6; `lists.py` | review, with its own programs for (a) |
| Remarks 1-3 | proof with cited results | Sections 3 and 5 | review |
| Statements on the literature | reading, partly through summaries | Section 8 | - |

## Reproduce

`bash run_checks.sh` runs both programs (about 8 seconds) and compares with `output/`. Python 3, standard library only.

- `programs/example.py`: the bases of Theorem 1 and the criterion of Theorem 2.
- `programs/lists.py`: random lists with the Parry condition, and the example of Theorem 4 (b).

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
