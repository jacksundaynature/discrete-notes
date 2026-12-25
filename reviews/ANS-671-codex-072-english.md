# Comparison review of AMR-2026-072, English version 1

Reviewed on **2026-12-25 JST**. Line references are to the frozen `paper.md` unless another file is named.

**Mathematical verdict: CORRECT.** The English manuscript preserves the reviewed theorem and construction. I found no mathematical error introduced by the rearrangement. Several scope, notation, citation and packaging statements **NEED FIX**, as specified below.

Proof judgments and numerical checks are distinguished throughout. The unresolved literature questions remain unresolved; no novelty conclusion follows from this review.

**1. Agreement with the Japanese note — CORRECT, with one scope statement that NEEDS FIX.**

| Place | Verdict | Finding |
|---|---|---|
| Section 1, lines 13–19 | **CORRECT** | All three definitions agree with the note, including the asymmetric mixed DET condition and the detector-dependent ERR separation threshold. |
| Lines 21–26 | **CORRECT** | The unreduced numerator/denominator convention, both exceptional cases, and the definition of \(F(d,n)\) are preserved. |
| Theorem 1, lines 28–32 | **CORRECT** | Both parts retain their hypotheses. Part (a) concerns maximum degree at most \(d\); part (b) requires \(n\ge6(d+2)^2\) and \(nd\) even. |
| Cubic table, lines 36–40 | **CORRECT** | For even \(n\), the three formulas agree with the note. The threshold is correctly specialized to \(150\). |
| Section 2, lines 46–68 | **CORRECT** | The counting bounds, leaf-neighbor argument, disjoint two-element traces, and odd-\(s\) obstruction are preserved. Renaming the note’s counting variable to \(P\) removes its collision with the numerator \(p\). |

**NEEDS FIX — line 34.** The sentence

> “So for \(n\ge6(d+2)^2\) the minimum over all \(d\)-regular graphs with \(n\) vertices is \(F(d,n)\).”

omits the admissibility condition. When \(nd\) is odd, that graph class is empty. This omission was already present in the note; it is not a change to Theorem 1 itself.

**Proposed wording:**

> Thus, whenever \(n\ge6(d+2)^2\) and \(nd\) is even, the minimum over all \(d\)-regular graphs with \(n\) vertices is \(F(d,n)\).

**2. Rearranged Sections 3 and 4 — CORRECT, with a table-notation fix.**

| Place | Verdict | Finding |
|---|---|---|
| Section 3.1, lines 76–89 | **CORRECT** | Every entry of the \(H\) table agrees with the note. The cubic DET parity restrictions, the ERR chord, and the restriction of the special pair to DET with \(d\ge4\) and odd \(s\) are retained. |
| Section 3.2, lines 93–106 | **CORRECT** | The incidence sums are correct, including the subtraction of two incidences and one outside vertex for the special pair. The direct bound \(N\ge n/4-3\ge d+9\) is valid and supplies the required size conditions. |
| Lemma 2, lines 110–127 | **CORRECT** | The cyclic initialization, both excluded-incidence counts, strict inequality (1), and decrease of \(\Phi\) remain valid. |
| Inequality table, lines 131–139 | **CORRECT as bounds** | All constants suffice for (1), and the lower bounds on \(s\) provide the required strict margins. |
| Section 3.3, lines 145–155 | **CORRECT** | Domination and all three pair categories are covered. The special pair meets ordinary traces in at most one detector because it is forbidden. The ERR detector argument retains minimum degree two and exclusion of triangles and quadrilaterals. |
| Section 4, lines 159–176 | **CORRECT** | Residual degrees are nonnegative and have even sum. Lemma 3’s proof is complete; every threshold in its application table is correct. The exceptional DET \(d=4\) count \(N-7\ge6\) remains sufficient. |

**NEEDS FIX — interpretation of the table at lines 131–137.** Line 110 defines \(k\) as the actual maximum trace size minus one, but the table sometimes gives a convenient upper bound instead. For example, RED with \(d=3,n=152\) has only two-element traces, so its actual \(k\) is \(1\), although the table displays \(2\). The argument remains correct because it uses an upper bound.

**Proposed insertion before the table:**

> The entries in the \(k,g,f,L\) columns are upper bounds, and those in the \(\sum_u g(u)\) column are lower bounds.

No construction hypothesis or numerical constant needs changing.

**3. Section 6, earlier work — NEEDS FIX in citation precision; the principal qualifications are CORRECT.**

