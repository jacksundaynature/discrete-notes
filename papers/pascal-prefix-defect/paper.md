# Prefix defect in Pascal rows

2026-12-27 (version 1)

> **Status.** AMR-2026-318, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The unrestricted search through 30,000 is computer-assisted. The frequency law for the restricted rows and the unrestricted alternative have written proofs. Nothing in Lean. Separate OpenAI Codex sessions ([ANS-1763](../../reviews/ANS-1763-codex-review-AMR-2026-318.md) and [ANS-2049](../../reviews/ANS-2049-codex-review-AMR-2026-318.md)), the same kind of system as the author, reviewed the original and corrected drafts of version 1, respectively. The first review returned WRONG. The revision ends the exclusion interval at 12,600, uses 64-bit arithmetic to square the prime and distinguishes 43 cases under the full exclusion from 44 under the shorter test. The confirmation review returned CORRECT after checking all three repairs and reproducing the full scan with signed-overflow detection. The publication edits were not reviewed again. [Huber](https://arxiv.org/abs/2609.23024v2) certified the transitions at 15 and 41 and bounded the defect by localizing the optimal rows. [OEIS A399069](https://oeis.org/A399069) records the minimum LCM. [AMR-2026-289](../optimal-pascal-row/paper.md) studies how far an optimal row can move. The overlap search found no earlier table of defects through 30,000 or matching frequency law in the material inspected. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

Among the first 30,000 sizes, exactly 13,642 require a hole in every optimal support. The largest minimum defect is 42, attained precisely at 18,829–18,831. These are computer-assisted results over **all rows**. For the first $`H+1`$ admissible rows we prove a frequency law and a logarithmic distribution of positive defects. An isolated prime multiple produces the holes. On a positive proportion of sizes, either the unrestricted defect is large or every optimal row is beyond this window. Unboundedness and the asymptotic frequency of positive defect without a row restriction remain open.

## 1. Question and results

Felix Huber [1, §8, p. 17] asks how large the minimum prefix defect can become and how often it is positive. We use his distinct entries, support convention and order of minimization [1, §§1–4, 6]. Write

```math
x=r+1,\quad m=\lceil x/2\rceil,\quad c_x(k)=\binom{x-1}{k},\quad 0\le k<m.
```

The half-row is strictly increasing by successive ratios. For $`n\ge1`$, minimize the LCM of the coefficients at an $`n`$-element set $`S`$ of these indices over all $`x\ge2n-1`$. This gives $`a(n)`$. Among all minimizers take the least $`1+\max S-n`$, denoted by $`\delta(n)`$. Write $`a_H,\delta_H`$ for the same successive minima with $`2n-1\le x\le2n-1+H`$. The bound $`\delta(n)=o(n)`$ in [1, Theorem 1.3] controls magnitude. It gives no density-zero conclusion for positivity.

**Theorem 1 (computer-assisted, unrestricted).** For $`1\le n\le30000`$ the maximum is 42, exactly at $`n=18829,18830,18831`$, each with unique optimal row $`r=37791`$. The counts of sizes with $`\delta(n)\ge d`$ are

| $`d`$ | 1 | 2 | 3 | 5 | 10 | 15 | 20 | 25 | 30 | 35 | 40 | 42 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Count | 13642 | 9097 | 6961 | 4024 | 1031 | 310 | 85 | 20 | 14 | 8 | 3 | 3 |

The longest positive run is $`12270\le n\le12326`$. The successive record pairs $`(n,\delta(n))`$ are

```math
\begin{gathered}
(15,1),(41,3),(96,5),(143,6),(347,9),(684,10),(2182,13),\\
(2552,15),(3221,21),(5590,22),(14979,24),(17026,25),(18829,42).
\end{gathered}
```

**Theorem 2 (proved).** Let integer $`H=H(X)\to\infty`$ with $`H\log H=o(\log X)`$. For fixed $`0\le\alpha<\beta\le1`$,

```math
\#\{X\le n<2X:H^\alpha\le\delta_H(n)\le H^\beta\}
\sim(\beta-\alpha)\frac{XH\log H}{\log X}.
```

Thus the full positive count comes from $`(\alpha,\beta)=(0,1)`$ since $`\delta_H\le\lfloor H/2\rfloor`$. Conditional on positivity, $`\log\delta_H/\log H`$ tends in distribution to the uniform law on $`[0,1]`$.

For $`H=\lfloor c\log X/\log\log X\rfloor`$ with sufficiently small fixed $`c>0`$, a positive proportion of the integers in this interval have a unique winning row in the window and $`\delta_H\ge\sqrt H`$. For this positive-proportion family **either** $`\delta(n)\ge\sqrt H`$ **or** every globally optimal row satisfies $`r>2n-2+H`$. In fact, if the window contains any global winner for these integers, its row is globally unique.

## 2. Prices and excluded indices

Put $`L(x)={\rm lcm}(1,\ldots,x)`$. In the factorial formula for $`v_p(c_x(k))`$ the summand at $`q=p^e\le x`$, $`e\ge1`$, is one exactly if $`0<x\bmod q\le k\bmod q`$, and zero otherwise, by subtracting floors. On a prefix of length $`b\le m`$ all possible summands for one prime occur simultaneously. Take $`k=x\bmod Q`$ at the largest power with positive residue below $`b`$. It has the required residue at each smaller active power. With no such power the valuation is zero. Thus the prefix LCM is

```math
P_x(b)=\frac{{\rm lcm}(x-b+1,\ldots,x)}x
=\frac{L(x)}x\prod_{q=p^e\le x,\ x\bmod q\ge b}p^{-1}.
```

Indeed the interval hits multiples exactly for residues below $`b`$, and dividing by $`x`$ cancels zero residues. Every residue is below $`m`$ since $`x\bmod q< x/(\lfloor x/q\rfloor+1)`$. Hence the full cost is $`F_x=L(x)/x`$, as in [1, (2.5)]. For $`x<3n`$ the missing powers for $`b=n`$ are exactly $`x/2<q\le x-n`$, since for powers at most half the row parameter the residue is below $`x/3`$.

For each prime use one layer of price $`p`$ per level $`1\le i\le v_p(F_x)`$, with mask $`M_{p,i}=\{k<m:v_p(c_x(k))\ge i\}`$ on nonnegative indices. Put $`h=m-n`$. Select layers for omission, with product of prices $`D`$ and union of masks $`U`$. Require $`|U|\le h`$. To impose a defect cap $`d`$, include all indices $`k\ge n+d`$ of the half-row in $`U`$ from the start.

**Exact rule (proved).** Minimize $`F_x/D`$, breaking ties by the defect of the first $`n`$ indices outside $`U`$. For any support, omitting all layers above its actual exponents gives exactly its price and excludes none of its indices. Conversely every surviving coefficient divides the retained product because all levels through each of its valuations remain. At a minimum this divisibility is equality for the LCM of any $`n`$ survivors. Taking the earliest survivors minimizes the last index. This is the layer form of [1, Theorem 1.1] with the secondary objective included.

**Maximum count (proved).** Write $`x=\sum_{i=0}^a x_i p^i`$, $`x_a>0`$. For a positive full exponent the top mask has size

```math
\left\lceil C_p(x)/2\right\rceil,\qquad
C_p(x)=x_a\prod_{i<a}(p-x_i).
```

Below the first nonzero digit all choices are free. At that digit and successively up to $`a-1`$ the index digit must be at least $`x_i`$ to meet every active inequality. Indeed, a smaller digit loses more than any gain in lower places. The leading digit must be below $`x_a`$ because the lower residue already reaches that of $`x`$ and the index is below $`x`$. Reflection about $`(x-1)/2`$ gives the ceiling. A prime can be lowered only if $`C_p(x)\le2h`$.

## 3. Exhaustive certificate for Theorem 1

**Proved algorithm.** For $`n=1`$ use row zero. For $`2\le n\le30000`$ the program checks with integers that $`\binom{4n+40}{n-1}>L(2n-1)/(2n-1)`$. The right side is attainable with zero defect. Every support contains an index at least $`n-1`$, so monotonicity excludes $`x>4n+40`$, including ties. The program maintains the binomial by the factorial ratio for consecutive sizes.

The cutoff binomial starts at one. To advance from size $`n-1`$ to $`n`$, multiply by the four integers from $`4n+37`$ through $`4n+40`$, then divide by $`n-1`$ and the three integers from $`3n+39`$ through $`3n+41`$. The total quotient is the required integer by cancellation of factorials, so each successive division is exact.

Here are the remaining reductions in `programs/search.cpp`.

1. Sort by increasing mask size. A layer activates at its size, the first budget that could afford it. Put $`w(p)=1+\lfloor\log_2p\rfloor`$. Try to assign each active layer $`\lceil w(p)/2\rceil`$ as yet unassigned indices of its mask. Charge the full $`w(p)`$ to a sum $`s`$ on failure. Partial reservations may stay. For omitted successful layers the assigned indices are disjoint in $`U`$, hence $`D\le2^{2h+s}`$. With $`b(u)`$ the binary length, discard only when

```math
b(L(x))-w(x)-1>b(F_{2n-1})+2h+s.
```

This suffices since $`L(x)/x>2^{b(L(x))-1-w(x)}`$ and $`F_{2n-1}<2^{b(F_{2n-1})}`$. Prefix sums of charges serve all budgets.

2. First charge every level of $`p\le\sqrt x`$ as a failure as soon as the top mask fits. For $`p>\sqrt x`$ with $`x\bmod p>0`$ the only mask consists of the half-row parts of $`[ip+(x\bmod p),(i+1)p-1]`$ for $`i\ge0`$. Its full count is $`\lfloor x/p\rfloor(p-x\bmod p)`$. Up to the largest surviving budget build all eligible masks and repeat the disjoint assignment. For small primes start at valuation zero and add $`v_p(x-k)-v_p(k)`$ at step $`k`$. Once a level has too many indices all lower levels do too. The sieve multiplies $`L`$ by $`p`$ exactly at powers of $`p`$.

3. In each surviving case set $`R=L(x)/L(2n-1)`$. Against incumbent $`L(2n-1)a/b`$ the required saving is $`D\ge\lceil Rb/(xa)\rceil`$. At a node test the current saving, then multiply it by all remaining prices individually fitting alongside the union. Prune if this upper bound falls strictly below the target. Branch on omitting or retaining the last fitting layer. Ineligible layers stay ineligible as the union grows. A contained mask can be omitted for free, so skip its retention branch. When the incumbent improves, the new target in this row is the attained saving. Equality is kept. A winning row's optimal omitted levels are determined by the LCM because any redundant retained level could be removed. Thus counting distinct winning rows at the record is valid.

**Integer ranges.** The scan has $`x<120040`$. The test $`p^2\le x`$ evaluates the square in 64 bits. In the small-prime loop even the first power exceeding $`x`$ is at most $`120040\lfloor\sqrt{120040}\rfloor<2^{31}`$. The sieve uses 64 bits for products up to $`120040^2`$. The digit products are bounded by $`x_a p^a\le x`$. At most one layer per prime power occurs, so their total bit charge is at most $`17x`$. Binomials, LCMs, savings and their cross products use arbitrary-precision integers.

**Computed.** The full sweep gave 1,523,926 searches after filtering and 12,023,806 recursive visits. The [table](output/table.txt) and [summary](output/summary.txt) give Theorem 1. Direct subset enumeration through 10, with the first-row binomial cutoff, agrees. The positive cases through 40 are exactly 15, 23, 24 and 36. At 41 the best cost at defect at most two is $`13a(41)/4`$, in agreement with [1, §6]. At 2552–2554 imposing defect at most 14 gives the prefix minima in [the comparisons](output/witness.txt).

**Computed witness.** Set $`T=37792`$ and

```math
\begin{aligned}
E&=\{5399,6299,7559,7561,12601,18899,18911,18913,18917,18919\},\\
B&=L(T)/(T\prod_{p\in E}p).
\end{aligned}
```

At $`n=18829`$ the search gives cost $`B`$ in just one row. In that row precisely the coefficients at the following indices fail to divide $`B`$, using inclusive intervals,

```math
\begin{gathered}
5398,\ [6297,6298],\ [7548,7560],\ 10797,\ [12590,12600],\\
[15109,15121],\ 16196,\ [18873,18895].
\end{gathered}
```

For example, $`37792=2\cdot12601+12590`$. The mask for 12601 begins at 12590 and runs through 12600. Its next interval starts beyond the half-row. At index 12601 the residue resets to zero. For the four smaller primes of $`E`$ the residues of the index are $`(1803,3,5042,5040)`$, below $`(5398,6297,7556,7548)`$ respectively. For the five larger primes the index is below the smallest row residue, 18873. Thus $`c_T(12601)`$ divides $`B`$. The union has $`1+2+13+1+11+13+1+23=65`$ indices. The binomial recurrence independently gives 18,831 survivors, and their first $`n`$ have LCM $`B`$ and last index $`n+41`$ for all three sizes. Indeed, any support of size 18,830 or 18,831 has an 18,829-subset whose LCM is at least $`B`$ and divides the larger LCM. The displayed survivors attain $`B`$ at both sizes, so equality forces the subset to win at 18,829 and hence forces the same row. For each of these sizes the first $`n+41`$ positions have only $`n-1`$ survivors. Halving $`B`$ leaves only 18,319 survivors. Searching all rows at size 18,829 with cap 41 gives $`7561B/6301`$, and the best prefix at $`x=37662`$ costs more than $`14503B`$.

For the independent prefix scan, each $`q=p^e>n`$ drops out of $`xP_x(n)`$ at $`x=iq+n`$ and returns at $`(i+1)q`$, for $`i\ge1`$. Apply these events along with the changes of $`L`$. Check the best prefix directly by updating the ratio of the running LCM to the current coefficient. Multiplying that ratio by $`k/(x-k)`$ and taking the reduced numerator gives the next ratio, since adjoining the new coefficient takes an LCM. The same cutoff works because the first admissible row is a prefix.


## 4. An isolated multiple

Mark $`t=jp`$ for prime $`p>H+1`$ and $`1\le j\le H+1`$. Its representation is unique by divisibility. For the window argument it suffices that $`2n-1>(H+1)^2`$ and $`H\ge1`$. These hold for $`H\le\log n`$ and sufficiently large $`n`$. In every window row $`2h\le H`$. Exclude two exceptions.

- Some window row has a positive full exponent for $`p\le\sqrt x`$ with $`C_p(x)\le2h`$.
- A proper prime power (exponent at least two) lies in $`[2n,2n+2H]`$.

Every possible saving now comes from $`p>\sqrt x>H+1`$. For this first power the maximum count gives

```math
s=p-(x\bmod p),\qquad j=1+\lfloor x/p\rfloor,\qquad
x+s=jp,\qquad (j-1)s\le2h\le H.
```

Thus $`jp\in[2n,2n+2H]`$. The first-power condition matters. At $`x=90,p=7`$ the full count is two and the only maximum in the half-row for this prime is at 41. Yet the next multiple of 49 is eight units away.

**Isolation lemma (proved).** Suppose the interval contains just one mark $`t=jp`$ with $`3\le j\le t-2n\le H`$. Then the unique winning parameter and the two minima are

```math
x_*=t-1,\qquad a_H(n)=\frac{L(t-1)}{(t-1)p},\qquad
\delta_H(n)=\lfloor(j-1)/2\rfloor.
```

There is no prime or proper prime power in $`[2n,t-1]`$, so $`L(t-1)=L(2n-1)`$. At $`x_*`$ the forbidden positions are $`ip-1`$ for $`1\le i\le\lfloor j/2\rfloor`$. They fit since $`m=\lfloor t/2\rfloor`$, $`t-2n\ge j`$ and $`t\equiv j\bmod 2`$. For even $`j`$ the last one is the final position, which can be left unused. All others lie below $`n`$ since they are at least $`p/2`$ below $`t/2`$. Thus all $`\lfloor(j-1)/2\rfloor`$ nonterminal holes occur before the first $`n`$ survivors have been collected. The first $`n`$ survivors attain the displayed cost by the exact rule and have precisely that many holes. A saving must point to the sole mark. By uniqueness of the representation, only the layer at $`p`$ can be omitted. The earlier rows therefore cost at least $`L(2n-1)/(xp)>L(t-1)/((t-1)p)`$. Later rows cannot save and cost at least $`L(t-1)/x`$. This exceeds the candidate since $`x\le2n-1+H<2(t-1)\le p(t-1)`$. These comparisons prove uniqueness. The same proof needs the proper-power exclusion only on $`[2n,t-1]`$, where it ensures the equality of the two LCMs. We keep the closed interval for the count in §5.

**No distant global tie (proved).** Now take $`H\le\log n`$ and $`n`$ sufficiently large. Suppose the candidate is globally optimal. By [1, Theorem 1.3], every optimal parameter $`y`$ satisfies $`y=2n+o(n/\log n)`$ uniformly. Indeed the error in [1] is $`O(n\exp(-c_0(\log n)^{3/5}/(\log\log n)^{1/5}))+O(1)`$ for an absolute $`c_0>0`$, and the exponent in magnitude grows faster than $`\log\log n`$. Hence $`y<t+p`$ since $`p\ge2n/(H+1)`$. Outside the window $`y\ge t`$. At $`y=t`$ the full cost divided by the candidate is $`(t-1)/j`$, a noninteger since $`j\mid t`$, $`j>1`$ and $`L(t)=L(t-1)`$. Any attaining LCM must divide the full cost. At $`y=t+u`$, $`0<u<p`$, the candidate is prime to $`p`$ since $`p^2>t`$ and the sole factor was removed. Exactly $`j(p-u)`$ full-row indices have coefficients divisible by $`p`$ by the residue rule. Reflection lets a support avoid at most twice its half-row budget in the full row. The count exceeds $`2(\lceil y/2\rceil-n)=o(p)`$ since $`u=o(p)`$. Avoidance is impossible.

## 5. Counting isolated multiples

Work with $`H\to\infty`$, $`H\le\log X`$. Logarithms are natural.

**Exceptional powers.** The exceptions of §4 affect at most $`X^{1/2+o(1)}`$ sizes. Count proper powers by bases up to $`\sqrt{5X}`$ and exponents up to $`\log_2(5X)`$. For $`p\le(\log X)^2`$, the condition $`C_p\le H`$ allows at most $`\log_2H`$ digits below the leading digit different from $`p-1`$. Choosing their places among $`O(\log X)`$ and their values and the leading digit costs $`\exp(O((\log\log X)^2))`$, including choices of base and length. For larger bases with leading place $`a\ge2`$, each digit has at most $`H`$ choices. The count is at most

```math
\sum_{2\le a\le\log(5X)/(2\log\log X)}(5X)^{1/a}H^{a+1}\le X^{1/2+o(1)}.
```

The log of the summand is convex in $`a`$ and bounded at both endpoints by $`\tfrac12\log X+O(\log\log X)`$. Each row or power affects $`O(H+1)`$ sizes.

**Pair bound.** Put $`f(M)=\prod_{\ell\mid M}(1-1/\ell)^{-2}`$ over primes. For $`1\le j,k\le H+1`$, $`0<|b|\le2H`$, $`g=(j,k)`$, pairs of primes satisfying $`2X\le jp\le4X+2H`$ and $`kq-jp=b`$ require $`g\mid b`$. Their number is

```math
\ll \frac{Xg}{jk\log^2 X}f(2jk|b|).
```

Parametrize integral solutions by $`p=p_0+ku/g,\ q=q_0+ju/g`$. The interval for $`u`$ has length $`T\ll Xg/(jk)`$. Away from the prime divisors of $`M=2jk|b|`$ the slopes are invertible and the determinant has absolute value $`|b|/g`$, giving two distinct roots of the product. Set $`Y=\lfloor X^{1/20}\rfloor`$ and let $`\mathcal R`$ consist of squarefree $`d\le Y`$ coprime to $`M`$. Define, with $`\mu`$ the Möbius function,

```math
\begin{aligned}
\rho(d)&=\prod_{\ell\mid d}\frac2\ell,\quad
w(d)=\prod_{\ell\mid d}\frac2{\ell-2},\quad G=\sum_{d\in\mathcal R}w(d),\\
\lambda_d\rho(d)&=\frac1G\sum_{m\in\mathcal R,\ d\mid m}\mu(m/d)\mu(m)w(m).
\end{aligned}
```

Then $`\lambda_1=1`$ and $`|\lambda_d|\le1/\rho(d)\le d`$. Both primes sought exceed $`Y`$. Thus the square of the sum of weights over $`d\mid pq`$ majorizes their indicator. At the LCM $`[d,e]`$ there are $`2^{\omega([d,e])}`$ roots by the Chinese remainder theorem, where $`\omega`$ counts distinct prime factors. Counting each class with error at most one gives the bound

```math
T\sum_{d,e\in\mathcal R}\lambda_d\lambda_e\rho([d,e])+O(Y^6)=T/G+O(Y^6).
```

Indeed the weighted error per pair is at most $`(de)^2`$. Use $`\rho([d,e])=\rho(d)\rho(e)\sum_{a\mid(d,e)}1/w(a)`$, checked at each prime. Summing $`\lambda_d\rho(d)`$ over multiples of $`a`$ gives $`\mu(a)w(a)/G`$ by divisor inversion. Squaring and summing with coefficient $`1/w(a)`$ gives $`1/G`$.

Put $`Z=\lfloor\sqrt Y\rfloor`$, $`J=\sum_{u\le Z,(u,M)=1}1/u`$. Factoring off the part supported on primes dividing $`M`$ bounds the harmonic sum up to $`Z`$ by $`J\sqrt{f(M)}`$. In $`J^2`$ discard pairs with a prime square in either member or a common prime. Dividing out each offending factor bounds the discarded weight by

```math
3J^2\sum_{\ell\ {\rm odd\ prime}}\ell^{-2}
\le3J^2\left(1/9+\int_1^\infty(2u+1)^{-2}\,du\right)=5J^2/6.
```

Each remaining product $`m`$ contributes at most $`2^{\omega(m)}/m\le w(m)`$ and lies in $`\mathcal R`$. Hence $`G\gg\log^2 X/f(M)`$. The error $`Y^6`$ is absorbed since $`jk\le(1+\log X)^2`$.


**Collisions.** Expanding $`f`$ over squarefree divisors with coefficients $`\prod_{\ell\mid d}(f(\ell)-1)`$ gives $`\sum_{e\le V}f(e)\ll V`$ since $`\prod_\ell(1+(f(\ell)-1)/\ell)`$ converges. Thus $`\sum_{j\le V}f(j)/j\ll\log(2V)`$. Write $`b=ge`$ and use $`f(M)\le f(2)f(j)f(k)f(|e|)`$ since $`g\mid j`$. Summing over $`0<|e|\le2H/g`$ cancels $`g`$ in the pair bound up to a factor $`O(H)`$. Summing over $`j,k`$ and allowing $`O(H)`$ sizes seeing each pair gives

```math
O\left(X(H\log H/\log X)^2\right)
```

for both the number of sizes with multiple marks and their total mark incidences, since $`v\le v(v-1)`$ for $`v\ge2`$.

**Main count.** With no possible saving every support costs its row's full LCM, so the minimum defect is zero. Discard marks of multiplier 1 or 2 at cost $`O(XH/\log X)`$ by the prime number theorem. Outside the exceptions and collisions, for a sole mark with $`j\ge3`$, any saving requires $`x=t-s`$ and $`(j-1)s\le2h`$. Thus $`\lfloor t/2\rfloor-n\ge\lfloor j/2\rfloor`$, giving $`t-2n\ge j`$ by parity. If $`t-2n>H`$, then $`t-2n\le H-1+H/(j-1)`$. This costs $`O(1+H/j)`$ sizes per mark, hence $`O(XH/\log X)`$ in all by summing over $`O(X/(j\log X))`$ marks for each multiplier. All remaining positive cases obey the isolation lemma.

Count incidences with $`3\le j\le H`$, $`j\le jp-2n\le H`$ and $`H^\alpha\le\lfloor(j-1)/2\rfloor\le H^\beta`$. Each mark gives $`(H-j)/2+O(1)`$ sizes away from the two endpoints of the dyadic interval. The total boundary discrepancy is $`O(H^3)`$ by counting possible positions, multipliers and sizes. The ordinary prime number theorem uniformly gives

```math
\pi(4X/j)-\pi(2X/j)=(2+o(1))X/(j\log X)
```

because $`X/H\to\infty`$ and $`\log H=o(\log X)`$. The reciprocal sum over the indicated multipliers is $`(\beta-\alpha)\log H+O(1)`$ by harmonic summation, since the endpoints are within constant factors of $`H^\alpha,H^\beta`$. Subtracting $`j`$ in the length costs $`O(XH/\log X)`$. Exceptional powers cost at most $`O(H+1)`$ incidences per exceptional size. The collision bound controls all excess incidences. Consequently the count coming from the isolated family, and separately the desired count, equal

```math
(\beta-\alpha+o(1))\frac{XH\log H}{\log X}
+O\left(\frac{XH}{\log X}+X\left(\frac{H\log H}{\log X}\right)^2+X^{1/2+o(1)}\right).
```

Under the little-oh hypothesis the three error terms divided by $`XH\log H/\log X`$ are respectively $`O(1/\log H)`$, $`O(H\log H/\log X)`$ and $`X^{-1/2+o(1)}`$. This proves the asymptotic. At the stated fixed small $`c`$ and $`(\alpha,\beta)=(1/2,1)`$ the main term is $`(c/2+o(1))X`$ and the collision error is $`O(c^2 X)`$ with an absolute constant. Choose $`c`$ so small that the collision bound is at most $`cX/4`$. In the surviving isolated family, a global winner inside the window must attain the window minimum. The no-tie argument then forces every optimal support into that row, giving $`\delta(n)=\delta_H(n)\ge\sqrt H`$. Otherwise every global winner lies beyond the window. This proves Theorem 2.

## 6. Sources and limits

1. Felix Huber, [Extremal Least Common Multiples in Rows of Pascal's Triangle](https://arxiv.org/pdf/2609.23024), arXiv:2609.23024v2, 1 October 2026. We use Theorem 1.3 for the global tie argument. The other external asymptotic input is the ordinary prime number theorem, also given in stronger form in [1, (2.6)].
2. [OEIS A399069](https://oeis.org/A399069) records the minimum LCM. We did not use its data to infer defects.

**Source checks.** We checked the definitions, the statement of Theorem 1.3 and the question in §8 against the main arXiv PDF. The earlier draft reported searches of arXiv, OEIS, web and scholarly indices, public code repositories and pull requests. We did not repeat the full literature search, access the direct OEIS page successfully, read the supplementary archive or complete citation lists, or independently reprove the localization theorem. The finite results use no downloaded data.

**Computational scope.** The [checks](run_checks.sh) regenerate and compare the 30,000 rows of the table, the three capped searches and the controls. A separate full sweep with compiler flags `-fsanitize=signed-integer-overflow -fno-sanitize-recover=signed-integer-overflow` reproduced the table byte for byte. The standard script checks the count of winning rows at 18,829. The programs share mathematical reductions. Direct subset enumeration covers sizes through 10. We did not independently reimplement the full search for this revision or enumerate all tied rows at every size.

**Computed window tests.** The [local checks](output/local.txt) enumerate $`X\le n<2X`$ at $`X=1000,5000`$ and $`H=5,9,14`$. They use the finite inequalities of §4, a closed mark interval and each row's actual budget. With proper powers excluded throughout $`[2n,2n+2H]`$, the counts in order of increasing $`H`$ are $`(4,0,0)`$ and $`(38,1,0)`$. All 43 cases agree with the predicted cost, defect and unique window row by mask enumeration. Using only $`[2n,t-1]`$ gives one additional agreement at $`n=9380,H=5`$. The sole mark is $`18764=4\cdot4691`$, but $`137^2=18769`$ lies in the longer interval. The winner has $`x=18763`$ and defect one. A separate filter dropping the right endpoint of the mark interval and using $`\lfloor H/2\rfloor`$ throughout gives 58 candidates before the proper-power test.

At $`n=1158,H=5`$ the window defect is one, yet the unrestricted defect is zero at $`x=2332`$. Here $`2n+2H=2\cdot1163`$ is another mark. At $`n=5025,H=5`$ both defects are two. The controls also check the sieve quadratic form at $`Y=10,30,80`$ and $`M=2,6,70,210`$ and reject unsigned weights when nontrivial. These tests do not estimate the asymptotic error. It remains open whether $`\delta(n)`$ is unbounded and how often it is positive asymptotically.

## Changes

- 2026-12-27 (version 1). Corrected the inclusive interval in §3 to $`[12590,12600]`$. Its former endpoint 12601 survives. Added explicit checks of the endpoint and all 65 exclusions.
- Widened the prime square before multiplication in the row scan. For example, $`46349^2=2148229801>2^{31}-1`$ at $`x=46351`$. Recomputed the unrestricted and capped results and updated the checksums.
- Distinguished the 43 cases with both full exclusions from the 44 with the shorter proper-power test. Proved the shorter condition sufficient for the window comparison, retained the extra case as a control and stated the finite size conditions explicitly. Theorem 1 still covers all rows through size 30,000. Theorem 2 gives the window law and the unrestricted alternative.
