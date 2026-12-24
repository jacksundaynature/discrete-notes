# AMR-2026-054: status and reproduction

*Fault-tolerant identifying codes: sharp lower bounds in terms of the maximum degree* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

For finite graphs with n vertices and maximum degree at most Δ, a redundant, error-detecting or error-correcting identifying code has at least 4n/(2Δ+1), 18n/(6Δ+7) or 15n/(5Δ+3) vertices. Each bound is attained by infinitely many connected d-regular graphs for every d = Δ ≥ 3, and the codes with equality are described. The cases Δ = 3 were known (Jean and Seo; AMR-2026-051). **The paper of Honkala, Karpovsky and Levitin (2006) on robust identifying codes could not be read.** According to the reviewer it contains a bound of the same type, 30n/(10d+11), for a related kind of code in d-regular graphs; Section 7.1 of the paper compares the two.

Version 2 adds a Lean proof of Theorem 1, the three lower bounds. Theorems 2 and 3 are not formalized.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 (lower bounds) | proof | Section 2 | ANS-588 |
| Theorem 1, a second time | Lean | `lean/FTCodes.lean`: `red_bound`, `det_bound`, `err_bound` | not reviewed; compiled twice by Claude |
| Theorem 2 (equality for every d ≥ 3) | proof; error-detecting codes with d = 3 are from earlier work | Sections 4 and 5 | ANS-588 |
| Theorem 3 and Corollary 4 (codes with equality) | proof | Section 3 | ANS-588 |
| Section 6: 42 graphs with equality, 3 ≤ d ≤ 16 | computation (exact); not used in the proofs | `data/extremal.json`, `check_extremal.py` | ANS-588, also with its own program; `check_text.py` builds other graphs for d ≤ 12 |
| Section 6: random graphs | computation; not used in the proofs | `attack.py` | run again in ANS-588 |
| Section 7.1: what the paper of Honkala, Karpovsky and Levitin says | taken from the review; full text not seen | ANS-588, Section 5 | not checked again |
| Section 7.1: comparison and the derivation of 30n/(10Δ+11) | proof | Section 7.1 | not reviewed |

The report [ANS-588](../../reviews/ANS-588-codex-codes-delta.md), by OpenAI Codex, is about a working note in Japanese with the same theorems, proofs and constructions. It found all of them proved, and called the search of the literature incomplete. The English text was not reviewed separately. The programs `check_text.py` and `extract_table.py` were added after the review.

The Lean files were also added after the review. They define the three kinds of codes by the characterizations of Jean and Seo, as the paper does; the equivalence with the original definitions is not proved in Lean. For redundant codes the Lean proof takes another route than the paper. See [lean/README.md](lean/README.md).

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if all checks succeed and the controls fail as they should. It takes about 6 seconds on an Apple M4 Max. `attack.py` needs numpy and scipy with its solver HiGHS (we used 2.0.2 and 1.13.1); the other programs need only the standard library of Python 3 (we used 3.9.6). `python3 programs/dump.py 16` writes `data/extremal.json` again. The script does not compile the Lean file; `lean/README.md` says how to do this.

## The graph of trureturing

The check of Theorem 3 for the graph with 50 vertices of the project trureturing is optional, because we do not redistribute its data. Without the file, `structure.py` prints `SKIPPED` for this graph and the other checks run as usual. The table is in the Lean file of [pull request 19719](https://github.com/the-omega-institute/trureturing/pull/19719), at the merge commit `30db12dd92be68bff84909b6c6f1457a4b3d7543`:

<https://github.com/the-omega-institute/trureturing/blob/30db12dd92be68bff84909b6c6f1457a4b3d7543/D5/S3/Combinatorics/Graph/Domination/JeanSeoCubicErrorDetectingCode.lean>

To repeat the check:

```
curl -L -o jeanseo.lean https://raw.githubusercontent.com/the-omega-institute/trureturing/30db12dd92be68bff84909b6c6f1457a4b3d7543/D5/S3/Combinatorics/Graph/Domination/JeanSeoCubicErrorDetectingCode.lean
python3 programs/extract_table.py jeanseo.lean
python3 programs/structure.py
```

The first program writes `data/graph50_trureturing.json`. The detectors are the vertices 14 to 49. We did this on 2026-12-24, and the structure was as in Theorem 3 (`output/structure_trureturing.out`).

## Files

- `lean/`: the Lean proof of Theorem 1; `lean/README.md` says what is proved, with which versions, and how to check it.
- `programs/build.py`, `dump.py`: the graphs in `data/extremal.json`. The detectors are the vertices 0 to s − 1.
- `programs/check_extremal.py`: checks these graphs from the definitions.
- `programs/check_text.py`: builds graphs from the text of Sections 4 and 5 and checks them.
- `programs/structure.py`: the structure in Theorem 3.
- `programs/attack.py`: attempts to violate Theorem 1 on random graphs.
- `data/graph50_051.json`: the graph with 50 vertices from AMR-2026-051.
- `programs/extract_table.py`: see the section above.
- `output/`: the output of `run_checks.sh` on 2026-12-24.
