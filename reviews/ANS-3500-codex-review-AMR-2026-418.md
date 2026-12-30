# Referee report on *Perfect-power differences in blocks of consecutive primes*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-418](../papers/prime-power-differences/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the repaired sieve argument and independently verified the certificates. The 34-shift comparison requires an additional prescribed-class estimate. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `ad71aa5acb7d4af56b83b38cdd95b4f9a472619c5ef1ba9494580b9c19878c82`.

CORRECT

**PROVED — CORRECT overall.** Both main bounds in `paper.md`, lines 11–24, follow from the cited sieve and distribution results and the finite certificates. The proof gives **all pairwise differences** in each block and **consecutiveness in the full prime sequence**. The quantifier is infin­itely many starting indices for each fixed block length. I found no missing case or incorrect inequality.

**COMPUTED — CORRECT.** I independently reproduced the two exponent covers, all 84 perfect-power tests, the two diameter certificates, and the four small-block diameter conversions. The 36-shift implication and the four small-block refinements use the additional external estimates identified in the paper.

**OPEN.** The review establishes no minimum diameter among arbitrary tuples, no optimal ordering of the singleton exponents, and no square-only version of the prime-gap result.

Line references below refer to the supplied version of `paper.md` unless a program is named.

## 1. Source, statement and quantifiers — CORRECT, PROVED

