# Independent referee report on AMR-2026-238, earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-238](../papers/graphical-descents-log-concavity/paper.md) in a separate session of the same kind of system as the author. The reviewer found the theorem correct and the draft’s factorial example wrong. A further separate OpenAI Codex session checked the corrected example. The full revision and added references were not reviewed again. The reviewer’s own verification programs are not included. A title is added above the original verdict. Operator names use mathop with roman letters. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `b6980249fac4d96488ebf4749b7ad26eec1e1de52a4b0ca1e010bef9f0f1a0d9`.

WRONG

**PROVED — The theorem is correct.** The error is confined to the example in `paper.md:79`. The stated polynomial and failing triple are wrong. The corrected polynomial still fails log-concavity after division by the common factorial. No later argument uses this example.

**COMPUTED — The finite checks in Section 9 are correct.** I reproduced the saved outputs and independently checked all rows through \(n=14\), including direct permutation scoring through \(n=8\).

**OPEN — The unrestricted case of Conjecture 5.1(i) remains unresolved by this proof.** The two asymptotic assertions have the quantifiers stated in the theorem. The paper gives no effective starting rank.

## 1. Results and proof review

Line references below are to `paper.md` unless another file is named.

### CORRECT — PROVED — Source, question and scope, lines 5–24, 391–399

