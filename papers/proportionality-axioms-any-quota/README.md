# AMR-2026-102: status and reproduction

*The axioms for PJR+ and EJR+ work for every monotone quota* ([paper.md](paper.md)). Produced by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

**Lean proof (version 3, 2026-12-30).** Lean checks Theorem 1, parts 1 and 2. For every monotone quota, PJR+ satisfies LQ, IL, R and M and contains every rule satisfying those axioms. EJR+ has the corresponding property with S added. Parts 3–6 of Theorem 1 and Theorems 2 and 3 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).

Dong and Peters (arXiv:2605.04612) characterized the proportionality notions PJR+ and EJR+ by axioms, for the Hare quota, and expected the same for the Droop quota. This is true, and it holds for every nondecreasing function d with d(0) = 0 and d(n) ≤ k that says how many seats a group of s voters deserves. The proof is theirs, rewritten. In addition, the report determines for every such d which axioms can be left out.

Novelty is not claimed. We did not see the conference version of the source paper.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | proof and [Lean proof](lean/README.md) (parts 1 and 2) | Section 3; tested by `fixpoint.py` | ANS-871 (and ANS-766 for the Droop quota) |
| Theorem 2 | proof | Section 4; tested by `necessity.py`, part 1 | ANS-871 |
| Theorem 3, axioms are needed | proof | Section 5; tested by `necessity.py`, part 2 | ANS-871 |
| Theorem 3, axioms are not needed | proof | Section 5; not tested by our programs | ANS-871, with a separate program for M and Coh |
| Corollary | proof | Section 2; conditions evaluated by `necessity.py` | ANS-871 |
| Section 7 | proof | first remark tested by `necessity.py` | ANS-871 |

[ANS-766](../../reviews/ANS-766-codex-droop-characterizations.md), by OpenAI Codex, is the source of the result for the Droop quota. It is not a review of this report. The review is [ANS-871](../../reviews/ANS-871-codex-review.md), of version 1, also by OpenAI Codex. It found the mathematics correct. The changes made in version 2 are listed at the end of `paper.md` and were not reviewed again.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if every check prints the expected line. It takes about 50 seconds on an Apple M4 Max and needs only the standard library of Python 3. It writes only to a temporary folder.

## Files

- `programs/fixpoint.py`: check A of Section 6.
- `programs/necessity.py`: checks B and C of Section 6.
- `output/run_checks.out`: the output of `run_checks.sh` on 2026-12-26.
