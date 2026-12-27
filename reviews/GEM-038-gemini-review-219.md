# GEM-038: review of AMR-2026-219

> *Editorial note (2026-12-27; added on publication, not part of the report).* The report is by Google Gemini (model gemini-4-neon-high) and is about a draft of version 1 of [AMR-2026-219](../papers/locating-dominating-sets-cubic-graphs/paper.md). Case 2 now explicitly requires u distinct from y. The example was dropped and both issues have regression tests. GEM-041 reviews version 1. The reviewer’s own verification programs are not included. In this copy a title and this note are added. Nothing else was changed. SHA-256 of the original report: `883152bf964fb9a1c183a166721934a4e7cb052989b38e496a3f2e3389711f3e`.

GAP

## Per-claim assessment

### 1. Theorem 1 — Upper bound for connected twin-free cubic bipartite graphs: $\gamma^{\mathrm{LD}}(G) \le \frac{n}{2} - \left\lceil \frac{n}{16382} \right\rceil$ for $G \neq Q_3$, and $Q_3$ as the unique equality case
**Verdict: GAP**

- **How I checked it:** Line-by-line verification of every definition, case split, conflict count, simultaneous-exchange separation argument, and packing bound; independent verification on all connected twin-free cubic bipartite graphs of orders $6$ through $18$ (125 graphs in total, both bipartition sides); and explicit construction of a 20-vertex graph testing the omitted coincidence in Case 2.
- **What holds:**
  - The hypergraph/row formulation, the two sufficiency tests for the 3-for-2 exchange, Case 1 ($t(a)=0$, via the counting argument that supersedes the unfinished earlier subcase), Case 2a ($bcd$ present), Case 2b when $c,d$ are both available or $b \not\sim_F d$, Case 3 ($t(a)=2$), Case 4 ($t(a)=3$), and the separate proof that $\gamma^{\mathrm{LD}}(Q_3)=4$ are all sound.
  - The simultaneous-exchange separation argument is sound: mutual $H$-distance $\ge 5$ between centers in $P$ implies mutual $H$-distance $\ge 3$ between removed triples, which prevents any row from meeting two removed triples, prevents selected row pairs from colliding or leaking across exchanges, and prevents two changed unselected rows from different exchanges from sharing a surviving letter.
  - The radius-6 ball bound in $H$ is sound: $|B_0|=1$, $|B_1|\le 6$, and for $r\ge 1$ the row witnessing the step from $B_{r-1}$ to $v\in B_r$ contains a third letter at distance $\le r$ from the root, leaving at most $4$ forward neighbors in $B_{r+1}$, hence $|B_{\le 6}| \le 1 + 6(1+4+4^2+4^3+4^4+4^5) = 8191$ and $|P| \ge \lceil m/8191\rceil = \lceil n/16382\rceil$.
  - Note on minor expositional looseness: in Case 1, an intermediate paragraph begins an ad-hoc argument and explicitly abandons/supersedes it with the counting argument; the counting argument itself is complete.
- **Exact missing step / gap:** In **Case 2** ($t(a)=1$, final paragraph), the five rows are $abx, aby, acd, bcx, dcx$, saturating $a,b,c,x$, and $d$'s last row is written as $duv$ with $u,v \notin \{a,b,c,x\}$. The proof selects $acd, duv$, removes $d,c,u$, and asserts: *"the other rows through $u$ cannot contain any of $a,b,c,x,d$, apart from possible occurrences of $d$ already exhausted by the selected or displayed rows."* This assertion is **false** when $u = y$, because $y$ is not saturated (it only occurs in $aby$ among the displayed rows), so $aby$ is an unselected row through $u = y$ that contains both $a$ and $b$.
  - **Concrete counterexample to that intermediate assertion:** The 20-vertex connected simple twin-free cubic bipartite graph with $A = \{a,b,c,d,x,y,v,p,q,r\}$ and rows
    $$abx,\; aby,\; acd,\; bcx,\; dcx,\; dyv,\; ypq,\; vpr,\; vqr,\; pqr$$
    realizes Case 2's final subcase at center $a$ with $duv = dyv$, so choosing $u = y$ makes $aby$ an unselected row through $u$ containing $a$ and $b$.
  - **Repair:** The theorem and even the same exchange remain true. Either specify choosing $u \in \{u,v\}\setminus\{y\}$ (which always exists since $u \neq v$), or handle $u = y$ explicitly: the affected unselected rows are $dcx \mapsto \{x\}$, $bcx \mapsto \{b,x\}$, $aby \mapsto \{a,b\}$, and the third row $ypq \mapsto \{p,q\}$ (with $p,q \notin \{a,b,c,d,x\}$), which are still nonempty and pairwise distinct.

