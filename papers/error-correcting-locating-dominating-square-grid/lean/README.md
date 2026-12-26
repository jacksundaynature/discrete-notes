# Lean formalization

Lean 4.33.1 (`leanprover/lean4:v4.33.1`) with Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474`.

- `Certificate.lean` (no imports, written by `gen.py` from `../data/certificate.txt`): Lemma 2 on all
  2^16 window patterns by kernel computation (`decide +kernel`).
- `Main.lean`: the definitions and theorems.

## Build

In this folder, with `MATHLIB` the path of a built Mathlib checkout at the commit above:

```
export LEAN_PATH="$(cd "$MATHLIB" && lake env printenv LEAN_PATH):."
lean -o Certificate.olean Certificate.lean
lean -DElab.async=false Main.lean
```

This takes less than a minute and about 2 GB of memory. The last lines of `Main.lean` print the
axioms: `propext`, `Classical.choice`, `Quot.sound` only (`lemma2` uses no choice). No `sorry`,
`native_decide` or `bv_decide`.

## Statements

| Statement | In the paper |
|---|---|
| `correcting_iff` | Lemma 1: the definition by reports is equivalent to conditions i and ii |
| `lemma2` | Lemma 2, for patterns that satisfy the conditions at the closed neighbourhoods of the six centres and the six cells of the four diagonal pairs |
| `lower_bound` | Theorem 1: 3 \|S ∩ R\| >= 2mn - 2m - 3n - 5 for every m x n rectangle |
| `lower_bound_square` | the same for (n-2) x (n-1) rectangles: 2n^2 - 11n + 6 |
| `diag_correcting`, `diag_count` | the set x - y != 2 (mod 3), and its 2kn elements in every 3k x n rectangle |
| `min_density` | for every e > 0 there is M with \|S ∩ R\| >= (2/3 - e) mn for every m x n rectangle, m, n >= M, at any position; and a set with density exactly 2/3 on the rectangles of width 3k |

Not formalized: Theorem 2 (tori), the small tori, the second set of density 2/3, density over balls.

`python3 gen.py` writes `Certificate.lean` again from `../data/certificate.txt`.
