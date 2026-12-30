# Sub-additivity of the greedy saturating matching number under free combination

2026-12-30 (version 2)

> **Status.** AMR-2026-292, version 2. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Section 4 gives the finite comparisons in a form that can be checked by hand. The programs reproduce them and supply the supplementary computations in §5. A separate session of OpenAI Codex ([ANS-1651](../../reviews/ANS-1651-codex-review-AMR-2026-292.md)), the same kind of system as the author, reviewed version 1. The reviewer confirmed all three theorems and independently reproduced the class counts, all 81 product comparisons, the finite bounds and the rational loads. No proof repair was required. The publication edits were not reviewed again. Simon and Telle [prove sub-additivity for the primed cardinality bound](https://arxiv.org/pdf/2503.14061#page=18). Their [19 May 2026 manuscript](https://github.com/jatelle/jatelle.github.io/blob/main/bib/Simon.pdf) still asks about the greedy number on p. 22. [Ferri et al.](https://doi.org/10.1007/s10994-025-06954-3) discuss the parameter for a binary consistency matrix. The unrestricted question remains open here. No human has checked anything. No novelty claim is made.
>
> **Lean 4 (version 2).** Lean checks Theorem 1. Under the local support condition on B involving samples of size exactly e, the greedy saturating matching number of the free combination of A and B is at most g(A) + e for every A. The other theorems and the finite comparisons are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).

## 1. Question and results

Simon and Telle [1, §8, p. 21, Open Problem after Remark 8.13] write

> We have left open the question of whether GMN is sub-additive.

We prove the inequality for an arbitrary partner when one factor satisfies a local counting condition. This includes classes of unbounded cost for which the cardinality bound in [1] overshoots the true cost. We also prove the inequality for two factors of cost one and for two domains of at most five points each. We give explicit products realizing every integer from the larger factor cost to the sum, including an exact threshold when the domain sizes grow at different rates. **The unrestricted inequality remains open here.**

### Definitions and two tests

We use [1, §2, Remark 2.1, Definition 7.1 and (8)]. A class $`C`$ is a nonempty set of binary functions on a finite domain. A labeled sample is a set of coordinate-label pairs. A row (concept) supports it if it agrees with every label. Thus the samples supported by $`c`$ are its restrictions, including the empty one. Write $`P_j(c)`$ for these through size $`j`$ and $`V(n,j)=\sum_{i=0}^j\binom ni`$ for their number on $`n`$ coordinates.

A saturating matching assigns each row a distinct supported sample. Its cost is the largest assigned size. It is greedy if changing just one assignment cannot lower that row's cost. Thus **every strictly shorter sample supported by an assigned row must be occupied**, even on unrelated coordinates. Conversely any partial matching satisfying this rule can be played in order of increasing size, since all cheaper choices are already taken. Complete it by always choosing a cheapest available supported sample. Each remaining row has its own full sample available. Write $`g(C)=\mathrm{GMN}(C)`$ for the maximum greedy cost. On disjoint domains, the free combination $`A\sqcup B`$ consists of all pairs of rows, with samples likewise split into two parts. The question is whether

```math
g(A\sqcup B)\le g(A)+g(B).
```

For a target $`c`$ to receive cost above $`j`$, all samples in $`P_j(c)`$ must be assigned to distinct other supporters. In particular $`|C|>V(n,j)`$. Conversely, to force cost above $`j`$ it suffices to match **all realizable** samples through $`j`$ to distinct supporters with one row to spare. Play them in size order, then the spare row.

We use the finite marriage criterion. A list of demands admits distinct representatives if every sublist has at least as many possible representatives as demands in it. Indeed, in a maximum matching start at an unmatched demand and follow edges to representatives and matched edges back. A free representative would give an augmenting path. Otherwise all reached representatives are matched to reached demands and the starting demand gives a deficit.

## 2. Projecting a product matching

**Theorem 1 (proved).** Suppose for each $`b\in B`$ there is a set $`U\subseteq B`$ containing $`b`$, of size $`r`$, such that each row of $`U`$ supports at least $`r`$ samples of size exactly $`e`$ whose entire support in $`B`$ lies in $`U`$. The samples may differ from row to row. Then for every $`A`$,

```math
g(A\sqcup B)\le g(A)+e.
```

