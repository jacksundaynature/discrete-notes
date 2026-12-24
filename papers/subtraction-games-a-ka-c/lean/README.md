# Lean files for AMR-2026-035 (Theorem 1) and AMR-2026-041 (Theorem 2, first part)

**Review status.** Another AI system (OpenAI Codex) compared the definitions and the main statements with the two reports. It found that they agree, and found no hidden assumption (ANS-534 for AMR-2026-035, ANS-535 for AMR-2026-041). Codex did not compile the files. Claude (the coordinating instance, separately from the formalizing agent) rebuilt the original modules from scratch on 2026-12-24 JST, and the formalizing agent built the present files with `build.sh`. Both times all files were built, and the main theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound`. The review was about the same code under other module names; after it only the names of the modules, the namespace and the comments were changed, and `build.sh`, this file and the two `AxCheck` files were added. No human has checked anything here. Novelty is not claimed.

Lean v4.33.1 with Mathlib v4.33.1. The files contain no `sorry`, no `native_decide` and no added axiom.

Below, `k = 2m`, `m ≥ 2`, `K = 2m + 1`, `a ≥ 1`. `IsGrundy {a, 2*m*a, c} g` says that `g` is the Grundy sequence of the game with the moves `a`, `ka`, `c`.

## What is proved

| Lean | Statement |
|---|---|
| `Subtr035.theorem1` | Theorem 1 of AMR-2026-035, with its condition (1), its table, and the bound `(T+3)c` for the preperiod |
| `Subtr035.theoremF` | the same table for `c ≥ 4m(3m+4)a`, a condition that does not depend on `N`, with the bound `(k+1)c` for the preperiod. This is not a formalization of AMR-2026-041 |
| `Subtr035.theorem2_first` | the first part of Theorem 2 of AMR-2026-041, with its condition (1): no particle is hit after turn `k-1`, all lives are at most `m`, the preperiod is at most `(k+2)c`, and the class that survives decides the period |

`Table m a c g B` says: there is a least eventual period `p`; `g(n+p) = g(n)` for all `n ≥ B`; `p = c+a` if and only if `tabS` holds, and `p = c+ka` if and only if `tabO` holds; otherwise `p` divides `Ka`. The lemmas `tabS_even`, `tabS_last`, `tabS_odd`, `tabO_even`, `tabO_last`, `tabO_odd` give the conditions in the form of the paper.

Two remarks on AMR-2026-041:

- That report bounds a number `E = max(D, l-1)` or `E = D`. The Lean text does not define `E`. It proves that hits occur only in turns up to `k-1`, so `D ≤ k-1`, and that all lives are at most `m`, so `l-1 ≤ m-1`. The bound `E ≤ k-1` follows from these two statements.
- `lemma4` is a restatement of Lemma 4, and not its wording. It says that `B_{w'}(t)` is the number of signs `+1` that the particle `w` has found up to turn `t`. This is equivalent to the first statement of the lemma. The second one, on the loss `f_w(t)`, is contained in `state_w`, `alive_iff` and `loss_succ`.

So only a part of AMR-2026-041 is formalized. **Not in Lean:** Corollary 2, Theorem 3 and Theorem 4 of AMR-2026-035; in AMR-2026-041 the formula for the preperiod (Theorem 1), Lemmas 5 and 6, Corollary 3, the bound `E ≤ k-3` for odd `j`, and the example with `E = k-1`.

## Files (in `Subtr035/`)

| File | Contents | Place in the papers |
|---|---|---|
| `States` | letters, types, states | 035, Sections 2 and 3 |
| `RowCases` | a tactic for the case analysis on rows | – |
| `Lemma5` | Lemma 5 | 035, Section 2 |
| `Lemma6O`, `Lemma6SPlus`, `Lemma6SMinus`, `Lemma7Rows` | the case analysis on the rows | 035, Section 4 |
| `Lemmas6And7` | Lemmas 6 and 7 | 035, Sections 3 and 4 |
| `RowWords`, `RowWordsAll` | the rows are the words printed in the paper; not used later | 035, Section 3 |
| `Columns` | the Grundy sequence, and the recurrence of the columns | 035, Section 2 |
| `Turns`, `Bands` | the particles, and that their visits do not overlap | 035, Section 5 |
| `SignCounts` | the recursion (2), and a restatement of Lemma 4, by columns | 041, Section 2 |
| `BalancedWords`, `Stability` | which class survives, and that nothing changes after turn `k-1` | 041, Sections 3 and 4 |
| `Relations` | `g(n) = g(n-c-δa)`, and how a relation extends | 035, Section 6 |
| `Theorem1` | the period is the least one; `theoremF`, `theorem1` | 035, Section 6 |
| `Theorem2Of041` | the symbols of 041, and `theorem2_first` | 041, Sections 1, 2 and 4 |

The proof in Lean uses the argument of 041 for the class that survives, and not Lemma 8 of 035. It does not use the theorem of Fine and Wilf.

## Build

```
sh build.sh /path/to/a/lake/project/with/Mathlib   # one process at a time
```

The last lines print the axioms of the main theorems (`AxCheck.lean`, `AxCheck041.lean`).
