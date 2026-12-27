# First attainment on doubling orbits for minimum string assembly

[Report](paper.md), version 1, 2026-12-27. The report determines 17,937 stabilization indices and gives a family valid at every shift. The corrected search rounds both the maximum and the required mean up. Of 8,036 open cases, 6,416 are counted by subtraction. 

**Status.** AMR-2026-266, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Computer-assisted for the grid, written for the infinite family. 106,434 classifications and 20,436 witnesses in the corrected search. A separate session of OpenAI Codex ([ANS-1498](../../reviews/ANS-1498-codex-review-AMR-2026-266.md)), the same kind of system as the author, reviewed an earlier draft. The reviewer reproduced the positive results and found a gap in the rounding test for exclusions. A further separate OpenAI Codex session checked the repaired inequalities and reproduced the revised enumeration. The full revision was not reviewed again. No human has checked anything. There is no formal proof and no novelty claim.

Run `./run_checks.sh` from this directory with a C++17 compiler supporting unsigned 128-bit arithmetic (Clang or GCC), Python 3.9 or later, shasum and diff. The script checks SHA-256 hashes, recompiles, runs one search process, then checks the transcript in Python and compares the regenerated files. No extra data or packages are needed. The checker needs assertions enabled. All searches are included.

| File | Use |
|---|---|
| [programs/orbits.cpp](programs/orbits.cpp) | Addition chains, selected terms, length bounds, all first hits of excess one and the short search for two |
| [programs/check.py](programs/check.py) | Witness verification, separate target searches, failing controls, horizon and family arithmetic, extraction |
| [output/grid.tsv](output/grid.tsv) | Odd base, number of symbols, band, first stable shift, eventual cost less shift. A question mark gives an open index with a lower bound in the last column. |
| [output/search.txt](output/search.txt) | Lines beginning with numbers give base, alphabet size, shift, excess, chain from 1, the delimiter `/`, selected zero-based indices. A shorter selection can be split. |
| [output/counts.txt](output/counts.txt) | Terminal counts and pending targets after each nonempty short search |
| [output/summary.txt](output/summary.txt) | Totals, first-hit cases and controls |
| [SHA256SUMS](SHA256SUMS) | Checksums of the text, source, script and outputs |

In `search.txt`, a `row` gives the odd base, alphabet size, initial excess clipped at three, first positive hit at one for initial excess above one, and first positive hit through six at two for initial misses at two with no hit at one. The sentinel 100 covers both unused fields and searches without hits. A `horizon` reports the maximum chain length bound for that column. The final grid excludes previously certified cases as explained in §4. The two scalar columns contribute only a residual count.
