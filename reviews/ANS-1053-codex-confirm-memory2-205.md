# ANS-1053 — Confirmation review of report 205

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the draft of [AMR-2026-205](../papers/adam-memory-three-targets-acyclic/paper.md) before publication; it explains its line references, which are to this draft and its files. The four corrections of wording that it asks for were made and are listed in Section 7 of the paper; they were not reviewed again. In this copy the request number in the title is replaced and every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `347b058600c25f2c1bbae87e673dc626040ab60dc4d32973b4ab725a5be49e45`.

**Verdict — PROVED.** I withdraw no further claim from ANS-1045. I retain its correction that the unrestricted middle-\(b\) lemma is false at a colored vertex. The revised Lemma 4.1 repairs that defect. All seven requested repairs are present. The restructured argument proves the two-state upper bound, including for overlapping targets. The worst-case bound is exactly two.

I found two wording problems in the main proof and a missing winning-game hypothesis in the standalone statement of Corollary A.5. I give the corrections below. None affects the theorem.

Line references **P**, **C**, **O**, and **R** refer to frozen-v1 `paper.md`, `src/construct.py`, `output/construct.out`, and ANS-1045, respectively. I verified all 22 entries in the manifest whose SHA-256 begins `5e1b5ac7`. The paper’s SHA-256 begins `4bef48fa`. The arXiv PDF was inaccessible through the web tool in this round. I checked the mathematical claims directly against the stated model and the supplied example.

## 1. Confirmation of the requested repairs

| Item | Verdict | Revised lines and assessment |
|---|---|---|
| Several colors at one vertex, R11–15 | **REPAIRED** | **P31–50.** Entry is at the first vertex, choice is at the last, and only the last vertex of a sink block loops. The initial memory runs through the initial block. Each update composes the connecting edge with the forced traversal of the destination block. |
| Decided histories, invariant, edge updates and initialization, R19–32 | **REPAIRED** | **P54–94, P224–231.** An actual decided history stays safe. Otherwise one family member contains the actual set. One target label covers the entire demand for each used edge and source label. A decided start permits either label. See the two wording qualifications below. |
| Fallback at losing vertices, R34–38 | **REPAIRED** | **P56–57, P103–104, P134–136, P145–147, P158–159, P171–174, P188–192.** Every fallback tests admissibility, including the list \([0]\). If it fails, the state is the empty family. This also covers a losing \(a_r\) on an avoidable branch. |
| Middle-\(b\) argument, R63–73 | **REPAIRED** | **P190–192, P204–222.** Lemma 4.1 requires an uncolored vertex. Two distinct admissible singletons force that hypothesis. The example at P218–222 uses the corrected two moves at \(a_r\). |
| Consistency and companion lemma, R80–82 | **REPAIRED** | **P285–300.** Both histories must be consistent with the same winning strategy. A.3 explicitly assumes the shape from A.2, including the uncolored merge and the locations of all six occurrences. The two extreme colors can be interchanged. |
| Quantifiers in I.1, R48–55 | **REPAIRED** | **P145–156.** The proof treats each possible source family on each used edge. At \(a_r\) the raw extension of \(pq\) is impossible. Every other source extends inside \(pr\). The history assertion is now a consequence. |
| Checker label and coverage, R89–97 | **REPAIRED** | **C1–9, C31–42, C44–52, C74–105, P239–245, O1–12.** The fallback bucket describes \(a_r\) correctly. The text identifies reachable pairs, the selected Adam move, all Eve moves, the actual-mask replay and the decided-start shortcut. Minor implementation details appear in §4 below. |

## 2. PROVED — Recheck of the main argument

**Reduction and model, P17–50 — CORRECT.** Forced expansion preserves the visited colors and all strategic choices. In particular, an original winning strategy wins in the expansion by ignoring internal edges and using the original update on connecting edges. Conversely, P40–44 contract the memory at the last vertex of each block. At a sink, the connecting loop already ends at the last vertex, so subsequent iterations apply just its loop update. Deleting unreachable vertices and ordering the remaining graph without loops justifies putting \(s\) first.

