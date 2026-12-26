# Lean files of AMR-2026-106

| File | Content |
|---|---|
| `KravitzCheck.lean` | the search program `steps` and the table of f(0), …, f(462); core Lean only, so that it can be compiled to native code |
| `KravitzSound.lean` | the definitions `Avoid`, `cnt`, `sumsetInt`, `localMaxInt`, `sumsetMod`; `steps_sound`: if the program answers `true`, the table gives upper bounds; `localMax_of_good`: the value of the window; `density_of_window`, `density_prime`: the density bounds |
| `KravitzAxioms.lean` | prints the axioms of `steps_sound`, `localMax_of_good` and `density_prime` |
| `KravitzPart1.lean` to `KravitzPart4.lean` | the program answers `true` for the lengths 1–227, 228–229, 230–308 and 309–462, each by `native_decide` |
| `Kravitz308.lean` | `localMaxInt_42_Icc_307`, `card_le_of_42`, `card_le_three_elevenths`, `eleven_sharp`; needs parts 1, 2, 3 |
| `Kravitz462.lean` | `localMaxInt_42_Icc_461`; needs also part 4 |
| `run_lean.sh` | compiles the program and checks everything |

## What the theorems rest on

There is no `sorry`. The four parts are proved with `native_decide`: Lean runs the compiled program and adds its answer as an axiom. So the theorems of `Kravitz308.lean`, except `eleven_sharp`, and the theorem of `Kravitz462.lean` depend on the compilers of Lean and C, the runtime system of Lean and the machine, and not only on the kernel. `#print axioms` at the end of the two files shows this. The files were read in a review ([ANS-851](../../../reviews/ANS-851-codex-review-kravitz-106.md)), in which Lean was not run.

## Definitions

For a finite set X of integers, `sumsetInt X` is X + X − {2z : z ∈ X}, and `localMaxInt d Y` is the supremum of the sizes of the sets X ⊆ Y with d ∉ `sumsetInt X`. This is Δ_{d,0}(Y) of arXiv:2510.16522, Section 3. For A ⊆ `ZMod n`, `sumsetMod A` is A + A − 2·A. `f` in the paper is `fun n => localMaxInt 42 (Icc 0 (n - 1))`; only the values for n = 308 and n = 462 are stated as theorems in this form.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and `LEAN_BIN` to the `bin` folder of Lean 4.33.1. Then

```
mkdir out
bash run_lean.sh out
```

The script makes a shared library from `KravitzCheck.lean` and loads it, so that `native_decide` uses native code. The library is only for speed. Without it Lean would use its interpreter; we tried this only for a shorter range of lengths, not for the four files. Lean does not check that the loaded library was compiled from `KravitzCheck.lean`; the script builds it anew in an empty folder. On an Apple M4 Max under other load the four parts took 453, 400, 255 and 251 seconds, two at a time, and the whole script about 16 minutes. The output is in `../output/run_lean.out`. We ran it on macOS only.
