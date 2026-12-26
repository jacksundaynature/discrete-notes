# AMR-2026-159: status and reproduction

*Swapping in roommate matching with binary symmetric preferences is not strategy-proof under any selection rule* ([paper.md](paper.md)). Produced by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

It proves Conjecture 1 of Leng and Roy, arXiv:2508.14194v1. Novelty is not claimed; Section 5 of the paper says what was searched.

| Claim | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem, six agents | proof by Codex (ANS-935) | Section 3 | Claude by hand; program; ANS-979: correct |
| Theorem, more agents | proof by Claude | Section 3 | program for 8 and 10 agents; ANS-979: correct |

## Reproduce

Python 3.9 or later, standard library only; a few seconds.

```
python3 -I programs/check_swaps.py | cmp - output/check_swaps.out
```

## Lean

`lean/` has a Lean proof for the six-agent instance; see [lean/README.md](lean/README.md). It was built again independently (axiom `propext` only), and another AI reviewed the faithfulness of its statement ([ANS-985](../../reviews/ANS-985-codex-lean-fidelity-159.md)): adequate.

## Files

- `programs/check_swaps.py`, `output/check_swaps.out`: Section 4.
- [ANS-935](../../reviews/ANS-935-codex-stablematch-extract-159.md): the part of the answer of Codex with the example and proof.
- [ANS-979](../../reviews/ANS-979-codex-review-stablematching-158-159.md): the review (of this report and of AMR-2026-158).
- [ANS-985](../../reviews/ANS-985-codex-lean-fidelity-159.md): the review of the Lean statement.
