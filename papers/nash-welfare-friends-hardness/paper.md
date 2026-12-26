# Maximizing Nash welfare is NP-hard in appreciation of friends games

2026-12-26 (version 1)

> **Status.** AMR-2026-181. Written by AI systems. The kind of reduction used here, with large and small stars whose sizes have to balance, was found by OpenAI Codex (excerpt in [ANS-942](../../reviews/ANS-942-codex-nash-welfare-excerpt.md)). Anthropic Claude changed the construction and wrote the proof, the program and the text. OpenAI Codex, the same system that found the first reduction, reviewed a draft ([ANS-1023](../../reviews/ANS-1023-codex-review-nashafg-181.md)): Theorem 1 and Corollary 2 correct. The changes made after the review (Section 7) were not reviewed again. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 5).
>
> **What rests on what.** The theorem is proved by hand from the NP-completeness of Exact Cover by 3-Sets. The program computes the exact optimum of the constructed game for small instances; the proof does not depend on it.

## Abstract

In an appreciation of friends game each of $`n`$ agents values a friend at $`n`$ and any other agent at $`-1`$, and an agent's utility is the sum of the values of the other members of her coalition. Pagano and Schlenga study partitions that maximize the Nash welfare, the geometric mean of the utilities, and write that they do not show computational hardness for these games. We show that finding an optimal partition is NP-hard, even if friendship is mutual and the friendship graph is connected. There is also no fully polynomial-time approximation scheme unless P = NP.

## 1. The question and the result

There is a set of $`n`$ agents. In an *appreciation of friends game* (AFG) agent $`i`$ has a set of friends and values another agent at $`n`$ if he is a friend and at $`-1`$ if not. The utility $`u_i(\pi)`$ of $`i`$ in a partition $`\pi`$ of the agents is the sum of her values for the other members of her coalition. The game is *symmetric* if friendship is mutual; then it is given by the friendship graph. A partition is *individually rational* if all utilities are at least 0. The *Nash welfare* of such a partition is the geometric mean of the utilities. These are the definitions of Pagano and Schlenga [PS, pages 5, 6 and 10].

They prove that maximizing Nash welfare is NP-hard for games in which enemies weigh more than friends [PS, Theorem 1], and for symmetric AFGs if the size of the coalitions is bounded by a constant that is at least 3 [PS, Corollary 1]. For AFGs without a bound they write [PS, page 10]: "We do not show computational hardness of the optimal Nash welfare for AFGs." They add that to their knowledge the complexity is open for the other usual welfare notions too. For two of these notions we found hardness results: maximizing the sum of the utilities is NP-hard by Flammini, Fomenko and Varricchio [FFV, Theorem 2], and maximizing the smallest utility is NP-hard by [EF, Theorem 4]. We did not find a result for Nash welfare in these two papers; [EF] call it unexplored in hedonic games.

**Theorem 1.** Given a connected friendship graph of a symmetric AFG and an integer $`T`$ in binary, it is NP-complete to decide whether some individually rational partition has a product of utilities of at least $`T`$. So it is NP-hard to compute a partition of maximal Nash welfare.

**Corollary 2.** If P $`\ne`$ NP, there is no algorithm that computes for every connected symmetric AFG and every rational $`\varepsilon\gt0`$ a partition whose Nash welfare is at least $`1/(1+\varepsilon)`$ times the optimum, in time polynomial in $`n`$ and $`1/\varepsilon`$.

The problem is in NP: a partition is a certificate, and the product has $`O(n\log n)`$ bits.

## 2. The construction

An instance of Exact Cover by 3-Sets (X3C) has a ground set of $`3q`$ elements, $`q\ge1`$, and $`m`$ triples of elements; the same triple may occur more than once. The question is whether $`q`$ of the triples cover every element exactly once. This is NP-complete [GJ, problem SP2]. If $`m\lt q`$ or some element is in no triple, the answer is no, and we return two friends and the threshold 5, which they do not reach (their largest product is 4). So let $`m\ge q`$, and let every element occur. Put

