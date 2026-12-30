# AMR-2026-264

[Triple rendezvous in binary automata with two permutation cycles or a letter of minimum rank](paper.md)  
2026-12-30, version 2

**Status.** AMR-2026-264, version 2. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Written for the bounds and constructions, computer-assisted at order eleven. Eleven-state census, forward checks and controls. A separate session of OpenAI Codex ([ANS-1501](../../reviews/ANS-1501-codex-review-AMR-2026-264.md)), the same kind of system as the author, reviewed an earlier draft. The reviewer found the theorems correct and reproduced the eleven-state census. A later check found a gap in the case of two missing rotation positions in Section 2.3. A further separate OpenAI Codex session checked the replacement rotation argument. The full revision, including the Zhang and Perera attributions, was not reviewed again. No human has checked anything. No novelty claim is made.

**Lean proof (version 2, 2026-12-30).** Lean checks all three cases of Theorem 1. For the synchronizing binary automata with two cycles and separate injectivity specified there, it proves a triple rendezvous within ⌊4n/3⌋ steps under each stated hypothesis, including the bound 2m + 1 for equal cycles. The extremal corollary and Theorems 2 and 3 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).

The paper proves sharp restricted maxima and gives a computer-assisted eleven-state bound. Zhang's full binary conjecture remains open here.

Run `./run_checks.sh` with Python 3.9 or later, a C++17 compiler supporting the popcount and trailing-zero builtins (Clang or GCC), shasum, diff and a POSIX shell. The script verifies the manifest, builds and runs each program sequentially, compares all output and requires four negative controls to fail with the expected diagnostic. Temporary files are created in this directory and removed on exit. All reported runs are included.

| File | Purpose |
|---|---|
| `programs/check.py` | Direct triple search, synchronization tests, constructions, controls and full six-state two-cycle checks |
| `programs/census.cpp` | Eleven-state inverse search and full-set synchronization search |
| `programs/forward.cpp` | Eleven-state forward search and synchronization by circular gaps |
| `output/check.txt` | Family ranges, control arrays and six-state counts |
| `output/census.txt`, `output/forward.txt` | Counts with a marked collision, grouped by long cycle length and defect |
| `output/negative.txt` | Expected rejections of deliberately false claims |
| `SHA256SUMS` | SHA-256 digests for all distributed files except the manifest itself |

See §§5–6 for coverage, references and limits.
