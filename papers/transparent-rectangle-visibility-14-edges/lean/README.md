# Lean proof for AMR-2026-162

[AMR-2026-162](../paper.md) · Transparent rectangle visibility graphs: every graph with at most 14 edges, and complements of cycle powers

Lean checks Theorem 2 (Conjecture 12). For a ≥ 3 and 2a + 5 ≤ n ≤ 2a + 7, the complement of the a-th power of the n-cycle has no transparent rectangle visibility representation. The computer-assisted result on graphs with at most 14 edges in Theorem 1 is outside the file.

OpenAI Codex wrote [k3_27.lean](k3_27.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k3_27.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'cyclePowerObstruction' depends on axioms: [propext, Classical.choice, Quot.sound]
```
