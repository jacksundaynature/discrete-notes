# Confirmation review of AMR-2026-051

**All five requested items are CORRECT.** The revised density argument is complete, the English proofs preserve the reviewed mathematics, the attribution is corrected, the shell harness runs from a read-only folder, and the stated graph invariants establish non-isomorphism.

All line references below refer to the submitted `paper.md` unless another file is named. All 54 entries in `SHA256SUMS` matched.

## 1. Proposition 3: windows to densities — CORRECT

**PROVED — lines 152–162.** The argument correctly handles graph balls, including the two vertex types in the hexagonal grid.

For the square, triangular and king grids, the coordinate distances from the origin are respectively
\[
|x|+|y|,\qquad
\max(|x|,|y|,|x+y|),\qquad
\max(|x|,|y|).
\]
For type-0 vertices of the hexagonal grid,
\[
d((0,0,0),(x,y,0))
=2\max(|x|,|y|,|x+y|).
\]
Indeed, two-step moves between type-0 vertices induce triangular-grid adjacency. These formulas give the asserted polygonal translation sets \(T_r\), with size \(\Theta(r^2)\) and boundary \(O(r)\) under every fixed translation.

The hexagonal normalization is also correct. The vertices \((t,0)\) and \((t,1)\) are adjacent, so their distances from the centre differ by at most one. Consequently,
\[
\bigl|B_r\triangle(T_r\times\{0,1\})\bigr|=O(r),
\qquad
|B_r|=2|T_r|+O(r).
\]
Thus the general formula \(|B_r|=q|T_r|+O(r)\) used at line 154 is justified.

Each detector occurs in at most \(wh\) translated windows. Only \(O(r)\) counted vertices lie outside \(B_r\), giving
\[
\sum_{t\in T_r}|p_t|
\le wh\,|S\cap B_r|+O(r).
\]
The overlap terms telescope, leaving \(O(r)\) bounded terms. Therefore
\[
Dwh\,|S\cap B_r|
\ge L|T_r|-O(r)
=\frac Lq|B_r|-O(r).
\]
Dividing and using \(N=qwh\) proves the stated **liminf** bound \(L/(DN)\). No density-limit assumption is needed.

## 2. English Sections 2 and 3, and sparse certificate tables — CORRECT

The English Sections 2 and 3 faithfully preserve the arguments in the working note `NOTE.md`, lines 13–48.

| Step | English location | Verdict |
|---|---|---|
| Edge condition (0), including absence of triangles | Line 43 | **CORRECT — PROVED.** |
| Classification into \(S_i,U_1,U_2\) | Line 45 | **CORRECT — PROVED.** |
| Structural implications (1)–(3) | Lines 47–51 | **CORRECT — PROVED.** |
| Counting relations (a)–(d) | Lines 55–58 | **CORRECT — PROVED.** |
| Weighted combination and \(18n/25\) bound | Lines 60–72 | **CORRECT — PROVED.** |
| Equality proportions \(4:3:6:6:6\) | Line 74 | **CORRECT — PROVED.** |
| The 22- and 50-vertex examples | Lines 78–91 | **CORRECT — exact finite verification.** |
| Preservation under coverings and connected cyclic covers | Lines 93–95 | **CORRECT — PROVED.** |
| Minimality of order 22, including \(n=18\) | Lines 97–105 | **CORRECT — PROVED.** |

I independently rechecked the algebra and covering argument. In particular, distinct vertices at distance two cannot project to the same vertex under a graph covering: local injectivity at their common neighbour excludes that possibility.

The printed 33 edges at lines 80–83 agree exactly with `cubic_graphs.json`. The subdivided cores described in the prose are \(K_4\) and the cube, respectively. Fresh checks also verified both codes directly from their closed detector neighbourhoods.

**CORRECT — line 146** explicitly states that unlisted certificate entries are zero. This matches the checker’s lookup convention.

All six data files are byte-identical to those submitted with that note; the previously reviewed certificate inequalities and periodic configurations therefore retain their original evidence.

## 3. Attribution, status and provenance — CORRECT

The requested corrections appear consistently in:

- the status paragraph and abstract, lines 5–9;
- Section 1, especially lines 22–26;
- Section 7, lines 206–214;
- provenance, lines 226–230;
- references, lines 236–238;
- `README.md`, lines 5, 13 and 20.

