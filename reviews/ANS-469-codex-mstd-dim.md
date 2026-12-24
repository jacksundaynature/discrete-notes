# Referee report: REQ-469

**Verdict: the requested bounds and constructions are PROVED, with one necessary hypothesis repair.** Lemma A is **WRONG as literally stated for \(P=\varnothing\)**; adding \(P\ne\varnothing\) repairs it. The computational lower bound \(m(3)\ge12\) passes the code audit, partial reruns, and completion-log checks described below.

The eleven-point planar example must be attributed to Wilcox. The nine-point exclusion can now be justified entirely by the project’s computation and the hand argument below, without using Penman–Wells or Herrmann as an input.

All line references are to the frozen `NOTE2.md` and `ADDENDUM_427.md`. Here “spanning” means full **affine dimension**, as specified in NOTE2, rather than generation of the entire ambient lattice.

## 1. Findings by location

| Location | Verdict | Finding |
|---|---|---|
| ADDENDUM, lines 3–5 | **PROVED** | Wilcox’s dated log contains the eleven-point example and thirteen-point examples. |
| ADDENDUM, lines 7–8 | **PROVED, with bibliographic precision** | Herrmann treats sizes \(6\)–\(9\), using a Hegarty-inspired collision search. His size-nine discussion cites Penman–Wells’s classification; it does not explicitly name “Theorem 22” there. |
| ADDENDUM, lines 9–10 | **PROVED, computer-assisted** | The nine-point planar exclusion needs no external classification. |
| ADDENDUM, lines 11–14 | **PROVED** | The hand exclusion of \(p=4,5\) is correct. A complete derivation is supplied below. |
| ADDENDUM, line 15 | **PROVED** | Under specialization, \(|(E+E)\setminus T|\) cannot increase. |
| NOTE2, lines 7–10 | **WRONG literally; repaired** | Require \(P\ne\varnothing\). The criterion and excess-one conclusion then hold. |
| NOTE2, lines 14–15 | **PROVED** | The construction gives \(m(d)\le6d-1\) for \(d\ge2\). |
| NOTE2, lines 19–22 | **PROVED** | The one-row and two-row obstructions hold under the stated restriction on triples. |
| NOTE2, lines 26, 45–48 | **PROVED by exact finite verification** | The examples have the stated cardinalities, sumsets, difference sets, and affine dimensions. |
| NOTE2, lines 29–30 | **PROVED, computer-assisted** | \(12\le m(3)\le15\). |
| NOTE2, lines 36 | **PROVED, computer-assisted** | The completed outputs give \(H(10)=44\), with maximum normalized diameter \(34\). |
| NOTE2, lines 40–44 | **PROVED** | The gluing lemma and \(\limsup m(d)/d\le16/3\) are correct. |
| NOTE2, lines 50–51 | **PROVED** | The restricted-type bound \(|A|\ge3(d-1)+1\) is correct. |
| NOTE2, line 30 | **CONJECTURE** | \(m(3)=15\) remains conjectural. |

The additional restricted-type exclusions at NOTE2 line 27 were not independently replayed in their entirety: my fresh runs cover \(p=10,11\), but not \(p=12,13\). The audited algorithm supports those cases; this report distinguishes that audit from a complete fresh rerun.

## 2. ADDENDUM: attribution and the nine-point argument

### Wilcox’s example

