# PAV and the Droop quota in temporal voting

2026-12-26 (version 1)

> **Status.** AMR-2026-113. Written by AI systems. The programs, Propositions 1 to 3 and the text are by Anthropic Claude. Section 5 goes back to OpenAI Codex ([ANS-845](../../reviews/ANS-845-codex-attack-temporal-droop-ejrplus.md)); its proofs were rewritten by Claude. OpenAI Codex reviewed a draft without Section 5 ([ANS-849](../../reviews/ANS-849-codex-review-temporal-droop.md)): Propositions 1 to 3 correct, and one definition to be corrected. A second review by Codex ([ANS-869](../../reviews/ANS-869-codex-confirm-113-sec5.md)) found Section 5 in its present form correct. The reviewers had the proofs, so the reviews were not blind. Section 9 lists the changes. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 7).
>
> **What rests on what.** All propositions are proved by hand. The maximality in Proposition 2 was also computed over all $`2^{15}`$ outcomes by two separately written programs and by the reviewer. Corollary 5 uses a small enumeration of integers for $`n\le11`$. Section 6 reports a search on small elections and proves nothing.

## Abstract

In temporal voting one candidate is chosen in each of $`\ell`$ rounds. At the usual (Hare) entitlements, outcomes that maximise proportional approval voting (PAV) provide EJR+, and some of them provide Core [AMR-2026-099]. We give two elections which show that neither statement holds at the Droop entitlements: in one, the only PAV maximiser violates the Droop versions of wCore, Core and FJR; in the other, the only PAV maximiser violates the Droop version of EJR+. In committee elections PAV does satisfy the Droop version of EJR+, by a theorem of Casey and Elkind, so the second example shows a difference between the two settings. A budget rule satisfies the Droop version of a weaker axiom, in which a group must agree in all rounds. Outcomes that provide Droop EJR+ exist if there are at most 9 voters or at most 3 rounds; this goes back to OpenAI Codex. We do not know whether outcomes that provide Droop EJR+ or Droop Core always exist.

## 1. Definitions

There are $`n\ge1`$ voters $`N`$, rounds $`1,\dots,\ell`$ with $`\ell\ge1`$, and a finite non-empty set $`C`$ of candidates. Voter $`i`$ approves $`a_{i,r}\subseteq C`$ in round $`r`$. An outcome is $`o\in C^\ell`$, and $`u_i`$ is the number of rounds $`r`$ with $`o_r\in a_{i,r}`$. The PAV score is $`\sum_iH_{u_i}`$ with $`H_m=1+\frac12+\dots+\frac1m`$ and $`H_0=0`$. Groups of voters are non-empty.

A group of $`s`$ voters and a set of $`t`$ rounds have the **Hare level** $`\lfloor st/n\rfloor`$ and the **Droop level** $`\lceil s(t+1)/n\rceil-1`$, the largest integer $`k`$ with $`s(t+1)\gt kn`$. The Droop level is never smaller. [PETW] use it to define Droop-EJR and Droop-FJR. In the same way we replace the Hare level by the Droop level in two other axioms of [PETW]:

- **Droop Core:** for each non-empty $`S\subseteq N`$ and each set $`T`$ of rounds there is $`R\subseteq T`$ whose size is the Droop level of $`(|S|,|T|)`$ such that for each choice of candidates in the rounds of $`R`$ some $`i\in S`$ approves at most $`u_i`$ of them. **Droop wCore** is the case $`T=[\ell]`$.
- **Droop EJR+:** let $`S`$ be a group and $`1\le\sigma\le|S|`$, $`1\le\tau\le\ell`$ integers such that in at least $`\tau`$ rounds some candidate is approved by at least $`\sigma`$ members of $`S`$. If in some round $`r`$ a candidate is approved by all of $`S`$, and $`o_r`$ is not, then some $`i\in S`$ has $`u_i\ge k`$, where $`k`$ is the Droop level of $`(\sigma,\tau)`$. This is Definition 3.5 of [PETW] with the other level. (The proof of Theorem 3.9 there uses a stronger version, in which it is enough that some candidate other than $`o_r`$ is approved by all of $`S`$. Propositions 2 and 4 and Corollary 5 hold for both versions; for Proposition 2 the violation below is one in both.)