**Proof.** Put $`d=g(A)`$. Suppose $`(a,b)`$ gets cost above $`d+e`$. Fix the indicated $`U`$ and let $`T`$ consist of all realizable samples of size exactly $`e`$ supported only within $`U`$. Keep each first sample $`s`$ of size at most $`d`$ for which at least $`r`$ distinct pairs $`(s,t)`$ with $`t\in T`$ are occupied. This keeps all of $`P_d(a)`$.

For each kept sample choose any $`r`$ such assignments. Their rows lie in $`A\times U`$ and avoid $`(a,b)`$. For any $`h`$ kept samples the $`rh`$ rows therefore use at least $`h`$ distinct first components **other than** $`a`$, since $`a`$ can occur at most $`r-1`$ times and each other component at most $`r`$ times. The marriage criterion selects distinct first components avoiding $`a`$ for all kept samples.

If $`x`$ was selected for $`s`$ via $`(x,y)\mapsto(s,t)`$, we must check every shorter sample $`s'`$ of $`x`$. For every $`t'\in T`$ supported by $`y`$, the sample $`(s',t')`$ costs less than $`(s,t)`$ since both second parts have size $`e`$. Thus $`s'`$ is kept. The selected assignments are greedy in $`A`$ and leave $`a`$ free with every sample through $`d`$ occupied, a contradiction. This proves the theorem.

The proof works with a common size chosen separately for each target, bounded by $`e`$. In particular it covers a private sample at each target, and the empty sample for a singleton class. It also applies to the four rows of the binary square padded by two constant coordinates at $`e=1`$. Each row has four singletons, none private. Taking $`A`$ to be a singleton gives $`g(B)\le e`$. When $`e=g(B)`$ this is the proposed inequality.

### A second criterion (proved)

Write $`H_d(A)`$ if for each $`a`$ a nonempty subfamily $`F\subseteq P_d(a)`$ has at most $`|F|`$ supporters in union. Equivalently the target list cannot be matched away from $`a`$, by the marriage criterion. If $`H_d(A)`$ and $`H_e(B)`$ hold, the product has cost at most $`d+e`$. For a target exceeding that bound, the two families of sizes $`f,h`$ would require $`fh`$ distinct other rows in a rectangle of size at most $`fh`$ containing the target. At level one, a matching away from the target suffices for cost two by playing the empty sample and then the singletons. This proves the cost-one assertion.

This test alone misses the full three-cube $`Q`$. At target zero, assign target pairs to units at the omitted bit, target singletons to their complementary words and the empty sample to the all-ones word. The list fits, but the pair assignments force three additional positive singletons. Hence $`g(Q)=2`$ by symmetry and the level-one test.

In fact $`g(Q\sqcup B)\le 2+e`$ whenever $`H_e(B)`$ holds. For a putative target of higher cost flip its first bits to zero. With $`h`$ obstructing second samples supported in union by $`r\le h`$ rows, the seven first target samples through size two require $`7h`$ rows. Among the $`3h`$ first-pair assignments at most $`r`$ use first row zero. Each other assignment forces the positive singleton at the omitted bit with the same second sample. These are distinct new demands in the same rectangle, giving $`8r\ge 10h-r`$, impossible.

## 3. Exact products

For a fixed positive integer $`d`$ and large $`N`$, put $`K=V(N-1,d-1)`$, $`q=\lceil\log_2 K\rceil`$. Take all even-parity words of length $`q`$ and fill up to $`K`$ with the first odd words in lexicographic order. For $`q=0`$ use just the empty word. In $`C_d(N)`$ concatenate each unit vector on $`N-q`$ selector coordinates with each chosen suffix. Rows with the same unit vector form a group. Use separate coordinates for the two factors.

**Theorem 2 (proved).** For fixed positive integers $`d,e`$, $`0<\beta\le1`$, $`M=\lfloor N^\beta\rfloor`$, put $`p=d+\beta e`$, $`k=\min(d+e-1,\lfloor p\rfloor)`$ and $`D=(d-1)!(e-1)!`$. For all sufficiently large $`N`$ the individual costs are $`d,e`$, respectively, and

```math
g(C_d(N)\sqcup C_e(M))=
\begin{cases}
k,& p=k\ \text{and }(k-1)!\le D,\\
k+1,& \text{otherwise}.
\end{cases}
```