I read the local text of [Li and Zheng, arXiv:2612.10295v1](https://arxiv.org/abs/2612.10295v1), including the definitions on pp. 2–4, the insertion recurrence on p. 8, the barred-permutation argument on pp. 16–17, symmetry on p. 19, Theorem 4.4 on p. 24 and Conjecture 5.1 on p. 26.

The threshold is indexed by the **right-hand letter** \(b\). The pair \((a,b)\) contributes a graphical descent when adjacent and \(a\ge s_b\), with missing thresholds infinite. It contributes a complementary inversion when \(a>b\) and \(a<s_b\), regardless of adjacency. Thus lines 9–16 use the correct statistic. Part (i) asks for weak log-concavity in \(q\) in each nonzero row. The paper correctly restricts strictness to internal triples. Taking \(S=\{2,\ldots,n\}\) gives \(s_b=b+1\), hence ordinary descents and major index with no complementary inversions.

Theorem 4.4 gives symmetry and unimodality. The example on line 393 has \(2^2<2\cdot3\). The cited interlacing abstract concerns roots in the descent variable for fixed positive \(q\), and the Eulerian-column abstract compares different permutation sizes. The distinctions drawn in Section 10 are accurate. [Reference 2](https://research.luminaryoddities.org/LO-2026-0493/v/1) · [Reference 3, edition 3](https://research.luminaryoddities.org/LO-2026-0635/v/3)

### CORRECT — PROVED — Positive expansion, support, symmetry and reflection, lines 28–73

At a threshold \(s_i\), the parameter \(j-\#\{s\le j\}\) repeats and equals \(s_i-i\). At every other step it increases by one. This gives precisely the parameters \(1,\ldots,r\) and the extras \(a_i\).

With \(m\) bars and \(j-1\) letters, exactly the slots immediately before letters with threshold at most \(j\) are forbidden. Crossing a bar or a complementary target increases the exponent by one. Crossing any other letter skips a forbidden slot. The legal increments therefore range from zero through \(m+j-\#\{s\le j\}-1\). If deletion exposed an unbarred descent \(uv\) from \(ujv\), then \(j>u\ge s_v\) would already have given an unbarred descent. This proves the identity in lines 30–35 in both directions.

Multiplying the series by \([m+a]=(1-q^a q^m)/(1-q)\) and adjusting the denominator gives the numerator transformation at line 37. At old height \(h\), a stay has factor \([a+h]\) and an up has factor \(q^{a+h}[N-a-h]\). At \(N=r+i\) the latter length is \(r+1-a_i+j_i\). Summing the old heights at the ups gives \(\binom d2\). The least possible sum of selected extras is the prefix sum, proving lines 45–61 and positivity for every \(0\le d\le k\). Each step increases height by at most one, so no other row occurs.

For an up ending at height \(h\), the increment in the sum of extreme degrees is
\[
2(a_i+h-1)+(r+i+1-a_i-h)-1
=a_i-1+(r+i)h-(r+i-1)(h-1).
\]
The stay increment is \(a_i+h-1\). This proves line 66. All products have interval support and the same center at the final height, so the minimum-offset term covers the union. Complementing the selected positions and mapping \(a\mapsto r+1-a\) preserves the lengths. The offset becomes
\[
\sum_{i=d+1}^k a_i-\sum_{i\notin D}a_i=Z.
\]
The generating identity permits reordering, proving the reflected formula even with ties.

### CORRECT — PROVED — All-rank cases, lines 75–77

The zero extension of an interval-supported log-concave sequence has nonnegative order-two Toeplitz minors by comparison of successive ratios wherever the cross product is positive. Otherwise the inequality is immediate. Cauchy–Binet preserves this property under finite convolution. This treats both single paths, including \(k=0\).

For all \(a_i=1\), the terms at series indices zero and one give
\[
F_1=[r]!\bigl([r+1](1+q)^k-[n+1]\bigr).
\]
The first product inside the parentheses has endpoint coefficients one and internal coefficients at least two. Indeed for \(1\le j<n\) the interval \([\max(0,j-r),\min(j,k)]\) contains at least two integers. For a triple \(a,b,c\), subtracting one changes the determinant by \(a+c-2b\). If this is negative, \(b-1\ge ((a-1)+(c-1))/2\) proves the inequality directly. The reflected family follows from line 72.

### WRONG — PROVED and COMPUTED — Factorial example, line 79

The sentence claims that the normalized quotient for \(n=6,S=\{2,6\}\) is “\([2][4](1+q^3)\), with a failing triple \(2,2,3\).”

Here \(r=4\), \(a=(1,4)\), \(m_1=1\). The two paths are

| Selected position | Offset | Lengths | Contribution after removing \([4]!\) |
|---|---:|---|---|
| \(1\) | \(0\) | \(4,5\) | \([4][5]\) |
| \(2\) | \(3\) | \(1,2\) | \(q^3[1][2]\) |

Consequently
\[
\frac{q^{-1}F_1}{[4]!}
=[4][5]+q^3[2]
=1+2q+3q^2+5q^3+5q^4+3q^5+2q^6+q^7.
\]
The failing triple is **\(2,3,5\)**, with determinant \(9-10=-1\). At \(q=1\) the actual row counts \(24\cdot22=528\) permutations. The printed expression predicts \(24\cdot16=384\).

Direct enumeration of all 720 permutations gave the coefficients of \(q^{-1}F_1\)
\[
1,5,14,30,52,74,88,88,74,52,30,14,5,1.
\]
Division by the coefficient vector \(1,3,5,6,5,3,1\) of \([4]!\) gives the quotient above with zero remainder. Replacing the displayed product and triple on line 79 repairs the example completely.

### CORRECT — PROVED — Local test and uniform bounds, lines 83–121

For an internal index in the left half, the tilted mean runs continuously from zero to the center, strictly increasingly because its derivative in \(\log x\) is the positive variance. The determinant is multiplied by \(x^{2b}/P_d(x)^2>0\). With the mean equal to \(b\), inversion gives
\[
s^3(2p_b-p_{b-1}-p_{b+1})
=\frac1{2\pi}\int_{-\pi s}^{\pi s}
s^2(2-2\cos(u/s))\phi(u/s)\,du.
\]
On bounded intervals use dominated convergence, and outside use the stated weighted tail condition. The positive limit implies \(p_b>(p_{b-1}+p_{b+1})/2\ge\sqrt{p_{b-1}p_{b+1}}\). An \(o(s)\) centering error contributes a phase tending to one.

For \(x\ge1/2\) and length \(l\ge2\), put \(L=\min(l,(1-x)^{-1})\), \(m=\lfloor L\rfloor\). The first \(m\) masses dominate a fixed positive multiple of the uniform law on the block because \(x^{m-1}\ge e^{-1}\) and \([l]_x\le L\). The support or geometric tail gives raw moments \(O(L^j)\) for \(1\le j\le3\). With two independent copies, a positive fraction of block pairs have differences between \(m/8\) and \(m/2\) for \(m\ge8\). On \(|\theta|\le4/m\) these yield a lower bound \(c m^2\theta^2\) on \(1-|\phi_U|^2\). Outside, the uniform block has modulus at most \(\pi/(m|\theta|)\le\pi/4\). For \(m<8\) the pair \(0,1\) suffices. For \(x<1/2\) its joint probability is at least \(x/4\), and the geometric tail gives all three upper moment bounds \(O(x)\). These arguments also give the variance lower bounds by taking the limit at zero.

The third-moment condition makes the largest individual variance \(o(V)\), so the Taylor remainders sum to \(o(1)\) on the stated scale and the quadratic terms give the Gaussian limit. In the first range the product modulus is bounded by
\[
\exp\{-cV\min(\theta^2,W^{-2})\}.
\]
After rescaling, the part beyond \(\sqrt V/W\) costs \(O(V^{3/2}e^{-cV/W^2})\), which vanishes under line 121. In the second range the bound is Gaussian on the entire integration interval whenever \(V\asymp nx\) and a positive fraction of lengths are nonunit. The error integral for a uniform error \(\epsilon\) is \(O(\epsilon s^3)\) for \(s\to\infty\).

### CORRECT — PROVED — Sparse thresholds, lines 125–138, 338–344

The factorial is independent of the residual variable \(Y\) under the tilt. When \(x\ge1/2\), its standard deviation is comparable to \(\sqrt n W\). If \(W=r\), the residual degree is \(O(kn)\). Otherwise reflection makes the cutoff at most \((r+1)/2\), since the two possible cutoffs sum to at most \(r+1\). Prefix up lengths are at least \(r/2\), all up lengths at most \(n\), and \(r\sim n\). Common stays cannot grow. The at most \(d\) new stays cost at most \((1+k/d)^d\le e^k\) together. Comparing with the prefix therefore bounds the offset tail by \(\min(1,\exp(O(k)-z/W))\), with zero offset at either extreme. Summation gives \(EY=O(kW)=o(s)\).

Each improving exchange lowers the integer offset by at least one. Recording the two difference sets relative to a minimum proves the count bound in lines 129–134. At \(z=3x/2<3/4\),
\[
E(3/2)^Y\le (1-z)^{-k-1}(1+\sqrt z)^{2k}.
\]
Jensen gives \(EY=O(k\sqrt x+x)\). Bounded \(nx\) would bound the mean of the factorial and \(Y\). Thus \(nx\to\infty\) when \(b\to\infty\), and \(EY=o(\sqrt{nx})\). In both ranges the centered residual divided by \(s\) tends to zero in probability. Its characteristic modulus is at most one, so the factorial supplies the local test.

At fixed degree \(j\), a path at offset \(i\le j\) with \(H\) units contributes between \(\binom{n-H}{j-i}\) and \(\binom{n+j-i-1}{j-i}\). These count distinct linear choices and unrestricted weak compositions. Here \(H\le k+1\) and \(N_i/N_0=O_i((1+k)^{2i})=o(n^i)\) for \(i>0\). Hence \(c_j\sim N_0n^j/j!\), giving a limiting determinant ratio \((b+1)/b>1\).

### CORRECT — PROVED — Central tilt for few ups, lines 142–181

Reflection permits \(1\le d\le n^{1/5}\) once the extreme and sparse cases are handled. For the reference product, the factorial contributes at least a constant times \(r\min(r,W)^2\) for \(r\ge2\), and the extras contribute at least a constant times \(kW^2d^2/(r+d)^2\). When \(r<d\) or \(r=1\), the extras give \(N\gg n\). Otherwise \(W\le2r\), and minimizing the resulting lower bound yields
\[
N\gg(nd^2)^{1/3},\qquad
\frac{d\log^2 n}{\sqrt N}\ll n^{-1/30}\log^2 n=o(1).
\]
The comparison with the prefix loses at most \(n^{3d}\) including the number of paths. The cutoff \(20d\log n\) therefore leaves probability at most \(n^{-17d}\).

When \(W<r+d\), \(\log(1/x)\ge1/W\) controls the offset and all effective lengths are capped by \(W\). When \(W=r+d\), \(Z\le rd\), and a decrement of a stay costs at least \(c/W\) in log weight. The total number of decrements equals the number of stay-before-up pairs. Thus the sum of effective up lengths is \(O(W(d+T))\) in the uncapped case too.

Adding an endpoint of mass \(p\) changes the mean by at most \(lp\) and the variance by at most \(2l^2p\). Summing through \(30W\log n\) uses \(\sum p\le T\). Beyond this, \(p\le n^{-30}\). The resulting errors in lines 177–178 are \(o(\sqrt V)\) and \(o(V)\) by the displayed bound on \(N\). The up variance is \(o(V)\), so the stays and factorial supply the Fourier decay. The largest effective length is \(o(\sqrt V)\), which bounds the third moment sum by \(o(V^{3/2})\). The exceptional paths cost \(O(n^{-12}n^2)\) in mean and \(O(n^{-12}n^{9/2})\) in the integral. Both vanish.

### CORRECT — PROVED — Small tilts above the transition, lines 185–231

For the pure law \(Q_z\), exchanging a deterministically chosen improving pair of gap at least \(j\) gives at most \(dn\) preimages per image, each of relative weight at most \(z^j\). Matching to a minimum while keeping common ties gives at most \(d\) strictly improving exchanges. Reversing them proves the partition bound at line 200.

For \(y>d^{2.1}\), the restricted tie prefix has size \(\min(C,\ell+\lfloor C/(2+y)\rfloor)\). In the uncapped case every factor in the ratio of binomial coefficients is at least \(1/(2(2+y))\), using \((\lfloor C/(2+y)\rfloor+1)/C\ge1/(2+y)\) for the last factor. In the capped case the fraction is one. The total stay loss is at most \(2xC/(2+y)\le2\). This proves the lower weight bound. Applying the exchange sum at \(x\) and \(4x/3<1\) yields the two exponential tails. Integrating beyond a sufficiently large multiple of \(d\log(2+y)\) gives the required exceptional first moment. Here \(d\log^2(2+y)=o(\sqrt y)\).

For \(d^{1.02}<y\le d^{2.1}\), \(n\ge d^5\) gives \(x\le d^{-2.9}\) and \(nx^2\le d^{-0.8}\). Monotonicity of inclusion probabilities implies the expected number selected in the prefix of length \(\lceil n/(2+y)\rceil\) is at least \(d/(2+y)\) unless it already covers the positions. Dividing by \(d\) bounds the probability of a hit below by \(1/(2+y)\). On a hit, the total unit loss in \(-\log A\) is \(O(1)\), and other losses are \(O(nx^2)\). Thus \(E_Q A\gg1/(2+y)\). Also each stay ratio is \((1-x^{L_i})/(1-x^{b_i})\ge1-x^{L_i}\), giving \(A\le e^{-T}\).

For the offset variance, the covariance of two inclusions has the sign of \(e_{d-2}e_d-e_{d-1}^2\) after removing their weights. The product of two-term generating polynomials has log-concave coefficients by line 75. Omissions have the same covariance sign. The two truncated groups each have variance at most \(400d\). A gap exceeding 20 forces an improving pair, and
\[
d^3 n\sum_{j>20}j^2 z^j=O(d^3 y z^{20})=o(1)
\]
uniformly for \(|\log(z/x)|\le1/2\). Hence the tilted log moment generating function has second derivative \(O(d)\). Exponential Markov gives line 229, and the loss \(O(2+y)\) is absorbed by the tail at \(\sqrt d\log^2(2+y)\).

Finally \(V\asymp y\). Summing \(l^2x^l\) past \(40\log(2+y)\) gives \(O(x(2+y)^{-20})\) per factor. The resulting mean and variance changes in line 231 are negligible in both ranges. The exceptional mean must be controlled in terms of \(y\), which the integrated offset tails and the uniform conditional length mean \(O(y)\) provide. The retained variance forces \(\gg n\) nonunit lengths. This verifies both local tests.

### CORRECT — PROVED — Two exchange lists and Bernoulli representation, lines 235–272

If \(d,y\) are bounded, summing \(dn x^j\) over \(j\ge1\) bounds the expected largest improving gap, and \(A\ge(1-x)^n\) is bounded below. Thus \(b\to\infty\) in this range forces \(d\to\infty\).

Without a gap of at least two, omitting below and selecting above the cutoff cannot occur together. A lower omission forces a selected cutoff or higher position, and an upper selection forces some missing position at or below the cutoff. Only the adjacent levels can change. Counting these changes gives the two lists, sharing exactly their minimum selections. Their first tilted ratios have product at most \(dnx^2\), so the smaller list beyond zero costs at most \(e^{\sqrt{dn}x}-1\) relative to the minimum. The exchange bound controls the other discarded paths. This proves the probability and first-moment estimates, since \(Z\le dG\) and
\[
E_Q[G;G\ge2]\le 2Q(G\ge2)+\sum_{j\ge3}Q(G\ge j)=O(dnx^2).
\]

For the kept polynomial \(\sum_j\binom Mj\binom C{L-j}z^j\), take the derivative of order \(M+C-L\) of \(\prod_i(w+z_i)\) at \(w=0\), divided by \((M+C-L)!\). When all inputs are in the upper half-plane, the logarithmic derivative has strictly negative imaginary part for \(\mathop{\mathrm{Im}}\nolimitsw\ge0\). Iteration puts the zeros of each nonconstant derivative strictly below the real axis. Let the \(C\) inputs tend to 1 from above. The specialized polynomial has degree \(\min(M,L)\) and positive constant, so continuity and conjugation give only negative real roots. Constants cause no difficulty. Factoring after tilting represents \(R\) as a sum of at most \(d\) independent Bernoullis. The ratio bound gives \(E R^2\le dy\), hence \(v\le\mu\le\sqrt{dy}\).

### CORRECT — PROVED — Conditioning and Fourier transfer, lines 276–334

When \(\tau>1\), there are fewer than \(d\) level-one positions. When \(\tau=1,C\le2d\), there are at most \(2d\). Including the factorial and ups gives at most \(3d+1\) units in these cases. Otherwise \(h\) counts precisely the initial unit stays and \(A=(1-x)^h(1+O(dx+nx^2))\).

For \(\tau=1,C>2d\), if the low-\(m\) range has positive mass, the ratio in line 295 is \(\gg d^{2-0.95-1.02}=d^{0.03}\) there. Iteration makes the probability of \(m<d^{0.95}\) exponentially small. The Bernoulli representation gives the stated concentration about \(Em\). Given \(m\), avoiding \(H\) positions costs at most \(e^{-mH/C}\). At \(H\) of order \(Cd^{-0.9}\) the exponent is at least of order \(d^{0.05}\). For the lower bound on normalization, the chance of hitting by \(\lfloor1/x\rfloor+1\) is at least a constant times \(\min(1,m/(Cx))\gg d^{-0.07}\), and then \((1-x)^h\) is bounded below. These estimates cover the case of no selected ones by the low-\(m\) bound.

Fixing the first selected position gives line 307 by choosing the remaining \(d-1-j\) ones from \(C-h-1\) places. The likelihood multiplier is the probability of avoiding the first \(h\) places and then selecting position \(h+1\), exactly line 313. Its log derivative on the typical interval is bounded by
\[
1/m+\sum_{i<h}(C-m-i)^{-1}=O(d^{-0.95}+h/C).
\]
Multiplying by \(2d^{2/3}\) gives \(o(1)\) uniformly. The exceptional multiplier ratio is at most \(d e^{O(d^{0.1})}\), dominated even after multiplication by \(d^2\) by the exceptional probability \(O(e^{-c d^{1/3}})\). Thus the typical normalized multiplier is \(1+o(1)\), giving mean error \(o(\sqrt{1+v})\) and variance error \(o(1+v)\) by comparing centered moments. The conditional polynomial again has only negative roots.

A nonunit length agrees with a Bernoulli of parameter \(x/(1+x)\) conditional on staying in \(\{0,1\}\). Its remaining probability and first-moment cost are \(O(x^2)\). Further units cost \(O(dx)\), and reweighting the offset costs \(O(d\epsilon)\) in mean. The bound \(hx\le y d^{-0.9}=o(\sqrt{1+y})\) holds throughout \(y\le d^{1.02}\). For clarity, the discarded mean estimate divided by \(\sqrt{1+y}\) is at most a constant times
\[
d^{0.07}(d^{-2}y+d^{-4}y^2)(d+y)/\sqrt{1+y}=o(1).
\]
This checks the boundary \(y=d^{1.02}\) as well as \(y\to0\).

If \(s^2=y+v\) stayed bounded while \(b\to\infty\), bounded variance would give an atom of mass at least a fixed \(c>0\) at \(j=\mu+O(1)\to\infty\). Near the upper endpoint the preceding ratio is \(O(y/j)\), contradicting the atom. Away from it, each fixed neighboring ratio has the same subsequential limit in \([0,\infty]\). A limit above one forces excessive mass going right, and one below one does so going left. A limit of one gives more than \(2/c\) neighbors of mass at least \(c/2\). This proves \(s\to\infty\).

The retained Bernoulli sums now have means \(b+o(s)\) and variances \((1+o(1))s^2\) uniformly. Their modulus bound follows from \(1-4p(1-p)\sin^2(\theta/2)\) for the squared modulus of a single factor. The replacement error is \(O(d^{-2.96}s^3)=o(1)\). On discarded paths use either the nonunit Gaussian bound or the unit suppression \(e^{-y/2}\). Their weighted integral is
\[
O\!\left(d^{0.07-0.98+3/4}\right)=O(d^{-0.16}),
\]
using \(s^2\le y+\sqrt{dy}\). This verifies the needed tail estimate even when \(y\) is bounded and \(v\) grows.

### CORRECT — PROVED — Fixed degrees and quantifiers, lines 346–373

For offset \(i>0\), the smaller list supplies at most \(N_0(\sqrt{dn})^i/i!\) selections. Exchanging one pair of gap at least two maps every other lost selection to offset at most \(i-2\), with at most \(dn\) preimages. After multiplication by \(n^{j-i}/(j-i)!\) and summation, the respective relative losses are \(O_j(\sqrt{d/n})\) against the minimum term and \(O_j(d/n)\) against the full weighted sum. This proves the equivalence with \(f_j\).

For \(\tau>1\) the unit count is at most \(2d+1\). For \(\tau=1\) the expected initial gap at retained index \(i\) is \((C-d+i)/(d-i+1)\), including \(d=i\). Thus the average unit count is \(o(n)\) in the stated regimes. The two coefficient bounds then imply \(c_j\sim f_j\) at each fixed \(j\). Differentiating \(j-1\) times and evaluating \((G')^2-GG''\ge0\) at zero gives
\[
(j!)^2g_j^2\ge (j-1)!(j+1)!\,g_{j-1}g_{j+1}.
\]
Approximating \(e^{nq}\) as in line 363 preserves the factor \(1+1/j\), which survives the relative errors.

In the remaining case \(d\) is fixed, \(\tau=1\), \(C/n\to\alpha>0\). The first upward ratio before tilting is \(O(1)\), so the positive kept indices give \(o(N_0n^j)\) in the weighted sum. The minimum paths have a uniform \(d\)-subset of the \(C\) ones. Avoiding the first \(\lfloor Cu\rfloor+1\) positions gives limiting survival \((1-u)^d\). The unit count differs from that initial gap by at most \(d+1\). Both coefficient bounds with \(n-H\) nonunit factors therefore yield the stated limit \(m_j/j!\). For \(p=1-\alpha U\), the nondecreasing density raises the mean under the weight \(jp^{j-1}\) to at least \(j/(j+1)\). Since \(m_{j+1}/m_j<1\),
\[
\frac{(m_j/j!)^2}{(m_{j-1}/(j-1)!)(m_{j+1}/(j+1)!)}
=\frac{j+1}{j}\frac{m_j/m_{j-1}}{m_{j+1}/m_j}>1.
\]

Any infinite failure sequence has a subsequence with fixed or diverging nearer distance. Reflection handles the opposite descent extreme, and the tilt ranges exhaust diverging distances. For the sparse assertion a failing row could be chosen separately at each failing rank, so the argument proves eventual strictness simultaneously for all rows along each stipulated sequence. The same contradiction with unrestricted choices of \(S,d\) in the first range gives the uniform quantifier on line 20.

## 2. Exact computations

### CORRECT — COMPUTED — Section 9, lines 377–387, and the release programs

I wrote `referee.py` and `check_counts.py` in the assigned working folder. The first uses direct permutation statistics and a rank-by-rank insertion recurrence on integer coefficient arrays. It follows the actual thresholds in rank order. The release instead reverses the extras and evaluates at a large integer.

For the independent recurrence, let \(k=|S|\) at the new rank \(n\). Inserting \(n\) into an old row of height \(d\) has \(n-k+d\) stable slots. They are the terminal slot, the old descent slots and the slots before the \(n-k-1\) old infinite-threshold letters. Scanning stable slots right to left gives increments \(0,\ldots,n-k+d-1\). For a slot after \(i\) letters, write \(u\) for infinite-threshold letters to the right and \(v\) for old descents strictly to the right. The increment is
\[
u+v-i\,1_{\{i\text{ old descent}\}}+(i+1)1_{\{\text{right letter has finite threshold}\}}.
\]
For an unstable slot this equals the stable slots to its right plus \(i\), hence the total stable count plus the unstable slots to its left. The remaining increments run from \(n-k+d\) through \(n-1\) and increase the height. I added these two ranges by integer difference arrays. Direct scoring used the two separate sums in the definition of \(J_V\).

| Cumulative range | Sets | Nonzero rows | Internal triples | Direct permutation/set pairs |
|---|---:|---:|---:|---:|
| \(n\le12\), direct through 7 | 4,095 | 24,576 | 802,842 | 347,741 |
| \(n\le14\), direct through 8 | 16,383 | 114,688 | 5,398,558 | 5,508,701 |

Every tested internal determinant was positive. I also checked the two extreme degrees, symmetry, interval positivity, total \(n!\) and the release coefficient digest through 12. The degree check used \(m_d=\sum_{i=1}^d s_i-d\) and the source's sum of extreme degrees \(\beta+nd\).

For line 377, \(S=\{2,5\}\) gives \(a=(1,3)\), so the normalized middle row is \([4]!([4]^2+q^2[3])\). The quotient coefficients are \(1,2,4,5,4,2,1\). Multiplication by \([4]!\) gives
\[
1,5,15,33,56,76,84,76,56,33,15,5,1
\]
as stated. The three minima \(0,1,5\) follow from the prefix formula and direct scoring.

For the offset check I also grouped selections by multiplicity at each distinct level. Choosing \(j\) out of \(u\) copies multiplies the count by \(\binom uj\), adds \(j\) to the size and \(ja\) to the level sum, and updates the highest selected and lowest omitted levels. This computes the gap restriction independently of the two-list formulas. Through rank 12 I obtained **261,625** nonempty selections, **133,121** with no improving gap of size at least two, and **36,301** counted by first selected one at cutoff one. The two lists, fixed-gap counts and squared integer loss bound all passed. For levels \((1,2,2)\) and \(d=2\), the two selections containing the one are minima and choosing both twos gives offset one. Omitting the lower exchange loses exactly the third selection.

### CORRECT — COMPUTED — Programs, controls and saved output

- `programs/check.py:11–64, 103–151` implements the direct score, reversed positive expansion, triangular extraction and digit recovery correctly. The final coefficients are bounded by \(12!<2^{32}\), and the maximum added degree at each rank \(N\) is at most \(N-1\). Signed intermediate values do not affect the final integer equality. The preorder serialization agrees with `README.md:16`.
- `programs/check.py:67–100` gives determinants \(4-6=-2\), \(0-1=-1\) and \(m^2-m(m+1)=-2^{60}\) for \(m=2^{60}\). The middle control is rejected at the support test. At \(n=4,S=\{2,4\}\) the direct middle row is \(q(1+q)^4\). Dropping shifts gives a nonzero constant term, and changing to \(\{2,3\}\) changes the zero-descent row from \([2]! [1][2]\) to \([2]![1]^2\).
- `programs/offsets.py:7–46, 49–68` includes all \(1\le d\le k\), the shared minimum once, and the first-gap formula for a selected one. Squaring the positive remainder in line 45 is equivalent to the required bound. The no-selected-one case is outside that first-position formula and is handled separately in the proof.
- I verified all seven entries of `SHA256SUMS` and ran both release programs sequentially with isolated Python and bytecode disabled. Both complete outputs matched their saved files byte for byte. The reported totals agree with `output/check.txt:32–34` and `output/offsets.txt:11–12`.

## 3. What failed

**WRONG — PROVED and COMPUTED.** Line 79 is the sole mathematical error I found. The printed quotient already fails at \(q=1\). The release tests check the full rows, and their selected examples in `programs/check.py:136–137` omit this quotient. They therefore pass despite the error. The replacement is \([4][5]+q^3[2]\) with failing triple \(2,3,5\). The theorem and its proof require no change.

## 4. What I did not check

**OPEN.** I did not establish an effective starting rank or settle the dense middle rows. I did not independently verify the full classification, rook-theoretic arguments or cited external proofs behind the source's Theorems 4.4–4.5. I checked the two secondary abstracts for their stated scope and did not audit the search history in line 395. I did not run `run_checks.sh` itself because lines 3–6 create a temporary directory in the read-only release. I verified the manifest and compared both program outputs directly. My independent enumeration stopped at rank 8 for direct scores, rank 12 for exchange counts and rank 14 for coefficient rows.
