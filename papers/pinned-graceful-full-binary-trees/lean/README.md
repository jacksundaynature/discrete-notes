# Lean proof for AMR-2026-229

[AMR-2026-229](../paper.md) · Pinned graceful labelings beyond full binary combs

Lean checks Theorem 1 for all four tree families and every integer t ≥ 1. It proves bijectivity of the labels, the prescribed alternating labels along the path and the full set of edge differences. The finite search through order 31 is outside the file.

OpenAI Codex wrote [k4_19.lean](k4_19.lean). A separate OpenAI Codex session compiled the file and checked its statement against the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k4_19.lean
```

The file includes `#print axioms` for the target theorem. Its output was

```text
'pinnedFamilies' depends on axioms: [propext, Classical.choice, Quot.sound]
```
