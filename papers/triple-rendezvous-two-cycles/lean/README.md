# Lean proof for AMR-2026-264

[AMR-2026-264](../paper.md) · Triple rendezvous in binary automata with two permutation cycles or a letter of minimum rank

Lean checks all three cases of Theorem 1. For the synchronizing binary automata with two cycles and separate injectivity specified there, it proves a triple rendezvous within ⌊4n/3⌋ steps under each stated hypothesis, including the bound 2m + 1 for equal cycles. The extremal corollary and Theorems 2 and 3 are outside the file.

OpenAI Codex wrote [k7_27.lean](k7_27.lean). A separate OpenAI Codex session compiled the file and checked its statement against the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k7_27.lean
```

The file includes `#print axioms` for the target theorem. Its output was

```text
'twoCycleTriple' depends on axioms: [propext, Classical.choice, Quot.sound]
```
