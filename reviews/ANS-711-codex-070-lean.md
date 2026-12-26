**ANS-711 — Fidelity review of the triangular-lattice Lean formalization**

> Editorial note (not part of the review): in this copy only the number in the title is replaced. `TEXT-CHANGES.md` (**T**) is a list of proposed changes of the text and is not in this repository. The two corrections that the review asks for were made in the published files. The line numbers **P** and **R** belong to drafts.

**Verdict:** The definitions and all seven requested theorem statements are **ADEQUATE**. I found no vacuous hypothesis or degenerate quantity affecting their stated ranges. The documentation **NEEDS FIX** in two places: an incorrect description of kernel verification in the Lean README, and an omitted range restriction in `TEXT-CHANGES.md`.

This is a static fidelity review. **I did not compile or run Lean.** Compilation history, actual `#print axioms` output, warnings, runtime and memory usage were not independently verified.

References below use:

- **L**: `TriangularLatticeBarPackings.lean`
- **R**: its accompanying `lean/README.md`
- **P**: the supplied version-4 `paper.md`
- **T**: `TEXT-CHANGES.md`

**1. Definitions — ADEQUATE**

| Item | References | Assessment |
|---|---|---|
| Lattice and directions | L:35–42; P:13–17 | **ADEQUATE.** Cells are exactly \(\mathbb Z^2\), with directions \((1,0),(0,1),(1,1)\). |
| Windows/bars | L:44–48; P:17 | **ADEQUATE.** `bar k i x` consists of \(x+t v_i\), \(0\le t<k\). These are sets of exactly \(k\) distinct cells. Negative orientations require no additional direction: reversing a finite bar gives the same set with another starting cell. |
| Packing | L:50–51; P:17 | **ADEQUATE.** Every member is a window, and distinct members are disjoint. |
| Maximality | L:53–54, 209–223; P:17 | **ADEQUATE for \(k\ge2\).** Lean requires every window outside the packing to meet a member. A window already in the packing meets itself because it is nonempty. Thus this is equivalent to the paper’s condition. `IsMaximal` does not itself assert `IsPacking`; the requested lower-bound theorems explicitly require both. |
| Periodicity | L:66–76; R:19 | **ADEQUATE.** Invariance is at the level of the family of bars, under two integer translations with nonzero determinant. This expresses full-rank periodicity. |
| Covered cells and density | L:56–64, 78–86; R:20,24,26 | **ADEQUATE.** `count` counts covered cells, not bars or their multiplicities. `HasDensity P d` requires convergence to the same \(d\) for every fixed corner of an \(N\times N\) square. This makes the paper’s periodic-density convention precise. It does not assert convergence uniformly over moving corners. |
| \(t(k)\) | L:1680–1684; P:17; R:21,25 | **ADEQUATE.** `DensSet k` contains precisely the densities of periodic maximal \(k\)-bar packings, and `t k` is its real infimum. `periodic_density` ensures that requiring `HasDensity` excludes no periodic packing. |

**2. Requested theorem statements — ADEQUATE**

All fractions in the following statements are real fractions, rather than natural-number division.

| Declaration | References | Exact scope and fidelity |
|---|---|---|
| `theorem1_a` | L:1700–1703; P:21–25; R:32 | **ADEQUATE.** For every natural \(k\ge2\), \(\frac{3k}{2k^2+1}\le t(k)\le\frac{2k}{k^2+1}\). The equality at \(k=2\) is supplied separately by `t_two`. |
| `t_two` | L:1705–1710; P:25; R:33 | **ADEQUATE.** Unconditionally states \(t(2)=2/3\). |
| `t_three` | L:1721–1728; P:85–94,41; R:34 | **ADEQUATE.** Unconditionally states \(1/2\le t(3)\le5/9\). The lower bound is Corollary 4; the upper bound comes from Section 7. It does not claim the stronger version-4 lower bound \(0.542961\). |
| `table_bounds` | L:1712–1719; P:41–44; R:35 | **ADEQUATE.** States exactly \(t(3)\le5/9,\ t(4)\le4/9,\ t(5)\le25/67,\ t(6)\le10/31\). The upper bounds for \(k=7,8,9\) also follow from `theorem1_a`, but are not conjuncts of this declaration. |
| `lower_bound` | L:1243–1254; R:39,44 | **ADEQUATE.** For every \(k\ge2\), every family \(P\) satisfying both packing and maximality, and every corner \(x\), \(\frac{3k}{2k^2+1}\le\operatorname{lowerDensity}(P,x)\). Neither periodicity nor existence of an ordinary density is assumed. This is the advertised strengthening. |
| `lower_bound3` | L:1616–1625; R:39,45 | **ADEQUATE.** For every maximal packing of three-cell bars and every corner \(x\), \(1/2\le\operatorname{lowerDensity}(P,x)\), without periodicity or an ordinary-density hypothesis. |
| `periodic_density` | L:1650–1678; R:24 | **ADEQUATE.** For every periodic family \(P\), there exists \(d\) satisfying `HasDensity P d`. It does not even require the packing or maximality properties, which is a valid stronger statement. |

The additional construction claims in R:36–37 are also **ADEQUATE**:

- `table_two` through `table_six` give the stated periodic maximal packings and densities (L:455–535), with exactly the data in P:270–276.
- `prop9` gives a periodic maximal packing of density \(2k/(k^2+1)\) for every \(k\ge2\) (L:646–669), matching Proposition 9 (P:256–264).

