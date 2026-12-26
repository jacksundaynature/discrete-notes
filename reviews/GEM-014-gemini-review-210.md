# GEM-014: review of AMR-2026-210

> *Editorial note (2026-12-27; added on publication, not part of the report).* The report is by Google Gemini (model gemini-4-neon-high) and is about [AMR-2026-210](../papers/redundant-locating-dominating-square-grid/paper.md); the line numbers refer to the draft that it read. The wrong column of the table in Section 2 has been corrected since; the correct values were recomputed with a separate program. The reviewer's own programs (under `scratch/`) are not included. In this copy a title and this note are added. Nothing else was changed. SHA-256 of the original report: `3aba132d8f9358b133230fb7641b8681419ec3288370f016569b84b40d6a682b`.

GAP

### Summary of Overall Verdict

Every stated theorem, lemma, bound, and construction in `paper.md` is mathematically true, the lower-bound proof in Sections 1 and 3–5 is complete, and all numbers in Sections 6–7 and all supplied programs are verified. The overall verdict is **GAP** because the hand-verification table in Section 2 (lines 67–73), which serves as the paper's printed proof that the periodic tile satisfies equation (1) on `(1,-1)` diagonals, contains wrong numbers in its `(1,-1)` column: all four rows duplicate the `Cross` column instead of listing the actual `(1,-1)` counts. The tile itself is valid (all actual `(1,-1)` counts are at least 2), so the gap in the written proof of Section 2 (and hence the self-contained proof of the upper bounds in Theorems 1 and 2) is easily repaired.

---

### Assumed Quotations from External Sources

The following external quotations and attributions were assumed without checking the cited papers or online records:
- That Definitions 7–8 and Theorem 2 on lines 15–27 accurately quote Jean and Seo [1, pp. 2 and 4] (their mathematical equivalence was proved and checked independently under Lemma 1 rather than assumed).
- That [2, Theorem 1.1] uses the nonempty-signature convention for a single outside vertex (line 19).
- That Jean and Seo [1, Figure 15(c) and Theorem 20] and [2, p. 4] state the prior interval `[2/5, 7/16]` and upper-bound construction (lines 9, 56, 197).
- The bibliographic descriptions and literature-search statements in Section 8 (lines 195–201) and References (lines 207–214).

---

### Per-Claim and Per-Program Assessment

- **Lemma 1 (lines 29–37): CORRECT.**
  Checked by proof and by own program.
  The word-encoding proof on lines 35–37 is valid on every simple graph (finite or infinite, including disconnected graphs and isolated vertices). Checking all cases of `u != v`: if both `u, v in S`, both endpoints lie in `S cap ((H_v triangle H_u) cup {u, v})`; if `v in S` and `u not in S`, `S cap ((H_v triangle H_u) cup {u, v}) = (((N(v) cap S) triangle (N(u) cap S)) - {v}) cup {v}`, whether or not `u` and `v` are adjacent, so cardinality `>= 2` matches condition (ii) of [1, Theorem 2]; if `u, v not in S`, cardinality `>= 2` matches condition (iii); and `|S cap H_v| >= 2` matches condition (i) and nonemptiness of all outside signatures before and after single deletions (including for a single outside vertex). Independently verified exhaustively by own Python script on 29 simple graphs (empty graph, `K_1`, `K_2`, `P_3`, `C_3`, `C_4`, `K_4`, `K_2 + K_1`, `P_2 square P_3`, and 20 random 7-vertex graphs; 2,687 subsets total), finding exact agreement among Definitions 7–8, [1, Theorem 2], and equation (1).

- **Lemma 2 (lines 39–41): CORRECT.**
  Checked by proof.
  In `Z^2`, for adjacent sites `H_u cap H_v = {u, v}` so `(H_u triangle H_v) cup {u, v} = H_u cup H_v`, which inherits `>= 2` detectors from `H_u`. At axial distance 2, `|H_u cap H_v| = 1`, so `H_u - H_v` and `H_v - H_u` are disjoint and each contains `>= 1` detector, giving `>= 2`. At Manhattan distance `>= 3`, `H_u` and `H_v` are disjoint, giving `>= 4`. The only remaining pairs are diagonal corners of unit squares, where the two common neighbours cancel and leave the 6-site symmetric difference.