**Droop-FJR** [PETW, appendix] asks, for each group $`S`$ and each set $`T`$ of rounds, for a set $`R\subseteq T`$ whose size is the Droop level such that for each choice of candidates in the rounds of $`R`$ some $`i\in S`$ has $`u_i\ge\min_{j\in S}(\text{number of choices in }R\text{ that }j\text{ approves})`$.

**Known.** Outcomes that provide Droop-FJR, and hence Droop-EJR, always exist: base FJR is always satisfiable [MPS] and implies Droop-FJR [PETW]. PAV satisfies EJR in the sense of [MPS] under matroid constraints, and this gives Droop-EJR in temporal elections. [MPS] also remark that their proofs carry over to a polynomial-time local search. In committee elections, PAV satisfies Droop EJR+ but not Droop-FJR [CE].

## 2. The Droop core

**Proposition 1.** There is an election with $`n=76`$ and $`\ell=15`$ with exactly one PAV maximiser, and this outcome violates Droop wCore, Droop Core and Droop-FJR.

*Election.* This is the election of Proposition 5 of [AMR-2026-099] with one more voter. The voters are $`S=\lbrace1,\dots,15\rbrace`$, 60 others, and one more. The candidates are $`*`$ and the 10-element subsets $`V`$ of $`S`$. In round $`r`$, the voter $`r\in S`$, the 60 others and the last voter approve $`*`$; the members of $`V`$ approve $`V`$ if $`r\notin V`$, and nobody approves $`V`$ if $`r\in V`$. Let $`o=(*,\dots,*)`$.

*Proof.* We first use that

```math
H_x\le H_2+\frac{x-2}3\quad\text{for all integers }x\ge0.\qquad\text{(1)}
```

Without the last voter $`o`$ maximises PAV. (The proof is in [AMR-2026-099]; this shorter version is from ANS-849.) Let $`d\ge1`$ rounds differ from $`*`$. A choice that nobody approves can be replaced by $`*`$, which increases PAV. So let each changed round $`r`$ have a set $`V_r\not\ni r`$. The 60 others lose $`60(H_{15}-H_{15-d})\ge4d`$. The satisfactions in $`S`$ add up to $`15+9d`$.

- $`d=1`$: $`S`$ gains $`\frac{10}2-1=4`$, and the others lose 4.
- $`d=2`$, rounds $`r,r'`$: compared with the sum of the two single changes, each voter in $`V_r\cap V_{r'}`$ contributes $`\frac13-\frac12`$, and there are at least 5 of them; each of $`r`$, $`r'`$ contributes at most $`\frac12`$; the others contribute $`-60(\frac1{14}-\frac1{15})=-\frac27`$. The change is at most $`-\frac56+1-\frac27\lt0`$.
- $`d\ge3`$: by (1), $`S`$ gains at most $`15(H_2-1)+\frac{15+9d-30}3=\frac52+3d\lt4d`$.

The last voter approves $`*`$ in every round, so every outcome other than $`o`$ gives this voter less. Hence $`o`$ is the only maximiser.

Let $`T=[15]`$. Since $`15\cdot16=240`$ and $`3\cdot76=228\lt240\le4\cdot76`$, the Droop level of $`(|S|,|T|)`$ is 3. Each $`i\in S`$ has $`u_i=1`$. Let $`R=\lbrace r_1,r_2,r_3\rbrace`$. Partition $`S`$ into 5-element sets $`P_1,P_2,P_3`$ with $`r_j\in P_j`$ and choose $`S\setminus P_j`$ in round $`r_j`$. Each $`i\in S`$ approves exactly two of these choices, and $`2\gt u_i`$. This violates the three axioms. ∎

With one to four such added voters, that is for $`n=76,\dots,79`$, the same proof applies. At the Hare level, $`\lfloor15\cdot15/76\rfloor=2`$. In general, some PAV maximiser provides Core at the Hare entitlements [AMR-2026-099]; at the Droop entitlements no choice among the maximisers helps.

## 3. Droop EJR+

