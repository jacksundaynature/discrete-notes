# ANS-837: referee report on AMR-2026-107, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the text of [AMR-2026-107](../papers/universal-fields-two-row-classes/paper.md) before its last corrections; the line numbers refer to that text. The repairs were made afterwards and not reviewed again. The programs of the reviewer are not included. In this copy the title with a request number and the path of one program are replaced; nothing else was changed. SHA-256 of the original report: `0813150194a3b17185c282920a1fbb9f1ebe48836e1c3ffeebb3ca3dbd707db4`.

**Overall verdict: CORRECT for Theorems 1 and 2, with minor source-description and exposition repairs.** I found no counterexample within their stated hypotheses. In particular, the argument excludes arbitrary laws of finite positive fields without moment or tail assumptions. The discontinuous-potential case and the proper-colouring boundary argument are valid.

The qualification on the distance is essential: existence of fields satisfying the displayed inequality for an arbitrary metric is **not** characterised by two row classes. Proposition 3 supplies the stated discrete-metric exception.

I reviewed the requested frozen manuscript. Its paper SHA-256 is `4c7f3ff6d7d1f18770ca330f6bbb54618ec6aacfb35f131d0b0f1b6c1b441d2c`; the enclosing `SHA256SUMS` has the requested hash `d8595013c002a7c6d1ed2c28acb4dc0de404334d63935c5fccdf8e2410329e66`. All seven entries in that manifest verified. Line numbers below refer to this `paper.md`.

This was a non-blind review: the manuscript’s proof was visible during the mathematical audit. The definition-based checker was written before I read the manuscript’s checking program. No novelty claim is made.

| Claim or step | Lines | Verdict |
|---|---:|---|
| Positivity of all field entries from admissible constant words | 30–36 | **CORRECT** |
| Two classes imply fixed exact fields | 80 | **CORRECT** |
| Elementary implications, including \(5\Rightarrow4\) | 84–88 | **CORRECT** |
| Proposition 3: discrete metric | 72–74 | **CORRECT** |
| Lemma 4: trivial own fields | 96–106 | **CORRECT** |
| Product measures are fixed almost surely | 108 | **CORRECT** |
| Lift identity (3) and transition formulas (4) | 114–124 | **CORRECT** |
| Uniform local bounds, without field-tail assumptions | 127–133 | **CORRECT** |
| Lemma 5: stochastic approximation and preservation | 135–147 | **CORRECT** |
| Corollary 6 | 149–159 | **CORRECT** |
| Cubic elimination, (7), and unique factorisation | 163–189 | **CORRECT** |
| Theorem 1 and Potts corollary | 56–66 | **CORRECT** |
| Theorem 2: proper colourings | 68, 195–207 | **CORRECT** |
| Full-support extension | 215 | **GAP in the domain justification as written; repairable below** |
| Paraphrase of the source’s potential conditions | 38 | **GAP in source precision; does not affect the stronger theorem proved here** |

**(a) Lemma 4: PROVED.**

The field-positivity observation is valid on a common probability-one event. For every colour \(a\), the constant word \(a^d\) is admissible when the corresponding column is nonzero. For its tilt to be defined, every factor \(\lambda^{(i)}_{j,a}\) must be positive. There are only finitely many such factors.

For nonproportional columns \(a,b\), multiplication by the positive diagonal matrix \(C\) in line 100 preserves nonproportionality. Consequently, normalising the positive vectors
\[
C\bigl(pA_{\cdot a}+(1-p)A_{\cdot b}\bigr)
\]
gives an injective function of \(p\). Thus \(f(t)>0\).

The two limits in line 102 remain valid for discontinuous monotone \(\varphi\). Each coordinate of \(F(\nu_t)\) is a fractional linear function of \(p\), hence constant or strictly monotone. Its composition with \(\varphi\) is therefore constant or monotone.

For positive \(A\), all output coordinates lie in a compact interval strictly inside \((0,1)\). A finite-valued monotone function on \((0,1)\) is bounded on that interval. Therefore each composition has finite limits at both ends of the \(t\)-axis, and
\[
\varphi(F_c(\nu_t))-\varphi(F_c(\nu_{t+1}))\longrightarrow0.
\]
These limits need not equal \(\varphi\) evaluated at the limiting coordinate. Equality with that endpoint value is unnecessary: both terms approach the same one-sided limit.

