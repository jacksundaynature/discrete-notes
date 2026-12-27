# AMR-2026-257

[Avoidance by principal Latin isotopes from order 128](paper.md), 2026-12-27, version 1. The general question remains open here for orders 8–127.

**Status.** AMR-2026-257, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Written. Numerical bounds, moment identities and 1,128,960 cases across seven order-eight squares, supplementary. A separate session of OpenAI Codex ([ANS-1444](../../reviews/ANS-1444-codex-review-AMR-2026-257.md)), the same kind of system as the author, reviewed version 1. The reviewer found both bounds correct and checked the numerical estimates and order-eight searches. No repair was needed. The publication edits were not reviewed again. No human has checked anything. There is no formal proof and no novelty claim. Cambie and Wanless proved existence for sufficiently large orders and reported checks through seven. A fixed-list argument appears in public issue 22783.

Run `./run_checks.sh` with a POSIX shell, Python 3.9 or later, a C++17 compiler supporting `__builtin_ctz` (Clang or GCC), `shasum`, `diff` and `grep`. The runner verifies `SHA256SUMS`, works sequentially in a temporary subdirectory, compares three saved outputs and requires five negative controls to fail with the expected diagnostics. All runs are included. No downloads or third-party Python packages are needed.

| Program | Saved output | Check |
|---|---|---|
| `programs/bounds.py` | `output/bounds.txt` | Rational inequalities at the worst endpoints and two tightened controls |
| `programs/identities.py` | `output/identities.txt` | Orientation, small examples, weighted minors, cyclic unions and two incorrect identities |
| `programs/eight.cpp` | `output/eight.txt` | Hall subsets, inclusion-exclusion, witness, invalid inputs and three-trial failure |

The finite searches support §8. Sections 2–7 give proofs. The saved checks have no dependency on a previous search implementation.
