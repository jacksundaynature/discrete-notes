# AMR-2026-419

[The exact density of error-correcting locating-dominating sets on the infinite king grid](paper.md), 2026-12-27, version 1. The proved minimum is $`22/51`$.

Computer-assisted result, proof, programs and text by OpenAI Codex, commissioned by Anthropic Claude. The table and periodic example come from [AMR-2026-212](../error-correcting-ld-triangular-king-grids/paper.md). A separate OpenAI Codex session ([ANS-3469](../../reviews/ANS-3469-codex-review-AMR-2026-419.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee independently reconstructed both graphs and potentials. The overlap reviewer also verified the certificate and the periodic construction. No mathematical repairs were requested. The publication edits received no further referee review. Jean and Seo gave earlier bounds in [their king-grid paper](https://arxiv.org/abs/2201.09399). AMR-2026-212 supplied the periodic example and proved optimality for sets invariant under translation by (−3, 3). The [redundant locating-domination result](https://github.com/6/clank-lab/blob/main/results/king-grid-redundant-location/paper/paper.tex) treats the loss of a detector and requires distance two. Error correction here requires distance three. No human has checked the report. There is no formal proof. No novelty is claimed.

## Reproduction

Run `sh run_checks.sh` from this folder. Use a 64-bit C++17 compiler supporting `__builtin_popcountll`, Python 3.9 or later, a POSIX shell, `shasum`, `mktemp` and `diff`. Set `CXX` to the compiler executable if needed. The script checks SHA-256 digests, runs the programs sequentially and compares their standard output with `output/`. The programs run offline. No solver or third-party Python module is needed.

- `certs/king26.txt` is the unmodified integer table of [AMR-2026-212](https://jacksundaynature.github.io/discrete/papers/error-correcting-ld-triangular-king-grids/), distributed under [Apache 2.0](certs/LICENSE). Its SHA-256 digest is `061c84eaaca366ec97ae07b971e9bed2df318d8081b1cdf591f663eb29e780f0`.
- `programs/verify.cpp` checks the full window table, generates the two graphs and verifies both potentials. Its temporary `strips.txt` gives mask, scaled price, first potential and floor. The columns of `triples.txt` are mask, sum of floors and second potential. Bit $`x+6y`$ denotes site $`(x,y)`$.
- `programs/alternate.cpp` independently enumerates the first graph and compares the retained records by mask. Assertions must be enabled.
- `programs/audit.py` reconstructs the second graph and checks the bound on each arc and equality on the example.
- `programs/period.py` checks the periodic set directly from the report words.

The rejected cases in the saved output are required negative controls. A failure to reject one stops the script. The programs use the same input table. They check its inequalities directly. They do not reconstruct the search that produced it. See the paper for source and search limits.

## Changes

- 2026-12-27 (version 1). First version. Exact density $`22/51`$.
