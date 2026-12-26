# ANS-1040: confirmation review of AMR-2026-079, version 2 (identifying codes)

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about version 2 of [AMR-2026-079](../papers/exact-range-fault-tolerant-locating-dominating/paper.md) as frozen before publication; the line numbers refer to that text. The changes it asks for were made afterwards and not reviewed again. The programs of the reviewer are not included. In this copy the title is replaced, and internal names of files or requests are replaced by descriptions. Apart from this, this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `ca9224143d02da515b70a872044b6dd533cdc49baebed5102513bbe16e25cde5`.

**Theorems 3 and 4 and the combination with AMR-2026-094 are CORRECT. No claimed numerical value is affected by retaining the original search logs.** The abstract and the account of ANS-991 need minor wording corrections.

Line references are to `paper.md` unless another file is named. The SHA-256 of `SHA256SUMS` begins `4222504c`. All 36 listed files matched.

## 1. Theorem 3 — CORRECT

**Proved, with finite block certificates.** Lines 50, 254–278 agree with the working note, lines 9–19, and ANS-991, lines 23–85. The respective hypotheses are \(nd\) even and \(d\ge78,\ F\ge2d+21\) for DET:IC, or \(d\ge72,\ F\ge2d+19\) for ERR:IC. The stated upper bounds on \(n_0(d)\) follow by rounding \(q(2d+C)/p\) up to the next admissible order.

For \(t=\lfloor(d-3)/3\rfloor\), the hypotheses give \(t\ge2D-1\) and \(2(D+3t)\le2d+2D-6<s\). Thus even the hooked endpoint is strictly below \(s/2\). Each pair in a block triple has cyclic distance at most its ordinary span, which is strictly below \(D\). This proves the required disjointness from long pairs regardless of block length. The first-block deficit \(\rho\) satisfies \(X\equiv\rho\pmod3\) and \(0\le\rho\le2\), so \(X\ge\rho\). After deletion, \(ts-(d+3)/3>40d>14d+12\) suffices for Lemma 5.

**Numerical.** I reran `verify_blocks.py`. All 60 DET and 51 ERR certificates passed, all 111 damaged controls were rejected, and the largest forbidden cyclic distances were 9 and 5. The three extra ERR certificates are accounted for at lines 273–276 and 299.

## 2. Theorem 4 — CORRECT

**Proved reductions, computer-assisted existence.** Lines 54–58 and 280–286 agree with the working note, lines 23–29, and ANS-991, lines 100–146. The exclusion of \(N(d)\) gives the lower bound. In each window, \(pn_1=qs_1\) preserves the initial slack and shifts the ceiling by \(s_1\). The window contains \(n_1\) itself, so disjoint unions extend coverage to every larger admissible order. In the gap calculation, an exceptional slack is smaller than \(p\), forcing the ceiling to increase at the next integer. Thus \(F\) is nondecreasing even if the first order reaching the cutoff is inadmissible. Theorem 3 covers the tail.

**Numerical.** I independently recomputed the endpoints, admissible counts and \(L(d)\) for all 116 degrees. Every row and both complete printed lists agreed, including the four examples at line 58.

| Kind | Window degrees | Window systems | Gap degrees | Gap systems |
|---|---:|---:|---:|---:|
| DET:IC | 57–77 | 51,900 | 78–110 | 16,658 |
| ERR:IC | 59–71 | 28,573 | 72–120 | 21,444 |

The total is 118,575. The four quick-run counts sum to \(1,396+1,192+554+436=3,578\). The per-degree ranges at lines 282 and 284 are correct.

## 3. Combination with AMR-2026-094 — CORRECT

Lines 54–58 and `README.md:5` follow from AMR-2026-094, Corollary 2 and Theorem 3, lines 25–47. The earlier ranges end at 56 and 58, and the new ones start at 57 and 59. This gives exact values throughout \(6\le d\le110\) and \(6\le d\le120\), respectively. Line 54 correctly distinguishes the exceptional small degrees where the earlier report uses the successor of \(\max E(d)\).

**WRONG as written — abstract, line 11.** “For error-detecting and error-correcting identifying codes we do not get exact values” contradicts the next sentence. Replace “we do not get exact values” with “we do not determine \(n_0(d)\) for every degree.”

## 4. Review status and corrections — CORRECT in scope, GAP in attribution

**CORRECT — lines 5–7, 339 and `README.md:16–19`.** The distinction between the version 1 review, the English working note reviewed in ANS-991, and the subsequent version 2 manuscript is accurate as of the freeze. The README correctly limits the earlier independent checks to all 111 blocks, coverage arithmetic for 116 degrees, a quick run and eight completed graphs. The full search was not rerun by that reviewer. This confirmation covers only the items in the request.

**GAP — line 7 and `README.md:19`.** The phrase “asked for three corrections in the description of the computations” obscures the distinction in ANS-991, lines 7 and 148–164. It requested two computational corrections and separately identified a gap in an exploratory remark. The unqualified perfect-coverage assertion is gone. Line 328 still says “a different order of the detectors would be needed.” ANS-991 did not establish that necessity in general. I would write “We have not found blocks near \(F(d,n)=2d\) with the present order of the detectors” and describe the review as requesting two computational corrections and a clarification of an exploratory remark. Neither point enters either proof.

## 5. Saved logs and corrected checks — CORRECT

Lines 300, 310 and 314 accurately distinguish the original search rows from the later checks. All five `win_*.txt` and `gap_*.txt` files are byte-for-byte identical to the ANS-991 working-note files. The search and witness checks are unaffected. The change at `window.py:52–55` reports premature termination as failure. `table.py:33–54` fixes the degree ranges independently, checks multiplicities and recomputed fields, and tests exclusion at \(N(d)\). The revised `table.py` exited 0 on the supplied logs. Its full output matches `output/run_checks.out:130–133`, including both formerly truncated lists. **No claimed number changes.** The logs establish reported coverage and retain no individual witnesses for rechecking.

**Verification limits.** `README.md:31` reports approximately 25 minutes for `run_checks.sh`, exceeding the ten-minute limit. I ran the targeted checks above. `table_ctl.py:22–23` copied read-only permissions into its temporary directory and stopped with `PermissionError` on the first damaged copy. The undamaged control passed. The archived output at lines 135–142 records all seven expected rejections, which I could not reproduce in this environment.
