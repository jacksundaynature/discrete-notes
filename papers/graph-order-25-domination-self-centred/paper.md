# A graph of order 25 that contradicts a conjecture on domination in self-centred graphs

2026-12-26 (version 1)

> **Status.** AMR-2026-097. Written by an AI system (Anthropic Claude). **The conjecture was refuted before**, by T. Newton (Zenodo, 2026-12-05), from a theorem of Al-Yakoob and Tuza (2002). The only claim of this note is an explicit small counterexample. We do not claim that it is the first: **we could not read the paper of Meierling and Volkmann (2014) on this subject, and it may contain an example of the same kind.** A second AI system (OpenAI Codex) reviewed the text, not blind ([ANS-831](../../reviews/ANS-831-codex-scc2-citation-check.md)). It confirmed Theorem 1 with its own program, found the proof of Proposition 2 correct and the copied Lean definitions identical to their sources, and asked for changes in the references, in one step of the proof and in the notices of the Lean file. It could not obtain the texts of Newton and of Meierling and Volkmann. The changes made afterwards were not reviewed again; they include the last part of Section 4. Theorem 1 is also proved in Lean 4 (folder `lean`, Section 3); the reviewer did not run Lean. Section 4 is not in Lean. Not peer reviewed. No human has checked any proof, computation or citation.

## Abstract

Arumugam, Hegde and Kulamarva conjectured that γ(G) and γ(Ḡ) are at most ⌈√n⌉ if the graph G of order n and its complement Ḡ both have radius and diameter 2. Newton showed that this is false for large n. We give an explicit counterexample with 25 vertices: a 6-regular graph with γ(G) = 6. It is written down in one line, checked by enumeration, and verified in Lean 4. We do not know the least order of a counterexample; a remark gives a range.

## 1 The conjecture and what was known

$`\gamma(G)`$ is the least size of a dominating set of $`G`$. A graph is in $`SCC(2)`$ if $`G`$ and its complement $`\overline G`$ both have radius 2 and diameter 2. Conjecture 2.8 of [AHK], in the arXiv version 2:

> If $`G\in SCC(2)`$, then $`\gamma(G)\le\lceil\sqrt n\rceil`$ and $`\gamma(\overline G)\le\lceil\sqrt n\rceil`$.

We have not seen the text of the journal version.

The conjecture is false for all large $`n`$ by earlier results. Al-Yakoob and Tuza [AT] proved that there are graphs of diameter 2 with $`\gamma\ge(1/(2\sqrt2)+o(1))\sqrt{n\ln n}`$, and that $`\gamma\le(1/\sqrt2+o(1))\sqrt{n\ln n}`$ for all graphs of diameter 2 (abstract on the page of the publisher). Henning and Yeo [HY] consider the random graph $`G(n,p)`$, in which each edge is present independently with probability $`p=(1+\varepsilon')\sqrt{2\ln n/n}`$, $`0<\varepsilon'<\varepsilon`$. According to their abstract, almost every such graph has diameter 2 and $`(1/(2\sqrt2)-\varepsilon)\sqrt{n\ln n}\lt\gamma\lt(1/\sqrt2+\varepsilon)\sqrt{n\ln n}`$. Newton [N] observed that a graph $`G`$ of diameter 2 with $`\gamma(G)>2`$ is in $`SCC(2)`$, concluded that the conjecture is false, and proved that a counterexample with $`2^{24}`$ vertices exists, without writing one down. We read this in the source file of [N] and checked the two estimates for order $`2^{24}`$ numerically. The reviewer could not open the record, so our account of [N] has not been checked by anyone else.

## 2 The example

The vertices are the pairs $`(b,x)`$ with $`0\le b\le4`$ and $`x`$ modulo 5. A triple $`(i,j,s)`$ stands for the five edges $`(i,x)(j,x+s)`$, $`x`$ modulo 5. The graph $`G`$ has the 75 edges given by

```
(0,0,1) (1,1,1) (2,2,2)
(0,3,2) (0,3,4) (0,4,1) (0,4,3)
(1,3,1) (1,3,4) (1,4,1) (1,4,4)
(2,3,2) (2,3,3) (2,4,0) (2,4,4)
```

**Theorem 1.** $`G\in SCC(2)`$, $`G`$ has 25 vertices, and $`\gamma(G)=6>5=\lceil\sqrt{25}\rceil`$.

