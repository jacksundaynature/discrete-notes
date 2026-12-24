# REQ-452 — Confirmation of paper 024, version 2

**Verdict: CORRECT.** All five requested checks pass. No mathematical edits are needed. The remaining `REVIEW-TODO` statements can be replaced by the confirmation text below.

Line references refer to the frozen `paper.md`, unless another file is named.

| Requested check | Reference | Verdict |
|---|---|---|
| Simplified condition (7.6) and interval program | 430–458, 521–536; `large_n_conditions.py` | **CORRECT** |
| Corollary 6.6 | 289–291 | **CORRECT** |
| Padding each group to total mean \(N\) | 490–519 | **CORRECT** |
| Transcription of K2, K3 and Section 7 | 212–287, 299–536 | **CORRECT** |
| Scope: mean only; intermediate range open | 9, 33–35, 194, 301–303; README 17–19 | **CORRECT** |

## 1. PROVED — simplified condition (7.6)

The cancellation that removes the extra harmonic term is valid.

Lines 451–454 give
\[
\mathbb E\tau_h
\le DH_{D-g}
+\frac{1.83g}{\sqrt D}
+\frac{50}{49}K_2.
\]
Together with
\[
\mathbb Et_h\le2+H_D,\qquad
DH_D-DH_{D-g}\ge g,
\]
this yields
\[
\mathbb E\tau
\le DH_D+H_D+2
-g\left(1-\frac{1.83}{\sqrt D}\right)
+\frac{50}{49}K_2.
\]
Since \(N=D+1\),
\[
NH_N=DH_D+H_D+1.
\]
Thus the printed sufficient condition
\[
g\left(1-\frac{1.83}{\sqrt D}\right)
>1+\frac{50}{49}K_2
\]
is correct.

Replacing \(g\) by \(D/50\) is conservative: \(g\ge D/50\), and the multiplier is positive throughout the stated range. The resulting margin increases with \(N\), while \(K_2\) decreases.

The older certificate checks the stronger condition with \(3+\ln D\) on the right. Its margin is smaller by exactly \(2+\ln D\). There is no inconsistency between the two programs.

## 2. CERTIFIED NUMERICAL — program reruns and comparison

I reran, sequentially:
```text
python3 -B …/programs/large_n_conditions.py
python3 -B …/programs/large_n_certificate.py
```

Both exited successfully. Both outputs matched their frozen output files **byte for byte**.

The executable Python AST of `large_n_certificate.py` is unchanged from the REQ-446 certificate; only its opening documentation changed.

The decimal program establishes these conservative lower bounds at \(N_0=300000\):

| Condition | Certified margin greater than |
|---|---:|
| (7.5) | 0.218779 |
| (7.6), using \(g=D/50\) | 5976.892557 |
| (7.7) | 2.071238 |
| (7.8), \(m=2\) | 1.187764 |
| (7.8), \(3\le m\le100\) | 4.431004 |
| (7.8), \(m>100\) | 2.961691 |
| (7.9), all 2000 intervals | 0.161658 |
| \(m/2\ge H_N\) in Section 7.7 | 22486.388462 |
| (7.10) | 0.041947 |
| (7.11) | 0.323147 |

Every lower bound printed in the paper’s table, lines 525–534, is conservative.

I also compared the decimal program’s intervals for (7.10) and (7.11) against separately evaluated closed formulas using `mpmath.iv` at 70 decimal digits and the **same** rational lower bound \(\gamma>0.577\). The corresponding intervals overlap. The closed-form evaluation likewise agrees with the new (7.6) margin.

The slightly larger margins in the REQ-446 certificate come from its sharper lower bound \(\gamma>0.577215664\), except that its stronger version of (7.6) has the smaller margin explained above.

The interval implementation is sound for these calculations:

- arithmetic operations round outward;
- correctly rounded transcendental evaluations are expanded outward;
- the lower bound for \(\gamma\) is itself certified;
- uniformization uses nonnegative terms;
- the omitted Poisson tail is bounded by the stated geometric series;
- the selected interval endpoints conservatively bound every subrange.

All controls reproduced the failures reported at line 536. These are failures of the modified sufficient conditions, not counterexamples to the theorem.

## 3. PROVED — Corollary 6.6

