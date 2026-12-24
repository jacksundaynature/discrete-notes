**Referee report on AMR-2026-047**

**Overall verdict: PROVED.** Theorem 1 establishes the stated sufficient condition for
\[
q(n)\ge c\,n^{2+\gamma}.
\]
An independent calculation using integer arithmetic certifies the condition for \(r=21,\gamma=0.084\), so **Corollary 2 is PROVED**.

The requested submitted-program reruns were blocked during execution setup, before either script ran. This leaves a **GAP in independent reproduction of their experimental outputs**, but does not affect the proof or the rigorous arithmetic below.

All draft line references refer to submitted `draft3.md`.

| Item | Verdict |
|---|---|
| Theorem 1, lines 9–11 | **PROVED** |
| Random-tree construction, lines 34–36 | **CORRECT** |
| Lemma 5: uniform rounding bound, lines 46–54 | **PROVED** |
| Induction order, subadditivity and Jensen, lines 62–64 | **CORRECT** |
| Factor \(2\), lines 65–68 | **CORRECT**, including the averaged central split |
| Proposition 4 and conversion to the lower bound, lines 38–42 and 58–68 | **PROVED** |
| Corollary 2 and the \(r=8\) rational evaluation, lines 13–17 | **PROVED**, with independent arithmetic certification |
| Lemma 3, lines 21–25 | **PROVED**; mathematically unchanged from draft 1 |
| Rerunning `gamma.py` and `check_moment.py` | **GAP: execution blocked** |

**1. Reduction to one tree — PROVED; unchanged in substance**

I compared draft 3, lines 21–25, with submitted draft 1, lines 15–19, and the corresponding discussion in ANS-559.

The inequality is identical; only the lemma number changes from 1 to 3. Draft 3 additionally defines \(Q_v\) at every host node and states invariance under relabelling. The proof has wording changes but no mathematical change.

For completeness, a rooted binary \(n\)-leaf tree has automorphism group of order at most \(2^{n-1}\). Consequently the \(n!\) matchings between fixed shapes \(L,R\) give at least
\[
\frac{n!}{|\operatorname{Aut}L|\,|\operatorname{Aut}R|}
\ge \frac{n!}{4^{n-1}}
\]
tanglegram classes.

Distinct classes require distinct matching-edge subsets of a universal host. Because its matching is perfect, these subsets have distinct left endpoint sets. Each endpoint set inducing \(L\) admits at least one ordering counted by \(q^nQ_X(L)\). Thus the weaker stated bound
\[
q^nQ_X(L)\ge \frac{n!}{4^n}
\]
is valid.

The recursion (2), lines 29–30, is also **CORRECT**. The four events are disjoint: all sampled leaves lie below the first child, all below the second, or the two labelled root branches occupy the two children in either orientation. There is no binomial coefficient because the labels belonging to each branch are already specified.

**2. Lemma 5: uniform rounding, including the endpoints — PROVED**

Write \(\delta=r/n\), and take \(n\ge r\). First suppose \(0<x\le 1/2\).

For \(i<r/2\), rounding is upwards:
\[
i\le\alpha_i\le i+\delta.
\]
Hence
\[
x^{\alpha_i}(1-x)^{r-\alpha_i}
\le 2^\delta x^i(1-x)^{r-i}.
\]
The direction of rounding is essential here: it prevents an unbounded factor \(x^{-\delta}\) in the terms of smallest degree.

For \(i\ge r/2\), including either central choice when \(r\) is even,
\[
x^{\alpha_i}(1-x)^{r-\alpha_i}
\le x^{-\delta}2^\delta x^i(1-x)^{r-i}.
\]

Fix \(0<\xi\le1/2\). If \(x\ge\xi\), every term is bounded by \((2/\xi)^\delta\) times its unrounded counterpart. Therefore the entire sum is at most
\[
(2/\xi)^\delta P(x).
\]

If \(x<\xi\), then for every \(i\ge r/2\),
\[
\alpha_i\ge i-\delta\ge r/2-1\ge2.
\]
All complementary exponents are nonnegative, so the sum of these terms, including binomial coefficients, is at most \(2^rx^2\). Meanwhile
\[
P(x)\ge rx(1-x)^{r-1}\ge2^{1-r}x.
\]
Their ratio to \(P(x)\) is therefore at most
\[
2^{2r-1}x\le4^r\xi.
\]

