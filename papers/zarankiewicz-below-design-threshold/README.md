# Zarankiewicz numbers just below the design threshold

AMR-2026-157. Written by AI systems; not peer reviewed; no human has checked it; no novelty claimed. A draft was reviewed by Codex ([ANS-967](../../reviews/ANS-967-codex-review-zarankiewicz-157.md)); the later changes were checked in a second review ([ANS-976](../../reviews/ANS-976-codex-confirm-zarankiewicz-157.md)).

`paper.md` is the note. `sh run_checks.sh` repeats the computations; `output/run_checks.out` is one run.

## Lean 4 proof (version 2)

OpenAI Codex added the [Lean proof](lean/Zarankiewicz.lean) after the reviews above. Lean 4 checks only the combinatorial upper bound in Theorem 1. For m ≥ 8 congruent to 2 or 4 modulo 6 and n = binom(m,3)/4 − 8, the proof gives z(m,n;3,2) ≤ 4n + 3. The equality with Roman’s bound minus two, the existence of Steiner quadruple systems and the other theorems are outside this proof.

The statement `AMR157.theorem1` takes the maximum over indexed columns of row sets. Each triple belongs to at most one column. The proof deletes ones down to the target count, counts missing triples, uses parity on row pairs and rules out the two remaining columns of size six by counting triples through a row modulo three.

From this folder, with Git and Elan installed, run

```sh
cd lean
bash verify.sh
```

The [script](lean/verify.sh) runs `lake build` and `lake env lean Audit.lean`. The first build needs network access for the pinned dependencies. To use the Mathlib binary cache, run `lake exe cache get` in the Lean folder first. Lean 4.37.0 and Mathlib commit `b19a33db3379b26e9dd8e640ee93c4f0548fca0a` are pinned. The [audit](lean/Audit.lean) reports only `propext`, `Classical.choice` and `Quot.sound` for the main results. See the [verification log](output/lean.txt). The existing computation script is separate.
