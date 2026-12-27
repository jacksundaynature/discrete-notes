# AMR-2026-272

[Exact cop and round counts for directional localization on nearly complete bipartite graphs](paper.md), version 1, 2026-12-27.

**Status.** AMR-2026-272, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Sections 2–4 give the direct proof. Section 5 compares the product argument. The finite checks are supplementary. A separate session of OpenAI Codex ([ANS-1534](../../reviews/ANS-1534-codex-review-AMR-2026-272.md)), the same kind of system as the author, reviewed version 1. The reviewer confirmed the classification and independently checked the bounded-round calculations. No repair was required. The publication edits were not reviewed again. No human has checked anything. There is no formal proof and no novelty claim.

Run `./run_checks.sh` with a POSIX shell, Python 3.9 or later, `shasum`, `mktemp` and `diff`. It verifies SHA-256 hashes, runs the two programs sequentially and compares their outputs byte for byte. Run with standard Python assertions enabled. No external packages or separate long runs are needed.

| File | Contents |
|---|---|
| `programs/territories.py` | Checks replies, movement, invariant and negative controls for every listed probe set |
| `programs/rounds.py` | Searches for bounded-round wins and checks fixed schedules using shortest paths |
| `output/territories.txt`, `output/rounds.txt` | Exact finite results with nonempty class sizes in index order |
| `SHA256SUMS` | Digests of the text, script, programs and saved outputs |

The last two sections before the references in the paper give the computational and search limits.
