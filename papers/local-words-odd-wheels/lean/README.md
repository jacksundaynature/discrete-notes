# Lean proof for AMR-2026-124

[AMR-2026-124](../paper.md) · Graphs of k-local words are not finitely defined: the odd wheels

Lean checks the minimal-obstruction theorem. For every k ≥ 2 and odd s ≥ 5, the wheel with rim length s has no k-local word representation, and every proper induced subgraph has one. The paper deduces the failure of finite definability from this infinite family.

OpenAI Codex wrote [k3_14.lean](k3_14.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k3_14.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'oddWheelMinimal' depends on axioms: [propext, Classical.choice, Quot.sound]
```
