# AMR-2026-078: Subtraction games {a, b, c}: overlapping defects and the stable range of c

AMR-2026-076 reduced a bound for the third move $`c`$ of a subtraction game $`\lbrace a,b,c\rbrace`$ with coprime $`a,b`$, beyond which the type of the least period in a residue class modulo $`a+b`$ is stable, to an inequality $`\Delta\le\Lambda+\kappa/2+1`$ about the motion of the defects of the rows. This report proves $`\Delta\le\Lambda`$ if the first row has no overlapping defects, and gives criteria for the other classes. The general case is open.

The text is [paper.md](paper.md).

## Review status

Written by an AI system (Claude). Two earlier notes were reviewed by another AI system (Codex) in ANS-691 and ANS-693. An error in the proof of one lemma that ANS-693 had accepted was found later. It is corrected in the text, and Theorem 4 is weaker than in the note. This text was reviewed by the same system in ANS-702: all lemmas, theorems and corollaries proved, among them the corrected lemma, and one sentence on the tests to be corrected. The three reports are in the folder `reviews` of this repository. After ANS-702 only this sentence and the statements about the reviews were changed; these changes were not reviewed. Section 7 of the paper has the details. Not peer reviewed. No human has checked it. Nothing is checked in Lean. Novelty is not claimed.

## Evidence for each claim

| Claim | Evidence |
|---|---|
| Theorem 1 and its corollary | proof in the paper; reviewed by an AI (ANS-702); another proof by the reviewer in ANS-691; `words.cpp` |
| Theorem 2, Corollaries 3 and 5 | proof in the paper; reviewed by an AI (ANS-702, and ANS-693 for the note); `words.cpp` |
| Theorem 4, Corollary 6 | proof in the paper, with the corrected Lemma 4.2; reviewed by an AI (ANS-702); `words.cpp` |
| $`\Delta\le\Lambda`$ for all classes | not proved; no exception for $`a+b\le160`$ (`words.cpp`, and a separate program of the reviewer) |
| Bound $`w(h+1)/2+h`$ for all coprime $`a,b`$ with $`a+b\le160`$ | Theorem 5 of AMR-2026-076 and the computation in `words.cpp` |
| Numbers of classes in Section 1 | computation |
| Literature | limited search, see Section 6 |

## Reproduction

A C++17 compiler. In the folder `data`:

```sh
sh ../programs/run_all.sh out
diff -r out logs
```

This takes less than a minute on a laptop, with one process.

## Files

- `programs/words.cpp`: all checks and counts
- `programs/run_all.sh`: runs it for the four ranges
- `data/logs/`: the outputs
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
