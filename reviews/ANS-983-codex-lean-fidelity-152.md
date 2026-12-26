# ANS-983 — Lean fidelity review of report 152

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the file `CopsHamming.lean` of [AMR-2026-152](../papers/seeing-the-robber-hamming-graphs/lean/README.md), which is published unchanged. Texts changed afterwards were not reviewed. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `25f70e854ba2595fe9ed6a5ef31de07bf36d14612384fc5c269d51dfb4e133a2`.

**Overall verdict: ADEQUATE on all six items.** I found no vacuous or trivialising definition for \(n\ge1\). The SHA-256 of `lean/CopsHamming.lean` matches the requested prefix `b2bb135e` and the full digest in `SHA256SUMS`. My earlier report of a file mismatch was mistaken. This was a source review only. Compilation and the resulting axiom output are left to the separate build.

Line numbers below refer to `lean/CopsHamming.lean` unless another file is named. The game specification is Jones and Kinnersley, [*Limited-visibility Cops and Robbers on Hamming graphs*, §§2.1–2.2, pp. 2–4](https://arxiv.org/pdf/2509.05196#page=2).

## 1. Moves, visibility, walks and observation times — ADEQUATE

**Lines 19–41, 138–175.** In \(H(3,n)\), each edge changes exactly one coordinate. Every differing coordinate must be changed at least once, and changing each such coordinate once reaches the destination. Thus graph distance equals Hamming distance. `Step` permits staying or traversing one edge. `IsWalk` and `IsSchedule` apply that condition at every transition, separately for each cop. The cop-position function permits several cops to occupy the same vertex. `sees_iff` proves that distance at most two is equivalent to agreement in at least one of the three coordinates.

`Unseen` checks both positions of each cop against `r t`. The first conjunct at \(t=0\) checks placement. The second at \(t\) checks the next cop move against the robber’s current vertex. The first at \(t+1\) checks the subsequent robber move against those same cops. A sighting before the robber moves therefore counts even if the robber could immediately move out of view. This agrees with `paper.md`, lines 19 and 43.

**Numerical cross-check.** For \(n=1,2,3,4\), I independently constructed adjacency by requiring exactly one differing coordinate and formed each radius-two ball by two neighborhood expansions. Across all \(1,64,729,4096\) ordered vertex pairs respectively, the move and visibility tests agreed with the Lean predicates. For \(n=2\), the 1,024 legal one-cop, one-round plays split into 896 first sightings at placement, 96 after the cop move, 24 after the robber move and 8 with no sighting. Each observation time matters.

## 2. Adaptive strategies and placement order — ADEQUATE

**Lines 43–78.** `play σ r 0 = σ []` fixes the cops’ placement before any information about `r 0` reaches them. `history` then records the placement observation. At round \(t+1\), both new observations use the same newly chosen cop positions, first against `r t`, then against `r (t+1)`. The cops choose those positions using only the preceding history. `observe` gives the whole team the exact robber vertex if any cop sees him and `none` otherwise. The team can reconstruct its own past positions from the strategy and the observation prefixes.

`IsStrategy` checks the first move from the empty list to a singleton and subsequent moves after two more observations. Reachable decision histories after placement have length \(2t+1\). The extra legality conditions on unreachable histories impose no restriction on real play. A legal policy can be extended to impossible branches by staying put, and the unused even-length histories can all receive the initial configuration.

## 3. `CopsWin` and `seeNumber` — ADEQUATE

**Lines 28–41, 67–72, 377–380, 787–799.** One legal strategy must work against every legal robber walk. For a fixed strategy, every adaptive robber response produces such a walk, and any specified legal walk can be followed by the robber. This allows the robber to respond to the initial placement and anticipate the cops’ moves. The objective is a sighting, including one at placement. Capture is unnecessary. [Jones and Kinnersley, §2.1, pp. 2–3](https://arxiv.org/pdf/2509.05196#page=2)

The quantification over infinite walks also gives a uniform finite guarantee. For a fixed strategy, legal finite robber prefixes that have remained unseen form a finitely branching tree. If their lengths were unbounded, repeatedly choosing a child with arbitrarily long extensions would yield an infinite unseen walk, contradicting `CopsWin`. Conversely, a finite guarantee rules out every infinite unseen walk. Staying put permits continuation after a sighting.

For \(n>0\), constant robber walks exist. With zero cops every walk is unseen, as used explicitly at line 380. The upper bound supplies a winning count at lines 791–796. Thus `sInf` takes the minimum of a nonempty set of natural numbers and allowing zero cops gives the same minimum as the source’s positive-count convention.

## 4. `seeNumber_eq` and Theorem 1 — ADEQUATE

**Lines 377–397, 728–780, 786–799. `paper.md`, lines 33 and 63–73. `lean/README.md`, lines 10–12 and 20–21.** The lower bound excludes every \(k\) with \(3k\le n\), including zero. The upper bound supplies \(\lfloor n/3\rfloor+1\) cops. Lines 795–799 combine the two bounds using the actual winning set. Writing \(n=3q+r\) with \(r\in\{0,1,2\}\) gives
\[
\left\lceil\frac{n+1}{3}\right\rceil
=q+\left\lceil\frac{r+1}{3}\right\rceil=q+1.
\]
This proves precisely Theorem 1 throughout its stated range \(n\ge2\). The additional case \(n=1\) has one vertex, so one cop sees the robber at placement and zero cops fail. The README’s extension is correct. The hypothesis `0 < n` excludes the empty graph from the equality.

## 5. `copsWin_iff_scheduleWins` — ADEQUATE

**Lines 39–41, 74–85, 87–134. `paper.md`, line 21.** In the forward direction, line 88 evaluates the strategy on \(2t-1\) copies of `none`, with natural subtraction giving the empty list at \(t=0\). Lines 90–99 establish schedule legality. For a walk unseen by that schedule, the induction at lines 100–119 proves both that every observation is `none` and that actual play equals the schedule. Lines 113–114 use the two distinct observation times. Such a walk would defeat the original strategy.

Conversely, lines 120–134 use schedule index \(\lfloor(|h|+1)/2\rfloor\). It starts at zero, advances to one on the placement observation and advances once for every subsequent pair. `history_length` gives equality of play with the schedule for every walk. The equivalence therefore justifies using the entire fixed schedule to construct the evading walk, including the look-ahead in `paper.md`, lines 65–75.

## 6. README accuracy and scope — ADEQUATE

**`lean/README.md`, lines 3–6, 8–21 and 23–37. Lean lines 1, 20–72, 85–134, 185–199, 248–262, 302–397, 401–405, 428–492, 547–574, 683–726, 728–805. `paper.md`, lines 33–37 and 47–59.** The README accurately describes the definitions, both bounds, the strategy equivalence and the parameter range. The upper bound constructs a schedule directly in three dimensions with the third cop coordinate fixed. The initial diagonal placement and two-round enlargement of the clean rectangle match the strategy in [Jones and Kinnersley, Theorem 3.2, pp. 5–6](https://arxiv.org/pdf/2509.05196#page=5). `Winning.schedule` connects the auxiliary clean-set argument to actual walks. At lines 734 and 779–780 both initial clean sets are empty, so its starting condition admits every robber placement.

The lower bound specializes the interval argument of Lemma 1 to three coordinates and the specified reset rule. The general-dimensional harmonic bound and limit theorem, Theorems 2 and 3, are outside the formalization. The file imports only Mathlib and ends with the three stated `#print axioms` commands. The toolchain, build statistics and printed axiom lists in README lines 4–6 remain independently unverified in this review.