The random-walk escape assertion in line 104 is also correct without moments. An elementary argument avoids needing the stated concentration-function rate. For a nondegenerate increment \(Y\), write \(\chi(s)=\mathbb E e^{isY}\). For \(K>0\),
\[
\Pr(|S_n|\le K)
\le e^{1/2}\mathbb E e^{-S_n^2/(2K^2)}
\le \frac{e^{1/2}K}{\sqrt{2\pi}}
\int_{\mathbb R}e^{-K^2s^2/2}|\chi(s)|^n\,ds.
\]
The set where \(|\chi(s)|=1\) has Lebesgue measure zero. Indeed, two distinct points \(y_1,y_2\) in the support force such \(s\) to satisfy \(s(y_1-y_2)\in2\pi\mathbb Z\). Dominated convergence gives escape from every bounded interval. A constant nonzero increment is handled directly.

Since \(f\) is bounded and vanishes at both infinities,
\[
f(t)\le\mathbb E f(t+S_n)\longrightarrow0,
\]
a contradiction unless \(Y=0\) almost surely.

Finally, at least two row classes imply rank at least two. If two columns are proportional, a third column outside their proportionality class exists, and line 106 transfers the already proved equalities through that column. This completes the lemma.

The consequence at line 108 follows: a product input’s \(i\)-th tilted marginal depends only on its own-position field, which the lemma makes constant across colours.

**(b) Section 4: PROVED.**

For (3), antisymmetry gives both
\[
\sum_{a,b}M_{ab}=0,\qquad
\sum_{a,b}M_{ab}A_{ca}A_{cb}=0.
\]
For sufficiently small \(\varepsilon\), all perturbed masses are positive. Thus the lift is a probability measure with exactly the same \(G\), and hence the same \(F\), as the product input.

For (4), after removing the constant own field and the factors from pinned positions, the first tilted marginal has unnormalised mass
\[
u_a(l\cdot v)+\varepsilon(Ml)_a.
\]
Summing it gives the displayed denominator. The second formula follows with \(M^\top\). No symmetry of the interaction matrix is used.

The assertion about tails in lines 127–133 is correct. It is a **local bound in \(z\), uniform over all positive fields**, rather than a global bound as \(z\) approaches the boundary.

To make this explicit, suppose every coordinate of \(u,v\) is at least \(\delta>0\), put
\[
s=\frac l{\sum_a l_a},\qquad m=\max_{a,b}|M_{ab}|,
\]
and write \(D=s\cdot v\), \(a=Ms\), \(b=\mathbf1^\top Ms\). Then
\[
D\ge\delta,\qquad |a_i|\le m,\qquad |b|\le qm.
\]
The first component of the velocity is
\[
\frac{a-bu}{D},
\]
so each coordinate has absolute value at most \((q+1)m/\delta\), independently of \(l\).

The exact increment satisfies
\[
u'-u=\varepsilon\frac{a-bu}{D+\varepsilon b}.
\]
For \(|\varepsilon|qm\le\delta/2\), the denominator is at least \(\delta/2\), yielding the uniform \(O(\varepsilon^2)\) remainder. Derivatives in the simplex coordinates have the same uniform control. The second component is identical in form.

This also justifies differentiating expectations to obtain a smooth \(\bar V\). The law may place mass on arbitrarily extreme field ratios; neither moments of those ratios nor moments of their logarithms are needed.

The compact-trapping sentence in line 143 is valid with a standard first-exit argument. Choose an initial neighbourhood with positive distance from the boundary and a larger compact neighbourhood. The uniform increment bound is \(C\varepsilon\). Choosing \(t\) small enough prevents exit during \(n=t/\varepsilon\) steps. The same time interval contains the deterministic flow.

For the stochastic approximation, define
\[
\eta_{k+1}=V(z_k,\Lambda_{k+1})-\bar V(z_k).
\]
Conditional on the past, \(\eta_{k+1}\) has mean zero and is uniformly bounded. The recursion in line 143 therefore gives
\[
\mathbb E|e_{k+1}|^2
\le(1+C\varepsilon)\mathbb E|e_k|^2+C\varepsilon^2.
\]
Discrete Gronwall yields \(\mathbb E|e_n|^2\le C_t\varepsilon\). This is a valid bounded-noise stochastic approximation argument, even when the original field distribution has no moments.

For continuous \(\rho\), compactness supplies boundedness, and convergence in probability of \(f(z_n)\) to \(y\) makes the expectation in (5) tend to zero.

For discontinuous monotone \(\varphi\), line 147 is correct:

