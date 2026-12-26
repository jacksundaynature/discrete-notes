# ANS-1038: review of a working note with the theorem of AMR-2026-198 (fault-tolerant locating-dominating sets in cubic graphs)

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note in English with the theorem, proof and programs of [AMR-2026-198](../papers/cubic-locating-dominating-exact-range/paper.md), which is not published; the line numbers refer to it. The published text was written afterwards and has not been reviewed. The programs of the reviewer are not included. In this copy the title is replaced, and internal names of files or requests are replaced by descriptions. Apart from this, this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `42f43ce447c2d3db2ecb3aad18591dac57b8891dd2e20067395b490660ebbb61`.

**Verdict — CORRECT, computer-assisted.** The thresholds are \(n_0(3)=8\) for DET:LD and \(n_0(3)=10\) for ERR:LD. Both values also hold for connected cubic graphs. I found two wording errors in `NOTE.md` and a limitation in the optional reproduction script. None affects the theorem.

I reviewed the frozen files named in the request. The prefix `b22b350c` matches the SHA-256 of `SHA256SUMS` itself. All eight entries passed verification, including `NOTE.md` with prefix `1bb35626`. Line numbers below refer to this version.

## 1. Definitions, lower bounds and quantifiers — CORRECT, PROVED

`NOTE.md` lines 4–6, 10–12 and 34. AMR-2026-079, §1, lines 15–31 of its version 2. AMR-2026-072, Theorem 1 and the table at lines 28–44 of its text.

For each kind \(K\), the quantity being minimized is
\[
m_K(n)=\min\{|S|:G\text{ is a finite simple cubic graph of order }n,\ 
S\text{ is a }K\text{ set in }G\},
\]
with minimum \(+\infty\) for an empty family. Disconnected graphs are allowed. Attainment means that **some** graph and set realize \(F_K(3,n)\). The threshold is the least **even** \(N\) such that attainment holds at every even \(n\ge N\). This agrees with report 079 and with the computation. The relevant positive orders start at 4.

The two formulas in line 6 and `src/verify.py` lines 34–36 agree with report 079. Here is an independent proof of the cubic lower bounds. Write \(s=|S|\), \(B_v=N(v)\cap S\), and \(H=G[S]\).

- **ERR:LD.** Every vertex has at least three detectors in its closed neighborhood. Each detector contributes to four closed neighborhoods, so \(4s\ge3n\).
- **DET:LD.** Every detector has degree at least one in \(H\). Put \(h=\sum_{u\in S}(\deg_H(u)-1)\), and let \(t\) count outside vertices with two-element traces. All remaining outside traces have size three. Counting edges across the cut gives \(2s-h=3(n-s)-t\), hence \(5s-3n=h-t\). Two size-two traces must be disjoint. None can contain the neighbor in \(H\) of a leaf, by the mixed-pair condition. The leaves have distinct neighbors because their open detector neighborhoods differ. With \(\ell\) leaves, \(2t\le s-\ell\le h\). Thus \(5s-3n\ge0\). If \(s\) is odd, then \(h=2|E(H)|-s\) is odd. Slack at most one would force \(h=1,t=0\). The unique degree-two vertex would have two leaf neighbors with identical open detector neighborhoods, impossible. This proves the extra unit in line 6.

Report 072 gives \(6(3+2)^2=150\) as the start of its general large-order guarantee. It also records individual smaller cases. Report 079, Theorems 1–2 and §10, covers \(d\ge4\) and explicitly leaves out \(d=3\). The combined scope claimed in line 12 follows.

## 2. Small orders and the ERR:LD gap — CORRECT, COMPUTED

`NOTE.md` lines 10–16 and 34. `src/verify.py` lines 18–32 and 37–55. `out/run_checks.out` lines 1–6.

| \(n\) | Labelled graphs with prescribed \(N(0)\) | Disconnected among them | DET \(F\) | DET minimum | ERR \(F\) | ERR minimum |
|---:|---:|---:|---:|---:|---:|---:|
| 4 | 1 | 0 | 3 | 4 | 3 | No set |
| 6 | 7 | 0 | 4 | 5 | 5 | 5 |
| 8 | 553 | 1 | 6 | 6 | 6 | 7 |

**PROVED — completeness of the enumeration.** Label any vertex 0 and its three distinct neighbors 1, 2, 3. This works in every component configuration. At entry to `rec(v)`, all edges incident with earlier vertices have been decided and their degrees are three. The missing neighbors of \(v\) must be larger vertices with spare degree. Lines 44–48 try every possible subset of the required size and undo precisely those additions. Every completion determines a unique branch at each step. The terminal copy is a simple cubic graph. The one disconnected labelled example at order 8 is \(K_4\sqcup K_4\) with the first copy on \(\{0,1,2,3\}\).

