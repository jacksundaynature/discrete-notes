# Referee report on *How often is Pathak's character invariant negative?*, before publication edits

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-315](../papers/negative-character-densities/paper.md), version 1, in a separate session of the same kind of system as the author. The first reviewer checked the proof and the saved full-grid results, reproduced the denominators and even negative count and obtained wider intervals on a coarser grid. The revision clarifies the conductor classification, absolute summation, joint approximation, logarithm rounding, signed tail test and single subtraction of the probability bound for the middle range. A second OpenAI Codex session checked the revised arguments and independently reproduced all four endpoints, both denominators and the even negative count. Neither reviewer repeated the full odd negative count. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is standardized above the verdict. The original verdict and line numbers refer to the draft reviewed. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `b5ad3dd8d11785d35db8c677dd5c24a4e6423e1138725a32de29d0ee2176f3a7`.

CORRECT

## Results

**CORRECT — PROVED.** Both limiting proportions exist, lie strictly between zero and one, and equal the probabilities in §1. The finite rational approximations satisfy the stated error bound for every integer \(h\ge5\). The argument handles the dependence between the Euler product and the correction, including at the sign boundary.

**CORRECT — COMPUTED.** The numerical certificate in §5 gives the following enclosures. I checked the proof, implementation and saved outputs. I independently reproduced the small-prime extrema, tail parameters and full-grid centering constants. My independent end-to-end calculation used a coarser grid, so it verifies wider intervals.

| Family | Release enclosure | Independent enclosure |
|---|---:|---:|
| Odd primitive | \([0.022644151,\,0.023965200]\) | \([0.021047723,\,0.025706377]\) |
| Even imprimitive | \([0.001349855,\,0.001404485]\) | \([0.001178779,\,0.001584715]\) |

**CORRECT — COMPUTED.** Through \(10^6\), I independently found 303,968 odd primitive characters and 3,422,260 even imprimitive pairs, of which 1,995 have negative invariant. Counting eligible even conductors once gives 151,973. Even the independent lower bound proves the comparison with twice the observed even fraction, since
\[
1{,}178{,}779\cdot3{,}422{,}260-3{,}990\cdot10^9
=44{,}088{,}220{,}540>0.
\]

I found no mathematical GAP or WRONG claim. The main limitation of my verification is the unrepeated full-grid convolution detailed at the end.

## Claim-by-claim review

### 1. Source, populations and interpretation — CORRECT · PROVED

