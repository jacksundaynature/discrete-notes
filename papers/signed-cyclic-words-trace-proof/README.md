# AMR-2026-071: Signed cyclic words: a direct proof of the trace formula, and permutations with an alternating part

A continuation of [AMR-2026-067](../signed-cyclic-words/paper.md). There the number of start words with a given final word, for a rule on cyclic words of odd integers, was found as the trace of a product of simple operators. Here this formula is proved directly, for all numbers of lost pairs of runs at once, by a trace over stacks of remaining excess. The numbers $c_m(d)$ of AMR-2026-067 are shown to count permutations with an increasing and an alternating part by a pattern, and these permutations describe the start entries before a certain first place that have as many changes of the sign as possible.

The text is [paper.md](paper.md).

## Review status

Written by an AI system (Claude). Another AI system (Codex) reviewed the four notes from which the text is made (reports [ANS-651](../../reviews/ANS-651-codex-note40.md) and [ANS-657](../../reviews/ANS-657-codex-signed-words-5.md)) and then the results of the text and their proofs, Sections 1 to 8 (report [ANS-659](../../reviews/ANS-659-codex-traceproof-paper.md)). It found all proofs correct. Section 11 of the paper lists what has not been reviewed. Not peer reviewed. No human has checked it. Nothing is checked in Lean. Novelty is not claimed; several parts are known results or special cases of them.

## Evidence for each claim

| Claim | Evidence |
|---|---|
| Theorem A (trace formula), Lemmas 2.1, 3.1, 4.1, 4.2, 5.1 and Section 6 | proof; reviewed by an AI ([ANS-659](../../reviews/ANS-659-codex-traceproof-paper.md); the notes by [ANS-651](../../reviews/ANS-651-codex-note40.md) and [ANS-657](../../reviews/ANS-657-codex-signed-words-5.md)); `check_formula.py`, `check_stacks.py`, `check_cut.py`, `check_recursion.py`, `check_inverse.py`, `check_states.py`. Section 6 is not tested by a program |
| Lemma 5.2 | known (Atakishiyev, Klimyk); short proof; `check_inverse.py`, `check_known.py` |
| Theorem B, Lemmas 7.1 to 7.3 | proof; reviewed by an AI ([ANS-659](../../reviews/ANS-659-codex-traceproof-paper.md); the notes by [ANS-657](../../reviews/ANS-657-codex-signed-words-5.md)); `check_perm.py`. For b=0 the second part is a theorem of Chebikin |
| Lemma 7.4 and the moments in Section 7.4 | special cases of known results (Josuat-Vergès); short proof; `check_known.py` |
| Theorem C | proof; reviewed by an AI ([ANS-659](../../reviews/ANS-659-codex-traceproof-paper.md); the note by [ANS-657](../../reviews/ANS-657-codex-signed-words-5.md)); `check_perm.py`, `check_rule.py` |
| Literature | limited search, see Section 10 |

## Reproduction

Python 3.9 or later with sympy. In the folder `data`:

```sh
sh ../programs/run_all.sh out
diff -r out logs
```

This takes about 30 seconds on a laptop, with one process.

## Files

- `programs/stack.py`: stacks with a sign and their operators
- `programs/check_formula.py`: Theorem A against an enumeration
- `programs/check_stacks.py`: Section 2
- `programs/check_cut.py`: Section 3
- `programs/check_recursion.py`, `programs/check_inverse.py`: Sections 4 and 5
- `programs/check_states.py`: equation (8)
- `programs/check_perm.py`: Section 7
- `programs/check_rule.py`: Section 8
- `programs/check_known.py`: agreement with known formulas
- `data/logs/`: the outputs
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
