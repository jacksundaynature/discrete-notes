# How often is Pathak's character invariant negative?

2026-12-27 (version 1)

> **Status.** AMR-2026-315, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Written proof of convergence and effective formulas. The interval bounds and the even census are computer-assisted. A separate session of OpenAI Codex ([ANS-1755](../../reviews/ANS-1755-codex-review-AMR-2026-315.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The first reviewer checked the proof and the saved full-grid results, reproduced the denominators and even negative count and obtained wider intervals on a coarser grid. The revision clarifies the conductor classification, absolute summation, joint approximation, logarithm rounding, signed tail test and single subtraction of the probability bound for the middle range. A second OpenAI Codex session checked the revised arguments and independently reproduced all four endpoints, both denominators and the even negative count. Neither reviewer repeated the full odd negative count. The publication edits were not reviewed again. [Pathak, §7](https://arxiv.org/pdf/2610.18065#page=27) reports the finite proportions and asks for their limits. [AMR-2026-284](../ramanujan-zero-thresholds/paper.md) treats the degree threshold and recomputes the odd count. [Pull request 329](https://github.com/kyleglsn22-spec/open-problems-lab/pull/329) treats the conductor-163 example. [Klurman, Lamzouri and Munsch](https://arxiv.org/abs/2403.02195) count real zeros in a different range. [Granville and Soundararajan](https://arxiv.org/abs/math/0206031) give the distribution of quadratic L-values at one. Here the Euler product and the correction depend on the same prime signs, and the even family counts each modulus separately. No human has checked anything. There is no formal proof and no novelty claim.

## 1. The question and the answer

Siddhi Pathak asks for the existence, positivity and values of two limiting proportions in [§7, p. 27](https://arxiv.org/pdf/2610.18065#page=27). We use real nonprincipal Dirichlet characters throughout. In family 1 take odd primitive characters of conductor at most $`x`$. In family 2 take even imprimitive characters of modulus at most $`x`$, counting the induced character separately at every modulus. In both cases the numerator counts $`I_\chi<0`$.

**Theorem.** In families $`s=1,2`$, respectively, the proportions converge as $`x\to\infty`$ to limits $`0<d_s<1`$. The certified intervals are as follows.

| Family | Lower bound | Upper bound |
|---|---:|---:|
| Odd primitive | 0.022644151 | 0.023965200 |
| Even imprimitive | 0.001349855 | 0.001404485 |

The second limit exceeds twice the observed fraction through $`10^6`$, since $`1349855\cdot3422260>2\cdot1995\cdot10^9`$. For each character with negative invariant, [Pathak’s Theorem 1.4](https://arxiv.org/pdf/2610.18065#page=5) gives exactly four roots of $`S_{2n}(x;\chi,\chi)`$ that are nonzero and off the unit circle for all sufficiently large $`n`$. The threshold may depend on the character.

For each prime $`p`$ choose $`(X_p,A_p)`$ independently across primes, with these weights divided by $`2(p+1)`$.

| $`s`$ | $`(0,0)`$ | $`(-1,0)`$ | $`(1,0)`$ | $`(-1,1)`$ | $`(1,1)`$ |
|---|---:|---:|---:|---:|---:|
| 1 | 2 | $`p`$ | $`p`$ | 0 | 0 |
| 2 | 2 | $`p-1`$ | $`p-1`$ | 1 | 1 |

Extend $`X`$ completely multiplicatively from $`X(p)=X_p`$, with $`X(1)=1`$. Define

```math
b(n)=X(n)\prod_{p\mid n}(1-pA_p),\qquad
W_y=\prod_{p\le y}\frac{1-A_pX_p/p}{1-X_p/p^s},\qquad
C_y=\sum_{n\le y}\frac{b(n)}{n^s(1+n^2)}.
```

For an integer $`h\ge5`$, let $`y=h^8`$, $`r=\pi(h)-2`$ and $`Q_s(h)=\Pr(W_y<C_y)`$. This is a finite sum of products of the normalized weights with rational comparisons. Then

```math
d_s=\lim_{h\to\infty} Q_s(h),\qquad
|d_s-Q_s(h)|\le 72h^{-4}+9/r+2/\sqrt r.
```

Here $`\pi(h)`$ counts primes through $`h`$. The bound tends to zero and determines each constant to arbitrary precision. The rate of convergence in the arithmetic cutoff $`x`$ is left open.

## 2. From the invariant to local data

Write $`\chi^*=\chi_D=(D/\cdot)`$ using the Kronecker symbol, $`f=|D|`$ and $`N=fk`$. Family 1 has negative fundamental discriminants and $`k=1`$. Family 2 has positive fundamental discriminants $`D>1`$ and $`k\ge2`$.

To see this, decompose the unit group by the Chinese remainder theorem. At an odd prime power the kernel of reduction modulo $`p`$ has odd order, so a real character kills it. The cyclic group modulo $`p`$ has just one nontrivial real character, the Legendre symbol.

Modulo $`2^j`$ for $`j\ge3`$, odd squares are exactly the classes congruent to 1 modulo 8. Indeed replacing an odd root $`u`$ by $`u+2^{j-1}`$ toggles its square by $`2^j`$ modulo $`2^{j+1}`$. Thus the four real components come from $`1,-4,8,-8`$, with only the first two available modulo 4 and only the first modulo 2. Quadratic reciprocity combines the chosen component with the distinct odd prime discriminants $`(-1)^{(p-1)/2}p`$. These products give exactly the three classes below, with conductor the product of the local conductors and parity the sign of $`D`$. The empty product with trivial component induces only principal characters. Each remaining primitive source induces one character at every multiple of its conductor.

Here $`X_p=\chi_D(p)`$ and $`A_p=1`$ precisely for $`p\mid k,\ p\nmid D`$. Pathak's $`\varepsilon`$ equals $`s`$, and the odd hypothesis $`B_{1,\chi}\ne0`$ follows from [Pathak’s Lemma 2.1](https://arxiv.org/pdf/2610.18065#page=5) and the classical positivity of $`L(1,\chi_D)`$. From [pp. 4–5](https://arxiv.org/pdf/2610.18065#page=4),

```math
\alpha_j=L(s+2j,\chi_D)\prod_{A_p=1}(1-X_pp^{1-s-2j}),
\qquad I_\chi=\Phi_\chi(1)=\tfrac12+\sum_{j\ge0}(-1)^j(\alpha_j-1).
```

Expanding the finite numerator gives coefficient $`b(n)`$ at $`n^{-s-2j}`$, since selecting the nonconstant term at a marked $`p\mid n`$ replaces $`X(n)`$ by $`-pX_p X(n/p)=-pX(n)`$ in that contribution. Each marked prime can be selected only once. Keep $`\alpha_0`$ intact. For $`j\ge1`$ the bound $`|b(n)|\le n^{s-1}`$ permits absolute summation over $`n\ge2`$ and $`j`$. The absolute sum is bounded by $`\sum_{n\ge2}1/(n(n^2-1))`$. Summing $`\sum_{j\ge1}(-n^{-2})^j=-1/(1+n^2)`$ and using $`\alpha_0=W`$ gives

```math
I_\chi=W-C,\qquad W=L(s,\chi_D)\prod_{A_p=1}(1-X_p/p),\qquad
C=\sum_{n\ge1}\frac{b(n)}{n^s(1+n^2)}.
```

The first term of $`C`$ is $`1/2`$. The arithmetic product $`W_y`$ uses the actual local data. We approximate $`L(1,\chi_D)`$ by partial sums in §3. For integer $`y\ge1`$ in either model $`|C-C_y|\le1/(2y^2)`$ and $`1/4\le C,C_y\le3/4`$, since $`\sum_{n\ge2}n^{-3}\le1/8+\int_2^\infty t^{-3}dt`$.

**Counting.** For each sign $`\sigma`$, write $`D=\sigma ca`$ with $`a`$ positive odd squarefree. The cases $`c=1,4,8`$ require respectively $`\sigma a\equiv1,3`$ modulo 4, or either odd class. The odd squarefree density is $`\tfrac12\prod_{p>2}(1-p^{-2})=4/\pi^2`$. Thus the three cases have densities $`2/\pi^2,1/(2\pi^2),1/(2\pi^2)`$ in the conductor variable. In the first case the two possible residues modulo 8 give opposite signs at 2 equally often. This gives three equal probabilities at 2. At each odd prime the $`p^2-1`$ allowed residues of $`a`$ modulo $`p^2`$ include $`p-1`$ multiples of $`p`$, with the others equally divided by sign for each $`c`$. The Chinese remainder theorem multiplies the counts, and the omitted squares above a sieve bound $`z`$ cost at most $`x\sum_{n>z}n^{-2}`$. This proves the independent primitive law on any fixed set of primes.

For a finite local condition $`E`$ on positive primitive signs (the first row of §1), write $`c_E=3\Pr(E)/\pi^2`$. Its count through $`t`$ is $`c_Et+o(t)`$, excluding 1. For fixed $`a\ge1`$, summing over these conductors gives

```math
\sum_{f\le x/a,\ E}\left\lfloor\frac{x}{af}\right\rfloor
=\frac{x}{a}\sum_{f\le x/a,\ E}\frac1f+O(x/a)
=\frac{c_E}{a}x\log x+o(x\log x)
```

by partial summation. Indeed the integral of the counting error divided by $`t^2`$ up to $`T`$ is $`o(\log T)`$, by bounding that error by $`\epsilon t`$ beyond a fixed threshold for each $`\epsilon>0`$. This counts multiples with $`a\mid k`$. Removing $`k=1`$ costs $`O(x)`$. Thus the two denominators are asymptotic to $`3x/\pi^2`$ and $`3x\log x/\pi^2`$. Inclusion-exclusion gives independent divisibility of $`k`$ at any fixed primes with probabilities $`1/p`$, independent of the primitive data. A zero sign suppresses the mark even when $`p\mid k`$. This gives exactly the second row.

## 3. Convergence with the correction retained

In the independent model write $`\ell_p`$ for the log of the local factor of $`W_y`$. For $`p\ge5`$,

```math
|\mathbb E\ell_p|,\quad {\rm Var}(\ell_p)
\ \le\ (1+5/p)p^{-s-1}\ \le\ 2p^{-s-1}.
```

Indeed averaging each log over signs uses $`|\log(1-u^{-2})|/2\le u^{-2}`$ for $`u\ge2`$. The second moment uses $`|\log(1\pm1/u)|\le 1/(u-1)`$. For a mark the two logs have the same sign, so the difference has magnitude at most $`1/(p-1)`$. The mark probability in family 2 is $`1/(p+1)`$. Hence the second moments are bounded by $`(1-1/p)^{-2}`$ times $`p^{-2}`$ or $`p^{-4}+p^{-3}`$, respectively. After factoring out $`p^{-s-1}`$, the larger second-moment multiplier is $`(1+1/p)(1-1/p)^{-2}\le1+5/p`$ since $`2p^2-9p+5\ge0`$. The absolute means are at most $`p^{-2}`$ and $`p^{-4}+p^{-2}/(p+1)`$, respectively. The centered independent series converges in mean square and almost surely by the summable-variance criterion. Put $`W=\exp(\sum_p\ell_p)`$ in this model. The tail beyond an integer $`R\ge5`$ has absolute value of its mean and variance each at most $`2/(sR^s)`$.

We prove joint weak convergence of $`(W,C)`$ from the arithmetic populations. For family 2 the Euler product for $`L(2,\chi_D)`$ has uniformly negligible log tail. The count with $`p\mid k`$ is at most $`x(1+\log x)/p`$ by summing $`x/(pf)`$. The average absolute marked log tail is therefore $`O(\sum_{p>y}p^{-2})`$. Together with the uniform correction bound this permits simultaneous finite-prime truncation.

For family 1 we approximate the primitive value and the correction together. For integers $`M\ge1`$ put

```math
S(M)=\sum_{\substack{m,n>M\\mn\ {\rm square}}}\frac1{mn}
=\sum_{u\ {\rm squarefree}}\frac1{u^2}
 \left(\sum_{j>\sqrt{M/u}}j^{-2}\right)^2
\le\frac{4(2+\log M)}M .
```

For $`u\le M`$ bound the inner sum by $`2\sqrt{u/M}`$ and otherwise by 2. These parts contribute at most $`4(1+\log M)/M`$ and $`4/M`$. In the model, sign symmetry gives $`\mathbb E[X(m)X(n)]=0`$ unless $`mn`$ is square. Hence the series $`\sum X(n)/n`$ is Cauchy in mean square. For any fixed $`y`$, the product $`W_y`$ expands absolutely over integers with prime factors at most $`y`$. Every missing term has index above $`y`$, so the squared distance from the series limit is at most $`S(y)`$. Uniqueness of the limit in probability identifies the series limit with $`W`$.

For use in the arithmetic average, a nonprincipal character modulo $`q`$ has partial sums $`O(\sqrt q\log(2q))`$. For primitive characters the unnormalized Fourier transform vanishes at nonunit frequencies as follows. At frequency $`j`$ the stabilizing units are those congruent to 1 modulo $`q/\gcd(j,q)`$. Reduction of units onto this smaller modulus is surjective by the Chinese remainder theorem. Primitivity therefore gives a stabilizing unit with character value different from 1. Multiplying the summation variable by it forces the transform to vanish. At unit frequencies the magnitudes agree and equal $`\sqrt q`$ by Parseval. Fourier inversion and the geometric sum bound $`O(q/\min(j,q-j))`$ give the claim. For conductor $`f`$ inclusion-exclusion over the primes dividing $`q`$ but missing from $`f`$ produces primitive sums on shorter intervals with coefficients of modulus at most one. The number of such sums is bounded by the number of divisors of $`q/f`$, at most $`2\sqrt{q/f}`$.

Truncate at $`Y=\lfloor x^{2/3}\rfloor`$. Partial summation bounds the remainder by $`O(\sqrt x\log(2x)/Y)`$. To bound the mean square for $`M<n\le Y`$, enlarge the sum of squares to **all** integers $`1\le a\le x`$ using $`(-a/n)`$ before expanding. For nonsquare $`j=mn`$ the sum of $`(-a/j)`$ is $`O(\sqrt j\log(2j))`$. Indeed on odd $`a`$ the symbol $`(a/j)`$ is a nonprincipal character modulo $`8j`$, by an odd prime of odd exponent or the component at 2. For odd $`j`$ one can use the character modulo $`j`$ directly on all integers. For squares use $`x`$. Division by the odd count bounds the mean square by

```math
O\left(S(M)+\frac{\log(2Y)}x
       \left(\sum_{n\le Y}n^{-1/2}\right)^2\right)
=O(S(M)+Y\log(2Y)/x).
```

For fixed $`M`$ the family 1 sums $`\sum_{n\le M}\chi_D(n)/n`$ and $`C_M`$ depend only on the same finite data. The local law gives convergence for these truncations. Cauchy–Schwarz bounds the limiting upper mean absolute error in the first coordinate by $`O(\sqrt{S(M)})`$, and the second error is at most $`1/(2M^2)`$. In family 2 take $`(\log W_M,C_M)`$ and use the preceding absolute tail estimates followed by continuity of the exponential. Testing against bounded Lipschitz functions and taking first $`x\to\infty`$, then $`M\to\infty`$, gives the joint convergence in both families.

## 4. The sign boundary and the two signs

Consider $`F=\log W-\log C`$, also with both quantities truncated at the same $`y`$. At an unmarked nonzero prime $`5\le q\le h`$, changing the sign from minus to plus adds at least $`2/q^s`$ to the log product. For either correction only multiples of $`q`$ change. As $`|b(qn)|\le n^{s-1}`$, the change is bounded by $`2q^{-s-2}\sum n^{-3}<4q^{-s-2}`$ in the correction and by $`16q^{-s-2}`$ in its log. Thus the increase in the difference exceeds $`h^{-2}`$ for $`y\ge h`$ and also in the infinite model.

Each of the $`r`$ candidate primes qualifies independently with probability at least $`2/3`$. By Chebyshev the chance of fewer than $`r/2`$ successes is at most $`9/r`$. Reveal the qualifying set and everything but its $`m`$ fair signs. The plus sets hitting an interval shorter than $`h^{-2}`$ form an antichain. A chain obtained by adding elements in random order hits each size-$`j`$ set with probability $`1/\binom mj`$ and hits at most one accepted set. Thus the conditional mass is at most

```math
2^{-m}\binom m{\lfloor m/2\rfloor}
\le(\lfloor m/2\rfloor+1)^{-1/2}.
```

For $`m=2a`$ multiply $`1-1/(2j)`$ for $`1\le j\le a`$ and use the harmonic sum. The next odd case only decreases this bound. The unconditional interval bound is $`9/r+2/\sqrt r`$. In particular $`F`$ has no atoms. Joint convergence now gives the desired arithmetic limits $`d_s=\Pr(F<0)`$.

For $`y=h^8`$, the log correction error plus the absolute value of the tail mean is at most $`2/y^2+2/y\le1/(6h^2)`$. Chebyshev bounds the probability of centered log tail magnitude at least $`1/(6h^2)`$ by $`72/h^4`$. Otherwise a disagreement requires the truncated statistic to lie between $`-1/(3h^2)`$ and $`1/(3h^2)`$. This proves the stated effective formula.

Positivity of both signs also follows without computation. For sufficiently large $`y`$ the log tail has magnitude below $`1/8`$ with positive probability, independently of the first primes. Setting all early signs to zero gives $`W>3/4`$ on that event. Instead prescribe all early signs negative in family 1, and positive and marked in family 2. Both give $`W_y=\prod_{p\le y}(1+1/p)^{-1}`$, tending to zero because its reciprocal dominates $`\prod_{p\le y}(1-p^{-2})\sum_{n\le y}1/n`$. Hence $`W<1/4`$ for a sufficiently large fixed cutoff on the same tail event. All prescribed finite configurations have positive mass.

## 5. Certified numerical bounds

The calculation in `programs/density.cpp` uses lower bounds for each strict sign. Here $`y`$ is a new small-prime cutoff independent of the choice in §4. The small primes retain their joint contribution to both quantities. A histogram handles the middle log product, while a conditional one-sided variance estimate handles the tail.

**Scales.** Use $`H=10^{12}, B=10^{14}, G=10^6, D_0=10^{10}, U=10^6, N_0=2000`$. The pairs $`(y,R)`$ are $`(29,40000)`$ and $`(19,12000)`$. The zero state uses its exact log 0. All lower roundings are mathematical floors. For log calls set $`z=(a-b)/(a+b)`$. The program checks $`|z|\le2/5`$. Starting with $`\lfloor10^6 H z\rfloor`$, it multiplies twice by $`|z|`$, flooring after each multiplication, to advance from one odd power to the next. Sum the floors of twice the scaled powers divided by their exponents through 43. Divide by $`10^6`$, floor and subtract 1 to obtain $`L(a,b)`$. Then

```math
L(a,b)\le H\log(a/b)\le L(a,b)+3.
```

The series is $`2\sum_{j\ge0}z^{2j+1}/(2j+1)`$. The initial scaled power error is below 1. Each pair of multiplications contracts the old error by at most $`4/25`$ and adds less than $`1+2/5`$, keeping it below 2. Each of 22 summands thus loses at most 5 units before rescaling. Summation costs at most $`110/10^6`$ in $`H`$ units, and the omitted series costs at most $`2H(2/5)^{45}/(45(1-4/25))<1/1000`$. The final floor and subtraction absorb either sign of the omitted tail. Write $`l_p`$ for this lower integer applied to the local factor.

**Small primes.** For each assignment through $`y`$ with product weight $`w`$, sum $`\lambda=\sum_{p\le y}l_p`$ and form $`c`$ by adding the floors of $`Hb(n)/(n^s(1+n^2))`$ for $`n\le N_0`$ with all prime factors at most $`y`$. Start at $`H/2`$ and append each new prime power times each previously generated integer within range, applying the mark just once. Zero coefficients may be skipped. Define

```math
\delta=N_0+\left\lceil H/(2N_0^2)\right\rceil+\lceil H/U^2\rceil
+\sum_{y<p\le U}\lceil 5H/(4p^3)\rceil .
```

Then $`|HC-c|\le\delta`$ since the multiples of $`p`$ cost at most $`p^{-3}\sum n^{-3}\le5/(4p^3)`$, with the primes above $`U`$ bounded by integration. For $`t=\pi(y)`$, lower bounds in $`H`$ units for $`\log C-\log W_y`$ and its negative are

```math
a=L(2(c-\delta),H)-L(2,1)-3-\lambda-3t,\qquad
b=\lambda-L(2(c+\delta),H)-3+L(2,1).
```

For each sign store $`w`$ at the corresponding threshold $`\lfloor Ga/H\rfloor`$ or $`\lfloor Gb/H\rfloor`$, capped above at $`G/2`$ and discarded at or below $`-G/2`$. Write $`h_i`$ for these weights, $`Z=\prod_{p\le y}2(p+1)`$ for the original denominator. The thresholds hold for every completion of the assignment.

**Middle primes.** Start with $`v_0=B`$ on the grid $`[-G/2,G/2]`$, all other entries zero. At each of the $`K`$ primes $`y<p\le R`$ use the state weights $`w_p`$ from §1, the nearest integer $`k_p=\lfloor Gl_p/H+1/2\rfloor`$ and the updates

```math
v'_i=\left\lfloor\frac{\sum w_p v_{i-k_p}}{2(p+1)}\right\rfloor,\qquad
M\gets M+\left\lfloor\frac{\sum w_p(Gl_p-Hk_p)}{2(p+1)}\right\rfloor ,
```

where $`M`$ starts at zero and indices outside the grid have zero mass. For a state let $`\rho_p=Gl_p/H-k_p\in[-1/2,1/2)`$. Each update can lose mass by clipping and flooring. Induction against the exact convolution on all integers shows that $`v_i/B`$ undercounts the probability of index $`i`$ for the sum $`J`$ of shifts. The independent residuals $`\rho_p`$ have ranges of length at most one. Their total mean in grid units differs from $`M/H`$ by at most $`K/H`$. The log errors add at most $`3KG/H`$, giving combined error below one. Hence for $`m=2+\lceil\sqrt{10K}\rceil`$,

```math
\Pr\left(\left|G\sum_{y<p\le R}\ell_p-J-M/H\right|\ge m\right)
\le 2e^{-20}<10^{-8}.
```

Indeed the log moment generating function of each centered residual has second derivative equal to a tilted variance bounded by $`1/4`$, using the midpoint of the range. Integrating twice gives $`t^2/8`$ as an upper bound. Exponential Markov at $`t=4\sqrt{10K}/K`$ and its negative gives the inequality.

**Tail and summation.** Use the bound in §3 with upward rounding,

```math
V=\left\lceil\frac1H\left(
 \left\lceil\frac{2H^2}{sU^s}\right\rceil+
 \sum_{R<p\le U}\left\lceil\frac{H^2(p+5)}{p^{s+2}}\right\rceil
 \right)\right\rceil .
```

For the negative event take $`e=1`$, for the positive event $`e=-1`$. Put $`A=\lfloor(-eM-GV)/H\rfloor-m`$. For distance $`d>0`$ count mass

```math
P_d=\sum_i h_i\sum_{ej\le i+A-d}v_j,\qquad
u_d=\left\lfloor\frac{D_0 H d^2}{H d^2+VG^2}\right\rfloor .
```

Let $`T=e\sum_{p>R}(\ell_p-\mathbb E\ell_p)`$. Both its variance and the absolute mean of the original tail are bounded by $`V/H`$. For a counted pair the grid inequality gives

```math
ej+eM/H+m+GV/H+d\le i\le eG(\log C-\log W_y).
```

Outside the middle error event, $`T<d/G`$ therefore gives $`eG(\log W-\log W_y)<i`$, proving the desired strict sign. The tail is independent of all states through $`R`$. The conditional probability of this tail event is at least $`u_d/D_0`$ by independence and the one-sided variance inequality. For centered $`T`$ of variance $`v`$, applying Markov to $`(T+a)^2`$ with $`a=v/t`$ gives $`\Pr(T\ge t)\le v/(v+t^2)`$ for $`t>0`$. The correction was bounded uniformly before conditioning.

Start at 1 and increment $`d`$ by $`\max(1,\lfloor d/16\rfloor)`$ through $`G+|A|`$. With previous level initially zero the certified lower bound in billionths is

```math
\left\lfloor\frac{\sum_d (u_d-u_{\rm prev})P_d}{10 B Z}\right\rfloor-10 .
```

The increments telescope at each pair of indices up to its largest admissible distance. The level is nondecreasing and bounded by $`D_0`$. Replacing the true index masses by the undercounts can only lower the sum. For the positive sign the code reverses the grid in its prefix sum. Each outcome lost to the middle failure costs at most one in probability, so the single subtraction of 10 billionths suffices even though failure can depend on the rounded index.

| Family | $`\delta`$ | $`V`$ | $`K`$ | $`m`$ | Negative lower | Positive lower |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 164132249 | 4097679 | 4193 | 207 | 22644151 | 976034800 |
| 2 | 318121775 | 353 | 1430 | 122 | 1349855 | 998595515 |

Complementing the positive bounds gives the upper endpoints in §1. The full integer outputs are in [density.txt](output/density.txt). The grid updates are bounded by $`2(R+1)B<2^{63}`$ since total mass never increases. The cumulative numerator is at most $`D_0BZ<3\cdot10^{37}<2^{127}`$. Log products use two successive divisions so that each intermediate product has magnitude below $`10^{32}`$. For the correction, $`H|b(n)|\le HN_0`$ and denominators are below $`2\cdot10^{13}`$. The grid log products fit signed 64 bits since all middle factors have log magnitude below $`1/10`$. The program uses signed 128-bit arithmetic for the large products and divisions.

## 6. Arithmetic checks and scope

**Computed.** Through $`10^6`$, `programs/census.cpp` enumerates squarefree $`d`$ with $`D=d`$ for $`d\equiv1`$ modulo 4 and $`D=4d`$ for $`d\equiv2,3`$ modulo 4. It finds 303968 odd conductors and 3422260 even pairs, including 1995 negative even cases. Collapsing eligible even conductors to one entry gives 151973 and fails the count. These data agree with the corresponding entries of [Pathak's census](https://arxiv.org/pdf/2610.18065#page=27). The first count uses negative discriminants, and the second loops over $`2\le k\le10^6/f`$ for each eligible positive discriminant.

For each even pair the code uses $`a/b=\prod_{p\mid k}(p-\chi_D(p))/p`$ with $`b`$ the product of distinct primes in $`k`$. The Kronecker symbol is evaluated by extracting powers of two and quadratic reciprocity. Summing $`L(2,\chi_D)`$ and $`C`$ through $`n`$ at scale $`H`$, truncating each term toward zero, gives integers $`L_0,C_0`$. The error in $`aL_0-bC_0`$ relative to $`bH I_\chi`$ is at most

```math
a(n+H/n)+b(n+H/(2n^2)).
```

The code rounds the tail bounds strictly upward and doubles from 16 until the sign is certified. It exits with failure on any ambiguity at $`2^{20}`$. Here $`b\le k\le200000`$, and $`a/b\le4`$ since six distinct primes already have product at least 30030 and seven at least 510510, with the first six factors $`1+1/p`$ having product below 4. The scaled partial sums have magnitude at most $`2H+2^{20}`$, so the signed 64-bit tests fit.

**Cross-checks.** `programs/controls.py` counts local classes through 31, including conductor residues modulo 32 and each multiplier residue in family 2. For all 81 and 625 assignments through 7, it multiplies the series on those primes by the numerator polynomials directly through index 128. Omitting the marks or applying a factor per occurrence each fails on 544 assignments. Allowing marks at zero signs also fails.

For $`D=-3,-163`$ the odd series is $`\sum\chi_D(n)n/(1+n^2)`$. At full-period cutoffs 30 and 163 the maxima of absolute prefix sums within one period are 1 and 9. The floors of the exact partial sums times $`10^8`$ are 18513002 and $`-13369921`$. The remainder is bounded by the corresponding maximum divided by one more than the cutoff, by summation by parts. This certifies positive and negative signs respectively.

For $`D=5,k=2`$, $`W>(3/5)(3/2)>3/4`$. Indeed $`1/\zeta(2)\le L(2,\chi_D)\le\zeta(2)<5/3`$ by Euler factors and telescoping $`1/(n^2-1/4)`$ for $`n\ge2`$. For the prime $`D=2689`$ with $`k=2310`$, the five signs at $`2,3,5,7,11`$ are positive by the square tests in the program. This gives

```math
W<\frac53\prod_{p\mid k}(1-1/p)=\frac{80}{231}
 <\frac{193}{540}=\frac12-\frac1{20}-\frac1{27}-\frac1{18}\le C,
```

using the exact second term and the integral bound from 3 onward. See [census](output/census.txt) and [controls](output/controls.txt).

**Verification scope.** We checked [Pathak, v1](https://arxiv.org/pdf/2610.18065), including the definitions on pp. 4–5, the statements of Theorem 1.4 and Lemma 2.1, and the populations and counts on p. 27. The density proof uses the invariant definition. The interpretation in terms of zeros invokes the stated theorem. We did not audit its proof, read the entire paper, repeat the earlier literature search or independently implement the full probability grid. The programs here use one grid implementation with separate arithmetic and local controls. The source reports $`7025/303968`$ in the odd family. Only its denominator and the selected odd examples were checked here.

## Changes

Version 1 (2026-12-27). The preliminary review identified no incorrect result or missing proof. This revision spells out the local conductor classification, the absolute summation and the joint approximation at $`s=1`$. It also makes the log rounding, signed tail test and single failure allowance explicit. Both limits lie strictly between zero and one, with the effective formula and certified intervals in §1. The full grid run records the center, retained mass and both sign bounds for each family. The check script recomputes these quantities and compares them with the saved output.
