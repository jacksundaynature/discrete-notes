# Referee report on *The maximal entropy random walk on the Erdős–Rényi giant has no local limit*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-389](../papers/giant-entropy/paper.md), version 1 in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The referee flagged an ambiguity between the ratio of Poisson masses and the growth of the selected graph sizes. The overlap reviewer verified the revised growth bound, path and phase estimates and coupling argument and reproduced the corrected finite counts and numerical rows. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `19ffe0ebca48a2f427a9d0e10c28559e7cda34f0bf188a848bf1417b5a001019`.

CORRECT

## Results

**PROVED — CORRECT.** For each fixed \(c>1\), under uniform rooting on the giant with directed transition probabilities as marks, the answer to Question 4 is negative. Two deterministic sequences of sizes give different constant limits in probability for the same bounded continuous radius-one test. The averaged rooted laws therefore fail to converge, and under every coupling the event of Benjamini–Schramm convergence has probability zero. At \(c=100\), degree two suffices.

**COMPUTED — CORRECT.** I reproduced the three saved program outputs and independently checked the rational inequalities, the six-vertex enumeration, the resolvent expansion, and the four numerical rows. The numerical table has no role in the proof.

**PROVED — wording correction.** At `paper.md:34`, the Poisson mass ratio explains strict increase of the sizes. It is generally false as a formula for the ratio of consecutive sizes. I give the precise bound and a counterexample to that reading below. The proof uses only strict increase.

## Source and conventions

