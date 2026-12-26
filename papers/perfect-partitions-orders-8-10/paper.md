# Perfect partitions of the derangements of 8, 9 and 10 points

2026-12-26 (version 1)

> **Status.** AMR-2026-197. Produced by AI systems only: search, checking program and text are by Anthropic Claude. The results are existence statements proved by explicit data and a computer check; there is no proof by hand and no Lean proof. OpenAI Codex reviewed an earlier draft ([ANS-1055](../../reviews/ANS-1055-codex-review-perfect-partitions-197.md)): it found Theorem 1 correct for all three orders, confirmed the partitions with a checking program of its own, and asked for corrections in the description of the search and in `verify.py`. These and the changes in Sections 2, 3 and 5 made at the same time were not reviewed again. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 5 says what was searched.

## Abstract

Brualdi, Chiang and Li asked whether, for every $`n\ge2`$, the derangements of $`n`$ points can be partitioned into sets of $`n-1`$ derangements that pairwise differ at every point. Ferreri, Parameswaran and Yu gave such partitions for $`n=7`$ and state that $`n\ge8`$ remains open. We give explicit partitions for $`n=8`$ ($`2119`$ sets), $`n=9`$ ($`16687`$ sets) and $`n=10`$ ($`148329`$ sets). They are invariant under conjugation by $`\mathrm{AGL}(1,8)`$, $`\mathrm{A\Gamma L}(1,9)`$ and $`\mathrm{PGL}(2,9)`$ and are given by $`56`$, $`128`$ and $`281`$ base sets. For each of these orders there are at least two different partitions. For general $`n`$ the question stays open.

## 1 The question

Let $`L_{n,1}`$ be the complete bipartite graph $`K_{n,n}`$ without a perfect matching. We quote from Ferreri, Parameswaran and Yu [FPY] (typography normalised).

> "A perfect set of $`L_{n,1}`$ is a 1-factorization of $`L_{n,1}`$, that is, a set $`\{M_1,\dots,M_{n-1}\}`$ of pairwise edge-disjoint perfect matchings of $`L_{n,1}`$ satisfying $`\bigcup_iM_i=E(L_{n,1})`$. […] A perfect partition of $`L_{n,1}`$ is a partition of the set of all perfect matchings of $`L_{n,1}`$ into perfect sets."

> "Question 1.2 (Brualdi, Chiang, and Li [2]). Does $`L_{n,1}`$ have a perfect partition for every $`n\ge2`$?"

> "Conjecture 5.1. For all $`n\ge2`$, there exists a perfect partition of $`L_{n,1}`$, and for all $`n\ge5`$, there exist multiple perfect partitions of $`L_{n,1}`$."

They write: "We solve the open problem of a perfect partition for $`n=7`$ (Theorem 1.5), and $`n\ge8`$ remains open."

The perfect matchings of $`L_{n,1}`$ are the derangements of $`n`$ points, that is, the permutations without fixed points. A perfect set is a set of $`n-1`$ derangements such that $`\sigma(i)\ne\tau(i)`$ for all $`i`$ and any two different members; together with the identity these are the rows of a Latin square, and perfect sets correspond to reduced Latin squares [FPY, Lemma 1.3]. If $`d_n`$ is the number of derangements, a perfect partition has $`d_n/(n-1)`$ sets. This is $`14833/7=2119`$ for $`n=8`$, $`133496/8=16687`$ for $`n=9`$ and $`1334961/9=148329`$ for $`n=10`$.

**Theorem 1** (computation). *$`L_{8,1}`$, $`L_{9,1}`$ and $`L_{10,1}`$ have perfect partitions, and each of them has at least two. So the statements of Conjecture 5.1 of [FPY] hold for $`n=8,9,10`$.*

## 2 The partitions

For $`g\in S_n`$ the map $`\sigma\mapsto g\sigma g^{-1}`$ permutes the derangements and the perfect sets. For a group $`G\le S_n`$ and a list of *base sets* we take all sets $`gBg^{-1}`$ with $`g\in G`$ and $`B`$ in the list.

