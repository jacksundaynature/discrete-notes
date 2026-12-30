# Fair lotteries for binary chores

`paper.md` treats a question of Hosseini, Pathak, Xia and Zhang, arXiv:2608.26410v3, Section 4.3. AMR-2026-195, version 2. AI-written (Anthropic Claude), not peer reviewed, no human has checked it, novelty not claimed. One review by OpenAI Codex, not blind: [ANS-1044](../../reviews/ANS-1044-codex-review-binchores-195.md); it found the claims correct and reproduced the computed result independently. The small changes made after it were not reviewed again. The general question is not answered.

**Lean proof (version 2, 2026-12-30).** Lean checks Theorem 2 for normalized binary chores. If there are at most n chores or the union of any two distinct agents’ disliked sets has size at most n − 1, there is a lottery with ex-ante EF and EQ and ex-post EFX and EQX. Lean also checks the sufficient condition 2K − r ≤ n − 1. Theorems 3 and 4 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).

| Claim | Evidence | Lean |
|---|---|---|
| Theorem 2 (few chores, or small unions) | proof in the paper; `programs/explicit.py` | [yes](lean/README.md) |
| Theorem 3 (many chores: one allocation is enough) | proof in the paper; `programs/greedy.py` | no |
| Theorem 4, two agents | proof in the paper | no |
| Theorem 4, three to five agents | computation: lists (`programs/cover.cpp`, made again by `programs/second.cpp`), extension search (`programs/extend.py`) and 3991 lotteries (`certificates/`), verified in exact arithmetic by `programs/verify.py` | no |
| Proposition 5 (sufficient linear system for K < n) | proof in the paper | no |
| The system is always solvable | not proved; 13900 random instances in floating point, `programs/one_rich.py` | no |

Run `sh run_all.sh` (about 20 minutes; C++17 compiler, Python 3 with numpy and scipy). `verify.py` alone checks the certificates.

A line of `certificates/` reads `n r k | cost sets | probability:holders ...`. A cost set is a bit mask of the agents who dislike the chore. The holders are digits, one for each chore in the same order. The last chore costs nobody anything.