Choose \(\xi\) so that \(4^r\xi\le\eta/2\), and then choose \(n_1\ge r\) so that
\[
(2/\xi)^{r/n_1}\le1+\eta/2.
\]
For \(x<\xi\), the lower-index contribution is at most \((1+\eta/2)P(x)\), and the remaining contribution is at most \((\eta/2)P(x)\). This proves the required bound. The case \(x\ge\xi\) follows from the preceding direct comparison.

Reflection handles \(x>1/2\). For even \(r\), reflection exchanges the two choices of the central rounded size. Since the argument for \(x\le1/2\) covered both choices, this proves the lemma for both choices throughout \(0<x<1\).

Thus convergence is uniform even when \(x\) approaches an endpoint arbitrarily quickly with \(n\).

There is a notation clarification at line 52:

> “as \(\alpha_{r-i}=r-\alpha_i\)”

For even \(r\) and odd \(n\), this identity at \(i=r/2\) exchanges the two central choices; it is not an identity within one fixed choice. The surrounding text explicitly mentions that exchange, so this causes no unresolved gap.

**3. Proposition 4: construction, induction and inequalities — PROVED**

The recursive distribution in lines 34–36 is well-defined: for every size at which a split is used, both child sizes lie strictly between \(0\) and \(n\). Conditional on the selected size, the two child trees are independent.

Put \(s=1+\gamma\). The entropy identity in line 59 is exact:
\[
\left(\frac{K(a)K(n-a)}{K(n)}\right)^{r/n}
=\exp\!\bigl(sr\,h(a/n)\bigr).
\]
The linear terms involving \(C\) cancel. Since there are finitely many indices \(i\), continuity of \(h\) gives the bound in line 60 simultaneously for all indices and both central choices. This approximation has no dependence on the host split \(x\).

The induction order in line 62 is valid:

- outer induction on target size \(n\), uniformly over all finite host trees and their nodes;
- inner induction on host-subtree height for this fixed \(n\).

The two same-size terms in (2) occur at children of the current host node, so the inner induction applies. The separated terms have smaller target sizes, so the outer induction applies.

Since \(n\ge n_0>r\),
\[
0<\lambda=r/n<1.
\]
For nonnegative \(t_j\),
\[
\left(\sum_jt_j\right)^\lambda\le\sum_jt_j^\lambda.
\]
Thus the subadditivity step has the correct direction.

For a child size \(a<n\), let \(Z=Q_w(L_a)^{r/a}\). Concavity of \(z^{a/n}\) gives
\[
\mathbb E Q_w(L_a)^{r/n}
=\mathbb E Z^{a/n}
\le(\mathbb EZ)^{a/n}
\le K(a)^{r/n}.
\]
This is precisely the Jensen step in line 64. If \(a<n_0\), the same conclusion follows from \(Q_w\le1\le K(a)\).

Conditional independence of the two child trees then justifies multiplying their moment bounds. No independence between different terms of recursion (2) is required.

**4. The factor \(2\) — CORRECT**

The separated contribution, conditional on a chosen size \(a\), is bounded by
\[
\bigl(K(a)K(n-a)\bigr)^\lambda
\left[
x^{ra/n}(1-x)^{r-ra/n}
+x^{r-ra/n}(1-x)^{ra/n}
\right].
\]

The distribution of \(a\) is invariant under \(a\mapsto n-a\). Indeed, \(p_i=p_{r-i}\), the noncentral rounded sizes are complementary, and the central sizes occur with equal probabilities.

Moreover, \(K(a)K(n-a)\) is invariant under this exchange. Therefore the two displayed orientation terms have equal expectations. Their sum supplies exactly the factor \(2\).

For even \(r\), this equality must include the central coin toss. Line 68 explicitly includes that averaging, so the argument is valid.

With
\[
\frac2\Sigma=1-2\eta,\qquad 0<\eta<1/2,
\]
the entropy estimate and Lemma 5 give a separated contribution at most
\[
\kappa\,\frac2\Sigma(1+\eta)^2P(x)
=\kappa(1-2\eta)(1+\eta)^2P(x)
\le\kappa P(x),
\]
because
\[
(1-2\eta)(1+\eta)^2=1-3\eta^2-2\eta^3\le1.
\]
Adding the same-child contributions closes the induction:
\[
\mathbb E Q_v(L_n)^\lambda
\le\kappa\bigl[x^r+(1-x)^r+P(x)\bigr]
=\kappa.
\]

The two orientations remain necessary even when the branch shapes coincide: their labelled sampling events are distinct. For example, a two-leaf host and a two-leaf target give \(Q=1/2\), consisting of two orientation contributions of \(1/4\) each.

