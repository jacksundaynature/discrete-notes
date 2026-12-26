# AMR-2026-146: status and reproduction

*Z8-additive Hadamard codes of length 16 with binary rank 6 and 7: a caveat for "equivalent to a canonical code"* ([paper.md](paper.md)). Version 1. Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed.

Two reviews by OpenAI Codex: [ANS-966](../../reviews/ANS-966-codex-review-z8hadamard-146.md) on an earlier draft, and [ANS-989](../../reviews/ANS-989-codex-confirm-z8hadamard-146.md) on the changes made after it.

`bash run_checks.sh` (Python 3, standard library only) runs the first four programs below. The saved outputs of 2026-12-26 are in `output/`.

- `programs/rank_formula.py`: all 256 codes C_U.
- `programs/classes16.py`: Theorem 4 and Proposition 5.
- `programs/equiv16.py` (with `iso.py`, `common.py`, `theorem.py`): equivalence classes over 40 presentations at length 16.
- `programs/permcheck.py`: the permutation recalled in Remark 2, from [AMR-2026-135](../z4z8-additive-hadamard-codes/paper.md).
- `programs/equiv32.py`: rank and kernel at length 32. The isomorphism part did not finish; `output/equiv32_partial.out` is the partial output.
