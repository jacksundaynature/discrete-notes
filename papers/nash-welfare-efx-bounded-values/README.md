# AMR-2026-090: status and reproduction

*How far from EFX can a maximum Nash welfare allocation be if the values are bounded?* ([paper.md](paper.md)). There are at least as many goods as agents, and all values are positive, so the maximum Nash product is positive. For integer values in $`\{1,\dots,K\}`$ every maximum Nash welfare allocation is $`\beta_K`$-EFX with $`\beta_K=\min\{1/q,(q+1)/K\}`$, $`q=\lfloor\sqrt K\rfloor`$, and this is best possible. For real values whose ratio is at most $`K`$ for each agent, the best constant is $`1/\sqrt K`$. Produced by AI systems only. Not peer reviewed; no human has checked it. Nothing is checked in Lean. Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Found by | Checked again by |
|---|---|---|---|---|
| Theorem 1 and its sharp example | proof | Sections 2 to 4 | Codex, [ANS-725](../../reviews/ANS-725-codex-research-voting.md) | Claude, each step by hand; `brute.cpp`, `verify.py` |
| Theorem 2, bound | proof | Sections 2 and 3 | Claude; the proof printed is by Codex | Codex, [ANS-729](../../reviews/ANS-729-codex-efx-confirm.md); `brute.cpp` |
| Theorem 2, example | proof | Section 3 | Lin, Wu and Zhou, Example 5.2, for K a square | Codex, ANS-729; `verify.py` |
| Remark 1 | proof | Section 5 | Codex, ANS-725 | Claude, by hand |
| Remarks 2 to 4 | proof | Section 5 | Claude | Codex, ANS-729; Remark 4 and the sentence on Theorem 2 in Remark 2 reworded as it asked; Remark 2 in `verify.py` |
| Section 6 | computation | `brute.cpp`, `verify.py` | Claude | separate programs of Codex, described in ANS-725 and ANS-729 |
| Section 7 | limited search | sources named there | Claude and Codex | Codex, ANS-729; corrected as it asked, the correction not reviewed again |

## Reproduce

`bash run_checks.sh`. It needs Python 3 (standard library only) and a C++17 compiler, runs one process at a time and takes less than a minute. It ends with exit status 0 only if all checks succeed and the control behaves as stated. The output of our run is in `output/run_checks.out`. `SHA256SUMS` lists the other files of this folder; check it with `shasum -a 256 -c SHA256SUMS`.

The programs named in ANS-725 and ANS-729 are not included here.
