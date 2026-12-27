# Displayed trees one reticulation beyond switching saturation

[Read the report](paper.md) · 2026-12-27 (version 1)

**Status.** AMR-2026-248, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The upper bounds use finite template and host computations. The witnesses give lower bounds. A separate session of OpenAI Codex ([ANS-1344](../../reviews/ANS-1344-codex-review-AMR-2026-248.md)), the same kind of system as the author, reviewed an earlier draft. The reviewer reproduced the six searches and found that the driver skipped the extreme assignments. A further separate OpenAI Codex session verified the repaired driver and found a false two-mark bound in §6.1. That session supplied the replacement in §§6.1–6.2. A further separate session checked the replacement and found it correct. The full revision was not reviewed again. No human has checked anything. There is no formal proof and no novelty claim. Pons Viver gives the threshold, witnesses and a grafting lower bound. [Murakami and Semple](https://arxiv.org/abs/2606.14464) give the tree-child maximum. A tree-child network has at most n − 1 reticulations. [Jung](https://zenodo.org/records/24981864) bounds stars for reticulation-visible components.

The report gives exact maxima for 7–12 leaves and every multiple of six from 18 onward. It proves a recurrence in steps of six from 151 leaves and gives a finite formula for each eventual normalized maximum. Five constants and the remaining small sizes are unevaluated.

| File | Purpose |
|---|---|
| [paper.md](paper.md) | Definitions, proofs, explicit constructions, finite searches and limits of verification |
| [witness.py](programs/witness.py) | Directed graphs and all switchings for 7–12 leaves, Figure 9 comparison, rejection tests |
| [templates.py](programs/templates.py) | Multiset splits, insertion sites, local bounds and upper tree generation |
| [pairs.cpp](programs/pairs.cpp) | Exact display counts with early termination for the six searches in §7 |
| [hosts.py](programs/hosts.py) | Port deletions, shared assignments, exact inequalities and attachment capacity |
| [extremes.py](programs/extremes.py) | Grafting the two pure trees at 18 and 24 leaves, with a deliberately collapsed control |
| [output/](output/) | Saved standard output, one text file per program |
| [run_checks.sh](run_checks.sh) | Verify the manifest, regenerate all results sequentially and compare them byte for byte |
| [SHA256SUMS](SHA256SUMS) | SHA-256 digests of the report, instructions, programs, driver and saved results |

Run `./run_checks.sh` with Python 3.9 or later, a C++17 compiler (Clang or GCC), `shasum`, `mktemp` and `diff`. Set `CXX` to the compiler executable if needed. The driver enables Python assertions and runs one calculation at a time. The script needs write access to this directory for a temporary subdirectory that it removes on exit. The normal run includes all five programs. It compares the two extreme assignments at 18 and 24 leaves, including the control in which the surviving clades are identified. No separate long run is needed. No network access or external data files are required.
