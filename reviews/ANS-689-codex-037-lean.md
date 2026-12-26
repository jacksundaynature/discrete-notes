# Review of the Lean proof of Theorem A (b) for all m ≥ 5 in AMR-2026-037

**Verdict:** The statement of `Bars037ge5.theoremA_b` faithfully expresses Theorem A(b) for every \(m\ge5\). I found no vacuity or mismatch in the packing or density definitions. The requested mathematical comparisons are adequate. The README needs several documentation corrections, and its description of `check_tables.py` overstates what that script verifies.

| Item | Verdict |
|---|---|
| 1. Statement fidelity | **ADEQUATE** |
| 2. Agreement with `TheoremB4` | **ADEQUATE** |
| 3. README’s mathematical account and arithmetic | **ADEQUATE mathematically; NEEDS FIX in documentation** |
| 4. Generator independence and table checker | **ADEQUATE generator independence; NEEDS FIX in checker scope** |
| 5. Changes and formal-proof status in v4 | **ADEQUATE at the frozen revision**, with a narrowly scoped update needed when incorporating this report |

I did **not** run Lean, reproduce the reported build, or independently obtain its axiom reports. Compilation and resource figures below remain author-reported. The checks I executed were lightweight source and exact-integer checks; their ranges are stated below.

References to `B037/`, `check_tables.py`, and the package README mean the frozen `TheoremA5` bundle. References to `paper.md` mean frozen manuscript v4.

**1. Statement fidelity — ADEQUATE**

The definitions in `B037/Final.lean:16–43` match the objects in `paper.md:13`:

- `hbar` and `vbar` contain exactly \(m\) consecutive integer cells in a row or column.
- `IsPacking` requires that every member is a bar and that distinct bars are disjoint.
- `IsMaximal` says that every bar absent from the packing intersects a member of it.
- `covered` is the union of the bars.
- `square` is the Cartesian product of two half-open integer intervals, containing exactly \(N^2\) cells.
- `count` counts covered cells, including cells belonging to bars that cross the square’s boundary.

`IsMaximal` does not itself include `IsPacking`, but `theoremA_b` assumes both. This separation causes no weakening.

The statement at `Final.lean:110–111` is precisely
\[
\frac{2m}{m^2+1}N^2-2864N
\le \operatorname{count}(P,r_0,c_0,N),
\]
under \(5\le m\), packing, and maximality. The division is real division. Both corner coordinates range over all integers, and \(N\) ranges over all natural numbers. There is no periodicity, finite-support, lattice-invariance, or density-existence assumption.

The change of representation introduces no additional restriction:

- `toPk`, at `Final.lean:68–73`, records horizontal and vertical bars by their first cells.
- Injectivity and distinction of the two orientations are established at lines 45–61.
- `toPk_covered`, lines 75–83, preserves the covered set.
- `toPk_maximal`, lines 85–98, preserves maximality.
- `count_toPk`, lines 101–106, preserves the count.

The internal structure `Packing m m` imposes only the expected disjointness conditions (`Plane.lean:31–36`). Its maximality condition is that every possible horizontal or vertical bar contains a covered cell (`Plane.lean:47–48`).

There is also no remaining certificate hypothesis in the public theorem. Although `bound_int` takes `Cert` (`Main.lean:54–55,222–224`), `Final.lean:113` supplies the proved declaration `prop6_cert`.

The handling of partial table lookup is substantive: `prop6_cert` concludes that the value is **defined**, as `some v`, and nonnegative (`Prop5.lean:4527`). The argument in `Main.lean:117–142` connects this conclusion to `fP_nonneg`; an absent potential is not silently accepted as a successful certificate check.

**Vacuity checks.** For every \(m\ge5\), the hypotheses have examples: take all horizontal bars starting at \((r,jm)\), for integers \(r,j\). Euclidean division partitions each row into these bars, so they are disjoint and cover every cell. Consequently every possible bar meets the packing, and the packing is maximal.

For \(N=0\), the square is empty and the conclusion is \(0\le0\). This harmless endpoint does not affect the positive-\(N\) statements.