**Proposition 2.** There is an election with $`n=79`$, $`\ell=15`$ and two candidates in which exactly one outcome maximises PAV, and this outcome violates Droop EJR+.

*Election.* The candidates are $`*`$ and $`c`$. Let $`S=\lbrace0,\dots,14\rbrace`$ and number the rounds $`0,\dots,14`$.

| voters | approve $`*`$ in | approve $`c`$ in |
|---|---|---|
| $`i\in S`$ | round $`i`$ | the rounds $`r\le13`$ with $`i-r\equiv1,\dots,10\pmod{15}`$, and round 14 |
| 56 others | rounds $`0,\dots,13`$ | no round |
| 7 others | round 14 | no round |
| 1 other | all rounds | no round |

*Violation.* Let $`o=(*,\dots,*)`$. Then $`u_i=1`$ for $`i\in S`$. In each round, $`c`$ is approved by at least 10 members of $`S`$, and in round 14 it is approved by all of $`S`$, while the choice $`*`$ is approved by only one member of $`S`$. Since $`10\cdot16=160\gt2\cdot79`$, the Droop level of $`(10,15)`$ is at least 2 (it is 2). No member of $`S`$ reaches it.

*Maximality.* Let an outcome choose $`c`$ in $`d`$ of the rounds $`0,\dots,13`$ and in $`b\in\lbrace0,1\rbrace`$ of the round 14, with $`d+b\ge1`$. (This proof is from ANS-849.) The satisfactions in $`S`$ add up to $`15+9d+14b`$. If $`d+b=1`$, $`S`$ gains 4 (for $`d=1`$) or 7 (for $`b=1`$), and the other voters lose $`\frac1{15}`$ more than that. Let $`d+b\ge2`$. By (1), $`S`$ gains at most $`\frac52+3d+\frac{14}3b`$. The other voters lose at least $`4d+7b+\frac{d+b}{15}`$. The difference exceeds $`\frac1{15}`$ if $`d\ge3`$, or if $`b=1`$ and $`d\ge1`$. For $`d=2`$, $`b=0`$, the correction in the proof of Proposition 1 shows that $`S`$ gains at most $`8+1-\frac56=\frac{49}6`$, and the others lose $`56(\frac1{14}+\frac1{13})+\frac1{15}+\frac1{14}\gt\frac{49}6+\frac1{15}`$. So $`o`$ is the only maximiser, and every other score is smaller by at least $`\frac1{15}`$. ∎

The programs A and B compute the PAV scores of all $`2^{15}`$ outcomes in integers, after multiplication by $`\mathrm{lcm}(1,\dots,15)`$, with the same result.

Program B also finds that 2,941 of the 32,768 outcomes of this election provide Droop EJR+. So the example speaks against PAV, not against the axiom.

In committee elections every PAV winner satisfies Droop EJR+ [CE, Theorem on $`\frac1{k^2}`$-lsPAV and the remark on PAV]. The proof there exchanges the new candidate for a suitable member of the committee, found by averaging over the members that are not approved by the whole group. In temporal voting only the candidate of the same round can be removed.

## 4. Groups that agree in all rounds

**Proposition 3.** Every temporal election has an outcome, computable in polynomial time, with the following property. If $`S`$ is a group and $`1\le\sigma\le|S|`$ an integer such that in *every* round some candidate is approved by at least $`\sigma`$ members of $`S`$, then some $`i\in S`$ has $`u_i\ge k`$, where $`k`$ is the Droop level of $`(\sigma,\ell)`$.

*Proof.* Let $`B`$ be the largest number $`k/\sigma\lt(\ell+1)/n`$ with $`\sigma\in\lbrace1,\dots,n\rbrace`$ and $`k\in\lbrace1,\dots,\ell\rbrace`$. (If there is none, all levels are 0 and nothing is to prove.) Use the method of equal shares: each voter has budget $`B`$ and each round costs 1. As long as possible, take a round $`r`$ without a choice, a candidate $`c`$ and the smallest $`\rho`$ such that the supporters of $`c`$ in round $`r`$ can pay 1 in total when each pays $`\rho`$ or, if less is left, all that is left. Choose $`c`$ in round $`r`$ and collect these payments. The values $`\rho`$ do not decrease. At the end fill the other rounds arbitrarily. (For each pair, $`\rho`$ is found by sorting the remaining budgets of the supporters. If all budgets have the common denominator $`q`$, after a purchase they have one that divides $`qm`$ with $`m\le n`$. So after at most $`\ell`$ purchases the denominators are at most $`n^{\ell+1}`$, and the running time is polynomial.)

