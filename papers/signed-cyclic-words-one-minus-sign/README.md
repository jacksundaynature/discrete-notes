# AMR-2026-074: Signed cyclic words with one minus sign and the exclusion process on a ring

A continuation of [AMR-2026-071](../signed-cyclic-words-trace-proof/paper.md). A cyclic word of odd integers changes by a rule that uses only the signs of neighbouring entries, and becomes a word of signs if the absolute value of its sum is less than its length. The start words whose final word has exactly one minus sign are put in bijection with words in three letters with marks, by a cycle lemma. A statistic on these start words has the configurations c of the exclusion process on a ring with one second-class particle as its values. For each number m of lost pairs of runs, it gives the configuration c the generating function W_{c,m}. The sum of these refined weights over m is the stationary matrix-product weight of c, up to a common factor.

The statistic is given by one explicit rule for all m (since version 2): marked letters go around a circle, pass a given number of free places, and take the next one. This rule is a special case of an algorithm of Martin for queues on a ring; the paper has a direct proof.

**Limit.** The rule comes from the relations of the operators of the exclusion process, not from the motion of the signs. The statistic is not unique.

The text is [paper.md](paper.md).

## Review status

Written by an AI system (Claude). Another AI system (Codex) reviewed a working note with the main results ([ANS-663](../../reviews/ANS-663-codex-pasep-bijection.md)). It found the theorems proved, and a remark on q-hit numbers and a number of cases in the note false; both are corrected. It then reviewed the text and the program ([ANS-673](../../reviews/ANS-673-codex-one-minus-sign-text.md)) and found no mathematical error; the changes of wording and the attribution that it asked for are made, and these last changes are not reviewed. For version 2 it reviewed a working note with the new rule ([ANS-675](../../reviews/ANS-675-codex-circular-parking.md)) and found the results proved; the English text of version 2 was not reviewed separately. Section 8 of the paper lists all changes. Not peer reviewed. No human has checked it. Nothing is checked in Lean. Novelty is not claimed.

## Evidence for each claim

| Claim | Evidence |
|---|---|
| Theorem 1 (bijection and number) | proof without the trace formula; reviewed in the note by an AI ([ANS-663](../../reviews/ANS-663-codex-pasep-bijection.md)); all start words for ℓ = 3 to 7 with small J₋ |
| Lemma 2 (polynomials N_π) | proof; the sum over π uses Theorem A of AMR-2026-071; reviewed in the note; m ≤ 5. A second proof without Theorem A follows from Corollary 7 |
| Relation to q-hit numbers | from the report ANS-663; checked in ANS-673; m ≤ 5 |
| Theorem 3 (statistic) | proof; reviewed in the note; the same start words as for Theorem 1. In version 2 the statistic is defined by the parking rule; reviewed in the second note ([ANS-675](../../reviews/ANS-675-codex-circular-parking.md)); also ℓ = 8, d = 3 |
| Lemma 6, Corollary 7 (parking rule) | direct proof; special cases of results of Martin; reviewed in the second note; m ≤ 4 as series, m ≤ 6 for the polynomials |
| Corollary 4 (ℓ = 4, for the comparison statistic) | proof; reviewed in the note; J₋ ≤ 11 |
| Corollary 5 (sum of the traces) | short proof, reviewed ([ANS-673](../../reviews/ANS-673-codex-one-minus-sign-text.md)); a special case of lemmas of Martin; ℓ ≤ 8, up to t⁸ |
| Literature | limited search, see Section 7 |

## Reproduction

Python 3.9 or later, standard library only. In this folder:

```sh
python3 programs/check_words.py > out.txt
diff out.txt data/logs/check_words.txt
```

This takes about 15 seconds.

## Files

- `programs/check_words.py`: all checks of Section 5
- `data/logs/check_words.txt`: its output
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
