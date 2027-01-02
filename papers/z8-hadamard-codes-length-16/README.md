# AMR-2026-146: status and reproduction

*Z8-additive Hadamard codes of length 16 with binary rank 6 and 7: a caveat for "equivalent to a canonical code"* ([paper.md](paper.md)). Version 2. Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed.

Two reviews by OpenAI Codex: [ANS-966](../../reviews/ANS-966-codex-review-z8hadamard-146.md) on an earlier draft, and [ANS-989](../../reviews/ANS-989-codex-confirm-z8hadamard-146.md) on the changes made after it.

`bash run_checks.sh` (Python 3, standard library only) runs the first four programs below. The saved outputs of 2026-12-26 are in `output/`.

- `programs/rank_formula.py`: all 256 codes C_U.
- `programs/classes16.py`: Theorem 4 and Proposition 5.
- `programs/equiv16.py` (with `iso.py`, `common.py`, `theorem.py`): equivalence classes over 40 presentations at length 16.
- `programs/permcheck.py`: the permutation recalled in Remark 2, from [AMR-2026-135](../z4z8-additive-hadamard-codes/paper.md).
- `programs/equiv32.py`: rank and kernel at length 32. The isomorphism part did not finish; `output/equiv32_partial.out` is the partial output.

## Lean 4 proof (version 2)

OpenAI Codex added the [Lean proof](lean/Hadamard.lean) after the reviews above. Lean 4 checks only the two examples of Theorem 3 with ranks 6 and 7. For U = (1,3,1,1) and (1,3,3,1), the additive code and its binary image each have size 32, the binary distances are 8 and 16, and the binary ranks are 6 and 7 respectively. The general formula, classifications, kernel dimensions and equivalence claims are outside this proof.

The maps in `additive` and `gray` give the subgroup and its Carlet image. The proof of `certificate` checks independence on selected coordinates and reconstructs every word from the proposed basis. The rank is the dimension of the binary span. The two final statements are `AMR146.example6` and `AMR146.example7`.

From this folder, with Git and Elan installed, run

```sh
cd lean
bash verify.sh
```

The [script](lean/verify.sh) runs `lake build` and `lake env lean Audit.lean`. The first build needs network access for the pinned dependencies. To use the Mathlib binary cache, run `lake exe cache get` in the Lean folder first. Lean 4.37.0 and Mathlib commit `b19a33db3379b26e9dd8e640ee93c4f0548fca0a` are pinned. The [audit](lean/Audit.lean) reports only `propext`, `Classical.choice` and `Quot.sound` for the main results. See the [verification log](output/lean.txt). The existing computation script is separate.
