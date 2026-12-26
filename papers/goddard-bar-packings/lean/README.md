# Lean files for AMR-2026-037, Sections 1 to 3

The files contain Theorem A (a) and the results of Section 3 of the [paper](../paper.md). **They do not contain the lower bound `2m/(m²+1)`, Theorem A (b)**, which is the main result and is computer-assisted. So the value of the minimum density is not proved here. Since version 3 of the paper, Theorem B and so Theorem A (b) for `m = 4` are proved in Lean in the separate folder [`TheoremB4/`](TheoremB4/README.md); the minimum density `8/17` for `m = 4` follows from `theoremA_a` here and `lowerDensity_ge` there together, which are not combined into one Lean theorem. Since version 4, Theorem A (b) for all `m ≥ 5` is proved in Lean in the folder [`TheoremA5/`](TheoremA5/README.md) (`Bars037ge5.theoremA_b`, `Bars037ge5.lowerDensity_ge`); with `theoremA_a` here this gives the minimum density `2m/(m²+1)` for `m ≥ 5`, again in two files that are not combined into one Lean theorem.

**Review status.** Another AI system (OpenAI Codex) compared the definitions and the main statements with the paper ([ANS-552](../../../reviews/ANS-552-codex-lean-037.md)). It found the theorems correct, with the restriction to square lattices described below, and listed two gaps: there was no definition of the lower density, and the results of the damaged copies were not in the reviewed files. Afterwards the file `LowerDensity` and the folder `controls/` were added. A second report ([ANS-555](../../../reviews/ANS-555-codex-037-lowerdensity.md)) found that they close the two gaps; for the controls it checked the generator and the log. Codex did not run Lean. The formalizing agent built all eight files with `build.sh`. Claude (the coordinating instance, separately from the formalizing agent) built them again from scratch with the same script on 2026-12-24 JST, with the same result. The controls were run by the formalizing agent only. All eight files are published without any change; after ANS-555 only this paragraph was changed, in version 3 of the paper the references to `TheoremB4/`, and in version 4 the references to `TheoremA5/`. `TheoremA5/` has its own review, ANS-689, and was also compiled twice by Claude; both are described in its `README.md`. No human has checked anything here. Novelty is not claimed.

Lean v4.33.1 with Mathlib v4.33.1. The files contain no `sorry`, no `native_decide` and no added axiom; the main theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound`.

## Definitions

A cell is a pair (row, column) of integers; rows are counted downwards. A packing is a set of bars, and a bar is a set of cells.

| Paper | Lean | File |
|---|---|---|
| bar, packing, maximal | `IsBar`, `IsPacking`, `IsMaximal` (each bar that is not in the packing meets one of its bars) | `Defs` |
| periodic | `IsPeriodic`: invariant under two linearly independent translations | `Defs` |
| density | `HasDensity P d`: for every fixed corner, the proportion of covered cells in the squares of `N × N` cells tends to `d` | `Defs` |
| lower and upper density | `lowerDensity`, `upperDensity`: the lower and the upper limit of this proportion; `hasDensity_iff` | `LowerDensity` |
| counting modulo `Λ` | `Λ = Lℤ × Lℤ`, with representatives in a square `box L` of `L × L` cells | `Periodic` |
| `C`, `n`, `c`, `δ`, `T` | `L²`, `nBars`, `nContacts`, `delta`, `T` | `Periodic` |
| long sides; the contacts on them; `ε` | `sides`, `On`, `sidesOf`; `eps` | `Sides` |
| `Γ`, `c(K)`, `v(K)` | `Gam`, `cK`, `vK` | `Chains` |

## What is proved

| Paper | Lean | Remark |
|---|---|---|
| Theorem A (a) | `theoremA_a` | for every `m ≥ 2`; `ex_count` gives the error in a square, at most `2mN` cells |
| Proposition 1 | `prop1` | for every `m ≥ 2` |
| the bound holds exactly if `T ≥ 0`, with equality exactly if `T = 0` | `T_iff`, with `density_periodic`: the density is `mn/C` | for periodic maximal packings |
| Lemma 2, with the case of equality | `lemma2` for finite sets of long sides and contacts, `lemma2_packing` for packings | |
| Proposition 3 | `prop3` | |
| Corollary 4 | `lowerDensity_ge`; `lower_bound`: every square of `N × N` cells has at least `(2N² - 2m³N)/(m+1)` covered cells | for every `m ≥ 2`; the packing need not be periodic, and need not have a density |

## Differences from the paper

- `Λ` is a square lattice `Lℤ × Lℤ`, and not an arbitrary lattice. Every periodic packing is invariant under such a lattice (`exists_period`). The identities for another lattice are not in Lean.
- Orbits are counted by representatives: a bar by its first cell, a contact by its left or upper cell, an empty run by its last cell. That these represent each orbit exactly once is not stated as a theorem.
- Corollary 4 is proved without Lemma 2. Only one long side of each bar is used, the right one of a vertical bar and the lower one of a horizontal bar. Each of them has a contact, and these contacts are different.

**Not in Lean:** the shape of the bad chains, and that there are at most `n` of them; the remark on `4m/(2m²+m+1)`; the numbers for the exception `m = 3`; Theorem A (b), Theorem B, the corollary in Section 1, and everything in Sections 4 to 8. (Theorem B for `m = 4` is in `TheoremB4/`, and Theorem A (b) for `m ≥ 5` with Sections 4 to 6 in `TheoremA5/`.)

## Files

| File | Contents |
|---|---|
| `Bars037/Defs` | the definitions of Section 1 |
| `Bars037/Lower` | `lower_bound` |
| `Bars037/Example` | the packings of Section 2, `theoremA_a` |
| `Bars037/LowerDensity` | the lower and the upper density, `lowerDensity_ge` |
| `Bars037/Periodic` | contacts and empty runs, `prop1`, `exists_period` |
| `Bars037/Chains` | the graph of the long sides, `lemma2` |
| `Bars037/Sides` | the long sides of the bars, `prop3`, `lemma2_packing` |
| `Bars037/Density` | `density_periodic`, `T_iff` |
| `AxCheck` | prints the axioms of the main theorems |
| `controls/` | see below |
| `TheoremB4/` | Theorem B for `m = 4` (version 3 of the paper), a single file with its own `README.md`; not built by `build.sh` |
| `TheoremA5/` | Theorem A (b) for `m ≥ 5` (version 4 of the paper), 24 files with their own `README.md` and `build.sh`; not built by the `build.sh` here |

## Build

```
sh build.sh /path/to/a/lake/project/with/Mathlib OUT      # one process at a time
sh controls/run.sh /path/to/the/same/project OUT          # after build.sh
```

`TheoremB4/TheoremB4.lean` does not import the files above and is built on its own; see `TheoremB4/README.md`.

## Controls

`controls/damaged.py` writes 11 copies of the files with one damaged definition or statement each, and 8 copies without a change. `controls/run.sh` compiles them. In the run of 2026-12-24 all 11 damaged copies failed and all 8 others compiled; `controls/log.txt` has the exit status of each copy and the first error of the damaged ones. A failure shows that the proof does not go through for the damaged version. It does not by itself show that the damaged statement is false.

`controls/check_definitions.py` evaluates the definitions of the files on 540 pseudorandom periodic maximal packings for `m = 2` to `6` and on the packings of Section 2 for `m = 2` to `7`. It tests Propositions 1 and 3, Lemma 2 and the bounds for squares, and found no failure; the output is in `controls/check_definitions.txt`. This is a test, and not part of the proofs.
