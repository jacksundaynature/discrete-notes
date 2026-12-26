# Two memory states suffice for Adam on acyclic arenas with three target sets of size two

2026-12-26 (version 1)

> **Status.** AMR-2026-205, version 1. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed an earlier text of the proof adversarially ([ANS-1045](../../reviews/ANS-1045-codex-review-memory2-187.md)) and found it proved after minor repairs. The repaired text was reviewed again ([ANS-1053](../../reviews/ANS-1053-codex-confirm-memory2-205.md)), with the verdict PROVED; that review asked for four corrections of wording, which do not affect the theorem. These last corrections, listed in Section 7, were not reviewed again. Nothing here is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed.

## Abstract
In a generalized reachability game Eve has to visit each of k target sets and Adam tries to prevent one of the
visits.  For target sets of size at most two, Neider (arXiv:2611.38855v1) gave an acyclic game with k = 5 in which
Adam needs three memory states, refuting a conjecture of Fijalkow, and listed the two-state bound on acyclic arenas
as open for k = 3 and k = 4 (Section 6, p. 14).  We prove that for k = 3 two states suffice: if Adam wins a game on
an acyclic arena with three target sets of size at most two, he wins with two memory states.  Target sets may
overlap.  With Neider's Example 2.7 the worst case for k = 3 is exactly two states.  The case k = 4 remains open.
A program builds the strategy of the proof on random games and checks it.  The proof was reviewed
adversarially by a second AI system, and the repaired text was confirmed in a second review; the last corrections
of wording asked for there were not reviewed again.  We claim
no novelty beyond what is stated.

## 1. Setting and result
We use the definitions of Neider (arXiv:2611.38855v1, Definitions 2.1-2.6).  An arena is a finite directed graph
whose vertices belong to Eve or to Adam and in which every vertex has a successor.  It is *acyclic* if its only
cycles are self-loops at sinks.  A game has an initial vertex s and target sets F_1, ..., F_k, and Eve wins a play
if it visits every target set.  Every |F_c| <= 2.  A memory structure has a finite set of states, an initial state
and an update along each edge; a strategy with memory chooses Adam's move from the current vertex and the current
memory state, where the state includes the update along the edge into the vertex.  mem(G) is the least number of
states with which Adam wins.

**Theorem.** Let G be a game on an acyclic arena with three target sets of size at most two.  If Adam wins G, then
mem(G) <= 2.