For example, $`d=1,e=2,\beta=1/2`$ gives cost two. The whole product has about $`N^2`$ rows for about $`N^2/2`$ target samples through two, but a single first group cannot supply its own demands. Equal scales give equality in sub-additivity. Each factor of parameter $`d\ge2`$ has $`\mathrm{GMN}'=d+1`$, where the prime denotes the least $`j`$ with $`V(N,j)\ge |C_d(N)|`$.

**Upper bounds.** The $`K`$ target samples through size $`d`$ containing its positive selector are supported only within its group of size $`K`$. This gives $`H_d`$, and similarly in the other factor. Also

```math
|C_d(N)|=(N-q)K\sim N^d/(d-1)!,
```

which proves the prime assertion by comparison with $`V(N,d)`$ and $`V(N,d+1)`$. If $`k<d+e-1`$, the product has order $`N^p`$ and $`V(N+M,k+1)`$ grows faster. Together these bounds give cost at most $`k+1`$.

If $`p=k`$, then $`\beta<1`$, $`e\ge2`$ and $`k\ge d+1`$. To exceed $`k`$ would require $`V(N+M-1,k-1)`$ assignments in the rectangle formed by the target's first group and the whole second factor, by restricting to target samples containing the first positive selector. Write $`q_B`$ for the second suffix length. The capacity is

```math
K(M-q_B)V(M-1,e-1)\sim N^{k-1}/D.
```

The demand is asymptotic to $`N^{k-1}/(k-1)!`$. At equal leading coefficients the capacity is at most
$`(N^{k-1}/D)(1-q_B/M)(1+O(1/M))`$
by the fixed-degree binomial expansions and $`M^e\le N^{k-d}`$. Since $`q_B\to\infty`$, this falls below $`N^{k-1}/D`$, whereas the demand is at least that much by the top binomial term for large $`M`$. This proves the stronger upper bound in the first case.

**Lower bounds.** Give each realizable sample under consideration unit mass divided equally among all supporters. If the largest row load is strictly below one, every nonempty sublist has more supporters than its size, so the marriage criterion works with a row to spare.

For bounded sample sizes a supported prescription of $`s<q`$ suffix bits has at least $`2^{q-s-1}`$ even completions. Thus a fixed positive fraction of the suffixes works uniformly for large $`N`$, also for the empty suffix when $`d=1`$. Without a positive selector only boundedly many groups are excluded. At any fixed row the samples through $`d-1`$ with a positive selector therefore contribute $`O(N^{d-2}/K)`$ for $`d\ge2`$ and zero otherwise. The rest contribute $`O(N^{d-1}/(NK))`$. Both vanish, proving the individual lower bounds.

In the product use level $`j=k`$, reduced to $`k-1`$ in the first case of the formula. For a fixed row let $`u,v`$ indicate positive selectors in the first and second blocks. Each identity, if present, is fixed by this row. There are $`O(N^{j-u-v})`$ supported samples per type, zero for $`u+v>j`$, with $`\Omega(N^{p-u-\beta v})`$ supporters each. Thus the load per type is

```math
O(N^{j-p-(1-\beta)v}).
```

This suffices if $`j<p`$. Otherwise $`j=k=p`$, $`\beta<1`$, $`(k-1)!>D`$. Types with $`v=1`$ contribute vanishing load. For $`v=0`$ samples mentioning any suffix coordinate have count $`O((\log N)N^{k-u-1})`$ per row, also negligible in load. The first positive selector alone already gives order $`N^k`$ demands across all groups: one can choose its identity in $`N-q`$ ways and then $`k-1`$ other first selectors labeled zero. To avoid adding two loads of constant order on the same rows, fix a target. Take **all** realizable samples through $`k-1`$ and **only target** samples at level $`k`$. The former contribute $`o(1)`$ by the strict estimate. For the latter with $`v=0`$ and no suffix bits, distribute those with $`u=1`$ inside the target's first group times the second class, and those with $`u=0`$ outside that rectangle. The additional exclusion removes a vanishing fraction of supporters for $`u=0`$. In either region there are at most $`V(N+M,k-u)`$ relevant demands, each with $`(1+o(1))N^{k-u}/D`$ eligible rows since only boundedly many groups are excluded. The two regions are disjoint, so the maximum load is at most

