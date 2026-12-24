# Referee report: REQ-486

**Verdict: \(13\le m(3)\le15\) is PROVED, with a computer-assisted lower bound.** The search is exhaustive to the audit standard used in ANS-469. The new seeding preserves completeness, and the required reruns reproduce the frozen logs exactly.

Two numerical statements in the README require correction: the matching count for \(p=8\), and the distribution of the fifteen-point control outputs. Neither affects the lower-bound proof.

The argument in `PRIOR_lower.md` is **PROVED when understood as a statement about the displayed bounds compared with the trivial sumset upper bound**. Exact calculations below remove the possible ambiguity left by its leading-order calculations.

## 1. Findings by location

References to the README and code refer to the submitted folder; references to `NOTE3.md` refer to the submitted version of that note.

| Location | Verdict | Finding |
|---|---|---|
| README lines 7–10: case split and centre requirements | **PROVED** | Lemma W gives \(p\ge6\), excludes the missing small-\(p\) cases, and supplies enough additional centres for every seeded search. |
| README lines 14–18: unchanged pruning | **PROVED** | The shared core of `flat5`, `flat6`, and `flat7` is byte-identical. The frozen `flat5.cpp` also matches its previously audited ANS-469 hash. |
| README lines 19–25: new seeding | **PROVED** | Three-pair matchings, full-group orbits, stabilizer orbits, and the ordering restriction cover every required configuration. |
| README line 22: “candidate total 12053” | **WRONG without qualification; repaired** | This is correct for \(p=6,7\). For \(p=8\), the total is **11,504**. The code and logs have the correct values. |
| README lines 27–28: modular faithfulness | **PROVED** | The determinant bound applies to the seeded relations, equality tests, and final-step direction comparisons. |
| README lines 34–39: main search results | **PROVED, computer-assisted** | All completed logs are consistent; fresh complete reruns cover \(p=11,10,9,8,7\), with four fresh \(p=6\) partitions. |
| README line 41: supplementary `flat7` run | **CORRECT supplementary evidence** | Its completed zero-result log is present, and its seeding is safe. It shares the search core and is not an independent implementation. |
| README line 46: nine- and ten-point controls | **CORRECT** | All twelve frozen control files match the expected classes, including after exact rational reconstruction. |
| README line 47: planar controls | **CORRECT** | Reconstruction confirms precisely the stated two cardinality profiles and their filtering by the extra-centre requirement. |
| README line 48: “64” detections of the known \(96/95\) configuration | **WRONG as a count; repaired** | There are **48 outputs with \(96/95\)** and **16 with \(94/93\)**. All 64 are valid three-dimensional fifteen-point MSTD configurations. |
| `PRIOR_lower.md` lines 7–9 | **CORRECT** | The quoted classical bounds and the Conlon–Lim size qualification are accurately stated. |
| `PRIOR_lower.md` lines 13–16 | **PROVED for the stated comparison** | Exact gaps establish that these lower bounds, compared only with \(n(n+1)/2\), do not yield Theorem 1. |

There is **no unresolved gap in the lower-bound proof** identified by this audit.

## 2. The mathematical reduction

Let
\[
r(s)=\#\{(x,y)\in A^2:x+y=s\},\qquad p=\max_s r(s).
\]
Translate a maximizing sum to zero. Then
\[
P=A\cap(-A),\qquad |P|=p,\qquad E=A\setminus P.
\]
Thus the initial configuration consists of \(\lfloor p/2\rfloor\) signed pairs, a zero point when \(p\) is odd, and \(12-p\) exceptional points. Every actual configuration is a specialization of this free configuration.

Because \(P\) contains a signed pair, its affine span contains zero. Consequently, linear dimension in these coordinates equals affine dimension.

### Lemma W and the required centres

I read ANS-485 first and checked the final energy argument in `NOTE3.md`, lines 55–65. Its relevant conclusion is
\[
\sum_{r(s)\ge6}w(r(s))
\ge\frac{2n^2-26n+108}{3},
\qquad
w(r)=(r-2)(r-4)-3[r\text{ odd}].
\]

