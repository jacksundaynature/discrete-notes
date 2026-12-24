# Confirmation review: AMR-2026-062, version 1

**Verdict: CORRECT on all six requested items. No required correction found.**

Line references below refer to `paper.md`, unless another file is named. Mathematical arguments, numerical checks, and literature verification are distinguished explicitly.

1. **Repairs requested in ANS-622 — CORRECT.**

   **Literature:** Remark 2, line 155, now correctly describes the displayed bound in Currie et al., Theorem 2, as three-times iterated exponential. Their equation (2.4), for \(k\ge3\) and \(m\ge6\), is
   \[
   M_k(m)\le R^4_{2^{k-1}}(m)
   \le \operatorname{tw}_3\!\left(2^k(k-1)m+O(\log k)\right),
   \qquad
   \operatorname{tw}_3(x)=2^{2^{2^x}}.
   \]
   The manuscript’s stated ranges are correct. [Currie et al., Theorem 2](https://arxiv.org/html/2607.12778v2#S2)

   **Numerical records:** The saved `data/quartet3.txt` now identifies both search caps and records the terminal zero counts:

   | Run | Largest surviving size | Last two counts |
   |---|---:|---|
   | `quartet3 11` | 10 | `10:192 11:0` |
   | `quartet3 10 cat` | 9 | `9:259744 10:0` |

   Thus the provenance gap identified in ANS-622 is repaired. The reproduction commands in `README.md:28` match these records.

   I inspected the source changes and freshly compiled the updated enumerator. Both modes reproduced every saved count for sizes \(2\) through \(6\), including the new output format. I did **not** rerun the complete searches through \(11\) and \(10\) in this confirmation round; ANS-622 supplies the earlier independent verification of their conclusions.

2. **Theorem 9 without the simultaneous-zero condition — CORRECT; proved.**

   The strengthened statement at line 157 and its proof at line 159 are valid.

   For the upper bound, restrict the rooted tree to any chain of \(\lt_\varepsilon\). Its increasing and decreasing chains satisfy the prescribed bounds, so Theorem 3 bounds its size by \(D(a_\varepsilon,d_\varepsilon)\). The rank classes for all types then give the stated product bound.

   For attainment, use the successive rooted substitutions and lexicographic orders described in the manuscript. A set of at least two leaves whose pairs all have type \(\varepsilon^{(j)}\) has distinct \(j\)-th coordinates and a common preceding prefix. Its induced rooted tree corresponds to a restriction of the \(j\)-th factor, so the relevant monotone-chain bounds hold.

   If either parameter of that factor is zero,
   \[
   D(a_\varepsilon,0)=D(0,d_\varepsilon)=1.
   \]
   Choose a single-leaf factor. Both actual chain lengths are then zero and satisfy the prescribed **upper bounds**, even when the other parameter is positive. This factor contributes \(1\) to the product and introduces no pair of its type. The added parenthetical therefore handles every newly admitted case.

3. **Remark 2’s comparison with AMR-2026-052, Theorem 2 — CORRECT.**

   Line 155 agrees with the published local text of AMR-2026-052, Theorem 2, line 33:
   \[
   \log M_k(m)=
   \begin{cases}
   \Theta_k(m^{k/2}),& k\ \text{even},\\[2mm]
   \Theta_k\!\left(m^{(k-1)/2}\log m\right),
      & k\ge3\ \text{odd}.
   \end{cases}
   \]

   **Proved comparison:** Theorem 7 and Pell-number growth give
   \[
   \log P_k(m)=\Theta_k(m).
   \]
   For every fixed \(k\ge3\), the quoted order of \(\log M_k(m)\) is superlinear in \(m\). Consequently, the upper bound of Theorem 7 cannot hold generally for arbitrary trees. For \(k=2\), both logarithms have linear order; this comparison alone does not decide an exact upper bound.

   The lower bound transfers because every family used for \(P_k(m)\) is also an admissible family for \(M_k(m)\).

4. **Section 7’s value \(13\) for two arbitrary trees at \(m=5\) — CORRECT as literature attribution.**

   Line 176 accurately reports Kleinman’s thesis. Printed page 51 defines \(f(n)\) for unrestricted pairs of binary phylogenetic trees. Printed page 52 explicitly states \(f(5)=13\), attributing the case analysis to reference [42], Humphries’s thesis. Thus Kleinman’s \(f(5)\) is the manuscript’s unrestricted threshold \(M_2(5)\), rather than only the two-caterpillar threshold. [Kleinman, Chapter 4, printed pp. 51–52](https://escholarship.org/content/qt6cp9n3nj/qt6cp9n3nj.pdf#page=60)

   The wording “from the report ANS-622” correctly describes the manuscript’s reliance on the review report. This confirmation verifies the source statement; it does not supply a new proof of \(M_2(5)=13\).

5. **Literature discussion and absence of a novelty claim — CORRECT within the stated scope.**

   I checked the revised discussion at lines 183–189 and its supporting references.

   - Line 35 correctly attributes the one-caterpillar lower bound \(\frac13\log_2 n\) and the balanced-tree upper-bound comparison to Martin–Thatte. Their Proposition 13 explicitly follows Steel–Székely’s method. [Martin–Thatte, Proposition 13 and Section 1](https://arxiv.org/pdf/1201.5168)
   - The unrestricted two-tree logarithmic order attributed to Markin is supported by his paper. [Markin, abstract](https://arxiv.org/abs/1812.06951)
   - The ten-leaf, three-tree example cited at line 155 is expressly stated in Snir–Yuster’s Figure 4. It establishes a lower bound for the unrestricted quartet threshold, without claiming its exact value. [Snir–Yuster, Section 5](https://arxiv.org/html/2602.23096v1#S5)
   - Lines 178 and 183 correctly describe AMR-2026-052, Theorem 1 and its first open question. The present corollaries answer corresponding constant questions for the stated caterpillar restrictions.
   - Line 187 correctly distinguishes Humphries’s unrestricted and caterpillar thresholds. His Definitions 7.2.3 and 7.2.6 define those two problems. [Humphries, Chapter 7](https://ir.canterbury.ac.nz/bitstreams/2bed26e5-f6ae-41af-a58c-37ffb04da516/download#page=84)
   - The same paragraph correctly quotes Kleinman’s printed-page-54 bounds
     \[
     m^2-2m-2\le f_C(m)\le m^2-2m-1
     \]
     for **two caterpillars**, a different problem from \(P(m)\). [Kleinman, Theorem 4.1.8](https://escholarship.org/content/qt6cp9n3nj/qt6cp9n3nj.pdf#page=63)

   The status paragraph, line 189, and line 199 explicitly disclaim novelty or priority conclusions. The limited search findings are not presented as proof that earlier results do not exist.

   I did not repeat the historical DataCite/arXiv searches or certify their completeness. PDF screenshot retrieval failed; the present thesis checks use accessible extracted text.

6. **Sections 2–4 unchanged from Draft 3 — CORRECT; byte equality verified.**

   I compared the bytes beginning with `## 2.` and ending immediately before `## 5.` in `paper.md` of Draft 3 and in `paper.md`. They are identical.

   - Length: **11,603 bytes**
   - SHA-256:
     ```
     9f01f54797ba12dad4fe71898772c4bfc697097ade9bf7f47aba22d3dd77e1d8
     ```

   These are current lines 45–124. The earlier mathematical reviews of those sections therefore apply unchanged.

**Verification record.** All 16 entries in `SHA256SUMS` matched. The confirmation script and smoke-test records are `verify_confirmation.py`, `smoke.log`, and `smoke_cat.log` in the designated working folder. This was a nonblind confirmation review. No frozen file was modified, and no Lean process was run.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about version 1 of [AMR-2026-062](../papers/common-subtrees-caterpillars-and-a-tree/paper.md) as submitted, which the paper calls Draft 4; the line numbers and checksums refer to that text. After it only the statements about the reviews in the status, in Section 9 and in `README.md`, and the commands for `rooted2` in `README.md`, were changed before version 1 was published. Version 2 added a Lean proof of Theorem 1 and of the first statement of Corollary 2, with the passages on it, version 3 added Theorem 10, version 4 extended the Lean proof to the other theorems, version 5 added to it that a binary tree is determined by its quartets, and version 6 states the results there with the definition of agreement sets of the text; this report does not cover them. For Theorem 10 see [ANS-633](ANS-633-codex-062-thm10.md) and [ANS-635](ANS-635-codex-062-thm10-confirm.md). Draft 3 is the draft of [ANS-622](ANS-622-codex-onecat-v3.md). The script and the logs of the review are not included. The names of internal folders were removed or replaced by the number of the draft; nothing else was changed. SHA-256 of the original report: `9e364d9e22df413091e693fe85dd801dafcf819e33837e6895526646f719c6fd`.
