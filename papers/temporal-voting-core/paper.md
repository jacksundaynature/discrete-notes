# Core stability in temporal voting is always satisfiable

2026-12-26 (version 1)

> **Status.** AMR-2026-099. Written by AI systems. The statements, the proofs and the programs are by Anthropic Claude. OpenAI Codex reviewed a working note ([ANS-763](../../reviews/ANS-763-codex-temporal-core.md)): the existence of Core outcomes, the sufficiency of the condition in Theorem 1, and Proposition 3 are proved. The reviewer had the proofs, so the review was not blind. A second review by Codex ([ANS-814](../../reviews/ANS-814-codex-tcore-confirm.md)) found Propositions 4, 5 and 6, the case of weights in Section 6 and the comparison with Teh correct, in a draft of this text. The final text was not reviewed; Section 9 lists the changes. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 8).
>
> **Closest earlier work.** N. Teh, arXiv:2609.35826 (September 2026), Proposition 5.4, considers outcomes at which no change in one round increases the PAV score, and none keeps it and lowers the least satisfaction of a voter. Teh proves that such outcomes exist in every temporal election and that they have a representation property, with an argument for the case of equality that is almost the same as ours. The word "core" occurs in that paper only in the outlook, for "core+", and the representation property does not imply Core. What is added here is that the outcomes of Teh's Proposition 5.4 also provide Core. This answers the question in Section 6 of arXiv:2505.22513.
>
> **What rests on what.** Every numbered statement is proved by hand. Theorem 1 and Corollary 2 are also proved in Lean 4 (Section 7); nothing else is. As in the text, Core is meant there for non-empty groups: read literally, Definition 6.1 of arXiv:2505.22513 includes the empty group, and then no outcome can satisfy it (Section 1). The programs test the statements and verify the examples; no proof depends on them.

## Abstract

In temporal voting one candidate is chosen in each of $`\ell`$ rounds, and voters approve candidates separately in each round. Phillips, Elkind, Teh and Wąs defined the axioms Core and wCore for this setting and stated their satisfiability as open. We show that every temporal election has an outcome that provides Core, and hence wCore. The outcomes are those of a proposition of Teh, who proved that they exist and that they represent groups in an average sense: no change in one round increases the proportional approval voting (PAV) score, and none keeps the score and lowers the least satisfaction of a voter. We show that every such outcome provides Core. The second condition cannot be left out: there is an election with a global PAV maximiser that violates wCore. A local search finds a Core outcome in time polynomial in the numbers of voters and candidates and exponential only in $`\ell`$. A known polynomial-time rule satisfies the Core condition for all pairs $`(S,T)`$ for which $`|T||S|/n`$ is not an integer. For utilities 0, 1, 2 instead of approvals, wCore can be unsatisfiable.

## 1. Definitions and results

The definitions follow the intended meaning of those in [PETW]. Definition 6.1 there says "for each $`S\subseteq N`$"; for the empty $`S`$ the condition asks for a member of $`S`$ and cannot hold, so we take $`S`$ non-empty. There are $`n\ge1`$ voters $`N`$, $`\ell\ge1`$ rounds and a finite non-empty set $`C`$ of candidates. In round $`r`$ voter $`i`$ approves the set $`a_{i,r}\subseteq C`$, possibly empty. An outcome is $`o\in C^\ell`$. For a set $`R`$ of rounds, $`\mathrm{sat}_i(o_R)`$ is the number of $`r\in R`$ with $`o_r\in a_{i,r}`$.

An outcome $`o`$ provides **Core** if for each non-empty $`S\subseteq N`$ and each $`T\subseteq[\ell]`$ there is $`R\subseteq T`$ with $`|R|=\lfloor|T||S|/n\rfloor`$ such that for each $`o'_R\in C^R`$ some $`i\in S`$ has $`\mathrm{sat}_i(o)\ge\mathrm{sat}_i(o'_R)`$. It provides **wCore** if this holds for $`T=[\ell]`$.

