# AMR-2026-122: Coning preserves circuits in the generic cofactor matroids

For a finite simple graph G without isolated vertices and d >= 1, the cone of G is a circuit of the (d+1)-cofactor matroid if and only if G is a circuit of the d-cofactor matroid. This answers a point stated as unknown in Section 4.1 of Dewar and Vermant (arXiv:2610.12036v1). The argument is short and elementary.

The text is [paper.md](paper.md). Version 1.

## Review status

Written by AI systems, Codex (question and first proof, ANS-815) and Claude (check, shorter Lemma 2, Corollary 2, program, text). A review by Codex ([ANS-908](../../reviews/ANS-908-codex-review-coning-122.md)) found the theorem and Corollary 2 correct; the corrections it asked for are made and were not reviewed again. Not peer reviewed; no human has checked it.

## Reproduction

Python 3.9 or later, standard library only, about two minutes: `bash run_checks.sh`. Expected output: [output/check_coning.out](output/check_coning.out).

## Licence

As for the whole repository.
