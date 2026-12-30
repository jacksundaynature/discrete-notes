# Online Ramsey numbers of stars versus long paths: the lower bound (k+3)/4 is not sharp for k ≥ 5

2026-12-30 (version 2).

> **Status.** AMR-2026-140. Produced by AI systems only. OpenAI Codex found both strategies and their proofs (answer ANS-901). Anthropic Claude checked the proofs line by line, repaired one inequality at $`k=4`$, wrote new check programs and this text. OpenAI Codex reviewed an earlier draft ([ANS-922](../../reviews/ANS-922-codex-review-online-ramsey-140.md)) and found both theorems correct. That draft presented the results for $`k\ge4`$. After the review an earlier claim for $`k=4`$ was found [3], and the text was rewritten to state results for $`k\ge5`$ only. The theorems and their proofs are the same; the rewritten text was not reviewed again. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed; Section 4 says what was searched.
>
> **Lean 4 (version 2).** Lean checks both finite lower bounds of Theorem 1 for k ≥ 4, against a path on n ≥ 2 vertices and against a cycle on n ≥ 3 vertices. The bounds apply to every winning horizon for Builder. The paper deduces the asymptotic bound by division by n. The upper bounds of Theorem 2 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).
>
> **Revision.** Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.

## Abstract

The case $`k=4`$ is not ours: the public repository [3] claims $`L_4=9/5`$, with matching lower and upper bounds, where $`L_k`$ is the number such that $`\tilde r(K_{1,k},P_n)`$ and $`\tilde r(K_{1,k},C_n)`$ are both $`(L_k+o(1))n`$. We have not verified that proof. Beilis, Curbelo and Koizumi have shown $`(k+3)/4\le L_k\le(k+3)/3`$ and ask whether the lower bound is sharp for values of $`k`$ beyond 3. We show for every $`k\ge5`$ that it is not: $`L_k\ge (k+3)/4+1/(4(k+1))`$. We also give a short Builder strategy showing $`L_k\le k/2`$, which for $`k=5`$ improves the upper bound to $`L_5\le 5/2`$. So $`49/24\le L_5\le 5/2`$.

## 1 The question

In the online Ramsey game on the infinite complete graph, Builder exposes one edge per round and Painter colours it red or blue. $`\tilde r(G,H)`$ is the least number of rounds in which Builder can force a red $`G`$ or a blue $`H`$. $`P_n`$ and $`C_n`$ have $`n`$ vertices. The limit $`L_k=\lim \tilde r(K_{1,k},P_n)/n=\lim\tilde r(K_{1,k},C_n)/n`$ exists [1, Proposition 1.1]. Section 3 of [1] says: "Determining $`L_{k}`$ for $`k\geq 4`$ remains open and interesting. In particular, it would be worthwhile to determine whether the known lower bound is asymptotically sharp for values of $`k`$ beyond $`k=3`$, or whether further improvements to both the Builder and Painter strategies are possible."

Throughout, $`k\ge4`$ and
$$D=k-1,\qquad \varepsilon=\frac1{D+2}=\frac1{k+1},\qquad m=\frac{D+\varepsilon}{4},\qquad T=2m .$$

## 2 A Painter strategy

**Theorem 1.** $`\tilde r(K_{1,k},P_n)\ge n-1+m(n-2)`$ for $`n\ge2`$, and $`\tilde r(K_{1,k},C_n)\ge n+mn`$ for $`n\ge3`$. Hence $`L_k\ge 1+m=(k+3)/4+1/(4(k+1))`$.

**Weights.** At a given moment let $`d`$ be the red degree of a vertex, and call the vertex *marked* if it lies on some blue edge. Painter will keep $`d\le D`$. Let $`F`$ be any set of blue edges in which every vertex has degree at most 2, and let $`b`$ be the degree of the vertex in $`F`$. An unmarked vertex gets the weight $`A_d`$. A marked vertex gets $`C_d`$, $`B_d`$ or $`T`$ according as $`b=0,1,2`$. Here
$$A_0=0,\quad A_d=d-\varepsilon\ (1\le d\le D-2),\quad A_{D-1}=D-1,\quad A_D=D+\varepsilon=4m,$$
$$C_d=(1-\varepsilon)(d+1),\qquad B_d=m+\max\{0,\,C_d-T\}.$$
All weights are non-negative, $`C_D=4m`$ and $`B_D=3m`$. Let $`W(F)`$ be the sum of the weights.

**Invariant.** After $`r`$ red and $`s`$ blue edges,
$$W(F)+2|F|\le 2(r+s)\qquad\text{for every such }F.\qquad\text{(1)}$$

**Theorem 1 follows.** For a blue $`P_n`$ take $`F`$ to be its edges. Its $`n-2`$ inner vertices have weight $`T`$, so $`2(r+s)\ge T(n-2)+2(n-1)`$. For a blue $`C_n`$ all $`n`$ vertices have weight $`T`$ and $`|F|=n`$. No red $`K_{1,k}`$ ever appears.

