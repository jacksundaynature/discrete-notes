# AMR-2026-158: status and reproduction

*Doubly prime stable-marriage instances: the least number of reachable states and the spectrum of proposal totals* ([paper.md](paper.md)). Produced by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

It answers Problems A and C of Ishida, arXiv:2610.05617v1, Section 7. Novelty is not claimed; Section 7 of the paper says what was searched.

| Claim | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 (Problem A) | proof by Codex (ANS-935) | Sections 3, 4 | Claude, line by line; program; ANS-979: correct |
| Theorem 2 (Problem C) | proof by Codex (ANS-935) | Sections 3, 5 | Claude, line by line; program; ANS-979: correct |
| Proposition 4 | proof by Claude | Section 4 | program for n up to 8; ANS-979: correct |

## Reproduce

Python 3.9 or later, standard library only; about one minute.

```
python3 -I programs/check_states.py | cmp - output/check_states.out
```

## Files

- `programs/check_states.py`, `output/check_states.out`: Section 6.
- [ANS-935](../../reviews/ANS-935-codex-stablematch-extract-158.md): the part of the answer of Codex with the two proofs.
- [ANS-979](../../reviews/ANS-979-codex-review-stablematching-158-159.md): the review (of this report and of AMR-2026-159).
