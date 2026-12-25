# Confirmation review of a working note for AMR-2026-072

**All five requested changes are ADEQUATE.** References below are to the frozen `NOTE.md`. The mathematical judgments rest on direct arguments; no numerical verification is claimed.

1. **Section 3.1: explicit ERR chord — ADEQUATE** (lines 50, 60, 99).

   The chord \(\{0,\lfloor s/2\rfloor\}\) divides \(C_s\) into arcs of lengths \(\lfloor s/2\rfloor\) and \(\lceil s/2\rceil\). Both are at least four in the stated range. Every cycle using the sole chord consists of that chord and one arc, so has length at least five. The original cycle is also sufficiently long. Thus no triangle or quadrilateral is introduced.

2. **Section 3.2: direct lower bound for \(N\) — ADEQUATE** (lines 67, 75).

   Writing \(\varepsilon\in\{0,1\}\) for the special-pair indicator,
   \[
   N=n-s-\varepsilon
   \ge n-\left(\frac{pn}{q}+2\right)-1
   \ge\frac n4-3
   \ge\frac32(d+2)^2-3
   \ge d+9.
   \]
   The final inequality holds for every \(d\ge3\). Consequently \(q+1\le d+3<N\) and \(g(u)\le d-1<N\), as required. There is no circular dependence on Lemma 1.

3. **Section 3.3: ERR verification — ADEQUATE** (lines 93–99).

   Minimum degree two in \(H\) and trace size at least three give three-fold domination. Distinct non-detector traces have symmetric difference at least four. For a mixed pair, the forbidden-pair condition gives \(|A\cap B_u|\le1\), hence
   \[
   |(A\triangle B_u)\setminus\{u\}|\ge3+2-2-1=2.
   \]
   For detector pairs, failure of separation would give equal closed neighborhoods when adjacent, producing a triangle, or equal open neighborhoods when nonadjacent, producing a quadrilateral. Both contradict the established cycle restriction.

4. **Section 3.4 and Lemma 2 — ADEQUATE** (lines 103–117).

   The included Erdős–Gallai proof is complete. In particular,
   \[
   (\alpha+\beta+1)^2-4\beta(\alpha+1)
   =(\alpha-\beta+1)^2\ge0
   \]
   justifies \(m\ge\alpha+1\). The two ranges of Erdős–Gallai indices are handled correctly, and the quadratic for \(k>\beta\) is nonnegative by the assumed bound.

   The residual-degree sum is even, all table entries are correct, and the ERR interval \([d-4,d-3]\) gives threshold
   \[
   \frac{(d-3)^2}{d-4}=d-2+\frac1{d-4}\le d-1.
   \]
   The positive-entry counts suffice; notably, DET with \(d=4\) has at least \(N-7\ge6\) positive entries against threshold four.

5. **Literature corrections and qualifications — ADEQUATE** (lines 5, 132, 135–157).

   The corrected attribution agrees with Jean–Seo’s explicit historical account: Slater’s FTLD corresponds to present DET:LD, while Jean–Seo introduced RED:LD and ERR:LD. Their Theorems 1.2–1.4 supply the characterizations. [Jean–Seo, §2 and Theorems 1.2–1.4](https://arxiv.org/pdf/2201.09399v2)

   The “full text not checked” statements appropriately preserve the access limitations reported in ANS-637. Saying that a general DET lower bound **may** occur in Slater (2002) correctly records an unresolved literature question. The revised text does not turn that uncertainty into a priority or novelty claim.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* This report is about the changes made after ANS-637 in a working note in Japanese; the note is not published, so the line numbers do not refer to a published file. The English text of AMR-2026-072 was written afterwards; ANS-671 is about it. In the title the number of the request was replaced; nothing else was changed. SHA-256 of the original report: `cd115f8aa34e266bdccadac56ffaea2eb81a95dfd5dfe76381f57d965e080d79`.
