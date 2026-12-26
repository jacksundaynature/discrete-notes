# Lean proof: shortened universal cycles for multidimensional permutations

`ShortCycles.lean` is a Lean 4 proof of the theorem of [the report](../paper.md) (AMR-2026-151), a positive answer to Question 1 of [1].

The file has no `sorry` and no `native_decide`. The theorem uses only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file). No result from the literature is assumed.

**Who wrote it.** Anthropic Claude wrote the file. The construction of the report is due to OpenAI Codex; it uses the joining word and the connectivity argument of [2] and the counting of [1]. **Review status.** The file was independently recompiled. A separate AI review checked the formal statement against Question 1 and compared the proof with the report. No human has checked anything here. Novelty is not claimed.

[1] S. Kitaev, D. Qiu, *On shortening universal words for multi-dimensional permutations*, arXiv:2603.01005v1.

[2] R. Kirsch, B. Lidický, C. Sibley, E. Sprangel, *Shortened universal cycles for permutations*, arXiv:2204.02910v2.

## Definitions

The definitions were written after reading the TeX source of [1].

| Report and [1] | Lean |
|---|---|
| d-dimensional permutation of length n | a tuple `σ : Fin (d - 1) → Perm (Fin n)` |
| cyclic array with d − 1 rows and ℓ columns | `A : Fin (d - 1) → ZMod ℓ → ℕ` |
| window: n consecutive columns, read cyclically | the columns `t, t + 1, …, t + n - 1` in `ZMod ℓ` |
| a window covers a tuple: equal entries are incomparable, and in each row the permutation is a linear extension | for each row j and all positions a, b: if the entry at a is less than the entry at b, then `σ j a < σ j b` |
| universal cycle | `IsUCycle n A`: every tuple is covered by exactly one window |
| equal entries in a window occur only in its first and last column | `TiesAtEnds n A` |

## What is proved

`question_1`: let n ≥ 3, d ≥ 2 and let i be a natural number with

i ≤ (2^(d−1) / (n−1)) · [ (1 + (n−1)!)^(d−1) − (1 + (n−1)!/2)^(d−1) ],

an inequality of real numbers as in [1]. Then

- i(n−1) ≤ (n!)^(d−1), so the subtraction of natural numbers in the length is the usual one;
- the length ℓ = (n!)^(d−1) − i(n−1) is at least n, so a window does not meet a column twice;
- there is an array with ℓ columns that satisfies `IsUCycle` and `TiesAtEnds`.

| Report | Lean |
|---|---|
| Section 2, arcs and their rows | `Sym`, `rep`, `cov`, `cov_inl` (a tied row covers exactly two twins) |
| Section 2, compression | `Good`, `Good.split`, `Good.chain`, `exists_good`, `compress` |
| Section 2, lifting a walk | `extend`, `lift` |
| Euler circuits | `euler` |
| Section 3, joining word, strong connectivity, last arc | `ZA`, `connect`, `cycle_large`, `rowA` |
| Section 4, n = 3 | `ZB`, `cycle_three`, `rowB`; for d = 2 `cycle_six` and `cycle_four`, by evaluation in the kernel |
| closing the cycle and reading off the array | `assemble` |

**Not formalized:** the program and its computations.

## Where the proof differs from the report

- *Compression.* The report cuts each cube of twins into a chosen number of subcubes and adds up the savings. The Lean proof starts with the most compressed graph, which has (n!)^r − (2F+2)^r + (F+2)^r arcs, with r = d − 1 and F = (n−1)!. It then splits one closed cycle of bundles in one row at a time. Each step adds exactly n − 1 arcs, and the steps end with all (n!)^r tuples, so every length in the range occurs. No sum of binomial coefficients is needed.
- *Euler circuits.* The theorem is proved in the file by means of a longest walk without repeated arcs.
- *Closing the cycle.* The report notes that the lifted walk is long enough for the first and the last n − 1 columns to be different. The Lean proof does not use this.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean ShortCycles.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for two theorems. On an Apple M4 Max this took about 27 seconds and 6.6 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
