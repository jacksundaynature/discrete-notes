# Adding an edge can leave the cover time unchanged

`paper.md` disproves Conjectures 6.2 and 6.3 of I. M. Si, arXiv:2608.27474. AMR-2026-131, version 1. AI-written, not peer reviewed, no human has checked it, novelty not claimed. One review by another AI: [ANS-912](../../reviews/ANS-912-codex-review-cover-time-131.md); the later changes (Section 6 of the paper) were not reviewed. The Lean statements were compared with the paper in [ANS-920](../../reviews/ANS-920-codex-lean-fidelity-131.md) (Theorem 2) and [ANS-949](../../reviews/ANS-949-codex-lean-fidelity-131-family.md) (Theorem 1), by reading: both adequate.

| Claim | Evidence | Lean |
|---|---|---|
| Theorem 1 (infinitely many counterexamples to the first conjecture) | proof in the paper; 22 cases exactly, `programs/family.py` | yes, `lean/CoverTimeFamily.lean` |
| Theorem 2 (path with 15 vertices, both conjectures) | proof in the paper; exact computation by two programs without common code, `programs/visited_sets.py` and `programs/inclusion_exclusion.py` | yes, `lean/CoverTime.lean` |
| Table of Section 3, all starts | as Theorem 2; the formula for general $`R`$ checked for $`2\le R\le10`$ in `programs/table_formula.py` | yes, for the path with 15 vertices; the formula for general $`R`$ no |
| Tree with 12 vertices (first conjecture) | exact, `programs/inclusion_exclusion.py`; by hand in the review | no |
| Searches of Section 4 | floating point, near-equal cases recomputed exactly, `programs/small_cases.sh` | no |

Run `sh run_all.sh` (below one minute, Python only). `sh programs/small_cases.sh` repeats the searches (about 20 minutes, needs a C compiler). How to check the Lean files is described in [`lean/README.md`](lean/README.md).