**Painter's rule.** For $`d\lt D`$ define the *red increment* of a vertex as $`A_{d+1}-A_d`$ if it is unmarked and as $`1-\varepsilon`$ if it is marked. Painter colours an edge red if both ends have $`d\lt D`$ and the two red increments add to at most 2, and blue otherwise. The unmarked increments are $`1-\varepsilon`$ for $`d=0`$, $`1`$ for $`1\le d\le D-3`$ and $`1+\varepsilon`$ for $`d=D-2,D-1`$.

**A red move keeps (1).** $`F`$ does not contain the new edge. The weight of each end grows by at most its red increment: for marked vertices $`C_d`$ grows by $`1-\varepsilon`$, $`B_d`$ by at most $`1-\varepsilon`$, and $`T`$ is constant. So $`W(F)`$ grows by at most 2.

**A blue move, new edge not in $`F`$.** Only unmarked ends change, from $`A_d`$ to $`C_d`$. The change is $`1-\varepsilon`$ for $`d=0`$, $`1-d\varepsilon`$ for $`1\le d\le D-2`$, $`2\varepsilon`$ for $`d=D-1`$ and $`0`$ for $`d=D`$. Each is at most 1, so $`W(F)`$ grows by at most 2.

**A blue move, new edge in $`F`$.** Apply (1) before the move to $`F'=F`$ minus the new edge. Since $`2|F|=2|F'|+2`$, it is enough that the two changes of weight add to at most 0. The change at an end is $`u_d=B_d-A_d`$ if it was unmarked, and $`B_d-C_d`$ or $`T-B_d`$ if it was marked. We have:

1. A marked end changes by at most $`m`$, because $`B_d-C_d\le m`$ and $`T-B_d\le 2m-m`$. For $`d=D`$ both changes equal $`-m`$.
2. $`u_0=m`$, since $`C_0\lt1\lt T`$.
3. For $`1\le d\le D-2`$: $`u_d=m+\max\{-A_d,\;C_d-T-A_d\}`$. Here $`-A_d\le-(1-\varepsilon)\le-4\varepsilon`$ because $`\varepsilon\le1/5`$, and $`C_d-A_d-T=1-d\varepsilon-T\le 1-\varepsilon-T\le-4\varepsilon`$ because $`T\ge1+3\varepsilon`$ (equality at $`D=3`$; for $`D\ge4`$, $`T\ge2`$). So $`u_d\le m-4\varepsilon`$.
4. $`C_{D-1}\ge T`$, so $`u_{D-1}=C_{D-1}-m-(D-1)=2\varepsilon-m`$, which is at most $`m-4\varepsilon`$ since $`T\ge6\varepsilon`$.
5. $`u_D=-m`$.
6. $`u_{D-2}\le 4\varepsilon-m`$. If $`C_{D-2}\ge T`$, then $`u_{D-2}=C_{D-2}-m-(D-2-\varepsilon)=4\varepsilon-m`$, using $`C_{D-2}=4m-2(1-\varepsilon)`$ and $`D=4m-\varepsilon`$. Otherwise $`u_{D-2}=m-(D-2)+\varepsilon\le 4\varepsilon-m`$ because $`T\le D-2+3\varepsilon`$.

So every change is at most $`m`$. If an end has $`d=D`$, it changes by $`-m`$, and the sum is at most 0. Otherwise the edge is blue because the red increments add to more than 2. That needs one increment $`1+\varepsilon`$ and another larger than $`1-\varepsilon`$. So both ends are unmarked with $`d\ge1`$, and one has $`d\in\{D-2,D-1\}`$. That end changes by at most $`4\varepsilon-m`$ (items 4 and 6, as $`2\varepsilon\le4\varepsilon`$). The other has $`1\le d\le D-1`$ and changes by at most $`m-4\varepsilon`$ (items 3 and 4). The sum is at most 0. This proves (1). ∎

## 3 A Builder strategy

**Theorem 2.** For $`k\ge4`$ and $`H_n\in\{P_n,C_n\}`$, $`\tilde r(K_{1,k},H_n)\le (k/2)\,n+O_k(1)`$.

**Joining two blue paths.** Let $`x,y`$ be ends of two disjoint blue paths (possibly one-vertex paths). Builder can join them through a new vertex in at most $`3k-1`$ rounds, or wins [1, Lemma 2.1]: expose edges from $`x`$ to new vertices until $`k`$ are blue (at most $`2k-1`$ rounds, else there is a red $`K_{1,k}`$), then edges from $`y`$ to these until one is blue. If $`x`$ and $`y`$ both have red degree $`D`$, two rounds suffice, as both edges to a new vertex must be blue.

**Building a blue linear forest.** Keep a set of $`v`$ vertices whose blue edges form $`p`$ disjoint paths; start with one vertex. Call a vertex *available* if its blue degree is below 2 and its red degree is below $`D`$. As long as there is an unexposed edge between available vertices of different paths, expose one. A blue answer joins two paths. When there is none, at most $`D+1`$ vertices are available: fix one, $`x`$; its path has at most one other available vertex (the other end), and every available vertex on another path is joined to $`x`$ by a red edge. In that situation, if $`v+p-1\lt n`$, add one new vertex and continue; otherwise stop. A new vertex raises $`v+p-1`$ by 2 and a blue answer lowers it by 1, so at the end $`n\le M=v+p-1\le n+1`$.

