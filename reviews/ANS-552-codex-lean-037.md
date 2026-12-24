# Fidelity review of AMR-2026-037, stage 1

The named mathematical theorems faithfully express the stated results within the documented lattice restriction. I found no incorrect theorem. Two gaps remain: upper and lower densities are not explicitly formalized, and the submitted bundle does not contain execution evidence for the ten damaged and six unchanged Lean controls.

| Item | Verdict |
|---|---|
| 1. Definitions | **CORRECT** for bars, packings, maximality, periodicity and ordinary density; **GAP** for explicit upper/lower density definitions |
| 2. `theoremA_a` | **CORRECT** |
| 3. `lower_bound` | **CORRECT**, including nonperiodic packings |
| 4. Contact identities and Lemma 2 | **CORRECT** for the documented square lattice |
| 5. Damaged/unchanged compilation controls | **GAP**: generator supplied, execution results absent |

References below are to the submitted files unless explicitly identified as the paper. I did not run Lean, as requested. Compilation and axiom information below describe the supplied records, not a new build.

## 1. Definitions

**CORRECT.** `Defs.lean:18–27` defines horizontal and vertical bars as exactly \(m\) consecutive cells, and a packing as a collection of bars whose distinct members are disjoint. These agree with `paper.md:13`.

`Defs.lean:30` defines:

> `∀ B, IsBar m B → B ∉ P → ∃ B' ∈ P, ¬ Disjoint B B'`

This is precisely the obstruction to adding another bar. `IsMaximal` does not itself include `IsPacking`, but the reviewed packing theorems supply both assumptions. This separation creates no vacuity.

For \(m\ge1\), maximality is equivalent to every bar containing a covered cell. `IsMaximal.meets` proves the forward implication at `Defs.lean:83–91`. Conversely, a covered cell of a candidate bar supplies a member of \(P\) intersecting it. Thus the definition has the paper’s intended “no \(m\) consecutive empty cells” meaning.

`IsPeriodic`, at `Defs.lean:49`, uses two integer translations with nonzero determinant. `Inv`, at line 46, preserves the collection of bars, as required.

The square and covered-cell count at `Defs.lean:36–40` count exactly the covered cells in an arbitrary translated \(N\times N\) square. Boundary-crossing bars contribute their cells inside the square.

**CORRECT for ordinary density.** `HasDensity`, at `Defs.lean:52–53`, requires
\[
\frac{\operatorname{count}(P,r,c,N)}{N^2}\longrightarrow d
\]
for every fixed corner \((r,c)\). This is an ordinary density definition. Requiring every fixed corner does not strengthen existence compared with one fixed corner: changing a fixed corner changes the count by at most a constant times \(N\).

**GAP for upper/lower density formalization.** There is no separate definition using a liminf or limsup. In particular, `density_lower` assumes `HasDensity P d`; it does not directly state a result for a packing whose density fails to exist.

This is a scope gap, not a defective definition or a gap in the finite bound. The repair is to add lower/upper density definitions and derive the liminf bound from `lower_bound`, as explained below.

## 2. `theoremA_a`

**CORRECT.** `Example.lean:181–184` states
\[
\forall m\ge2,\quad
\exists P,\ 
\operatorname{IsPacking}(m,P)\land
\operatorname{IsMaximal}(m,P)\land
\operatorname{IsPeriodic}(P)\land
\operatorname{HasDensity}\!\left(P,\frac{2m}{m^2+1}\right).
\]

This proves Theorem A(a), with the stronger range explicitly justified in Section 2 of the paper.

The witness `exP`, at `Example.lean:14–15`, is exactly the paper’s construction:

- horizontal starts satisfy \(c+mr\equiv0\pmod{m^2+1}\);
- vertical starts satisfy \(c+mr\equiv m\pmod{m^2+1}\).

Writing \(q=m^2+1\), their covered residue classes are
\[
0,1,\ldots,m-1
\quad\text{and}\quad
m,2m,\ldots,m^2.
\]
They are distinct and determine both the orientation and the position within the bar. This gives disjointness. The gaps in each row have length at most \(m-1\); multiplication by \(-m\) converts the vertical residue increment to \(1\) and gives the corresponding column statement.

These arguments are implemented in `ex_packing`, at lines 33–63, and `ex_maximal`, at lines 65–101.

`ex_periodic`, at lines 114–115, supplies periods
\[
(1,-m),\qquad(0,q),
\]
whose determinant is \(q\ne0\).

Finally, `ex_count`, at lines 134–161, proves the uniform estimate
\[
\left|q\,\operatorname{count}(P,r,c,N)-2mN^2\right|
\le 2mqN.
\]
`density_of_count`, at lines 164–177, converts this estimate into the required density limit. Density is therefore established from the cell count, rather than assumed.