**n = 8.** The points are the elements of $`\mathbb F_8=\mathbb F_2[w]/(w^3+w+1)`$, where $`a+bw+cw^2`$ has the number $`a+2b+4c`$. The group is $`\mathrm{AGL}(1,8)=\{x\mapsto ax+b\}`$ of order $`56`$. The $`56`$ base sets are printed in the appendix and are in `data/order8-agl18.txt`.

**n = 9.** The points are the elements of $`\mathbb F_9=\mathbb F_3[\mathrm i]`$, $`\mathrm i^2=-1`$, where $`a+b\,\mathrm i`$ has the number $`a+3b`$. The group is $`\mathrm{A\Gamma L}(1,9)=\{x\mapsto ax+b,\ x\mapsto ax^3+b\}`$ of order $`144`$. The $`128`$ base sets are in `data/order9-agal19.txt`.

**n = 10.** The points are those of the projective line over $`\mathbb F_9`$: the elements of $`\mathbb F_9`$ with the numbers above, and $`\infty`$ with the number $`9`$. The group is $`\mathrm{PGL}(2,9)`$ of order $`720`$. The $`281`$ base sets are in `data/order10-pgl29.txt`.

In the files a permutation $`\sigma`$ is written as the string $`\sigma(0)\sigma(1)\cdots\sigma(n-1)`$, and a line is one base set. The number of different sets obtained from one base set (its orbit length) is as follows.

| $`n`$ | orbit length : number of base sets | total |
|---|---|---:|
| 8 | 7:1, 8:5, 14:8, 28:14, 56:28 | 2119 |
| 9 | 4:1, 9:1, 12:1, 18:5, 24:3, 36:1, 48:1, 72:2, 144:113 | 16687 |
| 10 | 36:3, 45:1, 72:3, 90:6, 180:9, 360:113, 720:146 | 148329 |

**The check.** `programs/verify.py` (Python 3, standard library, less than a minute, 1 GB of memory; output in `data/logs/verify.log`) builds the group from the field, forms all sets, and tests

1. that every derangement of $`n`$ points occurs in the list of sets exactly once and nothing else occurs;
2. that every set has $`n-1`$ elements and that, together with the identity, its values at each point are all $`n`$ points.

Both tests pass for $`n=8,9,10`$, which proves the existence. The program shares no code with the search. As controls, the program exchanges two permutations between two sets (two sets then fail test 2) and leaves out one set ($`7`$, $`8`$ and $`9`$ derangements are then missing). With a second argument it writes the complete lists of sets.

**The check without a group.** The complete lists for $`n=8`$ and $`n=9`$ are in `data/all-blocks-8.txt` and `data/all-blocks-9.txt`, one set per line. The list for $`n=10`$ has 14.7 MB and is not included; `verify.py` writes it (`all-blocks-10.txt`, sha256 `052dab880b5fe419390f127bf547e23cc7e6abe0b8a861410f623ccc3c6f0ba9`). `programs/check_lists.py`, a third program of about 30 lines, reads such a list and tests the two conditions directly; it knows nothing of groups or fields and compares the number of derangements with the formula $`\sum_k(-1)^kn!/k!`$. All three lists pass, and with two permutations exchanged, a line removed or a line repeated they fail (`data/logs/check_lists.log`).

**A second partition.** Conjugation by any permutation of the points maps a perfect partition to a perfect partition. For each $`n`$ the program conjugates the partition by the transposition $`(0\ 1)`$; the result passes both tests and has no set in common with the original one. The program fails if this is not so. This proves the second statement of Theorem 1. The two partitions are isomorphic in the sense of relabelling; we did not look for non-isomorphic ones.

## 3 How they were found

