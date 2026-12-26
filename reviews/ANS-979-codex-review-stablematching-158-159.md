# Referee report on 158 and 159

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about drafts of [AMR-2026-158](../papers/doubly-prime-stable-marriage/paper.md) and [AMR-2026-159](../papers/roommate-swapping-not-strategy-proof/paper.md); the line numbers refer to them. The gap in 158 was closed and wording was changed afterwards; this was not reviewed again. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `b25ff1336fa1f3019e6196fa3c3174f7b9dea504fb1a2ac94bd5f37f00e60d73`.

**Verdict.** Both main results in 158 and the theorem in 159 are **CORRECT**. I found one repairable citation **GAP** in 158, lines 41 and 49. Ishida’s Theorem 4 assumes equal event sets in its exchange statement. Schedule independence follows from the union-closure part of that theorem with one extra argument, given below. I withdraw no mathematical claim.

I verified both `SHA256SUMS` prefixes against the request and all files listed in both manifests. Line numbers below refer to the two frozen `paper.md` files. Source line numbers refer to the supplied v1 TeX files. **PROVED** denotes a mathematical argument. **COMPUTED** denotes a finite check with the range specified.

## 158 — Doubly prime stable-marriage instances

### Source, definitions and preliminary results

- **CORRECT — lines 13–29, quotations and scope.** The passages agree with Ishida v1, §2, lines 258–268 and 289–305, §4, lines 936–938, and §7, lines 1738–1744 and 1753–1758, allowing for the stated typographical rendering and marked omission. In particular, Problem A reports what every observed state-count minimiser did. Lines 35–45 answer both the simultaneous-attainment question and the stronger question about every minimiser. Proposition 4 settles the reverse implication separately. Problem C concerns the complete integer interval at each size within the doubly prime class. Theorem 2 has exactly that scope. [Ishida, arXiv:2610.05617v1](https://arxiv.org/abs/2610.05617v1)
- **CORRECT — lines 33, 41 and 49, Proposition 3(i), state representation. PROVED.** Each coordinate specifies a prefix of a list. Each receiver holds the best proposer among those whose prefixes contain it, or nobody if there are none. This is Ishida’s Lemma 1.
- **GAP — lines 41 and 49, citation for schedule independence.** Line 41 says “The final vector does not depend on the schedule (classical; Theorem 4 of the source).” Ishida’s Theorem 4, lines 440–452, states exchange for executions “with the same event set.” The source also refers schedule independence to a companion paper at lines 385–389. **Repair, PROVED.** Let \(X\) be terminal and \(Y\) feasible. By union closure, \(X\cup Y\) is feasible. If \(Y\setminus X\) is nonempty, take its first event in a realisation of \(Y\). All earlier events of that run are in \(X\). The proposer has made exactly the required preceding proposals in \(X\), and any rejection freeing it persists because receivers only improve their holdings. Thus it can propose at \(X\), a contradiction. Every terminal set therefore contains every feasible set. Alternatively cite the companion’s Theorem 4.3 on the unique terminal matching and observe that each final count is the rank of the final partner. [Ishida, companion preprint](https://arxiv.org/abs/2609.19237v1)
- **CORRECT — lines 41 and 51, Proposition 3(ii). PROVED.** A product splitting consecutive events of a proposer would allow the later event with the earlier block empty. Every proposer has a first event, so nonempty event factors give nonempty proposer groups. Prefix lengths and event sets determine one another, and a product with several factors gives a binary product by grouping factors. Conversely a binary product gives an event decomposition. At the first attempted exit from an input block of size \(k\), its \(k\) receivers would have to hold \(k\) distinct other proposers from that block, of whom only \(k-1\) exist. Thus the blocks run independently, and schedules within them can be interleaved arbitrarily. These facts already appear in Ishida’s Lemma 7.1 and Theorem 7.
- **CORRECT — line 53, proposal graph and bounds. PROVED.** Every prefix extends to a complete run. Schedule independence therefore makes disjoint receiver supports in a complete run sufficient for independent execution of the two groups. All receivers are visited, since an exhausted free proposer would have caused all \(n\) receivers to hold other proposers. Connectivity gives \(Q^*\ge 2n-1\). The first visit to the last unvisited receiver fills all \(n\) places and ends the run, giving \(Q^*\le n(n-1)+1\). The proof uses only the direction of the graph test that Ishida proves.

### Theorem 1 and Proposition 4

| Lines | Item | Verdict |
|---|---|---|
| 35–37, 57 | First-proposal cube and \(n=1\) | **CORRECT — PROVED** |
| 59 | At most \(n-2\) first choices | **CORRECT — PROVED** |
| 61 | All first choices distinct | **CORRECT — PROVED** |
| 63–66 | One collision, replay bound and necessity | **CORRECT — PROVED** |
| 68 | Sufficiency and exact count over all schedules | **CORRECT — PROVED** |
| 70 | Attainment and double primality | **CORRECT — PROVED** |
| 43–45, 72 | Failure of the converse for every \(n\ge3\) | **CORRECT — PROVED** |

**Lines 57–61.** A proposer who has yet to act is free, so all \(2^n\) binary vectors occur. At \(n=1\) these are all states and the sole event cannot split. If \(d\le n-2\) receivers are first choices, then \(n-d\ge2\) proposers lose when all first proposals are made. For each of two different losers, starting it and a better rival enables its second proposal. The other \(n-2\) first proposals are optional. The unique coordinate equal to two distinguishes the two families even when both losers have the same rival. This gives at least \(2^n+2^{n-1}\) states. With \(n\) different first choices the run is just the product of \(n\) one-event systems.

**Lines 63–66.** After the first proposals there is one free proposer. Until the last step every extra proposal hits an occupied receiver, leaving one free proposer again. To reproduce the first \(j\) extra proposals it suffices to start the colliding pair and the original holders at the first \(j-1\) targets. Inductively each of those targets has the same original visitors and earlier extra visits as in the full run. Repeated targets cause no difficulty. The \(j\)-th target may be empty in the replay because its outcome is immaterial. First proposals by the remaining agents then give distinct vectors. Different \(j\)'s are separated by \(\sum_p(q_p-1)_+\). Hence
\[
N\ge 2^n+\sum_{j=1}^{n-1}2^{n-j-1}+L-(n-1)
  =3\cdot2^{n-1}-1+Q^*-(2n-1).
\]
Together with the other two cases this proves necessity.

**Line 68.** At \(Q^*=2n-1\) the connected proposal graph is a tree. Contracting the first-proposal components gives a tree on \(n\) vertices. Each extra edge starts in the growing collision component and must reach a fresh component. The isolated receiver ends the run, so the first \(n-2\) targets are distinct original single pairs. Thus \(|S_j|=j+1\).

For the schedule issue, move any first proposal left across earlier proposals by other proposers. It was already enabled, the other active proposer stays free when the order is exchanged, and the receiver holdings after both updates agree by taking the best visitor. Iterating puts all first proposals of the support \(T\) first. With the collision present, there is then exactly one possible continuation within \(T\) until it reaches an unoccupied receiver. The step reaching that receiver counts. Consequently exactly \(j\) extras are possible for the specified support precisely when \(S_j\subseteq T\), and then the vector is unique. This proves the claimed count, including \(n=2\).

**Line 70.** In the indicated schedule \(p_n\) visits all receivers and the others visit just their first choices. In any cut, deleting the side opposite \(p_n\) deletes some \(p_i\) needed to release \(p_n\) from \(r_i\). No third visitor can appear in a prefix, by schedule independence. The resulting mixed vector is infeasible, proving primality.

**Line 72.** In the common-first construction the best-ranked member of the nonempty support \(T\) must stay at \(r_1\). Every other member can independently make or defer its second proposal to its private receiver, as seen by starting the best member first. This also gives the exact count
\[
N=1+\sum_{s=1}^n\binom ns2^{s-1}=\frac{3^n+1}{2}.
\]
Taking the side of a cut excluding \(p_1\) and projecting the terminal vector onto it would require its best member to have left \(r_1\). This is impossible. The total is \(2n-1\), and Case 1 gives strict excess for \(n\ge3\). Line 45 would be clearer as “Every state-count minimiser minimises proposals, but the converse fails for \(n\ge3\).”

### Theorem 2

- **CORRECT — lines 39, 76–84, coverage and distinct pairs. PROVED.** The initial visits are exactly the negative times \(t=-(n-1),\ldots,-1\) in the modular formula. Equal pairs force the time difference to be divisible by \(n(n-1)\). The consecutive time window has at most \(n(n-1)\) entries, so even at maximum length no pair repeats. The reserved receiver is new. The inclusive range of \(n+k\) is exactly the required interval.
- **CORRECT — lines 82–86, legality and termination. PROVED.** The previous visit to the current receiver was at \(t-(n-1)\), with proposer index \(t\bmod n\). Reverse chronological ranking accepts the newcomer and frees precisely the next prescribed proposer. After step \(k-1\) the free proposer is \(p_{(k-1)\bmod n}\). Its visit to the unused receiver terminates the run. Completion of unused list suffixes is harmless.
- **CORRECT — line 88, primality for every \(k\ge n-1\). PROVED.** The first \(n-1\) displacements trace a spanning path in proposer order \(n-1,0,\ldots,n-2\). At a crossing step \(t\), the displaced \(p_t\) makes its second proposal immediately, including when that proposal is the final one. At this prefix only the initial holder and the incoming proposer have visited \(r_t\). For \(n=2\) the second proposal goes to the reserved receiver. Projecting away the incoming side removes the sole possible cause of release while retaining the second proposal. This excludes every product cut. The argument avoids assuming Ishida’s computational converse to the graph test.

### Independent computations

**CORRECT — lines 90–99, checked ranges below. COMPUTED.** I wrote a separate exhaustive enumerator. I fixed the first proposer’s list by receiver relabelling, branched over every insertion rank of each new visitor to a receiver in one deterministic run, and weighted each leaf by
\[
n!\prod_r\frac{n!}{d_r!},
\]
where \(d_r\) is its number of visitors. Each full ranking extends exactly one branch. Schedule independence ensures that unvisited pairs cannot affect any other schedule. At each leaf I explored all legal updates and tested every proposer cut by the product of projection sizes. The weighted totals equal \((n!)^{2n}\) at each size.

| \(n\) | All labelled profiles | Doubly prime | Least \(N\) | At least-state minimum | At proposal minimum |
|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 2 | 1 | 1 |
| 2 | 16 | 8 | 5 | 8 | 8 |
| 3 | 46,656 | 20,736 | 11 | 11,664 | 14,256 |
| 4 | 110,075,314,176 | 48,157,949,952 | 23 | 9,746,251,776 | 18,728,091,648 |

There were **zero bound or equality-criterion violations**. For \(n=4\), the counts at totals \(7,\ldots,13\), respectively, were
\[
18{,}728{,}091{,}648,\quad16{,}434{,}855{,}936,\quad
8{,}790{,}736{,}896,\quad3{,}213{,}361{,}152,\quad
835{,}190{,}784,\quad141{,}557{,}760,\quad14{,}155{,}776.
\]

A second program stored actual holdings and proposal histories. For \(2\le n\le9\) it verified attainment, Proposition 4’s construction, and **all 176** admissible cyclic \((n,k)\) cases, including the prescribed terminal lists and primality. Both negative controls failed primality throughout that range. The \(n=2\) common-first instance is an equality case as expected. I did not reproduce the paper’s particular random samples.

### Dependence on earlier results

**CORRECT — lines 49–53 and 103, with the citation repair above.** Ishida already gives the product reductions, the proposal bounds and the cube-plus-one-continuation bound. Substitution of the proposal floor yields only \(2^n+n-1\), short of the claimed minimum by \(2^{n-1}-n\). The replay multiplicities and exact support count supply the additional argument. Proposition 4’s strict inequality follows immediately from Theorem 1 once its example is certified. The cyclic construction is a truncation of a long displacement chain. The classical upper bound alone supplies neither the intermediate values nor their primality. I found no direct implication of either complete theorem from the source results examined. The related pull request mentioned at line 103 was inaccessible in the web check, so I could not assess its content.

## 159 — Roommate swapping

### Source and scope

- **CORRECT — lines 13–23 and 56.** The binary and symmetry clauses, strategy-proofness inequality and Conjecture 1 agree with the v1 text under the stated formatting conventions. See source TeX lines 218–240, 293, 1022, 1720–1734 and 1773–1777. Algorithm 7 takes an initial assignment as input. In its deletion step the second old triple should use \(\mu_R(j)\) in place of \(\mu_R(i)\). The model’s swap definition and the assignments in the proof of Theorem 12 agree with the report’s interpretation. [Leng and Roy, arXiv:2508.14194v1](https://arxiv.org/abs/2508.14194v1)
- **CORRECT as a description of the source — lines 25 and 64.** Corollary 13 states the serial-dictatorship case. Example 12 explicitly singles out the first choice \(ac\) as escaping its incentive argument. I would write “the source states” in line 25 and attribute the observation about \(ac\) to Example 12. The general 2PS incompatibility example uses asymmetric, nonbinary roommate values. The published paper’s §5, Corollary 2, also states the serial-dictatorship case. Its arbitrary-cycle-rule result concerns a different algorithm. [Leng and Roy, published version, §§4–5](https://journals.sagepub.com/doi/10.3233/FAIA250959)

### Six agents, all swaps and the manipulation

**CORRECT — lines 35–52. PROVED and independently COMPUTED.** For each row I exchanged occupied positions and recomputed utilities, testing all 12 unordered cross-room pairs. The following table gives the agents with a strictly profitable **mutual** swap and both reported gains. Utilities are in \(a,b,c,d,e,f\) order.

| Report | Assignment | Utilities | All allowed pairs and gains |
|---|---|---|---|
| Truth | \(ab\mid cd\mid ef\) | \(0,0,1,1,2,1\) | \(bf\;(1,1)\) |
| Truth | \(af\mid cd\mid be\) | \(1,1,1,1,1,2\) | None |
| Misreport | \(ab\mid cd\mid ef\) | \(0,0,1,1,1,1\) | \(bf\;(1,1)\) |
| Misreport | \(af\mid cd\mid be\) | \(1,1,1,1,0,2\) | \(de\;(1,1)\) |
| Misreport | \(af\mid ce\mid bd\) | \(1,2,0,2,1,2\) | \(ae\;(1,1)\) |
| Misreport | \(ef\mid ac\mid bd\) | \(2,2,1,2,2,2\) | None |

A short hand check of exhaustiveness uses the fact that an agent with utility two cannot improve. Initially \(c,d\) already have a liked roommate, \(c\) values no room, and \(d\) can gain only by moving to room 3 with a liked roommate. Neither \(e\) nor \(f\) offers \(d\) such a roommate there. Agent \(e\) cannot improve initially under either report, since it already has its only liked roommate and would lose that point on moving. Of \(a,b,f\), only \(bf\) improves both.

At \(af\mid cd\mid be\), \(f\) is saturated, \(c\) cannot improve, \(a\) would need \(c\) in room 2 and \(b\) would need \(d\) in room 3. Swapping \(a\) with \(d\) sends \(d\) to room 1 without a gain. Only \(de\) gives \(d\) its desired combination, and \(e\) gains there precisely under the false report. At \(af\mid ce\mid bd\), \(b,d,f\) are saturated and \(c,e\) are roommates. Of the remaining candidates, \(ac\) would give \(a\) the unliked roommate \(e\) in room 2, leaving its utility at one. The pair \(ae\) strictly gains. At the last assignment only \(c\) is below two. This exhausts both runs.

**CORRECT — lines 9, 29, 33 and 52, universal quantifier. PROVED.** The lie changes only \(v_e(3)\), so both reports satisfy the domain restrictions. With the same initial assignment, each nonterminal choice set is a singleton and each terminal one is empty. Every allowed rule consequently follows the indicated paths, even with history dependence or randomisation. Evaluated at the true profile, \(e\) gets \(v_e(3)+h_e(b)=1\) under truth and \(v_e(1)+h_e(f)=2\) after lying. This violates the source inequality for every rule with a common witness. The result concerns selection among blocking pairs with the given start. A mechanism that selects the initial assignment from the reports would require a separate argument.

**CORRECT — lines 29, 54 and 56, extension. PROVED.** Zero-valued new agents can never strictly gain. Induction keeps them in their initial rooms and preserves all original comparisons. Relabelling agents and rooms transports the construction to any fixed initial assignment. This proves the assertion for every even size at least six and suffices for the conjecture over the algorithm’s domain. The theorem makes no assertion about the minimum possible size.

**CORRECT — line 60. COMPUTED.** My independent program tested all unordered pairs at all six report-state rows for each of 6, 8 and 10 agents, including same-room exchanges as a control. The extra coordinates stayed zero, the allowed pairs were exactly those above, and true terminal utilities of \(e\) were \(1,2\) in each size. Restoring the truthful value at \(af\mid cd\mid be\) gave no move.

### Dependence on earlier results

**CORRECT — lines 23–25, 33 and 64, with the attribution clarification above.** The source’s welfare argument concerns termination. Its specific selection rule and its general-domain impossibility do not imply the universal claim on this restricted domain. Once the two forced paths have been exhibited, the all-rules conclusion follows immediately from Algorithm 7 and the definition of strategy-proofness. The padding argument is elementary. I found no theorem in the sources examined that supplies the forced manipulation directly.

## Verification scope

I used the supplied v1 sources for both quotation checks and Ishida’s companion for schedule independence. On 2026-12-26 JST I also checked public web results for the two paper titles, doubly prime state and proposal bounds, classical worst-case Gale–Shapley constructions, and binary symmetric roommate swapping under arbitrary selection rules. The direct web fetch of Ishida’s abstract failed. The supplied v1 source and submission-history snapshot were available. Both local arXiv histories list v1 alone, and the live Leng–Roy history also showed v1 alone. The wording “v1” suffices for both reports without a continuing claim about version history. I did not audit the authors’ historical search logs or establish priority.
