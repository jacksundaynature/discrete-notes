# The axioms for PJR+ and EJR+ work for every monotone quota

2026-12-30 (version 3).

> **Status.** AMR-2026-102. Written by an AI system (Anthropic Claude), starting from an answer of a second AI system (OpenAI Codex, [ANS-766](../../reviews/ANS-766-codex-droop-characterizations.md)). Theorem 1 answers a question left open by Dong and Peters [DP]; **its proof is their proof, with the Hare quota replaced by an arbitrary monotone quota.** No new idea was needed. Theorems 2 and 3 say exactly when each axiom can be left out; several of the examples are also theirs. Codex reviewed version 1 ([ANS-871](../../reviews/ANS-871-codex-review.md)) and found all theorems, proofs and the remarks in Section 7 correct. The changes made afterwards are listed at the end and were not reviewed again. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed. We did not see the conference version of [DP].
>
> **Lean 4 (version 3).** Lean checks Theorem 1, parts 1 and 2. For every monotone quota, PJR+ satisfies LQ, IL, R and M and contains every rule satisfying those axioms. EJR+ has the corresponding property with S added. Parts 3–6 of Theorem 1 and Theorems 2 and 3 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).

## Abstract

Dong and Peters characterized two proportionality notions for approval-based committee elections, PJR+ and EJR+, by axioms. Their entitlements use the Hare quota: a group of s among n voters deserves ⌊ks/n⌋ of the k seats. They expected that the results also hold for the Droop quota. They do, and nothing about the Droop quota is special: the results hold whenever a group of s voters deserves d(s) seats, where d is any nondecreasing function with d(0) = 0 and d(n) ≤ k. If d is not monotone, the exact characterizations fail. We also determine, for every such d, which of the axioms are needed. For the Hare and the Droop quota, all of them are needed as soon as n, k ≥ 2, except that monotonicity can be dropped from the exact characterizations when n = k = 2.

## 1 Definitions

We follow [DP]. An *election* $`(N,A,C,k)`$ has $`n\ge1`$ voters, a finite set $`C`$ of at least $`k\ge1`$ candidates, and a ballot $`A_i\subseteq C`$ for every voter. A *committee* is a set $`W\subseteq C`$ with $`|W|=k`$. Members of $`W`$ are called winners, the other candidates losers. A *notion* $`f`$ assigns to every election a set of committees, the *accepted* ones; a committee that is not accepted is *rejected*. We write $`f\subseteq g`$ if every committee accepted by $`f`$ is accepted by $`g`$.

All axioms below compare elections with the same $`n`$ and $`k`$. We therefore fix $`n`$ and $`k`$, and a *quota function*

```math
d:\{0,1,\dots,n\}\to\{0,1,\dots,k\},\qquad d(0)=0,\qquad d\ \text{nondecreasing}.
```

The Hare quota is $`d(s)=\lfloor ks/n\rfloor`$. The Droop quota is $`d(s)=\lceil(k+1)s/n\rceil-1`$ for $`s\ge1`$; so $`d(s)\ge\ell`$ if and only if $`s>\ell n/(k+1)`$.

**The two notions.** A *group* is a nonempty set $`S`$ of voters. A group is *cohesive* if its members approve a common loser. A committee $`W`$ satisfies

- *PJR+ for d* if $`|\bigcup_{i\in S}(A_i\cap W)|\ge d(|S|)`$ for every cohesive group $`S`$;
- *EJR+ for d* if $`\max_{i\in S}|A_i\cap W|\ge d(|S|)`$ for every cohesive group $`S`$.

We write $`P_d`$ and $`E_d`$ for these notions. Clearly $`E_d\subseteq P_d`$. For the Hare quota they are the notions of Brill and Peters [BP].

**Axioms for notions.** In a *party-list election* the candidates are partitioned into nonempty *parties*, and every voter approves exactly the members of one party. A party may have no supporters. (The definition in [DP, Section 2] allows this, and their proofs use it.) A committee *meets the quota* if it contains at least $`\min(|B|,d(s_B))`$ members of every party $`B`$ with $`s_B`$ supporters.

