# GEM-057: review of AMR-2026-301, version 1

> *Editorial note (2026-12-28, added on publication).* Google Gemini (model gemini-4-neon-high) reviewed version 1 of [AMR-2026-301](../papers/canonical-join-graphs/paper.md). The reviewer found a counterexample to the walk lemma and a gap in the construction. [Version 2](../papers/canonical-join-graphs/paper.md#changes) repairs both issues. This copy adds a title and this note and replaces three references to the working directory with descriptions. SHA-256 of the original report: `410ec0a1893fab599f3d52fda7418600ac93c997945553caf1d4e23833bff110`.

WRONG

### Claim-by-claim evaluation

#### 1. Comparison with the source question and definitions (Sections 1–2) — **CORRECT**
- **Reason & check:** Checked via web search against Adrien Segovia, *Extremality in semidistributive lattices* (arXiv:2511.18540). Question 5.4 is quoted verbatim ("Let $G$ be the canonical join graph of a semidistributive lattice. Is it true that $G$ can also be obtained as the canonical join graph of an extremal semidistributive lattice?"). The definitions of join- and meet-semidistributivity, $J$ and $M$, extremality ($\ell(L) = |J| = |M|$ where chain length counts steps), downward cover labels, and canonical join graph (1-skeleton of the canonical join complex, joining distinct labels occurring on lower covers of a common element; Definition 2.10) match the source. (Verified directly that in any finite semidistributive lattice, distinct lower covers of $t$ have distinct labels, since two lower covers with the same label $d$ both lie below $\kappa(d)$ while joining to $t \ge d$, and the set of lower-cover labels of $t$ is its canonical join representation.)

#### 2. Section 2 Lemma, necessity — **CORRECT**
- **Reason & check:** Verified every step by hand from the lattice axioms:
  - Existence and maximality of $\kappa(j)$ from meet-semidistributivity, $\kappa(j) \in M$ with unique upper cover $\kappa(j)\vee j$ of downward label $j$, and the inverse bijection with the dual map.
  - Condition (F) for $a \to b \iff a \not\le \kappa(b)$: choosing $z \le a$ minimal in $L$ with $z \not\le \kappa(b)$ forces all $x < z$ below $\kappa(b)$, so $z \in J$, $z_* \le \kappa(b) \le \kappa(z)$, giving $R_z \subseteq R_a$ and $C_z \subseteq C_b$.
  - Simple support as complement of the canonical join graph (even when opposite nonloop arrows occur): distinct lower covers $s,r \lessdot t$ with labels $i,j$ give $i \le r \le \kappa(j)$ and $j \le s \le \kappa(i)$; conversely, $i \le \kappa(j)$ and $j \le \kappa(i)$ make $(i\vee j)\wedge \kappa(i)$ and $(i\vee j)\wedge \kappa(j)$ distinct lower covers of $i\vee j$ with labels $i$ and $j$.
  - Acyclicity of nonloop arrows in the extremal case: a maximum chain $\hat{0}=x_0\lessdot\dots\lessdot x_{|J|}=\hat{1}$ introduces a unique new join-irreducible $j_r$ at step $r$, so $j_{r*} \le x_{r-1} \le \kappa(j_r)$, forcing every nonloop arrow $j_p \to j_r$ to have $r < p$.

#### 3. Section 2 Lemma, sufficiency — **GAP**
- **Reason & check:** Verified the row-union lattice $\mathcal{L}$, distinctness and join-irreducibility of rows (using reflexivity and no opposite nonloop arrows), uniqueness of the minimal escaping row $R_a$ for each cover $S \lessdot T$ (with $a \notin S$ and $R_a$ lying in every $U \le T$ escaping $S$), join-semidistributivity, and meet-semidistributivity via the transposed column-union lattice $\mathcal{L}^{\mathrm{col}}$ and the order-reversing inverse bijections $U \mapsto \bigcup_{i\notin U} C_i$ and $W \mapsto \bigcup_{x\notin W} R_x$.
- **Exact missing step:** In the final paragraph of the sufficiency proof, the claim *"Any element containing that lower cover and $i$ contains $R_i$"* (used to identify $\kappa(R_i)$ as the union of all rows omitting $i$) is stated without proof. It does not follow immediately from the definition of rows, because $i \in R_c$ does not imply $R_i \subseteq R_c$. The missing justification is: if $U \in \mathcal{L}$ contains $(R_i)_*$ and $i$, pick $c$ with $i \in R_c \subseteq U$ (so $c \in C_i$). For any $b \in R_i$, a witness $z$ in (F) for $i \to b$ satisfies $R_z \subseteq R_i$, $C_z \subseteq C_b$, and $b \in R_z$ (since $z \in C_z \subseteq C_b$). If $z \ne i$ then $R_z \subsetneq R_i$, so $b \in R_z \subseteq (R_i)_* \subseteq U$; if $z = i$ then $c \in C_i \subseteq C_b$, so $b \in R_c \subseteq U$. Hence $R_i \subseteq U$. (With this step supplied, the remainder of the sufficiency proof holds.)

#### 4. Section 2, Walk test — **WRONG**
- **Claim:** For every directed walk in a reflexive relation satisfying (F),
  $$a \to b \to c \to d \implies N[a] \cap N[b] \cap N[c] \cap N[d] \ne \varnothing,$$
  with proof: *"A witness for the middle arrow satisfies $a \to z$, $b \to z$, $z \to c$, $z \to d$ by (F) and reflexivity."*
- **Reason & error in proof:** Condition (F) applied to the middle arrow $b \to c$ gives $z$ with $R_z \subseteq R_b$ and $C_z \subseteq C_c$. By reflexivity this implies $b \to z$ and $z \to c$, **not** $a \to z$ (which would need $C_b \subseteq C_z$, neither given nor in the right direction) and **not** $z \to d$ (which would need $R_c \subseteq R_z$). The implication only holds under the extra hypothesis that the **middle** edge $b \to c$ lies in no triangle (which forces $z \in \{b,c\}$, giving $a \to c$ or $b \to d$). It fails even when the outer edges $a \to b$ and $c \to d$ are triangle-free.
- **Counterexample:** Let $V = \{a,b,c,d,z\}$ with all loops and the five nonloop arrows
  $$a \to b,\quad b \to c,\quad c \to d,\quad b \to z,\quad z \to c.$$
  Then:
  - $R_a=\{a,b\},\ C_a=\{a\}$; $R_b=\{b,c,z\},\ C_b=\{a,b\}$; $R_c=\{c,d\},\ C_c=\{b,c,z\}$; $R_d=\{d\},\ C_d=\{c,d\}$; $R_z=\{c,z\},\ C_z=\{b,z\}$.
  - Reflexive, acyclic (topological order $a,b,z,c,d$), hence no opposite nonloop arrows.
  - Satisfies (F): $a\to b$ witnessed by $a$; $b\to c$, $b\to z$, $z\to c$ witnessed by $z$; $c\to d$ witnessed by $d$; loops witnessed by themselves.
  - Checked computationally from the row-union definition: the resulting lattice has $12$ elements, satisfies both semidistributive laws on all $12^3$ triples, and is **extremal** ($|J|=|M|=5$, maximum chain length $5$).
  - For the directed walk $a \to b \to c \to d$, the closed neighborhoods in the simple support are $N[a]=\{a,b\}$, $N[b]=\{a,b,c,z\}$, $N[c]=\{b,c,d,z\}$, $N[d]=\{c,d\}$, so
    $$N[a] \cap N[b] \cap N[c] \cap N[d] = \varnothing.$$
  Note that both outer edges $a \to b$ and $c \to d$ are triangle-free in this counterexample.

#### 5. Section 3, Graph $H_n$ and its semidistributive realization ($n \ge 3$) — **CORRECT**
- **Reason & check:** Verified by hand for all $n \ge 3$ and computationally for $3 \le n \le 10$ from the definitions:
  - Vertex count $4n+18$ and edge count $8n + 2(5+12+2(n-1)) + 1 = 12n+31$ (with no duplicate edges since $n \ge 3$).
  - Properness of the 3-coloring on both copies of the attachment and across the bridge $p_0q_2$ (which exists and connects distinct indices since $n\ge 3$).
  - No opposite nonloop arrows; color-0 vertices are global sources and color-2 vertices are global sinks; all edges of $B$ and all core edges incident to $p_i, q_i$ are witnessed by their source tail or sink head; the remaining three edges $x_i\to y_i$, $y_i\to x_{i+1}$, $x_i\to x_{i+1}$ in each clique are witnessed by $y_i$ since $R_{y_i}=\{y_i,x_{i+1},q_i\}\subseteq R_{x_i}$ and $C_{y_i}=\{y_i,x_i,p_i\}\subseteq C_{x_{i+1}}$.
  - By Section 2 Lemma (with the minor gap in claim 3 filled), $G_n = \overline{H_n}$ is the canonical join graph of a finite semidistributive lattice for all $n \ge 3$.

#### 6. Section 4, Triangle-freeness of $B$ and Mycielski 3-coloring lemma — **CORRECT** (with minor terminological ambiguity)
- **Reason & check:** Verified by hand for all $n \ge 3$ (and computationally for $n=3,4,5$) that every edge of $B$ is triangle-free in $H_n$, because each attachment is triangle-free, $p_0q_2$ connects disjoint attachments, and $N_{\text{core}}(p_0)=\{x_0,y_0,x_1\}$ is disjoint from $N_{\text{core}}(q_2)=\{x_2,y_2\}$ for $n\ge 3$. (Minor ambiguity already noted in the paper's status block: the sentence *"Private vertices have no core neighbors"* means no neighbors among $x_i, y_i$; private vertices are adjacent to terminals $p_i, q_i$.) Verified the Mycielski $M(C_5)$ argument showing that in any proper 3-coloring of an attachment, all terminals have the same color and each sees both other colors among its private neighbors.

#### 7. Section 4, Terminal types and Three cases (exclusion of every acyclic realization) — **WRONG**
- **Reason & check:**
  - In **Terminal types**, the two applications of the walk test ($a\to u\to v\to d$ for adjacent mixed vertices in $B$, and $a\to t\to m\to b$ for a source terminal $t$) happen to have a triangle-free **middle** edge ($u\to v$ and $t\to m$ lie in $B$), so their conclusions hold under the corrected middle-edge-triangle-free criterion, though the text invokes the false general Walk test.
  - In **Three cases**, the entire argument is **invalid** because it relies on the false Walk test (Claim 4) on walks whose **middle edge lies in a triangle**, and falsely asserts *"In the walks below an edge involving a private neighbor $a$ or $b$ is triangle-free, restricting the common witness to its two endpoints"* (in every walk of Cases 2 and 3, the edge involving $a$ or $b$ is an **outer** edge, not the middle edge):
    - **Case 1** ($p$ sources, $q$ sinks): walk $p_{i+1} \to x_{i+1} \to x_i \to q_i$. The middle edge $x_{i+1} \to x_i$ lies in triangles with $p_i$ and $y_i$. Showing $N[p_{i+1}]\cap N[x_{i+1}]\cap N[x_i]\cap N[q_i]=\varnothing$ does not rule out a witness $z \in \{p_i, y_i\}$ for $x_{i+1}\to x_i$.
    - **Case 2** ($p$ mixed, $q$ sinks): walks $a \to p_i \to x_{i+1} \to q_{i+1}$ and $x_{i+2} \to x_{i+1} \to p_i \to b$. The middle edges $p_i \to x_{i+1}$ and $x_{i+1} \to p_i$ lie in triangles with $x_i$ and $y_i$, and the edges to $a, b$ are outer edges. Candidate witnesses $x_i, y_i$ are never excluded.
    - **Case 3** ($p$ sources, $q$ mixed): walks $p_{i-1} \to x_i \to q_i \to b$ and $a \to q_i \to x_i \to x_{i+1}$. The middle edges $x_i \to q_i$ and $q_i \to x_i$ lie in the triangle $\{q_i, x_i, y_i\}$, and the edges to $a, b$ are outer edges. Candidate witness $y_i$ is never excluded.
- **Exact missing steps (how Cases 1–3 can be proved directly from (F)):** For any arrow $u \to v$, any witness $z$ in (F) must lie in $N[u]\cap N[v]$ with $u\to z\to v$, $R_z\subseteq R_u$, $C_z\subseteq C_v$. Checking the non-endpoint core candidates directly:
  - Case 1 ($x_{i+1}\to x_i$): $z=p_i$ fails since $p_i$ is a global source; $z=y_i$ fails since $q_i \in R_{y_i} \setminus R_{x_{i+1}}$ ($y_i\to q_i$, but $x_{i+1}q_i \notin E(H_n)$).
  - Case 2 ($p_i\to x_{i+1}$, then $x_{i+1}\to p_i$): for both arrows, $z \in \{x_i, y_i\}$ fails because $q_i \in R_z$ ($x_i, y_i \to q_i$), whereas neither $p_i$ nor $x_{i+1}$ is adjacent to $q_i$ for $n\ge 3$.
  - Case 3 ($x_i\to q_i$, then $q_i\to x_i$): for $x_i\to q_i$, $z=y_i$ fails because $p_i \in C_{y_i}\setminus C_{q_i}$ ($p_i\to y_i$, $p_iq_i\notin E(H_n)$). For $q_i\to x_i$ assuming $x_i\to x_{i+1}$, $z=y_i$ fails because the edge $y_ix_{i+1}$ must be oriented one way: if $y_i\to x_{i+1}$ then $x_{i+1} \in R_{y_i}\setminus R_{q_i}$; if $x_{i+1}\to y_i$ then $x_{i+1} \in C_{y_i}\setminus C_{x_i}$ (contradicting $x_i\to x_{i+1}$ and no opposite arrows).

#### 8. Section 1, Main Theorem — **GAP** (statement true, proof in paper invalid)
- **Reason & check:** The theorem statement itself is true for every $n \ge 3$ (Section 3 gives a valid semidistributive realization, and the repaired direct-(F) argument in Claim 7 above—independently corroborated by an exact (F)-based backtracking search finding 0 acyclic (F)-orientations for $H_3, H_4, H_5$—excludes every acyclic realization). However, as written in `paper.md`, the proof of the theorem fails because Section 4 relies on the false Walk test (Claim 4) and omits the minor step in Section 2 sufficiency (Claim 3).

#### 9. Section 5, Bullet 1 (Finite checks on relations and $n=3$ lattices) — **CORRECT**
- **Reason & check:** Independently coded from the definitions in a temporary directory. Verified:
  - For $3 \le n \le 10$, the Section 3 orientation of $H_n$ passes (F) and has no opposite nonloop arrows.
  - For $n=3$, the row-union lattice and column-union lattice each have exactly $152{,}461$ elements and $998{,}653$ covers.
  - The least-label test (intersecting all generators $g$ attaining each minimal nonempty difference $g \setminus S$ and verifying that the intersection is itself a generator attaining that difference) passes on all $998{,}653$ covers of both lattices, and the mathematical justification for this test is valid (any union $U \subseteq T$ escaping $S$ contains a generator $g \subseteq T$ escaping $S$, which by minimality of $T \setminus S$ satisfies $g \setminus S = T \setminus S$, hence contains the intersection).
  - In both lattices, the family of downward label sets equals the exact set of all $152{,}461$ independent sets of $H_3$, including all $\binom{30}{2}-67 = 368$ independent pairs.

#### 10. Section 5, Bullet 2 (Partial-orientation search on $H_3$) — **WRONG** (unsound pruning criterion, though raw counts reproduce)
- **Reason & check:** Independently coded from the definitions in a temporary directory. The undirected counts reproduce: $43$ triangle-free edges, $600$ labeled proper 3-colorings on their $24$ endpoints, $3{,}600$ starting choices ($600 \times 6$ orders of $x_0,x_1,x_2$), and $0$ surviving branches when pruning by the paper's walk test $N[a]\cap N[b]\cap N[c]\cap N[d] \ne \varnothing$ (and at least $1$ surviving branch when adding a universal candidate).
- **Why WRONG:** Because the walk test is **false** in general (Claim 4), pruning branches whenever a directed 3-step walk fails $N[a]\cap N[b]\cap N[c]\cap N[d] \ne \varnothing$ is mathematically unsound and can falsely discard valid (F)-orientations; in particular, the claim *"Edges incident with $y$ need no orientation for this rejection"* is an artifact of using this invalid pruning test (a valid exclusion from (F) must account for the edges incident to $y_i$, e.g. $y_i q_i$ in Cases 1–2 and $p_i y_i, y_i x_{i+1}$ in Case 3). An independent exact backtracking solver using only the true condition (F) on all $67$ edges of $H_3$ (also run on $H_4$ and $H_5$) confirmed $0$ acyclic (F)-orientations exist.

#### 11. Section 5, Controls — **CORRECT**
- **Reason & check:** Independently verified in a temporary directory:
  - On $H_3$, deleting $x_0\to x_1$ breaks (F); reversing $x_0\to x_1$ breaks (F); retaining both $x_0\to x_1$ and $x_1\to x_0$ fails the no-opposite-arrows test (and also breaks (F)).
  - The directed 4-vertex path with loops fails (F).
  - The 5-element diamond $M_3$ (represented as unions of $\{0,1\},\{0,2\},\{1,2\}$) fails the least-label test.
  - Adding a universal candidate to neighborhood intersections allows the walk-test branch search to accept a branch.
  - On the bare $x,y$ subgraph, orienting edges forward along vertex permutations yields $600/720$ passing (F) for $n=3$ and $20{,}560/40{,}320$ passing (F) for $n=4$.

### What I did not check
- I did not read or execute the supplied programs, saved outputs, `run_checks.sh`, or `SHA256SUMS`.
- I did not verify the full PDF text of Segovia (arXiv:2511.18540 v3) page by page (only key definitions, Proposition 3.37, and Question 5.4 via web search), nor did I read Reading–Speyer–Thomas (arXiv:1907.08050) or Chen–Segovia (arXiv:2609.07382) in full.
- I did not check any claims in Section 6 (prior-work search / literature coverage).
- I did not computationally verify the full row/column lattices for $n \ge 4$, nor run the exact acyclic-(F) solver for $n \ge 6$ (general $n \ge 3$ was checked analytically).
