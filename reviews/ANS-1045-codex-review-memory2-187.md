# ANS-1045 — Adversarial review of the two-state bound

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier text of the proof of [AMR-2026-205](../papers/adam-memory-three-targets-acyclic/paper.md); it explains its line references, which are to that text and to working files. The repairs that it asks for were made and are the subject of [ANS-1053](ANS-1053-codex-confirm-memory2-205.md). In this copy the request number in the title is replaced and every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `89b648dfe4a6edb149d8713715770ff2650ab36a14db3f82a2602040a6b8433e`.

**Verdict — PROVED after minor repairs.** If Adam wins on a finite acyclic arena with three target sets of size at most two, he wins with at most two edge-updated memory states. This includes overlapping targets. The worst-case bound is exactly two. I found no counterexample to the theorem and withdraw no claim.

The main repairs concern the invariant for decided histories, the fallback state at losing vertices, and the quantifiers in I.1. The middle-\(b\) argument works. The checker has a misleading case label, and its replay claim needs qualification.

I reviewed `THEOREM.md` at `79bb8ea3…` and `LEMMAS.md` at `f7473d35…`. Below, **T**, **L**, **C**, and **O** refer respectively to those files, `src/construct.py`, and `output/construct.out`. I checked the source against a local copy of Daniel Neider, *Lower Bounds on Adam’s Memory in Generalized Reachability Games with Target Sets of Size Two*, [arXiv:2611.38855v1](https://arxiv.org/abs/2611.38855v1), §§2, 3 and 6. Direct web access to the paper failed.

## 1. PROVED — Model and strategy invariant

**T3–5, T104 — GAP for the full source setting.** T4 assumes disjoint classes and T104 excludes “vertices with several colors.” The reduction in Definition 2.2 preserves the bound, with one detail needed for acyclicity.

Replace each nonsink \(v\) by a block with one vertex per color of \(v\), or a single uncolored vertex if necessary. Enter at the first vertex, force the internal edges, and make the last vertex carry the original choice and owner. For a sink, put the self-loop **only on the last vertex**. Redirecting it back to the first would create a longer cycle. Start at the first vertex of the initial block. The sizes of the targets are preserved. Every visit traverses the whole block, including at a sink, so the winner is preserved by expansion and contraction of histories.

To contract a strategy, store at \(v\) the expanded memory at the **last** vertex of its block. Initialize by running the initial block. On \(v\to w\), apply the expanded update on the connecting edge and then along the forced edges of \(w\). Use the last vertex’s move. Conversely, keep the original memory on internal edges and apply the original update on connecting edges, including sink loops. These constructions preserve the number of states. Delete unreachable vertices before putting the start first, and ignore sink loops for the topological order and strict ancestry. Strategies extend arbitrarily off the reachable arena.

**T10–18 — CORRECT.** Count the current vertex in the continuation objective, including for hypothetical sets. Monotonicity follows by using the same continuation against fewer previously visited colors. For (P), take the first move of a common strategy at Adam vertices and restrict that strategy after each possible first edge at Eve vertices. The restriction is common to all members of the family. In particular the **unprojected** extension is winnable for each member. This is essential when a state mentions colors that no actual prefix could have visited.

**T20–26, T99–100 — GAP, repairable.** The phrases “or is decided” and “the same for \(\{\mathrm{col}(\mathrm{start})\}\) at the start” need a precise convention. A decided start need not be covered by a nonempty family. Also, an arbitrary enlargement covering actual histories need not itself be JW. For example, at an uncolored Eve vertex with a choice of three singly colored sinks, \(0\) is winnable and its enlargement \(pq\) loses to the \(r\)-sink.

Use the following invariant and update rule. Write \(D(v)\) for the colors with no strict descendant at \(v\). At \((v,i)\) with actual visited set \(H\), require either

- \(D(v)\setminus H\ne\varnothing\), so a missing color is permanently unavailable, or
- \(H\subseteq S\) for some \(S\in F_{v,i}\), where \(F_{v,i}\) is JW.

The first alternative persists forever. In the second, for a used edge \(v\to w\), put
\[
U_S=S\cup\mathrm{col}(w),\qquad T_S=U_S\cap A(w).
\]
Then \(H'=H\cup\mathrm{col}(w)\subseteq T_S\). If \(H'\) is undecided, \(T_S\) is undecided too. The family of these undecided \(T_S\)'s is JW by (P) and (M). No \(U_S\) is the full color set, so completion cannot occur on this step. A replacement family need only cover the possible **undecided** actual sets, and its use must be justified separately. The replacements below are winnable singletons. At a decided start use either bit. Otherwise cover the initial set. At a sink a proper actual set is already safe.

Label the local families injectively by \(0,1\) separately at each vertex. Fix one witnessing move per Adam vertex and local label. For each used edge and source label choose **one** covering target label for the whole incoming family. This defines \(\mu(i,(v,w))\) because both endpoints are available. Fill unused entries arbitrarily. No update consults the actual visited set.

**T58–59, T73–74, T81, T83–88 — GAP in the fallback convention.** In particular, “if both are absent, the state \(0\)” can prescribe a losing state. Take an uncolored Adam start with a choice of a safe uncolored sink or the forced chain
\[
a_p\to a_q\to a_r\to b_p\to b_q\to b_r\to\text{sink}.
\]
This is II.2. At \(a_r\) no set is winnable, including \(0\). Adam wins at the start. Apply T51–52 to **every** fallback, including \(0\). If no family remains, use the empty family \(\varnothing\), distinct from \(\{\varnothing\}\). It is vacuously JW and only covers an empty demand. C50–53, C63–70 and C77 already implement this repair.

## 2. PROVED — Late vertices and the four early cases

**T28–29, T35–38, T45, T48–53 — CORRECT.** Early vertices are predecessor-closed. No \(b\) can have been visited on entry to one. A color varying among the late candidates must have a strict ancestor and a strict descendant, since neither the current color nor a color in \(D(v)\) can vary. With at most two occurrences those vertices are necessarily its \(a\) and \(b\). Three varying colors would make the vertex early. This argument uses no comparability assumption on the two occurrences of a color in general.

**T32–43 — CORRECT, including the common-state requirement.** For a nonempty candidate collection take \(B=\mathrm{col}(v)\cup D(v)\). Every candidate contains \(B\), and the optional colors lie in \(A(v)\setminus B\), of size at most two at a late vertex. The only two incomparable maxima possible are \(B+c,B+d\). If they are not JW, an incoming JW family failing both singleton covers would have to contain both maxima themselves. Indeed, a member outside \(B+d\) must contain \(c\) and all of \(B\), and likewise for \(d\). This contradicts JW. The empty collection gives the empty family. This also handles a late initial vertex and every early-to-late edge.

**T55–56 — CORRECT.** At an early \(a_q\), \(A(a_q)\subseteq pq\). Case I supplies the winnable \(pq\) there, so the update may always select it. This is a deliberate enlargement even on a prefix that missed \(p\).

**T58–64, I.1 — CORRECT with the following explicit induction.** Read “after \(a_q\)” along a history that visited \(a_q\), while still early. The claim is about actual visits, not every vertex later in the numbering.

1. On entering \(a_q\) the state is \(pq\). An early history that has seen \(q\) must have visited \(a_q\).
2. From \(pq\), a used edge to early \(a_r\) is impossible by (P), since the unprojected extension is \(pqr\). At every other early successor \(pq\) remains winnable and admissible. The projection contains \(q\) because \(a_q\) is an ancestor along this history. Only \(pq\) covers it. Equivalently, always send \(pq\) to \(pq\) on these edges.
3. Thus an edge entering early \(a_r\) from any other state carries no actual \(q\). More directly, its source set is \(pr,p\), or \(0\), so the raw extension already lies in \(pr\). Condition (rq) supplies \(pr\) at the target. This also proves coverage without reasoning about individual histories.
4. Elsewhere \(pr\) persists by (P), and \(p,0\) extend to at most \(p\), with the stated fallback. A late vertex cannot lead back to an early one.

This removes the apparent circularity in “\(q\) is visited only in state \(pq\).” The induction concerns the part of the play where the I.1 states are in use.

**T66–69, I.2 — CORRECT.** At an early \(a_r\), either \(p\) or \(pq\) as source would imply \(pr\) winnable there by (P) and monotonicity. A source \(r\) containing the current color can only occur at \(a_r\) or an uncolored vertex, and the construction introduces it on the actual play only at \(a_r\). Thereafter every early successor is uncolored, so \(r\) propagates. Elsewhere extension by \(p\) or nothing stays in the chain \(0\subset p\subset pq\), and the first admissible winnable member covers it. The \(a_q\) override is valid as above.

**T71–81, II.1 — CORRECT.** At \(a_p\) the projection is \(p\), even from a state carrying a fictitious later color. At \(a_q\), any source containing \(p\) is excluded by the unprojected extension, and projection removes \(r\) from every remaining possibility. At \(a_r\), a source containing \(p\) certifies (rq), and one containing \(q\) certifies (rp). These are separate singleton source families, so the update can distinguish them. From \(0\) the assumed disjunction supplies a cover of \(r\). At uncolored successors the old candidate remains eligible by (P), or \(0\) is covered by any nonempty state. These arguments use the same fixed flags throughout the arena.

**T83–90, II.2 — CORRECT with the following edge detail.** A deep vertex has only deep successors. A nondeep predecessor can enter a deep region **without** going through \(a_r\), since depth is defined by ancestry. At such an uncolored target it sends a single \(0,p\), or \(q\), possibly reduced by projection. At \(a_r\) only \(r\) survives the exclusions. From a deep predecessor to an early successor no color is added. Each surviving outside singleton \(c,d\) stays in that same family, and \(m\) stays in its own family. Projection can produce \(0\), which is covered alongside any surviving singleton. If only \(0\) remains it is winnable and the fallback applies. Thus a two-member demand never has to be split across target labels. For late successors use T40–43.

**T92–97, middle-\(b\) lemma — CORRECT.** Order the extremes so \(b_c<b_m<b_d\). Jointly winnable here means one continuation, with unrestricted memory for the purpose of witnessing JW. If \(v=a_r\), both singleton hypotheses cannot hold. Indeed one of \(c,d\) differs from \(r\), and the other two colors can potentially occur later, but this alone does not exclude a win. The precise point is that the construction at \(a_r\) admits only sets containing \(r\). For the lemma itself, if \(v\) is colored, count its color explicitly as follows.

If \(r=c\) or \(r=d\), a winning strategy for the opposite singleton already wins for both by monotonicity after including \(\mathrm{col}(v)\). If \(r=m\), winning from \(c\) requires avoiding \(b_d\), and winning from \(d\) requires avoiding \(b_c\). These two requirements need not be jointly achievable. **Consequently the lemma as universally stated is WRONG.** The preceding sentence claiming the two singleton hypotheses cannot hold at \(a_r\) is withdrawn. The application in T87–88 is valid because both members must contain \(\mathrm{col}(v)\), forcing \(v\) uncolored.

An explicit counterexample to T92 uses the order
\[
s,a_c,a_d,a_r,b_c,b_r,b_d,t .
\]
Let \(s\) be Eve's with successors \(a_c,a_d,a_r\), with \(a_c,a_d\) forced to \(t\). Let \(a_r\) be Adam's with choices \(b_c,b_r,b_d\), and let each \(b\) go to the uncolored sink \(t\). **Correction to this example:** the choice \(b_r\) would win jointly. Instead make the successors of \(a_r\) exactly \(b_c,b_d\), with \(b_c\) forced to \(b_r\), and \(b_r,b_d\) forced to \(t\). Now all three \(b\)'s are strict descendants, \(m=r\), and from \(c\) only the \(b_c\) move wins, while from \(d\) only the \(b_d\) move wins. The game is won by Adam from \(s\). This counterexample concerns the lemma alone.

For the repaired lemma add \(\mathrm{col}(v)=\varnothing\), or require both singleton candidates to contain \(\mathrm{col}(v)\). Now only the three \(b\)'s can supply colors from \(v\) onwards. If Adam cannot avoid \(b_d\) from \(b_m\), any prefix of \(\tau_c\) reaching \(b_m\) would admit a consistent continuation reaching \(b_d\), a contradiction. Otherwise follow \(\tau_d\) up to \(b_m\) and then avoid \(b_d\). A prefix reaching \(b_m\) cannot already have visited \(b_c\), by extendibility under \(\tau_d\), and \(b_c\) cannot occur later by the order. Both objectives hold. Only the common first move and its residual JW property are used in the finite-memory construction.

**T99–104 — CORRECT after these repairs.** At an early start only \(0\) or \(p\) is needed, and Adam's winning hypothesis supplies winnability. Example 2.7 forces two different moves after the two prefixes at the merge, so one state fails and two suffice. Theorem 3.2 concerns five targets. Section 6, p. 14 identifies the acyclic three- and four-target questions separately. The reduction above removes the multiple-color exclusion at T104.

## 3. PROVED — Companion lemmas

- **L7–9, Proposition 1 — CORRECT.** The same continuation wins for every smaller visited set.
- **L11–14 — GAP.** Insert “both consistent with that strategy” in the residual-strategy assertion. Off-strategy prefixes have no winning guarantee. For example, give Adam an initial choice of a safe sink or entry to Example 2.7. A positional strategy choosing the sink wins while assigning the same bit to the two incompatible off-strategy prefixes at the merge.
- **L16–28, Lemma 2 — CORRECT.** Comparability gives compatibility. A singleton in a three-element antichain forces the two other singletons, and otherwise only the three pairs work. Variation forces past occurrences off \(x\), and absence of a future occurrence would make one history safe with every continuation. The two-occurrence bound then fixes the entire colored past and future relevant at \(x\).
- **L30–41, Lemma 3 — CORRECT under L16–28’s shape hypotheses.** State these hypotheses explicitly, or argue by contradiction assuming a pairwise incompatible triple. Here \(x\) is uncolored, so the defect of T92 does not arise. If the displayed order is reversed, exchange 1 and 3. The two strategy-splicing cases then give a common continuation.
- **L43–46 — CORRECT.** Ignore sink loops when processing vertices and give each sink its forced move. At Eve vertices every successor of a winning configuration wins for Adam, and at Adam vertices the chosen maximal representative has a good move that works for every subset assigned to it. Extend \(f\) arbitrarily on unreachable configurations.
- **L48–57, Lemma 4 — CORRECT.** The splice must first disagree strictly before \(a_r\), since arrival there would already complete the objective. At that disagreement \(a_r\) and every \(b\) are strict descendants, so \(pq\) is the unique reachable maximum above \(q\). Both choices coincide, a contradiction.
- **L59–69, Corollary 5 — CORRECT for the stated universal-prefix obstruction.** The argument actually excludes such a triple under the chosen \(f\). L66–69 correctly identify the limitations of the companion argument alone. The per-edge construction resolves them.

## 4. Checker audit

**C11–22, C38–53, C54–82 — CORRECT on the intended disjoint, topologically numbered inputs.** The recursion tests a common Adam successor for the entire family. Removing dominated members before filtering is sound because undecidedness is upward closed. The calls to `Z` for the case flags already include the vertex color. The early \(a_q,a_r\) overrides match the proof. The filter at C65 prevents the false colored-vertex version of T92 from being used. C13–14 can include an earlier sink in its own descendant set, but this cannot make it early with three disjoint colors, and its own color is already present in every relevant candidate.

**C34–37 — WRONG as a case label.** The condition is equivalent, when `two` holds, to \(a_r\) being early. It need not detect an early \(a_q\) or an early uncolored vertex. I reproduced `no early vertex` on the ordered colors \(p,q,r,p,q,r,0\) with edges
\[
0\to1,\quad 1\to2,3,6,\quad 2\to6,\quad 3\to4\to5\to6,\quad 6\to6
\]
and Adam controlling 1. Vertex 1 is early and \(pq\) wins there by moving to 6. Vertex 2 is late. Rename the bucket `a_r not early or incomplete targets`, or classify by `any(early(v) for v in range(n))` and the actual flags. C38–39 compute the strategy flags independently.

**T105–106, C3–6, C74–103 — GAP in the description of coverage.** C76 checks the constructed families. C86–95 builds transitions only for reachable vertex-label pairs, with one selected Adam move and every Eve move. C96–103 replays reachable triples up to sinks, checking that the actual mask is never 7. C85 returns immediately for a decided start. Thus the checker verifies reachable pushes and safety with these shortcuts. It does not literally assert family membership for each replayed triple or build a total table for unreachable inputs. The proof supplies the arbitrary completion. The generator at C104–112 uses exactly two disjoint occurrences per color and one final uncolored sink.

## 5. COMPUTED — Independent counterexample search

I used an independent topological search in `search.cpp` in the review working folder. Backward induction on the vertex and the actual color mask determines unrestricted winning. For bounded memory, each incoming **predecessor-state and edge** supplies one indivisible collection of masks. At each vertex I enumerated assignments of these collections to one or two local labels up to swapping labels, tried every Adam move per occupied label, and propagated every Eve edge. A collection contained in another can follow the larger one's label. This searches edge updates directly without using early/late states or the middle-\(b\) lemma.

| Range | Games | Adam wins | Adam wins but no positional win | Adam wins but no two-state win |
|---|---:|---:|---:|---:|
| 6 vertices, exhaustive | 2,818,800 | 1,779,183 | 240 | 0 |
| 7 vertices, restricted exhaustive | 4,013,835 | 1,609,011 | 240 | 0 |
| 8–17 vertices, random | 500,000 | 381,819 | 10 | 0 |

The exhaustive runs used start 0, forward edges, implicit sink loops, both owners at branching vertices, and six colored vertices with two occurrences per color up to color permutation. The six-vertex run allowed every forward edge subset, including multiple sinks and unreachable vertices. The seven-vertex run used one uncolored vertex in every possible position, all vertices reachable, a unique final sink and outdegree at most two away from it. The random run used 50,000 trials per size with `mt19937` seed 1045. Counts refer to ordered inputs.

As controls, the search found Example 2.7 winning with two states and losing with one. A five-color adaptation in `control.cpp` rejected two states for Neider’s \(G_3\) and found a winning three-state assignment allowing a third label at \(x\).

**O1–6 — COMPUTED from the supplied log.** The three rows total 1,900,000 generated games and 1,184,235 Adam wins. Each case subtotal equals its reported win count. I did not reproduce those random streams or the separate approximately 16.8 million checks mentioned in the request. I ran the supplied checker on four targeted inputs, including the case-label witness and Example 2.7.

**Final assessment.** The unrestricted statement of T92 is false at a colored \(a_r\). Its actual use requires an uncolored vertex whenever both extreme singleton sets are present, so the repair is local. With that restriction, the fallback and invariant conventions, and the explicit edge updates above, the argument proves the three-color claim.