Suppose that $`S`$, $`\sigma`$ and $`k\ge1`$ violate the property, so $`u_i\le k-1`$ for $`i\in S`$. By definition $`k/\sigma\lt(\ell+1)/n`$, and $`k\le\ell`$ because $`\sigma\le n`$. Hence $`B\ge k/\sigma`$. Consider the purchases with $`\rho\le1/\sigma`$. Each $`i\in S`$ takes part in at most $`k-1`$ of them, pays at most $`(k-1)/\sigma`$, and has at least $`1/\sigma`$ left. If a round were still without a choice after these purchases, the $`\sigma`$ members of $`S`$ who agree on a candidate there could buy it with $`\rho\le1/\sigma`$. So all $`\ell`$ rounds were bought in this way. With $`s=|S|\ge\sigma`$, the total payment satisfies

```math
\ell\le s\,\frac{k-1}{\sigma}+(n-s)B\le sB-\frac s\sigma+(n-s)B\le nB-1\lt\ell,
```

a contradiction. ∎

The proof needs a budget that fits the number of rounds in which the group agrees. For groups that agree in $`\tau\lt\ell`$ rounds the bound on $`k/\sigma`$ is $`(\tau+1)/n`$, which depends on $`\tau`$, and we found no budget that serves all $`\tau`$ at once.

## 5. Existence for few voters or few rounds

This section goes back to OpenAI Codex ([ANS-845](../../reviews/ANS-845-codex-attack-temporal-droop-ejrplus.md)), which found inequality (2) below and derived the existence of outcomes with Droop EJR+ for the ranges in the corollary. We rewrote the proof with the stable outcomes of [AMR-2026-099] in place of another tie-break. Call an outcome *stable* if (P1) no change of the candidate in a single round increases PAV, and (P2) no such change keeps PAV and lowers $`\min_iu_i`$. Every election has a stable outcome [T], [AMR-2026-099].

**Proposition 4.** Let $`o`$ satisfy (P1), and let $`S`$, $`\sigma`$, $`\tau`$ violate Droop EJR+ at $`o`$, with $`k\ge1`$ the Droop level of $`(\sigma,\tau)`$. Put $`s=|S|`$ and $`d=s-\sigma`$. Then $`k\ge2`$, $`\tau\ge2k`$ and

```math
nk\ \ge\ \tau\sigma+d+\max\Big(0,\ s-\frac{(\tau-1)d}{k-1}\Big).\qquad\text{(2)}
```

If $`o`$ is stable, the inequality is strict.

*Proof.* Let $`r_0`$ be a round in which a candidate is approved by all of $`S`$. Since $`s\ge\sigma`$, there is a set $`R`$ of $`\tau`$ rounds with $`r_0\in R`$ in which some candidate $`c_r`$ is approved by at least $`\sigma`$ members of $`S`$, and by all of them for $`r=r_0`$. Let $`B_{r_0}=S`$, and for the other $`r\in R`$ let $`B_r\subseteq S`$ consist of exactly $`\sigma`$ supporters of $`c_r`$. Let $`W_r`$ be the set of voters who approve $`o_r`$, and $`q_r=\sum_{W_r}1/u_i`$. By (P1), changing $`o_r`$ to $`c_r`$ does not increase PAV, so

```math
q_r\ \ge\ \sum_{i\in B_r\setminus W_r}\frac1{u_i+1}+\sum_{i\in B_r\cap W_r}\frac1{u_i}\qquad(r\in R).\qquad\text{(3)}
```

