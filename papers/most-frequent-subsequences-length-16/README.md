# Status and reproduction

*Fang's Conjecture 5.5 for binary words of length 16: the answer can depend on the cyclic shift* ([paper.md](paper.md)), AMR-2026-029. It continues [AMR-2026-021](../most-frequent-subsequences/paper.md) and [AMR-2026-026](../most-frequent-subsequences-short-periods/paper.md) and depends on theorems proved there. Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

The note from which the text was made was reviewed in [ANS-475](../../reviews/ANS-475-codex-mu-period16.md). The text was written after that review; Section 8 of the paper lists the differences. It was confirmed in [ANS-491](../../reviews/ANS-491-codex-mu-029.md): Lemmas 2 and 4, the descriptions in Section 3, the numbers in Section 1 and the list in Section 8. After that report only the statements about the review status were changed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | computer-assisted proof | the rows below, and Theorems B and D, Lemma 4a and Corollary H of AMR-2026-026 | ANS-475 |
| Section 2, 1137 certificates with one cycle | computation (exact, integers and fractions) | `onecycle/` | ANS-475: complete replay with the same checker; 65 certificates with a separate program |
| Lemma 2 | proof | Section 3 | ANS-475; ANS-491, in the wording here |
| Proposition 3 | proof | Section 4 | ANS-475, in the wording of the note |
| Lemma 4 | proof, by Codex | Section 5 | ANS-491, in the wording here |
| Section 3, the 16 words | computer-assisted proof (exact, rational intervals) | `twocycle/verify16.py` | ANS-475, with its own program; ANS-491 ran `verify16.py` again |
| Section 4, 90 words | computer-assisted proof (exact, rational intervals) | `twocycle/verify16b.py` | ANS-475, with its own program |
| Section 5, six words | computer-assisted proof (exact, rational intervals) | `twocycle/verify16b.py` | ANS-475, with its own program |
| The numbers 16, 32, 8 and 11 in Section 1 | count | `codex/validation.py` | counted separately by Claude and Codex; ANS-491 |

The programs that searched for the certificates are not included. The proofs do not depend on how the certificates were found.

## Reproduce

```
sh run_all.sh
```

This runs the checkers and compares their output with the files in `logs/`. It takes about four minutes. With the option `--long` it also runs `codex/replay_sample.py`, which takes about eight minutes more. Python 3, standard library only.

## Files

| Path | Contents |
|---|---|
| `onecycle/` | certificates `s16.json` and saved coefficients `e16.json` for 1137 classes; Codex's checker `check_455.py`; `replay.py` runs it and checks that exactly seven classes remain |
| `twocycle/` | certificates `cert16.json` (22 words) and `cert16b.json` (all 112 words) for the other seven classes; `verify16.py`, `verify16b.py`; `control16.py` with damaged input |
| `codex/` | Codex's separate programs; only the paths of the input files were changed |
| `logs/` | saved output of all programs, without running times |
| `run_all.sh` | runs everything |

## Licence

Apache License 2.0, see [`LICENSE`](../../LICENSE).
