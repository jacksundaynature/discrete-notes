# Lean proof: Fair Shares and Varied Pairs is simple for every number of almonds

`FairShares.lean` is a Lean 4 proof of Theorem 1 of [the report](../paper.md) and of its two corollaries.

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

**Who wrote it.** Anthropic Claude wrote the file. It follows the proof of the report, which is due to OpenAI Codex. **Review status.** Another instance of Claude compiled the file again on its own, with the same axioms. A second AI system (OpenAI Codex, report [ANS-955](../../../reviews/ANS-955-codex-lean-fidelity-118.md)) reviewed whether the statements are faithful to the report: it found the definitions and the three theorems adequate, with harmless differences only. The two corrections that the report asked for in this README were made after it. No human has checked anything here. Novelty is not claimed.

## Definitions

The definitions of optiongraphs were written after reading the TeX source of [1], arXiv:2505.04919v2, by M. Baltushkin, D. C. Ernst and N. Sieben.

| Report and [1] | Lean |
|---|---|
| optiongraph: a set D of positions with an option function Opt from D to the subsets of D | a type `D` with `Opt : D → Set D`; [1] asks that D is not empty. The general definitions and lemmas of the Lean file also allow empty types (for example the empty set `S` in Corollary 2); the set of positions of the game is never empty |
| congruence relation: an equivalence relation θ such that p θ q implies [Opt(p)] = [Opt(q)], where [S] is the set of the classes of the elements of S | `IsCongruence Opt θ` for `θ : Setoid D`, with the images under `Quotient.mk θ` |
| simple: there is only the trivial congruence relation | `IsSimple Opt`: every congruence relation is `⊥`, that is, equality. `isCongruence_bot` shows that equality is one |
| option-preserving map f: Opt(f(p)) = f(Opt(p)) for all p | `OptionPreserving` |
| position with n almonds | `n.Partition` of Mathlib, a multiset of positive integers with sum n; n = 0 is allowed |
| move | `Move s t`: on multisets of positive integers: a heap of size k·m is replaced by k ≥ 2 heaps of size m, or two heaps of different sizes are replaced by their sum |
| Opt(P) | `Opt P`, the partitions that arise from P by one move |

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Theorem 1 | `simple` | for every n, the optiongraph `Opt` on `n.Partition` is simple |
| Corollary 1 | `optionPreserving_injective` | every option-preserving map from this optiongraph to any optiongraph is injective |
| Corollary 2 | `simple_restrict` | the optiongraph on a set of positions that is closed under taking options is simple |
| Step 1 | `r_eq` | related positions have the same number of heaps of size greater than 1 |
| Step 2 | `not_rel_of_lt` | |
| Steps 3 and 4 | `eq_of_rel` | |

**Not formalized:** the computer checks, and the remark that the graph has cycles for n ≥ 4.

## Where the proof differs from the report

- *Step 1.* The induction on the number of large heaps replaces the length of a shortest walk to the terminal position.
- *Step 3.* The report takes the lexicographically least tuple in D(P). The Lean proof compares sums. Among the options with one large heap less, those that arise by dividing a largest heap into heaps of size 1 have the least sum of the large heaps, and all of them have the same large heaps. So related positions P and Q have the same large heaps, except possibly for the largest ones, of sizes x and y. If x < y, then Q has an option in which its largest heap is united with a smaller one. The sum of its large heaps is greater than the sum for P, so it is not an option of P. This also makes the two cases of Step 3 unnecessary.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports some modules of Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean FairShares.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for three theorems. On an Apple M4 Max this took about 19 seconds and 3.1 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
