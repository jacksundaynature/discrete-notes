**Referee report for ANS-763: temporal Core existence**

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note, written before the text of [AMR-2026-099](../papers/temporal-voting-core/paper.md); its line numbers refer to that note. The present form of Theorem 1 is proved in the report. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `680f68d3aa9ce41f3551adc7e86a94185bf447658fe815f2c160b842717b85af`.

**Overall verdict: CORRECT — PROVED**, with nonempty coalitions understood as explicitly stipulated in the note. Theorem 1, Corollary 2, and Proposition 3 have valid proofs. I found no substantive mathematical gap.

Three revisions are warranted:

- Distinguish the note’s strict stopping convention from the source’s definition of \(\varepsilon\)-lsPAV.
- Qualify “Any single change” in Section 4: changes to unlisted, unapproved candidates decrease PAV.
- Expand the discussion of arXiv:2609.35826 substantially. Its Proposition 5.4 already uses a simpler local optimality condition that suffices for Core.

I also resolve one optional question: **a global maximizer of PAV alone can violate Core**. A complete counterexample and proof appear below.

The reviewed `note.md` has SHA256
`0247ce4f78d5aa3f5b15b8f39bb4429efad50d72fbae42eefe2087b023ea860e`.
The manifest has SHA256
`5047f61fd769d39c20ecf3707dbd7dc590945e247e1ec5df4ce820f5e044ef6d`,
matching the requested frozen version.

I did not inspect the author’s `check_core.py`. My programs were written from the definitions. I had read the note’s proof before completing my mathematical reconstruction, so that portion of the audit is not blind.

**1. Line-by-line findings**

Line references below refer to the frozen `note.md`.

