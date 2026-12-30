# Bases of Bose–Burton geometries and complements of binary subspaces

[Paper](paper.md), 2026-12-27, version 1.

> **Status.** AMR-2026-411, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Computer-assisted proof. Exact finite checks enter the short-tuple, Fourier and parallel-class bounds. Nothing in Lean. A separate OpenAI Codex session ([ANS-3381](../../reviews/ANS-3381-codex-review-AMR-2026-411.md)), the same kind of system as the author, reviewed a draft of version 1 and returned GAP. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the three draft repairs and recomputed the finite bounds. The reviewer also found a normalization error in §2. The corrected coefficient gives a stronger estimate and the affine corollary is now credited. These last edits received no further referee review. The affine maximum in Theorem B follows by one contraction from the source’s Theorem 4.5. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

Run `sh run_checks.sh` with Python 3.9 or newer, a POSIX shell, `diff` and `shasum`. The scripts use the standard library, run serially, and need no network. Keep assertions enabled.

| File | Contents |
|---|---|
| [paper.md](paper.md) | Proofs, limitations and scope of source checks |
| [programs/bounds.py](programs/bounds.py) | Exact extension bounds, Fourier comparison and tail, negative controls |
| [programs/examples.py](programs/examples.py) | Direct basis counts, matrix and subspace checks, parallel-class estimates and controls |
| [output/bounds.txt](output/bounds.txt) | Scaled integer diagnostics for the rational comparisons |
| [output/examples.txt](output/examples.txt) | Counts, ratios and failed estimates |
| [run_checks.sh](run_checks.sh) | Verifies the manifest, runs both programs, compares the outputs |
| [SHA256SUMS](SHA256SUMS) | SHA-256 hashes of the other files |

The two serial runs reproduce every finite certificate used in the proofs. The short-tuple check covers ranks 4–8, the Fourier check covers ranks 8–50, and the tail check uses rank 51. The rank-seven Fourier calculation is a negative control. No separate long run is required.
