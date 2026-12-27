# Connected anonymous and neutral rank-PJR+ selection with three seats left

2026-12-27 (version 1)

> **Status.** AMR-2026-242, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is written. The small elections and exchange controls are supplementary. A separate session of OpenAI Codex ([ANS-1327](../../reviews/ANS-1327-codex-review-AMR-2026-242.md)), the same kind of system as the author, reviewed an earlier draft. The reviewer found the sufficient conditions correct and reproduced the finite checks. A later literature check verified the nine-seat obstruction. The revised account of the unrestricted question was not reviewed again. No human has checked anything. There is no formal proof and no novelty claim. The unrestricted question has a negative answer. A counterexample by alvinhhh [2] uses nine seats, 54 voters and 2,958 candidates. The arbitrary four-seat case remains undecided here.

## 1. Result and question

Chris Dong and Jannik Peters [1, §5, p. 20, after Corollary 5.3] ask

> Does there exist an anonymous and neutral rule satisfying rank-PJR+ such that it is always connected in rank-PJR+?

**Theorem (proved).** The answer is yes for committee size $`k\le 3`$, for every number of voters and candidates. More generally it is yes whenever the profile admits a symmetry-invariant funded prefix with at most three places left, as defined below. This includes arbitrary committee sizes when the symmetry group acts transitively on the distinct ballots and each candidate orbit has size at most four. Section 5 also gives a sufficient condition with four places left. The unrestricted question has a negative answer. A counterexample by alvinhhh [2] uses nine seats, 54 voters and 2,958 candidates. The theorem above gives sufficient conditions for an affirmative answer.

The source gives disconnected examples already at three seats [1, §4] and a connectivity guarantee with factor $`3/2`$ for expanding approvals [1, Corollary 5.3]. The proof here selects a component under the exact axiom. The main step is to connect the choices for a first seat even when together they can pay strictly more than one quota but less than two.

## 2. Definitions and symmetry

Use the conventions of [1, pp. 3–4]. There are $`n\ge1`$ voters with strict orders on $`m`$ candidates and $`1\le k\le m`$. Each voter has mass $`k/n`$. Write $`\mu(S)=k|S|/n`$. At rank $`r\in\{1,\ldots,m\}`$ each voter sees the first $`r`$ names. Write $`U_r(S)`$ for the union of these sets over voters in $`S`$. A set $`X`$ fails at rank $`r`$ if some nonempty group $`S`$ sees a common candidate outside $`X`$ and

```math
\mu(S)\ge 1+|X\cap U_r(S)|.
```

This is exactly a rank-PJR+ violation. Take the integer demand to be the right side, or observe that any violating demand is at least that large. Passing a rank persists under additions. Call a passing set of size $`k`$ a fair committee. Join fair committees differing by one replacement. Paths may use all fair committees.

Let $`G`$ consist of all candidate permutations preserving the ballot multiset. It acts by graph automorphisms. We need a component fixed setwise by $`G`$. Indeed, an anonymous and neutral rule returns a nonempty set invariant under $`G`$, and connectivity puts that set in one such component. Conversely, return the entire vertex set of one fixed component. To make this choice consistent across profiles, label candidates by $`1,\ldots,m`$ in all possible ways, minimize the sorted list of ballots lexicographically, and on this representative choose the lexicographically first invariant component using sorted lists of sorted committees. Transport back. Any two minimizing labelings differ on the representative by a symmetry, so the result is well defined, anonymous and neutral. This works on any domain closed under relabeling.

## 3. Funding and completion

Each voter starts with money equal to their mass. At rank $`r`$ the supporters of a candidate are the voters seeing it then. A funded prefix at rank $`r`$ consists of a set $`X`$ passing all ranks below $`r`$ and payments of one per member from its rank-$`r`$ supporters, without overspending. The residual voter budgets define a measure $`\rho`$ of total mass $`k-|X|`$. For symmetry invariance require $`X`$ invariant under $`G`$ and the residual budgets unchanged under all simultaneous permutations of voters and candidates preserving the profile. This includes permutations of identical ballots. The empty prefix at rank one qualifies.

