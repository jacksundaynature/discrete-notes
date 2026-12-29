# Referee report on *Generation sizes do not determine fractional isomorphism*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-382](../papers/generation-sizes/paper.md), version 1, in a separate session of the same kind of system as the author of the verified draft. Another OpenAI Codex session checked the sources and overlap with earlier work. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-382. OpenAI Codex then checked the argument and corrected the examples and wrote the proof, programs and text. Anthropic Claude commissioned the work. The referee checked the projection construction and countable-type argument. The overlap reviewer checked the recursion and the separating event. No proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `75c4179f40a5df1d66ce1b45be178daed0aad94b1d1cc7924592878a05c6a8bc`.

CORRECT

**PROVED — CORRECT.** Theorem 1 answers the first question in §7.2 of the cited source in the negative. The two processes have the same joint law at every depth, while a depth-two tree event has strictly different probabilities for every \(\lambda>0\). Theorem 2 is also correct. Countability on one side suffices, even when the other model has an arbitrary standard Borel type space.

**COMPUTED — CORRECT.** Independent rational calculations reproduced all 247 vanishing coefficients for the positive pair, both sets of 169 vanishing coefficients for the auxiliary examples, the separating event coefficients, and both failed controls. An independent numerical calculation reproduced the five sets of 18 generating-function comparisons and the reported probability gaps.

**OPEN — CORRECT scope.** The arguments leave the symmetric case and the separate branching-process question concerning Theorem 6.1 undecided.

Line numbers below refer to the reviewed release, with blank lines counted.

## 1. PROVED — CORRECT. Source, definitions and generating functions

