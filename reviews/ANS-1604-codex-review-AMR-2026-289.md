# Independent referee report on *How far can the optimal Pascal row move?*, an earlier draft

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of version 1 of [AMR-2026-289](../papers/optimal-pascal-row/paper.md) in a separate session of the same kind of system as the author. The reviewer found a gap in the bound for a real cutoff in Theorem 2 and an incorrect minimum in the row 40 table. Another separate OpenAI Codex session checked the repaired inequality and the deletion certificate. It independently enumerated all 319,770 supports for n = 15 in rows 28–42 and confirmed the row 40 minimum of 15,486,757,846,560. The full revision, the expanded program and the publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `51d7d69adaffe65567c0deb6b7fb16ba25079211d83749ee0a121aa9026b9312`.

WRONG

The fixed-row table in §5, line 214, gives the wrong minimum for \(n=15,\ r=40\). The correct value is **\(15{,}486{,}757{,}846{,}560\)**. The saved output has the correct value. Row 34 still wins uniquely.

There is also a **GAP** at line 198 in the proof of Theorem 2. Since \(K=(\log x)^{10}\) is real, \(j>K\) does not imply \(j-1\ge K\). The weaker bound \(t<2(H+1)/K\) suffices for the stated sieve condition. **Both asymptotic theorems hold with this repair.**

Line references below refer to `paper.md` unless a program is named.

## Results

| Lines | Claim | Verdict | Status |
|---|---|---|---|
| 9–15, 41 | Problem, quantifiers, source and localization | CORRECT | PROVED |
| 45–57 | Reflection, deletion budget and Lemma 1 | CORRECT | PROVED |
| 59–75 | Lemma 2, small-prime savings | CORRECT | PROVED |
| 77–87 | Lemma 3, large-prime blocks and tail | CORRECT | PROVED |
| 17–26, 91–108 | Theorem 1, including uniformity and the prefix | CORRECT | PROVED |
| 112–114 | Lemma 4, exceptional row sizes | CORRECT | PROVED |
| 28–32, 116–123 | Theorem 2, first assertion and density consequence | CORRECT | PROVED |
| 129–148 | Lemma 5, covering with one deletion | CORRECT | PROVED |
| 150–190 | Lemma 6, progression and simultaneous sieve | CORRECT | PROVED |
| 192–202 | Theorem 2, second assertion | GAP at line 198 | PROVED after repair |
| 208–217 | Fixed-row table for \(n=15\) | WRONG at line 214 | COMPUTED, with an exact certificate below |
| 217 | Unique winning rows for \(2\le n\le20\) and agreement with the saved table | CORRECT | COMPUTED |
| 218–222 | \(h_-(21865)\ge7\) | CORRECT | COMPUTED |
| 223–224 | Finite geometry, covering and sieve checks | CORRECT | COMPUTED |
| 39, 228 | Typical and maximal orders | OPEN | OPEN |

## PROVED — Source, definitions and comparison with earlier results

