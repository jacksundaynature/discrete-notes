# Lean proof of Theorem 1

`Caterpillars.lean` is a Lean 4 proof of Theorem 1 of the report (`../paper.md`). For k ≥ 2 and m ≥ 4 there are k caterpillars on (m − 3)^(2^(k−1)) leaves that agree on no set of m leaves, so M_k(m) > (m − 3)^(2^(k−1)). It has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

## What is proved

| Theorem | Statement |
|---|---|
| `Caterpillars.amr053_theorem1` | For k = K + 1 ≥ 2 and m ≥ 4 there are k caterpillars, given by injective position functions `π i` on a finite type with `(m-3)^(2^K)` elements, that agree on no set of m leaves. |

The report states Theorem 1 for m ≥ 5; the proof here also covers m = 4. The bound M_k(m) > N follows because a common induced subtree of the caterpillars would be one for these k trees. The subtraction m − 3 is a subtraction of natural numbers and is not truncated for m ≥ 4.

Theorem 2 (the upper bound) and Corollary 3 are not formalized.

## Definitions

| Report (Sections 1 and 2) | Lean |
|---|---|
| caterpillars with orders π_1, …, π_k of the same leaves | `π : Fin (K + 1) → α → ℕ`, each `π i` injective, `α` a finite type |
| quartet x_p x_q \| x_r x_s for p < q < r < s | `Q (π i) a b c d`: a and b are both before or both after c and d |
| the trees agree on a set Y | `Agree π Y`: every quartet of four distinct leaves of Y is the same in all caterpillars |

`Agree` uses quartets in place of the equality of the induced trees. This rests on the standard fact that a binary tree is determined by its quartets, so two induced trees on Y are equal exactly when they have the same quartets. A test by `decide` at the end of the file checks two small cases. Two caterpillars on four leaves with different quartets do not agree. Reversal and the exchanges in the two cherries do not change a caterpillar.

## The proof: a different route

The report proves Theorem 1 with Lemma 4 (agreement on m leaves gives m − 2 leaves on which any two orders are equal or reverse) and the extremal example of Lemma 5 (words of length 2^(k−1) over q = m − 3 letters). **The Lean proof does not use Lemmas 4 and 5.** It uses the companion report AMR-2026-055 (*Common induced subtrees of several caterpillars*), whose results are formalized in the same file:

- `lemma5`: the caterpillars agree on m ≥ 4 leaves exactly when the leaves form an m-configuration (Lemma 5 of AMR-2026-055).
- `prop8` and `theorem3`: k caterpillars on N_(2^(k−1)) leaves that agree on no m leaves, where N_2 = (m − 3)(m + 1) and N_(j+1) = (m − 3) N_j + 2 (Proposition 8 and Theorem 3 of AMR-2026-055).
- `Nr_ge`: N_(2^(k−1)) ≥ (m − 3)^(2^(k−1)−1) (m + 1) ≥ (m − 3)^(2^(k−1)).
- `restrict_noagree`: restricting the caterpillars to (m − 3)^(2^(k−1)) of these leaves keeps the property.

The file also contains the upper bound of Theorem 2 of AMR-2026-055 (`kappa_upper`), which is not needed here. Its README in the folder of that report describes these proofs.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that only imports `Mathlib`. No Lake project is included. To check it:

1. Build Mathlib at the commit above, for example with `lake exe cache get` in a Mathlib checkout.
2. Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies: `.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`.
3. Run:

```
lean Caterpillars.lean
```

It should print no errors, only warnings (unused simp arguments, deprecated names) and the output of `#print axioms`. On an Apple M4 Max this took about 22 seconds and 7 GB of memory, most of it for loading Mathlib.

`SHA256SUMS` lists the checksums of the files in this folder.
