# GEM-026: review of AMR-2026-191

> *Editorial note (2026-12-27; added on publication, not part of the report).* The report is by Google Gemini (model gemini-4-neon-high) and is about [AMR-2026-191](../papers/bounded-density-vertex-deletion-feedback-edge/paper.md), version 1. The reviewer’s separate programs are not included. In this copy a title and this note are added; progress messages before the verdict are left out; local paths or internal identifiers are replaced by neutral words. Nothing else was changed. SHA-256 of the original report: `5f8e185e2cb2e0594a498b4196926fc64b9e69ca8070c8fed5dce57d91ed7984`.

CORRECT

### Claim-by-claim and program-by-program check

- **Section 2 — Threshold reformulation below density one (`paper.md` lines 23–27): CORRECT.**
  Checked by proof and by own program (`program`). For $0 \le \tau < 1$, a cycle has density $1 > \tau$, and a tree on $s \ge 1$ vertices has density $1 - 1/s \le \tau \iff s \le \lfloor 1/(1-\tau) \rfloor = c$. Every nonempty subgraph of a forest of trees of order at most $c$ is a disjoint union of such trees, whose density is a weighted average of theirs. Independently tested on 300 random graphs against rational $\tau \in \{0, 1/3, 1/2, 3/5, 2/3, 3/4, 4/5\}$ directly from the subgraph-density definition (line 9), with 0 disagreements.

- **Lemma 1 (`paper.md` lines 29–53; statement at line 45, proof at lines 47–51): CORRECT.**
  Checked by proof and by own program (`program`).
  - Rows and counts (lines 31–43): With $0 = s_0 < \dots < s_{r-1} = T$, $T \ge 1$ (so $r \ge 2$), and $c \ge 2T$, both $A$ and $B$ are strictly increasing with $B_i - A_i = c + 1 - T - (s_i - s_{i-1}) \ge c + 1 - 2T \ge 1$ for $1 \le i \le r-1$. Moving boundaries $i = r-1, \dots, 1$ in decreasing order keeps every intermediate row strictly increasing with weights in $[1, c]$ and block order $c+1$. The row count is $d = 1 + \sum_{i=1}^{r-1}(B_i - A_i) = 1 + (r-1)(c+1-T) - T \ge 2$.
  - Parts (a)–(c): The $d$ blocks are vertex-disjoint trees of order $c+1$, proving (a). Replacing a pendant-path deletion in a block by its spine vertex turns that pendant path into an isolated tree of order at most $c-1$ and only shrinks or disconnects other components without enlarging any component meeting the outside, proving (b). Between consecutive rows $p, q$, the internal piece has order $(c+1-p_{i+1}) + q_j \le c \iff q_j < p_{i+1}$, which holds iff $j \le i$ (since $q$ raises a single boundary of $p$ by 1 and stays strictly increasing). End piece orders are $A_i = s_i$ and $c+1 - B_{j+1} = T - s_j$ (both $0$ at $j = r-1$), and $d \ge 2$ allows dropping from $i$ to any $j \le i$ immediately.
  - Own program built 10 vertex-by-vertex gadgets and ran an exact arbitrary-deletion DP (allowing both spine and pendant deletions), confirming minimum deletion count $d$, forced cut at $d$ deletions, exact spine-only realizable index pairs $j \le i$, and coordinatewise dominance of all arbitrary $d$-deletion end-load pairs by spine-only pairs.

- **Theorem 1 — Main reduction from Restricted Unary Bin Packing (`paper.md` line 17; Section 4, lines 55–71): CORRECT.**
  Checked by proof (assuming W[1]-hardness of Restricted Unary Bin Packing from Hanaka et al., arXiv:2402.09971v2, Theorem 3), by own program (`program`), and by rerunning `programs/verify1022.py`.
  - Empty item lists are decided directly; for nonempty divisible instances, $b \le M$, $B = M/b \ge 1$, $T_{uv} \ge 1$, $c = 2M + b + 1 > 2M \ge 2T_{uv}$, and $c - B \ge M + b + 1 > b - 1$, giving distinct attachment vertices on each hub path.
  - Simplicity, maximum degree at most 3, $f \le \binom{b}{2}$, and polynomial size $O((T_{uv}+1)c^2)$ per gadget hold. Both directions follow cleanly from Lemma 1(a)–(c), including when some bin has no incident gadgets (its hub has 0 load, forcing excess load on the remaining $b-1$ hubs).
  - Own program verified 7 instances including $K_4$ of pairs ($f = 3$, beyond the unicyclic solver of `verify1022.py`) and an unused-bin instance, solved via the independent Section 5 solver and compared with brute force.