**CORRECT, lines 9–15 and 41.** I read the locally available text of Huber v2, including (1.2)–(1.3), Theorem 1.3, Example 4.3, §5, Proposition 6.2 and §8, p. 17. The source optimizes over distinct values in one row and asks about \(r_n-(2n-2)\). Its localization applies to every optimal row. The manuscript’s use of the extreme offsets therefore handles ties in the right directions. The quoted decay rate agrees with Huber’s definition of \(\Phi\). The support and value attributed to Huber at \(n=15\) also agree. [Huber, version 2](https://arxiv.org/pdf/2609.23024v2)

Indeed, consecutive entries have ratio \((r-k)/(k+1)>1\) before the end of the distinct half-row. Thus \(n\) entries require \(r\ge2n-2\), and the largest selected entry is at least \(\binom r{n-1}\). This tends to infinity for fixed \(n\ge2\), so the optimum exists and only finitely many rows attain it. For \(n=1\), every row contains 1. In defining \(A_r(n)\), the minimum over \(r\) is understood to range over feasible rows.

## PROVED — Exponents and the common deletion budget

**CORRECT, lines 45–57, Lemma 1.** There are \(\lceil X/2\rceil\) distinct entries. Reflecting a choice of \(n\) leaves at most \(D=2(\lceil X/2\rceil-n)=h+(h\bmod2)\) holes. An omitted center counts once, so this is an upper bound even in that case.

For \(p^s\le X\), the factorial floor difference in \(\binom{X-1}{k}\) is one precisely when \(k\bmod p^s>(X-1)\bmod p^s\). It is zero for \(s\le v_p(X)=v\). For \(v<s\le a\), the condition becomes \(k\bmod p^s\ge X\bmod p^s\). Starting at \(s=v+1\), a smaller new digit cannot be compensated by any lower digits, and an equal new digit preserves the preceding inequality. Hence all \(a-v\) conditions hold exactly when the digits in places \(v,\ldots,a-1\) are at least the corresponding digits of \(X\). The lower \(v\) digits are unrestricted. Each of the \(b\) complete periods supplies \(\prod_{i<a}(p-d_i)\) positions. The last partial period fails the top condition. If \(v=a\), all valuations are zero and the positive-maximum count is inapplicable. Multiplication gives \(L(X)=\exp(\psi(X))/X\), also the identity of [Farhi](https://arxiv.org/abs/0906.2295).

**CORRECT, lines 59–75, Lemma 2.** Write \(U=\sqrt{h+1}\). Since \(s_p\log p\le\log X\), primes \(p\le U\) cost \(O(U\log X)\). At each omitted position \(i=k+1\), the product of its distinct prime divisors is at most \(i\), giving the total budget \(D\log X\).

If \(s_p\ge2\), then \(a-v\ge2\). At all multiples of \(p^{a-1}\), the bottom \(a-1\) digits of \(k\) equal \(p-1\), giving valuation at least \(a-1-v\). All these positions must be missing and there are at least \(p\) of them. For \(p>U\) their total cost, including exponent multiplicity, is \(O(D\log^2(2X)/U)\).

For \(s_p=1,\ a\ge2\), fixing those same bottom digits and taking the leading digit from \(0,\ldots,b-1\) and the next from \(d_{a-1},\ldots,p-1\) supplies \(bw\) maxima at multiples of \(p\), where \(w=p-d_{a-1}\). If \(bw\ge U\), the charge works again. Otherwise, with \(z=(X/(b+1))^{1/a}\),

\[
(b+1)(p-z)p^{a-1}
\le (b+1)(p^a-z^a)\le wp^{a-1}.
\]

Thus \(0<p-z<U/[b(b+1)]\). For each \(a\), summing \(1+U/[b(b+1)]\) over \(1\le b<U\) gives \(O(U)\) possible integers. There are \(O(\log(2X))\) exponents. Since \(D\le U^2\), these bounds imply the claimed estimate, including \(h=0\).

**CORRECT, lines 77–87, Lemma 3.** For \(p>\sqrt X,\ p\nmid X\), the only contributing floor has threshold \(X\bmod p=p-t\). In one-based positions this gives the \(j-1\) blocks ending at \(up\), each of length \(t\). An absent prime therefore requires \((j-1)t\le D\). Its first block starts strictly above \((X-D)/j\) and ends at most at \((X+D/(j-1))/j\). The upper endpoint for band \(j+1\) is below the lower endpoint for \(j\) exactly when \(X>(j+2)D\). This holds through the last adjacent pair \(J-1,J\). Choosing only the longest first block per band gives \(\sum_{j=2}^J t_j\le D\).

For \(j>J\), each absent prime uses at least \(J\) multiples in the omitted set. Two distinct primes above \(\sqrt X\) cannot share such a multiple up to \(X\). This proves the tail bound \(D\log X/J\).

## PROVED — Theorem 1

**CORRECT, lines 17–26 and 91–108.** The cited all-start and almost-all exponents are \(17/30\) and \(2/15\). In the almost-all result the exceptional set is for each fixed length and integer starts. The grid in the manuscript addresses precisely that quantifier. [Guth and Maynard, Corollaries 1.3 and 1.4](https://arxiv.org/pdf/2405.20552)

For a dyadic block meeting the claimed range, \(H\gg T^{\alpha+\varepsilon}\). The first positive grid length is \(\gg T^{\alpha+\varepsilon}/\log^{10}T\), exceeding \(V^{\alpha+\varepsilon/2}\) for \(V\asymp T/j\) and large \(T\). Lengths above \(V^{0.99}\) can be partitioned into comparable lengths of order \(V^{0.99}\) below the cutoff, with starts still comparable to \(V\). The all-start result applies to each part with a smaller fixed exponent margin.

For each \(j\), a bounded number of scales covers \(\lfloor N/j\rfloor\), each value having at most \(j+1\) preimages. There are \(O(\log^{10}T)\) lengths per block, \(O(\log T)\) blocks of \(H\) and \(O(\log^3T)\) bands. The exceptional count is consequently

\[
O_\varepsilon\!\left(T\log^{14}T\,
e^{-c'(\log T)^{1/4}}\right)=o(T).
\]

The same surviving \(n\) works for every relevant \(h\) and support.

Subtracting counts from a common grid origin and bracketing the two endpoints gives the stated unweighted error \(O(s/\log^2T+H/\log^{10}T)\). The common denominator \(\log u\) in the two main terms permits this subtraction even for short subintervals. Replacing it by \(\log(T/j)\) costs \(O(s/\log^2T)\). Weighting by \(\log p=\log(T/j)+O(1)\) gives error \(O(s/\log T+H/\log^9T)\). The endpoints lie in the stated grid range because \(h<2H\) and \(t_j\le D/(j-1)\). The summed lengths are at most \(D/2\), and \(JH/\log^9T=o(h)\).

For each exponent \(a\ge2\), consecutive \(a\)-th powers above \(N\) are spaced by \(\gg\sqrt N\), so the higher-power contribution is \(O((1+h/\sqrt N)\log^2 X)=o(h)\). The denominator change \(\log(X/N)\le h/N\) is negligible. The complete-row log cost increases by \(h+o(h)\). Lemmas 2 and 3 bound the saving by

\[
O(\sqrt{h+1}\log^3(2X))+D\log X/J+D/2+o(h)
=h/2+o(h).
\]

The cutoff ensures \((J+1)D<X\). Conversely, for \(X/2<p\le(X+h)/2\), the first divisible zero-based index is \(X-p\ge\lceil N/2\rceil=n\). The prefix saves the entire prime mass of this interval, \(h/2+o(h)\). Thus both the prefix and the optimum have the claimed slope. At \(h=0\) the full distinct row is compulsory. Huber’s bound places all optimal rows below the upper cutoff eventually. Shrinking \(\varepsilon\) absorbs the change from \(N\) to \(n\), and summing the dyadic exceptions gives natural density zero.

## PROVED — Theorem 2, early winners

**CORRECT, lines 112–114, Lemma 4.** For a fixed base and exponent, the positive tuple in the paper specifies \(X\) injectively. A product at most \(B\) contributes at least \(B^{-3}\) to the sum of inverse cubes. Thus the number is at most \(B^3\zeta(3)^{a+1}\). For \(2\le a\le5\) the extra factor is bounded and there are at most \(\sqrt V\) bases per exponent. For \(a\ge6\), \(V^{1/6}(5/4)^a\le V^{1/2}\) since \(2^a\le V\) and \((5/4)^3<2\). Summation proves the estimate.

**CORRECT, lines 116–123.** The discarded row sizes and higher prime powers cost \(O(\sqrt T(H+2)^4\log T)\) starts by summing over shifts. Ordinary primes cost \(O((H+1)T/\log T)\). Both are \(o(T)\). On the complement, the common LCM numerator and the strictly increasing denominator make \(N+H+1\) better than every earlier complete row. Hence an early winner must save a large prime. Its shift satisfies

\[
N+i=jp,\quad 2\le j\le H+2,\quad
1\le i\le H+(H+1)/(j-1),\quad i\equiv j-1\pmod2.
\]

The parity halves the leading shift count. The prime number theorem is uniform here because the smaller endpoints tend uniformly to infinity and the larger endpoints are asymptotically twice the smaller ones. Counting each \((j,i,p)\) once gives an upper bound on the fraction of starts of

\[
\frac{2+o(1)}{\log T}
\sum_{j=2}^{H+2}\frac{H/2+O(1+H/(j-1))}{j}
=\frac{H\log H+O(H)}{\log T}+o(1)=c+o(1).
\]

The trivial bound gives the minimum with 1. For any \(w(n)\to\infty\), the moving threshold in line 123 is eventually below the fixed-\(c\) threshold on each dyadic block. Taking \(c\downarrow0\) and summing dyadically proves the stated consequence.

## PROVED — Theorem 2, construction

**CORRECT, lines 129–148, Lemma 5.** Eventually \(K<z<x<y<x^2\) and \(y/x<K\). After the zero residues on \((z,x]\), a survivor with a prime factor above \(x\) is \(d\ell\) with \(\ell>x\) prime and \(d\le y/x\). Otherwise only primes through \(z\) and possibly the deleted prime occur.

For the latter class the Rankin bound gains at most the constant geometric factor stated for the deletion. Convexity on \([0,\log z]\) bounds \(q^{1-\sigma}\) by the chord joining 1 to \(u\). Since \(\sigma>3/4\), higher terms in the logarithm of the Euler product sum to \(O(1)\). The count is consequently at most

\[
y\exp(-u\log u+L_2+O(u+1))\ll y/L^5.
\]

For \(d\ell\), summing the prime-count upper bound over \(d\le y/x\) gives \(O(y\log K/L)\). Independent residues eliminate all but an expected fraction \(O(\log K/\log z)\), even with one deletion. Indeed,

\[
\frac{y(\log K)^2}{L\log z}
\ll \frac{xLL_3}{L_2^3}\frac{L_2^2}{L}\frac{L_2}{LL_3}
=O(x/L).
\]

The remaining \(O(x/L)\) shifts can each be assigned a different available prime in \((x,Cx]\) by taking \(C\) large. CRT completes the cover.

**CORRECT, lines 150–164, Lemma 6, initial count and conditions 1–2.** The progression result allows a single exceptional deletion, uniformity for reduced representatives, and \(Z>P^D\). Taking \(D_0>D\) handles the strict boundary. [Ford, Maynard and Tao, Lemma 3.1, equation (3.6)](https://arxiv.org/pdf/1511.04468)

The primorial size follows by the prime number theorem. Inclusion-exclusion counts coprime shifts in a length-\(W\) interval with error at most \(2^{\omega(M)}\). The chosen \(W\) makes the main term at least twice that error, and \(\log W=o(x)\) since \(\omega(M)=O(x/\log x)\) and \(M/\varphi(M)=O(\log x)\). The first coprime shift \(e>4H\) thus satisfies \(\log e=o(x)\). Inverting 2 modulo the odd \(M\) and imposing 1 at the remaining primes of \(P\) gives a reduced class. The cover through \(4H\) and the minimality of \(e\) cover every shift before \(e\).

After discarding \(z'<\sqrt Z\), the shifted integers are positive, exceed \(Cx\), and lie below \(3PZ\). For each fixed shift they are injective in \(z'\). The higher powers and Lemma 4 exceptions therefore cost at most the bound in lines 160–164. Dividing by \(Z/\log Z\) leaves \(\sqrt{P/Z}\exp(o(x))=o(1)\).

**CORRECT, lines 166–190, Lemma 6, condition 3.** For each allowed sieving prime the leading coefficients are units, and equal roots occur precisely at divisors of the displayed difference product. Every offending triple survives because the cofactors are below \(W_0\) and the prime factors exceed \(R\). The sieve counts all possible cofactors at once.

For squarefree allowed \(d\), the inversion formula gives \(\lambda_1=1\) and \(|\lambda_d|g(d)\le\sum_s|y_s|=1\). A survivor has only the divisor 1 in the weight sum. CRT gives exactly \(3^{\omega([d,t])}\) roots, so the total error is bounded by \(\sum_{d,t\le R}d^2t^2=O(R^6)\). At a shared prime \(q\), the factor \(1+1/f(q)=q/3=1/g(q)\) corrects double counting. Expanding over common divisors yields

\[
\sum_{d,t\le R}\lambda_d\lambda_t g([d,t])
=\sum_{s\le R}\frac{y_s^2}{f(s)}=\frac1G.
\]

In the restricted Euler product a prime appears with probability \(3/q\). Thus the mean log of the sampled integer is at most \(\frac14\log R+O(1)\). Markov’s inequality leaves at least half the weight at \(d\le R\). The nonzero difference product has log absolute value \(o(x)\), so its prime divisors above \(Cx\) have reciprocal sum \(o(1)\). Mertens’ estimate gives \(G\gg(\log Z/\log x)^3\). The relative cost of all pairs is

\[
O\!\left(\frac{H^2}{K}\frac{\log^2 x}{\log^2 Z}\right)
=O((\log x)^{-6}),
\]

and \(H^2R^6\ll H^2 Z^{3/8}=o(Z/\log Z)\). This proves the simultaneous exclusion.

**GAP, lines 192–200, specifically line 198.** The text says “Thus \(t\le(H+1)/K\).” The preceding bounds give \(t\le(H+1)/(j-1)\) and \(j>K\). Line 131 defines \(K=L^{10}\) without rounding. For example, \(K=10.9,\ j=11,\ H=109,\ t=11\) satisfy the two inequalities but \(11>110/10.9\). Even the row geometry is compatible with these numbers. Take \(q=101,\ X=1100,\ h=109,\ N=991,\ n=496\). Then \(j=\lceil1100/101\rceil=11,\ t=11\), and the ten blocks use exactly \(110=D\) reflected holes. This example addresses the inference, not the full asymptotic construction.

Replace the quoted sentence by

\[
j-1>K-1\ge K/2,\qquad
0<t\le\frac{H+1}{j-1}<\frac{2(H+1)}K
\quad(K>2).
\]

For a fixed row, \(i=X-m+t\), so two such shifts differ by **less than \(2(H+1)/K\)**. This is exactly within condition 3. Different saved primes cannot give the same shift because their product would exceed \(X^2/(H+2)^2>m+3H\), using \(m\gg P\sqrt Z\) and \(H\le x\log x\). The cover forces \(j>K\) because \(q>\sqrt X>Cx\) and the covered divisor must divide \(j\). No small-prime saving is possible by condition 2 and \(D\le H+1\). Hence at most one prime is saved and it is less than \(Y/K<p\).

Condition 1 makes the numerator constant through \(Y-1\). At \(X_*=2p-1\) the sole position divisible by \(p\) is the center. There are \(p-1\ge n\) other distinct entries since \(N\le m+2\) and \(e>4H\). Omitting the center gives cost at most \(A/(X_*p)\), strictly below every early cost because \(X_* > X\) and \(p>q\), including \(q=1\). This proves \(h_->H\).

**CORRECT, line 202.** Choose \(\kappa\) with \(C\kappa<\min(\delta/2,1/(D_0+1))\). Then \(P=T^{C\kappa+o(1)}\) and \(Z=\lfloor T/(2P)\rfloor\ge P^{D_0}\) eventually. Since \(p\le T/2+P\), the resulting \(n\le T\). For fixed \(e\), increasing \(p\) by one increases \(n\) by one. The number of distinct \(n\) is \(\gg T^{1-\delta/2}\log_2T/\log T>T^{1-\delta}\) eventually. Substitution gives

\[
H\sim\kappa\frac{\log T\,\log_2 T\,\log_4 T}{(\log_3 T)^3}.
\]

Any sufficiently small positive \(c_\delta<\kappa\) works. The factor multiplying \(\log T\) tends to infinity, giving the claimed unbounded ratio.

## COMPUTED — Independent exact checks

### WRONG — Fixed-row table, lines 208–217

Line 214 prints `1548675784560` for row 40. The correct entry is `15486757846560`, as in `output/rows.txt`. Only \(k=0,1\) among \(0,\ldots,20\) have \(\binom{40}{k}\) dividing the printed number. It cannot be the LCM of 15 distinct entries.

An exact certificate for the corrected minimum follows. The full row has LCM \(5{,}342{,}931{,}457{,}063{,}200\). Six of 21 half-row indices can be removed. For every prime power dividing the full LCM, I counted the indices divisible by it. The only nonempty sets of size at most six are

| Prime power | Indices |
|---:|---|
| 32 | 9, 11, 13, 15 |
| 27 | 14, 17 |
| 25 | 16, 17, 18, 19 |
| 7 | 6, 13, 20 |
| 11 | 8, 9, 10, 19, 20 |
| 23 | 18, 19, 20 |

Each removable power saves one factor of its base prime. The feasible pairs of powers are \((32,27),(32,7),(27,25),(27,7),(27,23),(25,23),(7,23),(11,23)\). The only feasible triple is \((27,25,23)\), whose union is \(\{14,16,17,18,19,20\}\). No larger family fits. The maximum divisor saved is \(3\cdot5\cdot23=345\). Keeping \(0,\ldots,13,15\) realizes

\[
\frac{5{,}342{,}931{,}457{,}063{,}200}{345}
=15{,}486{,}757{,}846{,}560.
\]

**CORRECT — Remaining entries and optimum, lines 208–217.** My independent program `audit.py` used the actual binomial coefficients. After each index it kept, for each attainable LCM, the greatest cardinality attaining it. This is exact because equal LCMs have identical future costs, and any support of size at least \(n\) contains an \(n\)-subset of no greater cost. I removed states only when too few indices remained or the LCM exceeded a feasible bound. For the fixed rows I used the first 15 coefficients as that row’s bound.

| \(r\) | \(A_r(15)\) | \(r\) | \(A_r(15)\) | \(r\) | \(A_r(15)\) |
|---:|---:|---:|---:|---:|---:|
| 28 | 80,313,433,200 | 33 | 223,534,911,600 | 38 | 1,191,289,065,120 |
| 29 | 77,636,318,760 | 34 | 72,382,733,280 | 39 | 1,161,506,838,492 |
| 30 | 1,164,544,781,400 | 35 | 211,116,305,400 | 40 | 15,486,757,846,560 |
| 31 | 265,447,707,525 | 36 | 584,629,768,800 | 41 | 4,123,097,868,240 |
| 32 | 257,403,837,600 | 37 | 2,163,130,144,560 | 42 | 57,723,370,155,360 |

The support \(0,\ldots,15\) except 8 gives \(72{,}382{,}733{,}280\) in row 34. Since \(\binom{43}{14}=78{,}378{,}960{,}360\) and the lower bound increases thereafter, row 34 is the unique winner and both offsets equal 6.

For \(n=2,\ldots,20\), the unique winning rows in order were

\[
2,5,8,9,11,14,14,17,20,21,24,25,27,34,35,35,35,39,39.
\]

The search began at \(2n-2\) and stopped at the first row with \(\binom r{n-1}\) strictly above the best known value. All 19 minima matched the saved A399069 table. In `programs/rows.py`, lines 88–129, increasing half-row coefficients justify the `break`, LCM monotonicity justifies pruning, and `bound+1` preserves global ties.

### CORRECT — The comparison at \(n=21865\), lines 218–222

For \(43729,\ldots,43742\) in order I obtained

\[
\begin{aligned}
&7\cdot6247,\quad 2\cdot5\cdot4373,\quad 3^2\cdot43\cdot113,\quad
2^2\cdot13\cdot29^2,\\
&101\cdot433,\quad 2\cdot3\cdot37\cdot197,\quad
5\cdot8747,\quad 2^3\cdot7\cdot11\cdot71,\\
&3\cdot61\cdot239,\quad 2\cdot19\cdot1151,\quad
191\cdot229,\quad 2^2\cdot3^7\cdot5,\quad
17\cdot31\cdot83,\quad 2\cdot21871.
\end{aligned}
\]

The first thirteen integers have at least two distinct prime factors. The last factor 21871 is prime. I tracked every half-row valuation by factoring the numerator and denominator in

\[
\binom{X-1}{k}=\binom{X-1}{k-1}\frac{X-k}{k}.
\]

For each prime I recorded a new peak when exceeded and counted all visits to the peak, including steps when its valuation stayed constant. The number of holes is \(\lfloor h/2\rfloor\). The complete list of removable positive peaks was

| \(h\) | Holes | Prime, exponent and zero-based peak indices | Denominator in \(A/\text{denominator}\) |
|---:|---:|---|---:|
| 0 | 0 | None | 43,729 |
| 1 | 0 | None | 43,730 |
| 2 | 1 | None | 43,731 |
| 3 | 1 | None | 43,732 |
| 4 | 2 | None | 43,733 |
| 5 | 2 | \(8747,\ 1,\ \{8746,17493\}\) | 382,541,298 |
| 6 | 3 | None | 43,735 |
| 12 | 6 | \(21871,\ 1,\ \{21870\}\) | 956,659,411 |

At each offset there is at most one removable peak and its exponent is one, so the indicated saving is simultaneously attainable and maximal. The last denominator exceeds all seven earlier ones. This proves \(h_-(21865)\ge7\).

### CORRECT — Geometry and sieve controls, lines 223–224

My second program `finite.py` used divisibility of actual binomial coefficients to identify maximizing positions, then took unions of the eligible first blocks. For \(2\le X\le400\) it counted **17,391** row-prime pairs. For \(0\le h\le X/3\), \(X-h\) odd and \((j+1)(D+1)<X\), it found **24,861** nonempty first-block unions and **13,529** strict overcounts from summing within a band. These counts are per eligible \((X,h,j)\), using all primes whose individual full blocks fit \(D\). The finite range is narrower than Lemma 3, whose proof covers the full stated condition.

At \(X=9\) the row is \(1,8,28,56,70,56,28,8,1\). The maximum 2-adic valuation is 3 at positions \(2,4,6,8\), whereas \(bw=2\). At \(X=5\) the row is \(1,4,6,4,1\), with only the center divisible by 3. The supplied half-row sweep in `programs/rows.py`, lines 132–158, adds a unit on each nonzero-residue interval, clips to the half-row, and resets the count when a higher peak appears. Its exact comparison through \(X=100\) passed on rerun.

For the finite covering check I used successive congruence adjustment for all 72 cutoff, length and single-exclusion combinations in the supplied prime pools. The first free shift exceeded the prescribed length in every case. An even representative of the free endpoint is coprime to the odd modulus and shares 2 with the doubled modulus. The three mean counts out of 21 were \(144/11,\ 2160/143,\ 40320/2431\), by counting reduced residues. The root tests covered 2,855 unordered shift pairs for the five indicated primes.

For the twelve sieve tests I independently formed the matrix \(B_{dt}=g([d,t])\) and solved \(Bv=\mathbf e_1\) by exact rational elimination. Normalizing by \(v_1\) gives the constrained weights and main term \(1/v_1\). All twelve values agreed with \(1/G\) and the saved output. Replacing the matrix by \(g(d)g(t)\) changed the answer in every case. The tests included the lower cutoffs \(5,7,11,13\) and truncations \(25,55,90\).

I verified all seven manifest entries and ran both supplied programs sequentially with assertions enabled, comparing captured output byte for byte with the saved files. Both matched. The two independent programs are `audit.py` and `finite.py` in the assigned working folder.

## What failed

- **WRONG, line 214.** Replace `1548675784560` with `15486757846560`. The saved program output already contains the correct row-40 minimum. Update the manifest after editing the manuscript.
- **GAP, line 198.** Replace \(t\le(H+1)/K\) with \(t\le(H+1)/(j-1)<2(H+1)/K\) for \(K>2\). Condition 3 already covers this distance.
- **COMPUTED — Access and execution limits.** Direct web retrieval of Huber v2 and the OEIS entry and b-file failed. I used the available local v2 text and saved sequence table. The sandbox rejected the `nice` priority adjustment on the first independent run. The Python process completed in about one second. I did not retry the priority change. The release runner creates temporary files in its own directory, so I verified the hashes and compared outputs in memory instead.

## What I did not check

- **OPEN.** The typical and maximal orders of the offset, and global optimality of the offset-12 witness at \(n=21865\), remain undetermined by this review.
- I checked the cited statements of Huber, Guth–Maynard and Ford–Maynard–Tao. I did not independently prove their analytic inputs, rerun Huber’s certification archive, or verify the provenance of the saved OEIS table against the live site.
- I did not audit the search history in §6, compute effective asymptotic thresholds, or produce a formal verification.