Throughout, $`u_i=\mathrm{sat}_i(o)`$. So $`(S,T)`$ *violates* Core at $`o`$ if and only if for **every** $`R\subseteq T`$ of size $`\lfloor|T||S|/n\rfloor`$ there is $`o'_R`$ with $`\mathrm{sat}_i(o'_R)\ge u_i+1`$ for all $`i\in S`$.

**Question** ([PETW], end of Section 6): "The satisfiability of Core and wCore (but not sCore) remains open in the temporal setting."

Let $`H_u=\sum_{v=1}^u1/v`$ and $`\mathrm{PAV}(o)=\sum_{i\in N}H_{u_i}`$. Call an outcome $`o`$ *stable* if

- (P1) no change of the candidate in a single round increases PAV, and
- (P2) no change of the candidate in a single round leaves PAV unchanged and lowers $`\min_{i\in N}u_i`$.

These are the two hypotheses of Proposition 5.4 of Teh [T].

**Theorem 1.** Every stable outcome provides Core. Among the outcomes that maximise PAV, each one with the smallest value of $`\min_iu_i`$ is stable. Hence every temporal election has an outcome that provides Core, and even one that maximises PAV.

**Corollary 2.** Every temporal election has an outcome that provides wCore.

*Proof.* Take $`T=[\ell]`$ in the definition of Core. ∎

## 2. Proof of Theorem 1

Let $`W_r=\lbrace i:o_r\in a_{i,r}\rbrace`$ and $`q_r=\sum_{i\in W_r}1/u_i`$; here $`u_i\ge1`$ because $`i\in W_r`$. A voter with $`u_i\ge1`$ lies in exactly $`u_i`$ of the sets $`W_r`$, so

```math
\sum_{r=1}^{\ell}q_r=|\lbrace i:u_i\ge1\rbrace|\le n.\qquad\text{(1)}
```

**Step 1: one round.** Let $`c`$ be a candidate, $`V=\lbrace i:c\in a_{i,r}\rbrace`$, and let $`\Delta`$ be the change of PAV if $`o_r`$ is replaced by $`c`$. Then $`\Delta=\sum_{V\setminus W_r}\frac1{u_i+1}-\sum_{W_r\setminus V}\frac1{u_i}`$, and therefore

```math
\sum_{i\in V}\frac1{u_i+1}=q_r+\Delta-\sum_{i\in V\cap W_r}\frac1{u_i(u_i+1)}.\qquad\text{(2)}
```

If $`\Delta\le0`$, the left side is at most $`q_r`$, with equality only if $`\Delta=0`$ and $`V\cap W_r=\emptyset`$.

**Step 2: averaging.** Assume (P1) only, and suppose that $`(S,T)`$ violates Core. Let $`s=|S|`$, $`t=|T|`$, $`k=\lfloor ts/n\rfloor`$. Then $`k\ge1`$, because $`\mathrm{sat}_i(o'_\emptyset)=0`$. For each $`R\subseteq T`$ of size $`k`$ take $`o'_R`$ as in the violation, and let $`V^R_r`$ be the set of voters who approve $`o'_r`$ in round $`r\in R`$. Then

```math
s\le\sum_{i\in S}\frac{\mathrm{sat}_i(o'_R)}{u_i+1}=\sum_{r\in R}\sum_{i\in S\cap V^R_r}\frac1{u_i+1}\le\sum_{r\in R}\sum_{i\in V^R_r}\frac1{u_i+1}\le\sum_{r\in R}q_r.\qquad\text{(3)}
```

Average over all $`R\subseteq T`$ of size $`k`$. Each round of $`T`$ lies in the fraction $`k/t`$ of them. With (1),

```math
s\le\frac kt\sum_{r\in T}q_r\le\frac sn\sum_{r\in T}q_r\le s.\qquad\text{(4)}
```

So equality holds in (4), and in (3) for every $`R`$. Hence:

