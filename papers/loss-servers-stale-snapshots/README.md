# AMR-2026-091: status and reproduction

*Routing to two loss servers by a stale snapshot: when it hurts and the best bias* ([paper.md](paper.md)). Two servers without waiting room, arrival rate $`\lambda`$, service rate $`\mu`$, and a snapshot of both servers that is renewed at rate $`\nu`$. Always using the server seen idle loses fewer jobs than a fair coin if and only if $`\nu(\nu+\mu)\gt\lambda\mu`$. The best rule among all rules that use only the snapshot is given in closed form. Produced by AI systems only. Not peer reviewed; no human has checked it. Novelty is not claimed.

**Lean proof (version 2, 2026-12-30).** Lean checks Theorem 2. It proves the optimal bias among all snapshot rules, including asymmetric rules. It also proves the threshold for always choosing the server shown idle in a mixed snapshot and the minimum loss formula in the stated range. Theorem 1 and Corollary 3 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Found by | Checked again by |
|---|---|---|---|---|
| Theorem 1 | proof | Sections 2 to 4 | Codex, [ANS-731](../../reviews/ANS-731-codex-research-information.md) | Claude, each step by hand; `verify.py` |
| Theorem 2, Corollary 3 | proof and [Lean proof](lean/README.md) (Theorem 2) | Sections 2 to 4 | Claude | Codex, [ANS-741](../../reviews/ANS-741-codex-loss-system-confirm.md); `verify.py` |
| Remarks and the case of rare snapshots | proof | Sections 1 and 5 | Claude | not reviewed |
| Section 6 and the table in Section 1 | computation | `verify.py` | Claude | separate programs of Codex, described in ANS-731 for Theorem 1 and in ANS-741 for Theorem 2 and Corollary 3 |
| Section 7 | limited search | sources named there | Claude and Codex | Codex, ANS-741; one sentence corrected as it asked, the correction not reviewed again |

## Reproduce

`bash run_checks.sh`. It needs Python 3, standard library only, runs one process and takes less than a minute. It ends with exit status 0 only if all checks succeed and the controls behave as stated. The output of our run is in `output/run_checks.out`. `SHA256SUMS` lists the other files of this folder; check it with `shasum -a 256 -c SHA256SUMS`.

The programs named in ANS-731 and ANS-741 are not included here.