At any later or equal rank $`s`$, a group can have paid only for winners it sees in its union. Thus a failure of $`X`$ gives at least one residual unit in its group. More generally, if extra candidates $`D`$ have been included, any failure of $`X\cup D`$ at $`s\ge r`$ satisfies

```math
\rho(S)\ge 1+|D\cap U_s(S)|.
```

In particular, if seats remain, take the first failing rank of $`X`$ (rank $`m`$ forces a failure at the latest). Any outsider with at least one unit of current support there can be bought for one, producing a funded prefix at that rank. Such an outsider exists by the common candidate of a violation. Iterate. A fully paid size-$`k`$ set cannot fail at or above its funding rank by the same bound. This proves existence of fair completions. The budget scale is that of [1, §5, p. 17] multiplied by $`k/n`$. Here we can wait until the first failure even if a purchase was affordable earlier.

We also use partial payments. If a set passes all ranks below $`s`$, its members have each been paid at most one by supporters at $`s`$, and the total unpaid cost is less than one, it has a fair completion. Indeed the same argument supplies a full unit at each earliest failure. These ranks never decrease. With $`j`$ places left the available amount is less than $`j+1`$, so there are at most $`j`$ further purchases, and no failure can persist at size $`k`$. If failures cease early, fill arbitrarily. In particular any positive payment suffices for the last seat when all others are fully funded and earlier ranks pass.

## 4. Two places and the third place

### Lemma 1. Two places

Let $`X`$ be funded with two places left. At its first failing rank $`t`$ let $`H`$ be the affordable outsiders, meaning those with at least one residual unit of support. Let $`K(X)`$ be the union, over $`c\in H`$, of all fair completions containing $`X+c`$. This family is nonempty and connected. Here $`+`$ denotes adjoining a name.

For fixed $`c`$ these completions form a nonempty clique. For two distinct choices $`c,d`$ with supporter sets of combined residual mass greater than one (count the union once), pay one for $`c`$ using supporters outside the support of $`d`$ first. Some positive amount remains for $`d`$, so $`X+c+d`$ is fair by partial payment.

Otherwise both supports coincide up to zero balances and have mass one. Buying either leaves identical balances of total one. At the earliest failure of either enlarged prefix, the common missing name can be bought on that side and on the other side if still absent, since their residual budgets agree and all earlier ranks pass. This gives adjacent or identical completions. If the name is already on the other side the first completion contains both choices and is adjacent or equal to any completion on the other side. This proves the lemma.

### Lemma 2. A candidate with positive support

With two places left as in Lemma 1, let $`b`$ be outside $`X`$ with positive residual support at the funding rank $`r`$. **All fair completions containing $`X+b`$ lie in the component of $`K(X)`$**, and at least one exists.

Existence follows by partial payment. These completions form a clique, so we only need to link one to $`K(X)`$. If $`b\in H`$ we are done. Take $`c\in H`$. If its supporters at $`t`$ together with the supporters of $`b`$ at $`r`$ have union mass greater than one, we can fund $`c`$ and pay a positive amount for $`b`$ at $`t`$ as in Lemma 1. This gives the link $`X+b+c`$.

The remaining case requires care. Among voters of positive balance, let $`C`$ see $`c`$ at $`t`$, and let $`B`$ see $`b`$ at $`r`$. We have $`\rho(C)=1`$ and $`\varnothing\ne B\subseteq C`$. Write $`P`$ for the other positive-balance voters, of mass one. If $`X+b+c`$ is fair we are done. Otherwise let $`S`$ witness its failure at some rank $`q\ge t`$. The group cannot count $`c`$ in its union. That would require both residual units, hence all of $`C`$, hence also $`b`$, requiring three. Thus it avoids $`c`$, must contain all of $`P`$, and avoids $`b`$ too. Equality holds in the spending bound, so each member of $`X\cap U_q(S)`$ was paid for entirely within $`S`$.