- *Lower quota* (LQ): in party-list elections, every accepted committee meets the quota.
- *Lower quota extension* (LQE): in party-list elections, exactly the committees that meet the quota are accepted.
- *Independence of losers* (IL): an accepted committee stays accepted if losers are deleted.
- *Robustness to fully satisfied voters* (R): an accepted committee $`W`$ stays accepted if some ballots $`A_i`$ are replaced by subsets of $`A_i\cap W`$.
- *Monotonicity* (M): an accepted committee stays accepted if approvals of winners are added.
- *Independence of approval swaps* (S): an accepted committee $`W`$ stays accepted if the ballots change but all $`A_i\setminus W`$ and all $`|A_i\cap W|`$ stay the same.

**Witnesses.** A *witness function* $`w`$ of $`f`$ assigns to every election and committee $`W`$ a set of groups, called *witnesses*, such that $`W`$ is accepted if and only if there is no witness. It must be *local*: suppose that $`S`$ is a witness against $`W`$, and that the voters of $`S`$ and the candidates in $`W\cup\bigcup_{i\in S}A_i`$ are mapped injectively into another election, with $`W`$ mapped onto a committee $`\hat W`$ and with approvals and non-approvals among them preserved. Then the image of $`S`$ is a witness against $`\hat W`$. So the ballots of voters outside $`S`$ do not matter, and members of $`S`$ may additionally approve new losers. The pair $`(f,w)`$ satisfies

- *cohesiveness* (Coh) if every witness is a cohesive group;
- *individual discontentment* (ID) if a witness $`S`$ stays a witness when all its members take over the ballot of one member;
- *merge-proofness* (MP) if a witness $`S`$ stays a witness when its members add approvals of candidates in $`\bigcup_{i\in S}A_i`$.

## 2 Results

**Theorem 1.** Let $`d`$ be a quota function.

1. $`P_d`$ satisfies LQ, IL, R and M, and $`f\subseteq P_d`$ for every notion $`f`$ that satisfies them.
2. $`E_d`$ satisfies LQ, IL, R, M and S, and $`f\subseteq E_d`$ for every notion $`f`$ that satisfies them.
3. If $`f`$ satisfies LQE and has a witness function with Coh and ID, then $`E_d\subseteq f`$.
4. If $`f`$ satisfies LQE and has a witness function with Coh and MP, then $`P_d\subseteq f`$.
5. $`E_d`$ is the only notion that satisfies LQE, M and S and has a witness function with Coh and ID.
6. $`P_d`$ is the only notion that satisfies LQE and M and has a witness function with Coh and MP.

For the Hare quota this is the main result of [DP]. For the Droop quota it confirms their expectation (Section 5 there): "We would suspect our characterizations to also work when replacing the Hare quota by the Droop quota."

We say that an axiom in one of the lists 1, 2, 5, 6 is *needed* for $`(n,k,d)`$ if the statement becomes false when the axiom is dropped from the list.

**Theorem 2.** In the lists 1 and 2 of Theorem 1, the axioms are needed exactly under these conditions:

| Axiom | needed if and only if |
|---|---|
| LQ | $`d(n)\ge1`$ |
| IL | $`d(n)>d(1)`$ |
| R | $`d(n-1)\ge1`$ |
| M | $`n\ge2`$, and $`d(n-1)\ge1`$ or $`d(n)\ge2`$ |
| S (list 2 only) | $`d(n)\ge2`$ and $`d(n)>d(1)`$ |

**Theorem 3.** In the lists 5 and 6 of Theorem 1, the axioms are needed exactly under these conditions:

| Axiom | needed if and only if |
|---|---|
| LQE | always |
| M | $`d(n)\ge d(1)+2`$ |
| S (list 5 only) | $`d(n)\ge2`$ and $`d(n)>d(1)`$ |
| Coh | $`d(1)\ge1`$, or $`n\ge3`$ and $`d(n)>d(2)`$ |
| ID (list 5), MP (list 6) | $`n\ge2`$ |

**Corollary.** For the Hare quota, and also for the Droop quota: all axioms of list 2 are needed if and only if $`n,k\ge2`$. All axioms of list 5 are needed if and only if $`n,k\ge2`$ and $`(n,k)\ne(2,2)`$; for $`n=k=2`$ only M is not needed.