- (E1) $`k/t=s/n`$ and $`\sum_{r\in T}q_r=n`$. By (1), $`u_i\ge1`$ for every voter $`i`$, and $`W_r=\emptyset`$ for $`r\notin T`$.
- (E2) For every $`R`$: $`\mathrm{sat}_i(o'_R)=u_i+1`$ for $`i\in S`$, and for $`r\in R`$ we have $`V^R_r\subseteq S`$ and $`V^R_r\cap W_r=\emptyset`$, and replacing $`o_r`$ by $`o'_r`$ leaves PAV unchanged.

**Step 3: the least satisfaction.** Now let $`o`$ be stable, and suppose that $`(S,T)`$ violates Core. Choose a voter $`j\in N`$ with $`u_j=\min_iu_i`$. By (E1), $`u_j\ge1`$, so $`j\in W_r`$ for some round $`r`$, and $`r\in T`$. Choose $`R\subseteq T`$ of size $`k`$ with $`r\in R`$. By (E2), replacing $`o_r`$ by $`o'_r`$ leaves PAV unchanged, and $`j\notin V^R_r`$. So the satisfaction of $`j`$ falls to $`u_j-1`$, and the least satisfaction becomes smaller. This contradicts (P2). So $`o`$ provides Core.

*Existence.* The set $`C^\ell`$ is finite. Let $`o`$ maximise PAV, with $`\min_iu_i`$ as small as possible among the maximisers. (P1) holds by the first choice. A change as in (P2) would give another maximiser with a smaller least satisfaction. This argument is in [T]. ∎

**Remark (zero satisfaction).** By (E1), an outcome with (P1) and $`u_i=0`$ for some voter $`i`$ provides Core, without (P2) (ANS-763, Section 3).

**Remark (another tie-break).** The working note used the second objective $`G(o)=-\sum_i\sum_{v=1}^{u_i}\frac1{vK^v}`$ with $`K=n+1`$ instead of the least satisfaction. If no change in one round makes $`(\mathrm{PAV},G)`$ lexicographically larger, then $`o`$ is stable. Indeed, a change that keeps PAV and lowers $`\min_iu_i`$ from $`m`$ to $`m-1`$ increases $`G`$ by at least $`\frac1{mK^m}-\frac n{(m+1)K^{m+1}}\gt0`$. The program `check_core.py` tests this version.

**Remark (sCore).** The proof uses the choice of $`R`$: the bound $`\sum_{r\in R}q_r\le s`$ holds for some $`R`$ of the given size, not for all. The axiom sCore quantifies over all $`R`$, and [PETW] shows that it can fail.

## 3. A polynomial-time guarantee for nonintegral entitlements

For $`\varepsilon\gt0`$, the rule $`\varepsilon`$-lsPAV of [PETW] returns outcomes at which no change in a single round increases PAV by more than $`\varepsilon`$. As stated there, such an outcome is found in polynomial time for $`\varepsilon=1/(2\ell^2)`$.

**Proposition 3.** Let $`\varepsilon\le1/\ell^2`$. If no change in a single round increases PAV by more than $`\varepsilon`$, then the outcome satisfies the Core condition for every pair $`(S,T)`$ for which $`|T||S|/n`$ is not an integer. In particular this holds if no change increases PAV by $`\varepsilon`$ or more.

*Proof.* By (2) with $`\Delta\le\varepsilon`$, the last sum in (3) is replaced by $`\sum_{r\in R}(q_r+\varepsilon)`$. If $`(S,T)`$ is a violation, averaging gives $`s\le kn/t+k\varepsilon`$. If $`ts/n`$ is not an integer, then $`k\le(ts-1)/n`$, so $`kn/t\le s-1/t`$. Moreover $`k\lt ts/n\le t`$, so $`k\varepsilon\le(t-1)/\ell^2\lt1/t`$. So $`s\lt s`$, a contradiction. ∎

## 4. An algorithm for full Core

