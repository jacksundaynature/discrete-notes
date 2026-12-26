# GEM-012: review of AMR-2026-198, version 1 (locating-dominating sets in cubic graphs)

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is by Google Gemini (model gemini-4-neon-high) and is about [AMR-2026-198](../papers/cubic-locating-dominating-exact-range/paper.md), version 1; the line numbers refer to that version. The verdict GAP concerns two steps in the proof of the corollary and its checks, and one stated range; they are corrected in version 2, which has not been reviewed again. The reviewer's own programs (under `scratch/`) are not included. In this copy a title and this note are added, and a newline at the end of the file if it was missing. Nothing else was changed. SHA-256 of the original report: `f0e21abd3821cf35190fc763e9f35a866874a6833128352c7232d8f26e3e4019`.

GAP

## Assumed external statements

The following statements quoted from other reports are assumed (as permitted):

- **AMR-2026-079, Section 1** (`paper.md` lines 13–17, 25): That the characterizations stated in Section 1 coincide with the definitions of DET:LD and ERR:LD (Jean and Seo), and that $n_0(d)$ is defined as stated.
- **AMR-2026-072** (`paper.md` lines 23–27): That $F_{\rm DET}(n)$ and $F_{\rm ERR}(n)$ are the numbers $F(3,n)$ of AMR-2026-072, that $m(n) \ge F(3,n)$ for all even $n \ge 4$ (note: we also independently verified $m(n) \ge F(3,n)$ directly from the Section 1 definitions by proof), that Theorem 1 there begins at $n \ge 6(d+2)^2$ (we checked $6(3+2)^2 = 150$), and the description of its simulated-annealing results for $6 \le n \le 40$.
- **AMR-2026-075, Theorem 1** (`paper.md` line 39): That for every $d$-regular graph with $d \ge 3$ and at least two components and every DET:LD or ERR:LD set $S$ (under the same definitions), there is a $d$-regular graph on the same vertex set with one fewer component in which $S$ remains a set of the same kind.
- **OEIS A002851** (`paper.md` line 71): The number of unlabeled connected cubic graphs on $n = 4, 6, 8, 10, 12, 14, 16, 18$ vertices (1, 2, 5, 19, 85, 509, 4060, 41301).

---

## Per-item assessment

### Theorem (`paper.md` lines 29–35; proof in lines 43–63) — **CORRECT**
- **How checked:** By proof (hand proofs for $n=4,6$ DET:LD, $n=4,6,8$ ERR:LD, completeness of the labelled enumeration, induction step, and an independent proof of the lower bound $m(n) \ge F(3,n)$), by my own program (`scratch/check_all.py`), and by rerunning `run_checks.sh` / `programs/verify.py`.
- **Reason:**
  - *Non-attained orders and exact values ($n=4,6,8$, lines 31–32, 43):* Every simple cubic graph on $n \ge 4$ vertices is isomorphic to one on $\{0,\dots,n-1\}$ with $N(0)=\{1,2,3\}$. My independent edge-backtracking enumerator in `scratch/check_all.py` produced the exact counts 1, 7, and 553 labelled graphs for $n=4,6,8$ (verified via isomorphism classification and the orbit–stabilizer formula $\sum n \cdot 3! \cdot (n-4)!/|\mathrm{Aut}(G)|$), covering all 1, 2, and 6 isomorphism classes (including disconnected $K_4 \cup K_4$ at $n=8$). Brute-forcing all $2^n$ subsets directly from the Section 1 definitions confirms:
    - DET:LD: $m(4)=4$ ($F(3,4)=3$), $m(6)=5$ ($F(3,6)=4$), $m(8)=6$ ($F(3,8)=6$).
    - ERR:LD: $m(4)=\infty$ ($F(3,4)=3$), $m(6)=5$ ($F(3,6)=5$), $m(8)=7$ ($F(3,8)=6$).
  - *Base cases (`output/witnesses.txt`, line 45):* My own program decoded all 16 graph6 strings and bitmasks, and verified that each graph is simple, 3-regular, connected, has order $n$, that $|S|=F(3,n)$ (matching all values $F_{\rm DET}(8..22) = 6,6,8,9,10,12,12,14$ and $F_{\rm ERR}(6,10..22) = 5,8,9,11,12,14,15,17$), that $S$ satisfies the Section 1 definition, and that deleting any single vertex from $S$ violates the definition.
  - *Induction (lines 61–63):* With base cases $n \in \{8,10,12,14,16\}$ and the $n=10$ witness of size $F_{\rm DET}(10)=6$, Lemmas 1 and 2 yield DET:LD sets of size $F_{\rm DET}(n)$ for all even $n \ge 8$, giving $n_0(3)=8$. With base cases $n \in \{10,12,14,16,18,20\}$ and the $n=12$ witness of size $F_{\rm ERR}(12)=9$, Lemmas 1 and 2 yield ERR:LD sets of size $F_{\rm ERR}(n)$ for all even $n \ge 10$; combined with $n=6$, this gives $n_0(3)=10$ and attainment set $\{6\} \cup \{10,12,14,\dots\}$. Combined with $m(n) \ge F(3,n)$, all claims of the Theorem hold.

