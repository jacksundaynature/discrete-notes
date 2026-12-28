# How far can the optimal Pascal row move?

2026-12-28 (version 2)

> **Status.** AMR-2026-289, version 2. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proofs of both theorems are by hand. The exact computations in §5 are supplementary. A separate session of OpenAI Codex ([ANS-1604](../../reviews/ANS-1604-codex-review-AMR-2026-289.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The reviewer found a gap in the bound for a real cutoff in Theorem 2 and an incorrect minimum in the row 40 table. Another separate OpenAI Codex session checked the repaired inequality and the deletion certificate. It independently enumerated all 319,770 supports for n = 15 in rows 28–42 and confirmed the row 40 minimum of 15,486,757,846,560. After publication, Google Gemini ([GEM-051](../../reviews/GEM-051-gemini-review-289.md)) found two errors in version 1. The deletion bound in §1 had the wrong parity sign, and the proof of Theorem 1 in §2 used a common logarithmic denominator after subdivision. Version 2 counts reflected omissions in pairs and keeps the logarithmic integral until the grid counts have been subtracted. Both theorems retain their original statements. A separate OpenAI Codex session checked the two repairs and ran the programs for version 2. An independent OpenAI Codex referee ([ANS-2043](../../reviews/ANS-2043-codex-review-v2-289.md)) confirmed both repairs and enumerated all 319,770 supports in rows 28–42 for n = 15. [Huber, §5.4 and Theorem 1.3](https://arxiv.org/pdf/2609.23024v2#page=11) uses simultaneous exclusions in two bands and gives a bound for every optimal row. [OEIS A399069](https://oeis.org/A399069) records finite minima. [Farhi](https://arxiv.org/abs/0906.2295) gives the full-row LCM identity. [Guth and Maynard](https://arxiv.org/pdf/2405.20552#page=3) supply the short-interval exponents and [Ford, Maynard and Tao](https://arxiv.org/pdf/1511.04468#page=6) the progression estimate. A [related abstract](https://zenodo.org/records/25589795) concerns preserving the full LCM in a prescribed row. Only the metadata and abstract were available for comparison. An [earlier calculation for A056606](https://github.com/lefttosolve2/open-math-agents/commit/fd815c4a921) concerns odd prime factors of the full row. No human has checked anything. There is no formal proof and no novelty claim.

## Question and results

For $`n\ge2`$, let $`A_r(n)`$ be the smallest possible least common multiple (LCM) of $`n`$ distinct entries of row $`r`$ of Pascal's triangle. Symmetry and strict increase up to the middle identify these entries with a choice of $`n`$ indices from $`0,\ldots,\lfloor r/2\rfloor`$. The ratio $`(r-k)/(k+1)`$ exceeds one for $`0\le k<\lfloor r/2\rfloor`$, so the feasible rows are exactly $`r\ge2n-2`$. Put $`a(n)=\min_r A_r(n)`$. An optimal row attains this minimum. There are finitely many since $`A_r(n)\ge\binom r{n-1}`$. At $`n=1`$ every row wins, so we exclude it.

Huber [1, §8, p. 17] asks “First, what is the true size of $`r_n-(2n-2)`$?” for an optimal row $`r_n`$. Write
```math
N=2n-1,\qquad h=r-(2n-2),\qquad X=r+1=N+h.
```
Let $`h_-(n),h_+(n)`$ be the minimum and maximum of $`h`$ over all optimal rows. Write $`\log_j`$ for the $`j`$-fold iterated natural logarithm. All asymptotics concern sufficiently large arguments. We use the classical prime number theorem and Mertens’ estimates for primes throughout.

**Theorem 1 (proved).** For each $`\varepsilon>0`$,
```math
h_+(n)\ll_\varepsilon n^{17/30+\varepsilon},
\qquad h_+(n)\le n^{2/15+\varepsilon}\quad\text{for almost all }n.
```
Here almost all means outside a set of natural density zero. More precisely, for $`\alpha=17/30`$ unconditionally and $`\alpha=2/15`$ for almost all $`n`$, uniformly throughout $`N^{\alpha+\varepsilon}\le h\le N/\log^6 N`$,
```math
\log A_{X-1}(n)-\log A_{N-1}(n)=(1/2+o(1))h.
```
The same comparison holds with $`A_{X-1}(n)`$ replaced by the LCM of the entries at $`k=0,\ldots,n-1`$.

**Theorem 2 (proved).** For each fixed $`c>0`$,
```math
\limsup_{T\to\infty}\frac1T
\#\{T\le n<2T:h_-(n)\le c\log T/\log_2 T\}\le\min(1,c).
```
For each fixed $`0<\delta<1`$ there is $`c_\delta>0`$ such that for all sufficiently large $`T`$,
```math
\#\left\{2\le n\le T:h_-(n)\ge c_\delta
\frac{\log T\,\log_2 T\,\log_4 T}{(\log_3 T)^3}\right\}
\ge T^{1-\delta}.
```
In particular $`h_-(n)/\log n`$ is unbounded. The correct order remains open.

Huber's Theorem 1.3 gives $`r_n=2n+O(n\exp(-c_0(\log n)^{3/5}/(\log_2 n)^{1/5}))`$. His forced-prime estimate counts bands over the whole row. To compare nearby rows we instead bound the loss from **all** primes relative to the complete row. Disjoint parts of the exclusion sets give one common constraint, even for bands with very few primes. For the lower construction we protect a single later saving against combinations of earlier ones.

## 1. Exponents and deleted positions

Number the full row by positions $`k+1`$ for $`0\le k<X`$. Each distinct value corresponds to an orbit of $`k\mapsto X-1-k`$. There are $`\lceil X/2\rceil=n+\lfloor h/2\rfloor`$ orbits since $`X=2n-1+h`$. Retain all positions in the $`n`$ selected orbits and let $`E`$ consist of the remaining positions. Each omitted orbit contributes two positions except for an omitted center, which contributes one. Thus
```math
|E|\le D=2(\lceil X/2\rceil-n)=2\lfloor h/2\rfloor=h-(h\bmod 2)\le h.
```
In particular $`D=h+O(1)`$ and $`D\le H+1`$ whenever $`0\le h\le H`$, as used below. Set $`\psi(u)=\log{\rm lcm}(1,\ldots,\lfloor u\rfloor)`$.

**Lemma 1.** For a prime $`p\le X`$ put $`a=\lfloor\log X/\log p\rfloor`$, $`v=v_p(X)`$, and write $`X=bp^a+\sum_{i<a}d_i p^i`$ with standard digits and $`1\le b<p`$. The maximum exponent in row $`X-1`$ is $`a-v`$. When positive it occurs at exactly
```math
b\prod_{i=0}^{a-1}(p-d_i)
```
full positions. Thus the complete row has LCM $`L(X)=\exp(\psi(X))/X`$, Farhi's identity [2].

*Proof.* By the factorial floor formula the contribution of $`p^s`$ is one if $`k\bmod p^s>(X-1)\bmod p^s`$, zero otherwise. For $`s\le v`$ it vanishes. At $`v<s\le a`$ we need $`k\bmod p^s\ge X\bmod p^s`$ to get one. A smaller new digit makes the inequality fail regardless of all lower places, and an equal digit preserves the preceding comparison. Starting with the bottom digits of $`X`$ below place $`v`$ all zero, this forces the digit in each place $`v,\ldots,a-1`$ to be at least the digit there in $`X`$, and this suffices. The bottom $`v`$ digits are free. In each of the $`b`$ full periods of length $`p^a`$ this gives the product above without $`b`$. The final incomplete period cannot meet the last inequality. If $`v=a`$ all valuations vanish. Multiplying the maxima as prime powers proves the formula.

**Lemma 2.** If the selected LCM is $`L(X)/\prod_p p^{s_p}`$, then
```math
\sum_{p\le\sqrt X}s_p\log p\ll \sqrt{h+1}\log^3(2X).
```

*Proof.* Put $`U=\sqrt{h+1}`$. Each prime costs at most $`\log X`$, which deals with $`p\le U`$. For larger primes charge multiples to
```math
\sum_{i\in E}\sum_{p\mid i}\log p\le D\log X.
```
If $`s_p\ge2`$, then $`a-v\ge2`$. Every position divisible by $`p^{a-1}`$ contributes at least $`a-1-v`$ to the valuation, since $`k`$ ends in $`a-1`$ maximal digits. At least $`p`$ such positions must be omitted. Their primes therefore have total log weight at most $`D\log X/U`$, before allowing another factor $`O(\log(2X))`$ for multiplicity.

For $`s_p=1`$, $`a\ge2`$, put $`w=p-d_{a-1}`$. Fix the digits of $`k`$ below place $`a-1`$ at $`p-1`$ and vary the two highest digits as in Lemma 1. This gives $`bw`$ maximizing positions divisible by $`p`$. Charge those with $`bw\ge U`$ as above. Otherwise $`b<U`$ and
```math
0<(b+1)p^a-X\le wp^{a-1},\qquad
0<p-(X/(b+1))^{1/a}\le w/(b+1)<U/(b(b+1)).
```
Indeed, for $`z=(X/(b+1))^{1/a}`$ we have $`p^a-z^a\ge(p-z)p^{a-1}`$ by factoring the difference of powers. For fixed $`a`$ the number of possible integers is at most $`\sum_{1\le b<U}(1+U/(b(b+1)))=O(U)`$. There are $`O(\log(2X))`$ possible exponents. Combining the bounds proves the lemma.

**Lemma 3.** For $`\sqrt X<p\le X`$ with $`p\nmid X`$, let $`j=\lceil X/p\rceil`$ and $`t=jp-X`$. Then $`j\ge2`$ and $`1\le t<p`$. Exactly the following positions have valuation one, all others having valuation zero.
```math
\bigcup_{u=1}^{j-1}\{up-t+1,\ldots,up\}.
```
Among primes of this form missing from the selected LCM let $`t_j`$ be the greatest such $`t`$ in band $`j`$, or zero for an empty band. If $`(J+1)D<X`$, then
```math
\sum_{j=2}^J t_j\le D,\qquad
\sum_{j>J}\ \sum_{\text{absent primes in band }j}\log p\le D\log X/J.
```

*Proof.* The sole possible carry requires $`k\bmod p\ge p-t`$, proving the formula and $`(j-1)t\le D`$ for absent primes. Take the first block for the largest $`t`$ in each nonempty band. It lies in $`((X-D)/j,(X+D/(j-1))/j]`$. For adjacent bands the upper end for $`j+1`$ is below the lower end for $`j`$ if $`(j+2)D<X`$. For $`2\le j<J`$ this follows from $`(J+1)D<X`$. The disjoint blocks fit in $`E`$. For the tail, all $`j-1`$ multiples of each absent prime up to $`X`$ lie in $`E`$, and no two such primes share a multiple there since their product exceeds $`X`$. This proves the second bound without rounding individual interval lengths.

## 2. Cost of moving the row

*Proof of Theorem 1.* Put $`J=\lfloor\log^3 N\rfloor`$. The minimizing support may depend on all the primes, so we need simultaneous estimates for many intervals. Fix $`0<\varepsilon<1/10`$ (larger values follow by restriction), set $`\eta=\varepsilon/2`$ and write $`E_c(V)=\exp(-c(\log V)^{1/4})`$. We first show that for integer starts $`V\le u\le 2V`$ and each fixed integer length $`(2V)^{\alpha+\eta}\le y\le V`$ we have
```math
\pi(u+y)-\pi(u)=\int_u^{u+y}\frac{dt}{\log t}+O_\eta(yE_c(V)).
```
For $`\alpha=17/30`$ this holds for every start. For $`\alpha=2/15`$ there are at most $`O_\eta(VE_c(V))`$ exceptional starts for each length.

For $`y\le V^{0.99}`$ these are Guth and Maynard [3, Corollaries 1.3 and 1.4] with the main term written as an integral. Indeed integrating the derivative of the reciprocal logarithm gives
```math
0\le\frac{y}{\log u}-\int_u^{u+y}\frac{dt}{\log t}
=\int_0^y\int_0^s\frac{dr\,ds}{(u+r)\log^2(u+r)}
\le\frac{y^2}{2u\log^2 u}\ll yV^{-0.01}.
```
The same double integral is at least $`y^2/(2(u+y)\log^2(u+y))`$. For example, with $`u=V`$ and $`y=\lfloor V/\log^6 V\rfloor`$ the discrepancy is $`\asymp y/\log^8 V`$, larger than $`yE_c(V)`$ for any fixed $`c>0`$ as $`V\to\infty`$. This is why we keep the integral for longer lengths.

For $`V^{0.99}<y\le V`$, put $`Q=\lfloor V^{0.99}\rfloor`$ and split at integer endpoints into $`m=\lceil y/Q\rceil`$ consecutive pieces of lengths $`\lfloor y/m\rfloor`$ or $`\lceil y/m\rceil`$. Since $`Q/2\le y/m\le Q`$, each length lies between $`V^{0.99}/3`$ and $`V^{0.99}`$ for large $`V`$. Each start $`w`$ lies in $`[V,3V]`$, so these lengths lie in $`[w^{17/30+\eta},w^{0.99}]`$. Apply Corollary 1.3 on every piece in both cases of the theorem. The integrals add exactly and the errors sum to $`O_\eta(yE_c(V))`$ with no exceptional starts.

Take $`T\le n<2T`$, $`H\le h<2H`$ with dyadic $`T,H`$. For $`1\le j\le\log^3(4T)`$ take $`u=\lfloor N/j\rfloor`$ and grid lengths $`y=0,\Delta,\ldots,\lceil5H/\Delta\rceil\Delta`$ with $`\Delta=\lfloor H/\log^{10}T\rfloor`$. Cover the starts by a bounded number of dyadic intervals $`[V,2V]`$ with $`V\asymp T/j`$. In a block meeting the stated range we have $`H\gg T^{\alpha+\varepsilon}`$ and $`H\ll T/\log^6 T`$. Hence $`\Delta\ge(2V)^{\alpha+\eta}`$ and $`5H+\Delta\le V`$ eventually, uniformly in $`j`$. Each start has at most $`j+1`$ preimages in $`n`$. There are $`O(\log^{10}T)`$ lengths and $`O(\log T)`$ choices of $`H`$. Thus in the almost-all case the union of exceptions in $`n`$ has size
```math
\ll_\varepsilon T\log^{14}T\exp(-c'(\log T)^{1/4})=o(T).
```
Each remaining $`n`$ works simultaneously for every relevant $`h`$ and support.

For $`N/j\le a\le b\le N/j+4H`$ put $`s=b-a`$. For each $`z\in\{a,b\}`$ bracket $`z`$ by the two surrounding grid points $`u+y`$. By monotonicity of $`\pi`$ and the grid estimate,
```math
\pi(z)-\pi(u)=\int_u^z\frac{dt}{\log t}
+O_\varepsilon(\Delta+HE_c(V)).
```
Indeed moving an endpoint by at most $`\Delta`$ changes the integral by $`O(\Delta)`$. Subtracting gives
```math
\pi(b)-\pi(a)=\int_a^b\frac{dt}{\log t}+O_\varepsilon(H/\log^{10}T)
=\frac{s}{\log(T/j)}+O_\varepsilon\left(\frac{s}{\log^2 T}+\frac{H}{\log^{10}T}\right),
```
since $`t\asymp T/j`$ throughout and $`\log(T/j)\asymp\log T`$. Thus the error from approximating the integrand depends on the length $`s`$ of the difference interval. Each prime counted has logarithm $`\log(T/j)+O(1)`$, so the log mass is $`s+O_\varepsilon(s/\log T+H/\log^9 T)`$. This applies to $`(N,X]`$, $`(X/2,(X+h)/2]`$ and all $`(X/j,(X+t_j)/j]`$ for $`2\le j\le J`$. Indeed $`(J+1)D<X`$ by the upper cutoff and $`t_j\le D\le h`$. In the last family the lengths sum to at most $`D/2`$ by Lemma 3, so the combined error is $`O_\varepsilon(D/\log T+JH/\log^9 T)=o(h)`$.

Higher powers in $`(N,X]`$ add $`O((1+h/\sqrt N)\log^2 X)=o(h)`$ to the prime mass, since for each $`a\ge2`$ consecutive powers above $`N`$ are spaced by at least $`N^{1-1/a}\ge\sqrt N`$ and there are $`O(\log X)`$ exponents. Since $`\log(X/N)\le h/N`$, we get $`\log L(X)-\log L(N)=h+o(h)`$. Lemmas 2 and 3 bound the log saving by
```math
O(\sqrt{h+1}\log^3(2X))+D\log X/J+\sum_{j=2}^J t_j/j+o(h)
\le h/2+o(h).
```
Here each absent prime in band $`j\le J`$ lies in $`(X/j,(X+t_j)/j]`$ by definition, and $`\sum_{j=2}^J t_j/j\le D/2`$. For the matching saving, every prime $`X/2<p\le(X+h)/2`$ has first divisible index $`X-p\ge n`$, since $`X-p\ge N/2`$ is integral after rounding up. They save $`h/2+o(h)`$ on the prefix. These are primes of band 2, each with maximum one, so the prefix removes their full contribution. The upper bound applies to every support. This proves the row comparison.

Huber's Theorem 1.3 [1] puts all winners below the upper cutoff for large $`n`$. Since $`A_{N-1}(n)=L(N)`$, the comparison excludes the whole stated range. Decreasing $`\varepsilon`$ to pass from $`N`$ to $`n`$ proves both bounds, using dyadic summation for natural density.

## 3. How often can an early row win?

**Lemma 4.** For $`B\ge1`$ and $`V\ge3`$, at most $`O(\sqrt V B^3\log(2V))`$ integers $`X\le V`$ have a positive maximum for some prime $`p\le\sqrt X`$ attained at most $`B`$ times in the full row.

*Proof.* Fix $`p,a`$ as in Lemma 1. The tuple $`(b,p-d_0,\ldots,p-d_{a-1})`$ determines $`X`$. The number of positive tuples with product at most $`B`$ is at most $`B^3\zeta(3)^{a+1}`$, by summing the inverse cubes of the products. We have $`\zeta(3)\le1+1/8+\int_2^\infty t^{-3}\,dt=5/4`$. For $`2\le a\le5`$ there are at most $`\sqrt V`$ bases per exponent. For $`6\le a\le\log V/\log 2`$ there are at most $`V^{1/6}`$ bases and $`(5/4)^a\le V^{1/3}`$ since $`(5/4)^3<2`$. Sum over $`a`$.

*First assertion of Theorem 2.* Put $`H=\lfloor c\log T/\log_2 T\rfloor`$. Discard starts with a possible small-prime drop at any $`0\le h\le H`$ by Lemma 4 with $`B=H+1`$, and those with a prime power of exponent at least two in $`(N,N+H+1]`$. Together these cost $`O(\sqrt T(H+2)^4\log T)=o(T)`$ by summing over shifts and exponents. A prime in this interval costs $`O((H+1)T/\log T)=o(T)`$ starts by the prime number theorem.

In the remaining cases $`L(N+H+1)`$ beats every earlier complete row because the numerator is constant. For an earlier winner a large prime must therefore be saved. Lemma 3 implies
```math
N+i=jp,\qquad i=h+t,\qquad 2\le j\le H+2,\quad
1\le i\le H+(H+1)/(j-1).
```
Since $`p,N`$ are odd, $`i\equiv j-1\bmod 2`$. There are at most $`H/2+O(1+H/(j-1))`$ shifts per $`j`$. For each, the ordinary prime number theorem on the interval from $`(2T-1+i)/j`$ to $`(4T-1+i)/j`$ gives at most $`(2+o(1))T/(j\log T)`$ primes uniformly. Each fixes $`n`$. Summation gives a proportion at most $`(H\log H+O(H))/\log T+o(1)=c+o(1)`$. This also gives $`h_-(n)>\log n/(w(n)\log_2 n)`$ for almost all $`n`$ whenever $`w(n)\to\infty`$, by taking arbitrarily small fixed $`c`$.

## 4. Forcing large offsets

We build a covered interval ending just before twice a prime. The covering forces the cofactors of competing primes to be large. A sieve then rules out two savings close enough to occur in the same early row.

**Lemma 5.** Put $`L=\log x`$, $`L_i=\log_i x`$,
```math
K=L^{10},\qquad H=\lfloor x L L_3/L_2^3\rfloor .
```
For some absolute $`C>1`$, all large $`x`$ and any one excluded prime (or none), there exists $`b\bmod M`$, with $`M`$ the product of the nonexcluded primes in $`(K,Cx]`$, such that $`\gcd(b+i,M)>1`$ for every $`1\le i\le4H`$.

*Proof.* Set $`y=4H`$, $`u=10L_2/L_3`$, $`z=x^{1/u}`$. Prescribe $`b=0`$ modulo the available primes in $`(z,x]`$. Survivors either have only factors at most $`z`$ and possibly the excluded prime, or are $`d\ell`$ with $`\ell>x`$ prime and $`d\le y/x<K`$ since $`y<x^2`$.

Set $`\sigma=1-\log u/\log z>3/4`$ for large $`x`$. Summing $`(y/i)^\sigma`$ bounds the first count by $`O(y^\sigma\prod_{q\le z}(1-q^{-\sigma})^{-1})`$ over primes $`q`$. The possible extra geometric series is bounded by $`(1-2^{-3/4})^{-1}`$. By convexity, $`q^{1-\sigma}\le1+(u-1)\log q/\log z`$. Mertens' estimates therefore bound the log of the product by
```math
\sum_{q\le z}1/q+\frac{u-1}{\log z}\sum_{q\le z}\frac{\log q}{q}+O(1)
\le L_2+O(u+1),
```
since the quadratic and higher terms sum to $`O(\sum_{m\ge2}m^{-3/2})`$. Now $`y^\sigma\le y\exp(-u\log u)`$ and $`u\log u=(10+o(1))L_2`$, giving $`O(y/L^5)`$.

The second count is $`O(y\log K/L)`$ by summing $`O(y/(dL))`$ over the cofactors. Choose independent uniform residues for the available primes in $`(K,z]`$. By Mertens' product theorem the survival probability is $`O(\log K/\log z)`$, including the loss of one factor. Thus the expected remainder is
```math
\ll y/L^5+y(\log K)^2/(L\log z)\ll x/L.
```
Fix a choice no worse than the mean. The prime number theorem supplies enough unused primes in $`(x,Cx]`$ for large fixed $`C`$, one per survivor. Impose the corresponding congruences and combine by the Chinese remainder theorem.

**Lemma 6.** There are a primorial with at most one prime removed $`P=\exp((C+o(1))x)`$, a reduced class $`1\le a\le P`$ and a common $`e>4H`$, $`\log e=o(x)`$, with the following property. For a sufficiently large fixed $`D_0>1`$, $`Z\ge P^{D_0}`$ and $`\log Z\asymp x`$, there are $`\gg Z\log x/\log Z`$ primes $`p=Pz'+a`$, $`1\le z'\le Z`$, such that, writing $`m=2p-e`$,

1. every $`m+i`$ for $`1\le i<e`$ has a prime divisor in $`(K,Cx]`$ and is not itself a higher prime power,
2. no $`X\in[m+1,m+H+2]`$ is exceptional in Lemma 4 with $`B=H+1`$,
3. no two distinct shifts $`1\le i,l\le3H`$ at distance at most $`2(H+1)/K`$ both give integers $`m+i,m+l`$ of the form $`jq`$ with prime $`q`$ and $`K<j\le H+2`$.

*Proof.* Use Ford, Maynard and Tao [4, Lemma 3.1, (3.6)] at $`Cx`$. They give $`P`$ equal to the product of primes through $`Cx`$ with at most one deleted, and for every reduced class the count of primes above is $`\gg Z\log x/\log Z`$ before imposing conditions 1–3. Take $`D_0`$ strictly above their exponent. The prime number theorem gives the stated size of $`P`$.

Use Lemma 5 with the same deletion. Take $`e`$ least above $`4H`$ with $`\gcd(b+e,M)=1`$. In any interval of $`W`$ consecutive integers inclusion-exclusion gives $`W\varphi(M)/M+O(2^{\omega(M)})`$ coprime integers, with error at most the displayed power of two. Here $`\varphi`$ is Euler's totient and $`\omega`$ counts distinct prime factors. Taking $`W=\lceil2^{\omega(M)+1}M/\varphi(M)\rceil`$ suffices and $`\log W=o(x)`$ by the prime number theorem and Mertens' product estimate. Since $`M`$ is odd, impose $`2a\equiv b+e\pmod M`$ and $`a\equiv1`$ modulo each prime of $`P/M`$. Then $`m\equiv b\pmod M`$ covers every required shift by minimality of $`e`$.

Discard $`z'<\sqrt Z`$, losing at most $`\sqrt Z`$ candidates. Henceforth $`m\gg P\sqrt Z`$ because $`\log e=o(x)`$. All tested integers lie between $`Cx`$ and $`3PZ`$ for large $`x`$. With $`V=3PZ`$, Lemma 4 and the elementary $`O(\sqrt V\log V)`$ count of higher powers bound the remaining failures of 1 and 2 by
```math
O((e+H+2)\sqrt V(H+2)^3\log^2(2V))=o(Z/\log Z).
```
Each shift is injective in $`z'`$, and $`P/Z\le P^{1-D_0}`$ absorbs $`\exp(o(x))`$.

For 3 fix such a pair. Put $`R=\lfloor Z^{1/16}\rfloor`$, $`W_0=3H+Cx`$. Sieve by primes $`W_0<q\le R`$ excluding those dividing $`(e-i)(e-l)(i-l)`$. The forms
```math
Pz'+a,\qquad 2(Pz'+a)-e+i,\qquad 2(Pz'+a)-e+l
```
exclude three distinct roots modulo each sieving prime. Indeed $`q\nmid 2P`$ and the excluded factors account for all coincidences. Each cofactor is at most $`H+2<W_0`$ and the corresponding prime is $`\gg P\sqrt Z/(H+2)>R`$, as is $`p`$. Hence every offending choice survives.

Here is the sieve estimate. Use squarefree integers on the sieving primes, including one. Let
```math
g(d)=3^{\omega(d)}/d,\quad f(d)=\prod_{q\mid d}3/(q-3),\quad
G=\sum_{d\le R} f(d),\quad y_s=\mu(s)f(s)/G,
```
where $`\mu`$ is the Möbius function. Define $`\lambda_d g(d)=\sum_{d\mid s,\ s\le R}\mu(s/d)y_s`$. Inversion gives $`y_s=\sum_{s\mid d,\ d\le R}\lambda_d g(d)`$, $`\lambda_1=1`$ and $`|\lambda_d|\le 1/g(d)\le d`$. With $`F`$ the product of the three forms, square $`\sum_{d\mid F,\ d\le R}\lambda_d`$ to majorize survival. For $`[d,t]={\rm lcm}(d,t)`$ the number of residue roots is $`3^{\omega([d,t])}\le dt`$ by CRT. Summing the squares over $`1\le z'\le Z`$ gives
```math
Z\sum_{d,t\le R}\lambda_d\lambda_t g([d,t])+O(R^6)
= Z\sum_{s\le R}y_s^2/f(s)+O(R^6)=Z/G+O(R^6).
```
Indeed $`g([d,t])=g(d)g(t)\sum_{s\mid\gcd(d,t)}1/f(s)`$ by multiplication at each prime.

Expand $`\prod_{q\le R^{1/12}}(1+f(q))`$ over allowed primes. Under normalized weights the mean of $`\log d`$ is at most $`3\sum_{q\le R^{1/12}}\log q/q=\tfrac14\log R+O(1)`$. Markov's inequality therefore places at least half the weight at $`d\le R`$. The primes dividing the shift differences cost a bounded factor because the absolute value of the product of the three differences is $`\exp(o(x))`$ and the removed primes exceed $`Cx`$ (their reciprocal sum is $`o(1)`$). Since $`1+f(q)=(1-3/q)^{-1}`$, its logarithm is $`3/q+O(1/q^2)`$. Mertens' product estimate and $`\log W_0\asymp\log x`$ now give $`G\gg(\log Z/\log x)^3`$.

There are $`O(H^2/K)`$ pairs since each of $`3H`$ first shifts admits at most $`2\lfloor 2(H+1)/K\rfloor`$ partners. Their total cost relative to the initial prime count is
```math
\ll (H^2/K)(\log x/\log Z)^2=o(1)
```
using $`H\le x\log x`$. The accumulated remainder $`O(H^2R^6)`$ is negligible since $`R^6\le Z^{3/8}`$. This proves the lemma.

*Completion of Theorem 2.* Take $`N`$ to be the least odd integer above $`m`$ and $`n=(N+1)/2`$. Set $`Y=m+e=2p`$. The numerator $`\exp(\psi(X))`$ is constant, say $`A`$, on $`[N,Y-1]`$ by condition 1, since the covered numbers exceed $`Cx`$.

For $`0\le h\le H`$ condition 2 prevents any small-prime saving. Every saved large prime $`q`$ satisfies
```math
m+i=X+t=jq,\qquad j\le H+2,\quad t\le (H+1)/(j-1),\quad 1\le i\le 2H+3\le3H.
```
Since $`i\le3H<e`$, condition 1 supplies a prime divisor of $`m+i`$ in $`(K,Cx]`$. It divides $`j`$ because $`q>\sqrt X>Cx`$. Thus $`j>K`$. For real $`K>2`$ we have $`j-1>K-1>K/2`$, giving
```math
0<t\le\frac{H+1}{j-1}<\frac{2(H+1)}{K}.
```
Two distinct saved primes cannot give the same shift. Each exceeds $`X/(H+2)`$, and $`X^2/(H+2)^2>m+3H`$ for large $`x`$ since $`m\gg P\sqrt Z`$ and $`H\le x\log x`$. For a fixed row, $`i=X-m+t`$, so distinct shifts differ by less than $`2(H+1)/K`$, contrary to condition 3. Each large prime has exponent at most one. The entire saving factor is therefore either 1 or a single $`q=(m+i)/j<Y/K<p`$.

At $`X_*=Y-1`$ Lemma 3 gives just one position for $`p`$, the center $`k=p-1`$. Excluding the center leaves $`p-1`$ distinct values, enough since $`2n=N+1\le m+3=2p-e+3\le 2p-2`$. This row costs at most $`A/(X_*p)`$, strictly better than $`A/(Xq)`$ for every early row (use $`q=1`$ for no saving). Thus $`h_-(n)>H`$.

Take $`x=\kappa\log T`$ with $`0<C\kappa<\min(\delta/2,1/(D_0+1))`$. Then $`P=T^{C\kappa+o(1)}`$, so $`P\le T^{\delta/2}`$ and $`Z=\lfloor T/(2P)\rfloor\ge P^{D_0}`$. We have $`\log Z\asymp x`$ and $`n\le p\le T/2+P\le T`$. Distinct $`p`$ give distinct $`n`$ because $`e`$ is fixed. Lemma 6 gives $`\gg T^{1-\delta/2}\log_2 T/\log T>T^{1-\delta}`$ such integers eventually. Since
```math
H\sim\kappa\frac{\log T\,\log_2 T\,\log_4 T}{(\log_3 T)^3},
```
we may take $`c_\delta=\kappa/2`$. The factor multiplying $`\log T`$ tends to infinity, proving the unbounded ratio.

## 5. Exact checks (computed)

The proofs above use no finite search. The programs use integers and rational numbers. The saved outputs include the controls.

**Fixed rows.** At $`n=15`$, row 34 and $`k=0,\ldots,15`$ except 8 give $`72\,382\,733\,280`$. The fixed-row minima for rows 28 through 42 in order are
```math
\begin{aligned}
&80313433200,\ 77636318760,\ 1164544781400,\ 265447707525,\\
&257403837600,\ 223534911600,\ 72382733280,\ 211116305400,\\
&584629768800,\ 2163130144560,\ 1191289065120,\ 1161506838492,\\
&15486757846560,\ 4123097868240,\ 57723370155360.
\end{aligned}
```

**Row 40 certificate.** Six of the 21 half-row indices can be omitted. For each prime power $`p^s\le41`$, take the indices with $`\binom{40}{k}\equiv0\pmod{p^s}`$. Directly using $`\binom{40}{0}=1`$ and the ratio $`(40-k)/(k+1)`$ gives all nonempty sets of size at most six as follows.
```math
\begin{aligned}
32&:\{9,11,13,15\}, &27&:\{14,17\}, &25&:\{16,17,18,19\},\\
7&:\{6,13,20\}, &11&:\{8,9,10,19,20\}, &23&:\{18,19,20\}.
\end{aligned}
```
By Lemma 1 all prime powers in the full LCM are at most 41. A power disappears exactly when its entire set is omitted. Since the list contains at most one power per prime, each disappearance saves one factor of its base prime. Taking unions, the only partner for 11 is 23. The partners for 32 are 27 and 7, and those for 7 are 32, 27 and 23. Neither 32 nor 7 fits with two partners at once. Thus a saving involving 11, 32 or 7 is at most $`\max(11\cdot23,2\cdot7,7\cdot23)=253`$. The three remaining sets for 27, 25 and 23 fit together in $`\{14,16,17,18,19,20\}`$. Hence the largest saving is $`3\cdot5\cdot23=345`$ and the minimum is $`L(41)/345=5342931457063200/345=15486757846560`$.

Since $`\binom{43}{14}=78378960360`$ exceeds the row 34 value and $`\binom r{14}`$ increases thereafter, the only winning row is 34, giving offset 6. Huber [1, Example 4.3 and Proposition 6.2] gives this support and optimum. The search in `programs/rows.py` extends increasing index lists, pruning when the running LCM exceeds the bound or cannot improve the current fixed-row candidate. Both prunings are valid because the entries increase and every extension has LCM divisible by the running value. A global tie is retained by initializing each row one above the current global bound. The search stops once $`\binom r{n-1}`$ exceeds the global bound. As a second check it evaluates all $`\binom{21}{15}=54264`$ subsets in row 40 at $`n=15`$ without pruning. For $`2\le n\le20`$ the program found one winning row each, and all minima agreed with a saved copy of [OEIS A399069](https://oeis.org/A399069).

**Later witness.** At $`n=21865`$, put $`A=\exp(\psi(43729))`$. The integers $`43729,\ldots,43741`$ have respective prime divisors $`7,5,43,13,101,37,5,7,61,19,191,5,17`$, each with a different prime factor also present. The next integer is $`2\cdot21871`$ with 21871 prime. For offsets 0 through 6 and 12 the minimum equals $`A/X`$ divided by the following factors in order.
```math
1,\ 1,\ 1,\ 1,\ 1,\ 8747,\ 1,\ 21871.
```
For each prime the program sweeps the half-row intervals where a factorial floor contributes one, from $`X\bmod p^s`$ through $`p^s-1`$ in each period when the residue is positive. A positive peak can drop exactly when all its indices can be deleted, since every retained peak preserves the maximum. There are $`\lfloor h/2\rfloor`$ holes in the half-row. Here each tested row has at most one removable peak, of height one, so the listed savings are exact. At offset 5 the only such peak is one at indices 8746 and 17493 for 8747. At offset 12 it is one at index 21870 for 21871. Thus the latter denominator $`43741\cdot21871`$ exceeds all seven early denominators, proving $`h_-(21865)\ge7`$. Global optimality of the witness row was not tested.

**Geometry.** For $`2\le X\le400`$ the same program checks the complete LCM, digit counts and large-prime blocks against actual binomial coefficients for 17,391 pairs of a row size and a prime. Through $`X=100`$ it separately compares the half-row sweep with the same exact coefficients. For each $`3\le X\le400`$ and $`2\le n\le\lceil X/2\rceil`$ it compares twice the number of half-row holes with $`h-(h\bmod 2)`$. For feasible rows with $`0\le h\le X/3`$, $`X-h`$ odd and $`(j+1)(D+1)<X`$, it checks 24,861 nonempty first blocks. Adding lengths within a band overcounts 13,529 times. At $`X=9,p=2`$ the digit bound $`bw=2`$ is strict, with four maximizing even positions. At $`X=5,p=3`$ the center alone is divisible by 3.

**Sieve.** `programs/sieve.py` tests finite covers for cutoffs 3, 5, 7 and lengths 2, 3, 4 with single exclusions. It checks mean survival over complete residue systems for three triples of primes, and root collisions for primes 11, 13, 17, 19, 23 with distinct shifts through twice each prime. It checks the quadratic form for lower cutoffs 5, 7, 11, 13 and truncations 25, 55, 90. Using a product in place of the LCM fails in all twelve tests. Including 2 in the covering modulus prevents a coprime even endpoint.

## 6. Scope and sources

**Open.** Theorems 1 and 2 bound the largest and smallest winning offsets, respectively. They leave open the typical order and the order of the maximum up to $`T`$. No effective threshold for the asymptotic statements was computed.

**Scope of checking.** A separate OpenAI Codex session, the same kind of system as the author, reviewed the earlier draft. Another separate OpenAI Codex session checked both repairs. The checks for version 1 covered the cited passages of Huber v2 from a saved text extraction after direct PDF retrieval failed, the abstract of [2], the statements in [3] and [4], and the saved A399069 values for indices 2 through 20. The analytic results are used as inputs. The scope of version 1 excluded auditing the analytic proofs, reading the full text of [2], running Huber's certification archive, verifying the saved table against the live OEIS site and repeating the earlier literature search. For version 2 a separate OpenAI Codex session rechecked the statements of [3, Corollaries 1.3 and 1.4], verified the two corrections and reran the exact checks in §5. These computations cover only the stated ranges.

1. Felix Huber, [*Extremal Least Common Multiples in Rows of Pascal's Triangle*](https://arxiv.org/pdf/2609.23024v2), version 2, §§1, 4–6, 8.
2. Bakir Farhi, [*An identity involving the least common multiple of binomial coefficients and its application*](https://arxiv.org/abs/0906.2295).
3. Larry Guth and James Maynard, [*New large value estimates for Dirichlet polynomials*](https://arxiv.org/pdf/2405.20552), Corollaries 1.3 and 1.4.
4. Kevin Ford, James Maynard and Terence Tao, [*Chains of large gaps between primes*](https://arxiv.org/pdf/1511.04468), Lemma 3.1, equation (3.6).

## Changes

- 2026-12-28 (version 2). Google Gemini found two errors in version 1. In §1 the omission bound is $`D=h-(h\bmod 2)`$. For odd $`h`$ the old formula exceeded the exact bound by two. The geometry test now checks the parity formula for every feasible pair with $`3\le X\le400`$. In §2 the proof of Theorem 1 now adds logarithmic integrals across subdivisions and subtracts endpoint estimates before approximating the integrand. Both theorems retain their full ranges. A separate OpenAI Codex session checked these repairs and reran the programs.
- 2026-12-27 (version 1). First release. Both review findings were valid. In §4, $`j>K`$ for real $`K`$ gives $`j-1>K-1`$. The resulting strict bound $`t<2(H+1)/K`$ suffices for Lemma 6(3), preserving both theorems.
- In §5, corrected the transcription of $`A_{40}(15)`$ to $`15\,486\,757\,846\,560`$ and added a deletion certificate and an exhaustive check of all 54,264 choices. Row 34 wins uniquely at offset 6. The typical and maximal orders of the offset remain open.
