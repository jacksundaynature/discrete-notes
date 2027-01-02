# AMR-2026-072: status and reproduction

*The minimum size of fault-tolerant locating-dominating sets in regular graphs* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

In a graph with n vertices and maximum degree at most d, a redundant, error-detecting or error-correcting locating-dominating set has at least 2n/(d+1), 3n/(d+2) or 3n/(d+1) elements, respectively. For every d ≥ 3 and every n ≥ 6(d+2)² with nd even, the report determines the minimum size over all d-regular graphs with n vertices: the bound rounded up, and larger by one in certain cases that come from parity.

Version 2 adds three theorems. For the first kind the formula holds exactly from the least even n ≥ d(d+1)/2 on if d is odd, and from d(d+2)/2 + 1 on if d is even. For the other two kinds this number is (2/3)d² + O(d). The graphs for n ≥ 6(d+2)², and for the first kind in its whole range, can be chosen connected.

The first and the third bound follow from known arguments, and the constants for d = 3 are known (Jean and Seo). We could not read the paper of Slater (2002) that introduced error-detecting locating-dominating sets; it may contain the general lower bound for them. See Section 9 of the paper. Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 (a), lower bounds and exceptional n | proof | Section 2; tested by `brute.cpp` | ANS-637 |
| Theorem 1 (a), including exceptional n | Lean 4 | [AMR072.theorem1a](lean/Bounds.lean) | OpenAI Codex, added after the reviews |
| Theorem 1 (b), construction | proof | Sections 3 and 4; tested by `construct.py` | ANS-637; its changes after that by ANS-652 |
| Lemma 3 | published theorem [ZZ]; the proof given here is by the reviewer | Section 4 | ANS-652 |
| Theorem 2 (range for RED:LD, connected graphs) | proof | Section 6; tested by `red.py` and `below.py` | ANS-674, with separate programs for the graphs and for d = 7 |
| Theorem 3 (range for DET:LD and ERR:LD) | proof; the upper bound uses a published theorem [GKLO] and two lemmas of AMR-2026-058 | Section 7 | ANS-674 |
| Theorem 4 (connected graphs for n ≥ 6(d+2)²) | proof | Section 5; tested by `connect.py` | ANS-674 |
| Sets of size F(d, n) for 3 ≤ d ≤ 5 and most n ≤ 40 | computation (exact check of 183 sets) | `data/found.txt`, `saved.py` | ANS-637, with our program; ANS-671, with a separate program |

The reports [ANS-637](../../reviews/ANS-637-codex-ftld-regular.md) and [ANS-652](../../reviews/ANS-652-codex-ftld-confirm.md), by OpenAI Codex, are about a working note in Japanese with the same results. The first found all three lower bounds, the exceptional cases and the construction proved, asked for a correction of an attribution, and left open whether earlier papers contain the results. The second found the changes adequate. The report [ANS-671](../../reviews/ANS-671-codex-072-english.md) compared the English text with the note, found the mathematics correct, and asked for corrections of wording and of citations. They were made afterwards and were not reviewed again.

The report [ANS-674](../../reviews/ANS-674-codex-072-next.md) is about a working note in Japanese with Theorems 2, 3 and 4. It found them proved, asked for a clarification of the definition of n₀(d), gave the argument for d = 7 and n = 26 without a computation, and showed that the graphs of Theorem 2 can be chosen connected. All three are used here. The report [ANS-679](../../reviews/ANS-679-codex-072-v2-english.md) compared the English text of version 2 with the note. It found the mathematics correct and asked for a correction of the sentence about minimality in Section 8, of one attribution in Section 11, and of `red.py`, which removed a detector only in the last example for each d. These corrections were made afterwards and were not reviewed again.

Nothing in this report has been checked in a proof assistant.

## Lean 4 proof (version 3)

OpenAI Codex added the [Lean proof](lean/Bounds.lean) after the reviews above. Lean 4 checks only the lower bounds in Theorem 1(a). The proof includes the full bound F(d,n) for RED:LD, DET:LD and ERR:LD, with both parity exceptions. It excludes the constructions, attainment, Theorem 1(b) and Theorems 2–4.

The statement `AMR072.theorem1a` uses the three definitions in Section 1 for a finite simple graph of maximum degree at most d. It works even without the restriction d ≥ 3. The proof counts incidences, packs the disjoint traces of vertices with two detectors in the closed neighbourhood, and applies the degree-sum formula to the induced graph on the detectors.

From this folder, with Git and Elan installed, run

```sh
cd lean
bash verify.sh
```

The [script](lean/verify.sh) runs `lake build` and `lake env lean Audit.lean`. The first build needs network access for the pinned dependencies. To use the Mathlib binary cache, run `lake exe cache get` in the Lean folder first. Lean 4.37.0 and Mathlib commit `b19a33db3379b26e9dd8e640ee93c4f0548fca0a` are pinned. The [audit](lean/Audit.lean) reports only `propext`, `Classical.choice` and `Quot.sound` for the main results. See the [verification log](output/lean.txt). The existing computation script is separate.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if every check prints the expected line. It takes about 40 seconds on an Apple M4 Max and needs a C++17 compiler and the standard library of Python 3 (we used 3.9.6). It writes only to a temporary folder.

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
- `programs/saved.py`, `known_values.py`, `brutecmp.py`: see Section 8 of the paper.
- `programs/red.py`, `below.py`, `connect.py`: tests of Sections 6.2, 6.3 and 5; see Section 8.
- `programs/brute.cpp`: the three minima from all d-regular graphs with n vertices, for the 14 pairs (d, n) listed in `run_checks.sh`, all with n ≤ 10. `programs/cond.h`: the conditions for a pair of vertices.
- `programs/find.cpp`, `sweep.py`: the search.
- `output/run_checks.out`: the output of `run_checks.sh` on 2026-12-25.