The three singleton difference pairs are justified geometrically: the full-dimensional centrally symmetric polytope
\[
\operatorname{conv}(A)-\operatorname{conv}(A)
\]
has at least three opposite vertex pairs. An exposing functional shows that each such vertex has a unique representation as a difference of points of \(A\). Together with the sum–difference energy identity, this supplies the lower-energy estimates used in Lemma W. No Freiman bound is needed.

At \(n=12\), the lower bound is \(28\). Since
\[
w(6)=8,\qquad w(7)=12,\qquad w(8)=24,
\]
the necessary numbers of centres are:

| Maximum multiplicity \(p\) | Centres with \(r(s)\ge6\) | Further centres beyond the primary one |
|---:|---:|---:|
| 8 | at least 2 | at least 1 |
| 7 | at least 3 | at least 2 |
| 6 | at least 4 | at least 3 |

Therefore:

- \(p\le5\) is impossible;
- \(p=12\) makes all of \(A\) symmetric and hence balanced;
- the remaining cases are exactly \(p=11,\ldots,6\);
- imposing one further centre for \(p=8\), and two for \(p=7,6\), is safe.

For \(p=6\), the main search deliberately uses a weaker condition than Lemma W supplies. This enlarges the search and cannot omit a counterexample. The \(p=11,10,9\) searches use no additional-centre condition.

## 3. Exhaustiveness of the code

### The unchanged search core

The exact criterion underlying `analyse` is
\[
T=(P+P)\cup(P+E),\qquad
g=|(E+E)\setminus T|,\qquad
U=(A-A)\setminus T.
\]
Since \(P=-P\ne\varnothing\),
\[
|A+A|-|A-A|=g-|U|.
\]
The code’s `newE` is \(g\), and its `U` is precisely the uncovered difference set.

The marked-difference invariant is valid: marked values must remain distinct and outside the specialized \(T\). A quotient cannot increase \(g\). Hence reaching \(g\) marked values excludes MSTD.

The branching covers every specialization. An uncovered difference must either become covered by \(T\), coincide with an earlier marked value, or remain a new marked value. The code explicitly branches on the first two possibilities and then continues with the third.

The final codimension-one test is also safe. Every uncovered value removed by a quotient participates in an identification with \(T\) or another uncovered value. A successful final quotient therefore has one of the enumerated directions and passes the code’s necessary incidence threshold.

These arguments apply to:

- `flat5.cpp`, lines 21–75;
- `flat6.cpp`, lines 23–77;
- the identical core in `flat7.cpp`.

### The new seeding

The seeding in `flat6.cpp`, lines 96–129, is exhaustive.

A centre with \(r(s)\ge6\) has at least three disjoint off-diagonal representation pairs: a diagonal representation contributes at most one. No pair belonging to the primary signed pairs can represent a different centre.

The candidate matchings are therefore exactly those enumerated at lines 114–115. The group
\[
\Gamma=(C_2\wr S_{\lfloor p/2\rfloor})\times S_{12-p}
\]
preserves the initial configuration and primary centre.

For two further centres, select a three-pair matching for each and order them by full-group orbit number. Move the first matching to its orbit representative. The second then has orbit number at least that of the first, and the first matching’s stabilizer covers all its remaining possibilities. This justifies lines 120–128.

Point identifications and centre coincidences cannot be undone by further specialization. Their rejection is safe. After imposing the matching equations, `rec` starts with empty marks, so its invariant holds immediately.

I also audited the recursive stabilizer selection in `flat7.cpp`, lines 123–138. Its early call to the ordinary search when dimension reaches the target can weaken the requested centre condition, but cannot remove valid configurations.

### Independent orbit enumeration

I wrote a separate matching enumerator using six-element subsets and recursive perfect matchings, then computed orbits by breadth-first search under group generators. It reproduced:

