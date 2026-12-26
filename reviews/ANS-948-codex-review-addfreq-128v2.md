# ANS-948 — Referee report on AMR-2026-128, version 2

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of version 2 of [AMR-2026-128](../papers/frequent-sumset-sizes-threshold/paper.md); the line numbers refer to it. The wrong sentence was corrected and the tail test was changed to integer bounds afterwards; this is the subject of [ANS-971](ANS-971-codex-confirm-addfreq-128.md). The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `3dbd08d5cb105c8f4eeee329dc8d9303fdcd79a29e7cd8b97e48fb0e6a22c0ef`.

**Lemma 3 — CORRECT, PROVED.**  
**All 26 exact thresholds in lines 153–178 — CORRECT, independently COMPUTED with an integer certificate for the infinite tail.**  
**Line 181, description of the least frequent listed size — WRONG.** At \(h=25,\ q=561\), the unique minimum is \(M_{25,4}-4\). The threshold \(562\) is correct.  
**Line 145, floating-point justification — GAP in the written certification, repaired below.** The \(10^{-6}\) margin is ample under ordinary binary64 arithmetic. Integer upper bounds certify all the printed cutoffs independently of that assumption.

I checked the frozen `paper.md` with SHA-256 beginning `4283cfbc` and the manifest beginning `21f56129`. All entries in the manifest matched. Line numbers below refer to this version. The prior-work search was partial, with the access limitations recorded in §6.

## 1. Status and scope

- **Line 5 — CORRECT as a historical description of the earlier review.** The earlier review covered Theorems 1 and 2 and Lemmas 1 and 2. Its §4 already gave the tail argument and the first four exact thresholds. The statement that §7 has not been reviewed should be updated when this report is incorporated. Suggested wording: “A second computational review checked Lemma 3 and independently reproduced all 26 thresholds using integer bounds for the tail. It found a correction to the description of the least frequent listed size at \(h=25\).” Retain the qualification about the incomplete prior-work search.
- **Line 29 and lines 127–129 — CORRECT.** The stated range is \(2\le h\le27\). The attribution of the tail method and the scope of the earlier computation agree with the earlier review, §4.
- **Line 19 — CORRECT as the criterion used here.** Write \(F_q(n)\) for the frequency of \(n\), \(M=M_{h,4}\), and \(\mathcal P=\{P_0,\ldots,P_{h-1}\}\). The required test is
  \[
  \min_{n\in\mathcal P}F_q(n)>\max_{n\notin\mathcal P}F_q(n).
  \]
  A tie across the boundary is a failure. Ties within the listed sizes are allowed.

## 2. Lemma 3, line by line — PROVED

**Line 131, coordinates and admissible planes — CORRECT.** The four coefficients of a zero-sum relation are recovered uniquely from the three negative partial sums \(a,b,c\). In particular \(a=-d_0,\ b=-d_0-d_1,\ c=d_3\). Substitution gives \(ax+by+cz\). The inverse formulas preserve the gcd, and the displayed variation equals \(2w(d)\). Each coefficient has absolute value at most \(h\), since the path \(0,a,b,c,0\) has total variation at most \(2h\). A plane meets the positive chamber precisely when its normal has **both a strictly positive and a strictly negative entry**. This wording would clarify “not all of one sign” when an entry is zero. The program applies the correct test.

**Line 131, intersections and multiplicities — CORRECT.** Distinct primitive normals modulo sign are independent. Their cross product gives the intersection direction. Keep the directions with three strictly same-sign coordinates, orient positively, divide by the gcd and deduplicate. A positive integer point on such a line has a unique primitive direction and a unique positive integer multiplier, even if more than two planes contain it. Translation and positive dilation preserve the cardinality of the iterated sumset. The number of translates at multiplier \(g\) is \((q-gt_\lambda)_+\). Since the summand decreases in \(g\),
\[
\sum_{g\ge1}(q-gt_\lambda)_+
\le \int_0^\infty(q-ut_\lambda)_+\,du
=\frac{q^2}{2t_\lambda}.
\]

**Line 133, \(D,E\) — CORRECT.** For \(E\), group the primitive directions by their **actual** size \(n_\lambda\) and exclude listed sizes. For \(D\), include every direction on the specified plane, even when its actual size is listed. Take the maxima separately. An empty sum contributes zero.

