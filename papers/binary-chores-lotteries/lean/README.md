# Lean proof for AMR-2026-195

[AMR-2026-195](../paper.md) · Fair lotteries for binary chores: exact envy-freeness and equitability in expectation, EFX and EQX in every outcome

Lean checks Theorem 2 for normalized binary chores. If there are at most n chores or the union of any two distinct agents’ disliked sets has size at most n − 1, there is a lottery with ex-ante EF and EQ and ex-post EFX and EQX. Lean also checks the sufficient condition 2K − r ≤ n − 1. Theorems 3 and 4 are outside the file.

OpenAI Codex wrote [k6_02.lean](k6_02.lean). A separate OpenAI Codex session compiled the file and checked its statement against the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k6_02.lean
```

The file includes `#print axioms` for the target theorem. Its output was

```text
'binaryChoreLottery' depends on axioms: [propext, Classical.choice, Quot.sound]
```
