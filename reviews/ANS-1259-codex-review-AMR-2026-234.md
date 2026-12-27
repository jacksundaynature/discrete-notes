# Independent referee report on *Eight stacks are necessary and sufficient on the 10 by 22 hexagonal parallelogram*, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-234](../papers/total-acquisition-hexagonal-10-by-22/paper.md) in a separate session of the same kind of system as the author. The reviewer found the argument correct and reran the full exclusion. The independent local search covered only part of the edge-only layouts. The reviewer’s own verification programs are not included. In this copy the original heading is moved above the verdict and the version reviewed is identified. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `69a956f4e57dff3a387c5cc786748dcbf6099bfc2d8fb19362b548164e9e3142`.

CORRECT

**CORRECT — PROVED with a COMPUTED exhaustive step.** The minimum is
\[
a_t(HP(10,22))=8.
\]
The answer to the seven-stack question is **no**. I verified the construction, audited the mathematical reductions and search code, and reproduced the complete published computation. My separate implementation reproduced both full layout and screening counts. It independently completed the local exclusion for every layout with a single centre and for the first 1,000,000 layouts with seven edge centres.

Line references below use the supplied version 1 of `paper.md`, `programs/exclude.cpp` and `programs/replay.py`.

## 1. Results

### CORRECT — PROVED. Source, question and scope