**COMPUTED — independent replication.** I chose \(3n/2-3\) edges from all pairs on \(\{1,\ldots,n-1\}\), retained residual degrees \(2,2,2,3,\ldots,3\), and tested every subset for each retained graph. I used detector reports with distinct symbols for self, neighbor and absence. I checked collisions after at most one deletion for DET and at most one coordinate error for ERR, including the empty event. This reproduced the table. At order 8 there were 3,024 valid DET graph–set pairs of size six, zero ERR pairs of size six and 3,072 ERR pairs of size seven. Report 072’s `output/run_checks.out` lines 1–3 also agree.

**WRONG — literal description of the subset loop.** Line 16 says “and through all subsets”. At `verify.py` line 54, `any` stops at the first success of a given size and the inner `min` stops at the first successful size for that graph. This correctly determines the minimum. Replace the quoted words with “and tests subsets in increasing size until it finds a valid set for that graph or exhausts all subsets.”

### Independent hand proofs of the exclusions — PROVED

These can replace the negative search in the proof if desired.

- **Order 4.** In \(K_4\), a DET set of size three gives a detector \(u\) with \(B_u=S\setminus\{u\}\) and the outsider \(v\) with \(B_v=S\), violating the mixed condition. All four detectors work for DET. For ERR, every pair has identical reports away from its two endpoints, violating the required positive separation for every \(S\).
- **DET, order 6.** With four detectors, the two outside traces each have size at least two. One directed difference has size at least two, so their union contains all four detectors. Every detector therefore has an outside neighbor. If either trace has size two, it excludes all neighbors of detector leaves. Since every detector has at most two neighbors in \(H\), one can argue directly by the cut size. Two triples cannot have directed difference two on four points. A pair and a triple give five cut edges, impossible since \(12-2|E(H)|\) is even. Two pairs must be disjoint and cover \(S\), excluding every leaf. Then \(H\) is 2-regular on four vertices, hence \(C_4\), whose opposite vertices have equal open detector neighborhoods.
- **ERR, order 8.** With six detectors, each outsider has three detector neighbors and each detector has at most one outside neighbor. The six cut edges force every detector to have exactly one outside neighbor. Thus \(H\) is \(C_6\) or two triangles. Adjacent detectors in a triangle fail separation after deleting the endpoints. In \(C_6\), any three-element trace contains two vertices at cyclic distance two, since the distance-two graph consists of two triangles. For their common intermediate detector \(u\) and the outsider \(v\), \(B_u\subseteq B_v\) and \(|B_v\setminus B_u|=1\). Removing \(u,v\) leaves symmetric difference at most one, below the required two.

Together with the lower bounds and positive examples, these exclusions explain why ERR attains at 6, fails at 8 and has threshold 10.

## 3. Witnesses and controls — CORRECT, COMPUTED

`NOTE.md` lines 18 and 24. `out/witnesses.txt` lines 1–16. `src/verify.py` lines 8–32 and 56–63. `run_checks.sh` lines 4–13.

I independently decoded all 16 graph6 records, checked order, padding, cubicity, connectivity, detector masks and sizes, and tested the report conditions above. All 16 passed. The sizes in increasing order are:

| Kind | Orders | Sizes |
|---|---|---|
| DET | 8, 10, 12, 14, 16, 18, 20, 22 | 6, 6, 8, 9, 10, 12, 12, 14 |
| ERR | 6, 10, 12, 14, 16, 18, 20, 22 | 5, 8, 9, 11, 12, 14, 15, 17 |

The supplied verifier removes the least detector in each witness. I tested all 168 single-detector deletions and all failed. For the size-preserving DET control at order 12, the script exchanges vertices 0 and 1, changing hexadecimal `79d` to `79e`. The new outsiders 0 and 5 have traces \(\{7,8\}\) and \(\{8,10\}\). Both directed differences have size one. I ran the damaged file separately and got exit status 1, `witness DET n 12 ok False` and `FAILED`.

## 4. Disjoint union, recurrences and connectivity — CORRECT, PROVED

`NOTE.md` lines 18–20. `src/verify.py` lines 61–74.

Closed domination and all within-summand comparisons persist. Across summands the open detector traces are disjoint. For DET two detector traces are nonempty and distinct, and an outsider contributes at least two elements absent from the other trace. For ERR neither endpoint belongs to either open trace across summands. With \(k\) detector endpoints the symmetric difference has size at least \(6-k\), exceeding the required \(3-k\).