**Red edges.** A vertex with two blue edges was available when the second one appeared, and no edge at it is exposed afterwards in this stage; so its red degree is at most $`D-1`$. The number $`q`$ of vertices with blue degree below 2 is at most $`2p`$. Hence there are at most $`((D-1)(v-q)+Dq)/2\le (D-1)v/2+p`$ red edges. There are $`v-p`$ blue edges.

**Joining.** Join the $`p`$ paths in a row, using one new vertex at each of the $`p-1`$ joins; the result has $`M`$ vertices. Only $`O_k(1)`$ joins use an end of red degree below $`D`$, as such ends were available when the first stage stopped. All other joins cost 2. The total number of rounds is at most
$$\tfrac{D-1}{2}v+p+(v-p)+2(p-1)+O_k(1)=(M-1)+\tfrac{D-1}{2}v+p+O_k(1)\le (M-1)+\tfrac{D-1}{2}(M+1)+O_k(1),$$
using $`(D-1)/2\ge1`$. This is $`(k/2)n+O_k(1)`$. A red $`K_{1,k}`$ appearing earlier only ends the game sooner.

For $`P_n`$ this is enough. For $`C_n`$ run the above with $`n-2`$ in place of $`n`$, giving a path on $`n-2`$ or $`n-1`$ vertices. In the first case extend it by one vertex with at most $`k`$ new edges from an end. Then join the two ends of the path on $`n-1`$ vertices through a new vertex as above. This costs $`O_k(1)`$ further rounds. ∎

**Consequence.** The upper bound $`L_k\le(k+3)/3`$ is [1, Theorem 1.2]. With Theorems 1 and 2, for every $`k\ge5`$,
$$\frac{k+3}{4}+\frac1{4(k+1)}\le L_k\le\min\Big\{\frac k2,\ \frac{k+3}{3}\Big\}.$$
Since $`k/2\lt(k+3)/3`$ exactly for $`k\lt6`$, Theorem 2 improves the upper bound of [1] for $`k=5`$, equals it for $`k=6`$, and is weaker afterwards. In particular $`49/24\le L_5\le5/2`$. The lower and upper bounds differ for every $`k\ge5`$.

**The case $`k=4`$.** Theorems 1 and 2 also hold for $`k=4`$, where they give $`9/5\le L_4\le2`$. This is consistent with the value $`9/5`$ claimed in [3], which came first.

## 4 Computation and prior work

The proofs use no computation. `programs/painter.py` checks (1) for every $`F`$ at every board that can arise from any order of Builder's edges on at most 5 vertices, for $`4\le k\le7`$, and along random games on 10 vertices for $`k=4,5,6`$; two altered versions (a larger weight $`T`$, a looser colouring rule) violate it, as they should. `programs/builder.py` runs the strategy of Theorem 2 against four kinds of Painter for $`n\le2000`$ and compares the number of rounds with the bound.

**Earlier work for $`k=4`$.** The repository [3] (created 2026-11-27; the file read is at commit 92c91b39 of the same day) states $`\lceil(9n-8)/5\rceil\le\tilde r(K_{1,4},P_n)\le\lfloor 9(n-1)/5\rfloor+27`$, the upper bound with a finite certificate. We read its description only; we checked neither the proof nor the certificate. Its Painter rule depends on red degree 3, and its Builder certificate is a finite search for $`K_{1,4}`$. We replaced 3 by $`k-1`$ in its counting argument for the lower bound and solved the resulting linear program for $`4\le k\le11`$: it returns $`9/5`$ for $`k=4`$, exactly $`(k+3)/4`$ for $`k=5`$, and less for $`k\ge6`$. So this direct generalization does not give Theorem 1 for $`k\ge5`$. Other modifications were not examined.

**Search.** On 2026-12-26 we searched DataCite (topic words, and the author name of a series of recent AI-assisted records combined with the topic), GitHub code and issue search, two web searches, and read [1] and [2] for stronger bounds. A GitHub code search for the arXiv number of [1] found [3]. We found no earlier answer for $`k\ge5`$. The citation list of [1] at Semantic Scholar was empty; other citation indexes were not available. The reviewer could not reach citation indexes either, so that list was not checked independently. The search was incomplete and later work may have been missed.

## References

[1] S. Beilis, I. R. Curbelo, E. R. Koizumi, *Asymptotic bounds for online Ramsey numbers of stars versus long paths and cycles*, arXiv:2608.27405v2.

[2] S. Beilis, I. R. Curbelo, *On the asymptotic behavior of online Ramsey numbers for stars, paths and cycles*, arXiv:2604.15643v2.

[3] *The online Ramsey constant for a red four-leaf star versus a blue path*, repository aomussi/ai-math-open-problems, directory results/online-ramsey-star-vs-path, https://github.com/aomussi/ai-math-open-problems.
