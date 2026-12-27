# Minimum backgammon parking fibres

2026-12-27 (version 1)

> **Status.** AMR-2026-240, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The exhaustive search supplies the lower bound. The three-letter proof uses finite inequalities. The upper bound is analytic. A separate session of OpenAI Codex ([ANS-1288](../../reviews/ANS-1288-codex-review-AMR-2026-240.md)), the same kind of system as the author, reviewed an earlier draft. The reviewer reproduced the unrestricted search through 15. The draft review’s statement about persistent one-letter ties is wrong. The revision proves uniqueness from three cars. A further separate OpenAI Codex session checked the repairs to the tail arguments, bounds, certificate and conditioning. The full revision and added citations were not reviewed again. No human has checked anything. There is no formal proof and no novelty claim. The source tabulates through 10. PSOK reports both minimizers at 11 and the prefix recurrence. Codex and Filipp Zakharov give the labelled-board recurrence.

## Abstract

We give a partial answer to Question 5.1 of [1]. Exhaustive search gives the minimum and all minimizers through $`n=15`$. The two minimizers for each of $`6\le n\le11`$ give way to a unique minimizer at each of $`12,13,14,15`$. We prove
```math
m_n\ge 63220\cdot 2^{n-16}\quad(n\ge16),\qquad
\limsup_{n\to\infty}m_n^{1/n}
\le e\left(\frac{e^{-0.8985}+1/2}{0.9925}\right)^{0.0015}<e .
```
The lower bound uses the search. The upper bound is analytic. Among outcomes whose first $`n-3`$ entries increase, the unique minimizer for $`n\ge7`$ is $`4,5,\ldots,n,3,2,1`$. We give its size. For each fixed tail length $`b\ge2`$, every restricted minimizer eventually starts with the largest $`n-b`$ labels in increasing order, and a finite comparison determines the winning tails on each residue class. With one tail position, $`2,3,\ldots,n,1`$ is the unique restricted winner from three cars onward. The general unrestricted minimizers and the existence of a limiting growth rate remain open here.

## 1. Question and finite answers

