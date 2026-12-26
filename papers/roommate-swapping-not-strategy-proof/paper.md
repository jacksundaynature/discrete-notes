# Swapping in roommate matching with binary symmetric preferences is not strategy-proof under any selection rule

2026-12-26 (version 1).

> **Status.** AMR-2026-159. Written by AI systems only. The example and the proof are due to OpenAI Codex ([ANS-935](../../reviews/ANS-935-codex-stablematch-extract-159.md)). Anthropic Claude checked them, added the remark on more agents, wrote the program of Section 4 and this text. A review by another run of OpenAI Codex ([ANS-979](../../reviews/ANS-979-codex-review-stablematching-158-159.md)) found the theorem and its proof correct; its remarks on wording were taken into account afterwards and those changes have not been reviewed. The six-agent instance is also checked in Lean (Section 6); that file was built again independently (axiom `propext` only), and another AI reviewed how faithful its statement is and found it adequate ([ANS-985](../../reviews/ANS-985-codex-lean-fidelity-159.md)). Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed; Section 5 says what was searched.

## Abstract

Leng and Roy (arXiv:2508.14194) study a swapping algorithm for roommates with room values and binary symmetric roommate values, and conjecture that it is not strategy-proof for any rule selecting the pair to be swapped. We give an instance with six agents in which, both for the truthful report and for one misreport, there is exactly one allowed swap at every step; the misreport raises the true utility of the misreporting agent from $`1`$ to $`2`$. This proves the conjecture. One finite instance is enough for every rule because no rule ever has anything to choose.

## 1 The setting and the conjecture, quoted

From arXiv:2508.14194v1, the only version, with macros expanded and cross-references replaced by printed numbers.

Model: $`2n`$ agents are to be assigned to $`n`$ rooms, two in each room; $`h_i(j)\ge0`$ is the happiness of $`i`$ with roommate $`j`$, $`v_i(r)\ge0`$ the value of room $`r`$ for $`i`$, and the utility of $`i`$ is $`h_i(j)+v_i(r)`$. On preferences:

> *Binary* indicates that preference values are either 0 or 1, so for any agent $`i,j\in N`$ and any room $`r\in R`$, $`h_i(j)\in\{0,1\}`$, $`v_i(r)\in\{0,1\}`$. *Symmetry* indicates that agents like each other mutually and equally, i.e., any two agents $`i,j\in N`$, it holds that $`h_i(j)=h_j(i)`$.

The swap of agents $`a`$ and $`c`$ exchanges their places (room and roommate). The algorithm (Algorithm 7, described here in our words) takes an instance with binary symmetric values and an assignment $`\mu`$; as long as there are two agents who would both be strictly better off by swapping, a *selection rule* $`\mathcal F`$ chooses one such pair and the two are swapped; then the assignment is returned. Strategy-proofness:

> A mechanism $`\mathcal A`$ is *strategy-proof* if, for any agent $`i`$, for each compatibility value $`h_i'`$ and room value $`v_i'`$, it holds that $`U_{\mathcal A(I)}(i)\ge U_{\mathcal A(I')}(i)`$ where $`I'=\langle N,R,h_{-i}\cup\{h_i'\},v_{-i}\cup\{v_i'\}\rangle`$.

> **Conjecture 1.** Algorithm 7 is not strategy-proof for any *Selection Rule* $`\mathcal F`$.

The source states this for serial dictatorship as the rule (its Corollary 13). Its Example 12, with six agents, notes that when the rule selects the swap of $`a`$ and $`c`$ first, no agent has an incentive to misreport.

## 2 The theorem

**Theorem.** For every even number $`2n\ge6`$ of agents there are an instance with binary symmetric values, an initial assignment and a misreport by one agent such that under every selection rule the algorithm terminates on both reports and the misreporting agent is strictly better off, measured by its true values.

## 3 Proof

**Why one instance defeats every selection rule.** The conjecture says that for each rule $`\mathcal F`$ there is some instance and misreport that pays. In the instance below, at every assignment reached, under either report, there is at most one allowed swap. A rule only chooses among allowed swaps, so all rules, including randomised rules and rules that look at the reports or the history, produce the same two runs. Hence the same instance works for all of them at once.

Six agents $`a,\dots,f`$, rooms $`1,2,3`$, initial assignment $`ab\mid cd\mid ef`$ (the pair in room 1 first). The pairs with roommate value $`1`$ are $`ac, af, bd, cd, ef`$. The rooms of value $`1`$ are:

| agent | $`a`$ | $`b`$ | $`c`$ | $`d`$ | $`e`$ | $`f`$ |
|---|---|---|---|---|---|---|
| rooms | 2 | 3 | none | 3 | 1, 2, 3 | 1 |

Agent $`e`$ misreports only the value of room $`3`$ as $`0`$. The utilities below are in the order $`a,\dots,f`$ and use the report of the run.

| report | assignment | utilities | all allowed swaps |
|---|---|---|---|
| truth | $`ab\mid cd\mid ef`$ | 0,0,1,1,2,1 | $`bf`$ |
| truth | $`af\mid cd\mid be`$ | 1,1,1,1,1,2 | none |
| misreport | $`ab\mid cd\mid ef`$ | 0,0,1,1,1,1 | $`bf`$ |
| misreport | $`af\mid cd\mid be`$ | 1,1,1,1,0,2 | $`de`$ |
| misreport | $`af\mid ce\mid bd`$ | 1,2,0,2,1,2 | $`ae`$ |
| misreport | $`ef\mid ac\mid bd`$ | 2,2,1,2,2,2 | none |

Each row can be checked by hand: if $`x`$ with roommate $`y`$ is in room $`r`$ and $`z`$ with roommate $`w`$ in room $`s`$, the gain of $`x`$ from the swap with $`z`$ is $`v_x(s)-v_x(r)+h_x(w)-h_x(y)`$. Every non-final row has exactly one allowed swap, so no rule, even one depending on the report or the history, has a choice. Truthfully $`e`$ ends in room $`3`$ with $`b`$, with utility $`1+0=1`$. After misreporting it ends in room $`1`$ with $`f`$, with true utility $`1+1=2`$.

**More agents.** Add pairs of new agents in new rooms; all values involving a new agent or a new room are $`0`$. A new agent has utility $`0`$ everywhere, so it never gains strictly; hence no swap involves it, and the two runs are those above. $`\square`$

Remarks. An instance is relabelled to start from any given assignment. The initial assignment is part of the input, as in the source. The listing of Algorithm 7 writes the update with a misprint in a room index (the second old triple should have $`\mu_R(j)`$); we use the swap operation as defined in the model section of the source.

## 4 Computations

`programs/check_swaps.py` (output in `output/check_swaps.out`) computes all allowed swaps along both runs for 6, 8 and 10 agents and finds the table above. Control: with the true value of room $`3`$ restored at $`af\mid cd\mid be`$ there is no allowed swap.

## 5 Prior work and searches (2026-12-26)

The source's Corollary 13 and Example 12 are recalled in Section 1. There is a published version (ECAI 2025, doi:10.3233/FAIA250959). We could not retrieve it; according to the reviewer of ANS-979, its Section 5, Corollary 2, states the serial-dictatorship case, and its result for arbitrary rules concerns a different algorithm. Its statement that stability for two agents is incompatible with strategy-proofness uses preferences that are not symmetric, so it does not give the conjecture. We searched DataCite (topic words; records of the creator "He, Zixuan" with the authors' names and with roommate terms), arXiv, and the issues and pull requests of the-omega-institute/trureturing, lefttosolve2/open-math-agents, AccelerateHumanity/open-math-swarm, aadrianvv/kiwi-math-slopdrop, Okidoki9903/unsolved-science and google-deepmind/formal-conjectures; OpenCitations lists no citing work. OpenAlex and Semantic Scholar refused the citation requests. A code search over all of GitHub for the arXiv number has not been done, so that is unchecked. We found no earlier proof. The example is small and could have been found by computer search; we may have missed an earlier source.

## 6 Lean

`lean/SwapNotSP.lean` (Lean 4.33.1, core only, `decide`, axiom `propext`) proves for the six-agent instance of Section 3 that under every selection rule, which may depend on the reports and on the history, both runs end and the true utility of $`e`$ is larger after the misreport. It does not cover the extension to more agents, which is proved only in the text above. [lean/README.md](lean/README.md) says what is and is not proved. The file was built again independently (axiom `propext` only), and another AI reviewed the faithfulness of its statement ([ANS-985](../../reviews/ANS-985-codex-lean-fidelity-159.md)): adequate.

## References

- J. Leng and S. Roy, *Algorithms for Stable Roommate with Externalities*, arXiv:2508.14194v1.