I searched by exact titles, DOIs and relevant numerical statements on 2026-12-25 JST. I read relevant arXiv text and accessible or indexed abstracts and full-text passages. This was a source-verification search, not a comprehensive priority search.

| Reference and manuscript place | Verdict | Evidence and limitation |
|---|---|---|
| **[AG]**, lines 206 and 210 | **CORRECT** | Section 2 explicitly attributes the ordinary LD bound \(2/(d+3)\) to Slater and discusses its failure on the infinite cubic tree under ball-based density. The manuscript correctly presents this as information obtained through [AG]. [Accessible text](https://arxiv.org/pdf/2610.32192) |
| **[JS1]**, line 195 | **CORRECT**, with citation fix below | Theorem 16 states \(2/(k+2)\) for infinite complete \(k\)-ary trees; its proof identifies the root as the unique degree-\(k\) vertex. Theorems 18 and 20 give the stated hexagonal and square-grid results. [Accessible text](https://arxiv.org/pdf/2209.04500) |
| **[JS2]**, line 195 | **CORRECT** | Theorem 4.1 supplies the cubic \(3/4\) bound, Theorem 4.5 gives attainment on the hexagonal grid, and the grid discussion states the elementary bounds \(3/5,3/7,1/3\). The cubic theorem assumes twin-freeness; this does not invalidate the manuscript’s statement about existing ERR sets. [Accessible text](https://arxiv.org/pdf/2212.08193) |
| **[JS3]**, lines 193 and 199 | **CORRECT** | Section 2 supports the historical attribution. Theorems 1.2–1.4 support the definitions, and Section 2 records the square-grid DET interval \([12/23,7/12]\). [Accessible text](https://arxiv.org/pdf/2201.09399v2) |
| **[JS4]**, line 197 | **CORRECT at abstract level** | The reproduced abstract supports the cubic DET bound and an infinite family attaining it, consistently with ANS-637. The full paper was not read. [Abstract reproduction](https://eurekamag.com/research/096/343/096343321.php) |
| **[JS5]**, line 197 | **NEEDS FIX: numerical attribution unverified** | The accessible abstract confirms extremal RED/ERR results for cubic graphs, but does not state \(1/2\). I could not independently confirm that numerical attribution from the accessible source. [Publisher abstract](https://www.sciencedirect.com/science/article/pii/S0304397522001591) |
| **[Sl]**, lines 193, 199 and 206 | **CORRECT with the stated limitations** | Its abstract introduces single-fault tolerance and gives approximate square-grid bounds. The precise \(12/23\) attribution is supported indirectly by [JS3]. Whether the full paper contains a general DET bound remains unknown. [Publisher abstract](https://www.sciencedirect.com/science/article/pii/S0012365X01002448) |
| **[SS]**, line 195 | **CORRECT** | The indexed full-text passage on page 807, Observation 9, states the finite \(r\)-regular RED:OLD bound \(2n/r\). Page 803 also gives the quoted \(C_8\) RED:LD and DET:LD values. [Indexed full text](https://bibliotekanauki.pl/articles/31234046.pdf#page=11) |
| **[Ts]**, line 199 | **CORRECT as an abstract-level report** | The indexed author-page abstract states \(168/295\), the comparison with \(12/23\), and the upper bound \(7/12\). I did not verify its proof or retrieve the Zenodo record. [Author-page abstract](https://universion-closure-logic.com/research/papers/square-grid-det-ld/) |

Two concrete fixes are needed:

- **Line 195:** replace `[JS1, Theorems 16 and 18]` with **`[JS1, Theorems 16, 18 and 20]`**, so the square-grid statement has its correct locator.

- **Line 197:** replace the unsupported numerical attribution to [JS5] with wording limited to what is traceable:

  > For DET:LD, the abstract of [JS4] reports the cubic lower bound \(3/5\) and an infinite family attaining it. For RED:LD, the abstract of [JS5] confirms that the paper determines extremal bounds in cubic graphs, but we have not verified its precise numerical bounds from the full text. Neither full text was seen by us or by the reviewer.

  Alternatively, retain the \(1/2\) attribution if the specific readable source behind the earlier web search is supplied.

The following qualifications are **CORRECT and should remain**:

- Lines 201–206 distinguish failure to locate a result from evidence of novelty.
- The possibility that Slater (2002) contains a general DET bound is explicitly identified as unresolved.
- Lines 206–207 leave open additional coverage in the unavailable cubic papers.
- Line 210 separates the infinite-density issue from the finite theorem.
- The status paragraph explicitly disclaims novelty.

I could not read the complete texts of **[Sl], [JS4] or [JS5]**, the journal version of **[JS2]**, or the full preprint **[Ts]**. For **[SS]**, I obtained the relevant indexed passages rather than a complete PDF download. I did not examine **[ZZ]**. I also did not independently audit every search venue listed in line 208.

**4. Section 5, README and Section 8 — numbers and provenance CORRECT; scope and packaging NEED FIX.**

**NUMERICAL.** I copied the frozen bundle into the assigned working folder and reran `run_checks.sh`. It exited with status **0** and printed **`ALL CHECKS PASSED`**. Apart from one environment diagnostic, its output exactly matches `output/run_checks.out`.

The diagnostic was `nice: setpriority: Operation not permitted`. The same invocation nevertheless continued and completed the checks; no workaround was attempted.

| Check | Reproduced result |
|---|---|
| Small regular-graph enumeration | 14 parameter pairs; 42 type-specific entries; zero below \(F\), ten equal to \(F\) |
| Known values | Petersen: \(6,6,9\); \(C_8\): \(6,7,8\) |
| Saved examples | 183 valid examples; zero remaining valid after deletion of the last detector |
| First construction range | 168 cases, including 12 exceptional cases; zero failures |
| Wider construction range | 2058 cases, including 147 exceptional cases; zero failures |

The cubic equalities and the ERR minimum \(7\) at \(n=8\), listed in line 182, agree with the output.

I additionally wrote a checker directly from the English definitions, importing none of the supplied checking code. It verified all **183 saved examples**: 62 RED, 61 DET and 60 ERR. A separate arithmetic sweep checked **23,373 admissible cases**, with \(3\le d\le100\) and
\[
6(d+2)^2\le n<6(d+2)^2+2q,
\]
covering the incidence sums, parity conditions, exchange inequality and graphicality thresholds. These are finite checks, not substitutes for the proof.

All **14 checksum-manifest entries** match. Comparison with the reviewed note’s programs found only the directory/import and invocation adjustments associated with moving `src` to `programs`.

The following fixes are needed:

- **Section 5, line 184 — admissibility.** The program skips odd \(nd\), but the prose does not say so.

  **Proposed wording:**

  > Here each case is a triple consisting of a kind, \(d\), and \(n\), and only orders with \(nd\) even are tested. All 168 cases with \(3\le d\le7\) and \(6(d+2)^2\le n\le6(d+2)^2+2d+5\) succeed, as do all 2058 cases with \(3\le d\le6\) and \(2(d+2)^2\le n<7(d+2)^2\).

- **README, line 47 — enumeration scope.** “The minima from all regular graphs with at most 10 vertices” can suggest that every parameter pair up to that order was tested.

  **Proposed wording:**

  > `programs/brute.cpp`: computes the three minima for the 14 parameter pairs selected in `run_checks.sh`, all with at most 10 vertices.

- **Paper line 5 and README line 18 — report links.** Both `../../reviews/...` links fail to resolve in the frozen bundle. Include the reports in a `reviews/` subdirectory of the deliverable and use corresponding `reviews/ANS-637-...` and `reviews/ANS-652-...` links, or replace them with stable public links.

The unsuccessful annealing searches described in line 185 were **not rerun**. The missing saved examples are confined to the stated small-order ranges, but saved successes alone do not reproduce the history of failed searches or the exceptional-\(s_0\) attempts. Those remain heuristic search observations.

**Provenance — CORRECT.** Paper lines 5, 189 and 222–223, and README lines 13–18, accurately summarize the two reports:

- ANS-637 judged the lower bounds, exceptions and construction proved, requested the attribution correction, and supplied the stated chord, \(N\)-estimate, graphicality proof and positive-degree count.
- ANS-652 found the five requested revisions adequate and explicitly claimed no numerical verification.
- The original English-version status correctly distinguishes review of the Japanese note from review of the English text.

This review supplies the English comparison check; any later status update should identify it separately from ANS-637 and ANS-652.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* After this report the corrections it asks for were made in `paper.md` and `README.md` before version 1 was published. The numerical attribution to [JS5] was removed. The links to the reports, which did not work in the folder of the review, were kept, since they work in this repository. The statements about the reviews and one sentence in Section 7 were also changed. The line numbers refer to the text before these changes. The programs written for the review are not included. Nothing else was changed in this copy. SHA-256 of the original report: `c7645504e03062a9e968e6ba00754d4ea6f86041f85c4cfa0af7db1e42a78942`.
