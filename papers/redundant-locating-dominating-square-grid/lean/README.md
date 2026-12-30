# Lean proof for AMR-2026-210

[AMR-2026-210](../paper.md) · Redundant locating-dominating sets in the square grid have minimum density 7/16

Lean checks inequality (2) of Theorem 1. Every axis-parallel rectangle of m by n sites in the square grid contains at least (7mn − 9(m + n + 1))/16 sites of any redundant locating-dominating set. The file covers the finite rectangle bound. The density limit, the construction attaining 7/16 and the torus results are outside its scope.

OpenAI Codex wrote [k2_21.lean](k2_21.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k2_21.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'gridRectangleBound' depends on axioms: [propext, Classical.choice, Quot.sound]
```