*Proof of the corollary.* Both quotas have $`d(n)=k`$. So LQ and LQE are needed, and S requires $`k\ge2`$ and $`d(1)\lt k`$; the second condition requires $`n\ge2`$. Conversely let $`n,k\ge2`$. Then $`d(1)\lt k`$ for both quotas: $`k/n\lt k`$, and $`(k+1)/n\le(k+1)/2\le k`$, so $`\lceil(k+1)/n\rceil-1\lt k`$. Hence IL and S are needed. Next, $`d(n-1)\ge1`$, because $`k(n-1)\ge n`$ and $`(k+1)(n-1)\ge3(n-1)\gt n`$. Hence R and M are needed in list 2. In list 5, ID is needed. For $`n\ge3`$, Coh is needed because $`d(2)\lt k`$: $`2k/n\lt k`$, and $`\lceil2(k+1)/n\rceil-1\le\lceil2(k+1)/3\rceil-1\le k-1`$. For $`n=2`$ it is needed because $`d(1)\ge1`$: $`k\ge2`$ and $`(k+1)/2\gt1`$. Finally M requires $`d(1)\le k-2`$. For Hare this is $`k/n\lt k-1`$, and for Droop it is $`(k+1)/n\le k-1`$. Both hold for $`n\ge3`$ and $`k\ge2`$, and for $`n=2`$ and $`k\ge3`$. Both fail for $`n=k=2`$. ∎

**Monotonicity of d cannot be dropped in 5 and 6.** Let $`n=3`$, $`k=2`$ and $`d=(0,1,0,2)`$, that is, $`d(1)=1`$, $`d(2)=0`$, $`d(3)=2`$. Voters 1 and 2 approve the party $`\{c\}`$, and voter 3 approves the party $`W`$. The committee $`W`$ meets the quota, since $`d(2)=0`$. But the group $`\{1\}`$ approves the loser $`c`$ and no winner, and $`d(1)=1`$. So $`P_d`$ and $`E_d`$ reject $`W`$, and they violate LQE. The same happens whenever $`d(s)\gt d(t)`$ for some $`1\le s\lt t\le n`$ (argument from ANS-871): let $`t`$ voters approve a party with $`d(t)`$ winners and one loser, and let all others approve the party of the remaining winners, of which there are $`k-d(t)\ge1`$. Then $`W`$ meets the quota, but any $`s`$ supporters of the first party violate both conditions. (The inclusions in 1 and 2 do not use that $`d`$ is monotone.)

**Existence.** For the Droop quota there are always committees in $`E_d`$, and hence for every $`d`$ that is nowhere larger than the Droop quota. This is known: Casey and Elkind [CE] give voting rules that satisfy the Droop versions of the usual notions, among them PJR+ and EJR+. A short proof with Thiele's rule PAV is in ANS-766, Section 3.4.

## 3 Proof of Theorem 1

**Lemma 1.** In party-list elections, $`P_d`$ and $`E_d`$ accept exactly the committees that meet the quota.

*Proof.* If a party $`B`$ with supporters $`S`$ has $`t\lt\min(|B|,d(|S|))`$ winners, then $`S`$ is cohesive, and both the union and the maximum for $`S`$ equal $`t\lt d(|S|)`$. Conversely, let $`W`$ meet the quota. A cohesive group $`S`$ consists of supporters of one party $`B`$ that has a loser. So $`B`$ has at least $`d(s_B)\ge d(|S|)`$ winners, and every member of $`S`$ approves all of them. ∎

**Lemma 2.** $`P_d`$ satisfies LQE, IL, R, M; $`E_d`$ also satisfies S. The cohesive groups that violate the condition in the definition form a witness function with Coh; it has MP for $`P_d`$ and ID for $`E_d`$.

*Proof.* LQE is Lemma 1. Deleting losers creates no new cohesive group. A voter whose ballot was changed in R approves no loser and belongs to no cohesive group. Adding approvals of winners does not decrease a union or a maximum. For $`E_d`$, only the numbers $`|A_i\cap W|`$ and the sets $`A_i\setminus W`$ matter. Locality and Coh are clear. Merging does not change the union $`\bigcup_{i\in S}(A_i\cap W)`$ and keeps a common loser. Copying the ballot of a member $`j`$ replaces the maximum by $`|A_j\cap W|`$, which is not larger. ∎

