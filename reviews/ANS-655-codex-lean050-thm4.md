# ANS-655 — Confirmation review

Items **1–5 are CORRECT**. Item **6 contains one minor factual error about block sizes**, with a direct textual repair. I found no mathematical gap in the requested proof routes.

References below are relative to the frozen paper folder; Lean filenames refer to `lean/Theorem4/Bars050T4/`. As requested, I did **not** build Lean. Compilation and axiom reports are supplied evidence, not independently reproduced here.

1. **Definitions — CORRECT.**

   The eleven relevant declaration bodies, including the definitions and the three transpose lemmas, are textually identical to those in `lean/BarPackings.lean`. The added `open Classical in` before `transpose_count` restores the classical context already active in the original.

   `Basic.lean:31–114` matches `paper.md:13`: the first coordinate is the row; horizontal bars have length `a`, vertical bars length `b`; the three disjointness fields cover every pair of bars. `IsMaximal` says every possible additional bar meets a covered cell, exactly the required maximality condition. `square` contains the specified \(N\times N\) cells. Transposition exchanges coordinates, orientations and lengths.

2. **Statements — CORRECT.**

   `Theorem45.lean:30–31,78–79` and `Theorem34.lean:327–328,384–385` quantify over every maximal packing, every integer corner and every natural side length. Their orientations are respectively `Packing 4 5` and `Packing 3 4`.

   The count is precisely the cardinality of the covered cells inside the square. Its connection to the indicator used in the proof is established by `ty_ne_zero_iff` and `count_S` (`Basic.lean:558–564,821–828`).

   Exact division gives
   \[
   \frac{9000}{21000}=\frac37,\qquad
   \frac{785016}{21000}=\frac{32709}{875},
   \]
   \[
   \frac{3360000}{6240000}=\frac7{13},\qquad
   \frac{137294400}{6240000}=\frac{28603}{1300}.
   \]
   Thus both integer and real forms are the requested bounds. The hypotheses are nonvacuous: tiling every row by consecutive horizontal bars gives a fully covered maximal packing for either pair.

3. **All states are checked — CORRECT.**

   `Alist` explicitly enumerates the permitted previous types and current labels (`Cert45.lean:106–110`). The equalities `alist1`, `alist2` (`1618–1660`) and their four-row counterparts (`Cert34A.lean:10–33`) identify this enumeration with the listed states.

   `Good.mem_alist` and `Good4.mem_alist` derive membership directly from the actual labelling rules (`Basic.lean:145–174`; `Theorem34.lean:44–75`). They use finitely many actual predecessor cells, without assuming any separate infinite-continuation result. The actual successor is also proved to belong to `next`.

   The step checks reject missing `F` entries; the defaults used elsewhere do not silently replace a missing required state value. Consequently, checking every listed state and successor is a sound replacement for the paper’s continuation argument.

4. **Legal columns and `zr` — CORRECT.**

   The finer label records the actual vertical-bar offset. `cty_vf` recovers the cell type, and `vok_vf` proves the required consecutive-offset conditions (`Basic.lean:715–767`). `good_lab` then applies the finite three-row column checks (`769–778`).

   For four rows, `vf_zero` implies emptiness, while `col_meet` follows directly from vertical maximality (`Theorem34.lean:258–272`). Hence:

   - With \(b=4\), four consecutive empty cells are impossible.
   - With \(b=3\), either three-cell subwindow is forbidden; four empty cells are forbidden as well.

   These are exactly the relevant clauses of `zr` (`Cert34Data.lean:36–46`), proved in `zr_vf` and supplied to `good4_lab` (`Theorem34.lean:274–312`). Kind 2 correctly applies this argument to the transposed packing, whose vertical length is \(3\). No extra maximality hypothesis is missing.

5. **Empty runs — CORRECT.**

   `lab` selects the nearest covered cell strictly to the left: if its distance is \(m+1\), the empty cell receives label \(m+1\) (`Basic.lean:518–556`).

   For an empty cell at column \(c\), maximality supplies a covered cell among columns \(c-a+1,\ldots,c\). Since the current cell is empty, that covered cell lies strictly to its left, proving that the label exists and is at most \(a-1\). This is formalized by `empty_run` and `lab_e'` (`577–595`).

   The preceding covered cell may belong to either orientation. In particular, `lab_row` explicitly handles a vertical predecessor (`662–667`) and increments labels through consecutive empty cells (`668–702`). This agrees with Section 6 and `check_pair.py:54–63`.

6. **Text — WRONG in one minor numerical detail; otherwise CORRECT.**

   `paper.md:415` says the kernel checks run **“in blocks of at most 3,000 steps.”** Four blocks actually contain **3,025** steps: `c1_34_29`, `c1_34_36`, `c1_34_39` and `c1_34_40` (`Cert34K1.lean:26,40,46,48`). Each checks 55 predecessor states against 55 successors. I independently reproduced these counts.

   **Repair:** replace “at most 3,000 steps” with **“at most 3,025 steps.”** This changes no proof.

   Otherwise, Section 12 (`405–419`), the sentence after Theorem 4 (`30`), the status note (`5`) and the paper README (`18,39`) accurately describe the formalized bounds and the three route differences. Section 12 explicitly excludes both the definition of \(d(a,b)\) and the limiting density argument from Lean, and says the upper and lower bounds are not combined into one Lean theorem. The frozen review-status statements describe the status preceding this review. Build-time and memory figures were not remeasured.

**Executed verification.** Both supplied table checkers printed `equal` and exited 0. An independent finite enumeration from disjoint vertical bars reproduced the listed state sets and the following counts:

| Pair | Kind | Legal columns | States | Steps |
|---|---:|---:|---:|---:|
| (4,5) | 1 | 113 | 1,861 | 19,576 |
| (4,5) | 2 | 112 | 2,758 | 25,770 |
| (3,4) | 1 | 451 | 6,981 | 111,010 |
| (3,4) | 2 | 442 | 12,839 | 163,505 |

Every enumerated state had positive indegree, confirming that continuation pruning removes none. Exact arithmetic also reproduced both boundary constants. These are finite computational checks; the general conclusions in items 1–5 rest on the source arguments reviewed above.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about version 5 of [AMR-2026-050](../papers/two-length-bar-packings/paper.md), that is, the Lean proof of Theorem 4 in `lean/Theorem4` and the passages of the text that describe it; the line numbers are those of version 5. The correction that it asks for, the size of the largest blocks of steps, was made in version 6, in Section 12 and in `lean/Theorem4/README.md`. Apart from this number only the statements about the review status were changed after the report, and the Lean files are unchanged. These changes were not reviewed. The program written by the reviewer for the count of the states and steps is not included. The request number in the title was replaced; nothing else was changed. SHA-256 of the original report: `63264da345432f4e5fd1a03879ddc7beefbb404ede4aacef0ba4ed76abb8bc78`.
