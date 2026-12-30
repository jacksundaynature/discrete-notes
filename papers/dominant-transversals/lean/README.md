# Lean proof for AMR-2026-295

[AMR-2026-295](../paper.md) · Restrictions on dominant transversals at orders 3 modulo 4

Lean checks Theorem 1 for orders at least five, including the equivalence of the integer, group, binary and subsquare criteria and the implication that every transversal meets the diagonal. The further counting and order-eleven results are outside this file.

OpenAI Codex wrote [b19.lean](b19.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/b19.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'diagonalObstruction' depends on axioms: [propext, Classical.choice, Quot.sound]
```