- Its discontinuity set \(J\) is countable.
- A nonconstant rational coordinate \(f_c\) has measure-zero level sets on the open simplex domain. Clearing its nonvanishing denominator reduces each level set to the zero set of a nonzero polynomial.
- The local flow is a smooth diffeomorphism, so inverse images of these null sets remain null.
- A coordinate constant on this domain causes no problem, even if its constant value belongs to \(J\): the coordinate is unchanged throughout the chain.

Thus, for each fixed sufficiently small \(t\), the required convergence of transformed coordinates holds for almost every starting point. Boundedness then gives convergence of the expected norm.

There is no uncountable-intersection problem. Corollary 6 needs a contradiction for a single fixed small \(t\) on an open set. In fact, once the argument proves \(f(\phi_t(z))=f(z)\) almost everywhere for fixed \(t\), continuity of these two functions of \(z\) extends that equality to every point in the local domain.

The derivative in Corollary 6 is correct:
\[
D_{\bar V}\log G_c
=
\frac{A_cMP}{A_c\cdot u}
+\frac{A_cM^\top Q}{A_c\cdot v}
-\mathbf1^\top MP-\mathbf1^\top M^\top Q.
\]
The last two terms are row-independent. If two row expressions differed at a point, continuity would preserve a strict difference on a neighbourhood and for a uniform short time. This contradicts Lemma 5, including its almost-everywhere formulation.

**(c) Section 5: PROVED.**

For fixed positive \(v\), equality \(r_i=r_j\) is a proper hyperplane condition in \(u\). The normalised-row difference
\[
\frac{R_i}{R_i\cdot v}-\frac{R_j}{R_j\cdot v}
\]
is nonzero and has dot product zero with \(v\). It cannot define the zero function on the probability simplex unless the two normalised rows coincide. Thus almost every \(u\) gives three distinct \(r_j\).