Start from any outcome and repeat, until neither step applies:

- (A) if a change in a single round increases PAV, make it;
- (B) otherwise, if a change in a single round leaves PAV unchanged and lowers $`\min_iu_i`$, make it.

Neither step applies if and only if the outcome is stable. That the final outcome provides Core is thus a consequence, for Core, of the local condition already used by Teh [T].

**Proposition 4.** The algorithm stops, at an outcome that provides Core. It makes at most $`(\ell+1)(nH_\ell L_\ell+1)`$ steps, where $`L_\ell=\mathrm{lcm}(1,\dots,\ell)`$.

*Proof.* PAV is a multiple of $`1/L_\ell`$ between 0 and $`nH_\ell`$ and never decreases, so there are at most $`nH_\ell L_\ell`$ steps (A). Each step (B) lowers the integer $`\min_iu_i\in[0,\ell]`$, so there are at most $`\ell`$ consecutive steps (B). If there are $`a`$ steps (A), there are at most $`a+1`$ blocks of steps (B), hence at most $`a+\ell(a+1)`$ steps in total. This gives the bound. The final outcome is stable, so Theorem 1 applies. ∎

One step takes polynomial time, and $`L_\ell=e^{O(\ell)}`$ by Chebyshev's bound. So the running time is $`e^{O(\ell)}`$ times a polynomial in the size of the election. It is polynomial for fixed $`\ell`$, and also if $`\ell=O(\log(n+|C|))`$. We do not know an algorithm that is polynomial in $`\ell`$ as well. The rule in [T] that subtracts a small multiple of $`\min_iu_i`$ from PAV runs in polynomial time and provides the axiom FJR+ of that paper. We could not extend its analysis to Core: a change in the case of equality can raise the least satisfaction, and the proof in [T] excludes this only for the groups that occur in FJR+.

## 5. PAV without a tie-break

**A small local optimum.** Let $`n=\ell=4`$, with the following candidates, given by their sets of supporters:

| round | candidates |
|---|---|
| 1 | {1}, {2,3} |
| 2 | {2}, {1,3} |
| 3 | {3}, {1,2} |
| 4 | {4}, {1,2}, {1,3}, {2,3} |

Let $`o`$ choose {1}, {2}, {3}, {4}. All $`u_i=1`$, and each change to another listed candidate gains $`\frac12+\frac12`$ and loses 1; a change to a candidate that nobody approves decreases PAV. So $`o`$ is a local optimum of PAV, but not a global one. The pair $`S=\lbrace1,2,3\rbrace`$, $`T=[4]`$ violates Core. Here $`|R|=3`$. For $`R=\lbrace1,2,3\rbrace`$ take {2,3}, {1,3}, {1,2}; if $`R`$ contains round 4 and misses round $`j`$, use in round 4 the pair that round $`j`$ would have supplied. Each member of $`S`$ gets 2. A smaller failure of a local optimum, with three voters and three rounds, is Example 5.1 of [T].

**Proposition 5.** There is an election with $`n=75`$ and $`\ell=15`$ in which some outcome maximises PAV over all outcomes and violates wCore.

*Proof.* The voters are $`S=\lbrace1,\dots,15\rbrace`$ and 60 others. The candidates are $`*`$ and all 10-element subsets $`V`$ of $`S`$. In round $`r`$, the candidate $`*`$ is approved by $`r\in S`$ and all 60 others; a set $`V`$ with $`r\notin V`$ is approved by its members; a set $`V`$ with $`r\in V`$ is approved by nobody. Let $`o`$ choose $`*`$ in every round. Then $`u_i=1`$ for $`i\in S`$, and $`u_i=15`$ for the others.

*Violation.* Take $`T=[15]`$. Then $`|T||S|/n=3`$. Let $`R=\lbrace r_1,r_2,r_3\rbrace`$. Partition $`S`$ into three 5-element sets $`P_1,P_2,P_3`$ with $`r_j\in P_j`$, and choose $`S\setminus P_j`$ in round $`r_j`$. Each voter of $`S`$ approves exactly 2 of these 3 choices. So every $`R`$ allows a deviation.