- **Section 4.1 — Direct reduction from Multicolored Clique (`paper.md` lines 73–85): CORRECT.**
  Checked by proof (assuming W[1]-hardness of Multicolored Clique for $h \ge 2$) and by own program (`program`).
  - For $h \ge 2$ and vertex labels $1, \dots, N$, $L = (h+2)N^2 + 1$ strictly exceeds both $(h-1)N^2$ and $2N^2$, so flow conservation at $C_i$ forces equality of sums and sums of squares ($\sum (t_\ell - t)^2 = 0$, hence all $t_\ell = t$) and at $P_{ij}$ forces $\{t, t'\} = \{x, y\}$. Conservation at $R$ follows from the remaining nodes.
  - Rejecting empty allowed sets and negative $B_v = \sum_{\text{in}} M_e - \sum_{\text{out}} m_e$ is sound (since any conserved flow satisfies $\sum_{\text{out}} m_e \le \sum_{\text{out}} z_e = \sum_{\text{in}} z_e \le \sum_{\text{in}} M_e$). With $c = 2\sum_e M_e + |A| + 2$, we have $c \ge 2T_e$ and $c - B_v \ge |A| + 2 > |A|$. Constant arcs ($T_e = 0$) receive no gadget and contribute $0 = z_e - m_e = M_e - z_e$, while remaining in $B_v$; if all arcs are constant and not conserved, some $B_v < 0$ triggers rejection, and if conserved, $B_v = 0$ gives hubs of order $c$ with $k = 0$. The hub component order formula $c + \sum_{\text{out}} z_e - \sum_{\text{in}} z_e$, the backward dominance argument, the arc count $h + 3\binom{h}{2}$, $f = O(h^2)$, simplicity, maximum degree at most 3, and polynomial size ($c = O(h^3 N^3)$, $d_e = O(h^3 N^5)$) all hold.
  - Own program verified 157 Multicolored Clique instances (including empty colour classes, missing edges, and constant arcs) for flow-conservation equivalence, 6 general flow-conservation-to-BDVD vertex-by-vertex instances (including $f = 2$, $B_v < 0$, $B_v = 0$, and all-constant cases), and 5 full vertex-by-vertex Multicolored Clique-to-BDVD instances.

- **Theorem 2 — W[1] membership and FPT algorithm for $f+c$ (`paper.md` line 19; Section 5, lines 87–103): CORRECT.**
  Checked by proof (assuming W[1]-completeness of Clique, and for the remark on $\tau \ge 1$ at line 103 assuming the quoted FPT results of Raupach et al., arXiv:2606.26012v1) and by own program (`program` and `program`).
  - Capping $c$ at $n$ (after handling $n=0$) is valid; reading $\tau$ and computing $c$ is polynomial in the encoding of $\tau$.
  - Pendant-tree greedy peeling and the normal-form exchange at core vertices are sound by induction; each component of $G - V(\text{2-core})$ attaches to at most one core vertex. Verified the line 93 remark: for $c = 2$, a triangle with two leaves at $v$ has unique optimum $\{v\}$ of size 1, while deleting both other triangle vertices and one leaf gives a feasible solution of size 3 keeping $v$.
  - Core accounting: $\sum_v (\deg v - 2) = 2f_i - 2$ gives at most $2f_i - 2$ hubs and $f_i - 1$ more chains than hubs (with 1 hub and 1 loop chain on a pure cycle), totaling $H \le 2f$ hubs and at most $3f$ chains.
  - Chain tables via sentinel DAG DP are exact and polynomial-size, with at most $(c+1)^2$ pairs per cut chain. The bounds $\sum_e t_e \le \text{opt}_{\text{core}} \le \sum_e t_e + H$ decide $H = 0$ and leave only $0 \le K - \sum_e t_e < H$, giving at most $2^H (H+1)^{O(f)} = (f+1)^{O(f)}$ guesses and ensuring every valid guess leaves at least one surviving hub.
  - Acyclicity checks (including loops and parallel pairs), uncut/cut interior weight accounting (including cut chains with both ends in the same tree or both ends deleted), enumeration runtime $(f+1)^{O(f)}(c+1)^{O(f)}n^{O(1)}$, and the CSP-to-Multicolored-Clique-to-Clique reduction (disjoint union over guesses padded to common clique size $Q \ge 2$ with $Q = O(f+1)$) all hold. For $\tau = 1$, treewidth is at most $f+1$.
  - Own program implemented both the enumeration algorithm and the exact CSP-to-Clique reduction from scratch and verified them against brute-force BDVD on 13 corner cases (including $n=0$, $K_4$ with empty chains, figure-8 with two loop chains, parallel chains with 0-cut guesses, disconnected graphs), 600 random graphs ($f \in \{0, 1, 2, 3, 4\}$; Clique reduction checked on 148 graphs), and 100 targeted graphs forcing greedy deletions (28 hits), required hub deletions (59 hits), and required interior deletions (70 hits), with 0 mismatches.

- **Section 6 — Structural explanation of gadget shape (`paper.md` lines 105–107): CORRECT.**
  Checked by proof. Consistent with Lemmas A.2 and A.3, the hub-deletion exchange arithmetic, and the distinction between gadgets and maximal chains of the 2-core.

- **Section 7 and supplied programs `programs/verify1022.py`, `programs/solver_check.py`, `programs/xp.py` (`brute`) (`paper.md` lines 109–125): CORRECT.**
  Checked by code inspection, by rerunning all five supplied commands, and by own program (`program` for the line 125 example).
  - Code inspection confirmed `verify1022.py` faithfully builds the vertex-by-vertex graph of Section 4, checks simplicity, maximum degree at most 3, $f \le \text{number of nonempty pairs}$, and the row count formula, and runs an exact tree/unicyclic DP solver; `solver_check.py` compares it against `xp.brute` on random forests and unicyclic graphs.
  - Rerunning produced exact matches for every number in lines 114 and 120–125:
    - seed 1 (400 instances): 127 yes / 273 no, cycle (4 / 12), largest graph 2,702, 0 mismatches, gaps `opt-k`: 268 at $+1$, 5 at $+2$, 127 at $0$.
    - seed 2 (150 instances): 43 yes / 107 no, cycle (11 / 2), largest graph 31,346, 0 mismatches, gaps `opt-k`: 107 at $+1$, 43 at $0$.
    - seed 3 (300 cyclic instances): 128 yes / 172 no, cycle (172 / 128), largest graph 9,860, 0 mismatches, gaps `opt-k`: 169 at $+1$, 3 at $+2$, 128 at $0$.
    - Totals across the three ordinary runs: $400+150+300 = 850$ instances; $127+43+128 = 298$ yes-instances (all at $k$); $268+107+169 = 544$ no-instances at $k+1$ and $5+0+3 = 8$ at $k+2$.
    - control (seed 3 with intermediate rows dropped): 128 yes / 172 no, cycle (172 / 128), largest graph 436, 99 mismatches; yes-instances: 29 at $k$, 98 at $k+1$, 1 at $k+2$.
    - `solver_check.py 1 3000`: 3,000 graphs, 1,270 with a cycle, 0 mismatches.
  - Verified the line 125 arithmetic for $S = \{0, 1, 2\}, c = 6$: $A = (0, 1, 2, 7)$, $B = (0, 5, 6, 7)$, constant middle cut gap $7 - 2 + 5 = 10 > 6$.

- **Lemma A.1 (`paper.md` lines 135–139): CORRECT.**
  Checked by proof and by own program (`program`). $X \cap R(e)$ is feasible for $R(e)$ alone so $\delta_e \ge 0$; if $\delta_e \ge 3$ (which requires a nonempty interior), replacing $X \cap R(e)$ by an optimal $M_e$ plus the at most two interior vertices adjacent to the end hubs isolates $R(e)$ from the rest of the graph, preserves feasibility, and strictly reduces size. Verified across 1,913 checks over all optimal solutions of 250 random graphs.

- **Lemma A.2 (`paper.md` lines 141–145): CORRECT.**
  Checked by proof and by own program (`program`). Deleting a nonempty set $T$ of surviving hubs and replacing $X \cap R(e)$ by $M_e$ for every chain $e$ with both ends in $T$ (including loop chains at hubs in $T$) is feasible, deletes $|T|$ more hubs, and changes the size by $|T| - \sum \delta_e$; optimality and hub-deletion maximality force $\sum \delta_e \le |T| - 1$, ruling out loops, parallel pairs, and cycles of chains with $\delta_e \ge 1$. Verified across 212 subset checks on max-deleted-hub optimal solutions.

- **Lemma A.3 and hanging-tree counterexample (`paper.md` lines 147–151): CORRECT.**
  Checked by proof and by own program (`program`). For a bare path of $n_e$ vertices needing $m_e \ge 1$ deletions, $n_e - (m_e - 1) > m_e c$, so after $m_e$ deletions and at most $(m_e - 1)c$ vertices in the $m_e - 1$ middle pieces, the two disjoint end pieces hold at least $c$ vertices. Counting vertices in any nonempty set $S$ of bins gives $c|E[S]| + |S| \le c|S|$, so $|E[S]| < |S|$ (a forest on bins). Verified on 72 qualifying bare chains across 72 feasible solutions. Also verified the line 151 counterexample: $c = 3$ with interior weights $(2, 2, 1, 2, 1, 2, 2)$ has $m_e = 3$ and deleting positions $\{1, 4, 7\}$ leaves both end pieces empty.

- **Lemma A.4 and `programs/interleave.py` (`paper.md` lines 153–157): CORRECT.**
  Checked by proof, by own program (`program`), and by rerunning `programs/interleave.py`. Componentwise min and max preserve strict monotonicity and all open-interval inequalities $P(C_{t+1}) - P(C_t + 1) \le c$ since $P$ is nondecreasing; if $C \le C'$ and $C'_t \ge C_{t+1}$ for least $t$, then $(C'_1, \dots, C'_{t-1}, C_{t+1}, \dots, C_m)$ is feasible of size $m-1$, contradicting minimality of $m$. Own program checked 6,499 comparable pairs including sequences with $w_i > c$ (0 failures). Rerunning `programs/interleave.py 1 4000` reproduced `comparable pairs 27497 interleaving failures 0 lattice failures 0`.

- **Conjecture A.5 (proof for $m=1$, remarks, and `programs/cheap.py`) (`paper.md` lines 159–161): CORRECT** (as to the proved $m=1$ case, remarks, and reported computational numbers; Conjecture A.5 itself is stated as an open conjecture).
  Checked by proof, by own program (`program`), and by rerunning `programs/cheap.py`. For $m=1$, $W > c$ and any two distinct deleted positions $i \ne j$ satisfy $(W - w_i) + (W - w_j) \ge W > c$, so at most one has $x + y \le c/2$. Own program checked 5,000 random arbitrary weight sequences ($m \le 7$) and found no counterexample. Rerunning `programs/cheap.py` in `exh` mode for $(c, d) \in \{(8, 2), (6, 2), (6, 3)\}$ reproduced the reported maxima 2, 2, 3 and exact histograms in `logs/cheap.log` (note: `cheap.py` enumerates blocks with 1 to 3 interior boundaries, i.e., 2 to 4 vertices per block with each vertex weight in $[1, c]$, consistent with Section 2–3's weight range $1 \le w \le c$).

### Statements assumed from other papers

- Restricted Unary Bin Packing is W[1]-hard parameterized by the number of bins $b$ (Hanaka, Lampis, Vasilakis, and Yoshiwatari, arXiv:2402.09971v2, Section 4, Theorem 3; `paper.md` line 57).
- Multicolored Clique is W[1]-hard parameterized by the number of colour classes $h \ge 2$ (`paper.md` line 75), and Clique is W[1]-complete parameterized by clique size (`paper.md` line 101).
- BDVD is FPT parameterized by $f$ for $\tau > 1$, and FPT parameterized by treewidth for fixed rational $\tau = p/q$ (in particular $\tau = 1$) (Raupach, Breitkopf, Herrmann, and Nichterlein, arXiv:2606.26012v1; `paper.md` line 103).

### What I did not check

- External papers, arXiv preprints, exact wording of quotations from Raupach et al. (arXiv:2606.26012v1) and Miclăuş et al. (arXiv:2610.20395v1), and the literature search record in Section 8 (`paper.md` lines 13 and 129).
- Earlier external reports referenced in `paper.md` (three reports), including the separate weighted-representation check and equation checks reported at the end of line 125 (2,142 instances, 2,044 gadget minima, 38,908 endpoint pairs, and 16 / 4,096 graphs).
- The CLI experiment modes of `programs/xp.py` (`full`, `kernelonly`, `onecut`, not cited in `paper.md`; only `brute` and `is_forest_ok`, used by `solver_check.py`, were inspected and run) and the non-`exh` randomized local-search modes of `programs/cheap.py`.
- The truth of Conjecture A.5 for $m \ge 2$ beyond the small-case tests above.
