# AMR-2026-410

[One modular extension step does not guarantee a tensor product with U₂,₃](paper.md), version 1, 2026-12-27.

> **Status.** AMR-2026-410, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof constructs extensions for each pair of flats and derives incompatible tensor ranks. The programs check finite data. Nothing in Lean. A separate OpenAI Codex session ([ANS-3368](../../reviews/ANS-3368-codex-review-AMR-2026-410.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer independently checked the flat counts and tensor obstruction. Section 6 now distinguishes Padró’s polymatroid example. The publication edits received no further referee review. Padró gives a related five-element integer polymatroid with singleton ranks four and six. The question here requires matroid extensions. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

The proof is self-contained. The two checks use Python 3.9 or later and the standard library. From this directory run `./run_checks.sh` with a POSIX shell, `shasum`, `nice`, `mktemp` and `diff`. The checks run sequentially. All recorded computations are included.

| File | Purpose |
|---|---|
| `programs/flats.py` | Enumerate flat pairs, test modular cuts and reject the added-plane control |
| `programs/tensor.py` | Cancel unknown ranks in a sum of inequalities and repeat on uniform ranks |
| `output/flats.txt`, `output/tensor.txt` | Expected standard output |
| `SHA256SUMS`, `run_checks.sh` | Verify integrity and compare fresh runs with saved results |

See §5 for the tested range and §6 for search limits. The version date precedes the literature recheck.
