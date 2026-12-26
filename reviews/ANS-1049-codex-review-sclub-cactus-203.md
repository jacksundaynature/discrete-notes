# ANS-1049: Referee report on AMR-2026-203, a draft

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the first draft of [AMR-2026-203](../papers/s-club-cluster-edge-deletion-cactus/paper.md); the line numbers refer to this draft. The published text applies the corrections; among other changes the argument on hardness in Section 6 is removed. They were not reviewed again. The programs of the reviewer are not included. In this copy the title has the number of the report and every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `82231e8cffaaf1fae1f93c20444dcf40cb62e8202239ecc2cefef7fed391047b`.

**Theorem 1 and Propositions 2 and 3 are CORRECT.** I recommend retaining all three. Lemma 2 needs only pairwise intersection of circular arcs. The proof uses Helly’s property on a line, where it is valid.

**Withdraw the interval and affine-endpoint claims at line 102.** They are **WRONG**. I give a counterexample and a replacement proof for the obstruction to representing all complements of 2-subdivisions on a fixed network. Lines 98–100 also need corrections for cycle components, hub-free balls, and the surviving core after cuts. These issues do not affect the cactus algorithm.

**COMPUTED.** An independent exhaustive comparison on all 1,486 rooted connected simple cacti up to eight vertices found **zero discrepancies in 48,948 cost-table entries**. I verified all 17 entries of the frozen checksum manifest. Line numbers below refer to the frozen `paper.md`.

## 1. Theorem 1 and its lemmas — PROVED

### Lemma 1 and the ball formulation, lines 33–41 — CORRECT

Every component outside the nonempty 2-core is a tree attached by a single edge. A cycle outside the core, or a path through an outside component joining two attachments, would survive leaf pruning. A shortest path cannot benefit from an excursion out of the core and back through the same attachment. The same argument makes each hanging tree isometric. For distinct roots \(p,q\), maximizing the distance independently at the two ends gives exactly
\[
h_p+d_K(p,q)+h_q.
\]
This also proves the version needed in Section 4 for arbitrary connected hanging pieces of bounded internal diameter attached at single vertices. Such a piece can itself contain cycles.

