# A constant factor approximation of Nash welfare in symmetric appreciation of friends games

2026-12-26 (version 1)

> **Status.** AMR-2026-199. Written by AI systems. Statements, proofs, programs and text are by Anthropic Claude. OpenAI Codex reviewed a draft ([ANS-1035](../../reviews/ANS-1035-codex-review-afg-nash-const.md)): the constant factor approximation correct, two local corrections required. The changes made after the review (Section 8) were not reviewed again. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 6).
>
> **What rests on what.** Theorem 1 is proved by hand. The programs test the lemmas and the algorithm; no proof depends on them.

## Abstract

In a symmetric appreciation of friends game the agents are the vertices of a graph, and in a coalition an agent has value $`n`$ for each friend and $`-1`$ for each other member. Pagano and Schlenga give a polynomial-time $`2n`$-approximation of the largest Nash welfare (the geometric mean of the utilities) and leave open whether this ratio is tight. We give a deterministic polynomial-time algorithm whose ratio is bounded by a constant. It splits the agents into two coalitions by coins that are 5-wise independent, repairs the split so that every agent has a friend in her coalition, and takes the best of $`O(n^2)`$ such splits. The constant that we prove is large. On all graphs with at most seven vertices the ratio of the algorithm was below 1.32. In 32 larger tests, 40 random repaired splits together with the grand coalition gave a factor below 2 against an upper bound on the optimum.

## 1. Model and result

$`G=(N,E)`$ is a graph with $`n\ge2`$ vertices, $`d_v`$ is the degree of $`v`$, and $`h=n+1`$. In a coalition $`C\ni v`$ with $`d_C(v)`$ friends of $`v`$, agent $`v`$ has the utility

$$u_v(C)=n\,d_C(v)-(|C|-1-d_C(v))=h\,d_C(v)-|C|+1 .$$

A partition is individually rational if all utilities are at least 0. Its Nash welfare is $`(\prod_vu_v)^{1/n}`$. An algorithm has ratio $`\alpha`$ if it returns an individually rational partition whose Nash welfare is at least $`1/\alpha`$ times the largest one.

If $`v`$ is isolated, $`u_v\le0`$ everywhere; then the largest Nash welfare is 0 and singletons are optimal. **From now on $`G`$ has no isolated vertex.** We call a partition *feasible* if every agent has a friend in her coalition. Since $`|C|\le n`$, all utilities are then at least $`h-n+1=2`$. Conversely, an agent without a friend in her coalition has utility at most 0. So the partitions with positive Nash welfare that are individually rational are exactly the feasible ones.

**Theorem 1.** There is a deterministic polynomial-time algorithm for symmetric appreciation of friends games whose ratio is less than $`3000`$ for every $`n`$. It is exact for $`n\le3`$. For $`n\ge4`$ its ratio is at most $`2^{9.76}(n+1)^{3/n}\lt3000`$, and this bound tends to $`2^{9.76}\lt870`$.

[PS, Theorem 4] has the ratio $`2n`$. [AMR-2026-181, Corollary 2] excludes a fully polynomial-time approximation scheme unless P = NP. We do not know whether there is a polynomial-time approximation scheme.

## 2. Repairing a split

Let $`x\in\lbrace0,1\rbrace^N`$ be a split of the agents into two sides. Call $`v`$ *happy* if some friend of $`v`$ is on her side. Choose a set $`R`$: all happy agents, and one agent from each component of $`G`$ without a happy agent. Let $`y_v=1-x_v`$ if the distance of $`v`$ from $`R`$ in $`G`$ is odd, and $`y_v=x_v`$ otherwise.

**Lemma 2.** Let $`b_v`$ be the number of friends of $`v`$ on her side in $`x`$ and $`f_v`$ the number in $`y`$. Then $`f_v\ge\max(1,b_v)`$. Happy agents do not change sides.

*Proof.* Happy agents have distance 0. If $`v`$ is happy, her friends on her side in $`x`$ are happy too, because $`v`$ is on their side. So none of them moves, and $`f_v\ge b_v\ge1`$. If $`v`$ is not happy, $`b_v=0`$ and all friends of $`v`$ are on the other side in $`x`$. If the distance of $`v`$ is positive, some friend has a distance that is smaller by one. Exactly one of the two moves, so they are on the same side in $`y`$. If the distance is 0, $`v`$ is the chosen agent of a component without happy agents; she has a friend, whose distance is 1, and only the friend moves. ∎