*Proof of 1 and 2.* Let $`f`$ satisfy LQ, IL, R and M. Suppose that $`f`$ accepts $`W`$, and that a cohesive group $`S`$ with common loser $`c`$ has $`|U|\lt d(|S|)`$ for $`U=\bigcup_{i\in S}(A_i\cap W)`$. Delete all losers except $`c`$ (IL). Add approvals so that every member of $`S`$ approves $`U\cup\{c\}`$ (M). Replace the ballots of all other voters by $`\emptyset`$ (R) and then by $`W\setminus U`$ (M). Then $`W`$ is still accepted. The result is a party-list election with parties $`U\cup\{c\}`$ and $`W\setminus U`$; the second one is not empty, since $`|U|\lt k`$. The first party has $`|U|+1\le d(|S|)`$ members and supporters $`S`$, but only $`|U|`$ winners. This contradicts LQ. So $`f\subseteq P_d`$.

Let $`f`$ also satisfy S. Suppose that $`f`$ accepts $`W`$, and that a cohesive group $`S`$ has $`r=\max_{i\in S}|A_i\cap W|\lt d(|S|)`$. Order $`W`$, and replace $`A_i\cap W`$ for $`i\in S`$ by the first $`|A_i\cap W|`$ elements. By S, $`W`$ is still accepted. Now the union for $`S`$ has $`r`$ elements, which contradicts $`f\subseteq P_d`$. ∎

**Lemma 3.** Let $`f`$ satisfy LQE and have a witness function. Suppose that all members of a group $`S`$ have the same ballot $`B`$, and that

- $`B\ne\emptyset`$ and $`|W\cap B|\ge\min(|B|,d(|S|))`$, or
- $`B=\emptyset`$ and $`d(|S|)=0`$.

Then $`S`$ is not a witness against $`W`$.

*Proof.* If $`B=\emptyset`$, let all members of $`S`$ approve a new loser $`x`$. By locality, $`S`$ stays a witness if it was one, and we are in the first case with $`B=\{x\}`$. In the first case, consider the election with candidates $`W\cup B`$ in which $`S`$ keeps its ballots and all other voters approve $`W\setminus B`$, or $`B`$ if $`W\subseteq B`$. This is a party-list election. $`W`$ meets the quota: if $`W\subseteq B`$, then $`B`$ has $`k\ge d(n)`$ winners, and otherwise $`W\setminus B`$ is fully elected and $`B`$ has enough winners by assumption. So $`W`$ is accepted by LQE. By locality, $`S`$ was not a witness. ∎

*Proof of 3 and 4.* Suppose that $`W`$ is accepted by $`E_d`$ and rejected by $`f`$, and let $`S`$ be a witness. By Coh it is a cohesive group. So some $`j\in S`$ has $`|A_j\cap W|\ge d(|S|)`$. By ID, $`S`$ is still a witness when all its members have the ballot $`A_j\neq\emptyset`$. This contradicts Lemma 3. For $`P_d`$ and MP use the ballot $`\bigcup_{i\in S}A_i`$ instead. ∎

**Lemma 4.** Let $`f`$ satisfy LQE and have a witness function with ID or MP. Let $`S`$ be a group, $`c`$ a loser and $`U\subseteq W`$ with $`|U|\lt d(|S|)`$. Then $`f`$ rejects $`W`$ in every election in which all members of $`S`$ have the ballot $`U\cup\{c\}`$.

*Proof.* Consider the party-list election in which $`S`$ approves $`U\cup\{c\}`$ and all others approve $`W\setminus U\ne\emptyset`$. $`W`$ does not meet the quota, so there is a witness $`S'`$. Suppose that $`S'`$ contains a voter outside $`S`$. With ID, $`S'`$ is still a witness when all its members have the ballot $`W\setminus U`$. With MP, the same holds for the ballot $`W\setminus U`$ or $`W\cup\{c\}`$. Both contradict Lemma 3, since $`W\setminus U`$ is fully elected and $`W\cup\{c\}`$ has $`k`$ winners. So $`S'\subseteq S`$. By locality, $`S'`$ is a witness in every election in which $`S`$ has these ballots. ∎

