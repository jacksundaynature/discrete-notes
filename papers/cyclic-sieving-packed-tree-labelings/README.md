# AMR-2026-104: status and reproduction

*Cyclic sieving for K-promotion on packed labelings of rooted trees* ([paper.md](paper.md)). For every rooted tree and every number of labels a recursion gives the order of K-promotion and a polynomial with nonnegative coefficients for the cyclic sieving phenomenon. This is about two questions of Kimble, Sagan and St. Dizier. Produced by AI systems only. Not peer reviewed; no human has checked it. Nothing is checked in Lean. Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Found by | Checked again by |
|---|---|---|---|---|
| Theorem 1 | proof | Sections 3 and 4 | Codex, [ANS-769](../../reviews/ANS-769-codex-hunt-posets.md) | Claude, by hand; `sieve.py` for all trees with at most 9 vertices |
| Lemmas 5 and 6, Theorem 2 | proof | Sections 3 and 4 | Claude, by the method of ANS-769 | Codex, [ANS-838](../../reviews/ANS-838-codex-review-packed-sieving.md), with separate programs; `sieve.py` for all forests with at most 7 vertices |
| Theorem 3 | proof | Section 4 | Claude | Codex, ANS-838; the exclusion of the empty forest was added as it asked; `sieve.py`, 76 cases |
| Theorem 7 | proof | Section 4 | Claude for standard labelings, Codex (ANS-838) for packed labelings | this text of the proof was not reviewed; `posets.py` for at most 6 elements |
| Lemma 4 | known; proof included | Section 3 | known | also proved in ANS-769 |
| Remark 2, numbers of trees | computation | `sieve.py` | Claude | Codex, ANS-838 |
| Remark 5 | comparison with a table, `sieve.py` | Section 5 | Claude | Codex, ANS-838 |
| Section 7 | limited search | sources named there | Claude and Codex | the DataCite searches could not be repeated in ANS-838; its other searches found no such result |

## Reproduce

`bash run_checks.sh`. It needs Python 3 (standard library only), runs one process and takes about one minute. It ends with exit status 0 only if all checks succeed. The output of our run is in `output/run_checks.out`. `SHA256SUMS` lists the other files of this folder; check it with `shasum -a 256 -c SHA256SUMS`.

The programs named in ANS-769 and ANS-838 are not included here.
