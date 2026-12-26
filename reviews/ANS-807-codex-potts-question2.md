# ANS-807: Question 2 of Liu, Mani and Pernice

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is not a review. It is a report of OpenAI Codex on Question 2 of arXiv:2411.06541v2, written before [AMR-2026-107](../papers/universal-fields-two-row-classes/paper.md), which uses its last lemma and cites its example with the discrete metric. The program mentioned at the end is not included. In this copy the title with a request number is replaced; nothing else was changed. SHA-256 of the original report: `4f69c70911f4eb48bc431b5ce19d4e7afea270c9d40ecfd15cafe498e55f4139`.

**Status:** The literal pseudometric question has a trivial affirmative answer, subject to making its normalization domain explicit. Requiring a metric does not remove all trivial solutions. Below are complete proofs, including obstructions for standard norm distances. **No novelty is claimed.**

**Prior work.** I used the local TeX copy of [Liu–Mani–Pernice, arXiv:2411.06541v2](https://arxiv.org/abs/2411.06541v2), especially Section 4 and the definition of a bounded potential in Appendix B.

The two specified Zenodo records address different questions:

- Zixuan He, [*Two obstructions to product-message representations in Potts belief propagation*](https://doi.org/10.5281/zenodo.24701498), concerns deterministic universal fields and nonconvexity of a product image.
- DannyExperiments, [*Equal belief-propagation images without universal fields*](https://doi.org/10.5281/zenodo.24722110), concerns equality of unrestricted and product images despite failure of deterministic universal fields. Its abstract explicitly distinguishes randomized-field quantifiers.

I inspected their archived DataCite abstracts; I do not attribute any result about Question 2 to them.

The bounded literature search was conducted on **2026-12-26 JST**. DataCite queries included `"Potts" AND "pseudometric"`, `"Potts" AND ("pseudometric" OR "universal fields")`, and `"Weitz" AND ("pseudometric" OR "inequality")`. The first returned zero records; the second returned the DannyExperiments records; the third supplied no answer to Question 2. Web searches combined “Potts,” “Weitz,” “pseudometric,” “universal fields,” the authors’ names, and “Question 2,” including searches restricted to the specified GitHub repository. They supplied no further answer. The official Stack Exchange API search `site=mathoverflow&q=Potts Weitz` returned zero items. Selected upstream problem-data files also supplied no matching answer. This was not an exhaustive citation or pull-request search.

The arXiv PDF/HTML and Zenodo record pages were unavailable through the web tool. The local TeX and archived metadata allowed the relevant source examination to continue.

**The question and its quantifiers.** Section 4, Question 2 asks:

> Is it the case that for every pair of positive integers \(q\geq3,d\geq2\) and every \(q\)-spin interaction matrix \(A\in\mathbb R_{\geq0}^{q\times q}\), there exists a bounded potential \(\varphi:[0,1]\to\mathbb R\), a universal distribution \(\xi\) on \(d\)-tuples of external fields \((\boldsymbol\lambda^{(1)},\ldots,\boldsymbol\lambda^{(d)})\), where \(\boldsymbol\lambda^{(i)}\in\mathbb R_{\geq0}^{d\times q}\) for each \(i\in[d]\), and a (pseudo)metric \(\mathscr D\) on \(\mathbb R^q\) such that for all probability measures \(\mu\) and \(\nu\) on \([q]^d\),
>
> \[
> \begin{aligned}
> \mathscr D\bigl(\varphi(F_A(\mu)),\varphi(F_A(\nu))\bigr)
> \leq
> \mathbb E_{\Lambda\sim\xi}
> \mathscr D\left(
> \varphi\left(F_A\left(\bigotimes_{i=1}^d
> (\boldsymbol\lambda^{(i)}\star\mu)_i\right)\right),
> \varphi\left(F_A\left(\bigotimes_{i=1}^d
> (\boldsymbol\lambda^{(i)}\star\nu)_i\right)\right)
> \right)?
> \end{aligned}
> \]

Here \(\Lambda=(\boldsymbol\lambda^{(1)},\ldots,\boldsymbol\lambda^{(d)})\). The interaction matrices are symmetric under the paper’s spin-system convention.

Thus the quantifier order is
\[
\forall q\geq3\;\forall d\geq2\;\forall A\;
\exists\varphi\;\exists\xi\;\exists\mathscr D\;
\forall\mu,\nu.
\]
The witnesses may depend on \(q,d,A\), but not on \(\mu,\nu\). The **same sampled tuple of fields** is applied to both measures.

The paper’s bounded-potential definition requires smoothness, strict monotonicity, and positive constants \(L,L'\) with
\[
|\varphi(t)|\leq L,\qquad |\varphi'(t)|\geq L'
\quad(0\leq t\leq1).
\]
Application of \(\varphi\) to vectors is entrywise. In particular, \(\varphi(t)=t\) is permitted; a constant potential is not.

For clarity, write
\[
G_c(\mu)=\sum_{x\in[q]^d}\mu(x)\prod_{j=1}^d A_{c,x_j},
\qquad
Z_A(\mu)=\sum_cG_c(\mu),
\qquad
F_A(\mu)_c=\frac{G_c(\mu)}{Z_A(\mu)},
\]
and
\[
T_\Lambda\mu=\bigotimes_{i=1}^d
(\boldsymbol\lambda^{(i)}\star\mu)_i.
\]

**PROVED — The normalization domain needs an explicit convention.**

For general nonnegative \(A\), \(F_A\) is not defined on every probability measure. Its natural domain is
\[
\mathcal M_A=\{\mu:Z_A(\mu)>0\}.
\]
Likewise, a tilted measure requires a positive tilt normalizer.

For the antiferromagnetic Potts matrix
\[
A_{ab}=
\begin{cases}
\beta,&a=b,\\
1,&a\ne b,
\end{cases}
\qquad 0\leq\beta<1,
\]
every input is admissible when \(\beta>0\). At \(\beta=0\), every input is admissible if \(d<q\), since every word omits some color. If \(d\geq q\), a point mass on a word containing all \(q\) colors has \(Z_A=0\).

Consequently, without a domain convention, the printed statement includes undefined expressions. This is a formulation issue, not a counterexample to its intended inequality. Below, all assertions use admissible inputs and well-defined tilts.

**PROVED — With that convention, Question 2 is trivially affirmative for every \(A\).**

Choose
\[
\boxed{\quad
\varphi(t)=t,\qquad
\xi=\delta_{(\mathbf1,\ldots,\mathbf1)},\qquad
\mathscr D(x,y)=0\quad\text{for all }x,y\in\mathbb R^q.
\quad}
\]
The potential is bounded in the required sense, the fields are universal, and the zero function is a pseudometric. Both sides of the proposed inequality are zero.

The rounded update is well defined whenever the original update is. Indeed, if \(G_c(\mu)>0\), some word \(x\) with \(\mu(x)>0\) satisfies \(A_{c,x_i}>0\) for every \(i\). Therefore
\[
\sum_s A_{c,s}\mu_i(s)>0
\quad\text{for every }i,
\]
and hence
\[
G_c\left(\bigotimes_i\mu_i\right)
=\prod_i\sum_s A_{c,s}\mu_i(s)>0.
\]

This settles the literal existential question for \(q=3\), and for all antiferromagnetic Potts matrices, on their natural domains. The supplied failure of the identity in Question 1 does not conflict with this answer.

Even requiring that the pseudometric be nonzero somewhere on \(\mathbb R^q\) is insufficient. With \(\varphi(t)=t\),
\[
\mathscr D(x,y)=\left|\sum_cx_c-\sum_cy_c\right|
\]
is continuous and nonzero globally, but vanishes between every pair of probability vectors. It gives the same vacuous affirmative answer.

**PROVED — Replacing “pseudometric” by “metric” is still insufficient for strictly positive interactions.**

For every strictly positive interaction matrix \(A\), Question 2 holds with
\[
\varphi(t)=t,\qquad
\mathscr D_{\mathrm{disc}}(x,y)=\mathbf1_{\{x\ne y\}},
\]
and with all \(d^2q\) field entries sampled independently and uniformly from \((1,2)\).

Here is a complete proof.

Fix \(\mu,\nu\) with \(F_A(\mu)\ne F_A(\nu)\). Since \(A>0\), all coordinates of both outputs are positive. There are colors \(a,b\) such that
\[
\frac{G_a(\mu)}{G_b(\mu)}
\ne
\frac{G_a(\nu)}{G_b(\nu)}.
\]

Consider the particular positive fields
\[
\lambda^{(i)}_{j,s}=
\begin{cases}
A_{a,s},&j<i,\\
1,&j=i,\\
A_{b,s},&j>i.
\end{cases}
\]
For a measure \(\rho\), put
\[
S_i(\rho)=
\mathbb E_\rho\left[
\prod_{j\leq i}A_{a,X_j}
\prod_{j>i}A_{b,X_j}
\right].
\]
All these quantities are positive. Cancellation of the tilt normalizers gives
\[
\frac{F_A(T_\Lambda\rho)_a}
     {F_A(T_\Lambda\rho)_b}
=
\prod_{i=1}^d\frac{S_i(\rho)}{S_{i-1}(\rho)}
=
\frac{G_a(\rho)}{G_b(\rho)}.
\]
Thus these particular fields distinguish the rounded outputs of \(\mu,\nu\).

For arbitrary positive fields, the rounded output coordinates are rational functions of the field entries, with positive denominators. The equality
\[
F_A(T_\Lambda\mu)=F_A(T_\Lambda\nu)
\]
therefore implies the vanishing of a polynomial that is not identically zero, by the displayed witness. A nonzero real polynomial has a Lebesgue-null zero set; this follows by induction on the number of variables and Fubini’s theorem.

Consequently, under the stated continuous field distribution,
\[
\Pr\bigl(F_A(T_\Lambda\mu)=F_A(T_\Lambda\nu)\bigr)=0.
\]
Both sides of Question 2 are then \(1\). When the original outputs agree, its left side is zero, so the inequality also holds.

The exceptional null set may depend on \(\mu,\nu\); the assertion requires a universal distribution, not a single sample that distinguishes every pair simultaneously.

In particular, this supplies a genuine metric solution for every positive-temperature antiferromagnetic Potts matrix. It has no useful contraction interpretation: changing one child distribution can change the output, giving discrete distance \(1\) on both sides of any proposed strict contraction bound.

**PROVED — For \(q=3,d=2\), the inequality fails for the sup norm under every allowed potential, throughout \(0\leq\beta<1\).**

More precisely, there is no universal \(\xi\) satisfying Question 2 with
\[
\mathscr D(x,y)=\|x-y\|_\infty,
\]
regardless of the bounded strictly monotone potential \(\varphi\).

First, well-definedness on the three constant-word point masses forces every field entry to be positive almost surely. For example, tilting \(\delta_{(s,s)}\) requires
\(\lambda^{(i)}_{1,s}\lambda^{(i)}_{2,s}>0\). Intersecting these finitely many probability-one conditions proves the assertion.

Set
\[
m=\frac{\beta^2}{2+\beta^2},
\qquad
M=\frac1{1+2\beta}.
\]
Every coordinate of every unrestricted output lies in \([m,M]\). To verify this directly, fix an output color \(c\). On point-mass inputs its possible coordinate values are
\[
\begin{array}{c|c}
\text{input word type}&F_A(\delta_x)_c\\ \hline
(c,c)&\beta^2/(2+\beta^2)\\
(a,a),\ a\ne c&1/(2+\beta^2)\\
(c,a)\text{ or }(a,c),\ a\ne c&\beta/(1+2\beta)\\
(a,b),\ a,b\ne c,\ a\ne b&1/(1+2\beta).
\end{array}
\]
Their minimum and maximum are \(m,M\). A general normalized output is a convex combination of point-mass outputs, with weights proportional to \(\mu(x)Z_A(\delta_x)\), proving the bounds.

Now take
\[
\mu=\tfrac12\delta_{(1,2)}+\tfrac12\delta_{(2,1)},
\qquad
\nu=\delta_{(3,3)}.
\]
Then
\[
F_A(\mu)=\frac{(\beta,\beta,1)}{1+2\beta},
\qquad
F_A(\nu)=\frac{(1,1,\beta^2)}{2+\beta^2}.
\]
Their third coordinates are \(M\) and \(m\). Therefore, writing
\[
L=|\varphi(M)-\varphi(m)|>0,
\]
the global coordinate bounds imply
\[
\|\varphi(F_A(\mu))-\varphi(F_A(\nu))\|_\infty=L.
\]

For every positive finite field tuple, \(T_\Lambda\nu=\nu\). Each marginal in \(T_\Lambda\mu\) assigns positive probability to both colors \(1,2\). Thus its product law assigns positive mass to all four words
\[
(1,1),\ (1,2),\ (2,1),\ (2,2).
\]
Its normalized output is consequently a convex combination, with all three coefficients positive, of
\[
\frac{(\beta^2,1,1)}{2+\beta^2},\qquad
\frac{(\beta,\beta,1)}{1+2\beta},\qquad
\frac{(1,\beta^2,1)}{2+\beta^2}.
\]
Every coordinate of this combination lies **strictly** between \(m\) and \(M\), including at \(\beta=0\). Strict monotonicity of \(\varphi\) now gives
\[
\|\varphi(F_A(T_\Lambda\mu))-\varphi(F_A(\nu))\|_\infty<L.
\]
This holds almost surely. The random distance is bounded by \(L\), so its expectation is strictly smaller than \(L\), contradicting Question 2.

No uniform lower bound on the strict loss is needed.

**PROVED — At \(\beta=0,q=3\), every norm fails with the identity potential, for every \(d\geq2\).**

Let \(\|\cdot\|\) be any norm and put
\[
B=\max_{a,b}\|e_a-e_b\|>0.
\]
Choose \(a,b\) attaining this maximum.

For each root color \(c\), construct \(\mu_c\) as the equal mixture of two complementary alternating words in the other two colors. Since \(d\geq2\), each word uses both those colors. Hence
\[
F_A(\mu_c)=e_c.
\]
Positive finite fields preserve the two-point support of every extracted marginal. Both alternative colors retain positive probability at every position, so all three root weights of the rounded product are positive:
\[
F_A(T_\Lambda\mu_c)\in\operatorname{int}\Delta_3.
\]

For any \(p,r\in\operatorname{int}\Delta_3\),
\[
\begin{aligned}
\|p-r\|
&=\left\|\sum_{i,j}p_i r_j(e_i-e_j)\right\|\\
&\leq\sum_{i,j}p_i r_j\|e_i-e_j\|\\
&\leq B\left(1-\sum_i p_i r_i\right)<B.
\end{aligned}
\]
Applying this to the rounded images of \(\mu_a,\mu_b\) makes the right side of Question 2 strictly smaller than \(B\), whereas its left side equals \(B\). This is impossible.

The argument also covers every strictly monotone affine potential. More generally, at \(\beta=0\) it works for \(q\geq3,d\geq q-1\): use a law supported on words containing every color except \(c\), with every non-\(c\) color possible at each position.

These statements do **not** rule out every nonlinear potential combined with every norm.

**PROVED — What must be added to obtain a substantive question.**

Two omissions should be repaired separately:

1. Specify admissible inputs and require all tilted and rounded updates to be well defined.
2. Require meaningful geometry on the probability vectors being compared.

A precise sufficient geometric requirement is that
\[
d_\varphi(p,r)=\mathscr D(\varphi(p),\varphi(r))
\]
be a continuous metric on \(\Delta_q\), with its usual topology. On the compact simplex, this ensures bounded diameter and a uniform implication
\[
d_\varphi(p_n,r_n)\longrightarrow0
\quad\Longrightarrow\quad
\|p_n-r_n\|_{\rm TV}\longrightarrow0.
\]
Indeed, otherwise a convergent subsequence would give distinct limiting probability vectors at distance zero.

This excludes both the collapsing pseudometrics and the discrete metric constructed above. A more quantitative alternative is
\[
c\|p-r\|_{\rm TV}
\leq
\mathscr D(\varphi(p),\varphi(r))
\leq
C\|p-r\|_{\rm TV}
\]
for fixed \(0<c\leq C<\infty\). Norm distances after a bounded potential satisfy such bounds by norm equivalence and the derivative bounds.

For the intended spatial-mixing application, the inequality must additionally hold for the **same potential and distance that support the tree contraction**, uniformly over the degrees and external fields used in that argument. The zero pseudometric cannot control marginal differences; the discrete metric does not give strict contraction.

A concrete substantive reformulation is therefore:

> Given a bounded potential and a continuous, separating distance that establishes the required tree contraction, does there exist a universal field distribution satisfying the inequality for every admissible pair?

The sup-norm theorem above gives a negative answer for that distance when \(q=3,d=2\), even allowing the potential to vary.

**PROVED — Continuous separating distances also impose a necessary restriction on the fields.**

For Potts matrices with \(q\geq3,d\geq2,0\leq\beta<1\), suppose Question 2 holds with \(\mathscr D\) continuous on \(\varphi(\Delta_q)^2\) and separating its points. Then necessarily
\[
\boxed{\quad
\lambda^{(i)}_{i,a}=\lambda^{(i)}_{i,b}
\quad\text{almost surely, for every }i,a,b.
\quad}
\]
Thus a field used to extract coordinate \(i\) must be constant across colors at that same coordinate.

To prove this, fix \(i\), distinct colors \(a,b\), and a third color \(c\). Pin every coordinate except \(i\) to \(c\), and let coordinate \(i\) have probabilities \(p_t\) with log odds
\[
\log\frac{p_t(a)}{p_t(b)}=t.
\]
Call the resulting product law \(\rho_t\). Its root weights at \(a,b\) are
\[
1-(1-\beta)p_t(a),\qquad
1-(1-\beta)p_t(b),
\]
and its normalizer is the positive constant
\[
q-2+\beta+\beta^{d-1}.
\]
Therefore \(t\mapsto F_A(\rho_t)\) is injective.

Fix \(h\ne0\), and define
\[
f(t)=\mathscr D\bigl(\varphi(F_A(\rho_t)),
                    \varphi(F_A(\rho_{t+h}))\bigr).
\]
This is continuous, positive, and tends to zero as \(t\to\pm\infty\).

On these product inputs, rounding simply shifts both log odds by
\[
Y=\log\frac{\lambda^{(i)}_{i,a}}{\lambda^{(i)}_{i,b}}.
\]
Universality and the proposed inequality imply
\[
f(t)\leq\mathbb E f(t+Y)\qquad\text{for every }t.
\]

The positive maximum of \(f\) is attained on a nonempty compact set \(K\). At each \(t\in K\), the last inequality forces \(f(t+Y)\) to equal that maximum almost surely. By continuity,
\[
t+\operatorname{supp}(Y)\subseteq K.
\]
If a nonzero \(y\) belonged to this support, iteration would put \(t+ny\) in the compact set \(K\) for every \(n\), a contradiction. Hence \(Y=0\) almost surely, proving the restriction.

This is a necessary condition, not a sufficiency result.

**COMPUTED — Independent finite checks.**

The standard-library program `verify.py`, written in the designated working folder, completed successfully using exact rational arithmetic. It checked:

- **162 telescoping-ratio identities:** \(q\in\{3,4\}\), \(d\in\{2,3\}\), \(\beta\in\{1/4,1/2,3/4\}\), three generated full-support laws per parameter choice, and every unordered color pair.
- **200 strict sup-distance inequalities:** \(q=3,d=2\), \(\beta\in\{0,1/10,1/2,9/10\}\), 25 generated positive field tuples each, and potentials \(t\) and \(t+t^2\).
- **75 open-simplex checks:** \(\beta=0,q=3,2\leq d\leq6\), all three root colors, and five generated field tuples each.

It also verified a simple failure of the all-one fields for separating distances. At \(q=3,d=2,\beta=1/2\), the laws
\[
\mu=\tfrac12(\delta_{11}+\delta_{22}),\qquad
\nu=\tfrac12(\delta_{12}+\delta_{21})
\]
have identical marginals but
\[
F_A(\mu)=(5/18,5/18,4/9),\qquad
F_A(\nu)=(1/4,1/4,1/2).
\]
Their common rounded output is
\[
(9/34,9/34,8/17).
\]
Thus all-one fields alone do not solve a separating-distance version. Finally, the program confirmed the zero normalizer for \(\beta=0,q=3,d=3,\mu=\delta_{123}\).

These finite checks support the formulas; the proofs above establish the parameter-wide claims.

**Unresolved scope.** The original existential pseudometric statement is settled affirmatively, after specifying its domain. I have not established or refuted existence with an arbitrary continuous separating metric and an arbitrary bounded nonlinear potential, even throughout the three-state Potts family. The proved norm obstructions and necessary field restriction concern that strengthened question. No conjectural solution or novelty claim is made.