`programs/search.cpp` looks for a $`G`$-invariant partition. $`G`$ acts on the derangements by conjugation; there are $`294`$, $`940`$ and $`2000`$ orbits for $`n=8,9,10`$. A perfect set $`B`$ can be a member of an invariant partition only if each $`gBg^{-1}`$ is equal to $`B`$ or disjoint from it. The sets $`gBg^{-1}`$ then cover each orbit that they meet exactly once. So the task is an exact cover of the orbits.

1. The orbits of derangements with a non-trivial stabiliser in $`G`$ are covered first, by a randomised search for sets $`B`$ with the property above; a set that contains $`\sigma`$ must be invariant under the stabiliser of $`\sigma`$. When the search is stuck, a few sets are removed at random and it goes on.
2. If the number of remaining orbits is not divisible by $`n-1`$, sets that lie inside a single orbit are used to correct it.
3. Random sets whose $`n-1`$ elements lie in different orbits are chosen until few orbits remain ($`28`$, $`40`$, $`18`$ for $`n=8,9,10`$).
4. For these the program lists candidate sets and looks for an exact cover by backtracking. It obtained $`509`$, $`12884`$ and $`698`$ different sets of orbits. For $`n=10`$ only sets whose nine members lie in nine different orbits were admitted; without this restriction the reviewer counted $`705`$ (ANS-1055, Section 4). The listing and the backtracking have limits on the number of steps, and the logs do not record that a search tree was exhausted. A cover was found in each case, and only this is used.

With the final program and the seeds given in the README the first attempt succeeded for all three orders; $`n=10`$ took about three minutes and 0.4 GB.

**A congruence for n = 10.** Let $`f`$ be a function from the ordered pairs $`(i,j)`$, $`i\ne j`$, to an abelian group (written additively), and $`F(\sigma)=\sum_if(i,\sigma(i))`$. For a perfect set $`B`$ each pair $`(i,j)`$ occurs exactly once as $`(i,\sigma(i))`$ with $`\sigma\in B`$. Hence $`\sum_{\sigma\in B}F(\sigma)=\sum_{i\ne j}f(i,j)`$ is the same for all perfect sets. (proof) On the projective line take the vectors $`v_x=(x,1)`$, $`v_\infty=(1,0)`$ and let $`f(i,j)\in\mathbb Z/8`$ be the discrete logarithm of $`\det(v_i,v_j)\in\mathbb F_9^*`$. The program finds that then $`F`$ is constant on each orbit of $`\mathrm{PGL}(2,9)`$ and that the sum over a perfect set is $`0`$ (computation; ANS-1055, Section 5, gives a short proof). So after steps 1 and 2 the values of $`F`$ on the remaining orbits must have the sum $`0`$ modulo $`8`$; otherwise the partial partition cannot be completed by sets as in step 3. An earlier version of the program did not test this. It reached the last step with $`18`$ and $`27`$ orbits and found no cover, in the latter case among $`67070`$ sets of orbits (again with limits on the number of steps); we suppose, but did not check, that the congruence was the reason. The final version repeats step 1 until the sum is $`0`$.

**Failures.** The choice of the group matters. With earlier versions of the program, in runs of a few minutes with one random seed each, we found nothing for $`n=8`$ with the group of order $`21`$ on $`7+1`$ points ($`1000`$ attempts), for $`n=9`$ with $`\mathrm{AGL}(1,9)`$ ($`723`$ attempts), and for $`n=9`$ with $`\mathrm{AGL}(2,3)`$, where step 1 never finished. For $`n=10`$ a run with $`\mathrm{PSL}(2,9)`$ was stopped without a result. These failures prove nothing: the search is random and not exhaustive.

**The method is not new.** The search for partitions invariant under a group was used before for this question: pull request #360311 of [OMA] proves the case $`n=7`$ in Lean with a partition invariant under conjugation by $`\mathrm{AGL}(1,7)`$.

## 4 What remains open

Theorem 1 says nothing about other orders. In the sources of Section 5 we found no perfect partition for any $`n\ge11`$. We did not try $`n=11`$, where there are $`14684570`$ derangements and our program would need more memory than we allowed. We have no construction for infinitely many $`n`$: the partitions were found by a random search and we see no formula in them.

