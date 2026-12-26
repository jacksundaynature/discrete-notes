# Lean proof of the Theorem and the Corollary

`Comparators.lean` is a Lean 4 proof of the Theorem and the Corollary of the report (`../paper.md`): the least size of a comparator network that repairs one element displaced by at most d places, or one exchange of two elements at distance at most d. It has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

**Authors and review status.** OpenAI Codex wrote the first part: the definitions, all upper bounds, the lower bounds for d = 1 and d = 2, the threshold argument and the nesting argument for time stamps (ANS-736, `../../../reviews/ANS-736-codex-lean-comparators.md`). Claude wrote the lower bound for d ≥ 3, the reduction for comparators in either direction, the final statements and the Corollary. Codex compared the definitions and the four final statements with the report and found them adequate (ANS-756, `../../../reviews/ANS-756-codex-083-lean.md`); it did not compile the file. The file was compiled several times by Claude, once of these by the coordinating instance, separately from the formalizing one. This README was not reviewed. No human has checked anything here. Novelty is not claimed.

## What is proved

All names are in the namespace `OneDisplaced`. `claimedSize n d` is n − 1 for d = 1, n − 1 + ⌊(n − 1)/2⌋ for d = 2, and 2n − 3 otherwise.

| Lean | Statement |
|---|---|
| `main_theorem` | For n ≥ 2 and d ≥ 1, `claimedSize n d` is the least size (`IsLeast`) of a network of standard comparators that repairs D(n,d); the same for T(n,d) and for D(n,d) ∪ T(n,d). |
| `main_theorem_any_direction` | The same three statements when comparators in either direction are allowed. |
| `corollary_class` | A network, with comparators in either direction, that repairs a class containing D(n,3) or T(n,3) has at least 2n − 3 comparators. |
| `corollary_bounded` | The same for the class of all permutations p with \|p(i) − i\| ≤ d for all i, d ≥ 3. |
| `window_lemma` | The Lemma of Section 3, for networks that repair D(n,d). |
| `all_upper_bounds` | The networks of Section 4 (`edges`, `parityNetwork`, `twoSweep`). |
| `displaced_lower_bound`, `displaced_two_lower_bound`, `displaced_three_lower_bound` | The lower bounds for d ≥ 1, d ≥ 2 and d ≥ 3. |
| `repairsTransposed_implies_displaced` | A network that repairs T(n,d) repairs D(n,d). |
| `any_direction_reduction` | The labelling argument of Section 2 for reversed comparators. |

## Definitions

| Report (Section 1) | Lean |
|---|---|
| wires and values 1, …, n | natural numbers 0, …, n − 1; a state is a function ℕ → ℕ, the value on each wire |
| comparator (a,b), network, size | a pair, a list of pairs, the length of the list; `step` puts the minimum on the first wire of the pair and the maximum on the second, `run` works through the list |
| a network of standard comparators on n wires | `Valid n cs`: a < b and b < n for every pair |
| comparators in either direction | `ValidAny n gs`: a ≠ b, a < n and b < n for every pair |
| D(n,d) | `Displaced n d`: the identity, `moveLeft x z` and `moveRight x z` for x < z < n and z − x ≤ d (the value z moved to wire x, or the value x moved to wire z) |
| T(n,d) | `Transposed n d`: the identity and `transposition x z` for the same x and z |
| sorts an input | the output is the identity function |

The inputs are equal to the identity on the wires from n on, and a network does not change these wires (`run_outside` for standard comparators), so "the output is the identity function" is the condition of the report. The report assumes d ≤ n − 1, and n ≥ 4 in the Corollary; the Lean statements hold without these assumptions. The subtractions of natural numbers in `claimedSize` are exact for n ≥ 2.

## Where the proof differs from the report

- The lower bounds follow the permutations `moveLeft x z` and `moveRight x z` themselves instead of the 0-1 words R(x,l) and L(x,l). The threshold maps are used to pass from T(n,d) to D(n,d).
- For d ≥ 3 the comparators are counted by induction over the edges that occur once, by the larger wire of a comparator (`upTo`, `upTo_single`), instead of assigning a comparator to every window.
- For d = 2 the lower bound counts blocks of three consecutive wires instead of windows.

## What is not in Lean

- Sequences with values in an arbitrary ordered set and with ties, and the remark of Section 1 on 1-correction networks (changing the value of one element of a sorted sequence).
- The depth of networks (Section 7); the file only treats their size.
- The computations of Section 5.
- The statements about the literature and the searches (Section 6).

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that only imports a few modules of Mathlib and Lean. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout), set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean Comparators.lean
```

It should print no errors, only the output of `#print axioms`. On an Apple M4 Max this took about 5 seconds and 1.7 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
