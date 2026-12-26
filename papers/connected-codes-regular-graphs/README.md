# AMR-2026-075: status and reproduction

*Codes in regular graphs can be moved to connected graphs* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

Let d ≥ 3. A code here is an identifying code, a locating-dominating set, or a redundant, error-detecting or error-correcting variant of one of them. If a d-regular graph with a code S has at least two components, one can exchange edges such that it stays d-regular and becomes connected, and S is still a code of the same kind. So for every positive n the minimum size of a code over all d-regular graphs with n vertices is attained by a connected graph. For d = 2 this is false for identifying codes.

Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 and Corollary 2 | proof | Sections 2 to 7; tested by `test_small.py`, `test_cases.py`, `regression.py` | ANS-678 and ANS-682, by hand and with separate programs |
| d = 2: identifying codes for n = 11 and 13 | computation (exhaustive) | `two.py` | ANS-678, with a separate program |
| d = 2: no example for the other seven kinds with n ≤ 13 | computation (exhaustive) | `two.py` | ANS-682, with our program |
| For some pairs with d = 3 one exchange is not enough | computation (exhaustive for 25 pairs) | `test_cases.py` | ANS-678, with our program |

The report [ANS-678](../../reviews/ANS-678-codex-connected-codes.md), by OpenAI Codex, is about a working note in Japanese with the same results. It found the theorem and the corollary proved. It found an error in `join.py`, which is corrected here, and an example that shows it (`regression.py`). It also corrected a citation and pointed out an earlier exchange of the same type in AMR-2026-058. The report [ANS-682](../../reviews/ANS-682-codex-075-english.md) is about the English text. It found the proof correct and asked for two small corrections, a sentence in the proof of Lemma 2 and the notation in the case A3 of Section 7. They were made afterwards and were not reviewed again.

Nothing in this report has been checked in a proof assistant.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if every check prints the expected line. It takes about 30 seconds on an Apple M4 Max and needs only the standard library of Python 3 (we used 3.9.6). It writes only to a temporary file.

## Files

- `programs/codes.py`: the definitions of Section 1, and functions for components, bridges and exchanges of edges.
- `programs/join.py`: one step of the proof of Theorem 1, for given components.
- `programs/gen.py`: random regular graphs.
- `programs/test_small.py`, `test_cases.py`, `regression.py`, `two.py`: see Section 8 of the paper.
- `output/run_checks.out`: the output of `run_checks.sh` on 2026-12-25.