## 3. `lower_bound` and Corollary 4

**CORRECT.** `Lower.lean:289–290` states, for every \(m\ge2\), every maximal packing, every corner and every \(N\),
\[
2N^2-2m^3N
\le (m+1)\operatorname{count}(P,r,c,N).
\]

The arithmetic is in \(\mathbb Z\), so the negative boundary term is not truncated. No periodicity assumption appears.

The intermediate structure `Pack`, at `Lower.lean:90–95`, requires nonnegative start indicators, coverage multiplicity at most one, and a covered cell in every horizontal and vertical interval of length \(m\). It does not assume the desired lower bound.

The conversion from actual packings is supplied:

- `cover_eq`, at lines 241–269, identifies coverage multiplicity with the covered-cell indicator;
- lines 294–306 derive the interval conditions from maximality;
- `Pack.bound`, at lines 214–231, combines the row estimate with its transpose;
- lines 307–310 transfer the estimate to `count`.

The contact argument uses the right long side of each vertical bar and, after transposition, the lower long side of each horizontal bar. The shift estimates explicitly account for the boundary. This is a valid alternative proof to the paper’s bad-chain argument.

**Proved consequence for lower density.** For \(N>0\), division gives
\[
\frac{\operatorname{count}(P,r,c,N)}{N^2}
\ge
\frac{2}{m+1}-\frac{2m^3}{(m+1)N}.
\]
Consequently,
\[
\liminf_{N\to\infty}
\frac{\operatorname{count}(P,r,c,N)}{N^2}
\ge \frac{2}{m+1}.
\]
The error bound is independent of the corner, so it also applies to a sequence of squares whose corners vary with \(N\).

Thus `lower_bound` gives the paper’s Corollary 4 mathematically, including when ordinary density does not exist. `density_lower`, at `Example.lean:187–198`, formally extracts the consequence when `HasDensity` is available. The separate liminf formulation remains unformalized.

## 4. Periodic counts, contact graph and identities

### Lattice and orbit conventions

**CORRECT, with the stated restriction.** `Periodic.lean:18–46` defines
\[
C=L^2,\quad n,\quad c,\quad\delta,\quad T
\]
using representatives for \(L\mathbb Z\times L\mathbb Z\).

The representatives retain the information needed to count contact places separately:

- bars retain their orientation and first/top cell;
- contacts retain their upper/left endpoint and direction;
- runs retain their direction and final cell.

In particular, `Touch`, at `Periodic.lean:26`, distinguishes actual bars in the plane. It does not identify different translated bars merely because they belong to the same translation orbit.

`box_rep` and `box_unique`, at `Sides.lean:105–121`, establish existence and uniqueness of cell representatives. Together with bar injectivity and translation invariance, the anchor conventions give exactly one representative per relevant orbit. `CORRESPONDENCE.md:37–38` correctly notes that a complete quotient-equivalence theorem is not separately packaged.

`exists_period`, at `Periodic.lean:63–83`, proves that every periodic packing admits such a positive square period. For independent periods \(a,b\), integer combinations produce
\[
(\det(a,b),0),\qquad(0,\det(a,b)),
\]
and the proof takes \(L=|\det(a,b)|\).

Hence the restriction still permits application to every periodic packing after choosing a square sublattice. It does not formally establish identities for the counts associated with an arbitrary prescribed lattice. This limitation is expressly disclosed at `CORRESPONDENCE.md:34`.

### `prop1`

**CORRECT.** `Periodic.lean:356–398` proves
\[
T=(m^2+1)n-2L^2.
\]

The counting identities behind it are
\[
2(C-mn)=M\rho-\delta,\qquad
\rho=(m+1)n-c,\qquad M=m-1.
\]
Substitution yields the claimed formula.

The definitions of `Run`, `deficit` and `delta`, at `Periodic.lean:34–42`, have the paper’s meaning. Run lengths and nonnegative deficits are justified at lines 175–188; `delta_nonneg` appears at lines 400–402.

Although `prop1` also permits \(L=0\), it proves the substantive positive-period cases. The density theorem requires \(L>0\).

### `T_iff`

**CORRECT.** `density_periodic`, at `Density.lean:64–98`, proves
\[
d=\frac{mn}{L^2}.
\]
`T_iff`, at lines 102–114, then proves both the inequality and equality equivalences.

The decisive identity is
\[
d-\frac{2m}{m^2+1}
=
\frac{m}{L^2(m^2+1)}T.
\]
Its coefficient is positive under the actual hypotheses. Thus both equivalences have the correct direction and equality condition.

### `lemma2` and `lemma2_packing`

