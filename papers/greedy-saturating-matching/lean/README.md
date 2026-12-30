# Lean proof for AMR-2026-292

[AMR-2026-292](../paper.md) · Sub-additivity of the greedy saturating matching number under free combination

Lean checks Theorem 1. Under the local support condition on B involving samples of size exactly e, the greedy saturating matching number of the free combination of A and B is at most g(A) + e for every A. The other theorems and the finite comparisons are outside the file.

OpenAI Codex wrote [k5_11.lean](k5_11.lean). A separate OpenAI Codex session compiled the file and checked its statement against the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k5_11.lean
```

The file includes `#print axioms` for the target theorem. Its output was

```text
'greedyFreeCombination' depends on axioms: [propext, Classical.choice, Quot.sound]
```
