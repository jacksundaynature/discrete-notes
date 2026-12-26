# GEM-019: review of AMR-2026-190

> *Editorial note (2026-12-27; added on publication, not part of the report).* The report is by Google Gemini (model gemini-4-neon-high) and is about [AMR-2026-190](../papers/zero-sum-modulo-p-not-p2/paper.md), version 1. The programs in `scratch/` that it mentions are not included. In this copy a title and this note are added, and progress messages before the verdict are left out. A command in formulas is replaced. Nothing else was changed. SHA-256 of the original report: `087ec0bea0aad45170279b8aa7d5484b0aca20639ec805a19b4d51ceadbca658`.

CORRECT

### Assumed external statements

The following results quoted in `paper.md` (lines 9, 23, 34, 42, 46) from Sun (arXiv:2606.18234) and Li, Ling, Sun, and Zhu (arXiv:2610.19965v1) were assumed (though the lower bound and $w_1(p)=2p-1$ for $p\in\{2,3,5\}$ and $w_2(3)=9$ were also verified directly):

- Li et al., Lemma 3.1: $w_r(n) \ge 2r(n-1)+1$ for all $r \ge 1, n \ge 2$.
- Sun (arXiv:2606.18234): $w_1(p) = 2p-1$ for prime $p$ (and equality for $r=1$).
- Quoted equality cases in line 9 ($n=2$; and $r=2$, $n=2^k3^\ell p$ with $p$ prime) and the literature references in Section 6 (lines 52–56). Note that the proofs in Sections 2–4 only rely on $w_1(p)=2p-1$ and $w_r(p)\ge 2r(p-1)+1$ (plus $w_1(3)=5, w_2(3)=9$ for the non-spanning branch of `check_noSym.cpp`, which are also established computationally).

---

### Claims, proofs, and numbers in `paper.md`

- **Definitions and basic properties (`paper.md`, lines 9–11):** CORRECT.
  - Checked by proof. Badness is hereditary under taking subsequences because any nonempty subsequence of a subsequence is a nonempty subsequence of the original sequence; thus $w_r(n)-1$ is the maximum length of a bad sequence. Both $\sum_{i\in I} a_i \equiv 0 \pmod p$ and $\sum_{i\in I} a_i \equiv 0 \pmod{p^2}$ depend only on $a_i \bmod p^2$.

