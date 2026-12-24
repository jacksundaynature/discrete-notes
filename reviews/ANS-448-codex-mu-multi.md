# Referee report on REQ-448

**Lemma 4 and all three conclusions of Theorem D are CORRECT, with the multi-cycle insertion argument supplied below. Proposition G is CORRECT:** an independent exact implementation certifies all twelve rotations. **Corollary H is CORRECT under the dependencies listed below.**

One reported numerical bound is **WRONG**: the largest saved contracting coefficient sum slightly exceeds \(0.99995\). It remains strictly below \(1\), so this does not affect any theorem.

Line references concern the frozen files. Algebraic identities and certificate inequalities below are **proved or exactly certified**. Decimal upper bounds are rounded outwards.

| Location | Verdict | Finding |
|---|---|---|
| `PAPER2.md:63–70`, multi-cycle Lemma 4 | **CORRECT** | Uniformity holds without lower bounds on individual block proportions. |
| `MULTI.md:11,15`; `PAPER2.md:87,91–92`, D(1) | **CORRECT** | Selecting a visited cycle with least variance rate gives the required upper bound. |
| `MULTI.md:12,16`; `PAPER2.md:88,94`, D(2) | **GAP, repaired below** | The reference to the one-cycle insertion argument needs sufficiently long padding to exclude every other critical cycle. |
| `MULTI.md:13,17`; `PAPER2.md:89,96`, D(3) | **CORRECT** | Nonattainment gives a strict gap for each fixed finite collection of endpoint pairs. |
| `PERIOD12.md:8–15`; `PAPER2.md:151–154`, Proposition G | **CORRECT** | All four certificates and all 36 comparison inequalities pass independent exact verification. |
| `PERIOD12.md:11`, “coefficient sum \(\le0.99995\)” | **WRONG** | Replace by the exact maximum below, or by \(<0.999951\). |
| `PAPER2.md:168–170`, Corollary H | **CORRECT, conditional** | Its precise dependencies are given below. |
| `PAPER2.md:170`, “a shift only permutes the coordinates” | **WRONG literally for the displayed \(\widetilde A\) matrices** | A positive diagonal rescaling is also needed. The certificate-transfer conclusion remains correct. |

## 1. Multi-cycle Lemma 4

Use the normalization of `PAPER2.md`. Write
\[
P_j(t)=\widetilde A_{v_j}(t),\qquad
P_j(\tau)^r\longrightarrow y_j\ell_j,\qquad \ell_jy_j=1.
\]

The restriction of \(P_j(t)\) to the positions carrying the final letter of \(v_j\) is positive for real \(t>0\). Thus its Perron eigenvalue is simple and has an analytic projection near \(\tau\).

For
\[
U=u_0v_{j_1}^{r_1}u_1\cdots v_{j_k}^{r_k}u_k,
\qquad R=\sum_i r_i,\qquad \min_i r_i\to\infty,
\]
the product of Perron projections has amplitude
\[
a_0=
\alpha_{j_1}(u_0)
\prod_{i=1}^{k-1}g_{j_i j_{i+1}}(u_i)
\beta_{j_k}(u_k).
\]
This order agrees with the reversed matrix-product convention.

The positivity of the variance follows from
\[
P_j(t)=H_j(t)(1-t)^{-|v_j|}.
\]
The polynomial matrix \(H_j\) has nonnegative coefficients, and its logarithmic spectral radius is convex in \(\log t\). Consequently
\[
\nu_j>0,\qquad
\sigma_j^2\ge \frac{|v_j|\tau}{(1-\tau)^2}>0.
\]

For the uniform coefficient estimate, put
\[
c(\varphi)=\frac{1-\tau}{|1-\tau e^{i\varphi}|}.
\]
Entrywise,
\[
|\widetilde A_a(\tau e^{i\varphi})|
=c(\varphi)\widetilde A_a(\tau).
\]
Certificate (P) bounds all products at \(\tau\). Therefore the coefficient integrand is bounded by a constant times \(c(\varphi)^{|U|}\). Since \(|U|\asymp R\), this gives an integrable Gaussian bound after setting \(z=\varphi\sqrt R\), and exponential decay away from \(\varphi=0\).

