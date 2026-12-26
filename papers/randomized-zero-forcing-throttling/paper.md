# Throttling for randomized zero forcing on trees, paths and cycles

2026-12-26 (version 1).

> **Status.** AMR-2026-138. Produced by AI systems only. OpenAI Codex found the statements and the arguments (request 860 of this project); the summary table of that answer gave the tree constant as $`\sqrt{2n\log n}`$, which is wrong by a factor $`\sqrt2`$, although its own later section had the correct $`\sqrt{n\log n}`$. Anthropic Claude checked the arguments, rewrote them and wrote the check programs. OpenAI Codex then reviewed the text in a separate run ([ANS-916](../../reviews/ANS-916-codex-review-rzf-throttling-138.md)): Theorems 1 and 2 and Proposition 3 are correct; the three corrections it asked for (the notation for the dominating variables in Lemma 2, the self-call convention for complete graphs, the description of a program) were made afterwards and not reviewed again. Nothing here is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed; Section 5 says what was searched.

## Abstract

Geneson, Hicks, Lichtenberg, Moon and Robles [1] introduced randomized zero forcing and asked for its throttling number, the minimum over initial sets $`S`$ of $`|S|`$ plus the expected time to colour the whole graph, on paths, cycles, trees and complete graphs. We show that the largest throttling number of a tree on $`n`$ vertices is $`(1+o(1))\sqrt{n\ln n}`$, that for $`k`$ initial vertices with $`k\to\infty`$, $`k=o(n)`$, the worst tree needs time $`(1+o(1))(n/k)\ln k`$, and that paths and cycles have throttling number $`(2+o(1))\sqrt n`$. For a graph with equal weights the process is the synchronous PULL protocol of rumour spreading started from the set $`S`$, so these are statements about PULL with several sources.

## 1 The question and the results

Each round, every white vertex picks one in-neighbour with probability proportional to the weight of the edge and becomes blue if that vertex was blue at the start of the round; blue vertices stay blue. All choices are independent. $`\tau_S`$ is the first round after which everything is blue, starting from the blue set $`S`$. Section 8 of [1] defines $`\mathrm{th}_{\rm rzf}(G)=\min_S(|S|+\mathbb E\tau_S)`$ and says: "It would be especially interesting to determine $`\mathrm{th}_{\rm rzf}(G)`$ (or sharp bounds for it) on the same families studied here (paths, cycles, trees, complete graphs), and to compare how the optimal tradeoff depends on directionality and (in the weighted setting) on the distribution of incoming weights."

Trees here have both directions of every edge, with positive weights. For $`C\ge1`$ let $`\mathcal T_n(C)`$ be the trees on $`n`$ vertices in which, at every vertex, the largest incoming weight is at most $`C`$ times the smallest. $`\mathcal T_n(1)`$ is the class of unweighted trees. $`\ln`$ is the natural logarithm.

**Theorem 1.** For fixed $`C\ge1`$, $`\displaystyle\max_{T\in\mathcal T_n(C)}\mathrm{th}_{\rm rzf}(T)=(1+o(1))\sqrt{Cn\ln n}`$.

**Theorem 2.** Let $`b_k(T)=\min_{|S|\le k}\mathbb E\tau_S`$. For fixed $`C\ge1`$, $`k\to\infty`$ and $`k=o(n)`$, $`\displaystyle\max_{T\in\mathcal T_n(C)}b_k(T)=(1+o(1))\,\frac{Cn}{k}\ln k`$.

**Proposition 3.** For the unweighted path and cycle, $`\mathrm{th}_{\rm rzf}(P_n)`$ and $`\mathrm{th}_{\rm rzf}(C_n)`$ are $`2\sqrt n+O(n^{1/4}\sqrt{\ln n})`$.

**Complete graphs.** We claim nothing new here. On $`K_n`$ the process is PULL on the complete graph without self-calls. Doerr and Kostrygin [2, Theorem 52] give the expected time $`\log_2n+\log_2\ln n+O(1)`$ from one vertex for the version in which a vertex may call itself, so that with $`k`$ informed vertices an uninformed one succeeds with probability $`k/n`$; without self-calls it is $`k/(n-1)`$. The asymptotics are the same: the general Theorems 1 and 3 of [2], with Lemmas 4 and 5 between the two phases, apply with growth factor $`\gamma_n=n/(n-1)`$, for which $`\log_{1+\gamma_n}n=\log_2n+o(1)`$, after the success probability in the state with one uninformed vertex is lowered from 1 to $`1-1/n`$, which adds at most $`1/(n-1)`$ to the expected time.