| \(p\) | Candidate matchings | Full-group orbits | Group order |
|---:|---:|---:|---:|
| 6 | 12,053 | 17 | 34,560 |
| 7 | 12,053 | 39 | 5,760 |
| 8 | 11,504 | 21 | 9,216 |

Thus README line 22 needs the \(p=8\) qualification noted above; this is a documentation error, not an enumeration error.

### Faithfulness of arithmetic modulo \(16381\)

In the original free coordinates, all relation and equality rows have coefficient absolute-value sum at most four. Apart from rows \(\pm4e_i\), their Euclidean norm is at most \(\sqrt{10}\). A row \(\pm4e_i\) may be replaced by \(e_i\) over both \(\mathbb Q\) and the odd prime field.

The largest initial dimension is nine, for \(p=6\). Retaining dimension at least three permits relation rank at most six. Equality tests require augmented rank at most seven.

The final-step direction comparison also stays within this bound: it occurs at dimension four, with current rank at most five, and compares at most two additional rows. Hence every relevant minor satisfies
\[
|\det|\le(\sqrt{10})^7<3163<16381.
\]
Ranks and tested dependencies therefore agree over \(\mathbb Q\) and modulo \(16381\).

The implementation bounds are also adequate for these runs: at most nine coordinates are packed into 126 bits, and the marking budget is at most \(\binom{7}{2}=21<32\).

The obsolete modulus comment in `flat5.cpp`, line 2, should still be corrected. Its actual modulus is \(16381\).

## 4. Completion records and fresh reruns

All **70 manifest entries** matched their SHA-256 digests.

I freshly compiled the frozen sources with `g++ -O2 -std=c++17`. The following complete reruns produced output **byte-identical** to the corresponding frozen logs:

| \(p\) | Program and arguments | Nodes | Leaves | Found |
|---:|---|---:|---:|---:|
| 11 | `flat5 11 1 3 0 1` | 2,740 | 16,544 | 0 |
| 10 | `flat5 10 2 3 0 1` | 807,542 | 1,856,040 | 0 |
| 9 | `flat5 9 3 3 0 1 1` | 579,505 | 561,679 | 0 |
| 8 | `flat6 8 4 3 1 0 1` | 897,686 | 2,754,485 | 0 |
| 7 | `flat6 7 5 3 2 0 1` | 256,049 | 735,022 | 0 |

For \(p=6\), I freshly reran
`flat6 6 6 3 2 i 40`
for these four partitions:

| Partition \(i\) | Nodes | Leaves | Found |
|---:|---:|---:|---:|
| 0 | 159,469 | 957,469 | 0 |
| 13 | 32,690 | 250,556 | 0 |
| 27 | 26,794 | 213,324 | 0 |
| 39 | 127,784 | 674,472 | 0 |

Again, all four outputs were byte-identical to the frozen records.

I checked all **40** frozen \(p=6\) completion records. They cover identifiers \(0/40,\ldots,39/40\), share the same orbit header and 3,842-start enumeration, end with their matching `DONE` record, and contain no positive output. Their totals are
\[
\begin{aligned}
\text{nodes}&=6,875,463,\\
\text{final-step calls}&=2,961,716,\\
\text{leaves}&=38,642,495,\\
\text{searched starts}&=2,617.
\end{aligned}
\]
Partitioning occurs by successive seed number modulo 40, so these identifiers exhaust the seeds.

The supplementary `flat7` log also completes with zero positives, 1,241,263 nodes and 4,287,542 leaves. I inspected that completion record but did not freshly rerun the full supplementary search.

**Execution limitation:** the environment refused the requested niceness adjustment with `setpriority: Operation not permitted`. The executable nevertheless ran and completed under the same invocation. No workaround was attempted.

## 5. Controls and documentation corrections

### Nine- and ten-element classes

I independently counted sums, differences, maximum multiplicities, and additional large centres for all nine known nine-element classes and all 44 known ten-element classes.

All twelve frozen `flat6`/`flat7` control files matched their expected class subsets:

