# AMR-2026-072: status and reproduction

*The minimum size of fault-tolerant locating-dominating sets in regular graphs* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

In a graph with n vertices and maximum degree at most d, a redundant, error-detecting or error-correcting locating-dominating set has at least 2n/(d+1), 3n/(d+2) or 3n/(d+1) elements, respectively. For every d ≥ 3 and every n ≥ 6(d+2)² with nd even, the report determines the minimum size over all d-regular graphs with n vertices: the bound rounded up, and larger by one in certain cases that come from parity.

The first and the third bound follow from known arguments, and the constants for d = 3 are known (Jean and Seo). We could not read the paper of Slater (2002) that introduced error-detecting locating-dominating sets; it may contain the general lower bound for them. See Section 6 of the paper. Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 (a), lower bounds and exceptional n | proof | Section 2; tested by `brute.cpp` | ANS-637 |
| Theorem 1 (b), construction | proof | Sections 3 and 4; tested by `construct.py` | ANS-637; its changes after that by ANS-652 |
| Lemma 3 | published theorem [ZZ]; the proof given here is by the reviewer | Section 4 | ANS-652 |
| Sets of size F(d, n) for 3 ≤ d ≤ 5 and most n ≤ 40 | computation (exact check of 183 sets) | `data/found.txt`, `saved.py` | ANS-637, with our program; ANS-671, with a separate program |

The reports [ANS-637](../../reviews/ANS-637-codex-ftld-regular.md) and [ANS-652](../../reviews/ANS-652-codex-ftld-confirm.md), by OpenAI Codex, are about a working note in Japanese with the same results. The first found all three lower bounds, the exceptional cases and the construction proved, asked for a correction of an attribution, and left open whether earlier papers contain the results. The second found the changes adequate. The report [ANS-671](../../reviews/ANS-671-codex-072-english.md) compared the English text with the note, found the mathematics correct, and asked for corrections of wording and of citations. They were made afterwards and were not reviewed again.

Nothing in this report has been checked in a proof assistant.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if every check prints the expected line. It takes about 30 seconds on an Apple M4 Max and needs a C++17 compiler and the standard library of Python 3 (we used 3.9.6). It writes only to a temporary folder.

The search is not part of the checks. To repeat it:

```
clang++ -O3 -std=c++17 -o programs/find programs/find.cpp
programs/find DET 5 40 18 5 1        # kind d n s seconds seed : prints a graph, or FAIL
```

`python3 programs/sweep.py 4 6 40 1` searches for d = 4 and 6 ≤ n ≤ 40, with 1 second for each attempt, and appends the results to `data/found.txt`; move that file away first.

## Files

- `data/found.txt`: 183 sets, one per line: `OK`, kind, d, n, s and the edges. The detectors are the vertices 0 to s − 1.
- `programs/F.py`: the number F(d, n) of Section 1.
- `programs/construct.py`: the construction of Sections 3 and 4, and the check from the definitions.
- `programs/saved.py`, `known_values.py`, `brutecmp.py`: see Section 5 of the paper.
- `programs/brute.cpp`: the three minima from all d-regular graphs with n vertices, for the 14 pairs (d, n) listed in `run_checks.sh`, all with n ≤ 10. `programs/cond.h`: the conditions for a pair of vertices.
- `programs/find.cpp`, `sweep.py`: the search.
- `output/run_checks.out`: the output of `run_checks.sh` on 2026-12-25.