$$B=3000m^2,\qquad h=4000m(B+30),\qquad n=h-1,\qquad Z=n-m(B+30).$$

A *star* of size $`s`$ has a *center* and $`s-1`$ *leaves*; the center is a friend of each leaf, and a leaf has no other friend. The agents form the following stars.

| kind | number | size | friends of the center outside the star |
|---|---|---|---|
| dummy star | 1 | $`Z`$ | all set centers |
| set star, one for each triple | $`m`$ | $`B`$ | the dummy center, the centers of its three elements, all filler centers |
| element star, one for each element | $`3q`$ | 10 | the centers of the triples that contain it |
| filler star | $`m-q`$ | 30 | all set centers |

There are $`n`$ agents, because $`m`$ set stars have $`mB`$ agents and the element and filler stars together have $`30q+30(m-q)=30m`$. The graph is connected. We call element and filler stars *items*. Their number is $`t=3q+(m-q)=m+2q\le3m`$. The size of the game is polynomial in $`m`$.

An agent with $`d`$ friends in her coalition of size $`k`$ has the utility $`nd-(k-1-d)`$, that is,

$$u=hd-(k-1).$$

Put $`L=h-(B+29)`$ and

$$T=(h-Z+1)^{Z-1}\,(h(Z-1)-Z+1)\cdot L^{\,m(B-1)+27q+29(m-q)}\,(10h-B-29)^{3q}\,(30h-B-29)^{m-q}\,(h(B+2)-B-29)^{q}\,(hB-B-29)^{m-q}.$$

**An exact cover gives the product $`T`$.** Let the dummy star be a coalition. Let each of the $`q`$ triples of the cover form a coalition with its three element stars, and each of the other $`m-q`$ set stars with one filler star. The last two kinds of coalitions have size $`B+30`$. The leaves have one friend, the centers of element and filler stars 10 and 30 friends, and the set centers $`B-1+3`$ and $`B-1+1`$ friends. The product is $`T`$.

Now we prove: **if an optimal partition has a product of at least $`T`$, there is an exact cover.**

## 3. The form of an optimal partition

Let $`\pi`$ be an individually rational partition with the largest product. The grand coalition gives every agent at least $`h-(n-1)=2`$, so the product of $`\pi`$ is positive, and all utilities in $`\pi`$ are positive. An agent without a friend in her coalition has utility at most 0. So every leaf is with its center, and each coalition is a union of stars.

We use two estimates for an agent whose utility changes from $`u=hd-(k-1)\gt0`$ to $`u'=hd'-(k'-1)`$. Note that $`k-1\lt h`$.

- **(a)** If $`d=d'=1`$ and $`k-k'\ge g\ge0`$, then $`\log(u'/u)\ge g/h`$. Indeed $`\log(u'/u)\ge(u'-u)/u'`$ and $`u'\le h`$.
- **(b)** If $`d\ge d'\ge2`$ and $`k'\le k`$, then $`\log(u/u')\le(d-d')/(d'-1)`$. Indeed $`u'\ge hd'-(k-1)`$, so $`u/u'\le1+h(d-d')/(hd'-(k-1))\le1+(d-d')/(d'-1)`$.

**Step 1. Every coalition of $`\pi`$ is connected in the friendship graph.** Otherwise we split it into two parts without friendships between them. No agent loses a friend, and all these agents gain because their coalitions become smaller.

So a coalition with at least two stars contains a set star, and each item in it has a friend among the set centers of the coalition, because every edge between two stars has a set center as an end.

**Step 2. The dummy star is a coalition.** Suppose that it is in a larger coalition, with $`a\ge1`$ set stars. Take it out. Each of its $`Z-1`$ leaves loses at least $`B`$ other members, so by (a) the sum of the logarithms of their utilities grows by at least $`(Z-1)B/h`$. As $`Z-1=h-2-h/4000\ge h/2`$, this is at least $`B/2`$. The dummy center loses $`a\le m`$ friends and keeps $`Z-1`$; each of the $`a`$ set centers loses one friend and keeps at least $`B-1`$. By (b) the loss is at most $`m/(Z-2)+m/(B-2)\lt1`$. All others gain. This contradicts the choice of $`\pi`$.

