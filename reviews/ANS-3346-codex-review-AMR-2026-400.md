# Referee report on *Four terminal splits for the subcubic path TSP bound*, version 1

> *Editorial note (2026-12-30, added at publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of version 1 of [AMR-2026-400](../papers/subcubic-path-tsp/paper.md) in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer reproduced the walk-length distribution on all 6,521 labelled instances and the 36 rooted costs. No proof repair was required. The publication edits received no further referee review. The referee’s own check programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading replaces the original heading. This note and any missing final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `19c73a1915223f40658ff74ed84cf0afaffd4d48fb97b1c5053ed3befa6f9091`.

CORRECT

**PROVED — CORRECT.** The split proposition holds for every nonadjacent pair of degree-three terminals, in both residue classes. At least four choices work when deleting the terminals leaves one or two components, and at least six work when it leaves three. The resulting walk bound answers Hwang’s exceptional-case question affirmatively. The proof relies on Wigal, Yoo and Yu’s corrected Theorem 2.4, version 2.

**COMPUTED — CORRECT.** My independent enumeration reproduced all seven rows of the table, covering 6,521 labelled instances and 58,689 splits. It also reproduced the four example optima and all 36 example rooted costs. Both release programs reproduced their saved outputs.

## 1. PROVED — CORRECT. Statement, source and sharpness

**`paper.md`, lines 9–24, 49–57, 134, 140–142.** Hwang’s Theorem 1 uses simple 2-vertex-connected subcubic graphs, distinct terminals, and walks that may revisit vertices and edges. The exception requires all three conditions: nonadjacency, two degree-three terminals, and \(n+n_2(G)\equiv2\pmod4\). Section 5 asks whether the bound with the final subtraction of one holds in this case and identifies a suitable split of deficit at most \(-3/2\) as sufficient. Section 3.3 allows coincident neighbors across terminals and gives exactly the two independent choices of one incidence out of three. The paper matches these definitions and proves the stronger quantifier in its abstract. [Hwang, version 2, Theorem 1, §3.3 and §5](https://arxiv.org/html/2608.11038v2)

The floor identity follows from \(n\in\mathbb Z\) and \(n+w(G)=(5n+n_2(G))/4\). In \(K_{3,3}\) with parts \(\{s,t,w\}\) and \(\{a,b,c\}\), the terminals are nonadjacent and cubic, and \(n+n_2=6\). Five traversals would require six distinct successive vertices, with endpoints in opposite parts by alternation. The walk \(s,a,w,b,s,c,t\) uses six edges and visits every vertex. The bound is \(6-1+\lfloor6/4\rfloor=6\). This proves the stated sharpness.

## 2. PROVED — CORRECT. Corrected equality cases and cycle test

**Lines 28–45.** The subtraction of two in \(r\) agrees with the source’s rooted excess. Theorem 2.4 assumes 2-edge-connectivity, maximum degree at most three, and simplicity after deleting the root. The paper correctly weakens the equality conditions in (T1) and all four alternatives in (T3) to necessary conditions. In particular, (T3)(a) includes a rooted \(K_4\)-chain. Hwang’s remark after Theorem 5 explains the earlier omission. [Wigal, Yoo and Yu, version 2, §2 and Theorem 2.4](https://arxiv.org/pdf/2112.06278v2#page=7) · [Hwang, §3.1](https://arxiv.org/html/2608.11038v2#S3.SS1)

Here is my verification of the lemma. Adding \(e\) to the 2-connected \(J-e\) preserves 2-connectivity. Simplicity rules out a loop and a parallel root. A two-edge cut through \(e\) would give a bridge in \(J-e\). In a rooted theta-chain, both nontrivial chains have nonempty interiors, and deleting \(u,v\) leaves no edge between those interiors. This contradicts connectivity of \(D\).

In a rooted \(K_4\)-chain the four arms, the pole edge and the root exhaust the graph. Each chain endpoint has degree one in its chain, and each end edge is a bridge of that chain. The poles and root ends have degree three. Hence \(p\) is internal to the arm starting with \(up\), and its other neighbor \(x\) is internal to that arm or is its far pole. The corresponding statement holds for \(q,y\) on a different arm. If \(x\) is internal, deleting \(u\) leaves its arm attached to the rest only by the last edge at the pole. That edge separates \(x\) from \(y\) in \(D\). The argument also applies if \(y\) is internal. If both are poles, they are distinct by hypothesis, and the pole edge is their only connection after \(u,v\) are deleted. In every case a bridge separates them, precluding a common cycle.

Every vertex of \(J\) has degree two or three. The degree sum makes the number of cubic vertices even, so \(w(J)\in\frac12\mathbb Z\). Since \(r\) is integral, (T1) and the exclusions of \(-1/2\) and \(-1\) imply \(\delta\le-3/2\).

## 3. PROVED — CORRECT. Construction and number of splits

**Lines 49–59.** Splitting a cubic vertex into adjacent vertices with a \(2+1\) distribution preserves connectivity after each vertex deletion. Deleting either replacement leaves its mate attached to the connected original graph minus the terminal. For any other deletion, contracting the split edge gives the connected original deletion and preserves the component count. Subdivision preserves 2-connectivity because the subdivided edge was a nonbridge, and deleting an old endpoint leaves the new vertex attached to the surviving endpoint. Both operations can therefore be repeated. Shared neighbors cause no parallel edges because the replacement sets are disjoint.

The two replacements add four vertices and two degree-two vertices in total after adding \(uv\). Thus \(w(J)=w(G)+3/2\), and \(\delta\le-3/2\) is equivalent to \(r\le w(G)\). Every component of \(G-\{s,t\}\) has an edge to both terminals by connectivity after deleting either one. There are at most three components.

### One or two components

**Lines 61–67.** Two internally disjoint \(s\)-\(t\) paths that together meet every component give a cycle through \(x,y\) when their four end incidences are paired. Nonadjacency ensures both paths have interiors. All components then attach to the cycle, and \(p,q\) are leaves in \(D\).

With two components each terminal has distribution \(2+1\). Retaining one edge into each component gives two choices independently at each terminal. Connectivity supplies the path within each component, including a single vertex for coincident attachments. This gives four splits.

With one component, Menger’s theorem supplies the initial two paths. Let \(P,Q\) be their interiors and \(a,b\) the unused neighbors. A shortest link from \(a\) to \(P\cup Q\) has no earlier vertex in that union. Replacing the prefix on the path hit by this link changes the singleton at \(s\) alone. The reverse operation from \(b\) changes the singleton at \(t\) alone. A zero-length link works as well.

For a fourth split, both previously unused incidences must be used. Disjoint links hitting different paths permit simultaneous replacements. Links hitting the same path give a connected union with that path containing an \(a\)-\(b\) path disjoint from the untouched path. For intersecting links hitting different paths, every intersection lies outside \(P\cup Q\), because the two hits are distinct and each link meets the union only at its hit. Prefixes up to an intersection thus contain an \(a\)-\(b\) path avoiding both interiors. In these last two cases use \(sa\), that path, and \(bt\) alongside an untouched original path. If \(a=b\), use \(s,a,t\) alongside an original path avoiding \(a\), which exists by disjointness. The four choices differ according to whether each original unused incidence is now paired. This proves distinctness even when neighbor labels overlap.

### Three components

**Lines 69–84.** Each component has exactly one incidence at each terminal. A singleton contributes \(w_i=1/2\) and zero residual cost. In a larger component coincident attachments would disconnect its remaining vertices from the terminals upon deletion of the attachment. Every bridge separates the two attachments, since the side containing neither would otherwise be separated by that bridge in \(G\).

Adding the marked edge between distinct attachments therefore puts every old bridge on a cycle and lies on a cycle itself. The augmented graph is connected, bridgeless and subcubic, with the original degrees on the component. Removing the marked edge leaves a simple graph. This includes the two-vertex case where the augmentation is a digon. By (T1), removing the marked edge from the root cycle gives an attachment-to-attachment path and residual cost at most \(w_i-1/2\).

For singleton choices in components 1 and 2 respectively, traverse \(u,C_1,y,C_3,x,C_2,v,u\), using the component paths in the required orientations. The distinct components and gadget vertices make this a simple root cycle. The omitted \(p,q\) contribute two isolates. Since the two cubic terminals contribute \(1/2\) together to the original weight,
\[
r\le 2+\sum_{i=1}^3(w_i-1/2)
=2+w(G)-1/2-3/2=w(G).
\]
There are \(3\cdot2=6\) ordered choices. This completes the proposition for every residue.

## 4. PROVED — CORRECT. Walk accounting and remaining terminal types

**Lines 86–98.** Deleting the root from a cover with \(c\) cycles and \(i\) isolates leaves \(|V(J)|-i-1\) edges in \(c+i\) components. The quotient of \(J-e\) is connected. Doubling lifts of its spanning-tree edges adds \(2(c+i-1)\) copies and preserves parity. Thus the length is
\[
|V(J)|-i-1+2(c+i-1)=|V(J)|-1+r(J,e).
\]
Each subdivision vertex has positive even degree in this connected multigraph. All its incident copies are internal to its gadget, and different gadgets charge disjoint copies. Contraction deletes at least two copies per split and preserves the summed degree parity in each block. The quotient is connected with odd vertices precisely \(s,t\), so an Euler trail realizes the walk. Two splits give length at most \(n+4-1+w(G)-4=n-1+w(G)\).

For adjacent terminals (T1) gives \(r\le w(G)-1/2\). For nonadjacent terminals with \(h=0,1\) cubic terminals, subdivision adds \(h\) degree-two vertices and the added root promotes \(2-h\) old degree-two terminals. Hence the change in \(n_2\) is \(2h-2\), the order increases by \(2h\), and (T1) gives \(r\le w(G)+h-1\). After contraction the length is at most \(n-1+w(G)+h-1\). Taking floors proves the theorem, including the case \(h=0\). The abstract claims an existence bound, and line 98 correctly limits the algorithmic conclusion.

## 5. COMPUTED — CORRECT. Independent enumeration and controls

**Lines 100–130, `output/results.txt` lines 1–11 and `output/controls.txt` lines 1–4.** I wrote `referee.py` in the assigned working folder. I generated labelled graphs by taking a vertex of maximum positive residual degree and trying every possible subset of its required neighbors among other positive residual degrees, forbidding \(01\). Finishing that vertex fixes its whole remaining neighborhood uniquely. Recursive completion therefore generates each allowed graph exactly once. I tested connectivity after every vertex deletion.

I computed walk length by breadth-first search from \((s,\{s\})\), extending \((v,S)\) to \((j,S\cup\{j\})\) for each neighbor \(j\). The first distance to \((t,V)\) is exact. For each split I enumerated simple \(u\)-\(v\) paths in \(J-e\). For the remaining set \(M\), fix \(z\in M\) and minimize
\[
f(\varnothing)=0,\qquad
f(M)=\min\left(\{1+f(M-\{z\})\}
\cup\{2+f(M-V(C)):z\in V(C),\ V(C)\subseteq M\}\right)
\]
over simple cycles \(C\). Isolating \(z\) or choosing its cycle exhausts the possibilities. Closing the path by the root costs zero in \(r\). I also tested the common-cycle condition by enumerating cycles directly in \(D\).

| \(n\) | Cubic vertices | Graphs | Slack 0 | Slack 1 | Slack 2 |
|---:|---:|---:|---:|---:|---:|
| 4 | 2 | 0 | 0 | 0 | 0 |
| 5 | 4 | 1 | 1 | 0 | 0 |
| 6 | 2 | 12 | 12 | 0 | 0 |
| 6 | 6 | 28 | 4 | 24 | 0 |
| 7 | 4 | 204 | 18 | 186 | 0 |
| 8 | 2 | 1,200 | 0 | 1,200 | 0 |
| 8 | 6 | 5,076 | 36 | 3,360 | 1,680 |

All qualifying splits passed \(4r\le n+n_2(G)\). All 1,230 three-component instances had six qualifying choices. In the last row, the frequencies for \(4,6,8,9\) qualifying choices were respectively \(1,728,828,2,160,360\).

The following matrices give \(r\) in the stated singleton orders.

- **\(K_{3,3}\)** with parts \(\{s,t,w\},\{a,b,c\}\), order \(a,b,c\) on both sides. Every entry is \(1\), and \(\mathrm{OPT}=6\).
- **\(K_{2,3}\)** with parts \(\{s,t\},\{a,b,c\}\), same order. Every entry is \(2\), and \(\mathrm{OPT}=6\). Alternation forces at least three visits to the other part, and \(s,a,s,b,s,c,t\) attains six.
- **Hwang Appendix A.** On \(s,t,x,y,z_1,z_2,a,b,c,a',b',c'\), take edges \(sa,sb,sc,ax,bx,xz_1,z_1z_2,z_1y,ya',yb',a't,b't,tc',c'z_2,cz_2\). Rows \(a,b,c\) and columns \(a',b',c'\) give
  \[
  \begin{pmatrix}3&3&3\\3&3&3\\3&3&5\end{pmatrix},
  \qquad \mathrm{OPT}=14.
  \]
  In the last split the original connected interior is still attached to both paired vertices, yet \(5>\lfloor18/4\rfloor=4\). This verifies the failure of connectivity alone. [Hwang, Appendix A](https://arxiv.org/html/2608.11038v2#A1)
- **Mixed example.** On \(s,t,a,b,c,d,e,f,g,h,i\), take edges \(sa,ta,sb,tc,bc,cd,db,se,tf,eg,eh,fg,fh,gi,ih\). Rows \(a,b,e\) and columns \(a,c,f\) give
  \[
  \begin{pmatrix}3&2&2\\2&3&2\\2&2&4\end{pmatrix},
  \qquad \mathrm{OPT}=12.
  \]
  The degree-two vertices are \(a,d,i\), so \(w=14/4\). The last entry fails. A walk attaining 12 is \(s,a,t,c,d,b,s,e,g,i,h,f,t\).

### PROVED — CORRECT. Coverage of the release programs

- **`check.py` lines 31–54, 180–194.** With \(k\) cubic vertices there are \(n+k/2\) edges, six incident to the two nonadjacent terminals. The residual demands therefore sum to six. After the forced double attachments, assigning the required number of single attachments to terminal 0 leaves exactly three total incidences for terminal 1. The degree, deletion and residue tests implement the specified labelling and hypotheses. Order three has no cubic terminal.
- **`check.py` lines 57–112.** The visited-set recurrence allows revisits. Doubling a spanning tree except on its terminal path gives length at most \(2n-3\), within the loop range. The root is preselected, and each other edge is decided once at its lower endpoint. Finishing each vertex at degree zero or two enumerates exactly the rooted covers. The component formula subtracts the root cycle once.
- **`check.py` lines 115–149, 152–177.** The two subdivision leaves cannot lie on a cycle of \(D\). Removing the first paired vertex from a common cycle gives exactly the simple path sought between its two retained neighbors through the second paired vertex. With three components, choosing the same component twice disconnects it in \(D\), so the first branch of the Boolean test cannot add a spurious choice. The examples and the nine-choice loops agree with the paper.
- **`controls.py` lines 5–23, 26–70, 73–89.** Inclusion-exclusion cancels each walk omitting any required internal vertex. For the cover calculation, if a singleton incidence has selection bit \(b\), the corresponding subdivision path has bit \(1-b\) because the root is selected. Odd parity at the old terminal makes the paired degree even, giving a unique extension in both directions. Contracting a used path preserves cycle components, and an unused subdivision vertex contributes one isolate. No cycle contracts to one vertex, since each contracted path is acyclic and its two endpoints have no other direct edge between them. Thus the component charge \(\min(2,\text{order})\) and the final subtraction of two are correct.

**COMPUTED — CORRECT.** All seven SHA-256 entries matched. I ran both programs sequentially with assertions enabled and compared their complete output strings with the saved files. All four lines of `controls.txt` and eleven lines of `results.txt` matched.

## 6. PROVED — CORRECT. Source qualifications

**Lines 98, 134, 140–142.** Hwang’s §3.1 remark explicitly describes the earlier equality-list problem. The corrected theorem contains the rooted \(K_4\)-chain alternative used here. The indexed earlier abstract states the stronger all-pairs formula, and Hwang’s version 2 explicitly asks the exceptional-case question. The report accurately distinguishes the minimum rooted deficit from the algorithmic estimate. [Earlier indexed abstract](https://academ.us/article/2608.11038/) · [Hwang, version 2](https://arxiv.org/html/2608.11038v2) · [Wigal–Yoo–Yu revision note](https://arxiv.org/abs/2112.06278v2)

## What failed and what I did not check

**COMPUTED.** The attempted stronger controls failed as reported. Same-side \(K_{3,3}\) excludes a uniform one-edge improvement. Appendix A and the mixed graph each exclude an arbitrary choice of split. I found no counterexample to the paper’s stated claims.

The sandbox denied the process-priority adjustment on the initial scratch run. That run also encountered a Python 3.9 incompatibility in my scratch code. I replaced `int.bit_count()` with a compatible population count. The independent calculation and release checks completed sequentially. I inspected `run_checks.sh` and ran its hash and comparison checks separately because the wrapper creates a temporary directory in the read-only release folder.

**OPEN — outside this verification.** I relied on the statement of corrected Theorem 2.4 and checked its definitions and applications. I did not independently prove that external theorem, audit the journal edition or Scan algorithm, inspect the full first version of Hwang’s paper, reproduce the search history at line 136, or exhaustively enumerate orders above eight.