For $`i\in S`$ let $`v_i\le u_i`$ be the number of $`r\in R`$ with $`i\in W_r`$, let $`m_i`$ be the number of $`r\in R`$ with $`i\notin B_r`$, and let $`X_i`$ be the total contribution of $`i`$ to the right sides of (3). Voters outside $`S`$ contribute at most 1 each to $`\sum_Rq_r`$, and $`i\in S`$ contributes $`v_i/u_i`$ (0 if $`u_i=0`$). Hence

```math
n\ \ge\ \sum_{i\in S}\Big(X_i+1-\frac{v_i}{u_i}\Big).\qquad\text{(4)}
```

By assumption $`u_i\le k-1`$ for $`i\in S`$. If $`k=1`$, all these $`u_i`$ are 0, and (4) gives $`n\ge(\tau-1)\sigma+s+s\ge(\tau+1)\sigma`$, against $`(\tau+1)\sigma\gt n`$. So $`k\ge2`$. We claim that for $`i\in S`$

```math
X_i+1-\frac{v_i}{u_i}\ \ge\ \frac{\tau-m_i}k+\frac{\max(0,k-1-m_i)}{k(k-1)}.\qquad\text{(5)}
```

Note that $`i`$ lies in $`\tau-m_i\ge1`$ of the sets $`B_r`$, and that $`k\le\tau`$, because $`kn\lt(\tau+1)\sigma\le(\tau+1)n`$.

- If $`u_i=k-1`$, each of these $`\tau-m_i`$ rounds contributes $`1/k`$ to $`X_i`$, and $`1/(k(k-1))`$ more if $`i\in W_r`$. The latter happens at least $`v_i-m_i`$ times. Moreover $`1-v_i/u_i=(k-1-v_i)/(k-1)`$, which is $`k(k-1-v_i)`$ times $`1/(k(k-1))`$. The sum of the two is at least $`(k-1-m_i)/(k(k-1))`$.
- If $`1\le u_i\le k-2`$, each of these rounds contributes at least $`\frac1{k-1}=\frac1k+\frac1{k(k-1)}`$, and $`\tau-m_i\ge k-m_i`$. So (5) holds, and strictly, because $`\tau-m_i\gt\max(0,k-1-m_i)`$.
- If $`u_i=0`$, then $`X_i=\tau-m_i`$ and the term $`v_i/u_i`$ is 0; (5) holds strictly.

Now $`\sum_Sm_i=(\tau-1)d`$, so $`\sum_S(\tau-m_i)=\tau s-(\tau-1)d=\tau\sigma+d`$ and $`\sum_S\max(0,k-1-m_i)\ge\max(0,(k-1)s-(\tau-1)d)`$. With (4) and (5) this gives (2).

If $`\tau\le2k-1`$, then $`(\tau-1)/(k-1)\le2`$, and the right side of (2) is at least $`\tau\sigma+d+s-2d=(\tau+1)\sigma\gt nk`$, a contradiction. So $`\tau\ge2k`$.

*Strictness.* Let $`o`$ be stable and suppose that equality holds in (2). Then (3), (4) and (5) are equalities. By (5), $`u_i=k-1`$ for $`i\in S`$, and $`v_i=k-1`$: if $`v_i=k-1-x`$, the first case above gives at least $`\max(0,k-1-x-m_i)+kx`$ units of $`1/(k(k-1))`$, which exceeds $`\max(0,k-1-m_i)`$ for $`x\ge1`$. By (4), each voter outside $`S`$ has $`u_i\ge1`$ and approves $`o_r`$ only in rounds of $`R`$; the same holds in $`S`$. By (3), for each $`r\in R`$ the change from $`o_r`$ to $`c_r`$ keeps PAV, and $`B_r`$ is the set of all supporters of $`c_r`$, since a further supporter would make the change profitable. So this change lowers the satisfaction of each voter in $`W_r\setminus B_r`$ by 1.

