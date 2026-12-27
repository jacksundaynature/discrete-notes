# Independent referee report — Sliding to a proper coloring with a small vertex cover, an earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-267](../papers/coloring-slides-vertex-cover/paper.md) in a separate session of the same kind of system as the author. The final verdict in the body of the review identifies a gap in the larger-palette extension. The revision restricts the target set. A further separate OpenAI Codex session checked the revised argument and the other recorded repairs. The full revision was not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `da86a992fa84fc8cee105260d681e6f0b0d862c23f593691deab8c7f80fff869`.

CORRECT

## Results

| Claim in `paper.md` | Verdict | Finding |
|---|---|---|
| §1, lines 9–13, 20, and §8, line 209 | **CORRECT · PROVED** | The definition, question, parameter and comparison with arbitrary swaps agree with the cited source. |
| §2, lines 24–32 | **CORRECT · PROVED** | Reachability, the transposition bounds, cover enumeration, bag reduction and bounded integer-system algorithm hold. |
| §1, line 15, and §3, lines 36–85 | **CORRECT · PROVED** | The exact tree algorithm works for at most three colors, including prescribed bag histograms. The stated larger-palette sufficient condition also works. |
| §1, line 16, and §4, lines 89–102 | **CORRECT · PROVED** | The common-neighbor hypothesis gives the claimed additive bound and exact FPT algorithm. The parameterization above \(M\) also holds. |
| §1, line 17, and §5, lines 106–147 | **CORRECT · PROVED** | The relaxation detects infeasibility exactly. The grouping, temporary inventories, restoration and cost estimate yield the stated approximation scheme. |
| §1, line 18, and §6.1, lines 153–173 | **CORRECT · PROVED** | The optimum is \(4m+1\). Every optimum touches at least \(m-1\) distinct middle positions repeatedly. |
| §§6.2–6.3, lines 177–193 | **CORRECT · PROVED** | The two strict gaps are \(2<3\) and \(3<4\). |
| §7, lines 197–205, and the four saved outputs | **CORRECT · COMPUTED** | Independent calculations reproduced the reported mathematical counts and distances. All four supplied programs also reproduced their saved outputs. |
| §1, line 13, and §8, line 213 | **CORRECT · OPEN** | The report leaves exact Slide-CD on unrestricted graphs parameterized by \(\mathrm{vc}(G)+q\) unresolved. |

I found no missing case that invalidates a theorem. Two details worth making explicit are how the unique path is retained after rounding in §5.1 and which positions are available for restoring a batch in §5.2. Both follow from the stated construction.

## PROVED — Source and scope

