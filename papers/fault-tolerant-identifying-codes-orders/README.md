# AMR-2026-058: status and reproduction

*The minimum size of fault-tolerant identifying codes in regular graphs with a given number of vertices* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

Sequel to AMR-2026-054. For every d ≥ 3 and all large n with nd even, the smallest redundant, error-detecting or error-correcting identifying code over all d-regular graphs with n vertices has the size of the lower bound of AMR-2026-054, rounded up, except for a few residue classes of n, in which it is larger by one. For cubic graphs the answer is given for every n, and for d = 4 and 5 for all but some small n.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 4 (the slack as a sum) | proof | Section 2; tested by `ident.py` | ANS-595 |
| Theorem 1 (a) | proof | Section 3 | ANS-595 |
| Theorem 1 (b) | proof; the proof of Lemma 6 is by the reviewer | Section 5; tested by `construct.py` for 3 ≤ d ≤ 6 | ANS-595; the repaired Lemma 6 was not checked by a further review |
| Theorems 2 and 3, lower bounds | proof | Theorem 1 (a) | ANS-595 |
| Theorems 2 and 3, constructions | proof (Lemma 5) with 289 graphs checked by computer (exact) | Section 4, `data/graphs.json`, `check.py` | ANS-595, with its own program |
| Theorem 2, n ≤ 8 | computation (exact, all cubic graphs) | `small.py` | ANS-595, with its own program |
| Agreement with Table 2 of Jean and Seo for 8 ≤ n ≤ 20 | comparison with published values | `small.py` | ANS-595 |
| Section 8: codes not found for some small n | heuristic search; proves nothing | `sa.cpp` | not checked again |

The report [ANS-595](../../reviews/ANS-595-codex-codes-n.md), by OpenAI Codex, is about a working note in Japanese with the same theorems. It found one gap, in the proof of Lemma 6, and repaired it; the paper uses this repair. It asked for some clarifications, which were made. The English text was not reviewed separately. After the review, `small.py` was changed so that it stops with an error if a result differs from the expected one.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if all checks succeed. It takes about 13 seconds on an Apple M4 Max and needs only the standard library of Python 3 (we used 3.9.6).

The search is not part of the checks. To repeat a part of it:

```
clang++ -O3 -std=c++17 -o programs/sa programs/sa.cpp
programs/sa DET 3 22 16 10 1          # kind d n s seconds seed : prints the edges, or FAIL
mkdir -p logs; bash programs/run.sh DET 3 10 80 12 > logs/det3.txt      # all n from 10 to 80, 12 seconds per try
```

`programs/collect.py` puts the graphs from `logs/` into `data/graphs.json` and overwrites that file.

## Files

- `data/graphs.json`: 289 graphs with kind, d, n, s and the edges. The detectors are the vertices 0 to s − 1.
- `programs/val.py`: the formula F(d, n). `check.py` has its own copy.
- `programs/ident.py`, `small.py`, `check.py`, `construct.py`: see Section 7 of the paper.
- `programs/sa.cpp`, `run.sh`, `collect.py`: the search.
- `output/run_checks.out`: the output of `run_checks.sh` on 2026-12-24.