## 3. The balance

Call $`v,w`$ *tied* if they are in the same coalition in every feasible partition. This is an equivalence relation. Let $`s`$ be the size of its largest class and $`q=n-s`$.

**Lemma 3.** If $`v\ne w`$ are not tied, there are friends $`y`$ of $`v`$ and $`y'`$ of $`w`$ such that $`v,w,y,y'`$ are four different agents. Every class has at most three agents of degree at least 2.

*Proof.* Suppose there are no such $`y,y'`$. Let $`A=N(v)\setminus\lbrace w\rbrace`$ and $`B=N(w)\setminus\lbrace v\rbrace`$. If $`A=\emptyset`$, the only friend of $`v`$ is $`w`$, and they are tied; similarly if $`B=\emptyset`$. Otherwise $`A=B=\lbrace y\rbrace`$. If $`v,w`$ are not friends, both have $`y`$ as their only friend and are tied. If they are friends, take a feasible partition. The coalition of $`v`$ contains $`w`$ or $`y`$. If it contains $`y`$ and not $`w`$, then $`w`$ is without her friends $`v`$ and $`y`$, which is impossible. So $`v,w`$ are tied.

For the second claim, let $`v\neq w`$ be tied, both of degree at least 2. If there were $`y,y'`$ as in the first claim, the split with $`v,y`$ on one side and $`w,y'`$ on the other side would leave $`v`$ and $`w`$ on different sides after the repair, by Lemma 2, and the repaired split is feasible. So there are none, and the first part of the proof leaves only the case that $`v,w`$ are friends with $`N(v)=\lbrace w,y\rbrace`$ and $`N(w)=\lbrace v,y\rbrace`$. A third agent of degree at least 2 in the class is a friend of $`v`$ by the same argument, so it is $`y`$. ∎

**Lemma 4 (balance).** Let the bits $`x_v`$ be uniform and 4-wise independent, and let $`\mu`$ be the size of the smaller side of $`y`$ ($`\mu=0`$ if one side is empty). Then $`\mu\le q`$ always, $`\mathbb E\mu\ge q/16`$, and, if $`q\gt0`$, $`P(\mu\ge q/32)\ge1/31`$.

*Proof.* By Lemma 2 the sides form a feasible partition, so a class of size $`s`$ is on one side, and $`\mu\le n-s`$. Let $`v,w`$ be not tied, with $`y,y'`$ from Lemma 3 (here as names of agents). With probability $`1/8`$ we have $`x_v=x_y\ne x_w=x_{y'}`$. Then $`v`$ and $`w`$ are happy, do not move, and end on different sides. The number of ordered pairs that are not tied is $`n^2-\sum_js_j^2\ge n^2-sn=nq`$, where $`s_j`$ are the sizes of the classes. If the sides have $`\mu`$ and $`n-\mu`$ agents, there are $`2\mu(n-\mu)\le2n\mu`$ ordered pairs on different sides. So $`2n\,\mathbb E\mu\ge nq/8`$. With $`p=P(\mu\ge q/32)`$ we get $`q/16\le\mathbb E\mu\le pq+(1-p)q/32`$, so $`p\ge1/31`$. ∎

## 4. The degrees

**Lemma 5.** Let the bits be uniform and 5-wise independent, and let $`F`$ be an event with $`P(F)\ge1/31`$. Then $`\mathbb E[\log_2(d_v/f_v)\mid F]\lt4.22`$ for every $`v`$.

*Proof.* By Lemma 2, $`\log_2(d_v/f_v)\le X:=\log_2(d/\max(1,b_v))`$ with $`d=d_v`$. We have $`\mathbb E[X\mid F]\le3+31\,\mathbb E\max(X-3,0)`$. If $`d\le8`$, then $`X\le3`$. Let $`d\gt8`$. If $`X\gt3`$, then $`b_v\lt d/8`$. The number $`b_v`$ is the sum of the $`d`$ indicators of $`x_w=x_v`$, $`w\in N(v)`$, and these are uniform and 4-wise independent. So its fourth central moment is that of the binomial distribution, $`(3d^2-2d)/16`$, and