For fixed \(z\), analytic spectral decomposition gives
\[
\prod_i\lambda_{j_i}(\tau e^{i\varphi})^{r_i}
=
\exp\!\left(
iN\varphi-\frac{\Sigma\varphi^2}{2}
+O(R|\varphi|^3)
\right),
\]
where
\[
N=\sum_i r_i\nu_{j_i},\qquad
\Sigma=\sum_i r_i\sigma_{j_i}^2.
\]
Every spectral remainder tends to zero because its corresponding \(r_i\to\infty\). This requires no positive lower bound on \(r_i/R\). Moreover, \(\Sigma/R\) stays between two positive constants.

Dominated convergence, applied to the difference from the corresponding Gaussian integrand, now gives
\[
\tau^m\operatorname{occ}(U,w^m)
=
\frac{a_0}{\sqrt{2\pi\Sigma}}
\exp\!\left(-\frac{(m-N)^2}{2\Sigma}\right)
+o(R^{-1/2}),
\]
uniformly in the integer \(m\): the remaining \(m\)-dependent Fourier factor has modulus \(1\).

The final off-centre assertion is also correct. When \(R\asymp m\), it follows from this uniform formula. When \(R=o(m)\), evaluation at a fixed nearby \(t_+>\tau\) gives exponential decay relative to \(\tau^{-m}\). When \(R/m\to\infty\), eventually \(|U|>pm\), so there are no occurrences. Passing to subsequences covers the general case.

## 2. Theorem D

### D(1): the leading constant

Certificate (P) makes all products bounded, so \(A_j,B_j,G_{ij}\) are finite. The endpoint suprema are positive.

By Theorem A, any sequence of maximizing words has a subsequence with fixed connectors and finitely many diverging critical blocks. Along such a sequence, \(R\asymp m\). The lower bound for \(M(w^m)\), together with Lemma 4, forces
\[
m-N=O(\sqrt m).
\]

Choose a visited cycle \(j\) minimizing \(V_j\). Then
\[
\Sigma=\sum_i r_i\nu_{j_i}V_{j_i}\ge V_jN.
\]

The scalar amplitude before the selected block is a limit of quantities \(\alpha_j(q)\) for finite words \(q\), obtained by replacing preceding projections by long finite powers. Hence it is at most \(A_j\). The corresponding amplitude after the block is at most \(B_j\). Thus
\[
a_0\le A_jB_j
\]
and
\[
\limsup \sqrt{2\pi m}\,\tau^m\operatorname{occ}(U,w^m)
\le \frac{A_jB_j}{\sqrt{V_j}}
=C_j\le C.
\]

This is the required least-variance argument. The relevant proportions are
\[
\frac{r_i\nu_{j_i}}{N},
\]
the fractions of mean displacement. If the “length proportions” in `MULTI.md:15` refer to output-pattern letter counts, that wording should be replaced by these proportions.