**5. Conversion to Theorem 1 — PROVED**

Proposition 4 implies that some tree \(L\) in the support satisfies \(Q_X(L)\le K(n)\). Lemma 3 and \(n!\ge(n/e)^n\) then give
\[
q^nK(n)\ge\frac{n!}{4^n}
\ge\left(\frac n{4e}\right)^n.
\]
Consequently
\[
q\ge\frac n{4e}K(n)^{-1/n}
=\frac{e^{-C}}{4e}\,n^{2+\gamma}.
\]

This applies to every positive integer \(n\). Small sizes are already covered by the initial choice of \(C\); no restriction to a subsequence or further monotonicity argument is needed.

**6. Corollary 2: independent rigorous arithmetic — PROVED**

I wrote and successfully ran `exact_sum.py`, using integer arithmetic to certify rational bounds. Its method does not use logarithms, exponentials, or floating-point powers.

Here
\[
1+0.084=\frac{271}{250}.
\]
Set \(D=10^{24}\), and write \(b_i=u_i/v_i\) in reduced form. The program finds an integer \(m_i\) satisfying
\[
m_i^{250}v_i^{271}
\le D^{250}u_i^{271}
<(m_i+1)^{250}v_i^{271}.
\]
These are exact integer comparisons. They prove
\[
\frac{m_i}{D}\le b_i^{271/250}<\frac{m_i+1}{D}.
\]

Summing with the binomial coefficients produces the certified enclosure
\[
\boxed{
2.001359119082996814652038
\le S(21,0.084)
\le
2.001359119082996816749188
}.
\]
Its exact rational endpoints are
\[
\frac{2001359119082996814652038}{10^{24}},
\qquad
\frac{2001359119082996816749188}{10^{24}}.
\]
The width is
\[
\frac{2^{21}-2}{10^{24}}
=2.09715\times10^{-18}.
\]
In particular, the lower endpoint is strictly greater than \(2\). This certifies the hypothesis of Theorem 1 and proves
\[
\boxed{q(n)\ge c\,n^{2.084}\quad(n\ge1)}
\]
for some \(c>0\).

For \(r=8,\gamma=0\), the independent exact calculation gives
\[
\boxed{
\sum_{i=1}^{7}\binom8i
\left(\frac i8\right)^i
\left(1-\frac i8\right)^{8-i}
=\frac{294259}{131072}
}.
\]
Its excess over \(2\) is \(32115/131072>0\), confirming line 17.

**7. Submitted programs — GAP in reproduction only**

I attempted to run `gamma.py` and `check_moment.py` sequentially through a wrapper that first requests priority adjustment and a 3,000,000,000-byte address-space limit. Setup terminated with exit status \(2\), reporting:

```text
BLOCKED before submitted script execution: PermissionError: [Errno 1] Operation not permitted
```

Neither submitted script reached execution. Following the folder rule against working around blocked operations, I stopped that execution route.

Accordingly, I do **not** claim independent reproduction of:

- the root search over \(r\le120\);
- the weighted-host moment experiment and its control.

Static inspection confirms that `check_moment.py` uses the symmetric split distribution, including the central coin toss. Its bounds use a finite floating-point grid, so its reported experiments are numerical diagnostics, not a substitute for the uniform proof above.

The independent exact arithmetic establishes everything needed numerically for Corollary 2.

**Review limitation.** I read the complete draft before writing the detailed proof reconstructions above, so the strongest read-order independence requirement in the review instructions was not met. The arithmetic verifier was independently written using exact integer comparisons.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-047](../papers/universal-tanglegrams/paper.md) before its last changes, there called draft 3; its line numbers refer to that version. The mathematical text of Sections 1 to 5 is the same in the published paper, except for one sentence in brackets in the proof of Lemma 5, which follows the notation remark in part 2 of the report. **These parts were not in the text that was reviewed:** the program `gamma_exact.py` with its output, to which Corollary 2 now refers, the abstract, and Sections 8 and 9. Sections 6 and 7 were edited. “Draft 1” is the draft of ANS-559. The programs of the review are not included. The request number was removed from the title, the word “frozen” was replaced by “submitted”, also inside the quoted message, and the name of an internal file was replaced by “the review instructions”; nothing else was changed. SHA-256 of the original report: `27a8a90d17283355aec25f8bbca1d6ee7572f4fd282f1cacb2a522819b4f2f13`.
