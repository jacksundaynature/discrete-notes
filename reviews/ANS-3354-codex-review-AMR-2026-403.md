# Referee report on *Greedy maximum coverage in a random bipartite graph*, version 1

> *Editorial note (2026-12-30, added at publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of version 1 of [AMR-2026-403](../papers/greedy-coverage/paper.md) in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the interpolation and uniform ratio arguments and independently verified the rational bounds and small examples. No proof repair was required. The publication edits received no further referee review. The referee’s own check programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading replaces the original heading. This note and any missing final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `e65726591ef51bd5dae34491248969542e6770d7b76c941cab6338940f8ab6b5`.

CORRECT

**PROVED — CORRECT.** The results in `paper.md`, lines 9–21, follow for every sequence of independent-edge models with \(0<p\le1\) and \(1\le k\le n\), with the stated fixed tie order. The uniform asymptotic lower bound is \(2/3\) for the **ratio of expectations**. The finite-parameter improvement over \(1-1/e\), the regimes of convergence to one, the sparse limiting formulas, and the strict-loss criterion all hold. I found no mathematical gap requiring a repair.

**COMPUTED — CORRECT.** I reproduced the finite claims in lines 248–254 from the definitions, checked all 11 manifest entries, and regenerated all four saved outputs byte for byte. The phase calculations are numerical. The inequalities used to prove the ratio bound have rational certificates.

**OPEN.** The paper leaves the sharp uniform constant, the uncorrected finite-size supremum, and an effective two-sided approximation from the optimum supremum for general \(d>1\) unresolved. None is required for the stated results.

Line references below use the reviewed version of `paper.md`, counting blank lines, with the title on line 1.

## 1. Source, definitions, and scope

**PROVED — CORRECT, lines 9–27 and 256.** I compared the quotation with the first paragraph under “Open questions” on printed page 4 of the cited version. The authors, title, location, model, and wording agree, allowing for typesetting. The question concerns independent edges between two sets of size \(n\). The source’s main theorems concern a model with prescribed left degrees. The conference version retains the independent-edge question. [Balkanski, Chatzitheodorou and Sentenac, arXiv v1, p. 4](https://arxiv.org/pdf/2604.24884v1#page=4) · [ICALP version, §1](https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.20/LIPIcs.ICALP.2026.20.html)

The source maximizes neighborhood size over sets of size at most \(k\). Algorithm 1 makes \(k\) distinct selections by current marginal contribution. Its tie convention uses a consistent left-vertex order, and its expected guarantee compares the two expectations. Padding with zero-gain choices is harmless. For \(p>0\), even a single predetermined row has positive expected coverage. At \(p=0\) both expectations vanish, so the exclusion from the ratio is appropriate. [Source, §2, p. 5](https://arxiv.org/pdf/2604.24884v1#page=5)

Conditioning the Bernoulli matrix on its ordered row degrees makes all matrices with those degrees equiprobable. The set of possibilities is a Cartesian product of the rowwise subset families. This gives the independent uniform neighborhoods of Definition 2. Empty rows can be discarded while capping the budget at the number of remaining rows. The all-empty instance has both values zero. The source’s fixed-set comparison and its sufficient conditions apply as described. For example, for a top-degree sum equal to the number of targets and bounded top average, the small- and large-sum hypotheses fail for small \(\epsilon\), and the large-average hypothesis need not hold. The cited sparse biregular model also agrees with its description in line 256. [Source, Appendix B, Definition 2 and Lemma 18](https://arxiv.org/pdf/2604.24884v1#page=18) · [Appendix F, Lemmas 50–51](https://arxiv.org/pdf/2604.24884v1#page=50) · [Takabe, Maehara and Hukushima, abstract](https://arxiv.org/abs/1706.08721)

## 2. Reduction to finite positive mean degree

**PROVED — CORRECT, lines 31–39.** Let \(W\) be the sum of the \(k\) largest initial degrees and \(U\) the number of nonisolated targets. The bounds \(O\le W,U\) are pointwise.

After exposing the degrees, suppose the unchosen neighborhoods on \(u\) uncovered targets are independent uniform subsets of their known sizes. The next index is determined by those sizes and the order. Conditional on its exposed set, the other sets remain independent. Conditional further on their intersection sizes with the new uncovered set, their restrictions there are independent uniform sets. This proves the invariant by induction.

For a prescribed collection \(I\), the expected union on \(u>0\) targets is
\[
u\left(1-\prod_{i\in I}(1-a_i/u)\right).
\]
It is coordinatewise nondecreasing in the sizes. A maximizing fixed collection can therefore include the greedy choice. After exposing that choice and updating all sizes, the induction hypothesis for one fewer selection dominates the rest of that collection in conditional expectation. Taking expectations proves the comparison, with zero budget and zero remaining targets as base cases. Using the top \(k\) degrees and \(1-x\le e^{-x}\), then using any predetermined \(k\) rows, gives
\[
\mathbb E G\ge n\mathbb E(1-e^{-W/n}),\qquad
\mathbb E G\ge n[1-(1-p)^k].
\]

**PROVED — CORRECT, lines 41–48.** For a cell \(e\), let \(\Delta_e\) be the difference of the two values of \(W\) with that cell set to one and zero, keeping the rest fixed. It is zero or one. The exposure martingale and conditional Jensen inequality give
\[
\mathop{\mathrm{Var}}\nolimitsW\le\sum_e p(1-p)\mathbb E\Delta_e^2.
\]
If a present cell has \(\Delta_e=1\), every maximizing row collection uses its row. Counting such present cells against one maximizer gives \(\sum_e p\mathbb E\Delta_e^2\le\mathbb E W\). Consequently
\[
\mathbb E G\ge \mathbb E W-\frac{\mathbb E W^2}{2n}
\ge \mathbb E W\left(1-\frac{\mathbb E W+1}{2n}\right).
\]
When the parenthesis is negative the resulting ratio bound follows from nonnegativity. Otherwise use \(\mathbb E O\le\mathbb E W\). This handles even sequences with \(\mathbb E W\to0\).

The total number of edges bounds \(W\), and the exponential of the maximum is bounded by the sum of exponentials over the \(\binom nk\) choices. Jensen’s inequality gives
\[
\frac{\mathbb E W}{n}\le
\min\left(np,\frac{\log\binom nk}{n}+(e-1)kp\right).
\]
If \(kp\to0\), take a subsequence with a limit of \(k/n\). At limit zero the entropy term vanishes by \(\binom nk\le(en/k)^k\). At a positive limit \(np\to0\). Both cases give \(R_n\to1\). If \(kp\to\infty\), the predetermined collection alone has expected coverage \(n(1-o(1))\).

**PROVED — CORRECT, lines 50–56.** In the remaining dense case \(np\to\infty\), \(kp\to\lambda\in(0,\infty)\), we have \(k/n\to0\). For each fixed collection the target indicators are independent with common mean \(a=1-(1-p)^k\). The centered Bernoulli log moment generating function has second derivative at most \(1/4\), so its value at \(t\) is at most \(t^2/8\). Setting \(t=4\epsilon\) and taking a union bound gives
\[
\Pr(O/n>a+\epsilon)\le\exp\{\log\binom nk-2n\epsilon^2\}=o(1).
\]
Thus \(\mathbb E O/n\le a+\epsilon+o(1)\), while \(\mathbb E G/n\ge a\) and \(\liminf a\ge1-e^{-\lambda}>0\). Send \(\epsilon\) to zero. Subsequences with extended limits for \(np,kp,k/n\) cover all the stated cases, including \(k/n\to0\) with oscillating \(np\).

## 3. Greedy in the sparse regime

**PROVED — CORRECT, lines 60–96, including the unbounded initial degrees.** Write \(s\) for covered fraction, \(u=n(1-s)\) at a mesh point, and \(b\) for the next positive gain. Conditional on the exposed history, the overlap \(Z\) of another size-\(h\) row with the chosen residual set has
\[
\mathbb E Z=hb/u,\qquad
\mathbb E[Z(Z-1)]=h(h-1)b(b-1)/(u(u-1)).
\]
The second expression is used where \(u\ge cn\) for large \(n\). Conditional on the chosen set the losses are independent, and their marginal laws depend only on \(b\). This also gives independence after averaging over the chosen set of size \(b\).

The exact single-row coordinate change is
\(\mathbf1_{h-Z=i}-\mathbf1_{h=i}\). Its difference from \(Z(\mathbf1_{h-1=i}-\mathbf1_{h=i})\) vanishes for \(Z=0,1\) and is bounded by \(3Z(Z-1)\) otherwise. Summing and removing the chosen row from the linear approximation gives
\[
\mathbb E[\Delta X_i\mid\mathcal F]
=-\mathbf1_{b=i}+\frac b u((i+1)X_{i+1}-iX_i)+O(b^2/n).
\]
The conditional variance is at most the sum of the probabilities of an overlap, bounded by \(b\sum_h hX_h/u=O(b)\).

The initial binomial degree frequencies converge to the Poisson masses. Bounded fourth moments give convergence of the empirical second moment to \(d+d^2\). Column independence gives \(U/n\to q=1-e^{-d}\). Both the number of uncovered targets and the residual second moment decrease, so the proposed stopping conditions hold throughout with probability tending to one. For the stopped process,
\[
\sum b\le n,\qquad \max b\le\sqrt{Cn},\qquad
\sum b^2/n\le\sqrt{Cn}.
\]
After scaling by \(n\), the total drift error vanishes. The martingale maximal inequality gives vanishing scaled maximum error for each fixed coordinate, since its summed expected conditional variance is \(O(n)\).

On a mesh interval of length \(b/n\), the main drift divided by \(b\) is bounded for each fixed coordinate, and the selection term is exactly \(-a_i'/i\). The mesh tends to zero. To make the compactness argument explicit, take a further subsequence with almost sure convergence of the initial data, endpoint and errors in every fixed coordinate. On each such sample path the main drift interpolants and the \(a_i\) are equicontinuous and bounded. A diagonal extraction gives uniform limits, and the vanishing errors transfer the same limits to the interpolated counts. The two bounds
\[
\sum_{i>B}iX_i/n\le C/B,\qquad
\sum_{j>B}a_j\le n^{-1}\sum_{D_l>B}D_l\le C/B
\]
hold because residual sizes decrease and a row is selected at most once. They rule out loss of mass or service at degrees tending to infinity. In particular \(\sum_i a_i(s)=s\) through \(q\). Integrating the nonnegative derivatives and interchanging the sum and integral yields \(\sum_i v_i=1\) almost everywhere.

The main drift converges on each compact subinterval before \(q\), where \(1-s\) is bounded away from zero. Bounded slopes extend the integral identity to \(q\). On any interval compactly inside \(\{x_h>0\}\), a row of residual size \(h\) eventually exists at every interior mesh point. Thus a lower gain cannot be served there. Taking a countable interval cover gives the priority condition almost everywhere. These steps establish existence for the stated equations.

**PROVED — CORRECT, lines 98–108.** The weighted sum of absolute coordinate derivatives has integrable bound \(2\sum i^2x_i/(1-s)+1\). Since \(1-q=e^{-d}>0\), termwise integration is valid. It gives
\[
M'=-M/(1-s)-1,\qquad M(0)=d,\qquad
M=(1-s)(d+\log(1-s)).
\]
Hence there is positive mass before \(q\). At almost every point some \(v_j>0\), ruling out unbounded support there by priority. At a common differentiability point, every nonnegative coordinate that vanishes has derivative zero in the interior. Above the maximum \(m\), both \(x_i,x_{i+1}\) vanish, forcing \(v_i=0\). Below \(m\), priority forces \(v_i=0\). Thus \(v_m=1\).

For two solutions take \(z_i=x_i-y_i\), \(\sigma_i=\mathop{\mathrm{sgn}}\nolimitsz_i\), and \(L=\sum_i i|z_i|\). The same integrable bound permits differentiation in the integrated identity. Reindexing the incoming thinning terms gives
\[
L'\le -L/(1-s)-\sigma_m+\sigma_\ell,
\]
where \(m,\ell\) are the maxima. If \(m>\ell\), then \(\sigma_m=1\). If \(m<\ell\), then \(\sigma_\ell=-1\). With equal maxima the terms cancel. Therefore \(L(s)\le(1-s)L(0)\), proving uniqueness, including the service coordinates by their equations.

Every subsequential limit is deterministic and identical, giving convergence in probability. The derivative \(t'=1/m\) is positive almost everywhere before \(q\), so \(t\) is strictly increasing there. The interpolated discrete budget counts selections divided by \(n\) at endpoints, with uniform convergence from the service tail estimate. Capping the inverse at the terminal point handles \(\beta=\tau_d\) as well as \(\beta>\tau_d\). A final partial step changes coverage by at most \(\max b/n=o_{\mathbb P}(1)\). Boundedness gives convergence in mean.

**PROVED — CORRECT, lines 110–118.** Put \(u=1-s_{\rm start}\) and \(z=\log(u/(1-s))\). Differentiating \(x_i=(1-s)y_i\) gives
\[
\frac{dy_i}{dz}=(i+1)y_{i+1}-(i-1)y_i-\mathbf1_{i=j}/j.
\]
For \(j>1\) the top solution is
\[
y_j(z)=\left(y_j(0)+\frac1{j(j-1)}\right)e^{-(j-1)z}
-\frac1{j(j-1)}.
\]
For \(j=1\) it is \(y_1(0)-z\). This gives the stated durations, allowing a phase of length zero. The lower levels have nonnegative initial data and nonnegative incoming forcing. The coverage gain is \(u-v\) and its budget cost is \((u-v)/j\).

The omitted mean is \(\eta=\mathbb E[Z\mathbf1_{Z>D}]=d\Pr(Z\ge D)\) for \(Z\sim\mathrm{Pois}(d)\). The moment equation gives \(q_D=1-e^{-(d-\eta)}\), and contraction gives \(L(s)\le(1-s)\eta\) through \(q_D\). Summing the equations without weights yields
\[
t(s)=\sum_i(x_i(0)-x_i(s))-\int_0^s x_1(r)/(1-r)\,dr.
\]
The two sums in the difference of budgets cost at most \(\eta\) each, and the integral costs at most \(s\eta\). The remaining interval costs at most \(q-q_D\) because \(t'\le1\). This verifies both error bounds.

## 4. The optimum

**PROVED — CORRECT, lines 122–138.** I checked the direction of the comparison, the union over tied optima, the floor operations, and the correction in the supremum.

With the block constraints imposed, let \(M\) be the old optimum and \(V\) the union of every feasible maximizer. A new column adds at most one to any score. A set scoring at most \(M-1\) cannot yield \(M+1\), and a previous maximizer yields \(M+1\) precisely if it hits the column. The increment is therefore the indicator that the column meets \(V\).

Conditional on the other columns the two expected increments are \(f(|V|/n)\) and \(\sum_i(n_i/n)f(|V\cap L_i|/n_i)\) with \(f(x)=1-e^{-dx}\). Concavity gives the required direction. Replacing one column at a time is valid conditional on the total number of columns, since the remaining columns have the same law on each side of each individual comparison. Poisson splitting then produces independent local counts of means \(n_i\). With local columns and separate budgets the two optima add. The sum of floored budgets is at most \(\lfloor\beta n\rfloor\), so \(P_n\ge P_{n_1}+P_{n_2}\).

For \(n=am+r\), nonnegativity gives \(P_n\ge aP_m\), with the zero remainder omitted. Letting \(n\to\infty\) and then taking the supremum over \(m\) proves the limit since \(P_n\le n\). Adding or deleting a column changes the value by at most one. The common-stream coupling gives \(|A_m-P_m|\le\sqrt m\). Thus every \((A_m-\sqrt m)/m\) lies below or at the limit, and these terms converge to it. This proves both displayed suprema.

Changing one edge changes optimum coverage by at most one, and \(n^2|p-(1-e^{-d/n})|=o(n)\). Retaining a uniformly random \(b-h\) of \(b\) chosen rows keeps a specified witness for each covered column with probability \(1-h/b\). This bounds the change at nearby budgets even if one budget rounds down. At \(\beta>0\) the larger budget is of order \(n\). The variance bound follows from independent column exposure since replacement changes the maximum by at most one. A fixed \(k\)-set gives the positive lower bound \(1-e^{-d\beta}\). Hence the ratio converges to \(g_d(\beta)/o_d(\beta)\) in the indicated sparse scalings.

**PROVED — CORRECT, lines 142–161, including \(d=1\).** For a fixed tree with \(l+r\) vertices, its \(l+r-1\) required edges leave \(n(l+r)-lr-(l+r-1)\) other incident cells that must be absent. Dividing the number of side-preserving injections by the automorphism count gives the stated mean, including either singleton. Distinct intersecting component events are incompatible. For disjoint copies the joint-to-product factor is \((1-p)^{-O(1)}=1+O(1/n)\). The diagonal contributes \(O(n)\) to the variance and positive disjoint covariances total \(O(n)\). The normalized counts converge in probability. Independent marks on disjoint copies preserve this argument.

In a bounded exploration, each new vertex has \(n-O(B)\) potential fresh neighbors, and extra edges among already discovered vertices have probability \(O(B^2p)\) for fixed cutoff \(B\). The capped exploration converges to the alternating Poisson branching process. For \(0<d\le1\), \(e^{d(z-1)}>z\) on \([0,1)\), so iteration from zero reaches limit one. This proves that the right mass omitted by retaining only bounded trees tends to zero in the stated successive limits, also at criticality.

For a finite list of types, take the convex hull of the finitely many budget–coverage points for each type and scale by its limiting density. Every empirical integer allocation lands in the analogous empirical sum. Compactness gives the upper bound. For the lower bound, mix with an arbitrarily small positive fraction of zero allocations to leave budget slack, then round down the number of copies allocated to each positive budget. For every positive-density type, the mixing also leaves room for copy-count fluctuations. Zero-density types contribute zero in the limit. The cost and value errors vanish as the mixing fraction goes to zero. The resulting nondecreasing concave polygon has a supporting line of nonnegative slope at the budget, with slope zero available at saturation. Its intercept is the sum of the separate maxima of \(C_T(b)-\lambda b\) weighted by the densities. For any \(\lambda\ge0\), each omitted maximum lies between zero and \(r\). The omitted right mass thus bounds the error uniformly over slopes and also bounds the primal coverage error. This proves the infinite-tree formula.

## 5. Exact criterion for loss

**PROVED — CORRECT, lines 165–183.** A single isolated row with \(j\) targets is eventually taken at gain \(j\), and its density is \(d^je^{-d(j+1)}/j!\). Thus \(T_j-T_{j+1}>0\), and \(T_j\le1/j\) since total coverage is at most one per original row. At \(\beta\ge\tau_d\) the greedy limit is \(q\), which also bounds the optimum above.

For \(0<\beta<\tau_d\) take \(T_{r+1}<\beta\le T_r\). Let \(N_j\) count all gains at least \(j\) in a full run. The number of gain-\(r\) choices by cutoff is
\[
\min(k,N_r)-\min(k,N_{r+1}),
\]
and the number below \(r\) is \((k-N_r)_+\), with zero gains included if needed. Dividing by \(n\) gives \(\beta-T_{r+1}>0\) and zero respectively, including \(\beta=T_r\). Random independent continuous priorities reproduce the joint value law by row permutation invariance.

For \(m=r+1\), the proposed component has \(2m+1\) rows, \(2m(m-1)\) targets and \(2m^2\) edges. It is connected and has one fewer edge than vertices. Among degree-\(m\) rows the center alone is at distance two from all the others, including when \(m=2\). A side-preserving automorphism permutes the branches and the two private groups of size \(m-2\) in each branch. The mark condition has probability \(h^{m+1}(1-h)^m\), giving
\[
\rho=\frac{d^{2m^2}e^{-d(2m^2+1)}h^{m+1}(1-h)^m}
{m!((m-2)!)^{2m}}>0.
\]

Before a copy is touched its center wins the degree-\(m\) tie against every outer row. Its blockers have degree \(m-1\). After the center, each pending blocker beats its own outer row at degree \(r\). Until chosen, it retains that gain because the other branches and components cannot remove any of its targets. Since \(k>N_{r+1}\) with high probability, all centers have been chosen by cutoff. If a blocker were still pending, every gain-\(r\) selection would have priority below \(h\). There are only \(hn+o_{\mathbb P}(n)\) such rows, fewer than the gain-\(r\) selections with high probability. Thus all blockers are chosen. Lower gains can touch only \(o_{\mathbb P}(n)\) exceptional copies.

On each remaining copy, center plus blockers cover \(m+m(m-1)=m^2\) targets. The outer rows are disjoint and cover \(m^2\) targets with one fewer choice. The two unions may differ, but isolation makes their cardinalities sufficient. With \(J\) replacements there are \(J\) free choices, and any uncovered nonisolated target has an available witness. Hence \(O-G\ge\min(J,U-G)\). Taking limits gives
\[
o_d(\beta)-g_d(\beta)\ge\min(\rho,q-g_d(\beta))>0.
\]

**PROVED — CORRECT, line 186.** At \(d=1\), \(T_2\le\Pr(\mathrm{Pois}(1)\ge2)=1-2/e<0.265\). For a given column the probability that its sole neighbor is a specified row is \(b=p(1-p)^{n-1}\). For two distinct rows the two events are disjoint in that column. Thus the one- and two-row probabilities of having no private target are \((1-b)^n\) and \((1-2b)^n\). Since \(nb\to1/e\), the covariance tends to zero, and the fraction with private targets converges to \(1-e^{-1/e}>0.307\). At budget \(0.3n+o(n)\), skipped forced rows witness more than \(0.007n\) uncovered targets asymptotically. Therefore \(\beta<\tau_1\), \(r=1\), \(m=2\), and \(h=0.01<0.3-T_2\). The density \(e^{-9}(0.01)^3(0.99)^2/2\) is below \(0.007\), so the minimum in the gap bound gives the stated example.

## 6. Uniform ratio bound

**PROVED — CORRECT, lines 190–209.** For a fixed degree truncation, the normalized largest-\(k\) sum is a continuous piecewise-linear function of the empirical frequencies and budget fraction. The omitted contribution is bounded by the empirical second moment divided by the truncation level. This proves \(W/n\to w\), with \(w>0\) because \(d,\beta>0\). The bounded functions of \(W/n\) in Section 1 and the upper bounds by \(W,U\) give \(g\ge1-e^{-w}\) and \(o\le\min(w,1-e^{-d})\).

If \(g/o\le2/3\), then \(o\ge Q(w)=3(1-e^{-w})/2\). Concavity and \(Q(0)=0\) give \(Q(w)>w\) throughout \(0<w\le0.87\), using the strict endpoint inequality. Monotonicity excludes \(w\ge1.10\). On the remaining interval \(Q(0.87)>1-e^{-2}\) forces \(d>2\), and \(w>0.95\) forces \(d>5/2\).

For \(Z\) Poisson with mean \(a=2\) or \(5/2\), the upper quarter consists of all degrees at least four and a fraction of degree three. Its sum per original row is
\[
\frac34+\mathbb E(Z-3)_+
=\frac34+a-3+e^{-a}(3+2a+a^2/2).
\]
The two masses exceed \(0.96\) and \(1.16\), respectively. Under an independent Poisson increment every sample’s top sum can only increase. Thus \(\beta\ge1/4\) contradicts \(w\le0.95\) in the first range and \(w<1.10\) in the second. Equality at the split is covered.

**PROVED — CORRECT, lines 211–224.** Fix \(a=w+\epsilon\), \(m=\lceil an\rceil\). For each fixed \(k\)-set, conditional on \(b\le m\) occupied cells, complete the occupied set uniformly to \(m\) distinct cells. This increases coverage weakly and gives a uniform \(m\)-subset. For fixed limiting \(\beta>0\), \(kn\) is of order \(n^2\), so \(m\le kn\) eventually and the conditioning cost for independent draws is
\[
\prod_{i=0}^{m-1}(1-i/(kn))^{-1}=\exp(O(1)).
\]
The constant may depend on the limiting regime. The proof applies this bound after fixing that regime.

For independent draws, target labels are independent uniform samples from \(n\) labels. Summing over occupancy vectors gives
\[
\mathbb E e^{5C}=\frac{m!}{n^m}[z^m]\bigl(1+e^5(e^z-1)\bigr)^n.
\]
On \(W\le an\) any optimizing \(k\)-set has at most \(m\) occupied cells. For each candidate, sum its conditional bounds with the probabilities of those edge totals, whose sum is at most one. No conditioning on the other rows is needed. Positivity of coefficients, exponential Markov, and the union bound give the exponent
\[
H(1/4)+\log(1+e^5(e^r-1))+a(\log(a/r)-1)-5y.
\]
Here \(H(k/n)\to H(\beta)\le H(1/4)\), and rounding \(m\) contributes \(o(1)\) to the normalized logarithm.

**PROVED — CORRECT, lines 226–242.** At \(a=w\), \(y=Q(w)\), \(r=0.06\), the second derivative is \(1/w+7.5e^{-w}>0\), so the maximum over the closed interval is attained at an endpoint. The geometric remainder after degree 32 is bounded by the last term times \(x/(33-x)\), because the first omitted ratio is \(x/33\) and all subsequent ratios decrease. The inequality directions in the exponential and reciprocal bounds are correct. Using \(4H(1/4)=\log(256/27)\), the rational upper bounds at the two endpoints round upward to \(-0.010613\) and \(-0.013566\). Independent rational checks are detailed below.

Continuity gives a fixed \(\epsilon>0\) with negative exponent for \(a=w+\epsilon\), \(y=Q(w)-\epsilon\). Under the assumed \(o\ge Q(w)\), the convergence of both \(O/n\) and \(W/n\) makes this event have probability tending to one. This contradicts the strictly negative exponent, including the equality case \(o=Q(w)\).

**PROVED — CORRECT, lines 244 and 9–21.** Any sequence has a further subsequence where \(np,kp\) have extended limits and \(k/n\) has a limit. The reductions give ratio one or a fixed sparse limit strictly above \(2/3\). A sequence violating the claimed liminf would retain that violation on such a subsequence. This proves the uniform statement.

For any finite graph the optimal rows together have current total marginal gain at least the remaining deficit. Selected rows contribute zero, so greedy takes at least a \(1/k\) fraction of the deficit. Iteration gives \(G\ge[1-(1-1/k)^k]O\), strictly improving on \(1-1/e\) in the factor for every finite \(k\). If arbitrarily large \(n\) admitted ratios below the midpoint in line 244, selecting such parameters and filling the other sizes arbitrarily would contradict the uniform liminf. For the remaining bounded sizes the minimum of finitely many positive improvements works for every \(p>0\). The opening accurately distinguishes the finite and asymptotic guarantees.

## 7. Independent finite checks

**COMPUTED — CORRECT, lines 248–254 and `README.md`, lines 5–14.** I wrote `referee.py` in the assigned working folder and used `check.txt` for its output. I ran the independent checks before reading the distributed program implementations. I then checked the 11 SHA-256 entries and executed the four distributed programs sequentially in one Python process with assertions enabled, capturing their standard output and comparing it byte for byte with the four saved files. All matched.

### Graphs and tree substitutions

**COMPUTED — CORRECT, line 248 and `graphs.py`, lines 7–63.** For each \(n=1,\ldots,4\), I enumerated ordered tuples of \(n\) subsets of \(\{0,\ldots,n-1\}\). For every \(k=1,\ldots,n\), I maximized union cardinality over all \(k\)-subsets, recomputed residual marginal gains with first-index ties, and compared against the actual union of a fixed top-initial-degree choice. I summed greedy minus that choice within each ordered degree vector and budget. All sums were nonnegative. Conditional on the degrees, every matrix in the group has the same probability, so the sums test the claimed conditional expectation.

| \(n\) | Matrices | Degree-vector and budget groups | Greedy losses |
|---:|---:|---:|---:|
| 1 | 2 | 2 | 0 |
| 2 | 16 | 18 | 0 |
| 3 | 512 | 192 | 0 |
| 4 | 65,536 | 2,500 | 768 |

All 768 losses had \(k=2\) and deficit one. There were 96 with six edges, 384 with seven, and 288 with eight. For the ordered rows \(\{1,2\},\{1,3\},\{2,4\},\varnothing\), greedy takes the first two rows and covers \(\{1,2,3\}\). Rows two and three cover \(\{1,2,3,4\}\). Sorting once by initial degree gave 11,938 losses at \(n=4,k=2\).

For every \(2\le m\le9\), I built the marked tree with separately labeled private targets, ran greedy with the center and blockers first in tie order, and checked each selected row. Both replacement coverages were \(m^2\), the total target count was \(2m(m-1)\), and the remaining outer gains were \(m-2\). Omitting a blocker reduced the first coverage to \(m^2-m+1\).

### Phases

**PROVED — CORRECT, line 250 and `phases.py`, lines 10–60.** For \(M_i=\sum_{h\ge i}\binom hi x_h\), a thinning transition from \(h\) to \(h-1\) changes the weight by \(-\binom{h-1}{i-1}\). Multiplication by \(h\) gives \(-i\binom hi\). Service removes \(\binom ji/j\) per unit coverage. Thus
\[
M_i'=-iM_i/(1-s)-\binom ji/j.
\]
Dividing by \((1-s)^i\) and integrating gives the stated decrease. For \(i=j\) all higher levels have vanished, so the terminal moment is zero. For \(i=1\) every phase has normalized service coefficient one, giving terminal uncovered fraction \(e^{-M_1(0)}\) over the full run. This accounts for the special case in the program.

**COMPUTED — CORRECT, line 250 and `phases.py`, lines 63–80.** I used 95-digit decimal arithmetic and integrated each triangular system by expressing the solutions as sums of exponentials, with a linear term at level one. In particular, an incoming term \(B e^{-az}\) in \(y_{i+1}\) gives the particular solution \((i+1)B e^{-az}/(i-1-a)\) when \(a\ne i-1\). The constant forcing at level one integrates linearly. I fixed the homogeneous coefficient from each initial value and propagated down through the levels.

For \(D=24\), \(d=1,2,3\), I compared both uncovered fraction and budget at every one of the 72 phase endpoints with each released evaluation. The largest observed absolute difference was below \(4.4\times10^{-67}\). The two released methods also passed their own \(10^{-54}\) threshold.

| \(d\) | Independent truncated terminal budget |
|---:|---:|
| 1 | 0.393898441032769 |
| 2 | 0.399370375800398 |
| 3 | 0.350929242035228 |

At \(d=1,\ \beta=0.3\) the truncated coverage was \(0.538222117795788\). The missing-divisor control failed at gain 24 as reported. These are numerical comparisons without a certified rounding-error bound.

### Rational inequalities and rejected parameters

**COMPUTED — CORRECT, lines 196–242, 252 and `bounds.py`, lines 6–61.** I used exact fractions with an independent exponential enclosure through degree 40, bounding the tail by \(x^{41}/(41!(1-x/42))\). For \(x>1\), put \(t=(x-1)/(x+1)\). I bounded \(\log x\) by the odd-power sum \(2\sum_{i=1,3,\ldots,239}t^i/i\) and that sum plus \(2t^{241}/(241(1-t^2))\). This follows by integrating the geometric series for \(2/(1-t^2)\). The checks covered both Poisson boundaries, both top-quarter masses, the three \(Q\) comparisons, the rounded upper bounds, and the two controls.

| Radius | \(w\) | Independently evaluated exponent, approximately |
|---:|---:|---:|
| 0.06 | 0.87 | \(-0.0188535386341\) |
| 0.06 | 1.10 | \(-0.0213733690361\) |
| 0.08 | 0.87 | \(+0.0030299794966\) |
| 0.08 | 1.10 | \(-0.0656567275693\) |

The paper reports the looser rational upper bounds for radius \(0.06\), consistent with these enclosures. In `bounds.py`, line 32, the denominator is fixed at \(0.06\) even for the control. The control fails earlier at line 31. Independently changing the radius in **both** logarithms also gives a positive exponent at \(0.87\), as shown above. The claimed rejection is valid.

### Column increments

**COMPUTED — CORRECT, line 254 and `columns.py`, lines 5–51.** I used the two full-budget choices \(\{0,1\}\) and \(\{0,2\}\), sufficient because any smaller feasible set extends to one of them without losing coverage. For each of \(8^2=64\) backgrounds, I rescored both choices for every new column. With \(d=6\log2\), the miss probability per eligible row is \(1/4\) globally, \(1/64\) in the singleton block and \(1/8\) in the two-row block. Exact enumeration gave the following complete distribution.

| Backgrounds | Global increment | Mixed local increment | Singleton-only increment |
|---:|---:|---:|---:|
| 38 | \(63/64\) | \(63/64\) | \(63/64\) |
| 26 | \(15/16\) | \(175/192\) | \(63/64\) |

The increment equaled the indicator of hitting the union of the maximizing choices in all \(64\cdot8\) comparisons. For a concrete strict case take the two background columns \(\{1\}\) and \(\varnothing\). Only \(\{0,1\}\) maximizes among the full choices. The global increment is \(1-(1/4)^2=15/16\), and the local mixture gives \((63/64+2\cdot7/8)/3=175/192\). Always using the singleton gives \(63/64>15/16\).

## 8. What failed

**PROVED / COMPUTED.** The attempted changes below fail. The reviewed proof uses the valid versions.

- **Fixed initial ordering, line 248.** With rows \(\{1\},\{1\},\{2\}\) and \(k=2\), the fixed order covers one target. Recomputing marginal gains covers two. The enumeration also found 39 losses for the fixed rule at \(n=3,k=2\).
- **Dropping one blocker, lines 180 and 248.** At \(m=2\), the center covers \(z_1,z_2\) and a single blocker adds just one \(y_i\). Both outer rows together cover all four targets. The discrepancy persists for every \(m\ge2\) by the count \(m^2-m+1<m^2\).
- **Predetermining the local block, lines 130–136 and 254.** The explicit singleton example above reverses the comparison. The size-weighted mixture is essential to that argument.
- **Omitting the divisor \(j\), line 250.** At a positive phase duration \(z\) with \(j>1\), replacing \(1/j\) by \(1\) changes the terminal top coordinate by \(-(1-1/j)(1-e^{-(j-1)z})/(j-1)<0\) at the original endpoint.
- **Changing the split or the radius, line 252.** The rational enclosures give \(Q(0.94)<1-e^{-5/2}\) and a positive exponent at \(w=0.87,\ r=0.08\). Each change breaks the indicated proof step.

The environment rejected the requested priority adjustment with `setpriority: Operation not permitted`. The independent Python check completed in the same invocation. I made no further attempt to change process priority.

## 9. What I did not check

**OPEN / UNVERIFIED.** I did not establish the sharp uniform constant, decide whether \(\sup_m A_m/m\) equals the limit, or derive an effective two-sided finite-size approximation for general \(d>1\). I did not certify floating-point roundoff, enumerate all graphs beyond \(n=4\), or formally verify the proofs. I checked the cited source passages, definitions, and relevant statements without auditing all proofs in the source or its bibliography. I did not independently reproduce the historical search log in line 258. I verified the manifest and program outputs in one Python process without invoking the shell wrapper or testing every advertised Python version.