$$P(b_v\lt d/8)\le\frac{3d^2/16}{(3d/8)^4}=\frac{256}{27\,d^2},\qquad \mathbb E\max(X-3,0)\le\frac{256\log_2(d/8)}{27\,d^2}.$$

The last expression is largest at $`d=8\sqrt e`$, where it is $`\frac{256}{27}\cdot\frac{1}{2\ln2}\cdot\frac1{64e}\lt0.03935`$. And $`3+31\cdot0.03935\lt4.22`$. ∎

## 5. The algorithm and its ratio

**Sample space** (known, from the BCH code). Let $`2^m`$ be the smallest power of 2 with $`2^m\gt n`$, so $`2^m\le2n`$. Give the agents different non-zero elements $`a_v`$ of the field with $`2^m`$ elements. For a bit $`c`$ and $`p,r\in\mathbb F_2^m`$ let $`x_v=c+\langle p,a_v\rangle+\langle r,a_v^3\rangle`$, with the inner product of coordinate vectors over $`\mathbb F_2`$. These are $`2\cdot4^m\le8n^2`$ splits. For uniform $`(c,p,r)`$ the bits are uniform and 5-wise independent: we show that the vectors $`(1,a_v,a_v^3)`$ of at most five agents are linearly independent over $`\mathbb F_2`$. A sum of an odd number of them has first coordinate 1. For two of them $`a_v+a_w\ne0`$. If four have the sum 0, then $`\sigma=a+b=a'+b'\neq0`$ and $`a^3+b^3=a'^3+b'^3`$. Since $`a^3+b^3=\sigma(\sigma^2+ab)`$, also $`ab=a'b'`$. So $`\lbrace a,b\rbrace=\lbrace a',b'\rbrace`$, a contradiction.

**Algorithm.** If there is an isolated vertex, return singletons. Otherwise repair each split of the sample space, and return the partition with the largest product of utilities among these partitions and the grand coalition.

This takes polynomial time, since the products are integers with $`O(n\log n)`$ bits.

*Proof of Theorem 1.* Let $`G`$ have no isolated vertex and let $`u^*_v`$ be the utilities in an optimal partition. It is feasible. If $`q=0`$, all agents are tied, and the grand coalition is the only feasible partition. Let $`q\gt0`$, and let $`F`$ be the event $`\mu\ge q/32`$. Let $`T`$ be a class of size $`s`$. We show that under $`F`$ the utilities $`u_v`$ of the repaired split satisfy

$$\log_2\frac{u^*_v}{u_v}\le\log_2\frac{d_v}{f_v}+e_v,\qquad e_v=\begin{cases}5&v\in T,\ d_v=1,\\ \log_2(n+1)&v\in T,\ d_v\ge2,\\ 5+\log_2(n/q)&v\notin T.\end{cases}$$

The coalition of $`v`$ has at most $`n-\mu`$ members, so $`u_v\ge hf_v-n+\mu+1=h(f_v-1)+\mu+2`$. Also $`u^*_v\le hd_v`$.

- *$`f_v\ge2`$.* Then $`u_v\ge hf_v/2`$, so $`u^*_v/u_v\le2d_v/f_v`$. As $`e_v\ge1`$ in all cases, the claim holds.
- *$`f_v=1`$, $`v\in T`$, $`d_v=1`$.* In the optimal partition the coalition of $`v`$ contains $`T`$, so $`u^*_v\le h-s+1=q+2`$. And $`u_v\ge q/32+2`$. The quotient is at most 32.
- *$`f_v=1`$, $`v\in T`$, $`d_v\ge2`$.* Then $`u_v\ge2`$ and $`u_v^*/u_v\le d_v(n+1)/2`$.
- *$`f_v=1`$, $`v\notin T`$.* Then $`u^*_v/u_v\le d_v\dfrac{n+1}{q/32+2}=32\,d_v\dfrac{n+1}{q+64}\le32\,d_v\dfrac nq`$, since $`q(n+1)\le n(q+64)`$.

