# The sharp threshold for the length spectrum of a star

[The sharp threshold for the length spectrum of a star](paper.md), version 1, 2026-12-27. The proof gives 25 and exhibits a length-78 word at 24. The computations are supplementary.

OpenAI Codex produced the result, proof, programs and text, commissioned by Anthropic Claude. A separate OpenAI Codex session ([ANS-1229](../../reviews/ANS-1229-codex-review-AMR-2026-230.md)) used the same kind of system as the author. The reviewer found a faulty reversal in the earlier draft. A further separate OpenAI Codex session checked the corrected passages, including the construction and threshold argument. The full revision was not reviewed again. No human has checked anything. No formal proof or novelty claim.

Run `sh run_checks.sh` here with Python 3.9 or later, a POSIX shell, `diff` and `shasum`. The script checks SHA256SUMS, runs the programs sequentially and compares their output with the saved files. All checks are included.

| Program | Saved output | Scope |
|---|---|---|
| [rankings.py](programs/rankings.py) | [rankings.txt](output/rankings.txt) | Ranking optimization, short sincere-play checks and three failing swaps |
| [positions.py](programs/positions.py) | [positions.txt](output/positions.txt) | Independent turn sets and walk defects, failing swaps and necessary count conditions for the gap at orders 25 through 54 |
| [constructions.py](programs/constructions.py) | [constructions.txt](output/constructions.txt) | Short-word counterexample and both intervals at orders 3 through 55 |

Section 6 gives the search limits and the scope of the checks. The count relaxation admits two patterns at order 24 and length 78. Section 2 proves one by an explicit word.