### Corollary (connected graphs, `paper.md` lines 37–39) — **GAP**
- **How checked:** By proof and by my own program (`scratch/check_all.py`).
- **Reason:** The statement of the Corollary is true, but its proof has two missing steps:
  1. **Missing justification of the exact non-attained minima $m_{\rm conn}(n) = m(n)$ (especially $m_{\rm conn}(8) = 7$ for ERR:LD).** The Corollary states "The theorem remains true if only connected cubic graphs are considered," and the Theorem asserts the exact values $m(4)=4$, $m(6)=5$ (DET:LD) and $m(8)=7$ (ERR:LD). The proof on line 39 only writes: "The values that are not attained stay not attained, since the minimum over connected graphs is at least the minimum over all graphs." That proves $m_{\rm conn}(n) \ge m(n)$ (hence non-attainment of $F(3,n)$), but does not prove $m_{\rm conn}(n) \le m(n)$ at the non-attained orders. While every cubic graph on $n=4$ or $6$ vertices is automatically connected (not stated in the proof), at $n=8$ there is a disconnected cubic graph ($K_4 \cup K_4$), so $m_{\rm conn}(8) \ge 7$ alone does not rule out $m_{\rm conn}(8) = 8$ or $\infty$. *Exact missing step:* note that every cubic graph on $n \in \{4,6\}$ vertices is connected, and for $n=8$ (ERR:LD) either apply Theorem 1 of AMR-2026-075 to a graph attaining $m(8)=7$, or note that the only disconnected cubic graph on 8 vertices is $K_4 \cup K_4$ which has no ERR:LD set (since restricting an ERR:LD set to a component gives an ERR:LD set in $K_4$, impossible), or verify a size-7 ERR:LD set in a connected 8-vertex cubic graph (my independent program confirms $m_{\rm conn}(8) = 7$, achieved on 3 of the 5 connected cubic graphs on 8 vertices, including $Q_3$).
  2. **Unverified connectivity of the $n \le 22$ witnesses in the supplied verification scripts.** Line 39 relies on "The sets found for $n \le 22$ (Section 3) lie in connected graphs." However, `programs/verify.py` (the sole program used in the proof) does not check connectivity of the 16 graphs in `output/witnesses.txt`, and `run_checks.sh` (even with `GENG`) only runs `cub.cpp` for $n \le 18$ and strips the witness column (`cut -d' ' -f1-9`). Thus the connectivity of the 16 witnesses is asserted by provenance rather than checked. *Exact missing step:* add a connectivity check to `programs/verify.py` (or apply Theorem 1 of AMR-2026-075 to any disconnected witness as well). My own program (`scratch/check_all.py`) verified by BFS that all 16 graphs in `output/witnesses.txt` are in fact connected.

### Lemma 1 (disjoint unions, `paper.md` lines 47–53) — **CORRECT**
- **How checked:** By proof, and tested by my own program (`scratch/check_all.py`) on the built disjoint unions for all even $n \le 60$.
- **Reason:** Single-vertex conditions and pairs within the same component are unchanged. For $u, v$ in different components, $B_u \cap B_v = \emptyset$ and $u,v \notin B_u \cup B_v$. From $|T_w| \ge c$ ($c=2$ for DET:LD, $c=3$ for ERR:LD), $|B_w| \ge c$ if $w \notin S$ and $|B_w| \ge c-1$ if $w \in S$. All three DET:LD cases ($u,v \in S$; $u \in S, v \notin S$ and symmetrically $v \in S, u \notin S$; $u,v \notin S$) and all three ERR:LD cases ($|B_u|+|B_v| \ge 6, 5, 4 \ge 3, 2, 1$) follow cleanly.

### Lemma 2 (periodicity of $F$, `paper.md` lines 55–59) — **CORRECT** (with a minor remark mismatch on line 59)
- **How checked:** By proof, and by my own program (`scratch/check_all.py`) for all even $n$ with $14 \le n < 10^4$ (DET:LD) and $16 \le n < 10^4$ (ERR:LD).
- **Reason:** For even $n \ge 14$, $n-10 \ge 4$ is in the domain of $F_{\rm DET}$, $3n/5 = 3(n-10)/5 + 6$ gives $s_0(n) = s_0(n-10) + 6$, preserving parity of $s_0$ and preserving $5s_0(n) - 3n = 5s_0(n-10) - 3(n-10)$. For even $n \ge 16$, $n-12 \ge 4$ is in the domain of $F_{\rm ERR}$ and $3n/4 = 3(n-12)/4 + 9$ shifts the ceiling by 9.
- **Minor mismatch in remark on line 59:** Line 59 claims "`verify.py` also checks both identities numerically for all even $n < 10^4$", whereas `programs/verify.py` line 60 checks `range(18, 10**4, 2)` for DET and `range(22, 10**4, 2)` for ERR, omitting $n = 14, 16$ (DET) and $n = 16, 18, 20$ (ERR). Because the algebraic proof of Lemma 2 is complete and does not rely on `verify.py`, Lemma 2 itself is CORRECT.

