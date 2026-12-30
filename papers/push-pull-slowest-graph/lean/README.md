# Lean proof for AMR-2026-049

[AMR-2026-049](../paper.md) · The slowest graph for asynchronous push&pull rumour spreading: trees, maximum degree four, and a linear bound for all graphs

Lean checks the admissible-order bound and equality case of Theorem 1.1. On a tree with n ≥ 3 vertices the sum of reciprocal transmission rates is at most n − 5/3. Equality forces a path listed from one end. The paper obtains the expected-time bound by averaging these sums in (1.1). The probabilistic reduction and Theorems 1.2–1.4 are outside this file.

OpenAI Codex wrote [b13.lean](b13.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/b13.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'orderedTreeWaiting' depends on axioms: [propext, Classical.choice, Quot.sound]
```