**Monotonicity, propagation and Lemma 2.1, P54–94 — CORRECT.** Restrict a common winning strategy after the selected first edge at Adam’s vertex or after any first edge at Eve’s vertex. This proves joint winnability of the entire raw extension family. Projection and removal of decided members preserve joint winnability by (M). For an actual covered history and an undecided successor history,
\[
N(w)\subseteq H'=H\cup\mathrm{col}(w)
\subseteq (S\cup\mathrm{col}(w))\cap A(w)=T_S.
\]
Thus the specific witness needed by the actual history survives filtering. A single covering label works simultaneously for every such witness. At a sink, an undecided actual set would contain all three colors, which no winnable member can cover. This closes the induction without any replacement at \(a_q\) or \(a_r\).

Two conventions deserve explicit wording.

- **P68–69 — NEW PROBLEM if read for arbitrary hypothetical \(H\).** At a sink \(v\) of color \(p\), take \(H=qr\). It is decided by P66, but the loop adds \(p\) and yields \(pqr\). The assertion holds for every actual history, exactly what P87–89 use. Write “If \(\mathrm{col}(v)\subseteq H\) and \(H\) is decided…” On a loop the set then stays fixed.
- **P71–74 — NEW PROBLEM if “an arbitrary family” includes non-JW families.** A spare label assigned \(\{pqr\}\) cannot satisfy the stated Adam move rule. Assign every spare label the empty family. Its demand is empty on every edge, and it works even when the initial label is arbitrary. This is an allowed choice in the existing construction.

**Early and late vertices, P96–125 — CORRECT.** Each color in \(A(v)\setminus B(v)\) has distinct strict past and future occurrences. Three such colors force earliness. At a late vertex the optional part therefore has dimension at most two. When the two maxima are incompatible, a demand escaping both singleton covers must contain both maxima themselves, since each demand member contains \(B\) and lies below a maximum. That contradicts joint winnability of the demand. This proves coverage by one label even for an incoming two-member family. Empty collections, incomplete targets and the late start are covered.

**Scope of depth, P127–132 — NEW PROBLEM in the literal wording.** P132 says “\(\mathrm{col}(w)=0\) for every deep \(w\) other than \(a_r\).” With the definition on P131–132 this is false. Whenever \(a_r\) is early, all three \(b\)’s are colored deep descendants. Insert **“early”** before “deep \(w\).” Every use requiring an uncolored successor is at an early deep vertex. Lemma 4.1 uses the valid fact that no first occurrence is strictly below \(a_r\). The proof needs no restriction on the colors of late descendants.

**Case I.1, P143–156 — CORRECT.** At \(a_q\), projection suffices for the \(pq\) cover. At \(a_r\), (P) excludes the full raw extension before projection, and (rq) supplies the cover for all other sources. Elsewhere both large sets persist when used, and either large set covers \(p\) and \(0\). If neither is available, the fallback list covers the admissible extension. Since \(q\) remains in the ancestor set after visiting \(a_q\), only \(pq\) can cover that continuing early history.

**Case I.2, P158–166 — CORRECT.** Entering early \(a_r\) from a set containing \(p\) would certify (rq). The other sources yield \(r\). The restructured proof also handles a hypothetical \(r\) sent to \(a_p\), where projection leaves \(p\). This closes the edge check even for labels that actual histories never reach.

**Case II.1, P168–184 — CORRECT.** The projections at \(a_p,a_q\) are respectively \(p,q\) on possible nonempty pushes, since a source containing \(p\) cannot enter early \(a_q\). At \(a_r\) a source carrying \(p\) or \(q\) certifies the corresponding flag by its raw extension. The zero source can use either available flagged pair. At an uncolored successor each allowed pair stays on its own list, and the singleton or zero fallback covers the remaining possibilities.

**Case II.2 and Lemma 4.1, P186–222 — CORRECT.** A nondeep predecessor can bypass \(a_r\) and enter an uncolored deep vertex directly. It contributes at most one singleton. A deep predecessor carrying \(Z\) can project only to \(c,d,0\). Any surviving extreme supplies a nonempty \(Z\) covering the whole demand, including \(0\). If only \(0\) survives, its admissibility ensures a nonempty cover. At \(a_r\) the failed flags exclude both \(p\) and \(q\) sources.

