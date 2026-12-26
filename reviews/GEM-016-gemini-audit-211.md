# GEM-016: audit of the certificates and periodic sets of AMR-2026-211

> *Editorial note (2026-12-27; added on publication, not part of the report).* The report is by Google Gemini (model gemini-4-neon-high) and is about the ten certificates, the nine periodic sets and the program `check_grid.py` of [AMR-2026-211](../papers/fault-tolerant-codes-infinite-grids/paper.md). It was made before the text of the report was written, by the same AI system that then wrote the text. The program `scratch/referee_check.py` that it mentions is not included; a later program by the same system is `programs/check_exact.py` in the report. In this copy a title and this note are added. Nothing else was changed. SHA-256 of the original report: `257c70d92fc32719fb421fb1f1249e914819bfda3b8f9ade32cf4ccc1f982807`.

CORRECT

## Summary Table

All 10 certificates in `certs/` and all 9 claimed periodic constructions (from `PERIODIC` in `programs/check_grid.py`) were verified independently by `scratch/referee_check.py` (exact arbitrary-precision Python integer and `fractions.Fraction` arithmetic; single process; 15.02 s total wall time; 59.2 MB peak RSS). Nothing was left out.

| Certificate | Model & Grid | `|W|` (interior) | Admissible patterns | Symmetries used | Lower bound (exact) | Periodic upper bound (index) | Negative controls (coeff / target / tel / del) | Verdict |
|---|---|---:|---:|---:|---|---|---|---|
| `SQ_IC_D.json` | DET:IC square | 21 (9) | 170,963 | 8 ($D_4$) | `14/23` | `14/23` (idx 23) — PASS | All FAIL as expected | **PASS** |
| `TRI_IC_D.json` | DET:IC triangular | 20 (6) | 204,488 | 2 ($C_2$) | `8/15` | `8/15` (idx 15) — PASS | All FAIL as expected | **PASS** |
| `HEX_IC_D.json` | DET:IC hexagonal | 18 (8) | 3,180 | 2 ($C_2$, parity-swapping) | `3/4` | `3/4` (idx 4, 2 cells) — PASS | All FAIL as expected | **PASS** |
| `HEX_LD_D.json` | DET:LD hexagonal | 18 (8) | 23,120 | 2 ($C_2$, parity-swapping) | `5/8` | `5/8` (idx 16, 8 cells) — PASS | All FAIL as expected | **PASS** |
| `SQ_LD_R.json` | RED:LD square | 16 (6) | 25,322 | 4 ($D_2$) | `7/16` | `7/16` (idx 16) — PASS | All FAIL as expected | **PASS** |
| `K_LD_D.json` | DET:LD king | 16 (4) | 49,732 | 8 ($D_4$) | `3/8` | `3/8` (idx 8) — PASS | All FAIL as expected | **PASS** |
| `SQ_OLD_E.json` | ERR:OLD square | 20 (6) | 2,704 | 4 ($D_2$) | `7/8` | `7/8` (idx 8) — PASS | All FAIL as expected | **PASS** |
| `K_IC_R.json` | RED:IC king | 16 (4) | 44,579 | 8 ($D_4$) | `1/3` | `1/3` (idx 3) — PASS | All FAIL as expected | **PASS** |
| `HEX_IC_R.json` | RED:IC hexagonal | 16 (8) | 4,553 | 2 ($D_1$, parity-swapping) | `28/45` | `17/27` (idx 54, 27 cells) — PASS | All FAIL as expected | **PASS** |
| `K_IC_D.json` | DET:IC king | 20 (6) | 257,774 | 4 ($D_2$) | `35/72` | None claimed (bound only) | All FAIL as expected (no periodic set) | **PASS** |

*(In `HEX`, each translation unit cell contains 2 vertices, one of each parity; the table lists total vertices in the fundamental domain alongside unit-cell index.)*

---

## 1. Pairwise Report-Vector Conditions, Proofs, and Audit of `programs/check_grid.py`

### Setup and Notation

Let $G = (V, E)$ be an infinite simple grid graph and $S \subseteq V$ the set of detectors. The possible intruder states are $u \in V \cup \{\emptyset\}$, where $\emptyset$ denotes no intruder. For each $u \in V \cup \{\emptyset\}$ and each detector $w \in S$, the fault-free report $r_u(w) \in \Sigma$ is:

- **IC**: $\Sigma = \{0, 1\}$, $r_u(w) = 1$ if $u \in V$ and $w \in N[u]$, else $0$.
- **OLD**: $\Sigma = \{0, 1\}$, $r_u(w) = 1$ if $u \in V$ and $w \in N(u)$, else $0$.
- **LD**: $\Sigma = \{0, 1, 2\}$, $r_u(w) = 2$ if $w = u$, $1$ if $u \in V$ and $w \in N(u)$, else $0$.

For any two distinct states $u, v \in V \cup \{\emptyset\}$, partition the set of detectors where their fault-free reports differ, $D(u, v) = \{w \in S : r_u(w) \neq r_v(w)\}$, into three disjoint subsets:

$$A(u, v) = \{w \in S : r_u(w) > 0,\ r_v(w) = 0\},$$
$$B(u, v) = \{w \in S : r_u(w) = 0,\ r_v(w) > 0\},$$
$$C(u, v) = \{w \in S : r_u(w) > 0,\ r_v(w) > 0,\ r_u(w) \neq r_v(w)\}.$$

Let $a = |A(u, v)|$, $b = |B(u, v)|$, and $c = |C(u, v)|$. Note that $C(u, v) = \emptyset$ for IC and OLD, while for LD, $C(u, v) \subseteq \{u, v\} \cap S$ consists of sites where $\{r_u(w), r_v(w)\} = \{1, 2\}$ (which occurs only when $u, v \in V$ are adjacent). For $u = \emptyset$ and $v \in V$, $a = c = 0$ and $b = |\mathrm{supp}(v) \cap S|$.

### Derivation and Proof of Pairwise Conditions

1. **RED (one detector deleted):**
   *Definition:* For every $w^* \in S$ (and with no deletion), the restricted reports $r_u|_{S \setminus \{w^*\}}$ must uniquely determine $u \in V \cup \{\emptyset\}$.
   *Claim:* $u \neq v$ are distinguishable under RED if and only if $a + b + c \ge 2$ (equivalently, confusable iff $a + b + c \le 1$).
   *Proof:*
   - ($\Rightarrow$) Suppose $a + b + c = |D(u, v)| \le 1$. If $D(u, v) = \emptyset$, then $r_u = r_v$ on all of $S$, so $u$ and $v$ are indistinguishable even without deletion (and after any deletion). If $D(u, v) = \{w^*\}$, deleting $w^*$ leaves $r_u(w) = r_v(w)$ for every $w \in S \setminus \{w^*\}$, making $u$ and $v$ indistinguishable.
   - ($\Leftarrow$) Suppose $|D(u, v)| \ge 2$. For any deleted detector $w^* \in S$, $|D(u, v) \setminus \{w^*\}| \ge 1$, so there remains at least one detector $w \in S \setminus \{w^*\}$ with $r_u(w) \neq r_v(w)$. $\square$

