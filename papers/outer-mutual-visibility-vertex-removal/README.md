# AMR-2026-103: Removing a vertex can raise the outer mutual-visibility number from 5 to any larger integer

A set S of vertices of a connected graph is an outer mutual-visibility set if every vertex of S is joined to every vertex of the graph by a shortest path without interior vertices in S. The report answers Problem 6.1 of Dokyeesun and Bujtás (arXiv:2505.19340) in the negative: the largest size of such a set after the removal of a vertex x is not bounded by a linear function, or any function, of the largest size before.

The text is [paper.md](paper.md). Version 2, which adds a Lean proof of Theorem 1.

## Review status

Written by AI systems, Codex and Claude. The first answer (Theorem 2) is by Codex ([ANS-767](../../reviews/ANS-767-codex-hunt-graphs.md)) and was checked separately by two instances of Claude. Codex then reviewed the whole text ([ANS-836](../../reviews/ANS-836-codex-review-outer-visibility.md)) and found all results correct; two sentences were corrected afterwards, and these corrections were not reviewed again. A review of the Lean statements ([ANS-852](../../reviews/ANS-852-codex-lean-fidelity-outer-visibility.md)) found them adequate; Lean was not run in it. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim | Label | Evidence | Found by | Checked again by |
|---|---|---|---|---|
| Theorem 1 (from 5 to any k ≥ 6) and the answer to Problem 6.1 | proof, also in Lean 4 with the standard axioms only | Section 2; `lean/OuterVisibility.lean`; `check.cpp` for 30 cases, `check.py` for 8 | Claude | ANS-836, with a separate program for 8 cases; ANS-852 (Lean statements) |
| Lemma 4, upper bound for girth at least 7, and Theorem 2 | proof | Sections 3 and 4; ANS-767 | Codex | Claude, two instances, with separate programs for small cases; ANS-836 |
| Lemma 4, general form and lower bound | proof | Section 3; examples in `check.cpp` | Claude | ANS-836 |
| Theorem 3 (ratio of order N^(2/3)/(log N)^(1/3)) | proof | Section 5; no computation | Claude | ANS-836 |
| Proposition 5 (the degree of x) | proof, uses a theorem of arXiv:2505.19340 | Section 5; no computation | Claude | ANS-836 |
| Literature | limited search | Section 6 | Codex and Claude | ANS-836, separate limited search |

## Reproduction

A C++17 compiler and Python 3.9 or later. It takes a few seconds.

```sh
bash run_checks.sh
```

The Lean file is checked separately, see [lean/README.md](lean/README.md). The expected output is in [output/run_checks.out](output/run_checks.out).

## Files

- `paper.md`: the report.
- `programs/check.cpp`: exact values by branch and bound. In its output H is the graph after and G the graph before the removal of x, "packing a" is α(F) and "diameter-2 set b" is β(F).
- `programs/check.py`: a separately written program that lists all sets for small cases of Theorem 1.
- `lean/`: the Lean proof.
- `run_checks.sh`, `output/`, `SHA256SUMS`.

## Licence

As for the whole repository.