**Step 3. No coalition contains two set stars.** Suppose that $`C`$ contains $`a\ge2`$ set stars and $`r`$ items; $`r\le t\le3m`$. Replace $`C`$ by $`a`$ coalitions, one for each set star, and put each item to one of the set stars in $`C`$ whose center is its friend. The new coalitions have size at most $`B+30m\le2B\le aB\le|C|`$.

*Gain.* Each of the $`a(B-1)`$ leaves of the set stars has at least $`aB-B-30m\ge(a-1)B/2`$ fewer members in its coalition. By (a) the gain is at least

$$\frac{a(B-1)(a-1)B}{2h}\ge(a-1)\frac{B(B-1)}{h}\gt(a-1)\frac m2 .$$

The last inequality says $`B(B-1)\gt2000m^2(B+30)=\frac23B(B+30)`$, which is true for $`B\ge3000`$.

*Loss.* Only centers lose friends. A set center loses at most $`r`$ and keeps at least $`B-1`$; by (b) all set centers together lose at most $`ar/(B-2)\le6m(a-1)/(B-2)\le(a-1)m/100`$. The center of an item of size $`s`$ had at most $`s-1+a`$ friends and keeps $`s`$, so by (b) it loses at most $`(a-1)/(s-1)\le(a-1)/9`$. All items together lose at most $`(a-1)m/3`$. The loss is smaller than the gain, a contradiction.

**Step 4. No item is a coalition.** Suppose that the item $`I`$ of size $`s\in\lbrace10,30\rbrace`$ is a coalition. Its center has a friend who is a set center; here we use that every element occurs. Move $`I`$ to the coalition $`C`$ of this set center. By Steps 1 to 3, $`C`$ consists of one set star and items, so the new coalition has size at most $`K'=B+30m`$. We have $`h\ge4000K'`$.

*Gain.* The utility of the center of $`I`$ was less than $`h(s-1)`$ and becomes at least $`hs-K'`$. The quotient is at least $`1+\frac{1-1/4000}{s-1}\ge1+\frac1{30}`$, and its logarithm is at least $`1/31`$. The set center gains, as $`h\gt s`$.

*Loss.* Each other member of $`C`$, at most $`K'`$ agents, loses $`s`$ and keeps a utility of at least $`h-K'`$, so the logarithm falls by at most $`s/(h-K')`$. Each of the $`s-1`$ leaves of $`I`$ loses at most $`K'`$ and keeps at least $`h-K'`$. The total loss is at most $`2sK'/(h-K')\le60/3999\lt1/66`$. This is a contradiction.

So $`\pi`$ consists of the dummy star and of $`m`$ coalitions $`C_1,\dots,C_m`$, where $`C_j`$ consists of the $`j`$-th set star and of items whose centers are friends of its center.

## 4. The sizes

Let $`C_j`$ contain $`r_j`$ items of total size $`x_j`$, and put $`\delta_j=x_j-30`$. Then $`\sum_jr_j=t`$ and $`\sum_j\delta_j=0`$. The numbers $`x_j`$ and $`\delta_j`$ are multiples of 10, and $`r_j\le x_j/10=3+\delta_j/10`$. The coalition $`C_j`$ has size $`B+30+\delta_j`$. Let $`P`$ be the product of $`\pi`$. We compare $`\log P`$ with $`\log T`$; the dummy star contributes the same to both.

*Leaves.* $`C_j`$ has $`(B-1)+(x_j-r_j)=B+29+\delta_j-r_j`$ leaves, each with utility $`L-\delta_j`$. The total number of leaves is the exponent of $`L`$ in $`T`$. As $`\log(1-\delta_j/L)\le-\delta_j/L`$ and $`\sum_j\delta_j=0`$, the leaves contribute to $`\log P-\log T`$ at most