**Lines 135 and 137, unlisted upper bound — CORRECT.** Lemma 1 gives \(P_0\) off the planes and \(P_{h-s+1}\) on just one plane of weight \(s\). A weight-one relation would equate two distinct set elements, so \(2\le s\le h\). Every unlisted set therefore belongs to a direction counted for \(E\). The bound \(Eq^2\) applies to each unlisted frequency individually.

**Line 137, witness — CORRECT.** The negative of the displayed relation has the sign convention of §2. Its weight is \(s\), it is primitive, and the equation is \(y=(s-1)x\). For fixed \(x\), the first three elements have span \(sx\). The remaining choices of the initial point and the fourth element number \(\binom{q-sx}{2}\).

**Line 140, all three steps — CORRECT.** Group \(t=s,\ldots,q-1\) into blocks starting at \(sx\) of length at most \(s\). The first term dominates the block average since \(\binom{q-t}{2}\) is nonincreasing. The hockey-stick identity gives the equality. For the last inequality the difference, after multiplication by \(6s\), is
\[
(q-s+1)(q-s)(q-s-1)-q(q-s)(q-2s)
=(q-s)(s^2-1)\ge0.
\]

**Line 143, nonmaximum listed sizes — CORRECT.** Removing at most \(Dq^2\) sets leaves the lower bound
\[
F_q(P_{h-s+1})\ge \frac{q(q-s)(q-2s)}{6s}-Dq^2.
\]
For \(q\ge2h\) the two numerator factors are nonnegative and each is at least its value at \(s=h\), while \(s\le h\). The first strict inequality therefore works for all \(s\). These witnesses cover exactly \(P_1,\ldots,P_{h-1}\). In “This exceeds \(Eq^2\),” the subject should explicitly be the frequency lower bound.

**Line 143, maximum listed size — CORRECT.** For each plane fix one nonzero coefficient of its four-coordinate relation and delete that particular indexed element. The other three ordered elements determine the missing one uniquely. This gives the claimed upper bound \(\binom q3\) per plane, even for a relation with a zero coefficient. The union bound gives
\[
F_q(M)\ge\frac{q-3-4R}{4}\binom q3
\ge\frac12\binom q3
\]
when \(q\ge4R+5\). Strict comparison with \(Eq^2\) is precisely the second inequality.

**Line 143, persistence — CORRECT.** For \(b,c>0\),
\[
\frac{(q-b)(q-c)}q=q-b-c+\frac{bc}{q}.
\]
The derivative is \(1-bc/q^2>0\) in both applications on \(q\ge2h\). Thus the two strict comparisons at \(Q\) hold at every larger integer. No monotonicity assumption on the actual frequency ordering is needed.

## 3. Finite computation and exactness

**Line 145 and `programs/q0exact.cpp`, lines 15–34, 38–71 and 76–102 — CORRECT, PROVED algorithm with COMPUTED outputs.**

1. Lines 38–56 enumerate the admissible planes and deduplicate **incidences** \((\lambda,\text{plane})\). This retains every plane through a multiple intersection exactly once. The temporary size reduction at line 54 preserves the final set of incidences.
2. Lines 21–33 solve \((a-c)x+(b-c)y=-ct\). The Bézout solution and step vector describe every integer solution when the gcd divides the right side. The three bounds enforce \(x,y,t-x-y\ge1\). The signed floor and ceiling operations work for negative divisors. A failed zero-step constraint makes the interval empty, and later constraints can only shrink it.
3. Lines 57–71 classify the listed sizes and compute ray sizes by enumerating all multiplicities of the three nonzero elements with total at most \(h\). The remaining summands are zeros. The mark array grows when necessary. For \(h\le27\), each primitive cross-product coordinate is at most \(2h^2\le1458\), well inside its 20-bit field. The maximum ray count was \(10{,}078{,}727\), within the signed stamp and index ranges.
4. Lines 80–93 visit each ray once at each multiple of its span below the cutoff. At a point on \(r\ge2\) planes, the initial plane counts have contributed \(r\) provisional labels. Subtract all \(r\), add the actual label once and reduce the union count by \(r-1\). This also works when several weights coincide or the actual label is listed. The complement then gets \(M\).
5. Lines 83–95 insert span \(t=q-1\) before accumulating frequencies. A triple first enters at \(q=t+1\) and has contributed \(q-t\) by step \(q\), as required. In particular a span equal to the cutoff contributes zero at the cutoff. The main program uses 64-bit arithmetic for the product in line 93 and 128-bit frequency accumulators.
6. Lines 96–101 scan through \(Q\) inclusively and record the last `lo <= hi`. The initialization would need attention for an input with no observed failure. Every row here has an actual failure at \(q\ge4\).

