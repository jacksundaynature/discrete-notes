# AMR-2027-002: status and reproduction

This report was first published on 2027-01-02 as AMR-2026-430; only its number was changed.

*The least Frobenius number of a complete intersection numerical semigroup with given multiplicity and embedding dimension* ([paper.md](paper.md)). For a complete intersection with embedding dimension e ≥ 2 and multiplicity m, F ≥ (e−1)m(m^{1/(e−1)} − 1) − 1, with equality only for m = q^{e−1} and the single semigroup ⟨q^{e−1}, q^{e−1}+q^{e−2}, …, q^{e−1}+1⟩; for e = 3 the bound is asymptotically sharp for every m. Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-003](../../reviews/CLA-003-claude-reviews-AMR-2027-002.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed, and the search for earlier work is incomplete.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 1 (a), (b) | proof; Lean | Section 2; `isMult_glue`, `isCond_glue` | review, 822,824 gluings computed directly |
| Lemma 1 (c) | quoted | [LZ], [De], [RG] | — |
| Theorem 1 | proof; Lean (for sets obtained by k gluings) | Section 3; `conductor_bound` | review; no violation among 10,473 complete intersections with c ≤ 150 |
| Theorem 2 | proof; Lean except the list of generators | Section 4; `equality_iff`, `T_attains`, `unique_extremal` | review; equality cases in the enumeration |
| Theorem 3 | proof | Section 5; `e3_construction.py` (conditions, m ≤ 10^6) | review, conductor from generators for m ≤ 1500 |
| Proposition 4 | proof | Section 6 | review |
| Table of Section 6 | exact computation | `enumerate_ci.py 150 6 40` | review, with its own program |
| Same set of complete intersections without gluing (genus ≤ 16) | computation | `presentations.py 16` | review, genus ≤ 18 |

## Reproduce

`bash run_checks.sh` runs all programs (about 4 minutes) and compares with the expected results in `output/`. Python 3, standard library only, one thread.

- `programs/enumerate_ci.py C [kmax mmax]`: all complete intersections with conductor ≤ C by gluing; recomputes generators, conductor and multiplicity from the generators; checks Theorem 1 and the equality cases; prints the least conductors.
- `programs/presentations.py G`: all numerical semigroups of genus ≤ G, complete intersections by counting minimal relations, compared with the gluing enumeration.
- `programs/e3_construction.py M`: the construction of Theorem 3 for 4 ≤ m ≤ M (conductor by Lemma 1 (b)).
- [`lean/`](lean/README.md): the [Lean file](lean/CIConductor.lean) and how to check it.

`SHA256SUMS` contains the SHA-256 values of all other files.
