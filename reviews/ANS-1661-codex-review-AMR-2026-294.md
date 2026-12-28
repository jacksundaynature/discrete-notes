# Referee report on *All minimisers of the double-centred matrix problem*, an earlier draft

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of version 1 of [AMR-2026-294](../papers/double-centred-matrix/paper.md) in a separate session of the same kind of system as the author. The reviewer corrected the opening verdict from CORRECT to WRONG in §5. The draft claimed that a sufficient bound with a nonempty feasible set always exists. The revision proves that such a bound exists exactly when every border at the minimum radius in the residual subspace is optimal. Another separate OpenAI Codex session checked the repaired theorem, the repeated-eigenvalue argument and the examples. It independently reproduced the finite counts, including 414 failures among 9,172 nonunique cases. The full revision, the revised programs and the publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `661e688125e09a1c9cd7358b07cbf2a1d09ab26004c667eba2ab616f9f128001`.

CORRECT

**PROVED — CORRECT.** The compression bound, Theorems 1–4, the bordering lemma and the four-point example hold as stated. The abstract accurately describes the results for the equality question in version 1. I found no mathematical gap requiring a change. Two details worth making explicit are the treatment of a repeated eigenvalue after partial cancellation and the reason the worst-case gauge still equals the minimum at the smallest radius.

**COMPUTED — CORRECT.** My independent programs reproduced the reported counts. I also verified all nine manifest entries and reproduced all three saved outputs byte for byte.

**OPEN — Source coverage.** I verified the question in version 1. I could not independently confirm the version 2 abstract, date or extent of overlap reported at line 197.

## 1. Source, abstract and compression — CORRECT · PROVED

