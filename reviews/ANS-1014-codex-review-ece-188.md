# Referee review of Report 188 — ANS-1014

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-188](../papers/envy-cycle-best-responses-ef1/paper.md) and about an earlier copy of the excerpt [ANS-943](ANS-943-codex-hunt-learninggames.md); the line numbers refer to them. The repairs, and the direct proof taken from this report with one sentence corrected, were made afterwards and not reviewed again. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `31d9c899aae2f0cd1109300d0921bc0c6a77acef3384d240dd3eab57dde820aa`.

**I withdraw the claim in ANS-943 that the displayed bids attain 3 independently of cycle order** (excerpt lines 36, 58, 60). I also withdraw the bundle-value bounds in excerpt lines 32 and 54. **Report 188’s theorem is CORRECT.** The replacement bids work for every fixed cycle order. I give a direct proof below that also repairs the earlier upper-bound argument.

Line numbers refer to the frozen `paper.md`, `code/ece.py`, `code/out_ece.txt` and `excerpt-ANS-943.md`. I checked the source against the locally available v2 text. The web tool could not retrieve the [arXiv PDF](https://arxiv.org/pdf/2605.31253v2).

## 1. Verdicts by item

| Item | Verdict | Finding |
|---|---|---|
| Questions and quantifiers, `paper.md` 9, 13–17, 30, 51–53 | **CORRECT — PROVED** | Section 6, p. 27 asks both questions. For each prescribed \(\alpha>0\), choose \(H>\max\{3,3/\alpha\}\). The same instance then works for every fixed cycle order. |
| Envy graph, source and rotations, `paper.md` 19–23 | **CORRECT — PROVED** | Strict reported envy points from the envier to the holder. A source has indegree zero. Each participant takes her successor’s old bundle. Resolve cycles one at a time until acyclic, including after the last assignment. |
| Ties and report domain, `paper.md` 21–26 | **GAP — minor, repairable** | The three studied selection rules are correct. Line 24 omits the fixed item-order tie-break for Best-Item. Line 26 should specify nonnegative values, \(f(\varnothing)=0\), and a permutation as the list. The source defines \(\alpha\in[0,1]\). The same inequality extends to \(\alpha>1\). These details have no effect on the theorem. |
| Instances, `paper.md` 30–49, `ece.py` 101–107 | **CORRECT — PROVED** | All opponent rows, column orders and list choices agree. The last agent’s true values enter only the utility and fairness comparisons. |
| Search and termination, `paper.md` 57, `ece.py` 15–96 | **CORRECT — PROVED** | The relaxation covers every admissible run. A strictly increasing potential for the fixed opponents proves termination even with inconsistent strategic edges. See §3 below. |
| Allocation counts, `paper.md` 59–68, `out_ece.txt` 1–9 | **CORRECT — COMPUTED** | Independently reproduced \(20,8,8\) distinct relaxed final allocations and exactly one allocation containing \(p\) for the target in each case. |
| Attainment and all best responses, `paper.md` 51–53, 68–70 | **CORRECT — PROVED** | The replacement bids force a unique cycle at the decisive step. The upper bound and the location of \(qr\) follow by the case split below. |
| Correction of ANS-943, `paper.md` 5, 74, `out_ece.txt` 10–13 | **CORRECT — PROVED and COMPUTED** | Each old bid admits a two-cycle and a three-cycle with different final utilities. Either can be first under a fixed total order. |
| Controls, `paper.md` 76, `ece.py` 130–135, `out_ece.txt` 14–23 | **CORRECT — COMPUTED** | Each specified change makes \(r\) attainable. In line 76, replace “Changing one reported value must destroy the conclusion” with “Each of the following single-entry changes destroys the value-3 conclusion.” Identify “she” as the last agent and specify the displayed list for Preferred-Item. |
| Scope and positive reports, `paper.md` 9, 78 | **CORRECT — PROVED** | The stated instances establish the claimed failures. The qualification concerning positive singleton reports agrees with Proposition 4.13, p. 22. See §5 for an elementary extension in \(n\). |

## 2. Direct proof of the theorem — PROVED

Write \(X\) for the last agent. Bundle strings denote sets. All comparisons below use the reported values of the comparing agent. An empty bundle has no incoming edge, so its holder cannot participate in a cycle.

### The branch at \(q\)

In S, agents 1 and 2 take \(p,q\) in that order. Agent 3 envies \(p\) and assigns zero to \(q\). Agent 1 prefers \(p\) to \(q\), and agent 2 prefers \(q\) to \(p\). Thus agent 2 gets \(r\) unless \(X\) envies \(q\), in which case agent 3 gets \(r\).

In P, agents 1, 2 and 3 take \(d,p,q\). Agent 2 initially envies \(d\), and agent 3 continues to envy \(d\) after taking \(q\). Agent 4 envies \(p\). Hence agent 3 is the first envious source unless \(X\) envies \(q\), in which case agent 4 is the first envious source. This forces the recipient of \(r\) under both rules. All these picks precede any item choice by \(X\).

### When \(X\) blocks \(q\)

**S.** The unique cycle exchanges agents 1 and 3, leaving \((r,q,p,\varnothing)\). Additions and rotations keep the three initial goods in separate bundles. For agent 1, a competing bundle can have at most one of \(p,q\) and at most \(t,s\), so its value is at most \(2+0+3=5\). Agents 2 and 3 value the complements of \(q\) and \(p\) at 2 and 1. Thus no holder of an initial good has strict outgoing envy. Only \(t,s\) are available to \(X\).

**P.** Agents 2 and 4 exchange their bundles, giving \((d,r,q,p,\varnothing)\). Agents 2 and 4 retain \(r,p\) because the largest competing values are at most \(1+3=4<5\) for agent 2 and \(1<5\) for agent 4. Agent 3 envies \(d\) and has priority whenever she is a source. If \(X\) blocks her, \(X\) is an envious source and takes the next good. Thus the last two goods go to agent 3 or \(X\). Through the first of these assignments, agent 1 has no outgoing edge. With both goods assigned, the only possible bundle worth more than 10 to agent 1 is \(qts\) in this branch. If it occurs, \(X\) is empty and agents 1 and 3 exchange \(d\) and \(qts\). If the goods are split or both go to \(X\), agent 1 has no outgoing edge and agent 3 can envy only \(d\). In every case \(X\) gets at most \(t,s\). This argument also covers the search’s permission to change the target’s edges at every evaluation.

### When \(X\) leaves \(q\) unblocked

The holdings after assigning \(r\) are \((p,qr,\varnothing,\varnothing)\) in S and \((d,p,qr,\varnothing,\varnothing)\) in P. The fixed agents form the envy chain from the prospective holder of \(t\) to the holder of \(p\), then to the holder of \(qr\), and in P onward to the holder of \(d\). The empty agent immediately before \(X\) is therefore selected for \(t\). She still envies \(p\) afterward.

Only that agent and \(X\) can now be selected for \(s\). If the holder of \(t\) takes \(s\), the holders of \(p\) and \(ts\) exchange, and \(X\) remains empty. If \(X\) takes \(s\), the holder of \(p\) envies \(X\). Write \(a,b\) for the holders of \(p,t\), respectively. The only possible cycles are

\[
a\to X\to a,\qquad a\to X\to b\to a.
\]

Indeed, in S the holder of \(qr\) has no outgoing edge. In P the holder of \(qr\) can envy only the holder of \(d\), who has no outgoing edge. Neither bundle can enter a cycle. The two-cycle gives \(X\) the singleton \(p\), the three-cycle gives her \(t\), and absence of a cycle leaves her \(s\). After either rotation the graph is acyclic by direct comparison of the new holdings.

Consequently, \(X\) can receive only \(\varnothing,p,t,s,ts\). Whenever she gets \(p\), the allocation is \((s,qr,t,p)\) in S or \((d,s,qr,t,p)\) in P. Her respective utilities for the five possible bundles are \(0,3,1,1,2\).

### Attainment, cycle order and fairness

With `paper.md` line 70’s bids, \(X\) leaves \(q\) unblocked, envies \(t\) while empty, and takes \(s\). Once she holds \(s\), her reported values satisfy \(p=2>1=s=t\). Only the two-cycle is present. The listed order is valid for Preferred-Item. Thus the same bid attains 3 under every fixed cycle order.

With the old bids, \(p=t=1>0=s\). Both cycles are present. In S they are \((1,4)\) and \((1,4,3)\), and in P they are \((2,5)\) and \((2,5,4)\). Giving the three-cycle precedence yields \((s,qr,p,t)\) or \((d,s,qr,p,t)\), respectively. The target’s utility is then 1. There was no earlier cycle choice in these runs, so either precedence extends to a valid fixed total order.

For every fixed order the maximum is therefore 3, attained only with \(p\) alone. Removing either good from the other agent’s \(qr\) leaves true value \(H\) to \(X\), and \(\alpha H>3\). This disproves both guarantees for each prescribed positive factor. For a fixed finite \(H\), the failure holds exactly for \(\alpha>3/H\) in the best-response allocations. The dependence of \(H\) on \(\alpha\) in line 30 is essential.

## 3. Exhaustiveness and implementation — PROVED

- **CORRECT, `ece.py` 40–55.** Opponents’ edges use strict comparisons of additive sums. The target can never strictly envy an empty bundle. Every real report therefore supplies one of the enumerated subsets at each state. Allowing new subsets at later evaluations can enlarge the outcome set. In particular, the counts at `paper.md` 63–66 concern the relaxation.
- **CORRECT, `ece.py` 57–73.** Sources have no incoming edges. Priority and Preferred-Item restrict to envious sources when available, then take the least index. Standard and Priority take the first remaining good. The common opponent list is valid for P. Every actual target list selects one of the available goods tried by the search. The fixed-list runs use the first available listed good.
- **CORRECT, `ece.py` 19–31, 80–94.** Every simple directed cycle has a unique representation starting at its smallest vertex. The walk enumerates every such representation, including cycles with chords. The assignment uses the old allocation simultaneously and gives each vertex its successor’s bundle. Recursion rebuilds the graph after every rotation, including after the final good. Every fixed cycle order is covered.
- **CORRECT, `paper.md` 57, `ece.py` 75–96.** For termination, order states lexicographically by the number of assigned goods and the sum of the fixed opponents’ reported own-bundle values. An assignment increases the first coordinate. Every rotation includes at least one fixed opponent, strictly improves each participating fixed opponent, and preserves all other fixed opponents’ values. This increases the second coordinate at fixed first coordinate. The state space is finite. Memoizing the allocation and used goods is valid because the relaxed continuation permits fresh choices, and the fixed-bid searches hold their bids and lists constant throughout.
- **CORRECT, `ece.py` 109–121.** The test detects \(p\) even in a larger bundle and checks both \(q,r\) in one rival bundle. The separate bundle list rules out larger bundles containing \(p\) in the original instances. The fixed witnesses establish attainability, which the relaxation alone could not establish.

## 4. Reproduction and controls — COMPUTED

All four entries in `SHA256SUMS` matched. Running the frozen program reproduced `out_ece.txt` byte for byte. I also used an independent string-bundle implementation with strict integer sums and a second cycle check by permutations of distinct agents. The unrestricted runs covered all target edge subsets at every graph, all available target choices under Preferred-Item, and all directed simple cycles. Fixed reports used the displayed order where relevant.

| Rule | Relaxed allocations | With \(p\) | Old bid, target bundles | New bid, target bundles | Modified allocations | Modified with \(p\) |
|---|---:|---:|---|---|---:|---:|
| Standard | 20 | 1 | \(p,t\) | \(p\) | 26 | 6 |
| Priority | 8 | 1 | \(p,t\) | \(p\) | 11 | 4 |
| Preferred-Item | 8 | 1 | \(p,t\) | \(p\) | 24 | 12 |

**CORRECT, `out_ece.txt` 1–23.** All three original relaxed searches gave exactly \(\{\varnothing,p,t,s,ts\}\) for the target. In the modified S instance the control bid gave \((ps,q,t,r)\). In modified P it gave \((d,s,q,pt,r)\) under both rules with the displayed list. Each fixed control had one final allocation over all cycle choices. The attainable utility is at least \(H>3\), enough to refute the original value bound on the modified instances.

**CORRECT with a cycle-order qualification, excerpt lines 64–74.** I reproduced the 50 triples in each fixed-order model, keeping P’s first row fixed and varying its last three opponent rows. I also reproduced the full ternary counts in lines 70–72 by choosing the lexicographically first cycle written from its least vertex. For Preferred-Item, the forced prefix leaves only the relative order of \(t,s\) relevant, with 360 lists per order. Reversing the cycle precedence reduces the counts giving \(p\) from \(15,45,32{,}400\) to \(3,9,6{,}480\), respectively. The earlier numerical table should identify its cycle convention if reused.

## 5. Earlier proof and scope

**WRONG — excerpt lines 32, 36, 58, 60.** In S, “the entire complement at strictly less than five” fails for agent 1, who values \(p,q,t,s\) together at 6. Separation of \(p,q\) gives the sufficient weak bound 5. The claim that the old bids force the successful exchange fails by the three-cycles in §2 above.

**GAP — excerpt line 54.** The assertion that every competing bundle is worth less than ten to agent 1 does not follow from separation. She values \(qts\) at 11 and \(rts\) at 12. In the relaxed search, \((qts,r,d,p,\varnothing)\) is an actual final allocation. For a fixed legal bid that blocked \(q\), the empty target still envies \(q\) immediately after the swap, so she takes the first of \(t,s\). The proof in §2 also handles the larger relaxed search. These errors concern the enclosed earlier argument. The frozen report’s proof uses the corrected witnesses and exhaustive search.

**CORRECT — `paper.md` 9, 78.** Best-Item and the four-agent Priority and Preferred-Item cases remain unsettled by these instances. The zeros in P meet the exception allowed by Proposition 4.13. The theorem concerns a best response against fixed opponents and makes no equilibrium claim.

**PROVED — qualification on general \(n\).** Line 78 accurately describes what the report states. The examples also extend to every \(n\ge4\) for Standard and every \(n\ge5\) for Priority and Preferred-Item if the strategic agent keeps her original index. Append agents with identically zero reports after all original agents. They stay empty and have no outgoing edges. At every selection the original acyclic graph has a source. An envious original source takes priority when applicable, and otherwise an original source precedes every appended agent. Induction preserves every original choice and cycle for every deviation, with the cycle order restricted to the original agents. This padding leaves the four-agent Priority and Preferred-Item questions open.

The prior-work search in `paper.md` line 84 was outside this mathematical and computational review. I make no novelty assessment.