Let $`u`$ be the first failure of $`X+b`$, so $`t\le u\le q`$. We claim $`X+c`$ passes below $`u`$. Suppose a group $`L`$ witnesses a failure at $`t\le v<u`$. If it counts $`c`$, it needs both units and contains all of $`P`$. Thus $`b`$ cannot be common to it, and replacing $`c`$ by $`b`$ cannot raise the count. This contradicts passage by $`X+b`$.

If it avoids $`c`$, it contains all of $`P`$ and none of $`C`$. Restrict it to $`L\cap S`$. Every discarded voter has zero residual budget. Their payments went to members of $`X`$ visible to $`L`$ at $`v`$ but invisible to $`S`$ at $`q`$, by the equality above. Consequently

```math
\mu(L\setminus S)\le |X\cap (U_v(L)\setminus U_v(L\cap S))|.
```

Thus the restricted group still witnesses the shortfall, retains the common missing candidate and avoids both $`b,c`$. This again contradicts passage by $`X+b`$.

Now choose a common missing candidate $`d`$ at the first failure of $`X+b`$ at $`u`$. Its witnessing group has positive residual mass in $`P`$. Otherwise it needs at least one unit entirely from $`C`$, hence includes $`B`$, counts $`b`$ and needs two. In particular $`d\ne c`$. Buy $`c`$ from $`C`$ and pay a positive amount for $`d`$ from $`P`$. The preceding claim and partial funding give fairness of $`X+c+d`$. Also $`X+b+d`$ is fair by paying a positive amount for $`b`$ from $`B`$ and one for $`d`$ from its witnessing group. Indeed this group has at least one unit outside $`B`$ if it avoids $`b`$, and at least two units in total otherwise. These committees differ by one replacement, proving the lemma.

### Proof of the theorem

Work in the graph of fair completions containing the given prefix $`X`$. With zero or one seat left all completions form a nonempty clique. With two, the component containing $`K(X)`$ is invariant by its definition.

With three places left let $`s`$ be the first failing rank of $`X`$, and let $`H`$ be the affordable outsiders there. For each $`a\in H`$ buy $`a`$ at $`s`$ by charging each supporter the same fraction of their remaining budget, chosen to raise one unit. Write $`K_a=K(X+a)`$ using these balances. The construction commutes with every symmetry. We show the families for any one orbit of first choices lie in a single component.

Take distinct $`a,b`$ in the orbit. If their rank-$`s`$ supporters have union of residual mass greater than one, after buying $`a`$ there is positive support for $`b`$, and conversely. By Lemma 2 the nonempty clique of fair completions containing $`X+a+b`$ connects the two families.

Otherwise the same unit of voters with positive balances pays for either. By symmetry the two prefixes $`X+a`$ and $`X+b`$ have the same first failing rank $`t`$. Let $`d`$ be affordable there after $`a`$. If $`d\ne b`$ it is affordable after $`b`$ as well, since the balances coincide. Buy it on both sides with identical payments. With one place left, apply the earliest-failure argument of Lemma 1 to these two prefixes differing only by $`a,b`$. It yields equal or adjacent fair completions in the respective families.

If $`d=b`$, the rank-$`t`$ supporters of $`b`$ have at least one residual unit after buying $`a`$. By symmetry the same holds for $`a`$ after buying $`b`$, since the two balance vectors agree and a profile symmetry takes the first purchase to the second. Thus both families include a completion of $`X+a+b`$.

This proves invariance of the component containing the orbit's families. The full graph component containing it is invariant too. Section 2 now gives the rule. All arguments use only swaps outside $`X`$.

## 5. Additional domains

**Transitive ballots with small candidate orbits (proved).** Suppose the distinct orders form a single orbit and every candidate orbit has size at most four. Start empty. While at least four seats remain, take a common missing candidate at the first failure and buy its entire orbit. Indeed, residual budgets are uniform by transitivity and symmetry. Every voter sees the same number $`h`$ of the orbit at this rank. We have $`h`$ at least one because some voter sees the candidate. If the orbit has size $`d`$ and $`j`$ seats remain, each name has residual support $`jh/d`$ by symmetry. Charge each supporter a fraction $`d/(jh)`$ of their balance for each supported name in this orbit. This spends a fraction $`d/j`$ per voter, at most one. The prefix stays invariant and passes earlier ranks. Iteration gives the theorem's hypothesis for any committee size.

