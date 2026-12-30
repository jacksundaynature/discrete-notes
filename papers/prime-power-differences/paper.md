# Perfect-power differences in blocks of consecutive primes

2026-12-27 (version 1)

> **Status.** AMR-2026-418, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The pair bound uses exact finite certificates. The uniform block bound follows from written estimates and cited sieve results. Nothing in Lean. A separate OpenAI Codex session ([ANS-3500](../../reviews/ANS-3500-codex-review-AMR-2026-418.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the repaired sieve argument and independently verified the certificates. The 34-shift comparison requires an additional prescribed-class estimate. The publication edits received no further referee review. Gyarmati supplies the progression strategy. The report uses the Polymath sieve and Stadlmann’s distribution range. The overlap reviewer derived a conditional pair bound of exp(7 × 10⁴³) from the prescribed-class estimate in [Song and Yue’s later 34-shift preprint](https://hexagonmath.org/pdf/2612.03065v1#page=248). **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## 1. Bounds

Write $`p_j`$ for the $`j`$th prime. A perfect power here is $`b^a`$ with integers $`a,b\ge2`$. Logs are natural unless a base is indicated. Gyarmati [1, pp. 3–4, Problem 2] asks for significant improvements to the constants in Theorems 3 and 4. We use the bound $`\exp(1.834\cdot10^{76})`$ in the **statement** of Theorem 3, which is stronger than the base-ten target in its proof on pp. 17–18. We compare directly with the printed statement since $`10^z=\exp(z\log 10)>\exp(z)`$ for $`z>0`$. Theorem 4 uses $`\exp(\exp(\exp(10.6m)))`$.

**Theorem (proved, with a finite calculation for pairs).** Infinitely many $`n`$ have $`p_{n+1}-p_n`$ a perfect power with

```math
p_{n+1}-p_n < \exp(1.05\cdot10^{73}).
```

For each integer $`m\ge3`$ there are infinitely many $`n`$ such that all $`p_{n+j}-p_{n+i}`$ with $`1\le i<j\le m`$ are perfect powers and

```math
p_{n+m}-p_{n+1} <
\exp\!\left(\exp\!\left(\exp\!\left(\frac{80}{21}m+\log m-0.15\right)\right)\right).
```

The pair bound applies to a two-prime block by shifting the index and also beats the triple exponential in [1] at $`m=2`$ since $`\log(1.05\cdot10^{73})<\exp(21.2)`$. A single prime has diameter zero. The reduction in the pair exponent exceeds a factor of 1,746 with the same 50 shifts. For blocks, $`\log m\le m/e`$ already shows the improvement throughout the stated range.

Gyarmati's §4 supplies the progression and Chinese remainder strategy. We optimize the number of different prime exponents and use the actual simultaneous residues for each base prime. For longer blocks we give a uniform finite estimate on a truncated simplex. The asymptotic coefficient $`80/21`$ comes from Stadlmann's distribution range [3, §2.1.3] and the Polymath sieve [2]. The explicit support, loss and rounding estimates below give a bound starting at three primes.

The main theorem uses the sieve inputs in §§2 and 5. The separate refinements in §§4 and 6 depend on [6] and [7], respectively.

## 2. From shifts to consecutive primes

Call a set $`H`$ of $`k`$ distinct integer shifts admissible if it misses a residue modulo every prime. Equivalently the forms $`x+h`$ have no fixed prime divisor of their product, as in [1, Definition 1]. We need the following form of the sieve conclusion for each fixed tuple. For any fixed squarefree $`Q`$ and class $`b`$ modulo $`Q`$ with $`\gcd(b+h,Q)=1`$ for every shift, arbitrarily large $`n\equiv b\bmod Q`$ give at least $`m`$ primes in $`n+H`$. Quantifying over all admissible tuples of this size, denote this by $`D(k,m)`$. We use explicit sufficient sizes, without identifying the least size for general linear forms in [1, Definition 2].

**Prescribed class.** Fix the tuple and $`Q,b`$ before taking the sieve scale $`X`$ to infinity. For the product $`W`$ of primes up to $`\log\log\log X`$ in [2, (11)], eventually $`Q\mid W`$. At each prime dividing $`W/Q`$ choose a residue avoiding all $`-h`$ by admissibility. Combine these choices with $`b`$ by the Chinese remainder theorem. Lemma 3.4 of [2] takes each such allowed class as input. The estimates in Theorems 3.5–3.6 and the weight constructions in §§5.1–5.3 there work in that class. In the smooth-modulus argument the residues at primes dividing $`W`$ are already fixed. The other local residues can be combined with them since Claim 2.4 allows a primitive class depending on $`X`$. This use of the proof supplies the class restriction missing from the unrestricted translate conclusion.

For clarity, set $`Z=\varphi(W)\log X/W`$. In [2, (13)–(15)] the nonnegative weights have total mass at most $`(\alpha+o(1))Z^{-k}X/W`$. Their sum weighted also by the log of each prime shift, summed over shifts, is at least $`(\sum_i\beta_i-o(1))Z^{1-k}X/\varphi(W)`$, where $`\alpha>0`$ and $`\sum_i\beta_i/\alpha>m-1`$. Thus the mass is positive eventually and the mean sum of prime logarithms is at least

```math
\left(\frac{\sum_i\beta_i}{\alpha}-o(1)\right)\log X.
```

With at most $`m-1`$ prime shifts per translate this mean is at most $`(m-1)\log(3X)`$ for large $`X`$, a contradiction. In particular [2, Theorems 3.12(i) and 3.13(i)] gives $`D(50,2)`$. The enlarged-simplex quotient for $`\epsilon=1/25`$ exceeds $`4.0043`$. At distribution level $`\theta=0.4999`$, Bombieri–Vinogradov applies, $`2/\theta<4.0043`$ and $`1+\epsilon<1/\theta`$.

Let $`A>1`$ be a multiple of every prime up to $`k`$ with $`dA`$ a perfect power for $`1\le d<k`$. The shifts $`H=\{0,A,\ldots,(k-1)A\}`$ occupy one class modulo primes up to $`k`$ and fewer than $`p`$ classes for primes $`p>k`$. For each integer $`u`$ in $`[0,B]\setminus H`$, where $`B=(k-1)A`$, take a distinct prime $`\ell_u>B`$. Prescribe $`n\equiv-u\bmod\ell_u`$ for all these primes. The classes combine modulo their product and are allowed since $`0<|h-u|<\ell_u`$. For $`n`$ larger than every chosen prime all intervening off-tuple values are composite. Thus $`D(k,m)`$ gives blocks of the first $`m`$ primes in the interval, consecutive in the full prime sequence, of diameter at most $`B`$. Each pair of these primes differs by $`dA`$ for some $`1\le d<k`$, hence by a perfect power. The starting primes are unbounded. This is the gap-exclusion step of the type used in [4, §2].

## 3. Exponents for a progression

For $`N=k-1`$, let $`r(N)`$ be the smallest number of distinct prime exponents needed to cover $`Ad`$ for $`1\le d\le N`$ with some common positive integer $`A>1`$. If $`a`$ is a perfect-power exponent then every prime divisor of $`a`$ is also an exponent, by raising the base to the complementary factor. For each such prime exponent $`q`$, numbers assigned to it have $`v_p(d)\equiv-v_p(A)\pmod q`$ at every prime $`p`$, where $`v_p`$ denotes multiplicity. Hence they lie in one class $`a t^q`$ with $`a`$ free of nontrivial $`q`$th power factors, by reducing each valuation to its least nonnegative residue.

Conversely choose one such class for each of several different prime exponents $`q`$, covering the interval. Choose a representative $`d_q`$ from each nonempty class and discard empty classes. Put $`P=\prod_q q`$. Independently for every prime $`p\le k`$ choose

```math
1\le e_p\le P,\qquad e_p\equiv-v_p(d_q)\pmod q\quad\text{for every }q,
\qquad A=\prod_{p\le k}p^{e_p}.
```

The Chinese remainder theorem gives exactly one such choice. All valuations of $`Ad`$ are multiples of its assigned $`q`$, including zero valuations outside the product. The divisibility of the step gives admissibility by §2. In particular this additional divisibility requirement costs no extra exponents.

**Proved.** $`r(49)=42`$ and $`r(35)=30`$. For both ranges a prime $`q\ge7`$ covers at most one number. The only nonsingleton fifth-power class is $`\{1,32\}`$, and the only three-element cube class is $`\{1,8,27\}`$. This follows from $`a t^q\le49`$. For a fixed selection of classes the saving over singletons is the union size minus the number of selected classes. With the ordinary squares chosen, the fifth powers save nothing further and cubes save at most one further assignment. This saves at most seven for 49 and five for 35. Every other square class contains at most four elements. Then one saves at most $`3+2+1`$, with equality impossible since the largest cube and fifth-power classes intersect. Omitting squares saves at most three. Ordinary squares and $`\{3,24\}`$ as cubes, with fresh prime exponents for the rest, attain both bounds. In particular the square 36 can join the six squares in [1, Lemma 6], reducing the 43 moduli of its Program 5 to 42.

**Proved.** As $`N\to\infty`$,

```math
r(N)=N-N^{1/2}-N^{1/3}-N^{1/5}+N^{1/6}+O(N^{1/7}).
```

For an upper bound take the ordinary squares, cubes and fifth powers, assigning each overlap once, and give each remaining integer a fresh prime. Inclusion-exclusion counts the union as the sum of the three leading root terms minus $`N^{1/6}+O(N^{1/10})`$ since the intersections have exponents 6, 10, 15 and 30. Conversely, a class has at most $`(N/a)^{1/q}`$ members. Exponents from 7 onwards save at most $`N^{1/7}+O(N^{1/11}\log N)`$ since only $`q\le\log_2 N`$ can save anything. If the square or cube class is missing or has $`a\ge2`$, its loss against $`N^{1/q}`$ exceeds $`N^{1/6}`$ eventually. Otherwise the two classes share $`\lfloor N^{1/6}\rfloor`$ members. Bounding the union in either case proves the reverse estimate.

For the **minimum** admissible progression diameter $`B_N=NA`$ with the power property, this yields $`\log\log B_N\sim N\log N`$. Indeed, for $`N\ge2`$ choose a prime $`N/2<p\le N`$ by Bertrand's postulate. Admissibility forces $`p\mid A`$ since a unit step would cover all residues. Only $`d=p`$ changes its valuation, so at least $`r(N)-1`$ distinct primes divide $`v_p(A)`$ after choosing one exponent for each difference. Writing $`\vartheta(y)=\sum_{p\le y}\log p`$ and $`p_0=1`$, we obtain

```math
\vartheta(p_{r(N)-1})+\log\log p
\le\log\log B_N
\le\vartheta(p_{r(N)})+\log(\vartheta(N+1)+\log N).
```

For the lower inequality, discarding the assignment at $`d=p`$ loses at most one exponent. Every remaining exponent divides the positive integer $`v_p(A)`$, so the product of these distinct exponents is at least the product of the first $`r(N)-1`$ primes and divides $`v_p(A)`$. Use $`\log B_N\ge v_p(A)\log p`$.

For the upper inequality fix an optimal assignment for sufficiently large $`N`$. Keep each exponent used at least twice and assign the unused smallest primes to singletons. Every retained prime $`q`$ satisfies $`2^q\le N`$. For all sufficiently large $`N`$, $`r(N)>\log_2 N`$, so these primes are among the first $`r(N)`$. Thus the construction gives $`\log B_N\le\log N+\exp(\vartheta(p_{r(N)}))\vartheta(N+1)`$, proving the upper inequality. Since $`r(N)\sim N`$, the prime number theorem gives $`\vartheta(p_{r(N)})\sim\vartheta(p_{r(N)-1})\sim N\log N`$. The other terms are of lower order. This limitation concerns arithmetic progressions alone.

## 4. Pair certificates

**Computed.** Give the squares exponent 2 and $`3,24`$ exponent 3. Read each list in order against the remaining integers from 1 through $`k-1`$ in increasing order. The first four lines are for $`k=50`$, the last three for $`k=36`$.

```text
37 139  97  31 151 113  83 181   5 109
137 101  23  53  89  43 179   7  59  61
131 167  19 157 163  29  11  67  71 173
127  17  13  73 149 107  47  41 103  79
29  61 107  79 103  67  43   7   5  23
41  89  19  59  31  71  47  13  17  53
109  97 113  83  73  37 101  11
```

For each list the moduli, including 2 and 3, are the first $`r(k-1)`$ primes. Compute the least positive residues of §3. For $`k=50,36`$ respectively the exact enclosures are

```math
10491 < \frac{\log(49A)}{10^{69}} <10492,\qquad
47652 < \frac{\log(35A)}{10^{42}} <47653 .
```

Here is a short integer-only recipe to reproduce the strict bounds needed for the theorem. Start all $`e_p`$ at zero and $`M=1`$. In increasing order of $`q`$, add $`M((-v_p(d_q)-e_p)M^{-1}\bmod q)`$ to each $`e_p`$ using the least nonnegative residue, then multiply $`M`$ by $`q`$. Finally replace any zero by $`M`$. At each step the old congruences persist and the new one holds. For an integer $`z\ge1`$ put $`U(z)=69315(1+\lfloor\log_2(z^{10000})\rfloor)`$, using the binary digit count. Since $`\log 2<0.69315`$, this exceeds $`10^9\log z`$. The floors of

```math
\frac{U(k-1)+\sum_{p\le k}e_p U(p)}{10^9\,u}
```

are 10491 and 47653 for $`u=10^{69},10^{42}`$ respectively. The first gives the theorem since 10492 is below 10500. The second gives a strict upper bound of 47654 in the corresponding units. For the tighter two-sided enclosures, remove powers of two and for $`1\le y\le2`$ put $`z=(y-1)/(y+1)`$. Sum $`2\sum_{j=0}^{19}z^{2j+1}/(2j+1)`$ for $`\log y`$ with remainder between zero and $`2z^{41}/(41(1-z^2))`$ by geometric comparison. The program rounds outwards to multiples of $`10^{-14}`$ after each logarithm.

**Conditional refinement.** With the 36-shift sieve estimates of Song and Yue [6] the pair bound becomes $`\exp(4.766\cdot10^{46})`$. Specifically, use Definitions 3.1191 and 3.1198 and the positive weighted average in the proof of Theorem 5.376. Their $`W_0`$ contains every fixed prime eventually, and the average is in a chosen class avoiding all roots. Assume these estimates hold for the extensions of the exclusion class in §2. The weights are nonnegative with eventually positive mass. The lower limit of the weighted mean number of prime shifts exceeds one. Thus some translate in each sufficiently large range has two or more prime shifts. Section 2 makes the first two consecutive, and $`47653\cdot10^{42}<4.766\cdot10^{46}`$ gives the bound.

## 5. An explicit sieve size for blocks

Let $`M_k^{[\alpha]}`$ be the supremum of $`\sum_i J_i(F)/I(F)`$ for nonzero square-integrable functions on the nonnegative orthant supported on $`\sum u_i\le1`$ with every $`u_i\le\alpha`$. Here $`I=\int F^2\,du`$ and $`J_i=\int(\int F\,du_i)^2\,du_{\ne i}`$ with all coordinates integrated from zero to infinity.

**Lemma (proved).** If $`x=\log k\ge9.8`$ then

```math
M_k^{[1/(4(x-2.35))]}>x-2.1.
```

Set $`T=k/4`$, $`a=x-2.35`$, $`g(y)={\bf1}_{[0,T]}(y)/(1+y)`$ and $`C=\int g^2=T/(1+T)`$. Take independent $`X_i`$ with density $`g^2/C`$ and put $`S_j=(X_1+\cdots+X_j)/k`$. Then

```math
{\mathbb E}X_i=(1+1/T)\log(1+T)-1
\le x-\log4-1+4(1+x)/k<a,\qquad
{\mathbb E}X_i^2\le T.
```

Indeed $`\log(1+T)\le x`$ and $`\log(1+1/T)\le1/T`$. Use $`\log4>1.38`$ and $`4(1+x)e^{-x}<0.03`$ by monotonicity. Also $`y^2/(1+y)^2\le C^2`$ on the support. Thus the variance of $`S_j`$ is at most $`1/4`$ for $`j\le k`$.

Average over $`a\le L\le a+1`$ using

```math
F_L(u)={\bf1}_{\sum u_i\le1}\prod_i g(kLu_i),\qquad
\ell(z)=\log(1+\min(T,k\max(0,z))).
```

Each coordinate is bounded on the support by $`1/(4a)`$. Changing variables $`y_i=kLu_i`$ gives $`I=(C/(kL))^k\Pr(S_k\le L)`$. The inner integral for $`J_i`$ contributes $`\ell(L-S_{k-1})/(kL)`$ times the remaining factors after relabeling. Hence

```math
\frac{\sum_i J_i}{I}=
\frac{{\mathbb E}\ell(L-S_{k-1})^2}{LC\Pr(S_k\le L)}.
```

Write $`S=S_{k-1}`$ and $`R=\int_a^{a+1}\Pr(S\le L)\,dL`$. Then $`1-R\le{\mathbb E}(S-a)_+\le{\mathbb E}|S-{\mathbb E}S|/2\le1/4`$ by centering and Cauchy–Schwarz. For fixed $`S`$, integrating the shortfall of $`\ell(L-S)`$ from $`\log(1+T)`$ on $`L\ge S`$ costs at most

```math
\frac1k\int_0^T \log\frac{1+T}{1+y}\,dy
=\frac{T-\log(1+T)}k<\frac14.
```

Thus on the joint event $`S\le L`$ of mass $`R`$ under uniform independent $`L`$, the integral of $`\ell`$ exceeds $`R\log(1+T)-1/4>0`$. Cauchy–Schwarz bounds the integrated numerator below by $`R(\log(1+T)-1/(4R))^2`$. The integrated denominator is at most $`(a+1)R`$ since $`S_k\ge S`$. Each denominator is positive since all coordinates can be sufficiently small. Multiplying each quotient bound by its denominator before integrating shows that the supremum dominates the ratio of integrals. As $`\log4<1.39`$ and $`R\ge3/4`$, we obtain

```math
M_k^{[1/(4a)]}>\frac{(x-1.39-1/3)^2}{x-1.35}>x-2.1.
```

Subtracting $`(x-1.35)(x-2.1)`$ from the numerator leaves $`x/300+(517/300)^2-1.35\cdot2.1>0`$. This proves the lemma.

**Proved using the cited distribution and sieve theorems.** Put $`t=m-1\ge2`$, $`c=80/21`$ and

```math
k=\lceil\exp(ct+2.2)\rceil,\qquad
\omega=1/80-1/(160t),\quad \delta=0.018/t,\quad s=1/4+\omega.
```

Stadlmann [3, Corollary 2] gives the Motohashi–Pintz–Zhang estimate of [2, Claim 2.4] since $`80\omega+(80/3)\delta=1-0.02/t<1`$. This controls the summed absolute progression discrepancies for the von Mangoldt function on squarefree moduli up to $`X^{1/2+2\omega}`$ with prime factors at most $`X^\delta`$, in a compatible primitive class, with arbitrary fixed logarithmic savings. A primitive class for a subset of the smooth primes extends to the rest by the Chinese remainder theorem, and restricting the sum of absolute discrepancies only decreases it. By [2, Theorem 3.10] and §2 it suffices that $`M_k^{[\delta/s]}>t/s`$. Here $`x=\log k\ge ct+2.2>9.8`$ and

```math
4\delta(x-2.35)\ge0.072(c-0.15/t)>21/80\ge s,\qquad
t/s-ct=c/(42-1/t)<0.1.
```

The allowed support thus contains the lemma's support, and $`x-2.1\ge ct+0.1>t/s`$. This proves $`D(k,m)`$ with the stated size.

## 6. Diameter calculation

Give difference $`d`$ the exponent $`p_d`$ for $`1\le d<k`$ and use §3. For $`x=\log k\ge8`$ the resulting diameter $`B`$ satisfies

```math
\log\log B\le\vartheta(p_{k-1})+\log(\vartheta(k)+x)
<1.02\, k(x+\log x).
```

Indeed [5, Theorem 3, corollary, and Theorem 9] gives $`p_k<k(x+\log x)`$ for $`k\ge6`$ and $`\vartheta(y)<1.01624 y`$ for positive $`y`$. By §3, $`\log B\le \log(k-1)+\exp(\vartheta(p_{k-1}))\vartheta(k)`$. The correction term involving the logarithm of the sum is less than $`x+1<0.00376kx`$ since $`k\ge e^8`$. For §5, the ceiling adds less than $`1/18000`$ to $`ct+2.2`$, giving $`x<cm-1.609`$. Also $`\log x<\log(cm)\le0.3m+\log(c/0.3)-1<0.3m+1.6`$ by maximizing $`\log(cm)-0.3m`$. Hence

```math
\log\log\log B
<x+\log(1.02(x+\log x))
<cm-1.609+\log m+\log(1.02(c+0.3))
<cm+\log m-0.15.
```

This finishes the theorem by §2.

**Further computed bounds using Lewulis [7, Definitions 2–3, Table 2].** We use the quoted lower bounds $`V`$ as inputs. Restricting the symmetric test function to the simplex of side $`1+\epsilon`$ gives the support in [2, Theorem 3.12(i)]. Its squared norm is the same and symmetry makes the sum of the restricted marginals on the simplex of side $`1-\epsilon`$ equal to $`k`$ times the one in [7]. In every row $`V>4(m-1)`$. Choose $`2(m-1)/V<\theta<1/2`$. Then $`1+\epsilon<1/\theta`$ and Bombieri–Vinogradov gives the required distribution estimate. Applying §2 and evaluating $`x+\log(1.02(x+\log x))`$ gives these strict upper bounds.

| Primes | Shifts | $`\epsilon`$ | Cited $`V`$ | Upper bound on $`\log\log\log B`$ |
|---:|---:|---:|---:|---:|
| 3 | 3,438 | 0.004 | 8.00017902 | 10.4888 |
| 4 | 197,454 | 0.0001 | 12.00000472 | 14.9006 |
| 5 | 10,995,550 | 0.00001 | 16.00000823 | 19.1772 |
| 6 | 607,150,000 | 0.00001 | 20.00002452 | 23.3896 |

## 7. Verification and scope

The checker uses exact integers and rational intervals. It compares the printed lists with the input, verifies divisibility by each assigned exponent and tests the gcd of all prime valuations for every multiplier from 1 through 49 and 1 through 35. It separately enumerates every residue-vector class for 2, 3 and 5, allowing omission and charging one per uncovered integer. Incrementing the valuation at 2 breaks 24 and 16 power tests respectively. Setting all valuations to one, deleting an entry, and omitting 3 from the step each fail their corresponding checks. Sorting the singleton prime lists preserves all powers but violates both size bounds. Reducing each two-decimal upper bound in $`(10.49,14.91,19.18,23.39)`$ by 0.01 fails for the expression evaluated in §6. The script also checks endpoint comparisons in §§5–6.

The conclusions in §1 use the 50-shift certificate for pairs and the uniform argument of §§5–6 for longer blocks. The additional estimates in [6] and [7] enter only the respective refinements. We take the cited sieve, distribution and explicit prime estimates as external results. We consulted selected statements and proof passages. We did not read the full texts of the cited preprints for this revision. The full analytic proofs, the sieve authors' numerical optimizations and accompanying notebooks were not independently checked. No huge step was expanded and no prime blocks at that scale were enumerated. The least possible diameter over all tuples, the best ordering of exponents, and the square-only question of [1, Problem 1] remain open here.

## References

1. Katalin Gyarmati, *Bounded gaps and perfect power gaps in sequences of consecutive primes*, [arXiv version 1](https://arxiv.org/pdf/2602.07558v1), Problems 1–2, Theorems 3–4, §4 and Appendix, Program 5.
2. D. H. J. Polymath, [*Variants of the Selberg sieve, and bounded intervals containing many primes*](https://arxiv.org/pdf/1407.4897), §§3, 5–7.
3. J. Stadlmann, [*On primes in arithmetic progressions and bounded gaps between many primes*](https://arxiv.org/pdf/2309.00425), Corollary 2 and §2.1.3.
4. W. D. Banks, T. Freiberg and C. L. Turnage-Butterbaugh, [*Consecutive primes in tuples*](https://arxiv.org/pdf/1311.7003), Theorem 1 and §2.
5. J. B. Rosser and L. Schoenfeld, [*Approximate formulas for some functions of prime numbers*](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf), pp. 69, 71.
6. Z. Song and S. Yue, [*Bounded Gaps Between Primes: An Upper Bound of 162*](https://hexagonmath.org/pdf/2612.02215v1), pp. 246–247 and 369–370.
7. P. Lewulis, [*Clusters of primes revisited*](https://arxiv.org/pdf/2610.41113), Theorem 2 and Table 2.

## Changes

Version 1, 2026-12-27. Clarified the exponential bases in [1] and made the prescribed-class sieve argument explicit. Expanded the progression lower bound and the variational comparisons. Identified the extra hypotheses for the refinements. Added checks of the printed lists and each assigned exponent. The bounds in §1 are as in the initial draft.
