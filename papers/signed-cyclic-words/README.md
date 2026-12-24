# AMR-2026-067: Cyclic words of odd integers under a sign-driven rule: stopping time and numbers of start words

A cyclic word of $\ell$ odd integers changes by $u_n\to u_n+\operatorname{sgn}u_{n+1}-\operatorname{sgn}u_n$, all entries at once. If the absolute value of the sum is less than $\ell$, all entries are $\pm1$ after finitely many steps. The text gives a sharp bound for this time and counts the start words of a given final word in several cases: if only entries of one sign are larger than $1$ in absolute value; if the final word has only one minus sign; if no run of equal signs vanishes; and if exactly one pair of runs is lost. The last two are generating functions and count all start words if $\ell\le2\rho+3$, where $\rho$ is the number of runs of each sign in the final word. For any number of vanishing runs, the final word is determined by the ends and the totals of the runs of the start word.

**Not in this text:** the number of all start words in general.

The text is [paper.md](paper.md).

## Review status

Written by an AI system (Claude). Another AI system (Codex) reviewed two notes from which the text is made (reports ANS-643 and ANS-644) and parts of the text itself (report ANS-645), see Section 11 of the paper. The reports found all proofs correct. Not peer reviewed. No human has checked it. Nothing is checked in Lean. Novelty is not claimed.

## Evidence for each claim

| Claim | Evidence |
|---|---|
| Theorem 3.1 (time) | proof; reviewed by an AI (ANS-643); `check_basic.py`, `check_family.py` |
| Propositions 4.1 and 4.2 | proof; reviewed by an AI (ANS-643); `check_basic.py`. The factors in 4.1 coincide with numbers known for the TASEP |
| Theorems 5.1 and 6.1, Corollary 6.2 | proof; reviewed by an AI (ANS-643, for the corollary ANS-645); `check_runs.py` for the theorems |
| Theorems 7.1 and 7.3, Lemma 7.2, Corollaries 7.4 and 7.5 | proof; reviewed by an AI (ANS-644); `check_one.py`, `check_algebra.py` |
| Theorem 8.1 (the order of the reductions does not matter) | proof; reviewed by an AI (ANS-645); `check_order.py`, `check_order_random.py` |
| Literature | limited search, see Section 10 |

## Reproduction

Python 3.9 or later; `check_algebra.py` needs sympy, the other programs only the standard library. In the folder `data`:

```sh
sh ../programs/run_all.sh out
diff -r out logs
```

This takes about half a minute on a laptop, with one process.

## Files

- `programs/words.py`: the rule and common functions
- `programs/check_basic.py`: Sections 2 to 4
- `programs/check_family.py`: equality in Theorem 3.1
- `programs/check_runs.py`: Sections 5 and 6
- `programs/check_one.py`: Section 7
- `programs/check_algebra.py`: identities in Section 7
- `programs/check_order.py`, `programs/check_order_random.py`: Section 8
- `data/logs/`: the outputs
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
