# Referee report on *Coprimality of the integer parts of real polynomials*, before publication edits

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-312](../papers/coprime-polynomial-floors/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer checked both theorems, reproduced the counts and tested all five negative controls. The reviewer suggested clarifying the cutoff for primes and the count of triples. The text retains the original wording. A second OpenAI Codex session checked the source question and the prime estimates and independently reproduced the finite examples. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is standardized above the verdict. The original verdict and line numbers refer to the draft reviewed. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `2c107521a8da071db43c475f9847605f4242916bcb1abc70b2029792ea91e287`.

CORRECT

**PROVED — CORRECT.** Theorems 1 and 2 follow with the stated quantifiers and exponents. The abstract accurately describes their scope. The proof controls the union over large common divisors even when the divisor varies from row to row. Below the power cutoff, the choices of short relations and exceptional sets can be made once per sample size. This makes the prime summation valid.

**COMPUTED — CORRECT.** I reproduced the three tables of counts, the determinant and rank tests, the phase, orbit, elimination and signed-floor checks, and the five negative controls. The 1,685 triples in Section 7 count \((p,u,v)\) with at least one common root. Counting each root separately gives 1,760.

**OPEN — Scope of the review.** I found no unresolved mathematical step in the two theorems. The limitations of the source and computational checks are listed at the end.

Line references below are to `paper.md`, version 1, unless a different file is named.

## 1. Source, abstract and statements

**PROVED — CORRECT, lines 9–32 and 306, 312.** I read the opening four pages of the cited version. The source defines equidistribution using half-open boxes, takes all positive \(D\) and residues \(0\le u<D\), and divides the whole vector at \(Dn+u\) by \(D\). Its equation (1.2) includes the index \(n\). Equation (1.3) takes the joint gcd of \(s\) floors for \(s\ge2\) and asks whether total homogeneous equidistribution suffices for density \(1/\zeta(s)\). The manuscript answers that sufficiency question. The abstract's use of ordinary joint equidistribution is justified by Lemma 2. The statement concerns the gcd of the entire tuple, so no pairwise-coprimality hypothesis or conclusion is needed. [Source, pp. 1–4, especially (1.3)](https://arxiv.org/pdf/2611.02223#page=4) · [Version history](https://arxiv.org/abs/2611.02223)

**PROVED — CORRECT, lines 34–50.** The leading-coefficient condition supplies exactly the uniform estimate used after differencing. The exceptional set of second leading coefficients can be chosen independently of the lower coefficients and cutoffs. The constants indicated by \(O_F\) may depend on the polynomial pair. The claim of simultaneity is consistent with that dependence.

**PROVED — CORRECT, lines 306 and 313–316.** The gcds in the opening statements of [2–4] include the index. The block existence result in [5] has a different quantifier and conclusion. In the manuscript's example, \(5<4\sqrt2<6\), so \(5\mid\lfloor\sqrt2\,2^2\rfloor\) while \(5\nmid2\). [Champagne](https://arxiv.org/abs/2607.27533) · [Chatterjee, PDF](https://arxiv.org/pdf/2611.04345) · [Bergelson and Richter](https://arxiv.org/abs/1611.08044) · [Deshouillers and Naik](https://arxiv.org/pdf/2506.20956)

## 2. Inverse estimate and local distribution

### Lemma 1

**PROVED — CORRECT, lines 56–80.** The spacing argument, both inductions and the common-denominator conclusion work, including when the polynomial has actual degree below its stated bound.

For the spacing argument, among at least \(\sigma N\) hits the smallest consecutive gap is at most \(N/(\sigma N-1)\le2/\sigma\). Write this gap as \(b\) and put \(y=\|bx\|\le2u\). For every hit \(r\), the identity \(bx=k\pm y\) gives \(\|ry\|\le bu\). If \(y>0\), at most \(Ny+3\) integer centers can meet the range of \(ry\), each accounting for at most \(2bu/y+1\) integers \(r\). In line 65,
\[
2buN+Ny+3
\le (4/100+2/100+1/4)\sigma N
<\tfrac12\sigma N.
\]
Hence \(6bu/y\ge\sigma N/2\), giving the claimed bound. At \(y=0\) the conclusion is immediate.

For the inverse estimate, the geometric sum proves degree one. For \(d\ge2\), write \(\delta\) for the relative size of the sum and allow \(K\) to increase by factors polynomial in \(2/\delta\) with exponents depending only on \(d\). If fewer than \(\delta^2N/8\) positive lags have correlation of modulus at least \(\delta^2N/8\), bounding those lags by \(N\) and the others by the threshold gives
\[
\left|\sum e(P(n))\right|^2
\le N+\delta^2N^2/2<\delta^2N^2
\]
for sufficiently large \(N\). Each good lag has length at least \(\delta^2N/8\), and the leading coefficient of its difference is \(rdt_d\). Induction and pigeonholing supply a single \(q_0\le K\) for at least \(N/K\) lags with
\[
\|rdq_0t_d\|\le K N^{1-d}.
\]
The spacing result applies with \(\sigma=1/K\) and \(u=K N^{1-d}\) after a polynomial increase of the lower threshold on \(N\). It gives \(q_1=bdq_0\le K\) and \(|q_1t_d-a|\le K N^{-d}\).

The factor \(e(an^d/q_1)\) is periodic modulo \(q_1\), with Fourier coefficient absolute sum at most \(q_1\). The remaining leading factor has variation at most \(2\pi |t_d-a/q_1|N^d\). Partial summation therefore bounds the original modulus by \(q_1(1+2\pi K)\) times the largest initial-segment sum of a lower-degree phase with an added term \(vn/q_1\). Some such sum has modulus at least \(N/K\), hence length \(M\ge N/K\). Applying induction on that segment and multiplying its denominator by \(q_1\) clears the added term. For \(j<d\) the loss is at most \(q_1(N/M)^j\) times the inductive constant, and for \(j=d\) it is the second denominator times the top estimate. All are polynomial in \(2/\delta\). Below the finitely many polynomial thresholds, \(q=1\) works on increasing the final constant and exponent. This proves the simultaneous conclusion.

### Lemmas 2 and 3

**PROVED — CORRECT, lines 82–90.** If all nonconstant coefficients of a nonzero character combination are rational, clearing denominators makes a nonzero character constant modulo one. This contradicts equidistribution. Conversely, let \(j\ge1\) be the highest irrational coefficient index for a fixed character. Under \(F(Dn+u)/D\) that coefficient becomes \(D^{j-1}t_j\) plus a rational. Under an integer shift \(M\) it becomes \(t_j\) plus a rational whose denominator divides a fixed common denominator of the higher coefficients. For each bounded set of positive multipliers there are only finitely many resulting distances modulo one in the shift case, all positive. Lemma 1 thus gives uniform cancellation in \(M\). A fixed positive-length restriction on \(h/H\) gives another shifted interval of growing length. Applying character cancellation there and approximating box indicators proves the joint assertion, including the harmless endpoint \(h=H\).

**PROVED — CORRECT, lines 92–102.** For fixed dimension and degree, coefficient vectors of height one form a compact set. Any counterexample has a subsequence converging uniformly on the cube to a nonzero polynomial. Its zero set has measure zero by expanding in one variable, applying induction to a nonzero coefficient and using the finite root bound on the other fibers. For any \(u>0\), all sufficiently late near-zeros lie in the closed sublevel set of the limit at \(u\). Equidistribution bounds their upper proportion by its volume. Letting \(u\downarrow0\) proves uniformity, also along arbitrary choices of blocks.

For moving translations, a block-start translation preserves nonvanishing and degree. After this translation and normalization, the derivative bound on \([-1,2]^s\) is independent of the original coefficient size and translation. Moving the argument by \(o(1)\) changes the normalized value by \(o(1)\). The last incomplete block contributes at most \(\sqrt N\). This proves the corollary under the standing equidistribution hypothesis, even for translations with unbounded initial values.

## 3. Large common divisors

**PROVED — CORRECT, lines 104–134.** For \(r=j+k\ge1\) there are \(r+1\) choices of \(j,k\) and \(D-dr+1\) choices of \(i\). Summing the leading terms \(Dr-dr^2\) gives \(D^3/(6d^2)+O_d(D^2)\). The hypothesis implies \(d\ge1\), so the stipulated fixed \(D,\lambda\) exist.

In a qualifying row choose any common divisor \(m_n>N^\epsilon\). Each entry contains a positive power of one or both floors and is divisible by \(m_n\). A nonzero integral minor thus has absolute value at least the product of the chosen divisors, even with repeated prime factors across rows. An all-zero row already forces vanishing.

In the changed column a term of positive \(Y,Z\)-degree \(a+b\) has \(h\)-degree at most \(i+d(j+k-a-b)\). Its weight is at most \(D\), and only the original monomial has degree \(j+k\) in \(Y,Z\). The pure term cancels. Ordering by \(Y,Z\)-degree gives determinant one for this column operation. Upon evaluation the two parts are bounded respectively by \(H^D\) and \(O_{F,D}(N^D)\), since floor errors have modulus at most one and \(M+h\le N\). All vectors of the second kind lie in the span of the evaluations of \(1,h,\ldots,h^D\). Multilinearity bounds the determinant by
\[
O_{F,D}\!\left(H^{DM_D}N^{D(D+1)}\right).
\]
Its exponent per row is at most \(D\lambda+D(D+1)/M_D<3\epsilon/4\). This contradicts the row lower bound for large \(N\).

Consequently all qualifying rows together have deficient column rank, also when fewer than \(M_D\) rows qualify. Their common polynomial is nonzero because its monomials are distinct. The substitution in lines 128–134 has inverse \(x=h/H,\ y=f_1(M+h)-Y,\ z=f_2(M+h)-Z\). Its total degree bound follows from the weight restriction and \(d\ge1\). Lemmas 2 and 3 give \(o(H)\) uniformly per full block. The last \(O(H)\) indices cost \(o(N)\). This proves the union estimate for **all** positive integers \(m>N^\epsilon\).

## 4. Small common primes

### Minima, exceptional primes and Fourier cutoff

**PROVED — CORRECT, lines 138–170.** Bounded height bounds the integer vector itself. If the first minimum stayed bounded on a subsequence, a fixed nonzero vector on a further subsequence would have every nonconstant pairing integral, contrary to the hypothesis. Thus \(T\ge L\to\infty\).

Apply Lemma 1 to \(h\cdot F/p\) at levels \(p^{-3}\) and \(p^{-\rho}\). Multiplication by \(p\) clears the phase denominator in the errors, and \(|h|\le p^2\) costs two additional powers in the size of \(mh\). A fixed \(B\) suffices for both. With \(C_d\ge1\) and \(\rho=1/(4C_d)\), the second choice gives \(m\le C_dp^{1/4}<p\) for large \(p\). The resulting \(mh\) has height at most \(p^B\).

For an exceptional sequence \(p\to\infty,\ p\le N^\gamma\), a fixed nonzero scalar frequency with nonvanishing average would give a bounded positive \(q\) and a nonzero coefficient \(t_j\), \(j\ge1\), with
\[
|qat_j|/p=\|qat_j/p\|\ll N^{-j}.
\]
This is impossible since \(p=o(N)\). The shrinking target is contained eventually in every fixed \([0,u)\), \(u>0\). Scalar equidistribution therefore gives \(o(N)\) hits for each such sequence, uniformly by subsequence contradiction. A bounded number of these primes costs \(o(N)\).

The smooth periodization majorizes hits because residues of \(F(n)\) at a hit belong to \([0,1)^2\) modulo \(p\). Its translates have disjoint supports for \(p\ge5\). Integration by parts gives the stated \(p^{-2}(1+|h|/p)^{-8}\) bound. Summing on shells of size \(8k\) gives bounded total mass and tail
\[
O\!\left(p^6\sum_{k>p^2} k^{-7}\right)=O(p^{-6}).
\]
If \(p^B<L\), no frequency through the cutoff can have modulus at least \(p^{-3}\) except zero. The constant coefficient is \(O(p^{-2})\), proving line 170.

### One independent relation

**PROVED — CORRECT, lines 172–182.** Fix \(w\) and its nearest integers once per \(N\). For \(L\le p^B<T\), every frequency reaching the first threshold is parallel to \(w=g r\), with \(r\) primitive. Thus \(h=sr\) and \(mh=tr\) with \(t=ms\). Both \(|t|\) and \(g\) are at most \(p^B\). Subtraction of the two approximations gives
\[
|t a_j-gp z_j|\le 2p^{2B}/N\le 2N^{-98/100}<1
\]
for large \(N\). The integer on the left vanishes.

If \(a_j\ne0\), the product of distinct exceptional primes dividing it is at most \(O_F(L)\). Each is at least \(L^{1/B}\), giving \(O_{F,B}(1)\) exceptions tending to infinity. For the others the stronger threshold forces \(p\mid ms\), hence \(p\mid s\). Summing the Fourier decay along multiples of \(r\) gives \(O(p^{-1})\) since \(|r|\ge1\), and along multiples of \(pr\) gives \(O(p^{-2})\). The remaining parallel frequencies have modulus below \(p^{-\rho}\), and the nonparallel ones below \(p^{-3}\) through the cutoff. Including the tail gives a summable bound with total \(O_F(R^{-\rho})\) for the normalized counts.

**PROVED — CORRECT, lines 184–199.** When all \(a_j=0\), the nonconstant pairings are at most \(L N^{-j}\) in absolute value. The constant contributes \(O_F(L)\), so the polynomial \(w\cdot F\) and its derivative have the claimed bounds. The projected translation in line 187 satisfies
\[
w\cdot(\{F(n)\}+b_N(n))=-U_b(n).
\]
Its variation over a square-root block is \(O_F(L/\sqrt N)=o(1)\) because a nonempty one-relation range implies \(L\le N^{1/100}\). Lemma 3 handles the union over the nine shifts. For \(p>L^2\), divisibility of \(U_0=O_F(L)\) forces its vanishing for large \(L\).

For the remaining primes in this case, \(v=(r_2,-r_1)\) is nonzero modulo every prime. Translation averaging preserves each parallel character, and the change for each nonparallel frequency is bounded by twice its original sample modulus times the coefficient modulus. The tail costs \(O(p^{-6})\). On the support of the translated majorant, the integral part relative to a period has each component in \(\{-1,0,1\}\), also for negative inputs. Each shift permits at most one residue of \(\ell\) and forces \(p\mid U_b(n)\). This implication remains valid if \(p\mid g\).

Outside \(Z\), each nonzero \(U_b(n)=O_F(L)\) has boundedly many distinct prime divisors \(\ge L^{1/B}\). The sum of the orbit averages there is \(O_{F,B}(L^{-1/B})\). On \(Z\) it is bounded by \(9\sum_{L^{1/B}\le p\le L^2}1/p\). The binomial inequality gives at most \(2/j\) for the reciprocal sum in each dyadic interval of index \(j\ge1\). Summing from \((\log_2 L)/B+O(1)\) to \(2\log_2 L+O(1)\) gives \(O_B(1)\). Thus the exceptional indices cost \(o(N)\) even after summation. The cancellation error sums to \(O(NR^{-2})\). The argument uses only primes still satisfying \(p^B<T\) when it applies the Fourier cancellation.

### Two independent relations

**PROVED — CORRECT, lines 201–211.** Use the same two minimizing rows for all primes of this range at a given \(N\). Their determinant is nonzero and has absolute value \(q\le2T^2\). The signed adjugate has entries of size at most \(T\), giving
\[
q\alpha_j-Cb_j=C(V\alpha_j-b_j)=O(T^2N^{-j}).
\]
The constant term \(qF(0)\) is \(O_F(T^2)\). Summing and differentiating on \([1,N]\) proves both bounds for \(E\). If \(t_j\ne0\) is a nonconstant coefficient of \(f_1\), the corresponding integer coefficient of \(P_1\) differs from \(qt_j\) by \(O(T^2/N)=o(1)\), while \(|qt_j|\ge|t_j|\). It is nonzero for large \(N\). The product of this coefficient in absolute value and \(q\) is \(O_F(T^4)\), so only boundedly many primes at least \(T^{1/B}\) divide it. The scalar exception argument applies.

The substitution matrix for degree at most \(2d\) has \(2d^2+3d+1\) columns and \(2d^2+1\) rows. Its entries are \(O_F(T^{4d})\). A maximal nonsingular minor and one further column give an integral dependence by clearing that minor. The coefficient on the further column is nonzero, and fixed-size determinant bounds give polynomial height in \(T\). This proves the asserted identity even if the rank is smaller than the number of rows.

**PROVED — CORRECT, lines 213–233.** For a hit, \(u=P-qA\equiv P\pmod p\), so \(p\mid J(u)\). The polynomial \(J(qX,qY)\) is nonzero since \(q>0\). The variation of \(-E/q\) over a square-root block is \(O_F(T^2/\sqrt N)=o(1)\). Lemma 3 therefore gives \(o(N)\) indices with \(J(u)=0\) for the entire range.

Each nonconstant coordinate of \(E\) crosses or touches at most \(O_F(1+T^2)\) integer levels with at most \(d\) preimages each. Singleton endpoints handle exact integer contacts. Constant coordinates require no subdivision. On each resulting piece and progression modulo \(q\), write \(P_i=qk_i+r_i\), \(0\le r_i<q\). Since \(r_i+\lfloor E_i\rfloor\) is integral, adding \(\{E_i\}<1\) cannot pass the next multiple of \(q\). This proves the floor formula even for \(E_i<0\) and \(q=1\).

Now \(|u|\ll_F T^2\). A fixed nonzero \(J(u)\) has size at most \(O_F(T^{O_d(1)})\), giving boundedly many possible primes \(\ge T^{1/B}\) per piece and progression. The excluded leading or other nonconstant coefficient ensures that \(P_1-u_1\) is a nonzero polynomial modulo each remaining prime. Its at most \(d\) roots and the invertible step \(q\) give at most \(d(M/p+1)\) hits on a progression of length \(M\). The lengths sum to at most \(N\), and there are \(O_F((1+T^2)q)\) classes. The resulting bound is
\[
O_{F,B}\big(NT^{-1/B}+T^2+T^4\big)=o(N)
\]
because \(T\to\infty\) and \(T\le N^{1/100}\) whenever this range occurs. No uniform lower bound on the rate of growth of \(T\) is needed.

## 5. Completion of Theorem 1

**PROVED — CORRECT, lines 235–239.** The three alternatives \(p^B<L\), \(L\le p^B<T\), \(T\le p^B\) cover both equalities, including \(L=T\). The first costs \(O(N/R)\), the second \(o(N)+O_F(NR^{-\rho})\), and the third \(o(N)\). Section 3 handles \(p>N^\gamma\) for fixed \(\gamma>0\). Taking \(N\to\infty\) first and \(R\to\infty\) second proves the claimed prime tail. Extending a pair character by zeros proves inheritance for every pair.

For any real \(x\) and integer \(m\ge1\), write \(\lfloor x\rfloor=mk+r\) with \(0\le r<m\). Then \(\{x/m\}=(r+\{x\})/m\), so the box in line 239 is exact. Each residue class has asymptotic proportion \(1/m\), and the possible omitted initial term in the progression has zero density. The joint divisibility density is \(m^{-s}\). Finite inclusion-exclusion gives \(\prod_{p\le R}(1-p^{-s})\). Any index passing the finite sieve but failing coprimality has a common prime above \(R\) in the first pair. The all-zero tuple fails every sieve containing a prime. Taking limits gives \(1/\zeta(s)\) by absolute convergence for \(s\ge2\).

## 6. Theorem 2 and examples

**PROVED — CORRECT, lines 243–259.** For \(h_2\ne0\), multiplication by \(h_2\) preserves uniform measure on the circle. The sum of exceptional measures is bounded by \(\sum_{j\ge1}16j^{-2}\). Tail union bounds and exclusion of exact relations give one positive constant for almost every \(\beta\), with \(h_2=0\) covered by bad approximability. The full-measure set depends only on the leading coefficients.

For the quadratic sum let \(z_n\) be the summands extended by zero. Cauchy–Schwarz on the sum of \(U\) translates bounds the square of the normalized average by
\[
\frac{M+U}{M^2U^2}
\left(MU+2\sum_{r=1}^{U-1}(U-r)
\left|\sum_n z_{n+r}\overline{z_n}\right|\right).
\]
The lag slope is \(2rh\cdot\theta/q\) independently of the starting point and lower coefficients. Since \(\|x/q\|\ge\|x\|/q\), the reciprocal of its distance is \(O_{c_0}(q(r|h|)^3)\). The second term is bounded by \(O_{c_0}(M^{-1+1/100+3/8})\), smaller than \(O_{c_0}(M^{-1/16})\). Thus \(|S|\ll_{c_0}M^{-1/32}\).

The kernel satisfies \(K_J(t)\ll\min(J,1/(J\|t\|^2))\), so its tail beyond \(J^{-1/2}\) is \(O(J^{-1/2})\). Enlarging and shrinking the intervals and convolving gives pointwise upper and lower bounds with this additive error, including boundary points. The product of the interval coefficient sums is \(O(\log^2(2J))\). Hence the error is \(O_{c_0}(M^{-1/32}\log^2(2M))=O_{c_0}(M^{-1/40})\). Applying it to \([0,1/q)^2\) gives the formula for every integer \(q\) in range.

**PROVED — CORRECT, lines 261–270.** In one dimension the excluded length after at most \(D\) choices is at most \(Da/(D+1)<a\). Interpolation at the selected points bounds the height by \(O_D(ua^{-D})\). In dimension \(l\), the exceptional base has measure \(O_{D,l}((u^{(l-1)/l})^{1/((l-1)D)})\). Outside it the fiber has length \(O_D((u/u^{(l-1)/l})^{1/D})\). Both exponents are \(1/(lD)\).

After normalization, the derivative bound places every box touching the zero set inside the sublevel set at \(C_D/J\). For small \(J\) enlarge the constant and use volume one. For large \(H\), \(M\asymp H^{199/200}\) gives \(M^{-1/40}\ll H^{-199/8000}\ll J^{-2}\). Each such box holds \(O_{c_0}(H/J^3)\) points. Multiplying by the number of boxes gives proportion \(O_{D,c_0}(H^{-1/(600D)})\). All estimates are uniform in the translate and normalized polynomial.

**PROVED — CORRECT, lines 272–280.** Summing the columns by first fixing the exponent \(i\) gives
\[
M_D=\sum_{i=0}^D \frac{t_i(t_i+3)}2,\qquad
t_i=\left\lfloor\frac{D-i}{2}\right\rfloor .
\]
For \(D=10000\) this is \(41\,704\,167\,500>200D(D+1)\). Thus the determinant exponent per row is below \(1/100\). The explicit \(\lambda=1/(400D)\) gives equality in the auxiliary choice \(D\lambda=\epsilon/4\) for \(\epsilon=1/100\). The determinant bound itself is strict since \(1/400+1/200<1/100\). The saving is \(\eta=1/(240000D^2)\), and the last partial block is absorbed.

The summed box error is \(O_F(N^{1-1/40+1/100})=O_F(N^{1-3/200})\). The binomial bound on \((m,2m]\) gives at most \(m\log4/\log m\) primes for \(m\ge2\). Using \(m=\lceil Y\rceil\) adds at most one prime below or at \(m\). Summing over \(Y=2^jR\) gives \(\sum_{p>R}p^{-2}\ll1/(R\log(2R))\). For \(R>X\) the entire union is contained in the large-divisor union.

For the truncated Möbius sum the main-term tail is \(O(N/X)\). At a positive gcd \(G>X\), the error is at most \(\tau(G)\ll_\xi G^\xi\) by the prime-power bounds in line 280. Since \(G\ll_F N^2\), choosing \(\xi=\eta/4\) gives total truncation error \(O_F(N^{1-\eta/2})\). A simultaneous zero contributes at most \(X\) in absolute value to the truncated sum and zero to the coprime indicator. There are \(O_F(1)\) such indices since \(\theta_1\ne0\). Finally \(1/(500000D^2)<1/(480000D^2)=\eta/2\). These bounds give both stated estimates, with bounded \(N\) covered by adjusting constants.

**PROVED — CORRECT, lines 282–284.** Pairing the conjugates first in the \(\sqrt3\) sign gives \((m^2+2a^2-3b^2)^2-8m^2a^2\). A vanishing factor with \(ab\ne0\) would make \(2ab\sqrt6\) rational by squaring. With one coefficient zero the other radical is irrational. The other three factors are bounded by \(2(\sqrt2+\sqrt3)H+1/2<8H\), so the nearest distance is at least \((8H)^{-3}\). For the shared leading term, a combination with \(a+b\ne0\) has irrational quadratic coefficient, and when \(a+b=0\) the remaining \(b\sqrt2\) is irrational for a nonzero combination. In the identical example the gcd equals \(\lfloor\sqrt2 n^2\rfloor\), which equals one at \(n=1\) and exceeds one for \(n\ge2\).

## 7. Independent finite checks

**COMPUTED — CORRECT, lines 286–294 and `programs/check.py` lines 12–47.** I wrote `independent.py` before reading the supplied implementation. I found \(\lfloor t\sqrt a\rfloor\) by binary search for the largest integer \(k\) with \(k^2\le at^2\), used the integer gcd and divided out successive factors. For \(1\le n\le4096\), the counts of largest prime factor at most the column heading, with value one at gcd one, were as follows.

| Pair | 1 | 5 | 31 | 127 | 4096 | Maximum |
|---|---:|---:|---:|---:|---:|---:|
| \(\sqrt2 n^2,\sqrt3 n^2\) | 2500 | 3900 | 4063 | 4087 | 4096 | 631 |
| \(\sqrt2 n^2,\sqrt2(n^2+n)\) | 2501 | 3887 | 4069 | 4090 | 4096 | 509 |
| \(\sqrt2 n^2,\sqrt2 n^2\) | 1 | 5 | 54 | 192 | 1588 | 23691823 |

**COMPUTED — CORRECT, line 298 and `programs/check.py` lines 103–116.** I counted residues modulo four to obtain the real and imaginary parts of the sums and used the cosine values \(1,0,-1,0\) on all unordered index pairs for the lag calculation. All 84 lists for \(1\le d\le3,\ 0\le a_j<4,\ 1\le n\le32\) agreed. The complete coherent lists in ascending coefficient order were
\[
(0),\quad (0,0),\quad (2,2),\quad
(0,0,0),\quad(0,2,2),\quad(2,0,2),\quad(2,2,0).
\]

**COMPUTED — CORRECT, line 299 and `programs/check.py` lines 50–100, 166–177.** I evaluated determinants by signed expansion over subsets of used columns. For \(x=M+h\) I took \(Y=\lfloor(31x^2+11x)/17\rfloor\) and \(Z=\lfloor(19x^2-7x+9)/23\rfloor\). The first nine qualifying offsets in \(1\le h\le54\) gave the following unscaled determinants.

| \(M\) | Offsets \(h\) | Determinant | Product of row gcds |
|---:|---|---:|---:|
| 0 | 1, 3, 12, 13, 14, 16, 18, 19, 20 | \(-1279071129600\) | 34560 |
| 37 | 7, 9, 10, 12, 14, 15, 16, 17, 20 | \(906060428553314304\) | 82944 |
| 1200 | 2, 3, 4, 5, 7, 9, 10, 12, 15 | \(-68029353376302593444104857600\) | 188160 |

Each product divides its determinant. The changed integer determinant equals the displayed determinant times \(391^6\). The three linear columns in each variable supply three powers of its scaling factor, and the quadratic columns supply three more. All \(3\binom96\cdot9=2268\) pure-column minors vanished. Summing by the exponent of \(h\) reproduced the quadratic column count in Section 6.

**COMPUTED — CORRECT, line 300 and `programs/check.py` lines 119–147.** I enumerated primitive step vectors directly and tested membership in their modular span against the vanishing two-by-two determinant with the displacement. Rotation by a right angle permutes the primitive vectors in the square. The 80 directions, four primes \(5,7,11,13\), all residue pairs and nine shifts gave 262,080 agreements.

For each \(-17\le u,v\le17\) and each listed prime I enumerated all \(x\bmod p\) satisfying both equations. With \(z=3u-v\), substitution gives \(z=7x\) and \(z^2+14z-49u=49(x^2+2x-u)\) on using \(z=7x\). The counts distinguish existence of a root from its multiplicity in the enumeration.

| \(p\) | Pairs \((u,v)\) admitting a root | Roots counted over all pairs |
|---:|---:|---:|
| 2 | 595 | 595 |
| 3 | 397 | 397 |
| 5 | 245 | 245 |
| 7 | 100 | 175 |
| 11 | 99 | 99 |
| 13 | 105 | 105 |
| 17 | 77 | 77 |
| 19 | 67 | 67 |
| **Total** | **1685** | **1760** |

For example, at \(p=7,\ u=v=0\), both \(x=0\) and \(x=5\) work. The program counts the triple \((7,0,0)\) once. The text's total is correct. Writing “triples \((p,u,v)\) admitting a common root” would make the convention explicit.

For \(q=1,\ldots,12\), \(n=1,\ldots,200\), \(P=n^2+2n\) and \(f=\sqrt2 n^2,-\sqrt3 n^2\), I computed the two floors of \(f\) and \(qf\) separately by integer comparisons. For negative irrational input the floor is minus the positive floor minus one. All 4,800 tests gave
\[
P-q\lfloor f\rfloor
=r-q\left\lfloor\frac{r+\lfloor qf-P\rfloor}{q}\right\rfloor,\qquad r=P\bmod q.
\]

**COMPUTED — CORRECT, line 302, `programs/check.py` lines 150–175 and `run_checks.sh` lines 1–25.** I checked the manifest's five hashes and ran the positive program and each control sequentially. Standard output matched `output/check.txt` byte for byte. Each control returned status 1 with the specified assertion. The independent checks also give the following reasons.

- At \(M=0\) the shifted unscaled determinant is \(12973322443369512960\), different from the original.
- Omitting the subtraction at \(M=0\) gives the scaled determinant \(-4505873796714240\), different from \(-1279071129600\cdot391^6\).
- The step \((5,0)\) is zero modulo 5 and has orbit size one.
- The identical pair has one coprime index through 4096, below the proposed threshold of 2048.
- The consecutive integers \(n-1,n\) have even product, so the half-integral quadratic takes integral values for every \(1\le n\le32\).

## What failed

**PROVED — CORRECT.** The attempts to break the proof at the power cutoff, at equality of the two minima, with imprimitive minimizing vectors, at integer contacts of the error polynomials, and at zero gcd all resolve by the arguments above. The strict auxiliary choice in line 114 becomes equality for \(D\lambda=\epsilon/4\) in line 272. The directly evaluated determinant exponent remains strictly below \(\epsilon\), so this causes no gap. For clarity, line 192 could repeat \(p^B<T\) from line 174, and line 300 could identify the three counted variables.

**COMPUTED — CORRECT.** All five intended failures occurred for their specified reasons. The abstract page for reference [3] was inaccessible through the web tool. I checked the cited statement in its [PDF](https://arxiv.org/pdf/2611.04345).

## What I did not check

**OPEN.** I did not audit the later analytic proofs in the source papers, reconstruct the search history in line 308, verify the authorship and review-history statements, or perform a formal proof check. I checked the runner's component commands and assertions directly. I did not execute the shell wrapper in the read-only release directory because it creates temporary files there. The independent finite computations cover the ranges stated above.