Substitution of \(h=v\) and \(h=u\) in (6) gives exactly the two equations in line 174. The elimination in lines 177–180 does not divide by either \(r-\theta\) or \(\theta'r-1\); possible zeros of those factors therefore cause no exception.

Writing \(P_a=P\), \(Q_a=Q\) temporarily, the polynomial expands to
\[
\begin{aligned}
H(r)={}&\theta'P\,r^3
+\bigl(\theta'(K-Q)-K'-2P\bigr)r^2\\
&+\bigl(-K+2Q+\theta(K'+P)\bigr)r-\theta Q.
\end{aligned}
\]
Its leading coefficient is strictly positive. Since it has the three distinct roots \(r_1,r_2,r_3\), comparison of constant terms gives
\[
\theta Q_a=\theta' r_1r_2r_3P_a
\]
for every \(a\).

Putting \(R=r_1r_2r_3\), dotting this vector identity with \(u\) and \(v\) gives
\[
\theta=\theta'^2R,\qquad \theta^2=\theta'R.
\]
All quantities are positive, so cancellation is legitimate:
\[
\theta\theta'=1,\qquad
R=\theta^3=(P\cdot u)^{-3}.
\]
This proves (7), with the direction and exponent as printed.

The last step at line 189 correctly uses both homogeneity and unique factorisation. The difference of the two sides of (7) vanishes almost everywhere on the open probability simplex, hence everywhere there by continuity. Homogeneity then makes it vanish on the entire positive orthant, an open subset of \(\mathbb R^q\). It is therefore the zero polynomial.

Consequently,
\[
\prod_{j=1}^3(R_j\cdot u)=C(P\cdot u)^3
\]
is an identity in \(\mathbb R[u_1,\ldots,u_q]\). Each nonzero linear factor on the left must be proportional to \(P\cdot u\). This contradicts the three distinct row classes.

No rank-three assumption is hidden here. The proof covers rank-two matrices with three or more proportionality classes. The example at line 191 also correctly demonstrates why restricting the argument to two letters is insufficient for general matrices.

The sufficiency argument at line 80 is valid, including unequal row multipliers \(w_c\): their contributions \(w_c^d\) are fixed, so the complete normalised output depends only on \(G_R/G_S\). The telescoping fields preserve this ratio exactly.

Finally, \(5\Rightarrow4\) is legitimate for arbitrary strictly monotone potentials in the stated domain. Positive \(A\) confines all outputs to a compact subset of \((0,1)^q\), so the transformed vectors are bounded and the expectations in line 87 exist.

**(d) Section 6, \(\beta=0\): PROVED.**

Constant words are admissible: every other colour is absent. They therefore force field positivity as claimed in line 195.

For the own-field argument, fixing colour \(c\) outside position \(i\) produces
\[
G_a=1-p,\quad G_b=p,\quad G_c=0,\quad G_e=1\quad(e\ne a,b,c).
\]
The normalising denominator is \(q-2>0\). The entire closed parameter interval, including its two endpoints, consists of admissible product inputs. Its output image is compact. For continuous \(\rho\), this supplies the boundedness needed by the random-walk argument. For the norm case, the theorem explicitly assumes a finite-valued monotone \(\varphi:[0,1]\to\mathbb R\), which is bounded.

The flow inputs are also admissible throughout the argument. They use only colours \(a,b\), with \(a\) pinned in the remaining positions. Colour \(c\) never occurs, so
\[
G_c=1
\]
for the product inputs and their nonnegative antisymmetric lifts. Positive tilts preserve this support restriction. All relevant transformed outputs are consequently well-defined.

Only the own fields at positions 1 and 2 are needed here. The remaining positions are deterministic.

The vector field in line 202 follows directly from (4). Preservation of
\[
F_b/F_c=G_b/G_c=p_1p_2
\]
gives the identity in line 205.

Both domination bounds are correct. If
\[
L=\frac{\kappa(1-p_1)+p_1}{p_2+\kappa(1-p_2)},\qquad
R=\frac{p_1(\kappa'(1-p_2)+p_2)}{p_1+\kappa'(1-p_1)},
\]
then
\[
L\le\max\!\left\{\frac{p_1}{p_2},
\frac{1-p_1}{1-p_2}\right\},
\qquad
R\le\max\!\left\{p_2,\frac{p_1(1-p_2)}{1-p_1}\right\}.
\]
Fixing \(p_2\in(0,1)\) and restricting to \(p_1\le1/2\) makes these deterministic bounds uniform in the fields.

Since \(\kappa'>0\) almost surely, \(R\to0\) pointwise. Meanwhile,
\[
L\longrightarrow\frac{\kappa}{p_2+\kappa(1-p_2)}>0
\]
almost surely. Dominated convergence gives zero on the right of line 205 and a strictly positive finite limit on the left. This is the required contradiction.

The compactness qualification in line 207 is sufficient. Global compactness of the whole proper-colouring product image is unnecessary.

**(e) Scope, abstract, table, and source wording.**

The table at lines 15–20 correctly distinguishes the four distance regimes. In particular:

- For a continuous ambient distance and continuous strictly monotone potential, the pulled-back \(\rho\) is continuous and separates points.
- For a norm, the separate argument covers discontinuous strictly monotone potentials.
- The discrete metric falls outside the continuity hypothesis and supplies a genuine exception.

Proposition 3 is correct. For each fixed pair with distinct outputs, the telescoping construction for a suitable pair of rows supplies a field tuple that preserves their unequal output ratios. Thus equality of the two transformed output vectors imposes a nonzero polynomial equation in the fields. Any absolutely continuous field law assigns this equation probability zero. When the original outputs agree, the inequality is automatic.

The quantifier is important: the probability-one distinction is established **for each fixed input pair**. It does not assert that one sampled tuple simultaneously distinguishes every pair. No such stronger assertion is needed.

The abstract’s explicitly qualified nonexistence statements are supported. I recommend the following wording repairs:

1. **Line 38 — source precision.** The phrase “a smooth and strictly monotone \(\varphi\)” omits part of the source’s bounded-potential definition, including a uniform positive lower bound on \(|\varphi'|\). Restore that definition or explicitly say the manuscript studies a larger class. The theorem already proves the stronger statement, so this is not a proof defect. The source’s Question 2 and Definition 3 can be checked directly in [Liu–Mani–Pernice, arXiv:2411.06541v2](https://arxiv.org/pdf/2411.06541).

2. **Lines 9 and 70 — literal versus intended Question 2.** The formal observation is faithful: the source permits a pseudometric without imposing point separation or compatibility with total variation. Taking the identity potential, identity fields, and zero pseudometric satisfies the displayed inequality on admissible inputs. Its surrounding discussion seeks a distance useful for contraction, so retain the distinction between this formal loophole and the intended algorithmic question. [Source, Question 2 and surrounding discussion](https://arxiv.org/pdf/2411.06541).

3. **Lines 38, 211–212 — Question 1 convention.** Keep “strictly monotone” explicit when stating nonexistence. If “monotone” literally permits constants, the potential identity is trivial. The source’s explanatory prose requires invertibility, consistent with the intended strict interpretation. [Source, Question 1 and following paragraph](https://arxiv.org/pdf/2411.06541).

4. **Line 22 — endpoint condition.** Add that the proper-colouring norm row assumes \(\varphi:[0,1]\to\mathbb R\) is finite-valued, as Theorem 2 states. The positive-matrix theorem’s open-interval domain should not be silently carried over to outputs containing zero.

5. **Line 9 — opening summary.** Replace “both weaker forms are possible only in the known case” by an immediately qualified formulation mentioning continuous separating distances and strictly monotone potentials. The later sentences give those qualifications correctly.

**Line 215: repair of the full-support remark.**

The quoted justification, “both sides are continuous in \((\mu,\nu)\),” needs a domain argument for the abstract version (2): arbitrary full-support approximations need not have outputs in \(\mathcal F^{\mathrm{prod}}\), where \(\rho\) is defined. For the ambient-distance formulation (1), ordinary approximation and dominated convergence suffice.

The stronger abstract statement can nevertheless be repaired.

For each word \(\tau\), put
\[
h_\tau=\sum_c\prod_iA_{c,\tau(i)}>0,\qquad x_\tau=F(\delta_\tau).
\]
The change of coordinates
\[
\theta_\tau=\frac{\mu_\tau h_\tau}{\sum_\sigma\mu_\sigma h_\sigma}
\]
is a homeomorphism of the probability simplex preserving full support, and
\[
F(\mu)=\sum_\tau\theta_\tau x_\tau.
\]

Suppose \(y=F(\mu)\in\mathcal F^{\mathrm{prod}}\). Approximate a product representative of \(y\) by full-support product laws, obtaining \(y_n\to y\), with \(y_n\in\mathcal F^{\mathrm{prod}}\) and in the relative interior of the polytope \(P=\operatorname{conv}\{x_\tau\}\).

A finite-polytope argument gives \(\alpha_n\to0\) and \(w_n\in\operatorname{relint}P\) such that
\[
y_n=(1-\alpha_n)y+\alpha_nw_n.
\]
Indeed, choose \(\alpha_n\) larger than the finitely many relative deficits in facet inequalities positive at \(y\); inequalities vanishing at \(y\) are strictly positive at \(y_n\). Represent \(w_n\) using strictly positive coefficients \(\eta_n\). Then
\[
\theta_n=(1-\alpha_n)\theta+\alpha_n\eta_n
\]
has full support, converges to \(\theta\), and maps to \(y_n\). Transforming back supplies the required approximations \(\mu_n\to\mu\) **inside the domain of (2)**.

Apply this to both inputs. Positive fields give pointwise continuity of their transformations, while compactness bounds \(\rho\). Dominated convergence completes the extension. Thus the remark is **CORRECT after this missing domain justification is supplied**; it is not used by the main proof.

**COMPUTED checks and attempts to break the theorem.**

The independent checker is `independent_checks.py`, with results in `independent_checks.json`, seed 837. It completed successfully using exact rational arithmetic and symbolic polynomial/matrix calculations.

| Independent check | Range | Result |
|---|---|---|
| Lift identity, direct tilted marginals, and velocity bounds | 160 cases; \(q=2,\ldots,5\), \(d=2,\ldots,4\); field entries \(10^k\), \(-30\le k\le30\) | All passed |
| Two-class telescoping on arbitrary correlated laws | 60 cases; \(q=2,\ldots,5\), \(d=2,\ldots,4\) | Exact output equality |
| Averaged logarithmic derivative (6) | 80 cases with three-atom joint field laws | All identities passed |
| Cubic expansion | Symbolic | Leading and constant coefficients, and full expansion, matched |
| Necessary flow equations | 16 three-class matrices and 12 at-most-two-class controls | All three-class systems inconsistent; all controls consistent |
| Proper-colouring formulas and admissibility | \(q=3,4,5\), \(d=2,3,4,5\) | All passed |
| Proper-colouring domination bounds | 861 rational parameter combinations | All passed |

The three-class matrices included
\[
\begin{pmatrix}
1&1&1\\
1&1&1/2\\
2&1&1
\end{pmatrix},
\qquad
\begin{pmatrix}
1&1&1\\
1&2&3\\
2&3&4
\end{pmatrix},
\]
and the three-state Potts matrices with diagonal weights \(1/2\) and \(2\). The second displayed matrix has rank two and three row classes. For all 16 three-class examples, the coefficient rank was 12 and the augmented rank was 13. These are finite exact obstructions, not numerical evidence promoted to a general proof.

I also replayed the manuscript’s `programs/check.py`. It exited successfully, and all 19 output lines matched the frozen log byte-for-byte. The replay is saved as `author_replay.txt`.

The simulation at line 228 should be described more precisely. The code uses 4,000 trajectories, \(\varepsilon=10^{-2},10^{-3},10^{-4}\), and Cauchy log-ratios clipped to \([-300,300]\). Its reference point is the output at the empirical mean endpoint parameters, not an independently computed deterministic-flow endpoint. The observed spread is consistent with square-root scaling; the simulation itself does not establish a rate or test genuinely untruncated tails. This does not affect the analytic proof.

The main attempted failure mechanisms were extreme field ratios, dependence between the two cross fields, dense countable discontinuity sets, rank-two three-class matrices, proportional columns, and unbounded continuous distances near the proper-colouring boundary. The proofs above handle each. The discrete metric remains an exception outside the theorem’s regularity hypotheses.

**Prior-work search and limitations.**

Search/audit cutoff: **2026-12-26 11:49:12 JST**, read from the system clock. No exhaustive citation search or priority conclusion is claimed.

- **DataCite, Zenodo, figshare.** Fresh DataCite API retrieval failed: the local request encountered a DNS-resolution error, and the web tool could not retrieve the API URLs. The two cited Zenodo DOI landing pages were also unavailable through the web tool. I inspected the existing cached DataCite responses instead, including searches combining external fields, belief propagation, strong spatial mixing, Weitz, multispin, self-avoiding walk trees, Potts, and universal fields. These are cached evidence, not a successful fresh API search. Targeted web searches returned no relevant figshare result.

- **Known overlapping records.** The cached metadata supports the stated limited overlap with [He, *Two obstructions to product-message representations in Potts belief propagation*](https://doi.org/10.5281/zenodo.24701498) and [DannyExperiments, *Equal belief-propagation images without universal fields*](https://doi.org/10.5281/zenodo.24722110). I also inspected the locally available source of the latter. Its scope includes proper colourings with \(q=d+1\), \(d\ge2\), as well as positive three-state antiferromagnetic Potts at degree two, for fixed fields. Line 212 should acknowledge this broader proper-colouring overlap, including \(q=3,d=2\), rather than assigning only the positive-temperature example to that record. These records do not supply the random-field, continuous-distance classification reviewed here.

- **arXiv citations.** Exact-ID and title searches located two citing papers whose relevant discussion I inspected: Chen–Liu’s [*A Spectral Local-to-Global Principle for Spin Systems on Graphs with Girth At Least Five*](https://arxiv.org/pdf/2608.25491), particularly Remark 6, and Blanca–Gheissari–Park–Zhang’s [*Rapid mixing of Potts Glauber dynamics throughout uniqueness*](https://arxiv.org/html/2610.42059v1), particularly its introductory discussion. They cite the obstruction to Weitz-style reductions and pursue different mixing arguments; the inspected passages do not provide this classification. A complete citation list was not obtained; OpenAlex retrieval was unavailable.

- **GitHub.** Global code search for the quoted arXiv identifier returned 25 matches, including listings, catalog entries, irrelevant numeric matches, and a relevant citation in `KeShih/proper-coloring-rapid-mixing`; its inspected discussion concerns pairwise interval recursions. Search for `"universal fields" Potts` returned seven catalog matches. The inspected [catalog entry Q4812](https://github.com/10m-u/open-problems-catalog/blob/main/problems/mathematics/probability-stochastic-processes-part-3.md#q4812) concerns the distinct conditional Question 3. Exact-ID code and issue searches in `the-omega-institute/trureturing` returned zero matches. Global pull-request search for the identifier returned zero matches; a Weitz search in Left to Solve pull requests returned other hard-core/ice-model tasks.

**Final disposition:** Theorem 1, Theorem 2, Lemmas 4–5, Corollary 6, and Proposition 3 are **CORRECT under their stated hypotheses**. Repair the full-support domain justification and the source/endpoint wording identified above. The unsuccessful fresh DataCite retrieval and incomplete citation coverage remain limitations of this review, not mathematical objections to the proofs.