The density definitions and corollaries are also adequate:

- `ratio` and `lowerDensity` are the covered proportion and its liminf along squares with a fixed corner (`Final.lean:126–130`).
- `lowerDensity_ge` requires no density to exist and applies at every corner (`Final.lean:154–162`).
- `density_ge` additionally assumes `HasDensity P d` and concludes the bound for \(d\) (`Final.lean:165–169`).

The proportion lies in \([0,1]\), so there is no unbounded-liminf issue. `ratio_lower` requires \(N>0\), and the liminf proof uses that condition eventually. Lean’s division convention at \(N=0\) therefore creates no problem.

**2. Agreement with the published `TheoremB4` definitions — ADEQUATE**

**Executed source comparison:** all eleven declarations below agree exactly in declaration text with the published originals and with published `TheoremB4/TheoremB4.lean`:

`hbar`, `vbar`, `IsBar`, `IsPacking`, `IsMaximal`, `covered`, `square`, `count`, `HasDensity`, `ratio`, and `lowerDensity`.

The corresponding locations are:

| Definitions | New proof | Published `TheoremB4` |
|---|---|---|
| Bars through `HasDensity` | `Final.lean:17–43` | `TheoremB4.lean:33–59` |
| `ratio`, `lowerDensity` | `Final.lean:127–130` | `TheoremB4.lean:1026–1029` |

The original definitions are in `Bars037/Defs.lean:18–53` and `Bars037/LowerDensity.lean:15–18`.

These are declarations in different namespaces rather than an imported common definition, but there is no semantic discrepancy.

**3. README’s account of the proof — ADEQUATE mathematically; documentation corrections needed**

**The two local identities are correct.** The statements are `row_identity` (`Sum.lean:26–27`) and `vert_identity` (`Sum.lean:114–116`).

For the first identity, an empty-to-empty transition has \(g(z^+)=-2\) and increases \(\psi\) by one, giving payment zero. When an empty run ends, the loss of its length in \(\psi\), together with the next cell’s \(g\)-value, gives exactly the listed payment. The remaining covered-cell transitions give the other cases of `rowNext`.

For the vertical identity, the offset \(k\) is **zero-based** (`Plane.lean:254–255`). The implemented function is
\[
\chi=
\begin{cases}
0,&k=0,\\
m-2k,&1\le k<m,\\
0,&\text{outside a vertical bar}.
\end{cases}
\]
At the top and bottom cells, \(2+\chi(w^\downarrow)-\chi(w)=m\); at an interior cell the difference is \(-2\); outside a vertical bar both contributions vanish. This proves the stated identity. README line 84 should explicitly say “zero-based offset” to remove ambiguity.

Summing the identities gives the one-packing bound stated in README line 84. The coefficient in `gam_sum`, `Sum.lean:229–231`, simplifies exactly to
\[
4mM+2m+2M(m-2)=6m^2-8m+4.
\]

**The range estimate for shifts is correct.** `S_right_range` and `S_down_range` (`Sum.lean:150–178`) telescope a unit shift to \(N\) boundary differences, each bounded by \(\mathrm{hi}-\mathrm{lo}\). Thus the error is \(N(\mathrm{hi}-\mathrm{lo})\).

**The cost coefficient \(60\) is correct.** Each packing contributes at most \(12MN\) when replacing the cost sum by three times the \(\gamma\)-sum (`Main.lean:147–160`). Combining both packings with the preceding bound gives
\[
24MN+\frac{6(6m^2-8m+4)}mN
=\left(60M-12+\frac{24}{m}\right)N
\le60MN
\]
for \(m\ge5\). This independently confirms the README’s replacement of the paper’s \(66MN\).

**The arithmetic is correct.** With
\[
D=20000,\qquad a=\frac{99487401}{4},\qquad b=60688684,
\]
one obtains
\[
60D+4(a+b)
=1,200,000+99,487,401+242,754,736
=343,442,137,
\]
whereas
\[
6D\cdot2864=343,680,000.
\]
The margin is \(237,863\).