| Size | \(p\) | Further centres required | `flat6` classes | `flat7` classes |
|---:|---:|---:|---:|---:|
| 9 | 8 | 1 | 2 | — |
| 9 | 7 | 1 | 2 | — |
| 10 | 8 | 1 | 14 | — |
| 10 | 8 | 2 | 10 | 10 |
| 10 | 7 | 1 | 6 | — |
| 10 | 7 | 2 | 6 | 6 |
| 10 | 7 | 3 | — | 5 |
| 10 | 6 | 2 | 2 | 2 |
| 10 | 6 | 3 | — | 1 |

These comparisons were also performed after **exact rational reconstruction** from the recorded sum-equality equations, followed by rational affine normalization. They do not rely solely on finite-field equivalence.

I freshly reran the nine-point `flat6 7 2 1 1 0 1` control and the ten-point `flat6 6 4 1 2 0 1` control. Both outputs were byte-identical to the frozen files.

### Planar control

Exact reconstruction of the eleven-point, \(p=10\) outputs gives:

- `flat5`: 3,840 recorded configurations with \(52/51\), and 1,920 with \(48/47\);
- `flat6`, requiring another large centre: two recorded configurations, both \(48/47\).

The former profile has no further centre of multiplicity at least six; the latter has one. README line 47 is correct.

### Fifteen-point control: correction to README line 48

I freshly reran `flat6 14 1 3 1 0 1`; its output was byte-identical to the frozen log.

Direct finite-field counting and independent exact rational reconstruction both give:

| \(|A+A|\) | \(|A-A|\) | Recorded configurations |
|---:|---:|---:|
| 96 | 95 | 48 |
| 94 | 93 | 16 |

All have affine dimension three and maximum sum multiplicity 14. I explicitly verified that a reconstructed \(96/95\) output is affinely equivalent to the known fifteen-point example.

Thus line 48 should say:

> The search detects 64 fifteen-point, three-dimensional configurations: 48 have sumset/difference-set cardinalities \(96/95\), and 16 have \(94/93\). The known \(96/95\) example is recovered.

These are counts of recorded configurations, not a classification into affine classes. This correction has no bearing on the zero-result twelve-point searches.

## 6. Status of \(13\le m(3)\le15\)

**PROVED, computer-assisted:** the exhaustive reduction, faithful finite-field arithmetic, audited search, completion records, and fresh reruns exclude every twelve-element MSTD set of affine dimension at least three. Together with the previously audited exclusion through size eleven,
\[
m(3)\ge13.
\]

**PROVED by an explicit finite witness:** let
\[
\begin{aligned}
X=\{&(1,-2,2),(1,0,-2),(1,2,0),(3,0,2),\\
    &(5,0,-2),(5,0,0),(5,2,-2)\},
\end{aligned}
\]
and put
\[
A=X\cup(-X)\cup\{(1,0,0)\}.
\]
Fresh exact integer counting and exact rank calculation give
\[
|A|=15,\qquad |A+A|=96,\qquad |A-A|=95,
\qquad \dim_{\mathrm{aff}}A=3.
\]
Hence \(m(3)\le15\).

Therefore
\[
\boxed{13\le m(3)\le15.}
\]

The raw node counts, control counts and execution records are **numerical observations over the stated finite runs**. Their role in a proof comes from the exhaustive reduction and exactness arguments above. The conclusion is stronger than bounded-coordinate numerical evidence.

Neither \(m(3)=15\) nor the exclusion of sizes thirteen and fourteen is proved here.

## 7. `PRIOR_lower.md`

### Source statements

