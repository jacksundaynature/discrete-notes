# Lean files for AMR-2026-035 (Theorem 1, and parts of Corollary 2 and Theorem 3) and AMR-2026-041 (Theorems 1 and 2)

**Review status of `Subtr035/`.** Another AI system (OpenAI Codex) compared the definitions and the main statements with the two reports. It found that they agree, and found no hidden assumption (ANS-534 for AMR-2026-035, ANS-535 for AMR-2026-041). Codex did not compile the files. Claude (the coordinating instance, separately from the formalizing agent) rebuilt the original modules from scratch on 2026-12-24 JST, and the formalizing agent built the present files with `build.sh`. Both times all files were built, and the main theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound`. The review was about the same code under other module names; after it only the names of the modules, the namespace and the comments were changed, and `build.sh`, this file and the two `AxCheck` files were added.

**Review status of `Rows`, `Anchor`, `LastHit`, `Visits`, `Places` and `Preperiod` in `Subtr041/`** (added later). OpenAI Codex compared `theorem1_041`, `lastTurn_le` and the definitions `Sel`, `Cw`, `lastTurn`, `LeastPre` with AMR-2026-041 (ANS-543). It found that they agree with the paper, and found no hidden hypothesis. It did not run Lean, and lists this as a gap. Claude (the coordinating instance, separately from the formalizing agent) built the files that were given to the reviewer, together with those of `Subtr035/`, from scratch on 2026-12-24 JST. The formalizing agent built the present files with `build.sh`. Both times all files were built, and the main theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound`. The present files have the same code as those given to the reviewer; only the namespace (with one line `open Subtr035` in each file) and comments differ.

