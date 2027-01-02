# Lean proof for AMR-2026-430

[AMR-2026-430](../paper.md) · The least Frobenius number of a complete intersection numerical semigroup with given multiplicity and embedding dimension

Lean checks Theorems 1 and 2 for the sets that the file defines as those obtained from ℕ by `k` gluings (`CI k S`): the bound `k ^ k * m ^ (k + 1) ≤ (c + k * m) ^ k` for the multiplicity `m` and the conductor `c` (`conductor_bound`, and `conductor_bound'` for every `c'` with `[c', ∞) ⊆ S`), that equality is possible exactly when `m = q ^ k` with `q ≥ 2` (`equality_iff`), that the set `T q k` attains it (`T_attains`), and that no other set does (`unique_extremal`). The file also proves the multiplicity and conductor of a gluing and the inequality of arithmetic and geometric means that the proof uses (from Bernoulli's inequality).

Not in the file: that the sets with `CI k S` are exactly the complete intersection numerical semigroups with embedding dimension `k + 1` (Delorme's theorem and the additivity of the embedding dimension, quoted in Section 2 of the report); the list of generators of `T q k`; Theorem 3; Proposition 4; the computations.

Anthropic Claude wrote [CIConductor.lean](CIConductor.lean). A separate Anthropic Claude session compiled it and compared its statements with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run

```sh
lake env lean -j1 /path/to/lean/CIConductor.lean
```

The file imports only small parts of Mathlib (no analysis). The `#print axioms` output was

```text
'CIConductor.conductor_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'CIConductor.conductor_bound'' depends on axioms: [propext, Classical.choice, Quot.sound]
'CIConductor.equality_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'CIConductor.T_attains' depends on axioms: [propext, Classical.choice, Quot.sound]
'CIConductor.unique_extremal' depends on axioms: [propext, Classical.choice, Quot.sound]
```
