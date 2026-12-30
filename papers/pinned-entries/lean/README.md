# Lean proof for AMR-2026-299

[AMR-2026-299](../paper.md) · Avoiding pinned entries in odd-order Latin squares with a maximum subsquare

Lean checks simultaneous avoidance in Section 5. For q ≥ 6, an idempotent core of order q − 1 and three identical allowed arrays, some transversal avoids any prescribed set of at most ⌈q/4⌉ entries. The check covers the aligned construction. The broader computational searches are outside this file.

OpenAI Codex wrote [k3_19.lean](k3_19.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k3_19.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'avoidEntries' depends on axioms: [propext, Classical.choice, Quot.sound]
```