**CORRECT at lines 289–291.**

The induction preserves the stated class of graphs. Cutting a bridge without a leaf produces two smaller augmented sides, whose pieces are original pieces or single edges. Single edges satisfy the diameter condition.

If every bridge has a leaf endpoint, Lemma 3.3(a) identifies the graph with one of its pieces. Its hypothesis therefore gives (I), either through Corollary 4.2 and Lemma 2.2, or through Corollary 6.5.

Otherwise both augmented sides satisfy (I) by induction, and Proposition 3.2 transfers (I) to the original graph. Averaging over admissible orders gives the claimed mean bound.

The leaf counts in the piece condition include bridge representatives, consistently with the definition at line 19. The corollary makes no unsupported claim about (II), stochastic domination, or uniqueness of equality.

## 4. PROVED — padding and Section 7.8

**CORRECT at lines 490–519.** The REQ-446 repair is fully incorporated.

Within each residue class, disjoint closed neighbourhoods give
\[
\sum d(x_i)\le N.
\]
Any deficit can be filled by finitely many independent exponential terms, each with mean at most \(cN\). This increases expectations of increasing test functions and makes the coefficient sum exactly \(N\).

For independent mean-one exponentials, the expected value of a convex function of their weighted sum is convex and symmetric in each pair of coefficients. Moving two coefficients apart while preserving their sum therefore cannot decrease that expectation. With total \(N\) and cap \(cN\), \(c=3/5\), the final nonzero coefficients are
\[
cN,\qquad(1-c)N.
\]
Applying this successively to the three independent groups proves the six-variable comparison and the stop-loss bound at lines 494–498.

The printed formulas for \(\psi\) and \(\Pr(S>x)\) match the certified formulas. The residual-life argument correctly extends the strict inequality from \(N_0\) to every \(N\ge N_0\).

## 5. Transcription and scope

**CORRECT.** I compared Theorem 6.4 and Corollary 6.5 with the reviewed K2/K3 note, and Section 7 with the reviewed L′/L″ notes and REQ-446 repair.

In particular:

- Both cancellation cases in Theorem 6.4 are preserved correctly.
- Corollary 6.5 retains the correct exceptional ranges and counts \(16+81+6+40=143\).
- Section 7 retains the required shortest-path convention, stopping-time comparisons, maximum-degree hypothesis, constants, case boundaries and strict inequalities.
- \(n>300000\) correctly corresponds to \(N=n-1\ge300000\).

The large-graph result is explicitly restricted to the **mean**. It is not presented as proving (I), (II), or continuous-time stochastic domination. The unrestricted range \(9\le n\le300000\) remains explicitly open. Exact and floating-point small-graph evidence are distinguished.

The observation about a threshold near \(263000\) is a numerical observation about this method, not a certified optimal threshold. I did not repeat that search.

## 6. Exact status updates

No mathematical replacement text is required. To close the review markers:

1. At line 5, change “five reports” to “six reports”, and replace the `REVIEW-TODO` sentence with:

   > The sixth report (ANS-452) confirmed the version 2 text, including Corollary 6.6, the simplified condition (7.6), and the interval programs.

2. Replace line 600 with:

   > - Codex, report ANS-452: confirmation of the version 2 text, including Corollary 6.6, the padding step in Section 7.8, the simplified condition (7.6), and successful reruns of both interval programs. No mathematical edits were needed.

3. In README line 38, replace `REVIEW-TODO` with:

   > ANS-452: correct

4. In README line 39, replace `REVIEW-TODO: the text of version 2` with:

   > ANS-452: version 2 text confirmed

This was a light, single-threaded confirmation. No Lean compilation, full graph census, or new literature search was performed. The finite exact verification underlying Corollary 6.5 is inherited from ANS-430 and was not rerun here. Rerun outputs were retained only in the assigned working folder; no frozen source was edited.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about version 2 of [AMR-2026-024](../papers/colonization-times/paper.md) before its last changes. The four replacements of Section 6 of the report are made. After the report, the words that Theorem 7.1 concerns the mean only were added in two places of the README, and the date line of the paper was changed. The report above is unchanged. SHA-256 of the original report: `0d658a289bc4b70a2c05eabd01f5fd6b485ca428a78f074d9341b06c89c34005`.