**A comparison.** For *probabilistic* zero forcing, a different process in which blue vertices act, the throttling number of every connected graph on $`n`$ vertices is $`O(\sqrt n)`$ [3, Theorem 1.2]. By Theorem 1 this fails for randomized zero forcing, already on trees.

## 2 Upper bounds for trees

Let $`n\ge2`$, $`T\in\mathcal T_n(C)`$, and give the vertex $`v`$ the mass $`w_v=\deg v-1\ge0`$. The total mass is $`n-2`$.

**Lemma 1.** For every $`R>0`$ there is a set $`B`$ of at most $`(n-2)/R`$ vertices such that every component of $`T-B`$ has mass less than $`R`$.

*Proof.* Root $`T`$ and work from the leaves upwards, adding to the mass of a vertex what its children pass on. If the sum reaches $`R`$, put the vertex into $`B`$ and pass on 0, otherwise pass on the sum. Each vertex put into $`B`$ uses up at least $`R`$ units of mass, and no unit twice. ∎

**Lemma 2.** Let $`B\subseteq S\ne\emptyset`$, with $`B`$ as in Lemma 1, let $`D>0`$ be at least the mass of every vertex outside $`S`$, and let $`0<\delta<1`$, $`\theta=\ln(1+\frac{1-\delta}{CD})`$. Then
```math
\mathbb E\tau_S\le R+1+\frac{\ln(1+n/R)+(R/D)\ln(1/\delta)}{\theta}.
```

*Proof.* Let $`U`$ be a component of $`T-S`$. It lies in a component of $`T-B`$, so its mass $`W_U`$ is less than $`R`$; and $`|U|\le1+W_U`$, because $`U`$ spans $`|U|-1`$ edges and at least one edge leaves it. Choose an edge from $`U`$ to $`S`$, and direct $`U`$ towards it, so that every $`v\in U`$ has a parent (for the first vertex, the chosen vertex of $`S`$). Slow the process down: a vertex of $`U`$ turns blue only when it picks its parent and the parent is blue. Using the same choices, the slowed process is never ahead of the real one. In it, the number $`Y_v`$ of rounds from the colouring of the parent to that of $`v`$ is geometric, the $`Y_v`$ are independent, and the parameter is the probability of picking the parent, which is at least $`1/(1+Cw_v)`$. So there are independent geometric variables $`X_v`$ on $`\{0,1,\dots\}`$ of mean $`Cw_v`$ (zero if $`w_v=0`$), coupled with the $`Y_v`$, such that $`Y_v-1\le X_v`$. For these
```math
\mathbb Ee^{\theta X_v}=\frac{1}{1-Cw_v(e^\theta-1)}=\frac1{1-(1-\delta)w_v/D}\le\delta^{-w_v/D},
```
since $`-\ln(1-(1-\delta)x)`$ is convex on $`[0,1]`$ with values 0 and $`\ln(1/\delta)`$ at the ends. Put $`Z_U=\sum_{v\in U}X_v`$. The time needed for $`U`$ is at most $`\sum_{v\in U}Y_v\le|U|+Z_U\le R+1+Z_U`$. As $`Z_U\ge0`$,
```math
\mathbb Ee^{\theta\max_UZ_U}\le1+\sum_U\big(\mathbb Ee^{\theta Z_U}-1\big)\le1+\sum_U\big(\delta^{-W_U/D}-1\big).
```
The function $`x\mapsto\delta^{-x/D}-1`$ is convex and vanishes at 0, so it is at most $`(x/R)(\delta^{-R/D}-1)`$ on $`[0,R]`$. With $`\sum_UW_U\le n`$ the right side is at most $`(1+n/R)\,\delta^{-R/D}`$. Jensen's inequality gives the bound for $`\mathbb E\max_UZ_U`$. ∎

Note that $`1/\theta\le CD/(1-\delta)+1`$.