Let $`j`$ be a voter with $`u_j=\min_iu_i\ge1`$. If $`j\in W_r\setminus B_r`$ for some $`r\in R`$, the change in round $`r`$ contradicts (P2). Otherwise, since $`j\in W_r`$ for some $`r\in R`$, we have $`j\in B_r\subseteq S`$, so the least satisfaction is $`k-1`$, and every member of $`S`$ has it. By (P2) no member of $`S`$ lies in any $`W_r\setminus B_r`$. So each $`i\in S`$ has its $`k-1`$ approved choices in rounds with $`i\in B_r`$. In the first case above this adds $`k-1`$ units, and equality in (5) requires $`k-1\le\max(0,k-1-m_i)`$, so $`m_i=0`$. Hence $`(\tau-1)d=0`$, and $`d=0`$ as $`\tau\ge2k\gt1`$. Then the right side of (2) is $`\tau\sigma+\sigma\gt nk`$, a contradiction. ∎

**Corollary 5.** Every stable outcome provides Droop EJR+ if $`\ell\le3`$; or $`n\le9`$; or $`n=10`$ and $`\ell\le5`$; or $`n=11`$ and $`\ell\le12`$. So in these cases outcomes with Droop EJR+ exist, for any number of candidates.

*Proof.* A violation needs $`\ell\ge\tau\ge2k\ge4`$. This settles $`\ell\le3`$, where (P1) suffices. For a stable outcome (2) is strict, so $`nk\ge\tau\sigma+d+1`$, while $`nk\le(\tau+1)\sigma-1`$. Hence $`d\le\sigma-2`$. Also $`s-\frac{(\tau-1)d}{k-1}\lt nk-\tau\sigma-d\le\sigma-1-d`$, that is $`(k-1)(2d+1)\lt(\tau-1)d`$. So $`d\ge1`$ and $`\sigma\ge3`$. With $`\tau\sigma\lt nk-d`$ this gives

```math
k\,\big((2d+1)\sigma-dn\big)\lt(d+1)\sigma-d^2.
```

For $`n\le9`$, $`\sigma\ge3`$ and $`1\le d\le\min(n-\sigma,\sigma-2)`$ the bracket is positive except for $`(n,\sigma,d)=(9,3,1)`$. In that case $`3\tau+2\le9k\le3\tau+2`$, which is impossible modulo 3. In the other cases $`k\le4`$, hence $`\tau\lt nk/\sigma\le12`$. The program `check_c.py` checks that no integers in this range satisfy the strict inequality, and does the same for the ranges with $`n=10`$ and $`n=11`$. ∎

The smallest number of rounds for which the inequalities leave a possibility is 6 for $`n=10`$, 13 for $`n=11`$ and 4 for $`n=12`$. That a possibility is left does not mean that a violation exists. By Proposition 2, a stable outcome can violate Droop EJR+ for $`n=79`$, $`\ell=15`$.

## 6. A search on small elections

For Droop EJR+, an outcome can be tested in polynomial time: for each level $`k`$, round $`r`$ and candidate $`c`$ it is enough to take for $`S`$ all supporters of $`c`$ in round $`r`$ with $`u_i\lt k`$, if not all of them approve $`o_r`$. Let $`h_\tau`$ be the $`\tau`$-th largest, over the rounds, of the numbers of members of $`S`$ who agree on a candidate. The outcome provides Droop EJR+ if and only if $`q=\max h_\tau(\tau+1)/(kn)\le1`$, the maximum being over these $`k`$, $`r`$, $`c`$ and $`\tau`$.

A hill climbing search looked for elections in which the smallest $`q`$ over all outcomes is large: 14 sizes with $`n\le12`$, $`\ell\le5`$, and 9 sizes with up to 10 types of voters with integer weights and $`\ell\le6`$. In the search $`\tau`$ runs from $`k`$, which does not change the test, and the maximum over the empty set is 0. The reviewer recomputed the values of the 23 elections that were found. The largest value found was exactly 1, never more. So no election without a Droop EJR+ outcome was found. The search is a sample; it is neither exhaustive nor a proof. ANS-845 reports an exhaustive search by Codex over 74,702,401 reduced profiles (for example $`n=3`$, $`\ell\le12`$; $`n=4`$, $`\ell\le4`$; $`n=5`$, $`\ell\le3`$ with at most 3 candidates), again without an exception. We did not repeat it.

