# ANS-813: the Lean file of AMR-2026-098

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about `PottsNonconvex.lean` of [AMR-2026-098](../papers/potts-product-image-convexity/paper.md), with the text and the Lean README before their last changes; the line numbers of P and R refer to those versions. In particular, Section 3 of the text now has the proof that is checked here. Since version 2 the file is replaced by `PottsProductImage.lean`, which contains its definitions and proofs. The program of the reviewer is not included. In this copy a title is added and links to local files are removed or replaced; nothing else was changed. SHA-256 of the original report: `47b364c7356ecc933bcb08656b8d31baf37b22b2af2c15f967132f21577d7f3c`.

**Verdict: ADEQUATE for Proposition 3.1 and the negative answer to Question 4.** The Lean statements faithfully express these claims in their stated parameter ranges. The common-slope argument is correct and can replace the proof of Proposition 3.1 in the report. This does not certify the remaining parts of Theorem 1.

References below use:

- **L:** PottsNonconvex.lean (the file of version 1), SHA-256 `0caffd5b7d7e84a167430d8b4fe66d98b8f0f0e91798cc19ae892486aa3f2f40`.
- **R:** the Lean README (an earlier version).
- **P:** the selected report (an earlier version), SHA-256 `5316783e144b6b3a3246f229a0f41b47cd2b6ed21705998eeb502c0bc5f64c1a`. The requested `find` search returned exactly one `paper.md`.
- **S:** the local source TeX of [arXiv:2411.06541v2](https://arxiv.org/abs/2411.06541v2).

I also inspected the source PDF, including complete pages 3, 5 and 12, which contain equations (1), (2), Definition 2, equation (5), and Question 4:

**Statements read from the Lean code alone — CORRECT.**

The definitions at L:28–47 give
\[
G_c(\nu)=\sum_{\tau:[d]\to[q]}\nu(\tau)\prod_i A_{c,\tau(i)},
\qquad
F_c(\nu)=\frac{G_c(\nu)}{\sum_bG_b(\nu)}.
\]
A product measure is obtained by choosing, independently for each position \(i\), a probability vector \(\mu_i\), and setting
\[
\nu(\tau)=\prod_i\mu_i(\tau(i)).
\]
`Fprod A d` is the set of outputs of `F` on all such measures. The matrix `potts q β` has diagonal entries \(\beta\) and all other entries \(1\).

Consequently, `not_convex` at L:529–533 says:

> For every natural number of colours \(q\ge4\), every degree \(d\ge2\), and every real \(\beta\), the product-measure output set for this Potts matrix is not convex whenever either \(0<\beta<1\), or \(\beta=0\) and \(d\le q-2\).

`Question4` at L:50–51 is the assertion that the output set is convex **for every** \(q\ge3\), \(d\ge2\), and
\[
\max\left\{0,1-\frac q{d+1}\right\}\le\beta\le1.
\]
`not_question4` at L:536–538 negates that universal assertion. Its proof supplies the particular admissible parameters
\[
q=4,\qquad d=2,\qquad \beta=\tfrac12.
\]
It does not assert nonconvexity at every parameter tuple in Question 4.

**Comparison with the source and report.**

| Item | Assessment and references |
|---|---|
| Index convention | **CORRECT.** L:28 uses `A c (τ i)`: the output colour is the first index and the neighbour’s colour is the second. This agrees exactly with source equation (2), S:125–126, and P:18. |
| Potts matrix | **CORRECT.** L:47 defines \(\mathbf1\mathbf1^\top-(1-\beta)I\), and L:56–58 proves its entrywise description. This matches S:562 and P:15. |
| Different product factors | **CORRECT.** The existential witness at L:39–40 is a function of \(i\); no equality between factors is required. This matches the source’s product-distribution convention at S:90 and its factors \(\nu_1,\ldots,\nu_d\) at S:132–134. |
| Boundary of the simplex | **CORRECT.** Membership in `stdSimplex` means nonnegative coordinates summing to one, not strictly positive coordinates. Zeros and point masses are allowed. L:119–122 explicitly constructs point masses as product measures. This agrees with the source’s probability distributions and point masses at S:88–90. |
| Probability normalization | **CORRECT.** L:61–69 proves that the product function itself lies in the simplex on words. Thus `IsProductMeasure` does not admit unnormalized or signed factors. |
| Product formula | **CORRECT.** L:74–79 proves the factorization of \(G\). With the Potts entries, it becomes P:24, \(\prod_i(1-(1-\beta)\mu_i(c))\). |
| Proposition 3.1 | **CORRECT.** L:529–533 has exactly the parameter cases of P:83. It proves the nonconvex portions of Theorem 1 at P:31–32. |
| Question 4’s range | **CORRECT.** L:51 matches S:562, including both endpoints. The condition \(d\ge2\) comes from Definition 2, S:178. The separate assumption \(d\ge2q\) in the source’s Theorem 1.4 is not an assumption of Question 4. |
| Universal reading | **CORRECT.** Quantifying over all admissible \(q,d,\beta\) is the natural proposition represented by the source’s parameterized question. One admissible counterexample refutes it. For the selected witness, the lower bound is \(\max\{0,1-4/3\}=0\). |
| Natural subtraction | **CORRECT.** In L:529, `q - 2` is truncated natural subtraction. Since \(q\ge4\), \(d\le q-2\) is equivalent to \(d+2\le q\), the hypothesis used at L:475. Likewise, \(d\ge2\) makes the construction’s `d - 2` ordinary subtraction. |
| Hidden hypotheses | **CORRECT.** There are no section variables, local axioms, or instance hypotheses restricting the final theorems. Their parameters and assumptions are visible at L:529 and L:536. The finite index types and real scalar field use their standard instances. The auxiliary certificate assumptions at L:224–228 are discharged by the two concrete constructions. |

**Zero denominators — CORRECT in the reviewed ranges; a genuine domain difference outside them.**

Lean division is total: L:31–32 returns the zero vector when the denominator is zero. The report instead excludes such inputs, explicitly at P:21.

For a probability measure \(\nu\), the denominator is
\[
Z(\nu)=\mathbb E_\nu\!\left[\sum_c\beta^{n_c(\tau)}\right].
\]

- If \(\beta>0\), every summand inside the expectation is positive, so \(Z(\nu)>0\).
- If \(\beta=0\), using \(0^0=1\), the inner sum counts the colours missing from \(\tau\). Therefore
  \[
  Z(\nu)=0
  \quad\Longleftrightarrow\quad
  \text{every word of positive mass contains all \(q\) colours}.
  \]
  In particular, if \(d<q\), then \(Z(\nu)\ge q-d>0\).

Thus:

1. In the zero-temperature branch of `not_convex`, \(d\le q-2\), so \(Z\ge2\).
2. Throughout Question 4’s range, \(\beta=0\) implies \(d+1\le q\), so \(Z\ge1\).
3. The positive-temperature branch has \(Z>0\) without any upper bound on \(d\).

The totalization therefore changes neither reviewed statement. The generic proof also handles this explicitly: L:278–282 proves positivity of the witness denominators, and L:302–306 excludes a zero denominator for any hypothetical preimage of the witness.

Outside these ranges the definitions differ. For example, at \(q=d=4,\beta=0\), the product point mass at a word containing all four colours has \(G=0\). Lean includes its output \(0\) in `Fprod`, whereas the report excludes the input. Consequently, the definitions table should not be read as a globally faithful encoding of the report’s partial domain. A future formalization of Proposition 4.1 for \(d\ge q\) must address that domain explicitly.

**Hand verification of the common-slope proof — PROVED.**

The following gives a complete replacement proof of P:85–94 and verifies the construction at L:224–526.

Choose three colours \(S\), a colour \(o\notin S\), and nonnegative integers \(k_c\) satisfying
\[
k_o=0,\qquad \sum_c k_c=d-2.
\]
Let \(W\) consist of words satisfying
\[
n_c=k_c\quad(c\notin S),\qquad
n_c\in\{k_c,k_c+1\}\quad(c\in S).
\]
Exactly two colours of \(S\) have the larger count, since the counts sum to \(d\).

Suppose weights \(w_c\), intercepts \(\alpha_c\), and one common slope \(r\) satisfy
\[
w_c\beta^n\ge\alpha_c-rn\qquad(n\in\mathbb N),
\qquad
\sum_c\alpha_c=rd,
\]
with equality precisely at the counts prescribed by \(W\). Then
\[
\Phi(\tau):=\sum_cw_c\beta^{n_c(\tau)}
\ge\sum_c\alpha_c-r\sum_cn_c(\tau)=0.
\]
Each individual slack is nonnegative, so equality in the sum holds exactly when every colour has equality, namely exactly on \(W\). Negative weights cause no problem: the asserted inequalities are inequalities for the complete terms \(w_c\beta^n\). This is L:232–246.

For \(0<\beta<1\), put \(s=1-\beta\). Choose \(a\in S\), set \(k_a=d-2\), and set all other \(k_c=0\). Use
\[
r=s,\qquad
(w_c,\alpha_c)=
\begin{cases}
(\beta^{-k_c},\,1+sk_c),&c\in S,\\
(-(1+2\beta),\,-(1+2\beta)),&c=o,\\
(0,0),&\text{otherwise}.
\end{cases}
\]
The required principal inequality is
\[
\beta^{n-k}\ge1-s(n-k),
\]
with equality exactly for \(n=k,k+1\).

To verify it, if \(n=k+j\), \(j\ge0\), Bernoulli’s inequality gives
\(\beta^j\ge1-sj\), with equality exactly for \(j=0,1\). Strictness for \(j\ge2\) also follows from
\[
1-\beta^j=s(1+\beta+\cdots+\beta^{j-1})<sj.
\]
If \(n=k-j\), \(j\ge1\), then
\[
\beta^{-j}=(1+s/\beta)^j
\ge1+js/\beta>1+js.
\]
This verifies the discrete chord assertion at L:359–411.

For \(c=o\), the inequality follows from
\[
-(1+2\beta)\beta^n\ge-(1+2\beta)\ge-(1+2\beta)-sn,
\]
and equality holds exactly at \(n=0\). For other colours outside \(S\), \(0\ge-sn\), again with equality exactly at zero. Finally,
\[
\sum_c\alpha_c
=3+s(d-2)-(1+2\beta)=sd.
\]
Hence all certificate conditions hold, as implemented at L:426–461.

For \(\beta=0\), choose \(T\) disjoint from \(S\cup\{o\}\), with \(|T|=d-2\). This is possible because \(d+2\le q\). Put \(k_c=1\) on \(T\) and zero elsewhere, and take \(r=1\), with:

| Colour | \(w_c\) | \(\alpha_c\) | Equality in \(w_c0^n\ge\alpha_c-n\) |
|---|---:|---:|---|
| \(c\in S\) | \(1\) | \(1\) | \(n=0,1\) |
| \(c\in T\) | \(3\) | \(1\) | \(n=1\) |
| \(c=o\) | \(-1\) | \(-1\) | \(n=0\) |
| Otherwise | \(0\) | \(0\) | \(n=0\) |

Each row follows immediately by separating \(n=0\) from \(n\ge1\). Also
\[
\sum_c\alpha_c=3+(d-2)-1=d.
\]
This verifies L:465–526, including all equality conditions.

It remains to establish nonconvexity from the certificate.

For each \(x\in S\), choose a word \(t_x\) whose count vector is
\[
k+\sum_{c\in S\setminus\{x\}}e_c.
\]
Such words exist because these counts sum to \(d\). Write
\[
g_x(c)=\beta^{n_c(t_x)},\qquad
D_x=\sum_cg_x(c),\qquad
P=\sum_{x\in S}g_x,\qquad
H=\sum_{x\in S}D_x.
\]
Since \(n_o(t_x)=0\), \(D_x\ge1\). Therefore
\[
z=\frac PH=\sum_{x\in S}\frac{D_x}{H}F(\delta_{t_x})
\]
belongs to the convex hull of the product image. These are the correct denominator-weighted coefficients; an unweighted average is unnecessary. Furthermore,
\[
P_o=3,\qquad
P_b=\beta^{k_b}(1+2\beta)\quad(b\in S).
\]
This is L:248–301.

Suppose \(z=F(\nu)\) for a product probability measure \(\nu\). The identity \(G(\nu)=(Z(\nu)/H)P\) implies
\[
\sum_cw_cG_c(\nu)=0,
\]
because each \(t_x\) lies in \(W\). Equivalently,
\[
\mathbb E_\nu[\Phi(\tau)]=0.
\]
Since \(\Phi\ge0\), every word of positive mass belongs to \(W\). This is L:302–331.

The support is a nonempty rectangle \(A_1\times\cdots\times A_d\). If \(A_i\) contains two letters, every letter in \(A_i\) must belong to \(S\): otherwise changing that position would change a count required to be constant outside \(S\). If two positions vary, their sets of letters, both subsets of the three-element set \(S\) of size at least two, intersect. Choosing a common colour at both positions, or at neither, changes its count by two, contradicting the count range in \(W\). Hence at most one position varies.

Choose that position \(i\), or any position if all are fixed. In a support word, two colours of \(S\) have count \(k_c+1\); choose one of them, \(b\), different from the letter at \(i\). Its count outside \(i\) is already \(k_b+1\) and is fixed across the support. Position \(i\) can never equal \(b\), since that would give count \(k_b+2\). Thus
\[
n_b=k_b+1
\]
throughout the support. This independently verifies `exists_const`, L:153–217.

Because \(n_o=0\) throughout the support,
\[
\frac{F_b(\nu)}{F_o(\nu)}=\beta^{k_b+1}.
\]
But the constructed point satisfies
\[
\frac{z_b}{z_o}=\frac{\beta^{k_b}(1+2\beta)}3.
\]
Their difference is
\[
\frac{\beta^{k_b}(1-\beta)}3>0.
\]
For positive \(\beta\), this is immediate. For \(\beta=0\), \(b\in S\) has \(k_b=0\), so the factor is \(0^0=1\). This is the contradiction at L:342–355.

Thus the proof establishes exactly Proposition 3.1 in both cases.

**README assessment.**

- **CORRECT:** The definition table at R:13–17 matches the code, subject to the zero-denominator scope explained above.
- **CORRECT:** The theorem table at R:25–27 accurately states `not_convex`, its two branches, and the universal proposition negated by `not_question4`.
- **CORRECT:** R:19 accurately describes zero denominators for probability inputs in the surrounding antiferromagnetic setting.
- **CORRECT:** The exclusions at R:29 accurately identify the remaining portions of Theorem 1 and Theorem 2 as unformalized. In particular, the file does not certify the positive convexity cases, the full classification, or the universal-fields results.
- **CORRECT:** R:35–36 accurately describes the common-slope certificate and the rectangular-support argument.
- **GAP — documentation only, repairable:** R:3 links to `[the report](../paper.md)`, but that target is absent from the supplied frozen directory. Ship the report at that location or correct the link.
- R:7’s statement that the file has not received an independent AI review should be updated if this review is accepted.

**Verification and limits.**

I did not run Lean. The two successful compilations and the reported axiom sets are supplied evidence, not independently reproduced compilation results. I verified both entries in `SHA256SUMS` and found no occurrences of `sorry`, `native_decide`, `axiom`, `unsafe`, or `admit` in the Lean file.

**Numerical — exact finite checks:** `check_definitions.py` computes directly from the matrix-product definition. It checked:

- The certificate and its exact zero set for 36 parameter triples: \(q=4,d=2,\ldots,5\); \(q=5,d=2,\ldots,4\); \(q=6,d=2,\ldots,4\); \(\beta\in\{1/4,1/2,3/4\}\), additionally \(\beta=0\) wherever \(d\le q-2\). All 12,763 word evaluations passed.
- Every nonempty support rectangle for \((q,d,\beta)=(4,2,0),(4,2,1/2),(4,3,1/2),(4,4,1/2),(5,2,0),(5,3,0),(5,3,1/2)\). Of 114,993 candidates, 174 lay inside \(W\); all satisfied the support conclusion.
- Eight examples with nonidentical product factors, including boundary factors, confirming normalization and the product formula.

These finite checks supplement the complete argument above. Public full-text retrieval failed through the web tool; the available local v2 PDF and TeX supplied the requested source comparison. No novelty claim is made.
