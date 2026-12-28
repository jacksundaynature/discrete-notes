# Independent referee report on *An unbounded additive gap between joins and ear decompositions in connected transversal matroids*, version 1

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-281](../papers/transversal-matroid-joins/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed the construction and both bounds and independently checked the 63-element example. No repair was required. Version 1 is dated 27 December 2026. Section 6 records a later search on 28 December 2026. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `1d8c0f8e660b61be5bb80c0ad96b00a96aab978bd386d1ca600441366fe1c010`.

CORRECT

## Results

**PROVED — CORRECT.** For every integer \(b\ge 1\), the presentation in `paper.md` gives a connected transversal matroid with
\[
|E|=24b+39,\qquad r=12b+18,\qquad
\mu=5b+9,\qquad \eta=6b+9.
\]
The additive gap is exactly \(b\). This answers the equality question in the negative. I found no mathematical gap in the proof.

**COMPUTED — CORRECT.** For \(b=1\), my independent matching and circuit computations reproduce the reported upper bounds, subset minima, circuit counts, minimum weights and rejected controls. I also ran the release checks on a copy in my working folder. All six checksums passed, and both programs reproduced the saved output.

**OPEN — CORRECT as scoped in the paper.** The family forces any universal upper bound on \(\eta/\mu\) to be at least \(6/5\). The argument leaves absolute comparison on the whole class and the smallest counterexample undetermined. [Bai, Bérczi and Nalam, §6, item 3](https://arxiv.org/pdf/2608.01059v1#page=32)

## Proof and source review

### 1. Question, definitions and consequences — CORRECT, PROVED

`paper.md:9–20,135`. I read the versioned PDF. The quotation at line 9 agrees with the equality question in Section 6, item 3, printed p. 30, PDF p. 32. The following question concerns comparison by an absolute constant. The source defines a join by the half-circuit inequality, takes \(\mu\) to be its maximum cardinality, and sets \(\eta=(r+\varphi)/2\), where \(\varphi\) minimizes the number of even lobes. Conditions (E1)–(E3) apply from the second circuit onward. Minimality is by proper inclusion of the new part among circuits meeting the old set and introducing at least one element. The first lobe is the entire first circuit. These are precisely the conventions used in the proof. [Source, printed p. 2](https://arxiv.org/pdf/2608.01059v1#page=4) · [Printed pp. 6–7](https://arxiv.org/pdf/2608.01059v1#page=8) · [Printed p. 30](https://arxiv.org/pdf/2608.01059v1#page=32)

The formulas give \(\eta-\mu=b\) and
\[
\frac{\eta}{\mu}=\frac{6b+9}{5b+9}
=\frac65-\frac{9}{5(5b+9)}.
\]
Thus every proposed upper bound strictly below \(6/5\) fails for sufficiently large \(b\). The title and theorem have the same scope. There is no separate abstract.

### 2. Presentation, rank and connectedness — CORRECT, PROVED

`paper.md:24–40`. Put \(h=4b+6\). Block \(i\) has three slots \(V_i=\{(i,1),(i,2),(i,3)\}\). Its local elements are the three singletons \(s_{i,j}\) on slot \((i,j)\) and the three pairs \(p_{i,j}\) on the other two slots of \(V_i\). Global \(x_j\) has all \(h\) slots of label \(j\). Matchability into distinct slots defines a transversal matroid. The \(3h\) singletons fill all \(3h\) slots, so the rank is \(3h=12b+18\). The ground set has \(6h+3=24b+39\) elements.

Within one block write \(e_{uv}\) for the pair with slots \(u,v\). The three elements \(s_u,e_{uv},s_v\) have just two available slots and every two match. These circuits put the entire block in one component. For each \(j\),
\[
F_j=\{x_j\}\cup\{s_{i,j}:1\le i\le h\}
\]
has \(h+1\) elements on \(h\) slots. Deleting \(x_j\) leaves the singletons, and deleting a singleton lets \(x_j\) take its slot. Hence \(F_j\) is a circuit. The \(F_j\) connect every block and include all globals. Any direct sum partition must keep each circuit in one part, forcing a single part.

### 3. Ear decomposition and minimality — CORRECT, PROVED

`paper.md:42–50`. Start with \(F_1\), of odd size \(h+1\). In each block use
\[
C=\{s_1,e_{13},e_{32},s_2\}.
\]
It has four elements on three slots. Deleting \(s_1\) allows \(e_{13},e_{32},s_2\) to use \(1,3,2\). Deleting \(s_2\) allows \(s_1,e_{13},e_{32}\) to use \(1,3,2\). Deleting either pair leaves the two singletons on \(1,2\) and the remaining pair on \(3\). Thus \(C\) is a circuit.

Let \(D\) be the covered set just before this step, with \(f\) finished blocks. In each finished block take \(s_1,s_2,p_1\) and elsewhere take \(s_1\). They match to \(h+2f\) slots, precisely the union of slots available to \(D\), since \(x_1\) uses only label 1. This proves the claimed basis property even with the global element present.

The new part is \(P=\{e_{13},e_{32},s_2\}\). The respective pairs
\[
(e_{13},e_{32}),\quad(e_{13},s_2),\quad(e_{32},s_2)
\]
can use \((3,2),(3,2),(3,2)\) in the current block. Both slots are free in the displayed basis matching. Every proper subset \(A\subsetneq P\) therefore satisfies
\[
r(D\cup A)=r(D)+|A|.
\]
If a circuit had nonempty new part \(A\subsetneq P\), any \(a\in A\) would lie in the closure of \(D\cup(A\setminus\{a\})\), contradicting this equality. This proves (E3) against all competing circuits, including ones using old elements from other blocks.

After the \(h\) steps, the old set contains a full basis \(B\). For each uncovered \(e\), the dependent set \(B\cup\{e\}\) contains a circuit through \(e\) by independence of \(B\). It meets \(B\) because every element has a slot. Its singleton new part is minimal. There are
\[
6h+3-(h+1)-3h=2h+2
\]
such steps. All lobes are odd, so \(\varphi=0\) and \(\eta=3h/2=6b+9\).

### 4. Local restrictions and circuits through a global — CORRECT, PROVED

`paper.md:54–64`. Write \(w(S)=|S|-2|J\cap S|\). A join contains no circuit, hence is independent. The six local supports are distinct and nonempty, and any two have union of size at least two, so every local pair of elements is independent. If three local elements were selected they would form a basis of that block. Those three and any fourth local element contain a circuit. It must use the fourth element and at least two of the three selected elements. Its weight is negative. This also covers the possibility that the four-element set itself contains a triangle.

Fix \(j\). In block \(i\), let \(Q_i\) be independent and form a circuit with a fresh element supported only on \((i,j)\). No matching of \(Q_i\) leaves \((i,j)\) free. After deletion of any member of \(Q_i\), there is such a matching. Thus
\[
\{x_j\}\cup\bigcup_i Q_i
\]
is dependent, and each single deletion restores matchability. For a local deletion use its block for \(x_j\) and match the other blocks independently. For deletion of \(x_j\) use the independent local sets.

For the path construction, the last singleton occupies the terminal vertex, forcing each preceding edge toward the start. Deleting the singleton allows the edges to use their ends farther from the start. Deleting an edge splits the path into disjoint segments. Orient the first away from the start and the second away from the terminal, keeping the terminal singleton. This frees the start, including when one segment is trivial. A length-zero path gives a singleton parallel to the temporary element. For the three pairs a cyclic orientation fills the three slots. After deleting an edge, orient the remaining tree away from \(j\), including when \(j\) is its middle vertex. These constructions meet all the local circuit requirements.

### 5. Exhaustion of selections and upper bound — CORRECT, PROVED

`paper.md:66–84`. For each block the following are available weights for the three choices of root, up to permutation.

| Selected local elements | Choices | Weights |
|---|---|---|
| None | Three singleton paths | \(1,1,1\) |
| One singleton | Three singleton paths | \(-1,1,1\) |
| One pair \(e_{uv}\) | Traverse it from either end to the opposite singleton, use the remaining singleton at the third root | \(0,0,1\) |
| Two pairs | All three pairs at each root | \(-1,-1,-1\) |
| \(s_u,e_{vw}\) with \(u,v,w\) distinct | Paths \(u\), \(v,w,u\), \(w,v,u\) ending with \(s_u\) | \(-1,-1,-1\) |

Two singletons or a singleton and an incident pair select two members of a triangle, violating the join inequality. This exhausts the possibilities. The choices for different roots may overlap because each root gives a separate circuit inequality.

For \(c,a,d\) blocks with \(0,1,2\) selections and \(t\) selected globals, summation gives
\[
0\le 3-2t+3c+a-3d=3-2t+h+2c-4d.
\]
Since \(|J|=a+2d+t=h+d-c+t\), it follows that
\[
4|J|\le 5h+3+2t-2c\le 5h+9=20b+39.
\]
The floor of \((20b+39)/4\) is \(5b+9\). No assumption about which globals are selected enters this last step.

### 6. Construction attaining the bound — CORRECT, PROVED

`paper.md:88–109`. Select all three globals and \(p_{i,1},p_{i,2}\) in the first \(b\) blocks. The remaining \(h-b=3(b+2)\) blocks split into three groups of \(b+2\). In group \(j\) select only \(p_{i,j}\). The size is \(3+2b+3(b+2)=5b+9\).

For every circuit \(C\), Hall's theorem and minimality force the entire circuit to be deficient. A matching after deleting one member gives the reverse bound \(|N(C)|\ge |C|-1\), so equality holds. A circuit without globals is confined to one block since matchings in separate blocks combine. With two selected pairs its neighborhood contains all three slots, hence it has size at least four. With one selected element its size is at least two because there are no loops. Both cases obey the join inequality.

For a circuit with global label set \(G\), let \(g=|G|\) and \(k_i\) be its number of selected local elements in block \(i\). Every global in the circuit is selected. Define \(\Delta_i=|N(C)\cap V_i|-2k_i\). In a double-selection block the possibilities \(k_i=0,1,2\) give lower bounds \(0,0,-1\), respectively. In a group block the lower bound is zero. If its group label \(j\) belongs to \(G\), then \(x_j\) supplies a slot when \(k_i=0\), and when \(k_i=1\) it supplies the missing slot of \(p_{i,j}\). Either way \(\Delta_i\ge1\). Exactly \(g(b+2)\) group blocks have such a label. Consequently
\[
|C|-2|J\cap C|
=1+\sum_i\Delta_i-2g
\ge 1-b+g(b+2)-2g
=1+(g-1)b.
\]
For \(g=1,2,3\) the bounds are \(1,1+b,1+2b\). This covers all global subsets, including the boundary \(b=1\), and proves the theorem independently of the finite checks.

### 7. Source discussion — CORRECT, PROVED

`paper.md:133–135`. The cited paper gives a cographic example in Proposition 3.1 and a connected paving example in Proposition 3.3. The statement about class assumptions is valid. For instance, \(M(K_4)\) is cographic by plane duality and is paving since it is simple of rank three. In a transversal presentation each triangle would have exactly two neighboring slots by the circuit identity above. Distinct triangles have different slot pairs because their union has rank three. Each edge belongs to two triangles, so its nonempty support lies in the intersection of two different two-slot sets and is a singleton. Three such singletons on the two slots of a triangle force a parallel pair, contradicting simplicity. Thus membership in either class alone does not imply transversality. [Source, §3.1](https://arxiv.org/pdf/2608.01059v1#page=10) · [Source, §3.2](https://arxiv.org/pdf/2608.01059v1#page=11)

## Independent finite checks

### 8. Matching, profiles and subset minima — CORRECT, COMPUTED

`paper.md:113–115`, `programs/matching.py:4–123`, `output/matching.txt:1–6`. I used a separate Python program, `referee.py`, with a depth-first augmenting matching routine. I encoded local slot sets by \(1,2,4,6,5,3\) in the order \(s_1,s_2,s_3,p_1,p_2,p_3\), shifted by three bits per block. I tested dependence and every single deletion for circuit membership, keeping repeated supports as distinct elements.

For \(b=1,2,3,4\) I verified a full matching, the first circuit, each four-element circuit, extension of the covered basis by every proper subset of each three-element lobe, and every remaining fundamental circuit. The counts were as follows.

| \(b\) | Elements | Rank | Singleton lobes | Proposed join size |
|---:|---:|---:|---:|---:|
| 1 | 63 | 30 | 22 | 14 |
| 2 | 87 | 42 | 30 | 19 |
| 3 | 111 | 54 | 38 | 24 |
| 4 | 135 | 66 | 46 | 29 |

Enumerating all 64 local subsets produced three triangles and six four-element circuits, 13 locally admissible selections, and six choices of \(Q\) for each root. The eight distinct profiles, with the local selection size first, were
\[
(0,1,1,1),\quad
(1,\text{permutation of }(-1,0,0)),\quad
(1,\text{permutation of }(1,0,0)),\quad
(2,-1,-1,-1).
\]
The last profile occurs six times, each other profile once. The one-singleton minimum profile improves two of the particular costs used on line 69. The proof needs only the stated upper bound.

I enumerated multisets of ten profiles and all global choices. A selected global requires local weight sum at least \(1\), and an unselected one requires at least \(-1\). The maximum total sizes subject to these necessary tests were \(13,13,14,14\) for \(t=0,1,2,3\). The release program's condition that at least \(t\) coordinates reach \(1\) and all reach \(-1\) is equivalent to the existence of a choice of \(t\) labels for this test.

For the specified groups \(\{2,5,8\},\{3,6,9\},\{4,7,10\}\), I minimized \(|N(Y)|-2|Y|\) by independently trying every subset of the selected locals in each block with the global slots already present, summing the minima and subtracting \(2g\). The results for the three singleton sets, three doubletons and full triple were \(0,0,0\), \(1,1,1\) and \(2\), respectively. For \(Y=C\cap J\) this yields \(|C|-2|Y|\ge 1+|N(Y)|-2|Y|\ge g\). The local admissibility test covers the remaining circuits.

The rank test in `matching.py:49–56` is exact here. If a proper subset of the new part fails to increase rank fully, adjoining it to a basis of the old set produces a dependent set. Both the old basis and the proper subset are independent, so a circuit crosses between them. Conversely, such a circuit forces a rank shortfall on its new part. The implementation checks every proper subset, including the empty one.

### 9. Circuit enumeration and minimum weights — CORRECT, PROVED and COMPUTED

`paper.md:117–123`, `programs/circuits.py:9–106`, `output/circuits.txt:1–10`. For given local parts \(I_i\) and global set \(G\ne\varnothing\), the minimum Hall slack over subsets with global set \(T\subseteq G\) is
\[
\sum_i d_i(T)-|T|.
\]
The minima separate because the blocks have disjoint slots and the local subsets vary independently. Every proper \(T\) requires a nonnegative result. For \(T=G\), the full set must have slack \(-1\), and any other minimizer would be a deficient proper subset. This is equivalent to each local minimum being attained uniquely at \(I_i\) and their sum being \(g-1\). Conversely, these conditions make every proper subset have nonnegative slack by integrality, while the full set is deficient. Hall's theorem then gives exactly a circuit.

Local independence makes the increments nonnegative. Capping at three preserves each proper-set comparison and distinguishes every possible target \(g-1\le2\) from larger sums. In `circuits.py:45–69`, the full mask is first, and pruning at a full-mask sum of at least \(g\) is sound. For equal states, future options depend only on the state and the next block. Counts add and minimum weights propagate by addition and minimization. Each local subset is counted individually, and the globals are charged once. The one-block test also handles a mask with zero circuits.

My independent count used matchings after deletions. For a local subset \(I\), I computed the family of label sets that can be assigned in the block together with \(I\), using one distinct temporary element for each label. For two disjoint collections of blocks with feasible families \(A,B\), the combined family is
\[
A*B=\{a\cup b:a\in A,\ b\in B,\ a\cap b=\varnothing\}.
\]
This follows by partitioning the assigned globals by the blocks receiving them. Along with the ordinary family I kept the families after each possible single local deletion. On merging, a deletion lies on one side, so the new deletion families are \(A'*B\) and \(A*B'\). I discarded supersets among these families because the test requires \(G\) to belong to every family and the merge is monotone. A deletion family equal to the ordinary family rules out a circuit under every extension.

At the end I required \(G\) to be infeasible, every one-global deletion to be feasible, and \(G\) to be feasible after every local deletion. These are exactly the single-deletion circuit tests. I accumulated counts and minimum weights for both the proposed join and the enlarged candidate. Direct enumeration of all \(2^{6h}\) local subsets for each of seven nonempty masks agreed with these counts for \(h=1,2\). For \(h=10\) I obtained the following results. Each row counts circuits with exactly the indicated globals.

| Global labels | Circuits | Minimum weight | Minimum after adding \(p_{2,2}\) |
|---|---:|---:|---:|
| None | 90 | 0 | 0 |
| \(\{1\}\) | 60,466,176 | 1 | −1 |
| \(\{2\}\) | 60,466,176 | 1 | 0 |
| \(\{3\}\) | 60,466,176 | 1 | 0 |
| \(\{1,2\}\) | 47,158,953,820 | 2 | 0 |
| \(\{1,3\}\) | 47,158,953,820 | 2 | 0 |
| \(\{2,3\}\) | 47,158,953,820 | 2 | 1 |
| \(\{1,2,3\}\) | 10,358,999,799,885 | 3 | 1 |

The local row follows from ten copies of the nine local circuits. Its minimum stays zero since the extra pair gives a second selected pair in block 2, and two distinct pairs require a circuit of size at least four. A triangle containing one selected pair attains zero.

### 10. Negative controls — CORRECT, PROVED and COMPUTED

`paper.md:125–131`, `programs/matching.py:70–75,124–136`, `programs/circuits.py:88–92`. For the enlarged candidate take \(x_1\), all three pairs in each of blocks 1 and 2, \(s_1\) in blocks 5 and 8, \(p_2,s_3\) in blocks 3, 6 and 9, and \(p_3,s_2\) in blocks 4, 7 and 10. The latter two types are paths from 1 to 3 and from 1 to 2 with terminal singleton. Together with the cycles and length-zero paths they give the circuit proved in Section 3. Its size is \(1+6+2+6+6=21\). The enlarged selection meets it in \(1+4+0+3+3=11\) elements. My matching test confirmed the circuit and weights \(1\) before and \(-1\) after the addition.

Immediately after the first block's four-element ear, its covered elements are \(s_1,p_2,p_1,s_2\). The proposed circuit \(s_1,p_3,p_1,s_3\) introduces \(p_3,s_3\). It is a path with endpoint singletons on \(1,2,3\), so deleting any one element restores a matching. The triangle \(s_2,p_1,s_3\) meets the old set and introduces only \(s_3\). Both circuit tests passed independently. The proposed ear violates (E3).

### 11. Reproduction and documentation — CORRECT, COMPUTED

`README.md:1–17`, `run_checks.sh:1–10`, `SHA256SUMS:1–6`. I copied the release into the assigned working folder and ran `sh run_checks.sh`. All six checksum entries passed, both stdout comparisons succeeded, and the script exited with status zero. The runner creates its temporary directory relative to the release, which is why I used a copy. The proof for arbitrary \(b\) uses no computational assumption.

## What failed

- **COMPUTED.** The two intended controls failed as claimed. The enlarged set violates a circuit inequality by one, and the proposed ear has a strictly smaller admissible new part.
- **COMPUTED.** My first independent run tried to take a minimum over an empty circuit family for \(h=1\), \(G=\{1,2,3\}\). I corrected the reporting code to record count zero and no minimum, then reran the full check. Direct enumeration confirmed zero. In that block the three globals fill all slots, and adding any local element gives a dependent proper subset using that element and just the globals on its support.
- **COMPUTED.** The environment denied the `nice -n 15` priority adjustment. The lightweight checks ran to completion with the warning. I did not retry the priority change by another route.
- **PROVED — editorial discrepancy.** `paper.md:3,137,141` and `README.md:3` date version 1 to 27 December 2026, while line 137 describes a search on 28 December 2026 JST. The version history gives no entry for the later text. Align the version date and change log with the search paragraph or identify it as a later update. This does not affect the theorem.

## What I did not check

**OPEN.** I did not determine the smallest counterexample or resolve absolute comparison. I did not independently reproduce the search history in `paper.md:137`, audit the authorship and human-review statements at line 5, or reprove the source paper's other theorems. I checked the cited definitions, question and locations of the two examples against the versioned PDF. I did not test every advertised Python or shell version, formally verify the programs, or directly enumerate all \(2^{63}\) subsets. The ten-block circuit counts use the deletion-based computation described above.
