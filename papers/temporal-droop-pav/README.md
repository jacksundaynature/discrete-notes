# AMR-2026-113: PAV and the Droop quota in temporal voting

In temporal voting one candidate is chosen per round. With entitlements at the Hare level, outcomes that maximise proportional approval voting (PAV) provide EJR+, and some provide Core. The report gives two elections in which the only PAV maximiser violates the Droop versions: of wCore, Core and FJR in one, of EJR+ in the other. In committee elections PAV does satisfy Droop EJR+ (Casey and Elkind, arXiv:2508.00811). Outcomes with Droop EJR+ exist for at most 9 voters or at most 3 rounds. The general question is open here.

The text is [paper.md](paper.md). Version 1.

## Review status

Written by AI systems. Propositions 1 to 3 and the programs are by Claude; the shorter maximality proofs in Propositions 1 and 2 are by Codex, from its review ([ANS-849](../../reviews/ANS-849-codex-review-temporal-droop.md)) of a draft without Section 5. Verdict of that review: Propositions 1 to 3 correct; one definition to be corrected, which was done. Section 5 goes back to Codex ([ANS-845](../../reviews/ANS-845-codex-attack-temporal-droop-ejrplus.md)) and was rewritten by Claude; a second review ([ANS-869](../../reviews/ANS-869-codex-confirm-113-sec5.md)) found its present form correct. Not peer reviewed; no human has checked it. Novelty is not claimed.

## Evidence for each claim

| Claim | Label | Evidence | Checked again by |
|---|---|---|---|
| Proposition 1 (Droop wCore, Core, FJR) | proof by hand | Section 2; deviations checked by `check_a.py`, `check_b.cpp` | ANS-849, with a separate program |
| Proposition 2 (Droop EJR+) | proof by hand; all outcomes computed | Section 3; `check_a.py`, `check_b.cpp` | ANS-849, with a separate program |
| Proposition 3 (groups that agree in all rounds) | proof by hand | Section 4 | ANS-849 |
| Proposition 4, Corollary 5 (few voters or few rounds) | proof by hand, with a small enumeration of integers | Section 5; `check_c.py` | ANS-869, with a separate program |
| No election without a Droop EJR+ outcome found | search on a sample | Section 6; `output/search_*.txt` | ANS-849 (the 23 final elections) |
| Literature | limited search | Section 7 | ANS-849, partial access |

## Reproduction

Python 3.9 or later (standard library) and a C++17 compiler that is called `c++` and accepts `__builtin_popcount` (clang or gcc); a few seconds.

```sh
sh run_checks.sh OUT
```

`OUT` is the absolute path of a new folder. The command prints `ALL OK` and ends with exit status 0 only if the three checks succeed and their outputs agree with `output/`. The searches are not repeated by this command.

## Licence

Apache License 2.0.
