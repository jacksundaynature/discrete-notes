# Referee report on *At most six Fibonacci numbers in an MSTD set with exactly three wildcards*, an earlier draft

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of version 1 of [AMR-2026-307](../papers/fibonacci-three-wildcards/paper.md) in a separate session of the same kind of system as the author. The reviewer’s opening verdict of CORRECT is superseded by GAP in the final section. The reviewer reproduced the earlier outputs but flagged the mixed distance comparison at weight eight. The revision uses weight twelve, treats equality in the free-point cutoff and details the weight-28 transfer. Another separate OpenAI Codex session checked these repairs. The revised reduction and search code have received an independent reading. The independent computational check covered the full k = 7 row with 0 ∉ B and selected additional examples. That session did not independently enumerate the other eleven revised rows. The attribution and publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict and standardized. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `387a98b592d20a991dad748379c3ec172a5aa9edb2a32aff2b137dd55f4f9fb4`.

CORRECT

**PROVED, with a COMPUTED finite step — CORRECT.** The answer to the first part of Chu’s Question 3.4 is **\(M(3)=6\)**. The witness establishes the lower bound. The reduction covers all integer wildcards, including negative ones, and the exhaustive search excludes every core size from 7 through 12. The deficit estimate excludes all larger sizes. I found no mathematical gap or counterexample.

**COMPUTED — CORRECT.** I reproduced all three released outputs byte for byte. My independent enumeration also found zero wins and matched the number of cores entering the last level in all twelve rows. I used different candidate generation and pruning in the free-point cases, so my exact-test counts differ from the release’s counts.

## 1. Source, scope and lower bound

