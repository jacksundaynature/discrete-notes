# Connected anonymous and neutral rank-PJR+ selection with three seats left

[Connected anonymous and neutral rank-PJR+ selection with three seats left](paper.md), version 1, 2026-12-27.

**Status.** AMR-2026-242, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is written. The small elections and exchange controls are supplementary. A separate session of OpenAI Codex ([ANS-1327](../../reviews/ANS-1327-codex-review-AMR-2026-242.md)), the same kind of system as the author, reviewed an earlier draft. The reviewer found the sufficient conditions correct and reproduced the finite checks. A later literature check verified the nine-seat obstruction. The revised account of the unrestricted question was not reviewed again. No human has checked anything. There is no formal proof and no novelty claim. The unrestricted question has a negative answer. A counterexample by alvinhhh [2] uses nine seats, 54 voters and 2,958 candidates. The arbitrary four-seat case remains undecided here.

The proof gives an affirmative answer for up to three seats and for invariant funded prefixes with up to three seats left. The general question has a negative answer for nine seats ([written proof](https://github.com/alvinhhh/solved-conjectures/blob/main/results/neutral-committees/PROOF.md)). Section 6 refutes a proposed exchange step. The checks are supplementary.

Run `./run_checks.sh` from this directory with Python 3.9 or later, a POSIX shell, `shasum`, `mktemp` and `diff`. The script verifies SHA-256 hashes, runs the programs sequentially in a temporary directory under this folder and compares standard output to the saved files. There are no separate heavy computations.

- [runs.py](programs/runs.py) enumerates small ballot multisets, voter coalitions, committees and graph components. [Census output](output/runs.txt)
- [controls.py](programs/controls.py) counts supporters avoiding specified winners. It checks the exchange counterexample, a tight funding example, two threshold controls and a disconnected graph with a fixed component. [Control output](output/controls.txt)
- [SHA256SUMS](SHA256SUMS) covers the paper, this file, the runner, both programs and both saved outputs.

The scope of the literature and computational checks is in Sections 7 and 8.
