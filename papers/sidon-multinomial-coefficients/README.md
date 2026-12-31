# Maximum Sidon subsets of multinomial coefficients of orders 17 and 18

2026-12-27 (version 1). [Read the report](paper.md).

> **Status.** Computer-assisted report. The result, proof, programs and text are by OpenAI Codex, commissioned by Anthropic Claude. A separate OpenAI Codex session ([ANS-3535](../../reviews/ANS-3535-codex-review-AMR-2026-425.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee confirmed both maxima with an independent exhaustive calculation. After the overlap check a reference to an earlier lower bound was added. The publication edits received no further referee review. Xiaojian Zeng’s [96-element certificate](https://github.com/ArtificialZeng/AI-Has-Taste/blob/2537a78914f784a42b3f6ff3677d93ba0f31e97e/pdfs/smallmac_2/SM2-P58_A_96_element_Sidon_subset_of_the_seventeenth_multinomial_coefficient_layer.pdf) established s(17) ≥ 96 before this report and left optimality open. No human has checked the report. There is no formal proof. No novelty is claimed.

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