**Lines 145 and 149, “exact threshold” — CORRECT.** Let \(b\) be the last recorded failure. For every row I obtained \(4\le b<Q\). The histogram at \(b\) disproves every proposed cutoff \(\le b\). The scan proves success for every \(b<q\le Q\), and Lemma 3 proves success for every \(q\ge Q\). Thus \(q_0=b+1\). An isolated success before \(b\) would have no effect.

**Line 147 — CORRECT within the stated ranges.** I verified the frozen checksums, rebuilt `q0exact.cpp` with undefined-behavior checking, reproduced its log for \(h=2,\ldots,8\), and reran all seven full histogram comparisons in `brute.py`. All seven passed. I reran `q0k4.cpp` for \(2\le h\le8\) and checked its saved output through \(h=24\) against my own last failures. The finite ranges in that log include those failures. The all-\(q\) conclusion depends on the tail proof.

## 4. Floating point and an integer replacement

**Line 145 and `q0exact.cpp`, lines 61, 69–75 — GAP in the written justification.** The sentence “the two inequalities of Lemma 3 are required with a relative margin of \(10^{-6}\)” gives the test but omits a bound for the rounding error. Both \(D\) and \(E\) enter the first comparison. The gap is repairable in either of two ways.

### Binary64 error bound — PROVED under the stated arithmetic model

Assume correctly rounded binary64 arithmetic, round to nearest, ordinary sequential accumulation and no unsafe reassociation. Every nonempty sum is positive, and every integer denominator is exactly representable. With \(u=2^{-53}\), a sum of \(N\) rounded quotients has relative error at most
\[
\gamma_N=\frac{Nu}{1-Nu}.
\]
Indeed each summand passes through one division and at most \(N-1\) additions. Positivity gives the same relative bounds for the maxima. Even the crude bound \(N\le\binom{13885}{2}=96{,}389{,}670\) gives \(\gamma_N<1.08\cdot10^{-8}\). The actual maximum number of directions gives \(\gamma_N<1.12\cdot10^{-9}\). There is no underflow or overflow in these sums. The remaining addition, products and rounding of the safety factor cost fewer than ten further unit-roundoff factors. The integer left sides at the printed cutoffs are exactly representable. Thus the stated margin suffices on this model.

### Integer certificate — COMPUTED for all 26 rows

I used \(B=10^{14}\). For each primitive direction of span \(t\), add the integer
\[
u_t=\left\lceil\frac B{2t}\right\rceil
=\left\lfloor\frac{B+2t-1}{2t}\right\rfloor
\]
to the appropriate bins. Let \(d,e\) be the maxima of the resulting \(D,E\) bins. Then
\[
0\le d/B-D<|\mathcal D|/B,\qquad
0\le e/B-E<|\mathcal D|/B.
\]
This remains true if rounding changes which bin attains the maximum. The sums fit signed 64-bit integers in the checked range. Use signed 128-bit integers for the comparisons.

For **every** \(2\le h\le27\), \(Q=4R+5\ge2h\) and I verified the stronger integer inequalities
\[
\begin{aligned}
5\cdot6hQ(d+e)&<4B(Q-h)(Q-2h),\\
7\cdot12Qe&<B(Q-1)(Q-2).
\end{aligned}
\]
The largest right-to-left ratios in the original two tests, using the upper bounds and omitting the safety factor, were \(0.793243069\) rounded upward at \(h=25\) and \(0.138752289\) rounded upward at \(h=3\). The printed cutoffs have substantial slack.

Selected integer certificates follow. The last two columns are the integers before division by \(10^{14}\).

| \(h\) | \(Q\) | \(d\) | \(e\) |
|---:|---:|---:|---:|
| 2 | 25 | 29166666666667 | 25000000000000 |
| 3 | 85 | 62480158730162 | 94841269841276 |
| 4 | 185 | 91428571428575 | 178686868686884 |
| 5 | 385 | 122810661560670 | 391545294055556 |
| 6 | 605 | 152447099469171 | 604216435474072 |
| 7 | 1025 | 183921850566768 | 901005701591132 |
| 8 | 1465 | 213949621166883 | 1383442921230192 |
| 18 | 16265 | 517156909503140 | 8277897118053632 |
| 25 | 44325 | 733279520802577 | 22667405903191486 |
| 26 | 49245 | 763032488549984 | 21229025000486726 |
| 27 | 55545 | 792341138045818 | 23906712535382912 |