**Lines 9–26, 30, 56 and 209.** Gyarmati’s Problem 2 asks for improvements to the constants in Theorems 3 and 4. Theorem 3 states the natural-exponential bound \(e^{1.834\cdot10^{76}}\). The proof specifies a base-ten target on p. 18 and ends with that base-ten bound on p. 19. The report correctly uses the stronger printed statement as its benchmark. Theorem 4 concerns every pair among the \(m\) consecutive primes and gives a triple exponential with innermost argument \(10.6m\). The report preserves both the indexing and the all-pairs requirement. [Gyarmati, pp. 3–4, 13–19 and Program 5](https://arxiv.org/pdf/2602.07558v1)

The ratio of the two stated pair exponents is
\[
\frac{1.834\cdot10^{76}}{1.05\cdot10^{73}}
=\frac{183400}{105}>1746.
\]
For \(m\ge3\), maximizing \((\log m)/m\) gives \(\log m\le m/e\), so
\[
\frac{80}{21}m+\log m-0.15<10.6m.
\]
For \(m=2\), the pair result applies after shifting the index. Its exponent \(1.05\cdot10^{73}\) is less than \(\exp(\exp(21.2))\), as follows already by taking one logarithm. For \(m=1\) the diameter is zero and there are no differences to test.

The six squares listed in Gyarmati’s proof of Lemma 6 omit \(36\). Program 5 uses the first 43 primes. The report correctly identifies the saving available by including \(36\). Its restriction to shifts also avoids any need to identify the least sieve size for general admissible linear forms in Gyarmati’s Definition 2.

## 2. Prescribed classes and consecutive primes — CORRECT, PROVED

**Lines 30–39.** The prescribed-class conclusion follows from the cited proof. Fix \(H,Q,b\) before letting the sieve scale \(X\) grow. Since \(Q\) is fixed and squarefree, it divides
\[
W=\prod_{p\le\log\log\log X}p
\]
eventually. At each prime divisor of \(W/Q\), choose a residue avoiding all \(-h\) by admissibility. The Chinese remainder theorem gives a class modulo \(W\) extending \(b\).

Polymath’s Lemma 3.4 quantifies over each allowed class. Theorems 3.5 and 3.6 take such a class as input. In the smooth-modulus argument, the class at primes dividing \(W\) is prescribed, and the other local choices are combined by the Chinese remainder theorem. Claim 2.4 allows a primitive class depending on \(X\). Thus the extension can vary with \(X\). [Polymath, Claim 2.4, Lemma 3.4, Theorems 3.5–3.6 and §§4–5](https://arxiv.org/pdf/1407.4897)

For clarity, put \(D=\varphi(W)\log X/W\). Dividing the sum of the lower bounds in (14) by the upper bound in (13) gives the weighted average lower bound
\[
\left(\frac{\sum_i\beta_i}{\alpha}-o(1)\right)
D\frac W{\varphi(W)}
=\left(\frac{\sum_i\beta_i}{\alpha}-o(1)\right)\log X.
\]
The numerator is eventually positive, so the nonnegative weights have positive total mass. If every translate contained at most \(m-1\) primes, its prime-weight sum would be at most \((m-1)\log(3X)\) for large \(X\), contradicting the fixed strict margin in (15).

For \(k=50\), Theorem 3.13(i) gives \(M_{50,1/25}>4.0043\). For example, take \(\theta=0.4999\). Then \(2/\theta<4.0043\) and \(1+1/25<1/\theta\). Bombieri–Vinogradov and Theorem 3.12(i) give the required two primes in the specified class. [Polymath, Theorems 2.3, 3.12 and 3.13](https://arxiv.org/pdf/1407.4897)

**Line 41.** For \(p\le k\), every shift is zero modulo \(p\). For \(p>k\), at most \(k<p\) classes occur. For each off-tuple \(u\), the condition \(\ell_u>B\) gives \(0<|h-u|<\ell_u\) for every \(h\in H\). Hence the prescribed class avoids every root, including at the endpoints of the progression. There are finitely many excluded integers and infinitely many available primes, so the product \(Q\) is fixed and squarefree. Once \(n>\max_u\ell_u\), each \(n+u\) is a proper multiple of its assigned prime. All primes in the interval therefore occur on the tuple. Taking the first \(m\) of them handles the possibility of more than \(m\) successes. Their differences are \(dA\) with \(1\le d<k\), and their first members tend to infinity along an unbounded sequence of translates. This agrees with the exclusion argument in [Banks, Freiberg and Turnage-Butterbaugh, §2](https://arxiv.org/pdf/1311.7003).

## 3. Exponent covers and minimum progression diameter — CORRECT, PROVED

**Lines 45–54.** If \(Ad\) is a perfect power, a prime divisor \(q\) of a witnessing exponent divides every valuation of \(Ad\). For fixed \(q\), all assigned \(d\) consequently have the same vector of valuations modulo \(q\). Reducing the valuations to \(0,\ldots,q-1\) gives a unique \(q\)-power-free kernel \(a\), and the class consists of the integers \(at^q\) in the range.

Conversely, select a representative \(d_q\) of each chosen class. With \(P=\prod q\), the simultaneous congruences
\[
e_p\equiv-v_p(d_q)\pmod q,\qquad 1\le e_p\le P
\]
have a unique solution for each \(p\le N+1\). A zero residue modulo \(P\) is represented by \(P\). All prime factors of \(d\le N\) occur among these base primes. Thus every valuation of \(Ad\) is divisible by the assigned \(q\), and \(A>1\) ensures a base of at least two. The same construction supplies every prime factor needed for admissibility.

For example, with \(N=3\), assign \(1,2,3\) the exponents \(2,3,5\), respectively. The least positive solutions give \(A=2^{20}3^{24}\). Then
\[
A=(2^{10}3^{12})^2,\qquad
2A=(2^7 3^8)^3,\qquad
3A=(2^4 3^5)^5.
\]
The four shifts \(0,A,2A,3A\) are admissible.

**Line 56.** For \(N\le49\), a class with two members requires \(a2^q\le N\). This eliminates \(q\ge7\) and forces \(a=1\) for a nonsingleton fifth-power class. A cube class with three members requires \(27a\le49\), hence \(a=1\). Its intersection with the ordinary squares contains \(1\), as does the fifth-power class. Thus with ordinary squares the additional saving is at most one from cubes and zero from fifth powers. The total saving is at most \(7\) for \(49\) and \(5\) for \(35\).

For any other square class, \(a\ge2\), so there are at most \(\lfloor\sqrt{49/2}\rfloor=4\) members. The only way to reach the nominal saving \(3+2+1=6\) requires both ordinary cubes and fifth powers, which share \(1\). Thus the saving is at most five. Omitting squares saves at most three. Ordinary squares together with \(\{3,24\}\) give disjoint classes of sizes \(7,2\) or \(5,2\), attaining the stated savings. This proves \(r(49)=42\) and \(r(35)=30\).

**Lines 58–64.** Let \(S=N-r(N)\) be the maximum saving. The union of squares, cubes and fifth powers has size
\[
\lfloor N^{1/2}\rfloor+\lfloor N^{1/3}\rfloor+\lfloor N^{1/5}\rfloor
-\lfloor N^{1/6}\rfloor-\lfloor N^{1/10}\rfloor
-\lfloor N^{1/15}\rfloor+\lfloor N^{1/30}\rfloor.
\]
Subtracting three gives an attainable saving for sufficiently large \(N\). Conversely, classes with prime exponents at least seven save at most
\[
N^{1/7}+O(N^{1/11}\log N)=O(N^{1/7}),
\]
since \(q>\log_2N\) permits only singletons. A missing or nonordinary square or cube class loses at least \((1-2^{-1/q})N^{1/q}\) against its root bound, eventually exceeding \(N^{1/6}\). If both are ordinary, their union loses \(\lfloor N^{1/6}\rfloor\) to overlap. The fifth-power class contributes at most \(N^{1/5}\). These two bounds give exactly the expansion in line 61.

**Lines 66–74.** Use Bertrand’s postulate with \(\lfloor N/2\rfloor\) for \(N\ge4\), and take \(p=2,3\) for \(N=2,3\), respectively. A step coprime to \(p\) would make the first \(p\) terms cover all residues. Hence \(v_p(A)>0\). Among the multipliers \(1,\ldots,N\), only \(d=p\) changes that valuation. After choosing one prime exponent for each multiplier, at most one distinct exponent can occur exclusively at \(p\). Consequently
\[
v_p(A)\ge\prod_{j=1}^{r(N)-1}p_j,\qquad
\log B_N\ge v_p(A)\log p.
\]
This gives the stated lower bound, including the empty product.

For the upper bound, a repeated exponent \(q\) requires \(2^q\le N\). Since \(r(N)\sim N\), every repeated exponent belongs to the first \(r(N)\) primes eventually. Relabel the singleton assignments with the remaining primes in that initial segment. The CRT construction gives
\[
\log B_N\le \log N+\exp(\vartheta(p_{r(N)}))\vartheta(N+1).
\]
Taking a further logarithm proves the displayed upper bound. The prime number theorem gives \(\vartheta(p_{r(N)-1})\sim\vartheta(p_{r(N)})\sim N\log N\), and the other terms are lower order. The restriction to admissible arithmetic progressions is essential and correctly stated.

## 4. Pair certificates — CORRECT, COMPUTED

**Lines 78–103 and `programs/check.py`, lines 22–112.** I used the lists embedded in the paper. I independently computed the CRT solution by summing the orthogonal idempotents, then checked both the assigned divisibilities and the valuation gcd for every multiplier. The following are strict rational enclosures, with \(B=(k-1)A\).

| \(k\) | Multipliers checked | Largest modulus | \(u\) | Enclosure for \(\log B/u\) | Floor from \(U\) |
|---:|---:|---:|---:|---:|---:|
| 50 | 1–49 | 181 | \(10^{69}\) | \((10491.46141449,\ 10491.46141450)\) | 10491 |
| 36 | 1–35 | 113 | \(10^{42}\) | \((47652.43439804,\ 47652.43439805)\) | 47653 |

For reproducibility, the complete singleton assignments in increasing order of the remaining multipliers are as follows.

```text
k = 50
37 139 97 31 151 113 83 181 5 109
137 101 23 53 89 43 179 7 59 61
131 167 19 157 163 29 11 67 71 173
127 17 13 73 149 107 47 41 103 79

k = 36
29 61 107 79 103 67 43 7 5 23
41 89 19 59 31 71 47 13 17 53
109 97 113 83 73 37 101 11
```

In both cases give the squares exponent \(2\) and \(3,24\) exponent \(3\). For each distinct \(q\) take the first assigned \(d_q\), put \(P=\prod q\), and compute
\[
z_p=-\sum_q v_p(d_q)\frac Pq
       \left((P/q)^{-1}\bmod q\right),\qquad
e_p=1+((z_p-1)\bmod P).
\]
Each summand vanishes modulo all other moduli. Testing every \(e_p+v_p(d)\) modulo its assigned exponent also checks the repeated assignments. In particular \(24/3=2^3\) and \(36=6^2\).

For my independent logarithm bounds I divided the argument by \(2^j\) to get \(1/2\le y\le1\), then used \(h=1-y\) and
\[
0\le-\log(1-h)-\sum_{i=1}^{80}\frac{h^i}{i}
\le \frac{h^{81}}{81(1-h)}\le 2^{-79}.
\]
The same formula at \(h=1/2\) encloses \(\log2\). I rounded the resulting rational endpoints outwards to multiples of \(10^{-20}\) and used \(\log B=\log(k-1)+\sum e_p\log p\).

The paper’s incremental CRT is equivalent because its update preserves the old residues and fixes the next one, always keeping the result in \([0,Mq)\) before changing the modulus. Its digit-count estimate follows from
\[
1+\lfloor\log_2 z^{10000}\rfloor>10000\log z/\log2,\qquad
69315\cdot10000>10^9\log2.
\]
The separate series enclosure in the checker uses \(0\le z\le1/3\) and bounds the omitted terms by a geometric series beginning at degree 41. The two methods give compatible bounds. In particular \(10492\cdot10^{69}<1.05\cdot10^{73}\) and \(47654\cdot10^{42}<4.766\cdot10^{46}\).

**Line 105 — CORRECT, PROVED as an implication.** Definitions 3.1191 and 3.1198 put the average in a selected root-avoiding class modulo the product of the primes up to \(\log\log\log X\). The proof of Theorem 5.376 gives eventually positive total weight and a limiting lower bound strictly greater than one for the weighted number of prime shifts. If its estimates hold in the chosen class, extending the fixed exclusion congruences gives two primes there. Section 2 then makes the pair consecutive. This verifies the dependency stated by the report. [Song and Yue, pp. 246–247 and 369–370](https://hexagonmath.org/pdf/2612.02215v1)

## 5. Truncated-simplex estimate and distribution range — CORRECT, PROVED

**Lines 109–125.** Write \(x=\log k\), \(T=k/4\), \(a=x-2.35\) and \(C=T/(1+T)\). Integrating \(y/(1+y)^2\) gives
\[
\mathbb EX=(1+1/T)\log(1+T)-1.
\]
Since \(\log(1+T)\le x\) and \(\log(1+1/T)\le1/T\), this is at most \(x-\log4-1+4(1+x)e^{-x}\). The error decreases for \(x>0\), and at \(9.8\) it is below \(43.2/18000<0.03\). Thus the mean is strictly below \(a\). Also \(y/(1+y)\le C\) on the support, so \(\mathbb EX^2\le TC\le T\). Independence gives \(\mathop{\mathrm{Var}}\nolimits(S_j)\le jT/k^2\le1/4\).

**Lines 127–154.** The support condition follows from \(T/(kL)=1/(4L)\le1/(4a)\). For each \(L\) the function is bounded, square-integrable and nonzero on a neighborhood of the origin in the orthant. Changing variables gives
\[
I=\left(\frac C{kL}\right)^k\Pr(S_k\le L),\qquad
J_i=\left(\frac C{kL}\right)^{k-1}
\frac{\mathbb E[\ell(L-S_{k-1})^2]}{(kL)^2}.
\]
The sum over \(k\) coordinates therefore gives the ratio printed in the paper.

For \(S=S_{k-1}\) and \(L\) independent and uniform on \([a,a+1]\), put \(R=\Pr(S\le L)\). Then
\[
1-R=\mathbb E\min(1,(S-a)_+)
\le\mathbb E(S-\mathbb ES)_+
=\tfrac12\mathbb E|S-\mathbb ES|\le\tfrac14.
\]
For any fixed \(S\), the positive shortfall on \(L\ge S\) is supported within \(S\le L\le S+T/k\). Integrating over this whole range gives
\[
\frac1k\int_0^T\log\frac{1+T}{1+y}\,dy
=\frac{T-\log(1+T)}k<\frac14.
\]
Thus \(\mathbb E\ell>R\log(1+T)-1/4>0\) under the joint law. Since \(\ell=0\) outside the event of mass \(R\), Cauchy–Schwarz gives
\[
\mathbb E\ell^2>R\left(\log(1+T)-\frac1{4R}\right)^2.
\]
The integrated denominator is at most \((a+1)R\) by \(C\le1\) and \(S_k\ge S\). Each denominator is positive, so integrating the pointwise inequality between numerator and supremum times denominator justifies the ratio-of-integrals step. Hence
\[
M_k^{[1/(4a)]}>
\frac{(x-517/300)^2}{x-1.35}>x-2.1.
\]
The final difference after clearing the positive denominator is \(x/300+(517/300)^2-1.35(2.1)>0\). The argument includes \(x=9.8\).

**Lines 156–170.** For each fixed \(t=m-1\ge2\), both distribution parameters are positive and within the ranges of Polymath’s Theorem 3.10. Substitution gives
\[
80\omega+\frac{80}{3}\delta
=1-\frac{1}{2t}+\frac{0.48}{t}
=1-\frac{0.02}{t}<1.
\]
Stadlmann’s Corollary 2 supplies the required MPZ estimate. The compatible primitive class in the sieve can depend on the scale. Restricting to a subset of the smooth primes only decreases the sum of absolute discrepancies after extending the primitive class. [Stadlmann, Corollary 2 and §2.1.3](https://arxiv.org/pdf/2309.00425) · [Polymath, Claim 2.4 and Theorem 3.10](https://arxiv.org/pdf/1407.4897)

With \(c=80/21\) and \(s=21/80-1/(160t)\), the worst endpoints satisfy
\[
2c+2.2=9.8190476\ldots>9.8,\qquad
0.072(c-0.075)=0.2688857\ldots>21/80,
\]
\[
\frac ts-ct=\frac{c}{42-1/t}\le\frac{c}{41.5}<0.1.
\]
It follows that \(1/[4(x-2.35)]<\delta/s\) and \(x-2.1>t/s\). The support inclusion goes in the required direction. The sieve gives \(t+1=m\) primes. Each \(m\) is fixed before the sieve limit, so the shrinking margin as \(m\) increases is permissible.

## 6. Diameter and small blocks — CORRECT, PROVED and COMPUTED

**Lines 174–190 — PROVED.** For the assignment \(q_d=p_d\), the period is \(P=\exp(\vartheta(p_{k-1}))\). Thus
\[
\log B\le\log(k-1)+P\vartheta(k),\qquad
\log\log B\le\vartheta(p_{k-1})+\log(\vartheta(k)+x).
\]
The cited prime and Chebyshev bounds have the required domains. For \(x\ge8\), \(\vartheta(k)+x<1.01624k+x<ek\), and
\[
\frac{x+1}{kx}\le\frac{9}{8e^8}<0.00376.
\]
Consequently \(\log\log B<1.02k(x+\log x)\). [Rosser and Schoenfeld, Theorem 3 and its corollary, Theorem 9](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf)

The ceiling changes the logarithm by less than \(e^{-(ct+2.2)}<1/18000\). The narrow rounding margin is valid because
\[
c-2.2-\frac1{18000}=1.60946825\ldots>1.609.
\]
Also \(\log(c/0.3)-1<1.542\) and \(\log(1.02(c+0.3))<1.434\). Maximizing \(\log(cm)-0.3m\) gives \(\log x<0.3m+1.6\), whence \(x+\log x<(c+0.3)m\). It follows that
\[
\log\log\log B
<cm-1.609+\log m+1.434
<cm+\log m-0.15.
\]
Since the prime block has diameter at most \(B\), the desired strict bound follows.

**Lines 192–199 — COMPUTED, with the cited variational inputs.** Lewulis uses symmetric functions. Restriction to the enlarged simplex gives an allowed Polymath function, and symmetry makes the sum of its marginal integrals equal to \(k\) times one marginal. Thus the cited lower bounds apply to the needed supremum. For each quoted lower bound \(V>4(m-1)\), choose \(2(m-1)/V<\theta<1/2\). Then \(1+\epsilon<1/\theta\) for all four listed \(\epsilon\), and Bombieri–Vinogradov applies. [Lewulis, Definitions 2–3, Theorem 2 and Table 2](https://arxiv.org/pdf/2610.41113) · [Polymath, Theorem 3.12(i)](https://arxiv.org/pdf/1407.4897)

I independently enclosed \(f(k)=\log k+\log(1.02(\log k+\log\log k))\) using the rational logarithm bounds above and monotonicity at each nested logarithm.

| \(m\) | \(k\) | Cited lower bound \(V\) | Independent strict enclosure for \(f(k)\) |
|---:|---:|---:|---:|
| 3 | 3,438 | 8.00017902 | \((10.4887260,10.4887261)\) |
| 4 | 197,454 | 12.00000472 | \((14.9005126,14.9005127)\) |
| 5 | 10,995,550 | 16.00000823 | \((19.1771804,19.1771805)\) |
| 6 | 607,150,000 | 20.00002452 | \((23.3895840,23.3895841)\) |

All four strict upper bounds survive rounding, including the last one.

## 7. Code, controls and output — CORRECT, COMPUTED

**Lines 203–205 and `programs/check.py`, lines 34–167.** My independent program formed the classes by dividing out maximal perfect \(q\)th-power factors for \(q=2,3,5\). It tried every triple of classes including omission, using one fresh exponent per uncovered integer. For \(N=49\) this gave \(32\cdot43\cdot49=67{,}424\) choices with minimum 42. For \(N=35\) it gave \(24\cdot31\cdot35=26{,}040\) choices with minimum 30. The singleton argument in §3 proves this search covers all larger prime exponents.

I checked the release data against the paper’s seven rows, verified all five hashes in `SHA256SUMS`, and executed `programs/check.py` with bytecode generation disabled. Its captured output matched `output/check.txt` byte for byte. The checker’s valuation loops cover every multiplier and all possible base primes. The logarithm intervals are outward-rounded, and the nested comparisons use monotonicity on positive arguments. The endpoint tests at lines 145–158 combine with the monotonicity arguments in the paper to cover the infinite ranges.

## What failed

**COMPUTED — CORRECT negative controls.** The following failures were intentional and reproduced.

| Change | \(k=50\) | \(k=36\) |
|---|---:|---:|
| Add one to \(v_2(A)\) | First failure \(d=25\), 24 failures | First failure \(d=19\), 16 failures |
| Set all step valuations to one | 49 failures | 35 failures |
| Sort the singleton list, scaled \(\log B/u\) | \((111127.17,111127.18)\) | \((412187.93,412187.94)\) |

Sorting preserves every assigned power and exceeds the respective size limits. Deleting the last entry leaves 39 assignments for 40 singletons or 27 for 28. Omitting 3 makes the step a unit modulo 3, so \(0,A,2A\) cover all residues modulo 3. The lower endpoints in the small-block table exceed \(10.48,14.90,19.17,23.38\), respectively. This checks the failure of the reduced bounds for the evaluated expression alone.

**PROVED — CORRECT distinction in the source.** The base-ten estimate in Gyarmati’s proof does not by itself imply the natural-exponential bound printed in Theorem 3, since \(10^z=e^{z\log10}>e^z\) for \(z>0\). The reviewed certificate meets the stronger target directly. I found no GAP or WRONG claim in the reviewed mathematical argument.

## What I did not check

**OPEN — review limits.** I used the cited analytic and explicit-prime estimates as external results. I checked their relevant statements, parameter ranges and the prescribed-class passages. I did not independently prove the distribution estimates, reproduce the Polymath or Lewulis numerical optimizations, or audit the full Song–Yue preprint. The 36-shift improvement retains the dependence stated on line 105.

I verified the hashes and checker output directly. I did not run the shell wrapper in the read-only release directory because it creates a temporary directory there. I did not expand the enormous integer steps, enumerate prime blocks at that scale, optimize the singleton permutations, or settle the open questions listed on line 205.
