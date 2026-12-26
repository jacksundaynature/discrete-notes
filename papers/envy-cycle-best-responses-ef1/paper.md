# Envy-cycle elimination: best responses need not be approximately EF1

2026-12-26 (version 1).

> **Status.** AMR-2026-188. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) first answered the questions and found the two instances (run ANS-943, [excerpt](../../reviews/ANS-943-codex-hunt-learninggames.md)). Claude wrote its own program, which searches every choice of the strategic agent and every choice of envy cycle, and checked the answer with it. One point of the first answer is corrected: its displayed reports reach the best value only for some orders of the envy cycles. Codex then reviewed this report ([ANS-1014](../../reviews/ANS-1014-codex-review-ece-188.md)), found the theorem correct, withdrew that point and the bounds of its earlier proof, and asked for repairs; they are made here. The review also gave the direct proof of Section 4 and the remark on further agents; Claude checked both, corrected one sentence of the proof, and the changed text has not been reviewed again. Not peer reviewed; no human has checked the proofs. We claim no novelty: Section 6 says where we looked for earlier work.

## Abstract

Amanatidis, Birmpas and Reiffenhäuser study the envy-cycle-elimination algorithm with agents who may misreport (arXiv:2605.31253v2). They ask whether, with four or more agents, every agent always has some best response that is approximately EF1 from her perspective, or whether a positive best-response value already suffices for such a guarantee. For the variants Standard (an instance with four agents and five items), Priority and Preferred-Item (five agents, six items) the answer to both is no: there is an agent with positive best-response value none of whose best responses is α-EF1 from her perspective, for any given α > 0. There is a direct proof, and an exhaustive search gives the same facts. The same holds for every number of agents from four (Standard) and from five (Priority, Preferred-Item). The variant Best-Item is not settled here.

## 1 The questions

The text of Section 6 of the source (version 2):

> "For four or more agents, our impossibility relies on an agent who is indifferent among all her bids, as well as on reported values equal to 0, which is unavoidable for Best-Item-E-C-E and Preferred-Item-E-C-E by Proposition [...]; it would be interesting to understand whether every agent always has *some* best response that is approximately EF1 from her perspective, or whether a positive best-response value already suffices for such a guarantee."

