# REQ-471: overlap with Zhu

**Verdict: Zhu already contains the complete \(H(k)\) classification and exactly the mathematical assertion of the main Lean theorem. The supplied comparison understates the overlap concerning the symmetric-plus-one-point criterion.**

Source reviewed: the supplied 30-page English PDF, `MSTD-English-Revised.pdf`. Page numbers below are its printed page numbers.

| Our result | Assessment against Zhu |
|---|---|
| \(n_0=11\), and \(H(k)=\infty\iff k\ge11\) (NOTE, line 15) | **CORRECT: contained.** Main Theorem 1, p. 1, gives the entire classification; §6, p. 18, proves infinitude for every size at least 11. |
| \(H(9)=9\) (ADDENDUM, lines 11–14) | **CORRECT: contained.** Main Theorem 1 and §§4.5–5, pp. 15–16. Our independent argument remains an alternative verification. |
| \(H(10)=44\), including maximum normalized diameter 34 (NOTE2, line 36) | **CORRECT: contained.** §§4.5–5, pp. 15–17. **Numerical:** I freshly extracted all 44 representatives and confirmed exact agreement with our previously reconstructed list. The nine nine-point representatives also agree exactly. This comparison does not rerun Zhu’s exhaustive search. |
| Infinitely many classes iff a noncollinear planar MSTD realization exists (NOTE, lines 21–23) | **CORRECT: equivalent content.** Proposition 6, p. 10, and Appendix B, p. 29, establish the successful-node criterion. Generic projection supplies the planar formulation. |
| Symmetric-plus-one-point sufficiency and excess one (NOTE, lines 27–28; NOTE2, lines 7–10) | **CORRECT: contained.** §6’s construction principle states this for integer sets. |
| Converse and triple reformulation (NOTE2, lines 7–10) | **The claim of absence needs correction.** The converse’s algebra already occurs inside Proposition 2’s proof, p. 3, before the argument uses the six-point restriction. The triple formulation is not written explicitly, but follows immediately; see below. |
| \(m(d)\) and higher-dimensional bounds (NOTE2, §§B–G) | **Only partially contained.** Zhu implies \(m(1)=8\) and \(m(2)=11\). I found no treatment of \(m(d)\) for \(d\ge3\), our bound \(12\le m(3)\le15\), explicit examples spanning dimension at least three, or our quantitative upper bounds. |
| Gluing lemma, asymptotic bound, restricted-type lower bound (NOTE2, lines 40–51) | **Not found in Zhu:** the gluing lemma, \(\limsup m(d)/d\le16/3\), and \(|A|\ge3(d-1)+1\) for the symmetric-plus-one-point type. This is a paper-specific finding, not a general novelty claim. |
| Lean statement | **Exact match of mathematical assertion** with §6 and the \(k\ge11\) part of Main Theorem 1. Zhu supplies no Lean formalization. |

## The criterion: additional overlap

**PROVED.** Translate the extra point to zero and write \(S=B\cup\{0\}\), where \(B=h-B\), \(0\notin B\), and \(B\ne\varnothing\). Zhu’s p. 3 argument sets \(D=B-B\), \(E=D\cup B\), and obtains
\[
h-(S+S)=E\cup\{h\},\qquad S-S=E\cup(-B).
\]
MSTD therefore forces \(h\notin E\) and \(-B\subseteq E\). Since \(h\notin D\), we have \(0\notin B+B\), hence \(B\cap(-B)=\varnothing\); consequently \(-B\subseteq D\), and \(B\subseteq D\). These steps do not depend on \(|B|=6\).

Together with §6, this gives the full criterion. Substituting \(B=P-e\), \(P=-P\), yields
\[
2e\notin P+P,\qquad P-e\subseteq P+P.
\]
The second condition is precisely
\[
\forall p\in P\;\exists q,r\in P:\quad p+q+r=e.
\]
Thus the converse and triple reformulation should not be presented as substantively new without acknowledging this derivation. Retain the repaired hypothesis \(P\ne\varnothing\).

## What “dimension” means

**PROVED.** Appendix B explicitly gives, for the full equality pattern,
\[
D=\dim_{\mathbb Q}\ker M-1
  =k-1-\operatorname{rank}_{\mathbb Q}M.
\]
This is the universal **Freiman dimension**. A successful \(D\)-column node itself gives an MSTD row configuration of affine dimension \(D\): the matrix has full column rank, and a chosen opposite pair puts zero in its affine hull.

However, an arbitrary realization spanning \(\mathbb Z^d\) in NOTE2’s sense has **geometric affine dimension** \(d\), which can be smaller than its Freiman dimension. Generic projections preserve all two-sum relations while lowering geometric dimension. Neither notion requires generation of the entire ambient lattice.

Accordingly, the notions agree for the universal row realization, but not for every realization. Their existence statements are equivalent:
\[
\text{an MSTD realization of affine dimension }d\text{ exists}
\iff
\text{an MSTD equality pattern of Freiman dimension }\ge d\text{ exists}.
\]

## Lean comparison and review scope

`MSTD.lean`, lines 78–79 and 130–132, uses rational affine equivalence with nonzero multiplier, including reflection, exactly as Zhu defines it on p. 1. Therefore `infinite_classes`, line 480,
```lean
11 ≤ k → (classes k).Infinite
```
matches §6 exactly in scope and conclusion. Its construction differs; it formalizes neither the finite classification nor the converse threshold.

Reviewed on **2026-12-24, 11:26:59 JST**. The DOI lookup was inaccessible and exact-DOI/title web searches provided no usable corroboration; conclusions above rely on the supplied PDF. I did not recompile Lean or repeat either exhaustive classification. Zhu’s PDF has no reference list.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report compares earlier notes (`NOTE.md`, `ADDENDUM_427.md`, `NOTE2.md`, not included) and [`MSTD.lean`](../papers/mstd-dimension/lean/MSTD.lean) with the preprint of Zhu, which is reference 3 of [AMR-2026-032](../papers/mstd-dimension/paper.md) and is not included here. It was written before the text of the paper. Section 2 of the paper describes the overlap, and Lemma 4 is attributed to Zhu there. The bound 12 ≤ m(3) is improved to 13 in the paper. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `7a482397b1f387442606b990924a2b85c025f181207bb88dd87c2f34e43e724c`.
