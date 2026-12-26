**ANS-749 — Confirmation review of AMR-2026-086, version 2**

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about version 2 of [AMR-2026-086](../papers/power-law-reversible-reaction-steady-states/paper.md) before the last corrections; the line numbers and the checksum manifests refer to that state, which is not published. The three corrections it asks for were made afterwards and **were not reviewed again**: "not identically zero" in the description of the theorem of Koiran, Portier and Tavenas, the summary of the literature search, and the missing file of ANS-713. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Nothing else was changed. SHA-256 of the original report: `589b7416d3ca7cb2a182612cee9055691c0555201e918748be59576bca0f268b`.

**Overall verdict: PROVED for Theorems 4–6 and the sharp two-species conclusion, including unequal gaps.** The shortened arguments in Section 6 are adequate. I found no false mathematical theorem in the requested scope. Two literature sentences need minor corrections, and the frozen bundle has one missing review-link target.

All manuscript line references below refer to `papers/power-law-reversible-reaction-steady-states/paper.md` in the frozen version.

| Item | Location | Verdict |
|---|---|---|
| Theorem 4, including degenerate states | Lines 35, 177–190 | **PROVED** |
| Theorem 5 | Lines 37, 192 | **PROVED** |
| Maximum exactly five for two species with a bad side, including unequal gaps | Line 39 | **PROVED** |
| Theorem 6 for unequal gaps, allowing zero gaps | Lines 41–47, 194–203 | **PROVED** |
| Bound independent of the number of species under bounded inflow spread | Lines 47–49, 203 | **PROVED** |
| Shortened extension of the Bihan–Sottile bound to degenerate states | Line 205 | **PROVED; ADEQUATE** |
| Application of Koiran–Portier–Tavenas giving \(15n+18\) | Line 237 | **PROVED** |
| General description of the KPT theorem | Line 237 | **NEEDS FIX:** state that the function is not identically zero |
| Literature-search summary | Line 246 | **NEEDS FIX:** acknowledge the count supplied by KPT |
| Mathematical summaries in the abstract and README | Abstract line 9; README line 3 | **ADEQUATE** |
| Link to ANS-713 in the frozen bundle | Paper line 5; README line 15 | **NEEDS FIX in the bundle:** target absent |

**PROVED — Theorem 4 and multiplicities.**