The simplest repair to line 145 is to use these upward-rounded integer summands and cross-multiply both tests. Decimal output can be computed separately. The proof then depends only on integer comparisons and the enumeration.

## 5. Independent recomputation and correction

**Lines 149–178 — CORRECT, COMPUTED.** I recomputed all rows, including the finite scan and both tail tests. The final run of my C++ checker completed with undefined-behavior checking enabled. It checked nonnegative histogram entries and total frequency \(\binom q4\) at every one of the 403,472 tested pairs \((h,q)\) with \(2\le h\le27,\ 4\le q\le Q(h)\).

### Independent counting method

I enumerated primitive differences in the four multiplicity coordinates, ordered by weight. I used primitive cross products for the directions, identifying reflected triples \((x,y,z)\) and \((z,y,x)\) for the size count and restoring both contributions separately for \(D\). For each direction with \(r\) incident planes, I checked that its pair count was \(\binom r2\). Keeping the planes in weight order allowed a single enumeration at \(h=27\) to supply each lower order by truncation.

Two parts of the calculation differ substantially from the frozen implementation.

- **Plane counts.** After permutation and orientation write \(Ax+By=Cz\) with \(A,B\ge0,\ C>0\). For \(1\le i,j\le C\) with \(C\mid Ai+Bj\), start at span \(i+j+(Ai+Bj)/C\). The generating function for all positive solutions is
  \[
  \frac{\displaystyle\sum_{i,j} X^{i+j+(Ai+Bj)/C}}
       {(1-X^{A+C})(1-X^{B+C})}.
  \]
  This follows by writing \(x=i+Cu,\ y=j+Cv\) uniquely with \(u,v\ge0\). Two coefficient prefix sums with the indicated strides give all plane counts, including the case of a zero coefficient.
- **Ray sizes.** In each fiber of equal sums keep its lexicographically least multiplicity vector. A vector \(v\) is discarded precisely when it dominates \(d^+\) coordinatewise for some incident primitive relation \(d\) oriented lexicographically positive. In one direction \(v-d\) is a smaller representative. In the other, subtract a smaller representative and divide the difference by its gcd. Thus inclusion–exclusion on the coordinatewise upper orthants counts the surviving vectors. An intersection with lower corner \(u\) contributes \(M_{h-|u|,4}\), taken as zero for negative index. I combined equal coordinatewise maxima and discarded terms of degree above 27. This computes each ray label without marking the individual sums.

I aggregated the multiple-plane corrections by primitive span and size, added each correction at all multiples of its span, and applied two cumulative sums. A second checker started directly from \(\{0,a,b,t\}\) and iterated the bitset update \(S\gets S\cup(S+a)\cup(S+b)\cup(S+t)\). It scanned every \(4\le q\le100\) for \(2\le h\le9\).

### Last failures and cutoffs

Each row below gives a failure at \(b\), strict success at every integer from \(b+1\) through \(Q\), and a certified Lemma 3 tail beginning at \(Q\).

| \(h\) | Last failure \(b\) | \(q_0(h,4)\) | \(Q\) | \(h\) | Last failure \(b\) | \(q_0(h,4)\) | \(Q\) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 7 | 8 | 25 | 15 | 224 | 225 | 9605 |
| 3 | 15 | 16 | 85 | 16 | 246 | 247 | 11445 |
| 4 | 23 | 24 | 185 | 17 | 283 | 284 | 14165 |
| 5 | 35 | 36 | 385 | 18 | 311 | 312 | 16265 |
| 6 | 45 | 46 | 605 | 19 | 343 | 344 | 19685 |
| 7 | 61 | 62 | 1025 | 20 | 382 | 383 | 22485 |
| 8 | 76 | 77 | 1465 | 21 | 401 | 402 | 26205 |
| 9 | 94 | 95 | 2125 | 22 | 443 | 444 | 29705 |
| 10 | 108 | 109 | 2805 | 23 | 479 | 480 | 34765 |
| 11 | 134 | 135 | 3905 | 24 | 535 | 536 | 38525 |
| 12 | 147 | 148 | 4825 | 25 | 561 | 562 | 44325 |
| 13 | 181 | 182 | 6385 | 26 | 621 | 622 | 49245 |
| 14 | 199 | 200 | 7765 | 27 | 636 | 637 | 55545 |

