# AMR-2026-074: Signed cyclic words with one minus sign and the exclusion process on a ring

A continuation of [AMR-2026-071](../signed-cyclic-words-trace-proof/paper.md). A cyclic word of odd integers changes by a rule that uses only the signs of neighbouring entries, and becomes a word of signs if the absolute value of its sum is less than its length. The start words whose final word has exactly one minus sign are put in bijection with words in three letters with marks, by a cycle lemma. A statistic on these start words has the configurations c of the exclusion process on a ring with one second-class particle as its values. For each number m of lost pairs of runs, it gives the configuration c the generating function W_{c,m}. The sum of these refined weights over m is the stationary matrix-product weight of c, up to a common factor.

**Limit.** For m ≤ 1 the statistic is explicit. For m ≥ 2 it uses a finite table that is chosen only so that the numbers agree. It is not a natural correspondence.

The text is [paper.md](paper.md).

## Review status

Written by an AI system (Claude). Another AI system (Codex) reviewed a working note with the main results ([ANS-663](../../reviews/ANS-663-codex-pasep-bijection.md)). It found the theorems proved, and a remark on q-hit numbers and a number of cases in the note false; both are corrected. It then reviewed the text and the program ([ANS-673](../../reviews/ANS-673-codex-one-minus-sign-text.md)) and found no mathematical error; the changes of wording and the attribution that it asked for are made, and these last changes are not reviewed. Section 8 of the paper lists all changes. Not peer reviewed. No human has checked it. Nothing is checked in Lean. Novelty is not claimed.

## Evidence for each claim

| Claim | Evidence |
|---|---|
| Theorem 1 (bijection and number) | proof without the trace formula; reviewed in the note by an AI ([ANS-663](../../reviews/ANS-663-codex-pasep-bijection.md)); all start words for ℓ = 3 to 7 with small J₋ |
| Lemma 2 (polynomials N_π) | proof; the sum over π uses Theorem A of AMR-2026-071; reviewed in the note; m ≤ 5 |
| Relation to q-hit numbers | from the report ANS-663; checked in ANS-673; m ≤ 5 |
| Theorem 3 (statistic) | proof; reviewed in the note; the same start words as for Theorem 1. For m ≥ 2 the table is a choice |
| Corollary 4 (ℓ = 4) | proof; reviewed in the note; J₋ ≤ 11 |
| Corollary 5 (sum of the traces) | short proof, reviewed ([ANS-673](../../reviews/ANS-673-codex-one-minus-sign-text.md)); a special case of lemmas of Martin; ℓ ≤ 8, up to t⁸ |
| Literature | limited search, see Section 7 |

## Reproduction

Python 3.9 or later, standard library only. In this folder:

```sh
python3 programs/check_words.py > out.txt
diff out.txt data/logs/check_words.txt
```

This takes a few seconds.

## Files

- `programs/check_words.py`: all checks of Section 5
- `data/logs/check_words.txt`: its output
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