- **Section 2 construction and verification table (lines 54–74): WRONG (table on lines 67–73) / GAP (written verification of `(1,-1)` diagonals); tile itself is CORRECT.**
  Checked by proof, by own program, and by rerunning `programs/check.py`.
  - The 8x4 tile (lines 58–63) has `5 + 2 + 5 + 2 = 14` detectors in `32` positions (density `7/16`). Both our independent program (testing all displacements up to distance 4 and Deletion Definition 8 on periodic windows) and `programs/check.py` confirm the periodic tile is a valid RED:LD set in `Z^2`.
  - However, the `(1,-1)` column of the table on lines 69–72 is **WRONG** on every row: it is an exact duplicate of the `Cross` column.
  - Concrete counterexample: at `(i, j) = (2, 0)` with displacement `(1,-1)` (comparing `(2,0)` and `(3,-1) equiv (3,3)`), the symmetric difference of closed crosses is `{(2,0), (1,0), (2,1), (3,3), (4,3), (3,2)}`. Reading the tile gives bits `0 + 1 + 1 + 0 + 0 + 0 = 2`, whereas Row 0, column 2 of the `(1,-1)` column in `paper.md` (line 69) prints `4`.
  - Across all 4 rows (12 of 32 digits wrong):
    - Row 0: printed `22422232`, actual `(1,-1)` is `24224232`.
    - Row 1: printed `22222222`, actual `(1,-1)` is `22422324`.
    - Row 2: printed `22322242`, actual `(1,-1)` is `42322422`.
    - Row 3: printed `22222222`, actual `(1,-1)` is `23242242`.
  - Missing step to close the written proof in Section 2: replace the `(1,-1)` column with the four actual strings above (or observe that Row 1 equals Row 3, so the tile is invariant under vertical reflection `j -> -j mod 4`, which maps the `(1,1)` counts directly onto the `(1,-1)` counts with rows 1 and 3 swapped). Every actual `(1,-1)` entry is `>= 2`.

- **Lemma 3 (lines 95–120): CORRECT.**
  Checked by proof, by own program, and by rerunning `programs/check.py`.
  All six orbits of central corner subsets under `D_4` are covered, the required values `14 - 6k + 4h` (`14, 8, 2, 6, 0, -2`) are exact, every term in `P` is nonnegative (`(1-a) + b(1-c) >= 0`, `2xy >= 0`, `xbz >= 0`), and the disjoint charging arguments in all six cases (lines 115–120) were checked term-by-term by hand and are airtight. Independently verified by own program on all `4,096` subsets of the 12-site window (all `2,099` admissible patterns satisfy `(3)` with nonnegative slack).

- **Section 4: Cancellation, identity (4), periodic lower bound, and torus lifting/descent (lines 122–143): CORRECT.**
  Checked by proof, by own program, and by rerunning `programs/check.py`.
  - Translation cancellation: in the displayed orientation (`a=(0,0), b=(1,0), c=(1,1), d=(0,1), x=(0,-1), y=(1,-1), p=(-1,0), t=(0,2)`), shifting `x(1-a+b+y)` by `(0,1)` yields `a(1-d+c+b)`, and shifting `xbc` by `(-1,1)` yields `pdt`. Both shifts transform equivariantly under `D_4`, so summing `T` over all unit squares in any rectangular period cancels identically to 0 (also verified by own program on 70 random tori of sizes `1x1` through `7x9`).
  - Identity (4): `sum a = 2k`, `sum ab = sum ad`, `sum ac = 4h`, and `sum pdt = sum xbz` (via reflection in the line through `a, c`), giving `6k - 14 - 4h + P = 8k - 14 + sum T` with the six `P`-coefficients `(1, -1, 1, -1, 1, 1)`. Independently verified on all `4,096` bit assignments of the 12-site window.
  - Periodic lower bound (line 139): each detector appears in 4 central unit squares with multiplicity, yielding `32 |S_period| >= 14 M`, i.e. `|S_period| >= 7M/16`.
  - Torus lifting (line 141): for `m, n >= 3`, projection maps each closed cross bijectively and maps adjacent or diagonal pairs to distinct vertices; lifting each distinguishing detector (endpoint to endpoint, otherwise uniquely to the single cross containing it) produces distinct distinguishing lifts, verifying Lemma 2 for the lifted periodic set and giving `|S| >= ceil(7mn/16)`.
  - Torus descent and `8x4` counterexample (line 143): for `8 | m, n`, any pair at torus distance 1 or 2 lifts along a shortest path so the union of its two crosses has coordinate span `max - min <= 4` (at most 5 consecutive integers, which project injectively mod `m` and mod `n` since `m, n >= 8`); pairs at distance `>= 3` have disjoint crosses. On `C_8 square C_4`, `(0,1)` and `(0,3)` are both outside the tile's detector set and both have open-neighbourhood signature `{(0,0), (0,2)}` (verified by hand and by own program; also verified that the tile passes Definition 8 on `C_8 square C_8` and `C_8 square C_12`).