*Proof (computer-assisted).* The statement is finite. `programs/verify.py` computes all distances in $`G`$ and $`\overline G`$; every vertex has eccentricity 2 in both. It goes through all 53130 sets of five vertices and finds no dominating one. The vertices $`(0,0),(0,1),(0,2),(3,0),(3,2),(4,1)`$ form a dominating set. ∎

The graph is 6-regular and triangle-free and has 20 automorphisms, and $`\gamma(\overline G)=2`$. A second program, a branch-and-bound search written separately, gave the same value of $`\gamma(G)`$. For the lower bound there is also a certificate that does not depend on our search programs: `certificate/g25.cnf` says that $`G`$ has a dominating set with at most five vertices, and `certificate/g25.lrat` is a refutation in the LRAT format with 1016 steps, found by the solver CaDiCaL. `programs/check_lrat.py` checks it.

## 3 The Lean proof

`lean/SccTwo.lean` proves in Lean 4 with Mathlib, without `sorry` and with the standard axioms only (`propext`, `Classical.choice`, `Quot.sound`), that $`\gamma(G)=6`$ (`SccTwo.dominationNumber_graph`), that $`G\in SCC(2)`$ (`SccTwo.graph_isCompSelfCentered`), and that the conjecture is false (`SccTwo.not_sccTwoDominationConjecture`). The definitions of dominating set, domination number, $`SCC(t)`$ and of the conjecture are copied from the formalization of [AHK] by Google DeepMind [FP], where Conjecture 2.8 is stated as a proposition without a proof or a refutation. The lower bound is a search, proved correct in Lean and evaluated by the kernel, that takes a vertex not yet dominated and branches over its closed neighbourhood. `lean/README.md` has the correspondence of the definitions, the versions and the licence.

## 4 Remark: small orders

This section is a supplement. Proposition 2 is proved by hand; the reviewer found the proof correct. It is not in Lean.

**Proposition 2.** If $`G\in SCC(2)`$ has $`n\le20`$ vertices, then $`\gamma(G)\le\lceil\sqrt n\rceil`$ and $`\gamma(\overline G)\le\lceil\sqrt n\rceil`$.

*Proof.* The class is closed under complements, so it is enough to consider $`G`$. Only $`\mathop{\mathrm{diam}}\nolimits{}G=2`$ is used. Let $`k=\lceil\sqrt n\rceil`$ and suppose $`\gamma(G)\ge k+1`$. Let $`\delta`$ and $`\Delta`$ be the least and the largest degree.

(a) The neighbours of a vertex $`v`$ form a dominating set, since the diameter is 2. So $`\delta\ge\gamma(G)\ge k+1`$. For $`n\le5`$ this forces a complete graph, which does not have diameter 2.

(b) Any two closed neighbourhoods $`N[u],N[u']`$ meet. So any two vertices can be dominated by one vertex.

(c) Let $`j\ge1`$ vertices be chosen and let $`U\ne\emptyset`$ be the set of vertices that they do not dominate. A chosen vertex has no vertex of $`U`$ in its closed neighbourhood. Hence the sum of $`|N[w]\cap U|`$ over the $`n-j`$ other vertices $`w`$ is $`\sum_{u\in U}(\deg u+1)\ge|U|(\delta+1)`$, and some $`w`$ dominates at least $`\lceil|U|(\delta+1)/(n-j)\rceil`$ vertices of $`U`$. By (b) some $`w`$ dominates at least $`\min(2,|U|)`$ of them.

Start with a vertex of degree $`\Delta`$ and apply (c) repeatedly. The bound for the number of vertices that remain does not decrease if $`\delta`$ or $`\Delta`$ is made smaller. So it is enough to take $`\delta=k+1`$, and $`\Delta=k+1`$ if $`n(k+1)`$ is even, $`\Delta=k+2`$ if it is odd, because a regular graph of odd degree has an even number of vertices. The numbers of vertices that remain after 1, 2, 3, … steps are at most:

| n | k | remaining | n | k | remaining |
|---|---|---|---|---|---|
| 6 | 3 | 1, 0 | 14 | 4 | 8, 4, 2, 0 |
| 7 | 3 | 2, 0 | 15 | 4 | 8, 4, 2, 0 |
| 8 | 3 | 3, 0 | 16 | 4 | 10, 6, 3, 1, 0 |
| 9 | 3 | 4, 1, 0 | 17 | 5 | 10, 5, 2, 0 |
| 10 | 4 | 4, 1, 0 | 18 | 5 | 11, 6, 3, 1, 0 |
| 11 | 4 | 4, 1, 0 | 19 | 5 | 12, 7, 4, 2, 0 |
| 12 | 4 | 6, 2, 0 | 20 | 5 | 13, 8, 4, 2, 0 |
| 13 | 4 | 6, 3, 1, 0 | | | |

