# Monotone transitions and strategic convexity in the one-step reselect game

2026-12-27 (version 1)

> **Status.** AMR-2026-269, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Written. Exact decision trees through eight interviews and coefficient checks, supplementary. A separate session of OpenAI Codex ([ANS-1527](../../reviews/ANS-1527-codex-review-AMR-2026-269.md)), the same kind of system as the author, reviewed version 1. The reviewer confirmed the adjacent-position comparison and independently reproduced the exact state calculations. No repair was required. The publication edits were not reviewed again. No human has checked anything. There is no formal proof and no novelty claim.

## 1. Question and result

Hanson, Jones and Kim pose the following question in [1, §6.3, p. 34, first future-work bullet].

> Therefore, it is natural to wonder whether the optimal transition positions $`k`$ are monotonically increasing in $`x`$?

**Theorem (proved).** Fix $`N\ge 2`$ and $`1\le I<N`$. On every fixed path of relative orders, the boundary index of Definition 4.17 and the interview position of first acceptance are nondecreasing in the filter $`0\le x<1`$. Use acceptance on ties for the boundary and either fixed tie convention for the stopping rule. At each record, both weak and strict preference for stopping are preserved when $`x`$ decreases. Moreover, for every filter the game is strategically convex. The next-record payoff divided by the current strike payoff decreases strictly between successive record states along a path, and between adjacent rows at fixed column after the cut. This proves the $`k`$-convexity left open after [1, Definition 5.11] and in [1, Remark 5.17]. The endpoint $`x=1`$ is treated in Section 5.

The harmonic coefficients in [1, Theorem 6.3] give the parameter comparison by a short sign argument in its range $`I\le N-\sqrt{N+5/4}+1/2`$. Outside that range its use for optimal decisions needs justification. We prove the adjacent-position inequality of [1, §5.3, (5.1)] by splitting a binomial coefficient and comparing two distributions on consecutive integers. This gives the decision test for every cut.

## 2. Game and masses

Independently draw the first $`I`$ scores uniformly on $`[0,1]`$ and the rest uniformly on $`[x,1]`$. Only relative orders are observed. The goal is to stop at the overall maximum. Rank 1 is smallest. A prefix $`p`$ of length $`k`$ is the permutation obtained by ranking the first $`k`$ scores among themselves. A record ends in rank $`k`$. For $`k>I`$ put $`j=\min_{I<t\le k}p_t`$. This is the value of the first bottom-to-top maximum after the cut in [1, Definitions 2.3 and 3.1], since every smaller value precedes the cut or lies at it. For $`k\le I`$ there is no column statistic. At $`I+1`$ only $`j=I+1`$ can be a record column. A record is precisely a winnable prefix [1, Definition 6.1]. We allow nonrecord prefixes when computing auxiliary quantities.

Use joint probabilities including the event of seeing $`p`$. Write $`A`$ for the mass with the overall maximum in the first $`k`$ positions, $`T`$ for the winning mass from taking the next record, and $`C`$ for that from continuing optimally. At a record these are respectively $`S,T^\circ,S^\circ`$ in [1, Sections 3.2, 4.1–4.2]. At a nonrecord the actual strike payoff is zero. The last interview is compulsory if reached. A positive record in [1, Definition 4.2] has $`A\ge C`$. At a record the auxiliary test in [1, Definitions 4.4 and 4.18] asks whether $`F=T/A\le1`$.

Let $`h`$ count early scores below $`x`$. Its law is binomial with parameters $`I,x`$. Given $`h`$, the low scores occupy a uniform subset of the early slots in random order. The remaining scores are independent uniform draws above the filter level. Thus each compatible full permutation has conditional mass $`1/[\binom Ih h!(N-h)!]`$. Compatibility means that ranks 1 through $`h`$ occur by time $`I`$, recovering [1, Theorem 3.3].

Put $`z=x/(1-x)`$ and $`L_m(r)=\sum_{s=0}^{m-1}1/(r+s)`$, with $`L_0=0`$. Suppress the common factor $`(1-x)^I/(k-1)!`$ in both masses, writing the scaled pair as $`(a,t)`$. For $`k>I`$ we have

```math
(a,t)=\sum_{h=0}^{j-1}\frac{\binom{k-1}{h}z^h}{N-h}
             \big(1,L_{N-k}(k-h)\big).
```

