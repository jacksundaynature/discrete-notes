# AMR-2027-013: status and reproduction

This report was first published on 2027-01-02 as AMR-2026-441; only its number was changed.

*Rooms with absorbing posts that cannot be lit: fewest sides* ([paper.md](paper.md)). Answers Question 2 of de Winter and Tokarsky (arXiv:2611.13226, Section 10): with any number of posts, the least number of sides of a lattice room with two sources is 10. Also the full table of sides against posts, a bound for many sources that is sharp infinitely often, and the same questions on the square tiling. Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-014](../../reviews/CLA-014-claude-review-AMR-2027-013.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.**

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | proof | Sections 2, 3; `rooms.cpp` confirms it up to 18 sides | review, by reading and up to 19 sides |
| Theorem 2, Lemma 3 | proof | Section 4; `families.py` | review |
| Inequality (2) | proof, from [WT] | Section 4; `walk.cpp` tests the equation of [WT] | review by computation; the written proof was added later and not reviewed |
| Table 2 | Theorem 2 and finite computation | `rooms.cpp` | review, own program |
| Theorem 3, Tables 1, 3 | finite computation; value for no posts quoted from [WT] | `rooms.cpp`, up to 14 sides also `walk.cpp` | review, own program |
| Theorem 4, Lemmas 4, 5 | proof | Section 6; `families.py` | review |
| Theorem 5, Table 4 | finite computation | `rooms.cpp`, up to 28 sides also `walk.cpp` | review, own program |
| Statements on the literature | partly read, partly through summaries | Section 8 | - |

## Reproduce

`bash run_checks.sh` (about one minute on four cores) compares with `output/`; `bash run_checks.sh --full` adds the largest cases (about four minutes). Python 3 (standard library) and g++ with C++17.

- `programs/rooms.cpp`: enumeration side by side; numbers of sources and posts, types.
- `programs/walk.cpp`: second enumeration along single edges, without shared code.
- `programs/families.py`: the two families and the examples in the tables (read from `paper.md`).

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
