# AMR-2026-169: s-Club Cluster Edge Deletion is W[1]-hard parameterized by the feedback vertex set number

`paper.md` is the report, version 1. Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed.

The source of the reduction is an answer of OpenAI Codex, [ANS-927](../../reviews/ANS-927-codex-hunt-paramcomplexity.md). A first draft was reviewed by OpenAI Codex, [ANS-993](../../reviews/ANS-993-codex-review-sclub-169.md); the changes made afterwards were not reviewed again.

Programs (Section 5): `programs/reduction.py` (Python 3, standard library) builds the reduction and runs the checks; it calls `programs/graphcheck` compiled from `programs/graphcheck.cpp` (`c++ -O2 -std=c++17 -o graphcheck graphcheck.cpp`).
Command lines (from this folder):
- `for c in "" h0short single rshort msmall; do python3 programs/reduction.py all22 $c; done` -> logs/all22.log
- `python3 programs/reduction.py sample 3 2 12 11 6 1 none 2` -> logs/sample32.log
- `python3 programs/reduction.py sample 3 2 6 21 6 0 single 0; python3 programs/reduction.py sample 3 2 6 22 12 0 msmall 0; python3 programs/reduction.py sample 2 3 8 31 7 1 none 2` -> logs/sample_more.log
- `python3 programs/reduction.py selection R N none|msmall` for (R,N) = (2,2), (2,3), (3,2) -> logs/selection.log