**CORRECT — PROVED, lines 9–25, 355, 361.** I read Question 4 and the surrounding discussion on printed page 12, the finite Doob formula on page 2, the rooted conventions in §2, and the convergence argument in the proof of Theorem 2. The question concerns the giant of \(G(n,c/n)\) for each fixed \(c>1\) and asks for almost sure Benjamini–Schramm convergence of its MERW. The finite transition formula in the manuscript agrees with the source. The source discusses weak limits with vanishing products of opposite transition probabilities and uses vertex-measure rooting for finite graphs. The manuscript explicitly supplies the locally finite extension of the bounded-degree setting. Its statistic is invariant under rooted isomorphisms and continuous when the underlying radius-one ball is fixed and the marks vary, including at zero. The source question requires no choice of coupling for the negative conclusion proved here. [Ábert, Arras and Kim, *The Uniform Random Walk on graphs, loop processes and graphings*, v1, pp. 2, 12, 15–16, 36–37](https://arxiv.org/pdf/2512.09166v1#page=12)

**CORRECT — PROVED, lines 27–34, with a wording qualification.** Put \(b_k=(\log k)/\pi_k\). Eventually the first admissible \(L\) exceeds one, so
\[
 b_k\le kc^{L-1}/a<cb_k,\qquad b_k\le n_k<cb_k+1.
\]
Consequently \(n_k\pi_k\asymp\log k\), Stirling gives \(\log n_k\sim k\log k\), and rounding gives \(t_L\to a\). Also
\[
 \frac{n_{k+1}}{n_k}\ge
 \frac{b_{k+1}}{cb_k+1}
 \sim \frac{k+1}{c^2}\longrightarrow\infty.
\]
This proves the required strict increase. The expected number of degree-\(k\) candidates is \(O_c(\log k)\) by the binomial mass calculation below. Summing conditional failure probabilities over specified vertices therefore works even for the subsequently selected center.

## Selecting the center

**CORRECT — PROVED, Lemma 1, lines 38–59.** For \(j\le2k\), the ratio of the binomial point mass with \(n-O(1)\) trials to \(\pi_j\) is \(\exp(O_c(k^2/n))\) by expanding the falling factorial and the power of \(1-p\). Above \(k\) the successive ratio is \(O_c(1/k)\). The expected number above \(k\) is \(O_c(\log k/k)\). For the count at \(k\), the only shared trial of two degrees is their common edge. Its covariance contribution per pair is \(p(1-p)(b_{k-1}-b_k)^2\), with \(b_i\) now the \(n-2\) trial masses. Summed over pairs this is \(O_c(k^2\log^2 k/n)=o(1)\). Chebyshev gives a count tending to infinity in probability.

For \(H=\{\deg\ge0.9k\}\), forcing at most three incident edges leaves a tail \(n^{-0.9+o(1)}\) by the binomial upper bound and \(\log n\sim k\log k\). A simple path between two centers costs at most \(nc^i\) before the endpoint tests. Conditioning also on the possible endpoint edge makes the remaining tests independent. A shortest stem from a center to a cycle arising from a breadth-first tree and one extra edge gives a connected witness with as many edges as vertices, length at most \(3b+1\), and \(O((b+1)^2)\) choices of lengths. Its embedding cost is at most \(c^{3b+1}\) per shape before the center test. Both expectations vanish, for example with \(0<\delta\log c<1/10\) and \(b=\lfloor\delta\log n\rfloor\).

For the background norm, choosing \(s\) vertices and \(Ds\) internal edges gives the bound on lines 53–55. Below \(\sqrt n\) the base is \(O(n^{-(D-1)/2})\), and above \(\sqrt n\) it is at most \(1/2\) for large fixed \(D\). The resulting deletion orientation has outdegree at most \(2D\). On a subgraph of maximum degree \(d\), its directed matrix has norm at most \(\sqrt{2Dd}\) by the row and column bounds. Adding the transpose doubles this estimate.

For \(q=\lceil k^{1/3}\rceil\), the union of the \(q\) paths of length at most two has at most \(2q+1\) vertices. Each identification pattern with \(v\) vertices needs at least \(v-1\) edges, giving the stated \(n\exp(O_c(q\log q))\) cost. The distinct endpoints have independent edge sets to the exterior. Their joint tail exponent has order at least \(k^{17/15}\log k\), which dominates \(\log n\). Three common neighbors cost \(O(n^5p^6)=o(1)\). Thus in the cross-block Gram matrix the diagonal is at most \(0.9k\) and the off-diagonal row sum at most \(2q\). Adding the diagonal block norms gives
\[
 \|B\|\le\sqrt{0.9k+2q}+\max\{O_c(k^{2/5}),q\}<0.97\sqrt k
\]
eventually. This argument also covers arbitrarily large fixed \(c\), since the constants may depend on \(c\).

**CORRECT — PROVED, lines 61–75.** Conditional on the first layer, outgoing edges to fresh vertices have binomial counts. The two successive upper-tail exponents at \(k\log k\) and \(k\log^2 k\) have orders at least \(k\log k\log\log k\) and \(k\log^2 k\log\log k\), respectively. This permits the union over \(n\) vertices. Going down \(\log^2 k\) degrees from \(k\) multiplies the expected count by at most \(\exp(O_c(\log^3 k))\). In that band, a deviation \(k^{3/4}\) from the outgoing mean costs \(\exp(-\Omega_c(\sqrt k))\), and the neighbor cutoff costs at most \(k\exp(-\Omega_c(\log^4 k\log\log k))\). On the tree event the outgoing count equals the second sphere size.

For the spacing test, expose the two stars first. Disjoint neighbor sets have disjoint edge trials to their common exterior. The two exterior counts are independent binomials with maximum point mass \(O_c(k^{-1/2})\). On the separation and tree events they equal the second sphere sizes. The chance of a difference within \(k^{1/4}\) is bounded by \((2\lfloor k^{1/4}\rfloor+1)O_c(k^{-1/2})\) before imposing those events on the exterior trials. Multiplication by \(O_c(\log^2 k)\) suffices. This avoids any independence assumption after selection.

**CORRECT — PROVED, lines 75–90.** The separation gives \(A_{HH}=0\) and \(E^TE=\mathop{\mathrm{diag}}\nolimits(d_i)\). For the indicated \(z\), \(\|B/z\|\le0.98\) eventually. An off-diagonal term of order \(m<R\) would connect two centers by a walk of length \(m+2<b\). The entire off-diagonal norm is therefore at most \(2k(0.98)^R/(1-0.98)\).

In the local tree \(Be_i\) is the second-sphere indicator. \(B^2e_i\) has values \(l_v\) at the neighbors and one on the third sphere. Odd moments of orders one and three vanish. For \(m\ge4\),
\[
 |e_i^TB^me_i|\le\|B^2e_i\|^2\|B\|^{m-4}.
\]
This gives the displayed expansion and both error bounds. At \(\lambda\), the background block is positive definite in \(\lambda I-A\), so its Schur complement is positive semidefinite and singular. The star lower bound and the diagonal estimates yield \(\lambda^2=k+O(\log k)\).

For equal maximum degrees the spacing term is at least \(k^{1/4}/(4k)\), and the remainder is \(o(k^{-3/4})\). In the upper band the difference of second-order corrections for distinct degrees is \(O_c((\log^2 k+k^{3/4})/k)=o(1)\). Below the band the degree deficit dominates the \(O(\log k)\) correction. Lowering \(z\) by \(k^{-2}\) costs \(O(k^{-3/2})\) in \(z^2\) and in the winning diagonal, since differentiating the inverse costs \(O(k^{-1/2})\) before multiplication by the two neighbor vectors. The remaining diagonal margin dominates the off-diagonal norm. Positive definiteness after deletion bounds the largest eigenvalue, and nonnegativity and symmetry identify it with the norm. This proves the deletion gap.

## Distance layers and the giant

**CORRECT — PROVED, lines 94–140.** The branching martingale has mean one and orthogonal increments of variances \(c^{-i-1}\). Summing gives \(\mathbb EW^2=c/(c-1)\). The branching identity gives \(\phi(cx)=F(\phi(x))\). Its limit at infinity is a fixed point below one by \(\mathbb EW=1\), hence the extinction probability by iteration from zero.

Conditional on the center star, each unseen vertex has independent Bernoulli trials to the frontier. Each successful trial adds its parent's multiplicity. Multiplication of their generating functions gives line 119. Expanding \(\log(1+p(z^m-1))\) costs \(O_c(S_r/n)\) in the exponent. An unseen contribution differs from one with probability at most \(cS_r\), giving the variance bound after division by \(n^2\). The same parent union bound gives \(\mathbb ES_r\le t_r\). Hence the expected normalized error sum is bounded by a geometric series of order \(k^{-1/2}\) plus \(O(N/n)\).

Since \(G_{r+1}(1)=U_r\), the identity for \(D_{r+1}-D_r\) is exact. Each error at step \(s+1\) enters subsequent normalized drift bounds with weights summing to at most a constant times \(1/t_{s+1}\). Iteration with Lipschitz constant \(c\) therefore costs \(O_{a,c,j}(k^{-1/2})\) at \(N=L+j\), sufficient for the candidate union bound.

**CORRECT — PROVED, lines 142–165.** The initial drift matters because \(t_1\) is amplified by \(c^{N-1}\). Taking \(\delta_0=-\log D_1/(c-1)\) gives \(D_1e^{c\delta_0}=e^{\delta_0}\). The second moment yields \(\phi(x)=1-x+O_c(x^2)\) near zero. Thus the initial discrepancy divided by \(t_1\) is \(O_c(1/k+t_1)\). Each subsequent discrepancy is \(O_c(\delta_0t_{r+1}+\delta_0^2)\), since \(1-y_{r+1}\le B_*t_{r+1}\). The normalized amplification is at most \(e^{N\delta_0}\), and \(N\delta_0=o(1)\). This proves the claimed transform limit.

Nonnegative coefficients have bounded total mass. Diagonal subsequence extraction on a countable dense set and the bound \(z^{m+1}\) on the tail for \(0\le z<1\) identify every coefficient. At \(z=1\) the convergence of mass then gives \(\ell^1\) convergence, including uniformly over candidates by applying the argument to a putative offending sequence. Expanding the transform gives the stated \(s_m\). Since \(B_*-1=B_*/c\), the layer masses telescope from one to \(\phi(\infty)\).

**CORRECT — PROVED, lines 165–167.** A search stopped immediately at \(K\) discoveries uses at most \(K\) discovered vertices. The capped fresh offspring laws converge to the capped Poisson laws for fixed \(K\). A second uniform root starts in that set with probability at most \(K/n\) and encounters it before stopping with probability at most \(cK^2/n\). Revealed cross edges to the remaining set are absent, and its internal edges are fresh. This proves the second-moment assertion. Taking \(K\) large bounds the total fraction in large components by \(\rho+\eta\) with high probability. Each candidate component contains at least \((\rho-\eta)n\) vertices by a fixed sufficiently wide window. For \(\eta<\rho/4\), two such components would exceed the upper bound. The component is consequently the unique largest one, and the same bounds give the claimed window tail.

## Relative first-step approximation

**CORRECT — PROVED, lines 171–187.** The deletion gap makes the inverse walk series convergent on every set avoiding \(h\). The normalized boundary equation sums walks stopped on first hitting \(h\). The last visit to the current starting vertex cuts off a closed prefix, after which this vertex is forbidden. Iteration gives exactly the simple-path product on lines 181–183. Summing the weights of walks starting with \(y\) gives \(f(y)/\lambda\), including \(y=h\). Division by \(f(x)\) gives \(P(x,y)\). The empty prefix has conditional probability \(1/g_{T_0}(x)\) by the product decomposition. Coupling the original and reduced first steps proves the TV estimate.

At a uniform starting vertex the expected number of length-\(\ell\) simple paths to a specified degree-\(k\) center is bounded by \(kc^{\ell-1}/(n-1)\) by counting distinct labels and forcing the last edge through the star. All subsequent upper bounds can sum over specified centers, retaining selection and good events only as indicators.

**CORRECT — PROVED, lines 189–214.** The inverse norm is at most \(\lambda k^2\le2k^{5/2}\). For a vertex farther than \(R\) from \(H\), the first \(R\) steps stay in the background. The series tail beginning at \(2R\) is the inverse quadratic form on \((A_T/\lambda)^R{\bf1}_v\), bounded by \(2k^{5/2}(0.97)^{2R}\). Earlier nonconstant terms are bounded from the second moment by a geometric series. In a piece of length at most \(b/4\), two nearby centers would be at distance at most \(2R+b/4<b\). Between the first and last visits near the unique center the path stays in its tree ball, so that segment has length at most \(2R\). There are at most \(2R+1\) exceptional factors per piece.

Conditional on the prescribed path and center degree, the line and possible center incidences cost at most \(3\ell\) in the degree sum. Each other trial has multiplicity at most two. The exponential moment is bounded by
\[
 e^{3C\ell/k}(1+p(e^{2C/k}-1))^{n\ell}
 \le e^{C'\ell/k}.
\]
After scaling by \(\lambda^{L+M}\) the negative exponent for \(j>J\) permits the lower bound \(\lambda\ge\sqrt k\). The geometric ratio is eventually at most \(2c/\sqrt k\), and \(k^{1/5}\log k\) dominates \(\log^3 k+L/k\). This controls even paths much longer than \(L\).

**CORRECT — PROVED, lines 216–241.** After removing the center, forcing the line leaves independent non-line edges. Exploring to fixed radius with a degree cutoff visits polynomially many vertices before stopping. Tests for collisions, including boundary edges, cost \(O_c(\mathop{\mathrm{poly}}\nolimits(k)/n)\). Before collision there are at most two forced line edges or a discovery edge at each vertex, giving the stated binomial tail. The unfiltered exterior-edge count has mean \(c\ell+O_c(\ell^2/n+\ell/n)\). The line contributes \(\ell-1\) once after successive deletions. A binomial deviation of order \(k^{3/4}\) costs at most \(\exp(-\Omega_c(k^{1/2}/\log k))\) uniformly for \(\ell=O_c(k\log k)\). Both failure bounds survive the \(O_{a,c}(c^J\log k)\) path count.

On the tree ball, orientation toward the root bounds the norm by \(2k^{1/6}\). A returning walk of length at most 24 stays within radius 12. The fourth moment is at most \(a_i^2+a_i k^{1/3}\). The tail from order 24 is \(O(k^{5/2-8})\). The logarithmic expansion has total remainder \(O(k\log k\,(k^{-4/3}+k^{-5}))=o(1)\), and the degree-sum error contributes \(O(k^{-1/4})\). This gives uniform relative agreement of shortest-path weights and the \(k^{-j/2}(1+o(1))\) comparison for short detours. Summation costs \(O_{a,c,M}(\log k/\sqrt k)\). The long-path estimate and the empty-prefix coupling complete the uniform-root bound. Taking expectation of the bounded error, then applying Markov to its empirical average and letting the window grow, proves Lemma 3.

## Phase detection and the abstract

**CORRECT — PROVED, lines 245–270.** For a uniform row at degree \(d\), all neighbors must be parents of the same multiplicity. Having chosen them, the exclusions are \(nS_r-d\) other frontier vertices and \(nU_r-1\) other unseen vertices. A pair of indicators shares only its mutual edge. Conditioning on this Bernoulli variable gives covariance at most \(p(1-p)\) in absolute value. Thus the fraction has conditional variance \(O_c(1/n)\). The identity \(u=e^{-c(1-u-S)}\) reduces the prefactor to \(e^{-c}\).

Truncating the parent types at \(K\) costs at most \(c\sum_{m>K}S_{r,m}\) per tested vertex. The remaining neighbor counts converge to independent Poisson variables by the fresh-edge binomial laws. Each type-\(m\) parent contributes \(m\) paths. Sorting the resulting probabilities with zeros for the other neighbors, summing fixed offsets, removing the truncations using Lemma 2, and dividing by the giant fraction give the finite measures described in the paper. In particular the uniform atom is
\[
 A_d(a)=\frac{e^{-c}c^d}{d!\rho}
 \sum_{j\in\mathbb Z}\sum_{m\ge1}s_m(ac^j)^d.
\]
Sorting is a contraction in sup norm, and the sup difference of probability rows is bounded by TV. Lemma 3 thus transfers every fixed Lipschitz test. No convergence of finite-graph exact equality events for \(P\) is needed.

**CORRECT — PROVED, lines 272–278.** If all these atom masses were phase independent, the measures with point weights \(s_m(ac^j)^2\) at \(s_m(ac^j)\) would have identical moments of orders \(0,1,\ldots\). They are finite because the sum of the first powers is \(\rho\). Polynomial density on \([0,1]\) gives equality of measures. Each \(s_1(a)>0\) must then be an atom of the same finite measure. But \(s_1(a)=\mathbb E[aW e^{-B_*aW}]\) is continuous, positive for \(a>0\), and tends to zero as \(a\downarrow0\). Its range contains a nondegenerate interval, impossible for a countable atom set. For the separating degree and phases, bounded convergence as \(\epsilon\downarrow0\) gives one fixed continuous test with distinct limits.

**CORRECT — PROVED, lines 280–310.** At \(c=100\), size bias by \(W\) gives mean \(B_*=100/99\), so Jensen gives \(s_1(1)^2\ge e^{-2B_*^2}\). At phase \(1/10\), the layers up to \(0.1\) contribute at most \(0.01/(1-10^{-4})\). The layers starting at \(1000\) contribute at most \(\phi(1000/99)\). The second-order exponential bound in the branching identity gives \(\phi(x)\le e^{-x+x^2/198}\), hence the lower-tail probability at \(0.7\) is at most \(e^{-4.455}\).

At \(t=10\), conditional Poisson masses give the squared-sum bound by Jensen. Integrating the squared modulus of \(\exp(y(e^{iv}-1))\) kills unequal Fourier indices. On \([0,\pi/2]\) the chord bound gives \(1-\cos v\ge4v^2/\pi^2\), hence the normalized Gaussian integral is at most \(\sqrt\pi/(4\sqrt{2y})\). On the other half the integrand is at most \(e^{-2y}\). For \(y\ge7\), the first bound is below \(0.119\) by \(\pi<22/7\). For \(y<7\) use one. These yield line 307. The degree-79 and degree-80 Taylor remainders have the required signs for every nonnegative argument. My rational evaluation gave a lower bound approximately \(0.12994966429806146\) and an upper bound approximately \(0.12499818106381089\). The latter is close enough to \(0.125\) that the exact comparison matters.

**CORRECT — PROVED, lines 9–11, 312, 338.** Under any coupling, extract a further subsequence for each constant with deviation probabilities at tolerance \(1/i\) below \(2^{-i}\). By the first Borel–Cantelli lemma both extracted sequences attain their respective limits almost surely. The full sequence therefore converges with probability zero. Boundedness also gives distinct expectation limits, ruling out convergence of the averaged rooted laws. The abstract's quantifiers and radius-one claim follow. The proof establishes first-row distributions at fixed degrees along the chosen sizes.

## Independent finite checks

**CORRECT — COMPUTED, lines 316–318.** My `referee.py` used breadth-first distances and propagated shortest-path counts. I grouped outcomes by layer number, sorted frontier multiplicities, and unseen count. With \(u\) unseen vertices and frontier counts \(m_i\), the two conditional predictions for the unnormalized counts were
\[
 u\prod_i(2+z^{m_i})/3^{\#\{i\}},
 \qquad
 \frac{u}{9}\left(\frac23\right)^{\#\{i\}+u-3}
 \sum_m\binom{\#\{i:m_i=m\}}2 .
\]
I checked these within all 29 observed states on six vertices at \(z=0,1/2,1,2/3\), with weights \(2^{10-e}/3^{10}\) for \(e\) optional edges present. For the walk check I inverted the restricted matrices by rational elimination, recursively multiplied their diagonal inverse entries along simple paths, and compared with the direct boundary solution. The parameter was six.

| Distance | Expected degree-two uniform rows |
|---:|---:|
| 2 | \(4/27\) |
| 3 | \(68/2187\) |
| 4 | \(0\) |
| 5 | \(0\) |

All 1,024 graphs and 5,120 nonboundary values passed. With the manuscript's comparison conventions, I obtained 312 generating-function disagreements, 48 unequal two-parent splits, 576 equal splits with extra neighbors, and 4,728 incorrect plain simple-path values.

I also checked all 64 optional-edge graphs on five vertices for each prescribed center neighborhood \(\{1,\ldots,s\}\), \(s=1,2,3,4\), at parameter \(9/2\). The expected counts at distances \(2,3,4\) were respectively \((0,2/81,0)\), \((4/27,0,0)\), \((2/9,0,0)\), and \((0,0,0)\). All conditional and resolvent comparisons passed.

**CORRECT — PROVED, lines 320–325.** Dropping the unseen-neighbor exclusion changes the prefactor to \(u e^{-cS}=e^{-c(1-u)}\). Exactly two positive entries of size \(1/2\) require precisely two parents of equal multiplicity. This gives the stated \(H(a)\) per original vertex.

**CORRECT — COMPUTED, lines 327–336.** My `phases.py` used real power-series coefficients at 65 decimal digits. Starting with \(\exp((z-B_*)t/c^N)\), I iterated \(F\) using
\[
 b_0=e^{c(a_0-1)},\qquad
 b_i=\frac ci\sum_{m=1}^i m a_m b_{i-m}.
\]
This follows by differentiating \(b=F(a)\). I evaluated the total mass separately at \(z=1\). For offsets \(-6\) through \(5\), depth 20 and coefficients through 260, I obtained the following values. The last column compares with depth 12 and coefficients through 240.

| \(c\) | Phase | Sum of squares | Equal split | Any two parents | Maximum change |
|---:|---:|---:|---:|---:|---:|
| 10 | \(1\) | 0.1403250979082 | 0.1518126926854 | 0.1810045867365 | \(1.37\,10^{-14}\) |
| 10 | \(1/\sqrt{10}\) | 0.1198988085848 | 0.1630630125248 | 0.2151672205395 | \(9.29\,10^{-15}\) |
| 100 | \(1\) | 0.1708670770038 | 0.1793858146342 | 0.1812032737714 | \(9.77\,10^{-26}\) |
| 100 | \(1/10\) | 0.0783399816654 | 0.0072716411912 | 0.0075642232645 | \(4.42\,10^{-26}\) |

The release's Fourier implementation uses conjugate midpoint pairs and evaluates the exponential relative to one. Its depth and grid comparisons passed on rerun. All nine manifest entries verified, and each of the three programs reproduced its saved output.

**CORRECT — source comparison, lines 342, 355–357.** The cited spectral work studies extreme eigenvalues and localization near high-degree vertices. The distance paper treats two uniformly chosen nodes and includes the classical Erdős–Rényi model. These descriptions match the cited records. [Hiesmayr and McKenzie](https://arxiv.org/abs/2309.11007) · [van den Esker, van der Hofstad and Hooghiemstra](https://arxiv.org/abs/math/0605414)

## What failed

**PROVED — line 34, numerical-ratio reading WRONG.** The sentence “These sizes eventually increase strictly by the ratio \(\pi_k/\pi_{k+1}=(k+1)/c\)” can be read as specifying the actual growth factor. For \(c=2\), \(a=1\) the sizes are exactly \(k2^{L_k-1}\). At \(k=3\cdot2^m\),
\[
 \frac{n_{k+1}/n_k}{(k+1)/2}
 =\frac{2^{L_{k+1}-L_k+1-m}}3 .
\]
This is at most \(2/3\) or at least \(4/3\), so even asymptotic equality fails. Replace the sentence by “Since \(b_k\le n_k<cb_k+1\) and \(b_{k+1}/b_k\sim(k+1)/c\), the sizes eventually increase strictly.” This resolves the ambiguity without changing any subsequent estimate.

**COMPUTED — two checks where the comparison convention mattered.** In my first coefficient calculation, cutoffs 180 and 140 gave a maximum difference of about \(1.13\,10^{-7}\) at \(c=100,a=1\). Increasing the cutoffs to 260 and 240 gave the values above. Also, applying the boundary equation to the plain simple-path sum on *both* sides gives 4,020 failed rows. The release compares the plain value with the exact solution, giving 4,728. Line 318 would be clearer if it specified that comparison.

## What I did not check

**OPEN — scope of this review.** I did not establish certified error bounds for the numerical Fourier or coefficient truncations, simulate graphs at the asymptotic sizes, formally verify the proofs, or classify full marked-ball subsequential laws. I did not audit the historical search log on lines 344–351 or the complete proofs of references [2] and [3]. I ran the manifest check and the three programs individually because the release wrapper creates a temporary directory inside the read-only release. The environment denied the requested priority adjustment on an initial small enumeration run. The enumeration itself completed, and I recorded the results of the subsequent serial checks above.