2. **DET (at most one false negative — asymmetric channel):**
   *Definition:* At most one detector may wrongly report $0$ instead of its true nonzero report ($1 \to 0$ or $2 \to 0$; no false positives $0 \to 1, 2$ and no $1 \leftrightarrow 2$ transitions). For each state $u \in V \cup \{\emptyset\}$, the set of possible observed report vectors is
   $$M_{\text{DET}}(u) = \{r_u\} \cup \{r_u^{(w^* \to 0)} : w^* \in S\},$$
   where $r_u^{(w^* \to 0)}$ replaces coordinate $w^*$ by $0$. The intruder's state is always determined if and only if $M_{\text{DET}}(u) \cap M_{\text{DET}}(v) = \emptyset$ for all $u \neq v$.
   *Claim:* $u \neq v$ are distinguishable under DET if and only if
   $$\max(a, b) + c \ge 2 \quad \Longleftrightarrow \quad (a + c \ge 2) \lor (b + c \ge 2),$$
   equivalently, confusable if and only if
   $$(a + c \le 1 \land b + c \le 1) \quad \Longleftrightarrow \quad (c = 0 \land a \le 1 \land b \le 1) \lor (c = 1 \land a = 0 \land b = 0).$$
   *Proof:*
   - ($\Rightarrow$, necessity of non-confusability / sufficiency for confusability): Suppose $a + c \le 1$ and $b + c \le 1$.
     - If $c = 0$, then $a \le 1$ and $b \le 1$. Define $y \in \Sigma^S$ by $y(w) = 0$ on $A \cup B$ and $y(w) = r_u(w) = r_v(w)$ elsewhere. Then $y$ differs from $r_u$ only on $A$ (size $\le 1$, where $y = 0$), so $y \in M_{\text{DET}}(u)$; and $y$ differs from $r_v$ only on $B$ (size $\le 1$, where $y = 0$), so $y \in M_{\text{DET}}(v)$. Thus $y \in M_{\text{DET}}(u) \cap M_{\text{DET}}(v)$.
     - If $c = 1$, then $a = b = 0$, so $r_u$ and $r_v$ differ only at the single detector $w^* \in C$. Setting $y(w^*) = 0$ and $y(w) = r_u(w) = r_v(w)$ for $w \neq w^*$ yields $y = r_u^{(w^* \to 0)} = r_v^{(w^* \to 0)} \in M_{\text{DET}}(u) \cap M_{\text{DET}}(v)$.
     - $c \ge 2$ is impossible when $a + c \le 1$.
   - ($\Leftarrow$, necessity for confusability): Suppose $y \in M_{\text{DET}}(u) \cap M_{\text{DET}}(v)$. Let $F_u = \{w \in S : y(w) \neq r_u(w)\}$ and $F_v = \{w \in S : y(w) \neq r_v(w)\}$. By definition of DET, $|F_u| \le 1$, $|F_v| \le 1$, and $y(w) = 0$ for every $w \in F_u \cup F_v$.
     - For any $w \in A$: $r_v(w) = 0$, so $y(w)$ cannot be nonzero (otherwise $w \in F_v$ would force $y(w) = 0$, contradiction). Hence $y(w) = 0 \neq r_u(w)$, forcing $w \in F_u$. Thus $A \subseteq F_u$.
     - Symmetrically, for any $w \in B$: $y(w) = 0 \neq r_v(w)$, forcing $B \subseteq F_v$.
     - For any $w \in C$: $r_u(w), r_v(w)$ are distinct nonzero values. Since $y(w)$ cannot equal both, $w \in F_u \cup F_v$, which forces $y(w) = 0$. Since both $r_u(w) > 0$ and $r_v(w) > 0$, having $y(w) = 0$ forces BOTH $w \in F_u$ AND $w \in F_v$. Thus $C \subseteq F_u \cap F_v$.
     Since $A \cap C = \emptyset$ and $B \cap C = \emptyset$, we obtain $A \cup C \subseteq F_u \implies a + c \le |F_u| \le 1$ and $B \cup C \subseteq F_v \implies b + c \le |F_v| \le 1$. $\square$

   *Why asymmetry matters:* Unlike RED and ERR, DET does not depend solely on the Hamming distance $a + b + c$. Because false negatives are one-sided ($r \to 0$ only), $(a, b, c) = (1, 1, 0)$ (Hamming distance 2) is confusable (both states drop their unique differing nonzero entry to $0$ and collide), whereas $(a, b, c) = (2, 0, 0)$ (also Hamming distance 2) is *not* confusable ($u$ can drop at most one of its two extra nonzero reports while $v$ cannot create any). For LD with $u \sim v$, the condition correctly reflects that a false negative turns $2$ into $0$ (not $1$), so $c = 1$ with $a + b \ge 1$ is non-confusable (any fault in $A$ or $B$ exhausts one state's single fault budget, leaving the values $2$ and $1$ at $C$ unable to match). Note also that for $u = \emptyset, v \in V$, the formula reduces to $b \ge 2$ (domination by at least 2 detectors).

3. **ERR (at most one arbitrary wrong report):**
   *Definition:* At most one detector may report any wrong value in $\Sigma$. Thus $M_{\text{ERR}}(u) = \{y \in \Sigma^S : d_H(y, r_u) \le 1\}$, where $d_H$ is Hamming distance.
   *Claim:* $u \neq v$ are distinguishable under ERR if and only if $a + b + c \ge 3$ (confusable iff $a + b + c \le 2$).
   *Proof:* $d_H(r_u, r_v) = |D(u, v)| = a + b + c$.
   - ($\Rightarrow$) If $y \in M_{\text{ERR}}(u) \cap M_{\text{ERR}}(v)$, the triangle inequality gives $d_H(r_u, r_v) \le d_H(r_u, y) + d_H(y, r_v) \le 1 + 1 = 2$.
   - ($\Leftarrow$) If $d_H(r_u, r_v) \le 2$, pick at most one coordinate $w_1 \in D(u, v)$ and set $y(w_1) = r_v(w_1)$ and $y(w) = r_u(w)$ elsewhere; then $d_H(y, r_u) \le 1$ and $d_H(y, r_v) \le 1$, so $y \in M_{\text{ERR}}(u) \cap M_{\text{ERR}}(v)$. (This holds for both $\Sigma = \{0, 1\}$ and $\Sigma = \{0, 1, 2\}$, and for $u = \emptyset$ reduces to $b \ge 3$.) $\square$

4. **Reduction to nearby pairs:**
   For all three models, once domination $(\emptyset, z)$ holds for every $z$, any pair $u, v \in V$ with disjoint report supports ($\mathrm{supp}(u) \cap \mathrm{supp}(v) = \emptyset$, which holds whenever graph distance $d_G(u, v) \ge 3$) has $c = 0$, $a = |\mathrm{supp}(u) \cap S|$, and $b = |\mathrm{supp}(v) \cap S|$. Domination gives $a, b \ge 2$ (RED, DET) or $a, b \ge 3$ (ERR), so $a + b \ge 4 > 1$, $\max(a, b) \ge 2$, and $a + b \ge 6 > 2$ respectively. Hence distant pairs are automatically distinguishable.

### Audit of `programs/check_grid.py`

`programs/check_grid.py` **tests these exact definitions**:
- Its `report(g, p, u, w)` matches LD (`2/1/0`), IC (`1/0` on closed neighbourhood), and OLD (`1/0` on open neighbourhood), with `None` returning `0`.
- Its `classes(g, p, u, v)` partitions differing detectors into `A` ($r_u > 0, r_v = 0$), `B` ($r_u = 0, r_v > 0$), and `C` ($r_u, r_v > 0, r_u \neq r_v$).
- Its `confusable(f, a, b, c)` implements `a + b + c <= 1` (RED), `a + b + c <= 2` (ERR), and `((c == 0) & (a <= 1) & (b <= 1)) | ((c == 1) & (a == 0) & (b == 0))` (DET), which is logically identical to the proved conditions above.
- Its grid adjacency `nb(g, v)` correctly encodes the square (deg 4), hexagonal brick-wall (deg 3, bipartite, girth 6, translation lattice $\mathbb{Z}(2,0) \oplus \mathbb{Z}(1,1)$), triangular (deg 6, $\mathbb{Z}^2$ coordinates with diagonal $(1,1)$), and king (deg 8) infinite grids.
- In `check_cert`, the loop `for i, u in enumerate([None] + inside): for v in inside[i:]` tests every `(\emptyset, v)` and every unordered pair `\{u, v\}` with $d_G(u, v) \le 3$ (which contains all overlapping-support pairs).
- In `check_set`, every vertex $u$ in a fundamental domain of the periodic lattice is checked against `None` and against all $v \neq u$ in $u + [-6, 6]^2$, which strictly contains the graph-distance-2 ball $u + [-2, 2]^2$ for all four grids.

**Minor non-blocking observations in `programs/check_grid.py` (none invalidates the results):**
1. For OLD, `check_cert` defines `inside` via $N[z] \subseteq W$ rather than $N(z) \subseteq W$. For a lower bound, omitting constraints is always sound (it only enlarges the admissible set), and for `SQ_OLD_E.json` ($4 \times 5$ rectangle) the two sets coincide (`6` vertices).
2. `check_cert` accumulates `total` in signed 64-bit `numpy.int64`. On the largest certificate (`K_IC_D.json`, $D = 576{,}000{,}000$, $\max|v| \approx 2.88 \times 10^9$), intermediate values stay below $10^{12} \ll 2^{63} - 1 \approx 9.2 \times 10^{18}$, so no overflow occurs.
3. `check_cert` checks automorphism preservation of `nb` only on `W` (not globally on all translation orbits) and does not explicitly assert uniqueness of vertices in `W`/`cells` or keys in `values`. Our independent checker explicitly verifies all of these globally.

---

## 2. Independent Checker Verification, Symmetries, Cancellation, Periodic Sets, and Controls

An independent checker was written from scratch in `scratch/referee_check.py`, sharing no code with `programs/`. It verifies:

1. **Grid axioms & pairwise theorem:** Confirmed degree regularity, edge symmetry, translation invariance for all four grids, and bipartiteness/girth-6 for HEX. Independently tested the algebraic `(a, b, c)` criteria against literal observation-set intersection $M_f(u) \cap M_f(v) = \emptyset$ across 1,350 canonical configurations covering binary and ternary alphabets, values $1$ and $2$ in all classes, and extra matching coordinates — 100% agreement.
2. **Certificate structure & admissible enumeration:** For every certificate, verified positive integer denominator, unique integer coordinates in `window` and `cells`, `cells` and `cells + shift` inside `window`, shifts in the translation lattice $\Lambda$, and unique valid bitmask keys in `values`. Enumerated all locally admissible patterns via an independent constraint-propagated DFS backtracker (instead of flat `2^|W|` array scanning). Cross-checked DFS against brute-force enumeration over all $2^{|W|}$ bitstrings for all $|W| \le 16$ certificates (`K_IC_R`, `SQ_LD_R`, `K_LD_D`, `HEX_IC_R` — exact match), and cross-checked 200 random admissible and 200 random rejected patterns per certificate directly against literal observation-set intersection $M_f(u) \cap M_f(v) = \emptyset$. All 10 admissible counts match `programs/check_grid.out` identically.
3. **Exact rational verification:** Computed the symmetrized reduced cost for every admissible pattern in exact arbitrary-precision Python integers over common denominator $Q = D \cdot \mathrm{den} \cdot |H|$, and cross-checked minimum-attaining patterns directly using unscaled `fractions.Fraction` term-by-term arithmetic. Every single certificate attains its claimed target exactly (`bound == target`).
4. **Symmetries used and why they are allowed:**
   For each certificate, we independently searched all $2 \times 2$ integer matrices $A$ with entries in $\{-1, 0, 1\}$ and $|\det A| = 1$ for affine maps $h(w) = Aw + d$ such that $h(W) = W$, $A(\Lambda) = \Lambda$, and $h$ is a **global** graph automorphism of $G$ (verified on all translation-orbit representatives and a $5 \times 5$ patch):
   - `SQ_IC_D` (8): full $D_4$ (all 4 rotations and 4 reflections of the 21-vertex diamond/cross window).
   - `K_IC_R`, `K_LD_D` (8 each): full $D_4$ on the $4 \times 4$ square window.
   - `SQ_LD_R`, `SQ_OLD_E`, `K_IC_D` (4 each): $D_2 = \{\mathrm{id}, (-x, y), (x, -y), (-x, -y)\}$ plus translation offsets.
   - `TRI_IC_D` (2): $C_2 = \{\mathrm{id}, (-x+4, -y+3)\}$ (180° rotation).
   - `HEX_IC_D`, `HEX_LD_D` (2 each): $C_2 = \{\mathrm{id}, (-x+5, -y+2)\}$ (180° rotation; swaps parity since $5 + 2$ is odd).
   - `HEX_IC_R` (2): $D_1 = \{\mathrm{id}, (x, -y+1)\}$ (vertical reflection; swaps parity since $0 + 1$ is odd).

   **Why these symmetries are allowed and why all correction terms cancel under translation:**
   For any set $S \subseteq V$ and translation $\tau \in \Lambda$, let $(x_\tau)_w = \mathbf{1}_S(w + \tau)$ on $W$. Under $h \in H$, the transformed pattern is $(h \cdot x_\tau)_z = (x_\tau)_{h^{-1}(z)} = \mathbf{1}_S(h^{-1}(z) + \tau)$.
   - *Correction-term cancellation:* For each potential $(t, L, \phi)$ with $t \in \Lambda$, $L \subseteq W$, $L + t \subseteq W$, because $h$ is affine ($h(w) = Aw + d$ with $A(\Lambda) = \Lambda$), we have $h^{-1}(z + t) = h^{-1}(z) + A^{-1} t$ with $t' = A^{-1} t \in \Lambda$. Defining the bounded local function $F_{h,q}(\tau) = \phi\big((\mathbf{1}_S(h^{-1}(z) + \tau))_{z \in L}\big)$, the contribution at $\tau$ is exactly $F_{h,q}(\tau) - F_{h,q}(\tau + t')$, which telescopes identically under translation by $\tau \in \Lambda$.
   - *Detector-weight invariance:* For SQ, TRI, K, $\Lambda = \mathbb{Z}^2$ has one vertex orbit, so summing $\frac{1}{|W|}\sum_{z \in W} \mathbf{1}_S(h^{-1}(z) + \tau)$ over $\tau$ counts every vertex once up to boundary terms. For HEX, $\Lambda$ has two equal-density parity orbits $G_0, G_1$. Every global automorphism of the connected bipartite graph HEX either preserves both orbits or swaps them uniformly (and all three HEX windows are balanced: 9+9, 8+8, 9+9). Averaging $\frac{1}{2}\big(\frac{1}{|G_0|}\sum_{G_0} + \frac{1}{|G_1|}\sum_{G_1}\big)$ therefore weights even and odd vertices equally ($\frac{1}{2}$ each) for every $h \in H$, whether $h$ preserves or swaps parity.
   - *Explicit torus check:* On a $9 \times 11$ torus of $\Lambda$ (with a tight pattern embedded so nonzero potential keys are triggered), the exact `Fraction` sum of all correction terms was verified to be identically `0` for all 10 certificates, and the detector-weight sum matched `true_density * 99` identically.

