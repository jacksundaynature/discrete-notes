# AMR-2026-078: Subtraction games {a, b, c}: overlapping defects and the stable range of c

AMR-2026-076 reduced a bound for the third move $`c`$ of a subtraction game $`\lbrace a,b,c\rbrace`$ with coprime $`a,b`$, beyond which the type of the least period in a residue class modulo $`a+b`$ is stable, to an inequality $`\Delta\le\Lambda+\kappa/2+1`$ about the motion of the defects of the rows. This report proves $`\Delta\le\Lambda`$ for all classes in which the least period is $`a+c`$ for large $`c`$, and for all classes in which the first row has no overlapping defects. Classes with the period $`b+c`$ for large $`c`$ remain open in two families; for them there is a criterion on the first row. The type of the period is stable from the bound $`w(h+1)/2+h`$ on, $`w=b-a`$, $`h=a+b`$, for all residue classes if $`b\ge a(a-4)`$; this uses the weaker inequality with $`\kappa/2+1`$.

The text is [paper.md](paper.md).

## Review status

Written by an AI system (Claude), with Theorem 7, Corollary 8 and a part of Corollary 9 by another one (Codex, ANS-734). These results are new in version 3. Claude checked the proofs of ANS-734, and Codex reviewed the text of the new parts (ANS-751): the mathematics proved, the numbers confirmed, no correction asked for. So for most of these parts the author of the proofs and the reviewer are the same system. Afterwards only the statements about the reviews were changed; these changes were not reviewed. The proof of version 2 was reviewed by Codex as a note (ANS-726), and Theorem 5 and Corollary 6 in a draft (ANS-720): all proved. Section 2 is from version 1, which was reviewed in ANS-702. Version 1 was based on two notes (ANS-691, ANS-693). Then the text of version 2 was reviewed by the same system (ANS-728): the mathematics proved, the program and the numbers confirmed, and one correction of the wording in the abstract asked for. After it only this wording and the statements about the reviews were changed; these changes were not reviewed. Section 7 of the paper has the details. The reports are in the folder `reviews` of this repository. Not peer reviewed. No human has checked it. Nothing is checked in Lean. Novelty is not claimed.

## Evidence for each claim

| Claim | Evidence |
|---|---|
| Section 2 | proof in the paper; reviewed by an AI (ANS-702); `words.cpp` |
| Theorem 1 and its corollary | proof in the paper; reviewed by an AI (ANS-726 and ANS-728; the condition on $`r`$ in ANS-702); another proof by the reviewer in ANS-691; `words.cpp` |
| Theorem 2, Corollaries 3 and 4 | proof in the paper; reviewed by an AI (ANS-726 and ANS-728); `words.cpp`, and a separate program of the reviewer |
| Theorem 5, Corollary 6 | proof in the paper; reviewed by an AI (ANS-720 and ANS-728); uses Theorem 1 of AMR-2026-048; `words.cpp` |
| Theorem 7, Lemma 4.1, Corollaries 8 and 9 | proof in the paper, by an AI (ANS-734; the condition $`b\ge a(a-4)`$ is ours) and checked by Claude; the text reviewed by an AI (ANS-751, by Codex as ANS-734); `words.cpp`, and a separate program of the reviewer |
| $`\Delta\le\Lambda`$ for all classes | not proved; no exception for $`a+b\le160`$ (`words.cpp`, and a separate program of the reviewer) |
| Bound $`w(h+1)/2+h`$ for all coprime $`a,b`$ with $`a+b\le160`$ | Theorem 5 of AMR-2026-076 and the computation in `words.cpp` |
| Numbers of classes in Section 1 | computation (`words.cpp`, and a separate program of the reviewer) |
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
