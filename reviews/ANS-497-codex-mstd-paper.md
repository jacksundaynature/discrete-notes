**Referee report: REQ-497 — MSTD paper, draft 4**

**Verdict: the substantive claims are CORRECT.** The new Freiman-dimension remark is **PROVED**. The rewritten §5 preserves the argument and constants of ANS-485, with one minor **GAP** in its explicit case handling: exclude \(k=0\) before averaging over neighbors. A complete repair is supplied below. No **WRONG** mathematical assertion was found.

The attribution, numerical corrections, modular-arithmetic argument, and description of earlier reruns faithfully reflect ANS-469, ANS-471, ANS-485, and ANS-486.

All line references below refer to `PAPER_v4.md`. Review completed on **2026-12-24 at 12:38:22 JST**.

| Location | Verdict | Finding |
|---|---|---|
| Lines 5, 38–45 | **CORRECT** | Zhu’s priority is acknowledged; the literature discussion makes bounded search statements rather than novelty claims. |
| Lines 9, 17–20 | **CORRECT** | The upper bounds and \(2d-64\sqrt d\) lower bound match the reviewed results. The latter is nonpositive for \(1\le d\le1024\). |
| Line 26 | **CORRECT, PROVED** | The equivalence involving Freiman dimension and the monotonicity of \(m(d)\) hold for \(d\ge1\). Proof below. |
| Lines 36–39, 49–56, 197 | **CORRECT** | Zhu receives credit for \(H(k)\), the consequence \(m(2)=11\), and both directions of the symmetric-plus-one-point criterion. The required hypothesis \(P\ne\varnothing\) is present. |
| Lines 37, 64–68, 197, 204 | **CORRECT** | Wilcox receives credit for the eleven-point planar example, consistently with ANS-469. |
| Lines 58–94 | **CORRECT** | The gluing argument, upper-bound constructions, explicit examples, and restricted-type lower bound faithfully reproduce the reviewed material. |
| Lines 98–109 | **CORRECT** | The two graphs, difference lower bound, sumset upper bound, and comparison inequality have the correct coefficients. |
| Lines 98, 124–125 | **GAP, repaired below** | The proof does not explicitly exclude \(k=0\) before averaging and using \(1/\sqrt k\). This is an elementary omitted boundary case. |
| Lines 113–120 | **CORRECT** | All three graph estimates, including the rewritten triangle classification, are valid. |
| Lines 122–131 | **CORRECT after the boundary-case repair** | The ordered-incidence count, averaging, and final constant \(64\) are correct. |
| Line 133 | **CORRECT** | The cross-polytope limits the displayed leading-order argument. A larger MSTD coefficient and the suggested coefficient \(3\) remain explicitly conjectural. |
| Lines 139–144 | **CORRECT, PROVED** | Lemma 6 is Lemma W from ANS-485, with the same hypotheses, weight, and conclusion. |
| Lines 148–169 | **CORRECT, computer-assisted** | The search reduction, marked-difference invariant, centre requirements, and modular faithfulness agree with the previous audits. |
| Lines 163, 167, 191 | **CORRECT** | The supplementary \(p=8\) search without Lemma 6 is distinguished from the ANS-486 reruns. Its ten completed logs total 15,350,662 recorded states and zero positives. |
| Line 171 | **CORRECT** | The fifteen-point control has 48 recorded configurations with \(96/95\) and 16 with \(94/93\), rather than 64 with \(96/95\). |
| Lines 187–192 | **CORRECT** | The earlier audit and rerun scopes are accurately described. The Freiman remark was unreviewed at the freeze; this report now reviews it. |
| Lines 42, 210 | **CORRECT** | Nathanson’s Theorems 5–7 are accurately summarized. |
| Lines 43, 211 | **CORRECT** | Mudgal’s dimension restriction \(d\ge4\), main coefficient, and dimension-dependent error term are correctly stated. |
| Lines 175–181, 193 | **CORRECT as a description of the earlier formalization** | The displayed Lean statement matches the infinite half of Zhu’s theorem. I did not rebuild Lean or freshly verify its axiom report in this confirmation. |

**The new Freiman-dimension remark: complete proof.**

Let \(A=\{a_1,\ldots,a_n\}\), and let \(R\subseteq\mathbb Q^n\) be the span of all vectors
\[
e_i+e_j-e_k-e_\ell
\quad\text{such that}\quad
a_i+a_j=a_k+a_\ell.
\]
In \(U=\mathbb Q^n/R\), put \(b_i=e_i+R\).

The points \(b_i\) have exactly the same two-sum equality pattern as the \(a_i\). Every original equality holds by construction. Conversely, an equality among the \(b_i\) maps to the corresponding equality among the \(a_i\) under the linear map
\[
e_i+R\longmapsto (a_i,1).
\]
In particular, the \(b_i\) are distinct.

