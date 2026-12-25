**Confirmation review of AMR-2026-077**

**Verdict: ADEQUATE. Theorems 1, 3, 4 and 8 and Corollary 2 are PROVED, with the published theorem dependency stated in the paper. No mathematical NEEDS FIX item remains from ANS-685 or ANS-686.**

The rewritten programs implement the stated construction at the advertised sizes, within their explicitly disclosed coverage. **I did not freshly rerun the 56 large constructions:** the required `nice(15)` setting was denied before the submitted tests began. The numerical findings below distinguish independent checks, inspection of the frozen output, and checks recorded in the earlier reviews.

| Requested item | Verdict |
|---|---|
| 1. \(X\le d+3\), including both IC kinds | **PROVED** |
| 2. Lemma 6 connectedness for Theorem 1 | **PROVED**, for perfect and hooked sequences |
| 3. Rewritten programs and 28+28 large examples | **ADEQUATE**, with the execution limitation above |
| 4. Hand proofs of cycle values and literature account | **PROVED / ADEQUATE** |
| 5. Earlier corrections, abstract, status and credits | **ADEQUATE**; update the review-status sentences after recording this report |

All paper line references refer to the 400-line frozen `paper.md`.

**Material and integrity**

I checked every manifest entry in both supplied folders, that of the paper and that of the review copies. The first manifest has SHA-256

```text
11b39cb071c0ec127aa82e271a97ea50dc3208e9a8de1731ac604e2dab6f6fd2
```

matching the request. The working copies still matched the manifest at the end of the review. I compared the original ANS-685 and ANS-686 with their edited review copies; the disclosed editorial changes preserve the substantive reports, and their stated original-report hashes match.

This is a confirmation review with access to the earlier reports. The separately written checks below are independent implementations, not a blind review.

**1. Formula (1) — PROVED**

The formulas at paper lines 104–117 imply the claimed common bound.

For DET:IC, \(e\) is the least nonnegative residue of \(e_0\) modulo three. Consequently,
\[
0\le X=\frac{e_0-e}{3}
\le\frac{3d+4}{3},
\]
because \(\delta\le6d+8\) and \(e_0\le\delta/2\). Since \(X\) is an integer,
\[
X\le d+1.
\]

For ERR:IC, the exclusion of \(\delta=1,3\) ensures \(e_0\ge0\). Since \(e_0-e\) is a nonnegative multiple of five,
\[
X=X_0+\frac25(e_0-e)\ge0.
\]
Substitution gives
\[
X=\frac{\delta-2e}{5}
\le\frac{5d+6}{5},
\]
hence again \(X\le d+1\).

For DET:LD, \(X\le\delta\le d+3\); for ERR:LD, \(X=\delta\le d\). Thus
\[
0\le X\le d+3
\]
holds for all four kinds.

The stronger common bound is therefore valid wherever it replaces the older IC bound \(2d+2\). In particular, the allocation argument at lines 181–185 remains valid. Under the stated degree thresholds,
\[
0.72s-2>1.44d-2>d+3.
\]
No constants require adjustment.

**2. Connectedness — PROVED**

Paper lines 141–143 and 215 give a complete argument for Theorem 1.

Both perfect and hooked constructions contain the differences
\[
x_D=D,\qquad x_{D+1}=D+1.
\]
The hook changes the upper end of the difference set, not these two differences. For every \(i\), incidence with developed traces connects \(i\) to \(i+D\) and to \(i+D+1\). Therefore \(i+D\) and \(i+D+1\) lie in the same component. As \(i\) varies, every consecutive pair of detectors is connected.

Every other vertex has a nonempty trace, including vertices assigned special pairs. Hence every vertex belongs to that component. Adding the remaining edges cannot destroy connectedness.

For Theorem 8, line 273 correctly explains why the weaker perfect-sequence requirement
\[
2(D+3t-1)<s
\]
suffices. Its reuse of the Lemma 6 argument is valid.

**3. Rewritten programs and large examples — ADEQUATE**

The correction requested in ANS-685 has been made: these examples satisfy the theorem hypotheses.

For each kind, `traces.py`, lines 139–155, selects six cases at \(d_0,d_0+1,d_0+2\), with detector counts \(2d+C\) and \(2d+C+1\), and one extended case. The extension is \(d_0+12\) for `main` and \(d_0+6\) for `alternative`.

My independent reconstruction confirmed all 56 parameter choices:

| Kind | Main degrees | Main \(s-2d\) | Alternative degrees | Alternative \(s-2d\) |
|---|---|---:|---|---:|
| DET:LD | 829–831, 841 | 269–270 | 1153–1155, 1159 | 375–376 |
| ERR:LD | 830–832, 842 | 267–268 | 1154–1156, 1160 | 373–374 |
| DET:IC | 1672–1674, 1684 | 543–544 | 1948–1950, 1954 | 633–634 |
| ERR:IC | 1438–1440, 1450 | 465–466 | 1624–1626, 1630 | 525–526 |