**Upper bound in Theorem 1.** Let $`\lambda=\frac12\ln n`$, $`R=\lceil\sqrt n\rceil`$, list the masses as $`w_1\ge w_2\ge\dots\ge w_n`$, and let $`M=\min_{0\le j<n}(j+C\lambda w_{j+1})`$. As $`w_n=0`$, $`M\le n-1`$. For all integers $`0\le j<M`$ we have $`C\lambda w_{j+1}\ge M-j`$, and summing gives
```math
C\lambda(n-2)\ge\sum_{0\le j<{}M}(M-j)\ge\frac{M^2}{2},\qquad\text{so}\quad M\le\sqrt{2C\lambda n}=\sqrt{Cn\ln n}.
```
Take $`j`$ attaining $`M`$, and let $`S`$ consist of the $`j`$ vertices of largest mass, the set $`B`$ of Lemma 1, and one further vertex if these are none. Then $`|S|\le j+\sqrt n+1`$. Apply Lemma 2 with $`D=\max(w_{j+1},\sqrt n/\lambda)`$ and $`\delta=\lambda^{-1/4}`$. Here $`C\lambda w_{j+1}\le M`$, so $`D=O(\sqrt{n/\lambda})`$, and $`R/D\le 2\lambda`$ for large $`n`$. In the bound of Lemma 2,
- $`(CD/(1-\delta))\ln(1+n/R)=C\lambda D+o(\sqrt{n\lambda})`$, since $`\ln(1+n/R)\le\lambda+\ln2`$ and $`\delta\to0`$;
- $`(CD/(1-\delta))(R/D)\ln(1/\delta)=O(\sqrt n\ln\lambda)`$;
- all remaining terms except $`R`$ are $`O(\lambda\ln\lambda)`$.

Finally $`C\lambda D\le C\lambda w_{j+1}+C\sqrt n`$. Hence $`|S|+\mathbb E\tau_S\le j+C\lambda w_{j+1}+o(\sqrt{n\ln n})\le(1+o(1))\sqrt{Cn\ln n}`$, uniformly in $`T`$. ∎

**Upper bound in Theorem 2.** Take $`D=R=(n-2)/k`$ and $`S=B`$ (or one vertex if $`B`$ is empty), so $`|S|\le k`$. In the proof of Lemma 2 we have $`\sum_UW_U\le n-2=kR`$, so the sum is at most $`1+k(1/\delta-1)\le1+k/\delta`$ and
```math
\mathbb E\tau_S\le R+1+\Big(\frac{CD}{1-\delta}+1\Big)\ln(1+k/\delta).
```
With $`\delta=1/\sqrt{\ln k}`$ this is $`(1+o(1))(Cn/k)\ln k`$. ∎

## 3 Lower bounds for trees

A *hub tree* has a root, hubs adjacent to the root, private leaves at each hub, and possibly further leaves at the root. Give the edges between hubs and their leaves weight $`C`$ and all others weight 1, in both directions; the tree is then in $`\mathcal T_n(C)`$. A *group* is a hub with its private leaves. If a group contains no vertex of $`S`$, its leaves cannot turn blue before the hub, so the hub turns blue only by picking the root, which it does in each round with probability $`1/(1+C\ell)`$, $`\ell`$ the number of its leaves. Hence $`\tau_S`$ is at least the maximum of independent geometric variables of means $`1+C\ell`$ over the untouched groups.

**Lemma 3.** The expected maximum of $`m`$ independent geometric variables on $`\{1,2,\dots\}`$ of mean $`d\ge1`$ is at least $`(d-1)H_m`$, where $`H_m=1+\frac12+\dots+\frac1m`$.

*Proof.* For $`d=1`$ there is nothing to show. For $`d>1`$ the variables are the ceilings of exponential variables of rate $`r=-\ln(1-1/d)\le1/(d-1)`$, whose expected maximum is $`H_m/r`$. ∎

**Lower bound in Theorem 1.** Let $`\lambda=\lceil\frac12\ln n\rceil`$ and let $`h`$ be the largest integer with $`1+h+\frac{h(h-1)}{2C\lambda}\le n`$, so $`h\sim\sqrt{Cn\ln n}`$. Take hubs $`i=1,\dots,h`$, hub $`i`$ with $`\lfloor(h-i)/(C\lambda)\rfloor`$ leaves, and put the remaining vertices at the root. Let $`s=|S|`$ and $`m=\lceil h/\lambda\rceil`$. If $`s+m>h`$, then $`s\ge(1-o(1))h`$. Otherwise at least $`m`$ of the first $`s+m`$ groups are untouched, each with at least $`\lfloor(h-s-m)/(C\lambda)\rfloor`$ leaves, and Lemma 3 gives
```math
\mathbb E\tau_S\ge C\Big\lfloor\frac{h-s-m}{C\lambda}\Big\rfloor H_m\ge\Big(\frac{h-s-m}{\lambda}-C\Big)H_m.
```
Now $`H_m\ge\ln(h/\lambda)=(\frac12-o(1))\ln n`$, so $`H_m=(1+o(1))\lambda`$. Since $`m=o(h)`$, we get $`s+\mathbb E\tau_S\ge(1-o(1))h`$ for every $`S`$. ∎

