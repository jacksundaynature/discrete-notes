# Lean proof: every temporal election has an outcome that provides Core

`TemporalCore.lean` is a Lean 4 proof that every temporal election has an outcome that provides Core, and one that provides wCore (Theorem 1 and Corollary 2 of [the report](../paper.md)). The notions are those of B. Phillips, E. Elkind, N. Teh and T. Wąs, *Strengthening Proportionality in Temporal Voting*, arXiv:2505.22513v1 ("the source"), Section 6.

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

**Review status.** Written and compiled by one instance of Anthropic Claude. Another instance of Claude also compiled the file as it was before `stable_of_PAV_max` was added (SHA-256 `b8b95d9a…`), with no errors, no warnings and the three axioms above. OpenAI Codex compared the statements of `Stable.core`, `exists_PAV_max_core`, `exists_core` and `exists_wCore` with the definitions of the source and with the report, and read the proof ([ANS-801](../../../reviews/ANS-801-codex-tcore-lean.md)). The verdict is "adequate", with the qualification that S is non-empty here (see below). That review refers to an earlier version of this README and of the report, and to the Lean file before `stable_of_PAV_max` was added; nothing else in the file was changed. The reviewer did not run Lean and did not check the axioms. No human has checked anything here. Novelty is not claimed.

## Definitions

| Source | Lean |
|---|---|
| voters N, rounds [ℓ], candidates C | finite types `N` and `ρ`; a type `C`, finite and non-empty in the existence theorems |
| a_{i,r} ⊆ C | `a i r : Finset C`, possibly empty |
| outcome o ∈ C^ℓ | `o : ρ → C` |
| sat_i(o'_R) for o'_R ∈ C^R | `sat a R o' i`, where `o'` is a function on the rounds in `R` only |
| sat_i(o) | `util a o i` |
| Core | `Core a o`: for each non-empty `S` and each `T` there is `R ⊆ T` with `R.card = T.card * S.card / n` such that for each `o'` on `R` some `i ∈ S` has `sat a R o' i ≤ util a o i` |
| wCore | `WCore a o`: the same with T the set of all rounds |

- The division is the one of natural numbers, so it is rounded down. The order of the quantifiers is that of the source: for each S, for each T, there is R, for each o'_R, there is i.
- The source writes "for each S ⊆ N". The empty S has no member i, so with it no outcome would provide Core or wCore. As in the report, S is non-empty here.
- `N` and `ρ` are arbitrary finite types; the elections of the source are the case `N = Fin n`, `ρ = Fin ℓ`.

`PAV a o` is the PAV score, a rational number, and `least a o` is the least satisfaction of a voter. `Stable a o` is "stable" of Section 1 of the report: for every round and every candidate, the change does not increase PAV (P1), and if it keeps PAV, it does not lower the least satisfaction (P2). These are the two hypotheses of Proposition 5.4 of N. Teh, arXiv:2609.35826.

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Theorem 1, first sentence | `Stable.core` | `Stable a o → Core a o` |
| Theorem 1, second sentence | `stable_of_PAV_max` | if `o` maximises PAV, and `least a o ≤ least a o'` for each maximiser `o'` of PAV, then `Stable a o` |
| (such an outcome exists) | `exists_stable` | `∃ o, (∀ o', PAV a o' ≤ PAV a o) ∧ Stable a o` |
| Theorem 1, third sentence | `exists_core`, `exists_PAV_max_core` | `∃ o, Core a o`, and `∃ o, (∀ o', PAV a o' ≤ PAV a o) ∧ Core a o` |
| Corollary 2 | `exists_wCore` | `∃ o, WCore a o` |

**Not formalized:** the remarks in Section 2, among them the one on the function G; Proposition 3; the algorithm of Section 4 and the bound on its steps (Proposition 4); Section 5 (Proposition 5); Section 6 (voters with weights, other utilities, Proposition 6); and sCore.

## The proof

The proof is that of Section 2 of the report.

- `score_update` gives the change of the PAV score when one round is changed. `step_le` and `step_eq` are Step 1, with the case of equality.
- `card_containing` and `sum_subsets` replace the average in Step 2 over the k-subsets R of T by a double count: each round of T lies in C(t − 1, k − 1) of the C(t, k) subsets.
- `Stable.core` contains the inequalities (1), (3) and (4) with the case of equality, that is, what is needed of (E1) and (E2), and Step 3: a voter with the least satisfaction approves the chosen candidate in some round r of T, and for a set R that contains r, the change in round r keeps PAV and lowers the satisfaction of this voter by 1.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports some modules of Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean TemporalCore.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for five theorems. On an Apple M4 Max this took about 6 seconds and 3.1 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