Every realization of this equality pattern factors through \(U\), using augmented coordinates \((a_i,1)\). Since every vector of \(R\) has coordinate sum zero, the \(b_i\) lie in the affine hyperplane where coordinate sum equals one. They affinely span that hyperplane. Consequently their affine dimension is
\[
F=\dim U-1=n-1-\dim R,
\]
and no realization of the pattern has larger dimension. Thus the maximum defining Freiman dimension is attained over \(\mathbb Q\).

Equality patterns also determine difference-set cardinalities, because
\[
a_i-a_j=a_k-a_\ell
\iff
a_i+a_\ell=a_k+a_j.
\]
Hence the maximal-dimensional realization preserves both \(|A+A|\) and \(|A-A|\).

Now let \(B\subseteq\mathbb Q^F\) affinely span \(\mathbb Q^F\), and let \(1\le d\le F\). Choose a rational linear functional \(\lambda\) nonzero on every difference of two distinct elements of \(B+B\). This is possible because only finitely many proper hyperplanes are forbidden. Extend \(\lambda\) to \(d\) independent rational linear functionals, giving a surjective map
\[
L:\mathbb Q^F\longrightarrow\mathbb Q^d.
\]
The first coordinate ensures that \(L\) is injective on \(B+B\), so it preserves exactly the two-sum equality pattern. It is also injective on \(B\), and \(L(B)\) has affine dimension \(d\).

Therefore
\[
\boxed{
m(d)=
\min\{|A|:A\text{ is MSTD and }\dim_{\mathrm F}A\ge d\}
\qquad(d\ge1).
}
\]
Projecting an extremal realization of dimension \(d_2\) to dimension \(d_1\le d_2\) gives
\[
m(d_1)\le m(d_2).
\]
This proves every assertion in line 26.

**The rewritten §5: verification and boundary-case repair.**

The omitted boundary case occurs between line 98, “so let \(k<D\),” and line 124, “average over \(x\in N(y)\).” Insert:

> If \(k=0\), then \(A=I\), and
> \[
> |A-A|-|A+A|
> =D(D-1)+1-\frac{D(D+1)}2
> =\frac{(D-1)(D-2)}2\ge0.
> \]
> Thus \(A\) is not MSTD. Hence \(1\le k<D\).

Equivalently, the necessary comparison (1) already rules out \(k=0\). Making this explicit removes the division-by-zero boundary issue.

For the substantive steps:

