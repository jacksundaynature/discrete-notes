# Lean proof for AMR-2026-121

[AMR-2026-121](../paper.md) · Decomposition before assembly for the operations named in Conjecture D of Rabel and Runge

Lean checks Theorem 1. It puts decomposition before gluing for operations S, C and G, including the variant with structural component extraction followed by H, S and C operations. The file represents each model by its vertex set and hidden set, with a fixed parent relation. The counterexample in Theorem 2 and the result of Theorem 3 are outside the file.

OpenAI Codex wrote [k1_07.lean](k1_07.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k1_07.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'decomposeFirst' depends on axioms: [propext, Classical.choice, Quot.sound]
```
