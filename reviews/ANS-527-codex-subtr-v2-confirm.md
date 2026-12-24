# Confirmation review

**Verdict: CORRECT on all three items.**

Line references use `028` and `035` for the folders of version 2 of AMR-2026-028 and AMR-2026-035.

1. **Changed literature statements — CORRECT.**

   - **Brink:** `028/paper.md:50,314–316` and `028/README.md:5` accurately describe the theorem. Substituting \(a=3\) gives \(c>22\) and exactly all eleven rows of Theorem 1 for \(c\ge23\). The eleven bases in Corollary 5 follow from \(4a-1\le52\), hence \(3\le a\le13\). The description in `035/paper.md:360` is also correct. [Brink’s theorem](https://zenodo.org/records/24485895).
   - **Lyons:** `028/paper.md:317` correctly states least preperiod \(c+4\) for both \(c=11q+1\) and \(c=11q+7\), \(q\ge1\), including \(c=12,18\). The cited commit contains the corresponding Lean theorem statements. [Pinned source](https://github.com/Cameron-Lyons/formal-math-lab/blob/8699f07af4bfff18b07f6d4c4f38e73df1ee3e4f/combinatorics/manabe-subtraction/README.md).
   - **Zeng:** `028/paper.md:61,318` correctly attributes the **words only**, with the correct parameter bounds. Lemma 3 corresponds to the first row; Lemma 2 to the second. Their block expressions equal the paper’s words. No explicit least-period theorem is attributed to Zeng. [Zeng, Lemmas 2–3](https://zenodo.org/records/22661435).
   - **Eriksson:** `035/paper.md:360` has the correct conditions: even \(k\ge6\), \(M\ge2\). Writing \(M=q(k+1)+r\), Phase I has slope \(r-1\), with \(2\le r\le k/2\); its maximum is therefore \(k/2-1\). The other phases have zero preperiod. The qualification “For large \(c\)” correctly limits the connection to Theorem 1. [Eriksson, Theorem 3.1](https://zenodo.org/records/24641740).

2. **Removal of the Jo non-overlap claim — CORRECT.**

   No unqualified Jo/028 non-overlap assertion remains in either paper or README. `028/paper.md:308` only distinguishes varying parameters from fixed bases. The included ANS-524 quotes the erroneous claim **to reject it**, supplies the overlap counterexample, and explains its draft-only origin (`reviews/ANS-524…md:288–308,331`).

3. **Version, status, README and unchanged mathematical content — CORRECT.**

   The added disclosures correctly distinguish ANS-524’s draft review from the subsequent wording (`028/paper.md:3,5,371`; `035/paper.md:3,5`; both READMEs; catalogue rows 22 and 29).

   **Mechanical verification:** exhaustive file comparison found only `paper.md`, `README.md` and `SHA256SUMS` changed in each release. All other **87 files** are byte-identical to version 1. The paper diffs change literature annotations, references and publication metadata; theorem statements, proofs, programs and data are unchanged. All **103 manifest entries** verified. The accompanying review-copy edits are limited to editorial notes and the disclosed folder-reference replacements.

Live Zenodo access failed. Those three sources were checked using cached primary PDFs whose MD5 checksums match their cached Zenodo records. Lyons was checked through GitHub. This confirms statements and attribution; no cited proof was independently validated or Lean development compiled.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about version 2 of [AMR-2026-028](../papers/subtraction-games-three-moves/paper.md) and [AMR-2026-035](../papers/subtraction-games-a-ka-c/paper.md). The files of both reports are published as reviewed, so they do not mention this report. “Catalogue” is the table in the [README](../README.md) of this repository. The request number and names of internal folders were removed or replaced; nothing else was changed. SHA-256 of the original report: `cf1a0d66c916c5714665543ddd3cc81676350c997b484704c2c299d654667ce6`.
