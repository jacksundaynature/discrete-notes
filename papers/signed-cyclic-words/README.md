# AMR-2026-067: Cyclic words of odd integers under a sign-driven rule: stopping time and numbers of start words

A cyclic word of $\ell$ odd integers changes by $u_n\to u_n+\operatorname{sgn}u_{n+1}-\operatorname{sgn}u_n$, all entries at once. If the absolute value of the sum is less than $\ell$, all entries are $\pm1$ after finitely many steps. The text gives a sharp bound for this time and counts the start words of a given final word in several cases: if only entries of one sign are larger than $1$ in absolute value; if the final word has only one minus sign; if no run of equal signs vanishes; if exactly one pair of runs is lost; and, for every number of lost pairs, which gives the number of all start words. The last three are generating functions; the last one is the trace of a product of simple operators. For any number of vanishing runs, the final word is determined by the ends and the totals of the runs of the start word.

The text is [paper.md](paper.md).

## Review status

Written by an AI system (Claude). Another AI system (Codex) reviewed four notes from which the text is made (reports ANS-643, ANS-644, ANS-647 and ANS-650) and parts of version 1 of the text itself (report ANS-645), see Section 14 of the paper. The reports found all proofs correct, for two theorems of Section 9 after a clarification that is made in the text. Not peer reviewed. No human has checked it. Theorem 3.1 and Lemma 2.1 are also proved in Lean (part (b) of the lemma since version 3); nothing else is checked in Lean. Novelty is not claimed.

## Evidence for each claim

| Claim | Evidence |
|---|---|
| Lemma 2.1 (tokens, conversions, all excess is used) | proof; reviewed by an AI (ANS-643); proved in Lean (`lean/`; part (b) since version 3, not reviewed) |
| Theorem 3.1 (time) | proof; reviewed by an AI (ANS-643); proved in Lean (`lean/`); `check_basic.py`, `check_family.py` |
| Propositions 4.1 and 4.2 | proof; reviewed by an AI (ANS-643); `check_basic.py`. The factors in 4.1 coincide with numbers known for the TASEP |
| Theorems 5.1 and 6.1, Corollary 6.2 | proof; reviewed by an AI (ANS-643, for the corollary ANS-645); `check_runs.py` for the theorems |
| Theorems 7.1 and 7.3, Lemma 7.2, Corollaries 7.4 and 7.5 | proof; reviewed by an AI (ANS-644); `check_one.py`, `check_algebra.py` |
| Theorem 8.1 (the order of the reductions does not matter) | proof; reviewed by an AI (ANS-645); `check_order.py`, `check_order_random.py` |
| Lemma 9.1, Theorems 9.2 to 9.5, Corollary 9.6 (all start words) | proof; reviewed by an AI (ANS-647, and ANS-650 for the clarification); `check_count.py`, `check_cm.py` |
| Theorem 10.1, Corollary 10.2, Theorem 10.3, Lemmas 10.4 and 10.5 (the trace, the denominator, the q-secant numbers) | proof; reviewed by an AI (ANS-650); `check_trace.py`, `check_basis.py` |
| Literature | limited search, see Section 13 |

## Reproduction

Python 3.9 or later; `check_algebra.py` and `check_basis.py` need sympy, the other programs only the standard library. In the folder `data`:

```sh
sh ../programs/run_all.sh out
diff -r out logs
```

This takes about 40 seconds on a laptop, with one process.

## Files

- `programs/words.py`: the rule and common functions
- `programs/check_basic.py`: Sections 2 to 4
- `programs/check_family.py`: equality in Theorem 3.1
- `programs/check_runs.py`: Sections 5 and 6
- `programs/check_one.py`: Section 7
- `programs/check_algebra.py`: identities in Section 7
- `programs/check_order.py`, `programs/check_order_random.py`: Section 8
- `programs/blocks.py`: the formulas of Section 9
- `programs/check_count.py`, `programs/check_cm.py`: Section 9
- `programs/check_trace.py`, `programs/check_basis.py`: Section 10
- `lean/`: the Lean proof of Lemma 2.1 and Theorem 3.1
- `data/logs/`: the outputs
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