For DET put \(a(n)=\lceil3n/5\rceil\). Then \(a(n+10)=a(n)+6\), so both parity and \(5a(n)-3n\) are invariant. For ERR, \(\lceil3(n+12)/4\rceil=\lceil3n/4\rceil+9\). These identities hold whenever the two orders are in the domain. The finite checks in the code cover the induction ranges up to 9,998.

| Kind | Complete even base block | Added order and size | First induction step |
|---|---|---|---:|
| DET | \(8,10,12,14,16\) | \(10,6\) | 18 |
| ERR | \(10,12,14,16,18,20\) | \(12,9\) | 22 |

Each block contains every even residue modulo its step. The failures at 6 and 8 respectively establish minimality of the even thresholds. The separate ERR example at 6 lies outside its induction block.

**Connected version — CORRECT.** Line 20 explicitly claims it. AMR-2026-075, lines 21–26 of its text, includes both LD kinds and allows \(d=3\). Its Theorem 1 reduces the component count by one on the same vertex set while preserving regularity and the same detector set. Iteration gives connectivity. The small-order exclusions already cover connected graphs, and the finite positive witnesses are connected.

## 5. Reproduction and ancillary counts

**CORRECT, COMPUTED — `NOTE.md` lines 24–26.** I ran `run_checks.sh` both in its default mode and with the available nauty `geng`. Both exited 0. The full output matched `out/run_checks.out` byte for byte, with empty stderr. The connected graph totals and both hit sequences at every even order from 4 through 18 matched lines 30–45 of that file. I also reran first-hit mode for 20 and 22. The four graph counts, graph6 strings and masks matched `out/exhaustive_and_witnesses.txt` lines 17–20.

**CORRECT, PROVED — `src/cub.cpp` lines 10–34 and `src/cond.h` lines 4–7.** With \(U=V\setminus S\), a vertex in \(U\) can have at most \(3-c\) neighbors in \(U\), and a detector at most \(4-c\), where \(c=2,3\) respectively. Counts only grow during descent. The weaker bound for undecided neighbors is safe. The leaf check applies all conditions. This connected-only search supplies supplementary counts.

**GAP — automated failure reporting, `run_checks.sh` lines 12–16 and `verify.py` lines 50–55.** The shell accepts any nonzero damaged-input exit as rejection. The optional pipelines omit `pipefail` and count comparisons. The Python minima are printed without comparison to expected values. Consequently “ALL CHECKS PASSED” alone cannot certify agreement with the tables. The direct control run and output comparison above resolve this for the reviewed files. For future runs, check the expected failure and exit code, propagate pipeline errors and compare the numerical output with the stored results.

## 6. Earlier work and wording

**WRONG as an unqualified account of the search failures — `NOTE.md` line 30.** The phrase “so those were failures of the search” needs a degree restriction. Report 072, §8 line 337, discusses \(3\le d\le5\). Its `data/found.txt` lines 19–52 already contain all cubic DET hits from 8 through 40 and ERR hits at 6 and from 10 through 40, in steps of two. The missing cubic cases in that search were DET at 6 and ERR at 8, both genuine obstructions. For example, its noncubic failure at \(d=4,n=6\) for ERR is also genuine by `output/run_checks.out` lines 5–6. Suggested replacement:

> For \(d=3\), the saved search in AMR-2026-072 already attained the bound at every even order from 6 through 40 except DET:LD at 6 and ERR:LD at 8. The small-order enumeration confirms both exceptions. The disjoint-union argument extends the finite witnesses to every larger admissible order.

Similarly, on lines 4 and 12, “the general guarantee in AMR-2026-072 began at \(n=150\)” distinguishes its theorem from its smaller verified examples.

**CORRECT as background, limited search.** On 2026-12-26 JST I made one plain web search for `"locating-dominating" cubic graphs exact minimum "error-detecting" "error-correcting" Jean Seo DET:LD ERR:LD thresholds 3n/5 3n/4`. The results included Jean and Seo’s work on extremal cubic densities and fault-tolerant LD sets. I found no exact order-by-order threshold in the returned material. The cubic extremal paper merits a direct citation alongside the error-correction reference on line 30. [Jean and Seo, *Extremal cubic graphs for fault-tolerant locating domination*](https://doi.org/10.1016/j.tcs.2022.03.014) · [Jean and Seo, *Fault-tolerant locating-dominating sets with error-correction*](https://arxiv.org/abs/2212.08193)

**Final assessment.** The proof establishes both thresholds and every stated small-order minimum, including the absence of any ERR:LD set in \(K_4\). The finite computations were reproduced. The two wording corrections and the script issue leave the mathematical conclusions intact. No novelty judgment is made.