**The transpose sign check is correctly described.** The definition alone does not guarantee antisymmetry when both orientations have listed values. `okq` and `okK` check this compatibility (`TabK.lean:62–69`), the 54 parts cover the relevant keys (`TabK.lean:74–131`; `Tables.lean:164–280`), and `phi_tr` proves antisymmetry for every valid nine-cell type pattern (`Tables.lean:310–336`).

**The indexed enumeration is exhaustive.** `mem_stepsOf`, `Step.idx_lt`, and `Step.idx_dec` establish membership and decoding (`Cover.lean:78–121`). The two soundness theorems then yield the finite assertions for every legal step and every applicable cut (`Cover.lean:125–142,171–201`). The shrinking argument propagates these to all \(M\ge4\) (`Shrink.lean:480–534`; `Prop5.lean:4527–4537`).

Three README statements need correction:

1. **Line 86:** “`bound_int` multiplies everything by `6D m`.”

   The code multiplies the summed inequality by \(m\), at `Main.lean:258–264`. The resulting main term has coefficient \(6D\). Replace this phrase with:

   > After multiplying the summed inequality by \(m\), the main term is \(6D((m^2+1)X-2mN^2)\); the constant comparison is \(60D+4(a+b)\le6D\cdot2864\).

2. **Line 88:** coverage is attributed to “`all_lt`.”

   `all_lt` is present at `Cover.lean:213–216` but is unused in `Prop5.lean`. The actual coverage proofs are `allA4` through `allA9` and `allB`, using `blk` and case splits. Some certificate declarations subdivide one index over the previous type \(j\), as in `Cert00.lean:20–21`. A precise replacement is:

   > After recombining any subdivisions over the previous type, `allA4` through `allA9` and `allB` prove that the checked blocks cover every index.

3. **Line 21:** “The expected output is the list of axioms below and nothing else.”

   `build.sh:13,17` prints progress and completion messages, and `Shrink.lean:538` contains an additional `#print axioms prop6`. Replace this with:

   > The expected output includes the following axiom reports.

None of these corrections changes the mathematical bound.

**4. Unpublished generator and `check_tables.py`**

**Generator independence — ADEQUATE.**

The generator is mentioned in comments, not imported or executed by the Lean sources. The certificate declarations assert Boolean checks discharged with `decide +kernel`. Completeness is established through the soundness and coverage declarations described above.

**Executed finite checks:** I parsed all **2,506** certificate declarations and verified that each has the stated `decide +kernel` form. Their domains partition all pairs \((g,j)\), with \(0\le j<7\), for these index ranges:

| Check | \(M\) | Number of indices |
|---|---:|---:|
| Base | 4 | 74,088 |
| Base | 5 | 117,649 |
| Base | 6 | 175,616 |
| Base | 7 | 250,047 |
| Base | 8 | 343,000 |
| Base | 9 | 456,533 |
| Shrinking comparison | 10 | 592,704 |

These are \(343(M+2)^3\). This source check did not reevaluate the step inequalities or substitute for Lean compilation.

I also found no `sorry`, `admit`, `native_decide`, added `axiom`, `unsafe`, `implemented_by`, or `extern` token in the 24 Lean sources. The exact axiom dependencies remain the reported compilation result, rather than a result newly obtained here.

**Table checker — NEEDS FIX in its advertised scope.**

README line 31 says that the script checks that the trees “are exactly the tables.” However, `check_tables.py:45–52` extracts literal key/value nodes from every matching definition, collects them into dictionaries, and compares those dictionaries at line 54. It does **not** check:

- which subtrees are reachable from `Ft` and `Pt`;
- whether subtree references are correctly connected;
- whether the search-tree ordering makes `TL.find` retrieve the extracted values.

**Executed counterexample:** I supplied an in-memory copy of `Data.lean` with only the references `Ft_0` and `Ft_1` exchanged in the final definition of `Ft` (`Data.lean:18`). The unchanged checker still exited successfully with the advertised entry counts. Nevertheless, lookup of key \(43\), present in `Ft_0`, changed from its certificate value to `none`.

