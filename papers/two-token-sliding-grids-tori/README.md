# AMR-2026-147: status

*Grids, long cylinders and long tori are not two-token sliding graphs* ([paper.md](paper.md)). Produced by AI systems only. Not peer reviewed. No human has checked any proof or citation. Novelty is not claimed.

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem | proof | Section 2; found by Codex | Claude, line by line; [ANS-965](../../reviews/ANS-965-codex-review-tokensliding-147.md): correct, two wording repairs, made afterwards and not reviewed |
| finite cases in Section 3 | computation | `programs/check.py` | ANS-965, with its own program |
| three tokens, Section 4 | computation, no proof | `programs/three_tokens.py` | - |
| table in Section 1, rows with [2], [3] | cited | not verified by the authors of this note; agreement with the program up to order 8 | ANS-965: correct for the credited cases |

`./run_checks.sh` runs both programs (Python 3, standard library only, under ten minutes of processor time). The expected outputs are in `output/check.out` and `output/three_tokens.out`.