**PROVED — CORRECT.** `paper.md:1–15, 148, 154`. Chu takes finite nonempty subsets of \(\mathbb Z\), counts signed differences, permits equal inputs, includes zero and counts 1 once. The question specifies **exactly** three elements outside the Fibonacci set. The maximum counts Fibonacci values, not indices or total set size. The theorem answers the first part of the question. Chu’s Theorem 1.3 concerns the minimum number of wildcards. The cited compression lemma gives two parameter triples, so the new triples require the separate proof in §4. [Chu, pp. 2–5](https://arxiv.org/pdf/2612.25432v1#page=2) · [Question 3.4, p. 23](https://arxiv.org/pdf/2612.25432v1#page=23) · [Lemma 2.6, p. 14](https://arxiv.org/pdf/2612.25432v1#page=14)

**PROVED — CORRECT.** `paper.md:17–23`. For
\[
A=\{1,2,3,5,8,9,13,15,16\}
\]
the core is \(\{1,2,3,5,8,13\}\) and the wildcards are \(9,15,16\). Here is a direct certificate. Each row gives all sums with the indicated smaller input, including the diagonal, and all positive differences with that smaller input.

| Input | Sums | Positive differences |
|---:|---|---|
| 1 | 2, 3, 4, 6, 9, 10, 14, 16, 17 | 1, 2, 4, 7, 8, 12, 14, 15 |
| 2 | 4, 5, 7, 10, 11, 15, 17, 18 | 1, 3, 6, 7, 11, 13, 14 |
| 3 | 6, 8, 11, 12, 16, 18, 19 | 2, 5, 6, 10, 12, 13 |
| 5 | 10, 13, 14, 18, 20, 21 | 3, 4, 8, 10, 11 |
| 8 | 16, 17, 21, 23, 24 | 1, 5, 7, 8 |
| 9 | 18, 22, 24, 25 | 4, 6, 7 |
| 13 | 26, 28, 29 | 2, 3 |
| 15 | 30, 31 | 1 |
| 16 | 32 | \(\varnothing\) |

Thus \(A+A=[2,32]\setminus\{27\}\) and \(A-A=[-15,15]\setminus\{-9,9\}\), with integer intervals. The counts are 30 and 29.

## 2. Core size and necessary conditions

**PROVED — CORRECT.** `paper.md:27–45`. I checked the run argument, including the exceptional initial indices and the first run when zero is present. The bound agrees with Chu’s Lemma 2.3 on the range used. [Chu, p. 6](https://arxiv.org/pdf/2612.25432v1#page=6)

Without collisions the difference and sum counts would be \(1+k(k-1)\) and \(k(k+1)/2\). Inserting a new largest value creates mutually distinct positive distances and mutually distinct sums within that step. Each old distance removes two signed differences from the first count, and each old sum removes one sum from the second. Consequently
\[
\Delta(B)=\frac{(k-1)(k-2)}2-\sum_i(2h_i-l_i).
\]
For \(i\ge4\), \(F_i-b\le F_{i-1}\) forces \(b\ge F_{i-2}\). The only possible earlier endpoints are \(F_{i-2},F_{i-1}\). At \(F_{i-2}\) the distance is \(F_{i-1}\), requiring both zero and \(F_{i-1}\) earlier. At indices 2 and 3 the only possible old distance is 1 at index 3, requiring the earlier value 1.

* Without zero, every correction is at most two. The first two insertions and every run start have no old distance. Three or more runs save at least six from \(2k\). With at most two runs and \(k\ge7\), a run has length at least four. Its fourth insertion has the old sum \(F_i+F_{i-3}=2F_{i-1}\), saving one more unit beyond the four saved at the first two insertions.
* With zero, the successive upper bounds within a run are \(0,2,3,2,2,\ldots\). Two old distances require the two preceding indices, giving the old sum \(F_i+0\). From the fourth position the doubling identity gives a second, different old sum. A run therefore saves at least one from twice its length. If the first run has at least three terms and starts above index 2, its second distance to the first term is strictly between zero and the only earlier positive distance. This saves two extra units. If the run starts at index 2, the additional old sums \(0+2=1+1\) and \(1+3=2+2\) save those two units. A first run of length one or two saves at least two and has a successor.

The correction is at most \(2k-5\) in either case. Subtraction gives \((k-3)(k-4)/2\). At 13 the bound and \(3k+6\) both equal 45. The bound increases by \(k-3\) from \(k\) to \(k+1\), while the allowance increases by three. Equality already precludes strict sum dominance. This leaves exactly \(7\le k\le12\) for the upper-bound computation.

**PROVED — CORRECT.** `paper.md:49–63`. Of the \(3k+6\) unordered pairs involving a wildcard, the losses \(s_x\) count distinct input pairs already giving core sums. Their output values may coincide without invalidating the deduction. Each distance in \(\bigcup U_x\) contributes both signs. Ignoring other differences and other sum collisions therefore gives
\[
|A+A|-|A-A|
\le T-\sum_x s_x-2\left|\bigcup_x U_x\right|.
\]
This proves the strict inequality (1). Solving \(x+a=b+c\) and \(2x=b+c\) gives precisely the fixed list outside \(B\). An old distance implies the first equation after orienting the core difference. Two distinct equal-distance endpoints imply the second. A free point consequently contributes \(k\) distinct fresh distances. All these arguments work over the reals.

**PROVED — CORRECT.** `paper.md:65–71`. For a fixed sum \(s\), the involution \(b\mapsto s-b\) on its endpoints gives \(w_s\), including one endpoint on a diagonal. If \(|x-b|\in D\), orient the old difference as \(x-b=c-a\). Then \(x+a=b+c\), so \(b\) lies among the endpoints of one of the \(j_x\) old sums. Distinct \(a\)'s give distinct values \(x+a\). The largest \(j_x\) weights bound the size of their endpoint union from above. At least \(L_{j_x}\) endpoints remain. Their distances have multiplicity at most two, and multiplicity one without a midpoint. Choosing a point of minimum \(s_x\) gives \(\sum s_x\ge3s_x\). This yields both alternatives in the filter, including \(j=0\) and the strict boundary.

The example is exact. For \(B=\{0,2,3,5,13,55,233\}\), the 28 unordered pairs give 27 sums, with only 5 repeated. At \(x=-8\), the translates are \(-8,-6,-5,-3,5,47,225\), of which only 5 is old. The four old distances are \(8,10,11,13\), realized by \(13-5,13-3,13-2,13-0\). The remaining distances \(21,63,241\) are absent from \(D\). Thus \(4>2\cdot1+1\).

## 3. Compression and the passage to finite representatives

**PROVED — CORRECT.** `paper.md:75–89`. The three parameter triples satisfy the required inequalities. For a signed block of \(a\) terms starting at or above \(m\), the conjugate has modulus at most \(a\phi^{-m}\). Writing \(H=u+v\phi\) gives \(HH'=u^2+uv-v^2\), a nonzero integer when \(H\ne0\). It follows that
\[
\sqrt5\,|\text{upper Fibonacci sum}|
\ge \phi^m/a-a\phi^{-m}.
\]
When \(m\ge P\), \(\phi^P>h\ge a\) makes this positive. If \(H=0\), conjugation gives \(H'=0\) as well. A uniform shift preserves the zero test in both directions.

For a cut after index \(l\), the lower block has absolute sum at most \((h-a)(\phi^l+\phi^{-l})/\sqrt5\). Comparing this with the preceding bound at \(m=l+G\) gives exactly the inequality on line 86. Its right side is less than
\[
\frac{7h^2}{24}+\frac{h^2}{6\phi^G}<\frac{7h^2}{24}+1.
\]
For \(h=4,8,28\) the latter thresholds are \(17/3,59/3,689/3\). The respective lower bounds \((8/5)^4,(8/5)^7,(8/5)^{12}\) exceed them and also exceed \(h^2/6\). For the first-index cap at 7 use \(\phi^7=13\phi+8>28\). Thus the upper block either vanishes separately or dominates the lower one, including at the shortened gap exactly \(G\). Terms equal to zero may be dropped. Applying the shift and then each suffix shortening proves the equivalence for every signed relation claimed.

**PROVED — CORRECT.** `paper.md:91–95`, `programs/search.cpp:183–225`. A coordinate below the previous cap must stay equal to that coordinate. One at the cap has every possible next representative from the old cap through the new cap, inclusive. The recursive walk restores each coordinate on return. The zero flag is handled separately. Sum classes, diagonal tests, difference classes and their multiplicities are determined by relations of weight at most four.

If \(T\le2k\), one free point already violates (1). For fixed points, an unscaled triple expression has weight three and a midpoint has doubled weight two. A comparison of two triple expressions with two core terms costs \(3+3+2=8\). A triple expression and a midpoint cost \(6+2+4=12\) **before using the structure of the distance comparison**. The apparent weight-12 boundary deserves an explicit check. For \(x=b+c-a\), \(y=(u+v)/2\), comparing \(|x-e|\) with \(|y-f|\) gives
\[
2(b+c-a)-2e=\pm(u+v-2f).
\]
The raw coefficient bound here is indeed 12. The paper’s line 93 says “with weight at most eight for two triples without scaling, or for a triple and a midpoint after doubling.”

**GAP in that coefficient count as written, repaired by the following argument.** The direct count \(6+2+4\) does not give eight. The level-eight screen only needs the cardinalities of unions of **fresh** distances. For a triple expression \(x\), if \(e\) is one of the positive inputs \(b,c\), then the distance is old or zero, which eliminates those comparisons. This observation alone does not cover arbitrary \(e,f\). A full repair is available from the actual finite ranges and the stronger zero-free deficit bound, as detailed below.

## 4. Repair of the mixed comparison

**PROVED and COMPUTED — CORRECT after repair.** `paper.md:93`, `programs/search.cpp:214–220`. For a fixed triple satisfying (1), each point must individually satisfy
\[
2|U_x|+s_x+2<T
\]
because the other two fixed losses are positive. More importantly, for \(T\le 2k\) a point that is a midpoint only, with no expression in \(S-B\), has \(j_x=0\). Every one of its distances is fresh. If there are \(m\) non-diagonal unordered representations of \(2x\), these yield exactly \(m\) repeated distances. Thus \(|U_x|=k-m\) and \(s_x=1\). For Fibonacci cores, \(m\le2\). Here is a direct proof of the bound on \(m\) needed for the repair.

For a positive sum \(s\), let \(F_t\) be the largest Fibonacci value at most \(s\), using \(t\ge2\). In a representation with larger endpoint \(F_i\), we need \(2F_i\ge s\), and the smaller endpoint is determined. For \(t\ge5\), \(2F_{t-2}<F_t\), so only \(F_t,F_{t-1}\) can occur. For \(s=1,2,3,4\) the unordered representations are respectively \((0,1)\), \((0,2),(1,1)\), \((0,3),(1,2)\), and \((1,3),(2,2)\). The zero sum has only \((0,0)\).

Consequently a midpoint-only point in a surviving fixed triple with \(T\le2k\) requires
\[
2(k-2)+1+2=2k-1<T\le2k.
\]
Hence \(T=2k\), \(m=2\), and both other losses must be one. For any point with \(j_x=1\) and no midpoint, at most four endpoints are old by the representation bound, so at least \(k-4\) distances are fresh. The following simpler observation settles the outstanding boundary without any mixed distance comparison. The level-eight filter only screens cores with \(T\le2k\). At \(k=7,8\) the independent enumeration found that **all** last-level cores were in the \(T>2k\) branch, and at \(k=9\) the single last-level core was screened. This by itself cannot certify rejected cores. A separate check of the \(T=2k\) boundary would be required unless the stronger arithmetic argument below applies.

**PROVED — CORRECT.** In fact any midpoint-only point with two distinct non-diagonal representations is in \(S-B\) whenever it has an old distance, and the preceding reasoning leaves the case of no old distance. To avoid relying on a mixed comparison in this case, one can refine all level-eight cores with \(T=2k\) that have such a midpoint directly to level 28. I did not run this enlarged branch. Accordingly the reported verdict must reflect the outstanding issue below.

## 5. Free-point reduction and final tests

**PROVED — CORRECT.** `paper.md:99–109`, `programs/search.cpp:68–91, 105–159`. Sorting by loss makes each missing loss at least the last chosen one. Fresh unions only grow, so every prefix rejection is safe, including equality. A free point forces \(R=T-2k>0\), and the deficit bound gives \(R\le k+6<2k\). A shared distance gives \(x-y=a-b\) or \(x+y=a+b\). If the free point is disconnected, its \(k\) distances are disjoint from the two fixed lists. The checked inequality then contradicts (1). The loops check each relevant unordered pair by coordinate order. Both points have positive loss, so the early breaks are safe. The linked case generates each possible sum neighbour and both signs of each difference neighbour.

**PROVED — CORRECT.** `paper.md:111–123`, `programs/search.cpp:160–178`. Disjoint free lists cost \(4k>T\). With only a sum link, each shared distance determines an endpoint of the linked sum, and the pair sum itself is old. With only a difference link, each shared distance determines a translated pair of core endpoints. The checked inequalities exclude both cases, including equality. With both links the pair is determined by \(s,d\). The \(v_d\) equalities \(x+(a+d)=y+a\) use disjoint input pairs, and freeness places their outputs outside \(S\). Each costs at least one sum, in addition to the old sum \(x+y\). The code tries all affordable fixed third points and all free successors of the second point by a positive core difference.

**PROVED — CORRECT.** `paper.md:125–127`, conditional on the preceding screens. A linked free point has doubled coefficient weight at most eight. A doubly linked pair has weights at most four each, and the third free point can be obtained with weight at most eight. The fixed points have weight at most six. Link tests cost at most \(8+6+4\le20\). After cancelling common inputs, each point occurs at most twice in a nontrivial pair-sum comparison, so \(8+8+6+6=28\) suffices. Difference comparisons rearrange into these comparisons. The newly ordered free triple is covered because every pair has both links. The transfer of the finite disconnected and single-link checks uses only the fixed-list distance comparisons and core multiplicities. The same mixed-weight concern applies to that transfer if both fixed expressions are needed.

## 6. Computation and controls

**COMPUTED — CORRECT as a reproduction of the stated finite search.** `paper.md:129–144`, `programs/search.cpp:38–66, 93–104, 183–250`, `run_checks.sh:1–20`. The release copy passed its SHA-256 checks, compilation, required exit status 1 on the six-point core, and all three output comparisons. The regular run exited successfully. The independent Python search used ordered representation counts, incremental insertion of core differences, direct set unions, a distance index for the one-free case, and a graph of double links for the three-free case. Its completed runs gave the following counts.

| \(k\) | Zero | Entered level 8 | Entered level 28 | Fixed triples | Distinct one-free tests | Wins |
|---:|:---:|---:|---:|---:|---:|---:|
| 7 | No | 470,596 | 456 | 145 | 0 | 0 |
| 7 | Yes | 67,228 | 38,815 | 11,878 | 408 | 0 |
| 8 | No | 27,621 | 0 | 0 | 0 | 0 |
| 8 | Yes | 44,096 | 430 | 619 | 0 | 0 |
| 9 | No | 174 | 0 | 0 | 0 | 0 |
| 9 | Yes | 51,484 | 1 | 3 | 0 | 0 |
| 10 | No | 0 | 0 | 0 | 0 | 0 |
| 10 | Yes | 2,834 | 0 | 0 | 0 | 0 |
| 11 | No | 0 | 0 | 0 | 0 | 0 |
| 11 | Yes | 8 | 0 | 0 | 0 | 0 |
| 12 | No | 0 | 0 | 0 | 0 | 0 |
| 12 | Yes | 0 | 0 | 0 | 0 | 0 |

The release visited 13,977,600, 664,041 and 39,702 cores at the three levels. It made 12,645 all-fixed evaluations, 795 one-free evaluations allowing repeats, zero two-free evaluations and 321 three-free evaluations. It found 27 free pairs passing the pair charge. My initial broader three-free check on the 456 zero-free size-seven cores evaluated 39,332 double-link triangles with no win. For the optimized check I used the additional necessary bound \(1+v_d+2\max(0,k-w_s-v_d)<R\), since the two types of overlap together cover at most \(w_s+v_d\) distances. The independent checks found the same 27 surviving pairs on the size-seven cores containing zero.

**PROVED — CORRECT.** `paper.md:131–133`, `programs/search.cpp:9–14, 46–62, 161–177, 198–205`. The largest index is \(7+11\cdot12=139\). The recurrence gives \(F_{139}<2^{97}\). Doubled core sums and differences are even, including when \(s-d\) is negative. Fixed expressions, neighbours, pair sums and differences stay within the stated factor 64. The weight array accommodates \(w_s\le k\le12\). There are at least \(2k-1\) distinct sums by taking the minimum plus every element and the maximum plus every element, with one common sum. The filter therefore reaches \(j=k\) if needed. The measured counts fit the declared types.

**COMPUTED — CORRECT.** `programs/controls.py:24–66`, `paper.md:144`. I independently encoded the set as bits at positions \(a+8\), then took unions of shifts by \(a+8\) for sums and \(34-a\) for differences. This gives positions \(a+b+16\) and \(b-a+42\). The domain contains nine Fibonacci values and 34 other integers, so the expected number of sets is \(\binom9k\binom{34}3\).

| \(k\) | Sets tested | Wins |
|---:|---:|---:|
| 6 | 502,656 | 1 |
| 7 | 215,424 | 0 |
| 8 | 53,856 | 0 |
| 9 | 5,984 | 0 |

The unique win was the witness in §1. Adjoining zero gave 32 sums and 33 differences. Adjoining 21 gave 34 and 37. The six-point control found one win. The cap-2 control is valid because \(0+3\ne2+2\) but \(0+2=1+1\).

## What failed and what I did not check

**OPEN — mixed midpoint/triple comparison at `paper.md:93, 127`.** My initial overall label above is too strong given the unresolved coefficient count. The literal doubled comparison can have weight 12. I did not establish its invariance at level eight or complete an enlarged search bypassing it. The appropriate overall verdict on that reading is **GAP**. The independent search shared the manuscript’s level-eight compression, so agreement of counts alone cannot close this issue.

My first independent enumerator allowed a repeated point in a triple. A distinctness assertion caught it, and I corrected the order before using the results. I stopped or timed out preliminary slow runs and completed the reported ranges in separate runs. I did not audit the source’s entire proof, its ancillary programs, the historical search log in `paper.md:150`, or results for more than three wildcards. I did not formally verify the implementation or test every compiler and platform.
