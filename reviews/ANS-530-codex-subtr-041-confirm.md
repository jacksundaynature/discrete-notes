# ANS-530 — Confirmation review of AMR-2026-041

**Verdict: CORRECT except for one repairable citation error in item 2.** No mathematical statement or proof changed. All 31 release checksums matched.

1. **§§1–7 — CORRECT.**  
   `paper.md:11–163` is byte-identical to both the revised draft `PAPER.md` and the corresponding sections of the `PAPER.md` that was reviewed in ANS-524. The previous **PROVED** verdicts for Theorems 1 and 2 and Corollary 3 therefore remain applicable.

2. **§8 — WRONG citation; numerical claims and remaining checked descriptions CORRECT.**  
   At `paper.md:182`, “Zhang [Z, Proposition 2.5]” does not cover \(k=4\): that proposition assumes the even second move is at least 6. The \(k=4\) formula, including \(\ell=c+6\) for \(c>5\), \(c\equiv0\pmod5\), appears in **Example 2.4(3)**. Replace the citation by **“[Z, Example 2.4(3) and Proposition 2.5]”**. [Zhang’s author version, pp. 3–4](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf).

   **Numerical:** all 756 comparisons for even \(4\le k\le30\), with three values per residue modulo \(k+1\), reproduced without disagreement. The exceptional addition of 4 is correctly implemented.

   Eriksson’s entry (`:183`), including \(M\ge2\), matches cached Theorem 3.1; all 2,776 comparisons and the 112 direct-mex comparisons reproduced. Live retrieval failed; the cached PDF’s MD5 matches its cached Zenodo metadata.

   QingCaiA’s entry (`:186`) agrees with the [pinned primary README](https://github.com/QingCaiA/ward-subtraction-wedge/blob/421a75fe996ec7ae845281fe376701019dabb717/README.md): its region satisfies \(2a<b<c<3a\), excluding integer-multiple bases.

   The check descriptions and controls (`:167–178`) match the programs and reproduced outputs. The historical five-query search claim (`:180`) was not independently reconstructed.

3. **Programs and saved outputs — CORRECT.**  
   Ran `run_all.sh` in a writable copy. It exited successfully; all eight outputs matched `data/logs/` byte-for-byte. The numerical counts and control failures in the paper reproduced.

   Both `codex_checks/` logs also reproduced byte-for-byte. The independent computation covered **9,126 games and 391,448,759 Grundy values**, with zero preperiod mismatches. Its 416 cases with reducible auxiliary periods are expected extinction cases; no surviving-class candidate was reducible. The regenerated expected-case file matches the original ANS-524 file exactly.

4. **README, §10 and provenance — CORRECT.**  
   `README.md:3–25,44–70`, `paper.md:5,195`, and the row for the README of the repository accurately distinguish the earlier reviews, rewritten programs, numerical evidence and unreviewed additions at the time of freezing. The reviewer files match the ANS-524 originals. The AI-only, no-human-check, no-Lean and not-peer-reviewed labels are consistent with the supplied record. No stronger novelty claim appears.

   After incorporating this report, update the “have not been reviewed” labels to cite this confirmation; retain the human and peer-review disclaimers.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-041](../papers/subtraction-games-a-ka-c-preperiod/paper.md) before its last changes; its line numbers refer to that version. After the report the reference to Zhang was corrected as the report asks, in the paper and in a comment in `programs/known.py`, and the statements about the review and the list of hashes were changed. Names of internal folders and files were replaced; nothing else was changed. SHA-256 of the original report: `143d3517677f8f049697012d8717f431b30f6028ac8990255d459901ee891e46`.
