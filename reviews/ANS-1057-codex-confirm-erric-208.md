# ANS-1057: confirmation review of AMR-2026-208 (error-correcting identifying codes, every degree)

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about [AMR-2026-208](../papers/error-correcting-identifying-codes-every-degree/paper.md), version 1, as frozen before publication; the line numbers refer to that text. Before version 1 was published, only statements about the reviews were changed there. In this copy the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `6db185aad41e6451ba8daa96ccc1aeb6177ddb847f233af36204c24062d7cf36`.

**I withdraw no conclusion of ANS-1056.** All four requested corrections are **CORRECT** in the revised text. All six additions are **CORRECT**. I find no remaining gap in the proof of the theorem for \(d\ge115\) or the corollary for \(d\ge6\). The proof remains computer-assisted. The finite configurations are **COMPUTED**, and the extension from them to all required orders is **PROVED**.

Line numbers refer to the revised `paper.md` unless a program is named. I verified the SHA-256 of `SHA256SUMS` beginning `33c46a0e` and all 12 entries in that manifest. The certificate is byte-for-byte identical to the one reviewed in ANS-1056.

## A. Corrections requested in ANS-1056

### A1. Arc bound — CORRECT, PROVED and COMPUTED

Lines 82–84, 91–97, 116–118 and 163. `programs/check_cert.py` lines 7, 31–32, 44 and 56–58.

For a set of at least two distinct positions, subtracting the largest cyclic gap from \(s\) gives the minimum number of **steps** in a containing arc. The number of positions is one greater. Thus `arc(A,s)<D` means at most \(D\) consecutive detectors, and every pair has cyclic distance at most \(D-1\). The normalized pattern bound \(z<x+D\) gives the same conclusion. The proof uses precisely this strict separation from long distances starting at \(D\).

The earlier counterexample to “fewer than \(D\)” is consistent with the revised statement. The checker accepted all 70 cells with the revised bound. Line 82 also explicitly allows a suitable choice of the kept rungs.

### A2. Lemma 1 and the degree-sequence condition — CORRECT, PROVED

Lines 37 and 45. The cited sufficient condition in AMR-2026-072, Lemma 3, requires positive lower degree. Here \(\beta=d-4\ge1\), \(\alpha=d-3\), and the residual sum is \(d(n-2s)+2|E(H)|\), which is even. The threshold is
\[
\frac{(\alpha+\beta+1)^2}{4\beta}
=\frac{(2d-6)^2}{4(d-4)}
=d-2+\frac1{d-4}\le d-1<d+9.
\]
This includes \(d=5\). The added edges preserve every closed trace.

### A3. Exact use of partners — CORRECT, PROVED

Lines 39–40 and 101. In the all-subdivided periodic pattern, condition (b) excludes the three incident middle vertices and the three opposite endpoints. All six are distinct and within distance \(D-1\). Of the \(2(D-1)\) potential partners, \(2R\) remain. The \(R\) triples through \(a_i\) require \(2R\) distinct partners by (a). This proves exact use in the stated pattern. Line 101 now explicitly accounts for patches with 4-sets and kept rungs.

### A4. Meaning of \(L(d)\) — CORRECT, PROVED from the cited results

Lines 13, 17 and 23. The definition uses the last admissible order excluded by the counting theorem of AMR-2026-094. Its Corollary 2 and Theorem 3 give exactly the exceptional ERR:IC degrees listed here within \(d\ge6\), namely \(6,\ldots,13,16,17,18,23\). For \(d\ge24\), the last excluded order is \(N(d)\). Theorem 3 of 094 and Theorem 4 of 079 version 2 supply the stated ranges \(6\)–\(58\) and \(59\)–\(120\), respectively.

## B. Added or rewritten parts

### B1. The range \(d\ge115\) — CORRECT, PROVED and COMPUTED

Lines 15, 62–78 and 105–130. Using Simpson’s theorem as stated on line 70,
\[
t'=\frac{d-3-R}{3},\qquad
t'\ge2D-1\iff d\ge7R+24.
\]
Subtracting \(j\) from the two printed residues of \(t\) gives the following results in their printed order.

