# Referee report on AMR-2026-191, frozen version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the first draft of [AMR-2026-191](../papers/bounded-density-vertex-deletion-feedback-edge/paper.md); "version 1" and the line numbers refer to this draft. The repairs it asks for were made and are the subject of [ANS-1037](ANS-1037-codex-confirm-bdvd-191v3.md). The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `de57c02997126f652e07470abed48cd8017138672f7089dd9c40009b59c0545f`.

**Verdict — CORRECT main theorems, with local repairs needed.** I retain the W[1]-completeness claim, the subcubic hardness reduction, both source reductions, and the \(f+c\) algorithm and W[1] membership argument from ANS-1022. **I withdraw no theorem or numerical claim from ANS-1022.** Its explicit qualifications about internal feasibility and its treatment of uncut chains should be restored in the report.

The most important corrections concern Lemma 1(c) at lines 45 and 51, the meaning of a forced core deletion at line 91, and the accounting for uncut chains at lines 95–99. Section 6 also conflates a gadget with a maximal chain of the 2-core. None of these repairs changes the classification.

Line numbers below refer to the frozen `paper.md` unless a program, log, or the enclosed ANS-1022 is named.

## 1. PROVED — Threshold and hardness

### CORRECT — Problem, threshold and parameters, lines 9, 15–25 and 101

For \(0\le\tau<1\), any surviving cycle violates the bound. A tree of order \(s\) satisfies it exactly when \(s\le c=\lfloor1/(1-\tau)\rfloor\). Every nonempty subgraph of a forest with that component bound has density equal to a vertex-count-weighted average of admissible tree densities. This includes \(c=1\), and the empty remainder is feasible.

The abstract and theorems clearly distinguish input \(\tau\) from fixed \(\tau\). The hardness instances use \(\tau=(c-1)/c\) with unbounded \(c\). Theorem 2 gives FPT by \(f\) for each fixed threshold below one. In the algorithm set \(c\leftarrow\min(c,|V|)\) after handling the empty graph. Line 99 silently assumes this cap. For a binary rational of unrestricted encoding length, allow polynomial input-reading and arithmetic time in addition to the displayed graph-size bound.

For \(\tau\ge1\), stripping a vertex of degree at most one from a violating witness preserves positive \(|E|-\tau|V|\). A minimum-degree-two witness using an internal vertex of a degree-two chain must use the entire chain and both ends. Consequently an internal deletion can be exchanged for an end-hub deletion. Pure cycles satisfy the bound. Enumerating the surviving branching hubs and whole chains suffices, including at equality. The paper's alternative argument at \(\tau=1\) also works. Starting with a spanning forest, add one endpoint of each of the \(f\) extra edges to every bag of a width-one decomposition. This gives width at most \(f+1\). The cited fixed-density algorithm applies. [Raupach et al., §§2.2, 2.4 and Appendix A.2](https://arxiv.org/pdf/2606.26012v1)

### CORRECT — Block sizes, rows and \(d\), lines 27–43

There are \(r\ge2\) positive differences summing to \(c+1\), so each lies in \([1,c]\). Expanding the weights gives a connected tree of order \(c+1\) in every block. Each internal boundary moves a positive distance since
\[
B_i-A_i=c+1-T-(s_i-s_{i-1})\ge c+1-2T\ge1.
\]
Moving from right to left keeps the right neighbour at its final value and the left one at its original value. Thus no boundaries collide. The differences of the \(s_i\) telescope to \(T\), giving
\[
d=1+(r-1)(c+1-T)-T\ge2.
\]
The initial row is counted once. There are \(d(c+1)\) gadget vertices.

### CORRECT — Lemma 1(a,b), lines 45–49, and budget, lines 63, 69–71

An untouched block itself witnesses failure, regardless of all external deletions. Disjointness gives a lower bound of \(d\) per gadget. At equality each block loses exactly one vertex. If this vertex is pendant, restoring it while deleting its spine neighbour at the root of that pendant path detaches the entire path, of order at most \(c-1\). All components meeting the exterior can only shrink or split. The exchange also works at the first and last spine vertices.

