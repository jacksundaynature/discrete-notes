# An absolute (3/2+ε)-approximation for offline bin packing with a per-bin maximum delay

2026-12-26 (version 1).

> **Status.** AMR-2026-133. Written by AI systems. The algorithm and the proof were found by an AI system (OpenAI Codex, [ANS-861](../../reviews/ANS-861-codex-hunt-scheduling.md)). Claude (Anthropic) read the proof line by line, dropped one abandoned attempt (the proof's Section 4.2), rewrote the argument in the form printed here, checked the key lemmas with its own programs and controls (Section 6), and did the search for earlier work (Section 7). The referee ([ANS-914](../../reviews/ANS-914-codex-review-binpack-delay-133.md)) found the proof correct after local repairs: the printed algorithm of Lemma 4 lacked the exact-coverage condition (0), the exponent estimate was wrong, the uniform bound on the constants lacked an argument, and Lemma 2(b) needed $`B\ge1`$. These were repaired in this text. A second comparison of every stage of the printed algorithm with the original ANS-861 text (Sections 4.1, 4.2a, 4.3) found two further omissions, now added: the dynamic program skips failed candidates (Next-Fit always exists), and the slots of the rounding that no item takes are deleted; **the repaired Lemma 4 (condition (0), the monotonicity argument for $`c_t`$) and the rewritten running-time paragraph were not reviewed again.** The end-to-end algorithm for many bins (Lemma 4 with its enumeration of bin types) was not implemented in our programs, except a reduced test of the exact-coverage condition (Section 6); the referee ran independent implementations of it on restricted inputs. Not peer reviewed; no human has checked the proofs. We claim no novelty: Section 7 says where we looked.

## Abstract

Lu, Ren and Liu (arXiv:2609.29589v2) study bin packing with a per-bin maximum delay. Offline, the problem is to partition items with sizes in $`(0,1]`$ and arrival times into unit-capacity bins, minimizing the sum over bins of $`1+(\text{last arrival}-\text{first arrival})`$. They prove that no polynomial algorithm has absolute ratio below $`3/2`$ unless P = NP, give a polynomial 2-approximation, and ask for an improvement of the factor 2. We show that for every fixed integer $`t\ge 10`$ there is a deterministic polynomial-time algorithm with absolute ratio at most $`\tfrac32(1+\tfrac1t)`$, so for every $`\varepsilon>0`$ ratio $`3/2+\varepsilon`$ with no additive term. The proof combines a shifted grid, Next-Fit, a greedy fractional assignment that splits at most $`b-1`$ items, and linear grouping, all known tools. The exponent of the running time is huge (it is dominated by the enumeration of bin types).

## 1 The problem and the result

**The source.** The model is that of [1], Section 3: items $`i`$ have sizes $`s_i\in(0,1]`$ and arrival times $`a_i\ge 0`$; a bin is a set of items of total size at most 1 that is sealed at some time, and costs 1 plus the waiting time of its oldest item. By Lemma 3.1 of [1],

```math
\mathrm{OPT}=\min_{\mathcal P}\sum_{B\in\mathcal P}\bigl(1+\mathrm{span}(B)\bigr),\qquad \mathrm{span}(B)=\max_{i\in B}a_i-\min_{i\in B}a_i ,
```

over partitions into capacity-feasible bins. Everything below is about this static problem. "Absolute ratio $`\rho`$" means cost $`\le\rho\cdot\mathrm{OPT}`$ on every finite input, as in [1]. The source writes (Section 8, "Offline approximation"): "The full temporal-span problem has neither a sharp known approximation threshold nor an AFPTAS. [...] Controlling this repeated loss, or improving the full problem's factor-2 approximation, would strengthen the computational guarantees. An absolute PTAS is ruled out by the 3/2 barrier unless P = NP". Its Appendix F.2 proves that no absolute ratio below $`3/2`$ is possible unless P = NP (all arrivals equal gives ordinary bin packing), and Appendix F.1 gives the factor 2.

**Theorem 1.** For every integer $`t\ge10`$ there is a deterministic algorithm, polynomial in the input length for fixed $`t`$, that outputs a feasible partition of cost at most $`\tfrac32(1+\tfrac1t)\,\mathrm{OPT}`$. In particular, for $`\varepsilon>0`$ take $`t\ge\max\{10,\lceil 3/(2\varepsilon)\rceil\}`$ to get ratio at most $`3/2+\varepsilon`$.

Together with the hardness result of [1], absolute ratio $`3/2`$ is thus the threshold for polynomial algorithms up to $`\varepsilon`$ (assuming P $`\ne`$ NP). The ANS-861 note states the weaker bound $`(1+1/t)^2(3/2+1/t)`$ (1.936 at $`t=10`$); its Section 4.3 proves the bound stated here, and we use that.

## 2 Notation and the plan

Sort the items by arrival time, ties by a fixed identity order. A *block* is a set of consecutive items in this order. For a block $`U`$ put $`D(U)=\max a-\min a`$ over $`U`$. A *reference packing* of $`U`$ is a partition of $`U`$ into $`b`$ feasible bins; let $`s`$ be the sum of the spans of its bins. Its cost is $`b+s`$. Total size of $`U`$ is at most $`b`$.

For a block $`U`$ the algorithm computes a feasible packing of cost $`C(U)`$ (the cheapest of the methods in Sections 3 and 4) and then solves, by dynamic programming over prefixes $`j=1,\dots,n`$,

```math
F(0)=0,\qquad F(j)=\min_{i\le j,\ a_j-a_i\le t}\bigl(F(i-1)+C(\{i,\dots,j\})\bigr).
```

A method that fails on a block (a guess without a feasible routing, no feasible vector, too many large items) is skipped; Next-Fit always succeeds, so every block has a candidate. The output is the packing behind $`F(n)`$. Every candidate is a feasible partition, so $`F(n)\ge\mathrm{OPT}`$. The work is to show $`F(n)\le\tfrac32(1+\tfrac1t)\mathrm{OPT}`$.

## 3 Few bins: two methods

**Lemma 1 (Next-Fit).** Let $`U`$ have a reference packing with $`b`$ bins. Chronological Next-Fit (close the current bin when the next item does not fit) packs $`U`$ with cost at most $`(2b-1)+D(U)`$.

*Proof.* If Next-Fit uses $`m`$ bins, bins $`2k-1`$ and $`2k`$ together have load greater than 1. So $`\lfloor m/2\rfloor<\text{volume}\le b`$ and $`m\le 2b-1`$. The bins are consecutive in time, so their spans add up to at most $`D(U)`$. $`\square`$

**Lemma 2 (fractional assignment).** Let there be $`B`$ bins $`j`$, each with an eligibility interval $`[\ell_j,r_j]`$ on a line and a residual capacity $`\rho_j\ge0`$, and a list of items with sizes and positions, processed in nondecreasing position. An item at position $`x`$ may use bin $`j`$ only if $`\ell_j\le x\le r_j`$. Process the items in order; send the volume of an item to the eligible bin with positive residual capacity and smallest $`r_j`$ (fixed tie rule), fill it, and continue with the next eligible bin until the item is placed. Then (a) if some fractional assignment (volumes of an item may be divided among eligible bins, capacities respected) exists, the procedure places every item completely; (b) the number of items that end up in more than one bin is at most $`\max\{0,B-1\}`$ (if $`B=0`$ the list of items is empty and nothing is split).

*Proof.* (a) Keep a fractional completion that agrees with everything placed so far. Suppose the procedure puts some volume of the current item (position $`x`$) into $`j`$, while the completion puts it into another eligible $`k`$. Then $`k`$ has residual capacity at that moment, so $`r_j\le r_k`$ by the choice of $`j`$. If $`j`$ has unused residual capacity in the completion, move the volume there. Otherwise $`j`$ holds volume of a later item at position $`x'\ge x`$; swap equal volumes. The swapped volume is eligible for $`k`$: $`\ell_k\le x\le x'\le r_j\le r_k`$, and for $`j`$ trivially. Repeating this realizes the choice of the procedure.
(b) An item that is split fills a bin completely before its last piece; call the first such bin $`e(x)`$. Distinct split items have distinct $`e(x)`$, because a bin is filled once. Let $`x^*`$ be the last split item and $`f`$ the bin of its last piece. The bin $`f`$ was not full when $`x^*`$ put positive volume into it, and no earlier item filled it afterwards; so $`f\ne e(y)`$ for every split $`y`$ (for $`y=x^*`$, because $`e(x^*)`$ was already full). Hence at most $`B-1`$ bins are of the form $`e(y)`$. $`\square`$

**Lemma 3 (guessing).** Let $`b\ge2`$, and let $`U`$ have a reference packing with $`b`$ bins, spans summing to $`s`$, and $`D(U)\le s`$. Then a packing of $`U`$ with cost at most $`b+s+1+D(U)`$ can be found in time $`n^{O(b)}\,b^{O(b^2)}`$.

*Proof.* Call an item *large* if its size exceeds $`1/b`$. A feasible $`b`$-bin packing has fewer than $`b^2`$ large items (volume at most $`b`$). Guess $`b`$ intervals $`[\ell_j,r_j]`$ with endpoints among the arrival times (at most $`n^{2b}`$ choices); guess for each large item an eligible bin so that capacities hold (at most $`b^{b^2}`$ choices). The right guess is the one given by the reference packing: the hull of each bin, and the bin of each large item. Put the remaining (small, size $`\le1/b`$) items through Lemma 2 with positions equal to arrival times and residuals equal to the capacity minus the large items. The reference packing is a fractional completion, so by (a) the procedure succeeds for the right guess; by (b) at most $`b-1`$ small items are split, of total size at most $`(b-1)/b<1`$. Remove them and pack them into one extra bin, of cost at most $`1+D(U)`$. Every other bin holds whole items, has total size at most 1, and has span at most the length of its guessed interval; the lengths add up to $`s`$ for the right guess. The cost is at most $`b+s+1+D(U)`$. Among all guesses that succeed the algorithm keeps the cheapest packing. $`\square`$

**Corollary.** Let $`2\le b\le K`$ and $`D(U)\le s`$ in the setting of Lemma 3. Then the cheaper of Next-Fit and the guessing method has cost at most
```math
\tfrac12\bigl[(2b-1+D)+(b+s+1+D)\bigr]=\tfrac32 b+\tfrac12 s+D\le\tfrac32(b+s).
```
For $`b=1`$ the block is itself one feasible bin, which is found by testing whether all of $`U`$ fits; its cost is $`1+D=1+s`$. The constants $`-1`$ and $`+1`$ cancel; this is why the ratio is absolute.

## 4 Many bins: grouping inside time cells

Fix $`t\ge10`$ and put $`M=t^2+1`$, $`\delta=1/(4tM)`$, $`K=10M`$.

**Lemma 4.** Let $`U`$ be a block with $`D(U)\le t`$ and a reference packing with $`b>K`$ bins and span sum $`s`$. A packing of $`U`$ with cost at most $`1.411\,(b+s)`$ can be found in polynomial time (for fixed $`t`$).

*Proof.* Divide time, starting at the first arrival of $`U`$, into half-open cells of width $`1/t`$; at most $`M`$ cells are occupied. Items of size greater than $`\delta`$ are *large*, the others *small*. In each cell $`c`$ with $`N_c`$ large items sort them by nonincreasing size and cut the list into groups of $`g_c=\lceil\delta^2N_c\rceil`$ consecutive items (the last group may be shorter). There are at most $`\lceil\delta^{-2}\rceil`$ groups per cell. Set the first group of each cell aside, to be packed singly. Round every item of a later group up to the largest size in its group. Each rounded item of group $`i`$ can take the place of a distinct item of group $`i-1`$ of the same cell in the reference packing (group $`i-1`$ has at least as many items, each at least as large as the rounded size); every slot of a group $`i-1`$ that no rounded item takes (all slots of the last group, and the excess slots when the last group is shorter) is deleted. We obtain a reference packing of the rounded large items plus all small items, in which the time cell of every item is unchanged and no bin got fuller.

A *bin type* is a pair of cells $`c_1\le c_2`$ together with the numbers of rounded large items of each (cell, group) class with cells in $`[c_1,c_2]`$ and total rounded size at most 1; there are at most $`\lceil1/\delta\rceil`$ large items per bin, so the number $`P`$ of types is a constant for fixed $`t`$. Its *enlarged cost* is $`1+(c_2-c_1+1)/t`$, at least the span cost of any bin whose items lie in cells $`c_1..c_2`$. In the reference packing, replace each bin by the type of its first and last occupied cell: the enlarged cost of a bin of span $`d`$ is at most $`1+d+2/t`$. So the modified reference is a vector of type multiplicities of total enlarged cost at most $`b+s+2b/t\le(1+2/t)(b+s)`$, and it is *routable*: the small items can be divided among the bins with every item in a cell within the bin's range, within the residual capacities. Let $`N_q^*`$ be the number of retained rounded large items of class $`q`$ (a class is a cell together with a group number $`\ge2`$; the set-aside groups are not counted), and $`A_{qj}`$ the number of items of class $`q`$ in type $`j`$. Enumerate all multiplicity vectors $`z\in\{0,\dots,n\}^P`$ with $`\sum_jz_j\le n`$ that **cover exactly**,
```math
\sum_jA_{qj}z_j=N_q^*\qquad\text{for every class }q, \qquad\text{(0)}
```
(types with no large item are allowed, and the zero vector is allowed exactly when $`N_q^*=0`$ for all $`q`$), assign the retained rounded items bijectively to the slots of the chosen bins, and for each such vector test routability of the small items with Lemma 2 (positions are cell indices, $`r_j=c_2`$ of the bin, residual capacities are 1 minus the rounded load). Without (0) the test is empty for the zero vector, which would leave all large items unpacked; (0) is what the modified reference satisfies, since the replacement maps the retained items bijectively into its slots. Keep the vector of least enlarged cost satisfying (0) and routable; its cost is at most that of the modified reference, and since every type costs at least 1 it uses $`b'\le(1+2/t)(b+s)`$ bins. If $`b'=0`$ there are no small items left to split.

By Lemma 2(b) at most $`b'-1`$ small items are split, each of size at most $`\delta`$. Remove them and pack them with Next-Fit separately inside each cell; every closed bin except the last of each cell has load more than $`1-\delta`$, so this uses at most $`\delta b'/(1-\delta)+M`$ bins, each of cost at most $`1+1/t`$. Unrounding (actual sizes are at most the rounded ones) keeps all bins feasible and does not raise costs. The set-aside items number at most $`\delta^2\sum_cN_c+M\le\delta b+M`$ (as $`\sum_cN_c<b/\delta`$), each costing 1. In total
```math
C\le(1+\tfrac2t)(b+s)\Bigl(1+\tfrac{(1+1/t)\delta}{1-\delta}\Bigr)+\delta b+(2+\tfrac1t)M. \qquad\text{(1)}
```
Put $`c_t=(1+2/t)(1+(1+1/t)\delta/(1-\delta))+\delta`$. For $`t\ge10`$ the factors $`1+2/t`$, $`1+1/t`$ and $`\delta=1/(4t(t^2+1))`$ are positive and non-increasing in $`t`$, and $`x\mapsto x/(1-x)`$ is increasing on $`(0,1)`$, so $`c_t`$ is non-increasing and $`c_t\le c_{10}=\tfrac65\bigl(1+\tfrac{11}{10\cdot4039}\bigr)+\tfrac1{4040}=\tfrac{97952219}{81587800}<1.201`$ (here $`M=101`$, $`\delta=1/4040`$, $`K=1010`$ at $`t=10`$; `check_constants.py` also checks many values of $`t`$ and the exact fraction). Since $`b>K=10M`$, $`(2+1/t)M\le2.1M<0.21\,b`$. Hence $`C\le c_t(b+s)+(2+1/t)M<1.201(b+s)+0.21b\le1.411(b+s)<\tfrac32(b+s)`$. Time: at most $`(n+1)^P`$ vectors, each tested in polynomial time. $`\square`$

## 5 Proof of Theorem 1

*Upper bound for the algorithm.* Fix an optimal partition $`\mathcal O`$. Put a grid of cells $`[g+kt,\,g+(k+1)t)`$ on the time axis with offset $`g`$ drawn uniformly from $`[0,t)`$. Cut every bin of $`\mathcal O`$ at the grid boundaries; the pieces (*fragments*) are feasible bins. For a bin of span $`d`$ the expected number of grid boundaries inside its hull is $`d/t`$, so it gains at most $`d/t`$ fragments in expectation, while its fragments' spans add up to at most $`d`$. By averaging, some offset gives a fragment partition of cost at most $`(1+1/t)\mathrm{OPT}`$.

Fix such an offset. In each grid cell, take the connected components of the union of the closed hulls of the fragments in that cell. A component $`Z`$ with $`b_Z`$ fragments and span sum $`s_Z`$ has $`D(Z)\le s_Z`$ (the length of a connected union is at most the sum of lengths) and $`D(Z)<t`$. The items arriving inside the hull of $`Z`$ are exactly the items of its fragments, so they form a block $`U_Z`$ (ties are never separated, since components are unions of closed intervals), and the fragments are a reference packing of $`U_Z`$. By the Corollary (if $`b_Z\le K`$) or Lemma 4 (if $`b_Z>K`$), $`C(U_Z)\le\tfrac32(b_Z+s_Z)`$. The components are disjoint consecutive blocks of arrivals, each of span less than $`t`$, so the dynamic program may use them all, and
```math
F(n)\le\sum_Z C(U_Z)\le\tfrac32\sum_Z(b_Z+s_Z)\le\tfrac32\Bigl(1+\tfrac1t\Bigr)\mathrm{OPT}.
```
The algorithm does not know the offset: the dynamic program minimizes over all cuts.

*Running time.* For fixed $`t`$ the constants $`M,K,\delta,P`$ are fixed. There are $`O(n^2)`$ blocks. Per block, Lemma 3 costs $`n^{O(K)}K^{O(K^2)}`$ for each $`b\le K`$, and Lemma 4 costs $`(n+1)^P`$ vector tests. All numbers are sums, differences and comparisons of the input rationals, with polynomial bit length. So the algorithm is polynomial for fixed $`t`$. The two contributions to the exponent are about $`2K`$ (endpoint guesses, Lemma 3) and $`P`$ (Lemma 4); the number of bin types satisfies $`P\le\tfrac{M(M+1)}2\binom{L+h}{h}`$ with $`L=M\lceil\delta^{-2}\rceil`$ classes and $`h=\lceil1/\delta\rceil`$ items per bin, which is far larger than $`2K`$. We do not try to estimate the exponent further. $`\square`$

## 6 Programs and checks

All programs are Python 3 standard library, exact integer or rational arithmetic; `programs/` has them and `logs/` has the outputs (commands in `logs/COMMANDS.txt`).

* `bp.py` implements Next-Fit, the greedy of Lemma 2, the guessing method of Lemma 3 (all guesses of $`b\le K`$), a brute-force optimum over all set partitions, and the dynamic program.
* `test_lemmas.py`: for random instances (3 to 8 items, sizes in $`\{1,\dots,12\}/12`$, few arrival times) and **every** feasible partition $`P`$ of the instance, it checks Lemma 1 (cost at most $`(2b-1)+D`$), and for $`b\ge2`$ it runs the guessing method with the intervals and the large-item placement taken from $`P`$ and checks: the greedy succeeds, at most $`b-1`$ items are split, the split volume is below 1, and the cost is at most $`b+s+1+D`$. Also the Corollary (for $`D\le s`$, 6 items or fewer). Results: 3000 instances (104,411 partitions) with up to 7 items, and 150 instances (13,906 partitions) with up to 8 items: no failure of Lemma 1 or Lemma 3, the greedy never failed; the bound of $`b-1`$ split items is attained. Corollary: 400 plus 60 instances, 1,439 reference partitions with $`D\le s`$, no failure.
* *Controls.* With the greedy changed to "latest right endpoint first", the greedy failed to place the items in 784 of 10,297 reference partitions (so the check of Lemma 2(a) bites). With Next-Fit only the maximal ratio on the Corollary check was 1.2857, with rounding only 1.0; neither exceeds 3/2, so these two checks are weak on instances this small, where the guessing method finds an optimum; we report this as it is.
* `test_dp.py`: the whole dynamic program (with $`K=n`$) against brute-force optimum, 60 instances of up to 5 items, grid widths $`t=1,2,4`$ (times scaled by 4): no cost below the optimum, no violation of $`\tfrac32(1+1/t)`$, the largest observed ratio is 1.0. Control (Next-Fit only): ratio up to 1.176, no violation. This test only shows that the code produces valid packings.
* `test_group.py`: the replacement step of Lemma 4 on 3000 random instances with exact fractions (random reference packings, cell widths $`1/t`$ for $`t=2,3,4`$, $`\delta\in\{1/5,1/6,1/8,1/10\}`$): no bin exceeds capacity, no bin has more than $`\lfloor1/\delta\rfloor`$ large items, the set-aside count is at most $`\delta^2N+M`$, the enlarged span is at most $`d+2/t`$. Control (items of group $`i`$ placed into slots of group $`i+1`$): 7,936 capacity violations.
* `check_constants.py`: the inequality $`c_t\le1.201`$ and $`1.201+0.21<3/2`$ for the values of $`t`$ listed above, and the exact value $`c_{10}=97952219/81587800`$.
* `test_cover.py` (reduced test of the exact-coverage condition (0) in Lemma 4): random instances of large items in one cell, grouping, then enumeration of all multiplicity vectors over bin types with and without (0). With (0) every retained item is packed; without it, the zero vector wins and leaves items unpacked in the cases counted in `logs/cover.log`. In the reduced test every group has one item, so the rounding is trivial; it shows only the effect of (0) (600 instances: all retained items packed with (0), and no cost above the reference's bin count; without (0), 4,809 retained items left unpacked). The referee's example of 1,012 unit items at $`t=10`$ is only counted by hand in the log (the rounded items have size 1, so only singleton types fit), not enumerated.

**Not checked by program:** the enumeration of bin types, the routing inside Lemma 4, and the bound (1) on whole instances. They rest on the proof above.

## 7 Earlier work and what remains

On 26 December 2026 we searched DataCite (title and description queries combining bin packing with delay, approximation, temporal span, dispatch, batching and waiting, and the author name "He, Zixuan" with bin packing), the arXiv API, a web search, and the file trees of seven GitHub repositories where AI systems publish solutions (path names only; one search of issues returned nothing). We found the source [1] and one citing paper by the same authors, [2], an online problem with capacities on trees, which only cites [1] and gives no offline result for this problem. The citation lists from Semantic Scholar and OpenAlex could not be fetched (HTTP 429), so other citing papers may exist. A related but different model is *timely bin packing* (items with deadlines, the objective is the number of bins), whose offline version is the clique partition problem in weighted interval graphs; hardness $`3/2`$ and a 2-approximation are cited in [3] from Chen et al. and Myung. For ordinary bin packing the absolute ratio $`3/2`$ is classical ([4], [5]); our argument uses the same pattern of balancing a $`2b-1`$ and a $`b+1`$ bound, and the tools are the shifted grid [6], linear grouping [7] and Next-Fit. We did not find this result, but this does not show that it is new.

Open: the exponent is far from practical; a better scheme (for example an absolute ratio $`3/2`$ exactly, or an APTAS-type bound with a small additive constant) is not addressed here.

## References

1. T. Lu, R. Ren, S. Liu, *Online Bin Packing with Per-Bin Maximum Delay*, [arXiv:2609.29589v2](https://arxiv.org/abs/2609.29589v2).
2. T. Lu, R. Ren, S. Liu, *Capacitated Multi-Level Aggregation with Maximum Delay*, [arXiv:2610.26497v3](https://arxiv.org/abs/2610.26497v3).
3. P.-L. Chiang, W.-K. Hon, Y.-C. Huang, L.-T. Yang, *Online Timely Bin Packing Revisited*, [arXiv:2611.09611](https://arxiv.org/abs/2611.09611), Section 1.4 (citing Chen et al. and Y.-S. Myung, *On the clique partitioning problem in weighted interval graphs*, Theoret. Comput. Sci. 396 (2008), 290-293); we read only the citing text, not those two papers.
4. D. Simchi-Levi, *New worst-case results for the bin-packing problem*, Naval Res. Logist. 41 (1994), 579-585 (cited from memory; not re-read).
5. D. S. Johnson, A. Demers, J. D. Ullman, M. R. Garey, R. L. Graham, *Worst-case performance bounds for simple one-dimensional packing algorithms*, SIAM J. Comput. 3 (1974), 299-325 (cited from memory; not re-read).
6. D. S. Hochbaum, W. Maass, *Approximation schemes for covering and packing problems in image processing and VLSI*, J. ACM 32 (1985), 130-136 (cited from memory; not re-read).
7. W. Fernandez de la Vega, G. S. Lueker, *Bin packing can be solved within 1+epsilon in linear time*, Combinatorica 1 (1981), 349-355 (cited from memory; not re-read).
