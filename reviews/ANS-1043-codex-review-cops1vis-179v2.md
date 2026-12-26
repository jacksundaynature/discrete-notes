# ANS-1043: review of the draft with 13 vertices

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the second draft of [AMR-2026-179](../papers/two-one-visibility-cops-14-vertices/paper.md), which added the graphs with 13 vertices and was not published; the line numbers and the version refer to it. The gap in the instructions for repeating the runs was repaired afterwards; this was not reviewed again. The programs of the reviewer are not included. In this copy the title is replaced. Apart from this, this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `e8b192280d7adbcd7b8ae14662b34c2f83e2286c676eb37183bd39000a30dc0c`.

**Verdict — CORRECT as a computer-assisted solution of the connected, two-cop, visibility-1 case of Open Problem 20.** I withdraw no claim. The minimum order is **14**. I found one **GAP** in the instructions for reproducing the computation from a fresh copy. It is repairable and does not affect the mathematical argument or the supplied totals.

I verified every entry in the frozen checksum manifest. I audited the algorithms and logs, independently checked small graphs and the full degree-7 attachment case, and reran selected programs. I did not repeat the large 13-vertex searches for maximum degrees at most 4, 5, or 6. Their outcomes below are **COMPUTED** from the supplied runs.

Line numbers refer to the frozen `paper.md` unless a program or log is named.

## 1. Rules, scope, and the 14-vertex obstruction

**CORRECT — lines 13–25, 29–33, 83–84. PROVED for the rules and obstruction. COMPUTED for the exact maximum of 10 cleaned vertices on the Heawood graph.**