`paper.md` lines 7–13 and 131–139 accurately state the problem and the strength of the result. I read the relevant passages of Hervé Hocquard’s [*How many stacks? Total acquisition on four planar lattices*, arXiv:2612.32412v3](https://arxiv.org/pdf/2612.32412v3).

- [Section 1.1, p. 4](https://arxiv.org/pdf/2612.32412v3#page=4) gives the initial unit stacks, whole-stack transfers, nonempty destination, weak size inequality and terminal objective.
- [Chapter 6, p. 88](https://arxiv.org/pdf/2612.32412v3#page=88) gives the cube-coordinate adjacency rule and Theorem 6.1, including the bounds 32 and 28.
- [Section 6.4, p. 100](https://arxiv.org/pdf/2612.32412v3#page=100) identifies \((q,r)\) with \((q,r,-q-r)\) and uses the same half-open coordinate ranges.
- [Theorem 6.13(4), p. 103](https://arxiv.org/pdf/2612.32412v3#page=103) covers width ten and \(n\ge10\), with the exception at 16 and possible exception at 22. The volume bound at 22 is \(\lceil220/32\rceil=7\).
- [Chapter 9, item 8, p. 129](https://arxiv.org/pdf/2612.32412v3#page=129) asks exactly “Can \(HP(10,22)\) be gathered into 7 stacks?”

The report has no separate abstract. Its title, theorem, answer to item 8 and concluding sentence agree. The other questions in that item receive no implied resolution.

### CORRECT — PROVED and COMPUTED. Eight-stack construction

`paper.md` lines 15–26 and `replay.py` lines 4–33 and 45–77.

For a complete example, take each offset in \(\{0,5\}\times\{0,11\}\), adding it to the local coordinates \((i\bmod 5,\lfloor i/5\rfloor)\). Use the following rows.

```text
A   12  8 11 10 16 15 20 25  7  2  3  4  6  1  5  0
B   17 21 13  9 18 14 19 24 22 23 26 30 27 28 31
C   42 43 46 45 41 36 40 35 47 52 51 50 48 49 53 54
D   37 32 33 29 38 34 39 44
```

In each row \(v\), process positive indices \(j\) in increasing order of the least set bit \(c=j\mathbin{\&}(-j)\), breaking ties by increasing \(j\). Send \(v_j\) to \(v_{j-c}\). Then send \(17\) to \(12\) and \(37\) to \(42\) in each block.

At scale \(c\), the left block of every participating pair has exactly \(c\) tokens. Its right partner has between one and \(c\). This holds at scale one, and merging each such pair gives the consecutive blocks needed at scale \(2c\), including a possible truncated last block. The final two moves in a block have sizes \(15\to16\) and \(8\to16\).

I independently parsed the four rows from the paper, represented each stack by the set of its original tokens, and checked adjacency by \(\max(|\Delta q|,|\Delta r|,|\Delta q+\Delta r|)=1\). The rows partition all 55 cells. The final stacks in each block are at local \((2,2)\) and \((2,8)\), of sizes 31 and 24 respectively. The four disjoint translates therefore give 212 moves and the following result.

| Height | Final cells |
|---:|---|
| 31 | \((2,2),(7,2),(2,13),(7,13)\) |
| 24 | \((2,8),(7,8),(2,19),(7,19)\) |

These positions are pairwise nonadjacent. Even without this last observation, continuing any legal play can only decrease the number of stacks.

### CORRECT — PROVED. Trees, doubling and depth

`paper.md` line 30.

A vacated cell cannot receive again. Each sending cell thus has one outgoing arrow, and transfer times increase strictly along directed paths. Following arrows ends at a unique final cell. Every component is a rooted tree because the endpoints of each arrow have the same eventual root and every vertex except that root has one outgoing arrow.

A child sends the entire mass of its subtree. The recipient starts at one and each receipt at most doubles its current mass. Conversely, one can first assemble disjoint child trees and then transfer their masses in any order satisfying the stated inequalities. A token’s stack at least doubles whenever the token changes cells, so depth \(d\) requires at least \(2^d\) tokens.

In a tree of size at most eight, a depth-three token forces successive masses \(1,2,4,8\). The receiving pieces have masses \(1,2,4\) before the three transfers. Their tokens can have travelled at most \(0,1,2\) edges respectively before those mergers, and travel at most \(2,1,0\) afterwards. This proves uniqueness of the depth-three token, including the equality case.

### CORRECT — PROVED and COMPUTED. Six-child root

`paper.md` lines 32–44.

All six neighbours send directly to the root. None can be a child of another. In cyclic order write their directions as \(u_i\). The possible direct children outside the first ball are \(2u_i\) and \(u_i+u_{i\pm1}\). The first sender is a singleton, so its private site cannot serve as a direct child of any sender. At most eleven distinct second-ring sites can be direct children.

Here is a separate finite proof of the numerical bounds. Sort the six masses increasingly. Swapping an adjacent inversion preserves legality because the smaller mass fits at the earlier stage and the larger then has at least its former receiving capacity. For each \(t\in[1,8]\), at least \(\lceil\log_2t\rceil\) children are necessary. I enumerated all nondecreasing six-tuples in \(\{1,\ldots,8\}^6\), testing the receiving inequalities and the sum of these costs. The maxima below include the root. The column index counts masses at least five.

| Available direct children | 0 large | 1 large | 2 large | 3 large |
|---:|---:|---:|---:|---:|
| 10 | 20 | 24 | 26 | 26 |
| 11 | 20 | 24 | 28 | 28 |

The complete list reaching 28 under the eleven-child relaxation is
\[
(1,1,3,6,8,8),\qquad
(1,2,2,6,8,8),\qquad
(1,2,4,4,8,8).
\]
Each costs eleven. These are necessary mass patterns. The computation makes no assumption that every pattern embeds.

The paper’s looser intermediate bounds also follow directly. A contribution below five is at most \(1+\frac32c_i\), and one above four consumes three children. With three large contributions, the three others have at most two children in total. If both are at one sender, two singleton receipts bring the root to at most three before that sender must move, since no large receipt yet fits. Otherwise the small contributions are at most \(1,2,2\). Their sum is at most five, so the first large receipt is at most six. Reducing the budget to ten gives a small sum at most four and a first large receipt at most five. These estimates suffice for every stated bound.

A root of degree at most five gathers at most 32. Consequently seven stacks would have deficits summing to \(224-220=4\), and each would have size at least 28. A root with six children spends all four units. It requires eleven second-ring children, including all six shared sites, giving the 13-cell core and at least 18 cells within distance two. A truncated radius-two hexagonal ball loses at least the three cells in an extreme coordinate slice, leaving at most 16 of 19. Hence the entire ball must lie on the board. Only the two size-eight branches can contribute cells beyond distance three, at most one apiece. Nothing can lie beyond distance four.

### CORRECT — PROVED and COMPUTED. Five-child root and the distance table

`paper.md` lines 46–65.

Immediately before the final receipt the receiving endpoint has had four receipts, so its mass is at most 16. The other endpoint sends no more than this. Since their sum is at least 28, each has mass at least 12 and needs at least four children in its own half. Two adjacent interior endpoints have at most eight distinct neighbours besides themselves, with three exclusive to each and two shared. The eight required children exhaust these positions. Both endpoints therefore have four children, and each receives one shared position.

Each branch root has at most three available neighbours outside the core. Indeed, the endpoint and its two ring neighbours are already in the core. Thus a branch has size at most eight. I enumerated the chronological possibilities by taking \(b=1,2\), \(1\le c\le2+b\), and testing \(d=h-2-b-c\) against \(1\le d\le2+b+c\). The complete lists are as follows.

| Half mass \(h\) | Chronological quadruples | Minimum child cost |
|---:|---|---:|
| 12 | \((1,1,3,6),(1,2,2,6),(1,2,3,5),(1,2,4,4)\) | 5 |
| 13 | \((1,2,3,6),(1,2,4,5)\) | 6 |
| 14 | \((1,2,3,7),(1,2,4,6)\) | 6 |
| 15 | \((1,2,4,7)\) | 6 |
| 16 | \((1,2,4,8)\) | 6 |

The cost is \(\sum_t\lceil\log_2t\rceil\) over the four entries with multiplicities. These children are distinct cells outside the core within distance two. An edge of mass at least 29 needs two halves of at least 13, giving \(10+6+6=22\). At mass 28 the minimum is \(10+5+6=21\), possible only for a \(12+16\) split if just 21 positions are available. At most one branch per half has size eight. Applying the depth argument gives at most two cells beyond distance three and maximum distance four. Subtracting the near-cell minima from the maximum applicable mass gives the bounds \(10,7,10\) beyond two in the three rows. Using ten throughout is safe.

### CORRECT — PROVED. Centre enumeration and pruning

`paper.md` lines 69–84 and `exclude.cpp` lines 14–64 and 396–474.

The cube-coordinate distance formula gives the six shifts used by the program. The masks at the two column boundaries prevent wraparound, and truncation to 220 bits handles the ends. The initialization compares one-step growth with the separately computed adjacency set at every vertex. Taking unions then gives the correct growth for every set. The shared second-ring sites of a single centre are exactly the cells outside its first ball adjacent to two first-ring neighbours.

The half-turn preserves adjacency and sends number \(x\) to \(219-x\). Since there can be at most one six-child root, the restriction to the first 110 cells retains a representative whenever one occurs. Every edge is enumerated once by its unordered endpoints. The core and ball tests follow from the preceding bounds.

For any selected \(k\) trees, their masses sum to at least \(32k-4\). At most \(2k\) of their cells can be outside the union of their third balls. The second-ball minimum is \(22k-1\) for edges alone, since a 21-cell edge costs the whole deficit. With a single centre it is \(18+22(k-1)=22k-4\). Removing all selected cores leaves the additional requirements of five and twelve, subject to the same one-cell allowance for edges alone. Disjointness means excess space at one centre cannot discharge a shortfall at another. The pair exclusions are consequences of these requirements.

For completeness of the recursion, fix any feasible completion at a node. If a cell remains uncovered by the fourth balls, some edge in the completion covers the pivot. Otherwise every remaining edge is eligible. Follow the first eligible member of the completion in the sibling loop. All earlier deleted choices are outside that completion, and every other member is compatible with the chosen edge. Induction gives a path to the complete layout. In particular, the implementation deletes only tried pivot choices from the live set. It retains edges that miss the current pivot for later levels.

### CORRECT — PROVED. Ownership and deficit propagation

`paper.md` lines 86–94 and `exclude.cpp` lines 284–340.

Let \(T_i\) be the true cell set and \(\delta_i=32-|T_i|\). The invariant is
\[
F_i\subseteq T_i\subseteq U_i,\qquad l_i\le\delta_i\le h_i,\qquad
\sum_i\delta_i=4.
\]

The code initializes the second reach set as \(B_2\cap U_i\). This equals the first growth from \(B_1\) inside \(U_i\) whenever the core is present, since \(B_1\) is mandatory. A tree path of length at most \(j\) from an endpoint lies in the corresponding grown domain \(D_j\). This is enough for all the near-cell bounds, which come from actual tree depths. In particular, a cell close in the ambient lattice but cut off in the current domain cannot substitute for a required short tree path.

Coverage and unique ownership follow from the partition. The bounds
\[
\delta_i\ge32-|U_i|,\qquad
\delta_i\ge30-|D_3|,\qquad
\delta_i\le32-|F_i|
\]
follow from size and the two-cell tail. With 21 available second-ball cells an edge requires deficit four. Intersecting with the bounds from the other six deficits preserves every true value. The code uses 21 as the edge minimum while four remains possible and 22 once the upper deficit falls below four.

If a near set has exactly the required count, all its positions are compulsory. If the mandatory set has maximum size, no optional cell fits. Similarly, once the mandatory cells exhaust either tail allowance, all remaining optional cells in that tail are impossible. Conflicts created within one pass can be rejected on the next pass. The domains decrease, mandatory sets increase and deficit intervals narrow, so iteration terminates. I found no invalid strengthening at the 21/22 or 28/29 boundaries.

### CORRECT — PROVED. Local edge generator, pruning and caching

`paper.md` lines 96–112 and `exclude.cpp` lines 66–274.

The inversion argument above proves that enumerating sorted legal quadruples suffices **provided all assignments to positions are then restored**. Lines 68–80 do so by starting from the sorted pattern and iterating distinct permutations. The loop over the two common neighbours assigns one to the first endpoint and the other to the second. The half-size loop from \(s-16\) to 16 includes every ordered split, including \(12+16\) and \(16+12\).

For the branch recursion, induct on target size and, for the same target, on the remaining mass to be collected. The next child of any legal realization is an unused adjacent cell whose mass is at most both the current mass and the unfilled amount. Its own tree is generated by induction. The disjointness test permits exactly the placements avoiding the partial tree. Conversely each accepted extension is a legal transfer from a disjoint constructible tree. The original root has at most three free neighbours. A recursive child brings at most four because its contribution is at most half the final target, and mass at most four requires at most three receipts even if every receipt is a singleton. The slot cap and the remaining-doublings test are therefore safe. Generating in the fourth ball first is valid because every token of a branch of size at most eight travels at most three edges to its branch root.

I checked the additional rejection tests individually.

- The distance bound for a branch of size \(t\) is \(\lfloor\log_2t\rfloor\). The two half-domain counts and the tests for mandatory cells accessible only from one half follow from inclusion. The first-half test counts the other endpoint as well, explaining \(h+1\) at line 205.
- With \(k\) available neighbours, using fewer than all gives mass at most \(2^{k-1}\) for \(k\ge1\). The code’s test \(2t>2^k\) also handles \(k=0,t=1\) safely, forcing the empty set. Forced neighbour sets must be disjoint. Removing them before recomputing capacities for other roots is necessary.
- The intersection of each branch family is compulsory. A mandatory non-endpoint present in only one family union must be supplied by that family. The overlap mask records precisely membership in at least two unions. Filtering by these two conditions preserves every valid join.
- At each join level the suffix union contains every cell that a remaining choice can supply. The final suffix is empty, so every accepted disjoint join covers the required set. The two endpoints plus the eight branches have the requested mass. Building the halves and sending the smaller to the larger is legal.

The branch cache ranks roots by cell number within the same edge core, independently of how the shared neighbours are assigned. The unfiltered family is generated in a domain determined by that edge. The query cache compares the edge, target mass and both full masks before reuse. A collision can evict an entry but cannot substitute a different answer. The early return at 65,000 successful joins restores the input bounds, so an incomplete union or intersection never excludes a solution.

### CORRECT — PROVED. Global branching and termination

`paper.md` lines 114–118 and `exclude.cpp` lines 342–395 and 465–478.

An interval split covers its lower endpoint and every larger remaining value. Each local call is made at a fixed size. If it has no answer the state is impossible. Otherwise the intersection and union preserve every actual set, including on a relaxed return. Marking an edge processed can only omit further deductions. The code clears the mark when propagation changes either cell mask. A previously processed edge already has fixed deficit, so a later consistent interval update cannot change that value.

For a disputed cell, forcing and forbidding one candidate owner are exhaustive. Each branch removes a possibility or makes a new assignment compulsory. Between branches only finitely many strict mask or interval changes and processed-edge marks are possible. A unique-ownership state is counted even if it still contains a relaxed single-centre test or a truncated query. Consequently zero counted states suffice for exclusion. A positive count alone would require further investigation.

### CORRECT — COMPUTED. Reproduction of the complete release

`paper.md` lines 120–131, `run_checks.sh` lines 1–15, `exclude.cpp` lines 480–518 and the three `output/` logs.

I copied the read-only release into the designated working directory and ran `./run_checks.sh` there. All eight SHA-256 checks passed. The script exited successfully after comparing the replay, control and exhaustive-search outputs with the supplied files. The candidate counts were 369 edges and 54 single representatives.

| Case | Layouts | Screened | Nodes | Positive | Survivors |
|---|---:|---:|---:|---:|---:|
| One six-child root | 411,063 | 23,327 | 23,857 | 49,861 | 0 |
| Seven edge centres | 5,026,671 | 246,223 | 1,033,644 | 1,476,705 | 0 |

The node counter increments on entry to `solve`. Processing another edge or continuing the upper part of a deficit split within that invocation does not increment it. The positive counter increments after a nonempty local result, including a cache hit or relaxed return. These definitions agree with the report.

### CORRECT — COMPUTED. Independent checks from the move definition

I wrote a separate Python replay and integer enumeration, then a C++ search using a different local recurrence. For a branch root \(v\), write \(\mathcal A(v,n)\) for its attainable masks of size \(n\). The singleton family is \(\{\{v\}\}\). For \(n>1\), form all disjoint unions
\[
P\cup Q,\qquad
P\in\mathcal A(v,n-t),\quad Q\in\mathcal A(w,t),\quad
w\sim v,\quad 1\le t\le\lfloor n/2\rfloor,
\]
with the additional vertices restricted to the permitted noncore domain. Deduplicate by cell set. This recurrence is exact by cutting the **last** transfer, whose sender has at most half the final mass. Conversely, two such disjoint realizations can be played separately and then joined. Both recursive sizes decrease. My implementation used this recurrence for masses 1–8 and derived the half patterns directly from the chronological inequalities.

The independent program reproduced 369 edges, 54 single representatives and all four full layout and screening counts. Its completed local search covered the following ranges. The edge-only range uses my own enumeration order, sorting the unordered edge by its larger endpoint first and breaking cell-frequency ties by cell number.

| Case | Layouts given full independent search | Passed initial screen in that range | Survivors in that range |
|---|---:|---:|---:|
| One six-child root | All 411,063 | 23,327 | 0 |
| Seven edge centres | First 1,000,000 of 5,026,671 | 38,641 | 0 |

The independent initial screen covered all 5,026,671 edge-only layouts and retained 246,223. The complete edge-only exclusion in this review rests on the audited release run.

### CORRECT — COMPUTED. Construction and controls

`paper.md` line 129, `replay.py` lines 36–77 and `exclude.cpp` lines 481–504.

The released replay rejected the wraparound move, the \(2\)-onto-\(1\) move and the empty destination, and returned nine stacks after deletion of the last move. I also reproduced the five positive local examples by taking \(A\) and the first \(n-16\) entries of \(B\) extended by 32, then sending 17 to 12. Their global edge is \(\{22,32\}\).

Both local routines gave the following results with the mandatory and possible masks equal. Each replacement removes global cell 0 from the original example.

| Mass | Original | Replace by 219 | Other replacement | Result |
|---:|---|---|---:|---|
| 28 | Accept | Reject | 72 | Reject |
| 29 | Accept | Reject | 72 | Reject |
| 30 | Accept | Reject | 72 | Reject |
| 31 | Accept | Reject | 72 | Reject |
| 32 | Accept | Reject | 35 | Reject |

Cell 219 is outside the fourth ball. For sizes 28–31, cell 72 is at distance four from the nearer endpoint 32. A four-step path must increase \(r\) by one at each step while keeping the same \(q\) overall, so it must pass through global cell 62, local label 32, absent at those sizes. The size-32 alteration is a computed rejection for this specified edge. The paper describes the scope of these tests accurately.

### CORRECT — PROVED with the reproduced computation. Conclusion

`paper.md` lines 9–13, 44, 69, 118, 131 and 139.

Every move decreases the number of occupied cells by one. A play ending below seven would therefore pass through seven. At that stage the tree argument, deficit bounds and centre classification apply even if further moves remain. Both exhaustive cases have zero survivors. The explicit eight-stack play supplies the reverse inequality. Thus the stated value is exactly eight.

## 2. What failed during the review

**COMPUTED — Independent-checker diagnostics.** Several preliminary versions of my search reached the per-run time limit. I also found two errors in my own propagation and rechecking code.

- An update could restore an unreachable mandatory cell after domain growth. This left 77 extra single-centre layouts and 670 extra edge-only layouts at screening. Checking mandatory containment immediately after growth restored the published counts.
- A diagnostic version skipped a previously tested edge when later deductions had made its domain exact. It reported 2,074 provisional single-centre leaves. On the first such leaf, the exact 32-cell query at endpoints 127 and 117 failed when tested directly. Rechecking every edge after domain changes eliminated all provisional leaves in the completed single-centre run. The release already detects changed masks at `exclude.cpp` lines 345–351.

Two attempts to install an address-space limit through Python’s `setrlimit` returned `ValueError: current limit exceeds maximum limit`. I used sequential, bounded-size computations with a wall-clock alarm. I did not measure peak resident memory.

I found no counterexample or missing exclusion in the reviewed release.

## 3. What I did not check

**OPEN — Extent of independent replication.** I did not complete the separate local search on edge-only layouts 1,000,001 through 5,026,671. I checked their enumeration and initial screening independently and ran the supplied exclusion over the full range. I did not produce a hand-only exclusion, formally verify the programs, or test every compiler and platform.

**OPEN — Outside the mathematical audit.** I did not verify the development history, human-review status, earlier versions of the checker, or the search-history narrative in `paper.md` lines 5, 129 and 135. I did not audit unrelated source results, ancillary datasets or the other questions in Chapter 9.