### 2. Theorem 2 — Twin-free family $T(H)$ with $|V(T(H))|=7h$ and $\gamma^{\mathrm{LD}}(T(H))=3h$, including the bipartite infinite subfamily
**Verdict: CORRECT**

- **How I checked it:** Verified every step of the proof (cubicity, simplicity, connectivity, triangle-freeness, absence of open twins within and across blocks, upper bound selecting $\{x_1,x_2,x_3\}$ per block, and exhaustive check of all $\binom{7}{2}=21$ pairs of vertices inside a block using monotonicity of LD-sets). Independently verified by code that all $21$ internal 2-vertex selections fail across all $2^3=8$ external port-neighbor states, verified $T(H)$ for $H \in \{K_4, C_3\square K_2, C_4\square K_2, C_5\square K_2\}$ (confirming twin-freeness and bipartiteness for $C_4\square K_2$), and computed $\gamma^{\mathrm{LD}}(T(K_4)) = 12$ exactly with an independent branch-and-bound hitting-set solver.
- **Reason:** Every step is complete and accurate. In particular, when $H$ is bipartite, flipping the bipartition of each block according to the color of its vertex in $H$ gives a proper 2-coloring of $T(H)$ because all three ports of a block lie in the same color class.

### 3. Theorem 3 — Family $R_k$ ($k \ge 2$) of order $6k$ with $\gamma^{\mathrm{LD}}(R_k) = 3k - \lfloor k/3 \rfloor$, equality at $n/2$ only for $k=2$, and limiting ratio $4/9$
**Verdict: CORRECT**

- **How I checked it:** Verified the graph definition (connected, simple, cubic, bipartite for all $k\ge 2$), the twin lower bound per block, the port-counting inequality $2q \le (k-q-r)+2r = k-q+r$ (checking in particular that the $2q$ required ports $b_{i-1}, a_{i+1}$ across cheap blocks $i$ are pairwise distinct even for $k=2$, and that $3q \le k+r$ implies $3(q-r) \le k-2r \le k$, hence $q-r \le \lfloor k/3\rfloor$), and the upper-bound trace verification for all $k\ge 2$. Independently computed exact LD-numbers for $R_2, R_3, R_4$ using a hitting-set solver from the definitions, obtaining $6, 8, 11$ respectively.
- **Reason:** Both bounds and all stated examples ($k=2,3,4$) are rigorous and exact.

### 4. Bridge reduction $J(H)$ with $|V(J(H))|=|V(H)|+5t$ and $\gamma^{\mathrm{LD}}(J(H))=2t+\gamma^{\mathrm{LD}}(H)$
**Verdict: CORRECT**

- **How I checked it:** Verified both directions of the proof (including edge cases like $H=K_1$ and $H=K_2$), verified the pendant-cycle example ($|V|=12k$, $\gamma^{\mathrm{LD}}=5k$) and the equality criterion $2\gamma^{\mathrm{LD}}(H) = |V(H)|+t$, and independently computed exact LD-numbers for $J(K_1), J(K_2), J(C_3), J(P_3)$, obtaining $7, 9, 8, 12$ in exact agreement with the formula.
- **Reason:** The closed-twin gadget forces cost $\ge 2$ per copy and $\ge 3$ whenever the subdivision root $r$ is selected, allowing every selected root to be paid for by selecting its core neighbor without increasing size.

### 5. Consequences for Open Problem 23 — Asymptotic intervals $[4/9,1/2]$, $[3/7,1/2]$, and $[3/7, 1/2 - 1/16382]$
**Verdict: GAP** (solely inherited from the repairable proof gap in Theorem 1; the lower bounds and the first two intervals are **CORRECT** assuming Corollary 18 of the source paper)

- **How I checked it:** Checked that the lower bounds $4/9$ and $3/7$ follow directly from $R_k$ and $T(C_s\square K_2)$ (even $s \ge 4$ for bipartite), and that $1/2 - 1/16382$ follows from Theorem 1 since $\lceil n/16382\rceil / n \ge 1/16382$.
- **Reason:** The upper bound $1/2 - 1/16382$ depends on Theorem 1, which has the Case 2 gap noted above (once repaired, all three intervals hold assuming Corollary 18 of Chakraborty, Hakanen, and Lehtilä).

### 6. Computed enumeration of connected simple cubic graphs through order 18, the five equality examples, and the finite bipartite-exchange check
**Verdict: CORRECT** (on the supplied graph6 catalogs)