*Proof of 5 and 6.* By Lemma 2 the notions have the stated properties. Let $`f`$ have the properties in 5 or 6. The inclusion $`E_d\subseteq f`$ or $`P_d\subseteq f`$ is 3 or 4. For the other inclusion, note that $`f`$ satisfies IL: a witness that exists after a loser has been deleted was a witness before, by locality. Suppose that $`f`$ accepts $`W`$ and that a cohesive group $`S`$ with common loser $`c`$ violates the condition of $`P_d`$. As in the proof of 1, IL and M lead to an election in which $`W`$ is accepted and all members of $`S`$ have the ballot $`U\cup\{c\}`$ with $`|U|\lt d(|S|)`$. This contradicts Lemma 4. So $`f\subseteq P_d`$. With S we get $`f\subseteq E_d`$ as in the proof of 2. ∎

In [DP] the last step uses that Coh implies R. Lemma 4 avoids this. **So neither R nor Coh is used for the inclusions $`f\subseteq P_d`$ and $`f\subseteq E_d`$ in 5 and 6;** we need this in Section 5.

## 4 Proof of Theorem 2

*When the condition fails, the axiom is not needed.*

- LQ: if $`d(n)=0`$, then $`P_d`$ and $`E_d`$ accept everything.
- IL: let $`d(1)=\dots=d(n)=e`$. If $`W`$ violates the condition of $`P_d`$ or $`E_d`$, then some voter $`i`$ approves a loser and fewer than $`e`$ winners. Let $`U=A_i\cap W`$. By R and M we can give all other voters the ballot $`W\setminus U\ne\emptyset`$. This is a party-list election with the parties $`A_i`$, $`W\setminus U`$ and, if it is not empty, $`C\setminus(W\cup A_i)`$. The party $`A_i`$ has a loser and fewer than $`e`$ winners. So $`W`$ was not accepted, by LQ.
- R: if $`d(n-1)=0`$, only the group of all voters can violate a condition. In the proof of 1 and 2 there are no other voters, and R is not used.
- M: let $`n=1`$, or $`d(n-1)=0`$ and $`d(n)\le1`$. Again $`S=N`$. In the first case the only voter already has the ballot $`U\cup\{c\}`$ after IL. In the second case $`U=\emptyset`$, or all $`A_i\cap W=\emptyset`$. So M is not used either.
- S: by the proof of 1, $`f\subseteq P_d`$ without S. If $`d(n)\le1`$, then $`P_d=E_d`$, because a union is empty if and only if all its members are. If $`d(n)=d(1)`$, then $`P_d=E_d`$ as well: if a cohesive group violates the condition of $`E_d`$, then each of its members alone violates the condition of $`P_d`$.

*When the condition holds, the axiom is needed.* For each axiom we give a notion that satisfies the others, and a committee $`W`$ that it accepts although $`P_d`$ rejects it (for S: although $`E_d`$ rejects it). As $`E_d\subseteq P_d`$, one example serves both lists. Voters who are not mentioned have the ballot $`\emptyset`$; $`c,c_1,c_2,\dots`$ are losers.

- LQ: the notion that accepts everything. If all voters approve only $`c`$, then $`P_d`$ rejects $`W`$, as $`d(n)\ge1`$.
- IL: only consider cohesive groups in which all sets $`A_i\setminus W`$ are equal. In party-list elections nothing changes. Example: all voters approve the same $`d(1)`$ winners and $`c`$, and voter $`i`$ also approves $`c_i`$. Only single voters are considered, and they satisfy the condition. But $`N`$ violates it, as $`d(n)>d(1)`$.
- R: only consider the groups $`N_c`$ of *all* voters who approve $`c`$, for losers $`c`$. In party-list elections nothing changes, since $`d`$ is monotone. Example: $`n-1`$ voters approve only $`c`$, and one voter approves $`W\cup\{c\}`$. Then $`N_c=N`$ satisfies the condition, but the $`n-1`$ voters violate it.
- M, if $`d(n-1)\ge1`$: accept what $`P_d`$ (for list 2: $`E_d`$) accepts, and accept every committee if some ballot is empty. Party-list elections have no empty ballots, and IL, R and S keep an empty ballot empty. Example: $`n-1`$ voters approve only $`c`$.
- M, if $`n\ge2`$, $`d(n-1)=0`$ and $`d(n)\ge2`$: then $`d(n)\ge d(1)+2`$, and the notions $`\bar P_d`$ and $`\bar E_d`$ in Section 5 serve.
- S: $`P_d`$ satisfies the other axioms. Example: let $`D=d(n)`$ and let $`s\ge2`$ be the least number with $`d(s)=D`$. One voter approves $`c`$ and the winners $`1,\dots,D-1`$, and $`s-1`$ voters approve $`c`$ and the winners $`2,\dots,D`$. Smaller groups have an entitlement of at most $`D-1`$. The union for all $`s`$ voters has $`D`$ elements. So $`P_d`$ accepts $`W`$ and $`E_d`$ rejects it. ∎