**Lower bound in Theorem 2.** Let $`h=k+\lceil k/\ln k\rceil`$ and take $`h`$ hubs with $`d-1`$ leaves each, $`d=\lfloor(n-1)/h\rfloor`$. A set of at most $`k`$ vertices leaves at least $`\lceil k/\ln k\rceil`$ groups untouched. By Lemma 3, $`\mathbb E\tau_S\ge C(d-1)H_{\lceil k/\ln k\rceil}=(1-o(1))(Cn/k)\ln k`$. ∎

## 4 Paths and cycles

Consider a maximal run of $`d\ge1`$ white vertices with a blue vertex on each side. While at least two of them are white, its two end vertices turn blue independently with probability $`\frac12`$ each, and a single white vertex turns blue at once. So the expected number of newly blue vertices per round is 1, and the expected time of the run is $`d`$. For a run of $`d\ge1`$ white vertices at an end of a path, one front advances with probability $`\frac12`$ until only the leaf is left, and the expected time is $`2d-1`$. Different runs are independent.

**Lower bound.** Let $`|S|=k`$ and $`t=\mathbb E\tau_S`$; $`t`$ is at least the expected time of every run. On the cycle some run has length at least $`(n-k)/k`$, so $`k+t\ge k+n/k-1\ge2\sqrt n-1`$. On the path let $`a,b`$ be the lengths of the end runs and $`d_i`$ those of the $`k-1`$ others. Then $`n-k=a+b+\sum d_i\le(t+1)+(k-1)t=kt+1`$, so $`k+t\ge k+(n-1)/k-1\ge2\sqrt{n-1}-1`$.

**Upper bound.** Take $`\lceil\sqrt n\rceil+1`$ vertices, evenly spaced, including both ends in the case of the path. All runs have length at most $`D_0=\sqrt n+1`$. A run of length $`d`$ is finished by round $`t+1`$ unless the $`2t`$ fair coins of its two ends in the first $`t`$ rounds give at most $`d-2`$ successes. By Hoeffding's inequality, for every integer $`x\ge0`$,
```math
\Pr(\tau_S>D_0+x+1)\le n\exp\Big(-\frac{x^2}{D_0+x}\Big).
```
Summing over $`x\ge x_0=\lceil\sqrt{4D_0\ln n}+4\ln n\rceil`$ contributes $`o(1)`$, so $`\mathbb E\tau_S\le D_0+x_0+3=\sqrt n+O(n^{1/4}\sqrt{\ln n})`$. ∎

## 5 Computation, prior work

**Programs** (in `programs/`, Python 3, standard library; not used in the proofs). `check_trees.py` solves the exact one-step recursion for the expected times in floating point, for all non-empty blue sets. It reproduces the values that [1] lists for paths on 4 to 7 vertices; tests Lemmas 1 and 2 on a sample of labelled trees with at most 11 vertices and $`C\in\{1,3\}`$ (26382 instances of Lemma 2, all true; a bound 0.3 times as large fails in 3859); tests the lower bound of Section 3 on small hub trees (6441 pairs of tree and set; twice the bound fails in 5375); and checks the lower bounds of Section 4 for $`n\le11`$. `check_random_large.py` simulates the sets of Section 2 on random trees with up to 1600 vertices; the mean times stay below the bound of Lemma 2. Outputs are stored next to the programs. No finite computation tests the constants of Theorems 1 and 2.

**Search.** On 2026-12-26 we looked at: [1] (arXiv version 1, the only one listed); DataCite (titles and descriptions on randomized zero forcing, throttling, PULL with several sources; the recent records of one frequent author of short notes on forcing); OpenAlex, which lists no work citing [1]; an arXiv query for "randomized zero forcing", which returns only [1]; web searches; and GitHub issue search in several repositories where AI-assisted solutions are recorded. We found no earlier answer for these throttling numbers. The literature on rumour spreading is large, and results on PULL with several sources may exist that we did not find. Lemma 2 is a standard kind of estimate for sums and maxima of geometric variables.

## References

[1] J. Geneson, I. Hicks, N. Lichtenberg, A. Moon, N. Robles, *Randomized zero forcing*, arXiv:2602.16300v1.

[2] B. Doerr, A. Kostrygin, *Randomized rumor spreading revisited*, arXiv:2303.11150.

[3] M. Jelassi, J. Portier, R. Sarkar, *Tight bounds for expected propagation time of probabilistic zero forcing*, arXiv:2512.01429v2.
