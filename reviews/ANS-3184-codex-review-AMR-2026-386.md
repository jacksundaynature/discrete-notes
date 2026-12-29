# Referee report on *Extremal expected products for uniform intervals crossing zero*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-386](../papers/signed-uniform-products/paper.md), version 1, in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The referee found errors in the cutoff and logarithmic mean and a missing finiteness hypothesis. The overlap reviewer checked the repairs and all 30 grid extrema. The added prior-work citations received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `2b52b786486541bdde66a6e1a2e575abafb94f142fb84cc4d8f97e29af54210c`.

GAP

**PROVED — The uniform-interval theorem is correct after a local repair.** In `paper.md` lines 78–82, the mean of the logarithm is wrong. The correct mean is at the **upper endpoint** of the joint-mixability interval. The proposed constant product, both extremal values and the attaining laws all survive the correction.

**PROVED — The separate exchange claim on line 183 needs a finite-cost hypothesis.** It holds under the source paper’s moment assumption. As written for general continuous laws, it admits counterexamples if a minimum of \(-\infty\) is allowed.

**COMPUTED — All 30 finite optima agree with the saved output.** I independently reconstructed exact feasible masses and prices for both extrema in all 15 cases. My recalculation of the cube constants also agrees with the displayed digits. The numerical checks miss the erroneous mean identity.

# Results by claim

## 1. CORRECT — PROVED — Abstract, definitions and source question

`paper.md` lines 9, 13–19, 197–199.