5. **Periodic sets verified directly from the definitions:**
   All 9 periodic sets were independently reconstructed from their period vectors $p_1 = a t_1$, $p_2 = b t_1 + d t_2$, verified to be strictly periodic on $[-4, 4]^2$, checked to have the exact claimed rational densities, and verified directly by constructing literal observation sets $M_f(u)$ and $M_f(v)$ (no `(a, b, c)` shortcut) for every $u$ in the fundamental domain against $\emptyset$ and against every $v \neq u$ in the BFS graph ball of radius 2. All 9 passed with 0 confusable pairs.

6. **Negative controls (all failed as required):**
   - *Changed coefficient:* On all 10 certificates, perturbing a single active potential entry by $\pm 1$ strictly lowered the reduced cost on a tight admissible pattern below `target` (e.g., `SQ_IC_D`: entry `52411` changed from `-1932000000` to `-1931999999` drops the bound to `1881599999/3091200000 < 14/23`; `SQ_LD_R`: entry `2186` from `2` to `3` drops the bound to `13/32 < 7/16`).
   - *Raised target:* Raising `target` by $10^{-9}$ failed on all 10 certificates.
   - *Broken telescoping:* Dropping the shifted potential term caused the torus cancellation sum to become nonzero on all 10 certificates.
   - *Deleted detector:* On all 9 periodic sets, deleting one detector per period AND deleting even a single detector $w^*$ from the entire infinite set $S \setminus \{w^*\}$ caused the direct code-validity check to fail.
   - *Stronger fault model:* Testing every RED periodic set under DET and every DET periodic set under ERR failed in all cases.

