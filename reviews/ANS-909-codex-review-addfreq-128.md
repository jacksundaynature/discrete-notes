# Referee report on AMR-2026-128, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-128](../papers/frequent-sumset-sizes-threshold/paper.md), which it calls version 1; the line numbers refer to it. Changes of attribution and wording were made afterwards and not reviewed again. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `a8e15978572edbf870f86ab0eb54b23f0894829d844e3b9960bc06f4da09d523`.

**Theorem 1, lines 21–25 and 87–109 — CORRECT, PROVED.** For \(h\ge2\) and \(k\ge4\),
\[
q_0(h,k)\le 3600\cdot144^{k-1}h^{2k-4}+1.
\]
The proof controls the number of *incidences* between exceptional tuples and relations. This suffices for the subtraction at line 101, where a bound on the number of exceptional tuples alone would be insufficient.

**Theorem 2, lines 27 and 111–113 — CORRECT, PROVED.** For every \(h\ge2\), \(q_0(h,3)=h+2\). The source and Shin already supply the three-point structure needed for this deduction. Line 115 should preserve the source’s qualification that its numerical table gives *possible* values.

**Independent result — PROVED with finite exact computation.** For \(h=2,3,4,5\), respectively, I obtain
\[
\boxed{q_0(h,4)=8,\ 16,\ 24,\ 36.}
\]
The finite scan alone gives last failures \(7,15,23,35\). Section 4 below supplies a separate proof covering every larger \(q\) beyond the scan.

**Prior-work coverage — partial.** Shin’s Theorem 11.6 gives fixed-parameter asymptotics. It supplies neither the claimed uniform upper bound nor a better one as stated. The live DataCite and citation-index checks were incomplete. I give the queries, available records and access limitations below. I make no novelty claim.

Line references are to the frozen `paper.md`, counting the title as line 1. I checked the manifest hash against the request and all three file hashes against the manifest.

## 1. Source and scope of the answer

