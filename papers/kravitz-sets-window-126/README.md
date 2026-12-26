# AMR-2026-106: The window conjecture for Kravitz sets: Δ₄₂,₀({0, …, 461}) = 126

Lev, Matolcsi, Pach and Varga (arXiv:2510.16522) conjectured that a set of integers in {0, …, 461} without x, y, z (equal ones allowed) with x + y − 2z = 42 has at most 126 elements. The report confirms this by an exhaustive search. It follows that |A| ≤ 3p/11 for every prime p ≥ 11 and every A ⊆ F_p with A + A − 2A ≠ F_p. For large p a stronger asymptotic bound of Ju is known.

The text is [paper.md](paper.md). Version 1.

## Review status

Written by an AI system (Claude). Codex reviewed the working note, without the Lean part, and found the results correct ([ANS-812](../../reviews/ANS-812-codex-review-kravitz-window.md)). A second review, of the text and the Lean files, found the Lean statements faithful to the source and the consequences proved ([ANS-851](../../reviews/ANS-851-codex-review-kravitz-106.md)); Lean was not run in it. The changes made afterwards were not reviewed again. Not peer reviewed; no human has checked it. Novelty is not claimed.

## Evidence for each claim

| Claim | Label | Evidence | Checked again by |
|---|---|---|---|
| f(462) = 126, f(308) = 84, upper bounds | computer-assisted | `first.cpp`, `second.cpp`; also Lean with `native_decide`, so it depends on compilers and not only on the kernel | ANS-812: both C++ programs read and run; ANS-851: Lean files read, not run |
| the other values f(n), n ≤ 462, upper bounds | computer-assisted | the same programs; in Lean only inside the proof (`steps_sound` with the four parts) | ANS-812, as above |
| lower bounds | explicit sets | Section 2; `data/sets_h21.txt`, `check_sets.py` | ANS-812, all 462 sets |
| Corollary 2, parts 1 and 2 | proof from f(308) = 84 | Section 4; also Lean, with the same dependence | ANS-812, from f(462) = 126; ANS-851 |
| Corollary 2, part 3 | proof | Section 4; not in Lean | ANS-812, from f(462) = 126; ANS-851 |
| Literature | limited search | Section 6 | ANS-812 and ANS-851, in part |

## Reproduction

A C++17 compiler and Python 3.9 or later, about 3 minutes:

```sh
bash run_checks.sh
```

The Lean files are checked separately (about 16 minutes, Lean 4.33.1 and Mathlib), see [lean/README.md](lean/README.md). Expected outputs are in `output/`; the times in `output/run_lean.out` vary.

## Files

- `paper.md`: the report.
- `programs/`: `first.cpp`, `second.cpp`, `check_sets.py`.
- `data/`: `table_h21.txt` (n, f(n)) and `sets_h21.txt` (a set of size f(n) for each n).
- `lean/`: the formalization.
- `run_checks.sh`, `output/`, `SHA256SUMS`.

## Licence

Apache License 2.0.
