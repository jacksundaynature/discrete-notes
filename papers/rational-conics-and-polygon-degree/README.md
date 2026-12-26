# AMR-2026-145: status and reproduction

*Arithmetic visibility in polygons: a degree bound in the number of reflex vertices, and a remark on rational conics* ([paper.md](paper.md)). Produced by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

It answers two questions of Barrett, *Arithmetic visibility in polygons: curved sight in the art gallery* (arXiv:2610.19506v1), Section 10.2: whether the guard of Proposition 5.2 sees every quadratic target of the upper arm of the L-shaped gallery on a rational conic (no), and whether the number of reflex vertices bounds a sufficient degree (yes, 4r+2). Novelty is not claimed; Section 6 of the paper says what was searched.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 2 (main result) | proof by Codex (ANS-867), with Lemma 3 rewritten | Section 3.2 | Claude, line by line; ANS-946: correct, with repairs to Lemma 3 and to the trimming, which are made in this text; ANS-969: the changed arguments are correct |
| Theorem 1 | proof; a direct application of an argument of the source | Section 3.1 | Claude; ANS-946: correct; exact program `programs/conic_obstruction.py` |
| construction of Theorem 2 on examples | floating-point computation; not used in the proof | `programs/tube_trace.py`, `output/tube_trace.out` | ANS-946 traced it independently |

## Reproduce

Python 3.9 or later, standard library only. Run from this folder.

```
python3 -I programs/conic_obstruction.py | cmp - output/conic_obstruction.out
python3 -I programs/tube_trace.py | cmp - output/tube_trace.out
```

The first takes a few seconds, the second about 15 seconds (floating point; the output may differ in the last digits on another machine).

## Files

- `programs/conic_obstruction.py`: the exact check of Section 4.1.
- `programs/tube_trace.py`: the floating-point check of Section 4.2.
- `output/`: their saved outputs.
- [ANS-867](../../reviews/ANS-867-codex-visibility-extract.md): the part of the answer of Codex that contains the two statements and their proofs.
- [ANS-946](../../reviews/ANS-946-codex-review-visibility-145.md): the first review.
- [ANS-969](../../reviews/ANS-969-codex-confirm-visibility-145.md): the second review, of the changed lines.
