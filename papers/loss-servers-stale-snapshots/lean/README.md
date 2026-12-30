# Lean proof for AMR-2026-091

[AMR-2026-091](../paper.md) · Routing to two loss servers by a stale snapshot: when it hurts and the best bias

Lean checks Theorem 2. It proves the optimal bias among all snapshot rules, including asymmetric rules. It also proves the threshold for always choosing the server shown idle in a mixed snapshot and the minimum loss formula in the stated range. Theorem 1 and Corollary 3 are outside the file.

OpenAI Codex wrote [k7_14.lean](k7_14.lean). A separate OpenAI Codex session compiled the file and checked its statement against the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k7_14.lean
```

The file includes `#print axioms` for the target theorem. Its output was

```text
'snapshotOpt' depends on axioms: [propext, Classical.choice, Quot.sound]
```