**`paper.md`, lines 9, 13–23, 122 and 130.** I compared the question with Hladký, Hng and Limbach, version 3. Section 7.2 defines a stochastic process indexed by all nonnegative integers and asks for the converse for bounded-degree akernels. Section 1.1 explicitly allows asymmetry and uses the first coordinate for the parent. Theorem 1.5 concerns untyped rooted trees, with equality tested at every finite radius. Equations (13)–(14) and Definition 2.3 give the retained labels, appended row measures and equality of their sequence laws used in the report. The quotation at line 15 agrees with the source. The last question of §7.2 concerns a different tree model. [Source, pp. 4–5](https://arxiv.org/pdf/2408.02528v3#page=4) · [Iterated degrees, pp. 13–14](https://arxiv.org/pdf/2408.02528v3#page=13) · [Questions, p. 43](https://arxiv.org/pdf/2408.02528v3#page=43)

A null set of exceptional rows can be zeroed because the root avoids it almost surely and every offspring intensity is absolutely continuous with respect to the type measure. Each generation is almost surely finite by induction from the finite row masses.

For \(d(x)>0\), condition on \(n\) children. Their independent contributions to the generating function have common mean \(s\int G_y(\mathbf t)K_x(dy)/d(x)\). Summing the Poisson series gives

\[
G_x(s,\mathbf t)=
\exp\!\left[-d(x)+s\int G_y(\mathbf t)K_x(dy)\right].
\]

For \(d(x)=0\) both sides equal one. Averaging and extracting power-series coefficients determines each finite joint law. These laws determine the process on the countable product space. This verifies the quantifier in the abstract.

## 2. PROVED — CORRECT. Mixing densities and projection identity

**`paper.md`, lines 27–46.** Put \(u(t)=t^2(1-t)^2\), \(g=u(a)u(b)u(c)\), \(L=\partial_b^2-\partial_a\partial_c\), and \(\Delta=Lg\) on the unit cube \(Q\). For \(F\in C^2(Q)\), integrating twice in \(b\) and once each in \(a,c\) gives

\[
\int_Q\Delta F=\int_Q g LF.
\]

The pure derivative uses both \(u=u'=0\) at the endpoints. The mixed derivative uses \(u=0\) at the endpoints of each of its two variables. Also \(\int_0^1u=1/30\). Thus \(\int_Q\Delta=0\) and \(\int_Qg=30^{-3}\).

Since \(u'=2t(1-t)(1-2t)\) and \(u''=2-12t+12t^2\),

\[
|\Delta|\le 2(1/16)^2+(1/2)^2/16=3/128.
\]

Both densities are positive and normalized. For any \(v\in\mathbb R^3\),

\[
\int_Q \Delta(x)e^{v\cdot x}\,dx
=(v_2^2-v_1v_3)\int_Qg(x)e^{v\cdot x}\,dx.
\]

The last integral is strictly positive. In particular \(v=h(1,z,z^2)\) gives equality for every real \(h,z\), including zero. The cited Theorem 3.5 concerns equality of projections on a projective hypersurface. Its mutually singular examples are a separate construction. The report's explicit densities establish the required identity directly. [Cuesta-Albertos, Fraiman and Ransford, Theorem 3.5](https://personales.unican.es/cuestaj/CramerWold.pdf#page=5)

## 3. PROVED — CORRECT. The uniformly positive counterexample

### Construction and bounds

**`paper.md`, lines 50–58.** Give each of four uniform intervals \(I_1,\ldots,I_4\) and the cube \(Q\) mass \(1/5\). Use conditional cube densities \(1\) and \(1+\Delta\). Interval \(j\) has constant row \(j\lambda\). The cube row, in block order \(I_1,I_2,I_3,I_4,Q\), is

\[
\lambda(2-a,\ 2+a-b,\ 2+b-c,\ 2+c,\ 2).
\]

All five multipliers lie in \([1,3]\) and sum to ten. Hence the cube degree is \(2\lambda\), and the full range lies in \([\lambda,4\lambda]\). The rows on \(I_1\times I_2\) and \(I_2\times I_1\) establish asymmetry on positive measure sets.

For a common uniform realization, sample \(a\) by its marginal quantile, \(b\) by its conditional quantile given \(a\), and \(c\) by its conditional quantile given \(a,b\). The continuous strictly positive densities give continuous strictly increasing distribution functions in the sampled coordinate and measurable inverses. If \(T_*\nu=\mu\), then for every measurable \(C\),

\[
\int_{T^{-1}C} A(Tx,Ty)\,d\nu(y)=K_{Tx}(C).
\]

This proves the claimed transport for every generation.

### Joint law at all depths

**`paper.md`, lines 60–73.** Induct simultaneously on equality of the cube averages and the global averages for every argument list of a given length. Both equal one at length zero. For a tail \(\mathbf t\), the interval values are \(z^j\), where \(z=1\) for the empty tail and otherwise

\[
z=\exp\{\lambda(t_1M(t_2,\ldots)-1)\}.
\]

Write \(B\) for the common cube average on the tail. Substitution of the five row entries gives the cube exponent

\[
-2\lambda+\frac{2s\lambda}{5}
 \left(B+\sum_{j=1}^4z^j\right)
+\frac{s\lambda}{5}z(z-1)(a+bz+cz^2).
\]

Its first two terms are common by induction. The last term has precisely the direction from §2, so the new cube averages coincide. The new interval values use the common \(M(\mathbf t)\), proving the global step. This includes returns to the cube, an empty tail, and arguments equal to one. It works separately for every positive \(\lambda\) with the same underlying pair of row multipliers and mixing laws.

### Separating event and iterated degree

**`paper.md`, lines 75–96.** Let \(E\) require two children with one child each, with no restriction beyond distance two. Set \(r=e^{-\lambda}\), \(p_j=j\lambda r^j\), and \(v_i=p_{i+1}-p_i\) for \(1\le i\le3\). A cube child has success probability \(p_2\). A cube root has successful-child intensity

\[
m=\frac{\lambda}{5}\left(2\sum_{j=1}^4p_j+2p_2+av_1+bv_2+cv_3\right).
\]

Independent Poisson counts of successes and failures give \(e^{-2\lambda}m^2/2\) for two successes and zero failures. Interval roots have common conditional probabilities because the target degree distribution is the same. Now

\[
L(m^2/2)=(\lambda/5)^2(v_2^2-v_1v_3),
\qquad
v_2^2-v_1v_3
=\lambda^2r^4\big[(3r-2)^2-(2r-1)(4r-3)\big]
=\lambda^2r^4(1-r)^2.
\]

Including the root cube mass gives

\[
\boxed{\Pr_1(E)-\Pr_0(E)
=\frac{\lambda^4e^{-6\lambda}(1-e^{-\lambda})^2}
{125\cdot30^3}>0.}
\]

The second label also separates the models directly. Only \(I_3\) has degree \(3\lambda\). The cube intensity into that degree is \(\lambda(2+b-c)/5\). Applying \(L\) to \((2+b-c)^2\) gives \(2\), so the unconditional second-moment increase is \(2\lambda^2/(125\cdot30^3)\). This argument needs only Definition 2.3.

### Extinction and survival

**`paper.md`, line 98.** At \(\lambda=1/4\) the values lie in \([1/4,1]\). Adding independent offspring to bring each mean to one gives domination by a critical Poisson branching process. For \(\lambda>1\), thinning each row to mass \(\lambda\) gives a supercritical single-type population inside the process. For Poisson mean \(m\), iteration of \(f(s)=e^{m(s-1)}\) from zero converges to the smallest fixed point. At \(m=1\), strict convexity gives \(f(s)>s\) below one. At \(m>1\), \(f(0)>0\) and \(f(s)<s\) just below one, giving a fixed point below one. Both stated comparisons follow.

## 4. PROVED — CORRECT. One countable model suffices

**`paper.md`, lines 102–104.** For each \(k\), \(H_k(x;\mathbf t)\) is the generating series of the finite measure obtained by integrating the conditional generation-count law against \(K_x\). Its coefficients are measurable and nonnegative, with sum \(d(x)\le D\). The series converges locally uniformly on the open complex unit polydisc, giving real analyticity in the interior. Its all-ones limit is \(d(x)\). For a countable step partition, the recursion makes each \(G_x\), hence each \(H_k\), constant almost everywhere on each block. Countably many null exceptions can be discarded simultaneously.

**Mixture lemma, lines 106–108.** For fixed \(\mathbf t\), the two pushforwards on \([0,D]\) have identical entire Laplace transforms by equality on an interval. All moments, including total masses, agree. Polynomial approximation gives equality of the finite measures. This settles \(k=0\), including zero total mass.

For \(k>0\), let \(f_i\) be the distinct functions on a countable full-measure list for the first family. At each \(\mathbf t\) the second family takes values in \(\{f_i(\mathbf t)\}\) almost everywhere. Joint measurability follows from the series, or from parameter measurability and continuity in \(\mathbf t\). Fubini gives, for almost every second parameter, agreement with some list value at almost every point, with the index initially allowed to vary.

A nonzero real analytic function on the open cube has a null zero set. In dimension one this follows from isolated zeros. In higher dimensions choose a last-coordinate value for which the slice is nonzero somewhere. By induction its zero set in the first coordinates is null. For every first-coordinate tuple outside that set, the last-coordinate function is nonzero at the chosen value and has a null zero set. Fubini finishes the induction. Thus a function distinct from every \(f_i\) can match the list only on a countable union of null sets. Almost surely there is an identical match. Each match is measurable by equality on a countable dense set. Choosing one interior point outside all pairwise collision sets recovers each individual mass, including at nonisolated values. This proves the lemma without assuming countability of the second family.

**Root recovery, line 110.** At fixed \(k\), equality of the process gives equality of the mixtures of \(e^{sH_k}\) against \(e^{-d}\mu\). Each recovered function \(f\) has a well-defined degree \(d_f\) by its all-ones limit. Multiplying its weighted mass by \(e^{d_f}\) recovers its original mass. The weight is strictly positive, and the intersection of the full-measure sets over \(k\) still has full measure. Every row assigns zero intensity to its complement, including rows of individual starting types used in the induction.

**Child recovery and induction, lines 112–118.** For \(k=0\), the degree determines the Poisson star. For \(k\ge1\), equal \(H_k\) at two starting types gives equal transforms

\[
\int e^{sH_{k-1}(y;\mathbf t)}e^{-d(y)}K_x(dy).
\]

The previous full-measure restriction puts both child measures on the common countable function list. The lemma and the factor \(e^{d_f}\) recover the same intensity \(\alpha_f\) for each child function. By induction write \(P_f(T)\) for its conditional depth-\(k\) tree probabilities. The numbers of children with respective shapes \(T\) are independent Poisson variables of means \(\sum_f\alpha_f P_f(T)\), by independent marking. Their sum has finite mean \(\sum_f\alpha_f=d(x)\), so this specifies a finite multiset almost surely, including the empty multiset when the degree is zero. This determines the depth-\(k+1\) law. Averaging over the common root function distribution and invoking Theorem 1.5 proves the claim. [Hladký, Hng and Limbach, Theorem 1.5](https://arxiv.org/pdf/2408.02528v3#page=5)

## 5. PROVED — CORRECT. Auxiliary examples

**`README.md`, lines 18–26.** For \(\ell=0,1\), take \(t=1/4,1/8\) respectively. Give the cube and three intervals equal mass. The cube sends means \(t(\ell+x_j)\) to intervals \(j=0,1,2\) and zero to itself. Interval \(j\) sends mean \((j+\ell)\lambda\) to interval zero. The corresponding akernel values are four times these means on the indicated blocks, with all other entries zero.

The extrema of \(u'\) give \(\lvert u'\rvert\le1/(6\sqrt3)\). Hence

\[
|\Delta|\le 2/256+1/(108\cdot16)=29/3456,
\qquad 50e^{3/4}(29/3456)<1.
\]

The tilted density \(1+\epsilon e^{t(a+b+c)}\Delta\) is positive for \(|\epsilon|\le50\) and normalized by the direction \((1,1,1)\). For tail interval values \(z^{j+\ell}\), multiplying the cube generating function by the density difference leaves a coordinate-independent factor times \(\Delta e^{stz^\ell(a+bz+cz^2)}\). This integrates to zero, including the empty tail.

For the entire five-vertex tree, a successful child has probability \(q_j=(j+\ell)\lambda e^{-(j+2\ell)\lambda}\). The density tilt cancels the variable part of the root zero factor. Applying \(L\) to the half-square of the successful intensity gives \(t^2(q_1^2-q_0q_2)\). Since \((1+\ell)^2-\ell(2+\ell)=1\), the difference is

\[
\frac{\epsilon t^2e^{-3t\ell}\lambda^2e^{-2(1+2\ell)\lambda}}{4\cdot30^3}.
\]

Dropping the leaf requirement multiplies this by \(e^{2\ell\lambda}\). The sign and zero-perturbation statements follow. At \(\ell=1,\lambda=1/12\), the maximum interval and cube kernel values are both one, giving extinction by the upper comparison above. For the shifted model at \(\lambda>1\), a root in interval zero already gives positive survival probability.

## 6. COMPUTED — CORRECT. Exact and numerical checks

**`paper.md`, lines 124–126, `README.md`, lines 9–14, `counts.py`, lines 8–85, and `integrate.py`, lines 6–115.** I ran the two supplied programs sequentially with assertions enabled. Both exited successfully and their printed results agreed with the supplied outputs. I independently verified all seven SHA-256 entries.

My rational program `verify.py` enumerated unordered block multiplicities \(v\) with \(\sum v_i=n\), weighted each by \(n!/\prod v_i!\), and grouped them by \(h=\sum d_i v_i\), where \(d_i\) are degree multipliers. I integrated row products recursively by removing one factor at a time and evaluating monomial moments of \(u,u',u''\) as rational numbers. For the two-child event I multiplied by \(\prod d_i^{v_i}/2\).

| Model | Zero coefficients for \(0\le n\le12\) | Nonzero event coefficients multiplied by \(30^3\) |
|---|---:|---|
| Terminal | 169 | \(h=2\) gives \(1\) |
| Shifted | 169 | \(h=4\) gives \(1\) |
| Positive | 247 | \(h=4,5,6\) give \(1,-2,1\) |

The positive case has all \(h=n,\ldots,4n\), hence \(\sum_{n=0}^{12}(3n+1)=247\). Conditional on the blocks, the sum of the independent grandchildren counts has law \(\mathop{\mathrm{Poi}}\nolimits(h\lambda)\). The common positive-model factor is \(e^{-2\lambda}(\lambda/5)^n/(5n!)\), including the cube mass. For \(E\), the displayed event coefficients already include \(1/2!\), and the remaining factor is \(e^{-2\lambda}(\lambda/5)^2\lambda^2/5\) with weights \(e^{-h\lambda}\). This recovers the proved gap.

Changing multiplier four to five gave \((-2,4,-2)/30^3\) at \(h=5,6,7\) for \(n=2\). Changing the cross-term sign gave \((2,-4,2)/30^3\) at \(h=4,5,6\). Both vanish through \(n=1\). For \(n=2\), taking zero grandchildren gives respectively a negative and a positive nonzero difference for every \(\lambda>0\), since the weighted sums contain \((1-e^{-\lambda})^2\).

My second program `transform.py` used 60-digit decimal arithmetic. I integrated each exponential against \(1,u,u',u''\) separately using 70 Taylor terms and combined the three one-dimensional integrals. I recomputed each model's recursion independently and integrated the event quadratic by raw moments. For depths 1–6 I used prefixes of \((0.2,0.9,0.7,0.3,0.6,0.4)\), its reversal, and the constant list \(0.8\). All 90 pairs agreed to the working precision.

| Model | \(\lambda\) | Depth-two event gap | Entire five-vertex tree gap |
|---|---:|---:|---:|
| Terminal | \(1/8\) | \(7.0421077752\,10^{-9}\) | \(7.0421077752\,10^{-9}\) |
| Shifted | \(1/12\) | \(4.9477588059\,10^{-10}\) | \(4.1881874084\,10^{-10}\) |
| Shifted | \(2\) | \(1.3342584930\,10^{-10}\) | \(2.4437796742\,10^{-12}\) |
| Positive | \(1/4\) | \(1.2636060746\,10^{-11}\) | — |
| Positive | \(2\) | \(2.1777493759\,10^{-11}\) | — |

At \(\lambda=1\) and arguments \((0.8,0.4)\), the altered degree and altered sign gave signed discrepancies \(-3.8355371750\,10^{-10}\) and \(1.4245556749\,10^{-9}\), respectively. Both exceed the stated absolute threshold. The finite computations support exactly the ranges described in §5.

## What failed

**COMPUTED.** Both deliberate alterations failed the equality tests at two children. I found no failed assertion in the supplied programs and no mathematical gap or counterexample to either theorem.

**PROVED — CORRECT with a wording clarification.** At `paper.md` line 124, “after removing the common factors” could be made explicit by displaying the event factor given above. The preceding count formula places \(1/n!\) outside its coefficients, whereas the ordered-pair event calculation includes \(1/2!\) inside them. `README.md` line 11 and `counts.py` lines 54–61 use the correct convention.

## What I did not check

**OPEN.** I did not resolve the symmetric case or the process version of Theorem 6.1. I checked the relevant source statements and definitions without independently reproving the source's general tree-law equivalence or the general projection theorem. I did not audit the historical search account, unavailable starting materials, or external experiments described in the README. I verified the hashes and ran the programs individually without testing the shell wrapper across platforms or Python versions. I did not certify floating-point error bounds or perform a formal proof check.