The source measures the gas immediately after cleaning and before the next spread. From that state, gas persists and spreads one edge outside the current cover. The next move removes the new cover. This gives exactly line 16, including both neighbourhood subtractions. The source permits staying and sharing a vertex. Its discussion explicitly specifies connected graphs before posing Problem 20. The numbering and scope of Theorem 17, Conjecture 18, Theorem 19 and Problem 20 agree with the report. [Source, §§3–3.2](https://arxiv.org/html/2507.00941v1#S3)

Theorem 19 applies with \(k=3\) and visibility \(1\). Here is also a direct proof. The Heawood graph is cubic of girth 6. Initially two cops cover at most eight of its fourteen vertices. Choose a gaseous vertex \(v\) just after a move. For each cop, let \(p,q\) be its current and next positions. Then \(p\notin N[v]\) and \(q\ne v\). If \(N[p]\cup N[q]\) contained two distinct neighbours of \(v\), they would be joined by a walk of length at most three through \(p,q\) avoiding \(v\). A shortest path in that walk, together with the two edges to \(v\), would produce a cycle of length at most five. Thus each cop blocks at most one of the three neighbours across the two moves. At least one neighbour receives gas and keeps it after the next move. Gas never disappears. [Source, Theorem 19 and its application to the Heawood graph](https://arxiv.org/html/2507.00941v1#S3.SS2)

I independently constructed the incidence graph on two copies of \(\mathbb Z/7\), joining point \(i\) to lines \(i+\{0,1,3\}\). The six nonzero ordered differences occur once each, giving the Fano plane incidence graph. An exhaustive search with ordered cops and explicit post-move cleaning and spreading gave minimum gas **4**, agreeing with `controls.cpp:8–12` and `logs/controls.log:4–5`. The proof above suffices for the obstruction.

**CORRECT — line 25, connectivity. PROVED.** On \(C_5\), one cop starts with two adjacent gaseous vertices. A move clears at most one of them, and the survivor restores the other during spread. Staying preserves the pair. In \(C_5\sqcup C_5\), placing both cops in one component leaves the other entirely gaseous, while splitting them leaves one cop per cycle forever. This establishes the need for the connected convention. The source also discusses the single-cop obstruction. [Source, Figure 3 and §4](https://arxiv.org/html/2507.00941v1#S4)

## 2. Lemmas and their use

**CORRECT — Lemmas 0 and 1, lines 37–41. PROVED.** For common old and new positions, neighbourhood expansion and both set differences preserve inclusion. With A fixed at \(u\), every post-move gas set lies in \(W=V\setminus N[u]\). Spread within a component of \(G[W]\) depends only on gas in that component. On B's arrival at the prescribed start, its gas is contained in the solo initial gas. A cleared component stays empty during later walks. Connectedness supplies the walks, and \(W=\varnothing\) gives immediate success.

**CORRECT — Lemma 2, lines 43–47. PROVED.** The confinement hypothesis concerns every post-move state, including placement. Each gas source in the enlarged graph lies by induction in the old gas set, hence in \(W\). No new edge inside \(N(u)\) touches such a source. Both covers can only grow, and all old moves remain legal. This argument permits both cops to move.

**CORRECT — Lemma 3, lines 49–51 and 71. PROVED.** Take \(N=N_{G_0}(u)\) open and \(W=V\setminus(\{u\}\cup N)\). Both graphs have exactly this partition because no added edge touches \(u\). In a partial assignment all \(d\) neighbours of \(u\) already exist and are adjacent to \(u\), including those with empty attachment sets. \(W\) includes every vertex of \(H\), even in a component still unattached to the star.

Writing \(B_t^X=N_X[p_t]\cap W\) for B's cover in graph \(X\), a fixed cop on \(u\) gives

\[
F_0^X=W\setminus B_0^X,\qquad
F_{t+1}^X=N_H[F_t^X]\setminus(B_t^X\cup B_{t+1}^X).
\]

Here \(H=G_0[W]=G[W]\) and \(B_t^{G_0}\subseteq B_t^G\). Induction proves \(F_t^G\subseteq F_t^{G_0}\). This works even for a disconnected partial graph. The direction used is **success on the sparse prefix implies success on every completion**. Lemma 2 then permits all internal edges of \(N\).

The fixed-cop qualification matters. For example, take edges
\(ua,ub,uc,az,bx,aw,cw,xz,zy\). The legal positions
\((u,b),(a,x),(a,z)\) give gas sets \(\{w,z,y\},\{y\},\varnothing\). Adding \(cy\) changes the final set to \(\{c\}\). I checked these transitions directly. This breaks the unrestricted extension of the same confined run. The program uses the stronger fixed-cop test at the cutoff.

## 3. Generation and state search

**CORRECT — lines 57, 70, 87–88. PROVED for coverage and uniqueness. COMPUTED for the counts and cleaning results.**

- `gen.cpp:11–29` and `genaug.cpp:31–44` try every nonempty subset of at most four old vertices of degree below four. Deleting a spanning-tree leaf gives a connected parent. Reinserting its image in any representative of that parent is among these extensions.
- `canon.h:6–39` refines ordered cells by neighbour counts in a deterministic order, then individualizes in the first nonsingleton cell. The twin test at lines 30–35 skips only branches related by a transposition preserving the graph and current cells. Consequently isomorphic inputs give the same extremal code. Equal leaf codes exhibit an isomorphism. The initial marked singleton stays first, so equal marked codes characterize precisely the same vertex orbit. The 78 adjacency bits at order 13 fit in 128 bits. Lines 41–44 reverse the encoding.
- `genaug.cpp:12–29` minimizes the degree and neighbour-degree invariant among removable vertices, then maximizes the marked code among ties. The new vertex is removable by construction. Skipping larger invariants and testing connectivity after deletion for competitors is sound. The selected vertices form one nonempty automorphism orbit. Deleting any of them gives isomorphic parents. Conversely, deleting a selected vertex and transporting its attachment to the stored parent produces an accepted child. The sibling set at lines 51–58 removes all remaining duplicates. This proves the “exactly once” claim independently of the published count.
- `solve.h:12–45` initializes every placement, includes stays and coincident cops, and enumerates all legal successor pairs. Sorting a pair loses no continuation because cop labels can be exchanged. The gas mask and position index determine the future. The packed indices fit at all sizes used. Early exit at zero suffices for cleanability.

**COMPUTED — lines 57 and 70.** I checked all 200 rows of `logs/n13-maxdeg4.log:1–200`. Each residue occurs once, each parent count agrees with its residue class, and the totals are **6,800,637 parents, 68,531,618 children, zero failures**. The sequence counts unlabeled connected simple graphs of maximum degree at most four and agrees at every reported order from 7 through 13. Equality of totals is a cross-check. The orbit argument supplies completeness. [OEIS A121941](https://oeis.org/A121941)

## 4. High-degree enumeration and pruning

**CORRECT — lines 55–65 and 69–77. PROVED for the reduction and pruning. COMPUTED for the search outcomes.**

For \(m\le4\), a connected component has a dominating vertex or is \(P_4\) or \(C_4\). In the latter two cases a cop can move from one end of a dominating edge to the other and finish. This also proves the small-component assertion on line 58 directly. The degree thresholds and remaining cases exhaust the possibilities.

`lemma.cpp:42–79` and `lemma13.cpp:41–82` generate all \(H\), including disconnected ones, by allowing the empty extension. They test individual components, enumerate automorphisms by permutations, and allow repeated and empty attachment sets. Every component has to meet the attachment union. Enumerating graphs where another degree exceeds \(d\) enlarges the search safely.

In `lemma13.cpp:84–97`, take the lexicographically least sorted index tuple in an automorphism orbit. If any entry could be mapped below its first entry, applying that automorphism to the whole tuple and sorting would give a smaller tuple. This proves both early orbit tests. The leaf comparison uses a single automorphism on all entries and sorts again. At line 90 the suffix is reset to empty sets before the fixed-cop test. Skipping that test with only one slot left costs computation and preserves coverage.

`lemma13.cpp:14–20,76–82,99–106` restricts B's visibility to \(W\) while retaining moves throughout the partial graph. Lines 24–39 compute the unrestricted spread before testing confinement of the resulting post-move state, including the initial placement. The two-free-cop search occurs only at complete choices. No result of that search prunes later attachments.

**COMPUTED — lines 73–77.** I obtained the following totals from the frozen logs. The last column counts failures of the confined search after fixed-cop failure.

| \(\Delta\) | Hard \(H\) | Complete representatives reached | Fixed-cop failures | Confined failures |
|---:|---:|---:|---:|---:|
| 5 | 61 | 597,939,312 | 492,058,350 | 0 |
| 6 | 6 | 12,718,743 | 11,998,532 | 0 |
| 7 | 1 | 90,403 | 90,403 | 0 |

In `logs/n13-maxdeg5.log:1–73`, the 61 distinct indices agree exactly with my independently classified hard cases. Grouping them modulo 12 reproduces each of the twelve summary triples of counts and its zero confined failures. The other two rows agree with `logs/n13-maxdeg6.log:1` and `logs/n13-maxdeg7.log:1`. The decisive failure counter is `keptFail` in `lemma13.cpp:104–113`. The final `uncleanable` field there is initialized to zero and never incremented.

## 5. Reproduction and independent checks

**CORRECT — lines 83–87, within the following verification ranges. COMPUTED.**

- I independently generated graphs by vertex extension and exhaustive permutations within degree classes, and searched with ordered cops, explicit cleaning, and one simultaneous spread. For \(n=2,\ldots,9\) the connected degree-at-most-four counts were \(1,2,6,21,78,353,1929,12207\). All were cleanable by two cops. For all graphs on 5, 6 and 7 vertices, the counts with a hard component were \(1,6,61\). I used the supplied canonical numbering to compare their indices with the logs.
- I reran both generators through order 9 and canonical augmentation at orders 10 and 11. The latter gave 89,402 and 739,335 graphs with zero failures. I also reproduced the 400-case comparison, the controls, the unpruned \((11,5)\) run and the two order-12 cutoff counts on line 86.
- For \((13,7)\), I independently enumerated all connected attachment multisets for \(H=C_5\) modulo its ten dihedral symmetries, without prefix pruning. There were **1,274,639** representatives before imposing any further degree restriction. A full attachment gives immediate success. Of all representatives, **90,403** failed with A fixed, and every one admitted a confined run. A separate rerun of `lemma13.cpp` reproduced line 77. The larger searches and the two 100,000-graph samples were reviewed through code and logs.

**GAP — reproduction instructions, `README.md:6–10`.** The instruction “After compiling” followed by the run commands omits creation of `d4/`. On a fresh copy, `run_d4.sh:5–8` redirects into that missing directory and can still write `ALLDONE`. Also, `lemma13.cpp:48–53,111–113` skips checkpointed indices and reports invocation-local totals. A restarted run can report zero new work. `run_d5.sh:4–5` overwrites the per-part standard output on restart. The frozen degree-5 log includes checkpoint rows in addition to the summaries.

**Repair.** Specify a fresh writable run directory, create `d4/`, start with fresh checkpoints for a full reproduction, and document aggregation of the distinct per-\(H\) checkpoint records. Check all 200 degree-4 summaries and all expected hard indices with zero `keptFail` before declaring completion. The supplied logs pass these coverage checks.

## 6. Conclusion

**CORRECT — lines 9, 29–33 and 79.** The lemmas and enumeration arguments prove that the searches cover every required connected graph. The exhaustive computations supply the cleanability results through order 13. The Heawood obstruction supplies the matching upper bound of 14. This settles the connected two-cop, visibility-1 instance of Problem 20 and establishes Conjecture 18 through order 13. The general conjecture lies beyond the verified range.