**Lines 7–38, 195–197 and 201.** The source asks for all parameters attaining the centred value for different unitarily invariant norms. It explicitly mentions spectral, nuclear and Ky Fan norms. The family, the formula for \(g^F\), and the qualification concerning nonzero diagonal entries of \(D\) agree with the source. The question concerns unrestricted \(g\in\mathbb R^n\). The paper answers it without adding a positive-semidefiniteness constraint. [Source, v1, equations (2) and (4)](https://arxiv.org/html/2607.09670v1) · [§4, p. 21](https://arxiv.org/pdf/2607.09670#page=21)

Write \(e=\mathbf1/\sqrt n\), \(J=I-ee^T\), \(H=e^\perp\), \(S=(D_{ij}^2)\) and \(h=g-g^F\). Expanding \(-JSJ/2\) gives \(A(g^F)\). The difference
\[
A(g)-A(g^F)=\tfrac12(\mathbf1h^T+h\mathbf1^T)
\]
has zero compression to \(H\), off-diagonal block \(v=\sqrt n\,Jh/2\) and bottom entry \(t=\mathbf1^Th\). Conversely \(h=2v/\sqrt n+t\mathbf1/n\). Thus every real symmetric border of \(C=A(g^F)|_H\) occurs exactly once.

For \(1\le i<n\), use the span of the first \(i\) right singular vectors of \(C\) in the singular-value max–min formula for \(A(g)\). On this span,
\[
\|A(g)u\|^2=\|Cu\|^2+|\langle v,u\rangle|^2
\ge s_i(C)^2\|u\|^2.
\]
The last singular value is nonnegative. Hence \(s(A(g))\ge x=(s(C),0)\) coordinatewise. Orthogonal invariance and the singular value decomposition give \(N(A)=\Phi(s(A))\). Convex combinations of a vector and its reflection in one coordinate can decrease that coordinate to any smaller absolute value. Applying this one coordinate at a time proves gauge monotonicity and the minimum \(c=\Phi(x)\). This also covers \(n=1\).

## 2. Fixed coordinates, uniqueness and affine hull — CORRECT · PROVED

**Lines 42–79, Theorem 1.** Suppose \(x_i\ge x_j\), \(i\ne j\), and \(\Phi(x+\delta e_i)=c\) for some \(\delta>0\). The pair \((x_i,x_j+\delta)\) has the same sum as \((x_i+\delta,x_j)\), with both entries between the latter pair’s endpoints. It lies on the segment joining that pair to its swap. Convexity and monotonicity give equality at \(x+\delta e_j\). Thus fixed coordinates form a prefix and ties cannot split.

If every coordinate had slack, averaging one admissible increase per coordinate would give a vector strictly above \(x\) everywhere with gauge at most \(c\). For \(x\ne0\) it dominates \((1+\epsilon)x\) for some \(\epsilon>0\), contradicting homogeneity. At \(x=0\) all coordinates are fixed.

Compression and monotonicity force \(s_i(A)=x_i\) at each fixed index. If all are fixed, the Frobenius square difference is \(2\|v\|^2+t^2=0\). If the last is free, an allowed increase there is realised by \(v=0\) and \(t>0\), since permutations preserve the gauge. This proves the uniqueness test. Every finite Schatten norm with \(1\le p<\infty\) has all coordinates fixed by strict increase of the sum of \(p\)-th powers.

For \(m<n\), set \(\tau=x_m\), \(\rho=x_{m+1}\). The tie property gives \(\tau>\rho\ge0\). The eigenspaces of \(C\) with \(|\theta|\ge\tau\) span a space \(F\) of dimension \(m\). For an orthonormal basis \(u_1,\ldots,u_m\) of \(F\),
\[
\sum_{i=1}^m x_i^2+\|P_Fv\|^2
=\sum_{j=1}^m\|Au_j\|^2
\le\sum_{i=1}^m s_i(A)^2
=\sum_{i=1}^m x_i^2.
\]
Indeed, expansion in a right singular basis gives weights in \([0,1]\) summing to \(m\), maximised in the weighted sum by filling the largest \(m\) squares first. Hence \(v\in L=H\ominus F\). The summand \(C|_F\) already supplies \(x_1,\ldots,x_m\). Any singular value of the residual block \(R\) above \(\tau\) would increase the top \(m\) sum.

For the reverse affine-hull inclusion, average the \(n-m\) individually allowed tail increases. By monotonicity there is a common admissible increase \(\eta>0\) smaller than \(\tau-\rho\). If \(v\in L\) and \(2\|v\|^2+t^2<\eta^2\), the residual perturbation has operator norm below \(\eta\). The max–min formula and triangle inequality bound each new residual singular value by its old value plus \(\eta\). The leading block stays above the tail, so the gauge remains \(c\). This gives a relative open neighbourhood in \(g^F+L+\mathbb R\mathbf1\), proving the stated affine hull and dimension \((n-1-m)+1=n-m\).

## 3. Ky Fan inequalities — CORRECT · PROVED

**Lines 81–94, Theorem 2.** An index with \(x_i\ge x_k\) belongs to some maximising \(k\)-subset, so increasing it strictly raises \(K_k\). Every smaller coordinate can increase to \(x_k\) without changing the sum. At zero cutoff all indices are fixed. At positive cutoff, Theorem 1 removes both signed eigenspaces at the cutoff together with all larger magnitudes. Conversely \(\|R\|_2\le\tau=x_k\) preserves the top sum by sorting, including when \(k\) lies strictly inside a tie.

On \(L\), both \(\tau I\pm C|_L\) are positive definite. Taking Schur complements in \(\tau I\pm R\succeq0\) gives
\[
-\tau+\sum_{|\theta|<\tau}\frac{\|v_\theta\|^2}{\tau+\theta}
\le t\le
\tau-\sum_{|\theta|<\tau}\frac{\|v_\theta\|^2}{\tau-\theta}.
\]
The endpoints are ordered exactly when
\[
\sum_{|\theta|<\tau}\frac{\|v_\theta\|^2}{\tau^2-\theta^2}\le1,
\]
by adding the two reciprocals and dividing by \(2\tau>0\). If \(L=0\) these conditions reduce to \(v=0,\ |t|\le\tau\).

The abstract’s assertion about both signs can also be tested with \(C=\mathop{\mathrm{diag}}\nolimits(4,1,-1)\). This is realised in the basis of line 167 by the hollow symmetric matrix \(S\) with first row \((0,0,3,5)\) and remaining rows \((0,0,5,3),(3,5,0,0),(5,3,0,0)\). Its three eigenvalues on \(H\) are \(-8,-2,2\). For \(K_2\), coupling with coefficient \(1\) to either signed unit eigenvalue at \(t=0\) produces a two-dimensional block of norm \((1+\sqrt5)/2>1\). The top sum rises from \(5\) to \(4+(1+\sqrt5)/2\) in both cases.

## 4. Inverse bordering and the general solution — CORRECT · PROVED

**Lines 98–114, bordering lemma.** Restricting the eigenvalue max–min formula to \(H\) gives \(\lambda_i\ge\beta_i\). The intersection of the leading \(i+1\) spectral subspace with \(H\) has dimension at least \(i\), giving \(\beta_i\ge\lambda_{i+1}\). Conversely the intervals enforce this entire alternating order. In a core eigenbasis, the Schur complement of \(uI-C\) gives
\[
\frac{\det(uI-A)}{\det(uI-C)}
=u-t-\sum_{\theta}\frac{\|v_\theta\|^2}{u-\theta}.
\]
The identity holds as a rational function, so it determines the trace difference and every squared projection length.

For sufficiency, delete adjacent equal entries of opposite types until no common factor remains. Each deletion preserves alternation, including at either end. Any repeated remaining denominator value would force a numerator entry between its copies, contradicting complete cancellation. At the \(j\)-th largest surviving pole there are \(j\) larger numerator roots and \(j-1\) larger denominator roots. Its residue is strictly negative. At a value with no remaining pole, the prescribed limit is zero. Comparing the two leading coefficients at infinity gives polynomial part \(u-t\). The resulting partial fractions therefore realise the requested characteristic polynomial for every independent choice of vectors of the prescribed lengths. This includes complete cancellation of the denominator.

At line 114, “At cancelled poles” means values where the pole disappears completely. For example, take \(\beta=(0,0)\) and \(\lambda=(1,0,-1)\). Then \(f(u)=(u^2-1)/u\), so \(w_0=1\) despite cancellation of one common zero. The border \(v=(1,0)^T,\ t=0\) has the required spectrum. The limit in line 103 and the released program both handle this case correctly. The cited construction uses the eigendirections whose multiplicities drop, consistent with the surviving poles here. [Abiad et al., Theorem 3.1 and Corollary 3.2](https://arxiv.org/pdf/2303.07949#page=5)

**Lines 116–124, Theorem 3.** The absolute-value image of each closed interlacing interval is its full interval of magnitudes, allowing an infinite upper endpoint. Nearest points to zero pick the lower endpoint on positive intervals, the upper endpoint on negative intervals and zero on intervals containing zero. This inserts one zero into the signed core spectrum, including all pre-existing zeros. Thus \(a\) is a permutation of \(x\). Every feasible \(y\) has \(\Phi(y)\ge\Phi(a)=c\), so the convex sublevel constraint forces equality. Each permitted sign choice interlaces and the lemma realises every corresponding border. Conversely any minimising border gives such a choice by taking its ordered eigenvalues and their magnitudes. For \(n=1\), \(\Phi(y)\le0\) forces \(y=0\).

## 5. Sharp radii and the single-bound test — CORRECT · PROVED

**Lines 126–155, Theorem 4.** Write \(d=n-m\) and \(f=(x_1,\ldots,x_m)\). For a residual block of norm \(r\in[\rho,\tau]\), compression gives \(s_j(R)\ge x_{m+j}\) for \(1\le j\le d\), with the appended zero understood. The first singular value is \(r\). If \(\rho>0\), choose a unit eigenvector of eigenvalue \(\sigma\rho\), \(\sigma=\pm1\). Coupling just this vector gives the block
\[
\begin{pmatrix}
\sigma\rho&\sqrt{\rho(r-\rho)}\\
\sqrt{\rho(r-\rho)}&\sigma(r-\rho)
\end{pmatrix}.
\]
Its determinant is zero and its trace is \(\sigma r\). The other eigenvalues stay in place, attaining \(p(r)\) even for repeated \(\rho\). If \(\rho=0\), use \(v=0,t=r\).

For the maximum, each increasing residual eigenvalue lies in \([b_{j-1},b_j]\) by interlacing and the norm constraint. Choosing the endpoint of greatest magnitude in each interval preserves weak order and attains all coordinatewise upper bounds simultaneously by the lemma. The outer intervals attain magnitude \(r\). For \(d=1\) the sole interval is \([-r,r]\), so the same construction works. Permutation invariance removes any need to sort \(q(r)\) before evaluating the gauge.

The delicate endpoint is \(r=\rho\). Theorem 1 supplies a simultaneous tail increase \(\eta>0\). Average all permutations of the enlarged tail, or simply use the following stronger observation. For any tail vector \(z\) with entries in \([0,\rho]\), each vector \((f,z)\) is bounded by \((f,\rho,\ldots,\rho)\). To see why the latter has cost \(c\), increase the original tail entries to \(\rho\) **only if the gauge allows it**. In fact the common small increase alone does not justify that step. For a general gauge this endpoint assertion requires a separate check.

Consider
\[
x=(4,2,0),\qquad \Phi=\max\{K_1,3K_3/5\}.
\]
Here \(c=4\), \(m=1\), \(\rho=2\), \(\tau=4\). The pair of tail entries admits a common small increase, yet
\[
\Phi(q(\rho))=\Phi(4,2,2)=24/5>4.
\]
The core \(C=\mathop{\mathrm{diag}}\nolimits(4,2)\) occurs for three points by taking \(u=(1,-1,0)^T/\sqrt2\), \(w=(1,1,-2)^T/\sqrt6\), \(B=4uu^T+2ww^T\), and \(S_{ij}=B_{ii}+B_{jj}-2B_{ij}\). Explicitly \(S_{12}=8,\ S_{13}=S_{23}=5\), with zero diagonal. The border \(v=0,t=2\) already violates equality at radius \(2\). Thus no \(r_-\) as defined exists in this example.

**Correction to the overall verdict and to this section — WRONG · PROVED.** The preceding counterexample invalidates line 155 and the unconditional definition of \(r_-\) at line 143. The fixed-radius extrema themselves are correct. The right endpoint \(r_+\) always exists since \(p(\rho)=x\). The left endpoint exists exactly when \(\Phi(q(\rho))=c\). If this fails, every \(T(r)\) with \(r\ge\rho\) contains the violating radius-\(\rho\) border, and every \(T(r)\) with \(0\le r<\rho\) is empty. There is no largest sufficient real radius in that case. If the endpoint test passes, continuity and monotonicity give the stated \(r_-\) and the sharp inclusions. In either case the minimum-cost construction attains \(r_+\), so a single bound describes the set exactly when \(\Phi(q(r_+))=c\). The Ky Fan \(m\) comparison at \(\tau\) also survives.

## 6. Four-point example — CORRECT · PROVED

**Lines 157–183.** Multiplication by the three specified vectors gives \(-8,-8,2\), and the row sum \(14\) gives \(g^F=7\mathbf1/4\). Thus \(x=(4,4,1,0)\) and the minima are \(4,8,9,9\). The cutoff \(4\) forces \(a=d=0\) and the two Schur bounds give \(b^2\le5(4-t)\) and \(b^2\le3(4+t)\). At \(b=\sqrt{15},t=1\) the residual trace is zero and determinant \(-16\). Cutoff \(1\) forces \(v=0,\ |t|\le1\), and cutoff zero forces the centre.

For the mixed norm the residual nuclear budget is \(10-8=2\). For real eigenvalues \(\alpha,\beta\), their absolute sum is \(\max(|\alpha+\beta|,|\alpha-\beta|)\). The residual trace and gap therefore give exactly line 180, and the residual operator norm is at most \(2\). The extreme costs are \(\max(4,2(8+r)/5)\) and \(\max(4,2(8+2r)/5)\), giving \(r_+=2,r_-=1\) in this example. At \(t=-1\) the eigenvalues are \(-1\pm b\). At \(t=0,b=1\) they are \((-1\pm\sqrt5)/2\), proving the stated strict separation.

## 7. Finite checks — CORRECT · COMPUTED

**Lines 185–193, `programs/` and `output/`.** I wrote `referee.py` before reading the release programs. It used integer denominator clearing for the characteristic polynomial, symmetric eigenvalues for the direct norm checks, and globally sorted integer spectra filtered by interlacing for the radius checks. I then inspected the three released programs, verified the manifest and reran their code sequentially with in-memory output comparison.

| Check | Independent result |
|---|---:|
| Alternating lists, \(1\le n\le6\), entries \(-2,\ldots,2\) | 2,576 |
| Lists with a repeated core value | 2,248 |
| Four-point grid, 693 points, \(K_1,K_2,K_3,K_4,N\) | 25, 25, 3, 1, 5 |
| Ky Fan comparisons, core sizes 0–4, entries \(-2,\ldots,2\), border entries \(-1,0,1\) | 97,698 comparisons, 3,618 equalities |
| Integer radii, core sizes 1–5, entries \(-3,\ldots,3\), all stated gauges and cutoffs | 21,344 cases, 1,791 mixed outcomes |

The determinant checks used \(n+1\) distinct integers above the entire root range. The direct norm comparisons used absolute tolerance \(10^{-9}\). For the radius checks I tested the actual minimum and maximum costs against the two formulas. The release’s \(1/20\) increment is valid because distinct integer levels differ by at least one, ties permit immediate selection of the increased coordinate, and an inactive integer-valued piece can gain at most \(5/20<1\).

**WRONG · PROVED — Interpretation of the radius checks.** The tests compare fixed-radius extrema and equality predicates. They never require that all spectra at \(\rho\) attain equality. Indeed the counterexample above belongs to the same gauge family after replacing \(3/5\) with \(2/3\) and using \(x=(5,2,0)\) with a suitably adjusted core range, or directly within the released range by taking \(x=(3,1,0)\) and \(p/q=2/3\) only if the upper cost exceeds \(3\). A direct in-range example is \(x=(3,2,0)\) and \(p/q=1/2\). Then \(c=3\), \(m=1\), and \(\Phi(3,2,2)=7/2>3\). For the program’s integer-scaled gauge these costs are \(6\) and \(7\). Both fixed-radius tests give the correct answers while the set defining \(r_-\) is empty.

The four strict controls also hold analytically. The first has a \(2\times2\) block with leading eigenvalue \(2+\sqrt5>4\) alongside another \(4\). The second requires \(16\le12\) in the lower Schur bound. The third has residual nuclear norm \(\sqrt5>2\). The fourth raises the nuclear norm from \(9\) to \(10\). All four were rejected on rerun.

## What failed

**WRONG · PROVED — Overall verdict.** The correct overall verdict is **WRONG** because Theorem 4 asserts existence of a largest sufficient radius for every nonunique minimum. Line 155 says “At \(\rho\) both equal \(c\), since even the worst residual list is bounded coordinatewise by \(\rho\) and the tail admits a common increase by Theorem 1.” A common local increase need not cover the entire tail up to \(\rho\). The counterexamples above disprove that inference. The abstract’s single-bound decision test remains valid. Line 197 should qualify the assertion about the sharp inner radius.

**COMPUTED.** My first determinant checker incorrectly required each individual rational term to be integral. I corrected it by clearing a common denominator before comparison. All reported independent runs used the corrected checker.

## What I did not check

**OPEN.** The version 2 links and indexed revision pages were inaccessible through the available web tool. I did not verify the revised abstract or date, compare the revised body, reproduce the historical searches at line 199, or audit the source paper’s numerical tables. I checked the referenced bordering result and the [gauge-ball abstract](https://www.sciencedirect.com/science/article/pii/0024379594905002). I did not run the shell wrapper in the read-only release directory. I verified its manifest and program outputs separately.