**Review status of `Linear`, `OddBound` and `Families` in `Subtr041/`** (added last). OpenAI Codex compared `linear_even`, `lastTurn_le_odd`, `slope_family` and `last_family` with the two reports (ANS-548). It found that they agree with the papers in the scope given below. It did not run Lean, and lists this as a gap. Claude (the coordinating instance, separately from the formalizing agent) built these files, together with the others, from scratch on 2026-12-24 JST. The formalizing agent built the present files with `build.sh`. All files were built, and the four theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound`. The three files are those given to the reviewer, without any change.

No human has checked anything here. Novelty is not claimed.

Lean v4.33.1 with Mathlib v4.33.1. The files contain no `sorry`, no `native_decide` and no added axiom.

Below, `k = 2m`, `m ≥ 2`, `K = 2m + 1`, `a ≥ 1`. `IsGrundy {a, 2*m*a, c} g` says that `g` is the Grundy sequence of the game with the moves `a`, `ka`, `c`. `j` is `⌊c/a⌋ mod K`, and `s` is `c mod a`.

## What is proved

| Lean | Statement |
|---|---|
| `Subtr035.theorem1` | Theorem 1 of AMR-2026-035, with its condition (1), its table, and the bound `(T+3)c` for the preperiod |
| `Subtr035.theoremF` | the same table for `c ≥ 4m(3m+4)a`, a condition that does not depend on `N`, with the bound `(k+1)c` for the preperiod. This is not a formalization of AMR-2026-041 |
| `Subtr035.theorem2_first` | the first part of Theorem 2 of AMR-2026-041, with its condition (1): no particle is hit after turn `k-1`, all lives are at most `m`, the preperiod is at most `(k+2)c`, and the class that survives decides the period |
| `Subtr041.theorem1_041` | Theorem 1 of AMR-2026-041, the explicit preperiod, with its condition (1), all four rows of its table and the additional 4 for `m = 2`: if `E = 0` the least preperiod is 0, and if `E ≥ 1` it is `Ec + max_w (w + 1 + a C_w)` |
| `Subtr041.lastTurn_le` | `E ≤ k-1`, from Theorem 2 of AMR-2026-041, for all `a ≥ 1`, `0 ≤ j ≤ k`, `0 ≤ s < a`; no condition on `c` |
| `Subtr041.lastTurn_le_odd` | `E ≤ k-3` for odd `j`, from the same theorem; no condition on `c` |
| `Subtr041.slope_family` | the family of the same theorem, `j = k-2`, `s = 1`, `a ≥ m+2`: under condition (1) of AMR-2026-041, `E = k-1` and the least preperiod is `(k-1)c - m` |
| `Subtr041.linear_even` | Corollary 2 of AMR-2026-035 for even `k ≥ 4`: for given `m`, `a`, `r` there are integers `A`, `B`, `A'`, `B'` such that for every `c ≡ r` mod `Ka` with condition (1) of AMR-2026-041 the least preperiod is `Ac + B` and the least period is `A'c + B'` |
| `Subtr041.last_family` | the formulas of Theorem 3 of AMR-2026-035 (`j = k`, `0 < s < a`): the period `c+a`, and the preperiod `c+6a` for `m = 2` and `(m-1)(c+ka) - 2a` for `m ≥ 3`; **only under condition (1) of AMR-2026-041** |

`Table m a c g B` says: there is a least eventual period `p`; `g(n+p) = g(n)` for all `n ≥ B`; `p = c+a` if and only if `tabS` holds, and `p = c+ka` if and only if `tabO` holds; otherwise `p` divides `Ka`. The lemmas `tabS_even`, `tabS_last`, `tabS_odd`, `tabO_even`, `tabO_last`, `tabO_odd` give the conditions in the form of the paper.

The symbols of Theorem 1 of AMR-2026-041:

| Paper | Lean |
|---|---|
| the class and the life `l_w`, `B_w(t)`, the loss `f_w(t)`, "hit in turn `t`" | `clO`, `life`, `B`, `loss`, `Hit` (in `Subtr035/Theorem2Of041`) |
| `D`, and the largest life `l` in class S | `lastHit`, `topLife`. They are defined with `sSup`; `lastHit_spec` and `topLife_spec` show that they are the numbers meant in the paper |
| `E` | `lastTurn` |
| the particles `w` in the table, and `C_w` | `Sel` and `Cw` |
| the least preperiod | `LeastPre g L`: for the least eventual period `p`, `L` is the least number with `g(n+p) = g(n)` for all `n ≥ L` |
| the maximum over `w` | `IsGreatest`; so the theorem also says that the table contains at least one `w` with `0 ≤ w < a` |

Remarks on AMR-2026-035:

- Condition (1) of AMR-2026-041 is `2(k(k+2) + (m+8)K)a ≤ c`. It depends only on `m` and `a`, so `linear_even` gives the linearity in each residue class mod `Ka` for all sufficiently large `c`, with an explicit bound. The proof does not use the theorem of Pan that the paper uses.
- In Theorem 3 the paper assumes only `⌊c/a⌋ ≥ m-1`. For the residues of that theorem, condition (1) of AMR-2026-041 means `⌊c/a⌋ ≥ 6m+17`. The smaller `c` are not in Lean, and neither is the word for the whole sequence in Section 7 of the paper.

Remarks on AMR-2026-041:

- `theorem2_first` does not use the number `E`. It proves that hits occur only in turns up to `k-1`, and that all lives are at most `m`. `lastTurn_le` is the bound for `E` itself.
- `lemma4` is a restatement of Lemma 4, and not its wording. It says that `B_{w'}(t)` is the number of signs `+1` that the particle `w` has found up to turn `t`. This is equivalent to the first statement of the lemma. The second one, on the loss `f_w(t)`, is contained in `state_w`, `alive_iff` and `loss_succ`.
- Of Lemmas 5 and 6 only the parts that the proof of Theorem 1 needs are proved, in another form (`Subtr041/Rows`). The case `γ ≥ 2` of Lemma 5 (1) is not treated. For Lemma 5 (3) and Lemma 6 the Lean proof looks at the state after the visit, and not at the state before it and the sign.

**Not in Lean:** in AMR-2026-035, Corollary 2 for `k = 2` and for odd `k`, Theorem 3 for the smaller `c`, Theorem 4, and Lemma 8 (the proof of Theorem 1 here does not need it); in AMR-2026-041, Corollary 3 and Lemma 5 (1) for `γ ≥ 2`. The other parts of Lemmas 5 and 6 of AMR-2026-041 are there only in the form that Theorem 1 needs. So neither report is completely formalized.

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

## Files (in `Subtr041/`)

| File | Contents | Place in AMR-2026-041 |
|---|---|---|
| `Rows` | where the output differs from the shifted input: the parts of Lemmas 5 and 6 that are needed | Section 5 |
| `Anchor` | the formula (3) for the anchors | Section 6 |
| `LastHit` | after the last hit, the losses and the signs do not change | Section 6 |
| `Visits` | the last difference in one visit, for each row of the table | Section 6 |
| `Places` | from the visits to `g`; the case `E = 0` | Section 6 |
| `Preperiod` | the definitions of `E` and of the table; `theorem1_041`, `lastTurn_le` | Sections 1 and 6 |
| `Linear` | the least preperiod and the least period are linear in `c`; `linear_even` | – (AMR-2026-035, Corollary 2) |
| `OddBound` | `lastTurn_le_odd` | Sections 3 and 4 |
| `Families` | `slope_family`; `last_family` | Theorem 2; AMR-2026-035, Theorem 3 |

The files in `Subtr041/` use those in `Subtr035/`. The proof of `theorem1` in Lean uses the argument of 041 for the class that survives, and not Lemma 8 of 035. It does not use the theorem of Fine and Wilf.

## Build

```
sh build.sh /path/to/a/lake/project/with/Mathlib   # one process at a time
```

The last lines print the axioms of the main theorems (`AxCheck.lean`, `AxCheck041.lean`).