The refutation and prior existence of density-\(18/25\) cubic examples are correctly credited to trureturing. I retrieved [issue #19618](https://github.com/the-omega-institute/trureturing/issues/19618), which contains the \(50t\)-vertex, \(36t\)-detector construction and a prose proof, and [PR #19719](https://github.com/the-omega-institute/trureturing/pull/19719), which supplies the formal 50-vertex instance and was merged on October 21, 2026.

The draft correctly identifies its additional results as the universal finite cubic lower bound, minimum counterexample order 22, and four lattice minima. The statement at line 26 that the lower bound also establishes optimality of trureturing’s 36-detector code is valid: every code on its 50-vertex graph has at least 36 detectors. The [trureturing dossier](https://the-omega-institute.github.io/trureturing-mdbook/Problems/jean-seo-2022-cubic-error-detecting-identifying-code-density.html) records those optimality questions as unresolved by that earlier construction.

The unread journal version is disclosed explicitly, and “Conjecture 1” is consistently restricted to **arXiv v1**. Priority beyond the searched scope remains unverified; the draft appropriately makes no unconditional novelty claim.

## 4. Read-only execution of `run_checks.sh` — CORRECT

**NUMERICAL — successful fresh execution.** I copied the submitted tree into the designated working folder, preserving its read-only file and directory modes, and ran the unmodified script from `programs`. Its temporary-directory fallback activated successfully; temporary outputs remained inside the working folder.

Results:

- Exit status: **0**.
- Final output: **`ALL CHECKS PASSED`**.
- Elapsed time: **17.994 seconds**.
- Maximum child RSS: **79,347,712 bytes**, below 3 GB.
- Execution was single-threaded.

Both cubic checkers, the relation checker and the periodic-code checker passed. The certificate checks produced:

| Grid | Valid patterns | Minimum value | Required \(L\) | Corrupted-control minimum |
|---|---:|---:|---:|---:|
| Hexagonal | 4,393 | 486 | 486 | 164 |
| Square | 2,735,408 | 12,250 | 12,250 | −39,836 |
| Triangular | 204,488 | 448 | 448 | −1,492 |
| King | 257,774 | 1,750 | 1,750 | −11,748 |

Every corrupted certificate printed `FAILED`, as required. The previous read-only-output execution gap is resolved.

A preliminary attempt to impose an OS address-space limit failed with `ValueError: current limit exceeds maximum limit` before the script started. The successful run’s memory figure above is measured RSS, not an enforced address-space cap.

## 5. Non-isomorphism to trureturing’s graph — CORRECT

**PROVED from exact finite invariants — line 89.**

I retrieved the [public Lean file at commit `22d5dd12d61c4b6679e7f64f9f0bc44ff1c36b77`](https://github.com/the-omega-institute/trureturing/blob/22d5dd12d61c4b6679e7f64f9f0bc44ff1c36b77/D5/S3/Combinatorics/Graph/Domination/JeanSeoCubicErrorDetectingCode.lean) and parsed its `neighbors` table, lines 64–115. Its contents agree with the supplied local `J.lean`, apart from trailing newlines.

My separate program enumerated simple 4-cycles and computed all-pairs distances by breadth-first search. A second common-neighbour formula independently confirmed each 4-cycle count.

| Graph | Vertices | 4-cycles | Diameter | Pair attaining diameter |
|---|---:|---:|---:|---|
| trureturing Lean graph | 50 | 6 | 8 | \(13,31\) |
| Draft’s 50-vertex graph | 50 | 1 | 7 | \(2,48\) |
| Draft’s 22-vertex graph | 22 | 0 | 5 | \(7,13\) |

Thus the two 50-vertex graphs are non-isomorphic by either invariant. The 22-vertex graph is non-isomorphic to trureturing’s graph simply because their orders differ.

Reproduction evidence remains in the working folder as `run_checks.log`, `verify_graphs.py`, `graph_invariants.log` and `trureturing_pinned.lean`. No Lean compilation or exploratory optimization search was performed in this confirmation review.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text and the files of [AMR-2026-051](../papers/error-detecting-identifying-codes/paper.md) before the last changes of version 1. Version 2 added a Lean proof of Theorem 1, which this report does not cover; what follows here refers to version 1. After the report, only statements about the reviews and the checks were changed: in the status note, in Section 6 and in Section 9 of `paper.md`, and in `README.md`. The programs and data are unchanged, and the line numbers in the report are also those of the published `paper.md`, except for the last line of Section 9 and the lines after it, which moved down by one line. `NOTE.md` is the working note in Japanese to which [ANS-573](ANS-573-codex-detic.md) refers; it is not included. The programs of the review are not included. In this copy a request number and the names of internal folders were removed or replaced; nothing else was changed. SHA-256 of the original report: `690f81d85be6784c2de4ad2b6f015778f4c35e7e69dd3f5c85afe53c872a6906`.