Summing the lower bounds exhausts the **at-most** budget. Every feasible set therefore has size exactly \(k\), no hub deletion, and one deletion in each block. This argument applies to acyclic and cyclic instances alike.

### WRONG as a global assertion, CORRECT locally — Lemma 1(c), lines 45, 51–53

The phrase “the pairs \((i,j)\) that occur are exactly those with \(j\le i\)” needs the qualification in ANS-1022, lines 44–51, concerning components internal to the gadget. As written, “such normalized solutions” refers back to feasible deletion sets in an arbitrary surrounding graph.

For example take \(S=\{0,1\}\), \(c=2\), \(d=2\), a left hub of order two and a right hub of order one, both intact. With budget two, \((0,0)\) works. The locally admissible \((1,1)\) makes the left component have order three. No global solution realizes it. If an attachment vertex is deleted outside the gadget, the corresponding end piece is detached as well.

**Repair.** State that the end pieces are measured inside the gadget before attachment, and that the pairs realizable **subject to the internal component bounds alone** are exactly those with \(j\le i\). The exterior can impose additional restrictions.

The local proof is correct. Between successive cuts the order, allowing zero, is
\[
c+1-p_{i+1}+q_j.
\]
It fits precisely when \(q_j<p_{i+1}\). For \(j>i\) monotonicity rules this out. For \(j\le i\), either \(q_i=p_i\), or only boundary \(i\) moved and \(q_i<q_{i+1}=p_{i+1}\). Thus every weakly decreasing sequence works internally. With \(d\ge2\), one may drop directly from \(i\) to \(j\) and then stay there. The two loads are \(A_i=s_i\) and \(c+1-B_{j+1}=T-s_j\), including the zero-load cases. They dominate \((s_i,T-s_i)\). Both reductions use precisely this local statement.

### CORRECT — Restricted Unary Bin Packing and construction, lines 57–65

