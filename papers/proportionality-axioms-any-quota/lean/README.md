# Lean proof for AMR-2026-102

[AMR-2026-102](../paper.md) · The axioms for PJR+ and EJR+ work for every monotone quota

Lean checks Theorem 1, parts 1 and 2. For every monotone quota, PJR+ satisfies LQ, IL, R and M and contains every rule satisfying those axioms. EJR+ has the corresponding property with S added. Parts 3–6 of Theorem 1 and Theorems 2 and 3 are outside the file.

OpenAI Codex wrote [k6_19.lean](k6_19.lean). A separate OpenAI Codex session compiled the file and checked its statement against the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k6_19.lean
```

The file includes `#print axioms` for the target theorem. Its output was

```text
'quotaUpperCharacterizations' depends on axioms: [propext, Classical.choice, Quot.sound]
```
