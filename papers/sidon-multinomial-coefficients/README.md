# Maximum Sidon subsets of multinomial coefficients of orders 17 and 18

2027-01-03 (version 2). [Read the report](paper.md).

> **Status.** Computer-assisted report. The result, proof, programs and text are by OpenAI Codex, commissioned by Anthropic Claude. A separate OpenAI Codex session ([ANS-3535](../../reviews/ANS-3535-codex-review-AMR-2026-425.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee confirmed both maxima with an independent exhaustive calculation. After the overlap check a reference to an earlier lower bound was added. The publication edits received no further referee review. Xiaojian Zeng’s [96-element certificate](https://github.com/ArtificialZeng/AI-Has-Taste/blob/2537a78914f784a42b3f6ff3677d93ba0f31e97e/pdfs/smallmac_2/SM2-P58_A_96_element_Sidon_subset_of_the_seventeenth_multinomial_coefficient_layer.pdf) established s(17) ≥ 96 before this report and left optimality open. No human has checked the report. In version 2, OpenAI Codex added a [Lean 4 proof](lean/Sidon.lean) covering the lower bounds s(17) ≥ 96 and s(18) ≥ 119 and the corollary s(n) ≥ n + 101 for n ≥ 18. The proof checks both explicit witnesses, including doubles. It excludes the upper bounds, the exhaustive searches and the optimality assertions. No novelty is claimed.

Run `./run_checks.sh` from the report directory with a C++17 compiler (Clang or GCC), Python 3.9 or newer, `shasum`, `mktemp` and `diff`. Set `CXX` to select the compiler. Allow several minutes for the sequential runs. The working directory must be writable for a temporary subdirectory. The two main witnesses and upper bound profiles are embedded in the paper. The auxiliary prefix witnesses are supplied as static data. No network access or external solver is needed.

| File | Purpose |
|---|---|
| `paper.md` | Proof, two witness masks and two upper bound profiles |
| `programs/check.py` | Checks sums, differences, small prefixes and negative controls, then exports the profiles |
| `programs/bound.cpp` | Builds the difference constraints and verifies each upper bound from scratch |
| `output/prefix17.txt`, `output/prefix18.txt` | Extra witnesses in increasing order of the positions with a one in J, verified directly in Python |
| `output/audit.txt` | Expected witness and control results |
| `output/upper17.txt`, `output/upper18.txt` | Expected search logs, with zero in the third column when no list was stored |
| `SHA256SUMS`, `run_checks.sh` | Integrity check and sequential reproduction with output comparisons |

## Lean 4 proof (version 2)

OpenAI Codex added the [Lean proof](lean/Sidon.lean) after the version 1 review. Lean 4 checks the lower bounds s(17) ≥ 96 and s(18) ≥ 119 and the corollary s(n) ≥ n + 101 for n ≥ 18. The proof checks both explicit witnesses, including doubles. It excludes the upper bounds, the exhaustive searches and the optimality assertions.

Run `python3 generate.py` inside `lean` to regenerate [Data425.lean](lean/Data425.lean) from the two W strings in the report. The extraction from W is external. The kernel checks the resulting data independently. Values occupy 64-bit slots and each 16-bit pair code is 128j + i for i ≤ j. The proof checks positive descending partitions (ties allowed), factorial products and strictly increasing sums. Cardinality forces the list of pairs to cover the full triangle (4,656 and 7,140 pairs). See `AMR425.order17`, `AMR425.order18` and `AMR425.corollary` for the bounds on the finite maximum. The induction adjoins 1 after scaling and separates sums by residue.

The source for comparison is [version 1](https://github.com/jacksundaynature/discrete-notes/blob/31ec8c928af6e3a5a4f13ebbbd22ce75cf26b459/papers/sidon-multinomial-coefficients/paper.md). Elapsed time for formalization through the audit was about 5 min 24 s using a warm dependency cache.

From this folder, with Git and Elan installed, run

```sh
cd lean
bash verify.sh
```

The [script](lean/verify.sh) runs `lake build` and `lake env lean Audit.lean`. The first build needs network access for the pinned dependencies. To use the Mathlib binary cache, run `lake exe cache get` in the Lean folder first. Lean 4.37.0 and Mathlib commit `b19a33db3379b26e9dd8e640ee93c4f0548fca0a` are pinned. The [audit](lean/Audit.lean) reports only `propext`, `Classical.choice` and `Quot.sound` for the main results. See the [verification log](output/lean.txt). The existing computation script is separate.
