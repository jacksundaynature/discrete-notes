# Comparison review of AMR-2026-075

**Overall verdict: Theorem 1 and Corollary 2 are PROVED.** The English proof has no substantive gap. Two small textual corrections are needed.

All line references below refer to the supplied frozen files. The `SHA256SUMS` digest matches the request, and all 11 listed files match their hashes.

1. **Section 1 — CORRECT.**

   The eight definitions (`paper.md:13–24`) agree with AMR-2026-064, AMR-2026-058 and version 2 of AMR-2026-072, including the endpoint exclusions for ERR:LD.

   Theorem 1 and Corollary 2 (`26–30`) have the stated scope. Repeated application reduces the component count while preserving the vertex set, regularity, detector set and code kind. Applying this to a minimum code proves the equality of minima whenever codes exist; the existence statement handles the remaining cases.

   The comparisons with the three earlier reports (`34–36`) correctly distinguish previously established connected ranges from the present all-order conclusion.

   **Numerical:** the \(d=2\) statements (`38`) were reproduced, including both ID counterexamples and the bounded observations for the other seven kinds.

2. **Lemmas 1–4 — statements CORRECT; NEEDS FIX in Lemma 2’s proof.**

   Lemma 1 correctly handles all pair classes, including the LD endpoint exclusions. Lemma 2’s weaker ID hypothesis \(a_u,a_v\ge2\) is sufficient: all four changed closed traces meet both original components, and the only possible equalities between them would require \(a_u=1\) or \(a_v=1\).

   At `paper.md:71`, replace:

   > For DET we need that one of the two numbers is at least 3.

   with:

   > For DET we need at least one of \(a_u-1\) and \(a_y-1\) to be at least 2; this follows from \(a_u\ge3\). For the pair \(v,x\), the corresponding condition follows from \(a_x\ge3\).

   The existing sentence confuses the detector degree with the directed-difference size. The lemma’s hypotheses already supply the correct bound.

   Lemmas 3 and 4 (`81–87`) are correct separately, including the absence of cross edges. The leaf-piece argument uses only domination and regularity, so Lemma 3 applies to all eight kinds.

3. **Sections 4–6 — CORRECT.**

   The cases are exhaustive. Every exchange has a justified nonbridge edge: the cycle edge supplied by Lemma 3, the retained nonbridge cross edge, the triangle edge \(ut\), or the NN-cycle edge in Section 6 B3–B4.

   In Section 6 A (`101–109`), choosing \(u\in P\) with \(a_u=d\) ensures that every neighbour of \(u\) lies in \(P\). A collision forces its other vertex to be the unique possible vertex of \(P\) with detector degree \(d-1\). Replacing \(uv\) by \(ut\) therefore cannot create a second collision.

4. **Section 7 — proof CORRECT; NEEDS FIX for conditional notation.**

   The arguments establishing \(Q\), the cycle \(C\), and the reduction through A1–A3 (`124–143`) are correct. In particular, at most one vertex of the relevant \(H\)-component can be a leaf, and none is isolated, so that component contains a cycle.

   A3 checks every required class: two detectors, detector–pair, detector–large, and two vertices outside \(S\). The original directed-difference witness survives between the two changed large traces. Connectedness follows because the added edges connect two groups of removed-edge endpoints, and the surviving path \(C-uv\) connects those groups.

   At `141`, \(x_2\) is undefined when step 2 is omitted. Insert immediately before the numbered exchanges:

   > If step 2 is omitted, omit the condition \(x_3\ne x_2\) in step 3. In the verification below, statements involving an absent repair are omitted.

   This also makes the subsequent conditional uses of \(w,w',x_2,x_3\) explicit.

5. **Programs, corrections and Section 8 — CORRECT.**

   `join.py:32` contains the sufficient local restriction
   `sum(a(t)<d for t in bits(N[p[0]]))<=1`.
   It need not construct \(P\) explicitly: Lemma 3 supplies an eligible candidate, and this restriction supplies the uniqueness needed by the collision repair.

   `regression.py` correctly reproduces the 98-vertex example, demonstrates the invalid exchange, and tests the corrected implementation for seeds \(0,\ldots,199\).

   **Numerical:** a fresh execution of `run_checks.sh` returned **exit status 0** and `ALL CHECKS PASSED`. Its output, excluding the environment’s `nice` warning, exactly matches the saved output:

   | Check | Result |
   |---|---:|
   | Small component pairs | 90,749; zero failures |
   | Targeted/random pairs | 75,951; zero failures |
   | Required case labels missing | 0 |
   | Regression seeds | 200; zero failures |
   | Cubic examples admitting no single exchange | 25 |

   A separate direct-set check also passed 72 DD exchanges between two cubes with all four switched detector degrees equal to 2, exercising Lemma 2’s weakened ID hypothesis.

   Section 8 accurately describes the programs and their bounded coverage. The Foucaud–Perarnau attribution and the citation of AMR-2026-058, Lemma 5, are corrected.

6. **Section 9, provenance and repository texts — CORRECT.**

   Sections 9 and 11 correctly describe the earlier conditional exchange, distinguish connected detector sets from connected host graphs, and attribute the corrections recorded in ANS-678. No new literature search was performed for this review.

   `README.md` and `rows.md` accurately describe the supplied snapshot. Their statements that the English text is unreviewed should be updated when this review is incorporated.

   The editorial note in the copied ANS-678 is accurate. The diff contains exactly the declared title change, removal of one internal folder name and four directory prefixes, plus the appended editorial note. Its recorded original-report hash matches.

The environment rejected lowering process priority with `nice`; the same invocation nevertheless executed the test script. No alternative priority mechanism was attempted.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* Both corrections were made with the proposed text before version 1 was published. The statements about the reviews in `paper.md`, `README.md` and the tables of this repository were updated. The line numbers refer to the text before these changes. Nothing else was changed in this copy. SHA-256 of the original report: `2c7d503edb2408ce8df44d3a18653b20fa83f39d651e75787253856a79509793`.
