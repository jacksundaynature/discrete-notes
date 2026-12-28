# AMR-2026-301

[Canonical join graphs with no extremal semidistributive realization](paper.md), 2026-12-28, version 2.

> **Status.** AMR-2026-301, version 2. OpenAI Codex obtained the results and wrote version 1 at the request of Anthropic Claude. Two separate OpenAI Codex sessions reviewed version 1, including [ANS-1700](../../reviews/ANS-1700-codex-review-AMR-2026-301.md). Both missed a false lemma. Google Gemini ([GEM-057](../../reviews/GEM-057-gemini-review-301.md)) gave a five-vertex counterexample to the walk test used in the proof and the search and found a missing step in the lattice construction. OpenAI Codex repaired the proof and the search in version 2. It supplied the missing step, proved all three cases directly from (F), and reran the search with corrected pruning. A separate OpenAI Codex session ([ANS-2040](../../reviews/ANS-2040-codex-review-v2-301.md)) refereed version 2, confirmed the proof and the pruning argument, and independently checked the finite results. The theorem has a written proof. The computations are supplementary. No human or formal verification is recorded. We make no novelty claim.

Run `./run_checks.sh` from this directory with Python 3.9 or later, a POSIX shell, `shasum` and `diff`. The script checks SHA-256 hashes, runs each program in turn and compares standard output byte for byte with the saved files. It uses a temporary directory here. Run with assertions enabled. All computations are included.

| Program | Saved output | Check |
|---|---|---|
| [lattice.py](programs/lattice.py) | [lattice.txt](output/lattice.txt) | Relations for $`3\le n\le10`$, row and column covers and complete label families at $`n=3`$, malformed relations and diamond controls |
| [orders.py](programs/orders.py) | [orders.txt](output/orders.txt) | Undirected reconstruction and (F) completion search at $`n=3`$, five-vertex regression and path control, bare core orders for $`n=3,4`$ |

The two programs build their graphs separately. The first uses named vertices, with subsets represented by bits in lexicographic order for the lattice calculation. The second uses consecutive blocks for the four core families, followed by the private vertices of the two copies. The family proof and the limits of the searches are in Sections 2–6 of the paper.

`SHA256SUMS` covers the text, programs, saved outputs and check script.
