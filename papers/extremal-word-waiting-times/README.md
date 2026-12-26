# AMR-2026-082: Extremal waiting times for words: pairs, sets, and words with a given number of ones

Letters are drawn independently, and we wait until one word of a given set first appears as a block. The report determines the pairs of words of the same length with the largest expected time, gives the order of magnitude of the maximum for sets of any size, and, for a coin with any bias, determines the slowest words with a given number of ones if the word has enough zeros.

The text is [paper.md](paper.md). Version 1.

## Review status

Written by AI systems, Claude and Codex. Theorem 4 for two ones is by Codex (ANS-705). Codex reviewed a working note (ANS-707) and the English text (ANS-714) and found all theorems proved. The reviews were not blind. The changes after ANS-714 are listed in Section 8 of the text and were not reviewed. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim | Label | Evidence | Found by | Checked again by |
|---|---|---|---|---|
| Proposition 1 | proof, short; the inequality is known (Section 7) | Section 2 | Claude | [ANS-707](../../reviews/ANS-707-codex-word-sets-waiting.md) |
| Theorem 2 (pairs) | proof; for two letters and lengths 3 to 5 one case by enumeration | Section 3, `check.py`, `check_cases.py` | Claude | ANS-707, with separate programs |
| Theorem 3, upper bounds and the sizes s_j | proof | Section 4, `check.py` | Claude | ANS-707 |
| Theorem 3, lower bound (2.1) for all s | proof | Section 4 | Codex (ANS-707) | Claude; [ANS-714](../../reviews/ANS-714-codex-word-times-confirm.md) |
| Theorem 4 for r = 2 | proof | Section 5; the original proof is in [ANS-705](../../reviews/ANS-705-codex-research-process.md) | Codex | Claude, with the separate program `weight.py`; ANS-714 |
| Theorem 4 for r ≥ 3 | proof | Section 5, `weight.py`, `weight_cases.py` | Claude | ANS-714, with a separate program |
| Observation 5 (sets of three words) | computation in a finite range; conjecture in general | `triples.py` | Claude | program run again in ANS-707 and ANS-714 |
| Literature | limited search; one relevant paper could be read only in the abstract | Section 7 | | ANS-707, ANS-714 |

## Reproduction

Python 3.9 or later, standard library only.

```sh
sh programs/run_all.sh OUT
```

`OUT` is the absolute path of a new folder. The command takes less than a minute, runs one program after the other, and compares the outputs with `programs/output/`. It prints `ALL OK` and ends with exit status 0 only if all checks succeed and all outputs are the same.

## Files

- `programs/`: `check.py`, `check_cases.py`, `weight.py`, `weight_cases.py`, `triples.py`, and `run_all.sh`
- `programs/output/`: the saved outputs
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