I compared the objectives, assumptions, magnitude distributions, sign probabilities, parity tests and question with [Blier-Wong and Chen, v2, Sections 2–4 and 9](https://arxiv.org/pdf/2604.22667v2#page=23). The quotation on line 17 agrees with the sentence on page 23. Equations (2a–b) optimize over joint laws with given one-dimensional marginals. Assumption 1 includes finite absolute moments of order \(d\). Equations (4–5) use the same increasing rank for all magnitudes. Definition (6) and Theorems 1 and 2 give the stated almost-everywhere tests, with even negatives for the upper bound and odd negatives for the lower bound.

For a uniform interval, put \(D_i=L_i+U_i\) and \(e_i=\min(L_i,U_i)\). The magnitude density is \(2/D_i\) below \(e_i\) and \(1/D_i\) between \(e_i\) and the larger endpoint magnitude. The positive branch therefore has conditional probability \(1/2\) below rank \(2e_i/D_i\), followed by the indicator that the longer side is positive. With just one fair sign, all forced positions must be fixed in every sign vector of a convex representation. Fixing parity then fixes the remaining sign, contradicting fairness. This verifies the scope of the infeasible example. The abstract restricts the theorem to \(d\ge3\) and intervals strictly straddling zero, as does the proof.

The cited three-variable result treats uniform projections on the unit cube with cost \(xyz\). [Gladkov and Zimin, Theorem 1.2 and the discussion immediately following it](https://arxiv.org/pdf/1809.08554#page=3).

## 2. CORRECT — PROVED — Normalization, cutoff, marginals and value

`paper.md` lines 23–64.

Write \(Z_i=\epsilon_i X_i/D_i\) before sorting, with \(\epsilon_i\in\{-1,1\}\). The map on couplings is invertible and the product changes by \(\prod_i\epsilon_i/\prod_iD_i\). This gives the signs and scale in lines 29–31. If \(h_1\ge h_2\ge\cdots\) are the shorter normalized lengths, parity correction makes the largest two \(1-h_1,h_2\), whose sum is at most one. Ties, including \(h_1=1/2\), cause no problem.

For \(c=\min(a_1,1-a_1)\), all \(a_i\le c\) for \(i>1\). Hence \(S(c)=a_1-c\) and \(g(c)=a_1+c-1\) when \(c=1-a_1\), while \(g(c)=2a_1-1\) when \(c=a_1\). **There is a boundary qualification here**. If \(a_1<1/2\), then \(g(c)=2a_1-1<0\), contradicting the assertion on line 56 that \(g(c)=0\). For example, \(d=3\) and \(a=(2/5,2/5,2/5)\) give \(A=6/5\), \(c=2/5\), \(g(c)=-1/5\) and \(b=1/5\). The construction only needs \(g(c)\le0\). The same correction is required in line 147. **The endpoint equality itself is WRONG — PROVED**, with the preceding counterexample. The cutoff and the theorem remain correct.

Indeed \(g(0)=A-1\), so continuity gives a first zero for \(A\ge1\). For \(A=1\) it is zero. For \(A>1\) the left slope there is \(2-\#\{i:a_i\ge b\}\le0\), so \(a_2\ge b\), even at a breakpoint or the start of a flat zero interval. For \(A<1\), \(b=0\) and \(R=1-A\). In every case \(S(b)=1-R\).

At a fixed \(t\), any active index can be used as the negative coordinate since its omitted positive threshold is \(1-S(t)-t\). The outer mass is \(\sum_j(a_j-b)_+=1-R\). The negative part in coordinate \(i\) has density one on magnitudes \((b,a_i)\) when nonempty. The positive pushforward has density one because on each linear piece its multiplicity is \(n(t)-\mathbf1_{\{a_i>t\}}=y_i'(t)\). A flat piece has multiplicity zero. The endpoints are \(R-q_i(b)\) and \(1-a_i\).

Thus the residual interval in coordinate \(i\) is \([-q_i(b),R-q_i(b)]\). For \(A<1\) it is \([0,R]\). For \(A>1\) its magnitude cdf in mass units is \(2x\) up to \(q_i(b)\), then \(x+q_i(b)\) up to \(R-q_i(b)\). Inversion gives \(r_i(u)=\max(u/2,u-a_i)\) on \([0,R]\). Since \(a_2\ge b\), at least two signs are fair for \(0<u<2b\). Uniform odd parity among the fair signs preserves each fair marginal. The case \(A=1\) uses no residual mass. If \(b=a_1\), then \(S(b)=0\), so \(R=1\) and all \(a_i=1/2\).

Integrating the branch products gives the first term of line 48. The residual contribution to \(E[-\prod Z_i]\) is \(-R^{d+1}C_d\) in the positive cube and \(\int_0^R\prod_i r_i(u)\,du\) otherwise. The extra power of \(R\) in the cube comes from its unconditional mass.

## 3. GAP — PROVED repair — The positive-cube optimizer

`paper.md` lines 68–82.

**CORRECT — PROVED, lines 68–78 through the marginal count.** Put \(k=d-1\) and \(r=1-k\ell\). On \(0<\ell<1/(dk)\), the function \(\ell r\) is increasing and ends at \(1/d^2\). Hence the derivative of \(\log(r/\ell)-d(1-d\ell)\) is \(d^2-1/(\ell r)<0\). Its left limit is \(+\infty\). Its right endpoint value is \(2\log k-k+1/k\), zero at \(k=1\) and strictly decreasing for \(k>1\) since its derivative is \(-(k-1)^2/k^2\). This proves existence and uniqueness in the specified interval.

Each marginal receives density one on \((0,\ell)\) from its own small branch and density \(k/k=1\) on \((r,1)\) from the others. The missing mass is \(1-d\ell=r-\ell\).

**WRONG — PROVED, lines 80–82.** The displayed mean begins with \(v+\ell\log(r/\ell)/(r-\ell)\) and the instruction says “Apply this at the lower endpoint and exponentiate.” Both need correction. For \(T\) uniform on \([\ell,r]\), set \(v=\log\ell\), \(w=\log r\) and \(B=\ell r^k\). Direct integration gives

\[
\begin{aligned}
E\log T
&=\frac{r\log r-\ell\log\ell}{r-\ell}-1\\
&=v+\frac{r(w-v)}{r-\ell}-1\\
&=v+dr-1
=v+\frac{k}{d}(w-v)
=w-\frac{w-v}{d}
=\frac{\log B}{d}.
\end{aligned}
\]

Here \(w-v=d(r-\ell)\) and \(dr-1=k(r-\ell)\). The printed first expression equals \(v+d\ell\), which differs from the actual mean by \(w-v-1\). Also \(v+(w-v)/d=\log B/d\) would imply \((d-2)(w-v)=0\), impossible throughout the stated range.

The density of \(\log T\) is \(e^x/(r-\ell)\) on \([v,w]\). For \(d\) identical supports the mean inequality (2.2) reads \(dv+(w-v)\le dE\log T\le dw-(w-v)\). The increasing-density case is explicitly covered by reflection in the paragraph after Theorem 3.2. The corrected mean attains the upper endpoint. A joint mix therefore has sum \(\log B\) almost surely, and exponentiation gives the required product. [Wang and Wang, (2.2), Theorem 3.2 and following paragraph](https://www.math.uwaterloo.ca/~wang/papers/2015Wang-Wang-MOR.pdf#page=10).

For example, at \(d=3\) my numerical root gives \(\ell\approx0.0945415777881042\). The actual mean is approximately \(-0.925965031379\), while the first expression printed on line 80 gives approximately \(-2.075090831286\).

**CORRECT — PROVED, lines 84–95.** With the corrected coupling, the cost is \(d\int_0^\ell z(1-kz)^k\,dz+(r-\ell)B\). For the lower bound, the derivatives match at \(\ell,r\) because \(B=\ell r^k\) and \(1-r=k\ell\). Writing \(y=1-kz\), the derivative of \(h(z)+kh(y)\) is \(y^k-k^2zy^{k-1}\), the derivative of \(zy^k\). Equality at \(\ell\) propagates to zero. Hence \(h(0)=-kh(1)\), and strict increase gives \(h(1)>0\). On \([\ell,r]\), \(h\) is affine in \(\log z\), so the sum equals \(B\) at product \(B\).

Minimize \(\prod_i z_i-\sum_i h(z_i)\) on the compact cube. A zero gives a nonnegative difference by \(h(0)+kh(1)=0\). At an all-positive point with some \(z_i=1\), decreasing that coordinate improves the difference since \(h'(1)=0\). At an interior minimum every \(z_i h'(z_i)\) equals the product \(P\). The small branch \(z(1-kz)^k\) increases up to \(\ell\), the middle branch is \(B\), and the large branch \(z^k(1-z)/k\) decreases from \(r>k/d\). For \(0<P<B\) the two possible values are \(x\) and \(y=1-kx\), with \(x<\ell\). If \(m\) entries are small, \(x^m y^{d-m}=xy^k\) implies \((x/y)^{m-1}=1\), hence \(m=1\). This gives equality. At \(P=B\) the middle identity gives equality. This proves the inequality everywhere, tightness on the constructed law and scaling by \(R^d\).

## 4. CORRECT — PROVED — Signed dual bound with the endpoint correction

`paper.md` lines 97–159. Line 147 needs the same replacement of \(g(c)=0\) by \(g(c)\le0\) as line 56.

**Central potentials and extension, lines 99–125.** For \(A<1\), the preceding proof gives \(\phi_i(0)=kH\), \(\phi_i(R)=-H\) with \(H>0\). For \(A=1\) the sole central point has potential zero. For \(A>1\), the chain rule on each rank segment gives

\[
\frac{d}{du}\sum_i f_i(r_i(u))
=\sum_i r_i'(u)\prod_{j\ne i}r_j(u)=P_0'(u).
\]

Both sides integrate from zero. The slope of \(f_i(e^s)\) is \(P_0(r_i^{-1}(e^s))\), an increasing function of \(s\). This proves the required convexity even when the negative interval ends earlier than the positive one.

Along a moving negative endpoint, \(q_i=t\). Along a moving positive endpoint there is an active branch other than \(i\). Thus division of \(W\) by the moving magnitude always leaves a product of bounded factors. The extensions are continuous at zero and constant on stationary portions. For \(t>b\) the \(y_i\) are positive. In the borderline case \(A=1\), initially \(y_i=(d-1)t\). Hence \(W\) increases strictly whenever there is an outer interval. At \(b\) the branch sum is \(kH-kH\) for \(A<1\), zero for \(A=1\), or \(P_0(R)\) for \(A>1\). Its differential equals \(W\,d\log W=dW\). Active coordinates have identical magnitude quantiles up to \(R\) when \(A>1\), and identical thresholds throughout their shared activity. This proves equality on every branch.

**Odd negative sets, lines 127–152.** Let \(P=\prod_i|z_i|>0\). For \(P\le P_0(R)\), the log-coordinate tangent at the common rank with product \(P\) has slope \(P\) in each coordinate. It bounds the potential below on the full central magnitude interval and therefore on any shorter negative interval. Every extension slope is at least \(P_0(R)\). Summation cancels the logarithms and gives \(\sum_i\phi_i\ge P\). If \(b=a_1\) this covers all odd tuples.

For larger \(P\), the endpoint ratios \(a_i/(1-a_i)\) are decreasing and at most one for \(i>1\). Any nonempty odd set therefore has endpoint product at most \(W(a_1)\). Choose \(W(t)=w=P\). The two sign-specific minima in lines 135–139 follow by subtracting \(w\log x\). The resulting function is nonincreasing up to its moving threshold and nondecreasing afterwards, with a stopped threshold at the domain endpoint.

At \(w_0\) the initial differences are \(dH\) for \(A<1\), zero for \(A=1\), and nonnegative with \(\Delta_1=0\) for \(A>1\). In the last case the negative central magnitude range is contained in the positive range, where the adjusted potential decreases up to its positive endpoint. At vanishing endpoints \(W|\log x|\to0\) follows from \(W\le Cx\) on moving pieces.

On smooth pieces, put \(T=1-S(t)\). Cancellation of the endpoint terms gives

\[
\Delta_i'(w)=\log\left(\frac{T}{q_i}-1\right)
\ge \log\left(\frac{T}{t}-1\right)=\Delta_1'(w)
\]

since \(q_i\le t\) and \(T>t\). On \([b,c]\), convexity gives \(g(t)\le0\) from **both endpoint values being nonpositive**. Hence \(Y\ge t\). If \(t>c\) is possible, \(a_1>1/2\), and \(y_i=c+t-a_i\ge a_i\) for every \(i>1\). Thus \(\Delta_i\ge0\) for \(i>1\) and \(\Delta_i\ge\Delta_1\) for every \(i\), including across breaks by continuity. This proves \(\sum_{i\in J}\Delta_i\ge\Delta_1\) whether or not \(1\in J\). The branch equality then gives \(w\log P+w-w\log w=P\).

**Even negative sets and equality, lines 154–159.** For \(A\ge1\) all potentials are nonnegative. For \(A<1\) one negative suffices to give a sum at least \(kH-(d-1)H=0\). For all-positive entries, clamp each to \(R\), use the cube inequality and use monotonicity of the positive product. Continuity includes every zero tuple. The nonnegative continuous slack has integral zero on the proposed plan, and its integral is zero for a feasible law exactly when that law is concentrated on its zero set. This proves the optimizer characterization and both extrema after undoing normalization.

## 5. CORRECT — PROVED — Uniform examples and the bounded mixture

`paper.md` lines 163–181, 185.

For identical intervals in original units, \(1-k(a-t)=t\) gives \(s=(ka-1)/(k-1)\) when positive. Otherwise the leftover positive length is \(1-ka\). Each branch contributes mass \(dt/(1+a)\). The symmetric center contributes \(-2\int_0^s t^d\,dt/(1+a)\), while the positive center contributes \(c_0^{d+1}C_d/(1+a)\). For the upper bound, \(\prod_i X_i\le d^{-1}\sum_i|X_i|^d\), with equality under the stated common magnitudes and even signs. Integrating the marginal gives the displayed maximum. Above \(a<1\), odd parity is impossible.

- For \(d=3,\ a=3/4\), \(s=1/2\). The outer cost magnitude before dividing by \(7/4\) is \(3\int_{1/2}^{3/4}t(2t-1/2)^2\,dt=73/256\). The center adds \(1/32\). This gives \(m=-81/448\) and \(M=337/1792\).
- For \(d=3,\ a=1/4\), \(s=0\) and \(c_0=1/2\). The outer magnitude is \(3\int_0^{1/4}t(2t+1/2)^2\,dt=17/256\). The center contributes \(C_3/16\) before dividing by \(5/4\). Thus \(m=-17/320+C_3/20\) and \(M=257/1280\). The union bound gives \(1-3/5=2/5\), attained by the cube mass.
- For \((1/2,3/8,3/8)\), \(g(t)=1/4-t\) up to \(3/8\), so \(b=1/4\). The three terms on lines 176–178 are \(863/49152,\ 73/4096,\ 1/512\). Their sum is \(1835/49152\). Reflection in the first coordinate gives the opposite extremum. Above rank \(3/4\) the forced last two signs leave the first fair, which rules out either fixed parity.
- In the mixture on line 185, the negative probability is \(1/5+(1/100)(10/11)=23/110\). All-positive mass is at least \(41/110\). Without triple negatives, a negative product has one factor of magnitude at most ten and two of magnitude at most one. The identical-variable coupling has expectation
  \[
  -\frac15\frac{10^4-9^4}{4}+\frac{79}{400}
  +\frac1{100}\frac{1-10^4}{44}=-\frac{6961}{40}<-10.
  \]
  Fixed-marginal probability measures on the compact box form a weakly closed compact set, and cost is continuous there. A minimum exists and every minimizer has triple negatives.

## 6. WRONG as unrestricted — PROVED counterexample and repair — Exchange argument

`paper.md` line 183, “For general continuous laws without atoms at zero, in a minimizing plan two distinct positive-product sign patterns cannot each have positive mass.”

Take \(d=3\), \(U\) uniform on \((0,1)\) and \(T=(1-U)^{-2/5}-1\). Put \(X_i=S_iT\). Conditional on \(U\le1/2\) choose uniformly among \((+++),(+--),(-+-),(--+)\). Conditional on \(U>1/2\) choose uniformly among \((-++),(+-+),(++-),(---)\). Each sign is conditionally fair. Each marginal has continuous density \(\frac54(1+|x|)^{-7/2}\) on the whole line and no atom at zero. The positive part of the product has finite integral on \(U\le1/2\), and the negative part has infinite integral since \(T^3\) grows as \((1-U)^{-6/5}\). This plan attains \(-\infty\) in extended expectation and has **four** positive-product patterns of mass \(1/8\) each.

The lowest-positive-values assertion can fail separately. Use the same \(T\), take \((++-)\) on \(0<U<1/4\), \((+++)\) on \(1/4<U<1/2\), and the same random odd patterns above \(1/2\). The marginals are continuous without atoms, the objective is again \(-\infty\), and the unique positive-product pattern uses strictly larger first-coordinate values than the \((++-)\) rows.

**CORRECT — PROVED under the repair.** Add “for a minimizing plan with finite expected product” or retain Assumption 1 explicitly. Under that assumption Hölder gives finite absolute product expectation for every coupling. Select equal positive submasses of two positive-product patterns and pair them independently. Exchanging a differing coordinate preserves the two-point marginal sum in every coordinate and changes both products from positive to negative. For the second claim reflect the even negative set of the surviving pattern. If an all-positive row has \(x_i>y_i>0\) for a negative-product row, their other-coordinate products \(A_x,A_y\) satisfy \(A_x>0>A_y\). The decrease upon exchange is \((x_i-y_i)(A_x-A_y)>0\). Restrict to violating pairs and exchange only there. If needed, first restrict both rows to a bounded box of positive violating-pair mass, which exists by countable exhaustion. The changed costs are then bounded and strictly improve the finite objective. Absence of such pairs orders the positive submarginals up to null sets. This supplies both assertions in the intended finite setting.

## 7. CORRECT — PROVED and COMPUTED — Program, controls and saved output

`paper.md` lines 189–191, `programs/check.py` lines 25–154, `output/check.txt` lines 1–26.

**PROVED.** For decreasing \(a_i\),

\[
S(t)+2t-1=\max_{0\le j\le d}
\left(\sum_{i=1}^j a_i-1-(j-2)t\right).
\]

On \([0,c]\) the terms for \(j=0,1,2\) are nonpositive. The others impose the lower bounds used in the program for \(b\). The formulas for \(R\) and the cuts follow. Each integration piece has degree at most \(d\), so the rational interpolation rule applies to the polynomial pieces. The log root is numerical.

For bin labels \(j_i=0,\ldots,n-1\) and negative bin counts \(p_i\), the midpoint cost is \(\prod_i(2j_i+1-2p_i)/(2n)^d\). Unit mass per marginal bin gives total mass \(n\). Thus the code’s division by \(n(2n)^d\) is correct. Nonnegative row weights with all prescribed totals and prices whose sum on every row is at most the signed integer cost give matching bounds when their objectives agree. The code checks these facts with rational arithmetic, including every ordered tuple. Deleting positive mass breaks a marginal, and adding one to every price breaks a tight inequality. The unequal example’s inner term is \(1/512\), exactly the control perturbation.

Independent centered jitter in each selected bin preserves the conditional product expectation by independence. In the other direction expand the product with errors of size at most \(1/(2n)\), bound every nonempty error term in absolute value, and sum. This gives \(\prod_i(M_i+1/(2n))-\prod_iM_i\). Both continuous extrema therefore lie on the indicated sides of the finite extrema within that error.

**COMPUTED.** I ran `programs/check.py` directly with bytecode writing disabled and compared its captured output byte for byte with the saved file. It matched. The five manifest hashes also matched. I wrote a separate `independent.py` from the marginal constraints. It solves the price problem by an interior-point method, fixes redundant price coordinates, obtains masses from inequality multipliers, clears denominators, and checks every marginal, inequality and objective equality with integers. All 15 pairs matched exactly, including \(\pm589/16384\) for eight bins and \((4,3,3)\).

For the continuous comparison I used a separate piecewise-linear root search, three-node Gaussian integration for degrees through five, and decimal logarithms with a binomial expansion for the cube integral. The four numerical constants were

| \(d\) | \(C_d\) |
|---:|---:|
| 3 | 0.05480324107072 |
| 4 | 0.01909787306055 |
| 5 | 0.00686047424141 |
| 6 | 0.00249788489726 |

All 30 directional differences satisfied the rounding bound. They ranged from approximately \(0.00036621094\) to \(0.00599703703\) in unit-length coordinates.

I also enumerated all sorted lists with \(3\le d\le6\), \(a_i\in\{1/12,\ldots,11/12\}\) and \(a_1+a_2\le1\). The 1,337 lists comprised 127 with \(A<1\), 51 with \(A=1\), 84 with \(A>1,\ b=a_1\), and 1,075 other \(A>1\) lists. In 689 lists \(b>a_d\). I checked the mass identity, the branch filling increments and the threshold ratio comparisons at piece endpoints and midpoints. These computations supplement the continuous argument.

# What failed

1. **WRONG — PROVED, lines 56 and 147.** Replace \(g(c)=0\) by \(g(c)\le0\) at both uses. The equal \(2/5\) example gives \(g(c)=-1/5\). The first-zero argument and convexity comparison then work.
2. **GAP — PROVED repair, lines 78–82.** Replace the mean display by \(v+r(w-v)/(r-\ell)-1=w-(w-v)/d=\log B/d\) and apply the upper endpoint. The code checks the root equation and cost formula, so its passing controls do not test this inference.
3. **WRONG under extended expectations — PROVED, line 183.** Specify a finite minimizing expectation. The two heavy-tail examples show exactly where strict pointwise improvement can leave the integral at \(-\infty\).

# What I did not check

**OPEN in this review.** I did not reprove Wang and Wang’s joint-mixability theorem, audit all proofs in the three references, sample the constant-product mix, or classify its possible laws beyond the equality-set criterion. I did not verify the historical search log on line 193. I ran the Python checker directly because the shell runner creates a temporary file inside the read-only release. I did not run that wrapper in place. The finite certificates concern the listed midpoint problems, and the decimal computations give no certified interval enclosures for the logarithmic roots.
