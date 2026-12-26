# ANS-1016: review of the first draft (at most 12 vertices)

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the first draft of [AMR-2026-179](../papers/two-one-visibility-cops-14-vertices/paper.md), which covered graphs with at most 12 vertices and was not published; the line numbers refer to it. Its statement that 13 vertices are undecided was true for that draft. The programs of the reviewer are not included. In this copy the title is replaced. Apart from this, this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `b1d031f952d9cfc52d33ae2d41e3267e59f1c8d3a8977c2c3d13a682211c85e6`.

**Verdict: CORRECT.** I withdraw no claim. The theorem is **PROVED with computer assistance**. I reproduced the exhaustive searches through order 12, including all three high-degree cases. An independent implementation also found a cleaning run confined to \(W\) in every high-degree case. The least order of a connected counterexample is **13 or 14**. Order 13 remains undecided.

Line numbers below refer to `paper.md` and the named files in `programs/` and `logs/`. All entries in `SHA256SUMS` verified. I checked the source against a local copy of [arXiv:2507.00941v1](https://arxiv.org/html/2507.00941v1). The direct PDF fetch was unavailable. I make no novelty assessment.

## 1. Game rules and objective — CORRECT, PROVED

**`paper.md` lines 13–25, `solve.h` lines 12–45.** Definition 9 permits each cop to stay or move one edge. The cops clean their new closed neighbourhoods collectively, then gas spreads one edge outside those neighbourhoods. Multiple cops may share a vertex. Figure 3 and the definition immediately following it establish that the number cleaned can be measured immediately after the move, before diffusion. The source’s one-cop \(C_5\) example depends on precisely this distinction. [Source, §3, Definition 9 and Figure 3](https://arxiv.org/html/2507.00941v1#Thmtheorem9)

Let \(F_t\) be the gas just after placement or move \(t\). Existing gas persists, and newly gaseous vertices must be outside the current cover. Thus the gas just before the next move is \(N[F_t]\setminus N[C_t]\). The next move removes \(N[C_{t+1}]\), giving exactly
\[
F_0=V\setminus N[C_0],\qquad
F_{t+1}=N[F_t]\setminus\bigl(N[C_t]\cup N[C_{t+1}]\bigr).
\]
This permits recontamination and counts simultaneously clean vertices. Empty gas stays empty. Lines 21–25 correctly convey Conjecture 18, Open problem 20 and the connected-graph interpretation supported by the discussion preceding Conjecture 18. [Source, §3.1](https://arxiv.org/html/2507.00941v1#Thmtheorem18) · [Open problem 20](https://arxiv.org/html/2507.00941v1#Thmtheorem20)

## 2. Structural reduction — CORRECT, PROVED

- **Lemma 0, line 35.** Closed neighbourhood is monotone under inclusion. Removing the same two covers preserves inclusion.
- **Lemma 1, lines 37–39.** The stationary cop permanently protects \(N[u]\). For each component \(K\) of \(G[W]\), diffusion into \(K\) can therefore originate only in \(K\). When the travelling cop reaches \(p\in K\), the gas there is contained in \(K\setminus N_K[p]\). The isolated-component strategy now works by induction, and a cleared component stays clear during transit. Connectedness supplies the walks between starting positions. If \(W\) is empty, placement already suffices.
- **Lemma 2, lines 41–45.** The induction is valid. Every gas source in the enlarged graph belongs by induction to \(F_t\subseteq W\). Its closed neighbourhood is unchanged because every new edge has both endpoints in \(N(u)\). The two cop covers can only grow, and each old move stays legal. Hence \(\widehat F_{t+1}\subseteq F_{t+1}\). Confinement is required at the recorded post-move states. Gas may temporarily spread outside \(W\) before the next move.

The restriction at line 45 matters. For example, take \(G_0\) with edges \(ua,ub,bx,xw,xp\). The positions \((u,p),(b,p),(b,x)\) give gas sets \(\{w\},\{w\},\varnothing\). Adding \(aw\) gives \(\{w\},\{w\},\{a\}\) for the same positions. This shows exactly where extending the argument to \(N(u)\)-to-\(W\) edges would fail.

**Case division, lines 49–53.** For \(m=n-1-\Delta\le4\), each connected component is one-cop cleanable. A connected graph of order 3 or 4 has a vertex of degree at least 2. Starting there leaves at most one gaseous vertex. If one remains, move one step towards it along a shortest path. The initial spread adds nothing and the move clears it. Orders 1 and 2 are immediate. Thus the only cases with \(\Delta\ge5\) still requiring search are \((11,5),(12,5),(12,6)\).

## 3. High-degree enumeration and confined search — CORRECT, COMPUTED

**`paper.md` lines 53–61, `lemma.cpp` lines 42–94.** Deleting edges within \(N(u)\) leaves every neighbour attached to \(u\). Each component of \(H=G[W]\) must meet an attachment set, which is also sufficient for connectivity. The unrestricted vertex extensions at line 46 include disconnected \(H\). Lines 51–57 test the components individually. Lines 59–70 enumerate all automorphisms and retain the least sorted multiset in each orbit, including empty sets and repetitions. Lines 72–76 reconstruct all cross edges. The maximum-degree filter at line 85 occurs only in the unused fallback. The main enumeration covers a superset of the required graphs.

**`lemma.cpp` lines 15–40 and 77–80.** With one cop fixed, restricting diffusion to \(H\) is exact. With both cops free, lines 36–39 spread on the whole graph, remove both successive covers and apply the confinement test at line 34. The shift stores precisely the surviving \(W\)-bits. Testing confinement before the second cover would risk losing valid runs. The implementation uses the correct order.

I reproduced the following totals from the frozen programs and independently with ordered cops, depth-first exploration and a separate attachment enumeration.

| \(n\) | \(\Delta\) | Hard \(H\) | Rooted cases \(G_0\) | Fixed cop fails | Confined search fails |
|---:|---:|---:|---:|---:|---:|
| 11 | 5 | 1 | 39,131 | 5,607 | 0 |
| 12 | 5 | 6 | 17,842,672 | 1,663,084 | 0 |
| 12 | 6 | 1 | 236,909 | 23,739 | 0 |

These agree with `lemma-11-5.log` line 2, `lemma-12-5.log` line 7 and `lemma-12-6.log` line 2. The \(G_0\) counts refer to cases with distinguished \(u\), including cases where another vertex has degree greater than the chosen \(d\).

**Independent count.** I examined all labelled simple graphs of orders 1 through 6, testing components separately and classifying the hard cases by all vertex permutations. At orders 5 and 6 there were respectively 12 and 1,212 labelled hard graphs, forming one and six isomorphism classes. For each automorphism of \(H\), a cycle of length \(j\) on subsets of \(W\) contributes \((1-z^j)^{-1}\) to the generating function for invariant multisets. I extracted degree \(d\), used inclusion–exclusion for missed components and averaged over the group. For \(m=6,d=5\) the six contributions were
\[
1,023,247,\quad 881,161,\quad
2(2,737,125),\quad 2(5,232,007)
\]
with multiplicities as displayed, giving \(17,842,672\).

My first separate search admitted six disconnected cases for \(C_5\sqcup K_1\) because I tested isolation using edges outside \(W\). Restricting that test to \(H\) corrected the discrepancy. The full rerun gave the table above.

## 4. Maximum degree at most four — CORRECT, PROVED reduction and COMPUTED outcome

**`paper.md` lines 51 and 68, `gen.cpp` lines 11–35, `canon.h` lines 6–45.** Remove a leaf of a spanning tree. The remaining graph is connected, and all former neighbours of the removed vertex now have degree below 4. Lines 17–22 enumerate its nonempty attachment set of size at most 4. Induction from the singleton proves coverage.

Refinement partitions each cell by neighbour counts in a specified cell. Individualisation splits off one vertex in the first nonsingleton cell. The twin test skips only vertices interchanged by a transposition preserving the current partition and graph. Each leaf is a permutation of the vertices. Its full upper triangle fits in 66 bits at order 12, and decoding reverses the encoding. Equal codes therefore imply isomorphism. The observation at line 68 is valid for errors in choosing among genuine permutations.

**`solve.h` lines 13–45.** The unordered pairs include coincidence. The Cartesian product of the two closed neighbourhoods followed by sorting through `id` gives exactly the legal successors, since the cops are interchangeable. For one cop the diagonal representation forces a single move. Every placement is seeded, and the position index and gas mask occupy disjoint bits. Each reachable state is processed once unless the target has already been reached. With `stop=0` the first success is exact, and `stop=-1` exhausts the reachable states. The packed indices fit the types for all runs here.

I reran `gen 12 4` to completion. The results agree with `gen12d4.log` lines 6–11 and the published counts. [OEIS A121941](https://oeis.org/A121941)

| Order | Connected classes | Uncleanable in the rerun |
|---:|---:|---:|
| 7 | 353 | Covered by Theorem 17 |
| 8 | 1,929 | Covered by Theorem 17 |
| 9 | 12,207 | 0 |
| 10 | 89,402 | 0 |
| 11 | 739,335 | 0 |
| 12 | 6,800,637 | 0 |

`gen.cpp` line 29 gates the search at order 9. The zero counters below that order carry no search evidence. The cited Theorem 17 supplies the small orders. [Source, Theorem 17](https://arxiv.org/html/2507.00941v1#Thmtheorem17)

## 5. Controls — CORRECT, COMPUTED

**`paper.md` lines 65–67, `controls.cpp` lines 3–12, `check.py` lines 3–29, `rnd.cpp` lines 6–18, `run.sh` line 10.** I reproduced `controls.log` lines 1–5 and `check.log` lines 1–3.

| Graph | Cops | Minimum gas |
|---|---:|---:|
| \(C_4\) | 1 | 0 |
| \(C_5\) | 1 | 1 |
| \(C_5\) | 2 | 0 |
| Heawood | 2 | 4 |

The Python checker compares uncapped minima and caps only its histogram. There were zero disagreements on 400 random draws and the separate Heawood case. The Heawood input uses the C++ control’s value 4 as the expected answer. The 400 draws contain 340 distinct labelled graphs when cop count is ignored. “400 random graphs” is accurate as a sample count. All 100,000 accepted order-12 draws in the additional control were cleanable.

My independent set-based search stored gas **after diffusion**, evaluated the clean count on arrival at each ordered placement, and then diffused once. It agreed on all 400 draws and the cycle controls. It also gave minimum gas 4 on the Fano incidence graph with lines \(i+\{0,1,3\}\pmod 7\). I additionally found zero failures for two cops on all connected labelled simple graphs of orders 1 through 6.

## 6. Theorem and consequences — CORRECT, PROVED with computer assistance

**`paper.md` lines 9, 25, 29–31 and 49–61.** The two degree ranges exhaust all connected graphs through order 12. The lower bound on the first counterexample is therefore 13. The Heawood graph supplies the upper bound 14. In `controls.cpp` line 8, even vertex \(2i\) has odd neighbours indexed by \(i-1,i,i+2\) modulo 7. These are translates of \(\{0,1,3\}\), whose six ordered nonzero differences are distinct. The graph is cubic, bipartite and has no 4-cycle. Theorem 19 applies with visibility 1 and \(k=3\), independently giving the obstruction to two cops. [Source, Theorem 19 and the Heawood application](https://arxiv.org/html/2507.00941v1#Thmtheorem19)

Full cleaning implies the required \(\min(10,n)\) simultaneously clean vertices. Thus **Conjecture 18 holds through order 12**, and the connected minimum in **Open problem 20 lies in \(\{13,14\}\)**. The evidence leaves the order-13 case open.
