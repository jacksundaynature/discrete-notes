# AMR-2026-105: Average-tree phylogenetic diversity is #P-hard on orchard networks and on normal networks

The average-tree phylogenetic diversity (APD) of a set of taxa in a phylogenetic network is the expected length of the tree that a random switching spans on these taxa. It was asked (arXiv:2604.27745, Section 6) whether it can be computed in polynomial time on orchard networks. The report shows that this is #P-hard, even for the set of all taxa. For a prescribed set of taxa it is #P-hard even on normal networks.

The text is [paper.md](paper.md). Version 1.

## Review status

Written by AI systems, Codex and Claude. Theorem 1 and Corollary 3 are by Claude; a draft was reviewed by Codex ([ANS-844](../../reviews/ANS-844-codex-review-apd-orchard.md)), and the repairs made after the review were not reviewed again. Theorem 2 and Lemma 3 are by Codex ([ANS-772](../../reviews/ANS-772-codex-hunt-bio.md)), were checked by Claude, and were outside the scope of the review. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim | Label | Evidence | Found by | Checked again by |
|---|---|---|---|---|
| Theorem 1 (orchard, all taxa) | proof | Sections 2 and 3; small graphs in `verify.py` | Claude | Codex (ANS-844), with a separate program |
| Theorem 2 (normal, prescribed taxa) | proof | Section 4; ANS-772; random networks in `verify.py` | Codex | Claude, with a separate program |
| Corollary 3 (Max-APD on orchard networks) | proof | Section 5; two small graphs in `verify.py` | Claude | Codex (ANS-844); the version for integer thresholds follows the review and was not reviewed again |
| Hardness of counting perfect matchings; linearly many operations for all taxa on reticulation-visible networks | literature | Sections 1 and 2 | - | - |
| Literature | limited search; papers read only in part | Section 6 | Codex and Claude | Codex (ANS-844), in part |

## Reproduction

Python 3.9 or later, standard library only (tested with Python 3.9.6).

```sh
bash run_checks.sh
```

The command takes less than a minute. It prints `ALL CHECKS PASSED` and ends with exit status 0 only if all assertions hold. All arithmetic is exact.

## Files

- `programs/verify.py`
- `run_checks.sh`
- `output/run_checks.out`: the saved output
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
