# ANS-943 (excerpt for AMR-2026-188): strategic envy-cycle elimination

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is an excerpt from a longer answer of OpenAI Codex, not a review: Section 2, which has the two instances of [AMR-2026-188](../papers/envy-cycle-best-responses-ef1/paper.md). **Withdrawn in part.** The review [ANS-1014](ANS-1014-codex-review-ece-188.md), by the same system, withdraws two things: that the displayed reports, (1,0,0,1,0) and (1,1,0,0,1,0), reach value 3 whatever the order of the envy cycles (they do so only for some orders), and the bounds on bundle values used in the proof ("the entire complement at strictly less than five" in the Standard case, and "less than ten" for agent 1 in the other case). The report does not rely on either. The counts in the exact checks depend on a convention for the order of cycles that the text does not state. The text of the excerpt is unchanged. SHA-256 of the complete report: `60e09ce2814eced146352d673c033bf942755103d860f809364e98478649a8d6`.

## 2. Strategic envy-cycle elimination — PROVED

The relevant questions occur in §6, p. 27, of [*Envy Cycle Elimination with Strategic Agents: Best Responses and Fairness Guarantees*, v2](https://arxiv.org/pdf/2605.31253v2#page=27). The source asks both whether one can select a fair best response and whether positive best-response utility suffices. The following examples give a common negative answer for three of the four variants. The Best-Item case remains unresolved here.

### 2.1 Rules and quantifiers

Fix the opponents’ reports. An agent’s best response maximizes her true value of her final bundle over all admissible reports. For Preferred-Item she may also change her entire preference list independently of her reported values. For \(\alpha>0\), a final allocation is \(\alpha\)-EF1 from \(i\)'s perspective if for each nonempty rival bundle \(B\) there is a \(g\in B\) with \(v_i(A_i)\ge\alpha v_i(B\setminus\{g\})\).

An arc \(i\to j\) denotes strict reported envy. A source has no incoming arc. Standard chooses the first source, Priority first considers sources with outgoing arcs whenever any exist, then breaks ties by index. Both use a fixed order of goods. Preferred-Item uses Priority’s agent rule and each selected agent’s first available listed good. Best-Item uses the highest reported marginal value instead. After each assignment, rotate strict envy cycles until none remain. [Definitions 2.1–2.2 and §2.1](https://arxiv.org/pdf/2605.31253v2#page=5)

For each of Standard, Priority and Preferred-Item, and every \(\alpha>0\), the instances below have a target agent with strictly positive additive true values, positive maximum utility and **no** \(\alpha\)-EF1 best response. Each instance has fixed finite size independent of \(\alpha\). All reports used to attain the maximum are additive. The upper bound on attainable utility also allows arbitrary normalized monotone reports by the target.

### 2.2 Standard, four agents and five goods

Use goods \(p,q,r,t,s\) in that order. Opponents’ additive reports and the target’s true values are

| Agent | \(p\) | \(q\) | \(r\) | \(t\) | \(s\) |
|---|---:|---:|---:|---:|---:|
| 1 | 2 | 1 | 5 | 0 | 3 |
| 2 | 1 | 5 | 0 | 0 | 1 |
| 3 | 5 | 0 | 0 | 1 | 0 |
| 4, true | 3 | \(H\) | \(H\) | 1 | 1 |

Take an integer \(H>\max\{3,3/\alpha\}\). Agent 4 can report \((1,0,0,1,0)\).

**Proof.** Agent 1 receives \(p\). Agent 2 envies \(p\), so agent 2 receives \(q\). Agent 3 envies \(p\) and assigns zero to \(q\). Agent 1 does not envy \(q\), and agent 2 does not envy \(p\). Thus the only way to prevent agent 2 from receiving \(r\) is for agent 4 to envy \(q\).

If agent 4 blocks \(q\), agent 3 receives \(r\). Agents 1 and 3 immediately exchange \(p\) and \(r\). Now agents 1, 2 and 3 hold \(r,q,p\), respectively. Each values her own good at five and the entire complement at strictly less than five. None can ever enter another cycle. Agent 4 can get at most goods from \(\{t,s\}\), worth at most two.

Otherwise agent 2 holds \(qr\) and values it at five, above the entire complement. This bundle is permanently hers. Agent 4 cannot get \(q\) or \(r\). The next item \(t\) goes to agent 3 because agent 3 envies \(p\), agent 1 is blocked and agent 2 is envied by agent 1. Agent 3 still envies \(p\). At the last step agent 4 can obtain \(p\) only by exchanging the bundle containing \(s\) for it. Indeed, \(t\) is already with agent 3, who has no incoming edge from agent 1, and agent 1 values \(t\) at zero. The only possible recipient of \(s\) whose bundle agent 1 can take in exchange for \(p\) is a holder of \(s\) or \(ts\). Agent 4 is empty before this last assignment and cannot participate in a cycle while empty. Consequently, if she ends with \(p\), it is a singleton. Every bundle she can obtain without \(p\) is worth at most two.

For the displayed bid, agent 4 envies \(p\) and then \(t\), leaving herself the next source after \(t\). She receives \(s\) and exchanges it with agent 1 for \(p\). The outcome in agent order is \((s,qr,t,p)\). Her maximum utility is exactly three. Every best response gives her \(p\) and leaves \(qr\) together. Deleting either good from \(qr\) leaves value \(H>3/\alpha\). This proves both failures. \(\square\)

### 2.3 Priority and Preferred-Item, five agents and six goods

Use fixed order \(d,p,q,r,t,s\). For Preferred-Item, give each opponent this same list. Agent 5 may submit any list.

| Agent | \(d\) | \(p\) | \(q\) | \(r\) | \(t\) | \(s\) |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 10 | 1 | 2 | 3 | 4 | 5 |
| 2 | 1 | 2 | 1 | 5 | 0 | 3 |
| 3 | 5 | 1 | 2 | 0 | 0 | 0 |
| 4 | 0 | 5 | 0 | 0 | 1 | 0 |
| 5, true | 1 | 3 | \(H\) | \(H\) | 1 | 1 |

Agent 5 can report \((1,1,0,0,1,0)\) and use the displayed order.

**Proof.** The first three picks are forced. Agent 1 takes \(d\), agent 2 envies \(d\) and takes \(p\), and agent 3 envies \(d\) and takes \(q\). Agent 2 prefers \(p\) to either other singleton. Agent 3 still envies \(d\), agent 4 envies \(p\), and agent 5 is empty. Agent 3 therefore takes \(r\) unless agent 5 blocks \(q\), in which case agent 4 takes \(r\). The target has no item choice before this branch.

If agent 4 takes \(r\), agents 2 and 4 exchange \(p\) and \(r\) immediately. The first four holdings become \(d,r,q,p\). Agent 1 values every possible other bundle, with \(q,r,p\) separated and only \(t,s\) remaining, at less than ten. Agent 2 values any possible competing bundle at less than five, since \(d,p,q\) are separate and only \(s\) adds positive value. Agent 3 can envy the holder of \(d\), who never envies anyone, and values every other possible competing bundle below her \(q\). Agent 4 ranks \(p\) above its entire complement. None of these agents can relinquish her current good in a cycle. The target can obtain at most \(t,s\).

In the other branch agent 3 holds \(qr\) and envies \(d\). Agent 2 envies \(qr\), and agent 4 envies \(p\). Agent 4 is an empty source with an outgoing edge and takes \(t\) before agent 5. The only remaining good is \(s\). Agent 1 keeps \(d\), since no available competing bundle is worth ten to her. Agent 3 keeps \(qr\), since her only possible outgoing edge is toward \(d\). Hence agent 5 cannot acquire either large good. She was empty before the last pick, so if she gets \(p\) through an exchange it is a singleton.

Under the proposed bid, agent 5 blocks \(t\) after agent 4 takes it. Agents 1, 2 and 3 are already blocked by envy of \(d,p,qr\), respectively. Agent 5 takes \(s\) and exchanges it for \(p\) with agent 2. The outcome is \((d,s,qr,t,p)\). The same strict comparison \(3>2\) proves that every best response yields \(p\) and fails \(\alpha\)-EF1. The proof permits either choice of \(t,s\) whenever the target can choose. \(\square\)

The strict comparisons driving both examples persist for arbitrarily large \(H\). No cycle-order choice is needed in either successful run. The failure concerns a best response to fixed opponents, as in Definition 2.2. A pure Nash equilibrium would impose additional requirements on the opponents.

### 2.4 Exact checks — COMPUTED

The first program used bit sets of goods. It branched at every comparison stage over **all** target outgoing-edge subsets toward nonempty rival bundles, even inconsistent subsets across stages. This overestimates what a legal bid can do. It explored every prefix of both fixed orders, including the empty prefix. On the full instances the possible target bundles in this relaxation were exactly \(\varnothing,p,t,s,ts\), and every outcome with \(p\) had \(qr\) together. The same test passed with the target reversing the order of \(t,s\). The grid replaced \(5,2,1\) in the parametrized rows by \(h,l,a\), and \(3\) by \(l+a\), with \(3\le h\le10,\ 2\le l<h,\ 1\le a<\min(l,h-l)\). All 50 triples passed in each fixed-order model.

The second program used lists of goods, recomputed strict envy from integer sums and followed cycles by graph traversal. For every prefix of length \(k\), it enumerated every target report in \(\{0,1,2\}^k\), and for Preferred-Item every permutation of that prefix. On the full instances, the counts in the order \((\varnothing,p,t,s,ts)\) were

| Rule | Reports including lists | Counts |
|---|---:|---|
| Standard | 243 | \(69,15,60,72,27\) |
| Priority | 729 | \(81,45,288,72,243\) |
| Preferred-Item | 524,880 | \(58,320,32,400,119,880,139,320,174,960\) |

As a negative control, setting the third Standard opponent’s bid for \(p\) to zero lets the target obtain \(r\) with \((1,1,2,1,0)\). Setting the fourth Priority opponent’s bid for \(p\) to zero lets the target obtain \(r\) with \((0,0,1,0,0,0)\). Both checks detected the failure of the asserted exclusion. The unrestricted-bid conclusion rests on the proofs.