Thus the script’s success does not, by itself, establish equality of the lookup functions.

This is **not a defect found in the frozen trees**. My independent parser followed the actual roots and references, checked strict search-tree ordering and unique keys, and compared the reachable entries directly with the certificate. All **3,267** potential entries and **5,324** pattern entries agreed. I also checked consistency of the symmetry extension on its **41,216** supported patterns and independently recovered the stated coefficient maxima.

The repair is to make `check_tables.py` check root reachability and search-tree ordering before comparing entries. Alternatively, narrow the README to say that it compares the literal key/value entries and does not validate tree structure. Strengthening the checker is preferable.

This limitation does not make the generator part of Lean’s trusted base: the formal argument checks its inequalities and bounds for the actual Lean tables.

**5. Manuscript v4 changes and status — ADEQUATE at the frozen revision**

I compared v4 with the supplied published v3. The changes to `paper.md` are the version/status wording and the additions identified in the request.

- **Version line, line 3:** correctly identifies the new \(m\ge5\) formalization and retained constant.
- **Status note, line 5:** distinguishes the earlier mathematical reviews from the new formal proof, attributes compilation to Claude, and excludes Theorem B for \(m=5\).
- **Section 1, line 31:** correctly states the separate \(m=4\) and \(m\ge5\) formal results.
- **Section 6, line 243:** accurately summarizes the indexed checks, local identities, range estimates, and transpose compatibility check, subject to the checker limitation above.
- **Section 8, line 325:** reports the supplied build figures. I did not remeasure them.
- **Section 11, line 367, and Section 12, line 380:** accurately describe the formal proof as unreviewed before this report.
- **Changes, line 394:** accurately lists the v4 additions.

The frozen text does not improperly claim that earlier reports reviewed this new formalization. It also does not claim that the independent rebuild mentioned in the request has completed.

When incorporating this report, replace the categorical “not reviewed” wording with a scoped description, for example:

> Codex reviewed the statement fidelity, agreement with the earlier definitions, and documentation of the \(m\ge5\) formalization in this report, and ran independent source and table checks. It did not compile Lean or audit every proof. Claude compiled the files. The review identified a limitation in the table-comparison script and several README corrections.

The corresponding provenance and README entries should use the same scope.

**Executed checks and limitations**

The review script `audit.py` and its successful output `audit.log` are retained in the assigned working folder. In addition to the checks detailed above:

- All **28 bundle files** are byte-identical between frozen `TheoremA5` and its v4 copy.
- All **27 entries** in `SHA256SUMS` match.
- The shipped table checker exits successfully on the unmodified bundle.
- `sh -n build.sh` succeeds.

No frozen source was changed. No Lean process or full build was run. There are no conjectural mathematical conclusions in this report.

---

*Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the folder [`lean/TheoremA5/`](../papers/goddard-bar-packings/lean/TheoremA5/README.md) and the text of version 4 of [AMR-2026-037](../papers/goddard-bar-packings/paper.md) before its last changes. The 24 Lean files are published without any change, so the line numbers for them refer to the published files; those for `paper.md`, `check_tables.py` and the README of the folder refer to the earlier versions. After the report the three passages of that README named in Section 3 were corrected, together with the word "zero-based", `check_tables.py` was extended so that it checks the structure of the search trees and the lookup, and the statements about the review and the builds were updated. These changes were not reviewed. *On the compilation:* on 2026-12-25 Claude, in an instance other than the one that wrote the files, compiled all 24 files from scratch, without an error; the theorems `prop6`, `prop6_cert`, `theoremA_b` and `lowerDensity_ge` use the axioms `propext`, `Classical.choice` and `Quot.sound` only. No other AI system and no human has compiled the files. The programs of the reviewer are not included. In this copy the title and one request number in the text are replaced; nothing else was changed. SHA-256 of the original report: `8671dd816f42a54e32f96a3cd4af03229a11a2337b8f75dbaabdc5944f511b1e`.