- **Section 5: Rectangle bound (2), induced `P_m square P_n` remark, torus upper bound, and density limits (lines 145–161): CORRECT.**
  Checked by proof and (for finite constructions) by own program.
  - Rectangle bound (2) (lines 147–151): repeating `S cap R` with a full detector row and column between copies produces a periodic set of period `(m+1) x (n+1)` with `|S cap R| + m + n + 1` detectors per period. Every cross and every diagonal pair (internal to a copy, or involving a detector line—where moving along the line away from the other site gives a second detector at distance 3 from the other site) satisfies Lemma 2, including when `m = 1` or `n = 1`. Solving `|S cap R| + m + n + 1 >= 7(m+1)(n+1)/16` gives `(7mn - 9(m+n+1))/16`, matching (2). Averaging over the 32 translates of the tile gives an intersection of size `<= floor(7mn/16)`.
  - Induced rectangle `P_m square P_n` (lines 153–157): the lower bound follows from the same periodic insertion proof (the two common neighbours of any diagonal pair in `R` lie inside `R`). For the upper bound when `m, n >= 2`, filling all sites at graph distance `<= 1` from the boundary (`mn - (m-4)_+(n-4)_+` sites) and keeping a translate of the tile on the interior yields a set of size at most `7mn/16 + mn - (m-4)_+(n-4)_+` that satisfies (1): boundary and distance-1 sites are filled and adjacent to filled boundary sites, diagonals touching the boundary have both endpoints filled, and all other diagonals and interior crosses retain their full plane neighbourhoods and dominate the tile on `R`. (Single row/column of size `>= 2` admits the full set; a singleton fails `|S cap H_v| >= 2`.) Independently verified against Definition 8 for all `2 <= m, n <= 8`.
  - Torus upper bound (line 159): filling two consecutive rows and two consecutive columns (`2m + 2n - 4` sites) and using a best translate on the remaining `(m-2) x (n-2)` block gives size at most `2m + 2n - 4 + floor(7(m-2)(n-2)/16) = floor((7mn + 9(2m+2n-4))/16)`. Every case of (1) holds for all `m, n >= 3`: filled-vs-filled has both endpoints filled; filled-vs-block uses the filled endpoint plus at least one of its two distinct line neighbours (the block vertex has at most one neighbour on that line); block-vs-block has the union of plane crosses inside an `m x n` fundamental rectangle on which the set dominates the tile. Independently verified against Definition 8 for all `3 <= m, n <= 9`.
  - Density limits for rectangles and graph balls (line 161): the graph ball of radius `r` has size `1 + 2r(r+1)`. Straddling `L x L` squares lie within Manhattan distance `2L` of the ball boundary, hence inside an annulus of area `O(Lr + L^2)` uniformly in the centre. Applying (2) to whole interior `L x L` squares and letting `r -> infty` then `L -> infty` gives lower bound `7/16` uniformly over centres; the tile achieves `7/16` by the same argument with `8 x 4` period cells (and for rectangles with both sides tending to infinity).