---

## 3. Does the Inequality Imply the Density Bound for Every Set $S$, Not Only Periodic Ones?

**Yes.** The verified local inequality implies the lower bound $\theta$ for **every** valid code $S \subseteq V$ — periodic or completely non-periodic, even if $\lim_{n \to \infty} |S \cap Q_n|/|Q_n|$ does not exist — under any Følner exhaustion of the grid (in particular, coordinate boxes $Q_n = [-n, n]^2$, growing rectangles, or graph-distance balls $B_G(v_0, n)$), for both the lower density $\underline{D}(S)$ and the standard upper density $\overline{D}(S)$.

### Proof Sketch

Let $S \subseteq V$ be an arbitrary valid code on $G$, and let $\Omega \subset \Lambda$ be any finite set of lattice translations, with associated vertex set $V(\Omega) = \bigsqcup_{\tau \in \Omega} (\tau + R)$ where $R$ is the set of orbit representatives ($|R| = 1$ for SQ, TRI, K; $|R| = 2$ for HEX), so $|V(\Omega)| = |R|\cdot |\Omega|$.

1. Because $S$ is globally valid, for **every** $\tau \in \Lambda$ the translated window pattern $x_\tau \in \{0, 1\}^W$ satisfies every local constraint on $W$, so $x_\tau \in X$.
2. Summing the verified local inequality over all $\tau \in \Omega$ gives:
   $$\theta\,|\Omega| \le \frac{1}{|H|} \sum_{h \in H} \left[ \sum_{\tau \in \Omega} c(h \cdot x_\tau) - \sum_q \sum_{\tau \in \Omega} \big(F_{h,q}(\tau) - F_{h,q}(\tau + t'_{h,q})\big) \right].$$
3. **Detector sum:** For each $h \in H$, each $r \in R$, and each $z \in W_r$, write $h^{-1}(z) = \pi_h(r) + \sigma(z)$ with $\sigma(z) \in \Lambda$ bounded by the diameter of $W$, where $\pi_h : R \to R$ is a bijection on the vertex orbits. Then
   $$\sum_{\tau \in \Omega} \mathbf{1}_S(h^{-1}(z) + \tau) = |S \cap (\pi_h(r) + \Omega + \sigma(z))| \le |S \cap (\pi_h(r) + \Omega)| + |\Omega \triangle (\Omega + \sigma(z))|.$$
   Averaging over $z \in W_r$ and $r \in R$ (using that $\pi_h$ is a bijection on $R$) gives
   $$\sum_{\tau \in \Omega} c(h \cdot x_\tau) \le \frac{|S \cap V(\Omega)|}{|R|} + \max_{w \in W} |\Omega \triangle (\Omega + \sigma(w))|.$$
4. **Potential sum:** Because each $\phi_q$ is defined on the finite set $\{0, 1\}^{L_q}$, $M_q = \max |\phi_q| < \infty$ is a finite constant independent of $S$ and $\Omega$. Interior terms cancel identically:
   $$\left| \sum_{\tau \in \Omega} \big(F_{h,q}(\tau) - F_{h,q}(\tau + t'_{h,q})\big) \right| = \left| \sum_{\tau \in \Omega \setminus (\Omega + t'_{h,q})} F_{h,q}(\tau) - \sum_{\tau \in (\Omega + t'_{h,q}) \setminus \Omega} F_{h,q}(\tau) \right| \le M_q\,|\Omega \triangle (\Omega + t'_{h,q})|.$$
5. Dividing by $|\Omega|$ and recalling $|V(\Omega)| = |R|\cdot |\Omega|$ yields, uniformly over all valid sets $S$:
   $$\frac{|S \cap V(\Omega)|}{|V(\Omega)|} \ge \theta - \frac{1}{|\Omega|} \left( \max_{w \in W} |\Omega \triangle (\Omega + \sigma(w))| + \frac{1}{|H|} \sum_{h, q} M_q\,|\Omega \triangle (\Omega + t'_{h,q})| \right).$$

For any Følner sequence $\Omega_n \subset \Lambda$ (where $|\Omega_n \triangle (\Omega_n + \delta)| / |\Omega_n| \to 0$ for every fixed $\delta \in \Lambda$ — including standard boxes $Q_n = [-n, n]^2$ and graph balls $B_G(v_0, n)$, which differ from $V(\Omega_n)$ on at most $O(n)$ boundary vertices out of $\Theta(n^2)$), the boundary error vanishes at rate $O(1/n)$. Therefore, for every valid code $S \subseteq V$:
$$\overline{D}(S) = \limsup_{n \to \infty} \frac{|S \cap Q_n|}{|Q_n|} \ge \underline{D}(S) = \liminf_{n \to \infty} \frac{|S \cap Q_n|}{|Q_n|} \ge \theta.$$
*(As usual for infinite-grid densities, the Følner condition $|\partial \Omega_n| / |\Omega_n| \to 0$ is necessary; the bound would not apply to pathological non-Følner exhaustions such as bounded-width strips.)*

---

## What I Did Not Check

- I did not audit the LP/MILP search and certificate-generation scripts in `programs/search/` (`g.py`, `run*.py`, `cert*.py`, `run*.log`), since only the final certificates and periodic constructions are needed to establish the mathematical bounds.
- I did not check any results listed in `GRID.md` that do not have certificates in `certs/` (e.g., floating-point-only bounds or uncertified cases in Sections 4–7 of `GRID.md`).
- I did not read or verify any external papers, arXiv preprints, Zenodo records, or literature citations listed in `GRID.md` (including verifying whether Jean and Seo's papers use identical notation or conventions beyond the definitions stated in the prompt).
- For windows with $|W| \in \{18, 20, 21\}$ (`HEX_IC_D`, `HEX_LD_D`, `SQ_OLD_E`, `TRI_IC_D`, `K_IC_D`, `SQ_IC_D`), I did not run a second unpruned $2^{|W|}$ brute-force loop over all bitstrings to cross-check the DFS backtracker (which was done exhaustively for all $|W| = 16$ certificates); instead, I cross-checked 400 random patterns per certificate (200 admissible, 200 rejected) directly against literal observation-set intersection, and confirmed exact agreement of all 10 admissible-pattern counts with `programs/check_grid.out`.
- I did not formally verify the proof in a proof assistant (such as Lean or Coq).