For these choices, I independently reconstructed \(F\), the detector graphs, special pairs, forbidden pairs and target incidences, and checked block lengths, allocation capacity, divisibility, the exchange inequality, separation of differences, and the required lower bound on \(N\). All passed.

The code has the following relevant properties:

- **`conditions.py`, lines 8–22:** it obtains forbidden pairs and residual degrees from the constructed detector graphs. The tests cover allocation feasibility and the numerical hypotheses used in the proof. The frozen totals, 8,616 main cases and 11,520 alternative cases, agree with the reported per-kind counts.
- **`traces.py`, lines 7–29 and 54–73:** large cases use cyclic dealing followed by exchanges satisfying the two avoidance conditions of Lemma 7. They do not substitute annealing. The finite random-search limit means this implementation is not itself a universal termination proof.
- **`traces.py`, lines 74–87:** the checker tests trace count, sizes, forbidden pairs, repeated pairs and every target incidence degree. These also determine the number of four-element traces, because
  \[
  \#\{\text{four-element traces}\}=\sum_u g(u)-3N.
  \]
- **`traces.py`, lines 88–101:** the repeated-pair mutation preserves sizes and incidence degrees. I separately verified this preservation and its rejection on a small valid developed family. Synthetic forbidden-pair, size, count and degree controls were also rejected as intended.

The frozen output contains 56 successful trace records, with positive exchange counts in every case, 56 repeated-pair controls and eight full sets of five controls. I checked that internal consistency; this is an audit of supplied output, not a fresh large-construction run.

The limitations at paper lines 343–348 are accurate:

1. Both large modes use BBG sequences. The main examples therefore cover only \(t\equiv2D-1\pmod4\).
2. They do not construct hooked sequences or the other perfect-sequence residue class.
3. They check the large trace families, without constructing the remaining edges or evaluating the complete code definitions on the large graphs.
4. The 33 smaller examples use annealing and shorter blocks; their role differs from the guaranteed exchange regime.

These are appropriate disclosed limits. The programs test substantial instances of the proof construction, including extended orders; they do not computationally cover every branch of Theorem 1.

**4. Cycles and literature — PROVED / ADEQUATE**

The hand proofs at paper lines 289–335 are correct.

- **Lemma 10, lines 289–307:** the run conditions follow from the stated definitions. The small-cycle exceptions are correctly separated.
- **Theorem 3, lines 309–323:** the cuts preserve the required run conditions. In the mixed LD case, one new boundary has a singleton zero-run and the other has a long one-run. Neither creates `00100`. The cases involving a full detector set are also valid.
- **LD minimum, line 327:** distinct singleton traces give \(z_1\le s\), and incidence counting gives \(z_1+2z_2\le2s\). Thus \(2(n-s)\le3s\). The five suffixes attain the rounded bound.
- **RED:LD and DET:LD, line 329:** the permitted gaps give at most \(\lfloor n/3\rfloor\) and \(\lfloor n/5\rfloor\) zeros, respectively, and these bounds are attainable.
- **ID, line 333:** the displacement-three graph gives the lower bound. In the coprime odd case, a maximum independent set would force the displayed zero set, which contains three consecutive vertices. The attaining word avoids both forbidden configurations.
- **Minimum over unions, line 335:** \(C_5\cup C_{n-5}\) attains \((n+1)/2\) for odd \(n\ge11\); the small-order discussion is complete.

**Fresh numerical checks:** a separate implementation of all eight definitions checked every subset for \(3\le n\le11\): 32,704 kind/subset checks. All minima and applicable word characterizations agreed. It also checked the proof’s explicit cuts for symmetry representatives with \(3\le a\le b\le8\): 982 LD pairs, 118 RED:LD pairs, 49 DET:LD pairs, 10 ERR:LD pairs and 15 RED:IC pairs, with no failure. The LD and ID attaining words passed through \(n=200\).

I separately reconstructed the transfer matrices and verified all eight exact matrix identities, including their infinite entries. The six nonempty cases have precisely the triples reported at line 345. DET:IC and ERR:IC have no transitions. The propagation argument is valid, so this remains a computer-assisted proof for all subsequent lengths, rather than an extrapolation.

The literature paragraph at line 358 is appropriately qualified:

