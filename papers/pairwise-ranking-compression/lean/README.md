# Lean proof for AMR-2026-245

[AMR-2026-245](../paper.md) · Sharp additive loss for pairwise proportionality in ranking compression

Lean checks Theorem 1. For n voters and k output rankings, the smallest uniform additive loss is the lesser of the integer parts of k/2 and k(n − k)/n. The statement allows repeated rankings over any finite nonempty candidate set. The separate threshold criterion in Theorem 2 is outside the file.

OpenAI Codex wrote [b23.lean](b23.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/b23.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'rankingRelaxation' depends on axioms: [propext, Classical.choice, Quot.sound]
```
