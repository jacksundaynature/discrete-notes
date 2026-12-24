# Status and reproduction

*When is the most frequent subsequence of a periodic word itself periodic? Fang's Conjecture 5.5 for short periods* ([paper.md](paper.md)), sequel to [AMR-2026-021](../most-frequent-subsequences/paper.md). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

The text was reviewed in [ANS-455](../../reviews/ANS-455-codex-mu-sequel-confirm.md), mainly Section 8.2, Lemma 4a and Corollary H; for the other results that report relies on the earlier ones. The mathematics is correct, and editorial changes were asked for and made. Section 12 of the paper lists the changes made after that review.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem A, Lemmas 1 to 3 | proof | Section 2 | ANS-438 |
| Lemma 4, Theorem B | proof; the uniform argument in Lemma 4 is by Codex | Sections 3 and 4 | ANS-438; ANS-448 for Lemma 4 with several cycles |
| Lemma 4a | proof, by Codex (ANS-448) | Section 5 | ANS-455, for the wording here |
| Theorem D | proof | Section 5 | ANS-448 |
| Theorem E (the conjecture fails for `0001011`) | computer-assisted proof (exact, in a cubic field) | Section 6; `period7/` | ANS-445, with its own program |
| Proposition G | computer-assisted proof (exact, rational intervals) | Section 7; `period12/` | ANS-448, with its own program |
| Section 8.1, 455 certificates | computation (exact, integers and fractions) | `census/` | the checker is Codex's (ANS-438); it is the only one that proves the claim |
| Section 8.2, 958 certificates | computation (exact, integers and fractions) | `census1415/`, with the same checker, run by Claude | ANS-455: class counts, and 129 of the certificates |
| Section 8.2, the word `00011001110011` | computer-assisted proof (exact, rational intervals) | `period14/` | ANS-455, with its own program |
| Corollary H | proof, from the results above | Section 8.3 | ANS-448 (length at most 13), ANS-455 (length at most 15) |
| Section 9, bounds for three and four letters | computer-assisted proof (exact, integers) | `k34/`, and Proposition 2 of AMR-2026-021 | ANS-438, with its own program |
| Numerical illustration at the end of Section 6 | observation, not used in any proof | the program is not included | nobody |

The programs that searched for the certificates are not included. The proofs do not depend on how the certificates were found.

The comments and messages in Claude's five programs (`k34/verify.py`, `census1415/replay.py`, `period7/verify7.py`, `period12/verify12.py`, `period14/verify14.py`) were translated into English after the reviews. A comparison of the syntax trees, in which only the translated strings (1, 7, 21, 19 and 19) were masked, showed no other difference from the reviewed files.

## Reproduce

```
sh run_all.sh
```

This runs every checker and compares its output with the files in `logs/`. It takes about three minutes. Python 3, standard library only, except that `period7/codex/check_independent.py` needs `sympy`; without it that one check is skipped.

## Files

| Path | Contents |
|---|---|
| `census/` | certificates for the 455 classes of length 2 to 13 (`c2_12.json`, `c13.json`), saved rational combinations, Codex's checker `check_455.py` and its replay |
| `census1415/` | certificates (`s14.json`, `s15.json`) and saved rational combinations (`e14.json`, `e15.json`) for the lengths 14 and 15; `replay.py` checks them and that no class is missing |
| `period7/`, `period12/`, `period14/` | certificates and Claude's checkers; in `codex/`, Codex's separate programs with their data |
| `k34/` | certificates for three and four letters, two checkers |
| `logs/` | saved output of all checkers |
| `run_all.sh` | runs everything |

`period12/codex/derive12.py` and `period14/codex/derive14.py` (both need `sympy`) produced the polynomial data that Codex's programs read; the programs check these data themselves. In the copies of Codex's programs only the paths of the input files were changed.

## Licence

Apache License 2.0, see [`LICENSE`](../../LICENSE).