The polynomial reduction at lines 180–190 is correct. From
\[
u'=-\frac{s}{A},\qquad
s=\frac SP,\qquad
\frac{w'}w=\frac QP,\qquad
Aw=k_2x^\beta,
\]
one obtains
\[
\frac{-u'}{w'}=\frac{S}{k_2Qx^\beta}.
\]
Consequently, on \(Z=\{s>0\}\),
\[
\varphi'=\frac{S'}S-\frac{Q'}Q-\frac BP
=\frac{S'QP-SQ'P-SQB}{SQP}.
\]
Every numerator term has degree at most \(3n-2\).

There is no hidden identically-zero case. Because \(s(0+)=-1\), a nonempty \(Z\) has a left endpoint \(z>0\) inside \(J\). At that point \(s(z)=0\), while \(A(z)\) and \(w'(z)\) are positive. Thus
\[
\varphi(t)=\log\frac{-u'(t)}{w'(t)}\longrightarrow-\infty
\quad(t\downarrow z).
\]
Therefore \(\varphi\) is not constant and its polynomial numerator is nonzero.

The multiplicity statement at line 190 is justified:

- The positive denominator \(SQP\) preserves zero multiplicities of the numerator.
- Rolle’s theorem with multiplicities gives at most \(3n-1\) zeros of \(\varphi\).
- The identity \(h'=w'(1-e^\varphi)\) preserves those multiplicities, since \((1-e^y)/y\) extends analytically with value \(-1\) at \(y=0\).
- There are no zeros of \(h'\) outside \(Z\). A further application of Rolle gives total multiplicity at most \(3n\) for \(h-1\).

The exceptional cases are also covered. If \(w(0)=1\), the unique scalar root at zero is simple because the derivative of \(t-A(1-w)\) there is \(1+A(0)w'(0)>0\). If all gaps vanish, either \(s\equiv-1\), or
\[
s''=-2\sum_i\frac{\alpha_i r_i\sigma_i^2}{x_i^3}<0.
\]
Hence \(s\) has total zero multiplicity at most two, yielding the required bound three for \(h-1\).

The shortened proof is sufficient as written.

**PROVED — Theorem 5 and the sharp two-species maximum.**

After the direction exchange, the all-negative case has \(s\le-1\), so there is at most one solution. In the all-positive case,
\[
h(0+)-1<0,\qquad h(t)-1\longrightarrow+\infty.
\]
Some gap is positive, which ensures the second limit. Theorem 4 makes the total root multiplicity finite and at most \(3n\). The endpoint signs imply that this total multiplicity is odd. For even \(n\), it is therefore at most \(3n-1\).

This argument does not require equal gaps.

For \(n=2\), failure of the good-side condition forces both species onto the same side and at least one gap to have magnitude strictly between zero and one. Theorem 5 supplies the upper bound five. Theorem 2 supplies five nondegenerate states for the prescribed \(\nu,d\).

In particular, the construction in Section 4 allows the companion gap \(d_2\) to be any fixed nonnegative value, including zero: its additional factor \((1+t/R)^{d_2}\) converges to one with its first derivative on the compact interval used in the proof. Thus the lower bound applies to unequal gaps as claimed.

The phrase “maximum exactly five” is correct with the quantifiers in line 39: it is the maximum over admissible orders and positive constants for the fixed signs and gaps. It does not assert that every individual system has five states.

**PROVED — Theorem 6 for unequal gaps.**

After treating the all-negative case as above, assume all \(\nu_i>0\). Write
\[
v_i=\frac1{t+a_i},\qquad W_j=\sum_i d_iv_i^j.
\]
Differentiation gives \(W_j'=-jW_{j+1}\), and hence
\[
G=t\left(W_1-\frac{W_2}{W_1}\right).
\]
Put
\[
A_2=\sum_i d_i a_i v_i^2,\qquad
A_3=\sum_i d_i a_i v_i^3.
\]
The derivative formula in the manuscript is
\[
G'=A_2-\frac{A_3}{W_1}
+t\left(\frac{W_3}{W_1}-\frac{W_2^2}{W_1^2}\right),
\]
and is correct.

Only indices with \(d_i>0\) matter in these sums. For those indices, \(a_i\ge a_*\), so
\[
\frac{v_i}{v_*}
=\frac{t+a_*}{t+a_i}
\ge\frac{a_*}{a_i},
\qquad v_*=\frac1{t+a_*}.
\]
Condition (5) therefore implies \(W_1\ge v_*\). Both \(W_2/W_1\) and \(A_3/A_2\) are weighted means of active \(v_i\), so both are at most \(v_*\). It follows that
\[
G\ge0,\qquad A_2-\frac{A_3}{W_1}\ge0.
\]
The remaining bracket in \(G'\) is the variance of \(v_i\) under the probability weights \(d_iv_i/W_1\). Thus \(G'\ge0\).

These are exactly the hypotheses used by Section 3, case (i), to obtain the bound three. No equality of gaps is used.

The definition of \(a_*\) correctly excludes zero-gap species. Such a species may have \(a_i<a_*\); its weight is zero and does not affect the proof. Equality in (5) is also allowed throughout.

For the corollary, bounded spread and \(|d_i|\ge\delta\) give
\[
\sum_i|d_i|\frac{a_*}{a_i}\ge\frac{n\delta}{R}.
\]
If \(n\delta\ge R\), the bound is three. Otherwise
\[
n\le\left\lceil R/\delta\right\rceil-1,
\]
and Theorem 4 gives the displayed uniform bound. Since \(R/\delta>1\), this bound also accommodates the first case. Lines 47–49 are correct.

**PROVED — The shortened Bihan–Sottile argument.**

The cited theorem bounds nondegenerate positive solutions and permits real exponents. Substituting \(k=2\) gives the manuscript’s constant \(B_n=(e^2+3)n^2/2\). [Bihan–Sottile, introductory theorem](https://arxiv.org/pdf/math/0609544).

The extension at line 205 is adequate. In particular,
\[
H'(0)=x(0)^{-\alpha}
+k_2x(0)^d\sum_i\frac{d_i\sigma_i}{r_i}>0,
\]
so \(H\) is nonconstant analytic and has countably many critical values. Choose sufficiently small \(\varepsilon<k_1\) so that both nearby levels are regular. Across the two levels, each selected original root contributes at least two simple roots in total. The two perturbed systems retain positive constants and assumption (S); the Jacobian formula identifies their simple scalar roots with nondegenerate states. Hence \(2N<2B_n\).

For \(n=1\), the stronger bound three is already available directly. No missing perturbation hypothesis affects the conclusion.

**PROVED / NEEDS FIX — Koiran–Portier–Tavenas.**

Theorem 13 explicitly covers nonzero sums of products with real exponents on an interval where the polynomial factors are positive. Its bound counts distinct roots, so multiple roots are included as locations. [KPT, Definition 6 and Theorem 13](https://arxiv.org/html/1205.1015).

For the present equation, use factors \(x_1(t),\ldots,x_n(t),t\) on \(J\), with three summands. Then
\[
k=3,\quad m=n+1,\quad d=1,
\]
and the bound is
\[
\tfrac13\,27(n+1)+6(n+1)+3=15n+18.
\]
After the reduction \(w(0)<1\), the scalar expression is nonzero at zero and thus not identically zero. The application is valid.

The general paraphrase at line 237 should nevertheless insert **“not identically zero.”**

Line 246 says:

> “In these sources we did not find a count for real kinetic orders in systems (1)”

This conflicts with the preceding KPT application. Replace that portion with:

> “Apart from the general upper bound obtained by applying [KPT], we did not find in these sources the good-side classification or Theorems 2, 3, 5 and 6.”

This is a literature-summary correction, not a gap in the upper-bound proof.

**ADEQUATE — Other summaries and review status.**

The abstract and README now explicitly state nonnegative orders and assumption (S), repairing the scope problem reported in ANS-737. Their upper-bound and two-species summaries agree with the formal statements.

Theorem 3 does not settle the fixed-common-gap question: its gap depends on \(n\). The manuscript states this at line 33 and retains the fixed-gap question as open at line 248. I found no overstatement on that point.

The review-status text accurately describes the situation before this confirmation review. Any subsequent update should continue to distinguish this review from human peer review.

**NUMERICAL — Checks actually performed.**

I ran the three supplied programs sequentially. All exited successfully:

- `verify.py`: E1–E5 and their simple-root checks; Theorem 3 examples for \(n=2,\ldots,8\); all stated controls.
- `random_checks.py`: both 6,000-system searches and the 1,500-system control.
- `bounds.py`: all identity, degree, inequality, Sturm-count and example checks.

I also wrote `independent_checks.py`, importing none of the supplied programs:

| Independent check | Range | Result |
|---|---|---|
| Formula for \(\varphi'\), evaluated against Taylor expansions of the original products | 400 rational points in 80 systems, \(1\le n\le8\) | All identities matched |
| Formula for \(G'\) | 3,015 rational points in 603 systems, \(1\le n\le12\) | All identities matched |
| \(G,G'\ge0\) under (5) | 423 eligible systems, five points each; four systems at equality | No failure |
| E1–E5 existence checks using separately chosen integer evaluation points | 80-digit interval arithmetic, six points per system | Five alternating sign changes each |

The targeted cases included unequal gaps at equality in (5), and a zero-gap species whose \(a_i\) is smaller than every active \(a_i\). These finite checks support the algebra; they do not replace the proofs.

Both checksum manifests matched: **10/10** entries in the outer manifest and **7/7** in the paper manifest.

No `nice` or Lean process was used. Observed peak resident memory was **48,545,792 bytes** for the supplied programs and **23,281,664 bytes** for the independent checks. A preliminary attempt to impose an address-space limit failed with a platform `ValueError` before running the checks; the subsequent runs were monitored and remained well below 2 GB.

**NEEDS FIX — Frozen-bundle link.**

The target `reviews/ANS-713-codex-steady-states.md`, linked from paper line 5 and README line 15, is absent from the frozen bundle. Ensure that the publication tree contains it or adjust the links. This observation concerns the supplied bundle; I did not verify a deployed site.

**UNRESOLVED.** This review neither proves nor disproves a uniform bound for a fixed common gap without bounded inflow spread, and it does not determine the sharp maximum for \(n\ge3\). No novelty claim is made.