- **How I checked it:** Wrote independent C and Python programs from the raw definitions (graph6 decoder, connectivity/degree/twin/bipartiteness checkers, hitting-set branch-and-bound LD-solver with direct verification of every witness, and brute-force subset enumeration cross-checks for $n \le 10$ and all five equality examples).
- **Results matched exactly:**
  - All 45,982 graphs across orders $4,6,8,10,12,14,16,18$ in the supplied catalogs are connected, simple, and cubic.
  - Every entry of the order 4–18 table (with-twins counts, twin-free counts, maximum LD-numbers, and counts attaining $n/2$) matched identically: $(1,3,0 \mid 0,-,0)$, $(1,4,0 \mid 1,3,1)$, $(2,4,1 \mid 3,4,1)$, $(7,5,1 \mid 12,4,0)$, $(33,6,1 \mid 52,5,0)$, $(188,6,0 \mid 321,6,0)$, $(1340,7,0 \mid 2720,7,0)$, $(11987,8,0 \mid 29314,8,0)$.
  - All five explicit equality examples (orders $6,8,8,10,12$) have the stated twin status, valid displayed witnesses with the exact stated traces, fail whenever any one witness vertex is deleted, and have exact LD-set counts $(0,56)$, $(0,64)$, $(0,128)$ at sizes $n/2 - 1$ and $n/2$ for the cube, order-10, and order-12 examples respectively.
  - The starting lower bound $\lceil n/3\rceil$ justified by $2(n-|D|)-|D|\le 3|D|$ is valid, and the hitting-set reduction (including omitting size-8 pair constraints because they contain $N[u]$) is equivalent to the LD-set definition.
  - The bipartite exchange checks matched identically: counts $0,1,1,3,8,23,89$ of connected twin-free cubic bipartite graphs at orders $6$–$18$; cube fails at every center; $2,5,16$ unsuccessful centers (summed over both parts) at orders $14,16,18$, each at $H$-distance $1$ from a good center.

### 7. Concrete subdivided-cube example in "What failed and what I did not check"
**Verdict: WRONG**

- **How I checked it:** Directly constructed the cube $A_iB_j$ ($i\neq j$), subdivided $A_0B_1$ by $r$, and computed the traces of all unselected vertices for $D = \{r, A_2, B_1, B_2\}$.
- **Counterexample / exact error:** The text asserts that for $D = \{r, A_2, B_1, B_2\}$, the five unselected vertices $A_0, A_1, A_3, B_0, B_3$ have traces $\{r,B_2\}, \{B_2\}, \{B_1,B_2\}, \{r,A_2\}, \{A_2\}$. This is **wrong**: $r$ subdivides $A_0B_1$, so $r$ is adjacent to $A_0$ and $B_1$, **not** $B_0$. Consequently $I_D(B_0) = \{A_2\} = I_D(B_3)$, so $\{r, A_2, B_1, B_2\}$ is not an LD-set. (The qualitative claim being illustrated—that a size-4 LD-set containing $r$ exists—is nevertheless true, e.g., $D = \{r, A_2, B_2, B_3\}$ gives the five distinct nonempty traces $A_0 \mapsto \{r,B_2,B_3\}$, $A_1 \mapsto \{B_2,B_3\}$, $A_3 \mapsto \{B_2\}$, $B_0 \mapsto \{A_2\}$, $B_1 \mapsto \{r,A_2\}$.)

## What I did not check

- **External source and literature claims:** I did not access the internet or retrieve arXiv:2406.19278v2 (or the other cited papers), so I did not verify the exact wording/numbering of Open Problems 22–23, Corollary 18 (the $n/2$ upper bound for connected cubic graphs other than $K_4$ and $K_{3,3}$), Figure 10, publication dates, or the literature search claims.
- **Completeness of the cubic graph catalogs:** `geng` was not available in the environment, so I did not regenerate the connected simple cubic graphs of orders $4$ through $18$ from scratch. I verified that every graph in the supplied catalogs is connected, simple, and cubic, and verified absence of isomorphic duplicates for orders $4$ through $12$ (matching the known counts $1,2,5,19,85$), but I did not run a full pairwise isomorphism duplicate check for orders $14, 16, 18$ (relying on the supplied `geng` outputs having the standard counts $509, 4060, 41301$).
- **Supplied programs:** Per instructions, I did not inspect or audit the source code of the supplied programs.
- **Larger family instances:** Beyond the general proofs, I did not run exact LD-number computations on $R_k$ for $k \ge 5$, on $T(H)$ for $|V(H)| > 4$, or on connected cubic graphs of order $\ge 20$.
