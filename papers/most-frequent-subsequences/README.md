# AMR-2026-021: status and reproduction

*The most frequent subsequence of a periodic word: a growth-rate formula, the bound μ₂ ≤ 1.5268, and a counterexample to a conjecture of Fang* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

The present text was reviewed in [ANS-440](../../reviews/ANS-440-codex-mu-paper-confirm.md): the mathematics is correct, and two changes of wording were asked for and made. The changes made after that review are listed at the end of Section 9 of the paper.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | proof, with repairs by Codex | Section 2 | ANS-399 (repairs), ANS-418 |
| Propositions 2 and 3 | proof | Section 3 | ANS-399, ANS-418 (Proposition 2) |
| Section 4, both bounds in every row | computation (exact, integers) | `check.py`, `certs/` | see the last column of the table in the paper |
| Corollary 4 (μ₂ ≤ 1.5268) | computer-assisted proof (exact, integers) | Proposition 2; `check.py`, `certs/up_p32.json` | ANS-418, with its own program `codex_checks/check_p32.py` |
| (F1), (F2), (F3) in Section 5.1 | computation (exact, rational intervals) | `conj55/verify55.py`, `conj55/cert55.json` | ANS-418, with its own program `codex_checks/check55_independent.py`; ANS-440: the text agrees with `verify55.py`, which was run again |
| Lemmas A and B | proof, from (F1) to (F3) | Section 5.2 | ANS-418; ANS-440 for the rewritten Lemma B |
| Lemma C | proof, by Codex (ANS-418) | Section 5.2, condensed by Claude; `codex_checks/check_transfer.py` compares (5) with direct counts | ANS-418; ANS-440 for the condensed text |
| Theorem 5 (Conjecture 5.5 of Fang is false) | computer-assisted proof | Section 5.3, from the facts and lemmas above | ANS-418, for an earlier wording |
| Section 5.4 | observation from exact counts, not used in any proof | `observations.py`, `observations.log` | not checked again, except the deficits for r = 0, 1 (ANS-418) |

The second integer program that Section 6 mentions, and the tests of its control, are not included.

The comments and messages in `conj55/verify55.py` and `conj55/control55.py` were translated into English after the reviews. A comparison of the syntax trees, in which only the translated strings (11 and 10) were masked, showed no other difference from the reviewed files (SHA-256 `8497ea8df133719b294413362b23dfcaeeb28b0d6bfd3128ee9dfe209d463e2c` and `257498ecb4305ed619228b3b05c848f26f2e2dfd620c7eccf3b89e0195137240`).

## Reproduce

Python 3, standard library only. All programs together take less than a minute.

```
python3 check.py --controls certs/*.json | cmp - check.log
(cd conj55 && (python3 verify55.py; python3 control55.py) | cmp - verify55.log)
python3 observations.py | cmp - observations.log
cd codex_checks
python3 check_p32.py              # the three outputs are in run.log
python3 check55_independent.py
python3 check_transfer.py
```

## Files

| Path | Contents |
|---|---|
| `check.py`, `check.log` | checker for all certificates of Section 4, with damaged inputs as controls; saved output |
| `certs/up_*.json`, `certs/lo_*.json` | certificates for upper and lower bounds; `*_codex.json` were made by Codex for ANS-399; `up_p15.json` is an earlier, weaker certificate that the table does not use |
| `conj55/` | certificate and checker for (F1) to (F3), controls, saved output |
| `codex_checks/` | the programs written by Codex for ANS-418 (only the path of the input file was changed), their inputs and saved output |
| `observations.py`, `observations.log` | exact counts for the table of Section 5.4 and the deficits below it; saved output |
| `prior.log` | the DataCite queries of Section 8 with their results |

## Licence

Apache License 2.0, see [`LICENSE`](../../LICENSE).
