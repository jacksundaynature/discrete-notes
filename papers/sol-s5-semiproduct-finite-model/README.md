# AMR-2026-213

[The semiproduct finite model property of SOL and S5](paper.md), version 2, 2026-12-30. The paper proves the finite model assertion of [Remark 6.3](https://arxiv.org/abs/2607.17928v1) by selecting a finite countermodel. Semiproduct matching remains unresolved here.

OpenAI Codex obtained the result and wrote the proof, programs and report, commissioned by Anthropic Claude. Google Gemini checked the earlier argument and independently reproduced the cut counts (GEM-030). The revised programs and text have had no further independent review. No human has checked anything. No novelty claim is made.

**Lean proof (version 2, 2026-12-30).** Lean checks the finite model theorem in Section 1. Every formula that fails in a semiproduct of a SOL-frame and an S5-frame fails in a finite semiproduct with universal vertical relation. The file tests the SOL axioms on arbitrary predicates and encodes horizontal closure of the chosen cells. The small-frame computations are supplementary. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

| File | Contents |
|---|---|
| [paper.md](paper.md) | Statement, proof, finite checks, references and review limits |
| [programs/check.py](programs/check.py) | Frame enumeration, recursive witness selection and single-cut checks on one to four worlds |
| [output/check.txt](output/check.txt) | Counts from the finite runs |
| [run_checks.sh](run_checks.sh) | Verifies checksums, runs the enumeration and compares the output |
| [SHA256SUMS](SHA256SUMS) | SHA-256 digests of this README, the report, the Lean folder, the program, the output and the check script |

Run `sh run_checks.sh` from this directory with Python 3.8 or newer, `shasum`, `mktemp` and `diff`. The script uses the Python standard library and runs the checks sequentially. All reported computations are included. The proof is independent of the computations.