- **Lines 100–109:** uniqueness of nonzero basis differences makes \(F\) simple with exactly \(\beta\) edges. Inclusion–exclusion gives the stated difference lower bound, and discarding the \(\alpha\) pairs already represented in \(I+I\) gives the sumset upper bound. Their comparison is exactly (1).
- **Line 113:** restricting each chosen tree to \(C_w\cap N(x)\) gives a forest. A class containing two neighbors must have \(w=c-x\), and each neighbor contributes to at most two such classes. Thus \(e_F(N(x))\le2g(x)\).
- **Lines 114–119:** the cancellation cases \(t=0,1,2\) are exhaustive, including repeated basis summands. The first two contribute at most \(3k\) and \(2\sum_xg(x)\) rooted triangles. In the third case, the indicated coordinate pattern of a neighbor determines the root. Choosing an orientation deterministically injects these rooted triangles into ordered neighbor pairs, giving at most \(k(k-1)\). Therefore \(T_G\le k^2\).
- **Line 120:** without cancellation, \(x\) permits at most three choices. With cancellation, the coordinate pattern of \(x'\) determines the edge. Hence \(|G\cap F|\le4k\).

For clarity, the ordered-incidence calculation in line 124 is
\[
\sum_{(x,y)\in\vec E(G)}\tau(x,y)
=
6T_G+2\sum_x e_{F'}(N_G(x))
\le6k^2+8\alpha
\le10k^2.
\]
The factor two in the mixed term is correct.

Edges having a non-big endpoint number at most \(k\sqrt k\). Every edge with two big endpoints contributes
\[
\frac{g(x)}{g(y)}+\frac{g(y)}{g(x)}\ge2.
\]
Thus
\[
\sum_y s(y)\ge2\alpha-12k^{3/2},
\]
and restoring the at most \(4k\) deleted common edges yields precisely
\[
3\alpha+2\beta
\le k^2-\alpha+12k^{3/2}+8k.
\]

Combining this with (1) gives
\[
\frac{(D-k)(D+3k)}2
<12D^{3/2}+16D,
\]
so
\[
n>2d-24\sqrt{d+1}-30.
\]
Finally, for \(d\ge1\),
\[
24\sqrt{d+1}+30
\le(24\sqrt2+30)\sqrt d
<64\sqrt d.
\]
The stated lower bound follows. The rewritten proof has no remaining mathematical gap after the boundary-case sentence is supplied.

**Lemma 6 and the computational section.**

Lemma 6 reproduces Lemma W exactly. The parity argument gives exactly \(n\) odd sum multiplicities. The centrally symmetric polytope \(\operatorname{conv}(A-A)\), in dimension at least three, supplies at least three opposite vertex pairs with singleton difference representations. The two lower-energy estimates consequently give
\[
\Sigma\ge2S-8n+24,\qquad
\Sigma\ge2n^2-10n+60-4S,
\]
whose indicated combination proves the lemma.

For \(n=12\), its right-hand side is \(28\). Since
\[
w(6)=8,\qquad w(7)=12,\qquad w(8)=24,
\]
the necessary centre counts are respectively \(4,3,2\). Thus the seeding in line 153 is safe; the \(p=6\) search imposes fewer additional centres than the lemma guarantees, which enlarges the search.

The arithmetic explanation in line 155 is valid. Initial dimension is at most nine, retained relation rank at most six, and equality tests require augmented rank at most seven. At dimension four, comparing two final-step directions likewise requires rank at most seven. After replacing a row \(\pm4e_i\) by \(e_i\), every original row has norm at most \(\sqrt{10}\). Therefore all relevant minors satisfy
\[
|\det|\le10^{7/2}<3163<16381.
\]
The modulus \(16381\) is prime. The tested ranks and dependencies therefore agree with those over \(\mathbb Q\).

I inspected all ten supplementary no-Lemma-6 \(p=8\) completion logs. They cover parts \(0/10,\ldots,9/10\), share the same frontier header, and each reports zero positives. Their node counts sum to **15,350,662**, as printed. This was **log inspection, not a fresh exhaustive rerun**.

The corrected fifteen-point distribution also matches ANS-486. Fresh direct finite-field set counting on its 64 recorded outputs gives exactly **48 with \(96/95\)** and **16 with \(94/93\)**. ANS-486 additionally verified those profiles by exact rational reconstruction. The paper correctly calls these recorded configurations rather than affine classes.

Section 9 accurately distinguishes the complete earlier reruns from the four rerun \(p=6\) partitions. It does not attribute the supplementary unseeded \(p=8\) run to ANS-486.

**Attribution and citations.**

Zhu’s supplied English PDF supports the stated attribution at Main Theorem 1, Proposition 2’s proof, Proposition 6, §6, and Appendix B: `MSTD-English-Revised.pdf`

In particular, Proposition 2’s preliminary algebra gives the necessary direction before the proof uses the six-point restriction. Section 6 supplies sufficiency. The draft now credits both directions appropriately.

Nathanson’s Theorem 5 gives a Freiman-isomorphic realization in positive integers; Theorem 6 gives the eight-element minimum and the stated eight-element Freiman class; Theorem 7 states the affine rigidity for a Freiman isomorphism into a 2-divisible group. Line 42 accurately summarizes all three. [Nathanson, Theorems 5–7](https://arxiv.org/pdf/1609.04578).

Mudgal’s Theorem 1.2 explicitly assumes \(d\ge4\) and gives
\[
|A-A|\ge
\left(2d-2+\frac1{d-1}\right)|A|
-O_d(|A|^{1-\delta}),
\]
with \(\delta>0\) depending on \(d\). The draft retains these qualifications correctly. [Mudgal, Theorem 1.2](https://arxiv.org/pdf/2110.11300v2).

No comprehensive priority search was repeated in this confirmation, and this report makes no novelty claim.

**Fresh numerical verification and limits.**

The new definition-based program `verify497.py` completed with exit code zero. Its results are saved in `verify497.log` and `verify497.json`.

**Numerical checks:**

- **47,669 configurations:** all subsets \(X\) of size at most four from the pool
  \[
  \sum_i x_i=2,\qquad -2\le x_i\le4,
  \]
  excluding the scaled basis, for \(D=2,3\); plus 100 generated configurations for each \(D=2,\ldots,8\). All displayed graph and set-cardinality inequalities passed.
- **73,296 valid ordered triangle identities** for \(D=2,\ldots,8\), exercising all three cancellation cases and repeated summands. The neighbor-determines-root assertion in the fully cancelled case passed.
- The fifteen-point example has
  \[
  |A|=15,\quad |A+A|=96,\quad |A-A|=95,\quad
  \dim_{\rm aff}A=\dim_{\mathrm F}A=3,
  \]
  energy \(747\), and Lemma 6 weight sum \(128\).
- Explicit rational projections of that example to dimensions one and two preserve its full two-sum equality pattern and its \(96/95\) cardinalities.

These finite checks support the audit. The unrestricted mathematical conclusions rest on the proofs; the exhaustive exclusions retain the computer-assisted status and rerun scope documented in the earlier reviews.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a draft of [AMR-2026-032](../papers/mstd-dimension/paper.md); its line numbers refer to that draft. After the report the case k = 0 was added in Section 5 as the report proposes, and the statements about the review status, file names and formatting were changed. These changes, and the scripts and logs that were added for the release, were not reviewed. The preprint of Zhu is not included. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `6028c6b2161355d828bf595af39aaf3a856f4a745a9999aa0b6cad77af2f6af2`.