*Maximality.* Let $`o'`$ be an outcome that differs from $`o`$ in $`j\ge1`$ rounds. If it uses a candidate that nobody approves, replacing that candidate by $`*`$ increases PAV. So let $`o'`$ choose in each changed round $`r`$ a set $`V_r\not\ni r`$. The 60 others lose $`\lambda_j=60(H_{15}-H_{15-j})`$ in total.

- $`j=1`$: ten voters go from 1 to 2, voter $`r`$ goes from 1 to 0, and $`\lambda_1=4`$. The change is $`5-1-4=0`$.
- $`j=2`$, rounds $`r,r'`$: the two single changes contribute 0 each. The rest comes from voters affected twice. A member of $`V_r\cap V_{r'}`$ gains $`\frac13`$ instead of $`\frac12`$ for the second approval, which contributes $`-\frac16`$; there are at least $`10+10-15=5`$ of them. If $`r'\in V_r`$, voter $`r'`$ stays at 1 instead of the separate changes $`+\frac12-1`$, which contributes $`+\frac12`$; the same holds for $`r\in V_{r'}`$. Each of the 60 others contributes $`-(\frac1{14}-\frac1{15})=-\frac1{210}`$. The change is at most $`1-\frac56-\frac27=-\frac5{42}\lt0`$.
- $`j\ge3`$: the total satisfaction of $`S`$ is $`15-j+10j=15+9j`$. Let $`h`$ be the piecewise linear function with $`h(u)=H_u`$ at the integers. It is concave, so $`S`$ gains at most $`g_j=15\bigl(h(1+\frac{3j}5)-1\bigr)`$. For $`j=3`$ this is $`15(\frac12+\frac8{30})=11.5`$, while $`\lambda_3=4+\frac{60}{14}+\frac{60}{13}\gt12.9`$. For $`j\ge3`$ the slope of $`h`$ beyond $`2.8`$ is at most $`\frac13`$, so $`g_{j+1}-g_j\le15\cdot\frac35\cdot\frac13=3`$, while $`\lambda_{j+1}-\lambda_j=60/(15-j)\ge5`$. So the change is negative for all $`j\ge3`$. ∎

By Theorem 1, this election also has a PAV maximiser that provides Core. The reviewer found another example independently, with $`n=108`$ and $`\ell=18`$ (ANS-763, Section 6).

## 6. How far the proof extends

- **Candidates that depend on the round.** If $`o_r`$ and $`o'_r`$ must lie in a non-empty finite set $`C_r`$, all statements of Sections 1 to 4 and their proofs hold unchanged (for Theorem 1 this is also in ANS-763, Section 2). For the rule in [T], this extension is in Section 5.2 there. The model of [PETW] already covers approvals that depend on the round.
- **Voters with weights.** Let voter $`i`$ have weight $`w_i\gt0`$, and replace $`|S|/n`$ by $`w(S)/w(N)`$ in the definition of Core. Then Theorem 1 holds with $`\mathrm{PAV}(o)=\sum_iw_iH_{u_i}`$. The proof is the same, with the factor $`w_i`$ in every sum over voters, and with $`w(S)`$ and $`w(N)`$ in place of $`s`$ and $`n`$.
- **Utilities other than 0 and 1.** If voter $`i`$ has utility 0 or $`c_i\gt0`$ for each candidate in each round, with $`c_i`$ independent of the round, divide the utilities of voter $`i`$ by $`c_i`$. This does not change any comparison, and Theorem 1 applies. For general additive utilities the statement is false:

**Proposition 6.** With additive utilities in $`\lbrace0,1,2\rbrace`$, there is an election with $`n=6`$ and $`\ell=3`$, the same utilities in all rounds, in which no outcome provides wCore.

