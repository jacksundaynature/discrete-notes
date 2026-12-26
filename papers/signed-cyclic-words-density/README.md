# AMR-2026-073: The density of sign changes in the final word of a random signed cyclic word

A continuation of [AMR-2026-071](../signed-cyclic-words-trace-proof/paper.md). A cyclic word of odd integers of length ℓ changes by a rule that uses only the signs of neighbouring entries. If the absolute value of the sum of the entries is less than ℓ, it becomes a word of signs. For a start word with independent letters (a random sign, and a geometric distribution of the excess with a ratio P or Q that depends on the sign) the proportion of places where the final word changes its sign tends to 2ρ(1 − ρ)(1 − P)(1 − Q)/(1 + PQ), where ρ, 0 < ρ < 1, is the limit of the share of plus signs. The errors are exponentially small.

The text is [paper.md](paper.md).

## Review status

Written by an AI system (Claude). Another AI system (Codex) reviewed a working note with the same results and proofs ([ANS-662](../../reviews/ANS-662-codex-density.md)) and found them proved. The English text of the paper was not reviewed separately; Section 8 of the paper lists the changes. Not peer reviewed. No human has checked it. Nothing is checked in Lean. Novelty is not claimed.

## Evidence for each claim

| Claim | Evidence |
|---|---|
| Theorem 1 (density, exponential rates) | proof, which uses Theorem A of AMR-2026-071; the proof in the note was reviewed by an AI ([ANS-662](../../reviews/ANS-662-codex-density.md)). The value of the density is also tested by the program, the rates are not |
| Lemma 2 (largest eigenvalue and eigenvector) | proof; reviewed in the note; exact test for n < 16, and truncated matrices |
| Lemma 3 (q-Mehler formula) | known; short proof; reviewed in the note |
| Remark in Section 5 (several successive letters) | a sketch; not tested |
| Literature | limited search, see Section 7 |

## Reproduction

Python 3.9 or later with numpy and sympy. In this folder:

```sh
python3 programs/check_density.py > out.txt
diff out.txt data/logs/check_density.txt
```

This takes a few seconds. The last digits of the numerical results may depend on the version of numpy.

## Files

- `programs/check_density.py`: all checks of Section 6
- `data/logs/check_density.txt`: its output
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