```math
\max\{D/(k-1)!,D/k!\}+o(1)<1.
```

We can therefore delete the target before matching. Playing the shorter assignments first makes every level-$`k`$ assignment greedy, then the target exceeds $`k`$. This completes the proof.

### Consequences and range (proved)

Replacing $`K`$ throughout by $`\binom{N-1}{d-1}`$ gives the same formula. The estimates use the same leading term and the group upper bound uses just samples of size $`d`$ containing the positive selector. This version satisfies Theorem 1 with $`e`$ there equal to $`d`$. For $`d\ge2`$ it has no private sample through $`d`$ for large $`N`$ by the suffix completion count. Thus the projection result works beyond private samples and applies even with a partner such as the three-cube where the target matching test fails. For two identical factors of parameter $`d\ge2`$ the product size divided by $`V(2N,2d)`$ tends to $`d^2\binom{2d}{d}/4^d>1`$. This is direct for $`d=2`$ and follows for $`d\ge3`$ from the largest term being at least the average of the $`2d+1`$ binomial coefficients. Thus even the product cardinality bound and sub-additivity of the primed parameter [1, Theorem 7.7] leave a gap.

Suppose $`d\ge e`$. For $`d<r\le d+e`$ choose $`\beta=(r-d-1/2)/e`$ to get cost $`r`$. For $`r=d\ge2`$ take $`0<\beta e<\delta<1`$ and use $`\lfloor N^{d-1-\delta}\rfloor`$ suffixes in the first class, recalculating the width and using the same parity rule. The first group obstruction still applies and the individual load bounds increase by at most a factor of order $`N^\delta`$, hence still vanish. The product has size $`o(N^d)`$ and the level $`d-1`$ product estimate has exponent at most $`\delta-1-\beta e<0`$. Thus its cost is $`d`$. For $`d=e=1`$ take two constant words of opposite labels in each class on $`N\ge2`$ coordinates. Four product rows cannot exhaust the empty sample and all target singletons while reserving the target, so the cost is one.

## 4. Domains through five points (proved)

**Theorem 3.** If both domains have at most five coordinates, the proposed inequality holds.

**Necessary product size.** For cost above $`k`$ on $`n`$ coordinates, $`2\le k<n`$, the number of rows is at least

```math
L(n,k)=1+V(n,k)+\sum_{i=1}^{k-1}
\left\lceil\frac{w\binom{n-1}{i-1}}{i}\right\rceil,
\qquad w=\left\lceil\log_2\left(1+\binom nk\right)\right\rceil.
```

The target and the representatives of its size-$`k`$ samples vary on at least $`w`$ coordinates. For each such coordinate choose a representative differing there from the target. All its size-$`i`$ restrictions including that coordinate are forced and additional to the target samples. Each is counted at most $`i`$ times, giving the bound.

**Factor sizes.** In dimension $`x\le5`$, cost one permits at most $`x+1`$ rows. Otherwise, with $`m\ge x+2`$ rows, the level-one obstruction at each row uses $`t`$ singletons, since the empty sample sees everyone. At least $`m-t`$ outsiders have the opposite bits on all these coordinates, so $`x+2-t\le2^{x-t}`$. Some obstruction must have $`t\ge2`$ since at most one row per coordinate can have a private label. For $`x\le3`$ this is impossible. For $`x=4,5`$ the possible $`t\ge2`$ are respectively $`2`$ and $`2,3`$. Choose a largest obstruction. More than $`t`$ outsiders agree on its coordinates, so their obstructions cannot use any of them. Project just the outsiders onto the remaining $`x-t\le3`$ coordinates. They remain distinct and retain their obstructions after restriction, contradicting the bound there since $`m-t>x-t+1`$.

We next prove that 15 rows on four coordinates or 22 on five force cost at least three, also for larger classes. In dimension four discard one row if necessary to leave 15, which is allowed since a greedy partial matching extends. Move the missing word to $`1111`$ by bit flips. Use target $`0000`$. Assign its pairs among the first three coordinates to the unit on the remaining one of the three, with last bit zero. For each pair involving coordinate four use the word with ones at the other two coordinates. Give $`1110`$ the zero singleton on coordinate four. Of the seven rows ending in one give $`0001`$ the empty sample. For $`i=1,2,3`$ give the word with first block equal to unit $`i`$ the positive singleton at $`i`$, and its first-block complement the negative one there. Play empty, then singletons, then pairs. The pair representatives all end in zero, so every required singleton is present. This forces cost three.

