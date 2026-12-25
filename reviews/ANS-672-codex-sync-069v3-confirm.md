# Confirmation review of the end of Section 6 of AMR-2026-069 version 3

1. **PROVED — stage bound (`paper.md:468–474`).**

   Under identical calls, inclusion of informed sets is preserved, so forgetting information outside the prescribed starting set can only delay completion. In a restarted stage, vertices beyond the next entrance cannot help infect it: they can learn the rumour only through it. After it is informed, their calls cannot affect completion of the current clique.

   Fresh calls after each stage boundary therefore give conditional expected stage lengths at most \(\sigma\), or \(\sigma'\) for the terminal stage. Independence between stage lengths is unnecessary. The first entrance is informed after exactly one round, giving
   \[
   \mathbb E T_s\le1+(r-1)\sigma+\sigma'.
   \]
   Exact arithmetic verifies \(\sigma<32/3\) and \(1+\sigma'<34/3\). Consequently,
   \[
   \mathbb E T_s<\frac43(8r+2)-2
   \]
   for every \(r\ge1\), with the stipulated degree-one start.

2. **ADEQUATE — exact program and values (`degree8_mean.py:10–31`).**

   **Source audit:** `none` correctly multiplies the probabilities that specified vertices receive neither a push nor a successful pull. Inclusion–exclusion in line 25 gives the exact transition probabilities; line 29 correctly removes the self-loop. The next entrance has degree \(m\), or degree one in the terminal stage. Arithmetic and comparisons are rational; floating point appears only in output formatting.

   **Independent exact computation:** my `independent_check.py` composes callers’ push effects and independent pulls directly. It agrees exactly with `stage` for both endpoint degrees and every \(3\le m\le8\), giving
   \[
   \sigma\approx6.576207305469389,\qquad
   \sigma'\approx3.551473173256404.
   \]
   Thus the displayed four-decimal values are correct as rounded values. The probability in line 474 is conditional on the next nonempty infection event:
   \[
   \frac{51/7529536}{16078/16807}=\frac{51}{7202944}.
   \]

3. **PROVED — degree-seven conclusion (`paper.md:476`).**

   Independent calculation gives the additional bridge contribution \(10/13\) and clique contribution \(-49680/60379\). Their sum is
   \[
   \frac{10}{13}-\frac{49680}{60379}
   =-\frac{42050}{784927}.
   \]
   The paragraph correctly concludes only that this example does not exclude the method for maximum degree seven.

4. **ADEQUATE — presentation and review scope.**

   `paper.md:3,5,438–439,460,488,492` and `README.md:19–20,51–52` accurately describe the additions and ANS-667’s scope. The mean bound and degree-seven sentence are explicitly identified as subsequently written and unreviewed.

   **Numerical verification:** I reproduced all three saved `degree8_mean.py` outputs: the table for \(3\le m\le16\), all nine whole-chain comparisons, and the control’s nine failures. I also reproduced the stated whole-chain increments with `degree8_chain.py`.

No required changes.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a draft of [AMR-2026-069](../papers/push-pull-synchronous-average/paper.md) version 3; the line numbers are those of the draft. After it the descriptions of the reviews were changed, the sentence on maximum degree seven in the first open question of Section 6 was removed, and the last digit of $`\sigma'=3.5514\ldots`$ was corrected (it had been rounded). The program `independent_check.py` of the reviewer is not included. In this copy a title was added and the file name was changed. SHA-256 of the original report: `ff90a913de4a919fa20a28da0414e23a20a9610d55dba014e16369b2d670168a`.
