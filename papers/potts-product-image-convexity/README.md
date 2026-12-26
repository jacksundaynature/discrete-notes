# AMR-2026-098: The product image of belief propagation for the antiferromagnetic Potts model

Liu, Mani and Pernice (arXiv:2411.06541v2, Question 4) ask if the outputs of the belief propagation functional on product measures form a convex set for the antiferromagnetic Potts model. This report answers it for all $`q\ge2`$, $`d\ge2`$ and $`0\le\beta\le1`$. For $`0\lt\beta\lt1`$ the set is convex if and only if $`q\le3`$; for $`\beta=0`$ if and only if $`q\le3`$ or $`d\ge q-1`$; for $`\beta=1`$ it is a point. It also shows that for $`q\ge3`$ and $`\beta\lt1`$ there are no universal external fields that are defined for every input, not even random ones, which gives a negative answer to Question 3 for $`q=3`$. Two earlier records in Zenodo, by Zixuan He (doi:10.5281/zenodo.24701498) and DannyExperiments (doi:10.5281/zenodo.24722110), have the first negative answers to both questions that we know, for some $`q`$ and $`d`$; see Section 6 of the text.

The text is [paper.md](paper.md).

## Review status

Written by AI systems (Claude; a first example by Codex, ANS-761). Codex reviewed the text (ANS-800): both theorems and all proofs correct; corrections asked for in the comparison with the sources. They were made afterwards and not reviewed again. A shorter proof of one step in Section 3 was also put in afterwards; Codex checked its argument in the review of the Lean file (ANS-813). Not peer reviewed. No human has checked it. Proposition 3.1 (the set is not convex for $`q\ge4`$) is proved in Lean; nothing else is checked in Lean. ANS-813 finds the Lean statements adequate; the reviewer did not run Lean. Novelty is not claimed.

## Evidence for each claim

| Claim | Evidence |
|---|---|
| Theorem 1, $`q=3`$, $`0\lt\beta\lt1`$ | proof in the paper; reviewed by an AI (ANS-800); for $`d=2`$ also in an earlier record [D]; edges for $`d\le14`$ in `check_exact.py`; `check_numeric.py`, `check_near_boundary.py` |
| Theorem 1, $`q\ge4`$, not convex | proof in the paper; reviewed by an AI (ANS-800), one step replaced afterwards, its argument checked in ANS-813; Lean (`PottsNonconvex.lean`, statements reviewed in ANS-813); for $`(q,d)=(4,2)`$ also in an earlier record [H] and in ANS-761; `check_exact.py`, `check_numeric.py` |
| Theorem 1, $`\beta=0`$, $`d\ge q-1`$ | proof in the paper; reviewed by an AI (ANS-800); a consequence of [D]; `check_numeric.py` |
| Theorem 2 and its corollary | proof in the paper; reviewed by an AI (ANS-800); the inequality for the counts in `check_exact.py` |
| Literature | limited search, see Section 6 |

## Reproduction

Python 3 with numpy and scipy. In the folder `data`:

```sh
sh ../programs/run_all.sh out
diff -r out logs
```

This takes about half a minute, with one process. The residuals in `check_numeric.txt` and `check_near_boundary.txt` may differ in the last digits with other versions of numpy and scipy.

## Files

- `programs/check_exact.py`: checks with rational arithmetic
- `programs/check_numeric.py`: search for product measures with a given output
- `programs/check_near_boundary.py`: the same for q = 3 close to the boundary and for small β
- `programs/run_all.sh`: runs all checks
- `data/logs/`: the outputs
- `lean/`: the Lean proof of Proposition 3.1, with its own README
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
