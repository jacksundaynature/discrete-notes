# GEM-002: review of AMR-2026-208, version 1 (error-correcting identifying codes, every degree)

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is by Google Gemini (model gemini-4-neon-high) and is about [AMR-2026-208](../papers/error-correcting-identifying-codes-every-degree/paper.md), version 1; the line numbers refer to that version. The verdict GAP concerns one step in the proof of Lemma 2, and one example after the corollary is marked WRONG; both, and the condition on the pattern, are corrected in version 2, which has not been reviewed again. The reviewer's own programs (under `scratch/`) are not included. In this copy a title and this note are added; the first line of the output, a remark of the reviewer on waiting for running programs before starting its own, is removed; and the links to files on the reviewer's machine are replaced by their text, followed by the line numbers of the link where the text did not show them. A newline is added at the end of the file if it was missing. Nothing else was changed. SHA-256 of the original report: `0f7dbf2e3ac7cb0cb9f4a4d9ae4f8de63265931bd790796939c7a4a4188e4203`.

GAP

All main mathematical results in paper.md (Lemma 1, Lemma 2, Theorem, and Corollary) are mathematically true and the 70-cell certificate in data/cert.json is valid. However, the written proof of Lemma 2 has a logical gap in one step of its extension argument (citing the wrong inequality to rule out a window meeting both ends of the core), and an illustrative example after the Corollary contains a factual arithmetic error. Both issues are minor and easily fixed.

## Statements assumed from cited sources

