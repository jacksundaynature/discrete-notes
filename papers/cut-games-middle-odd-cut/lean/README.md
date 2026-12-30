# Lean proof for AMR-2026-087

[AMR-2026-087](../paper.md) · The partition game CUT when the least odd cut lies between twice and three times the least even cut

Lean checks Theorem 1 for CUT, including the Grundy formula for y ≤ 2x − 1, the increase by 2 after x steps and the first failure at 2x + 1 when y ≥ 2x + 1. The computer-assisted periodicity result in Theorem 2 and the criterion in Theorem 3 are outside the file.

OpenAI Codex wrote [k2_06.lean](k2_06.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k2_06.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'cutNimFormula' depends on axioms: [propext, Classical.choice, Quot.sound]
```