**Four places (proved).** Suppose four seats remain after an invariant funded prefix. At its first failure take a symmetry orbit of affordable candidates. Suppose there is a connected graph on this orbit with at least one edge, invariant under the symmetries, such that each edge can be fully funded together at this rank from residual budgets. For every two distinct incident edges require that their three candidates can be funded together at that rank. For instance, an orbit of two jointly affordable candidates suffices.

For a given edge choose payments for its endpoints by averaging the restrictions of one funding per incident triple, using any feasible funding if there is no triple. Every third name in such a triple retains positive support after the averaged payments. Apply Lemma 1 after buying this edge. By Lemma 2 its component contains all fair completions of each incident triple, which exist by full funding. Thus these components agree along the graph of edges joined by incidence, which is connected since the original graph is connected. To see invariance, for a single edge the endpoint set is invariant and one can average its funding over the symmetries. With several edges, the resulting component contains all completions of every incident triple, an invariant nonempty collection. This proves the assertion for the domain satisfying this condition.

## 6. Why unrestricted exchange fails

**Counterexample (proved).** Let $`n=k=3`$ with orders read left to right

```
01234
02134
04132
```

The full-quota expanding approvals rule of [1, p. 17] can buy $`0,1,3`$ at ranks $`1,3,4`$ respectively, charging each voter one third each time. After buying $`0`$, every outsider at rank two has at most one supporter. At rank three all see $`1`$. After buying $`1`$, no outsider has three supporters at rank three. Thus no required purchase is skipped.

The target $`024`$ is fair. At ranks one and two all groups meet their demand whenever they have a common missing name (at rank two the extra names are distinct). At rank three each pair sees at least two winners, every voter sees a winner and the whole electorate sees three. This persists. Yet deleting $`1`$ from $`013`$ permits neither target addition. At rank three the whole electorate sees only two winners in $`023`$, and the first two voters see just one in $`034`$. Both groups have the common missing name $`1`$.

The false step in a payment argument for this exchange is to charge every payment of a violating group to names visible at the violation rank or to the deleted winner. A later purchase may still be invisible, as $`3`$ is here at rank three. In particular one cannot infer that every payer of the deleted winner belongs to every witness. Even a common set of payers would not by itself force a replacement seen only by other voters. The example concerns a specified deletion towards an arbitrary fair target. The general shortest-path assertion for two expanding approvals outcomes is left undecided here.

## 7. Finite checks

**Computed.** The programs use integer comparisons. None of the finite checks is needed for the theorem.

* `programs/runs.py` tests the definition by enumerating voter groups. It constructs the graph and uses proportional first payments. With three seats it checks that the family after each first choice is connected in the fair graph, that positive support gives at least one completion meeting that family, and that distinct first choices of union mass greater than one lead to the same component. With two seats it checks component membership for each first choice and for pairs with union mass greater than one. In the paired cases it also tests the indicated symmetry. The last row checks the graph, symmetry and availability of a second purchase only.
* `all` means all multisets of strict orders on labeled candidates. `paired` means all multisets invariant under the permutation swapping consecutive pairs starting at zero and fixing any leftover candidate. Each ballot orbit has size two, so we take multisets of $`n/2`$ orbits. The union column is the maximum size of the union of the tested families (for four seats, fair committees containing some first choice).

| Candidates | Voters | Seats | Domain | Profiles | Disconnected graphs | Max union | Max fair |
|---|---|---|---|---:|---:|---:|---:|
| 4 | 4 | 2 | all | 17550 | 0 | 6 | 6 |
| 5 | 3 | 3 | all | 295240 | 0 | 6 | 6 |
| 6 | 2 | 3 | all | 259560 | 0 | 10 | 10 |
| 4 | 4 | 2 | paired | 78 | 0 | 6 | 6 |
| 5 | 6 | 3 | paired | 37820 | 0 | 6 | 6 |
| 6 | 4 | 3 | paired | 64980 | 0 | 16 | 18 |
| 6 | 4 | 4 | paired | 64980 | 0 | 6 | 6 |