The plane counts, primitive direction counts, displayed \(E\), \(E/h^2\), and \(q_0/h^2\) also agree at the printed precision. At \(h=2\), \(E/h^2=0.0625\) exactly, so \(0.062\) is the ties-to-even display.

The direct bitset scan gave the following failure witnesses.

| \(h\) | \(q\) | Minimum listed frequency | Maximum unlisted frequency |
|---:|---:|---:|---:|
| 2 | 7 | 2 | 6 |
| 3 | 15 | 92 | 106 |
| 4 | 23 | 476 | 506 |
| 5 | 35 | 2064 | 2186 |
| 6 | 45 | 5278 | 5890 |
| 7 | 61 | 14850 | 15134 |
| 8 | 76 | 34564 | 35856 |

### Line 181

**WRONG, COMPUTED counterexample.** The sentence says that the least frequent listed size at the last failure is “\(M_{h,4}\) or, in a few rows, \(M_{h,4}-1\).” The frozen `q0exact.out` itself records index \(2\) at \(h=25\). I independently obtained \(M_{25,4}=3276\) and the following frequencies at \(q=561\).

| Size | Frequency |
|---|---:|
| \(P_0=3276\) | 20,518,086 |
| \(P_1=3275\) | 20,036,562 |
| \(P_2=3272\) | 17,573,724 |
| \(P_3=3266\) | 32,960,990 |
| Unlisted \(3191\) | 17,627,784 |

I checked that every other listed frequency strictly exceeds \(F_{561}(3272)\). The strongest unlisted size beats \(P_2\) by **54,060**. The suggested correction is “At the last failure the least frequent listed size was \(M_{h,4}\) or \(M_{h,4}-1\), except at \(h=25\), where it was \(M_{h,4}-4\).”

**CORRECT, COMPUTED** for \(E<0.4h^2\) throughout the displayed range. The largest \(E/h^2\) is about \(0.36267849445\) at \(h=25\).

**CORRECT as a heuristic only** for the suggested quadratic growth of \(q_0(h,4)\). The finite table supplies no uniform upper bound of that order.

## 6. Prior work and scope of the conclusion

**Search record — 26 December 2026, 14:01–14:07 JST. Coverage partial.** I searched the source identifier and title, later work by the authors, topic and creator records, and repository issues, pull requests and files. I also inspected saved records where live access failed.

### What follows from known results

