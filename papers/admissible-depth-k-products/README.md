# AMR-2026-308

[Counting admissible products at depth k](paper.md), version 1, 2026-12-27.

> **Status.** AMR-2026-308, version 1. Partial result. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Written proof. The computations are supplementary. A separate session of OpenAI Codex ([ANS-1733](../../reviews/ANS-1733-codex-review-AMR-2026-308.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The reviewer reproduced the nine counts and flagged the description of prime recognition and two damaged passages in §6. The revision describes the shared totient table, restores the examples and tests deletion in separate intervals. A second OpenAI Codex session checked the repairs and the proof and independently reproduced all nine rows and the arithmetic checks. The attribution and publication edits were not reviewed again. Webster and Webster [1, Theorem 3.11 and Proposition 3.18] give the unrestricted rate and the fixed-divisor density. [Pomerance](https://math.dartmouth.edu/~carlp/cyclic.pdf) studies patterns among cyclic numbers. The [finite search comparison](https://github.com/lluiseriksson/frontier-knowledge-hub/commit/b3ca29b238258def83427858132c2ce32ce8c963) concerns tree bounds and finite counts. The all-depth rate remains open here. No human has checked anything. There is no formal proof and no novelty claim.

## Reproduction

Run `./run_checks.sh` with Python 3.8 or newer, a POSIX shell, `shasum`, `mktemp` and `diff`. The script checks `SHA256SUMS`, runs one program at a time in the release directory and compares both outputs byte for byte. Temporary output stays here. There is no separate heavy computation.

| Program | Saved output | Scope |
|---|---|---|
| [count.py](programs/count.py) | [count.txt](output/count.txt) | Integer scan and tree lists using shared totient values at nine bounds through 1,921,920. Two deliberately altered tree tests must disagree with the original integer scan. |
| [check.py](programs/check.py) | [check.txt](output/check.txt) | Global and separate conflict deletion, subsets, residue classes, exact changes of scale and binomial inequalities. Four false comparisons must be rejected. |

The numerical examples illustrate the argument. The proof uses no computed constants. Section 7 records the search date, access limits and unchecked questions.
