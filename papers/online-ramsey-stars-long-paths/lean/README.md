# Lean proof for AMR-2026-140

[AMR-2026-140](../paper.md) · Online Ramsey numbers of stars versus long paths: the lower bound (k+3)/4 is not sharp for k ≥ 5

Lean checks both finite lower bounds of Theorem 1 for k ≥ 4, against a path on n ≥ 2 vertices and against a cycle on n ≥ 3 vertices. The bounds apply to every winning horizon for Builder. The paper deduces the asymptotic bound by division by n. The upper bounds of Theorem 2 are outside the file.

OpenAI Codex wrote [k0_18.lean](k0_18.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k0_18.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'starRamseyLower' depends on axioms: [propext, choice, Quot.sound]
```