Indeed $`h<j`$ is necessary and sufficient for compatibility with the prefix, since all the low scores have already appeared. The prefix specifies the placement and order of the low scores and the order of the other $`k-h`$ seen scores. The low placement and order contribute $`1/[\binom{I}{h}h!]`$, canceling the binomial coefficient and leaving $`1/h!`$. The high order contributes $`1/(k-h)!`$ and the chance their maximum wins is $`(k-h)/(N-h)`$. To win next at interview $`s>k`$, the maximum must be there and the best of the preceding $`s-1-h`$ high scores must be among the first $`k-h`$ high scores. This gives $`(k-h)/[(N-h)(s-1-h)]`$ conditional on the prescribed orders. Summing gives the formula.

At $`k=I`$ use the same sum through $`h=I-1`$ and add $`(0,z^I/[I(N-I)])`$. When all early scores are low, the next record wins exactly when the first late score is best, and the prefix has probability $`1/I!`$ given this component. For $`k<I`$ the scaled pair is

```math
(a_k,t_k)=(a_I,t_I+a_I L_{I-k}(k)).
```

In fact the early slots are exchangeable, so all children have equal respective masses for each of $`A,T`$. Splitting by the next insertion rank gives $`A_k=kA_{k+1}`$ and $`T_k=kT_{k+1}+A_{k+1}`$. These formulas are the scaled strike and next-record expressions of [1, Theorems 5.1 and 5.2], with index $`J=h+1`$ in the dot basis. They extend to nonrecords with the auxiliary definition of $`A`$. The $`h=0`$ term ensures $`A>0`$.

## 3. Comparing adjacent positions

**Lemma (proved).** Suppose $`m\ge1`$, $`1\le b\le k`$, and $`r`$ ranges from $`b`$ to $`k`$. For $`z\ge0`$ let $`P`$ be the probability law with weights $`\binom{k-1}{r-1}z^{k-r}/(m+r)`$. Write $`d=m+r-1`$ and $`f(r)=L_{m-1}(r)`$. Then

```math
\frac{E_P[(1+1/d)f]}{E_P[1+1/d]} < E_P[f+1/d].
```

**Proof.** For $`z=0`$ the law is concentrated at $`k`$. Otherwise let $`Q`$ have weights proportional to $`P(r)/d`$. Since $`E_P[g]=E_Q[dg]/E_Q[d]`$, clearing denominators gives the equivalent inequality

```math
E_Q[d] E_Q[f]-E_Q[df] < E_Q[d]+1.
```

Compare the distribution obtained by weighting $`Q`$ by $`r+1`$ with the distribution of $`r+1`$ under $`Q`$. At index $`r+1`$ the ratio of their unnormalized weights is

```math
\frac{(r+2)Q(r+1)}{Q(r)}
=\frac{k-r}{z}\left(1+\frac{2(m-1)}{r(m+r+1)}\right),
\qquad b\le r\le k,
```

where $`Q(k+1)=0`$. This decreases, and the first law alone has mass at $`b`$. After normalization the difference of the two mass functions thus has positive entries before negative ones, summing to zero. Since $`f`$ is decreasing weakly, the first law gives at least as large a mean. Hence

```math
E_Q[r+1]E_Q[f]-E_Q[(r+1)f]
\le E_Q[r+1]E_Q[f(r)-f(r+1)]
< E_Q[r+1]\le E_Q[d]+1.
```

Here $`f(r)-f(r+1)=1/r-1/(r+m-1)<1`$. The left side equals the required covariance with reversed sign, since $`d-(r+1)`$ is constant. This proves the lemma.

**Position comparison (proved).** For $`I\le k<N`$ put $`m=N-k`$. Use $`H=j-1`$ after the cut and $`H=k-1`$ at the cut. Set $`r=k-h`$ for $`0\le h\le H`$. The old ratio is at least $`E_P[L_m(r)]`$ with $`b=k-H`$, since we may drop the extra continuation term at the cut for this lower bound.

At $`k+1`$, keep the same column after the cut and use $`j=I+1`$ when crossing it. Split the new weights by Pascal's identity $`\binom{k}{g}=\binom{k-1}{g}+\binom{k-1}{g-1}`$.

- The first part takes $`g=h`$, keeping the old weights and replacing the summand by $`L_{m-1}(r+1)=L_m(r)-1/r`$.
- The second takes $`g=h+1`$, multiplying the old weights by $`z(1+1/d)`$ and using $`f(r)`$. At the cut this includes every old index. After the cut it omits $`h=H`$, a largest value of $`f`$. Removing it can only decrease the mean when the part is nonempty.

The first mean is strictly below the old ratio. The lemma gives the same conclusion for the second whenever present. Their weighted average proves strict decrease. For $`k<I`$ the drop is $`1/k`$ by Section 2. This argument proves the inequality for actual filtering weights even in the parameter range where the term pairing in [1, Remark 5.17] can fail.