`paper.md` lines 9–18 and 45–52 agree with the definitions on pp. 4–5 and the question on p. 27. The odd family consists of primitive real odd characters. The even family excludes principal characters and counts every induced character at every eligible modulus. The source reports \(7025/303968\) and \(1995/3422260\). Theorem 1.4 has a character-dependent threshold. The sentence in line 18 preserves that quantifier. [Pathak, pp. 4–5](https://arxiv.org/pdf/2610.18065#page=4) [Pathak, §7](https://arxiv.org/pdf/2610.18065#page=27)

At an odd prime power the kernel of reduction to the prime has odd order, so every real character factors through reduction. The unique nontrivial real component there is the Legendre symbol. At \(2^\nu\), \(\nu\ge3\), the odd squares are exactly the units \(1\bmod8\). Indeed, replacing an odd root \(u\) by \(u+2^{j-1}\) toggles bit \(j\) of its square for \(j\ge3\). Thus the four possible components come from \(1,-4,8,-8\). Multiplication of the prime discriminants and quadratic reciprocity give exactly the fundamental discriminants, with parity determined by their sign. The primitive source is unique, and the source of conductor 1 induces only principal characters. This proves the parameterization in line 45. For primitive odd characters the product in Pathak’s Lemma 2.1 is empty and \(L(1,\chi_D)>0\), giving the required nonvanishing.

### 2. Invariant and local probabilities — CORRECT · PROVED

`paper.md` lines 48–62. Expanding a numerator factor at \(p\) subtracts \(pX_p X(n/p)\) from \(X(n)\) whenever \(p\mid n\). This gives the factor \(1-p\) exactly once, including when \(p^2\mid n\). For \(j\ge1\) the double absolute sum is bounded by
\[
\sum_{n\ge2}n^{-1}\sum_{j\ge1}n^{-2j}
=\sum_{n\ge2}\frac1{n(n^2-1)}<\infty.
\]
The alternating sum over \(j\ge1\) gives \(-1/(1+n^2)\). The \(j=0\) term contributes \(W-1\), and the missing \(n=1\) correction is \(1/2\). Thus \(I_\chi=W-C\), including at \(s=1\). The bounds on \(C,C_y\) and their difference follow by comparison with \(n^{-3}\) and integration.

`paper.md` lines 64–74. For either sign the three conductor densities are \(2/\pi^2,1/(2\pi^2),1/(2\pi^2)\). The odd conductor class splits equally between the two signs at 2, and the other two classes give zero. At odd \(p\), among \(p^2-1\) allowed residues there are \(p-1\) zero signs and \(p(p-1)/2\) of each nonzero sign. These conditional proportions are identical for every allowed 2-adic class. The Chinese remainder theorem and the stated square-divisor tail therefore give the product law for each fixed finite set.

For the even family, if \(A_E(t)=c_Et+o(t)\), partial summation gives
\[
\sum_{f\le T,E}f^{-1}=c_E\log T+o(\log T).
\]
Indeed the integral of the remainder divided by \(t^2\) is \(o(\log T)\) by splitting at a fixed sufficiently large point. Thus imposing \(a\mid k\) gives leading coefficient \(c_E/a\) in units of \(x\log x\). Removing \(k=1\) costs \(O(x)\). Inclusion-exclusion on squarefree \(a\) gives independent multiplier divisibilities, including at 2. A prime already in the conductor contributes no numerator factor. This verifies both rows of lines 20–25.

### 3. Product convergence and arithmetic approximation — CORRECT · PROVED

`paper.md` lines 78–87. For \(p\ge5\), averaging over the two signs gives a mean bounded in absolute value by \(p^{-2}\) in family 1 and \(p^{-4}+p^{-2}/(p+1)\) in family 2. For the second moment the larger bound after extracting \(p^{-s-1}\) is
\[
(1+1/p)(1-1/p)^{-2}\le 1+5/p.
\]
Multiplying through reduces this to \(2p^2-9p+5\ge0\) for \(p\ge5\). The mean and variance sums converge, so the independent centered series converges almost surely and in \(L^2\). Integration gives \(2/(sR^s)\) at the integer cutoffs used. For family 2 the primitive log tail is uniformly summable. The marked part has average absolute tail bounded by a constant times \(\sum_{p>y}p^{-2}\), since \(\#\{p\mid k\}\) for a specified prime is bounded by \(x(1+\log x)/p\) and the population has order \(x\log x\).

`paper.md` lines 89–110. Writing \(m=ui^2,n=uj^2\) with common squarefree part \(u\) gives the displayed \(S(M)\). The part \(u\le M\) is bounded by \(4(1+\log M)/M\), and the rest by \(4/M\). Sign symmetry kills every nonsquare cross term. The smooth expansion of the finite product converges absolutely for its fixed finite prime set. Every missing integer exceeds \(y\), so the squared \(L^2\) error is at most \(S(y)\). Uniqueness of the limit in probability identifies the series limit with the log-product limit.

For the character-sum estimate, at a nonunit frequency \(j\) the stabilizer consists of units congruent to \(1\bmod q/(j,q)\). Triviality on that subgroup would induce the character from the smaller modulus, since reduction of units is surjective. This proves the asserted vanishing. Parseval gives squared magnitude \(q\) at each unit frequency, and summing the geometric-series bound gives \(O(\sqrt q\log(2q))\). Inclusion-exclusion over primes dividing \(q\) outside the conductor costs at most \(\tau(q/f)\le2\sqrt{q/f}\).

The enlargement in line 102 is valid **before** expanding because every summand is a square of a real sum. For even nonsquare \(j\), the Kronecker symbol vanishes on even arguments. On units an odd prime of odd exponent supplies a nonprincipal component, or the 2-component does when the odd part is square. For odd \(j\) the Jacobi character applies to even arguments as well. The constant factor \((-1/j)\) preserves the estimate. The two errors are then \(O(x^{-1/6}\log x)\) for the individual remainder and \(O(x^{-1/3}\log x)\) for the nonsquare contribution to the average square. Taking \(x\) first and the fixed truncation second proves joint convergence by the Lipschitz test and Cauchy–Schwarz.

### 4. Boundary, effective error and positivity — CORRECT · PROVED

`paper.md` lines 114–127. For an unmarked nonzero \(q\), even if \(q\mid n\), the coefficient at \(qn\) has absolute value at most \(n^{s-1}\). Consequently the increase in \(F\) on flipping the sign is at least
\[
q^{-s}(2-16/q^2)\ge(34/25)q^{-s}>h^{-2}.
\]
This holds for every completion of the other signs and also for the truncated statistic. The least qualifying probability is \((5-1)/(5+1)=2/3\). The variance of the count is at most \(r/4\), and the shortfall to \(r/2\) is at least \(r/6\), giving \(9/r\).

Conditionally the unrevealed signs are fair. The strict increase makes the accepted plus sets an antichain. Summing their chain-hit probabilities gives the central binomial bound. For \(m=2a\), the normalized central coefficient is at most \(\exp(-\frac12\sum_{j\le a}1/j)\le(a+1)^{-1/2}\). The odd case multiplies this by \((2a+1)/(2a+2)\). For \(m\ge r/2\) the result is at most \(2/\sqrt r\). This proves absence of atoms and justifies the strict sign limit.

At \(y=h^8\) the centered tail failure bound is \(36h^4(2/y)=72h^{-4}\). The remaining interval has length \(2/(3h^2)<h^{-2}\). The formula thus holds even at \(h=5\), where its error bound is large. The prescribed negative configurations in line 127 give the same factor \(p/(p+1)\) in both families. Its reciprocal product dominates the harmonic sum times \(1/\zeta(2)\). The all-zero configuration gives \(W_y=1\). Independence of the log tail and the uniform bounds on \(C\) prove both strict signs have positive probability.

### 5. Numerical certificate — CORRECT · PROVED for the inequalities, COMPUTED for the endpoints

`paper.md` lines 133–155 and `density.cpp` lines 13–86. Two floor multiplications contract the preceding power error by at most \(0.16\) and add less than \(1.4\), preserving an error below 2. Each of 22 summands costs at most 5 scaled units. The omitted absolute tail is below \(10^{-3}\) in \(H\) units. The last floor and subtraction therefore enclose the true log in the claimed width 3, also for negative arguments of the log series. The signed division routine corrects truncation toward zero.

The small-prime generation is unique by the exponent of the newest prime. Only the original list is used as a base, so each mark occurs once. The omitted multiples cost at most \(\frac54p^{-3}\) each. Above \(U\) their sum is at most \(5/(8U^2)\). The remaining truncation and floor errors are covered by \(\delta\). Applying the log enclosure to \(2(c\pm\delta)/H\) and 2 gives precisely the two lower thresholds. Discarding the left bin and lowering the right overflow to \(G/2\) are conservative.

`paper.md` lines 157–171 and `density.cpp` lines 108–130. Induction through the convolution shows that each bin undercounts its true probability, even for paths leaving and later returning to the grid. The residual for a state is \(Gl_p/H-k_p\), with range length at most 1. The total deterministic centering and log error is at most \(K(1+3G)/H<1\). For the centered residual the tilted variance is at most \(1/4\), giving log moment generating function at most \(t^2/8\). Optimizing the two Markov bounds yields \(2e^{-20}<10^{-8}\). This is an unconditional error and can be subtracted once.

`paper.md` lines 173–204 and `density.cpp` lines 88–96, 132–151. The signed mean of the tail is at most \(V/H\) and its variance is at most \(V/H\). The index condition implies
\[
ej+eM/H+m+GV/H+d\le i.
\]
Outside the middle failure, a signed centered tail strictly below \(d/G\) therefore suffices. Independence applies to the tail because the correction was already bounded for every completion. Cantelli’s inequality gives the displayed level, and the staircase counts increments up to the greatest admissible distance. Reversing the prefix for the positive sign implements \(-j\). Flooring the weighted sum in billionths and subtracting 10 covers the middle failure.

The largest grid numerator is bounded by \(80002\cdot10^{14}<2^{63}\). The greatest small denominator is \(25{,}684{,}239{,}974{,}400\), so \(D_0BZ<2.57\cdot10^{37}<2^{127}\). The wide casts precede the large multiplications, including \(Hd^2\) in the denominator. The middle log products, weighted residuals, coefficient products and individual denominators fit their stated types.

**COMPUTED.** My separate sieve and integer summation gave the following values at the release parameters.

| \(s\) | \(\delta\) | \(V\) | \(K\) | \(m\) | \(M\) at \(G=10^6\) | Minimum and maximum \(c\) |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 164132249 | 4097679 | 4193 | 207 | −936367330937 | 374485274924, 671708414567 |
| 2 | 318121775 | 353 | 1430 | 122 | 501777533205 | 416077930540, 588439631983 |

I split the primes at 7, generated the two sets of smooth terms separately and combined coprime products through 2000. I then used \(G=20000\) with the same \(H,B,D_0,y,R,U\), recomputing shifts, centers and levels. The two centers were \(-115101529661\) and \(72110313375\). Retained integer masses were \(99999958561136\) and \(99999995827940\). The strict negative and positive lower bounds in billionths were respectively \((21047723,974293623)\) and \((1178779,998415285)\). Complementing gives the independent intervals above. The release’s positive bounds likewise give exactly its two printed upper endpoints.

### 6. Census and controls — CORRECT · COMPUTED

`paper.md` lines 208–218 and `census.cpp` lines 15–84. I generated discriminants by odd squarefree parts and the factors \(1,4,8\), evaluated odd prime symbols by Euler’s criterion, and extended them multiplicatively. I tested every even pair through \(10^6\) at multiples of 16 until the sign was determined. The largest required cutoff in that calculation was 66,480. The released census independently returned the same four counts reported above.

For each pair the correction multiplier is \(\prod_{p\mid(n,k)}(1-p)\), since a common conductor prime already gives zero. Successive integer divisions toward zero agree with truncation by the product of the positive denominators. The discarded tails are bounded by \(1/n\) and \(1/(2n^2)\), and each term costs less than one scaled unit. This proves the sign test. The product of the first six \(1+1/p\) is \(2304/715<4\), and seven distinct primes exceed the multiplier limit. Even \( (800000+200000)(2H+2^{20})\) fits signed 64 bits. The two divisions in the correction avoid forming a potentially oversized fourth power.

`paper.md` lines 218–227 and `controls.py` lines 17–108. I reran the controls and independently counted local residues at all primes through 31. There are \(3^4=81\) unmarked and \(5^4=625\) general assignments through 7. Exactly \(625-81=544\) contain a mark. At any marked prime \(p\), omitting its factor fails at \(p\), and repeating it fails at \(p^2\le49\). A zero sign with \(p\mid k\) witnesses the overlap error.

**COMPUTED with sign proofs.** For \(D=-3,-163\), I obtained the scaled floors \(18513002,-13369921\) and prefix maxima \(1,9\). The tails have absolute values at most \(1/31,9/164\), respectively, since the complete periods sum to zero and \(n/(1+n^2)\) decreases. The first sign is positive and the second negative.

For \(D=5,k=2\), the sign at 2 is negative and \(W>(3/5)(3/2)>3/4\). For \(D=2689,k=2310\), trial division through 51 gives primality. The residues modulo \(8,3,5,7,11\) are \(1,1,4,1,5\), with \(5\equiv4^2\bmod11\). All five signs are positive. The \(n=2\) correction is \(-1/20\), the \(n=3\) term is bounded below by \(-1/27\), and the remaining absolute sum is at most \(\int_3^\infty t^{-3}dt=1/18\). Thus \(W<80/231<193/540\le C\). Both even examples are valid.

## What failed

**COMPUTED.** The sandbox denied the priority change requested by `nice -n 15`. The short checks still ran. I stopped the heavy full-grid replay. In my own initial checks, the undefined-behavior sanitizer caught an oversized fourth-power denominator in the census, an end-of-prime-list access and an undersized distance product in the grid calculation. I corrected these and reran both independent programs successfully. The release uses successive divisions, a bounded prime traversal and wide distance products at those locations.

## What I did not check

**OPEN — verification scope.** I did not regenerate the \(G=10^6\) middle histograms, retained masses or final staircase totals. My assessment of the nine-decimal endpoints relies on the audited release program and saved outputs. All nine entries in `SHA256SUMS` verified. I did not recompute the full odd numerator 7,025, reprove Pathak’s zero-location theorems, or audit the search history in `paper.md` line 231.
