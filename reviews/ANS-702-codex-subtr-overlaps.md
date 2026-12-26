**ANS-702 — Review of the repaired manuscript on overlapping kinks**

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the text of version 1 of [AMR-2026-078](../papers/subtraction-games-kink-overlaps/paper.md) before its last changes; the line numbers and the SHA-256 of `paper.md` refer to that text. Afterwards the sentence on Lemma 2.2(c) in Section 5 was corrected as Section 8 of the report asks, a paragraph on the checks of this review was added there, and the statements about the reviews in `paper.md`, `README.md` and the tables of this repository were updated. The statements, the proofs, the program and its outputs were not changed. The programs of the reviewer are not included. In this copy the request number in the title is replaced; nothing else was changed. SHA-256 of the original report: `cd3f8c568a1d64fb54bad2be18ba8a062dcffe7c50407c0952326547f46c1c1c`.

**Overall verdict: ADEQUATE mathematically.** Lemma 4.2 with the new weight
\[
\omega=\min(2m,m+4)
\]
is **PROVED**, including its base case and all induction transitions. The other requested lemmas and the deduction of Theorem 1 are also **PROVED**, relative to the background facts quoted from [I] and [II]. I found no counterexample to the current mathematical statements.

There is one minor **NEEDS FIX** concerning the description of computational coverage: `paper.md:296` overstates where the submitted program tests Lemma 2.2(c).

All manuscript line references below refer to the frozen `paper.md`, whose SHA-256 is:

```text
1c4dd89a831bd4827987677285960398292128ddea10e4ea9b3545a60e8ca1d1
```

This was a non-blind review. The numerical generator uses the subtraction-game recurrence directly and imports no submitted code. The quoted foundational results of [I], [II] and [L] were treated as background; this review does not supply new proofs of those external results.

| Item | Verdict | References |
|---|---|---|
| Lemma 2.1(a)–(c) | **PROVED** | 93–104 |
| Early removal and property (E) | **PROVED** | 106–108 |
| Lemmas 2.2–2.5 | **PROVED** | 112–155 |
| Lemma 3.1, especially (d) | **PROVED** | 165–187 |
| Lemma 3.2 | **PROVED** | 189–199 |
| Lemma 4.1 and its accounting | **PROVED** | 203–246 |
| Repaired Lemma 4.2 | **PROVED** | 258–270 |
| Theorem 1 and its corollary | **PROVED** | 254–256 |
| Theorems 2 and 4; Corollaries 3, 5 and 6 | **PROVED** | 248–288 |
| Numerical results through \(a+b\le160\) | **ADEQUATE** | 62–72, 290–302 |
| Description “In each lap: … 2.2” | **NEEDS FIX**, minor coverage wording | 296 |
| Use of the old unsupported argument | **No surviving use found in the current proofs** | 54, 262–270, 302, 319; program 174–177 |

**1. Counterexample search and reproducibility**

I first wrote `direct_rows.cpp` from the definition
\[
z(n)=1
\quad\Longleftrightarrow\quad
\text{every legal predecessor }z(n-a),z(n-b),z(n-c)\text{ is }0.
\]
It generates the Boolean sequence directly, using \(c=2h^2+r\), and extracts each row from the last occurrence of each residue in its lap.

The separate `independent_check.py` reconstructs kink identities, early removals, marks, segments, cycles and words. It checks the previous-lap assertion in Lemma 2.1(b), the local configurations of Lemma 2.4, deletion copying in Lemma 3.1(d), zero-path existence, both potential inequalities, and the waiting claim of Lemma 4.2 from intermediate states as well as from initial states.

**NUMERICAL:** The range was every coprime pair \(1\le a<b\), every residue \(0\le r<a+b\), and \(3\le a+b\le160\). This comprises:

- 416,966 triples;
- 340,824 applicable histories with survivors, outside case (H);
- 975,871 recorded laps.

No tested assertion failed. In particular, the independent checker completed:

| Check | Number |
|---|---:|
| Previous-overlap/sign assertions in Lemma 2.1(b) | 77,568 |
| Lemma 3.1(d) value-copying comparisons | 5,807,522 |
| Lemma 3.1(d) deletion-copying comparisons | 324,337 |
| Intermediate-state waiting comparisons for Lemma 4.2 | 1,079,529 |
| Initial reversed-P quotas in Lemma 4.2 | 12,421 |
| P mergers | 33 |

These are counts of executed comparisons or events, not independent mathematical proofs.