The cited version defines two distinct allowed bins per unary item and requires equal totals. Theorem 3 states W[1]-hardness by number of bins. Its appendix gives the modified source reduction. I verified the formulation and theorem statement. Section 4.1 independently supplies hardness without relying on the appendix proof. [Hanaka et al., §4, p. 8 and Appendix A, Theorem 3](https://arxiv.org/pdf/2402.09971v2)

Nondivisibility is an immediate no-case. For a nonempty divisible instance \(b\le M\), so even a binary representation of the bin count causes no size problem. Handle an empty item list directly if allowed. The subset-sum sets contain \(0,T_{uv}\), have at most \(T_{uv}+1\) members, and are computable in unary polynomial time. We have \(c\ge2T_{uv}\) and \(c-B\ge b-1\). Distinct attachment points give degree at most three, including at both ends of each spine. A joining edge per gadget suffices to leave a forest. Equivalently, contraction of the hub trees and suppression of each connecting tree path preserve the cycle rank of the graph of nonempty bin pairs. Hence \(f\le\binom b2\). The stated \(O((T_{uv}+1)c^2)\) bound follows from the formula for \(d\).

### CORRECT — Both directions, lines 67–71

A constant deletion index realizes the exact assignment split. The cuts separate all hubs, every internal component fits, and each hub tree has order \(c-B+B=c\).

In reverse, normalization leaves all hubs intact. Assign the left bin a subset witnessing \(s_i\). Its complement weighs \(T-s_i\le T-s_j\). Thus each assigned load is bounded by the corresponding actual load, and every bin receives at most \(B\). Since the assigned total is \(bB\), all inequalities are equalities. In fact every normalized gadget must have \(i=j\), because its excess \(s_i-s_j\) is nonnegative and the sum of all excesses is zero. This proves Theorem 1 even with the local qualification to Lemma 1(c).

## 2. PROVED — Direct source reduction, Section 4.1

**CORRECT — Lines 75–83.** For \(d_0=h-1\), the largest possible square contribution in a colour equation is \(d_0N^2<L\), and in a pair equation it is at most \(2N^2<L\). Reduction modulo \(L\) followed by division recovers both moments. The colour equation gives zero sum of squared deviations. The pair equation determines the product from the sum and sum of squares, hence the unordered pair as the roots of a monic quadratic. Global distinct labels identify the endpoints. Summing the other conservation equations supplies the equation at \(R\). This works also for \(h=2\).

**GAP — Line 85, “its least and largest value.”** An empty colour class or a colour pair with no edge gives an empty allowed set, which has no extrema. Reject any empty arc domain before taking minima and maxima. ANS-1022 line 181 already handles this. Also state explicitly that constant arcs remain in \(B_v\), contribute zero shifted load, and use no gadget. Set \(k=\sum_{e:T_e>0}d_e\), using the Section 4 attachment rule and \(\tau=1-1/c\). These conventions cover the all-constant case with \(k=0\).

**CORRECT — Line 85 with that preprocessing.** A negative \(B_v\) witnesses unavoidable excess outflow. Choose, for example, \(c=2\sum_e M_e+|A|+2\), where \(A\) is the arc set. This ensures \(c\ge2T_e\) and enough distinct attachment vertices. At a node \(v\) the exact order is
\[
c-B_v+\sum_{\rm out}(z_e-m_e)+\sum_{\rm in}(M_e-z_e)
=c+\sum_{\rm out}z_e-\sum_{\rm in}z_e.
\]
Each nonexact normalized split admits a coordinatewise smaller or equal exact split, realized by constant indices, so the replacement preserves feasibility. The imbalances sum to zero, forcing all of them to vanish. Conversely conservation gives order \(c\) at every hub. There are \(h+3\binom h2\) arcs, and all orders and row counts have polynomial bounds with absolute exponents. This is an independent parameterized proof of hardness.

## 3. PROVED — Membership and the algorithm

### WRONG literally, CORRECT after normalization — Line 91

“A core vertex of weight above \(c\) must be deleted” holds in the normalized weighted problem. It is false for arbitrary feasible deletion sets in the original graph. For \(c=2\), take a triangle with two leaves at one vertex \(v\). Its weight is three. Deleting the other two triangle vertices and one leaf keeps \(v\) feasibly.

The greedy rule is sound by induction with previous greedy deletions fixed. In an oversized piece some vertex must be deleted. Replacing such a deletion by deleting the root leaves each restored child piece of order at most \(c\), with all paths to the rest severed. This also treats a whole tree component. At a core vertex exchange only **additional** deletions in the residual attached pieces, retaining previously charged cuts. In this normal form overweight core vertices are required deletions. Keep the original 2-core topology and count each required deletion once. ANS-1022 lines 233–237 give the necessary qualification.

### CORRECT — Hubs and chains, line 93

For a connected core component with \(n_i\) vertices and \(m_i\) edges, the excess degree sum is \(2(m_i-n_i)=2f_i-2\). Every branching vertex contributes at least one. Suppression preserves cycle rank, giving \(E_i=H_i+f_i-1\) chains, including loops and parallel edges. One artificial hub gives one loop for a pure cycle. Every core component has \(f_i\ge1\), hence \(O(f)\) hubs and chains in total.

### GAP — Chain tables and gluing, lines 95–97

The phrases “these tables have polynomial size” and “each tree of uncut chains has a fixed weight” omit several implementation details present in ANS-1022 lines 251–261 and 272–278. In particular an uncut chain with exactly one deleted end has no edge in the surviving hub forest, yet its whole interior still counts.

A complete repair is as follows.

1. Give the internal positions two bounding sentinels. Allow a forward jump if the intervening open interval has weight at most \(c\) and skips no required deletion. A path records the deleted positions. Track their count and first and last positions by dynamic programming. For \(q=0\) record the entire interior once if admissible. Empty interiors have weight zero. Count required internal deletions in \(t_e,q_e\) and enforce required hub deletions in each guess.
2. Reject empty tables for guessed counts, including an inadmissible \(q=0\). For uncut chains count the interior once with two surviving ends, once at the unique surviving end with one, and as a checked detached piece with neither. A surviving uncut loop or a parallel pair is a cycle. For a cut chain charge each end separately, even if both attach to the same surviving tree.
3. Reject a fixed tree weight above \(c\), including a tree with no variable contributions. Every other component is a detached admissible piece. Only the uncut surviving multigraph can contain a cycle. The chain interiors are disjoint, so table witnesses glue without further compatibility conditions.

The budget argument is correct. Every solution costs at least \(\sum t_e\) after the off-core charges. Deleting all \(H\) hubs and using the minima costs at most \(H+\sum t_e\). In the remaining interval, \(\delta_e\ge0\) and the total surplus is below \(H=O(f)\). The number of guesses is at most \(2^H(H+1)^{O(f)}\). If \(H=0\), the preprocessing and budget tests decide the instance.

### CORRECT with explicit initial conditions — Lines 19, 97–99

For each guess, each cut chain has at most \((c+1)^2\) pairs. This proves the stated FPT bound for \(f+c\). For W[1] membership, cap \(c\) at the graph order, pin each initial partial sum to its fixed tree weight, and use the same chain variable for both ends. Give every cut variable a unary domain constraint, including chains with two deleted ends. Otherwise an empty domain could go undetected. Each update reads the appropriate coordinate of a pair. There are at most twice as many updates as cut chains, and the explicitly enumerable relations have constant arity and polynomial size.

Use edges only between **different** constraint classes and require agreement on all shared variables. A clique of the target size then selects exactly one assignment per class. Pad guesses with trivial classes to a common size at least two, and use fixed yes/no outputs for immediately decided cases. This gives target size \(O(f+1)\), including \(f=0\). The disjoint union implements the disjunction. These details establish Theorem 2 and the membership claim for \(f+k\).

## 4. PROVED — Scope and explanatory claims

- **CORRECT — Lines 9, 17–21, 41 and 101.** The variable-threshold and fixed-threshold statements are clear. The former permits \(c\) to grow, and a fixed \(\tau<1\) fixes \(c\). The result for input \(\tau\ge1\) is FPT by \(f\). The full problem inherits W[1] membership by deciding the \(\tau\ge1\) branch in FPT time.
- **CORRECT as a limitation of the proof — Lines 9 and 21.** With two bins and two items of equal size \(a\), \(M=2a\), \(S=\{0,a,2a\}\), \(c=4a+3\) and \(k=d=2a+9\), while \(f=0\). Thus the budget is unbounded for fixed source parameter. The direct construction also uses long gadgets. Membership carries over to \(f+k\), and these reductions leave its FPT versus hardness classification unresolved. For the abstract, use “We leave the classification for \(f+k\) unresolved.” A general literature-wide open-status claim exceeds the evidence checked here.
- **CORRECT — Line 107, numerical bound and forest conclusion.** For a cut chain \(t_e\ge1\). An unweighted path can distribute the survivors of \(t_e-1\) cuts into \(t_e\) runs whenever their total is at most \(t_ec\). Minimality thus gives \(n-t_e\ge t_ec\). Subtracting the middle runs leaves at least \(c\) at the ends. On a cycle of \(r\) solution components these loads require at least \(rc\) vertices, whereas each component already contains a surviving hub, leaving at most \(r(c-1)\) places. This excludes loops and parallel pairs too. The statement about grid-like reductions is heuristic unless restricted to a grid of these very chains.
- **GAP — Line 108, “deleting the end hubs can recover that cost.”** For a family of chains the savings are \(\sum_e(q_e-t_e)\) and the price is the number of distinct newly deleted ends. Recovery requires the former to cover the latter. A single extra cut with two distinct surviving ends saves one and costs two if both ends are deleted. Phrase this as a possible exchange under that inequality.
- **WRONG in the Section 5 terminology — Line 110, “every chain uses exactly \(t_e=d\) deletions.”** The identity holds for the isolated gadget interior with its two external attachments removed. A maximal core chain can include hub-path vertices or several gadgets. For example, take three bins and one item of size one on each pair, with both incidences at opposite endpoints of each bin path. The core is a pure cycle. Choosing the artificial hub on a bin path gives one chain containing all three gadgets. Each gadget needs \(d\) deletions even after this hub is removed. The chain minimum is at least \(3d\). Replace “every chain” by “every gadget considered between its own two external attachment vertices.” The block lower bound and constant-index cuts prove equality there. The load fraction is at most \(1/2\) and can be made arbitrarily small by increasing \(c\) for fixed \(T\).

## 5. COMPUTED — Programs, logs and independent checks

**CORRECT — Frozen files and reproduction, lines 114–128.** All seven entries matched `SHA256SUMS`. I reran all five README commands with Python bytecode writing disabled. All five summary lines matched `logs/verify1022.log`, lines 2, 4, 6, 8 and 11. The control printed 99 individual mismatch lines, as indicated by the log's suppression note.

| Run | Cases | Yes / no | Cyclic no / yes | Largest graph | Disagreements |
|---|---:|---:|---:|---:|---:|
| Seed 1 | 400 | 127 / 273 | 4 / 12 | 2,702 | 0 |
| Seed 2 | 150 | 43 / 107 | 11 / 2 | 31,346 | 0 |
| Seed 3 | 300 | 128 / 172 | 172 / 128 | 9,860 | 0 |
| Seed 3 control | 300 | 128 / 172 | 172 / 128 | 436 | 99 |

The 850 ordinary tests gave 298 yes-instances at \(k\), 544 no-instances at \(k+1\), and eight at \(k+2\). In the control, 29 yes-instances stayed at budget, 98 exceeded it by one, and one exceeded it by two. All 172 no-instances still failed. The independent solver comparison reproduced 3,000 graphs, 1,270 cyclic, zero disagreements, for \(1\le n\le13\) and \(1\le c\le6\).

### PROVED — Program logic within the tested graph class

- **CORRECT — `verify1022.py` lines 12–55, 165–185 and 204–214.** The row generator checks strictness and the count before applying the control. The builder expands all weights, uses disjoint incidences, and charges the retained rows. The source test enumerates every allowed assignment. The simplicity, degree and cycle-rank assertions implement the stated tests.
- **CORRECT — `verify1022.py` lines 58–85 and 87–163.** The rooted-tree recurrence either deletes the root and optimizes children independently, or keeps it and convolves surviving child sizes, allowing a child deletion. On a cycle the first case deletes the initial vertex. The second freezes the surviving prefix at the first deletion and tracks the current terminal run. Requiring a deletion and checking the wrapped sum prevents an intact cycle or an oversized component. The solver permits every vertex deletion, including hub deletions.
- **CORRECT — `solver_check.py` lines 8–21 and `xp.py` lines 15–32.** The exhaustive comparator checks each surviving connected component by its edge count and order, trying deletions in increasing cardinality. The generator produces connected trees and unicyclic graphs. The comment about splitting components at `solver_check.py` line 15 describes an operation the code never performs.
- **CORRECT — Control, lines 126–128 and `verify1022.py` lines 23, 44, 189, 195–198.** Dropping all intermediate rows skips the unit-step property. For example, \(S=\{0,1,2\}\), \(c=6\) gives \(A=(0,1,2,7)\), \(B=(0,5,6,7)\). The constant middle cut has a gap of \(7-2+5=10>6\). Thus the control can lose a required split. The lower bound still applies to the two retained blocks.

### Sampling and interpretation

**GAP — Lines 119 and 128.** “All item sizes and pairs random” omits the restricted pair shapes and rejection of totals indivisible by \(b\). `verify1022.py` lines 191–203 choose from a fixed list of shapes. In cyclic mode every cycle edge is used before extra random items are generated. Line 208 is a no-op. The operative solver guard is the core-degree assertion at line 113. The triangle and 4-cycle restriction comes from the generator and bin range. The solver accepts longer simple cycles with attached trees. Deleting hubs is possible in the optimization on forest instances too. The observed \(k+1,k+2\) range should be expressly scoped to the ordinary sample.

### Independent finite checks

**CORRECT — ANS-1022 lines 310–311 and report line 128.** I independently constructed the boundary rows, summed actual spine weights between candidate deletions, and propagated reachable endpoint loads. I also minimized deletions on the weighted spine by tracking the weight of the final surviving run after each vertex.

- For \(1\le T\le9\), every \(S\subseteq\{0,\ldots,T\}\) containing both endpoints and \(2T\le c\le2T+3\), all **2,044** minima were \(d\). All **38,908** endpoint pairs summed over cases matched the local relation.
- For \(b=2,3,4\), one through four items, sizes one through three, all multisets of size/eligible-pair types with divisible total, at \(c=2M+1\), exhaustive assignments and composed load tests agreed on **2,142** cases. The respective case counts were \(18,240,1,884\), with \(13,87,198\) yes-instances, totaling **298**.
- For Section 4.1 I separately enumerated all cross-colour edge sets with two vertices per colour for \(h=2,3\). The encoded conserved choices and direct clique enumeration agreed on all **16** and **4,096** graphs, with **15** and **2,397** yes-instances respectively. This checked the colour and pair equations. The conversion to actual hub graphs in Section 4.1 was checked by proof.

## 6. Source and earlier-work check

**CORRECT — Lines 9, 13, 25 and 101.** The main source explicitly gives the rational threshold in the input on p. 4. Its remark after Theorem 2.10 on p. 10 distinguishes the FPT case above one from the unresolved case below one. Its conclusion on p. 14 explicitly leaves feedback edge number open for vertex deletion. Appendix A.2, p. 23, gives the bounded-tree reformulation. The second quotation on line 13 abbreviates the full problem name to “BDVD” inside quotation marks. Use a paraphrase or mark the abbreviation as editorial. [Raupach et al., arXiv:2606.26012v1](https://arxiv.org/pdf/2606.26012v1)

**GAP — Line 13, follow-up quotation.** The web reader could not retrieve the versioned PDF or HTML of the follow-up. I could not independently verify the exact wording of its conclusion or its formal input statement. The main source directly supports the open-question attribution. The reduction uses no theorem from the follow-up. [Miclăuş, Popa and Popa, arXiv:2610.20395v1](https://arxiv.org/abs/2610.20395v1)

**CORRECT — Line 132, related results.** The edge-deletion hardness even includes the deletion budget in the combined parameter. Hanaka et al. state the semi-weighted component-order hardness for feedback edge number plus maximum degree and use cliques and subset sums in that construction. Those cliques obstruct direct use under the forest requirement. [Bazgan et al., §4](https://arxiv.org/pdf/2404.08599) · [Hanaka et al., §4 and Theorem 5](https://arxiv.org/pdf/2402.09971v2)

**COMPUTED — Search scope, lines 9, 21 and 132.** On 2026-12-26 JST I made one plain web search using `"bounded-density vertex deletion" "feedback edge number" W[1] hardness below density one parameterized complexity`. The results included the main paper, the edge-deletion work and the follow-up. I found no resolution of vertex deletion by \(f+k\) in those results. I did not independently reproduce the historical API counts on line 132. This review makes no novelty claim.

**Final disposition.** Both theorems survive review. Restore the local scope of Lemma 1(c), the normalization and chain-accounting details of ANS-1022, and the empty-domain check in Section 4.1. Correct the explanatory claims in Sections 6–7 and qualify the literature statement for \(f+k\).