## 4. From the comparison to optimal play

**Proof of the theorem.** At fixed $`k>I`$, increasing $`j`$ appends larger or equal harmonic sums to the weighted mean, so $`F`$ increases weakly. A child of insertion rank $`u`$ has column $`\min(j,u)`$ after the cut. At the cut the new column is $`u`$. Section 3 therefore gives $`F`$ strictly smaller at every child, including nonrecords.

Since $`C\ge T`$, a record with $`F>1`$ must be rejected. If $`F\le1`$, every later record in the subtree has $`F<1`$. Backward induction then makes taking the next record optimal after rejection. Indeed at each such later record the optimal future value equals its next-record payoff by the same induction, starting with zero at the leaves. Thus $`C=T`$ at the original prefix in this case. This proves equality of the signs of $`A-C`$ and $`A-T`$ at records, including zero. It also proves strategic convexity on the tree of records and terminal permutations in [1, proof of Theorem 4.3 and Definition 4.17]. In particular this use of a reduced tree need not give a single switch on a list containing every nonrecord interview. Every nonterminal nonrecord has positive continuation mass by the uniform component. A terminal nonrecord is positive by the compulsory-stop convention.

Finally $`F`$ increases weakly with $`x`$. For weights $`b_h z^h`$ with $`b_h>0`$ and values $`u_h`$ increasing weakly, cross-multiplying the means at $`0\le z_1<z_2`$ gives the nonnegative sum

```math
\sum_{a<b} b_a b_b(u_b-u_a)(z_1^a z_2^b-z_1^b z_2^a).
```

Use Section 2 with the harmonic sums as values. At and before the cut there is also the extra term $`z^I/[I(N-I)a_I]`$, strictly increasing since $`a_I`$ has degree $`I-1`$ with positive coefficients. After the cut the increase is strict if $`k<N`$ and $`j\ge2`$, by the pair $`0,1`$. In the remaining cases the ratio is constant. In the notation of [1, Definition 6.2], the decision polynomial is the dot product multiplied by $`(k-1)!/[N!(1-x)^I]`$. The coefficients of this polynomial $`a-t`$ in ascending powers have only weakly positive entries followed by weakly negative ones, with an extra negative last coefficient at and before the cut.

Consequently the positive sets for acceptance on equality are nested as claimed, as are those for strict acceptance. Taking first hits along a fixed path proves the assertion for interview times, counting the terminal interview if necessary. In the compressed path indexing of [1, Definition 4.17], subtract one from the first positive index to get the boundary index, using zero for an initially positive path. The feasible first positive row of each fixed column is likewise nondecreasing whenever it exists, with an empty column assigned $`N+1`$. These are comparisons of policies on the same histories. No coupling of randomly changing interview orders is required.

## 5. Endpoint, ties and a stronger comparison

The source uses $`x<1`$ in §3.1 and takes the limit in §6.2. At $`x=1`$ all early scores lose, so rejecting through $`I`$ is strictly optimal there. On supported later histories we have $`j=I+1`$. Then only $`h=I`$ remains and $`F=L_{N-k}(k-I)`$. This is also the limit of Section 2. The same comparison applies by the uniform order of the late scores. The ratio on each supported late history is the largest of the harmonic sums for that cell, so both nesting statements extend to the endpoint. On impossible histories one can extend the decisions by left limits. The optional cut $`I=0`$ gives the uniform game for all filters. For $`N=1`$ the only interview is compulsory.

For example, at $`N=5,I=2`$ even $`F_2(0)=13/12>1`$. At the first late record cell $`(3,3)`$ the scaled difference is $`a-t=(1+2z)(1-z)/12`$. At position 4 every column has $`F\le1/2`$. On the increasing order the stop is at 3 through $`x=1/2`$ and at 4 above it under acceptance on equality. Rejecting ties moves the switch to equality itself.

**Further result (proved).** Even $`R=C/A`$ is nondecreasing in $`x`$. We give the argument because $`C`$ and $`T`$ can differ. Index children by insertion rank $`u`$, with a star for the record child. The events counted by $`A_u`$ for nonrecord children partition the parent event counted by $`A`$. Thus

```math
R=\sum_{u=1}^k (A_u/A) R_u + (A_*/A)\max(1,R_*).
```