Cars $`1,\ldots,n`$ arrive in order with preferences in $`[n]=\{1,\ldots,n\}`$. Each takes its preferred spot. A displaced occupant takes the least vacant spot on the whole street. Occupancy grows by one each time, so every list succeeds. The outcome $`\mathcal O_B`$ lists the final car labels in spot order. We write $`m_n`$ for the least number of lists yielding a single outcome and set $`m_0=1`$. These conventions agree with [1, §1.2, Proposition 1.5]. [Question 5.1, p. 27](https://arxiv.org/pdf/2611.29890v1#page=27) asks

> For $`\pi\in\mathfrak S_n`$, what is the minimum value of $`\lvert\mathcal O_B^{-1}(\pi)\rvert`$? Moreover, which outcomes achieve the minimum value?

**Computed.** All minimizing outcomes are given below. Rows 1–10 reproduce Table 1 of [1]. The minimum and both minimizers at 11 were also reported in [3]. Our search agrees with those data and continues through 15.

| Cars | Minimum | All outcomes attaining it |
|---:|---:|---|
| 1 | 1 | `1` |
| 2 | 2 | `1,2` · `2,1` |
| 3 | 4 | `2,1,3` · `2,3,1` · `3,2,1` |
| 4 | 8 | `3,2,1,4` · `3,2,4,1` |
| 5 | 17 | `4,3,2,1,5` · `4,3,2,5,1` · `4,3,5,2,1` |
| 6 | 36 | `4,3,5,2,1,6` · `4,3,5,2,6,1` |
| 7 | 75 | `5,4,6,3,2,1,7` · `5,4,6,3,2,7,1` |
| 8 | 160 | `6,5,4,7,3,2,1,8` · `6,5,4,7,3,2,8,1` |
| 9 | 351 | `6,5,4,8,7,3,2,1,9` · `6,5,4,8,7,3,2,9,1` |
| 10 | 726 | `7,6,5,9,8,4,3,2,1,10` · `7,6,5,9,8,4,3,2,10,1` |
| 11 | 1600 | `8,7,6,10,9,5,4,3,2,1,11` · `8,7,6,10,9,5,4,3,2,11,1` [3] |
| 12 | 3365 | `8,7,6,10,9,5,4,11,3,12,2,1` |
| 13 | 7326 | `9,8,7,11,10,6,5,4,12,3,13,2,1` |
| 14 | 15731 | `9,8,7,11,10,6,5,13,12,2,14,4,3,1` |
| 15 | 33817 | `10,9,8,12,11,7,6,5,14,13,2,15,4,3,1` |

Swapping the last two spots preserves the count when one contains $`n`$. Indeed, for either ordering of $`x,n`$ after a word $`u`$, reversing the last arrival leaves exactly the successive prefixes of $`ux`$, including the empty and full prefixes, as explained below. At twelve the largest car is in spot ten. Moving it to either of the last two spots in the same relative order of the other cars gives 3396. Swapping the final 2 and 1 of the winner gives 3421.

## 2. Reversing an arrival

After $`m`$ arrivals prescribe a street with occupied prefix $`w`$ of length $`k`$ and a vacancy immediately after it if there are further spots. Fix any **one** placement of the other cars beyond that vacancy. The history count $`F_m(w)`$ is independent of this placement and of any extra vacancies. We use $`F_0(\varnothing)=1`$.

The last-arrival recurrence for a labeled board with vacancies appears in [4]. The reduction to the word before the first vacancy, with both cases of the recurrence below, appears in [3, Lemma 1]. We give the argument here to fix notation for the minimization.

For each $`1\le j\le k`$ keep the first $`j-1`$ letters. If they include $`m`$, replace it there by $`w_j`$. Call this word $`P_j`$. Then
```math
F_m(w)=\sum_{j=1}^k F_{m-1}(P_j)
  +{\bf1}_{m\notin w}F_{m-1}(w),
```
where the last term is evaluated only when enabled. Car $`m`$ preferred its final position. If spot $`j`$ was the first vacancy, either $`m`$ filled it directly or the occupant now there came from the position of $`m`$. Restoring that occupant and vacating $`j`$ gives the stated predecessor. An exterior position could have become occupied at this step only by direct arrival there, since the final vacancy farther left was free throughout. This accounts for the extra term. Each choice gives one predecessor with its exterior fixed, and the forward step recovers the state. Induction proves the assertion, including $`F_m(\varnothing)=1`$. For a full outcome this counts its fibre.

Standardizing the labels of $`w`$ and embedding the smaller histories gives $`F_m(w)\ge m_k`$. The other cars arrive directly at their exterior targets. Before each of the $`k`$ selected arrivals a prefix spot is still vacant, so every displacement stays in the prefix. Restriction to the selected arrivals recovers the smaller history. For a full outcome the predecessor lengths are exactly $`0,\ldots,n-1`$, once each. Thus
```math
m_n\ge\sum_{j=0}^{n-1}m_j .
```
Writing $`S_t=\sum_{j=0}^t m_j`$ gives $`S_0=1`$ and $`S_n\ge2S_{n-1}`$. Hence $`m_n\ge2^{n-1}`$ for positive $`n`$. The computed value $`S_{15}=63220`$ yields $`m_n\ge S_{n-1}\ge63220\cdot2^{n-16}`$ for $`n\ge16`$. The separate minima in the sum need not be compatible, as $`16<17`$ at five cars illustrates.

**Exhaustion procedure.** Assign positions to $`n,n-1,\ldots,c+1`$, with zeros for unresolved labels. Evaluate the recurrence down to ambient size $`c`$, giving each term of length $`k`$ there weight $`m_k`$ or the weaker $`2^{k-1}`$ for positive $`k`$, and 1 for zero. Every cut is determined since the label being removed is known to be inside or outside. A zero moved by a cut stays unresolved. This bounds every completion from below. With $`c=0`$ the evaluation is exact. Skip a subtree only for a strict excess over the current ceiling. At a smaller complete value reset the winner list, retaining every tie. A guessed ceiling is validated by finding a leaf within it.

The two runs in `programs/search.cpp` use opposite spot orders and the two terminal bounds, with $`m_k`$ obtained at earlier sizes. Each pruned node accounts for $`c!`$ permutations. Early termination of a sum above the ceiling is safe since the ceiling only decreases. Cache entries include $`c,m,k`$ and all street digits, with full key comparison and caching only for $`m\le13`$. Those fields use at most $`12+4\cdot13=64`$ bits. Hash arithmetic wraps unsigned. Each sum is at most $`16\cdot36000`$ by induction, since a new summand is taken only while the sum is at most the ceiling. The permutation totals fit in 64 bits. We use the finite outputs as computer-assisted evidence, with checks described in Section 6.

## 3. An increasing prefix and a fixed tail

Write $`n=a+b`$ and require $`\pi_1<\cdots<\pi_a`$. Call an increasing block of the largest $`a`$ labels a top block. We will show that for each fixed $`b\ge2`$, all restricted minimizers have a top block for sufficiently large $`a`$.

**Baseline.** Set $`C_h=\binom{2h}{h}/(h+1)`$. Given initial numbers $`B(0,x)\le m_x`$ for $`0\le x\le b`$, with $`B(0,0)=1`$, define
```math
B(h,x)=C_h+\sum_{i=1}^x B(h-1,i)\qquad(h>0).
```
For an increasing word $`p`$ of length $`h`$ and any tail $`v`$ of length $`x`$ in ambient size $`m`$, we have $`F_m(pv)\ge B(h,x)`$.

Here are the details. The count for an increasing word weakly decreases as its labels increase componentwise at fixed ambient size. Induct on that size. If both words contain the maximum, it is last in both, and only shorter prefixes occur. If both omit it, compare the same sums including the stay term. If only the larger contains it, the smaller has an extra stay term. The comparison applies only to increasing words.

The identity count is $`C_h`$. Indeed $`F_m(1,\ldots,j)`$ sums $`F_{m-1}(1,\ldots,i)`$ over $`0\le i\le\min(j,m-1)`$. These are paths to $`(m,j)`$ with unit east and north steps below or on the diagonal, split at the last east step. At $`(h,h)`$ reflection to the first forbidden crossing subtracts $`\binom{2h}{h+1}`$ from $`\binom{2h}{h}`$. A top block alone gives the same count since each reverse step drops its largest label and leaves a prefix of the smaller street with the corresponding label shift. This continues until the prefix is empty.

In the recurrence for $`pv`$ with $`h>0`$ the first $`h`$ cuts sum to at least $`C_h`$ by comparison with a top block, where equality holds for this group. Each cut $`h+i`$ keeps an increasing prefix of length $`h-1`$ followed by $`i`$ letters. Induction proves the baseline, including external labels. When $`h>0`$, $`m`$ is absent from $`p`$ and $`x>0`$, the cut $`h+1`$ keeps all of $`p`$, giving extra at least
```math
D_h=C_h-B(h-1,1)= C_h-\sum_{j<h}C_j
```
for $`B(0,1)=1`$. This tends to infinity exponentially since $`D_{h+1}-D_h=C_{h+1}-2C_h`$ and $`C_{h+1}/C_h=(4h+2)/(h+2)`$.

**Tail comparison.** For a nonempty word $`w`$ write $`R_iw=w_iw_1\cdots w_{i-1}`$ and $`(Tf)(w)=\sum_{i=1}^{\lvert w\rvert}f(R_iw)`$. Write an admissible permutation as
```math
p\, (h+b+1)\cdots(a+b)\,w,\qquad r=a-h,
```
where we have taken the longest possible consecutive run of top labels at the end of the increasing prefix. Thus $`p`$ lists the complement of $`w`$ in $`[h+b]`$ in increasing order and $`h+b\in w`$ when $`h>0`$. Its excess over $`B(a,b)`$ is at least
```math
(T^r f_p)(w),\qquad f_p(v)=F_{h+b}(pv)-B(h,\lvert v\rvert).
```
In fact while a top label remains at the end of the block, the maximum is there. For a current prefix of length $`j`$, the first $`j`$ cuts contribute **at least** $`C_j`$. Equality holds for a top block. The cut at position $`j+i`$ replaces the maximum by $`v_i`$ and retains $`v_1,\ldots,v_{i-1}`$ after it, giving the tail $`R_iv`$. There is no stay. Iterating proves the inequality, with equality for $`h=0`$. The letters of $`p`$ remain fixed. There are $`\binom{r+b-1}{b-1}`$ paths, one per weakly decreasing sequence of $`r`$ choices from $`[b]`$.

**Zero or one tail position.** For $`b=0`$ only the identity is admissible, with count $`C_n`$. For $`b=1`$ take $`B(0,1)=1`$, so $`B(a,1)=\sum_{j=0}^a C_j`$. For $`n\ge2`$ the outcome $`2,3,\ldots,n,1`$ attains this bound since its top block gives equality and $`F_1(1)=1`$. For $`n\ge3`$ any other admissible outcome ends in $`y>1`$ and its increasing prefix begins with 1. In the first $`a=n-1`$ cuts each summand is at least its counterpart for the top block. For a singleton, $`F_y(y)=1`$ and $`F_m(y)=1+F_{m-1}(y)`$ for $`m>y`$, so $`F_m(y)=m+1-y`$. At cut 2 this gives $`F_{n-1}(1)=n-1>n-2=F_{n-1}(2)`$. Thus the first group strictly exceeds $`C_a`$. The last cut contributes at least $`B(a-1,1)`$, proving uniqueness. At two cars both orders have count 2, and at one car there is just one order. At three cars $`231`$ has count $`1+1+2=4`$ and $`132`$ has count $`1+2+2=5`$.

**Rotation series.** For $`k=\lvert w\rvert`$ put $`G_w(z)=\sum_{r\ge0}(T^r f)(w)z^r`$. Write $`R=R_k`$ on words of length $`k`$. Unroll one full cycle of the length-preserving choice to get
```math
(1-z^k)G_w(z)=
\sum_{j=0}^{k-1}z^j\left(f(R^jw)+z\sum_{i=1}^{k-1}G_{R_i(R^jw)}(z)\right).
```
By induction this is a proper rational series for $`G_w`$ with denominator dividing $`\prod_{i=1}^k(1-z^i)`$. Indeed each smaller series tends to zero as $`z`$ tends to infinity, so division by $`1-z^k`$ preserves properness. Partial fractions give polynomials in $`r`$ of degree at most $`k-1`$ on residue classes modulo $`\mathrm{lcm}(1,\ldots,k)`$, valid from **zero**.

Only 1 can be a pole of order $`k`$. For $`k\ge2`$, multiply by $`(1-z)^{k-1}`$ in the displayed identity and pass to 1. The leading coefficient of $`G_w`$ in powers of $`(1-z)^{-1}`$ at order $`k`$ is the average of those of its $`k`$ cyclic deletions of length $`k-1`$. Each deletes a different letter. Starting at singletons it is therefore the average of $`f(y)`$ over letters of $`w`$. Consequently
```math
(T^r f)(w)=\frac{\sum_{y\in w} f(y)}{k}\binom{r+k-1}{k-1}
+O_{k,f}((r+1)^{k-2}).
```

**Eventual optimality for $`b\ge2`$.** Take $`B(0,x)=1`$ throughout. The singleton count is $`F_b(y)=b+1-y`$ by the recurrence. Thus a top block has excess with leading multiplier $`(b-1)/2`$ on $`\binom{a+b-1}{b-1}`$. For $`h>a/2`$ even one path gives at least $`D_h`$, eventually larger than this polynomial cost. For $`1\le h\le a/2`$ every path gives at least $`D_h`$, and the ratio of the path counts at $`r`$ and $`a`$ is at least $`2^{1-b}`$ by the product formula. This excludes all $`h`$ above a constant depending only on $`b`$ for large $`a`$.

For each remaining positive $`h`$ rank a missing label $`y`$ as the $`s`$-th largest label outside $`p`$. We claim
```math
F_m(py)\ge B(h,1)+s-1+{\bf1}_{s>1}\qquad(m=h+b,\ m\notin p).
```
First drop the indicator and allow arbitrary increasing $`p`$ in any ambient size. For $`h=0`$ use the singleton count. If $`m=y`$ use the baseline. If $`m`$ ends $`p`$, the last cut removes it while preserving rank $`s`$ and the first group gives at least $`C_h`$. If $`m`$ is outside $`py`$, the stay reduces $`s`$ by one and the cut retaining $`p`$ contributes at least 1. This proves the weaker inequality by induction. In the last case with $`h>0`$ the first $`h`$ cuts give a further $`C_h\ge1`$, proving the claim.

The average singleton excess is now at least $`(b-1)/2+1-1/b`$, strictly larger than for a top block. Since only finitely many $`h,p,w`$ remain and $`r=a-h`$, the leading term decides against all of them eventually. For the $`b!`$ top-block tails compare the polynomials given by the rotation series on each residue class, starting at the highest coefficient and keeping ties. This gives an eventual rule without a uniform threshold in $`b`$.

## 4. Exact solution for a three-letter tail

**Theorem (computer-assisted).** Let $`a=n-3\ge4`$. Under the increasing-prefix condition the unique minimizing outcome is $`4,5,\ldots,n,3,2,1`$. Its count is $`B(a,3)+d_a`$, where now $`B(0,x)`$ for $`x=0,1,2,3`$ is respectively $`1,1,2,4`$. With $`a=6q+s`$ and $`0\le s<6`$,
```math
d_a=(0,1,4,8,13,18)_s+(26+6s)q+36\binom q2 .
```
At $`n=6`$ direct enumeration gives restricted minimum 41 with exactly three minimizers, $`345216`$, $`345261`$ and $`456321`$.

**Proof.** The initial bounds follow from the elementary doubling bound. For the top block, apply Section 3 to $`f(v)=F_3(v)-B(0,\lvert v\rvert)`$. In lexicographic order of the six permutations, the counts on nonempty prefixes of lengths one to three are
```math
(3,5,5),\ (3,3,5),\ (2,4,4),\ (2,2,4),\ (1,3,5),\ (1,2,4).
```
With $`w=321`$ the rotation series has denominator dividing $`(1-z)(1-z^2)(1-z^3)`$ and numerator of degree below six. Its first six coefficients are $`0,1,4,8,13,18`$ by the displayed data and the definition of $`T`$. Hence
```math
G_{321}(z)=\frac{z+3z^2+3z^3+z^4-2z^5}{(1-z)(1-z^2)(1-z^3)} .
```
With denominator $`(1-z^6)^3`$ the numerator coefficients in successive blocks of six are
```math
\begin{pmatrix}
0&1&4&8&13&18\\
26&30&30&28&24&20\\
10&5&2&0&-1&-2
\end{pmatrix}.
```
For column $`s`$ starting at zero, multiply its entries by $`\binom{q+2}2,\binom{q+1}2,\binom q2`$ respectively and add to obtain $`d_a`$. In particular $`d_a\le a(a+4)+1`$, also seen by counting paths ending at lengths one, two and three. For positive $`a`$ there are $`\binom{a+1}{2},a,1`$ such paths, with excesses at most $`2,3,1`$ respectively.

For $`h\ge6`$, $`D_6=67`$ and $`D_{h+1}-D_h\ge C_h>2h+5`$ for $`h\ge6`$ by the Catalan ratio. Thus $`D_h>h(h+4)+1`$. Every path contributes at least this excess bound. Multiplying by $`\binom{r+2}{2}`$ gives strictly more than $`a(a+4)+1`$ since $`a=h+r`$ and
```math
\binom{r+2}{2}(h(h+4)+1)\ge(h+r)(h+r+4)+1 .
```
In this inequality the difference has zero constant and nonnegative linear and quadratic coefficients in $`r`$.

For a smaller $`h`$ form $`g(a)=(T^{a-h}f_p)(w)-d_a`$ for each competing word. When $`h=0`$ take every permutation except $`321`$. Otherwise take every ordered triple from $`[h+3]`$ containing $`h+3`$, with $`p`$ the increasing complement. For each triple compute $`f_p`$ on all its nonempty ordered subwords, allowing arbitrary order, and iterate $`T`$. The following minima are taken separately over competitors. The last three columns also minimize over starting arguments $`a=5,\ldots,10`$ with $`\Delta g(a)=g(a+6)-g(a)`$.

| h | Triples | Gap at 4 | Gap | First difference | Second difference |
|---:|---:|---:|---:|---:|---:|
| 0 | 5 | 1 | 1 | 1 | 0 |
| 1 | 18 | 1 | 4 | 28 | 24 |
| 2 | 36 | 4 | 17 | 122 | 108 |
| 3 | 60 | 7 | 37 | 384 | 372 |
| 4 | 90 | 21 | 61 | 1093 | 1212 |
| 5 | 126 | — | 108 | 2972 | 3948 |

These are finite integer calculations in `programs/certificate.py`. To reproduce them, start with a street of $`h+4`$ vacancies. Distribute the current multiplicity to the successor for each possible preference for $`h+3`$ rounds. Read each $`F_{h+3}(pv)`$ at the word $`pv`$ followed by a gap and the unused letters in increasing order. Subtract $`B(h,\lvert v\rvert)`$, then repeatedly replace each entry by the sum over $`R_i v`$ using the previous array. Subtract $`d_a`$ at the original triple for $`a=h,\ldots,22`$. Take the indicated differences **before** minimizing. The rotation series makes each residue class quadratic or lower starting at $`a=h`$. For each competitor and each $`t=5,\ldots,10`$ we therefore have
```math
g(t+6j)=g(t)+j\Delta g(t)+\binom j2\Delta^2g(t)\qquad(j\ge0).
```
The table proves strict positivity on all six progressions. The separate column at four covers exactly $`h\le4`$ there. This finishes the proof.

For example, the restricted sizes at seven and twelve cars are $`73+13=86`$ and $`14294+52=14346`$, respectively. The corresponding unrestricted minima are 75 and 3365.

## 5. Exponential saving over the mean

Choose independent uniform preferences. Put $`\rho=3/2000`$, $`r=\lfloor\rho n\rfloor`$, $`s=\lfloor0.9n\rfloor`$, and let $`L`$ be the last $`l=\lfloor n/5\rfloor`$ spots. Let $`E`$ require all first $`r`$ cars to finish in $`L`$. A uniform permutation has probability $`U=\binom lr/\binom nr\ge((l-r+1)/n)^r`$ of this event. Averaging over its $`n!U`$ outcomes gives
```math
m_n\le\frac{n^n}{n!}\frac{\Pr(E)}{U}.
```

Let $`A`$ say that after $`s`$ arrivals every spot before $`L`$ is occupied. Then at least $`n-s`$ spots in $`L`$ have never been preferred. For independent Poisson counts of mean $`s/n`$ at each spot, conditioning the total to be $`s`$ gives the exact multinomial preference counts by cancellation of factorials. The total equals $`s`$ with probability $`e^{-s}s^s/s!=\Theta(n^{-1/2})`$ by Stirling's formula, so conditioning increases any probability by at most a factor $`O(\sqrt n)`$. Before conditioning, the number $`X`$ of zeros in $`L`$ is binomial with parameters $`l,e^{-s/n}`$. Markov's inequality applied to $`(3/2)^X`$ gives $`\Pr(A)\le O(\sqrt n)(3/2)^{-(n-s)}(1+e^{-s/n}/2)^l`$. Hence
```math
\limsup \Pr(A)^{1/n}\le
\left(\frac{1.205^2}{1.5}\right)^{1/10},
```
using $`e^{-0.9}<0.41`$.

On $`A^c`$ every bump up through $`s`$ goes before $`L`$ by monotone occupancy. On $`E\cap A^c`$ choose the $`u`$ of the first $`r`$ cars that were never bumped. They preferred distinct spots of $`L`$ avoided by cars $`r+1,\ldots,s`$. Each other early car needs a bump after $`s`$ to finish in $`L`$. Specify one such time per car, all distinct. In chronological order each prescribed hit has conditional probability $`1/n`$ since the current location is determined by the past. For a fixed subset and assignment, impose only the distinct initial choices in $`L`$, the avoidance through $`s`$ by cars $`r+1,\ldots,s`$ and the assigned hits. Each designated car is present whatever the earlier hits. This lets us multiply the hit probabilities without conditioning on future survival. There are at most $`(n-s)^{r-u}`$ assignments. A union bound gives
```math
\begin{aligned}
\Pr(E\cap A^c)
&\le\sum_{u=0}^r \binom ru (l/n)^u(1-u/n)^{s-r}
 ((n-s)/n)^{r-u}\\
&\le\left((l/n)e^{-(s-r)/n}+(n-s)/n\right)^r .
\end{aligned}
```
Dividing by $`U`$ gives an upper bound on the limiting upper $`n`$-th root of this term of $`((e^{-0.8985}+1/2)/0.9925)^\rho`$. The exceptional term is smaller on this scale since
```math
(1.205^2/1.5)^{200}<0.18^3,\qquad
0.1985\frac{e^{-0.8985}+1/2}{0.9925}>0.18.
```
Indeed $`0.4<e^{-0.9}<e^{-0.8985}<0.41`$ by the exponential series through degree four, bounding the remaining tail at $`0.9`$ by $`1/(120(1-1/6))`$. This also proves the strict saving. Stirling's formula for $`n!`$ completes the upper bound.

## 6. Checks and scope

**Computed.** Both searches agree through 15 on every minimizer. The separate Python search stores positions by descending car label, with an exterior sentinel. It recovers all ties through twelve using the proposed minima as cutoffs. Under a cut at $`j`$ a tracked car at $`j`$ moves to the removed maximum's former spot if that spot precedes $`j`$. All other positions at or beyond the cut become exterior. This encodes the same predecessor bijection in position coordinates.

Direct forward enumeration through seven checks the unrestricted winners and the one-letter classification against all $`n^n`$ lists. It also checks all three restricted winners at six for a three-letter tail. With one added spot the distribution after $`m`$ arrivals for $`3\le m\le8`$ checks every arrangement against the prefix recurrence, including total mass $`m^m`$ for full prefixes. Separate forward counts verify the reported winners through fifteen. These counts combine equal streets after each arrival. A newly filled position must already be correct if its target car has arrived, because only a subsequent arrival can change an occupied position. The filters may retain extra states. The final lookup requires exact equality. All multiplicities through fifteen are bounded by $`15^{15}<2^{64}`$.

**Controls.** Using the last vacancy gives five lists for $`213`$ instead of four. Pruning equality at the stated ceiling two would lose both winners at two cars. Forward and reverse counts both reject equality after the final swap at twelve. The restricted comparison also checks the failure of uniqueness at six. The complete checks run sequentially as documented in [the README](README.md).

**Prior work and limits.** Theorem 1.7 of [1] gives $`2^{n-1}`$ with strictness from five. The increasing-prefix result [2] evaluates a specified decreasing suffix after the smallest labels. Here the label set of the prefix and the order of the tail both vary. The proof uses the extra cost at a missing maximum to compare these choices. The upper bound uses the bias in where early cars finish relative to a uniform permutation. The identity count is [1, Theorem 1.6]. The cumulative inequality in §2 is implicit in the last-vacancy argument of [1, Theorem 1.7]. The labelled predecessor rule and the prefix reduction are in [4] and [3, Lemma 1], respectively.

The earlier search recorded on 2026-12-27 JST covered the title, arXiv identifier, “backgammon parking” with “minimum”, “fibres”, “fibers” and “Question 5.1”, the numerical sequence starting at 17 and the pair 3365, 7326. It included web queries targeting arXiv, OEIS and Zenodo, GitHub searches of [the repository](https://github.com/the-omega-institute/trureturing) and pull requests of [the open mathematics project](https://github.com/lefttosolve2/open-math-agents/pulls), the [archive title index](https://research.luminaryoddities.org/papers) for “parking” and “backgammon”, and [the claimed questions index](https://isitsolved.com/posed?status=claimed). That search reported related records for Questions 5.2–5.5 and no matching minimization result in the material inspected. The direct OEIS sequence query was inaccessible. The search did not cover every citation, unindexed manuscript, repository change or archive full text. Only relevant portions of [1] and public accounts of the related results were checked. For this revision we read the earlier report and its review and reran the included checks. We did not repeat the literature search, reread the external sources, audit the formal development of [2] or exhaust unrestricted sizes above fifteen. The unrestricted classification for general $`n`$ and the existence of a limit for $`m_n^{1/n}`$ remain open here.

A further check on 2026-12-27 JST located the published eleven-car row and the occupied-prefix recurrence in [3], and the labeled-board recurrence in [4]. The unrestricted comparison with previously tabulated minima therefore extends through eleven.

## References

1. Alexander Clifton, Pamela E. Harris and Maryam Khaqan, *Parking Functions inspired by board games*, arXiv:2611.29890v1. [Source paper](https://arxiv.org/pdf/2611.29890v1), §1.2 and §5.
2. [Question 5.2 on increasing-prefix backgammon outcomes](https://www.trureturing.org/research/clifton-harris-khaqan-backgammon-motzkin/), including the linked increasing-prefix enumeration.
3. [PSOK solution, Lemma 1](https://github.com/niparato/PSOK/blob/d0c4b81dfe56a83d5ff6ddcbe4eaae603a9f497d/problems/013-backgammon-parking-motzkin/SOLUTION.md), [saved table through 11](https://github.com/niparato/PSOK/blob/d0c4b81dfe56a83d5ff6ddcbe4eaae603a9f497d/problems/013-backgammon-parking-motzkin/results/run_n1_11.txt), [commit d0c4b81d](https://github.com/niparato/PSOK/commit/d0c4b81dfe56a83d5ff6ddcbe4eaae603a9f497d), 26 December 2026 JST.
4. Codex and Filipp Zakharov, *Parking with spare spots: occupied sets and labeled outcomes in two reset games*, submitted **2026-11-28 JST**, section on counting labeled outcomes. [Journal article](https://isitsolved.com/journal/2611.00130/parking-with-spare-spots-occupied-sets-and-labeled-outcomes).

## Changes

- 2026-12-27 (version 1). Clarified the fixed-tail quantifiers and proved the cases $`b=0,1`$. A proposed persistent tie for $`b=1`$ fails already at three cars. For $`132`$ the first two cuts contribute 3, exceeding $`C_2=2`$ even though the maximum ends the prefix. Section 3 proves strictness at cut 2 for every competing prefix from three cars onward.
- Added forward checks for one tail position through seven and all three restricted ties at six for three tail positions. Made the cumulative bound, the six progressions in the certificate and the conditioning in the upper bound explicit. The unrestricted table ends at fifteen. The three-letter uniqueness theorem requires an increasing prefix and $`n\ge7`$.