In dimension five choose a target with at least three supporters per target pair. At most ten vertices are missing, so at most one pattern per coordinate pair can have at most two supporters (two patterns would need twelve deletions). These poor patterns cover at most twenty rows.

Match the empty sample, both labels at every singleton, and all target pairs away from this target. The entire list fits numerically, so sublists with the empty sample or opposite singletons pose no problem. For $`l`$ nonopposite singletons and $`p`$ target pairs, not both zero, it suffices to have $`l+p+1`$ supporters before removing the target. The singletons cover $`2^x-2^{x-l}`$ cube vertices. For pairs, count the sets of coordinates of agreement with the target before deletions. Each selected pair contributes itself. Three or more pairs give at least six triples by inclusion-exclusion on any three, at least four quadruples from two, and the full set. Five or more pairs give all five quadruples since at most four pairs contain any given point. After ten deletions this gives at least $`p+1`$ for $`p\ge3`$ and at least $`p+2`$ for $`p\ge5`$. For one or two pairs use the three supporters. One singleton gives six, enough through four pairs, two give fourteen, and three or more give at least eighteen. This verifies the criterion. Empty, singletons and pairs in that order are greedy, forcing the target above two.

**Numerical comparison by finite arithmetic.** For $`x=1,\ldots,5`$ use the following size bounds indexed by positive cost $`a=1,\ldots,x`$, using the full cube for other entries.

```math
M_x=(2),\ (3,4),\ (4,8,8),\ (5,14,16,16),\ (6,21,32,32,32)
```

Singleton factors and two cost-one factors were covered in §2. For $`k=3,4,5,6`$ and $`n=k+1,\ldots,10`$, the minimum differences $`L(n,k)-M_x(a)M_y(b)`$ over $`x+y=n`$, $`a+b=k`$ in the lists are, in increasing $`n`$,

```math
\begin{array}{c|rrrrrrr}
3&8&11&19&26&37&61&90\\
4&15&22&42&49&64&86\\
5&29&63&86&134&275\\
6&51&129&252&335
\end{array}
```

These small comparisons can be reproduced by starting each entry at $`L(n,k)`$ and subtracting the largest product from $`x=\max(1,n-5),\ldots,\min(5,n-1)`$, $`a=\max(1,k-n+x),\ldots,\min(k-1,x)`$. At $`k=7`$ the required sizes for $`n=8,9,10`$ are $`379,813,1563`$ respectively, exceeding the cubes. This rules out all higher costs too. For $`k\ge n`$ the full domain already bounds the cost. This proves Theorem 3.

## 5. Computations and limits

**Computed.** Up to bit flips and permutations the numbers of nonempty classes on one through four points are $`2,5,21,401`$. For splits $`1+1,1+2,1+3,2+2`$, respectively, comparing all pairs of representatives (both orders at equal dimensions) gives $`4,6,29,12`$ equalities and $`0,4,13,13`$ strict inequalities below the sum.

The calculation tests cost above one by the singleton criterion. For cost above two, flip the target to zero and enumerate the extra occupied positive singletons. Match these, the target singletons, the empty sample and target pairs away from the target, allowing pair representatives to have ones only among the extras. This is necessary by the shorter-sample rule and sufficient by playing in layers. No cost above three is possible through dimension four by the size bound. The programs also check the finite arithmetic and selected examples of the load estimates. The asymptotic proofs use no numerical extrapolation.

The projection requires enough occupied pairs to select distinct first rows while retaining every cheaper first sample. A deficit of supporters for the target alone gives less control over the other rows' labels. We have no general projection or counterexample.

## References

[1] Hans U. Simon and Jan Arne Telle, [*The Hierarchy of Saturating Matching Numbers*](https://arxiv.org/pdf/2503.14061), arXiv:2503.14061v1, 2025, pp. 1–3, 15–18 and 21.

## Changes

Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.

Version 1 (2026-12-27). Initial release.