*Proof.* Take two disjoint groups of three voters, each with its own three candidates $`a,b,c`$. In a group, the utilities of the three voters, in this order, are $`(2,0,1)`$ for candidate $`a`$, $`(1,2,0)`$ for $`b`$ and $`(0,1,2)`$ for $`c`$. All utilities for the candidates of the other group are 0. In any outcome, one of the groups gets at most one of its own candidates. If it gets one, two of its voters strictly prefer one round with another candidate: $`c`$ instead of $`a`$, $`a`$ instead of $`b`$, $`b`$ instead of $`c`$. If it gets none, two voters strictly prefer one round with $`a`$. These two voters form $`S`$ with $`\ell|S|/n=1`$, and the preferred candidate is available in every round. ∎

We have not examined utilities 0 or $`c_r`$ that depend on the round but not on the voter.

## 7. Lean and programs

The file [lean/TemporalCore.lean](lean/TemporalCore.lean) proves in Lean 4 with Mathlib: every stable outcome provides Core (`Stable.core`); among the outcomes that maximise PAV, each one with the smallest least satisfaction is stable (`stable_of_PAV_max`); some outcome that maximises PAV is stable (`exists_stable`) and provides Core (`exists_PAV_max_core`); the existence of outcomes that provide Core (`exists_core`) and wCore (`exists_wCore`). Voters and rounds are arbitrary finite types there, and $`S`$ is non-empty. Codex compared these statements with the definitions and found them adequate for non-empty groups ([ANS-801](../../reviews/ANS-801-codex-tcore-lean.md)); that reviewer did not run Lean and saw the file before `stable_of_PAV_max` was added; the other statements and proofs are unchanged. The version with the objective $`G`$ (the second remark in Section 2) is not in this file. Proposition 3, the algorithm and its step bound, and Sections 5 and 6 are not in Lean.

`check_core.py` has two checkers written from the definition. One follows the quantifiers literally; the other computes the reachable satisfaction vectors. On 1500 random elections ($`n\le5`$, $`\ell\le4`$) they agree on random outcomes. They report no violation at the outcomes that are locally optimal for $`(\mathrm{PAV},G)`$, and none of the kind in Proposition 3. Controls that must fail do fail: random outcomes violate Core and wCore, some locally optimal outcomes violate sCore, and the small example of Section 5 violates Core and survives if the tie-break is removed or reversed.

`check_more.py` runs the algorithm of Section 4 on 600 random elections and checks Core and the bound on the steps. On 150 further random elections ($`n,\ell\le4`$) it checks Core at every stable outcome. It computes the numbers in the proof of Proposition 5 and checks all 455 sets $`R`$; as a control, the same construction with $`\ell=12`$, $`n=48`$ is not PAV-optimal. It checks all 216 outcomes for Proposition 6; as a control, with the utilities cut to 0 and 1 some outcome provides wCore. All arithmetic is exact.

## 8. Related work and extent of the search

- **[PETW]** introduced the axioms, proved that sCore can fail and that EJR+ and FJR are satisfiable, and stated the question.
- **[T]** is the closest earlier result. Proposition 5.4 there: if (P1) and (P2) hold, then for every non-empty $`S\subseteq N`$ some voter in $`S`$ has satisfaction at least $`\lfloor\frac1n\sum_rh_r(S)\rfloor`$, where $`h_r(S)`$ is the largest number of voters of $`S`$ who approve a common candidate in round $`r`$ (condition (2) of [T]); and such outcomes exist. The proof of Theorem 1 has the same first step, the same consequences of equality, and the same use of a voter with least satisfaction. It differs in the comparison: for Core, the deviations depend on $`R`$, and one averages over all $`R`$. Condition (2) alone does not imply Core: ANS-763, Section 8, gives an outcome for two voters and two rounds that satisfies (2) and violates Core. The paper does not mention Core or wCore; it names an adaptation of "core+" to temporal voting as future work.
- **[BGP]** proved that the core of approval-based committee elections is never empty, through a stronger notion, core+, and with non-uniform payments. Their statement has no constraint of one candidate per round, so it does not give outcomes of a temporal election. The view of PAV as uniform payments $`1/(u_i+1)`$, which is behind (2) and (3), is in their Section 4. What the temporal setting allows is a separate quota $`q_r`$ for each round.
- **[BGPSW]** proved, for elections in which a party can receive any number of seats, that PAV satisfies the core and that a core outcome can be computed in polynomial time. If every voter has the same ballot in all rounds, the existence of Core outcomes follows from this (ANS-763, Section 8). We did not open the paper.
- **[MPS]** study proportionality under general constraints, including one choice per group of candidates, and define variants of the core. The reviewer located no theorem there that implies the existence result; we did not open the paper.
- The example in Proposition 6 combines two cyclic preference profiles. Examples of this kind are standard for additive utilities; we did not trace the first source.