- **Theorem 1 (lines 43–47; proved across lines 54–161): GAP (in written proof of upper bound via Section 2's table); statement is CORRECT.**
  Checked by proof and by own program.
  The statement—inequality (2) and minimum density `7/16` for rectangles and graph balls with varying centres—is true. The lower-bound proof (Lemmas 1–3 and Sections 4–5) is completely rigorous. The only gap in the self-contained written proof is the erroneous `(1,-1)` column in Section 2's verification table (lines 69–72) noted above, which is repaired by correcting that column (the tile itself is valid).

- **Theorem 2 (lines 49–52; proved across lines 54–143 and 159): GAP (in written proof of equality and upper bound via Section 2's table); statement is CORRECT.**
  Checked by proof and by own program.
  The statement—lower bound `ceil(7mn/16)`, equality when `8 | m, n`, and upper bound `floor((7mn + 9(2m+2n-4))/16)` for all `m, n >= 3`—is true. The lower-bound proof and the descent/border-filling arguments in Sections 4–5 are completely rigorous. The only gap in the self-contained written proof is the same erroneous `(1,-1)` column in Section 2's table (lines 69–72) used to justify the tile in `Z^2`.

- **Section 6: LP formulation, counts, slacks, ablations, mutations, and tile checks (lines 163–180): CORRECT.**
  Checked by proof, by own program, and by rerunning `programs/check.py` and `programs/find_certificate.py`.
  - All numbers in the table on lines 173–176 are verified independently from Definitions 7–8: one-square window `4,096` subsets, `2,099` admissible, `48` equality, `0` negative slack; two-square window `65,536` subsets, `25,322` admissible, `73` equality, `0` negative slack.
  - All numbers on lines 178–180 are verified independently: six minimum slacks in the order of Section 3 are `2, 0, 0, 0, 1, 2`; violations when raising 14 to 15, dropping `xbz`, dropping all transfers, and reversing transfers are `48, 16, 109, 515`; unit coefficient mutations rejected are `6` of `12`; removing any of the `14` active phases periodically fails (`14/14`); tile passes on `8x8` torus and fails on `8x4` torus.
  - Note on LP columns (lines 166–169): weighted with `(1, -1, 1, -1, 1)`, the five differences `x-a, xa-ad, xb-ac, xbc-pdt, xy-ab` sum to `T` and expand to the six `P`-coefficients `(1, -1, 1, -1, 1, 1)`.

- **Section 7: Small-torus table and search claims (lines 182–193): CORRECT.**
  Checked by proof (of search soundness), by own program (Definition 8 check of all 20 witnesses, unpruned brute force for `mn <= 16`, and independent HiGHS MILP for all 20 cases), and by rerunning `programs/torus.py`.
  - Every entry of the table on lines 186–191 matches `output/torus.txt`, passes Definition 8 directly, and is confirmed optimal:
    - `m = 3, n = 3..12`: `4, 7, 8, 8, 11, 12, 12, 15, 16, 16`.
    - `m = 4, n = 4..9`: `8, 10, 12, 14, 16, 18`.
    - `m = 5, n = 5..7`: `12, 15, 17`.
    - `m = 6, n = 6`: `16`.
  - The symmetry-breaking and pruning rules described on line 193 (cyclic vertical shift of a sparsest row to row 0, taking its minimum representative under `D_m`, nondecreasing-weight order of candidate rows, immediate checking of intersecting-cross constraints when their highest row is assigned, and skipping disjoint crosses since double domination covers them) preserve a representative of every achievable cardinality.

- **`programs/check.py`: CORRECT.**
  Checked by code audit and by rerunning (`python3 -I programs/check.py` matched `output/check.txt` byte-for-byte).
  Faithfully implements Definitions 7–8 (including single-outside-vertex nonemptiness and deletion of centres), evaluates both sides of identity (4) over all 8 `D_4` orientations, checks all 1-square and 2-square windows, checks the periodic tile and phase removals and `8x4`/`8x8` tori, and verifies all 20 witnesses in `output/torus.txt`.

- **`programs/find_certificate.py`: CORRECT.**
  Checked by code audit and by rerunning on both 12-site and 16-site windows (matched `output/search12.txt` and `output/search16.txt` byte-for-byte).
  Correctly generates admissible patterns via equation (1), builds the five translation-cancelling difference columns over `D_4`, solves the `L_1`-norm LP via HiGHS, and checks the rounded integer vector `(1, -1, 1, -1, 1)` (expanding to `1 -1 1 -1 1 1`) directly in integer arithmetic.

- **`programs/torus.py`: CORRECT.**
  Checked by code audit and by rerunning (`python3 -I programs/torus.py` matched `output/torus.txt` byte-for-byte in 27 seconds).
  All constraints of (1) for intersecting crosses (plus all single crosses) are assigned to `tests[max(support)//m]`, `next_rows` preserves the weight-sorted order of `ordered` so the remaining-budget `break` is sound, symmetry breaking via `roots` is sound, and every returned witness is re-verified against all tests.

- **`SHA256SUMS` and `run_checks.sh`: CORRECT.**
  Checked by running `shasum -a 256 -c SHA256SUMS` (all 11 files `OK`) and inspecting `run_checks.sh`.

---

### What Was Not Checked

- External references [1]–[6] (including exact wording of quoted definitions/theorems, page/theorem/figure numbers, and the literature-search claims in Section 8) were not accessed or verified.
- For the 16 small-torus entries in Section 7 with `18 <= mn <= 36`, optimality was verified by auditing and rerunning the pruned integer search in `programs/torus.py` and by an independent HiGHS MILP solver formulated from all pairs of (1), rather than by unpruned brute-force enumeration over all `2^(mn)` subsets (which was run only for `mn <= 16`: `3x3`, `3x4`, `3x5`, and `4x4`).
- The internal floating-point arithmetic of SciPy/HiGHS in `programs/find_certificate.py` and our independent MILP check was not formally certified (though the certificate itself is verified in exact integer arithmetic and by hand in Lemma 3, and all 20 torus witnesses are verified directly from Definition 8).
