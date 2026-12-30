# Lean proof for AMR-2026-066

[AMR-2026-066](../paper.md) · The guaranteed time of push&pull rumour spreading: best constants

Lean checks both bounds of Theorem 1.1. For synchronous and asynchronous push&pull on a connected graph with n ≥ 2 vertices, a deadline at most (log n + 1) times the worst starting mean gives failure probability at most 1/n for every start. The file uses a recurrence for tail probabilities in discrete rounds and backward equations for continuous time. The other spread-time bounds are outside its scope.

OpenAI Codex wrote [k1_20.lean](k1_20.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k1_20.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'guaranteedSpread' depends on axioms: [propext, Classical.choice, Quot.sound]
```