I retrieved `3x8.log` at commit
`f48e61522286ff712f3c561b728afdd6dbaa3902`
and checked the commit metadata. Both author and committer dates are **2013-06-27**. Its first set is precisely the eleven-point set printed in the addendum. Lines 14 and 16 also contain thirteen-point examples. [Wilcox’s log](https://github.com/wilcoxjay/mstd2d/blob/f48e61522286ff712f3c561b728afdd6dbaa3902/3x8.log), [commit](https://github.com/wilcoxjay/mstd2d/commit/f48e61522286ff712f3c561b728afdd6dbaa3902).

The \(g=3\) family in the earlier NOTE has rows
\[
\{0,2,4\},\qquad \{-2,-1,0,4,5\},\qquad \{-1,1,3\}.
\]
The unimodular affine map
\[
(x,y)\longmapsto (y,x-y+3)
\]
takes it exactly to Wilcox’s first recorded set. Independent set operations give
\[
|A|=11,\qquad |A+A|=48,\qquad |A-A|=47,
\qquad \dim_{\rm aff}A=2.
\]

Thus the example is already recorded in Wilcox’s work. Through the dimension-to-infinitude reduction, it also supplies the upper bound \(n_0\le11\); that consequence should not be presented as arising from a newly discovered example.

The retrieved README consists of a title and one descriptive sentence, with no statement about \(H(k)\). [README](https://github.com/wilcoxjay/mstd2d/blob/master/README.md).

### PROVED: completion of the \(p=4,5\) cases

Let \(A=\{a_0<\cdots<a_8\}\subset\mathbb Z\), and suppose its maximum ordered sum multiplicity is at most five. Put
\[
S=|A+A|,\qquad
E=\sum_s r(s)^2,
\]
where \(r(s)=\#\{(a,b)\in A^2:a+b=s\}\).

Exactly nine multiplicities \(r(s)\) are odd. For \(1\le r\le5\),
\[
r^2\le6r-8+3\mathbf1_{\{r\ {\rm odd}\}},
\]
so
\[
E\le513-8S. \tag{1}
\]

Let \(t\) be the number of positive differences. Their multiplicities total \(36\), and the largest difference has multiplicity one. Therefore
\[
E\ge83+\frac{2450}{t-1}.
\]
If \(A\) is MSTD, then \(t\le\lfloor(S-2)/2\rfloor\), giving
\[
E\ge83+\frac{4900}{S-4}.
\]
Combining this with (1) yields
\[
8S^2-462S+6620\le0,
\]
hence \(27\le S\le31\).

The second-largest positive difference has multiplicity at most two. Minimizing the sum of squares with these first two caps gives:

| \(S\) | Maximum possible \(t\) | Upper bound (1) | Minimum difference energy |
|---:|---:|---:|---:|
| 27 | 12 | 297 | 313 |
| 28 | 13 | 289 | 289 |
| 29 | 13 | 281 | 289 |
| 30 | 14 | 273 | 277 |
| 31 | 14 | 265 | 277 |

For example, the minimizing multiplicities at \(t=13\) are
\[
1,2,\underbrace{3,\ldots,3}_{11\text{ times}}.
\]
Thus only \(S=28\) survives, and its multiplicities, in decreasing order of the **difference values**, must be exactly this sequence.

Multiplicity two for the second-largest difference forces
\[
a_8-a_1=a_7-a_0.
\]
After removing the largest two difference values, the next candidates are
\[
a_8-a_2,\qquad a_7-a_1,\qquad a_6-a_0.
\]
Multiplicity three forces all three to agree. Consequently,
\[
a_1-a_0=a_2-a_1=a_7-a_6=a_8-a_7.
\]
These are four distinct representations of the same positive difference, contradicting the maximum multiplicity three.

This proves the addendum’s argument, including both \(p=4\) and \(p=5\), and in fact excludes every \(p\le5\).

### Computational consequences and independence from the literature

I inspected `small2d.txt`, which records completed zero-result searches for nine points and \(p=8,7,6,5,4\). The hand proof above removes the need for the \(p\le5\) cases.

For the one-dimensional classification, I independently reconstructed the rational configurations from the saved \(p=6,7,8\) outputs, using exact sum-equality equations rather than bounded rational reconstruction:

- \(p=6\): no positive configurations;
- \(p=7,8\): exactly nine normalized affine classes;
- all recorded positive configurations have dimension one.

Together with the audited exhaustive method, this establishes \(H(9)=9\) without an external classification input. The earlier report’s reliance on Herrmann for this step can therefore be removed.

Finally, ADDENDUM line 15 is correct: under a quotient map, every new sum outside the specialized \(T\) comes from a previously new sum. Hence the number of such sums cannot increase. Reversing the operation, by removing relations, cannot decrease it.

## 3. NOTE2: the symmetric-plus-one-point criterion

### Necessary repair

At lines 7–8, add **\(P\ne\varnothing\)**.

Without it, take \(P=\varnothing\) and \(e=1\in\mathbb Z\). Conditions (a) and (b) hold, but \(A=\{1\}\) has one sum and one difference.

### PROVED criterion

Let \(P=-P\ne\varnothing\), \(e\notin P\), and \(A=P\cup\{e\}\). Set
\[
T=(P+P)\cup(P+e).
\]
Since \(0\in P+P\),
\[
A+A=T\cup\{2e\},\qquad
A-A=T\cup(P-e).
\]
Therefore \(A\) is MSTD precisely when
\[
2e\notin T,\qquad P-e\subseteq T. \tag{2}
\]
Indeed, the sumset can exceed \(|T|\) by at most one, while the difference set contains \(T\).

Because \(e\notin P\), we automatically have \(2e\notin P+e\). Under \(2e\notin P+P\), an equality
\[
p-e=q+e,\qquad p,q\in P,
\]
is impossible: it would give \(2e=p-q\in P+P\). Thus (2) is equivalent to
\[
2e\notin P+P,\qquad P-e\subseteq P+P.
\]
Using \(P=-P\), the second condition says exactly that every \(p\in P\) occurs in a triple
\[
p+q+r=e,\qquad q,r\in P.
\]
When these conditions hold, the excess is exactly one. This proves Lemma A after the repair.

### Sections B and C

The construction in Section B consists of planar family blocks sharing their central row. Their centered symmetric parts have the same intersection with the distinguished axis, so the gluing lemma below applies. Its cardinality is
\[
2g-1+6(d-1),
\]
giving \(m(d)\le6d-1\) at \(g=3\).

The obstruction in Section C is also correct under its explicit restriction on triple supports. A row containing only \(x\) would require the forbidden central point \(e\). For a row containing \(x,x+t\), the two triples force \(e+t,e-t\in P\), whose sum is \(2e\). No conclusion of this kind follows when triples may mix additional off-axis rows, as line 22 correctly notes.

## 4. PROVED: gluing and the asymptotic upper bound

Realize the spaces as
\[
V=\mathbb Qe\oplus\bigoplus_i W_i,
\qquad V_i=\mathbb Qe\oplus W_i.
\]
This gives the asserted dimension \(1+\sum_i(d_i-1)\).

Let the \(P_i\) satisfy the repaired criterion and have the same axial intersection. Every triple witness remains available in \(P=\bigcup_iP_i\).

If \(2e=p+q\), with \(p\in P_i\), \(q\in P_j\), and \(i\ne j\), then
\[
p=2e-q\in V_i\cap V_j=\mathbb Qe.
\]
Both points are axial, and the common-intersection hypothesis places both in \(P_i\), contradicting its criterion. Thus the gluing lemma is proved.

### A finite certificate for the four-dimensional block

Number the ten representatives at NOTE2 line 46 as \(x_1,\ldots,x_{10}\), in their printed order, and let \(P=\{\pm x_i\}\), \(e=(3,0,0,0)\).

The following eight identities cover every point of \(P\):
\[
\begin{aligned}
x_7-x_1+x_9&=e, &
-x_8+x_4+x_{10}&=e,\\
-x_9-x_3+x_8&=e, &
x_1+x_2-x_5&=e,\\
-x_2-x_6-x_7&=e, &
x_5+x_6+x_{10}&=e,\\
x_3-x_4+x_{10}&=e, &
-x_{10}+2x_9&=e.
\end{aligned}
\]
A direct pair check gives the axial first coordinates of \(P+P\) as
\[
0,\ \pm2,\ \pm4,\ \pm8,\ \pm10,\ \pm12,\ \pm14.
\]
In particular, \(2e=(6,0,0,0)\notin P+P\).

The off-axis projections of \(x_1,x_2,x_3\) are independent, and \(x_9\) supplies the axis. Thus this block has affine dimension four and satisfies Lemma A.

Its symmetric axial part is \(\{\pm5,\pm7\}\). Gluing \(t\) copies therefore gives
\[
|P|=4+16t,\qquad \dim V=3t+1,
\]
and hence
\[
m(3t+1)\le16t+5\qquad(t\ge1).
\]

For the remaining dimensions, use the planar symmetric block
\[
\{\pm(5,0),\pm(7,0),\pm(3,1),\pm(-1,1),\pm(-5,1)\},
\]
with extra point \((3,0)\). It satisfies the same criterion and shares the same four axial points. Each attachment adds one dimension and six points. Consequently,
\[
m(3t+2)\le16t+11,\qquad
m(3t+3)\le16t+17,
\]
which proves
\[
\boxed{\displaystyle\limsup_{d\to\infty}\frac{m(d)}d\le\frac{16}{3}}.
\]

## 5. PROVED: the restricted-type lower bound

Consider an MSTD set \(A=P\cup\{e\}\) of the repaired type, with affine dimension \(d\). Necessarily \(e\ne0\).

Let \(m'\) be the number of off-axis pairs \(\{\pm v_j\}\). Their images span the \((d-1)\)-dimensional quotient by \(\mathbb Qe\).

Greedily choose valid triples, each containing an off-axis pair not previously covered, until all \(m'\) pairs are covered. No valid triple can contain both \(v\) and \(-v\): its remaining point would be \(e\notin P\). Thus each newly covered pair has a nonzero coefficient in the corresponding quotient relation.

The selected relation vectors are independent, because each introduces a coordinate absent from all earlier relations. If there are \(s\) selected triples, then \(s\ge m'/3\), since a triple covers at most three pairs. Therefore
\[
d-1\le m'-s\le\frac{2m'}3.
\]
It follows that
\[
|A|=|P|+1\ge2m'+1\ge3(d-1)+1.
\]

This proves NOTE2 lines 50–51. It is a bound within the specified type, not an unrestricted lower bound for \(m(d)\).

## 6. Exact verification of the examples

Independent integer set operations and rational Gaussian elimination gave:

| Construction | \(|A|\) | \(|A+A|\) | \(|A-A|\) | Affine dimension |
|---|---:|---:|---:|---:|
| Example from `run3d.txt` | 15 | 96 | 95 | 3 |
| Four-dimensional block | 21 | 182 | 181 | 4 |
| Two glued blocks | 37 | 566 | 565 | 7 |
| Three glued blocks | 53 | 1166 | 1165 | 10 |

For reference, an affine equivalent form of the fifteen-point example is
\[
A=\{(1,0,0)\}\cup\{\pm v:v\in X\},
\]
where
\[
X=\{
(1,-2,2),(1,0,-2),(1,2,0),(3,0,2),
(5,0,-2),(5,0,0),(5,2,-2)
\}.
\]
Thus the claimed upper bounds \(m(3)\le15\), \(m(4)\le21\), and \(m(7)\le37\) are verified.

## 7. Computer-assisted proof that \(m(3)\ge12\)

The exclusion of cardinalities at most ten is inherited from the earlier reviewed result. For eleven points, the case split is complete.

### PROVED by hand: \(p\ge6\)

Suppose an eleven-point MSTD set had maximum ordered sum multiplicity at most five. The same multiplicity inequality used above gives
\[
E\le759-8S.
\]
The positive difference multiplicities total \(55\), and their largest value has multiplicity one. Hence
\[
E\ge123+\frac{5832}{t-1}
 \ge123+\frac{11664}{S-4}.
\]
Combining these inequalities requires
\[
8S^2-668S+14208\le0.
\]
Its discriminant is \(-8432\), so this is impossible.

The case \(p=11\) is symmetric and therefore balanced. Only \(p=6,\ldots,10\) require searching.

### Code audit

I checked `flat5.cpp`, including:

- the initial configuration of signed pairs, a possible central zero, and exceptional points;
- distinctness and maximum-multiplicity pruning, lines 21–35;
- quotienting by a relation, lines 36–39;
- marked-difference branching, lines 53–75;
- the final codimension-one test, lines 43–51;
- symmetry reduction and frontier partitioning, lines 77–101.

The branch invariant is valid. Along a surviving specialization, each processed difference is covered by \(T\), identified with a marked representative, or marked as a distinct uncovered value. The number of available new sums cannot increase under specialization. Thus reaching that many marked values excludes MSTD.

The final-step filter is also safe: a successful quotient must remove enough current uncovered values, and every removed value participates in an enumerated identification direction.

**Documentation repair:** line 2 retains an obsolete modulus comment. The actual modulus at line 12 is \(16381\). For these eleven-point, target-three searches, the initial dimension is at most eight; imposed relations have rank at most five, and a queried equality needs augmented rank at most six. Original integer relation rows have norm at most four, so
\[
|\det|\le4^6=4096<16381.
\]
This proves modular faithfulness for the cases used here. The stale header should be replaced with this scoped argument.

### Reruns and completed partitions

Freshly compiling `flat5.cpp`, I obtained:

| \(p\) | Exceptional points | Target dimension | Reported nodes | Positive configurations |
|---:|---:|---:|---:|---:|
| 10 | 1 | 3 | 1,850 | 0 |
| 9 | 2 | 3 | 9,528 | 0 |
| 8 | 3 | 3 | 1,457,981 | 0 |
| 7 | 4 | 3 | 4,837,563 | 0 |

For \(p=6\), I audited all twenty saved partitions. Every partition has its matching completion record and zero positives. All record the same 4,902-state frontier. Their reported totals are 29,904,488 nodes and 65,287,231 tested leaves.

This checks the complete case split and establishes
\[
\boxed{12\le m(3)\le15}.
\]
It does not establish \(m(3)=15\).

## 8. NOTE2 Section E: \(H(10)=44\)

I checked all 300 completion records in `out/p6d1/`. Their frontier descriptions agree and their partition identifiers cover the entire declared range.

Exact rational reconstruction of the saved positive configurations gives precisely two \(p=6\) classes:
\[
\begin{aligned}
&\{0,1,2,5,7,11,12,14,16,17\},\\
&\{0,1,2,5,8,10,14,15,17,18\}.
\end{aligned}
\]
They are distinct from the 42 normalized classes recorded for \(p\ge7\). The resulting 44-class union agrees exactly with the saved bounded-diameter enumeration, and its maximum normalized diameter is \(34\).

Together with the previously reviewed exhaustive reduction and \(p\ge6\) exclusion, this verifies the computer-assisted conclusion \(H(10)=44\). I did not rerun the entire 300-part search.

## 9. Literature scope and reproducibility

Literature checks in this review were made on **2026-12-24 JST**:

- Wilcox’s pinned log, commit metadata, and README were retrieved.
- Herrmann’s local v2 text was read, particularly the main results, the search description on pages 11–12, and the size-nine discussion on page 16. It describes classifications through size nine and a Hegarty-inspired collision search; the present search instead begins with a maximum symmetric subset. Both methods use linear collision relations. [Herrmann, v2](https://arxiv.org/abs/2608.22189v2).
- Web searches used the phrases `MSTD sets affine dimension minimum cardinality Z^d`, `"MSTD" "16/3"`, and `"MSTD" "Wilcox" eleven`.
- Direct web retrieval of Herrmann’s arXiv pages and the two attempted OEIS entries failed. Those failed requests are not counted as successful source checks.

ADDENDUM line 6 should remain a statement about the author’s stated search range, not a general priority assertion. This report makes **no novelty claim**.

The working-folder artifacts are `verify_469.py`, `energy_469.py`, `lift_classes.py`, their output logs, the four eleven-point rerun logs, `triple_witnesses.json`, and `review_manifest.json`. The verification scripts completed successfully.

The environment refused the requested niceness adjustment. The command nevertheless executed and completed its small restricted-type run; no workaround for the priority restriction was attempted.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about notes (`NOTE2.md` and `ADDENDUM_427.md`, not included; “the earlier NOTE” is not included either), written before the text of [AMR-2026-032](../papers/mstd-dimension/paper.md). Lemma A is Lemma 4 of the paper, the gluing lemma is Lemma 5, the upper bounds are Theorem 1(a), and the bound for symmetric sets with one more point is Theorem 3. The bound m(3) ≥ 12 is improved to 13 in Theorem 2. The values H(9) = 9 and H(10) = 44 are in the preprint of Zhu, reference 3 of the paper, which the report does not mention; the paper does not claim them. The program [`flat5.cpp`](../papers/mstd-dimension/programs/flat5.cpp) is included, with the old comment in its second line. The scripts and logs of the review are not included. The report above is unchanged. SHA-256 of the original report: `45082811f642fd97ebf5ecb0fce23b41734f014c6e343117d6438d75af8a9e7e`.