The latest version listed by arXiv was v2, revised 9 November 2026. The source is Awan, Miller, Nguyen, Senger and Wong, *Gaps in the Most Frequent Sizes of Integer Sumsets*. The following is the text of §5.2, Question 1, printed p. 18, with the mathematics typeset. [Submission history](https://arxiv.org/abs/2611.07303) · [Question 1](https://arxiv.org/html/2611.07303v2#S5.SS2)

> **Question 1.** For \(h\geq 2\) and \(k\geq 3\), let \(q_{0}(h,k)\) be the smallest integer such that Corollary 4.1 holds for every \(q\geq q_{0}(h,k)\). By Remark 4.2,
> \[
> q_{0}(h,k)\leq 2^{k}k!h(2h+1)^{2k-2}+1.
> \]
> Can this bound be improved? How fast can \(h\) grow with \(q\) while the conclusion still holds?

Corollary 4.1 identifies the \(h\) most frequent sizes as \(P_0,\ldots,P_{h-1}\) and gives their consecutive gaps. Its proof compares the largest unlisted frequency with the smallest listed frequency. The strict inequality used in the report is justified. Ties within the listed group are harmless. The gaps follow from the numbers themselves by Pascal’s identity. The definition of \(q_0\) asks when the conclusion holds for every subsequent \(q\). The little-\(o\) assumption of the asymptotic corollary is a sufficient hypothesis for the conclusion. [Corollary 4.1 and Remark 4.2](https://arxiv.org/html/2611.07303v2#S4)

**Scope — CORRECT, PROVED.** The report answers the first sentence of the question affirmatively. For \(k=3\) it answers the growth question exactly, with the integer condition \(h\le q-2\). For fixed \(k\ge4\) it increases the admissible range to
\[
h<(q/C_k)^{1/(2k-4)},\qquad C_k=3600\cdot144^{k-1}.
\]
The necessary condition from line 31 allows at most \(h=O_k(q^{1/(k-2)})\). Thus the fastest possible growth for \(k\ge4\) is undetermined. The reported exponent concerns the frequency ordering in Corollary 4.1. It does not establish all the estimates in the source’s Theorem 1.1 throughout the enlarged range.

## 2. Proof audit

### Lines 5–31. Statements, indexing and comparisons

| Lines | Verdict | Verification |
|---|---|---|
| 5, 9 | **CORRECT** | The older polynomial has degree \(2k-1\) in \(h\). The two results give the orders stated. The large constant and the qualification about optimality are warranted. |
| 13–19 | **CORRECT** | Stars and bars gives \(M_{j,k}\). With \(M_{-1,k}=0\), the listed sizes are distinct and strictly decreasing. \(P_\ell-P_{\ell+1}=\binom{\ell+k-2}{k-2}\) for \(0\le\ell<h-1\). Line 19 reproduces Question 1 and the stated bound correctly. |
| 21–27 | **CORRECT** | Both statements follow with the indicated quantifiers from the proofs below. The final \(+1\) converts a strict inequality with integral right side to an inclusive threshold. |
| 29 | **CORRECT** | For \(k=4\) the sufficient exponents are \(1/4\) and \(1/7\). The first strict improvement against the printed bound is exactly at \(h=75\). |
| 31 | **CORRECT** | The maximum must occur. There are \(h(q-1)+1\) integers in \([h,hq]\). Hence \(q\ge1+\lceil(M_{h,k}-1)/h\rceil\). For fixed \(k\), the right side is asymptotic to \(h^{k-2}/(k-1)!\). |

For line 29, cancel the common \(+1\). The old bound divided by the new one after this cancellation is
\[
\frac{384}{3600\cdot144^3}\left(4h+4+\frac1h\right)^3.
\]
It increases strictly for integral \(h\ge1\). **COMPUTED** old minus new at \(h=74,75\) gives respectively \(-11\,399\,134\,657\,968\,384\) and \(1\,270\,413\,745\,948\,800\). Thus “about 75” can be made exact.

### Lines 35–43. Lemma 1

**CORRECT, PROVED.**

- **Line 35.** A zero-sum difference of two multiplicity vectors of degree \(h\) has positive and negative masses equal and at most \(h\). For a nonzero difference, divide by its coordinate gcd and fix its sign. This gives the unique primitive representative of its direction in \(\mathcal R\). In particular, two different members of \(\mathcal R\) are linearly independent.
- **Lines 37–41.** There are \(M_{h,k}\) vertices. When \(r=0\), a collision of distinct vertices would give a relation. When \(r=1\), choose a vertex \(x_0\) from a fiber. All vertices in it are \(x_0+td\) with \(t\in\mathbb Z\). Nonnegativity cuts out an interval of integers, so each nonempty fiber is a finite path, including the possibility of one vertex.
- **Line 41.** Write \(d=d^+-d^-\) with disjoint positive and negative parts. An edge starting at \(x\) exists exactly when \(x\ge d^-\). Subtracting \(d^-\) bijects the edges with the nonnegative vectors of sum \(h-s\). There are \(M_{h-s,k}\) edges. Subtracting from the vertex count gives the number of fibers. This also covers repeated entries. In particular \(s=1\) causes no problem in this lemma.
- **Line 43.** The source’s Lemma 3.6 is the cited formula. It invokes O’Bryant for \(k\ge4\) and treats triples separately. The path argument in the report is self-contained. [AMNSW, §3](https://arxiv.org/html/2611.07303v2#S3)

### Lines 47–85. Lemma 2

**CORRECT, PROVED.** The plane count, the index in the congruence argument and the square in the final summation all work.

| Lines | Verdict | Verification |
|---|---|---|
| 47–53 | **CORRECT** | Each of \(d^+,d^-\) has squared norm at most \(h^2\), giving \(H=\sqrt2h\). For every incidence \((a,d)\) with \(r(a)\ge2\), choose another active direction \(e\). The plane spanned by \(d,e\) occurs in the proposed sum and counts that incidence. Counting it in several planes can only increase the sum. |
| 55 | **CORRECT** | \(W\) is rational, so \(L=W\cap\mathbb Z^k\) is a discrete rank-two lattice. At least one of the two original short directions is independent of \(u\), giving \(U\le V\le H\). Both \(v\pm u\) are independent of \(u\). Squaring their length inequalities gives \(2|u\cdot v|\le U^2\). |
| 57 | **CORRECT** | Subtract rounded integer coordinates from a point in any nonzero coset of \(\mathbb Zu+\mathbb Zv\) in \(L\). The remainder is nonzero and its coefficients have absolute values at most \(1/2\). With \(\beta=0\) its length is at most \(U/2\). With \(\beta\ne0\) it is independent of \(u\) and has length strictly less than \(V\), since either \(\alpha=0\) or the triangle inequality is strict. This proves the basis assertion. |
| 59–63 | **CORRECT** | The squared area is at least \(U^2V^2-U^4/4\ge3U^2V^2/4\). Cauchy–Binet expresses it as the sum of the squared minors. Consequently \(1\le D\le UV\le2h^2\le q\) and \(D^{-1}\le 2\sqrt{\binom k2}/(\sqrt3UV)\). |
| 65 | **CORRECT** | The column subgroup has rank two and finite index. If that index exceeded one, reduction modulo a prime dividing it would give row rank below two, by Smith normal form or the gcd of the maximal minors. A nontrivial row dependence modulo that prime contradicts saturation and line 57. Thus the columns generate \(\mathbb Z^2\). |
| 65–69 | **CORRECT** | The pivot quotient has order \(|\det T|=D\), and the adjugate identity gives \(D\mathbb Z^2\subseteq T\mathbb Z^2\). The free columns generate the quotient. The kernel therefore has size \(D^{k-2}/D=D^{k-3}\), including \(D=1\). Each admissible free tuple has at most one pivot solution. Ignoring the pivot range gives an upper bound. The box cover costs at most \((2q/D)^{k-2}\). The last inequality drops \(1/\sqrt3\), which is safe. |
| 71 | **CORRECT** | Taking areas with \(v\) and \(u\) bounds \(|i|,|j|\) by \(2H/(\sqrt3U),2H/(\sqrt3V)\). For \(t\ge1\), the interval \([-2t/\sqrt3,2t/\sqrt3]\) contains at most \(1+4t/\sqrt3<5t\) integers. Multiplication gives \(25H^2/(UV)\), even counting zero and both signs. |
| 73–77 | **CORRECT** | Choose one ordered reduced pair per plane. It determines the plane, so the sum of the reciprocal squared products is at most the square of the unrestricted single-vector sum. The first \(m=k-1\) coordinates determine the last. The shell difference is at most \(2m(2j+1)^{m-1}\le2m3^{m-1}j^{m-1}\). Since \(m\ge3\), \(\sum_{j\le H}j^{m-3}\le H^{m-2}\), also at \(m=3\). |
| 79–85 | **CORRECT** | The products and simplification below give the stated \(B_k\). |

In detail, parts (c) and (d) together cost
\[
25\cdot2^m\sqrt{\binom{m+1}{2}}\,
H^2q^{k-2}\frac1{U^2V^2}
\]
per plane. The square of the last estimate in (e) supplies
\((2m3^{m-1})^2H^{2m-4}\). Since \(H^{2m-2}=2^{m-1}h^{2k-4}\), the coefficient becomes
\[
\frac{50}{9}\,36^m m^2\sqrt{\binom{m+1}{2}}
\le \frac{50}{9}\,36^m m^3\le50\cdot72^m.
\]
For the last inequality, \(m^3/2^m\) at \(m=3,4\) is \(27/8,4\). From \(m=4\) onward its successive ratio is at most \(125/128<1\). Thus the stated bound \(9\) has ample slack. The proof uses neither independence of the plane events nor uniqueness of the plane attached to an incidence.

### Lines 89–109. Theorem 1

**CORRECT, PROVED.** Write \(m=k-1\), \(L=B_kh^{2k-4}q^{k-2}\).

- **Line 89.** \(2k-4\ge4\) and \(C_k\ge2\), hence \(q\ge2h^2\). All ordered distinct tuples associated to one set have the same size and contribute exactly \(k!\) copies.
- **Line 91.** Weight one forces equal entries. For distinct entries a single relation has weight \(s\in[2,h]\) and gives \(P_{h-s+1}\). Every tuple producing an unlisted size is exceptional. Lemma 2 bounds even the total number of exceptional tuples by \(L\), hence \(k!f(n)\le L\) for each unlisted \(n\).
- **Lines 93–99, directions.** The last displayed nonzero-capable coordinate is nonpositive because \(i+j\le s\). The weight is \(s\) and the gcd is \(\gcd(s,i,j)\). The first three coordinates are nonzero even when \(i+j=s\). Each ordered pair \((i,j)\) gives a different direction under the fixed sign convention.
- **Line 99, number of directions.** Excluding all pairs with \(\gcd(i,j)>1\) discards at least as many as necessary. Their number is bounded above by \(b^2\sum_{n\ge2}n^{-2}\le b^2(1/4+\int_2^\infty x^{-2}dx)=3b^2/4\). Thus at least \(b^2/4\ge s^2/36\) remain, including \(s=2,3\).
- **Line 99, tuples per direction.** Put \(N=s\lfloor q/s\rfloor\). The map \((a_2,a_3,a_4)\mapsto ia_2+ja_3+(s-i-j)a_4\bmod s\) is onto by the gcd condition, even when the fourth coefficient vanishes. Complete residue blocks give exactly \(N^{k-1}/s\) tuples. The weighted average lies in \([1,N]\). Since \(q\ge2s\), \(N\ge q/2\), as required.
- **Lines 101–105.** A repeated entry gives a weight-one relation independent of the selected weight-\(s\) relation. A tuple with \(r(a)\ge2\) enters the constructed pair count at most \(r(a)\) times. Thus at most \(L\) pairs are discarded. Every survivor has exactly one direction and appears once. The restriction to a particular coordinate construction may omit permutations, so the displayed inequality has the correct direction.
- **Line 107.** The pre-subtraction term is at least \(s q^{k-1}/(36\cdot2^m)\). To exceed \(L\) after subtracting \(L\), it suffices that \(q>72\cdot2^m B_kh^{2k-4}/s\). Indeed \(72\cdot2^mB_k=3600\cdot144^m=C_k\). The assumption is stronger than needed for every \(s\ge2\).
- **Line 109.** Each of the first \(k-1\) coefficients lies in \([-h,h]\) and the last is determined. Fixing all but one coordinate with nonzero coefficient leaves at most one solution for that coordinate. The union bound excludes at most \((2h+1)^m q^{k-1}\) tuples, including all repetitions. Since \(2(2h+1)^m\le 2\cdot3^m h^m<C_kh^{2k-4}<q\), the count exceeds \(q^k/2\). Also \(q^2>2B_kh^{2k-4}\), so \(q^k/2>L\).

Every listed frequency is strictly above every unlisted frequency after dividing both sides by the same \(k!\). This proves the asserted bound for **every** integer beyond the stated cutoff.

### Lines 111–115. Theorem 2

**Line 113 — CORRECT, PROVED in both directions.** For \(a<b<c\), put \(g=\gcd(b-a,c-a)\). The primitive generator, with the prescribed sign, is
\[
\left(\frac{c-b}{g},-\frac{c-a}{g},\frac{b-a}{g}\right).
\]
Indeed the last two coordinates solve \(d_2(b-a)+d_3(c-a)=0\), and the sum determines the first. Its weight is \((c-a)/g\). Thus there is at most one active direction and no unlisted size can occur.

- For \(q\ge h+2\), the triples \(\{1,2,s+1\}\), \(2\le s\le h\), have primitive weight \(s\) and realize all \(h-1\) nonmaximum listed sizes. Taking \(s=h+1\) realizes the maximum. All listed frequencies are positive.
- For \(q=h+1\), every triple has primitive weight at most \(c-a\le h\), so the maximum is absent. The same argument works for every smaller admissible \(q\). This proves minimality.

**Line 115 — GAP in attribution, readily repaired.** The wording “The source reports \(q_0(3,3)=5\) and \(q_0(4,3)=6\) from computation” suppresses the qualification “possible values.” The source tested through \(q=120\) in these two cases. Suggested replacement follows. [AMNSW, §5.2](https://arxiv.org/html/2611.07303v2#S5.SS2)

> The source lists 5 and 6 as possible thresholds for \((h,k)=(3,3),(4,3)\), respectively, based on computation through \(q=120\). Theorem 2 confirms both values for the full range of \(q\).

## 3. Independent exact enumeration

**COMPUTED.** I wrote `audit.py` before inspecting the supplied checker. Its direct frequency computation uses integer bitsets. For each normalized set \(A\) of minimum zero, start with the mask \(1\) and replace it \(h\) times by the bitwise OR of its translates by the elements of \(A\). The population count is \(|hA|\). A shape of diameter \(d\) has exactly \(q-d\) translates in \([q]\) when \(d<q\). The program accumulates shapes by diameter and then accumulates their frequencies as \(q\) increases.

For each histogram \(F\) the test was
\[
u=\min_{0\le\ell<h} F(P_\ell),\qquad
v=\max\bigl(\{0\}\cup\{F(n):n\notin\{P_0,\ldots,P_{h-1}\}\}\bigr),
\qquad u>v.
\]
Absent targets have frequency zero. The program checked each \(q\) in the ranges below, including all intermediate \(q\) after the last failure.

| \(k\) | \(h\) | \(q\) scanned | Last failure | \((u,v)\) there | Threshold conclusion |
|---:|---:|---:|---:|---:|---|
| 3 | \(2\)–\(14\) | \(3\)–\(120\) | \(h+1\) | \((0,0)\) | \(h+2\), proved by Theorem 2 |
| 4 | 2 | \(4\)–\(385\) | 7 | \((2,6)\) | 8, certified below |
| 4 | 3 | \(4\)–\(385\) | 15 | \((92,106)\) | 16, certified below |
| 4 | 4 | \(4\)–\(385\) | 23 | \((476,506)\) | 24, certified below |
| 4 | 5 | \(4\)–\(385\) | 35 | \((2064,2186)\) | 36, certified below |
| 5 | 2 | \(5\)–\(30\) | 20 | \((2520,2916)\) | \(q_0\ge21\), passes \(21\)–\(30\) |
| 5 | 3 | \(5\)–\(30\) | 30 | \((552,20114)\) | \(q_0\ge31\) |

In these scans every \(q\) from \(k\) through the last recorded failure failed. The test made no assumption of monotonicity. The four-element results agree with line 121. All computed values are consistent with the theorems.

**Controls.** For \(q\le11\) and \(2\le h\le\min(5,H)\) in each scan with maximum order \(H\), I independently enumerated every subset of \([q]\) and every nondecreasing \(h\)-tuple of its elements. The entire frequency histograms agreed. For every scanned histogram I also checked the sum against \(\binom qk\).

A negative control used \((h,k,q)=(2,4,7)\). The histogram was
\[
\begin{array}{c|rrrr}
n&7&8&9&10\\\hline
F(n)&5&6&22&2 .
\end{array}
\]
Both prescribed sizes \(10,9\) occur, yet \(10\) loses to \(8\). A test based only on occurrence would give a false positive here. My initial control expected a tie at this point. The independent histogram rejected that expectation, and I corrected the control to require the exact histogram and strict failure.

## 4. Certifying the infinite tail for \(k=4\)

**PROVED with finite exact computation.** This section explains why the four finite last failures determine \(q_0\). The argument uses an additional upper bound for each individual unlisted frequency. All comparisons in the program used rational arithmetic.

Write an increasing four-set by its starting point and positive gaps \((x,y,z)\). Each active direction gives a plane
\[
ax+by+cz=0,\qquad
d=(-a,a-b,b-c,c).
\]
Keep primitive triples up to sign, with first nonzero entry positive, both signs present, and
\[
|a|+|a-b|+|b-c|+|c|\le2h.
\]
Every coefficient lies in \([-h,h]\) because the path \(0,a,b,c,0\) has variation at most \(2h\). The inverse formula is integral and preserves primitivity. This enumerates all possible active planes. Let \(R\) be their number.

For every pair of distinct planes take their cross product. Keep it when all three coordinates are nonzero with the same sign, orient it positively, divide by the gcd and deduplicate. Call the resulting set of primitive positive triples \(\mathcal D\). Every set on at least two planes has gaps \(g(x,y,z)\) for one of these triples and some \(g\ge1\). For a primitive triple put \(t=x+y+z\) and compute \(n=|h\{0,x,x+y,t\}|\) directly. Translation and dilation preserve \(n\). The number of copies is at most
\[
\sum_{g\ge1}(q-gt)_+\le \int_0^\infty(q-ut)_+\,du=\frac{q^2}{2t}.
\]

Define \(E\) as the maximum over unlisted \(n\) of the sum of \(1/(2t)\) for triples of that size. Define \(D\) as the maximum over \(2\le s\le h\) of the sum of \(1/(2t)\) for triples on \(y=(s-1)x\). Empty sums are zero. By Lemma 1 each unlisted frequency is at most \(Eq^2\).

For weight \(s\), take just the plane \(y=(s-1)x\). Its sets have the form
\(\{a,a+x,a+sx,a+sx+z\}\) with \(x,z\ge1\). Before removing intersections their number is
\[
\sum_{x\ge1,\ sx\le q-1}\binom{q-sx}{2}
\ge \frac1s\binom{q-s+1}{3}
\ge \frac{q(q-s)(q-2s)}{6s}\qquad(q\ge2s).
\]
For the first inequality group \(t=s,\ldots,q-1\) in blocks starting at \(sx\) of length at most \(s\). The first term of each block maximizes \(\binom{q-t}{2}\). The second inequality follows from \((q-s)^2-1\ge q(q-2s)\). Removing all intersections costs at most \(Dq^2\). Thus every prescribed nonmaximum frequency exceeds \(Eq^2\) when
\[
(q-h)(q-2h)>6hq(D+E).
\]
After division by \(q\), the left side is increasing for \(q\ge2h\).

For the maximum, each plane determines one entry of the sorted quadruple from the other three, so its count is at most \(\binom q3\). Consequently
\[
f(P_0)\ge\binom q4-R\binom q3
=\frac{q-3-4R}{4}\binom q3.
\]
For \(q\ge4R+5\) this is at least \(\binom q3/2\). At each cutoff \(Q\) below, \((Q-1)(Q-2)>12EQ\), and the inequality persists since \((q-1)(q-2)/q\) is increasing there. This proves \(f(P_0)>Eq^2\).

**COMPUTED certificate.** The exact enumeration returned the following data. Each \(Q\) suffices for all \(q\ge Q\).

| \(h\) | \(R\) | \(|\mathcal D|\) | \(D\) | \(E\) | \(Q\) |
|---:|---:|---:|---:|---:|---:|
| 2 | 5 | 3 | \(7/24\) | \(1/4\) | 25 |
| 3 | 20 | 37 | \(3149/5040\) | \(239/252\) | 85 |
| 4 | 45 | 165 | \(32/35\) | \(1769/990\) | 185 |
| 5 | 95 | 663 | \(885121/720720\) | \(8063165851/2059318800\) | 385 |

The scan and tail overlap at every \(Q\). This proves the four exact thresholds in the opening verdict. The finite computations for \(k=5\) have no such tail certificate here.

## 5. Audit of the supplied computations

**Lines 119–121 — CORRECT, COMPUTED within the stated ranges.** I inspected the supplied code and output after writing my direct scan. I also wrote `extra.py` to enumerate primitive directions independently. For tuples with repetitions I counted nondecreasing tuples and weighted each by \(k!/\prod_i m_i!\), where \(m_i\) are the multiplicities. This includes the repeated-coordinate cases in Lemma 2.

- For \((h,k,q)=(2,3,14),(4,3,16),(2,4,14),(3,4,16),(5,4,18),(2,5,16)\), the respective numbers of sets with at most one relation were \(364,560,939,1343,732,2312\). These agree with section A of the supplied output.
- For \(k=4,q=40,h=2,3,4,5\), the weighted sums were \(137664,530896,1245568,2797672\). The respective ratios to \(h^4q^2\) were \(5.3775,\ 4.09642\ldots,\ 3.04093\ldots,\ 2.797672\). All are below 6. The \(h=5\) run has \(40<2h^2=50\), so that particular evaluation lies outside Lemma 2’s hypothesis. The numerical observation remains true.
- The check of the coprime-pair count runs from \(s=2\) to \(600\), and the three-element check uses \(2\le h\le10\), with failure at \(h+1\) and success from \(h+2\) through 45. Lines 119–121 accurately summarize the supplied checks. My independent scan extends the latter range. I inspected the supplied wrong-formula control and used the separate histogram control above.
- The source’s four candidate values \(5,6,8,16\) agree with the exact results here. Theorem 1’s very large threshold was checked algebraically.

For reproducibility, the two programs are `audit.py` and `extra.py` in the assigned working folder. The direct enumeration and controls are at `audit.py` lines 53–84, the tail computation at lines 24–51, and the relation-count checks at `extra.py` lines 13–33.

## 6. Earlier work and citation checks

### Lines 125–127 and 132–135

**Line 125 — CORRECT.** The source uses a bound of \(q^{k-2}\) per pair of independent relations and at most \((2h+1)^{k-1}\) directions. Counting unordered pairs gives the factor \(1/2\) in Remark 4.2. The lower construction uses the direction \((s-1,-s,1,0,\ldots,0)\) for each weight. The printed threshold is the one quoted in §1 above. The source’s formalization discussion distinguishes the larger factor \(70\) used there for the explicit threshold. The report compares with the correct printed version. [AMNSW, proof of Theorem 1.1 and Remark 4.2](https://arxiv.org/html/2611.07303v2#S4)

**Line 126 — CORRECT as a description of the stated theorem.** Senger’s Theorem 2 for four-element sets gives \(\Omega(h^{-5}q^3)\) for the displayed sizes and \(O(h^{13}q^2)\) for the intervening sizes, for sufficiently large \(q\) in terms of \(h\). This does not supply the claimed \(h^4\) cutoff. [Senger, Theorem 2](https://arxiv.org/html/2511.03008v1)

**Line 127, Shin — CORRECT, with a relevant addition for \(k=3\).** I checked arXiv:2609.01690v1, particularly Theorem 11.6, equations (217)–(221), its proof, and Remark 11.13. Shin fixes \(h,k\). For the nonmaximum listed sizes the leading terms are \(\kappa_{k,r}q^{k-1}\) with \(\kappa_{k,r}>0\). The maximum has leading expression \(\binom qk-K_{h,k}q^{k-1}\), where \(K_{h,k}=\sum_{r=2}^h\kappa_{k,r}\). The errors and the upper bound on other frequencies are \(O_{h,k}(q^{k-2})\). The proof takes a maximum of finitely many section-count errors for the chosen \(h,k\) and absorbs pairwise intersections into the error. It provides no uniform comparison of that error with the smallest principal frequency as \(h\) varies. [Shin, Theorem 11.6 and proof](https://arxiv.org/html/2609.01690v1#S11.SS1)

There are three qualifications worth including.

1. Shin’s Theorem 8.1 gives exact quasipolynomials, and Corollary 8.15 identifies the high-degree labels. In principle one can compute a cutoff for an individual fixed pair by comparing the constituent polynomials on each residue class. Theorem 11.2 and Proposition 11.3 give further information for \(k=4\), including \(\kappa_r\asymp r\). These results still require control of the errors to deduce the uniform power bound at issue. Remark 11.13 discusses a critical scale for a related distributional question. [Shin, §8](https://arxiv.org/html/2609.01690v1#S8) · [Shin, §11](https://arxiv.org/html/2609.01690v1#S11)
2. **For \(k=3\), Shin’s Corollary 2.7 already gives the complete spectrum and the witnesses \(\{0,1,s\}\), including the maximum for \(s>h\).** Translating those witnesses and using the diameter obstruction gives exactly \(h+2\). AMNSW’s Remark 5.2 also supplies the primitive-weight formula. I recommend citing both at line 113. I did not find the explicit threshold stated in Theorem 11.6. [Shin, Corollary 2.7](https://arxiv.org/html/2609.01690v1#S2) · [AMNSW, Remark 5.2](https://arxiv.org/html/2611.07303v2#S5.SS1)
3. Shin’s formula for the maximum indeed gives the limit in Question 2. Dividing the deficit in (218) by \(\binom qk\) and multiplying by \(q\) gives \(k!K_{h,k}+O_{h,k}(q^{-1})\). The factor \(k!\) is essential. [Shin, Theorem 11.6](https://arxiv.org/html/2609.01690v1#S11.SS1)

**Line 127, eventual monotonicity — CORRECT.** The referenced issue records the \((h,k)=(2,4)\) refutation. I checked the formula mathematically. In positive gaps \(x,y,z\) the five possible events are \(x=y,\ y=z,\ x=y+z,\ z=x+y,\ x=z\). The multiple intersections are the rays \((1,1,1),(1,1,2),(2,1,1)\) with multiplicities \(3,2,2\). For \(C_d(q)=\sum_{j\ge1}(q-dj)_+\), inclusion–exclusion therefore gives the number \(N\) of colliding four-sets as
\[
N(q)=3\sum_{j\ge1,\ 2j<q}\binom{q-2j}{2}
 +2\sum_{j\ge1}(j-1)(q-2j)_+-2C_3(q)-2C_4(q).
\]
The first sum counts the two adjacent progressions and the equal outer gaps. The second counts the two progressions spanning the whole set. Put \(R(q)=qN(q)/\binom q4\). Summing the elementary polynomials gives
\[
R(12m+1)-8=\frac{172m-10}{144m^2-36m+2},\qquad
R(12m+2)-8=\frac{-60m-14}{144m^2-1}.
\]
The first expression is positive and strictly decreasing for \(m\ge1\), the second negative. Hence \(R(12m+2)<R(12m+1)<R(12m+13)\) for arbitrarily large \(m\). This verifies the mathematical assertion independently of the reported Lean compilation. [Issue 36584 and proof comment](https://github.com/the-omega-institute/trureturing/issues/36584#issuecomment-7289392102)

**Lines 132–135 — CORRECT** for the references used above. The reference to Shin would be more informative if the text also cited Corollary 2.7 and Remark 11.13.

### Line 128. Search record and limitations

**Documentary check, 26 December 2026 JST.** Line 128 describes the author’s search. I could independently inspect several results and repeat part of the search. The following limitations apply to my coverage.

- **DataCite.** I inspected saved DataCite API results for `frequent sumset sizes` (1 of 1), `"most frequent sizes"` (2 of 2), `sumset frequency` (21 of 21), `sumset representations` (19 of 19), `sumset differences` (25 of 36), `"sumset sizes"` (25 of 61), and `"sumsets"` (25 of 742). The first two searches returned the source and, in the second search, Senger. The frequency search included Shin. I filtered the available creator records for **He, Zixuan** and read the topic matches on partition numerical sets and Hausdorff measures. Neither addresses \(q_0\). A fresh creator-and-topic query combining `"He, Zixuan"` with `sumset*`, `"2611.07303"` or `"iterated sums"` was inaccessible through the web tool. The shell could not resolve the external host. I cannot certify a complete live creator search. [DataCite topic query](https://api.datacite.org/dois?query=frequent%20sumset%20sizes) · [Creator and topic query](https://api.datacite.org/dois?query=creators.name%3A%22He%2C%20Zixuan%22%20AND%20%28sumset%2A%20OR%20%222611.07303%22%20OR%20%22iterated%20sums%22%29) · [Partition paper](https://doi.org/10.5281/zenodo.25031765) · [Hausdorff-measure paper](https://doi.org/10.5281/zenodo.24909509)
- **Papers citing or closely related to AMNSW.** I searched the title and identifier with `threshold`, `frequent sizes`, `period`, `sumset`, and the authors’ names. The project’s saved citation-search note reports Shin and Cammerer Mombelli. I verified the scope of Shin above. Its September arXiv text predates AMNSW and I found no AMNSW citation in that version. Cammerer Mombelli’s abstract treats configurations of maximal relation rank \(k-2\) and the least period of their count. It gives no frequency comparison across all the required sizes in the abstract. I could not verify its full citation context. Gadagkar’s *Resolution of Question 4 on Sumset Multiplicity Limits* explicitly cites AMNSW and treats the multiplicity of a specified sum, a different counting function. The live OpenAlex and Semantic Scholar requests were inaccessible, so I could not independently establish a complete citing-paper list. [Cammerer Mombelli](https://doi.org/10.5281/zenodo.25639472) · [Gadagkar, Theorem 1](https://aixiv.online/pdf/2612.03488#page=2) · [OpenAlex source record](https://api.openalex.org/works/https://doi.org/10.48550/arXiv.2611.07303)
- **GitHub issues and pull requests.** I searched the seven requested repositories using the source identifier with and without `v2`, `frequent sizes`, and `Awan` with `sumset`, including bodies and comments in the targeted issue searches. I also searched `sumset` separately in `unsolved-science` issues. The relevant source-specific issues I located concern Questions 2, 3 and 4. The returned pull-request searches disclosed no Question 1 proof. The broader `sumset` search included unrelated problems. [Question 2](https://github.com/the-omega-institute/trureturing/issues/36584) · [Question 3](https://github.com/the-omega-institute/trureturing/issues/45421) · [Question 4](https://github.com/the-omega-institute/trureturing/issues/29874) · [Unsolved Science issues](https://github.com/Okidoki9903/unsolved-science/issues)
- **GitHub files.** A successful cross-repository code search for `2611.07303` returned a bibliography-search entry in a sumset-diameter audit. I checked local repository snapshots where populated, plus `upstream/main` of `open-math-agents` at `382e5f7d5de` for the identifier, title and frequency terminology. The two local checkouts for `open-math-agents` and `formal-papers-2026` in the downloaded collection had no resolvable `HEAD`. The separate upstream checkout supplied the former. GitHub returned HTTP 429 on further code searches, so coverage of the 2026 formal-paper repository and unindexed branches is incomplete. [Audit entry](https://github.com/aadrianvv/kiwi-math-slopdrop/blob/3bf9da300566c1286fe997c8142975d50bacc8f6/review/reports/audit-b8.md) · [Open Math Agents](https://github.com/lefttosolve2/open-math-agents) · [Open Math Swarm](https://github.com/AccelerateHumanity/open-math-swarm) · [Formal Papers 2025](https://github.com/google-deepmind/formal-papers-2025) · [Formal Papers 2026](https://github.com/google-deepmind/formal-papers-2026)

## 7. Recommended edits and disposition

1. **Line 115 — GAP, attribution only.** Restore the source’s qualification about finite verification.
2. **Lines 113 and 127 — CORRECT.** Add Shin’s Corollary 2.7 and AMNSW’s Remark 5.2 for the three-point case. Include Shin’s Remark 11.13 for the dependence of the errors on \(h\).
3. **Line 119 — CORRECT.** State that the \(h=5,q=40\) incidence evaluation is outside the hypothesis of Lemma 2.
4. **Lines 29 and 121 — CORRECT.** The crossover at 75 is exact. The finite observation at line 121 can be strengthened to four exact thresholds if the separate tail argument and its finite certificate are included.

**Final mathematical verdict — CORRECT for both theorems and both lemmas.** The proof gives a strict improvement in the growth exponent for each fixed \(k\ge4\) and the full threshold for triples. The optimal growth for \(k\ge4\) remains undetermined by these arguments.