- **The first two candidates are already in the source.** Awan, Miller, Nguyen, Senger and Wong give \(8,16\) for \(h=2,3,\ k=4\), with failures at \(7,15\) and finite verification through \(60,50\), respectively. For \(h=2\), their scan together with Lemma 3 at \(Q=25\) immediately gives the exact threshold. For \(h=3\), the present cutoff \(85\) requires an extension of their scan or a smaller certified cutoff. Their one-relation result directly supplies the single-plane labels. [AMNSW, §5.2, Question 1](https://arxiv.org/html/2611.07303v2#S5.SS2) · [AMNSW, Lemma 3.6](https://arxiv.org/html/2611.07303v2#S3)
- **The finite-plus-tail method is already in the earlier review, §4.** It proves the first four rows, \(h=2,\ldots,5\). Lemma 3 is an immediate specialization of that argument. The larger table requires the finite counts. The general mechanism of exact computation for fixed \(h,k\) also follows from Shin’s Theorem 8.1 by comparing quasipolynomial constituents on each residue class. Theorem 11.6 gives eventual strict dominance, with errors depending on \(h,k\). Neither statement by itself identifies the last failures in this table. Shin’s Corollary 2.7 makes the three-point threshold in the status discussion immediate with the diameter bound. [Shin, §8](https://arxiv.org/html/2609.01690v1#S8) · [Shin, §11](https://arxiv.org/html/2609.01690v1#S11) · [Shin, §2](https://arxiv.org/html/2609.01690v1#S2)
- **Senger’s four-element theorem** gives the triangular frequency pattern for sufficiently large \(q\) relative to \(h\). I found no exact last-failure table there. The comparison with Shin’s fixed-parameter error terms also stands. [Senger, Theorem 2](https://arxiv.org/abs/2511.03008)

### Citing papers and later work

I searched `2611.07303`, `2611.07303v2`, the full title, `sumset`, `frequent sizes`, `threshold`, `Question 1`, `period`, and combinations of the source authors’ names. I checked the saved November and December 2026 math.CO and math.NT listings for the authors and sumset titles. The later entries I located for Senger concerned distances and entropy, and those for Miller concerned Zeckendorf games. The saved listings cover only the records present in those downloads. [Distance paper](https://arxiv.org/abs/2611.32669) · [Entropy paper](https://arxiv.org/abs/2611.38057) · [Game variants](https://arxiv.org/abs/2612.21319) · [Longest game](https://arxiv.org/abs/2612.21935)

Gadagkar explicitly cites the source and resolves Question 4 on multiplicities of a prescribed sum. The saved DataCite abstract for Cammerer Mombelli treats the aggregate count of maximal-rank configurations and its least period. For \(k=4\), these are the multiple-relation configurations relevant to the lines in §7. Their aggregate period does not identify the frequency winner in each size bin. I could verify the abstract only. Shin’s September arXiv version predates the source. The project’s citation note reported Shin and Cammerer Mombelli, but the live OpenAlex and Semantic Scholar requests were inaccessible, so I could not verify a complete citing-paper list. [Gadagkar, Question 4](https://aixiv.online/pdf/2612.03488#page=1) · [Cammerer Mombelli, DOI record](https://doi.org/10.5281/zenodo.25639472) · [Shin, version history](https://arxiv.org/abs/2609.01690)

### DataCite

I attempted live DataCite DOI queries for `"most frequent sizes"`, `"sumset sizes"`, `sumset frequency`, `creators.name:"He, Zixuan" AND (sumset* OR "2611.07303" OR "iterated sums")`, and the same creator condition separately with `Awan`, `Miller`, `Nguyen`, `Senger`, and `Wong`. The API URLs were inaccessible through the web tool. The combined creator searches therefore remain incomplete.

I inspected saved DataCite responses for `frequent sumset sizes` (1/1), `"most frequent sizes"` (2/2), `sumset frequency` (21/21), `sumset representations` (19/19), `sumset differences` (25/36), `"sumset sizes"` (25/61) and `"sumsets"` (25/742). I also filtered the available saved creator fields for He, Zixuan and checked the matching records for the five surnames. The relevant title hits were AMNSW, Senger and Shin. The He records returned in the representations and differences searches concern partition numerical sets and Hausdorff measures. I found no exact four-point threshold in the records inspected. [DataCite topic query](https://api.datacite.org/dois?query=frequent%20sumset%20sizes) · [Partition numerical sets](https://doi.org/10.5281/zenodo.25031765) · [Hausdorff measures](https://doi.org/10.5281/zenodo.24909509)

### GitHub

I searched the eight repositories specified in the request for `2611.07303` in issue titles, bodies and comments, and searched pull requests for the identifier with and without `v2`, `sumset` with `Awan`, and `frequent sizes`. I searched the requested science issue tracker separately for `sumset`. The source-specific results I located concern Questions 2, 3 and 4. The science tracker returned a broader catalogue audit. I found no Question 1 threshold proof in the returned results. [Question 2](https://github.com/the-omega-institute/trureturing/issues/36584) · [Question 3](https://github.com/the-omega-institute/trureturing/issues/45421) · [Question 4](https://github.com/the-omega-institute/trureturing/issues/29874) · [Catalogue audit](https://github.com/Okidoki9903/unsolved-science/issues/4)

The read-only `gh api --method GET search/code -f q='2611.07303'` attempt failed to connect to `api.github.com`. The GitHub connector returned HTTP 429 for code search. I searched the populated local snapshots and the separate agents upstream checkout for the identifier, title and frequency terms. The one identifier match was a bibliography-search entry in a diameter audit. Coverage of the 2026 formal-paper files and the requested `math` repository remains incomplete. [Audit entry](https://github.com/aadrianvv/kiwi-math-slopdrop/blob/3bf9da300566c1286fe997c8142975d50bacc8f6/review/reports/audit-b8.md)

**Final verdict.** Lemma 3 and all 26 exact thresholds are **CORRECT**. The integer certificate repairs the justification at line 145. Correct the exception at line 181 and update the review status at line 5. The prior-work search was incomplete, and I make no novelty claim.
