# Lean formalization: seeing the robber on H(3,n)

File: `CopsHamming.lean` (single file, imports only Mathlib).
Toolchain: `leanprover/lean4:v4.33.1`, Mathlib commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53`.
Build: exit code 0, no warnings, about 50 s, peak memory about 5.9 GB.
`#print axioms` for the three statements printed at the end of the file: `propext`, `Classical.choice`, `Quot.sound`.

## Review status

Rebuilt independently: exit code 0, axioms `propext`, `Classical.choice`, `Quot.sound`. The fidelity of the
definitions and statements was reviewed by another AI ([ANS-983](../../../reviews/ANS-983-codex-lean-fidelity-152.md), a source
review: all six items adequate). No human has verified the statements.

## What is proved

- `seeNumber_eq`: for every `n ≥ 1`, `c'_2(H(3,n)) = n / 3 + 1` (natural division), which equals ⌈(n+1)/3⌉.
- `not_copsWin_of_le`: `k` cops are not enough if `3k ≤ n` (lower bound of Theorem 1).
- `copsWin_upper`: `n / 3 + 1` cops are enough.
- `copsWin_iff_scheduleWins`: adaptive strategies are no stronger than fixed schedules of cop positions.

**Nothing is assumed from the literature.** The upper bound is proved here as well. Its strategy is the one of
Jones and Kinnersley for H(2,n) (arXiv:2509.05196, Theorem 3.2), played in the first two coordinates with the
third coordinate of every cop fixed. The formal proof does not use their Theorem 3.2 or Proposition 4.1 as
hypotheses; it is a direct argument about the game on H(3,n).

The paper states Theorem 1 for `n ≥ 2`. The Lean statement also covers `n = 1` (one vertex, value 1, which
agrees with the formula). For `n = 0` there are no vertices and nothing is claimed.

## Definitions to check

- `V n = Fin 3 → Fin n`; `Step u v` is `hammingDist u v ≤ 1`; `Sees p q` is `hammingDist p q ≤ 2`.
- `IsStrategy σ`: `σ` maps the list of observations to the positions of the `k` cops. An observation is the
  robber's vertex if some cop sees him and `none` otherwise. One observation is made at placement and one
  after every move of either side.
- `Unseen P r`: for all `t`, `r t` is seen neither by `P t` (after the robber's move or placement) nor by
  `P (t+1)` (after the next move of the cops).
- `CopsWin n k`: some legal strategy sees every robber walk. `seeNumber n` is the infimum of such `k`
  (the set is non-empty by `copsWin_upper`).

## Not covered

Theorems 2 and 3 of the paper (general dimension) are not formalized. Lemma 1 is formalized only for three
coordinates and the reset rule used in Theorem 1.