| Lines | Verdict | Finding |
|---|---|---|
| 9 | **CORRECT** | The model permits empty approval sets. State \(n\ge1\), as required by division by \(n\); the usual setting also has \(\ell\ge1\). |
| 11 | **CORRECT with the stated convention** | The parenthetical excludes \(S=\varnothing\). Put \(S\ne\varnothing\) directly into the quantified definition for clarity. |
| 13 | **CORRECT** | This is the exact negation of Core. Integer satisfaction converts strict improvement into \(\operatorname{sat}_i(o'_R)\ge u_i+1\). |
| 17, 19–20 | **CORRECT** | Both objectives are well-defined finite rational sums, including when \(u_i=0\). |
| 22 | **CORRECT** | Finiteness gives a lexicographic global maximizer, which is a one-round local optimum. |
| 24 | **CORRECT — PROVED** | Theorem 1 follows from the argument below. |
| 26–28 | **CORRECT — PROVED** | Taking \(T=[\ell]\) gives wCore with exactly the required quantifiers. |
| 30–32 | **CORRECT** | A voter in \(W_r\) necessarily has positive utility, so no zero denominator occurs. |
| 34–36 | **CORRECT** | Every positively satisfied voter contributes exactly \(1\) to \(\sum_rq_r\); zero-utility voters contribute nothing. |
| 38–40 | **CORRECT** | Inequality (2) follows from the exact swap identity given below. |
| 42, first sentence | **CORRECT** | The displayed PAV change counts only voters whose approval status changes. |
| 42, derivation of (2) | **CORRECT** | The intersection correction is nonnegative, and strictly positive if \(V\cap W_r\ne\varnothing\). |
| 42, equality characterization | **CORRECT** | Equality in (2) forces both zero PAV change and \(V\cap W_r=\varnothing\). |
| 44 | **CORRECT** | The direction of (3) is correct: local optimality requires \(\Delta G\le0\). |
| 46 | **CORRECT** | A violation cannot have \(k=0\). Consequently \(t>0\), so subsequent divisions by \(t\) are legitimate. |
| 48 | **CORRECT** | Each inequality follows respectively from blocking, inclusion of additional voters, and (2). All denominators are positive. |
| 50 | **CORRECT** | A fixed round belongs to a fraction \(k/t\) of the \(k\)-subsets of \(T\). Witness outcomes may vary with \(R\); this causes no problem. |
| 52 | **CORRECT** | The complete chain in (5) is valid. |
| 54 | **CORRECT** | Every rightmost sum in (4) is at least \(s\), and their average equals \(s\); hence each equals \(s\). All intermediate inequalities are then equalities too. |
| 56 | **CORRECT** | Equality forces \(k/t=s/n\), total quota \(n\) inside \(T\), positive utility for every voter, and \(W_r=\varnothing\) outside \(T\). |
| 57 | **CORRECT** | Equality in each nonnegative summand gives exact satisfaction \(u_i+1\), absence of supporters outside \(S\), and equality in each application of (2). |
| 59–61 | **CORRECT** | The multiplicity \(u_i+1\) cancels the denominator \(u_i+1\) on the left of (3). |
| 63 | **CORRECT** | All incumbent approvals lie in \(T\). Averaging therefore counts each voter’s \(u_i\) incumbent approvals with probability \(k/t\). |
| 65 | **CORRECT** | Substitute \(k/t=s/n\) and divide by \(s>0\). |
| 67 | **CORRECT** | The two bounds imply \(K^{-m}/n\le K^{-(m+1)}\), hence \(K\le n\), contradicting \(K=n+1\). |
| 69 | **CORRECT** | The distinction between choosing a protected \(R\) and protecting every \(R\) is essential. |
| 73, stopping hypothesis | **CORRECT** | “No change raises PAV by \(\varepsilon\) or more” means every gain is strictly less than \(\varepsilon\). |
| 73, identification with the source rule | **GAP, repairable terminology** | The source’s Definition 3.8 permits gains equal to \(\varepsilon\). Its output condition is \(\Delta\mathrm{PAV}\le\varepsilon\), whereas this note assumes \(<\varepsilon\). These should not be identified literally. Both conventions support a polynomial-time search. |
| 75 | **CORRECT — PROVED** | Proposition 3 holds under the note’s stated hypothesis. It also holds under the source’s non-strict convention, by the repair below. |
| 77 | **CORRECT under the stated strict hypothesis** | The strict first inequality and the integer gap are used correctly. The case \(k=0\) is excluded as in line 46. |
| 79 | **CORRECT** | A step has polynomial bit complexity; no polynomial bound on the total number of exact lexicographic improvements is established. |
| 83–90 | **CORRECT** | The listed supporter sets define a valid election, with unlisted candidates receiving no approvals in that round. |
| 92, utilities | **CORRECT** | The specified outcome gives \(u=(1,1,1,1)\). |
| 92, “Any single change gains \(1/2+1/2\) and loses \(1\)” | **WRONG literally, readily repaired** | This holds for every listed nonincumbent alternative. An unlisted candidate is approved by nobody and instead decreases PAV by \(1\). The claimed local optimality remains correct. |
| 92, Core violation | **CORRECT — PROVED** | All four three-round sets have the asserted blocking alternatives. |
| 92, unresolved global-PAV question | **Resolved below** | Global PAV maximization alone can violate Core. |

**2. Definition 6.1 and boundary cases**

The intended quantifier order is
\[
\forall\,\varnothing\ne S\subseteq N\quad
\forall\,T\subseteq[\ell]\quad
\exists\,R\subseteq T,\quad
|R|=\left\lfloor\frac{|T||S|}{n}\right\rfloor,\quad
\forall\,o'_R\quad
\exists\,i\in S:
u_i\ge\operatorname{sat}_i(o'_R).
\]

This agrees with the substantive definition in [Phillips–Elkind–Teh–Wąs, Definition 6.1](https://arxiv.org/html/2505.22513v1#S6). Important details are:

- The protected \(R\) is chosen before the alternative outcome.
- The witnessing voter may depend on the alternative outcome.
- The incumbent utility is measured over the **whole outcome**. The deviating utility is measured only over \(R\); incumbent satisfaction outside \(R\) is not retained.
- wCore fixes \(T=[\ell]\).

The displayed source definition writes \(S\subseteq N\) without excluding the empty coalition. Literally, this makes the concluding existential false for \(S=\varnothing\). The note’s parenthetical supplies the necessary convention. It should say that it follows the source’s **intended** definition, rather than claiming literal agreement without qualification.

**PROVED: empty \(R\).** There is exactly one outcome on the empty set of rounds, and its satisfaction is zero. Thus, whenever the quota is zero, every nonempty coalition has a protected \(R=\varnothing\). This covers \(T=\varnothing\) as well.

**PROVED: empty approval sets.** Nothing requires a voter to approve a candidate in every round. A voter approving nothing throughout cannot join a successful blocking coalition. More generally, the proof handles zero incumbent utility without dividing by it.

**PROVED: round-specific candidates.** The proof extends unchanged to finite nonempty sets \(C_r\), using
\[
o\in\prod_r C_r,\qquad o'_R\in\prod_{r\in R}C_r
\]
and considering only legal replacements in each round.

Alternatively, use a common set consisting of tagged round-specific candidates, with unavailable candidates unapproved by everyone. Replace any selected unavailable candidate by an available one. This weakly increases incumbent utilities and preserves Core. Nonemptiness of each \(C_r\) is necessary for this formulation.

**3. Detailed verification of the critical proof steps**

**PROVED: exact strictness and the equality case in (2).**

Let \(\Delta\) be the PAV gain from replacing \(o_r\) by \(c\), and write \(W=W_r\). Then
\[
\Delta=
\sum_{i\in V\setminus W}\frac1{u_i+1}
-\sum_{i\in W\setminus V}\frac1{u_i}.
\]
Consequently,
\[
q_r-\sum_{i\in V}\frac1{u_i+1}
=
-\Delta+
\sum_{i\in V\cap W}
\left(\frac1{u_i}-\frac1{u_i+1}\right).
\]
At a PAV local optimum, both terms on the right are nonnegative. Every summand in the intersection term is strictly positive. Therefore equality holds precisely when
\[
\Delta=0,\qquad V\cap W=\varnothing.
\]

In that case,
\[
\Delta G=
\sum_{i\in W}\frac1{u_iK^{u_i}}
-
\sum_{i\in V}\frac1{(u_i+1)K^{u_i+1}}.
\]
Requiring \(\Delta G\le0\) gives (3), with the sign used in the note.

**PROVED: averaging and all equality conclusions.**

Suppose \(S,T\) block, with \(s=|S|\), \(t=|T|\), and \(k=\lfloor ts/n\rfloor\ge1\). For every relevant \(R\),
\[
s\le\sum_{r\in R}q_r.
\]
Averaging yields
\[
s\le\frac{k}{t}\sum_{r\in T}q_r
\le\frac{s}{n}\sum_{r\in T}q_r
\le s.
\]
Thus every inequality is equality.

In particular, all voters have positive utility, all incumbent-approved rounds lie in \(T\), and each selected witness satisfies
\[
\operatorname{sat}_i(o'_R)=u_i+1\quad(i\in S).
\]
Every supporter of each witness candidate belongs to \(S\), and every corresponding one-round replacement is PAV-neutral with disjoint old and new supporter sets. These conclusions apply to each chosen witness separately.

The subsequent summation and averaging of (3) give exactly
\[
\frac1s\sum_{i\in S}K^{-(u_i+1)}
\ge
\frac1n\sum_{i\in N}K^{-u_i}.
\]
The minimum-utility comparison in line 67 is valid.

**PROVED: zero-utility voters are harmless, and give a stronger observation.**

If even one voter has \(u_i=0\), then
\[
\sum_rq_r<n.
\]
The averaging chain would therefore end with a strict inequality below \(s\). Hence:

> Every PAV local optimum with at least one zero-utility voter already satisfies Core, without any secondary objective.

**PROVED: a simpler secondary objective suffices.**

The following strengthens the note’s presentation:

> Every one-round lexicographic local optimum of
> \[
> \bigl(\mathrm{PAV}(o),-\min_i u_i\bigr)
> \]
> satisfies Core.

Indeed, suppose such an outcome were blocked. Use the equality conclusions above. Choose a voter \(j\) of global minimum utility \(m\). Since \(m\ge1\), voter \(j\) approves the incumbent in some round \(r\in T\). Choose a \(k\)-subset \(R\subseteq T\) containing \(r\), and its blocking witness.

The replacement in round \(r\) is PAV-neutral and has disjoint old and new supporter sets. It lowers voter \(j\)’s utility to \(m-1\). Every other voter’s utility remains at least \(m-1\), so the global minimum decreases by exactly one, contradicting local optimality.

This also gives a shorter way to close Theorem 1. Whenever a one-round replacement lowers the minimum from \(m\ge1\), its \(G\)-gain is at least
\[
\frac1{mK^m}
-\frac{n}{(m+1)K^{m+1}}>0
\qquad(K=n+1).
\]
Thus a local optimum for the note’s pair also satisfies the simpler local condition.

**PROVED: Proposition 3 under either stopping convention.**

The note’s strict proof is valid as written.

For the source convention \(\Delta\mathrm{PAV}\le\varepsilon\), replace the first strict inequality by
\[
s\le \frac{kn}{t}+k\varepsilon.
\]
For a nonintegral entitlement,
\[
\frac{kn}{t}\le s-\frac1t.
\]
Also \(k<t\), because \(s\le n\) and the entitlement is nonintegral. Hence, for \(\varepsilon\le1/\ell^2\),
\[
k\varepsilon\le\frac{t-1}{\ell^2}<\frac1t.
\]
This again gives a contradiction. The proposition therefore remains true for the source’s outputs, including the endpoint \(\varepsilon=1/\ell^2\).

**4. Independent computational verification**

**COMPUTED.** I wrote `independent_check.py` without inspecting the author’s checker. Its input specifies each candidate by its supporter bitmask.

It uses:

1. Exact integer scalings of both rational objectives.
2. Enumeration of **every outcome** of every tested election.
3. Examination of every one-round neighbor to identify all lexicographic local optima.
4. A Core checker using reachable satisfaction vectors on each round subset.
5. A second checker following the quantifiers literally, enumerating actual alternative choices.

The exhaustive profiles have one or two distinct supporter sets per round. Within this class, all possibilities are included, up to irrelevant permutations of candidates within a round.

| Voters | Round counts | Exhaustive elections | Outcomes | Lexicographic local optima |
|---:|---|---:|---:|---:|
| 1 | \(1,2,3\) | 39 | 84 | 39 |
| 2 | \(1,2,3,4\) | 11,110 | 69,904 | 13,060 |
| 3 | \(1,2,3\) | 47,988 | 266,304 | 60,126 |
| 4 | \(1,2\) | 18,632 | 65,792 | 22,646 |
| **Total** | | **77,769** | **402,084** | **95,871** |

Additional seeded tests used one to three distinct supporter sets per round and enumerated every outcome:

| Voters | Rounds | Elections | Outcomes | Lexicographic local optima |
|---:|---:|---:|---:|---:|
| 4 | 4 | 400 | 6,395 | 546 |
| 5 | 4 | 200 | 2,899 | 264 |
| 3 | 5 | 150 | 4,638 | 225 |
| 4 | 5 | 100 | 2,346 | 129 |
| 6 | 4 | 100 | 1,520 | 128 |
| 4 | 6 | 50 | 3,177 | 70 |

The random seed was \(763\). Empty supporter sets were allowed, and candidate-set sizes could differ by round.

Including Section 4 and all-zero controls, the main run covered:

- **78,800 elections and 423,121 outcomes.**
- **97,264 lexicographic local optima:** no Core or wCore violation.
- **14,780** such optima with a zero-utility voter.
- **31,666** such optima with a PAV-neutral neighboring outcome.
- **99,164** outcomes satisfying the non-strict stopping condition at \(\varepsilon=1/\ell^2\): no nonintegral-entitlement violation of Proposition 3.
- **25,489** literal-checker comparisons: no disagreement.
- **5,564** Core violations among the arbitrary outcomes subjected to both checkers.
- **Seven** Core violations at PAV-only local optima, including the Section 4 control.

Thus the tests include integral entitlements, exact ties, empty ballots, and zero utilities.

Supplementary tests covered cyclic equality examples with
\[
n=\ell\in\{3,5,7\},
\]
all outcomes enumerated, and incumbent utilities respectively \(1,2,3\). They verified the PAV-only failure controls and the simpler minimum-satisfaction tie-break.

The Section 4 run enumerated its 32 outcomes using listed candidates. An unapproved choice cannot be PAV-locally optimal in this example, because replacing it by a listed candidate strictly increases PAV.

Reproduction commands are:
```text
python3 independent_check.py all > results.jsonl
python3 supplemental_check.py > supplemental_check.txt
python3 global_pav_certificate.py > global_pav_certificate.txt
```

All three runs completed successfully. The main log ends with `CONTROLS_PASS`; the other logs contain their corresponding success markers. The largest reported peak resident memory was **13,615,104 bytes**, well below 3 GB. Computation processes ran sequentially. No `nice` or `ps` command was used.

An initial attempt to install an `RLIMIT_AS` hard limit failed with `ValueError: current limit exceeds maximum limit`; no hard address-space cap was obtained. The memory statement above reports observed RSS.

These computations are finite tests, not substitutes for the proofs. I did not rerun or certify the author’s reported 1,500-election experiment.

**5. Section 4 example**

**PROVED.** The listed alternatives give the following blocking witnesses for \(S=\{1,2,3\}\):

| \(R\) | Supporter sets chosen, in round order |
|---|---|
| \(\{1,2,3\}\) | \(\{2,3\},\{1,3\},\{1,2\}\) |
| \(\{1,2,4\}\) | \(\{2,3\},\{1,3\},\{1,2\}\) |
| \(\{1,3,4\}\) | \(\{2,3\},\{1,2\},\{1,3\}\) |
| \(\{2,3,4\}\) | \(\{1,3\},\{1,2\},\{2,3\}\) |

Every coalition member receives satisfaction \(2>1\).

Every listed one-round alternative is PAV-neutral. Its \(G\)-gain, with \(K=5\), is
\[
\frac1K-\frac1{K^2}=\frac4{25}>0.
\]
Therefore the displayed outcome is correctly excluded by the note’s tie-break.

The necessary wording repair is:

> Every change to a listed nonincumbent candidate gains \(1/2+1/2\) and loses \(1\); changing to an unlisted candidate decreases PAV.

A smaller PAV-local failure already appears in [Teh, Example 5.1](https://arxiv.org/html/2609.35826#S5): three voters and three rounds, with each incumbent supported by its corresponding singleton and each alternative by the other two voters. Selecting all alternatives blocks the all-incumbent outcome.

**6. A global PAV maximizer can violate Core**

**PROVED.** Here is a counterexample with \(n=108\) voters and \(\ell=18\) rounds.

There are 18 coalition voters
\[
S=\{s_1,\ldots,s_{18}\},
\]
and five private outsider voters for each round, giving 90 outsiders.

Round \(r\) offers:

- An incumbent candidate \(a_r\), approved by \(s_r\) and the five outsiders private to round \(r\).
- For every 12-element subset
  \[
  A\subseteq S\setminus\{s_r\},
  \]
  an alternative approved exactly by \(A\).

Choose every incumbent \(a_r\). Every voter has utility \(1\), and the PAV score is \(108\).

This round-specific description is also a common-candidate-set election: tag candidates by their round and make them unapproved elsewhere. An unavailable candidate is strictly worse in PAV than replacing it by the available incumbent, so such choices cannot improve the global optimum.

**Core violation.** Take \(T=[18]\). The coalition’s entitlement is
\[
\left\lfloor\frac{18\cdot18}{108}\right\rfloor=3.
\]
For any three-round set \(R=\{r_1,r_2,r_3\}\), partition \(S\) into three blocks \(B_1,B_2,B_3\), each of size six, with \(s_{r_j}\in B_j\). In round \(r_j\), select the alternative supported by \(S\setminus B_j\).

Each selected support set has size 12 and excludes its round’s distinguished voter, so the alternative is available. Every member of \(S\) belongs to exactly two support sets. Its deviating utility on \(R\) alone is therefore \(2>1\). This works for every \(R\), proving a Core violation.

**Global PAV optimality.** Consider any outcome replacing \(m\) incumbents by alternatives. Outsiders contribute exactly
\[
90-5m
\]
to PAV. Coalition utilities sum to
\[
18+11m,
\]
because each replacement removes one coalition approval and adds 12.

For every integer \(v\ge0\),
\[
H_v\le\frac56+\frac v3.
\]
There is equality at \(v=2,3\); the other cases follow immediately from the harmonic increments.

For \(m\ge3\),
\[
\begin{aligned}
\operatorname{PAV}
&\le90-5m+18\cdot\frac56+\frac{18+11m}{3}\\
&=111-\frac{4m}{3}\\
&\le107<108.
\end{aligned}
\]

For \(m=1\), six former incumbent supporters fall from utility \(1\) to zero, while 12 coalition voters rise from \(1\) to \(2\). The PAV change is
\[
-6+12\cdot\frac12=0.
\]

For \(m=2\), let \(a,b\) be the utilities of the two coalition voters whose incumbent rounds were replaced. Each satisfies \(a,b\in\{0,1\}\): neither can approve its own round’s alternative, and only one other replacement is available. The remaining 16 coalition voters have total utility \(40-a-b\). Thus coalition PAV is at most
\[
a+b+16\cdot\frac56+\frac{40-a-b}{3}
=\frac{80}{3}+\frac23(a+b)\le28.
\]
Outsiders contribute \(80\), so total PAV is at most \(108\).

The cases \(m=0,1,2\) therefore have score at most \(108\), and every \(m\ge3\) has smaller score. The all-incumbent outcome is a global PAV maximizer and violates Core. ∎

**COMPUTED.** `global_pav_certificate.py` independently checked:

- All \(\binom{18}{3}=816\) blocking constructions.
- The harmonic upper bound over all relevant utility values.
- Exact dynamic-programming upper bounds for every \(m=0,\ldots,18\), relaxing candidate-incidence constraints.

The relaxed bounds are \(108,108,108,107\) for \(m=0,1,2,3\), and remain below \(108\) thereafter. This is a certificate check, not enumeration of all election outcomes.

**7. Polynomial-time full Core**

**UNRESOLVED in this report.** I found neither a polynomial-time rule for general temporal Core nor a hardness result ruling one out.

The note proves a polynomial-time guarantee for every nonintegral entitlement. Its full existence proof gives finite exact local search, but no polynomial iteration bound. The simpler minimum-satisfaction tie-break also gives finite search without establishing a polynomial bound.

At least one global PAV maximizer satisfies Core: choose a global PAV maximum with minimum possible minimum voter satisfaction, and apply the proved local criterion. This existential selection does not supply an efficient algorithm.

For static preferences, polynomial-time Core computation was already known, as discussed next.

**8. Literature assessment**

**Bounded search finding:** I located no earlier paper explicitly establishing full temporal Core existence. This is not a certification of priority: complete citation lists were inaccessible.

The closest prior result is substantially closer than the note’s current discussion indicates.

**The same sufficient local criterion already appears in arXiv:2609.35826.** [Teh, Proposition 5.4](https://arxiv.org/html/2609.35826#S5.SS3) considers outcomes allowing neither a PAV improvement nor a PAV-neutral replacement lowering minimum satisfaction. It proves existence and a threshold-average representation guarantee. The Core consequence is not stated in the inspected text.

The additional Core argument in Section 3 of this report shows that this already-used local criterion suffices. Thus the existence conclusion can be obtained by adding that argument to the earlier construction. The note should explicitly acknowledge this relationship.

The earlier output guarantee alone does **not** imply Core. To see this, take two voters and two rounds:

| Round | Candidates and supporters |
|---|---|
| 1 | \(a:\{1,2\}\), \(b:\varnothing\) |
| 2 | \(c:\{2\}\) |

The outcome \((b,c)\) has utilities \((0,1)\). Writing \(h_r(S)\) for maximum round-\(r\) support within \(S\), the totals \(\sum_rh_r(S)\) for \(S=\{1\},\{2\},N\) are \(1,2,3\). Hence
\[
\max_{i\in S}u_i\ge
\left\lfloor\frac1n\sum_rh_r(S)\right\rfloor
\]
holds for every nonempty coalition. Nevertheless, \((a,c)\) strictly improves both voters and blocks for \(S=N,T=[2]\). This counterexample was also independently checked computationally.

**Candidate copies and approval-based apportionment.** [Brill–Gölz–Peters–Schmidt-Kraepelin–Wilker, *Approval-based apportionment*](https://link.springer.com/article/10.1007/s10107-022-01852-1), Theorems 3.2 and 5.2, proves PAV Core stability and polynomial-time Core computation in the party-approval setting. Remark 3.4 explains the role of sufficient candidate copies.

**PROVED consequence:** Static temporal preferences are covered by that result, and even admit sCore. Interpret candidates as parties and the \(\ell\) rounds as seats; every seat multiset can be scheduled across rounds. A deviation on any smaller round set is then an excluded party-core deviation. Permanently abstaining voters can be removed when applying the theorem; the resulting smaller electorate gives stronger coalition entitlements, and abstaining voters cannot block.

This does not cover changing approvals.

**General static Core existence.** [Becker–Greger–Peters, arXiv:2609.11912v2](https://arxiv.org/html/2609.11912) proves Core+ existence and polynomial-time computation for cardinality-constrained approval committees. It does not impose one candidate per round. Its uniform-payment discussion is relevant, but its stated theorem does not directly produce temporal outcomes.

**PROVED obstruction to the naive reduction:** Take one voter and two rounds. In round 1, the voter approves two alternatives \(a,b\); in round 2, the voter approves nothing. Every temporal outcome has utility at most one. An unconstrained size-two committee of candidate-round pairs can select both \((1,a)\) and \((1,b)\), giving utility two and blocking every temporally feasible committee. Candidate copies do not repair this feasibility problem.

**Lindahl equilibrium and rounding.** [Gao–Sun–Vondrák, arXiv:2508.00130, Theorem 1.5](https://arxiv.org/html/2508.00130) obtains approximate static stability through Lindahl equilibrium and rounding. It does not establish exact temporal Core. [Garg–Goel–Plaut, *Markets for Public Decision-making*](https://arxiv.org/abs/1807.10836), studies probabilistic public decisions. Neither the randomized formulation nor the cited approximate rounding guarantee directly supplies the integral statement required here.

**General constraints, public decisions, and sequential voting.** [Masařík–Pierczyński–Skowron, arXiv:2307.06077v2](https://arxiv.org/html/2307.06077), models partition constraints and defines constrained core variants in Appendix A, but I located no theorem there implying the requested existence result. [Chandak–Goel–Peters, arXiv:2306.14858](https://arxiv.org/html/2306.14858), supplies temporal proportionality results and discusses the core as a further direction. Online and perpetual guarantees must also be distinguished from this offline existence question.

A partial list of **verified citing papers** was recovered from primary-source references:

| Citing paper | Relevant finding |
|---|---|
| [Teh, arXiv:2609.35826](https://arxiv.org/html/2609.35826) | Closest local criterion and equality-case argument; discussed above. |
| [Teh, arXiv:2605.11157](https://arxiv.org/pdf/2605.11157) | Welfare costs of temporal proportionality; no temporal Core-existence theorem located. |
| [Hazon–Schmerler–Teh, arXiv:2609.30555](https://arxiv.org/pdf/2609.30555) | Ranked temporal representation; cites the source’s proportionality results. |
| [Teh, arXiv:2608.11500](https://arxiv.org/pdf/2608.11500) | Strengthening FJR in other settings; no requested temporal Core theorem located. |
| [Borodin–Lueger, arXiv:2603.26504](https://arxiv.org/html/2603.26504) | Online temporal voting and asymptotic representation. |
| [Cohen–Teh–Goldberg–Wooldridge, arXiv:2607.23310v2](https://arxiv.org/html/2607.23310) | Online fair division with budget constraints; different allocation model. |
| [Wang et al., arXiv:2612.25922](https://arxiv.org/html/2612.25922) | Reports a Droop-FJR/BFJR separation associated with the source, not Core existence. |

The [AAMAS proceedings version of the original paper](https://ifaamas.org/Proceedings/aamas2026/pdfs/SWJZ9796.pdf) also leaves Core/wCore satisfiability open.

**9. Search record and access limitations**

Searches were conducted on **2026-12-26**. The final timestamp read from `TZ=Asia/Tokyo date` was **2026-12-26 10:59:19 JST**.

The web queries included the following exact strings; near-duplicates are retained where they were separate searches:

```text
"temporal voting" "core" existence
"public decision making" "core" approval proportional
"sequential decision" "core stability" approval voting
"2609.35826" "Core"
"Approval-based apportionment" "core" PAV copies theorem
"temporal" "core" "PAV" voting existence
"public decision making" "core" "approval" existence
"perpetual voting" "core"
"A generalised theory of proportionality" "core"
"public decision making" "core" "binary"
"sequential" "approval" "core" "PAV" stability
"temporal voting" "core existence"
"A Generalised Theory of Proportionality in Collective Decision Making" arxiv
"Proportional aggregation of preferences for sequential decision making" core
"Proportional public decisions" core
"Fair public decision making" core
"2505.22513" "core" existence 2026
"temporal core" voting stability
"temporal voting" "lexicographic"
site:github.com/the-omega-institute/trureturing "temporal" "core"
"temporal voting" "core" "existence" -"core block" -"core idea"
"temporal voting" "Core" "2026" -site:themoonlight.io -site:sex8x8.com
site:github.com/lefttosolve2/open-math-agents "temporal" voting
site:github.com/the-omega-institute/trureturing "2505.22513"
"temporal voting" "core stability" -site:themoonlight.io -site:sex8x8.com
"Core" "temporal" "PAV" "existence" -graph -neuronal -brain
"Strengthening Proportionality in Temporal Voting" "cited" "core"
"core" "public decisions" "Lindahl" rounding
"temporal voting" "core" Lindahl
"Gao" "3.651" "core" voting
"Computation of Approximately Stable Committees in Approval-based Elections" arxiv
"Markets for Public Decision-making" arxiv
site:oeis.org "2505.22513"
site:oeis.org "temporal voting"
```

The OEIS-targeted searches returned no relevant result.

Actual connected GitHub searches, beyond indexed web searches, examined both `lefttosolve2/open-math-agents` and `the-omega-institute/trureturing`:

- PR searches covered all states, with a maximum of 100 returned results.
- Exact queries `"2505.22513"`, `"temporal voting"`, `"Strengthening Proportionality"`, and `"2609.35826"` returned no PRs in either repository.
- Broader `"core" "voting"` searches returned unrelated results whose titles and bodies were inspected.
- Default-branch code searches found no source-ID or exact temporal-voting phrase matches.
- A broader `Core temporal` search in `trureturing` was rate-limited with HTTP 429 and was not completed.

These are bounded searches, not complete repository audits.

The following full-text URLs could not be opened through the web tool:

- [arXiv:2608.27605 HTML](https://arxiv.org/html/2608.27605).
- [COMSOC 2025 paper 101 PDF](https://ac.tuwien.ac.at/comsoc2025/comsoc2025-papers/101.pdf).
- [arXiv:1611.04034 HTML](https://arxiv.org/html/1611.04034).
- [arXiv:1805.03164 HTML](https://arxiv.org/html/1805.03164).
- [alphaXiv’s source-paper page](https://www.alphaxiv.org/pt/abs/2505.22513).

The versioned HTML URL for arXiv:2609.35826v1 also failed, but the unversioned URL opened successfully and identified itself as v1.

Complete citation-list retrieval failed for these requests:

```text
https://api.openalex.org/works/https://doi.org/10.48550/arXiv.2505.22513
https://api.openalex.org/works?filter=doi:10.48550/arXiv.2505.22513
https://api.openalex.org/works?search=Strengthening%20Proportionality%20in%20Temporal%20Voting
https://api.semanticscholar.org/graph/v1/paper/ARXIV:2505.22513?fields=title,year,citationCount,citations.title,citations.year,citations.externalIds
https://api.semanticscholar.org/graph/v1/paper/ARXIV%3A2505.22513/citations?fields=title,year,externalIds&limit=100
https://api.semanticscholar.org/arXiv:2505.22513
```

Read-only Node requests to the OpenAlex DOI-filter endpoint and Semantic Scholar paper endpoint also failed with `TypeError: fetch failed`. Consequently, neither a complete citing-paper list nor a verified current citation count was obtained.

MathOverflow was not accessed. No external writes, submissions, posts, or uploads were made.