**3. Nonvacuity and nondegeneracy — ADEQUATE**

**Proved by inspection of the definitions and supplied arguments:**

- **The infimum is nonempty in the relevant range.** For each \(k\ge2\), `prop9` supplies a member of `DensSet k`. `le_t` explicitly uses that witness when applying `le_csInf` (L:1696–1698). `t_three` likewise supplies a witness from `table_three` (L:1723–1724).
- **The infimum is bounded below.** `densSet_lower` supplies a lower bound for every member (L:1690–1691). `t_le` explicitly supplies this boundedness to `csInf_le` (L:1693–1694). Thus the real empty-infimum convention mentioned in R:25 causes no problem.
- **The denominators are positive.** Both \(2k^2+1\) and \(k^2+1\) are positive. The residue construction requires a positive modulus (`Cond.pos`, L:258). In `periodic_density`, \(n=|\det(a,b)|>0\) follows from the nonzero determinant (L:1653–1655), so its density denominator \(n^2\) is positive.
- **The value \(N=0\) is harmless.** The square is empty and Lean’s totalized ratio is \(0/0=0\). The division arguments explicitly require \(N>0\) (L:1230–1241,1605–1614), and the limiting arguments eventually restrict to \(N>0\) (L:1253–1254,1624–1625).
- **The lower limit is not an unbounded-infimum artifact.** For every \(P,x,N\), the ratio lies between \(0\) and \(1\): nonnegativity follows from `count`, and the upper bound is established at L:1220–1228.
- **The finite-count bounds use integer subtraction.** The statements at L:1079–1080 and L:1476–1477 use \(\mathbb Z\), so negative boundary-error expressions are not truncated natural subtraction. They match R:43–45, including the constants \(72k^4\) and \(1000\).

For periodic density, the mathematical argument is also appropriate: the adjugate identities produce coordinate periods \((n,0)\) and \((0,n)\). Consequently the density is the covered proportion in an \(n\times n\) block, independently of the fixed corner. L:1659–1678 implements this argument.

**4. README and proposed text changes**

**NEEDS FIX — R:60, final sentence.**

> “That every window contains a covered cell is proved by hand for every k (`gen_line`), not with the kernel.”

`gen_line` is a theorem with a Lean proof at L:553–610. Its proof is used in `gen_cond` at L:656 and hence in `prop9`. A successful Lean check verifies the generated proof term in the kernel. The distinction here is between a general symbolic proof and finite enumeration, not between kernel verification and an external proof.

Replace that sentence with:

> For every \(k\ge2\), `gen_line` proves the residue blocking condition by a general argument formalized in Lean; it does not enumerate a bounded range of \(k\).

The preceding statement that the *comparison between the two constructions* is outside Lean is **ADEQUATE**. The claimed affine map is correct: its linear part sends \((v_1,v_2,v_3)\) to \((v_2,-v_3,-v_1)\), and
\[
r_{\mathrm{Lean}}(T(x,y))
\equiv k-1+k\,r_{\mathrm{paper}}(x,y)\pmod{k^2+1}.
\]
Reversing the negatively oriented bars gives the stated Lean starting residues.

**NEEDS FIX — T:11, range precision.**

> “the bounds of Theorem 1(a) for every k”

The exported general theorem requires \(k\ge2\) (L:1701). Although the reference to Theorem 1(a) suggests this restriction, the standalone summary should retain it explicitly.

Replace “for every k” with **“for every \(k\ge2\)”**.

**ADEQUATE — remaining mathematical coverage claims.**

- R:1–5 and R:30–48 accurately describe the formalized results and distinguish them from the stronger table lower bounds and the unformalized results.
- R:52–58 accurately describes the finite-square counting approach and the nine-cell Boolean argument. The quantities \(d_k\) and general Proposition 3 are not defined or formalized.
- R:62 accurately describes the residue construction and its finite checks. `Cond` additionally includes positivity, reduced representatives and a surjectivity witness; these support the stated construction and density.
- T:6 and T:8 accurately identify the formalized results. The claim that the two lower bounds hold for all maximal packings is supported by `lower_bound` and `lower_bound3`.
- T:11, after the range correction, accurately summarizes the mathematical coverage.
- T:12 makes the “compiled twice” wording conditional on an additional compilation; it does not establish that this has happened.

**Verification limits for documentation claims.** The source contains no `sorry`, `admit`, `native_decide`, custom `axiom` declaration or `unsafe` token, and contains nine `#print axioms` commands (L:1732–1740). This supports the source-level description in R:3. It does **not** independently verify successful compilation or the resulting axiom lists. The compilation, version and performance statements in R:7,66–75 remain unverified in this review. After incorporating this report, any review-status update should describe it as a **static fidelity review without Lean execution**.

**5. Independent finite checks — numerical**

I wrote and ran `review_checks.py` from the cell/residue definitions, without running the supplied checking programs or Lean. It found:

- All five Section-7 constructions, \(k=2,\ldots,6\), have disjoint occupied residues, block every residue window in all three directions, and have the stated exact rational densities.
- The general construction passes these checks for every \(2\le k\le60\).
- Among all \(512\) assignments of the nine cells in `side_bool`, \(312\) satisfy the five window conditions; their minimum side-deficiency expression is exactly \(5\).

These computations corroborate the finite data and local inequality. They are not an independent Lean build or a computational proof of the unbounded-\(k\) theorem.
