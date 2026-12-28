# Referee report on *Sub-additivity of the greedy saturating matching number under free combination*

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-292](../papers/greedy-saturating-matching/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed all three theorems and independently reproduced the class counts, all 81 product comparisons, the finite bounds and the rational loads. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `77b88d8b235fde99a5c63adbb308c413e2f706486aecd8d4a0b5196b72464d54`.

CORRECT

**PROVED — CORRECT.** The three theorems, the additional sufficient conditions, the exact product formula including its equality case, and the construction realizing the full stated range of costs are valid. The summary at `paper.md:13` accurately describes their scope.

**COMPUTED — CORRECT.** I independently reproduced the class counts, all 81 product comparisons, the finite bounds, and the reported rational loads. All ten manifest digests matched. All four supplied programs reproduced their recorded outputs byte for byte.

**OPEN.** The unrestricted inequality remains unresolved by the manuscript. I found no counterexample or missing step in the stated partial results.

## 1. Source, definitions, and preliminary tests

**PROVED — CORRECT, `paper.md:9–25, 162`.** I read the cited [Simon–Telle paper, arXiv:2503.14061v1](https://arxiv.org/pdf/2503.14061), particularly pp. 1–3, 15–18 and 21. The quotation after Remark 8.13 is accurate. Section 2 and Remark 2.1 give the stated matching, cost, direct improvement and greedy procedure. Definition 7.1 and equation (8) give precisely the product on disjoint domains and the direction of the inequality. Theorem 7.7 concerns the primed parameter as cited. The manuscript makes the nonempty-class convention explicit, as needed for the maximum defining cost. Inconsistent labeled samples in the source have no supporters and never enter a matching.

For a supported assignment, a strictly cheaper replacement is possible exactly when some shorter supported sample is unused. In a partial matching satisfying the occupancy rule, all such shorter samples occur earlier in increasing size order. Each unassigned row retains its full restriction because no different row supports it. Thus the partial matching extends greedily, including when further rows are added on the same domain. This also justifies passing from a subclass witness to a larger class below.

A target above level \(j\) requires \(V(n,j)\) distinct rows other than itself. Conversely, matching every realizable sample through \(j\) with a spare row works because every cheaper restriction of each representative occurs earlier. The spare row then has no choice through \(j\).

**PROVED — CORRECT, `paper.md:27`.** From an unmatched demand in a maximum matching, an alternating path to a free representative would increase the matching size. Otherwise every neighbor of the reached demands is matched back into those demands, with the initial demand unmatched. This gives the required deficient sublist. Necessity follows by counting distinct representatives.

## 2. Projection and target obstructions

**PROVED — CORRECT, Theorem 1, `paper.md:31–43`.** Fix a target \((a,b)\) above \(d+e\), where \(d=g(A)\). For its set \(U\) of size \(r\), let \(T\) be the realizable size-\(e\) samples confined to \(U\). Every \(s\in P_d(a)\) has at least \(r\) occupied extensions by members of \(T\) supported by \(b\).

For every retained \(s\), choose \(r\) occupied extensions as in the paper. In any subfamily of \(h\) retained samples all \(rh\) product representatives are distinct. If only \(h-1\) first rows other than \(a\) were available, the capacity would be at most
\[
r(h-1)+(r-1)=rh-1,
\]
because \((a,b)\) is unavailable. Hall's criterion therefore selects distinct first rows avoiding \(a\).

For a selected witness \((x,y)\mapsto(s,t)\), every cheaper restriction \(s'\) of \(x\) combines with at least \(r\) members \(t'\) of \(T\) supported by \(y\). Each pair has smaller total cost because \(|t'|=|t|\). All these pairs are occupied, so \(s'\) is retained. This gives a greedy partial matching in \(A\) exhausting \(P_d(a)\) while leaving \(a\) free, a contradiction.

The common second size may depend on the target provided it is at most \(e\). A private sample of size at most \(e\) gives \(r=1\). A singleton class can use the empty sample. In the padded square take all four rows as \(U\). Each supports four singletons and each singleton has at least two supporters. Taking a singleton partner proves \(g(B)\le e\), including the zero-cost case.

**PROVED — CORRECT, `paper.md:47`.** Every demand in a target subfamily sees the target, so deleting it reduces the union size by exactly one for any nonempty subfamily. This proves the equivalence defining \(H_d\). The Cartesian product of two witnessing families has \(fh\) distinct demands and at most \(fh-1\) available rows after deletion of the target. At level one, the empty sample followed by the target singletons gives a greedy play whenever these can be matched away from the target. Consequently every cost-one class satisfies \(H_1\). A cost-zero class is a singleton, since two distinct rows can be played successively to attain cost at least one.

**PROVED — CORRECT, `paper.md:49–51`.** In the three-cube with target \(000\), the zero pairs on coordinates \(12,13,23\) must use \(001,010,100\), respectively, when avoiding the target. The zero singletons at \(1,2,3\) can use \(011,101,110\), respectively, and the empty sample can use \(111\). This witnesses target-only feasibility. The three units force three further positive singletons, impossible with only seven other rows. Bit flips cover every target. The empty sample and the three zero singletons alone fit by the displayed assignments, giving cost at least two.

In the product, at most \(r\) of the \(3h\) pair assignments can have first component zero. Every other first component is the unit at the omitted position. Its positive singleton together with the same second sample is strictly cheaper, and the omitted position and second sample recover the original demand. Hence at least \(3h-r\) distinct additional samples require rows in the same rectangle. This requires \(8r\ge 7h+3h-r\), contrary to \(r\le h\) and \(h>0\).

## 3. Exact products and the range of costs

**PROVED — CORRECT, construction and upper bounds, `paper.md:55–85`.** For \(K>1\), \(2^{q-1}<K\le2^q\), so the suffix construction is feasible. For \(K=1\) the empty suffix works. At fixed \(d\), \(q=O(\log N)\), and the number of selectors tends to infinity.

Fixing the target's positive selector leaves \(K=V(N-1,d-1)\) target demands through \(d\), all confined to \(K\) rows including the target. This proves \(H_d\) and the analogous second obstruction. For \(d\ge2\), the ratio of the class size to \(V(N,d)\) tends to \(d>1\), while its ratio to \(V(N,d+1)\) tends to zero. Thus the primed cost is eventually \(d+1\). When the cap \(d+e-1\) determines \(k\), the rectangle obstruction gives the upper bound \(k+1\). Otherwise \(p<k+1\) and the product size is \(o(V(N+M,k+1))\).

At \(p=k\), the positive integer \(k-d=\beta e\) lies between \(1\) and \(e-1\). In particular \(M=o(N)\) and \(q_B\to\infty\). First-positive target demands through \(k\) number \(V(N+M-1,k-1)\). Their rectangle has capacity asymptotic to \(N^{k-1}/D\). If \((k-1)!<D\), demand exceeds capacity eventually. At equality the capacity divided by \(N^{k-1}/D\) is bounded above by
\[
(1-q_B/M)(1+C/M)<1
\]
for some fixed \(C\) and large \(M\), using \(M^e\le N^{k-d}\) and \(M\le N\). Meanwhile every factor in the falling product for \(\binom{N+M-1}{k-1}\) is at least \(N\) once \(M\ge k-1\). This handles the floor and equal coefficients. For \(d=1,e=2,\beta=1/2\), the rectangle has \(M(M-q_B)\le N\) rows against \(N+M\) demands, despite the global surplus.

**PROVED — CORRECT, lower bounds, `paper.md:87–103`.** If each demand sends one unit to eligible supporters and maximum load is \(L<1\), any nonempty family of \(s\) demands has at least \(s/L>s\) neighbors. Deleting any specified row preserves Hall's condition.

For boundedly many prescribed suffix bits \(s<q\), parity leaves \(2^{q-s-1}\ge K/2^{s+1}\) completions. For \(d=1\) the unique empty suffix contributes fraction one. At a fixed row, including its positive selector fixes one coordinate, leaving \(O(N^{d-2})\) choices through \(d-1\) when \(d\ge2\), each with \(\Omega(K)\) supporters. Omitting it gives \(O(N^{d-1})\) choices with \(\Omega(NK)\) supporters. Both loads vanish, including the empty-only level for \(d=1\).

For product indicators \(u,v\), the two supporter counts multiply. Dividing the per-row count by the supporter bound gives
\[
O\!\left(N^{j-u-v-p+u+\beta v}\right)
=O\!\left(N^{j-p-(1-\beta)v}\right).
\]
This vanishes for \(j<p\), proving the required lower bound at \(k-1\) in the exceptional case and at \(k\) in the other strict cases.

At \(j=p=k\) with \((k-1)!>D\), all shorter demands have vanishing load. So do level-\(k\) demands with \(v=1\), or with \(v=0\) and a suffix bit, the latter by the extra factor \(O(\log N/N)\). For the remaining **target** demands, \(u=1\) fixes the target's first group. For \(u=0\), excluding that group costs at most one additional group among \(N-O(\log N)\). The two eligible regions are disjoint. Their respective load bounds are \(D/(k-1)!+o(1)\) and \(D/k!+o(1)\), since \(M=o(N)\) and only boundedly many selector identities are forbidden. Their maximum is strictly below one eventually. Deleting the target and matching works because every cheaper sample of every level-\(k\) representative is among the shorter demands. This proves the asserted cost including the strict factorial branch.

**PROVED — CORRECT, `paper.md:107–109` and summary at line 13.** For the binomial variant, fixing the positive selector and choosing exactly \(d-1\) further coordinates gives the group size in distinct size-\(d\) samples at every row. The leading estimates and the \(O(1/M)\) relative error used at equality persist. For \(d\ge2\), bounded suffix prescriptions have at least two completions eventually, so no sample through \(d\) is private. Taking successively larger fixed \(d\) and sufficiently large \(N\) gives unbounded costs covered by Theorem 1.

The identical-factor ratio is \((2d)!/(4^d((d-1)!)^2)\), equal to \(3/2\) at \(d=2\) and at least \(d^2/(2d+1)>1\) for \(d\ge3\). Thus the cardinality comparison cannot give the desired upper bound there.

For \(d<r\le d+e\), the proposed \(\beta\) gives \(p=r-1/2\) and \(k=r-1\). At \(r=d\ge2\) the reduced first group still grows and has size at most \(V(N-1,d-1)\). Its individual load is \(O(N^{\delta-1})\), and the product load through \(d-1\) is \(O(N^{\delta-1-\beta e})\). Both vanish. The product size is \(O(N^{d-\delta+\beta e})=o(N^d)\), proving the matching upper bound. For \(d=e=1\) the four-row example has \(V(2N,1)>4\) and at least two rows, forcing cost exactly one.

## 4. Domains of at most five coordinates

**PROVED — CORRECT, `paper.md:113–123`.** The target and its \(\binom nk\) different representatives require at least \(w\) varying coordinates because \(w'\) varying bits allow only \(2^{w'}\) words. For each chosen disagreement coordinate, a witnessing representative forces \(\binom{n-1}{i-1}\) shorter samples at size \(i\) disagreeing there. A labeled size-\(i\) sample can be counted for at most \(i\) coordinates. Different sizes are disjoint, and each extra sample differs from every target restriction. Adding the target itself gives exactly the claimed lower bound.

**PROVED — CORRECT, `paper.md:125`.** An obstruction containing the empty sample would need at least \(m\) demands, impossible for \(m\ge x+2\). A size-one obstruction gives a private label. With \(m\ge3\) at most one row per coordinate has such a label. Thus some obstruction has size at least two. Writing \(z=x-t\), the condition \(z+2\le2^z\) requires \(z\ge2\). This rules out \(x\le3\) and leaves precisely the listed options for \(x=4,5\). For a largest obstruction the minimum outsider counts are \(4,5,4\) for \((x,t)=(4,2),(5,2),(5,3)\). Each exceeds \(t\). No outsider's obstruction can use a common outsider label, since its union would exceed the maximum obstruction size. Projection preserves distinctness and can only decrease the relevant supporter unions. The resulting class contradicts the already proved smaller-dimensional bound.

**PROVED — CORRECT, `paper.md:127`.** In the 15-row construction the six pair representatives have first-block weights one and two and last bit zero. The row \(1110\) supplies the remaining required fourth-coordinate zero singleton. The seven available rows ending in one supply the empty sample and both labels at the first three coordinates. Thus all 14 nontarget rows are distinct and all cheaper choices for the pairs are exhausted. The target can take a triple. Extension covers the full cube.

**PROVED — CORRECT, `paper.md:129–131`.** Two poor patterns on the same coordinate pair would each require six deletions from disjoint eight-vertex sets. The ten coordinate pairs therefore cover at most twenty present vertices by poor patterns, leaving a suitable target. There are 21 demands and at least 21 other rows. Any sublist containing the empty sample or both labels of a coordinate sees every row.

For three distinct pairs, each lies in three triples and two distinct pairs share at most one triple. Their triple union has size at least \(9-3=6\). Two distinct pairs lie in at least \(3+3-2=4\) quadruples. With five pairs, every quadruple contains a selected pair because at most four pairs meet its omitted point. Counting also the \(p\) two-element agreement sets and the full set, then subtracting ten, gives \(p+1\) for \(p\ge3\) and \(p+2\) for \(p\ge5\). For \(p=1,2\) the target choice gives three. One singleton covers at least six surviving rows, enough for \(p\le4\), and the pair bound handles larger \(p\). Two cover at least fourteen, enough for \(p\le10\). Three or more cover at least eighteen, enough for \(l+p+1\le16\). These bounds allow deletion of the target. All singleton labels are present before playing the pairs, so the matching is greedy.

**COMPUTED — CORRECT, `paper.md:133–150`.** I used \(w=\mathop{\mathrm{bitlength}}\binom nk\) and the equivalent summand \(\lceil w\binom ni/n\rceil\), enumerating ordered dimension and positive-cost pairs. I obtained the following differences, in order from \(n=k+1\) through 10.

| \(k\) | Minimum differences |
|---|---|
| 3 | 8, 11, 19, 26, 37, 61, 90 |
| 4 | 15, 22, 42, 49, 64, 86 |
| 5 | 29, 63, 86, 134, 275 |
| 6 | 51, 129, 252, 335 |

At \(k=7\) I obtained \(379,813,1563\), exceeding \(256,512,1024\). At \(n=10,k=4\) the bound without disagreement terms is \(387\), below \(21^2=441\), while the full bound is \(527\).

**PROVED — CORRECT, conclusion of Theorem 3, `paper.md:139–150`.** Positive differences exclude excess cost for sums three through six. Any violation at a sum at least seven would also exceed seven, impossible by the cube comparison when \(n>7\) and by the domain bound otherwise. The singleton and two-cost-one cases cover the smaller sums, including empty domains.

## 5. Independent computations and release checks

**COMPUTED — CORRECT, `paper.md:154–156`, `programs/layers.py`, `output/layers.txt`.** My independent search started with each target's restrictions strictly below a proposed cost. It selected a pending sample with fewest available supporters, branched over unused nontarget supporters, and added every strictly cheaper restriction of the chosen row, omitting demands already assigned. It rejected states with more pending demands than available rows. A successful branch is a closed partial matching and can be played in size order. Conversely any witnessing matching supplies a branch at every step. This avoids guessing the set of extra singleton labels.

I enumerated all nonempty class masks through four coordinates, removing each representative's images under all bit flips and coordinate permutations. The counts by greedy cost were as follows.

| Coordinates | Orbits | Cost 0 | Cost 1 | Cost 2 | Cost 3 |
|---|---:|---:|---:|---:|---:|
| 1 | 2 | 1 | 1 | 0 | 0 |
| 2 | 5 | 1 | 3 | 1 | 0 |
| 3 | 21 | 1 | 12 | 8 | 0 |
| 4 | 401 | 1 | 56 | 342 | 2 |

| Split | Equality | Below by one | Above sum |
|---|---:|---:|---:|
| \(1+1\) | 4 | 0 | 0 |
| \(1+2\) | 6 | 4 | 0 |
| \(1+3\) | 29 | 13 | 0 |
| \(2+2\) | 12 | 13 | 0 |

**PROVED — CORRECT, `paper.md:156`, `programs/layers.py`.** After flipping the target to zero, every one in a pair representative forces the corresponding positive singleton. Conversely, matching the guessed extras and all required target samples with this restriction supplies every cheaper choice. The layer test is exact. The cutoff is justified by \(L(4,3)=24>16\) and the full-domain bound in lower dimensions.

**COMPUTED — CORRECT, `programs/counts.py`, `programs/replay.py` and corresponding outputs.** My minimum union sizes over all \(2^6\) and \(2^{10}\) target-pair families, indexed by family size starting at zero, were
\[
(0,4,6,7,9,10,11),\qquad
(0,8,12,14,15,19,21,22,24,25,26).
\]
For \(M=10000,\ N=M^e,\ k=d+1\), the signs of first-group and global capacity minus demand were respectively \((-,+),(+,+),(-,-),(-,+)\) for \((1,2),(2,2),(1,4),(3,4)\). The first-positive counts for \(N=100,10000,1000000\) were \(397947,497853088516,499969500620995780\). My direct search gave cost three for the four-cube missing \(1111\). I also inspected the four replay mutations and reproduced their rejection.

**COMPUTED — CORRECT, `programs/groups.py`, `output/groups.txt`, `README.md` reproduction examples.** I partitioned rows by their labels on each coordinate mask and added the reciprocal of each cell size to every row in that cell, using exact fractions. The binomial variant gave the following counts within a group.

| \((N,d)\) | Size \(d\) | Size \(d-1\) | Original maximum load through \(d-1\) |
|---|---:|---:|---:|
| \((4,1)\) | 1 | 0 | \(1/4\) |
| \((8,2)\) | 7 | 1 | \(17/40\) |
| \((9,2)\) | 8 | 1 | \(391/900\) |
| \((11,3)\) | 45 | 10 | \(373/420\) |

The original product maximum loads through \(d+e-1\) were \(17/16,25/36,23/15,4453/1600\) for the four listed products in order. The first exceeds one, so uniform distribution alone is inconclusive. I checked the README witness directly. The empty sample uses \((4,4)\), the six negative labels use the three indicated rows and their transposes, and the two positive labels use \((1,2),(2,2)\). These nine rows are distinct, support their assignments and avoid \((1,1)\). My independent search also returned cost two.

**COMPUTED — CORRECT, `SHA256SUMS`, `run_checks.sh`, `output/`.** I verified all ten SHA-256 entries and ran the four Python programs sequentially with bytecode writing disabled, comparing captured standard output in memory to each supplied file. All comparisons passed.

## What failed and what I did not check

- **PROVED.** Target-only feasibility fails as a sufficient test at level two on the three-cube. The manuscript gives the correct obstruction. The global cardinality test also misses the first-group obstruction at \(d=1,e=2,\beta=1/2\).
- **COMPUTED.** The environment denied the requested `nice` priority adjustment. The short single-process checks completed successfully. My first independent run also encountered Python 3.9's lack of `int.bit_count()`. I replaced it in my scratch program with binary digit counting and reran the checks.
- **OPEN / unchecked.** I did not solve the unrestricted problem, exhaustively enumerate products above four total coordinates, or verify all five-coordinate classes by enumeration. The proof for two domains through five coordinates uses the arguments and finite comparisons above. I did not execute the shell wrapper in place because it creates files in the read-only release directory. I checked its manifest and program comparisons separately. I did not audit the historical search log, authorship, or review-status metadata.