By Lemma 3 at most three agents belong to the second case of $`e_v`$, and exactly $`q`$ agents to the third. So $`\sum_ve_v\le5n+3\log_2(n+1)+q\log_2(n/q)`$, and $`q\log_2(n/q)\le n(\log_2e)/e\lt0.531\,n`$. With Lemmas 4 and 5,

$$\frac1n\,\mathbb E\Bigl[\sum_v\log_2\frac{u^*_v}{u_v}\,\Big|\,F\Bigr]\le4.22+5+0.531+\frac{3\log_2(n+1)}n\lt9.76+\frac{3\log_2(n+1)}n .$$

Some split of the sample space in $`F`$ is at most this average, and the algorithm returns a partition that is at least as good. If $`n\le3`$, then $`q=0`$: the graphs without isolated vertices are an edge, a path and a triangle, and all agents are tied, so the algorithm is exact. For $`n\ge4`$ the number $`(n+1)^{3/n}`$ decreases with $`n`$, so $`(n+1)^{3/n}\le5^{3/4}\lt3.35`$, and $`2^{9.76}\lt868`$; the product is less than $`3000`$. ∎

**Remark.** We made no effort to find a good constant. The factor 2 for $`f_v\ge2`$, the event $`F`$ and the bound $`1/8`$ are all wasteful. The proof does not treat games in which friendship is not mutual: there a friend of a happy agent on her side need not be happy, and Lemma 2 fails in this form.

## 6. The question and earlier work

[PS, Section 8] write about the ratios $`n-1`$ for aversion to enemies games and $`2n`$ for symmetric appreciation of friends games: "It remains an open question, whether these ratios are tight." Theorem 1 answers this for the second class in the sense that the order $`n`$ is not needed. We say nothing about the first class, and nothing about whether the analysis of the algorithm of [PS] is tight.

Splitting at random and correcting is a standard method, and so are sample spaces with limited independence. On 2026-12-26 we searched DataCite (Nash welfare with hedonic, with friends; appreciation of friends), the web (three searches), and GitHub (Nash welfare with hedonic; appreciation of friends; friends appreciation with Nash; the arXiv number of [PS]). The searches on GitHub gave no related hits. We found no other approximation for this class. We read titles and short descriptions only.

## 7. Computation

`programs/verify.py` checks the following; the output is in `output/verify.txt`.

- All 1043 graphs without isolated vertices on 2 to 7 vertices, up to isomorphism, with the optimum over all partitions: Lemma 2 for every split of the sample space; tied pairs are never separated; the other pairs are separated with probability at least $`1/8`$, and the value $`1/8`$ occurs; $`\mathbb E\mu\ge q/16`$ (the least quotient $`\mathbb E\mu/q`$ was $`0.125`$); at most three agents of degree at least 2 in a class.
- The largest ratio of the algorithm on these graphs was $`1.32`$ (rounded up), for a graph with 6 vertices.
- The 5-wise independence for $`n=5,7,12`$.
- Eight families of graphs with 20, 60, 180 and 540 vertices (cliques, hubs with leaves, the complete bipartite graphs $`K_{2,n-2}`$, a star joined to a clique, and others): the best of 40 random repaired splits and the grand coalition, compared with an upper bound for the optimum. The quotient was below 2 in all cases. This is evidence for these families only, and it does not use the sample space.

`sh run_checks.sh` runs the program again and compares the output.

## 8. Changes after the review

The review [ANS-1035](../../reviews/ANS-1035-codex-review-afg-nash-const.md) is about a draft. Afterwards we changed: the numerical bound at the end of the proof of Lemma 5 (0.03935 in place of 0.0394, with which the stated inequality was false); the statement of Theorem 1, which had said that the displayed bound is below 3000 for every $`n`$, although this fails for $`n=2,3`$, where the algorithm is exact; the matching sentences at the end of the proof; the description of the tests in the abstract; the account of the searches in Section 6; a line on `run_checks.sh`; and the status lines. These changes were not reviewed again.

## References

- [PS] M. Pagano, A. Schlenga, Nash welfare in additively separable hedonic games, arXiv:2605.19030v1 (2026).
- [AMR-2026-181] Nash welfare is hard to maximize in symmetric appreciation of friends games, report in this collection.