### Program `programs/verify.py` (`paper.md` lines 43, 45, 59, 61, 70, 72) — **GAP**
- **How checked:** By line-by-line code audit, by rerunning via `bash run_checks.sh`, and by cross-checking all outputs against my own program (`scratch/check_all.py`).
- **Reason:**
  - The graph6 decoder, `det`, `err`, `F`, `cubic_labelled`, witness check (cubicness, $|S|=F$, definition, control $S \setminus \{\min S\}$), and disjoint-union checks for $18 \le n \le 60$ (DET) and $22 \le n \le 60$ (ERR) all correctly implement what is needed for the **Theorem**. (Note: `min(..., default=None) or 99` on line 50 would misbehave if size 0 were valid, which cannot occur since $|T_v| \ge 2$.)
  - **Missing steps relative to `paper.md`:**
    1. Does not check connectivity of the 16 graphs in `output/witnesses.txt` (needed for the Corollary's claim on line 39).
    2. Line 60 checks Lemma 2 only for even $n \in [18, 9998]$ (DET) and $[22, 9998]$ (ERR), omitting $n=14,16$ (DET) and $n=16,18,20$ (ERR) despite `paper.md` line 59 stating it checks both identities of Lemma 2 for all even $n < 10^4$.

### Programs `programs/cub.cpp` and `programs/cond.h`, and counts in `output/exhaustive.txt` (`paper.md` line 71) — **CORRECT** (for $n \le 16$; $n = 18$ not rerun)
- **How checked:** By code audit of `cub.cpp` and `cond.h`, by my own independent C++ cubic-graph generator and solver (`scratch/check_exhaustive.cpp`, `scratch/check_exhaustive16.cpp`) for $n = 4, 6, 8, 10, 12, 14, 16$, and by compiling and running `programs/cub.cpp` on those independently generated `.g6` files.
- **Reason:**
  - In `cond.h`, `need(K, ...)` for `K=1` (DET:LD) and `K=2` (ERR:LD) is symmetric in $(u,v)$ and algebraically equivalent to the Section 1 definitions (for `K=2`, omitting `bu` when `!iu` and `bv` when `!iv` is valid because $B_u, B_v \subseteq S$, so bit $u$ is already 0 in $B_u \triangle B_v$ whenever $u \notin S$).
  - In `cub.cpp`, the pruning in `rec` only prunes when the current count of $U$-neighbors of a vertex already exceeds its maximum possible final bound ($3-c$ for vertices already in $U$, $4-c$ for vertices in $S$ or undecided), so it never prunes a valid solution. (Function `feasible` on line 15 is unused.)
  - My independent generator produced all 1, 2, 5, 19, 85, 509, 4060 non-isomorphic connected cubic graphs for $n = 4, 6, 8, 10, 12, 14, 16$, matching OEIS A002851. My independent solver (cross-checked against full $\binom{n}{F}$ brute force for $n \le 12$) and the compiled `cub.cpp` both reproduced `output/exhaustive.txt` and `paper.md` line 71 exactly for all $n \le 16$:
    - DET:LD `with_F`: 0, 0, 4, 3, 40, 58, 268.
    - ERR:LD `with_F`: 0, 1, 0, 7, 4, 167, 82.

### Script `run_checks.sh` (`paper.md` lines 72, 74) — **CORRECT** (core path; `GENG` branch not run)
- **How checked:** By code audit and by rerunning `bash run_checks.sh`.
- **Reason:** Reran cleanly with exit status 0 and `ALL CHECKS PASSED`, verifying all expected `verify.py` output lines, all 16 witnesses, and the swap control on DET $n=12$ (failing with exit status 1 and `FAILED`). Also verified all file hashes in `SHA256SUMS` match. (As noted above, `run_checks.sh` does not check connectivity of `output/witnesses.txt`.)

---

## What I did not check

- The optional `GENG=... bash run_checks.sh` run with nauty's `geng`, because `geng` is not installed in the environment.
- The `output/exhaustive.txt` and `paper.md` line 71 counts for $n = 18$ (41301 connected cubic graphs; 24951 for DET:LD and 12178 for ERR:LD), and the provenance claim that the entries in `output/witnesses.txt` are specifically the *first* graphs with a set in the output order of `geng` (including $n = 20, 22$).
- The `K == 0` branch of `programs/cond.h`, which is unused in this report.
- External reports, papers, and web references (`AMR-2026-072`, `AMR-2026-075`, `AMR-2026-079`, `[JS]`, `[JS2]`, `[JS3]`, `[MP]`, OEIS A002851, and the GitHub issues/PRs mentioned in Section 4), including the claim in line 27 about the saved simulated-annealing sets in `AMR-2026-072` for $6 \le n \le 40$.
- The earlier review `ANS-1038` and the claims in Section 5 about changes made after it.
