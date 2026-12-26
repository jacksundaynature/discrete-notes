# ANS-963 — Referee report on AMR-2026-155

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a first draft of [AMR-2026-155](../papers/temporal-path-cover-stars/paper.md), which was not published; the line numbers refer to it. The gap in Proposition 2 was repaired and Theorem 5 was added afterwards; this is the subject of [ANS-973](ANS-973-codex-confirm-temporal-stars-155.md). The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `78932e027d132256e4406a99ffdb7d9d2776f4b1b4183ba70f89c771acf7efd3`.

**Par’s open question uses half-open occupancy. Theorem 1 answers it in polynomial time.** The closed-interval reduction also works, and the published MFCS version of Chakraborty et al. explicitly supports that interpretation. **Proposition 2 has a repairable input-model gap.** Its network is correct, but the claimed polynomial running time requires a way to compute minimum capacities across gaps.

I checked the frozen `SHA256SUMS` beginning `d145b8ee` and verified all five entries against the files. Line numbers below refer to the frozen `paper.md` unless another file is named.

| Result | Lines | Verdict | Basis |
|---|---:|---|---|
| Lemma 1 | 26–32 | **CORRECT** | **PROVED** under both conventions, including \(M=0\) and repeated leaves |
| Theorem 1 | 36–51 | **CORRECT** | **PROVED** in the usual comparison/unit-cost model for labels |
| Proposition 2 | 60–70 | **GAP** | **PROVED** for explicitly represented numerical data with polynomial-time gap minima. The input assumptions are missing |
| Theorem 3 | 74–92 | **CORRECT** | **PROVED** for closed occupancy, including the two-label restriction |
| Proposition 4 | 94–98 | **CORRECT** | **PROVED** with the original leaves retained when a branch empties a label set |

## 1. Source audit

The quotations below reproduce the operative wording, with mathematical typography normalized. I give short verbatim excerpts and transcribe the remaining conditions in mathematical form. The links point to the full definitions.

### Par, arXiv:2609.13877v1