Conversely, choose fixed \(u,u'\) with
\[
\alpha_j(u)\beta_j(u')
\]
arbitrarily close to \(A_jB_j\), and choose \(r\) nearest to \(m/\nu_j\). Lemma 4 gives the corresponding lower limit arbitrarily close to \(C_j\). Therefore
\[
\boxed{\sqrt{2\pi m}\,\tau^mM(w^m)\longrightarrow \max_j C_j.}
\]

### D(2): strict loss through other cycles

The bridge estimate in `PAPER2.md:94` is valid even when other critical blocks intervene.

If cycle \(i\) occurs before the selected cycle \(j\), split the prefix amplitude at that occurrence of \(i\). Its first factor is at most \(A_i\). Its remaining factor is a limit of
\[
\ell_j\widetilde A_qy_i
\]
for finite bridge words \(q\), and is therefore at most \(G_{ij}\). The prefix amplitude is at most \(A_iG_{ij}\). The suffix bound \(G_{ji}B_i\) follows identically.

The remaining assertion needs the following multi-cycle version of the insertion estimate:
\[
\boxed{\ell_j\widetilde A_uy_j\le\theta
\quad\text{if }u\notin\{v_j^r:r\ge0\}.}
\]

To prove it, choose \(R\) sufficiently large. Primitivity implies that \(v_juv_j\) is not a factor of \(v_j^\infty\). For every \(i\ne j\), Fine–Wilf and the distinct cyclic classes imply that a sufficiently long \(v_j^R\) is not a factor of \(v_i^\infty\). Thus
\[
v_j^Ruv_j^R
\]
is not a factor of any advertised critical periodic word.

The word \((v_j^{2R}u)^s\) contains \(s-1\) disjoint such segments. Each forces a noncycle step, so the certificate gives
\[
\rho(\widetilde A_uP_j^{2R})\le\theta.
\]
Letting \(R\to\infty\) proves the boxed estimate.

Now D(1) forces the selected least-variance cycle to be the unique member \(j\) of \(J\). Either another cycle occurs, causing one of the stipulated strict losses, or a nonpower connector separates two \(j\)-blocks, causing the factor \(\theta<1\). Both contradict maximality.

The usual subsequence contradiction therefore leaves one \(j\)-block and bounded endpoints. Enlarging the repeated word to a fixed power of \(v_j\), as in Theorem B, gives the original endpoint bounds of Conjecture 5.5.

**The gap in the cited insertion argument is repaired.**

### D(3): unattained endpoint suprema

Fix \(v\) and an endpoint bound \(B\).

If the primitive root of \(v\) is a cyclic shift of a critical cycle \(v_j\), bounded phase adjustments convert these templates into finitely many families
\[
q\,v_j^r\,q'.
\]
For \(j\in J\), nonattainment of at least one endpoint supremum gives
\[
\alpha_j(q)\beta_j(q')<A_jB_j
\]
for every such pair. The finite maximum remains strictly smaller. Lemma 4 therefore gives a leading constant below \(C\). If \(j\notin J\), the bound \(C_j<C\) suffices.

For any other primitive root, bounded-length segments force escapes uniformly, giving spectral radius strictly below \(1\) at \(\tau\). Continuity permits coefficient bounds at a nearby \(t_+>\tau\), uniformly over the exponent. These templates are exponentially inferior.

This proves the stated quantifiers, with the threshold allowed to depend on \(v,B\).

## 3. Independent exact verification of Proposition G

I wrote `independent12.py`. It imports none of the supplied Python programs and ignores the approximate root seed in `cert12.json`.

The spectral construction is independent of the supplied Hilbert-distance enclosure:

1. Reconstruct the transfer matrices directly from equation (1).
2. Factor each cycle product through a three-dimensional image.
3. Derive adjugate polynomial eigenvectors.
4. Check their eigenvector identities exactly modulo
   \[
   F(t)=t^5-185t^4+12964t^3+1748t^2+161t-1.
   \]
5. Isolate its root in \((58/10000,59/10000)\) to width below \(2^{-240}\).
6. Evaluate with outward-rounded dyadic intervals of denominator \(2^{300}\).

Both full reduced characteristic polynomials agree exactly. Positivity identifies the enclosed eigenvectors as Perron eigenvectors; they are normalized by
\[
\mathbf1^{\mathsf T}y_j=1,\qquad \ell_jy_j=1.
\]
Together with the certificate, this identifies the root as the critical point.

The standalone verifier uses only the standard library. `derive12.py` uses exact symbolic arithmetic to generate the polynomial data; the standalone verifier checks the resulting eigenvector identities itself.

### Certificate results

| Certificate | Side | Vertices | Contracting edges |
|---|---|---:|---:|
| 0 | Left | 21 | 32 |
| 1 | Left | 20 | 30 |
| 2 | Right | 26 | 42 |
| 3 | Right | 26 | 42 |

All **146** contracting edges pass componentwise domination, nonnegative-coefficient, strict-contraction, and complete edge-coverage checks.

The largest saved coefficient sum is exactly
\[
\boxed{\frac{1125843639981257}{1125899906842624}<0.999951.}
\]
It is greater than \(0.99995\), disproving that literal bound in `PERIOD12.md:11`.

For rotations, the checker uses
\[
e(k)=e_{(k-1)\bmod12},\qquad
b(k)_r=
\begin{cases}
\tau,&k>0,\ r\ge k,\\
1,&\text{otherwise},
\end{cases}
\]
with zero-based indices. The common terminal factor \((1-\tau)^{-1}\) cancels from the comparisons.

The following are **outward-rounded certified upper bounds**, with \(i=1-J\):

| Rotation | Dominant cycle | \(A_iB_i/(A_JB_J)\) | \(A_iG_{iJ}/A_J\) | \(G_{Ji}B_i/B_J\) |
|---:|---|---:|---:|---:|
| 0 | 00111 | 0.96701793 | 0.96556677 | 0.96701793 |
| 1 | 00011 | 0.97861282 | 0.97861282 | 0.96556677 |
| 2 | 00111 | 0.96685517 | 0.96685517 | 0.96556677 |
| 3 | 00011 | 0.96561505 | 0.96561505 | 0.96556677 |
| 4 | 00011 | 0.97364335 | 0.96556677 | 0.97364335 |
| 5 | 00011 | 0.99139829 | 0.96556677 | 0.99139829 |
| 6 | 00011 | 0.96701771 | 0.96556677 | 0.96701771 |
| 7 | 00111 | 0.97861260 | 0.97861260 | 0.96556677 |
| 8 | 00011 | 0.96685539 | 0.96685539 | 0.96556677 |
| 9 | 00111 | 0.96561505 | 0.96561505 | 0.96556677 |
| 10 | 00111 | 0.97364357 | 0.96556677 | 0.97364357 |
| 11 | 00111 | 0.99139852 | 0.96556677 | 0.99139852 |

Thus every ratio is strictly below \(0.99140\), and the minimum certified relative margin exceeds \(0.00860=0.860\%\). The printed five-decimal table should use outward rounding if its entries carry “\(\le\)” signs.

Complementation shifts this word by six positions and interchanges the cycle classes, proving equality of their analytic Perron eigenvalues and hence their \(\nu_j,\sigma_j^2,V_j\). Theorem D(2) therefore applies to every rotation. Reversal and complementation preserve occurrence counts.

### Controls and finite checks

- **Independent broken control:** replacing the first left contracting combination by zero was rejected for failed componentwise domination.
- **Finite exact check:** direct subsequence DP, the ordinary transfer formula, and the rotated-endpoint formula agreed in **3,780 cases**: twelve rotations, \(m=0,\ldots,4\), and every binary pattern of lengths \(0,\ldots,5\).
- The supplied `verify12.py --controls` also completed successfully and rejected all seven supplied mutations.
- Both behavioral tests in `test_independent.py` passed.

These finite checks supplement the exact certificate proof.

## 4. Corollary H: precise dependencies

For the written scope \(|w|\le13\), Corollary H depends on:

1. **The corrected labelled certificate (P), Theorem A, and Theorem B**, including the uniform local-limit argument.
2. **Complete orbit enumeration:** there are 457 primitive binary classes of lengths 2 through 13 under rotation, reversal, and complementation.
3. **The 455 specific one-cycle certificates**, rigorously verified by the repaired checker and replay recorded in ANS-438. I did not rerun that collection here.
4. **Proposition G**, using Theorem D and the exact period-12 certificates verified here.
5. **Theorem E for all rotations of \(0001011\)**, as reviewed in ANS-445. Its second-order calculation was not repeated here.
6. **The elementary symmetry and power reductions.**

I independently reproduced the orbit counts
\[
1,1,2,3,5,8,14,21,39,62,112,189,
\]
whose sum is \(457\).

The coordinate explanation in `PAPER2.md:170` needs correction. Rotation is a permutation conjugacy for the original \(x\)-weighted matrices. For the displayed \(\widetilde A\) matrices, it is a **positive monomial conjugacy**, combining a permutation with diagonal rescaling. Applying that conjugacy to the certificate vectors preserves all coefficient sums and cycle labels. Hence the claimed transfer of Theorem B is valid.

If \(w=z^d\), success for \(z\) implies success for \(w\), since \(w^m=z^{dm}\). Constant words have pure-power maximizing subsequences. No nontrivial power of the exceptional length-seven word has length at most thirteen.

Under these dependencies, **the only failures in the stated range are \(0001011\) and its rotations, reversals, and complements**. No unresolved gap remains in this implication.

## 5. Verification record

The working folder contains `independent12.py`, `spectral_polynomials.json`, `derive12.py`, `census_small.py`, `test_independent.py`, and their verification logs.

A supplemental `py_compile` invocation was blocked because Python attempted to write its cache outside the permitted working folder. That line was stopped without a workaround. Actual execution of the independent verifier and its tests succeeded.

Final verification checkpoint: **2026-12-24 10:45:38 JST**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about working notes (`MULTI.md`, `PERIOD12.md`) and a draft (`PAPER2.md`) of [AMR-2026-026](../papers/most-frequent-subsequences-short-periods/paper.md); they are not included. Lemma 4, Theorem D, Proposition G and Corollary H have the same names in the paper; Corollary H of the draft was for length at most 13. The insertion estimate that the report supplies for several cycles is Lemma 4a of the paper. The bound 0.99995 that the report calls wrong is not in the paper, and the sentence about cyclic shifts was corrected. The programs `independent12.py` and `derive12.py` and the file `spectral_polynomials.json` are included in [`period12/codex`](../papers/most-frequent-subsequences-short-periods/period12/codex/independent12.py); only the path of the input file was changed. The other programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `ab691a9a2ddf5bbad7039e6ab1e3b19985586ba7d11c464ccaae72cc9db48059`.