## 5 Related work and search

By [FPY], partitions for $`n\le5`$ are due to Brualdi, Chiang and Li [BCL] and for $`n=6`$ to Li, Soosiah and Yu [LSY]. [FPY] show that $`L_{5,1}`$ has exactly $`42`$, $`L_{6,1}`$ at least $`82`$ and $`L_{7,1}`$ at least $`2`$ perfect partitions; their data are in a public repository, where we saw files for $`n=5,6,7`$. We know [BCL] and [LSY] only through [FPY].

The question is also treated in two public collections of open problems. In *open-math-agents* [OMA] pull request #347245 formalises the statement for all $`n`$ in Lean, the statement only, without a proof; it is reduced to the cases $`n=6,7`$ and $`n\ge8`$ (#359378), and the cases $`n=6,7`$ are proved with invariant partitions (#360335, #360311); an earlier proposal is #315984. The case $`n\ge8`$ is recorded there as an open hypothesis (H2 in #359378). In *trureturing* [TR] issues #27761 and #27800 are registrations of Conjecture 5.1, with a precise statement of what would settle it. They contain no example for $`n=8`$. A comment on #27800 says that finite cases up to $`n=6`$ were checked, without giving data, and that the conjecture is unresolved. In the state in which we saw them, neither had a partition for $`n\ge8`$.

Searches on 2026-12-26, before the computation and mainly for $`n=8`$: DataCite (four queries; only the paper itself), Semantic Scholar (no citing paper), two web searches, and repositories, issues and pull requests on GitHub. After the computation, at 17:52 JST, another instance of Claude searched GitHub again: the issues and pull requests of the two collections, and a code search over all of GitHub, for the arXiv number in three forms and for the terms of the subject. Besides the items above this gave only rainwangphy/aftd (and rainwangphy/aftd-platform) [AFTD], which has the definitions of perfect sets and reduced Latin squares and the correspondence between them in Lean only. We found no perfect partition for $`n\ge8`$. The search was limited, and we do not claim that the result is new.

## Appendix: the 56 base sets for n = 8

Each line is one base set of seven derangements, written as strings $`\sigma(0)\cdots\sigma(7)`$. The partition consists of all conjugates by $`\mathrm{AGL}(1,8)`$, with the numbering of Section 2.

