# ANS-971 — Confirmation review of report 128, version 2

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the changes made in version 2 of [AMR-2026-128](../papers/frequent-sumset-sizes-threshold/paper.md) after the review [ANS-948](ANS-948-codex-review-addfreq-128v2.md); the line numbers refer to a draft. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `c4a6b803407793fb576219e83aebd10bdb14deba1cdf4bff2a7d88af88f2cc5b`.

**All four changes are CORRECT for the snapshot reviewed.** I reproduced all 26 thresholds and cutoffs with a separate counting program using the revised integer tests. The unmodified `q0exact_int.cpp` completed 23 of the 26 rows within the computation budget. Its three remaining rows, \(h=25,26,27\), are verified by the separate calculation.

**Snapshot limitation.** The `SHA256SUMS` available for review had SHA-256 `a3b45e196ab247b909760b428b0c7a423db89b9338afbcfd526122b818b1cfdc`. The request identifies an earlier manifest beginning `e2f467dc`. All 11 entries in the available manifest matched. The line references below refer to `paper.md` beginning `db211511` and `programs/q0exact_int.cpp` beginning `5bb12cd0`.

## 1. Least frequent listed size — CORRECT

**Numerical.** `paper.md:181`, `programs/q0exact_int.cpp:100–102`. I independently computed the frequencies at \(q=q_0-1\) for all \(2\le h\le27\). The minimum among listed sizes was unique in every row.

| Least frequent listed size | \(h\) |
|---|---|
| \(M_{h,4}\) | \(2\) through \(17\), \(19,21,23\) |
| \(M_{h,4}-1\) | \(18,20,22,24,26,27\) |
| \(M_{h,4}-4\) | \(25\) |

At \(h=25,\ q=561\), size \(3272\) had frequency \(17{,}573{,}724\). The next smallest listed frequency was \(20{,}036{,}562\). Unlisted size \(3191\) had frequency \(17{,}627{,}784\), exceeding the minimum by \(54{,}060\).

For this check I enumerated positive gap triples by solving the plane equations at the specified \(q\), used reflection to pair reversed triples, and computed multiply covered triples by repeated bitset sumset addition. Comparing the two smallest listed frequencies checks for ties that the single index printed by the program would miss.

## 2. Integer tail test and output — CORRECT

**Proved — rounding and inequalities.** `paper.md:133–135,145`, `programs/q0exact_int.cpp:61–78,104`. Put \(B=2^{64}\). For a positive span \(t\), line 62 computes
\[
u_t=\left\lfloor\frac{B+2t-1}{2t}\right\rfloor
=\left\lceil\frac{B}{2t}\right\rceil.
\]
Thus \(u_t/B\ge 1/(2t)\). Line 70 adds this term to the appropriate unlisted size bin. Line 71 adds it to every applicable witness-plane bin, including directions whose size is listed. Taking maxima preserves both upper bounds, so \(D_{\max}\ge BD\) and \(E_{\max}\ge BE\).

Lines 75–78 start at \(\max(2h,4R+5)\) and require both strict comparisons
\[
\begin{aligned}
B(Q-h)(Q-2h)&>6hQ(D_{\max}+E_{\max}),\\
B(Q-1)(Q-2)&>12QE_{\max}.
\end{aligned}
\]
Both right sides increase with the quantities rounded upward. Dividing by \(B>0\) therefore gives both strict inequalities of Lemma 3. The floating-point conversions on line 104 occur only for display.

**Proved from the reproduced finite bounds — no overflow.** For \(2\le h\le27\), the largest plane count was \(13{,}885\). There are at most \(\binom{13885}{2}=96{,}389{,}670<2^{27}\) distinct directions. Each positive primitive coordinate is at most \(2h^2\le1458\) by the cross product, so \(3\le t\le4374\). The ceiling numerator is below \(2^{65}\), and each summand is at most \(B\). Each bin is therefore below \(2^{91}\), and the sum of the two maxima is below \(2^{92}\).

Every row passed at its initial \(Q=4R+5\le55{,}545<2^{16}\). The two scaled left sides are below \(2^{96}\). The first right side is below \(2^{8+16+92}=2^{116}\), and the second is below \(2^{4+16+91}=2^{111}\). The casts precede the products and shift. The signed products before conversion are below \(2^{32}\). These bounds exclude wraparound in the 128-bit tests. For the frequency accumulators, even the crude bound \(R\binom Q4<2^{78}\) covers the provisional plane contributions, with ample room for the corrections and complement.

**Numerical — reproduction.** `paper.md:145–147,153–178`, `programs/q0exact_int_all.out:1–26`, `programs/brute.py:12–18`.

- I compiled and ran the unmodified integer source. All 23 completed rows, \(2\le h\le24\), matched the saved output byte for byte. I stopped the outstanding runs to respect the ten-minute limit.
- I also ran the revised ceiling, bin updates and both integer comparisons inside the independent ANS-948 checker. It enumerates plane intersections by reflection, computes sizes by inclusion–exclusion and counts by span. It checked all \(403{,}472\) pairs \(2\le h\le27,\ 4\le q\le Q(h)\). The complete 26-row output matched `q0exact_int_all.out` byte for byte, with SHA-256 `0a9b4ca134166cd0f7e692af41872017d040da9b93e92763bd7dc28b426a5e63`. All 26 pairs \((q_0,Q)\) also matched the paper and the archived `frozen-v2b` output.
- I reran `brute.py` against the freshly compiled integer binary. All seven histograms agreed, and the output matched `brute.out` byte for byte.

The three rows covered by the independent scan alone in this review were as follows.

| \(h\) | Last failure | \(q_0(h,4)\) | \(Q\) |
|---:|---:|---:|---:|
| 25 | 561 | 562 | 44,325 |
| 26 | 621 | 622 | 49,245 |
| 27 | 636 | 637 | 55,545 |

## 3. Sign condition — CORRECT

**Proved.** `paper.md:131`, `programs/q0exact_int.cpp:39–43`. A nonzero normal orthogonal to a strictly positive triple must have both signs. Conversely, let \(A\) be the sum of its positive entries and \(C\) the sum of the absolute values of its negative entries. Assign gap \(C\) at each positive entry, \(A\) at each negative entry and \(1\) at each zero. The dot product is \(AC-CA=0\), and all gaps are positive integers. The revised sentence agrees with the program, including when a coefficient vanishes.

## 4. Status and attribution — CORRECT

**Documentary.** `paper.md:5,147`, `reviews/ANS-948-codex-review-addfreq-128v2.md:3–12,95–110,186–196,204–230`, `reviews/ANS-909-codex-review-addfreq-128.md:160–220,254–261`. The status accurately records the scope of ANS-948, its independent integer certification, the error at \(h=25\), and the incomplete searches in both reviews. The attribution of the first four thresholds to ANS-909 §4 and the wording “possible values” for \(8,16\) agree with the review record.

The phrase “Not reviewed after that” describes the history at the freeze. This confirmation now covers the three revisions it lists, subject to the snapshot and execution limits above.