- The introduction of **CLM** attributes even-cycle ID values to BCHL, odd-cycle ID values to GMS, and LD values to Slater. Its Lemma 2 and Theorems 3 and 5 support the stated specializations. [Chen–Lu–Miao](https://arxiv.org/pdf/0908.2750)
- **JS1, Proposition 1** explicitly gives the RED:LD cycle formula and the \(n=3,4\) exceptions. Its bibliography supports 1988 for Slater’s *Dominating and reference sets*, correcting CLM’s printed 1998. [Jean–Seo](https://arxiv.org/pdf/2209.04500)
- **Seo–Slater, page 803**, states the two \(C_8\) values. Its later discussion describes the corresponding parameters as under study; the paper correctly discloses a text search rather than a complete examination. [Seo–Slater](https://bibliotekanauki.pl/articles/31234046.pdf#page=1)
- **Slater, Proposition 5**, directly states the same \(C_8\) values. [Slater](https://wseas.com/journals/mathematics/2013/275706-146.pdf)

I did not independently examine the original BCHL, GMS or Slater LD papers, or the full texts of Slater’s 2002 paper and JS4. Their possible coverage of the general DET:LD formula remains unresolved. The manuscript’s qualified account is adequate.

**5. Earlier corrections, status and provenance — ADEQUATE**

All substantive corrections requested in the two earlier reports are reflected in the frozen text:

| Earlier correction | Location now | Verdict |
|---|---|---|
| Specify cyclic distance | Paper lines 82, 95 | **Applied** |
| State five exceptional \(r-1\) values for odd DET:LD | Line 164 | **Applied** |
| Correct the two LD lower-bound expansions | Line 51 | **Applied** |
| Correct the large-test coverage description | Lines 343–350; program headers | **Applied** |
| Give the pair-to-additive-triple conversion | Line 143 | **Applied** |
| Remove obsolete program-mode descriptions | New program organization and README | **Applied** |
| Correct the description of Nordh | Line 356 | **Applied** |
| Distinguish the 1976 BBG report from the 1978 proceedings | Lines 356, 379 | **Applied** |
| Qualify the residue criticism and hooked inequality | Lines 137, 356 | **Applied** |

Nordh’s Theorem 2 does state the perfect-sequence characterization. ADS Theorem 2.4 states the perfect and hooked conditions used here. The manuscript correctly confines its criticism of SS2 to the erroneous even-defect residues; it does not repeat the overbroad criticism of the hooked inequality. [Nordh](https://arxiv.org/pdf/math/0506155), [ADS](https://arxiv.org/pdf/2006.16396), [SS2](https://arxiv.org/pdf/1303.3421)

The abstract at line 9 includes the indispensable parity condition \(nd\) even and correctly summarizes the connected result and the ID exception.

The status paragraph at line 5, README line 21 and paper line 350 correctly distinguish the earlier review of working notes from the subsequently written English text and rewritten programs. Their statement that the English text had not been reviewed was accurate when frozen. **After attaching this report, update those sentences to record this confirmation review, retaining its full-rerun limitation.**

Section 11, lines 371–374, assigns the contributions consistently with the earlier reports. In particular, the BBG construction table **including its pair counts** is credited to BBG; the original report contains that column. [BBG report](https://ir.cwi.nl/pub/6623/6623D.pdf)

The Simpson disclosure is also accurate: ANS-685 records comparison with the original statements, whereas ANS-686 did not read the original full text. I have not freshly reread Simpson’s original in this round. The authors’ stated lack of direct reading must remain disclosed.

The targeted literature checks in this review were made on **2026-12-25**. They confirm the named attributions and corrections; they do not establish priority or reproduce the manuscript’s broader searches. No MathOverflow page or Stack Exchange API was used. No novelty claim is justified or needed.

**Execution record and remaining limitation**

The completed independent checks are retained as `independent_light.py`, `check_certificates.py`, their output logs, and `independent_matrix_certificates.json`. Both scripts completed successfully. Their recorded peak resident sizes were approximately 30.5 MB and 14.1 MB.

The submitted-suite rerun stopped at `os.nice(15)` with `PermissionError: Operation not permitted`, before any submitted test began. I did not bypass that restriction. Consequently, this report does **not** certify a fresh execution of the 56 large constructions, the 33 smaller constructions, or the complete reproduction script, and does not independently confirm the README’s runtime or peak-memory estimate. This execution limitation leaves the mathematical verdict unchanged.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The line numbers and the SHA-256 of the manifest in this report refer to the text before the last changes. After the report the statements about the reviews in `paper.md`, `README.md` and the tables of this repository were updated, with the limitation that the submitted programs were not run again by the reviewer; the programs and the mathematical text were not changed. The programs written for the review are not included. In this copy the request number in the title and the names of two internal folders were removed; nothing else was changed. SHA-256 of the original report: `9e38f37177f03bb94640deb922308194d35be539a936c2b1d4dd3720f3941813`.