At line 39, replace “take the point at distance \(r\)” by “take the point at distance \(\min\{r,d_K(p,q)\}\) from \(p\).” The former point need not exist on the chosen shortest path. The latter is in both balls whenever \(d_K(p,q)\le r+r'\). The converse follows by the triangle inequality. After doubling, integer radii and integral shortest-path lengths give an integral witness, including contact at an original edge midpoint.

Two heights strictly above \(s/2\) violate their mutual constraint. The cost tables are non-increasing because increasing a cap enlarges the feasible set. The distinction between a cap and an attained height is harmless. An optimizer under caps realizes heights no larger than the proposed vector, and every actual solution supplies its own feasible vector. This also justifies charging \(c_{i^*}(H)\) when guessing a large height.

### Lemma 2, lines 45–50 — CORRECT

The preliminary check \(\lfloor L/2\rfloor\le s\) is necessary even for zero heights. The eccentricity of each cycle vertex is \(\lfloor L/2\rfloor\), so \(h_i\le s-\lfloor L/2\rfloor\) is necessary. This cap accounts for vertices whose selected height is zero and hence contribute no arc. The exceptional height, if present, needs its own eccentricity check and imposes the stated distance caps on all other vertices. In the branch with no exception, omit every term involving \(i^*,H\), and take the baseline \(\sum_i c_i(0)\).

For positive levels \(j,j'\) at different vertices, intersection means
\[
2d_C(p_i,p_{i'})\le(s-2j)+(s-2j').
\]
This is exactly the pair constraint. A clique requires only these pairwise intersections. For example, on \(C_6\) take \(s=4\) and heights \(1\) at positions \(0,2,4\), zero elsewhere. The three radius-one arcs in original units meet pairwise at three different points and have empty total intersection. The vector is feasible and the clique accepts it. Replacing the clique by a common-point search would lose this vector.

At each centre the lower levels give supersets of the higher levels. Completing a clique to prefixes therefore preserves all intersections and adds nonnegative weight. The weights telescope to the saving from the baseline. Full-circle arcs can be taken immediately as universal vertices. Point arcs and coincident closed endpoints can be handled by slightly expanding the proper arcs and then perturbing endpoints, preserving all intersections because every originally disjoint pair has positive separation. The doubled integer model makes this straightforward.

The cited weighted algorithm applies to general circular-arc graphs. Hsu gives an \(O(MN)\) bound for \(N\) vertices and \(M\) edges. [Hsu, SIAM Journal on Computing, 1985](https://doi.org/10.1137/0214018)

### Block decomposition, Lemma 3 and bridges, lines 54–62 — CORRECT

Rooting the block–vertex incidence tree determines a unique entrance to each block. In a cactus, an outside route between distinct vertices of the same block would contradict the block decomposition. After deletions, distances within a surviving piece of a block must be measured along its surviving edges.

For different child blocks, every cross path passes through \(v\), so the maximum cross distance is the sum of the two largest heights. For \(t\ge2\), take the largest part as \(a\) and the second largest height as \(r\). Conversely, two ordinary parts have sum at most \(2r\le s\), and an ordinary part and the exceptional part have sum at most \(r+(s-r)=s\). Intersect all caps with \(h\). For \(t=1\), take \(r=0\) and the sole block as \(a\). This supplies the missing convention for “the second largest” at line 60. The empty case is explicit.

Deleting a bridge costs one plus the unrestricted optimum below its child. Keeping it consumes one unit of height and is possible only for \(x\ge1\). Monotonicity gives \(\min_h c_u(h)=c_u(s)\).

### Intact and broken cycles, lines 64–68 — CORRECT

For an intact block, the root-side attachment has height zero within this block. The maximum distance from the top to the part at \(p_i\) is \(d_C(v,p_i)+h_i\). Reject a negative cap or an excessive cycle diameter.

For a broken block the two runs of kept edges from the top have lengths \(a,b\). Their vertices occupy positions \(-b,\ldots,0,\ldots,a\) on the surviving path. The distance in the extra cap at line 68 is the absolute value of this position. Using the original cycle distance here could incorrectly accept a long path after its shortcut has been cut.

If \(a+b=L-1\), the two boundary edges coincide and the cost is one deletion with an empty middle. Otherwise the two distinct boundary edges cost two, including when the middle has just one vertex. With \(P(i,j)\) the optimum for one intact middle segment, the additional cost for a middle of length \(m\) is
\[
D(0)=0,\qquad
D(j)=\min_{0\le i<j}\{D(i)+\mathbf1_{i>0}+P(i+1,j)\}.
\]
This charges each internal cut once. Each deletion pattern determines such runs and a segmentation, and each such choice gives a deletion pattern. The attached tables include the costs of detached components below their own vertices exactly once.

### Lemma 4, lines 70–74 — CORRECT

In the small-height case put \(r_i=s-2h_i\). The intervals with centres \(2i\) and radii \(r_i\) intersect pairwise exactly when the path inequalities hold. The largest left endpoint is at most the smallest right endpoint. Both are integers. Clamping a common point to \([2,2m]\) preserves membership since every centre is in that range. Thus there is an integral \(Z\), with odd \(Z\) permitted. For example, two adjacent vertices with \(s=1\) and both heights zero require \(Z=3\).

For a unique large height \(H=h_q\), the bounds against \(q\) imply for all other distinct \(i,j\)
\[
h_i+h_j+|i-j|
\le h_i+|i-q|+h_j+|j-q|
\le2(s-H)<s.
\]
The singleton path is also covered. In case (a) use the cap \(\lfloor(s-|2i-Z|)/2\rfloor\), intersected with any external cap. Reject negative caps. In case (b) check the exceptional cap itself. All remaining table choices are independent by monotonicity.

### Running time and conclusion, lines 19, 41, 54, 76 — CORRECT, with two accounting clarifications

At line 76, “Lemma 3 costs \(O(ts^2)\) per vertex” uses a shared sum. For fixed \(h,r\) set \(A=\min(r,h)\), \(B=\min(s-r,h)\). Compute
\[
\sum_b g_b(A)+\min_a\bigl(g_a(B)-g_a(A)\bigr)
\]
in \(O(t)\). All these block tables have finite entries because deleting all edges is feasible. For a leaf allow \(O(s+1)\) to fill the table. For \(s=0\) the optimum is \(|E|\), or use \(s+1\) in the bounds.

The \(O(L^2)\) broken-cycle count is the number of run pairs. The root segment must also be evaluated for each cap \(x\), or tabulated for all caps. A path piece with \(m\) vertices needs \(O(m^2(s+1))\) time by scanning every centre or exceptional pair and using direct table lookups. Even recomputing all middle segments for every run pair and cap is polynomial. For the intact case there are \(O(s+1)\) caps, \(O(1+Ls)\) branches per cap, and \(O(Ls)\) arcs per branch. Hsu’s bound is at most cubic in the arc count apart from trivial empty cases. The reduction to \(s<n\) prevents a pseudopolynomial dependence on the encoded input.

Bottom-up induction now proves the table invariant in both directions. For disconnected inputs sum the component minima and compare the sum with \(k\). A graph with feedback edge number at most one has at most one cycle in total. The stated corollary follows.

## 2. The two height reductions — PROVED

### Proposition 2, lines 25, 80–82 — CORRECT, with a wording correction

Check \(\mathrm{diam}K\le s\) first. The forced height-zero balls encode \(j\le s-\mathrm{ecc}_K(p)\). In an exceptional branch also check \(H+\mathrm{ecc}_K(p^*)\le s\) and impose \(j\le s-H-d_K(p,p^*)\) elsewhere. These checks precede the type guesses.

A ball is geodesically connected to its centre. Two balls with a common hub have that hub as a witness. A ball avoiding both hubs is confined to one open chain, where it is an interval. Balls of this type in a clique must use one chain. Write their actual intersection as
\[
[\ell^*,r^*]=[\max_I\ell(I),\ \min_I r(I)].
\]
The extrema are integral in doubled coordinates, and equality is allowed. A ball containing \(x\) and avoiding \(y\) cuts the chain in a prefix. Indeed, reaching an interior point from elsewhere requires entry through \(x\) or \(y\), and entry through \(y\) would include \(y\). A centre on the chain also covers the segment from itself towards \(x\) if the ball contains \(x\) and avoids \(y\). Such a prefix meets every selected interval exactly when it reaches \(\ell^*\). The suffix test uses \(r^*\).

At line 82, “meets all kept neither-balls if and only if it contains the point \(\ell^*\)” is exact for the actual extrema. An arbitrary guess may keep only intervals whose largest left endpoint is strictly smaller than the guess. The test then suffices and can be stronger than necessary. For example, a kept interval \([2,8]\), guess \([4,6]\), and prefix \([0,3]\) illustrate the distinction. Change “if and only if” to “it suffices, and is necessary for the true extrema of the selected family.” The optimal family survives its own guess. In the no-interval branch discard all hub-free candidates and omit both endpoint tests.

On the first side, \(x\)-only balls share \(x\), retained intervals share the guessed segment, and both types contain \(\ell^*\). On the second side all balls contain \(y\). Thus the true disjointness graph is bipartite. A both-hub ball may miss an interval, so retaining those conflict edges is essential. Bipartite maximum-weight independent set follows by complementing a minimum-weight vertex cover, computable by min-cut.

Complete the selected levels **after** solving the filtered instance. An enlarged ball can change type or fail a guess about unused classes. It still meets every ball it previously met and respects the original unary height bounds. This is sufficient for reconstruction.

### Proposition 3, lines 27, 84–90 — CORRECT

A singleton-type ball can enter only chains incident with its hub. Its trace on a nonloop chain from that hub is a prefix, by the connectivity argument above. Use the actual trace extent, which can depend on the chain containing its centre.

- **Hub-free balls on a loop at \(x\), line 86.** Every retained ball with a hub must contain \(x\). Put these balls on one side and the common-segment intervals on the other. A ball containing \(x\) may enter the loop from both ends. The true conflict graph handles this.
- **Hub-free balls on \(xy\), line 86.** A \(z\)-only ball cannot reach the interior. After the prefix and suffix tests, all balls of types \(x,xz\) and the hub-free intervals contain \(\ell^*\). All balls of types \(y,yz,xy,xyz\) contain \(y\). This proves the stated bipartition directly, including the three-hub type.
- **No hub-free balls, line 88.** Distinct singleton types \(x,y\) can meet only on the direct \(xy\) chain. Without such a chain reject guesses using both classes. With one chain, the minimum extents in the two directions must sum to at least its doubled length. Guess the used classes, discard unused ones, reject incompatible threshold pairs and impose the thresholds as lower bounds. There are at most six ordered extents, each with \(O(n)\) values, hence \(O(n^6)\) guesses for this stage. Every pair of retained singletons meets. Any two types of size at least two share a hub. Only singleton versus complementary pair conflicts remain.

The \(O(n^6)\) count excludes the separate exceptional-height guess, as it should. Neither the minima nor the guessed segment endpoints need to be attained by the optimizer of every filtered instance. Taking the best over guesses is exact by preservation of an optimal family and use of actual disjointness edges. Lines 25 and 27 would be more precise as “polynomially many bipartite MWIS instances.” Line 92 correctly limits the scope to the height problem.

## 3. General feedback edge number — PROVED corrections

### Fixed \(s\), lines 17 and 96 — CORRECT

Choose one endpoint of every edge outside a spanning forest. These at most \(f\) vertices hit every cycle. Adding them to every bag of a forest decomposition gives width at most \(f+1\). The cited theorem for \(s+\mathrm{tw}\) thus gives FPT for \(s+f\), in particular for each fixed \(s\). The elementary cases \(s=0,1\) can also be handled directly on bounded treewidth, with \(s=1\) included by the same distance-state algorithm or the usual forbidden induced \(P_3\) formulation. [Montecchiani et al., Theorem 1 and Section 4](https://arxiv.org/pdf/2205.10834)

### Kernel and chains, line 98 — WRONG as stated, repairable

> “The 2-core of \(G\) consists of at most \(2f-2\) vertices of degree at least 3 (the kernel) and at most \(3f-3\) chains.”

A forest has \(f=0\) and the displayed bounds are negative. A single cycle has \(f=1\), a nonempty 2-core, and no branch vertex from which to start a chain. A disconnected graph can have pure cycle components in its 2-core even for larger \(f\).

Process components separately. Remove the tree and unicyclic cases by Theorem 1. For a connected remaining core \(K\) with \(f\ge2\), pruning leaves preserves \(f\), and
\[
\sum_{v\in K}(\deg_K(v)-2)=2f-2.
\]
Thus the number \(b\) of branch vertices is at most \(2f-2\). Suppressing degree-two vertices, counting loops twice in the degree sum, leaves \(b+f-1\le3f-3\) edges. These are exactly the chains.

**CORRECT** for the first and last cuts, with an implementation detail. One cut has no middle and costs one. Two distinct extreme cuts cost two plus the independent middle path DP. Compute the two attached end tables from the fixed extremes. In the surviving graph prune tree branches into height tables, including any formerly branching vertices that now hang outside a cyclic core. Solve tree pieces by the tree DP and pure cycle cores by Lemma 2. Distances for surviving components must be recomputed after the cuts.

### The \(\kappa\)-partite reduction, line 100 — GAP, repairable

> “Balls containing no kernel vertex lie inside chains and are reduced by the guess of Section 5. So (ii) is a maximum weight independent set in a \(\kappa\)-partite graph, \(\kappa\le2f-2\).”

Assigning a ball to a hub it contains leaves the hub-free class unassigned. The following completes the coloring without spending an extra color.

For a nonempty guessed hub-free family on a chain \(xy\), discard hub-containing balls with neither endpoint and apply the one-endpoint filters. Assign every ball containing \(x\) but avoiding \(y\) to \(x\), and put the hub-free intervals in that same class. All contain \(\ell^*\). Assign balls with both endpoints to \(y\), as well as those containing only \(y\) among the endpoints. In fact this branch is bipartite for **any** number of hubs. For a loop at \(x\), use the two sides from Proposition 3. With no hub-free balls use the original assignment. A core with one branch vertex and loops is a cactus and can be handled separately. Pure cycles need the exception above.

For two branch vertices, loops are possible in addition to parallel paths. Proposition 2 as worded covers the parallel paths. The loop case follows from the preceding argument or from the cactus block decomposition for the loops. With three hubs, “at most one path” should mean at most one **chain** per distinct pair. Alternative routes through the third hub are allowed.

This repairs the reduction. A bound on the number of independent parts alone supplies no polynomial algorithm for arbitrary three-partite MWIS. The threshold argument at line 88 uses the single-chain assumption. The report’s statement about lacking an XP algorithm should remain a statement about the scope of its method.

### Hardness discussion, line 102 — CORRECT citation, WRONG interval inference, GAP in the permutation argument

The cited result is for connected subgraphs of subdivisions and uses complements of 2-subdivisions. The construction specifies independent extents on different paths. [Chaplick et al., §6.1, Theorem 8 and its proof](https://arxiv.org/pdf/1608.02389)

For **distinct** chains the four endpoint-route inequalities are correct. For a shared chain the direct segment requires the extra test \(|t-t'|>R+R'\). Even on distinct chains the assertion

> “the balls of another class missed by a given ball form an interval whose ends are affine in \((u,w)\)”

is **WRONG** in centre order. The inequalities impose simultaneous bounds on two different target coordinates \(u',w'\). The target radii vary.

**Counterexample.** Take three internally disjoint \(xy\) paths of length 10. Put a radius-5 ball at position 5 on the first. On the second path, in order from \(x\), put balls with \((t',R')=(3,2),(5,5),(7,2)\). The centre distances are \(8,10,8\) and the radius sums are \(7,10,7\). The first ball misses precisely the first and third targets. The three targets even share a point. These radii occur for \(s=18\) and levels \(4,7,4,7\) in original units, with all eccentricity caps satisfied. Also, the same four route inequalities can hold for overlapping small balls in the middle of one chain if the direct segment is omitted.

**Repair for the specific obstruction.** The following argument proves that balls on subdivisions of a *fixed* finite network cannot realize the complements of 2-subdivisions of **all** graphs. It also covers any fixed bound on the number of subdivision items per edge, with at least one inner item. It does not establish a claim for arbitrarily growing subdivision lengths.

Fix orientations of the \(c\) chains and assign each hub centre to one incident chain. Consider a source ball on a chain of length \(L\) at position \(t\) and a fixed target class. If it misses exactly one target \(i\), then \(i\) uniquely maximizes
\[
F_i(t)=d(t,z_i)-R_i
\]
over that class, since its value exceeds the source radius and every other value is at most that radius.

For targets on another chain, with source endpoints \(x,y\),
\[
F_i(t)=\min(t+A_i,L-t+B_i),\qquad
A_i=d(x,z_i)-R_i,\quad B_i=d(y,z_i)-R_i.
\]
If \(i\) uniquely wins at \(t_1\) and a different \(j\) at \(t_2>t_1\), then \(A_i>A_j\) and \(B_i<B_j\). Indeed, coordinatewise dominance precludes a switch, and a function with the smaller increasing intercept and larger decreasing intercept can overtake the other only from below. Equivalently, their two slope changes occur in the order given by \((L+B_i-A_i)/2\). Therefore \(A_i-B_i>A_j-B_j\). Along a fixed target chain of length \(M\), each endpoint distance has the form \(\min(z+a,M-z+b)\). The difference of two such functions is monotone, since each slope changes once from \(+1\) to \(-1\). Thus unique misses occur in monotone target-centre order, with direction fixed for the chain pair.

For targets on the source chain, split misses by whether the target is left or right of the source. If \(z<t\), the distance is \(\min(t-z,L-t+D+z)\), where \(D\) is the shortest external endpoint route, possibly infinite and zero for a loop. For \(z>t\) it is \(\min(z-t,L-z+D+t)\). In either fixed side class the missed target positions are nondecreasing as \(t\) increases. Indeed, an inversion \(t_1<t_2,\ z_1>z_2\) would place both targets on the specified side of both sources. Applying the same two-intercept comparison there gives \(z_1<z_2\), a contradiction. With no external route the direct terms alone preclude a switch. Equal source positions cannot have different unique misses.

Now suppose the disjointness graph of the balls is the 2-subdivision of \(G\). Order the original vertices by chain and then centre position. Orient each original edge from its earlier vertex to its later one and write its subdivision as \(v_l,a_j,b_j,v_r\). Group edges by the four centre chains and by the left/right choices for same-chain comparisons. There are at most \(8c^4\) groups. Within a group, order by the \(a_j\) centres. Each \(a_j\) misses exactly one original vertex and one \(b\)-item, so both \(v_l\) and \(b_j\) occur monotonically in their respective centre orders. The \(b_j\) centres are distinct within the group because their unique missed \(a_j\)'s differ. Each \(b_j\) in turn uniquely misses \(v_r\) among the original vertices. Thus the endpoint pairs in a group are monotone in both coordinates, allowing reversal and repeated endpoints. Ties between distinct uniquely missed targets at the same centre are impossible because the smaller target ball is contained in the larger one.

Take \(G=K_{2m}\) and consider the edges from the first \(m\) vertices to the last \(m\) in this order. A monotone group has at most \(2m-1\) distinct such pairs, by reversing one coordinate if needed and counting increases in the two ranks. For \(m>16c^4\),
\[
m^2>8c^4(2m-1).
\]
This contradicts the proposed representation. For a fixed larger number of inner items, group by the longer sequence of chains and side choices and compose the same monotone relations along the inner matchings. The number of groups remains constant for fixed length. This proves a limited replacement for line 102. I recommend deleting the unrestricted sentence about splitting paths.

## 4. Earlier results and attribution — source checks

- **CORRECT, lines 9, 13–17, 23, 127.** The abstract and the three structural directions match Gaikwad v5. The frozen text correctly uses Section 8, “Future directions.” The hardness statement with pathwidth plus the maximum number of allowed clubs is supported by the conclusion. The quoted parameter is **modular width**. [Gaikwad, v5, abstract and §8](https://arxiv.org/pdf/2510.07065)
- **CORRECT, lines 5, 21, 121, 131.** A tree partition into \(p\) connected subtrees costs exactly \(p-1\) cuts. The cited linear-time result treats a supplied diameter bound. The paper’s names Farley, Hedetniemi and Proskurowski agree with the article text. [Farley, Hedetniemi and Proskurowski, 1981](https://doi.org/10.1007/BF00978378) · [Article text](https://www.academia.edu/100929825/Partitioning_trees_Matching_domination_and_maximum_diameter)
- **CORRECT, lines 21–23, 96, 121, 128, for the claimed non-implication.** The tree theorem applies after breaking cycles. An intact \(C_{2s+1}\) for \(s\ge2\) already has diameter \(s\), while cutting one edge gives a path of diameter \(2s\). A reduction that insists on breaking every cycle can lose the optimum. The cited treewidth running time depends superpolynomially on variable \(s\) even when the width bound is fixed at two. The authors explicitly leave treewidth alone open in their discussion. The cited hardness under parameterization by pathwidth also gives no classification of the fixed width-two slice. Thus the two cited algorithms do not immediately yield Theorem 1. [Montecchiani et al., Theorem 1 and §4](https://arxiv.org/pdf/2205.10834) · [Published article](https://doi.org/10.1016/j.tcs.2023.114041)
- **GAP in independent verification only, lines 5, 9, 15, 121, 123, 129.** I did not independently referee report 169, reconstruct its graph, or reproduce the authors’ historical search log. The two structural facts needed to distinguish the classes are elementary if the stated construction has cycles sharing an edge and unboundedly many edge-disjoint cycles. Merely having many cycles through one vertex would allow a cactus. I would state the shared-edge witness explicitly, with a pointer to report 169. My literature check covered the cited results and targeted searches on the problem with cactus, unicyclic, bounded treewidth and feedback edge set. I make no priority or general open-status claim.

## 5. Independent exhaustive checks — COMPUTED

I wrote `review.py` in the assigned working folder before inspecting the draft’s program implementations. The generator uses an unordered multiset of blocks at the root. A bridge contributes one rooted child, and a cycle contributes a sequence of at least two rooted children modulo reversal. Recursion by total vertex count covers all rooted connected simple cacti up to rooted isomorphism, by uniqueness of the block decomposition.

For each rooted graph I enumerated **every retained edge subset**, computed all component distances by breadth-first expansion, and recorded the largest component diameter and the eccentricity of the root in its own component. Taking two-dimensional prefix minima gives the exact deletion cost for every diameter bound \(0\le s<n\) and root cap \(0\le h\le s\). I compared each entry with a separate implementation of the block recurrences, doubled-lattice arcs with exhaustive weighted clique search, and the segmented path recurrence with both centre cases.

| \(n\) | Rooted cacti | With at least two cycles | Graph–\(s\) pairs | Table entries | Edge subsets |
|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 0 | 1 | 1 | 1 |
| 2 | 1 | 0 | 2 | 3 | 2 |
| 3 | 3 | 0 | 9 | 18 | 16 |
| 4 | 8 | 0 | 32 | 80 | 96 |
| 5 | 26 | 2 | 130 | 390 | 752 |
| 6 | 84 | 14 | 504 | 1,764 | 5,632 |
| 7 | 297 | 85 | 2,079 | 8,316 | 47,104 |
| 8 | 1,066 | 431 | 8,528 | 38,376 | 394,624 |
| **Total** | **1,486** | **532** | **11,285** | **48,948** | **448,227** |

**Zero mismatches.** I also compared doubled-lattice intersection directly with the pair inequality for every \(3\le L\le12\), \(\lfloor L/2\rfloor\le s\le2L\), every ordered pair of distinct centres, and all positive levels up to \(\lfloor s/2\rfloor\). All agreed. The length-10 counterexample at line 102 gave distance/radius-sum pairs \((8,7),(10,10),(8,7)\).

### Frozen computations, lines 106–117 — CORRECT counts, two wording corrections

All 17 files matched `SHA256SUMS`. The logged counts agree with lines 110–115. I inspected the programs and logs without rerunning the authors’ seeded experiments. The independent comparisons above test the cactus recurrences. They do not test a production implementation of Hsu’s algorithm or min-cut.

- **WRONG as written, line 106.** “All programs … use exhaustive search only” overstates the scope. Instances are sampled, and `kappa3_struct.py`, lines 10–18 and 44–82, samples guesses and checks pairs. Use “The programs sample instances and use exhaustive optimization for the small-instance comparisons. The larger structural test checks sampled guesses.”
- **WRONG for theta, line 117.** “The theta and three-hub checks read the guesses off an optimal solution” describes `kappa3_check.py`, lines 101–150. In `theta_check.py`, lines 71–88 and 100–120, the program actually enumerates the exceptional cases, the no-interval case and the chain/endpoint guesses. Credit the theta test with that stronger coverage. For the cactus test, `cactus_check.py`, lines 87–106 and 137–141, uses enumeration for the block table and cross-checks the two shortcuts separately. The distinction is consistent with the comparisons reported at line 112.

## Recommendation

Retain Theorem 1, its feedback-edge-number-one corollary, both height propositions and the fixed-\(s\) remark. Correct the scope of the kernel bounds at line 98, complete the coloring at line 100, and replace or remove the argument at line 102. The remaining changes concern endpoint conventions, accounting and the description of the computations.