The introduction of Conlon–Lim records the Freiman–Heppes–Uhrin bound and Stanchescu’s three-dimensional bound. Its Theorem 1.2 explicitly requires \(|A|\) sufficiently large in terms of \(d\). Thus `PRIOR_lower.md`, lines 7–9, retains the necessary qualification correctly. [Conlon–Lim, *Difference sets in \(\mathbb R^d\)*, pp. 1–2](https://arxiv.org/pdf/2110.09053).

### Freiman–Heppes–Uhrin: PROVED limitation of the comparison

Write
\[
U(n)=\frac{n(n+1)}2,\qquad
L_F(n,d)=(d+1)n-\frac{d(d+1)}2.
\]
The exact gap is
\[
U(n)-L_F(n,d)
=\frac{(n-d)(n-d-1)}2.
\]
For admissible cardinalities \(n\ge d+1\), this is nonnegative, and it is positive for \(n\ge d+2\). In particular, it leaves a quadratic gap when \(n\sim cd\) with fixed \(c>1\).

Thus this comparison cannot give the uniform lower bound
\(n\ge2d-O(\sqrt d)\).

### Stanchescu/Conlon–Lim: PROVED limitation of the comparison

Even granting the conjectured expression at all cardinalities, define
\[
L_C(n,d)=
\left(2d-2+\frac1{d-1}\right)n-(2d^2-4d+3).
\]
Then
\[
2\bigl(U(n)-L_C(n,d)\bigr)
=n^2-\left(4d-5+\frac2{d-1}\right)n+4d^2-8d+6.
\]
For \(d\ge3\), this quadratic has discriminant
\[
17-8d-\frac4{d-1}+\frac4{(d-1)^2}<0.
\]
Its leading coefficient is positive, so
\[
U(n)>L_C(n,d)
\]
for every real \(n\).

For \(d=3\), this also covers Stanchescu’s bound directly:
\[
U(n)-\left(\frac92n-9\right)
=\frac{(n-4)^2+2}{2}>0.
\]

Consequently, even the hypothetical all-cardinality version does not exclude MSTD by this comparison. The actual Conlon–Lim size restriction supplies a separate reason not to apply its theorem uniformly in the regime \(n\asymp d\).

The leading-order calculations in lines 14–15 are correct. The exact calculations above additionally settle the equality cases hidden by those asymptotics.

The appropriate scope of line 13 is:

> The displayed difference-set lower bounds, compared only with the trivial upper bound for the sumset, do not yield Theorem 1.

This does not assert that no further structural consequence of those papers could ever contribute to another proof.

Theorem 1’s joint use of sum and difference collisions is indeed additional information absent from that direct comparison.

## 8. Reproducibility and scope

The working-folder artifacts are:

- `audit486.py` and `audit486.log`: manifest checks, shared-core comparison, all completion records, independent matching-orbit enumeration, and class controls;
- `run_jobs.py`, `reruns.log`, and individual `rerun_*.log` files: fresh executions;
- `lift_controls.py` and `lift_controls.log`: exact rational reconstruction and control comparisons;
- `finalize_checks.py` and `final_checks.log`: byte-for-byte rerun comparisons;
- `audit_summary.json`: partition totals and the checked fifteen-point witness.

The final verification completed successfully on **2026-12-24 JST**.

Literature work here verified the requested source statements and algebraic comparison. I also read the cited Mudgal and Mudgal–Schildkraut–Zakharov abstracts. I did not repeat ANS-485’s wider priority search, and this report makes **no novelty claim**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the programs and logs for twelve points and about notes (`README.md`, `NOTE3.md` and `PRIOR_lower.md`, not included), written before the text of [AMR-2026-032](../papers/mstd-dimension/paper.md). Lemma W is Lemma 6 of the paper, and the result is the lower bound in Theorem 2. The programs `flat5.cpp`, `flat6.cpp` and `flat7.cpp` are included unchanged in [`programs`](../papers/mstd-dimension/programs/flat6.cpp), and the logs that were checked are in `data/search12` and `data/controls`, partly under other names. The `README.md` of the report is not the one in the folder of the paper; [`SEARCH.md`](../papers/mstd-dimension/SEARCH.md) is a translation of it with the two corrections, and was not reviewed. “Theorem 1” is Theorem 1(b) of the paper. The scripts and logs of the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `5940094aa4e284f3354758fe7356c91f034c23b610428904c0aa98a848b57062`.