- **Lemma 1 (`paper.md`, lines 14, 19–30):** CORRECT.
  - Checked by proof and tested by my own program.
  - Since every $b_i \in \mathbb F_p^r \setminus \{0\}$ and $p-1 \ge 1$, any $v$ occurring at least $p-1$ times satisfies $v \ne 0$. A coordinate projection where $v$ is nonzero gives a linear form $f: (\mathbb Z/p^2)^r \to \mathbb Z/p^2$ with $f(\tilde v) \in (\mathbb Z/p^2)^\times$. For terms on the line $\langle v\rangle$, $b_i = \lambda_i v$ with $\lambda_i \in \mathbb F_p^\times$, so $p \nmid f(a_i)$; by $w_1(p) = 2p-1$, at most $2p-2$ terms lie on $\langle v\rangle$ (since $\sum f(a_i) \equiv 0 \pmod p$ implies $\sum \lambda_i \equiv 0 \pmod p$ in the field $\mathbb F_p$, hence $\sum b_i = 0$, while $\sum f(a_i) \not\equiv 0 \pmod{p^2}$ gives $\sum a_i \ne 0$ in $G$). Thus at least $2r(p-1)+1 - 2(p-1) = 2(r-1)(p-1)+1 = w_{r-1}(p)$ terms lie off $\langle v\rangle$ (and are disjoint from $K$).
  - Setting $w = \tilde v - p\sum_{k\in K} d_k$ and $c_k = d_k + \sum_{j\in K} d_j$ gives $a_k = w + p c_k$ and $\sum_{k\in K} c_k = p\sum_{j\in K} d_j \equiv 0 \pmod p$ (valid for all primes $p \ge 2$, including $p=2$ where $w = a_1$ and $c_1 \equiv 0 \pmod 2$). Because $w \equiv v \not\equiv 0 \pmod p$, $w$ extends to a $\mathbb Z/p^2$-basis of $G$, so $G/\langle w\rangle \cong (\mathbb Z/p^2)^{r-1}$ and terms off $\langle v\rangle$ project to elements nonzero mod $p$. By $w_{r-1}(p) = 2(r-1)(p-1)+1$, a nonempty set $I$ off $\langle v\rangle$ satisfies $\sum_I a \in (\langle w\rangle + pG) \setminus \langle w\rangle$, i.e., $\sum_I a = \mu w + p h$ with $h \bmod p \notin \langle v\rangle$ (verified equivalence: $p h \in \langle w\rangle \iff h \bmod p \in \langle v\rangle$).
  - Choosing $j \in \{0,\dots,p-1\}$ with $\mu+j = p\tau$, for any $j$-subset $K' \subseteq K$ (which exists since $|K|=p-1$ and is disjoint from $I$), $\sum_{I\cup K'} a = p(\tau\tilde v + h + c_{K'})$ in $G$ (since $p w = p\tilde v$). For $j=0$ or $j=p-1$, $c_{K'} \equiv 0 \pmod p$, so $\tau v + h + c_{K'} \not\equiv 0 \pmod p$ because $h \bmod p \notin \langle v\rangle$. For $0 < j < p-1$, either all $c_k \equiv c \pmod p$ (forcing $(p-1)c \equiv 0 \pmod p \implies c \equiv 0 \pmod p$) or there exist distinct $x, y \in K$ with $c_x \not\equiv c_y \pmod p$; taking a $(j-1)$-subset $S \subseteq K \setminus \{x,y\}$ (valid since $0 \le j-1 \le p-3 = |K\setminus\{x,y\}|$) yields $K'_1 = S\cup\{x\}$ and $K'_2 = S\cup\{y\}$ with $c_{K'_1} \not\equiv c_{K'_2} \pmod p$, so at least one gives a nonzero sum in $G$.
  - Additionally tested the exact constructive step of Lemma 1 on 100 random instances each for $(p,r) = (2,2), (2,3), (3,2), (5,2)$ using my own Python script; every instance produced a valid witness subset.

- **Corollary 2 (`paper.md`, lines 16, 34):** CORRECT.
  - Checked by proof. Induction on $r \ge 1$: base case $r=1$ is $w_1(2)=3$ (Sun's theorem). For $r \ge 2$, assuming $w_{r-1}(2) = 2(r-1)+1$, Lemma 1 with $p=2$ ($p-1=1$) implies a bad sequence of length $\ge 2r+1$ contains no vector of $\mathbb F_2^r$ at all, contradiction. Hence $w_r(2) \le 2r+1$; combined with the lower bound $w_r(2) \ge 2r+1$ (line 9), $w_r(2) = 2r+1$.

- **Section 3 reduction for $p=3$ (`paper.md`, line 36):** CORRECT.
  - Checked by proof. Under Lemma 1's hypotheses ($r \ge 2$, $w_{r-1}(3) = 4(r-1)+1$), a bad sequence of length $\ge 4r+1$ cannot have two equal terms mod $3$ (Lemma 1). If $b_1 = v$ and $b_2 = -v$, then $\{1,2\}$ has $b$-sum $0$, so badness forces $a_1 + a_2 = 0$ in $G = (\mathbb Z/9)^r$, i.e. $a_2 = -w$ where $w = a_1$. As in Lemma 1, at most $2p-2 = 4$ terms lie on $\langle v\rangle$, so at least $4(r-1)+1 = w_{r-1}(3)$ terms lie off $\langle v\rangle$. The quotient by $\langle w\rangle$ produces a nonempty subset $I$ off $\langle v\rangle$ (hence disjoint from $\{1,2\}$) with $\sum_I a = \mu w + 3h$ and $h \bmod 3 \notin \langle v\rangle$. Adding $\emptyset$, $\{2\}$ (adding $-w$), or $\{1\}$ (adding $+w$) according as $\mu \equiv 0, 1, 2 \pmod 3$ gives a nonempty subsequence summing to $3(\tau w + h)$ for some $\tau$, which is $0 \bmod 3$ and nonzero in $G$ since $\tau v + h \not\equiv 0 \pmod 3$.

- **Section 4, "The test" (`paper.md`, line 40):** CORRECT.
  - Checked by proof and by my own program.
  - Writing $a_i = \tilde b_i + p c_i \pmod{p^2}$ with fixed lifts $\tilde b_i \in \mathbb Z^r$, a nonempty $I$ with $\sum_I b_i = 0$ has $\frac{1}{p}\sum_I \tilde b_i \in \mathbb Z^r$, and $\sum_I a_i \equiv 0 \pmod{p^2} \iff \sum_I c_i \equiv -\frac{1}{p}\sum_I \tilde b_i \pmod p$. Since the coordinates of $c_i$ are independent, a bad lift exists iff the $r$ linear systems over $\mathbb F_p$ (same coefficient matrix, one RHS per coordinate) are all consistent.
  - Subsequence heredity, invariance under $GL_r(\mathbb F_p)$ (every matrix in $GL_r(\mathbb F_p)$ lifts entrywise to a matrix with unit determinant mod $p^2$, hence in $GL_r(\mathbb Z/p^2)$), and independence of ambient rank (projection onto a $d$-dimensional subspace containing the $b_i$ preserves bad lifts, and zero-padding reverses it) are all valid.
  - Independently verified exact equivalence between the linear-system test and brute-force search over all lifts $c \in (\mathbb F_p^r)^k$ on all 34 multisets for $(p,r)=(2,2), k\le 4$ and all 20 multisets for $(p,r)=(3,1), k\le 5$.

- **Theorem 3, the case $r=3$: $w_3(3)=13$ (`paper.md`, lines 15, 42):** CORRECT.
  - Checked by proof, by my own program, and by rerunning the supplied programs (`wbad.cpp`, `check_noSym.cpp`).
  - My own C++17 verifier (independent non-reduced row-echelon $\mathbb F_3$ solver, non-Gray-code subset-sum DP, fixed basis $e_1,e_2,e_3$, no further symmetry) confirmed the exact node counts of `output/check_r3.txt` at every length $4$–$13$ (including 1 bad spanning sequence of length 12, verified by brute-force lift check, and 9 tested / 0 bad at length 13). Non-spanning sequences lie in rank $\le 2$, where my own verifier independently confirmed maximal bad lengths $4$ ($r=1$) and $8$ ($r=2$). Rerunning `wbad.cpp` and `check_noSym.cpp` reproduced `output/p3r3.txt` (1 class at length 12, 0 at length 13) and `output/check_r3.txt` exactly (up to timestamps). With $w_3(3) \ge 13$, $w_3(3)=13$.

- **Theorem 3, main part: $w_4(3)=17$ (`paper.md`, lines 13, 44):** CORRECT.
  - Checked by proof, by my own program, and by rerunning `wbad_lines.cpp` (and spot-checking `check_noSym_r4lines.cpp`).
  - By $w_3(3)=13$ and Section 3, any bad sequence of length 17 in $\mathbb Z^4$ has at most one term on each line $\{v,-v\}$, and hence so does any 13-term subsequence.
  - My own independent C++17 verifier enumerated all spanning line-distinct bad-liftable sequences in $\mathbb F_3^4 \setminus \{0\}$ up to length 13 (fixing a basis $e_1,\dots,e_4$ and using only $S_4$ coordinate-permutation symmetry on the 5th element to reduce to 12 branches, with all subsequent elements required to have $S_4$-canonical code at least that of the 5th element and strictly increasing code). It found maximum length 12 (2,399 bad sequences of length 12; maximal witness verified by explicit lift and brute-force check over all $2^{12}-1$ subsets) and 39,459 tested / 0 bad at length 13. Non-spanning sequences lie in rank $\le 3$, where my own verifier independently confirmed maximum line-distinct length 9 (both with and without $S_3$ reduction; 0 bad at length 10).
  - Rerunning `wbad_lines.cpp` for $r=3$ and $r=4$ matched `output/lines_p3r3.txt` (max length 9, 0 at length 10) and `output/lines_p3r4.txt` (max length 12, 7 classes at length 12, 0 at length 13) identically (up to timestamps). With $w_4(3) \ge 17$, $w_4(3)=17$.

- **Section 4, Controls (`paper.md`, line 46):** CORRECT.
  - Checked by my own program and by rerunning `wbad.cpp` and `verify_lower.py`.
  - Rerunning `wbad.cpp` on `(2,2), (2,3), (3,1), (3,2), (5,1), (5,2)` reproduced `output/controls.txt` identically (up to timestamps), giving maximal bad lengths $4, 6, 4, 8, 8, 16$, i.e. $w_r(p) = 5, 7, 5, 9, 9, 17 = 2r(p-1)+1$.
  - My own C++17 verifier independently confirmed maximal bad lengths $4, 6, 4, 8, 8$ for $(2,2), (2,3), (3,1), (3,2), (5,1)$. My own Python script independently constructed explicit lifts and brute-force verified every maximal example in `output/controls.txt`, including $(5,2)$ at length 16 ($2^{16}-1$ subsets).
  - Rerunning `verify_lower.py` reproduced `output/verify_lower.txt` (`True`, `False`, `False`).

- **Section 5, open-problem remark and numbers (`paper.md`, line 50):** CORRECT.
  - Checked by proof and by my own programs.
  - Proof check: if every line-distinct bad sequence for $p=3$ in rank $r$ has length at most $4r$, then by induction on $r$ using Section 3, $w_r(3) = 4r+1$ for all $r$.
  - Maximal line-distinct bad lengths for $p=3$ and $r=1,2,3,4$ are indeed $1, 4, 9, 12$: $r=1, 2$ were verified exhaustively by my own Python script; $r=3, 4$ were verified exhaustively by my own C++17 verifier and by rerunning `wbad_lines.cpp`.
  - Randomized greedy lower bounds $15$ ($r=5$) and $18$ ($r=6$): my own Python script verified that the saved length-15 witness in `output/search_r5.txt` and length-18 witness in `output/search_r6.txt` are nonzero mod 3, line-distinct, and admit explicit lifts in $(\mathbb Z/9)^r$ verified bad by brute force over all $2^{15}-1 = 32{,}767$ and $2^{18}-1 = 262{,}143$ nonempty subsets.

---

### Supplied programs

- **`programs/wbad.cpp` (`paper.md`, lines 42, 46):** CORRECT.
  - Checked by code audit and rerunning (all controls and $p=3, r=3$ reproduced `output/controls.txt` and `output/p3r3.txt` identically except timings).
  - `Sys::add` maintains exact RREF over $\mathbb F_p$ for $k$ unknowns and $R$ right-hand sides; `feasible` uses reflected binary Gray code to visit every nonempty subset exactly once and sets RHS to $(p - (\lfloor \sum \tilde b_{i,j}/p\rfloor \bmod p)) \bmod p$; `canon` computes the lexicographically minimal sorted multiset over all ordered bases of $\mathrm{span}(\text{supp}(b))$ drawn from $\text{supp}(b)$, which is a true $GL_r(\mathbb F_p)$ canonical form (preserving orbits even when $\text{rank} < R$). Array bounds ($V \le 1024$, $k+R \le 48$, $P,R \le 8$) and bit shifts (`1ULL << last`) are safe for all runs in `run_all.sh`.

- **`programs/wbad_lines.cpp` (`paper.md`, line 44):** CORRECT (for $p=3$, the only prime used in the paper and `run_all.sh`).
  - Checked by code audit and rerunning (reproduced `output/lines_p3r3.txt` and `output/lines_p3r4.txt` identically except timings).
  - Uses the same `Sys`, `feasible`, and `canon` as `wbad.cpp`, adding the filter `u == v || addt[u][v] == 0` when `argc > 4`, which for $p=3$ enforces at most one vector per line $\{v,-v\}$ (note: for $p \ge 5$ this condition would only forbid $\pm u$, not all scalar multiples, but the program is only invoked with $p=3$). Since $GL_r(\mathbb F_3)$ preserves the line-distinct property and `feasible` is $GL_r(\mathbb F_3)$-invariant, testing `feasible` before `canon` is sound.

- **`programs/check_noSym.cpp` (`paper.md`, line 42):** CORRECT.
  - Checked by code audit, rerunning (reproduced `output/check_r3.txt` bit-for-bit), and cross-checking against my own C++17 verifier.
  - Fixes a basis $\{e_1, e_2, e_3\}$ (`1, 3, 9`) and enumerates nondecreasing extensions in $\{1,\dots,26\}$ up to length 13, pruning infeasible prefixes. Uses incremental RREF over $\mathbb F_3$ with RHS `+(s[j]/3)%3` (solving $\sum c_i \equiv +(s/3) \pmod 3$, which is consistent iff $\sum c_i \equiv -(s/3) \pmod 3$ is consistent). All array bounds (`L=13 <= 20`, `R=3`, `signed char` intermediate values promoted to `int` and reduced mod 3) are safe.

- **`programs/check_noSym_r4lines.cpp` (`paper.md`, line 44):** CORRECT.
  - Checked by code audit, rerunning 7 spot-checked branches (`v = 1, 4, 5, 7, 10, 40, 80`, all matching `output/check_r4/branch_v.txt` bit-for-bit), and independent full verification of the same mathematical statement by my own C++17 program.
  - Fixes a basis $\{e_1,e_2,e_3,e_4\}$ (`1, 3, 9, 27`), forbids any vector on the same line $\{u, -u\}$ as an already chosen vector, partitions the 5th element into `[LO, HI)` across `v = 1..80`, and enumerates strictly increasing extensions up to length 13. Uses the same valid incremental $\mathbb F_3$ RREF with `R=4` (RHS columns `20..23` fit exactly in `array<signed char, 24>`).

- **`programs/summarize_r4.py` (`paper.md`, line 44):** CORRECT.
  - Checked by code audit and rerunning on `output/check_r4` (reproduced `output/check_r4_summary.txt` bit-for-bit). Strictly checks presence of `branch_1.txt` through `branch_80.txt`, rows for lengths 5–13, exactly one footer per file, and `B[13] == 0` with `T[13] > 0`.

- **`programs/verify_lower.py` (`paper.md`, line 46):** CORRECT.
  - Checked by code audit and rerunning (reproduced `output/verify_lower.txt` bit-for-bit). Directly tests all nonempty subsets in $\mathbb Z^3$ for two copies each of $\pm e_1, \pm e_2, \pm e_3$ and rejects both altered controls.

- **`programs/search_lines.cpp` (`paper.md`, line 50):** CORRECT (for its stated purpose as a randomized lower-bound search for $p=3$ and $r \le 6$).
  - Checked by code audit and brute-force verification of its saved witnesses in `output/search_r5.txt` and `output/search_r6.txt`. Uses the same `feasible` routine as `wbad.cpp` and enforces `u == v || addt[u][v] == 0` (exact line-distinctness for $p=3$); array dimensions (`V <= 1024`, `k+R <= 48`, `b.size() <= 26`) are safe for $p=3, r \in \{5,6\}$ ($V = 243, 729$).

---

### What I did not check

- I did not rerun all 80 branches of `programs/check_noSym_r4lines.cpp` (only 7 spot-checked branches: `v = 1, 4, 5, 7, 10, 40, 80`), because the full 80-branch run exceeds the 5-minute-per-run limit (as noted in `run_all.sh`, ~10 minutes). Instead, I independently proved the same $r=4$ line-distinct upper bound in 18.6 seconds using my own C++17 verifier and reran `programs/wbad_lines.cpp` in full.
- I did not independently write a separate exhaustive enumerator for the control case $(p,r) = (5,2)$ without `wbad.cpp` (I checked $(5,2)$ by auditing and rerunning `wbad.cpp` and independently brute-force verifying its length-16 witness).
- I did not rerun the randomized heuristic `programs/search_lines.cpp` (I audited its code and independently brute-force verified its saved length-15 and length-18 witnesses).
- I did not verify the external papers or Lean repositories cited in Sections 1 and 6 (Sun arXiv:2606.18234, Li et al. arXiv:2610.19965v1, AFTD platform Lean files, or GitHub/literature search claims).