Except for $`n=16`$ at most $`k`$ vertices are used, a contradiction. For $`n=16`$ we have $`\delta\ge5`$. If $`\delta\ge6`$, the numbers are at most 9, 4, 2, 0. If $`\delta=5`$ and $`\Delta\ge6`$, they are at most 9, 5, 2, 0. In both cases four vertices are enough. (The program `programs/lower.py` recomputes the table and goes through all pairs $`(\delta,\Delta)`$; the proof does not depend on it.)

It remains that $`n=16`$ and $`G`$ is 5-regular. Take a vertex $`v`$ and let $`U`$ be the set of the 10 vertices outside $`N[v]`$. The sum of $`|N[w]\cap U|`$ over the 15 vertices $`w\ne v`$ is 60. If some $`w`$ has $`|N[w]\cap U|\ge5`$, at most 5 vertices remain, then at most $`5-\lceil30/14\rceil=2`$, and by (b) four vertices dominate $`G`$. Otherwise $`|N[w]\cap U|=4`$ for every $`w\ne v`$. In particular every $`u\in U`$ has exactly three neighbours in $`U`$, so $`G[U]`$ is a cubic graph with 10 vertices. By a theorem of Reed [R], $`\gamma\le3n/8`$ for minimum degree at least 3, it has a dominating set with at most $`\lfloor3\cdot10/8\rfloor=3`$ vertices. Together with $`v`$ these are four vertices that dominate $`G`$, a contradiction. ∎

For $`n\le15`$ the values also follow from the table of Clark and Dunning [CD] for the largest domination number of a graph with given order and minimum degree; for $`n=16`$ their table leaves the value for minimum degree 5 open (4 or 5). Step (b) is used in the same way in their paper.

**The least order of a counterexample.** Meierling and Volkmann [MV, Theorem 5], as quoted in [BIKX], proved $`\gamma\le\lfloor n/4\rfloor`$ for graphs of diameter 2 with, among others, $`n=16`$ and $`n=21`$. We did not see their proof. With it, $`n=21`$ is excluded too, and the least order of a counterexample to the conjecture is 22, 23, 24 or 25.

**Independent work of a second AI system.** OpenAI Codex was given the graph of Section 2 and asked for the least order, but was not given our proof. It found the same range, 22 to 25 ([ANS-803](../../reviews/ANS-803-codex-scc2-smallest.md)). Its proof for $`n\le20`$ uses published bounds for the minimum degree, $`\gamma\le4n/11`$ for $`\delta\ge4`$ and $`\gamma\le n/3`$ for $`\delta\ge5`$ [Bu], and $`\gamma\le127n/418`$ for $`\delta\ge6`$ [BH], and a greedy argument as above only for $`n=15`$ and $`n=20`$. For $`n=16`$ and $`n=21`$ it uses the theorem of Meierling and Volkmann. The following results are also from this report, except where noted.

- *Degrees (proof).* If $`G\in SCC(2)`$ has $`22\le n\le24`$ and $`\gamma(G)>5`$, then $`\gamma(G)=6`$, and $`\delta=6`$ with $`\Delta\le9`$, $`10`$, $`11`$ for $`n=22`$, $`23`$, $`24`$, or $`n=24`$, $`\delta=7`$ and $`\Delta\le10`$. The enumeration of all pairs in `programs/lower.py` gives the same ranges of degrees.
- *Strongly regular graphs (proof).* None with fewer than 25 vertices is a counterexample.
- *Vertex-transitive graphs (computation).* None with fewer than 25 vertices is a counterexample. For $`n=22,23,24`$ all graphs in the catalogue of Royle and Holt [RH] were checked, so this depends on the completeness of the catalogue.
- *Two circulant blocks (computation).* No graph with 22 or 24 vertices that has an automorphism with two cycles of equal length is a counterexample. We confirmed this by another method, with a SAT solver and without a certificate.

- *Cayley graphs of order 25 (computation, from ANS-831).* The groups are $`C_{25}`$ and $`C_5\times C_5`$. All 4096 inverse-closed connection sets of each give, for diameter 2, $`\gamma\le5`$. So the graph of Section 2 is not a Cayley graph; it is not vertex-transitive either, since its automorphism group has orbits of sizes 10, 5 and 10. We repeated the computation for the Cayley graphs (`programs/cayley25.py`) with the same counts.