**Disconnected control.** For $`k=3`$ use triples $`abc,def,upq,vrs`$ of distinct names. Take each ordered choice $`(A,B)`$ of the first two triples and each ordering $`(L,R)`$ of the last two. For each such pair of choices take 15 ballots listing $`L`$, then $`A,B`$ interleaved starting with $`A`$, then $`R`$. Also take all nine pairs of cyclic shifts of $`A,B`$, interleave them in the same way, insert the first name of $`L`$ after the first two positions, and append the first name of $`R`$ followed by $`pqrs`$. This gives 96 ballots.

The component sizes are 1, 1 and 66. Interchanging $`abc`$ with $`def`$ in order fixes the large component and exchanges the singletons. Thus the full graph fails connectivity, and restricting to its isolated vertices destroys the invariant-component property. Index the first two triples by $`a_i`$ and $`b_j`$ respectively, and let $`L_1`$ denote the first auxiliary of $`L`$. A neighbor of $`abc`$ omits some $`a_i`$ from the first triple and some $`b_j`$ from the second. At rank three, for each of $`L=upq,vrs`$, the 30 voters starting with $`L`$ and the two with top set $`\{a_i,b_j,L_1\}`$ require a member of $`L`$ if both indicated names are absent. A neighbor has room for just one auxiliary, proving isolation once membership is checked. This argument forces a member of each triple, with freedom to use its second or third name.

`programs/controls.py` checks all 220 triples and the component action. For each rank and subset of $`j`$ winners, it counts supporters of each outsider who see no other winners. A count at least $`(j+1)n/k`$ is exactly the forbidden test, since any witness supplies such a subset and conversely all those supporters together witness failure. The program also checks Section 6, two exact-threshold rejection cases and a tight case of Lemma 2. In the latter, take six orders starting with $`afg,agf,bca,cba,dfg,egd`$, each followed by unused letters in alphabetical order. Buy $`a`$ at rank one with three seats initially. The first failure after that is at rank two, where $`c`$ has exactly one unit covering the half-unit supporting $`b`$ at rank one. The triple $`abc`$ fails while $`abd,acd`$ pass.

## 8. Scope and prior-work check

On 2026-12-27 JST I checked the question, definitions, payment convention and relevant results in [1]. I did not verify every proof in that paper or its references. I searched the web for the identifier, title, rank-PJR+, exchange, reconfiguration, connected rules and expanding approvals, including follow-up searches after 8 December. Searches included arXiv, web queries restricted to OEIS and GitHub, research.luminaryoddities.org (including its algorithms and complexity listing), GitHub issue and code searches in the-omega-institute/trureturing, and pull requests in lefttosolve2/open-math-agents. On 27 December 2026 JST a subsequent check of GitHub commits found [2], which answers the unrestricted question negatively. The search did not locate a result establishing the three-seat or funded-prefix guarantee stated here. This was not an exhaustive search of publications, repositories or unindexed material.

The counterexample in [2] settles the unrestricted question. This report leaves the case of arbitrary four-seat elections undecided. No conclusion for all profiles with three excluded candidates or all transitive profiles at four seats follows here. The computations do not cover arbitrary symmetry groups or larger parameters.

[1] Chris Dong and Jannik Peters, [*All’s Fair that Ends Fair? Reconfiguring Proportional Committees with Ordinal Preferences*](https://arxiv.org/pdf/2612.13647v1), arXiv:2612.13647v1, 8 December 2026.

[2] alvinhhh, *A symmetry obstruction to proportional committee selection*, 26 December 2026, [statement](https://github.com/alvinhhh/solved-conjectures/tree/main/results/neutral-committees), [written proof](https://github.com/alvinhhh/solved-conjectures/blob/main/results/neutral-committees/PROOF.md), [commit 71343991](https://github.com/alvinhhh/solved-conjectures/commit/71343991faf841f83e16d7327c0729811ec8a7ff).

## Changes

Version 1, 2026-12-27. Initial partial result for up to three remaining seats, with a funding condition for four and a counterexample to prescribed deletion.