- **AMR-2026-058** (paper.md L15): Every ERR:IC in a $d$-regular $n$-vertex graph ($d \ge 3$) has size at least $F(d, n)$.
- **AMR-2026-094** (paper.md L15, L25): $n_0(d) \ge L(d)$ for all $d \ge 6$; $n_0(d) = L(d)$ for $6 \le d \le 58$ (Theorem 3); and for $d \ge 24$, $L(d)$ is the least admissible number larger than $N(d)$ (Corollary 2).
- **AMR-2026-079, version 2** (paper.md L25): $n_0(d) = L(d)$ for $59 \le d \le 120$ (Theorem 4).
- **Simpson [Si]** (paper.md L72): Sufficiency of $t' \ge 2D - 1$ together with $t' \equiv 0, 1 \pmod 4$ ($D$ odd) or $t' \equiv 0, 3 \pmod 4$ ($D$ even) for existence of a perfect Langford sequence of order $t'$ and defect $D$. (Necessity was verified directly by proof; existence for the BBG class and for $t' = 36 \equiv 0 \pmod 4$ across $D \in \{10, 11, 12, 13, 15, 17\}$ was checked computationally.)
- **[JS3]** (paper.md L13): Characterization of ERR:IC by $|T_v| \ge 3$ and $|T_u \triangle T_v| \ge 3$ for all $u \ne v$.
- **AMR-2026-075** (paper.md L29): Equivalence of connected and disconnected $d$-regular graphs for $d \ge 3$ (not needed for the main theorem/corollary as stated).
- *(Not needed to assume)* **AMR-2026-072 Lemma 3** (Zverovich–Zverovich), **AMR-2026-077 Lemma 6** (long triples), and **AMR-2026-079 Lemma 5** (enlarging long triples) were all verified directly from first principles.

---

## Per-result and per-program verdicts

### 1. Lemma 1 and Section 2 setup (paper.md L33-L60) — **CORRECT**
- **Checked by:** Proof and own program (scratch/verify_cert_and_lemmas.py).
- **Reason:** All arithmetic for $\delta$, $e$, $m$, and $X = (\delta - 2e)/5$ holds: $\delta \in [0, q+3] \setminus \{1,3\}$ guarantees $X \in \mathbb{Z}_{\ge 0}$ and $X \le d \le d+1$, and double counting gives the exact 4-set count $X$. For $H$ with $m \ge 5$ and any $e \le 4$ kept rungs, $|T_u| \in \{3, 4\}$, every pair in $T_u$ has cyclic distance at most $5$, and $|T_u \triangle T_v| \ge 3$ for all distinct detectors $u \ne v$ (proved and exhaustively verified for $5 \le m \le 10$ over all subsets of $e \le 4$ kept rungs). The required outside degrees lie in $\{d-4, d-3\}$ with even sum when $nd$ is even; for degrees in $\{\beta, \beta+1\}$ with $\beta = d-4 \ge 1$, the Erdős–Gallai inequalities hold directly whenever $n - s \ge (\beta+1)^2/\beta = d - 2 + \frac{1}{d-4} < d + 9$. Conditions (a)–(c) imply $|T_u \triangle T_v| \ge 3$ for all remaining vertex pairs.

### 2. Section 3: Long triples (paper.md L62-L80) — **CORRECT** (assuming Simpson [Si])
- **Checked by:** Proof and own program (scratch/verify_details_and_graphs.py).
- **Reason:** The parity and size conditions $t' \ge 2D - 1$ and $t' \bmod 4 \in \{0,1\}$ ($D$ odd) or $\{0,3\}$ ($D$ even) match the exact necessary conditions for partitioning $\{1, \dots, 2t'\}$ into pairs with differences $\{D, \dots, D + t' - 1\}$. Setting $x_i = i$, $y_i = \alpha_i + D + t' - 1$, $z_i = \beta_i + D + t' - 1$ partitions $\{D, \dots, d\}$ into $t'$ sum triples with $d < s/2$ for all $s \ge 2d + 1$, which implies directly that the $t's$ cyclic translates $\{i, i+x_l, i+z_l\} \subset \mathbb{Z}_s$ are distinct, cover each detector $3t'$ times, share at most one element pairwise, and have all pairwise cyclic distances $\ge D$. Remaining incidences are $R$ at $a_i, b_i$ and $R+1$ at middle vertices.

### 3. Lemma 2 (paper.md L84-L101) — **GAP**
- **Checked by:** Proof, own program (scratch/verify_cert_and_lemmas.py), and rerunning programs/check_cert.py.
- **Statement and finite data:** The statement of Lemma 2 is **true**. Independently from the definitions, all 70 cells in data/cert.json cover every required $(R, e, m \bmod \kappa)$ with $\max s_1 = 152$, satisfy properties 1–4 and the core constraints ($|J| \ge 2D + P$, patch disjoint from $J$), and remain valid when prolonged by $+1, +2, +3, +5$ periods. The description of the 60 one-gadget and 10 two-gadget cells on line 101 also holds.
- **Exact missing step / counterexample in the proof (paper.md L99):** Line 99 claims: *"Otherwise $I_v$ contains a detector outside the core. Then it contains at most $2D-2$ detectors of the core, all of them next to the same end of the core, as the core is longer than $I_v$."*
  - **Counterexample to the stated implication:** Partition a cycle of length $100$ into core $J' = [10, 95]$ (length $86$) and complement $C = [96, 99] \cup [0, 9]$ (length $14$), and take $I_v = [94, 99] \cup [0, 12]$ (length $19$, $D = 10$). Then $|J'| = 86 > 19 = |I_v|$ and $I_v$ contains detectors outside $J'$, yet $I_v \cap J' = \{94, 95\} \cup \{10, 11, 12\}$ meets **both** ends of $J'$.
  - **Missing step needed to repair:** Because an arc $I_v$ meeting $C = \mathbb{Z}_s \setminus J'$ can touch both ends of $J'$ (without containing all of $J'$) only by containing the entire complement $C$, the required inequality is $|C| > |I_v| - 2$ (here $|C| = L + 2D \ge 2D > 2D - 1 = |I_v|$, which follows directly from removing the first $D$ and last $D$ detectors of the last periodic region in the definition of the core on line 93). Meanwhile, $|J| \ge 2D + P > 2D - 1$ ensures $I_v$ cannot cover $J'$ and that up to $2D-2$ detectors at one end of $J'$ map injectively into $J$ without meeting the opposite end.
- **Minor omission (paper.md L93-L95):** The prose does not explicitly state that each pattern triple $\{x,y,z\}$ satisfies $0 \le x < P$ (with $x < y < z < x+D$), which prevents negative multiples of $P$ from landing inside a periodic region; programs/check_cert.py L40 does enforce this condition.

### 4. Theorem (paper.md L17, L105-L132) — **CORRECT** (modulo the easily repaired proof gap in Lemma 2 and assuming Simpson [Si])
- **Checked by:** Proof and own program (scratch/verify_details_and_graphs.py).
- **Reason:** All 6 rows of the table on lines 109–116 cover all 12 pairs $(r, t \bmod 4)$, satisfy Simpson's residue condition, and satisfy $t' \ge 2D - 1$ for $d \ge 115$ (tight at $d = 115$ with $R = 13, D = 17, t' = 33$). Since $s \ge 2d + 1 \ge 231 \ge 152$ and $m \ge 47 \ge 5$, Lemma 2 and Section 3 apply, giving $(\ast)$ and $3K + \rho = 3(n-s) + X$. Since $X \ge 0$ and $\rho \in \{0,1,2\}$, $y = (X - \rho)/3 \in \mathbb{Z}_{\ge 0}$. The greedy enlargement of $3y$ long triples succeeds because $t's - \frac{d+1}{3} > 3t' + 6d \ge 3t' + 6(X-1)$ holds with wide margin (for $t' \ge 19$, $s \ge 2d+1$, $d \ge 115$), and $n - s \ge t's - \frac{d+1}{3} \ge d + 9$ meets Lemma 1. Independently constructed and verified 10 full $d$-regular ERR:IC graphs directly from the adjacency definition, including $d = 115$ ($n = 8864, 8900$), the exception cases $d = 116$ ($n = 9017$) and $d = 138$ ($n = 12751$), and all six values of $R$ in the $t' \equiv 0 \pmod 4$ class ($d \in \{117, 118, 119, 120, 122, 124\}$).

### 5. Corollary (paper.md L19-L27) — **CORRECT** (assuming AMR-2026-094 and AMR-2026-079 v2)
- **Checked by:** Proof, own program (scratch/verify_cert_and_lemmas.py), and rerunning programs/formula.py.
- **Reason:** The ranges $6 \le d \le 58$ (AMR-2026-094), $59 \le d \le 120$ (AMR-2026-079 v2), and $d \ge 115$ (Theorem) cover all $d \ge 6$. For $d \ge 24$, $k - 1 \ge 392 \ge d + 1$, so $k-1, k, k+1, k+2$ all satisfy $n \ge d+1$; $F(d, n) \le 2d$ iff $\eta = 2d(5d+3) - 15n \ge 0$ and $\eta \notin \{1, 3\}$; and $15k + \varrho = 2d(5d+3)$ is even so $k \equiv \varrho \pmod 2$. All parity cases match the closed form (also checked directly for $24 \le d \le 5000$ without assuming monotonicity of $F$).

### 6. Illustrative example after the Corollary (paper.md L29) — **WRONG**
- **Checked by:** Proof and own program (scratch/verify_cert_and_lemmas.py).
- **Concrete counterexample:** Line 29 states: *"For example, $n_0(120)=9649$, $n_0(126)=10635$ (here $\varrho=3$) and $n_0(1000)=667067$."* While $n_0(120) = 9649$, $n_0(126) = 10635$, and $n_0(1000) = 667067$ are correct, the parenthetical `(here \varrho=3)` for $d = 126$ is **false**:
  $$2 \cdot 126 \cdot (5 \cdot 126 + 3) = 252 \cdot 633 = 159516 = 15 \cdot 10634 + 6,$$
  so $k = 10634$ and $\varrho = 6 \notin \{1, 3\}$. Thus $n_0(126) = k + 1 = 10635$ is **not** an instance of the $\varrho \in \{1, 3\}$ exception. (Genuine examples with $d$ even and $\varrho \in \{1, 3\}$ are $d = 116$, where $2 \cdot 116 \cdot 583 = 135256 = 15 \cdot 9017 + 1$, giving $\varrho = 1$ and $n_0(116) = k = 9017$; and $d = 138$, where $2 \cdot 138 \cdot 693 = 191268 = 15 \cdot 12751 + 3$, giving $\varrho = 3$ and $n_0(138) = k = 12751$.)

### 7. Programs
- **programs/check_cert.py** (paper.md L95, L138, L177) — **CORRECT**. Checked by code audit, rerunning, and independent re-implementation in scratch/verify_cert_and_lemmas.py. Correctly rejects `-O`, checks all 70 cells, verifies set sizes, uniqueness (via pairwise intersection check on list indices), arc lengths $< D$ (and $\le 5$ for $T_u$), exact degrees, $\rho = \sum \text{need} \bmod 3 \le 2$, conditions (a)–(c) (via equivalent $|T_u \triangle X_i| \ge 3$), core size $\ge 2D + P$, patch–core disjointness, $\max s_1 = 152 \le 152$, and coverage of all 12 $(r, t \bmod 4)$ classes for $d \ge 115$.
- **programs/controls.py** (paper.md L139) — **CORRECT**. Checked by code audit and rerunning. Applies the 9 stated mutations and confirms `check_cert.py` accepts the original and rejects all 9 damaged copies.
- **programs/formula.py** (paper.md L140) — **CORRECT**. Checked by code audit (including proving $F(d, n)$ is nondecreasing in $n$), rerunning, and independent verification in scratch/verify_cert_and_lemmas.py.
- **programs/bbg.py** (paper.md L141) — **CORRECT**. Checked by code audit and rerunning (`python3 programs/bbg.py`: 0 failures across 6069 + 1575 sequences and parity checks).
- **programs/graphs.py** (paper.md L141) — **CORRECT**. Checked by code audit, rerunning `d = 121` via `bash run_checks.sh graphs` (matching output/graphs.txt), checking summary statistics of output/graphs.txt (234 graphs, $121 \le d \le 145$, $s - 2d \in [1, 18]$, $X \in [0, d]$, all 30 $(R, e)$ pairs present), and checking that its `sh` prolongation agrees with the mathematical core-splitting map $\phi$ on all 70 cells.
- **run_checks.sh** (paper.md L144) — **CORRECT**. Checked by code audit and rerunning both `bash run_checks.sh` and `bash run_checks.sh graphs` (both exited 0 with `ALL CHECKS PASSED`).
- **programs/per2.cpp** and **programs/patch5.cpp** (paper.md L142) — **CORRECT** (as auxiliary search tools not used in the proof). Inspected by reading; logic matches the stated backtracking search with random restarts.

---

## What was not checked

1. The original text and proof of **Simpson (1983) [Si]** for perfect Langford sequences (assumed, with necessity proved and concrete instances tested in both $t' \equiv 2D-1 \pmod 4$ and $t' \equiv 0 \pmod 4$).
2. The cited reports **AMR-2026-058**, **AMR-2026-075**, **AMR-2026-079** (Theorem 4 for $59 \le d \le 120$), **AMR-2026-094** (lower bound $L(d)$, Corollary 2, Theorem 3 for $6 \le d \le 58$), and **[JS3]** (assumed per instructions).
3. Compiling and running programs/per2.cpp and programs/patch5.cpp, and the exhaustive nonexistence claim for $R \in \{2, 3, 4, 5\}$ in the Remark on paper.md L103 (explicitly not used in the proof).
4. Re-generating all 234 graphs in output/graphs.txt via `graphs.py 121 146 1` (only the 18 graphs for $d = 121$ were rerun via `run_checks.sh graphs`, supplemented by 10 independently built and verified full graphs in scratch/verify_details_and_graphs.py).