In §2, p. 3, Par specifies a “vertex-simple directed path” with strictly increasing selected labels. The disjointness condition excludes occupation of “the same vertex at the same time.” For the star itself, §5, p. 10, says that a merge “occupies \(c\) throughout the integer interval \([a+1,b]\).” The path uses \(a\in A_i,\ b\in B_j,\ a<b\). This star-specific statement settles the convention independently of the attribution in §2. [Par, §§2 and 5](https://arxiv.org/pdf/2609.13877#page=10)

The open question in §5.4, p. 13, reads “The unrestricted two-sided multi-label case remains open”; the sentence continues by explaining why the span bound does not settle it. The conclusion repeats the open case for stars. Theorem 5.1, Corollary 5.1 and Corollary 5.2 give the one-sided and bounded-span results. **Lines 9, 17, 22 and 102 are CORRECT** on the question and its convention. [Par, §5.4 and conclusion](https://arxiv.org/pdf/2609.13877#page=13)

### Cioni et al., arXiv:2607.00118v7

Section 2.1, pp. 5–6, uses “a strict temporal directed path” given by the sequence \((v_1,v_2,t_1),\ldots,(v_{k-1},v_k,t_{k-1})\), with all vertices distinct, each edge active at its indicated step, and \(t_i<t_{i+1}\) wherever both labels exist. The internal vertex is occupied “throughout the time interval \([t_{i-1}+1,t_i]\)” and the endpoints at \(t_1,t_{k-1}+1\), respectively. Disjoint paths “do not occupy a vertex at the same time-step”. The preceding page specifies unit traversal time. **Line 17 is CORRECT.** The printed strict-increase quantifier extends one index too far, since the sequence has no \(t_k\). This does not affect the star interpretation. [Cioni et al., §2.1](https://arxiv.org/pdf/2607.00118#page=6)

### Chakraborty et al., arXiv:2403.04589v1 and MFCS 2024

Section 2, p. 5 of the preprint, defines “a temporal (directed) path” by the same sequence, distinctness and strict increase, requiring the corresponding arc at each step. It says the path “occupies vertex \(v_i\) during the time interval \(\{t_{i-1},\ldots,t_i\}\)”. The first disjointness test compares every pair of arcs “incident with a common end-vertex” and requires distinct time-steps. The reformulation says paths “do not occupy the same vertex at the same time.” The strict-increase indexing has the same harmless final-index defect. [Chakraborty et al., §2, p. 5](https://arxiv.org/pdf/2403.04589#page=5)

**PROVED — the two preprint tests are inequivalent.** Take distinct leaves with incoming labels \(1,2\) and outgoing labels \(4,3\), and use merges \((1,4)\) and \((2,3)\), writing only their times. The four incident arc times are different. Yet both paths occupy the centre at 2 and 3 under the closed rule. Even crossing intervals \([1,3]\) and \([2,4]\) pass the arc test. On this star the literal test permits two merges, while both interval conventions permit only one. This changes the optimum from two paths to three.

**The published version resolves the ambiguity.** On p. 38:6, it specifies “during the time interval \([t_{i-1},t_i]\)” and defines temporal intersection by intersecting occupancy intervals at a shared vertex. It explicitly allows a one-vertex path. The preprint’s Theorem 4, Claim 1, p. 13, also uses continuous occupation through the waiting period at the centre. **Lines 18–20 are CORRECT about internal occupancy and nesting.** Line 18’s endpoint rule is a natural completion of the preprint’s notation, which lacks \(t_0,t_k\). It is unnecessary for the optimum on stars. Cite the conference definition directly and update line 135 accordingly. [MFCS 2024, p. 38:6](https://drops.dagstuhl.de/storage/00lipics/lipics-vol306-mfcs2024/LIPIcs.MFCS.2024.38/LIPIcs.MFCS.2024.38.pdf#page=6) · [Preprint, proof of Theorem 4](https://arxiv.org/pdf/2403.04589#page=13)

**Lines 13 and 24 — CORRECT for the model used.** Par uses singleton leaves in Lemma 5.1 and Proposition 5.1. The blanket assertion about conflict-free singletons is stronger than needed. Every singleton in the constructed optimum covers a leaf used nowhere else. The case \(M=0\) uses one single arc to cover the centre. [Par, §5.1](https://arxiv.org/pdf/2609.13877#page=10)

## 2. Mathematical review — PROVED

### Lemma 1 — CORRECT, lines 26–32

- **Lines 26–28.** A directed path in this orientation has at most two arcs. A two-arc path covers exactly one leaf on each side. The reduction to leaf-unique merges for the half-open case is already in Par’s Proposition 5.1, applied to an optimum containing a merge. The report also handles the zero-merge case. [Par, Proposition 5.1](https://arxiv.org/pdf/2609.13877#page=10)
- **Line 30.** For \(M>0\), the selected merges and \(r+s-2M\) singleton leaves cover every vertex with \(r+s-M\) paths. For \(M=0\), there is a leaf because \(r+s\ge1\), and its arc has a label. Replacing its singleton by this arc covers the centre at no additional cost. This includes \(r=0\) or \(s=0\).
- **Line 32.** Count merge occurrences separately, allowing parallel edges in the auxiliary graph. Every leaf outside \(U\) costs a different additional path. In a minimal edge cover of \(U\), each edge has an endpoint of degree one, since otherwise it can be deleted. This excludes parallel copies, cycles and paths of three edges. Each component is a star with at least one edge. Hence \(|H|\ge |F|=|U|-f\). Representatives of the \(f\) components use distinct leaves and inherit centre disjointness from the cover. Thus \(f\le M\), giving the lower bound. The empty auxiliary graph has \(f=0\).

The proof allows repeated appearances of a leaf in the original cover. Assuming away those repetitions at the outset would lose a necessary step.

### Theorem 1 — CORRECT, lines 36–51

- **Lines 36–40.** With nonempty label sets, \(r+s\le L\). If either side is empty, return \(r+s\) immediately. Otherwise \(1\le m\le L\). The first outgoing label strictly above \(a\) is the first possible occupied exit slot.
- **Lines 42–45.** Source and sink arcs enforce one use per leaf. Multiple labels on one incoming arc can produce the same network arc. Keep parallel arcs or retain one witness label for that endpoint pair. No unit can leave an \(x_k\) without crossing its capacity arc. The chain permits every later outgoing label.
- **Line 47.** A merge uses precisely the slots with \(a<\beta_h\le b\). Disjoint intervals give disjoint slot arcs. Sharing a link \(y_h\to x_{h+1}\) would imply sharing the preceding slot arc. The other arcs are protected by leaf uniqueness.
- **Line 49.** Integer capacities and integral augmentations give an integral maximum flow. The original network is acyclic, so decomposition has no circulations. Each unit determines a legal pair of leaves and a witness \(a<\beta_k\le b\). If \(b\le b'\) and the two occupancy intervals intersect, then \(a'<b\), so **the earlier exit \(b\) witnesses the intersection**. Both units must use its capacity arc. This proves that omitting all other times is exact even for enormous gaps, ties, or several possible incoming labels in one gap.
- **Line 51.** Sorting and successor searches take \(O(L\log L)\). There are \(O(L)\) nodes and arcs, including residual arcs up to a constant factor. Each successful augmentation adds one unit and there are at most \(\min(r,s)\) successes. Charge one final unsuccessful search as well. The stated bound follows in the comparison model, with the usual constant-size convention for \(L=1\). For binary labels of unbounded length, specify the cost of reading and comparing them. No time horizon expansion is needed.

**Lines 55–58, remarks.**

1. **Line 55 — CORRECT control, imprecise explanation.** The strict successor lookup enforces \(a<b\). Splitting a slot enforces its capacity. Splitting alone would still allow equality if \(a=\beta_k\) were connected to \(x_k\). The one-in, one-out instance \(A_1=B_1=\{2\}\) proves the failure.
2. **Line 56 — CORRECT.** Both one-sided cases are included. For the symmetric case, cite Par’s **Corollary 5.1** as line 22 does.
3. **Line 57 — CORRECT for the natural leaf-and-time packing LP.** Supply a minor. Take \(A_1=\{1,2\}, A_2=\{1\}, B_1=\{2\}, B_2=\{2,3\}\). Use columns \((1,1,1,2),(1,2,2,3),(2,2,1,2)\) and rows \(p_1,q_2,\) slot 2. The matrix is
   \[
   \begin{pmatrix}1&1&0\\0&1&1\\1&0&1\end{pmatrix},
   \qquad \det=2.
   \]
   Every fractional packing routes its mass through the network by line 47. Thus its value is at most the integral maximum flow, attained by a packing. This establishes the cardinality objective’s value. It does not establish integrality of every vertex of the packing polytope.
4. **Line 58 — CORRECT as a consequence of the cited hardness theorem.** In a DAG of underlying vertex-cover number at most one, the nonisolated part is an oriented star, and each isolate adds one path. Par’s Theorem 1.2 states hardness at exactly two. The report’s deduction is conditional on that external theorem. [Par, Theorem 1.2 and §4](https://arxiv.org/pdf/2609.13877#page=2)

### Proposition 2 — GAP, lines 60–70

**Lines 62–66.** The objective is separable by entry and exit, arrivals determine eligibility, and a unit uses every integer time from arrival through exit. These are sufficient combinatorial assumptions. The unqualified sentence “Then for every \(k\) one can decide in polynomial time” lacks an encoding assumption for \(\kappa\), the arrival data and weights.

**Line 68.** The specific gap is “the minimum of \(\kappa\) on the times strictly between \(t\) and \(t'\)”. There may be exponentially many such times in the binary input length. Even efficient point evaluation does not suffice. With one incoming and one outgoing leaf, fix arrival 1 and exit \(2^n+2\). Set both endpoint capacities to one. At interior time \(t\), give capacity zero precisely when the \(n\)-bit representation of \(t-2\) satisfies a supplied Boolean formula, and one otherwise. A single merge is feasible exactly when the formula is unsatisfiable. A polynomial-size evaluation circuit therefore makes even this special feasibility test coNP-hard.

**Repair.** Require explicitly listed integer arrivals, binary rational weights, nonnegative integral capacities, and a representation supporting polynomial-time range minima over open integer gaps. An explicit table or a list of constant-capacity runs suffices. Round fractional capacities down if they are allowed. State that Proposition 2 uses \(b\ge\alpha(i,a)\) as its eligibility rule. If the original strict label rule is also desired, require \(\alpha(i,a)\ge a+1\) or handle equal-time eligibility separately.

**PROVED under that repair.** Split the sorted event times at every possible arrival or exit. At an event, a unit uses the node arc exactly when present, including both endpoints. Between consecutive events the load is constant, equal to flow on the connecting arc. Its maximum allowable value is the gap minimum, or any upper bound such as \(r\) in an empty gap. Cap all capacities at \(\min(r,s)\) if desired. Keep distinct parallel arrival choices with their costs. A flow path can pair its entry with any reachable exit by the stated eligibility rule. Integral min-cost flow of prescribed value \(k\) therefore minimizes the negative total weight. Negative costs cause no difficulty in this acyclic original network. Reject \(k>\min(r,s)\) directly. Line 70 follows by taking \(\alpha=a+1\) and capacity one.

### Theorem 3 — CORRECT, lines 74–92

- **Lines 74–78.** With strict labels and closed occupation, sorting disjoint merges gives \(a_1<b_1<a_2<b_2<\cdots\). A certificate lists paths and labels, verifiable by interval comparisons. One may restrict 3-SAT to \(m\ge1\). The \(3m\) blocks can use times \(3h+1,3h+2,3h+3\) for \(0\le h<3m\). All labels have polynomial encoding length.
- **Line 80.** Index literal **occurrences**, including repetitions. In a block \(\beta_h\) the own leaf \(p_h\) supplies the entry encoding truth of \(x\), and the preceding leaf \(p_{h-1}\) supplies the entry encoding falsity. A positive occurrence uses early/late respectively and a negative one late/early. For one occurrence the same leaf has both times, and the chosen label determines the assignment. Variables with zero occurrences can receive any value.
- **Line 82.** Exactly two distinct leaves supply the three late exit opportunities. For early exit in block 1, 2 or 3 respectively, the ordered pair of blocks served by \((u,v)\) can be \((2,3),(1,3),(1,2)\). Each private early-exit leaf has one label. Each arc in the entire instance has at most two.
- **Line 84.** There are \(3m\) incoming and \(5m\) outgoing leaves. The lower bound on cover size is \(5m\). A cover of size at most \(5m\) must attain equality. The same reduction works for the exact-size wording.
- **Line 86.** This is the critical step. Strict paths and closed disjointness force globally distinct alternating entry and exit times. Two entries in one block must be at consecutive \(t_1,t_2\) with a strictly intermediate exit, which is impossible. Two exits would require an entry strictly between \(t_2,t_3\). The argument includes merges spanning multiple blocks. At \(M=N\), each block has both events, and the globally sorted list is entry, exit, entry, exit, and so on. Thus the two events in each block belong to the same merge. This last inference is worth stating explicitly.
- **Line 88.** A uniform cyclic choice for each variable puts one entry per block. Select a true witness in each clause and use its private early exit. The table above assigns the two late exits even when one or both other literals are true. The resulting intervals lie in separate blocks and all leaves used are distinct.
- **Line 90.** At equality, every incoming leaf is used. A shifted choice excludes the next leaf’s own choice, propagating all the way around its occurrence cycle. With no shift all choices are own. For \(n=1\), read the actual label, taking \(t_1\) for truth of a positive occurrence and \(t_2\) for truth of a negative occurrence. Each clause has three exits and only two late-exit leaves, so at least one exit is at \(t_2\). The entry in that block must be at \(t_1\). Its literal is true. This gives one consistent satisfying assignment.
- **Line 92.** The comparison to oriented trees is accurate. The preprint’s Theorem 4 construction includes branches beyond the centre’s immediate neighbours. [Chakraborty et al., §5](https://arxiv.org/pdf/2403.04589#page=12)

The hardness conclusion applies to the closed waiting interval. The literal incident-arc condition would invalidate line 86’s alternation argument. The published version makes the closed interpretation explicit.

### Proposition 4 — CORRECT, lines 94–98

**Line 94.** In the construction the common times are exactly the middle times \(t_2\). The necessity statement should be understood in terms of the tractability result at \(\mu=0\).

**Lines 96–98.** A chosen closed packing can use a common time as an endpoint on only one side. Assign every unused common time arbitrarily. The corresponding branch retains the complete packing. Conversely, with disjoint label unions, for merges ordered by \(b\le b'\), half-open compatibility requires \(b\le a'\), and closed compatibility requires \(b<a'\). Equality is excluded in that branch. Taking the maximum over the \(2^\mu\) branches is exact.

Retain leaves whose labels become empty as isolated network nodes, or omit them from the flow and use the **original** \(r+s\) for the cover formula. Apply Lemma 1 to the original star, especially when \(M=0\). This handles branches deleting every outgoing label. Including filtering, the running time is \(O(2^\mu(L\log L+L\min(r,s)))\) with the same input conventions as Theorem 1.

## 3. Independent checks — COMPUTED

I wrote `independent.py` in the assigned working folder. The direct cover solver enumerates singleton, one-arc and strict two-arc paths, stores occupied **vertex–time pairs**, and branches on an uncovered vertex. It allows repeated leaves and tests centre coverage. A separate packing solver chooses a merge or skips each incoming leaf, masking used outgoing leaves and occupied times. It imposes no chronological or block order. I compared these with a residual augmenting-path implementation and common-time branching.

### Exhaustive stars

Each side has zero, one or two leaves, excluding the empty star. Every arc receives an arbitrary nonempty subset of \(\{1,\ldots,T\}\). I removed permutations within each side by enumerating multisets, including duplicate label sets. The two horizons are separate runs with overlapping instances.

| \(T\) | Stars | Half-open \(M=0\) | Half-open vs closed differ | Literal arc test vs closed differ | Wrong successor \(\ge a\) vs half-open differ |
|---:|---:|---:|---:|---:|---:|
| 3 | 1,295 | 255 | 225 | 0 | 505 |
| 4 | 18,495 | 1,219 | 4,712 | 2,139 | 5,300 |

There were **zero mismatches** for direct minimum cover versus \(r+s-M\) under all three tested rules, half-open packing versus compressed flow, and closed packing versus branched flow. I also recomputed the table by direct label products and the two possible pairings for two merges.

**Controls.** With \(A=(\{1\},\{2\})\), \(B=(\{2\},\{3\})\), the half-open and closed cover sizes are 2 and 3. With \(B=(\{3\},\{4\})\) they are 3 and 3, while the literal arc test gives 2. With \(A=B=(\{2\})\), changing the successor search to weak inequality produces an illegal unit of flow. These examples separately test touching, nesting and strict traversal.

### Reduction

I enumerated unordered triples of signed literals with repetition, then unordered multisets of clauses with repetition. Variables in the available alphabet may be absent. For each formula I enumerated assignments and searched over **all** strict leaf-pair realizations for a packing saturating the incoming side. The search allowed cross-block merges. Its closed-case pruning only rejected states with too few distinct unoccupied entry times left.

| Available variables | Clauses | Formulas | Unsatisfiable | Closed equivalence failures | Half-open false positives | Broken-cycle false positives |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2 | 10 | 1 | 0 | 1 | 1 |
| 2 | 2 | 210 | 2 | 0 | 2 | 2 |
| 3 | 2 | 1,596 | 3 | 0 | 3 | 3 |
| 2 | 3 | 1,540 | 64 | 0 | 64 | 64 |
| **Total** | | **3,356** | **70** | **0** | **70** | **70** |

The broken-cycle control gives each incoming leaf both labels of its own block, allowing inconsistent occurrence values. Half-open flow attained \(3m\) on all 3,356 instances. The 70 unsatisfiable cases also passed a direct half-open saturation search. These are finite-range results.

### Capacity extension and frozen checks

`capacity.py` independently enumerates all feasible merge subsets on a \(2+2\) star with incoming sets \(\{1,2\},\{1,3\}\), outgoing sets both \(\{3,5\}\), and arrivals \((2,2),(1,3)\). It compares every attainable cardinality against the frozen min-cost solver. All \(3^5\) capacity vectors over \(\{0,1,2\}\) and three weight vectors, including all-negative weights, gave **729 agreements**. Raising the unrepresented time-4 capacity to two changed **54** answers. This tests the gap minimum and parallel arrival choices.

I also ran the frozen `programs/check.py` read-only with bytecode writing disabled. Its output reproduced lines 108–112, including 1,684 weak-successor mismatches and 11 unsatisfiable formulas. The frozen code’s direct covers, packing recursion, network, extension, branching, construction and sweep are at lines 7–45, 48–62, 65–75, 77–83, 85–92, 133–146 and 148–172 respectively. Its generated labels are positive, as required by its initial time 0 at line 62. The implementation at line 83 enumerates gap times, so these runs provide evidence for small explicit horizons only.

## 4. Prior work and how immediate the flow is

**Theorem 1 is a short application of standard integral maximum flow once Par’s normalization is available.** A full time expansion needs only a unit storage arc from time \(t\) to \(t+1\) at the centre, with injection at \(a\) and extraction at \(b\). The same-time possibility of extracting one unit and injecting another is exactly the half-open boundary rule. Leaf gates enforce one use each. All incoming units can use any later eligible exit. This freedom to pair them is what makes one commodity sufficient. The report’s additional argument compresses the network to \(O(L)\) size for binary time labels. Standard full time expansion by itself can cost time proportional to the numerical horizon. [Skutella, *An Introduction to Network Flows Over Time*, Definition 4.3 and Lemma 4.4](https://d-nb.info/1248218183/34#page=19)

I found no direct deduction from ordinary interval scheduling or Par’s one-sided matching formula alone. For example, two incoming leaves both labelled \(\{1\}\) and two outgoing leaves both labelled \(\{2\}\) give a leaf compatibility matching of size two and a centre packing of size one. Conversely, one incoming leaf labelled \(\{1,3\}\) and two outgoing leaves labelled \(\{2\},\{4\}\) yield two disjoint candidate intervals sharing the incoming leaf. Matching jobs to single slots in prescribed windows also omits the variable-duration occupancy and the second leaf choice. The one-sided shrinking step at Par’s Theorem 5.1 can change the outgoing leaf and duplicate a leaf already used at another time when that leaf has multiple labels. [Par, §5.2](https://arxiv.org/pdf/2609.13877#page=11) · [Abels et al., *Interval-Constrained Bipartite Matching over Time*](https://arxiv.org/abs/2402.18469)

**Search record, 2026-12-26 JST.** I searched by the three titles and identifiers, oriented stars, two-sided multi-label TDPC, maximum flow, interval scheduling, bipartite matching with time windows and time-expanded flows. The following are observations about the sources and indexes consulted.

- **Citing papers.** Par cites both earlier papers in references [1]–[2], using Cioni et al. v4. Cioni et al. v7 cite Chakraborty et al. and cite Par in footnote 5, p. 16, and reference [35] concerning vertex-cover number two. I found no solution of the unrestricted star case in those passages. A further verified citation to Cioni et al. is Kanellopoulos, *Finite Pinwheel Covering*, reference 4. Its subject is scheduling. [Par, references](https://arxiv.org/pdf/2609.13877#page=14) · [Cioni et al., pp. 16–19](https://arxiv.org/pdf/2607.00118#page=16) · [ISAAC 2026, article 45](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ISAAC.2026.45)
- **DataCite.** I queried the three arXiv DOIs and the MFCS DOI with `include=citations`. The counts for Par, Cioni et al., Chakraborty et al. arXiv and MFCS were respectively \(0,1,0,0\). The single linked record was the ISAAC paper above. The phrases `temporally disjoint path cover`, `temporal path covers`, `temporal oriented stars` and the quoted Par identifier returned 4, 2, 1 and 0 records respectively. The phrase hits were the three sources and the MFCS version. The missing verified cross-citations show that the counts are incomplete. [DataCite, Par](https://api.datacite.org/dois/10.48550/arxiv.2609.13877?include=citations) · [Cioni et al.](https://api.datacite.org/dois/10.48550/arxiv.2607.00118?include=citations) · [Chakraborty et al.](https://api.datacite.org/dois/10.48550/arxiv.2403.04589?include=citations) · [MFCS](https://api.datacite.org/dois/10.4230/lipics.mfcs.2024.38?include=citations)
- **Citation coverage was partial.** Semantic Scholar returned an empty list for the Chakraborty preprint and HTTP 429 for Par and Cioni et al. OpenAlex reported 0, 3 and 6 citations for Par, Cioni et al. and the combined Chakraborty record. Its citing-work lists were unavailable after the shared API budget was exhausted. I could not independently reproduce line 120’s Semantic Scholar counts. Direct PDF downloads from the shell also failed DNS resolution. The source checks above used the web reader.
- **GitHub code search.** One REST code-search request for `"2609.13877"` returned HTTP 401, `Requires authentication`. I made no second attempt. The code-search result is unknown.

## 5. Recommended corrections to the frozen text

1. **Lines 9, 18–20, 102, 135.** Cite the published MFCS definition on p. 38:6. Keep the warning about the different tests specifically attached to arXiv v1. Qualify the endpoint convention as an inference where the formula leaves endpoint indices undefined. [Published definition](https://doi.org/10.4230/LIPIcs.MFCS.2024.38)
2. **Lines 28, 55–57.** Qualify Par’s normalization by starting from an optimum. Par’s Proposition 5.1 literally promises an optimal solution of the same cardinality from *any* solution containing a merge. A merge plus a redundant singleton in a two-leaf star disproves that wording. The report’s independent Lemma 1 avoids the problem. Attribute strictness to the successor lookup and include the determinant-two minor.
3. **Lines 60–70.** Specify the capacity representation, numerical encoding and eligibility rule. This is the only substantive proof gap I found in the five requested results.
4. **Lines 86–90 and 98.** State explicitly why saturation pairs events within each block, how the one-occurrence case chooses between the two labels, and how to handle empty label sets after branching.

**Final assessment.** The half-open polynomial algorithm resolves the question as Par formulates it. The closed NP-completeness theorem and common-time parameterization hold under the interval definition printed in MFCS 2024. The prior-work search was incomplete, and I draw no novelty conclusion.
