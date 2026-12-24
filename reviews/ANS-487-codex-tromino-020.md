**REQ-487 — Confirmation review of paper 020**

**Verdict: CORRECT on all requested items.** The paper accurately states the results established in ANS-467 and ANS-481, incorporates the repaired uniqueness argument, and correctly restricts the \(16/27\) minimum to vertical period \(9\). Both new remarks in Section 6 are valid.

Line references below refer to the frozen `paper.md` and `README.md`. This confirmation uses the previous exhaustive verification for the large \(m=3\) certificate; that enumeration was not repeated here.

| Requested item | Location in `paper.md` | Verdict |
|---|---|---|
| Uniform \(m=3\) bound \((24/41)N^2-47N\) | Lines 19–25, 171–221 | **CORRECT** |
| Uniform \(m=4\) bound \((8/17)N^2-46N\) | Lines 27–33, 275–281 | **CORRECT** |
| Periodic occupancy uniqueness, including the SAT-free repair | Lines 45–47, 289–300 | **CORRECT** |
| Uncountably many bar placements covering the same set | Lines 302–311 | **CORRECT** |
| Corrected status of \(16/27\) | Lines 329–357 | **CORRECT** |
| Finite modifications invalidate unrestricted occupancy uniqueness | Line 313 | **CORRECT — PROVED** |
| Local agreement with an image of \(X\) at almost every position | Line 315 | **CORRECT — PROVED**, using the established finite computations |
| Literature paragraph concerning \(m=4\) | Lines 375–377 | **CORRECT** as a bounded search report |
| README reproduction commands | Lines 28–38 | **CORRECT** for the three commands executed below |

**Agreement with the previous reports.** The boundary constants are transcribed correctly. For \(m=3\), the displayed error constant satisfies
\[
\frac{87\,588\,279\,852}{1\,889\,280\,000}<47.
\]
For \(m=4\),
\[
\frac{492272}{10880}=\frac{30767}{680}<46,
\]
exactly matching ANS-481. Both estimates apply uniformly to every translated square, without periodicity or existence of a density limit.

Theorem 4 distinguishes uniqueness of the **covered set** under the periodicity hypothesis from nonuniqueness of the bar placements. Section 6 correctly describes the repaired argument: sound deletions of incompatible labelled windows on \(17\times17\) window positions, occupying \(22\times22\) cells. It does not rely on unsupported SAT answers.

Theorem 5 correctly states
\[
\rho_1=1,\qquad \rho_h=\frac35\ (2\le h\le8),\qquad
\rho_9=\frac{16}{27},
\]
with no horizontal period assumed. Line 357 explicitly distinguishes the period-\(9\) minimum from the smaller unrestricted minimum \(24/41\).

**Finite modifications: proof of the new remark.** Choose a horizontal or vertical three-cell bar \(B\) containing an originally empty cell. Remove every original bar meeting \(B\), then insert \(B\). Let \(F\) be the union of the cells of the removed bars; this is finite.

Every subsequently addable bar must meet \(F\). Otherwise it would avoid every bar of the original packing and would already have been addable there, contradicting original maximality. Since subsequently inserted bars are disjoint, each uses a distinct cell of \(F\). Thus the completion process terminates after finitely many additions and produces a maximal packing.

Its covered set \(Y\) differs from \(X\) only finitely, and differs nontrivially because the selected originally empty cell remains covered by \(B\). Therefore its density remains \(24/41\).

Finally, any two full-rank periodic subsets of \(\mathbb Z^2\) have a common full-rank period lattice: intersect their finite-index period sublattices. Their symmetric difference is periodic under that intersection, so it is either empty or infinite. Consequently \(Y\) cannot be a translate of a rotated or reflected copy of \(X\). This proves line 313.

**Almost-everywhere local agreement: proof of the new remark.** Write \(\chi\) for the covered-cell indicator and suppose that
\[
\sum_{q\in Q_N}\chi(q)=\frac{24}{41}N^2+o(N^2)
\]
for the stated growing squares. Formula (3), including its uniform boundary estimate, gives
\[
\sum_{q\in Q_N}R[q]
=
1\,889\,280\,000
\left(\sum_{q\in Q_N}\chi(q)-\frac{24}{41}N^2\right)
+O(N)
=o(N^2).
\]
Because \(R[q]\) is a nonnegative integer, the number of positions with \(R[q]>0\) is \(o(N^2)\).

For any fixed finite set of offsets, the number of positions whose corresponding neighbourhood meets a positive-\(R\) position is also \(o(N^2)\). Translating \(Q_N\) by a fixed offset changes only \(O(N)\) positions.

To make the required neighbourhood explicit, fix \(k\) and put \(t=\max(k,9)\). It suffices that every window origin in
\[
q+\{-4,-3,\ldots,t+3\}^{2}
\]
has \(R=0\). Every \(9\times9\) subwindow of the \(t\times t\) cell block then has the surrounding \(22\times22\) region needed for the exclusion in step 3. Hence each belongs to one of the 328 image patterns. Step 4 propagates a single compatible image and phase across the connected array of these subwindows. The whole block, and therefore its \(k\times k\) subwindow, agrees with an image of \(X\).

Only \(o(N^2)\) positions fail this fixed-neighbourhood condition. This proves line 315. The statement is local for each fixed \(k\); the matching image and phase may depend on the position. It does not assert agreement with one global translate outside a density-zero set.

**Literature paragraph.** Lines 375–377 accurately reflect ANS-481: no earlier \(m=4\) settlement was located in the inspected sources and bounded searches, Walzer’s thesis remained unavailable, and novelty was not established. The paper preserves these limitations and expressly declines a novelty claim. This confirmation checked the attribution against ANS-481; it did not conduct a new literature search.

**Fresh reproduction results — NUMERICAL, exact finite checks.** I executed these README commands from `programs`; all completed with exit status zero:

```sh
python3 verify_pattern82.py
python3 check_uniqueness.py ../data/zero_windows.txt
python3 check_m4.py ../data/certificate_8_17.txt
```

| Check | Observed result |
|---|---|
| \(24/41\) construction | 16 bars covering 48 of 82 residues; correct and maximal |
| Construction controls | All 164 single-letter mutations rejected; step 58 rejected |
| Equality-window list | 2,446 labelled windows |
| Covered patterns, sizes 6 through 9 | 306, 376, 422, 472 |
| Image families | Four disjoint families, each with 82 patterns |
| Adjacency | Unique neighbour in the same family in every direction |
| Extra patterns | All 144 patterns, in 18 symmetry classes, excluded |
| Positive control | None of the 82 tested patterns of \(X\) excluded |
| Frame check | Expected frame recovered; no overlapping frame translations |
| \(m=4\) certificate | 2,241,993 windows; minimum 0; 15,716 equalities; zero violations |
| \(m=4\) periodic identity | Passed for all nine tested periodic packings |
| \(m=4\) controls | Increased constant: 15,716 violations; changed record: 8 violations |

I also checked all **25 SHA-256 entries** in the README against the frozen files: **zero mismatches**.

No mathematical correction is required within the requested scope.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-020](../papers/maximal-bar-packings/paper.md) before its last changes; its line numbers refer to that version. After the report only the statements about the review status in the paper and its README were changed. Version 2 added a Lean proof of Theorem 1 and Theorem 4 (b), and version 3 one of the bound 27/47 of Section 7, with the passages on them, which this report does not cover. The report above is unchanged. SHA-256 of the original report: `76c14ace265d8fd160d519e4021aff584b1c777e45f9edf6d445304f09f2bb3c`.