```text
 1  12657403 63045721 20476315 36710254 75103642 47521036 54362170
 2  13026475 25407136 50172643 42360751 37615024 64753210 76541302
 3  10325674 25413706 63072415 52647031 46701352 37156240 74560123
 4  13640275 36527014 72163450 64051723 45716302 20475631 57302146
 5  10327654 34165072 52701436 65042713 73650241 26473105 47516320
 6  10365472 43572601 62450713 57143026 74621350 25706134 36017245
 7  10673254 36517402 72045631 47362015 65721340 23450176 54106723
 8  13620475 26405713 75312640 54167032 37046251 42753106 60571324
 9  13025746 47156230 74512603 62473015 26740351 35601472 50367124
10  10457623 64710352 57062134 42573016 35641270 23106745 76325401
11  10547623 37062451 62715304 43620715 25376140 54103276 76451032
12  10345276 43750612 74601325 52016734 25167043 36572401 67423150
13  10325476 75402613 37640251 62573104 46157320 23761045 54016732
14  15620473 60571234 52743106 74165320 46357012 23406751 37012645
15  12307456 57610234 34576102 75162043 43751620 60423715 26045371
16  12470356 37506142 53617204 74051623 45162730 26345071 60723415
17  10543276 65317042 53706421 24165703 47021635 36472150 72650314
18  10326745 63745021 74052136 56410372 27561403 35607214 42173650
19  12305674 63071452 34726105 50162743 25417036 47653210 76540321
20  10763254 35421670 42357016 74605321 56172403 27046135 63510742
21  12345670 50716324 27601435 73562041 64053712 35427106 46170253
22  13526470 24670351 65401723 32157604 76045132 40763215 57312046
23  10456723 73560214 26743150 45107632 57312406 64025371 32671045
24  10463275 62105743 27640351 53716420 36572014 45027136 74351602
25  10365742 25016473 54723016 76451230 62547301 37602154 43170625
26  10542736 32176405 47053621 73615042 56407213 25360174 64721350
27  10475632 76352140 43560721 64127305 52746013 27013456 35601274
28  10462735 34501276 26075413 53617024 47320651 72156340 65743102
29  10367245 26145730 53072416 75413602 67501324 34726051 42650173
30  12067345 40752613 53621074 75406231 36145720 64370152 27513406
31  10376452 46502713 37025641 24653170 75160324 53741206 62417035
32  10763425 57341206 45102673 26570341 73026154 34657012 62415730
33  12075634 24107356 53462701 37546012 76351420 40613275 65720143
34  12563704 45712630 30671245 27350416 54026371 76405123 63147052
35  10562473 76143205 53726041 27405136 34651720 45370612 62017354
36  13620754 24705613 47052136 52167340 60513472 76341205 35476021
37  10467235 73152406 36510742 57301624 24076153 45623071 62745310
38  12546370 20713654 45367102 34602715 76425031 53071246 67150423
39  12376405 56027143 35401672 60153724 24765031 47612350 73540216
40  12507643 67023451 24750316 50316274 36471025 43165702 75642130
41  12340675 75021436 34156720 60417253 57602341 23765014 46573102
42  10347625 72560431 67053214 43605172 34721056 25416703 56172340
43  10345672 35762401 57610243 42176350 63051724 24507136 76423015
44  12603754 57460132 26541370 30752641 74315026 63027415 45176203
45  12603475 63147250 45362701 34750126 57426013 20571634 76015342
46  10573426 67351042 35742601 42067315 54106273 23610754 76425130
47  10346752 72150436 27563104 43617025 65072341 34725610 56401273
48  12453706 27065341 63572410 45706123 34617052 50321674 76140235
49  12357046 27016354 30645721 43562170 76120435 54703612 65471203
50  10352674 72506431 46715203 23041756 67423015 35670142 54167320
51  12046753 23401675 57613204 35167042 76350421 64572310 40725136
52  10563274 34675120 27401635 75146302 62357041 43012756 56720413
53  10356724 67102453 52041376 76523140 24710635 35467012 43675201
54  10347652 37610245 54176023 43752106 76025314 25461730 62503471
55  10356742 73140625 62075134 35702416 54613270 27461053 46527301
56  10453726 62345071 56710234 45027613 74561302 23176450 37602145
```

## References

- [AFTD] GitHub repository rainwangphy/aftd, files `IsPerfectSet.lean`, `IsReducedLatinSquare.lean`, `PerfectSetToReducedLatinSquare.lean` in `lean/AFTD/Kb/Tcs/` (seen 2026-12-26).
- [ANS-1055] OpenAI Codex, review of an earlier draft of this report, 2026-12-26 ([copy](../../reviews/ANS-1055-codex-review-perfect-partitions-197.md)).
- [BCL] R. Brualdi, H. Chiang, C.-K. Li, *A partition problem for sets of permutation matrices*, Bull. Inst. Combin. Appl. 43 (2005), 67–79.
- [FPY] M. J. Ferreri, A. L. Parameswaran, G. Yu, *Perfect partitions of regular bipartite graphs*, arXiv:2611.07118v1 (2026).
- [LSY] C.-K. Li, J. Soosiah, G. Yu, *Perfect partition of some regular bipartite graphs*, arXiv:1212.6091.
- [OMA] GitHub repository lefttosolve2/open-math-agents, pull requests #315984, #347245, #359378, #360311, #360335 (seen 2026-12-26).
- [TR] GitHub repository the-omega-institute/trureturing, issues #27761, #27800 (seen 2026-12-26).