**CORRECT — lines 9–13, 20, 209, 213.** I read the problem definition on page 4, the arbitrary-swap argument on pages 8–9 and the question on page 12 of Decker and Siebertz, version 2. The source allows any initial map into the palette, a nonnegative budget and edge exchanges, with properness required only at the end. It asks for exact fixed-parameter tractability with parameter \(\mathrm{vc}(G)+q\). The draft preserves these quantifiers. Its three generalizations of the input or output deserving particular attention are optimization, prescribed bag histograms and approximation. It labels their scopes correctly. [Decker and Siebertz, pp. 4, 8–9, 12](https://arxiv.org/pdf/2609.09837)

The comparison in line 20 also holds. The discovery model takes a single vertex set to another vertex set of the same size. The colored-token problem specifies a target color at each vertex and has a polynomial two-color algorithm. The cited nowhere-dense-class result for subset token swapping uses the swap count as parameter. [Bousquet et al., §4.3](https://arxiv.org/pdf/2510.17344#page=8) · [Yamanaka et al., abstract](https://arxiv.org/abs/1803.06816) · [Bonnet et al., Theorem 2](https://arxiv.org/pdf/1607.07676#page=3)

The four opening claims match their proofs. In particular, the minimum-cover condition in line 16 is existential, line 17 promises a sequence relative to the optimum, and line 18 quantifies over **every** optimum of the constructed instances.

## PROVED — Preliminaries

**CORRECT — lines 24–30.** Slides preserve each component's color totals. Conversely, assign the tokens bijectively to positions of their required colors within each component. On a simple path of length \(d\ge1\), use the edges in order and then in reverse order starting with the penultimate edge. The first endpoint token reaches the other endpoint, the displaced last token travels back, and all interior tokens return. This costs \(2d-1\). At most \(n-1\) transpositions suffice for a permutation, giving a quadratic bound. A path has at most \(K\) cover vertices and at most \(K+1\) exterior vertices, so \(4K+1\) is sufficient. Isolates retain their colors. For prescribed histograms the isolated bag must first be checked against its initial histogram.

Every cover contains an endpoint of any uncovered edge. Following choices inside any fixed minimum cover therefore reaches that cover at the first successful depth. Exterior vertices are independent, so repeated neighborhood types impose no additional common-neighbor constraint.

Equal open neighborhoods imply nonadjacency, and replacing either endpoint by a twin preserves adjacency. Consequently every available pair of colors across a bag edge can actually be exchanged. Properness depends only on the two supports. A cover split into singletons and the exterior split by neighborhood give at most \(k+2^k\) classes refining the bags. Two nonisolated twins in a forest cannot have two common neighbors. In a tree expansion equality of the lifted neighborhoods is equality of the original neighbor sets, since the expanding sets are disjoint and nonempty. Merging sibling leaves preserves a forest. A simple quotient path lifts to the original graph, and distinct positions in the same nonisolated bag are at distance two. These facts justify the bound \(4h+1\).

**CORRECT — line 32.** After introducing nonnegative variables and slacks, choose a lexicographically least feasible integer vector. On a minimally dependent set of \(r+1\) columns, take \(r\) independent rows and their signed \(r\)-minors. They give a nonzero integer dependence, bounded in terms of dimension and coefficient size. A zero column uses coefficient one. Let \(D_0\) bound all these absolute values. If the columns at coordinates at least \(D_0\) were dependent, the sign decreasing the first affected coordinate would preserve nonnegativity and contradict minimality. Guessing that independent set and the values below \(D_0\) leaves at most one solution by elimination. Check integrality and every constraint. The enumeration is parameter-bounded and the arithmetic is polynomial in the encoded right sides. A cost cutoff adds one inequality, so binary search and witness recovery work.

## PROVED — Exact algorithm on a tree of bags

### Cut accounting and bounded excess

**CORRECT — lines 36–65.** Each slide across an edge can decrease the sum of positive discrepancies on its cut by at most one. For three colors, a nonzero zero-sum discrepancy vector has a singleton positive or negative side. If \(o_e\) ordinary slides and \(z_e\) reverse transfers use its distinguished color, then \(o_e-z_e=L_e\). Hence the number of exceptions on that edge is the edge cost minus \(L_e+z_e\), at most the edge cost minus \(L_e\). On a zero cut all slides are exceptions and \(L_e=0\).

I checked the upper bound by separating the construction into four steps.

1. **Local pieces.** Across each cut pair positive units with negative units. At bag \(v\), the sent-minus-received vector is \(s_v-t_v\), since the sides away from \(v\) partition the other bags and the component discrepancy is zero. Add one balancing arc per unit from a deficit to a surplus. Decompose the balanced graph into simple cycles and cut them at the artificial arcs. The resulting paths start exactly at surplus units and end at deficit units. Two artificial arcs cannot be consecutive because their head and tail sets are disjoint. All original arcs labeled by one incident tree edge share a source or a destination. A simple local path or cycle therefore uses that label at most once.

2. **Joining pieces.** Connect the two pieces using each proposed exchange. A cycle, including a pair of parallel edges, or a simple path between two different pieces over the same bag, would project to a nonempty closed walk on the tree without internal backtracking. Taking a vertex farthest from the starting vertex of the projected walk shows that such a walk must backtrack. Thus each joined component has at most one node per bag and is a tree. After rotating its local cycles, insert each new child's list on the two sides of its unique shared event with its parent. This preserves all earlier local orders and gives an executable sequence whenever the starting colors are installed.

3. **Repeated copies.** A component containing only cycles changes no histogram and can be discarded. Otherwise, by conservation and the return of every cycle position, the path starts and path ends agree as multisets of colors. Mapping every color outside the start set to one start color fixes the endpoints. The mapped list is still a list of swaps, with idle steps removable. In a group of more than \(h\) copies, reserve \(h\) copies. Each required cycle-start color then has at least \(h\) available occurrences among reserved path starts. The cycle positions lie in bags distinct from the current group's path bags. Thus one can install the cycle colors using a permutation on at most \(2h\) positions. Each unreserved copy returns these cycle colors, and the inverse installation restores the borrowed positions. Paths for other groups and already completed positions can be passed through by endpoint transpositions, which restore all intermediate positions.

4. **Cost.** The number \(P\) of possible labeled descriptions is computably bounded because each uses at most \(h\) distinct bags and at most \(h-1\) exchanges. Installation and its inverse cost at most \(4h(4h+1)\) per group. The reserved paths have at most \(h^2P\) positions, and their remaining colors match their demands by conservation. A permutation finishes them at cost at most \((4h+1)h^2P\). The other exchanges cost at most \(L\). This gives exactly
   \[
   L\le\mathop{\mathrm{dist}}\nolimits(s,t)\le L+(4h+1)(4h+h^2)P.
   \]

The proof covers a group of at most \(h\) copies by reserving all of it. It needs no temporary color when all cuts vanish.

### Phase lemma and integer description

**CORRECT — lines 69–83.** Fix a phase with common parent source \(a\). Cut the trace of each participating position immediately before each parent move. Execute the child-only prefixes first. There are \(r\) participating positions at \(a\). Each remaining segment uses one such position and returns it to \(a\) or consumes it. If \(s<r\) segments consume, even after all consuming segments at least one position remains available. If \(s=r>0\), each participating trace ends away from \(a\). The last chronological parent event starts a terminal segment of its trace and must consume. With this segment reserved for last, at most \(r-1\) positions have been consumed before it. Any permutation of the other segments works. Equal letters can be assigned to their segment occurrences with the reserved occurrence last. Reversal proves the common-destination case. With \(r=0\) no parent event is possible.

For the integer formulation, erasing a simple cycle leaves a visit at its attachment color. Reading the deletions in reverse proves the support condition, including attachment to a length-zero path. Conversely, take a spanning forest of the intersection graph of used cycle types rooted at retained paths. At a shared color insert all copies of a cycle, rotated to start there. A single visit supports arbitrarily many copies because each returns to that color. Attach descendants after their parents. This realizes all counted child arcs without changing any parent event. The input-prefix counts, the \(r\) participating stops, the \(s\) consuming outputs and \(r-s\) returned copies of \(a\) give precisely the inventory equations. All path and cycle types have bounded length and retain child labels.

A child with \(b_i\) blocks contributes at most \(b_i\) boundary events, including its end. A parent exception adds at most two boundaries. Coincident and empty boundaries can be guessed, with zero counts outside a child's word. Thus the stated phase bound suffices. Each ordinary phase emits at most two blocks, and each isolated exception emits one. For any word in this description the local construction supplies the specified child counts in each block. By induction each child can perform its projected word. Insert its internal moves in the intervals between successive shared events. Different subtrees have no shared positions, so there is no further synchronization condition. At a leaf the child counts vanish. At the root only child moves are needed.

**CORRECT — line 85, including the quantifier for larger palettes.** For a proper target, guess signs and supports, fix bag sizes and component totals, and charge each edge once. The preceding recursion has parameter-bounded dimension. For \(q\le3\), some optimum is included because every endpoint has the excess bound. For a larger palette let \(L_*\) be the unrestricted minimum over feasible targets. If a sign-restricted target also has value \(L_*\), its construction gives \(\mathrm{OPT}\le L_*+B\). For the actual optimal endpoint \(t\),
\[
\mathrm{OPT}-L(t)\le L_*+B-L(t)\le B.
\]
One must allow unrestricted endpoint signs in the final bounded-exception search. The ordinary direction used for a non-singleton sign cut of this actual endpoint needs clarification: if both signs have multiple colors, **the displayed inequality alone does not give a common parent source or destination on that cut**.

There is a further argument that resolves this point for the stated proper-target problem. In any proper target on a tree of bags, the two endpoint bags of an edge have disjoint supports, but this fact alone does not constrain the signs of the entire cut. The needed argument instead uses a minimizer of the *slide distance*, and the preceding estimate only bounds its excess. I cannot deduce the required singleton condition for that minimizer from the hypothesis on \(L_*\). Accordingly, my verdict on the **last three sentences of line 85 is GAP · OPEN**, superseding the larger-palette entry above. The exact missing implication is that an optimal endpoint admits a bounded-block description on its multi-source, multi-destination cuts. The proof works if a distance-minimizing target has the singleton-sign property, or if all feasible targets have it. This issue affects the extension beyond the opening claims.

## PROVED — Common-neighbor algorithm

**CORRECT — lines 89–102.** Guess a proper terminal cover coloring. For each exterior neighborhood and initial color, the integer supplies split into final colors allowed by that cover. Component conservation is necessary and sufficient by §2. Minimizing off-diagonal assignments gives \(M\).

In each component the exterior color-transition imbalance is the negative of the cover imbalance. The sum of positive exterior imbalances is at most the number of cover vertices. Thus at most \(K\) simple paths remain across components, containing at most \(K(q-1)\) exterior positions. Each simple cycle has length \(2\) through \(q\) and its positions share a neighbor. For positions \(x_1,\ldots,x_\ell\) needing their predecessors' colors, the hub first deposits its own color at \(x_1\), then passes each previous color to the next position, and finally receives its original color back from \(x_1\). Concatenation works because each identical copy has the same wraparound demand. There are at most \(K\sum_{j=2}^q q^j\) groups. The cover and path positions together number at most \(Kq\), giving
\[
M\le\mathrm{OPT}\le M+K\sum_{j=2}^q q^j+(4K+1)Kq.
\]

An exterior position touched \(j\) times contributes at least its change indicator plus its repeated-use indicator to the touch count. No edge has two exterior endpoints. Hence an optimum repeats at most \(F\) exterior positions. Guess them by type and initial color and subtract them from supply. Every remaining used position has a single, permanent output. Unused positions are legal precisely when the original color is allowed or supply is exhausted. The tracked-state multiplicities with the stated degree and connectivity conditions give a directed trail by closing and cutting an Euler tour. A fresh use is legal in any such order because total demand never exceeds supply. The empty trail handles a proper initial coloring. Replacing the cap by \(b-M\) after rejecting \(b<M\) proves the additional parameter claim. For \(q=1\) a nontrivial component fails the proper-target test immediately.

## PROVED — Approximation for unrestricted neighborhoods

**CORRECT — lines 106–118.** Project a real sequence to cover states, retaining exterior type and exchanged colors. Repeated-state deletion gives a simple path plus simple cycles. The terminal class inventories are nonnegative and proper, so \(J\le\mathrm{OPT}\). Conversely each symbolic step conserves the combined cover and exterior color totals and each class size. A feasible terminal inventory can be assigned to actual vertices and reached by component permutations. This proves exact detection of infeasibility even for disconnected cycle supports.

For the kernel decomposition, on a minimal positive support an independent kernel direction can be signed to decrease at least one coordinate. Following it to the first zero would leave a nonzero nonnegative vector on smaller support, a contradiction. Thus the restricted nullity is one, and minors give a bounded positive integral generator. Each maximal subtraction removes a coordinate. If \(x=\sum_j\lambda_j z_j\), the remainder
\[
x-\sum_j\lfloor\lambda_j\rfloor z_j
=\sum_j\{\lambda_j\}z_j
\]
is nonnegative integral and bounded coordinatewise by \(\sum_j z_j\). If a rounded generator contains the path, its path coordinate and its rounded multiplicity must both be one. Move that one generator back into the residual. This increases the bound by at most one generator. The balancing columns force every group's effect to have the prescribed weak signs, with zero on every zero coordinate. Removing a cycle-only group of zero effect preserves the endpoint. All maxima are over bounded matrices and supports.

**CORRECT — lines 122–136.** Absorbing a class creates no new distinctions among remaining exterior vertices because they have no neighbors in that class. At most \(2^k\) absorptions occur, each adding fewer than the current computable threshold. The final \(K,t,L_0,d_0\) and \(R\) are thus parameter-bounded. If no exterior remains, the component itself is bounded.

For each coordinate the total negative demand is \((-\Delta_i)_+\), at most the initial supply. Inputs of different copies and of the residual can therefore be chosen disjointly. A cycle group has zero sum in every class and for every color globally. A nonzero active color has a negative coordinate, and a changed class has a negative coordinate. The \(R\) reserved copies thus provide at least \(R\) occurrences per active color globally and at least \(R\) positions per changed class. Unchanged classes can lend \(R\) positions each. Identifying inactive colors with one active color fixes \(g\) since the inactive coordinates are all zero.

With \(a\le q\) active colors, each class needs \(aW\le qW<R\) buffer positions. Each active color needs \(tW+K\le R\) tokens. After filling the buffers the pool has \(t(R-aW)\ge aK\) free positions when \(t\ge1\), so the separate stock fits. The cover and stock together always contain at least \(K\) tokens of each active color. To install a desired cover state, fix its positions successively. At most \(K-1\) already fixed positions can hold the next requested color, so some unfixed position or stock position supplies it. This uses at most \(K\) transpositions.

A batch of \(v\le u\) copies uses at most \(vL_0\le W\) symbolic steps. Before its \(j\)-th step any requested active coordinate still has at least \(W-j+1\) buffer units counting worst-case depletion. The batch input plus \(vg\) is exactly the batch output. Thus the active working inventory ends as buffer plus output. Set aside the outputs and retain the original buffer counts. The cover and stock have the same combined histogram as after installation. Together with the retained buffer and unused pool they recover the installation inventory, so an inverse permutation restores the original cover and temporary histograms. Within a class, choosing the positions of a given color is free because all have the same neighbors. This also handles positions borrowed from future groups. Intermediate vertices on transposition paths are restored.

**CORRECT — lines 140–147.** Each full batch pays at most \(L_0KD\) additional slides, hence all full batches cost at most \(\eta J\) extra. Each of at most \(d_0\) group types has at most one short batch and two permutations of at most \(H\) positions. The residual has at most \(d_0\) exterior inputs, and at most \(d_0RL_0\) other inputs are reserved. Their prescribed changes and the cover change conserve colors. Completing them gives exactly the stated upper bound
\[
(1+\eta)J+D\bigl[d_0(2H+L_0K)+d_0+d_0RL_0+K\bigr].
\]
If \(J\ge F_0/\eta\), the bound is at most \((1+2\eta)J\le(1+\varepsilon)\mathrm{OPT}\). Otherwise its ceiling is parameter-bounded. Any sequence of that length touches at most that many exterior vertices, which justifies the finite search, including \(J=0\). Components add, and a nontrivial component uses at least one cover vertex. The ceiling in \(u\) and the threshold comparison can be computed with rational arithmetic in polynomial bit complexity.

## PROVED — Obstructions and examples

**CORRECT — lines 153–173.** With hubs \(D,A,B,E\) colored \(2,0,1,2\), use \(m\) vertices each of \(U,T,V\) on the consecutive hub pairs, starting at \(2,0,1\), respectively. Give each hub \(4m+2\) private leaves of each other color. Four disjoint private edges force cover size four. The quotient is the subdivided hub path with pendant private bags. Under \(4m+1\) slides no hub can finish changed, since all \(4m+2\) leaves of its new color would have to change. Thus \(U,T,V\) must finish at \(1,2,0\).

After \(AU_1\), the pair \(A,B\) is \(2,1\). In round \(i\), \(BT_i,AT_i\) leave \(T_i=2\) and \(A,B=1,0\). Then \(AU_{i+1},BV_i\) give the required outputs and reset the pair to \(2,1\) except in the last round, when \(U_{m+1}=U_1\) returns \(0\) to \(A\). This also works for \(m=1\).

Let \(p,t,r,s\) have the meanings in lines 171–173. The left region needs \(m\) additional ones on \(U\), and gains at most \(r\) ones across its boundary. A shortfall of \(m-r>0\) requires at least that many private losses on the left and private gains on the right by conservation. Each release requires its own earlier deposit on the same middle position. Hence
\[
p\ge2(m-r)_+,\qquad t\ge2r+m-s,\qquad s\le r.
\]
The total is at least \(4m+|m-r|\). Equality at \(4m\) forces \(r=s=m,\ p=0,\ t=2m\) and single touches on \(U,V\). No one can be sent from \(A\) into \(T\), since all \(m\) imports are needed. Each \(T\) therefore receives 1 from \(B\) and then 2 from \(A\). The first move of \(A\) must give 2 to \(T\) or 1 to \(U\), impossible from 0. Thus the optimum is \(4m+1\). Since the cost is also at least \(5m-s\), at least \(m-1\) distinct middle vertices participate repeatedly.

**CORRECT — lines 177–179.** On edges \(01,03,04,13,14,23\), start at \((0,0,1,2,2)\) with cover \(\{0,1,2\}\). The symbolic move at 2 via 3 replaces its 1 by 0 and leaves class 3 with signed counts \((-1,1,1)\). Taking 1 at 1 via 3 restores that class to \((0,0,1)\) and gives \((0,1,0,2,2)\). A single step cannot resolve edge \(01\) without either leaving a conflict or depositing 0 next to the other 0. In a real target both 3 and 4 need the same color, either 0 or 2. If 0, all five positions change. If 2, moving the lone 1 to 0 or 1 in two slides forces the route through 3, leaving 2 and 3 incorrectly colored. The sequence \(03,23,03\) gives \((1,0,0,2,2)\). The distances are 2 and 3.

**CORRECT — lines 183–193.** For edges \(01,02,03,04,15,16,17\) and start \((2,2,2,1,1,1,1,0)\), the color totals are \(1,4,3\). If the hubs finish at \(a,b\), all remaining \(b\)'s go left and all remaining \(a\)'s go right. Maximizing unchanged leaves gives the following values.

| Hub pair | Left leaves | Right leaves | Leaf cost | Central cost | Total |
|---|---|---|---:|---:|---:|
| 01 | 111 | 222 | 4 | 2 | 6 |
| 02 | 122 | 111 | 2 | 1 | 3 |
| 10 | 222 | 111 | 3 | 1 | 4 |
| 12 | 022 | 111 | 3 | 1 | 4 |
| 20 | 111 | 122 | 3 | 1 | 4 |
| 21 | 111 | 022 | 3 | 1 | 4 |

At cost three only \(02\) is possible. The right hub must give 1 to the changed leaf and 0 to the left hub. Its first outgoing color is 2, which neither move permits. The sequence \(03,01,04,17\) gives \((1,0,2,2,2,1,1,1)\), proving optimum four.

## COMPUTED — Independent checks and program audit

I wrote `audit.py` from the definitions before reading the supplied Python implementations. I then read all four programs, ran each separately with assertions enabled, compared its output with the saved text, and verified every entry in `SHA256SUMS`. All four comparisons and all eleven manifest entries passed.

**CORRECT — line 199, `distances.py` lines 6–95 and 98–178.** I enumerated all labeled simple graphs of orders 2–5 and all three-color maps. I generated quotient transitions directly by selecting colors from adjacent bags. For forest cuts I removed each edge and found one side by reachability, then minimized over proper targets with matching component totals.

| Distance | All cases | Forest refinement |
|---|---:|---:|
| Unreachable | 118,296 | 21,468 |
| 0 | 36,816 | 25,428 |
| 1 | 67,080 | 36,840 |
| 2 | 27,108 | 7,560 |
| 3 | 4,590 | 3,240 |
| 4 | 360 | 360 |
| **Total** | **254,250** | **94,896** |

All labeled and quotient distances agreed. All forest-refinement minima agreed with the distances. The five-vertex signed example had two proper signed endpoints at depth two and none earlier. The real distances of the two gap examples were 3 and 4. On the six-vertex star with start \((0,0,1,1,2,2)\) and center 0, every candidate center color occurs twice, forcing a conflict with a leaf.

**CORRECT — line 200, `phases.py` lines 11–52.** I enumerated multisets of tagged arcs and recursively tried every available next arc, recording the set of projected parent words. For each feasible word I tested all permutations of its prefix with the last letter fixed.

| Colors | Bag sizes | Total arcs | Cases | Feasible | Strict subsets |
|---|---|---|---:|---:|---:|
| 3 | 1–3 | 1–6 | 39,501 | 6,258 | 112 |
| 4 | 1–2 | 1–5 | 130,424 | 9,477 | 432 |

Both runs required a parent arc and common parent source 0. No fixed-last violation occurred. The four-color run tests only the common-source lemma. The negative control starts with a single 0. Parent \(0\to1\), child \(1\to0\), parent \(0\to2\) works. Starting with \(0\to2\) leaves no available arc.

**CORRECT — lines 201–203, `family.py` lines 29–79 and `meeting.py` lines 5–57.** My separate breadth-first search kept the hub colors and all seven histograms, retaining the least private-slide count seen up to each depth. A state reached earlier with no more private slides dominates a later arrival. The cap implies \(p\le2\), since \(t\ge m+r\) gives \(p+r\le m+1\) and \(p\ge2(m-r)_+\) then gives \(p\le2\). The first proper levels for \(m=1,2,3,4,5\) were \(5,9,13,17,21\).

I also checked the forward heuristic. Each incorrect bulk position needs a later touch. Additional ones needed on \(U\) beyond those in \(U,D,A,T\) must enter this set through a private edge or from \(B\) into \(T\). A deposit of 1 leaves that \(T\) position unfinished, so it is separate from its last correcting touch. The extra charges are valid under the witness cap. For the two-ended search, fixed hubs and fixed bulk outputs preserve the aggregate private inventory. With at most two private touches, changed private endpoints must exchange two colors. The target list covers these possibilities. A walk of length at most \(4m+1\) has a split within both radii. The supplied rerun gave the reported ball sizes \(74,1458\) and \(1346,19401\).

## What failed

**GAP · OPEN — line 85, larger-palette extension.** The exact sentence is “The same argument works for larger palettes if some target minimizing \(L\) has one sign confined to a single color on every nonzero cut.” The last sentence correctly bounds the optimal length using that target. It does not show that an optimum can be described by the phase lemma. For example, the premises \(L(t_1)=a\), \(\mathop{\mathrm{dist}}\nolimits(s,t_1)=a+2\), \(L(t_2)=a+1\), \(\mathop{\mathrm{dist}}\nolimits(s,t_2)=a+1\) are compatible with the scalar bounds if only \(t_1\) has the sign property. This is a logical illustration, not a graph counterexample. The missing step is an ordering argument for the other near-minimum targets or a proof that some distance optimum satisfies the sign restriction. A sufficient repair is to require a distance-minimizing target with that property. The four headline results stand independently of this extension.

**CORRECT · PROVED — limits of the attempted simplifications.** Full permutation freedom fails in the one-position example above. The signed relaxation and the cut lower bound both underestimate on the stated examples. The repeated-position family rules out a uniform bound on the number of repeatedly touched exterior vertices for arbitrary graphs. None of these failures contradicts the four restricted or approximate claims.

## What I did not check

I did not implement the general integer descriptions, the complete tree algorithm or the approximation scheme. I did not test their worst-case running times or produce a formal proof. I did not independently reproduce the historical searches in §8, audit the source's hardness and appendix proofs, or verify the account of how earlier work was used. I did not settle the larger-palette implication in line 85 or the unrestricted exact parameterized question.