Starting at zero at length $`N`$, these formulas make $`R`$ a function of the same states. At $`k\ge I`$ use the old distribution of $`h`$ in Section 3. By the mass formula, $`A_*/A`$ is the mean of $`1/(k-h)`$ plus, only at the cut, $`z^I/[I(N-I)a_I]`$. For the nonrecord average draw $`h`$ with these old weights and then draw $`u`$ uniformly from $`h+1,\ldots,k`$. Indeed each allowed rank receives the component weight divided by $`k-h`$, exactly the child contribution by $`\binom{k-1}{h}/(k-h)=\binom{k}{h}/k`$.

Induct backwards for monotonicity in both $`x`$ and the column where defined. Increasing $`z`$ increases the mean of every increasing function of $`h`$ by Section 4, as does adding a largest index when $`j`$ grows. The nonrecord average increases weakly because removing the lowest ranks increases the mean of the increasing child values, and increasing the cap $`j`$ also increases them weakly. The child values themselves increase weakly with $`x`$ by induction. The record multiplier and its positive factor both increase weakly as well. Before the cut $`R_k=R_{k+1}+\max(1,R_{k+1})/k`$, finishing the proof.

## 6. Exact checks and scope

**Computed.** For $`2\le N\le8`$, every $`0\le I<N`$ and $`x`$ in $`\{0,1/5,2/5,3/7,1/2,3/5,4/5,1\}`$, `tree.py` enumerated full orders and used every insertion rank in backward induction. It checked 436,640 record prefixes counting games separately. After grouping, `odds.py` matched both $`A`$ and $`T`$ in all 2,632 states. The optimal and next-record comparisons agreed in sign. There were 17 positive-mass ties and 464 states with $`C\ne T`$. The optimal ratio never decreased across the grid where defined. For uniform $`N=5`$ at the root, replacing optimal continuation by the next record fails. The three masses $`(A,T,C)`$ times $`5!`$ were 24, 50 and 52 respectively.

For $`2\le N\le40`$ the second program expanded $`t_k a_{k+1}-a_k t_{k+1}`$ with positive integer rescaling for $`1\le k<N`$ and $`1\le j\le k+1`$, using the cut case at $`j=k+1`$. The other cases cover the post-cut formulas because the column cap fixes the polynomial. For earlier steps the identity in Section 2 suffices. All 235,300 coefficients in 11,440 comparisons were positive. This finite check concerns individual coefficients. Section 3 proves the ratio comparison directly.

**Failure controls.** Scale by $`N!b^I`$ for $`x=a/b`$ in lowest terms. At $`(N,I,k,j,x)=(5,2,3,3,3/5)`$ reversing the filter changes $`A-T`$ from $`-40`$ to $`35`$. At $`(N,I,k,x)=(5,3,3,3/7)`$, dropping the all-low term changes $`-70`$ to $`200`$. With the artificial weights indexed by the full permutation statistic of [1, Remark 5.16], proportional to six ones followed by 225, the strike advantage multiplied by $`N!`$ under these unnormalized weights at $`N=16,I=6,j=7`$ goes from $`3872016`$ at 8 to $`-409212`$ at 9. Those weights violate the filter model.

**Scope.** The proof is analytic. The programs provide finite checks only. We did not audit the source's coefficient pairing or its asymptotic bounds. The second future-work question in §6.3 about the optimal win probability is outside this result.

On 27 December 2026 JST we checked the arXiv record (v1), the source PDF, Brant Jones's list, and web searches using the identifier, title, authors, reselect, filtering, transition positions and convexity. We searched TrureTuring issues and pull requests by identifier, title and topic, retried code search by identifier and title, examined an available repository snapshot, and checked the Luminary index of 762 titles and site-restricted results. We found no matching solution in the material inspected. Initial GitHub code searches hit rate limits. Direct archive full-text queries were unavailable. We did not read all archive papers, audit the source bibliography or exhaust citations.

## References

1. Dillon Hanson, Brant Jones and Hyejin Kim, [*Reselection in the game of best choice*](https://arxiv.org/pdf/2607.27033v1), [arXiv:2607.27033v1](https://arxiv.org/abs/2607.27033v1), 29 July 2026. See [§5.3](https://arxiv.org/pdf/2607.27033v1#page=23) and [§6.3, p. 34](https://arxiv.org/pdf/2607.27033v1#page=34).
2. Search resources [Brant Jones](https://brant-jones.github.io/), [TrureTuring](https://github.com/the-omega-institute/trureturing), [Luminary Research Archive](https://research.luminaryoddities.org/papers).

## Changes

Version 1 (2026-12-27). First draft. The adjacent-position proof covers all cuts and yields nondecreasing optimal transitions in the filter.
