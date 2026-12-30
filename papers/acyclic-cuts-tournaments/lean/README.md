# Lean proof for AMR-2026-153

[AMR-2026-153](../paper.md) · Finding an acyclic cut with two large sides in a tournament is NP-complete

Lean checks Theorem 2. For bipartite and multipartite tournaments, no finite list of forbidden induced subdigraphs characterizes acyclic dichromatic number at most two. The NP-completeness result in Theorem 1 is outside the file.

OpenAI Codex wrote [k2_01.lean](k2_01.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k2_01.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'acyclicColourObstructions' depends on axioms: [propext, Classical.choice, Quot.sound]
```