| Paper line | \(R\) | \(D\) | \(t'\bmod4\) | Required lower bound on \(d\) |
|---:|---:|---:|:---:|---:|
| 109 | 6 | 10 | 3, 0 | 66 |
| 110 | 9 | 13 | 0, 1 | 87 |
| 111 | 7 | 11 | 0, 1 | 73 |
| 112 | 13 | 17 | 0, 1 | 115 |
| 113 | 8 | 12 | 3, 0 | 80 |
| 114 | 11 | 15 | 0, 1 | 101 |

All twelve classes are covered. At \(d=115\), \(r=1,\ t=37,\ j=4,\ t'=33=2D-1\). Thus line 112 works at equality. Also \(s\ge231>152\), and \(m\ge47\), so both prism size hypotheses hold.

For lines 124–130, the strict inequality follows from
\[
t'(s-3)-\frac{d+1}{3}-6d
\ge19(2d-2)-\frac{d+1}{3}-6d
=\frac{95d-115}{3}>0.
\]
The same estimate gives \(t's-(d+1)/3>3t'+6d>d+9\). The checker independently reports all twelve classes and the maximum threshold 115.

### B2. Closed formula for \(n_0(d)\) — CORRECT, PROVED and COMPUTED

Lines 13–27 and 138. Write \(\eta=2dq-15n\). If \(\eta<0\), then \(s_0>2d\). If \(\eta\ge q\), then \(s_0\le2d-1\), so even the adjustment gives \(F\le2d\). For \(0\le\eta<q\), \(s_0=2d\) and the adjustment occurs exactly at \(\eta=1,3\). This proves the equivalence on line 25.

At \(n=k\), \(\eta=\varrho\). At \(n\le k-1\), \(\eta\ge15\). Thus the only possible exception at or below \(k\) is \(k\) itself. For even \(d\) the answer is \(k\) in that exception and \(k+1\) otherwise. For odd \(d\), \(15k+\varrho\) is even, so an odd \(\varrho\) forces \(k\) odd and hence inadmissible. The next even order above \(k\) is \(k+1\) or \(k+2\) as printed. For \(d\ge24\), even \(k-2\ge d+1\), so the lower admissibility cutoff causes no further case.

**COMPUTED.** `formula.py` agreed with the search for the successor of \(N(d)\) for all \(24\le d<5000\), including the three examples on line 27.

### B3. Detector pairs and \(X\) — CORRECT, PROVED

Lines 33, 35, 45–58. Two middle vertices correspond to distinct prism edges sharing at most one endpoint. For two original vertices, adjacency on a kept rung gives exactly their two endpoints in common. Otherwise they share at most one middle vertex, and the kept rungs form a matching. For an original vertex and a middle vertex, incidence gives exactly the two vertices themselves in common. Without incidence only an endpoint of the subdivided edge adjacent by a kept rung can also occur, giving at most one. The resulting minimum symmetric differences are \(4,3,4\) for sizes \((3,3),(3,4),(4,4)\).

The slack adjustment gives \(0\le\delta\le5d+6\) and excludes 1 and 3. Since \(\delta\equiv2e\pmod5\) and \(0\le2e\le8\), the only possible nonnegative values below \(2e\) in the required residue class are 1 and 3. Hence \(0\le X\le d+1\) by integrality. Counting incidences independently gives
\[
2m(d-3)+(3m-e)(d-2)-3(n-s)
=(d+1)s-2m-3n
=\frac{\delta-2e}{5}.
\]
Each 4-set contributes exactly one to this excess.

### B4. Direct choice of the enlarged triples — CORRECT, PROVED

Lines 116–130. The incidence count gives \(X\equiv\rho\pmod3\), and \(0\le\rho\le2\) gives \(X\ge\rho\). There are enough long triples to remove \(y=(X-\rho)/3\) by the estimate in B1.

At step \(i\), at most \(3t'\) original long triples contain \(w_i\). Each earlier enlarged set excludes at most six original long triples because it has six pairs and each pair occurs in at most one long triple. This count already excludes its own underlying \(Q_l\). There are at most \(3y-1\le X-1\) earlier enlargements whenever a choice is needed. The strict inequality on line 125 therefore leaves a candidate, even for repeated \(w_i\). When \(y=0\) the choice is vacuous.

Adding \(w_i\) increases each intersection by at most one. Property (∗) handles the other unmodified sets and the detector neighbourhoods, and the greedy test handles earlier enlargements. On line 130, “every long triple” refers to those still present as triples after replacement. Each deleted incidence is restored once. The size and degree hypotheses of Lemma 1 follow.

### B5. Extension to all larger \(m\) — CORRECT, PROVED from the COMPUTED base cells

Lines 82–97 and `programs/check_cert.py` lines 34–58 and 76–85. The core has a margin of \(D\) positions at **each** end of the periodic region. Thus every pattern translate meeting the core lies wholly in the region. Normalization \(0\le x<P\) and the exclusive stop at `pos(c2)-z` enumerate exactly those translates wholly inside. Patches avoid the core.

For a window wholly inside the enlarged core, the checked core allows at least \(|J|-(2D-1)+1\ge P+2\) consecutive starting positions, covering every phase. For a window meeting the exterior, the single-end assertion on line 97 uses both length bounds. The core is longer than the window, and the exterior contains at least the two omitted margins, hence at least \(2D>2D-1\) positions. A window can therefore cross at most one core boundary. This also handles the cyclic seam. The exterior identification preserves the patches, and insertion of \(iP\) preserves both the pattern phase and the five-position column phase at the respective ends.

All sets incident with the centre, including neighbourhoods with their detector types, correspond in both directions. Every intersection requiring a test has such a centre. Patches retain their short arcs because those arcs cannot cross the entire core. Added pattern sets are triples, so the 4-set count is unchanged. Finally \(s\ge152\ge s_1\) and the column congruence give \(m=m_1+i\kappa\) with \(i\ge0\). Equality is the checked case.

### B6. Checker safeguards and requested runs — CORRECT, PROVED by inspection and COMPUTED

Lines 93, 136–142 and 175. `programs/check_cert.py` lines 80–97 and `run_checks.sh` lines 4–16.

The `__debug__` guard exits before verification when assertions are disabled. The checker initializes `ok` with `smax<=152`, and subsequent coverage and failure checks cannot change a false value back to true. The shell script additionally requires the exact reported maximum of 152 for the supplied certificate.

| Run | Exit status | Observed result |
|---|---:|---|
| `python3 programs/check_cert.py data/cert.json` | 0 | 70 checked, 0 failed, largest cycle 152, complete \(R=6,7,8,9,11,13\), all covered from 115 |
| `bash run_checks.sh` | 0 | Original accepted, all nine damaged copies rejected, formula comparison true, `ALL CHECKS PASSED` |
| `python3 -O programs/check_cert.py data/cert.json` | 1 | `run without -O: the checks are assert statements` |

**COMPUTED — additional size control.** In memory I extended the first gadget of cell \((R,e,c)=(13,3,1)\) by three columns, preserving its negative patch offsets and putting one period of triples into the patch. The individual cell passed `check` with \((s,\rho)=(167,2)\). With this cell substituted, `main` reported 70 checked, zero failed, largest cycle 167, all six complete \(R\)'s, then `NOT ALL COVERED` and return value 1. This exercises the new size limit with an otherwise passing certificate. The frozen files were untouched.
