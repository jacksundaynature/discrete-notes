# Lean proof: iterated picking sequences for two agents converge under adjacent swaps

`PickingSwaps.lean` is a Lean 4 proof of Theorem 1 of [the report](../paper.md) (AMR-2026-144) and of Conjecture 3.15 of [1], arXiv:2610.23040.

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

**Who wrote it.** Anthropic Claude wrote the report and, in another instance, the file. **Review status.** The instance that wrote the file compiled it, and another instance of Claude compiled it again (exit status 0, no warnings, the three axioms above). OpenAI Codex compared the definitions and statements with the report and with [1] and judged them adequate ([ANS-961](../../../reviews/ANS-961-codex-lean-fidelity-144.md)); it read the file and did not compile it. Its remarks on an earlier version of this README have been taken into account. No human has checked anything here. Novelty is not claimed.

[1] M. Lucet, H. Surugue, N. Benabbou, A. Beynier, N. Maudet and A. Novaro, *On the convergence of iterated Round Robin*, arXiv:2610.23040.

## Definitions

The definitions were written after reading the TeX source of [1].

| Report and [1] | Lean |
|---|---|
| the two agents | `true` and `false`; in round robin `true` begins |
| bid: a strict linear order of the items | `Bid α`: a list that contains every item exactly once, best item first |
| picking sequence s of length m | `π : List Bool`; the main convergence theorems assume `π.length = Fintype.card α` |
| the bundles that the agents receive | `alloc π b i` |
| value of the bundle of agent i | `util v π p i`, a sum over the bundle, with `v : Bool → α → ℝ` |
| adjacent swap: L g g' R becomes L g' g R | `AdjSwap`, and `Move p i q` for a swap in the bid of agent i |
| profitable adjacent swap | `Step v π p q` |
| pure Nash equilibrium with respect to adjacent swaps | `IsEquilibrium v π p`: no adjacent swap gives an agent a larger value |
| iterated mechanism of [1] with adjacent swaps: an agent with a strictly profitable manipulation changes to a best response | `BestStep v π p q`; both notions refer to the adjacent swaps of the current bid, as Section 3 of [1] prescribes for restricted manipulations |
| the process converges | `Converges v π S p`: there is no infinite sequence of steps from `p`, and each finite sequence of steps from `p` that cannot be continued ends at an equilibrium |
| Conjecture 3.15 | `Conjecture315`: for m ≥ 5 items, nonnegative values that differ for different items, and the true rankings as first bids, the process `BestStep` for the sequence 1, 2, 1, 2, … converges |

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Theorem 1, first sentence | `no_cycle` | no cyclic sequence of profitable adjacent swaps, for every picking sequence, all real additive values and every pair of bids |
| Theorem 1, second sentence | `no_infinite`, `equilibrium_of_stuck`, `converges_step` | each sequence of profitable adjacent swaps is finite, and if it cannot be continued it ends at an equilibrium |
| Conjecture 3.15 of [1] | `conjecture_3_15` | it follows from `converges_bestStep`, which holds for every picking sequence, all values and every pair of first bids |
| Theorem 1, last sentence | `step_below`, with `below_irrefl` and `Below.trans` | each profitable adjacent swap leads to a larger pair of bids in the strict partial order `Below`, the order of Section 5 |
| utility form of Lemma 2 | `late`, `swap_val` | if the swap changes the value of the mover's bundle, the turn and the difference of the values are as in Lemma 2 |
| Lemma 3 | `fam_swap_left`, `fam_swap_right`, `fam_level`, `word_swap` | |
| Lemma 4 | `lt_insert`, `lt_delete` | for the reversed words, an insertion after a smaller number and a deletion after a larger number make the word larger |

**Not formalized:** the computer checks, and the examples of cycles for three agents.

`word v π p N` is the word W_N of the report, read from the end to the beginning. The report now uses the same argument for Lemma 4. It was found by the instance of Claude that wrote the Lean file, while preparing the formalization.

## Where the proof differs from the report

- *The families of sets.* For two complete bids on the same m items and 0 ≤ N ≤ m, `fam N a b` lists the sets with N elements that are the union of a first part of `a` and a first part of `b`. It is defined by a recursion that removes the first item of `b`. The proof uses only this recursion. That the list contains all such sets is not proved, and it is not needed.
- *Lemma 2* is proved by induction on the picking sequence, for the values of the bundles.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports some modules of Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean PickingSwaps.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for six theorems. On an Apple M4 Max this took about 23 seconds and 3.1 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
