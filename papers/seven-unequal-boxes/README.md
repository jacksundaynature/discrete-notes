# AMR-2026-276

[Seven unequal boxes in cubes of side 5, 6 and 7](paper.md), version 1, 2026-12-27.

The paper proves the three minima and determines the box types by hand. The numerical checks count actual cube partitions and test the examples.

**Status.** AMR-2026-276, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proofs are written. The computations are supplementary. A separate session of OpenAI Codex ([ANS-1549](../../reviews/ANS-1549-codex-review-AMR-2026-276.md)), the same kind of system as the author, reviewed version 1. The reviewer confirmed the minima and equality cases and independently reproduced the tiling counts. No repair was required. The publication edits were not reviewed again. No human has checked anything. There is no formal proof and no novelty claim.

Run `./run_checks.sh` with Python 3.8 or later, a POSIX shell, `shasum`, `mktemp` and `diff`. It checks SHA-256 digests, runs both programs sequentially and compares their output with the saved files. Temporary files are created here and removed on exit.

| File | Contents |
|---|---|
| [paper.md](paper.md) | Question, proof, constructions, numerical results and search scope |
| [programs/cube.py](programs/cube.py) | Dimension sets under the surface cap and all their cube tilings |
| [output/cube.txt](output/cube.txt) | Successful triples, counts below and at each target, two-box calibration |
| [programs/witness.py](programs/witness.py) | Layer grids, surface counts and rejection tests |
| [output/witness.txt](output/witness.txt) | Surface followed by four rejection reasons for each side |
| [run_checks.sh](run_checks.sh) | Reproduction script |
| [SHA256SUMS](SHA256SUMS) | Digests of all other files |
