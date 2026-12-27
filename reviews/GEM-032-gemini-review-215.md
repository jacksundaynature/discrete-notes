# GEM-032: review of AMR-2026-215

> *Editorial note (2026-12-27; added on publication, not part of the report).* The report is by Google Gemini (model gemini-4-neon-high) and is about an earlier draft of [AMR-2026-215](../papers/tree-best-mixing-time-order-diameter/paper.md). The report now assumes at least two vertices, proves periodicity from 19 edges using a fixed list for the minimum value, and changes the example score from 9 to 14. The corrections were not reviewed again. The large-order results are reviewed in GEM-034. The review covers Sections 1–5 of that draft. The reviewer’s separate programs are not included. In this copy a title and this note are added; a command in formulas is replaced; local paths or internal identifiers are replaced by neutral words. Nothing else was changed. SHA-256 of the original report: `db4d10b6aff057a16826d245684e00f7ab293023c6ec0954526a9817f85aea98`.

GAP

All main mathematical results, formulas, recurrences, and classifications in Sections 1–5 are true and verified both by proof and by exhaustive exact computation on all trees of order at most 14. However, there is one concrete arithmetic error in the worked-example table of Section 5 (which does not affect the example's conclusion), one minor proof gap for the exact periodicity starting threshold $m \ge 19$ asserted in the Results summary for diameter 5, and a minor unstated hypothesis $n \ge 2$ in Sections 1–3.

---

## Per-Claim Assessment

### Section 1: Uniform mean and Wiener-index reduction
- **Verdict:** CORRECT (with implicit $n \ge 2$)
- **Claim:** $H(v, w) + H(w, v) = 2(n - 1) d(v, w)$, $U(T) = \frac{2}{n} W(T)$, and the unique minimizer of $W(T)$ (hence $U(T)$) in $\mathcal{T}_{n, d}$ is a diameter-$d$ path with all $n - d - 1$ extra leaves attached to a single central vertex (isomorphic for the two central vertices when $d$ is odd).
- **Reason & Verification:** For $n \ge 2$, directed edge crossing times across a cut of sizes $(k, n - k)$ sum to $(2k - 1) + (2(n - k) - 1) = 2(n - 1)$; summing along paths and over unordered pairs gives $\sum_{v, w} H(v, w) = 2(n - 1) W(T)$, hence $U(T) = \frac{2}{n} W(T)$. Checked exhaustively over all 5,446 unlabelled trees of orders $2 \le n \le 14$ (79 order–diameter classes): the identity $U(T) = \frac{2}{n} W(T)$ and the unique minimum-Wiener tree classification held in every case. (At $n = 1$, $U(T)$ divides by $n - 1 = 0$, so $n \ge 2$ is implicitly assumed.)

### Section 1: Best accessibility, literature quotations, and Beveridge–Youngblood summary
- **Verdict:** CORRECT for the mathematical equivalence checked; literature citations/quotations not independently verified (see "What I did not check").
- **Reason & Verification:** For fixed order alone ($3 \le n \le 12$), exhaustive exact computation confirmed that $B(T) = \min_v H(v, \pi)$ is uniquely minimized by the star and uniquely maximized by the path for even $n$ and the wishbone (path of length $n - 2$ with one leaf attached at a central vertex) for odd $n$.

### Section 2: Root formula (1)
- **Verdict:** CORRECT (with implicit $n \ge 2$)
- **Claim:** For $M = 2m$, $F(v) = H(v, \pi) = K_v - C_v / M$ and $B(T) = \min_v F(v)$.
- **Reason & Verification:**
  - **By proof:** First-step analysis rearranged on a child $u$ with parent $v$ gives $H(u, v) = \deg(u) + \sum_{x \text{ child of } u} H(x, u) = 2p_u - 1 = s_u$ by induction. Summing $\pi_w X_v(w)$ over $w \in V$ swaps the order of summation to $\sum_{u \ne v} s_u \sum_{w \in T_u} \pi_w = \sum_{u \ne v} s_u^2 / M = C_v / M$. The flow-balance proof via $y(I - P) = \delta_v - \pi$, reversibility $y_i = \pi_i(c - H(i, v))$, nonnegativity $c \ge K_v$, and the explicit randomized stopping rule $q_i = \pi_i / (\pi_i + y_i) > 0$ (whose continuation matrix $Q$ has row sums strictly below $1$, ensuring invertibility of $I - Q$ and exact visit counts $\pi + y$) is completely rigorous for all finite connected graphs with $n \ge 2$. (At $n = 1$, $M = 0$, so $n \ge 2$ is implicitly assumed.)
  - **By computation:** On all 200 unlabelled trees with $2 \le n \le 10$, we solved the defining Markov linear systems $(I - P_{-w}) H(\cdot, w) = \mathbf{1}$ in exact rational arithmetic, verified $y(I - P) = \delta_v - \pi$ and equivalence with $\max_w (H(v, w) - H(\pi, w))$, and confirmed exact agreement with (1). On all 5,446 unlabelled trees with $2 \le n \le 14$, we certified the exact integer hitting-time matrix directly against $\deg(u) H(u, w) = \deg(u) + \sum_{x \sim u} H(x, w)$ for all $u \ne w$ and verified (1) at every vertex of every tree.

### Section 2: Edge formula (2)
- **Verdict:** CORRECT (with implicit $n \ge 2$)
- **Claim:** $M B(T) = \max_{uv \in E} J(uv)$, where $J(uv) = M \min(L, R) + z(M - z) - C_L - C_R$ and $z = 2|T_u| - 1$.
- **Reason & Verification:**
  - **By proof:** Every step checks out. Moving the target across an edge with volume $s$ on the old target's side increases hitting time from the old side by $+s$ and changes $H(\pi, \cdot)$ by $(s^2 - (M - s)^2)/M = 2s - M$, so the difference increases by $M - s > 0$. Applying this from $v$ into $T_v$ (using $L$) and from $u$ into $T_u$ (using $R$) yields $M F(t) \ge J(uv)$ for every $t \in V$. For a minimizing root $v$ and a neighbor $u$ in a branch attaining $K_v = L + z \ge R$, $F(u) - F(v) = \max(L, R + M - z) - (L + z) - (M - 2z) = \max(z - M, R - L)$. Since $z - M < 0$, minimality of $v$ forces $L \le R$, giving $M F(v) = M(L + z) - z^2 - C_L - C_R = J(uv)$. (This also works when $u$ or $v$ is a leaf, including $K_2$; $n \ge 2$ is implicit so $E \ne \emptyset$.) The remark that the $(L, R)$-attaining path across an equality edge can be shorter than the diameter is also true (first occurring at $n = 12, d = 6$ where every equality edge has all $(L, R)$-paths shorter than $6$).
  - **By computation:** Verified both the intermediate bound $M F(t) \ge J(uv)$ (for all vertices $t$ and edges $uv$) and the identity $M B(T) = \max_{uv \in E} J(uv)$ on all 5,446 unlabelled trees with $2 \le n \le 14$.

### Section 3: Exact polynomial-time recurrence (3)–(4) and complexity bound
- **Verdict:** CORRECT (with implicit $n \ge 2$ in (3)–(4))
- **Claim:** Retaining $(k, h, D, x)$ with optimal costs $C^-, C^+$ under child-branch attachment computes $M B_-(n, d)$ via (3), $M B_+(n, d)$ via (4), recovers all extremizers by backtracking tying decompositions, has $O(n^5)$ states ($x \le (k - 1)^2$), and takes $O(n^{10})$ arithmetic operations (polynomial time in $n$).
- **Reason & Verification:**
  - **By proof:** Cutting a child branch from the root preserves subtree orders in both pieces, adds $z^2 = (2j - 1)^2$ to $C$, updates height, diameter, and $K$ exactly as stated, and decouples optimization of the two pieces' $C$-values. Along any root-to-vertex path, subtree sizes strictly decrease from at most $k - 1$ to at least $1$, so $x \le \sum_{j=1}^{k-1} (2j - 1) = (k - 1)^2$, giving $O(n^5)$ states up to order $n$ and $O(n^{10})$ pairwise combinations over $O(\log n)$-bit integers. By (1) and (2), any component of an extremizer must achieve $C^+$ (for $B_-$) or $C^-$ (for $B_+$) for its state, so backtracking all tying decompositions recovers the exact set of extremizers up to isomorphism.
  - **By computation:** Implemented the recurrence and full backtracking from scratch and compared against brute-force ground truth across all 79 $(n, d)$ classes for $2 \le n \le 14$: exact match on $M B_-$, $M B_+$, the bound $x \le (k - 1)^2$, and the complete sets of unlabelled minimizing and maximizing trees in every single class.

### Section 4: Diameters 2 and 3
- **Verdict:** CORRECT
- **Claim:** For $d = 2$, $B = 1/2$. For $d = 3$ with leaf counts $a, b \ge 1$, $a + b = m - 1$, $B = 1 + \frac{(2a + 1)(2b + 1) - (m - 1)}{2m}$, minimized when $\min(a, b) = 1$ and maximized when $|a - b| \le 1$.
- **Reason & Verification:** Verified algebraically from (1) and the monotonicity bound in the proof of (2) (moving from a center to a leaf increases $F$ by at least $1$), and checked against all diameter-2 and diameter-3 (36 trees) instances for $n \le 14$ (both per-tree values and extremal sets).

### Section 4: Diameter 4 formula (5) and extremal classifications
- **Verdict:** CORRECT
- **Claim:** With branch sizes $p_1, \dots, p_k$ summing to $m$ (at least two $\ge 2$) and $p = \max p_i$, the center is uniquely optimal and $B = \frac{3}{2} + \frac{2}{m} \sum_i p_i(p - p_i)$. The minimum is $3/2$ for composite $m$ (attained precisely by equal-part partitions $p \mid m$, $2 \le p \le m/2$) and $3/2 + 2/m$ for prime $m \ge 5$ (attained uniquely by $(2, \dots, 2, 1)$). The maximum is $\frac{3}{2} + \frac{2}{m}(\lfloor (m - 1)^2 / 4 \rfloor - 2)$, attained precisely by $(p, 2, 1^{m - p - 2})$ where $2 \le p \le m - 2$ maximizes $(m - p)(p - 1)$.
- **Reason & Verification:**
  - **By proof:** Moving from the center to a branch of size $r$ gives $F(u) - F(v) = 2q - 2p + (2r - 1)$, where $q \ge 2$ is the largest other branch size; this is $2r - 1 > 0$ if another branch achieves $p$ and $2q - 1 > 0$ if the branch is uniquely largest ($r = p$). Moving further to a leaf increases $F$ by at least $1$. Branch square sum $\sum_i (4p_i^2 - 3p_i)$ yields (5). The minimum characterization and the maximum bound $\sum_{i \ge 2} p_i^2 \ge m - p + 2$ (equality iff one $2$ and the rest $1$'s, including $m = 4$ where only $p = 2 \in [2, 2]$ is allowed and attains $\lfloor 9/4 \rfloor = 2$) are completely airtight.
  - **By computation:** Checked on all 281 diameter-4 trees of orders $5 \le n \le 14$: strict optimality of the center, formula (5), extremal values, and full sets of minimizing and maximizing trees matched in every order.

### Section 5: Diameter 5 center optimality and formula (6)
- **Verdict:** CORRECT
- **Claim:** A best starting vertex is one of the two centers $u, v$, and $F(v) = \max(2q, 2p + z) - \frac{z^2 + 4(S_A + S_B) - 3(m - 1)}{2m}$ (with $u$ given by swapping sides).
- **Reason & Verification:**
  - **By proof:** Moving from center $u$ into a noncentral branch of size $r$ (volume $s = 2r - 1$) increases $F$ by at least $s > 0$ if a worst hitter is outside that branch; if inside, then necessarily $r \ge 2$ and $K_u = 2r$, and the opposite side gives $F(w) - F(u) \ge (2q + M - (2A + 1) + M - s) - 2r - (M - 2s) = (2q + M - (2A + 1)) - 1 \ge (4 + M - (2A + 1)) - 1 > 0$. Moving to a leaf increases the opposite-side bound further. Formula (6) follows directly from (1).
  - **By computation:** Verified strict optimality of $\{u, v\}$ over all non-center vertices and exact agreement with (6) at both centers across all 733 diameter-5 trees with $6 \le n \le 14$.

### Section 5: Diameter 5 maximum (7)
- **Verdict:** CORRECT
- **Claim:** With $\epsilon = 0$ (odd $m$) or $1$ (even $m$) and every integer $t \in [2, \lfloor (m - 1)/2 \rfloor]$ nearest to $m/4 + 1/2$, $B_+ = 2t + \frac{m^2 - \epsilon - (m - 1) - 8t(t - 1)}{2m}$, attained precisely by balanced $\{A, B\} = \{\lfloor (m - 1)/2 \rfloor, \lceil (m - 1)/2 \rceil\}$ with one part $t$ and ones elsewhere on each side.
- **Reason & Verification:**
  - **By proof:** Under strict imbalance $2q > 2p + z$, $z^2 \ge 25$ and $4(S_A + S_B) - 3(m - 1) \ge (m - 1) + 4q(q - 1)$ give $2m B \le 4(m + 1)q - 4q^2 - m - 24 \le (m + 1)^2 - (m + 24) = m^2 + m - 23$, strictly below the balanced $t = 2$ construction $m^2 + 7m - 15 - \epsilon$ for all $m \ge 5$ (and symmetrically for $2p > 2q + M - z$). In the balanced-hitter regime, $S_A + S_B \ge m - 1 + 2t(t - 1)$ (equality iff $p = q = t$ with one $t$ and ones elsewhere on both sides) and $z(M - z) \le m^2 - \epsilon$ are simultaneously attained and automatically satisfy the balanced-hitter inequalities; the quadratic in $t$ has vertex $m/4 + 1/2$.
  - **By computation:** Verified both values and full sets of maximizing trees (including ties at $m = 8$ and $m = 12$) for all $6 \le n \le 14$ ($5 \le m \le 13$), and also for all 519 diameter-5 trees of order $n = 15$ ($m = 14$).

### Section 5: Diameter 5 minimum (8)–(9) and constant-size search
- **Verdict:** CORRECT
- **Claim:** $B_- = \frac{3}{2} + \frac{1}{m} \min Q_m(A, p, q)$ with $Q_m$ given by (8), all minimizers are obtained by greedy packing on both sides for winning triples (modulo side exchange), and for $m \ge 19$ it suffices to search $2 \le A \le 8$, $2 \le p \le A$, $1 \le e \le 3$, $q = A + p + e \le B$.
- **Reason & Verification:**
  - **By proof:** Greedy packing uniquely maximizes $\sum a_i^2$ at $Nt - D(N, t)$. Substituting $S_A = Ap - D(A, p)$, $S_B = Bq - D(B, q)$, and $2q - (2p + z) = 2e - 1$ into (6) yields (8)–(9) identically in both cases $e \le 0$ and $e \ge 1$. For $m \ge 8$, $(A, p, q) = (2, 2, 5)$ is feasible and gives $Q_m = 8 + 2D(m - 3, 5) \le 20$. For $m \ge 19$, $e \le 0$ gives $Q_m \ge m + 2 \ge 21 > 20$, and $e \ge 1$ requires $(p - 1) + (A + 1)e \le 10$, forcing $(A + 1)e \le 9$, hence $A \le 8$ and $e \le 3$.
  - **By computation:** Verified (8)–(9) and the complete sets of minimizing trees against all diameter-5 trees for $6 \le n \le 14$ and $n = 15$. Verified that the full search and the restricted $m \ge 19$ search agree on both $\min Q_m$ and all winning triples for every $19 \le m \le 150$.

### Results summary / Section 5: Periodicity of $m(B_- - 3/2)$ for $m \ge 19$ at diameter 5
- **Verdict:** GAP
- **Claim:** In Results: *"For $m \ge 19$, $m(B_- - 3/2)$ is periodic."* In Section 5: *"In particular the feasible list stabilizes once $m$ is large enough, and its only varying terms are residues modulo $q$."*
- **Reason & Verification:** The statement itself is **true**: exact computation over a full $\mathrm{lcm}(5, 6, 7, 8, 9, 10, 11) = 27720$ confirms that $m(B_- - 3/2)$ is purely periodic with exact period $2520$ for all $m \ge 19$ (in fact for all $m \ge 10$, first deviating at $m = 9$). However, the proof in Section 5 only justifies periodicity once the feasible list stabilizes under $q = A + p + e \le B = m - 1 - A$, i.e., $m \ge 2A + p + e + 1$, and never checks that this holds at $m = 19$.
- **Exact missing step:** Within the stated search box ($2 \le A \le 8, 2 \le p \le A, 1 \le e \le 3$), feasibility does not stabilize until $m = 28$ (for $(8, 8, 3)$). Even after restricting to $(p - 1) + (A + 1)e \le 10$, maximizing $2A + p + e + 1$ shows that every such triple satisfies $2A + p + e + 1 \le 19$ **except** $(A, p, e) = (8, 2, 1)$ ($q = 11$), which requires $m \ge 20$ (and actually ties the minimum $Q_{20} = 20$ at $m = 20$). To prove periodicity from $m = 19$ onward, one must add that $(8, 2, 1)$ satisfies $Q_m(8, 2, 1) = 20 + 2D(m - 9, 11) \ge 20 \ge Q_m(2, 2, 5)$, so its absence at $m = 19$ cannot change the minimum value $\min Q_m$.

### Section 5: Worked example for $n = 15, d = 5$ ($m = 14$)
- **Verdict:** WRONG (in one table entry; final extremal values and trees are CORRECT)
- **Claim:** $B_- = 37/14$ with three minimizers $(2)\mid(5,5,1)$, $(4)\mid(9)$, $(2,2,1)\mid(8)$ (distinct degree sequences), $B_+ = 155/14$ with unique maximizer $(4,1,1)\mid(4,1,1,1)$, and in the bounded calculation table for $e \ge 1$, the minimum of $Q_{14}/2$ at $A = 3$ over $(p, e) \in \{(2, 1), (3, 1)\}$ is $9$.
- **Reason & Verification:** Direct exhaustive evaluation over all 519 diameter-5 trees of order $15$ confirms $B_- = 37/14$, $B_+ = 155/14$, the exact three minimizers (whose non-leaf degree multisets are $\{5, 5, 4, 2, 2\}$, $\{9, 4, 2, 2\}$, and $\{8, 4, 2, 2, 2\}$), and the unique maximizer. The exclusion of $e \le 0$ ($A + 2 \mid 15$ impossible for even $A + 2 \ge 4$) and rows $A = 2, 4, 5$ of the table are correct.
- **Concrete error / counterexample:** In row $A = 3$ ($B = 13 - 3 = 10$), the formula $Q_{14}(A, p, q)/2 = (p - 1) + D(A, p) + D(B, q) + (A + 1)e$ gives:
  - for $(p, e) = (2, 1)$, $q = 6$: $1 + D(3, 2) + D(10, 6) + 4 = 1 + 1 + 4(6 - 4) + 4 = 14$;
  - for $(p, e) = (3, 1)$, $q = 7$: $2 + D(3, 3) + D(10, 7) + 4 = 2 + 0 + 3(7 - 3) + 4 = 18$.
  Thus the minimum of $Q_{14}/2$ for $A = 3$ is **14**, not **9**. (Because $14 > 8$, this arithmetic mistake does not change the minimizing trees or value.)

---

## What I Did Not Check

- **Sections 6, 7, 8, and 9** (the large-order maximum for $d \ge 5$, the eventually periodic minimum for fixed $d \ge 5$, the sharp diameter-6 family, the author's own verification narrative/scripts, and the open-problems/search-log notes), per instructions to check only Sections 1 to 5.
- **Exhaustive enumeration of all trees of order $n = 15$** (beyond the 519 diameter-5 trees of order $15$ checked for the Section 5 example); exhaustive all-tree verification was performed through $n = 14$ as requested.
- **Primary PDFs and verbatim quotations in Section 1:** I did not retrieve or inspect the full PDFs of arXiv:2510.24387v1, arXiv:2508.02804v2 (specifically its stated December 2026 revision and terminology), arXiv:1410.5112, arXiv:2411.06247, or the external Wiener-index references, so I did not verify page numbers, exact quotations, or revision histories cited in Section 1.
- **The supplied programs in `folder`:** I did not read or execute them in order to keep the verification independent.