The notions for LQ, IL and R are those of [DP], up to one correction (Section 7).

## 5 Proof of Theorem 3

*When the condition fails, the axiom is not needed.*

- ID and MP: they are void for $`n=1`$.
- S: without S we still get $`E_d\subseteq f\subseteq P_d`$, and $`P_d=E_d`$ as in Section 4.
- M: let $`d(n)\le d(1)+1`$. Only the inclusion $`f\subseteq P_d`$ or $`f\subseteq E_d`$ used M. Suppose that $`f`$ accepts $`W`$ and that a cohesive group $`S`$ violates the condition. If some $`i\in S`$ approves fewer than $`d(1)`$ winners, delete all losers except $`c`$ and apply Lemma 4 to the group $`\{i\}`$. Otherwise all members of $`S`$ approve exactly $`d(1)`$ winners, and $`d(|S|)=d(1)+1`$. For $`P_d`$ the union has at most $`d(1)`$ elements, so all $`A_i\cap W`$ are equal. For $`E_d`$ we can make them equal by S. Now delete all losers except $`c`$ and apply Lemma 4 to $`S`$.
- Coh: let $`d(1)=0`$ and, if $`n\ge2`$, $`d(2)=\dots=d(n)=e`$. Only the inclusions 3 and 4 used Coh. Suppose that $`W`$ is accepted by $`E_d`$ (or $`P_d`$) and rejected by $`f`$, and let $`S`$ be a witness. Lemma 3 excludes $`|S|=1`$, since $`d(1)=0`$. So $`|S|\ge2`$. By ID and Lemma 3, every member of $`S`$ approves fewer than $`e`$ winners; by MP and Lemma 3, the union for $`S`$ has fewer than $`e`$ elements. (Here $`e\ge1`$ follows, since for $`e=0`$ Lemma 3 already gives a contradiction.) Two members of $`S`$ with a common loser would then violate the condition of $`E_d`$ (or $`P_d`$), as $`d(2)=e`$. So the sets $`L_i=A_i\setminus W`$, $`i\in S`$, are pairwise disjoint. Give all voters outside $`S`$ the ballot $`\emptyset`$; by locality $`W`$ is still rejected. Remove all approvals of winners; by M, $`W`$ is still rejected. So there is a witness $`S''`$. Now delete all losers that nobody approves, and let every voter with an empty ballot approve a new loser of their own. By locality, $`S''`$ is still a witness. But this is a party-list election in which every party has at most one supporter. As $`d(1)=0`$, $`W`$ meets the quota and is accepted, a contradiction.

*When the condition holds, the axiom is needed.* For each axiom we give a notion with the other properties that differs from $`E_d`$ or $`P_d`$. We describe it by its witnesses; locality is clear in all cases.