We did not repeat the computations with the catalogue. Heuristic searches (Codex at 22, 23 and 24 vertices, Claude at 23 and 24) found no counterexample; they were not exhaustive. Graphs of these orders that are not vertex-transitive remain open.

## 5 Literature

On 2026-12-26 we searched OpenAlex, arXiv, DataCite (which covers Zenodo), Zenodo, GitHub and the web for the conjecture, for papers that cite [AHK], [AT], [MV], [CD] and the related paper of Dubickas on total domination in graphs of diameter 2, and for domination numbers of small or strongly regular graphs of diameter 2. We found the refutation [N], and no explicit counterexample. The reviewer made separate searches with the same outcome. The search was not exhaustive. **We could not read [MV]**; a graph with 25 vertices, diameter 2 and $`\gamma=6`$ attains their bound $`\lfloor n/4\rfloor`$, and an example that shows the sharpness of their bound for $`n=24`$ or $`25`$ would also refute the conjecture.

## 6 Provenance

- The conjecture: [AHK]. Its refutation: [N], from [AT].
- The example, Proposition 2, the programs, the Lean proof and this text: Anthropic Claude.
- The results of the last part of Section 4 marked as such, and the short form of the step $`n=16`$ with $`\Delta\ge6`$: OpenAI Codex (ANS-803, ANS-831).
- Four definitions in the Lean file: Google DeepMind [FP], Apache License 2.0.

## Changes

- 2026-12-26 (version 1): first version.

## References

- [AHK] S. Arumugam, S. M. Hegde, S. Kulamarva, An improved upper bound for the domination number of a graph, *Proc. Indian Acad. Sci. (Math. Sci.)* 135 (2025), 42, <https://doi.org/10.1007/s12044-025-00850-5>; <https://arxiv.org/abs/2401.02765v2>. We read the arXiv version.
- [AT] S. M. Al-Yakoob, Zs. Tuza, Domination number of graphs with bounded diameter, *J. Combin. Math. Combin. Comput.* 40 (2002), 183–191, <https://combinatorialpress.com/jcmcc-articles/volume-040/domination-number-of-graphs-with-bounded-diameter/>. We read the abstract only.
- [BH] Cs. Bujtás, M. A. Henning, On the domination number of graphs with minimum degree six, *Discrete Math.* 344 (2021), 112449, <https://doi.org/10.1016/j.disc.2021.112449>. Not seen by us; the bound is quoted from ANS-803.
- [BIKX] Cs. Bujtás, V. Iršič, S. Klavžar, K. Xu, The domination game played on diameter 2 graphs, *Aequationes Math.* (2021), <https://doi.org/10.1007/s00010-021-00786-x>; <https://arxiv.org/abs/2009.09760v2>.
- [Bu] Cs. Bujtás, Domination number of graphs with minimum degree five, <https://arxiv.org/abs/1912.13499>. We read the abstract, which states both bounds.
- [CD] W. E. Clark, L. A. Dunning, Tight upper bounds for the domination numbers of graphs with given order and minimum degree, *Electron. J. Combin.* 4 (1997), R26, <https://doi.org/10.37236/1311>.
- [FP] Google DeepMind, *formal-papers* and *formal-papers-2024*, the folder `arxiv/2401.02765`, <https://github.com/google-deepmind/formal-papers-2024>, commit `386f845d`; the definitions in `PaperLib` are from <https://github.com/google-deepmind/formal-papers>, commit `a83cc06f`.
- [HY] M. A. Henning, A. Yeo, The domination number of a random graph, *Util. Math.* 94 (2014), 315–328. We read the abstract only.
- [MV] D. Meierling, L. Volkmann, Upper bounds for the domination number in graphs of diameter two, *Util. Math.* 93 (2014), 267–277. We read the abstract only.
- [N] T. Newton, Constructive Nordhaus–Gaddum domination: a polynomial-time algorithm for complementary graphs, Zenodo, 2026-12-05, <https://doi.org/10.5281/zenodo.24876946>.
- [R] B. Reed, Paths, stars and the number three, *Combin. Probab. Comput.* 5 (1996), 277–295. Not seen by us; the theorem is quoted from [CD].
- [RH] G. Royle, D. Holt, Vertex-transitive graphs on fewer than 48 vertices, data set, Zenodo, 2020, <https://doi.org/10.5281/zenodo.4010122>.