**CORRECT, including equality.** The abstract theorem at `Chains.lean:90–123` assumes that every contact lies on at most two sides and every side has a contact. It concludes
\[
v(K)\le c(K)+1
\]
and characterizes equality by precisely the paper’s conditions: a tree, at least two vertices, unit edge weights, and no incident ends.

For a connected component, the number of edges is at least \(v(K)-1\), every edge weight is positive, and end contributions are nonnegative. Equality forces each of these bounds to be tight. A singleton component has an incident contact and hence a positive end contribution, so it cannot attain equality.

The packing instance supplies the abstract hypotheses through:

- `sidesOf_card`, `Sides.lean:137–155`;
- `sidesOf_cover`, `Sides.lean:202–231`;
- `lemma2_packing`, `Sides.lean:280–283`.

The simple graph does not discard contact multiplicity: distinct contact orbits between the same sides contribute to `wt`, defined at `Chains.lean:25`.

### `prop3`

**CORRECT.** `Sides.lean:257–277` proves
\[
T=M\sum_K(c(K)-v(K))+M\varepsilon+\delta.
\]

The required partitions are supplied by `sum_cK` and `sum_vK`, at `Chains.lean:128–188`, and the packing cardinality lemmas at `Sides.lean:235–252`. `sidesOf_empty`, at lines 173–199, identifies the contacts counted by \(\varepsilon\).

Together with Lemma 2, this gives the paper’s statement that negative component contributions are exactly \(-M\), occurring when \(c(K)=v(K)-1\).

The geometric description of bad chains and the separate bound \(\beta\le n\) are not formalized. Their omission is accurately disclosed at `CORRESPONDENCE.md:42`. The correspondence also explicitly excludes the sharp minimum-density theorem at lines 40–44. It does not overclaim that result.

## 5. Compilation controls and supplied evidence

**GAP.** The submitted `CORRESPONDENCE.md` ends at line 44 and contains no assertion that ten damaged copies failed and six unchanged copies compiled.

`gen_bad.py:2–11` does specify those sixteen controls. I verified that each of the ten replacement targets occurs exactly once in its submitted source. The six `Good` cases are specified as unchanged copies. This establishes that the controls are defined, not that they were executed.

The bundle contains neither generated `Bad`/`Good` sources nor their compiler logs or exit-status summary. `build_all.sh:19` builds only the seven original modules.

`build_log.txt:2–19` records successful builds of those seven modules and the listed standard-axiom outputs. It provides no results for the sixteen controls. The requested no-build restriction prevents repairing that evidence gap during this review.

**Repair:** supply the control-generation/build commands, all sixteen exit statuses, and compiler diagnostics showing that each damaged copy fails for the intended mathematical change.

## Verification performed

**Numerical evidence, not an unbounded proof.** The independent scratch checker `review_checks.py` passed:

| Check | Range or count |
|---|---:|
| Exhaustive maximal periodic packings | 8 for \((m,L)=(2,2)\); 84 for \((2,3)\); 54 for \((3,3)\) |
| Random maximal periodic packings | 510; \(2\le m\le7\), \(m\le L\le2m+3\) |
| Construction, packing and maximality checks | \(2\le m\le8\) |
| Construction square-count checks | 126 |

The packing checks verified Proposition 1, Proposition 3, and Lemma 2 including its equality conditions. They used actual lifted bar identities at periodic boundaries.

I also reran `check_defs.py`; it exited successfully and reproduced `check_defs_out.txt`: 540 sampled packings, six construction examples and 288 square checks, with all reported failure counters zero.

All 25 entries in `SHA256.txt` matched. Source inspection found no `sorry`, `admit`, custom `axiom`, or `native_decide` in the seven reviewed modules. No Lean process was started.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* “The paper” is [AMR-2026-037](../papers/goddard-bar-packings/paper.md) in version 1. The seven Lean files are published without any change in [`lean/Bars037/`](../papers/goddard-bar-packings/lean/README.md), so the line numbers for them refer to the published files. *On the two gaps:* the file `LowerDensity.lean` and the folder `controls/`, with 11 damaged and 8 unchanged copies in place of the ten and six of the report, were added after the report and are the subject of the report ANS-555. The scope that `CORRESPONDENCE.md` states is now described in `lean/README.md`. `CORRESPONDENCE.md`, `gen_bad.py`, `build_all.sh`, `build_log.txt`, `SHA256.txt` and the program written for the review are not included; `check_defs.py` is included without any change as `controls/check_definitions.py`. The request number was removed and the word “frozen” was replaced; nothing else was changed. SHA-256 of the original report: `6e650855854d4106c1b28d0c9c0211903aaa22755e1af6010e431a113333dc80`.
