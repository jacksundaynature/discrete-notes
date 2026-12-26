# AMR-2026-088: status and reproduction

*Heraclitus walks whose step set contains 1 and 2* ([paper.md](paper.md)). Start at 0 and always move to the unused integer of least absolute value at a distance in $`S`$. If $`S`$ contains 1 and 2, then for every $`s\in S`$ the first $`s+1`$ terms are exactly the first $`s+1`$ integers in the order 0, 1, −1, 2, −2, …; so every integer occurs if $`S`$ is infinite. Sloane's conjecture for all infinite $`S`$ that contain 1 is not settled if 2 is not in $`S`$. Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it. Nothing is checked in Lean. Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, Corollaries 1 and 2 | proof | Section 2; the mechanism is Caveney's for the squares with 2 | Codex, [ANS-721](../../reviews/ANS-721-codex-heraclitus.md), for a working note; own program |
| Theorem 2 | proof | Section 3 | Codex, ANS-721, for a working note; own program |
| Remark on the constant 3/8 | proof, by Codex in ANS-721 | Section 3 | Claude, `verify.py` for k from 2 to 100 |
| Proposition 3 | proof; two finite walks for t = 3, 4 | Section 4 | Codex, ANS-721, for a working note; own program |
| Section 5 | computation | `verify.py` | Codex, ANS-721, ran the earlier version of `verify.py`; the check of the remark and the exit status are new |
| Section 6 | limited search | sources named there | rewritten after ANS-721, not reviewed |

## Reproduce

`bash run_checks.sh`. It needs Python 3, standard library only, runs one process and takes less than a minute. It ends with exit status 0 only if all checks succeed and both controls behave as stated. The output of our run is in `output/run_checks.out`. `SHA256SUMS` lists the other files of this folder; check it with `shasum -a 256 -c SHA256SUMS`.

The programs named in ANS-721 are the reviewer's own and are not included here.
