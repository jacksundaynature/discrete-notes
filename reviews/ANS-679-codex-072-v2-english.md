# Comparison review of AMR-2026-072, English version 2

**Verdict:** The mathematical statements and new proofs are **CORRECT**. Three small fixes are needed: a minimality cross-reference, an attribution sentence, and the coverage of one computational control. Line references below refer to the frozen version 2.

1. **Section 1 and abstract — CORRECT.**

   The abstract and Theorems 2–4 accurately state the proved results. The parity convention for \(n_0(d)\) at `paper.md:44` repairs the ambiguity identified in ANS-674. The connectedness statement includes the exceptional RED:LD minimum \(d+2\), as its proof permits. No replacement is needed.

2. **Sections 5–7 — CORRECT.**

   I found no error introduced by translation or rearrangement.

   - In Section 6.2, the cubic discussion correctly retains only \(\delta=0,4\): admissible \(n\) is even, \(s_0=n/2\), and \(s=F(3,n)\) is even.
   - The table at `paper.md:237–245`, its completeness argument, the remaining matchings, and condition \((*)\) are correct. In particular, replacing the note’s range \(2h\le\delta\le d\) by \(\delta=2h\) loses no admissible case.
   - Inequality (2), `paper.md:283`, is correct. If \(b\) traces have more than two elements, then \(b\le Y\), while \(N-b\le\binom{s}{2}-e_1\); hence the displayed inequality follows.
   - The hand proof for \(d=7,n=26\) faithfully incorporates ANS-674, Section 3.5. The connected-realization argument at `paper.md:271` also incorporates Section 5.4 correctly.
   - The shortened upper-bound proof retains the necessary hypotheses: \(s=O(d)\) gives \(P>0\); the prescribed degrees satisfy the two cited lemmas; and \(\Gamma\) has the required typicality and divisibility. The triangle-decomposition application agrees with [GKLO, Theorem 1.1](https://arxiv.org/pdf/1611.06827), including \(P=1\). The residual outside graph has sufficiently many vertices.

   No replacement is needed.

3. **Unchanged material and other revisions — NEEDS FIX.**

   Sections 2–4 are **byte-identical** to version 1. The section renumbering, updated limitations, and description of changes are consistent.

   However, `paper.md:343` says:

   > This is not a test of minimality, which follows from Section 2.

   Section 2 alone does not establish minimality at the even-\(d\) order \(n=d(d+2)/2\), where the minimum exceeds \(F(d,n)\).

   **Replace that sentence with:**

   > These deletion checks are controls, not proofs of minimality. Minimality follows from Section 2, together with Section 6.3 for RED:LD when \(d\) is even and \(n=d(d+2)/2\).

   The preceding claim about checking every RED example also needs the program correction in item 5.

4. **Provenance and attribution — NEEDS FIX.**

   The detailed credits, status, README, and repository rows describe the earlier reviews and contributions accurately. But the first provenance bullet, `paper.md:381`, credits Claude with all proofs except Lemma 3, contradicting the subsequent credit for the \(d=7,n=26\) proof and connected realizations.

   **Replace that bullet with:**

   > - The choice of the problem, the programs and this text, and the proofs apart from the contributions credited below: Claude.

   The credits to AMR-2026-058 and GKLO are appropriate.

   The double-domination paragraph at `paper.md:367` fairly summarizes ANS-674, Section 6.2. Its construction has double-domination number \(d+1\), whereas the extremal RED:LD minimum is \(d+2\). Thus double domination alone cannot supply that exceptional conclusion.

   The editorial note in the copied ANS-674 is correct. The theorem correspondence and incorporated arguments match, and the stated SHA-256 matches the original report. Apart from the title replacement and appended editorial material, the report text is unchanged.

5. **Programs and `run_checks.sh` — NEEDS FIX; original checks PASS.**

   **Numerical:** I ran the complete frozen `run_checks.sh` in a working-folder copy. It exited **0**, printed **`ALL CHECKS PASSED`**, and produced no `FAIL` check lines. The reported counts were reproduced: 42 minima, 183 saved sets, 168 and 2,058 construction cases, 1,443 connected RED examples, all five exclusions, 7,258 configurations for \((7,26)\), both positive controls, and 69 connectedness tests using 139 exchanges. I did not repeat the annealing searches.

   **Coverage defect:** `programs/red.py:63` is outside the loop over \(n\). Consequently, its deletion control checks only the last example for each of the 12 degrees, rather than all 1,443 examples. The zero printed by the original script does not establish the claimed coverage.

   **Exact correction:** indent line 63 by four additional spaces, placing it immediately after line 62 inside the \(n\)-loop:

   ```python
            con+=pieces(n,E)==1
            less+=valid('RED',d,n,s-1,E)
   ```

   After this correction, rerun `run_checks.sh` before retaining the “every set” claim at `paper.md:343`.

The patched rerun was blocked by write permissions when adding a corrected variant to the copied `programs` directory; I stopped that line without bypassing the restriction. The original run also reported that setting the requested `nice` priority was denied, but continued and completed successfully. These limitations do not affect the mathematical verdict.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The three corrections were made before version 2 was published. After the correction of `programs/red.py` the complete `run_checks.sh` was run again; all 1443 examples are now tested with one detector less, and the output is the same. The line numbers refer to the text before the corrections. The title was added; nothing else was changed. SHA-256 of the original report: `094d9333e5bbcfa507992e3bf0a6a198259cdb3cadabe97e87c5df7e6fd5055d`.