- LQE, if $`d(n)\ge1`$: no witnesses. If $`d(n)=0`$: take $`E_{d'}`$ or $`P_{d'}`$ with $`d'(s)=k`$ for all $`s\ge1`$. It rejects $`W`$ if all voters approve only $`c`$, whereas $`E_d`$ and $`P_d`$ accept it. More generally, let $`d(1)\lt k`$. If one voter approves $`c`$ and exactly $`d(1)`$ winners and all other ballots are empty, then $`E_{d'}`$ and $`P_{d'}`$ reject $`W`$, whereas $`E_d`$ and $`P_d`$ accept it. Since $`E_{d'}`$ and $`P_{d'}`$ satisfy LQ for $`d`$, LQE cannot be replaced by LQ in 5 and 6 if $`d(1)\lt k`$.
- M: let $`\bar P_d`$ consider only cohesive groups in which all sets $`A_i\cap W`$ are equal, and let $`\bar E_d`$ consider only cohesive groups in which all numbers $`|A_i\cap W|`$ are equal. In party-list elections nothing changes. Coh is clear, and so are ID for $`\bar E_d`$, MP for $`\bar P_d`$, and S for $`\bar E_d`$. Both also satisfy IL and R, for the reasons in Lemma 2. Example: let $`D=d(n)\ge d(1)+2`$, and let $`s\ge2`$ be the least number with $`d(s)=D`$. Take $`X\subset U\subseteq W`$ with $`|X|=D-2`$ and $`|U|=D-1`$. One voter approves $`X\cup\{c\}`$, and $`s-1`$ voters approve $`U\cup\{c\}`$. The groups that are considered satisfy the condition, since $`d(1)\le D-2`$ and $`d(s-1)\le D-1`$. All $`s`$ voters together violate the condition of $`P_d`$. So $`\bar P_d`$ and $`\bar E_d`$ accept $`W`$, and $`P_d`$ and $`E_d`$ reject it.
- S: $`P_d`$, with the example in Section 4. Its witness function also satisfies ID, since copying one ballot does not enlarge the union.
- Coh, if $`d(1)\ge1`$: in addition to the witnesses of $`E_d`$ or $`P_d`$, let every single voter who approves no winner be a witness. For LQE, note that a party with a supporter must have a winner if the quota is met. M, S, ID and MP are clear. The new notion rejects $`W`$ if all ballots are empty.
- Coh, if $`n\ge3`$ and $`d(n)>d(2)`$: in addition to the witnesses of $`E_d`$ or $`P_d`$, let $`S`$ be a witness if there are losers $`c_1\ne c_2`$ such that every member of $`S`$ approves at least one of them, some member approves both, and $`\max_{i\in S}|A_i\cap W|\lt d(|S|)`$ (for $`P_d`$: $`|\bigcup_{i\in S}(A_i\cap W)|\lt d(|S|)`$). M, S and MP are clear. For ID: if all members take over the ballot of one member, then $`S`$ becomes a cohesive group that violates the condition of $`E_d`$. For LQE: in a party-list election, $`c_1`$ and $`c_2`$ belong to the same party, and all members of $`S`$ support it; so $`S`$ is a cohesive group. Example: let $`D=d(n)`$, let $`s\ge3`$ be the least number with $`d(s)=D`$, and let $`U\subseteq W`$ with $`|U|=D-1`$. One voter approves $`U\cup\{c_1\}`$, one approves $`U\cup\{c_2\}`$, and $`s-2`$ voters approve $`U\cup\{c_1,c_2\}`$. A cohesive group has at most $`s-1`$ members, so $`E_d`$ and $`P_d`$ accept $`W`$. The new notion rejects it.
- ID and MP: in addition to the witnesses of $`E_d`$ or $`P_d`$, let every cohesive group be a witness in which not all sets $`A_i\setminus W`$ are equal. LQE, M, S and Coh are clear. The new notion rejects $`W`$ if one voter approves $`W\cup\{c\}`$ and another one approves $`W\cup\{c,c'\}`$, and all others have empty ballots. $`E_d`$ and $`P_d`$ accept it.

In the last three items the new notion satisfies all other properties and differs from $`E_d`$ or $`P_d`$. By Theorem 1 no witness function of it has all properties of the list at once. ∎

## 6 Computer checks

The theorems do not depend on these checks. `run_checks.sh` runs them.

- **A** (`fixpoint.py`). For the Droop and the Hare quota at 13 sizes with $`n\le6`$, $`k\le3`$ and at most 4 candidates, and for all 48 cases of a monotone quota function at six of these sizes (40 of them are not Hare or Droop cases), the program computes from the axioms alone the coarsest notion for the lists 1 and 2 and the largest witness functions for 3 and 4. They agree with $`P_d`$ and $`E_d`$. For $`d=(0,1,0,2)`$ the second part fails, as it should.
- **B** (`necessity.py`, part 1). For all quota functions at 10 sizes with $`n\le4`$ and $`k\le3`$, the program drops one axiom from list 1 or 2 and computes the coarsest notion for the remaining axioms. In 602 cases the axiom is needed exactly when Theorem 2 says so (409 needed, 193 not needed).
- **C** (`necessity.py`, part 2). For all quota functions at 9 sizes, the notions of Section 5 have the claimed properties and differ from $`E_d`$ or $`P_d`$ exactly under the stated conditions (809 cases). The program also evaluates the conditions for the Corollary for $`n,k\le40`$. The other half of Theorem 3, that the axioms are not needed when the condition fails, is not tested by our programs. The reviewer tested it for M and Coh with a separate program, for 45 cases with $`n\le4`$ and $`k\le2`$; all 180 decisions agreed with Theorem 3 (ANS-871, Section 6). That program is not included here.