For the joint strategy, if Eve can force \(b_d\) from \(b_m\), a winning continuation for \(c\) must avoid \(b_m\) entirely. Otherwise follow the strategy for \(d\) until \(b_m\), then avoid \(b_d\). A prefix reaching \(b_m\) cannot already contain \(b_c\), and the order excludes it later. This gives one strategy for both sets. Only its common first move and the joint winnability of its residual demands are needed.

**Initialization and conclusion, P224–231 — CORRECT.** An early start is nondeep and has color set \(0\) or \(p\). The winning hypothesis supplies its admissibility, and the listed states cover it. For a decided start the persistence argument suffices. The two labels can be assigned independently at each vertex because the update reads both endpoints of the edge. The construction therefore yields a single two-state strategy.

**Corollary, P28–29 — CORRECT.** In the example encoded at `src/controls.py` lines 5–8, Eve chooses color 1 or 2 before the merge. Adam must select the same color again, since color 3 is then forced. One fixed move loses on one prefix, and one bit distinguishes them.

## 3. Appendix A

- **A.1 and compatibility, P282–288 — CORRECT.** Fewer visited colors preserve a win. Consistency and equal memory give the same winning residual strategy.
- **A.2–A.3, P290–300 — CORRECT.** Incomparability gives the two possible three-element antichains. Every color varies, so it occurs strictly in the past and must remain available in the future. The resulting shape suffices for the splice of Lemma 4.1, regardless of which extreme comes first.
- **A.4, P302–315 — CORRECT assuming Adam wins from \(s\).** This is the induction base at P306. The first disagreement must precede \(a_r\), since reaching it on the spliced prefix already completes all colors. At the disagreement \(pq\) is reachable and is the unique maximal extension of \(q\). Both moves must agree.
- **A.5, P317–319 — NEW PROBLEM as a standalone universal statement.** Add “won by Adam” to P317 and state the same assumption before A.4. Otherwise take a forced chain \(a_p\to a_q\to a_r\), followed by Eve’s choice of three distinct uncolored vertices all leading to the same uncolored sink \(x\). There is no winning Adam strategy. All three histories to \(x\) are therefore consistent with every winning Adam strategy by vacuous quantification, and no continuation wins after any of them. Under the winning hypothesis, apply A.2 to the histories under \(f\), then A.3 or A.4. This issue is confined to the appendix.

## 4. Checker and numerical evidence

**Checker audit — REPAIRED.** C37 tests exactly whether \(a_r\) is early, since earliness is predecessor-closed and the test allows \(v=a_r\). C38–39 report the raw winnability flags. C41–42 independently compute the construction flags. In particular a logged `I` can occur when \(a_q\) is late and \(pq\) wins there, so the log alone cannot count mathematical Case I. The revised docstring explains the distinction.

C44–52 checks a reduced demand, sometimes enlarged at \(a_q,a_r\). Removing dominated sets preserves coverage because undecidedness is upward closed. Each enlargement contains the projected set it replaces, and the relevant flag supplies winnability. C79–80 checks each constructed family and stores one or two families per vertex. C87–105 stops at sinks, where the forced loop preserves the actual mask. For literal precision, C5 could say “at most two families,” and P240–243 could say “at reachable nonsink pairs” for the transition checks. The replay checks safety at sinks too.

**COMPUTED in this round.** The four rows of O1–12 sum to **2,000,000 games and 1,246,038 Adam wins**. Each row’s case counts sum to its win count. I did not rerun those four streams.

I independently computed unrestricted winning by backward induction over all eight visited masks and compared it with `construct.run` on **12,000** random ordered arenas of 7–14 vertices, seed 1053, with two disjoint occurrences per color, arbitrary forward edge subsets and implicit sink loops. The two methods agreed on all games. Adam won **10,770**, with no checker assertion failure. I also reproduced the corrected label on R91–95’s witness and the individual wins and joint loss at the colored vertex of P218–222.

**Final assessment — PROVED.** The revised edge-by-edge construction closes the proof for three targets of size at most two. The scope corrections above make the auxiliary statements precise. The numerical checks play no role in the proof.
