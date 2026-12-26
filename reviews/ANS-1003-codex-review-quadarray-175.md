# Referee report on AMR-2026-175, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier draft of [AMR-2026-175](../papers/quad-array-transposes/paper.md); the line numbers and the checksum refer to it. The wording changes it recommends were made afterwards and not reviewed again. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `09686e30575dc725e6bbe7c1a1cde40fc2cd12f9002c7efa27526aabdf4ff54e`.

**Verdict — CORRECT.** I withdraw no mathematical claim. Theorem 1, Corollary 2 and Remark 3 are proved. All reported numerical results agree with independent computations. The answer to Question 9.6 is **no for non-trivial arrays and yes for trivial triple arrays**. The source explicitly suggests the parameter argument and proves a special case. The additional arithmetic step needed for quad arrays is valid.

I recommend two wording clarifications at lines 31–33 and one implementation clarification at line 72. None affects the result. I make no novelty claim.

Line numbers below refer to `paper.md` unless a different file is named. The frozen manifest has SHA-256 `a6c9514d19fdc7d54a7d7217d505de68a2f7a2c732babda02c80e12b343c9a62`. All seven listed files passed checksum verification.

## 1. Source and admissibility — PROVED

I checked the relevant passages of Gordeev and Öhman, *Resolvable Triple Arrays*, in [arXiv v2](https://arxiv.org/pdf/2512.08681v2) and the [journal version](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v33i2p35/pdf).

- **Lines 13–19 — CORRECT.** ArXiv p. 4, Definition 2.5, equation (2) and the paragraph following it give exactly the stated triple-array conditions. The journal counterpart is Definition 6 and the discussion following it. For \(r,c\ge2\), with positive integer \(r,c,v\) and \(e=rc/v\), the complete arithmetic list for triple admissibility is
  \[
  v\mid rc,\qquad r-1\mid c(e-1),\qquad c-1\mid r(e-1).
  \]
  Indeed, summing intersections of a fixed row with all columns gives \(ce\), and with all other rows gives \(c(e-1)\). Interchanging rows and columns gives the last formula. Thus \(\lambda_{rc}=e\), \(\lambda_{rr}=c(e-1)/(r-1)\) and \(\lambda_{cc}=r(e-1)/(c-1)\). The source's existence bound \(v\ge r+c-1\) for \(v>\max(r,c)\) is a separate theorem. It adds no test to the definition of admissibility. [ArXiv pp. 1, 4](https://arxiv.org/pdf/2512.08681v2#page=4) · [Journal, §2.3](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v33i2p35/pdf#page=5)

- **Lines 21–25 — CORRECT.** ArXiv p. 10, Definition 5.8, adds exactly the integrality of \(\lambda_{rrc}\) to triple admissibility. Equation (4) is on p. 8. Fix a column and count pairs consisting of a symbol in it and an unordered pair of distinct rows containing that symbol. Binarity and equireplication give
  \[
  \binom r2\lambda_{rrc}=r\binom e2,\qquad
  \lambda_{rrc}=\frac{e(e-1)}{r-1}.
  \]
  After transposition, fix an original row and count pairs of original columns. The result is
  \[
  \binom c2\lambda^{T}_{rrc}=c\binom e2,\qquad
  \lambda^{T}_{rrc}=\frac{e(e-1)}{c-1}.
  \]
  The two constants may differ. The extra integrality of \(k=c/e\) belongs to resolvable admissibility, as Definition 5.3 and Remark 5.10 make explicit. [ArXiv pp. 8–10](https://arxiv.org/pdf/2512.08681v2#page=10) · [Journal, Definitions 21 and 26](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v33i2p35/pdf#page=14)

- **Lines 15, 41 and `check.py` lines 16–20 — CORRECT.** For positive dimensions and \(v>0\),
  \[
  \max(r,c)<v<rc
  \iff
  1<\frac{rc}{v}<\frac{rc}{\max(r,c)}
  =\min(r,c).
  \]
  This equivalence holds even before integrality is imposed. The endpoints \(e=1\) and \(e=\min(r,c)\) correspond respectively to \(v=rc\) and \(v=\max(r,c)\). The source explicitly gives the strict inequalities and its general convention of considering non-trivial arrays. [ArXiv p. 4](https://arxiv.org/pdf/2512.08681v2#page=4)

- **Lines 27–31 and 9 — CORRECT with a scope clarification.** Question 9.6 and the quoted computational bound agree with arXiv p. 23 and journal Question 59. The source leaves the non-trivial convention implicit in this passage. In the report's own prose at line 9, insert “for non-trivial parameters” when describing the source's computation. Preserve the quotation at line 31 and explain the convention immediately after it. The unrestricted computational assertion would already fail for a Latin square of order 2. [ArXiv p. 23](https://arxiv.org/pdf/2512.08681v2#page=23) · [Journal, Questions 59–60](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v33i2p35/pdf)

- **Line 33 — CORRECT in context.** The words “only \(e\mid rc\) is available” concern how \(e\) divides the dimensions. For precision, write “For quad arrays, \(e\mid rc\) is guaranteed, and neither \(e\mid r\) nor \(e\mid c\) is required by admissibility.” For example, \((16\times9,24)\) has \(e=6\), \(\lambda_{rr}=3\), \(\lambda_{cc}=10\) and \(\lambda_{rrc}=2\), yet \(6\) divides neither dimension. This is a parameter example. The source specifically reports nonexistence of an unordered quad array with these parameters. [ArXiv, Remark 5.10 and Observation 7.4](https://arxiv.org/pdf/2512.08681v2#page=10)

## 2. Theorem 1 — PROVED

| Lines | Verdict | Verification |
|---|---|---|
| 37 | **CORRECT** | The hypotheses suffice. In particular, no ordering of \(r,c\), squarefreeness of \(e\), or coprimality of its two factors is needed. |
| 49 | **CORRECT** | \(e_1=\gcd(e,r)>0\) divides \(e\), so \(e_2=e/e_1\) is a positive integer. |
| 51 | **CORRECT** | Writing \(r=e_1r'\) gives \(\gcd(e_2,r')=\gcd(e,r)/e_1=1\). Cancelling \(e_1\) in \(e\mid rc\) gives \(e_2\mid r'c\), hence \(e_2\mid c\). |
| 53–57 | **CORRECT** | Since \(e_1\mid r\), \(\gcd(e_1,r-1)=1\). Cancel \(e_1\) from the numerator of the first divisibility. Since \(e_2\mid c\), cancel \(e_2\) in the second by the same argument. Both \(X,Y\) are integers. |
| 59 | **CORRECT** | \(0<e-1<r-1\) gives \(0<X<e_2\). Reducing \((r-1)X=e_2(e-1)\) modulo \(e_1\) gives \(-X\equiv-e_2\). Thus \(0<e_2-X<e_2\) and \(e_1\mid e_2-X\), forcing \(e_1<e_2\). |
| 61 | **CORRECT** | \(0<e-1<c-1\) gives \(0<Y<e_1\). Reduction modulo \(e_2\) gives \(-Y\equiv-e_1\). Thus \(0<e_1-Y<e_1\) and \(e_2\mid e_1-Y\), forcing \(e_2<e_1\). |
| 63 | **CORRECT** | The two strict inequalities contradict each other. The argument also covers a factor equal to 1. Congruence modulo 1 is valid, and a positive integer strictly below 1 is impossible. |

An equivalent way to see the central step is to subtract the equations at lines 55–57 from the corresponding multiples of \(r-1,c-1\). This gives
\[
(r-1)(e_2-X)=e_2(r-e),\qquad
(c-1)(e_1-Y)=e_1(c-e).
\]
The right sides are positive and divisible by \(e_1,e_2\), respectively. Coprimality on the left gives the two positive multiples used in the proof.

## 3. Corollary, boundary cases and scope — PROVED

- **Lines 39–41, Corollary 2 — CORRECT.** In a hypothetical doubly admissible set, \(v\mid rc\) makes \(e\) integral and \(rc=ev\) gives \(e\mid rc\). The strict bounds follow as above. The two RRC integrality tests give precisely the two remaining hypotheses of Theorem 1. Transposition preserves binarity, equireplication and RC, and exchanges RR with CC. A quad array in both orientations would therefore give just such a parameter set.

- **Line 43 — CORRECT.** The proof omits both additional triple-array congruences. In fact, under \(e\mid rc\), the two RRC divisibilities already imply them. From \(r-1\mid e(e-1)\) and \(e\mid rc\) one gets \(r-1\mid rc(e-1)\), then \(r-1\mid c(e-1)\) by coprimality. Interchange \(r,c\) for the other one. For unordered arrays, Definition 3.1 gives \(rc=ve\) by counting row-set memberships, and each symbol belongs to \(e\) row-sets and \(e\) column-sets. The same fixed-column and fixed-row counts apply verbatim. [ArXiv, Definitions 3.1 and 5.8](https://arxiv.org/pdf/2512.08681v2#page=5)

- **Line 45, Remark 3 — CORRECT.** For \(v=rc\), RR, CC, RRC and RCC are zero. Each row and column meet in the unique symbol in their common cell, so RC is 1. The phrase “all the intersections in question are empty” is correct for the extra triple intersections. Naming RRC and RCC explicitly would remove a possible ambiguity. For \(v=c\), every row is the whole symbol set, so RRC is \(r\) and RCC is \(\lambda_{cc}\). For \(v=r\) the constants are \(\lambda_{rr}\) and \(c\), respectively. For \(v=r=c\) they both equal \(v\). Binarity and use of all symbols give \(\max(r,c)\le v\le rc\), exhausting the boundary cases. The stated \(r,c\ge2\) restriction avoids zero denominators.

- **Line 65, Remark 4 — CORRECT.** For \((7,4,3)\), the two divisors are 6 and 3, both dividing 6, while \(28\equiv1\pmod3\). This proves the necessity of retaining \(e\mid rc\) in the arithmetic statement. Theorem 1 places no resolvability requirement on an individual quad array and does not settle the non-trivial case of Question 9.7. [ArXiv p. 23](https://arxiv.org/pdf/2512.08681v2#page=23)

- **Lines 5, 9, 33, 37–43 and 49–63 — CORRECT on “from admissibility alone.”** The only inputs beyond positivity and the non-trivial range are integrality of replication and the two RRC divisibilities. Neither construction nor realization of the parameters is needed. The proof gives a parameter obstruction, so there is no sufficiency assumption about admissibility.

- **Lines 31–33 and 49–61 — CORRECT on the relation to the source.** The source explicitly proposes excluding doubly admissible parameters. Its Lemma 5.5 uses \(e\mid r\) from transposed resolvability to force \(e\mid\lambda_{rrc}\), contradicting \(0<\lambda_{rrc}<e\). For quad admissibility, \(e\mid rc\) allows factors of \(e\) to be distributed between the dimensions. The new inference needed to complete that particular argument is that a factor \(e_1\mid r\) forces the complementary factor \(e_2\) to exceed \(e_1\), with the reverse inequality from \(e_2\mid c\). Thus the result is a short elementary extension of the source's proof technique. It does not follow by direct application of Lemma 5.5 or the finite search. [ArXiv, Lemma 5.5](https://arxiv.org/pdf/2512.08681v2#page=9) · [Journal, Lemma 23](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v33i2p35/pdf#page=13)

## 4. Computations and controls — COMPUTED

**Lines 69–73 — CORRECT for all reported counts and controls.** I independently enumerated the small range by looping over \(v\) from \(\max(r,c)\) to \(rc\) for each ordered pair \(2\le r,c\le400\), retaining integral replication and both triple congruences. The two extra integrality tests gave the following complete breakdown.

| Triple-admissible parameters | Neither orientation | Given orientation only | Transpose only | Both |
|---|---:|---:|---:|---:|
| Non-trivial | 1,198 | 275 | 275 | 0 |
| Trivial | 0 | 0 | 0 | 162,336 |

**`check.py` lines 5–26, log lines 1–2 — CORRECT.** The program's \(e\)-loop is equivalent to this \(v\)-loop because the divisors correspond bijectively under \(v=rc/e\). The 275 count uses ordered dimensions and tests the given orientation. The first six triples agree with the log. An independent exact check of the trivial count gives \(399^2\) sets with \(v=rc\), plus
\[
2\sum_{m=2}^{400}\left\lfloor\frac{400}{m}\right\rfloor-399
=3,135
\]
with \(v=\max(r,c)\), since the smaller dimension must divide the larger. The two endpoints are disjoint in this range.

**`check.py` lines 27–31, log lines 3–6 — CORRECT.** The three controls \((16,9,24),(7,15,35),(4,9,12)\) each pass in the given orientation and fail in the transpose. Omitting \(e\mid rc\) gives the logged first three examples \((3,3,2),(4,4,3),(7,4,3)\) in \((r,c,e)\) order. The last is the example in Remark 4.

**Line 72, `params.cpp` lines 6–11, log lines 11–12 — CORRECT.** My independent count used the prime factorizations of \(e-1\) and \(e\) to generate divisors \(d<e\) of \(N=e(e-1)\). The corresponding sides are \(1+N/d\), since a divisor of \(N\) is at least \(e\) exactly when its complement is at most \(e-1\). For \(m\) sides I counted \(m(m+1)/2\) pairs. To detect a hit I grouped sides by \(g=\gcd(s,e)\) and tested whether another group had gcd divisible by \(e/g\), allowing the same side twice.

| Replication range | Pairs with \(r\ge c>e\) | Hits with \(e\mid rc\) |
|---|---:|---:|
| \(2\le e\le1,500\) | 550,068 | 0 |
| \(2\le e\le100,000\) | 241,897,673 | 0 |

A separate ordered enumeration through \(100,000\) gave 478,887,111 ordered pairs, including 4,908,235 diagonal pairs. Their half-sum is 241,897,673. These counts include the replication number in the index. The source reports the zero-hit conclusion for non-trivial admissibility. The larger candidate count belongs to this report.

The supplied generator is exhaustive because \(\gcd(e,e-1)=1\) gives each divisor of \(N\) a unique decomposition \(xy\), \(x\mid e,\ y\mid e-1\). The filter \(xy\ge e\) is exact. **Minor wording point at line 72:** “lists all pairs \(r\ge c\)” suggests an ordered output. `params.cpp` line 10 counts each unordered pair once, including repeats, and prints totals. Its side vector need not be sorted. For \(e=6\) it generates \(11,16,7,31\), so an indexed pair can have the smaller side first. The test is symmetric. “Counts all pairs up to interchange, including the diagonal” describes the implementation exactly. The largest side was \(9,999,900,001\). The program reduces both sides modulo \(e\) before multiplication, keeping the product below \(10^{10}\) and avoiding overflow.

**Line 73, `check.py` lines 33–56, log lines 7–10 — CORRECT.** I transcribed Figure 1 from arXiv p. 5 and independently counted symbol memberships in selected rows and columns. All four arrays are binary and equireplicate. The entries below give intersection sizes, with multiplicities for the varying case. [Gordeev and Öhman, Figure 1](https://arxiv.org/pdf/2512.08681v2#page=5)

| Array | \(e\) | RC | RR | CC | RRC | RCC |
|---|---:|---:|---:|---:|---:|---|
| \(4\times9,\ v=12\) | 3 | 3 | 6 | 1 | 2 | 0 in 36 cases, 1 in 108 |
| \(3\times7,\ v=7\) | 3 | 3 | 7 | 1 | 3 | 1 |
| \(5\times5,\ v=5\) | 5 | 5 | 5 | 5 | 5 | 5 |
| \(3\times4,\ v=12\) | 1 | 1 | 0 | 0 | 0 | 0 |

For Figure 1 all 54 RRC intersections have size 2. Its 36 pairs of columns each share one symbol, which occurs in three of the four rows. This also explains the RCC histogram directly.

**Reproduction limitation, `run_checks.sh` lines 4–8.** In a scratch copy, the Python output matched the first ten frozen log lines byte for byte. The copy retained read-only directory permissions, and the compiler failed to create a temporary file at line 5 with `Permission denied`. I stopped that run. The two C++ log totals above were independently reproduced in the working directory. The frozen files passed their manifest checks.

## 5. Editorial disposition

**Lines 1, 5, 9, 39 and 45 — CORRECT.** Retain the non-trivial qualification in the title and corollary. For the literal wording of Question 9.6, the affirmative examples at the endpoints are essential. The proof and the finite checks support the stated scope. Section 5's search history and the separate results attributed to other authors were outside this mathematical review. No claim is withdrawn.