The citation lists could not be checked in OpenAlex (daily limit). We read the titles in the Semantic Scholar lists of [PETW] (21 entries) and [BGP] (13 entries) on 2026-12-26. On the same day we searched arXiv, DataCite, Crossref, GitHub and the web. We searched the TeX sources of 19 related papers for relevant words and did not read them in full; of [T] we then read the sections on the axiom and on computation. The reviewers searched separately (ANS-763, Sections 8 and 9; ANS-801). We found no answer to the question. "Not found" means only that.

**Open here:** an algorithm for Core that is polynomial also in $`\ell`$.

## 9. Review and changes

[ANS-763](../../reviews/ANS-763-codex-temporal-core.md) reviewed a working note, which is not included; its line numbers refer to that note. In the note, Theorem 1 was stated for the local optima of $`(\mathrm{PAV},G)`$. Verdict: the theorem, Corollary 2 and Proposition 3 correct and proved. The review also proves that stable outcomes provide Core, which is now Theorem 1. The reviewer's programs found no violation at 97264 local optima of $`(\mathrm{PAV},G)`$ in 78800 small elections.

Changes because of the review: the statement and the proof of Theorem 1; the relation to [T], [BGPSW] and [MPS]; Proposition 3 for the stopping rule of [PETW], which allows a gain equal to $`\varepsilon`$, with the reviewer's proof; the wording of the first example in Section 5; the remark on the empty $`S`$.

[ANS-814](../../reviews/ANS-814-codex-tcore-confirm.md) reviewed a draft of this text, which is not included, for Proposition 4, Propositions 5 and 6, the case of weights and the comparison with [T]. Verdict: all correct. Its line numbers refer to the draft. In the draft, Theorem 1 was still stated with $`G`$, and the proof of Theorem 1 with (P1) and (P2) was the proof of Proposition 4. After that review, Theorem 1 was restated, so the case of weights now uses the least satisfaction instead of $`G`$; the equality consequences (E1) and (E2) with weights are those checked in the review. The count in the proof of Proposition 4 and some wording follow the review.

[ANS-801](../../reviews/ANS-801-codex-tcore-lean.md) reviewed the statements of the Lean file. In the copies of the reviews, only local file paths were shortened.

## References

- [PETW] B. Phillips, E. Elkind, N. Teh, T. Wąs, Strengthening proportionality in temporal voting, arXiv:2505.22513v1 (2025).
- [BGP] P. Becker, M. Greger, D. Peters, Existence of the core in approval-based committee elections, arXiv:2609.11912v2 (2026).
- [BGPSW] M. Brill, P. Gölz, D. Peters, U. Schmidt-Kraepelin, K. Wilker, Approval-based apportionment, *Math. Program.*, doi:10.1007/s10107-022-01852-1.
- [T] N. Teh, Full justified representation in temporal voting: efficient computation and verification, arXiv:2609.35826 (2026).
- [MPS] T. Masařík, G. Pierczyński, P. Skowron, A generalised theory of proportionality in collective decision making, arXiv:2307.06077v2.
