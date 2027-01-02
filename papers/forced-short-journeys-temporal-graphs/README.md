# AMR-2027-011: status and reproduction

This report was first published on 2027-01-02 as AMR-2026-439; only its number was changed.

*Exact lengths of forced journeys in temporal graphs* ([paper.md](paper.md)). If every snapshot of a temporal graph on n vertices has a u-v path, how long can a shortest strict journey from u to v be? The upper bounds of Ilcinkas, Morawietz and Toullalan (SAND 2026) are shown to be exact, also when all snapshots are trees of bounded diameter. Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-012](../../reviews/CLA-012-claude-review-AMR-2027-011.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.**

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | proof | Section 2 | review, with its own programs for n <= 9 |
| Lemma 7, Theorem 2, Corollary 5 | proof | Section 3; `exhaustive.cpp`, `construct.py average` | review, with its own programs |
| Lemmas 8, 9, Theorem 3, Corollaries 4, 6 | proof | Section 4; `exhaustive.cpp`, `construct.py uniform`, `threshold` | review, with its own programs |
| Example | finite check | `construct.py example` | review |
| Statements on the literature | reading through an automatic tool | Section 6 | - |

## Reproduce

`bash run_checks.sh` compiles and runs all checks (about 10 seconds) and compares with `output/`. Python 3 (standard library) and g++ with C++17. `output/exhaustive_n10.txt` is from a longer run (two minutes): `exhaustive paths 10 20`.

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