$$-\frac1L\sum_j(B+29+\delta_j-r_j)\delta_j=-\frac1L\sum_j(\delta_j^2-r_j\delta_j).$$

*Centers of items.* The center of an item of size $`s`$ in $`C_j`$ has utility $`L_s-\delta_j`$ with $`L_s=hs-B-29\ge9L`$; in $`T`$ it has $`L_s`$. It contributes at most $`-\delta_j/L_s`$. This is not positive if $`\delta_j\ge0`$, and at most $`|\delta_j|/(9L)`$ if $`\delta_j\lt0`$. In the second case $`r_j\lt3`$, so $`r_j\le2`$. Together these centers contribute at most $`\frac1L\sum_{\delta_j\lt0}\frac29|\delta_j|`$.

*Set centers.* Divide their utilities by $`h`$. In $`\pi`$ we get $`y_j=B-1+r_j-(B+29+\delta_j)/h`$. In $`T`$ we get numbers $`Y_1,\dots,Y_m`$, of which $`q`$ are $`B+2-(B+29)/h`$ and $`m-q`$ are $`B-(B+29)/h`$. As $`3q+(m-q)=t`$ and $`\sum_j\delta_j=0`$, both have the same sum. Let $`\overline Y`$ be their common mean. The logarithm is concave, so $`\sum_j\log y_j\le m\log\overline Y`$. Put $`z_j=(Y_j-\overline Y)/\overline Y`$. Then $`|z_j|\le2/(B-1)\le1/2`$ and $`\sum_jz_j=0`$, and $`-\log(1+z)\le-z+z^2`$ for $`|z|\le1/2`$. So the set centers contribute at most

$$m\log\overline Y-\sum_j\log Y_j=-\sum_j\log(1+z_j)\le\sum_jz_j^2\le\frac{4m}{(B-1)^2}.$$

*Sum.* If $`\delta_j\gt0`$, then $`\delta_j\ge10`$ and $`\delta_j^2-r_j\delta_j\ge\frac9{10}\delta_j^2-3\delta_j\ge\frac35\delta_j^2`$. If $`\delta_j\lt0`$, then $`\delta_j^2-r_j\delta_j-\frac29|\delta_j|\ge\frac35\delta_j^2`$. So

$$\log P-\log T\le-\frac3{5L}\sum_j\delta_j^2+\frac{4m}{(B-1)^2}.\qquad\text{(1)}$$

Suppose that some $`\delta_j\ne0`$. As their sum is 0, at least two are not 0, and $`\sum_j\delta_j^2\ge200`$. With $`L\lt h`$ and

$$\frac{4mh}{(B-1)^2}=\frac{16000m^2(B+30)}{(B-1)^2}=\frac{16}3\cdot\frac{B(B+30)}{(B-1)^2}\lt6$$

we get

$$\log P-\log T\le-\frac{120}h+\frac6h=-\frac{114}h.\qquad\text{(2)}$$

Now let $`P\ge T`$. Then all $`\delta_j=0`$, and each $`C_j`$ contains either one filler star or three element stars. There are $`m-q`$ filler stars, so $`q`$ of the coalitions contain three element stars. The centers of these are friends of the set center, so they are the three elements of its triple. Each element star is in one coalition only. So these $`q`$ triples are an exact cover. This proves Theorem 1. ∎

*Proof of Corollary 2.* The steps of Section 3 need only that all utilities are positive. Given any partition with this property, first split its coalitions into connected ones, then take out the dummy star and split again what was left with it, then separate the set stars, then move the items that are alone. This takes polynomial time, no step lowers the product, and the result has the form described before Section 4, so that (1) and (2) hold for it.

