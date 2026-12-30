# Lean proof for AMR-2026-123

[AMR-2026-123](../paper.md) · Ex-ante envy-freeness in expected bundle costs and ex-post EF1 can conflict for four chores

Lean checks the theorem in Section 2 for the three-agent, four-chore instance. Over lotteries supported on EF1 allocations, the minimum of the largest expected pairwise envy in bundle costs is exactly 1/3. The file proves the lower bound and gives an attaining lottery. This rules out ex-ante envy-freeness in expected bundle costs. The two-agent result in Section 5 is outside the file.

OpenAI Codex wrote [k6_03.lean](k6_03.lean). A separate OpenAI Codex session compiled the file and checked its statement against the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k6_03.lean
```

The file includes `#print axioms` for the target theorem. Its output was

```text
'fourChoreCostGap' depends on axioms: [propext, Classical.choice, Quot.sound]
```