I also compiled the submitted `words.cpp` and ran its four documented ranges sequentially. All four runs returned success, and all four outputs matched the stored logs byte for byte. All **eight manifest entries** matched their SHA-256 checksums.

The reproduced totals agree with the manuscript:

| Quantity | Reproduced total |
|---|---:|
| Case (H) | 72,903 |
| \(\kappa=0\), outside (H) | 3,239 |
| \(\Delta>0\) | 58,982 |
| \(\Delta>0\), without (K) | 34,824 |
| Covered by Theorem 1 | 12,642 |
| Covered next by Corollary 3 | 13,597 |
| Covered next by Corollary 6(i) | 8,187 |
| Covered next by Corollary 6(ii) | 282 |
| Remaining uncovered classes | 116 |

Thus \(\Delta\le\Lambda\) for all 340,824 applicable classes is independently supported **numerically in this finite range**. Its unrestricted version remains a conjecture.

All programs and scratch outputs were written in the assigned working directory. Computations ran sequentially, without `nice`. The largest generated Boolean sequence contained 2,376,461 entries, and the largest history contained 46 recorded laps; the checker streams the input histories.

**Blocked measurement:** `/usr/bin/time -l` failed when its resource-reporting step attempted the prohibited `sysctl kern.clockrate` operation. The checker had completed and printed its full totals, but the timing wrapper returned failure. I did not bypass that restriction and obtained no peak-RSS measurement.

**2. Lemma 4.2: the repair is valid**

**PROVED.** References: `paper.md:258–270`.

Write the induction thresholds as
\[
A_k=\max(k,2k-5),\qquad B_k=\max(1,2k-2).
\]
The claim is that I(\(m\)) with \(m\ge A_k\), or V(\(m\)) with \(m\ge B_k\), forces the first F to remain zero for the next \(k\) laps, truncated when either original neighbor of P disappears.

The structural facts used at line 264 are sufficient. Deletions from an F-block occur at its terminal F-to-B turn. At most two F's from that block disappear in one step: one ordinary pair, or an outer pair together with its single nested pair. Lemma 2.4 excludes deeper nesting at that turn.

The **base case \(k=1\)** is immediate: both thresholds require \(m\ge1\), so the first F is zero in the current lap.

For the induction step, suppose \(k\ge2\) and both original neighbors of P remain through the current step. If one disappears, there is no further lap to establish beyond the prescribed cutoff.

The four transitions are as follows.