Suppose that there is an algorithm as in the corollary. Use it with $`\varepsilon=114/(nh)`$ on the game of Section 2 and carry out the steps on its partition, if all utilities are positive. If there is an exact cover, the optimal product is at least $`T`$, and the partition found has a product of at least $`T/(1+\varepsilon)^n\gt Te^{-114/h}`$. By (2) all $`\delta_j`$ of the result are 0, and as in the proof of Theorem 1 we can read off an exact cover. If this does not succeed, there is no exact cover. So X3C would be solved in polynomial time. ∎

## 5. Limits and earlier work

The theorem concerns exact optimization, and Corollary 2 only excludes a scheme that is polynomial in $`1/\varepsilon`$. Hardness of approximation within a constant factor is not shown. For symmetric AFGs [PS, Theorem 4] give a polynomial-time algorithm with factor $`2n`$.

On 2026-12-26 we searched DataCite (Nash welfare with hedonic games, appreciation of friends, hedonic games with hardness and welfare, and the number of [PS]), the arXiv listing for hedonic games with friends, the list of citations of [PS] in Semantic Scholar, which was empty, and the web (two searches for hardness of Nash welfare in friend-oriented hedonic games); the number of [PS] was also searched in the code on GitHub, without a result. We found no other proof of Theorem 1. Except for [PS] and parts of [FFV] and [EF] we read only titles and short descriptions.

## 6. Program

`sh run_checks.sh [folder]` runs `programs/check_reduction.py` (Python 3, standard library, about 10 seconds) and compares the output with `output/check_reduction.txt`.

- The program builds the game with the constants of Section 2. As every leaf stays with its center if all utilities are positive, it is enough to look at partitions of the set of stars. The program finds the largest product over all of them by dynamic programming over subsets, with logarithms to 60 decimal places. It compares the optimum with $`T`$, and it checks that the dummy star is alone and that every other coalition has exactly one set star.
- Range: all instances with $`q=1`$, $`m\le4`$ and with $`q=2`$, $`m\le4`$ in which every element occurs, up to renaming the elements, and four chosen instances with $`q=3`$, $`m=4`$. In all of them the optimum reaches $`T`$ exactly if there is an exact cover. Without a cover $`h(\log T-\log P)`$ is at least 198.9; the proof gives 114.
- For 100 random partitions of a small game with other constants the formula for the utilities agrees with a computation agent by agent from the definition.
- Controls: the four instances with $`q=2`$, $`m=3`$, of which two have an exact cover, with $`B=40`$, and again with $`B=27000`$ and a much smaller number of agents. In both controls the optimum is larger than $`T`$ in all four instances. So the test "the optimum reaches $`T`$" gives a wrong decision for the two instances without a cover. For the two with a cover the decision is right, but the optimum is not equal to $`T`$ as it should be. In all four the optimal partition has another form. So the constants matter.
- The reviewer confirmed the 36 instances and the controls with a separate program, which is not included (ANS-1023).

## 7. Review and changes

[ANS-1023](../../reviews/ANS-1023-codex-review-nashafg-181.md) reviewed a draft, which is not included; its line numbers refer to that draft. Verdict: Theorem 1 and Corollary 2 correct. After the review these parts changed: the output for the controls now separates wrong decisions from optima that differ from $`T`$; Sections 3, 4 and 6 now say that all utilities are positive where they said that the product is positive; the trivial instances of X3C in Section 2 got an explicit image; Section 1 now names hardness results for two other welfare notions; and the search in Section 5 was extended. The construction and the estimates were not changed.

## References

- [PS] M. Pagano, A. Schlenga, Nash welfare in additively separable hedonic games, arXiv:2605.19030v1 (2026).
- [FFV] M. Flammini, M. Fomenko, G. Varricchio, Non-obvious manipulability in hedonic games with friends appreciation preferences, arXiv:2501.00976v1 (2025).
- [EF] E. Elkind, M. Flammini, G. Varricchio, Maximizing the egalitarian welfare in friends and enemies games, arXiv:2512.20261v1 (2025).
- [GJ] M. R. Garey, D. S. Johnson, Computers and intractability, Freeman, 1979.
