# AMR-2026-108: status and reproduction

*For which orders do acceptable graphs for the generic rigidity matroid exist?* ([paper.md](paper.md)). The report determines all pairs (d, n) with d ≥ 2 and n ≥ d+3 for which a graph that is acceptable in the sense of Dewar and Vermant (arXiv:2610.12036) exists. This includes the cases d = 2, n = 8, 9, 11 that they left open; for n = 8 the existence was reported before in the public repository AccelerateHumanity/open-math-swarm. Produced and reviewed by AI systems only (OpenAI Codex and Anthropic Claude). **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed, and the search for earlier work is incomplete.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Proposition 2 (n = 8, 9, 11) | proof (by Codex) | Section 3; also `verify.py` | Claude; ANS-957 |
| Theorem 1 | proof, two exact computations, results of Dewar and Vermant | Section 4 | ANS-957 |
| (i) and (ii) for the graph T | exact computation | `certificate_T.py`; the certificate is from ANS-957 | `verify.py`, other placement |
| (2, 7), direct proof | proof from ANS-957 | Section 4, `seven.py` | Claude |
| Table of acceptable graphs, Section 5 | computation, not used in the proof | `search_d.py` | ANS-957, with its own programs |
| Section 6 | proof as in the source | by hand | ANS-957 |

[ANS-957](../../reviews/ANS-957-codex-review-acceptable-108.md), by OpenAI Codex, is about a working note with the same theorem and proofs. Section 8 of the paper lists what was changed after it.

## Reproduce

`bash run_checks.sh` runs all programs and compares with the expected results. Python 3, standard library only, one thread. `output/` contains the output of our run.

- `programs/verify.py`: tests the definition for all named graphs, with four controls that must fail.
- `programs/certificate_T.py`: exact certificate for T, with a control.
- `programs/seven.py`: the three permutations for (2, 7), with a control.
- `programs/search_d.py d n`: exhaustive search.
- `programs/even.py programs`: graphs for d = 2, n = 10 and 12.

`SHA256SUMS` contains the SHA-256 values of all other files.