**Open here.** Does every temporal election have an outcome that provides Droop EJR+? Section 5 answers this only for few voters or few rounds. And one that provides Droop Core? For committee elections the second question is settled positively [BGP]. That proof also uses the removal of any member of the enlarged committee, and we could not carry it over.

## 7. Relation to earlier work

"Not found" means only that. On 2026-12-26 we searched arXiv, DataCite (which includes Zenodo and figshare), Crossref and GitHub for the Droop quota together with temporal or perpetual voting, and for Droop versions of EJR+ and of the core. We found the definitions of Droop-EJR and Droop-FJR in [PETW] and the results listed in Section 1. We found no treatment of Droop EJR+ or Droop Core for temporal voting. We read the relevant sections of [PETW], [MPS], [CE] and [BGP], not the whole papers. That PAV violates FJR in committee elections is well known. The reviewer searched separately, with only partial access to DataCite and to the code search of GitHub, and found no treatment either (ANS-849, Section 6).

## 8. Programs

`sh run_checks.sh [folder]` runs the three checks (a few seconds; Python 3 and a C++17 compiler).

- `programs/check_a.py`: the 455 sets $`R`$ of Proposition 1 with the partition of the proof; all outcomes of Proposition 2, using the structure of the election.
- `programs/check_b.cpp`: written separately; explicit ballots of all 79 voters, all outcomes, and Droop EJR+ tested from the criterion of Section 6; for Proposition 1 it searches a deviation for each $`R`$.
- `programs/check_c.py`: the integers in the proof of Corollary 5; on random elections, the inequality of Proposition 4 at every violation at an outcome with (P1), and Droop EJR+ at the stable outcomes in the ranges of Corollary 5; as a control, an election from ANS-845 ($`n=32`$, $`\ell=5`$) in which an outcome with (P1) violates Droop EJR+.
- `programs/search_ejrplus.cpp`, `programs/search_ejrplus_weighted.cpp`: the searches of Section 6. They stop by time, so a new run gives other iteration counts. The recorded output is in `output/`.

The programs here do not check the maximality in Proposition 1; the reviewer's program does (ANS-849, Section 2).

## 9. Review and changes

[ANS-849](../../reviews/ANS-849-codex-review-temporal-droop.md) reviewed a draft, which is not included; its line numbers refer to that draft. Because of the review, or at the same time: the definition of Droop EJR+ now follows Definition 3.5 of [PETW] (the draft had the stronger version), and the programs with it; the maximality in Propositions 1 and 2 is proved here with the proofs from the review; the running time in Proposition 3 is explained. The count of 2,941 outcomes and the largest value 1 in Section 6 did not change. The review calls the entry [MPS] in the references wrong; we compared it with the source of arXiv:2307.06077v2 and kept it. After the review we added Section 5 from [ANS-845](../../reviews/ANS-845-codex-attack-temporal-droop-ejrplus.md). The opening paragraph of that report claims a larger range than its proofs give; its Section 3.4 withdraws the difference, and only the range in Corollary 5 is used here.

[ANS-869](../../reviews/ANS-869-codex-confirm-113-sec5.md) reviewed Section 5 and the definition of Droop EJR+ in the present text. Verdict: correct, no repair needed. It also gives an election with 7 voters and 4 rounds in which equality holds in (2) at an outcome with (P1), so the strict inequality does need (P2). After that review only the sentences on the review status were changed.

## References

- [T] N. Teh, Full justified representation in temporal voting: efficient computation and verification, arXiv:2609.35826 (2026).
- [AMR-2026-099] Core stability in temporal voting is always satisfiable, [temporal-voting-core](../temporal-voting-core/paper.md).
- [PETW] B. Phillips, E. Elkind, N. Teh, T. Wąs, Strengthening proportionality in temporal voting, arXiv:2505.22513v1 (2025).
- [MPS] T. Masařík, G. Pierczyński, P. Skowron, A generalised theory of proportionality in collective decision making, arXiv:2307.06077v2.
- [CE] M. M. Casey, E. Elkind, Justified representation: from Hare to Droop, arXiv:2508.00811 (2025).
- [BGP] P. Becker, M. Greger, D. Peters, Existence of the core in approval-based committee elections, arXiv:2609.11912v2 (2026).