**Corollary.** For three target sets of size at most two on acyclic arenas, the largest value of mem(G) over the
games won by Adam is 2.  (The lower bound is Neider's Example 2.7.)

### 1.1 Reduction to disjoint target sets
The source (Section 2) assumes the target sets pairwise disjoint and states that splitting vertices changes neither
the winner nor the memory.  For the upper bound we spell this out, keeping the arena acyclic.  Replace each vertex
v that is not a sink by a block of vertices, one per color of v (a single uncolored vertex if v has no color).
Edges into v enter the first vertex of the block, the internal edges are forced, and the last vertex has the
owner of v and edges to the first vertices of the blocks of the successors of v.  For a sink, put the self-loop
only on the last vertex of its block (a loop back to the first vertex would create a longer cycle).  The new
initial vertex is the first vertex of the block of s.  Target sets keep their sizes and become pairwise disjoint,
the arena stays acyclic, and every play passes through whole blocks, so a play of the new game visits the same
colors as the corresponding play of G.  Given a winning strategy with m states in the new game, keep at v the
memory state that the new strategy has at the last vertex of the block of v: the initial state is obtained by
running the new memory through the initial block, and along v -> w apply the new update on the connecting edge
and then along the forced edges of the block of w; Adam uses the move of the last vertex.  This is a winning
strategy with m states in G.  So mem(G) is at most the memory needed in the new game, and it suffices to prove the
theorem for pairwise disjoint target sets.

From now on target sets are pairwise disjoint and every vertex has at most one color.  Vertices not reachable from
s are deleted (a strategy is extended arbitrarily to them).  We number the vertices in a topological order of the
arena without its sink loops, with s first; ancestors, descendants and "strict" refer to this graph without sink
loops.  Colors are 1, 2, 3; col(v) is the set of colors of v.  We write xy for {x, y}, x for {x} and 0 for the
empty set.

## 2. Tools
*Winnable sets.*  A set S of colors is winnable at v if Adam wins the game that starts at v when the colors of S
count as visited; the color of v itself counts as visited in the continuation.  A family F of sets is *jointly
winnable* (JW) at v if one strategy from v (of any memory) wins for every S in F at the same time.  The empty family
is JW.  The set of all colors is never winnable.  S is *admissible* at v if S contains col(v) and is winnable at v.

(M) If F is JW at v and every member of F' lies in a member of F, then F' is JW at v (the same strategy wins
    against fewer visited colors).
(P) If F is JW at v, put F_w = {S ∪ col(w) : S ∈ F}.  If v is Eve's, F_w is JW at w for every successor w; if v is
    Adam's, for the successor w chosen by a common winning strategy (restrict the strategy after the first edge).

*Ancestor colors and decided sets.*  A(v) is the set of colors having a vertex that is v or an ancestor of v; the
set of colors really visited by a finite play ending at v lies in A(v).  N(v) is the set of colors having no vertex
that is a strict descendant of v.  A set H is *decided* at v if N(v) \ H is nonempty, and *undecided* otherwise.
If the set really visited at v is decided, some color can no longer be visited and Adam wins every continuation.
If col(v) ⊆ H, H is decided at v and w is a successor other than v, then H ∪ col(w) is decided at w: a color c in
N(v) \ H has no vertex below v, so c ∉ col(w) and c ∈ N(w).  At a sink loop the set stays H.  (Really visited sets
always contain the color of the current vertex; for a hypothetical H without col(v) the claim can fail, e.g. at a
sink of color p with H = qr.)

*States, invariant and update.*  At every vertex v we fix at most two JW families, the *states* at v, and label them
injectively by 0 and 1 (an unused label gets the empty family).  For each Adam vertex v and each label we fix a
move: for a nonempty family F a successor w for which F_w is JW at w, which exists by (P); for the empty family any
successor.  For a state F at v and an edge v -> w that can be used (any edge if v is Eve's, the fixed move if v is
Adam's), let
  U_S = S ∪ col(w),   T_S = U_S ∩ A(w),   demand(F, w) = { T_S : S ∈ F and T_S is undecided at w }.
By (P), U_S is winnable at w for every S ∈ F (before the intersection with A(w)); hence every member of demand(F, w)
is admissible at w (it contains col(w) and lies in the winnable U_S).  We use this as "(P) at w".  A state at w
*covers* demand(F, w) if every member of the demand lies in a member of the state.  For each used edge and each
label at v we choose one label at w whose state covers the whole demand; this defines the update on that edge.  The
empty family covers only the empty demand.  At s: if {col(s)} is decided at s, the initial label is arbitrary;
otherwise it is a label whose state covers {col(s)}.

**Lemma 2.1 (principle).** Suppose that for every used edge and every state at its tail some state at the head
covers the demand, and that the initial state is chosen as above.  Then the two-state strategy wins.
*Proof.* We show by induction along a play consistent with the strategy that at each vertex v with state F the set
H really visited is decided at v, or H ⊆ S for some S ∈ F.  At s this holds by the choice of the initial state.  If
H is decided, so is H ∪ col(w) at w.  If H ⊆ S ∈ F and H' = H ∪ col(w) is undecided at w, then H' ⊆ T_S (since
H' ⊆ A(w)), and T_S is undecided because N(w) ⊆ H' ⊆ T_S; so T_S is in the demand and lies in a member of the
new state.  The play reaches a sink t and stays there.  If H is decided at t, a color is missing.  Otherwise H lies
in a member of a JW family at t, a winnable set, which is not the set of all colors.  So Adam wins every play
consistent with the strategy. ∎

No update consults the really visited set: the update depends only on the edge and the label.

*Early and late vertices.*  A vertex v is *early* if every color has two vertices and the second vertex of each
color (in the numbering) is a strict descendant of v.  Otherwise v is *late*.  An ancestor of an early vertex is
early, so the predecessors of an early vertex are early and no edge leads from a late vertex to an early one.  An
early vertex is not the second vertex of a color.

## 3. Late vertices
For a vertex v let B(v) = col(v) ∪ N(v), and let 𝒜(v) be the set of maximal elements among all sets that are
admissible and undecided at v and lie in A(v).  At a late vertex v the states are: the single family 𝒜(v) if it is
JW at v (this includes 𝒜(v) = ∅, the empty family); otherwise the families {S} for S ∈ 𝒜(v).

**Lemma 3.1.** Let v be late.  Every set S that contains col(v), lies in A(v) and is undecided at v satisfies
B(v) ⊆ S ⊆ A(v), and |A(v) \ B(v)| <= 2.  Hence |𝒜(v)| <= 2, and if |𝒜(v)| = 2 then 𝒜(v) = {B ∪ c, B ∪ d} with
B = B(v) and A(v) \ B(v) = {c, d}.
*Proof.* S contains col(v), and contains N(v) because S is undecided.  A color c in A(v) \ B(v) is not col(v), so
it has a vertex that is a strict ancestor of v; it is not in N(v), so it has a vertex that is a strict descendant
of v.  As |F_c| <= 2 these are its first and its second vertex.  If all three colors were of this kind, v would be
early.  So |A(v) \ B(v)| <= 2, and an antichain of sets between B(v) and A(v) has at most two members; two members
are B ∪ c and B ∪ d. ∎

**Lemma 3.2.** Let w be late, let F be a JW family at the tail of a used edge v -> w (v early or late), and let the
demand be computed as above.  Then a state at w covers demand(F, w).  The same holds for the demand {col(s)} at a
late initial vertex s when it is undecided.
*Proof.* Every member of the demand is admissible and undecided at w and lies in A(w), so it lies in a member of
𝒜(w); in particular the demand is empty if 𝒜(w) is.  If 𝒜(w) is a single state, it covers the demand.  Otherwise
𝒜(w) = {B ∪ c, B ∪ d} is not JW.  If neither {B ∪ c} nor {B ∪ d} covered the demand, it would contain a set T1 not
inside B ∪ d and a set T2 not inside B ∪ c.  By Lemma 3.1 both contain B and lie in B ∪ {c, d}, so T1 contains c,
lies in a member of 𝒜(w), and T1 = B ∪ c; likewise T2 = B ∪ d.  Then 𝒜(w) is contained in the demand, which is JW
at w by (P) and (M), a contradiction.  For s the demand {col(s)} is admissible because Adam wins. ∎

If some color has at most one vertex, every vertex is late, and the theorem follows from Lemmas 2.1 and 3.2.

## 4. Early vertices
From now on every color has two vertices.  Let a_c be the first and b_c the second vertex of color c, and name the
colors p, q, r so that a_p < a_q < a_r in the numbering.  Because the numbering is topological, a_q and a_r are not
ancestors of a_p, a_r is not an ancestor of a_q, and the b's are strict descendants of every early vertex.  Hence
A(a_p) = p, A(a_q) ⊆ pq, and col(w) = 0 for every early w other than a_p, a_q, a_r.  A vertex is *deep* if it is a_r
or a descendant of a_r.  A descendant of a deep vertex is deep, and col(w) = 0 for every early deep w other than a_r (no first vertex a_c
is a strict descendant of a_r, and an early vertex is no b_c; late deep vertices, such as the b's, may be colored).

For a list L of sets, "first of L at v" is the first set in L that is admissible at v; it may not exist.  Since a
subset of a winnable set is winnable, if a set U in L is admissible at v and every earlier set of L contains U,
then first of L at v exists and contains U.  Consider the conditions
  (rq): a_r is early and pr is winnable at a_r;      (rp): a_r is early and qr is winnable at a_r.
Edges into late vertices and the late initial vertex are covered by Lemma 3.2.  Below we list the states at the
early vertices in each case and check every edge v -> w between early vertices; v is then early, and its state is a
family F.  If F is empty the demand is empty.  If F = {T}, the demand consists of T_T = (T ∪ col(w)) ∩ A(w) or is
empty.  An edge with U_T not winnable at w is never used (by (P)).

### Case I: a_q is early and pq is winnable at a_q

**Case I.1: (rq) holds.**  States at an early v: {pq} if pq is admissible at v; {pr} if pr is admissible at v; if
neither, {first of [p, 0]} if it exists, and otherwise the empty family.  Every state is {T} with T ∈ {pq, pr, p, 0}
or empty.  For an edge v -> w between early vertices with state {T} at v:
(a) w = a_q.  T_T ⊆ A(a_q) ⊆ pq, and pq is admissible at a_q (Case I), so {pq} is a state at a_q and covers.
(b) w = a_r.  If T = pq, then U_T = pqr is not winnable, so the edge is not used.  If T ∈ {pr, p, 0}, then
    U_T ⊆ pr, and pr is admissible at a_r by (rq), so {pr} is a state at a_r and covers.
(c) w ∉ {a_q, a_r}, so col(w) ∈ {0, p}.  If T ∈ {pq, pr}, then U_T = T, which contains col(w) and is winnable at w
    by (P) at w; so {T} is a state at w and covers.  If T ∈ {p, 0}, then U_T ∈ {p, 0} is admissible at w.  If
    {pq} or {pr} is a state at w, it covers, since both contain p.  Otherwise first of [p, 0] at w exists and
    contains U_T, by the remark on lists.
No statement about the history of the play is needed.  (As a consequence, a play that has visited a_q and is still
at an early vertex is in state {pq}; this is the claim "q is visited only in state pq".)

**Case I.2: (rq) fails.**  States at an early v: {first of [pq, p, 0]} if it exists, and {r} if r is admissible at
v; if neither exists, the empty family.  Let the state at v be {T}, T ∈ {pq, p, 0, r}.
(a) w = a_q.  T_T ⊆ A(a_q) ⊆ pq, and pq is admissible at a_q, so first of [pq, p, 0] at a_q is pq and covers.
(b) w = a_r.  If T ∈ {pq, p}, then U_T contains pr; if the edge were used, pr would be winnable at a_r, which is
    (rq).  So T ∈ {0, r}, U_T = r, and r is admissible at a_r by (P) at a_r; {r} is a state and covers.
(c) w ∉ {a_q, a_r}, so col(w) ∈ {0, p}.  If T ∈ {pq, p, 0}, then U_T ∈ {pq, p, 0} is admissible at w, and first of
    [pq, p, 0] at w contains it.  If T = r and col(w) = p, then w = a_p, T_T = p, which is admissible, and first of
    [pq, p, 0] at w contains p.  If T = r and col(w) = 0, then U_T = r is admissible at w, so {r} is a state at w
    and covers.

### Case II: Case I does not hold
So if a_q is early, pq is not winnable at a_q.

**Case II.1: (rq) or (rp) holds** (so a_r is early).  States at an early v: X = {first of [pr, p]}, where pr is in
the list only if (rq) holds; Y = {first of [qr, q]}, where qr is in the list only if (rp) holds; each only if it
exists.  If neither exists: {first of [0]} if it exists, and otherwise the empty family.  Let the state at v be
{T}, T ∈ {pr, p, qr, q, 0}.
(a) w = a_p.  T_T = p (as A(a_p) = p), which is admissible at a_p; so X exists at a_p and contains p.
(b) w = a_q.  If p ∈ T, then U_T contains pq; if the edge were used, pq would be winnable at the early vertex a_q,
    contrary to Case II.  So T ∈ {0, q, qr}, T_T = q (r, p ∉ T_T since A(a_q) ⊆ pq and p ∉ T), which is
    admissible; so Y exists at a_q and contains q.
(c) w = a_r.  If T ∈ {p, pr}, then U_T = pr is winnable at a_r, so (rq) holds and pr, which contains r, is the
    first of [pr, p] at a_r: X = {pr} covers.  If T ∈ {q, qr}, likewise (rp) holds and Y = {qr} covers.  If T = 0,
    then T_T = r; if (rq) holds, X = {pr} is a state at a_r, and otherwise (rp) holds and Y = {qr} is.
(d) w ∉ {a_p, a_q, a_r}, so col(w) = 0 and U_T = T is admissible at w.  If T = pr, then (rq) holds, so pr is in
    the list at w and X = {pr}.  If T = p, X exists and contains p.  Likewise for qr and q with Y.  If T = 0, then 0
    is admissible at w, so a nonempty state exists at w (X, Y, or {0}), and every nonempty state covers {0}.

**Case II.2: neither (rq) nor (rp).**  Let b_c < b_m < b_d be the second vertices in the numbering; m is the color
whose second vertex is in the middle.
*States at an early vertex v that is not deep:* X = {first of [p]}, Y = {first of [q]}, each if it exists; if
neither exists, {first of [0]} if it exists, and otherwise the empty family.
*States at an early deep vertex v:* Z = the family of those of the sets c, d that are admissible at v, if it is
nonempty; M = {m} if m is admissible at v; if neither, {first of [0]} if it exists, and otherwise the empty family.
Z is JW at v: if Z has two members, both contain col(v), so v is uncolored, and Lemma 4.1 applies.
*Edges into an early w that is not deep.*  Then v is not deep and its state is {T} with T ∈ {p, q, 0}.  The checks
(a), (b) and (d) of Case II.1 apply verbatim (with the lists [p] and [q]).
*Edges into w = a_r (early).*  Then v is not deep.  If T ∈ {p, q}, U_T contains pr or qr, and the edge is not used,
since neither (rq) nor (rp) holds.  So T = 0 and T_T = r, which is admissible at a_r.  If r = m, M is a state at a_r;
otherwise r ∈ {c, d} and Z contains the set r.
*Edges into an early deep w ≠ a_r.*  Then col(w) = 0, and the state at v is {T} with |T| <= 1, or Z, or M, or {0}.
Each member of the demand has at most one color and is admissible at w.  A member c or d lies in Z at w, a member m
in M at w, and a member 0 is covered by any nonempty state at w, which exists because 0 is then admissible.  If the
state at v is Z, the demand consists of members of {c, d, 0}, all covered by Z at w (a demand {0} alone by any
nonempty state).  So a two-member demand is never split between two states.

**Lemma 4.1.** Let v be early, deep and uncolored, and let c, d be as above.  If c and d are both winnable at v,
then the family {c, d} is JW at v.
*Proof.* From v on, the only colored vertices that can be visited are b_c, b_m and b_d, since v is uncolored and
no first vertex is a strict descendant of a deep vertex.  No path leads from b_m to b_c or from b_d to b_m.  When c
counts as visited, Adam has to prevent visiting both b_m and b_d; when d counts as visited, both b_c and b_m.  Let
τ_c and τ_d be strategies from v that do so.
(i) If from b_m Eve can force a visit to b_d, no play consistent with τ_c visits b_m: otherwise its prefix up to
b_m would have a continuation consistent with τ_c through b_d.  So τ_c prevents both events.
(ii) Otherwise Adam has a positional strategy σ from b_m that avoids b_d (a safety game).  Play τ_d until b_m is
visited and σ from then on.  If a play visits b_m, its prefix up to b_m is consistent with τ_d and so does not
visit b_c (this prefix already visits b_m, and any continuation consistent with τ_d would visit both); b_c cannot
come after b_m; and σ avoids b_d.  So every play visits b_m alone among the three or does not visit b_m, and both
events are prevented. ∎

The lemma needs the hypothesis that v is uncolored.  At a colored vertex it can fail: with order s, a_c, a_d, a_r,
b_c, b_r, b_d, t, let Eve at s choose among a_c, a_d and a_r, let a_c and a_d lead to the sink t, let Adam at a_r
choose between b_c and b_d, and let b_c lead to b_r, and b_r and b_d to t.  Then m = r, from c only the move to b_c
wins, from d only the move to b_d.  (This example is due to the review.)  The construction never uses the lemma at
a colored vertex.

### The initial vertex
s is first in the numbering.  If {col(s)} is decided at s, any initial state will do.  If s is late, Lemma 3.2
gives the initial state.  If s is early, col(s) is p or 0 (a colored s is the first vertex of its color with the
smallest number, a_p), s is not deep, and {col(s)} is admissible because Adam wins.  In every case the states at s
contain a set containing col(s): in I.1, pq, pr or first of [p, 0]; in I.2, first of [pq, p, 0]; in II.1 and II.2,
X if col(s) = p, and otherwise X, Y or {0}.

By Lemmas 2.1, 3.2 and the checks of this section, Adam wins with two memory states.  This proves the theorem. ∎

## 5. Computational checks
The programs are in src/ and the logs in output/.  They use Python 3; memsat.py uses the SAT solver CaDiCaL 1.5.3
through python-sat 1.9.dev27 (set PYSAT_LIB to its folder if it is not installed).  Counts of random games are
numbers of tests and include repetitions.
- Controls (output/controls.out): the SAT checker gives memory 2 for Example 2.7 of the source, 3 for G3, 5 for G5,
  6 for G6, and 4 for a game of the shape of Fig. 12 of Bose et al. (arXiv:2607.14199v1, rebuilt from the text).
- construct.py (output/construct.out) builds the states of Sections 3 and 4 on random acyclic games with two
  vertices per color.  It asserts that every state is JW; for every reachable pair (vertex, label) at a vertex that is not a sink, with one
  selected Adam move and every Eve move, it asserts that the demand is covered by a state at the head; and on every
  reachable triple (vertex, label, really visited set) it checks that the visited set is never all three colors.
  It does not build updates for unreachable pairs (the proof completes them arbitrarily), and it skips a game whose
  initial set is decided.  The case label in the log records the flags only when a_r is early.
  Runs with seeds 1 to 4 (9 to 24 vertices): 2,000,000 games, of which 1,246,038 are won by Adam; no assertion failed.
- Searches for a game with memory >= 3 by random generation and hill climbing (search.py, seeded.py, targeted.py,
  split.py; SAT checker): for k = 3, 15,974,498 tests with no game needing three states; for k = 4 (not covered by
  the theorem), 3,790,780 tests with none.
- Observation, search restricted to a vertex x with three predecessors, one vertex of each color before x and one
  after x (collide.py, output/collide_11.out and collide_12.out): 687,781 tests, 11,825 games with memory 2, none
  needing three states, and no failure of the construction.
- An independent search by the reviewer (exhaustive on 6 vertices: 2,818,800 games, 1,779,183 won by Adam;
  restricted exhaustive on 7 vertices: 4,013,835 games; 500,000 random games on 8 to 17 vertices) found no game won
  by Adam without a two-state win.  We did not reproduce it.

## 6. Prior work and limits
The two-state bound on acyclic arenas was conjectured by Fijalkow (blog post, 2018, as cited in the source).
Neider (arXiv:2611.38855v1) refuted it for every k >= 5 and wrote: "The four-state bound is open for k = 4, and the
two-state bound on acyclic arenas for k = 3 and k = 4."  The source states in its AI statement that its author used
generative AI (Claude, Anthropic).  This note was also prepared with Claude, so overlap with unpublished work of the
source's author is possible.
Searched without finding an answer: DataCite (titles and descriptions), Zenodo metadata, and GitHub (the arXiv
identifier with and without version, and the topic words "Muller", "memory", "chromatic").  Not searched: full texts
on Zenodo; citation databases (rate limited when we tried).
Limits: k = 4 on acyclic arenas, and k = 3 on arenas with cycles (where the known bounds are 2 and 3), are not
addressed.

## 7. Review
An earlier text of the proof (Sections 2-4 and Appendix A) was reviewed adversarially by a second AI system, with
the verdict "PROVED after minor repairs" and no counterexample.  Its repairs are included: the reduction for
overlapping target sets (Section 1.1); the precise invariant for decided sets and the initial state (Section 2,
Lemma 2.1); the fallback to the empty family instead of a possibly losing state 0 (Section 4); the restriction of
Lemma 4.1 to uncolored vertices; the phrase "both consistent with that strategy" in Appendix A; the quantifiers in
Case I.1, now argued edge by edge without reference to histories; and the case label and the description of what
the checker verifies (Section 5).  The repaired text was reviewed a second time, with the verdict PROVED.  That
review asked for four corrections of wording, which are made here and were not reviewed again: the persistence of
decided sets is stated for sets containing the current color (Section 2); unused labels get the empty family
(Section 2); "col(w) = 0 for every deep w" is restricted to early deep w (Section 4); and Lemma A.4 and
Corollary A.5 assume that Adam wins.  We also made the description of the checker say "not a sink" (Section 5).

## Appendix A. The one-vertex obstruction (companion remarks)
These remarks explain why the lower-bound argument of the source does not give three states for k = 3; they are not
needed for the theorem.  Let W(v, S) mean that S is winnable at v, and let G(u, S) be the set of good moves at an
Adam vertex u (source, Definition 2.4).

**Proposition A.1 (monotonicity).** If S ⊆ S' and W(v, S'), then W(v, S) with the same strategy; in particular
G(u, S') ⊆ G(u, S).

*Compatibility.*  Two finite plays h, h' ending at x are compatible if one strategy of Adam from x wins after both.
If a winning strategy gives the same memory state to two finite plays ending at x that are both consistent with
that strategy, its residual strategy at x witnesses compatibility.  So a winning strategy gives pairwise different
states to pairwise incompatible plays that are consistent with it.

**Lemma A.2 (shape).** Let h1, h2, h3 end at x, be consistent with a winning strategy, and be pairwise incompatible,
and let O_i be the set of colors not visited by h_i.  Then {O_1, O_2, O_3} is {1, 2, 3} as singletons or the three
pairs; every color c has exactly two vertices, a_c a strict ancestor and b_c a strict descendant of x; and x is
uncolored.
*Proof.* If O_i ⊆ O_j, every strategy that wins after h_i wins after h_j.  The only antichains of three nonempty
subsets of {1, 2, 3} are the two listed.  If c ∈ O_i had no vertex below x, h_i would be compatible with every play.
A color visited by h_j lies at an ancestor of x or at x; at x it would be visited by all three. ∎

**Lemma A.3.** Assume the conclusions of Lemma A.2, with O_1 = 23, O_2 = 13, O_3 = 12 and h1, h3 consistent with a
winning strategy, and name the colors so that b_2 is the middle one of b_1, b_2, b_3 in the numbering.  Then h1 and
h3 are compatible.  (The proof is that of Lemma 4.1 with c = 1, m = 2, d = 3, at the uncolored vertex x.)

Assume in Lemma A.4 and Corollary A.5 that Adam wins the game.

**Lemma A.4.** Let Adam win the game.  Process the vertices in the numbering.  At an Adam vertex v let R(v) be the set of S(h) over finite
plays h ending at v consistent with the choices made so far; for each maximal M ∈ R(v) choose a good move g(v, M),
and for S ∈ R(v) put f(v, S) = g(v, M) for a maximal M ⊇ S.  Then f is a winning strategy, and there are no three
pairwise incompatible plays consistent with f ending at one vertex x with O = r, q, p.
*Proof.* By Proposition A.1 and induction along the numbering, every reachable (v, S) is won by Adam, so f is
winning.  Suppose h_pq, h_pr, h_qr are such plays (h_pq visits p and q, and so on).  By Lemma A.2 the colored
ancestors of x are a_p, a_q, a_r; name them so that a_p < a_q < a_r.  Then h_pq visits a_p and then a_q, and h_qr
visits a_q and then a_r.  Let π be h_pq up to a_q followed by the part of h_qr from a_q to x; π visits all three
colors.  If f made the same choices on π as on h_qr along that part, π would be consistent with f, which is
impossible for a winning f.  Let w be the first Adam vertex on that part where f chooses differently.  w is strictly
before a_r, since otherwise the prefix of π up to a_r, consistent with f, already visits all colors.  So
S(π up to w) = pq and S(h_qr up to w) = q, and every finite play ending at w visits only colors among p, q (a_r
and the b's are strict descendants of w).  So pq is the only maximal element of R(w) containing q, and
f(w, q) = f(w, pq), a contradiction. ∎

**Corollary A.5.** In an acyclic game with three target sets of size at most two that is won by Adam, no vertex has three finite plays
ending at it that are consistent with every winning strategy of Adam and pairwise incompatible.  So the argument of
the source's Theorem 3.2 (paths with no Adam vertex leading to one vertex) cannot give three states for k = 3.

## References
- D. Neider, Lower bounds on Adam's memory in generalized reachability games with target sets of size two,
  arXiv:2611.38855v1, 2026.
- S. Bose, N. Fijalkow, D. Hausmann, F. Horn, S. Paul, S. Schewe, T. Zhanabekova, Generalised reachability games,
  arXiv:2607.14199v1, 2026.
- N. Fijalkow, Generalized reachability games, blog post, 2018 (as cited in the source).
