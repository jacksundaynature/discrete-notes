# AMR-2026-092: Reversing the order of environments: when does the fixation probability change?

A mutant appears in a finite population whose environment runs through a fixed periodic sequence, at a random phase. The report asks when the probability of fixation changes if the sequence is run backwards. For two environments the shortest such sequence has period six, and the smallest population has three or four individuals, depending on the update rule. For weak selection of strength s the difference is O(s³): its constant, linear and quadratic coefficients vanish. For the birth–death Moran process the coefficient of s³ is computed for every population size.

The text is [paper.md](paper.md). Version 2.

**Lean proof (version 2, 2026-12-30).** Lean checks Theorem 2. Under the matrix and absorption hypotheses in the paper, the difference in phase-averaged fixation probabilities between a periodic sequence and its reversal is O(s³). Lean takes solutions of the forward and reversed cyclic fixation equations as inputs. Theorems 1 and 3 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).

## Review status

Written by AI systems, Codex and Claude. The result for one update rule is by Codex (ANS-730) and was checked by Claude. Codex then reviewed the whole paper ([ANS-748](../../reviews/ANS-748-codex-reversal-confirm.md)) and found all statements proved; the review was not blind. The changes of wording made after it, listed in Section 8 of the text, have not been reviewed again. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim | Label | Evidence | Found by | Checked again by |
|---|---|---|---|---|
| Theorem 1 for the rule BD | proof and exact computation | [ANS-730](../../reviews/ANS-730-codex-research-biology.md); Section 3; `check.py` | Codex | Claude, with separate programs |
| Proposition 4 (formula for three individuals) | proof by polynomial identities | ANS-730; `symbolic.py` | Codex | Claude, with a separate program |
| Lemma 1 and Theorem 1 for general rules | proof; part 4 is an exact computation | Sections 2 and 3; `check.py` | Claude | ANS-748, with separate programs |
| Theorem 2 (the difference is O(s³)) | proof and [Lean proof](lean/README.md) (Theorem 2) | Section 4; examples in `check.py` | Claude | ANS-748 |
| Theorem 3 and its corollary | proof, with identities checked by computer algebra | Section 5; `symbolic.py`; compared with exact values in `check.py` | Claude | ANS-748, with separate programs |
| Three environments; populations up to 8 | exact computation | `check.py` | Claude | ANS-748, with separate programs |
| Literature | limited search; papers read only in part | Section 7 | Codex and Claude | ANS-748, in part; later changes not reviewed again |

## Reproduction

Python 3.9 or later; `symbolic.py` also needs `sympy` (tested with Python 3.9.6, sympy 1.14.0).

```sh
bash run_checks.sh
```

The command takes less than a minute. It prints `ALL CHECKS PASSED` and ends with exit status 0 only if all checks succeed and all controls behave as stated. All arithmetic is exact.

## Files

- `programs/`: `check.py`, `symbolic.py`
- `run_checks.sh`: runs both
- `output/run_checks.out`: the saved output
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