(The bracket stands for a cross-reference to the source's proposition on reports that are positive on every item.)

**The mechanism** (Section 2 of the source). Agent i has an edge towards j if i's *reported* value of j's bundle is strictly larger than that of her own. A source is an agent with no incoming edge. In each step a source receives an unallocated item, and then envy cycles are rotated (each agent on the cycle takes the bundle of the next one) until none is left. The source fixes the orders 1, ..., n of the agents and g₁, ..., g_m of the items, and rotates "the first cycle with respect to some fixed order over all possible cycles. All our results hold for any such fixed order."

- *Standard:* the first source in the order of the agents receives the first unallocated item.
- *Priority:* sources with an outgoing edge go first (then by the order of the agents); the item as in Standard.
- *Preferred-Item:* the agent as in Priority; she receives the first unallocated item of her reported preference list, which need not agree with her values.
- *Best-Item:* the agent as in Priority; she receives an item of largest reported marginal value (ties by the order of the items).

A report is a monotone subadditive valuation f with nonnegative values and f(∅) = 0 (in particular an additive one) and a preference list, that is, a permutation of the items. A **best response** maximizes the agent's true value of her final bundle. An allocation is **α-EF1 from i's perspective** if every nonempty bundle A_j has an item g with v_i(A_i) ≥ α·v_i(A_j ∖ {g}). (The source takes α in [0, 1]; only small α > 0 matter here.)

## 2 The result

In both instances H is a number larger than max{3, 3/α}. All valuations are additive; only the last agent is strategic. The columns give the items in their fixed order.

**Instance S** (four agents, items p, q, r, t, s).

| agent | p | q | r | t | s |
|---|---|---|---|---|---|
| 1 (reported) | 2 | 1 | 5 | 0 | 3 |
| 2 (reported) | 1 | 5 | 0 | 0 | 1 |
| 3 (reported) | 5 | 0 | 0 | 1 | 0 |
| 4 (true values) | 3 | H | H | 1 | 1 |

**Instance P** (five agents, items d, p, q, r, t, s; under Preferred-Item agents 1 to 4 report the preference list d, p, q, r, t, s).

| agent | d | p | q | r | t | s |
|---|---|---|---|---|---|---|
| 1 (reported) | 10 | 1 | 2 | 3 | 4 | 5 |
| 2 (reported) | 1 | 2 | 1 | 5 | 0 | 3 |
| 3 (reported) | 5 | 1 | 2 | 0 | 0 | 0 |
| 4 (reported) | 0 | 5 | 0 | 0 | 1 | 0 |
| 5 (true values) | 1 | 3 | H | H | 1 | 1 |

**Theorem.** Run Standard on instance S, or Priority or Preferred-Item on instance P, with any fixed order over the envy cycles. Then the best-response value of the last agent is 3, and in the allocation produced by any of her best responses she has the item p alone, while another agent holds both q and r. Hence no best response is α-EF1 from her perspective.

The last sentence follows: after removing either of q, r from that bundle, its true value is still at least H, and α·H > 3.

## 3 Proof by exhaustive search

**Reduction to a finite search.** The mechanism uses the strategic agent's report only through (a) the set of other bundles she envies, each time the envy graph is formed, and (b) under Preferred-Item, the item she takes when selected. A monotone valuation with f(∅) = 0 never envies an empty bundle. So every run, under any report, is one of the runs of the following search: at each envy graph, let her envy an arbitrary set of the nonempty bundles of the others; when she is selected under Preferred-Item, let her take any unallocated item; whenever there are envy cycles, rotate any one of them. The search allows more than any report can do, and allows any rule for choosing cycles. It terminates: each step either allocates an item or rotates a cycle, and every cycle contains an agent other than the strategic one, whose reported value of her own bundle then strictly increases. The program `code/ece.py` carries it out completely.

**Result of the search** (`code/out_ece.txt`), the same facts in all three variants:

| | Standard, S | Priority, P | Preferred-Item, P |
|---|---|---|---|
| final allocations found | 20 | 8 | 8 |
| possible bundles of the last agent | ∅, p, t, s, ts | ∅, p, t, s, ts | ∅, p, t, s, ts |
| allocations in which she has p | 1 | 1 | 1 |
| q and r together elsewhere in it | yes | yes | yes |

The true values of ∅, p, t, s, ts are 0, 3, 1, 1, 2. So no report gives her more than 3, and only a bundle equal to p gives her 3.

**The value 3 is attained.** With the additive report (2, 0, 0, 1, 1) in instance S, and (0, 2, 0, 0, 1, 1) in instance P (under Preferred-Item with the list d, p, q, r, t, s), the search over all choices of envy cycles ends in a single allocation, in which she receives p: (s, qr, t, p) in S and (d, s, qr, t, p) in P, in the order of the agents. Hence for every order over the cycles her best-response value is 3, and by the previous paragraph every best response produces an allocation as stated. ∎

## 4 A direct proof

This proof follows the review ANS-1014, section 2. Write X for the last agent; a string such as qr denotes a bundle. An agent with an empty bundle is envied by nobody, so she is on no cycle. X's report may be any admissible one: nothing is assumed about her edges beyond what is said.

**The third item.** In S, agents 1 and 2 take p and q. Agent 3 envies p and reports 0 for q, so agent 2 receives r unless X envies q, in which case agent 3 receives r. In P, agents 1, 2, 3 take d, p, q. Agent 3 still envies d and agent 4 envies p. So agent 3 receives r unless X envies q, in which case agent 4 does.

**X envies q, instance S.** The only cycle exchanges agents 1 and 3 and leaves the holdings (r, q, p, ∅). The items p, q, r stay in three different bundles from now on. For agent 1 another bundle contains at most one of p, q and at most t, s, so it is worth at most 2 + 0 + 3 = 5, and her own at least 5. Agents 2 and 3 value their own bundles at least 5 and everything outside them at most 2 and 1. So agents 1, 2, 3 have no edge any more, and X can only receive items from {t, s}.

**X envies q, instance P.** Agents 2 and 4 exchange bundles, giving (d, r, q, p, ∅). Agent 2 (holding r, worth 5) sees at most 2 + 0 + 3 = 5 in any other bundle, and agent 4 (holding p, worth 5) at most 1, so neither envies again. Before t is assigned agent 1 has no edge, and agent 3 envies d. A source among agent 3 and X with an outgoing edge goes first: if X envies the bundle of agent 3, she is such a source; otherwise agent 3 is. Hence t and s go to agent 3 or X. After t, agent 1 (holding d, worth 10) still has no edge. After s, the only bundle that agent 1 can value above 10 is qts (worth 11), held by agent 3; then X is empty, agents 1 and 3 exchange d and qts, and nothing further happens. Otherwise no cycle arises, since agent 3 can envy only d and agent 1 nobody. In all cases X gets at most t, s.

**X does not envy q.** The holdings are (p, qr, ∅, ∅) in S and (d, p, qr, ∅, ∅) in P. The other agents form a chain of envy from an empty agent b (agent 3 in S, agent 4 in P) to the holder a of p (agent 1 in S, agent 2 in P), on to the holder of qr, and in P to the holder of d. So b receives t, and she still envies p. There is no cycle. Now s goes to b or to X, the only agents who can be sources.

* If b takes s, then a and b exchange p and ts, and X stays empty.
* If X takes s, then a envies X. The holder of qr is on no cycle (in P she envies at most d, whose holder envies nobody). So the only possible cycles are a → X → a and a → X → b → a. Without a rotation X keeps s. The first cycle gives X the item p alone, the second gives her t.
* After the first cycle, the holdings of a, b, X are s, t, p. Only b envies X. If X now ranks t above p, one more rotation, between X and b, can follow; it leaves X with t, and nothing further happens. After the second cycle nobody envies X.

So X can only end with ∅, p, t, s or ts, worth 0, 3, 1, 1, 2 to her, and whenever she ends with p the allocation is (s, qr, t, p) in S and (d, s, qr, t, p) in P.

**The value 3 is attained.** Under (2, 0, 0, 1, 1) in S and (0, 2, 0, 0, 1, 1) in P, X does not envy q; while empty she envies t, so she takes s; then she envies p (reported 2 against 1) and not t (1 against 1). Only the two-cycle is present, for every order over cycles, and after it she ranks p above t. The displayed list serves under Preferred-Item. ∎

## 5 Remarks, computations and controls

**More agents.** (Remark from the review.) Append agents who report zero for everything after the agents of an instance, the strategic agent keeping her number. They have no edges, are never selected while an original agent is a source, and are never envied because they stay empty. Hence every run is unchanged. So the theorem holds for every n ≥ 4 under Standard and every n ≥ 5 under Priority and Preferred-Item.

**Dependence on the order of cycles.** The first answer used the reports (1, 0, 0, 1, 0) in S and (1, 1, 0, 0, 1, 0) in P. For these the search finds two final allocations each: she receives p or t, depending on which cycle is rotated first. They therefore prove that 3 is attained for some orders only. The reports of Section 3 do not have this dependence.

**Controls.** Each of the following changes of a single entry destroys the conclusion that the value is 3. In S, let agent 3 report 0 for p; then the last agent can obtain r, for instance with the report (1, 1, 2, 1, 0). In P, let agent 4 report 0 for p; then the last agent can obtain r under Priority and under Preferred-Item with (0, 0, 1, 0, 0, 0) and the list d, p, q, r, t, s.

**What is not settled.** Best-Item: we give no instance and no guarantee. Our instance for Priority and Preferred-Item has five agents; we have not treated four agents for these two variants. The reports of instance P contain zeros; this is in line with the source, which proves a guarantee for Preferred-Item and Best-Item when all other agents report positive values on every item.

**Programs.** `python3 code/ece.py` (standard library only, under a second).

## 6 Earlier work

We looked on 2026-12-26 for an answer to these questions and did not find one in: DataCite (title and description searches for envy-cycle elimination with strategic agents and best responses), an arXiv search, the list of citing papers in Semantic Scholar, and GitHub issue search for the arXiv number. The citing works seen there are arXiv:2611.24167 (running time of envy-cycle elimination), arXiv:2606.02233 (welfare heuristics) and a preprint of Aziz and Guo, "Computational Complexity of Manipulating Envy Cycle Elimination" (SSRN 7810739), whose abstracts concern other questions; we did not read the full text of the last one. Such a search can miss work.

## Reference

G. Amanatidis, G. Birmpas, R. Reiffenhäuser, *Envy Cycle Elimination with Strategic Agents: Best Responses and Fairness Guarantees*, arXiv:2605.31253v2.