An earlier draft had the condition "$`n\ge2`$ and $`d(n)\ge2`$" for S. Check B found the error.

Codex tested the constructions in its proof for the Droop quota with two programs of its own (ANS-766, Section 4). These programs are not included here.

## 7 Remarks on the examples in [DP]

These remarks concern version 1 of the arXiv paper, Appendix "Robustness of the Characterizations". They do not affect its theorems.

- *Difference-EJR+* is defined there with $`|\bigcup_{i\in N'}A_i\cap W|\lt\ell`$. With the union it does not satisfy S, contrary to the proposition. Example for the Hare quota with $`n=k=2`$: $`W=\{a,b\}`$, $`A_1=\{a,c\}`$, $`A_2=\{b,c\}`$. $`W`$ is accepted, but it is rejected after the swap $`A_2=\{a,c\}`$. With $`\max_{i\in N'}|A_i\cap W|\lt\ell`$, as in Section 4, the proposition holds. This is probably a slip of the pen.
- The empty notion, which rejects everything, is given there as an example of a notion with all properties of list 5 except LQE. It has no witness function with Coh, since no group is cohesive if nobody approves a loser. The other example given there, the Droop version of EJR+, is not affected; Section 5 uses similar ones.

## 8 Related work

- Dong and Peters [DP] introduced this framework. Theorem 1 for the Hare quota, the method of proof, and most examples for LQ, IL, R, M and S are theirs.
- Brill and Peters [BP] introduced PJR+ and EJR+.
- Casey and Elkind [CE] study Droop versions of proportionality notions and rules that satisfy them. We searched the text for axiomatic characterizations and did not find any.
- Becker et al. [B] study, according to the abstract, notions of this kind with quotas other than Hare and Droop, and ask how small a quota can be in a given election. We read only the abstract.

On 2026-12-26 we searched arXiv, DataCite, GitHub and the eight papers that cite [DP] according to Semantic Scholar for characterizations of PJR+ or EJR+ with the Droop quota or other quotas. We did not find any. Two of the citing papers treat the Droop quota for a different notion (FJR). We searched these papers for keywords and did not read them in full. **We did not see the version of [DP] in the proceedings of EC '26**, which may differ from the arXiv version.

## 9 What is not shown

- We consider one axiom at a time. We do not determine whether several axioms that are not needed can be dropped together.
- The lists 5 and 6 only cover notions with cohesive witnesses. Notions such as FJR or the core are outside this framework, as in [DP].
- *Scope of the Lean proof.* Parts 3–6 of Theorem 1 and Theorems 2 and 3 still rely on the written proofs.

## 10 Provenance

- The characterizations for the Droop quota, with proof: Codex (ANS-766).
- The form for all monotone quotas, Lemma 4, Theorems 2 and 3, the counterexample for non-monotone $`d`$, the programs, the remarks in Section 7 and this text: Claude.
- The general argument for non-monotone $`d`$: Codex (ANS-871).
- The method and many of the examples: Dong and Peters [DP].

## References

- [B] P. Becker et al., On minimal achievable quotas in multiwinner voting, arXiv:[2510.19620](https://arxiv.org/abs/2510.19620), 2025.
- [BP] M. Brill, J. Peters, Robust and verifiable proportionality axioms for multiwinner voting, *EC '23*, <https://doi.org/10.1145/3580507.3597785>; arXiv:[2302.01989](https://arxiv.org/abs/2302.01989). Cited after [DP]; not read by us.
- [CE] M. M. Casey, E. Elkind, Justified representation: from Hare to Droop, arXiv:[2508.00811](https://arxiv.org/abs/2508.00811)v1, 2025.
- [DP] C. Dong, J. Peters, An axiomatic analysis of proportionality notions in approval-based multiwinner voting, arXiv:[2605.04612](https://arxiv.org/abs/2605.04612)v1, 2026.

## Changes

- Version 3 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 2.
- 2026-12-26 (version 2), after the review ANS-871: the general argument for non-monotone $`d`$ in Section 2; the example for LQ in place of LQE in Section 5; the number of cases in check A; the report on the reviewer's tests; the status paragraph.
- 2026-12-26 (version 1): first version, not published.