| Transition | Available zero prefix in the next lap | Threshold needed for \(k-1\) |
|---|---|---|
| I \(\to\) I | \(m'\ge m-1\ge\max(k-1,2k-6)\) | \(A_{k-1}=\max(k-1,2k-7)\) |
| I \(\to\) V | \(m'\ge m+1\ge\max(1,2k-4)\) | \(B_{k-1}=\max(1,2k-4)\) |
| V \(\to\) V | \(m'\ge\max(1,m-2)\ge\max(1,2k-4)\) | \(B_{k-1}\) |
| V \(\to\) I | The same lower bound | \(A_{k-1}\le\max(1,2k-4)\) |

The reasons behind these bounds are essential:

- **I \(\to\) I:** None of the first \(m\) zero F's can disappear. Such a deletion group would also contain the following value-1 F, contradicting the common-value rule of Lemma 3.1(c). The first \(m-1\) F's retain zero by Lemma 3.1(d).
- **I \(\to\) V:** The old value-1 F cannot disappear. Otherwise the preceding, surviving F would copy value 1 from its deletion group, contradicting the new V state. Hence that old F remains and becomes zero. Together with the preceding \(m\) F's, this gives at least \(m+1\) zeros.
- **V \(\to\) V or I:** Every surviving F of the old all-zero block remains zero. Its possible source is another zero F or a zero deletion group. At most two terminal F's disappear. A merger can extend the block, possibly producing an I state, but cannot invalidate the retained zero prefix.

The small case \(k=2\), V(1), is covered: if the distinguished first F remains, at least one zero remains. This is why the lower bound is \(\max(1,m-2)\), rather than merely \(m-2\).

For the final weight, put \(k=\lceil\omega/2\rceil\).

- If \(m=0\), then \(\omega=0\), and the assertion is vacuous.
- In state I, \(\omega=\min(2m,m+4)\). Consequently \(k\le m\) and \(2k-5\le m\), so \(m\ge A_k\).
- In state V, \(\omega=m+1\). Consequently \(2k-2\le m\), so \(m\ge B_k\).

The cutoff argument at line 270 is also correct. Let step \(d\) be the first disappearance of an original neighbor of P.

If \(d\ge k-1\), there are already \(k\ge\omega/2\) zero laps. If \(d<k-1\), F is zero in every lap \(0,\ldots,d\). F cannot disappear in step \(d\), because its group would then have the value 1 of the reversed P. Thus B disappears. Every original B in the preceding B-block must have disappeared by then, and at most two disappear per step. Therefore
\[
\beta\le2(d+1).
\]
The \(d+1\) available zero laps consequently supply at least \(\beta/2\), and hence at least \(\min(\beta,\omega)/2\).

This completes the repaired proof.

**3. Lemma 2.1 and property (E)**

**PROVED.** References: `paper.md:93–108`.

There is no missing initial case: neighboring kinks do not occur in \(K_0\), so the pullback argument always has \(t\ge1\).

For adjacent current kinks at \(q,q\oplus1\), their preceding positions must be \(q\ominus1,q\oplus2\), with preceding signs \(+1,-1\). Their preceding separation is 3; the neighboring positions excluded at line 98 follow because both kinks survived that preceding step.

For **(a)**, a v mark on the current right kink's edge has only two possible origins:

- From \(q\oplus2\) with sign \(-1\): this was an overlap whose two kinks survived, contradicting (K2).
- From \(q\) with sign \(+1\): (K1) forces \(q\in Y_{t-1}\), and hence \(q\oplus1\notin Y_{t-1}\). Together with the kink at \(q\oplus2\), this creates the forbidden preceding kink at \(q\oplus1\).

For **(b)**, a v mark on the current left kink's edge cannot come from \(q\oplus1\) with sign \(-1\), because (K1) would place \(q\oplus2\) in \(Y_{t-1}\). It therefore comes from the preceding left kink's edge with sign \(+1\). A current right neighbor of its source contradicts (a); a current left neighbor would force its preceding sign to be \(-1\). Thus its source is isolated.

For **(c)**, if both members of the overlap survive, (K2) gives sign \(+1\). If its source is itself in an adjacent pair, pulling back the overlap gives preceding sign \(+1\); therefore it is the left member and again has current sign \(+1\). A negative-sign overlap must consequently have an isolated source and a disappearing target. Part (a) excludes the right member as that target.

Early removal is therefore legitimate. Filling the indicated point removes precisely the neighboring pair. No other remaining v mark is incident with that point, so the other signs and the required (K1) statements remain valid. Every negative-sign common edge has been removed, establishing **(E)**.

**4. Lemma 2.4 and the loss accounting**

**PROVED.** References: `paper.md:131–155`.

For an ordinary neighboring pair, Lemma 2.1 and (E) leave exactly cases (a), (b) and (c1). Its translated v marks bound a length-1 In segment; a p mark cannot occur on the right v edge, since that v mark has negative sign and (E) applies.

For **(c2)**, pulling back the early-removal configuration gives the common edge at \(p_i\), source sign \(+1\), and the length-3 mixed In segment of loss 1. The exclusions at line 142 leave no additional mark inside that mixed segment.

Between \(v_i\) and \(v_j\), either there is the single length-3 In segment, or the first and last In segments have length 1 and end at interior p marks. Those interior p marks form an adjacent pair with an intervening length-1 Out segment. This is case (b), so it contains no further nesting.

The accounting at line 153 correctly charges **one additional unit for the outer (c2) event**, including when an ordinary pair is nested inside it. The inner pair does not generate a second additional unit. Thus, for a continuing cycle,
\[
q_t(C)=\ell_t(C)+e_t(C)
\]
and
\[
\sum_{t<T}q_t(C)\le\Lambda-L_0
\]
are justified.

**5. Lemma 3.1(d), the zero path, and Lemma 4.1**

**Lemma 3.1(d): PROVED.** References: `paper.md:173–187`.

The segment selected by the stated next/previous convention is incident with \(v_x\), so it cannot be P.

If its other kink remains, a \([v,v]\) segment has equal endpoint values and preserves their physical sides. For a mixed segment, both kinks have the same F/B orientation, and Lemma 2.3 gives retention or copying. Unequal values retained across the mixed segment require length at least 3 and therefore loss 1.

If the other kink disappears, contraction gives a new segment incident with \(v_x\). Its traversal direction is the common direction of the disappearing group. Lemma 3.1(a) then forces the new value of \(x\) to equal that group's value. This proves the final assertion of (d), including nested deletion.

**Lemma 3.2: PROVED.** References: 189–199.

The persistent length-1 mixed segment used in the backward construction supplies
\[
f_{s+1}(y)=f_s(n)
\]
while both endpoints remain. The remark at line 187 prevents \(y\) from disappearing before \(n\). The three subsequent possibilities—permanent survival, disappearance of \(n\) alone, or simultaneous disappearance—are handled correctly. In the simultaneous case both belong to the same deletion group.

**Lemma 4.1: PROVED.** References: 203–246.

The run-boundary table has the stated lower bounds. For \(\theta=1\), deletion pairs have total weight zero, including nested pairs. Ordinary runs contribute nonnegatively, the run containing \(x\) contributes at least 2, and each counted left-hand run ending at P contributes at least 2.

For \(\theta=0\), absence of reversed P prevents runs from crossing a P. The only potentially negative deletion contribution on the left comes from one pair, or two nested pairs. In the nested case the additional unit \(e_t(C)\) supplies precisely the missing unit. The zero path crosses only deleted zero groups, preserving the required side assignments.

**6. Theorem 1 and the other deductions**

**Theorem 1: PROVED.** References: `paper.md:252–256`.

Its current proof does **not** depend on Lemma 4.2. Summing Lemma 4.1(ii), omitting the nonnegative \(n_t\) terms, and using the loss budget gives Corollary 5:
\[
\Delta\le\Lambda-L_0+Q_0.
\]
If the initial row has no overlap, then
\[
Q_0\le |K_0|\le L_0,
\]
so \(\Delta\le\Lambda\).

Because \(K_0\) is an interval of \(\delta\) consecutive ordinary residues and \(0<\delta\le a<h/2\), it is disjoint from its translate by \(r\) exactly when
\[
\delta\le r\le h-\delta.
\]
The interval \([a,b]\) lies inside this interval. The corollary then follows from the quoted results of [II], with its separate case-(H) argument as stated.

**Theorems 2 and 4 and Corollaries 3, 5 and 6: PROVED.**

The remaining delicate point is allocation in the proof of Theorem 4, lines 278–286. An initial reversed P is charged only while both its original neighboring kinks remain. Before that cutoff, it cannot merge with another P. When its following F is zero, it ends a distinct run counted by \(n_t\). Different eligible initial P's therefore use different run-lap slots. No credit is reused after a merger.

Lemma 4.2 consequently supplies the required rebate \(\min(\beta,\omega)\), leaving
\[
\beta-\min(\beta,\omega)=\max(0,\beta-\omega).
\]
This proves the stated \(E(C)\) bound. The other deductions use the displayed potential inequalities and
\[
\Delta=2(\max U-\min U)\le2\max U
\]
correctly.

**7. Audit for surviving uses of the old argument**

**ADEQUATE.** No current proof or asserted criterion was found using the unsupported perpetual one-per-lap shrinkage argument.

- Theorem 4 uses the corrected weight at line 54.
- Lemma 4.2 explicitly allows loss of two zero F's in state V, line 268.
- Theorem 4's deduction uses that repaired lemma.
- `words.cpp:174` computes `min(2*cc,cc+4)`.
- The stronger \(2m\) test at program line 177 is explicitly an unproved observation, not a proof assertion.
- Line 302 presents \(2m\) only as a possible stronger bound.
- Line 319 accurately records and withdraws the earlier reasoning.

The distinction should remain explicit: **the earlier argument has a gap; the inequality with \(\omega=2m\) has not been shown false.** The current manuscript preserves that distinction.

**8. Required reporting correction and review limits**

**NEEDS FIX — `paper.md:296`:**

> “In each lap: … 2.2”

The submitted program tests Lemma 2.2(a) and (b) in `geometry`, but the assertion for 2.2(c) is the initial-row test at `words.cpp:108`. It does not test 2.2(c) in every later row satisfying that lemma's hypothesis.

Replace the relevant wording by:

> “In each lap: … Lemma 2.2(a),(b); … . In the first row: Lemma 2.2(c).”

This is a computational-coverage correction. It does not affect the proof or the reported initial-row criterion.

The four ordinary submitted runs, their controls, checksums and stored outputs were reproduced. The five historical source-mutation experiments mentioned at line 298 were not rerun. No fresh literature search was conducted, and no novelty claim is made.