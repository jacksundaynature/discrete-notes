# Lean proof for AMR-2026-094

[AMR-2026-094](../paper.md) · Fault-tolerant identifying codes in regular graphs: a lower bound for the range of the formula, and exact values for small degrees

Lean checks both parts of Theorem 1, including the slack inequalities for error-correcting and error-detecting identifying codes in regular graphs, the small-code bounds and the extra odd-size bound. The degree lists in Corollary 2 and the computer-assisted exact values in Theorem 3 are outside the file.

OpenAI Codex wrote [k0_13.lean](k0_13.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k0_13.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'identifyingSlack' depends on axioms: [propext, choice, Quot.sound]
```
