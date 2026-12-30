# Fair lotteries for binary chores: exact envy-freeness and equitability in expectation, EFX and EQX in every outcome

2026-12-30 (version 2)

> **Status.** AMR-2026-195. Written by AI (Anthropic Claude); not peer reviewed; no human has checked it. Theorem 4 for three to five agents is a computer-assisted result. One review by an instance of OpenAI Codex ([ANS-1044](../../reviews/ANS-1044-codex-review-binchores-195.md), not blind) found all mathematical claims correct; it reproduced the computed result independently, with its own programs. The small changes made after the review are listed in Section 7 and were not reviewed again. The general question stays open here. Novelty is not claimed.
>
> **Lean 4 (version 2).** Lean checks Theorem 2 for normalized binary chores. If there are at most n chores or the union of any two distinct agents’ disliked sets has size at most n − 1, there is a lottery with ex-ante EF and EQ and ex-post EFX and EQX. Lean also checks the sufficient condition 2K − r ≤ n − 1. Theorems 3 and 4 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).
>
> **Revision.** Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.

## Abstract

Hosseini, Pathak, Xia and Zhang asked whether binary chores with normalized costs always admit a lottery over allocations that is envy-free and equitable in expectation while every outcome is EFX and EQX. We prove that they do in three cases. First, when there are at most as many chores as agents, or when the chores disliked by at least one of two agents are always fewer than the agents. Second, when every agent dislikes at least $`n(n-1)^2`$ chores that some other agent does not mind, where $`n`$ is the number of agents; then a single allocation does it. Third, for at most five agents and any number of chores; for three to five agents this uses a computer. For each fixed number of agents only finitely many instances remain, up to simple reductions. We found no counterexample.

## 1. The question

There are $`n\ge2`$ agents and a finite set $`M`$ of chores. Agent $`i`$ has cost $`1`$ for the chores in $`D_i\subseteq M`$ and cost $`0`$ for the others. For a bundle $`X`$ let $`c_i(X)=|D_i\cap X|`$. The instance is **normalized** if $`|D_i|=K`$ for all $`i`$. An allocation $`A`$ gives each chore to one agent. It is **EFX** if $`c_i(A_i\setminus\{e\})\le c_i(A_j)`$ for all $`i\ne j`$ and all $`e\in A_i`$, and **EQX** if $`c_i(A_i\setminus\{e\})\le c_j(A_j)`$ for the same $`i,j,e`$. A lottery is **ex-ante EF** if $`\mathbb E\,c_i(A_i)\le\mathbb E\,c_i(A_j)`$ for all $`i,j`$, and **ex-ante EQ** if all $`\mathbb E\,c_i(A_i)`$ are equal. We call a lottery **good** if it is ex-ante EF and EQ and every outcome is EFX and EQX. The source [HPXZ, Section 4.3, p. 23] shows that a good lottery need not exist without normalization and continues:

> an interesting open problem is whether an ex-ante EF+EQ and ex-post EFX+EQX allocation always exists for binary normalized chores.

**Known.** Without lotteries, an EFX and EQX allocation always exists for binary chores [HPXZ]. With lotteries, ex-ante EF and EQ can be combined with the weaker EF1 and EQ1 ([HPXZ], after Sun and Chen [SC]). Ex-ante EF with EFX in every outcome (and with efficiency) is shown in [R]; that paper does not treat equitability.

**Outcomes.** For an agent $`i`$ let $`\mu`$ be the smallest of the numbers $`c_j(A_j)`$ and $`c_i(A_j)`$ with $`j\ne i`$. The conditions for $`i`$ say that $`c_i(A_i)\le\mu`$, or that $`c_i(A_i)=\mu+1`$ and $`i`$ has cost $`1`$ for every chore in $`A_i`$. In particular an allocation is EFX and EQX if every agent has own cost $`0`$ or holds just one chore. Call an allocation **flat** if every agent has own cost exactly $`1`$ and $`c_i(A_j)\ge1`$ for all $`i,j`$. A flat allocation is a good lottery with one outcome.

A chore is **universal** if all agents have cost $`1`$ for it.

**Lemma 1.** Let there be $`qn+r`$ universal chores with $`0\le r\lt n`$. If the instance without $`qn`$ of them has a good lottery, then so has the instance. If $`r=0`$, there is a good lottery.

*Proof.* Give each agent $`q`$ of the universal chores, always the same ones. All numbers $`c_i(A_j)`$ grow by $`q`$, so EF and EQ in expectation remain. If before $`c_i(A_i)\le\mu`$, this gives $`c_i(A_i)\le\mu`$ for the new numbers. If before $`c_i(A_i)=\mu+1`$, all chores of $`i`$ have cost $`1`$ for $`i`$, also afterwards. For $`r=0`$ give every remaining chore to an agent with cost $`0`$ for it; all own costs are $`0`$. $`\blacksquare`$

From now on there are $`r`$ universal chores with $`1\le r\le n-1`$, and $`k=K-r`$ is the number of other chores disliked by each agent.

## 2. Few chores, or small unions

**Theorem 2.** A normalized instance has a good lottery (a) if $`|M|\le n`$, and (b) if $`|D_i\cup D_j|\le n-1`$ for all $`i\ne j`$; in particular if $`2K-r\le n-1`$.

*Proof.* If every chore goes to every agent with probability exactly $`1/n`$, then $`\mathbb E\,c_i(A_j)=K/n`$ for all $`i,j`$, and the lottery is ex-ante EF and EQ. This is where normalization is used.

(a) Give the chores to different agents by a uniformly random injection. Every agent has at most one chore.

(b) Choose an agent $`l`$ uniformly. Given $`l`$, we want to give chore $`e`$ to agent $`j`$ with probability $`y_{ej}`$, where for $`j\ne l`$

```math
y_{ej}=\frac1{n-1}\ \text{ if } e\in D_l\cup D_j,\qquad y_{ej}=0\ \text{ otherwise},\qquad y_{el}=1-\sum_{j\ne l}y_{ej}.
```

If $`e\in D_l`$, then $`y_{el}=0`$. If $`e\notin D_l`$, then $`e`$ is not universal, at most $`n-1`$ agents dislike it, and $`y_{el}\ge0`$. For $`j\ne l`$ we have $`\sum_ey_{ej}=|D_l\cup D_j|/(n-1)\le1`$. So $`y`$ lies in the polytope of a transportation problem (each chore is given once, each $`j\ne l`$ gets at most one chore, no limit for $`l`$), whose vertices are integral. Hence $`y`$ is a mixture of allocations in which $`l`$ holds only chores of cost $`0`$ for $`l`$ and every other agent at most one chore. They are EFX and EQX.

It remains to see that $`e`$ goes to $`j`$ with probability $`1/n`$. Sum $`y_{ej}`$ over the choices of $`l`$. If $`e\in D_j`$, the $`n-1`$ choices $`l\ne j`$ give $`\frac1{n-1}`$ each and $`l=j`$ gives $`0`$. If $`e\notin D_j`$ and $`d`$ agents dislike $`e`$, the choices $`l\ne j`$ give $`\frac d{n-1}`$ in total and $`l=j`$ gives $`1-\frac d{n-1}`$. The sum is $`1`$ in both cases. $`\blacksquare`$

## 3. Many chores

**Theorem 3.** If $`k\ge n(n-1)^2`$, a normalized instance has a flat allocation.

*Proof.* Let $`D_i'`$ be $`D_i`$ without the universal chores, so $`|D_i'|=k`$ and $`|D_i'\setminus D_j'|=|D_j'\setminus D_i'|`$. Put $`L=n(n-1)`$. Give the universal chores to $`r`$ agents, one each; let $`J`$ be the set of the other $`n-r\le n-1`$ agents. For $`j\in J`$ let $`I_j`$ be the set of agents $`i\ne j`$ with $`|D_i'\setminus D_j'|\lt L`$.

First choose different chores $`e_j`$ for $`j\in J`$ with $`e_j\in D_j'`$ and $`e_j\in D_i'`$ for all $`i\in I_j`$. This is possible, since at least $`k-(n-1)(L-1)\ge n-1`$ chores have this property for a given $`j`$. Then choose for all $`j\in J`$ and $`i\notin I_j\cup\{j\}`$ chores $`e_{ij}\in D_i'\setminus D_j'`$, different from each other and from all $`e_j`$. This is possible, since there are at least $`L`$ candidates and fewer than $`n(n-r)\le L`$ chores have been chosen before.

Agent $`j\in J`$ gets $`e_j`$ and all $`e_{ij}`$. Every other chore that is not universal goes to an agent with cost $`0`$ for it. Then all own costs are $`1`$. A bundle with a universal chore costs everybody at least $`1`$. The bundle of $`j\in J`$ costs $`i`$ at least $`1`$ because of $`e_j`$ if $`i\in I_j`$ or $`i=j`$, and because of $`e_{ij}`$ otherwise. $`\blacksquare`$

By Theorem 3 and Lemma 1 only finitely many instances have to be decided for each $`n`$. (Several chores that cost nobody anything can be replaced by one, since they can go to the same agent.)

## 4. At most five agents

**Theorem 4.** For $`n\le5`$ every normalized instance has a good lottery, for any number of chores.

*Two agents, by hand.* Here $`r=1`$. Let $`u`$ be the universal chore, and $`p=|D_1\setminus D_2|=|D_2\setminus D_1|`$. If $`p=0`$, all other chores cost nobody anything. A random agent gets $`u`$ and the other one the rest. The first agent has own cost $`1`$ and sees $`0`$, the second has own cost $`0`$ and sees $`1`$; so this is EFX and EQX, and all expected costs are $`\frac12`$. If $`p\ge1`$, let $`d`$ be a chore that only agent $`2`$ dislikes. Agent $`2`$ gets $`d`$ and all chores that only agent $`1`$ dislikes. Agent $`1`$ gets the rest. Own costs are $`1`$, and the other bundle costs agent $`1`$ exactly $`p\ge1`$ and agent $`2`$ exactly $`1+(p-1)\ge1`$. This is flat.

*Three to five agents, by computer.* Describe a chore that is not universal by the set of agents who dislike it. An instance is then a multiset of proper nonempty subsets of the set of agents (chores that cost nobody anything are treated at the end). Three facts are used.

1. *Monotonicity.* If a multiset has a flat allocation, so has every larger one: give each additional chore to an agent with cost $`0`$ for it. Normalization plays no role here.
2. *Cap.* Whether there is a flat allocation does not change if multiplicities above $`n`$ are replaced by $`n`$. Indeed, in a flat allocation keep in each bundle only one chore of each type, and return the others to agents with cost $`0`$.
3. *Minimal multisets.* If every agent dislikes at least $`h`$ chores of a multiset, it contains a minimal multiset with this property. There are finitely many.

`cover.cpp` lists the minimal multisets up to renaming the agents and decides for each whether there is a flat allocation.

| $`n`$ | $`r`$ | $`h`$ | minimal multisets | without flat allocation |
|---|---|---|---|---|
| 3 | 1 | 3 | 13 | 0 |
| 3 | 2 | 2 | 7 | 0 |
| 4 | 1 | 4 | 829 | 1 |
| 4 | 2 | 3 | 214 | 0 |
| 4 | 3 | 2 | 46 | 0 |
| 5 | 1 | 5 | 724420 | 232 |
| 5 | 2 | 4 | 72480 | 2 |
| 5 | 3 | 3 | 5778 | 0 |
| 5 | 4 | 2 | 368 | 0 |

So a normalized instance with $`k\ge h`$ has a flat allocation, or it contains one of the few exceptions. `extend.py` follows all ways to add chores to an exception that keep it without flat allocation. A branch ends when integers $`y_1,\dots,y_n`$ with sum $`0`$ show that no normalized multiset can be reached: $`\sum_{i\in t}y_i\ge0`$ for all types $`t`$ that can still be added, but $`\sum_iy_i\deg(i)\gt0`$ at present, while this sum is $`0`$ in a normalized multiset.

The program keeps multiplicities only up to $`n`$; by fact 2 this does not change the test for a flat allocation. A type with multiplicity $`n`$ is called *saturated* and stands for "$`n`$ or more". Adding a saturated type changes the degrees but not the stored multiset, so these additions need a separate argument. Let $`s`$ be a stored multiset that is contained in a normalized multiset $`T`$ without flat allocation. Let $`G`$ be the set of types that can be added to $`s`$ without creating a flat allocation, and let $`C\subseteq G`$ be the saturated ones among them. By monotonicity every additional chore of $`T`$ has its type in $`G`$. There are three cases.

- There are integers $`y_i`$ as above for all types in $`G`$. Then $`T`$ does not exist, and the branch ends.
- There are such integers only for the types in $`C`$. Then $`T`$ needs an additional chore of a type $`t\in G\setminus C`$ with $`\sum_{i\in t}y_i\lt0`$. The order of the additions does not matter, so it can be added first. The program branches on all these types.
- No such integers are found for $`C`$. The program branches on all types in $`G\setminus C`$. What is left is that $`T`$ arises from $`s`$ by adding only saturated types. If $`C`$ is empty, this means $`T=s`$, and $`s`$ is recorded if it is normalized. If $`C`$ is not empty, the program prints a line `ray`, and this case is checked by hand.

Each branch enlarges the stored multiset, so the search is finite. The integers $`y_i`$ are proposed in floating point and checked in integers; if none are found, the search only becomes larger.

A line `ray` occurs once, in line 2 of `programs/output/extend_5_1_5.txt`. There $`s`$ consists of the types $`1,1,1,1,1,6,14,22,26,26,28,28`$, written as bit masks (agent $`i`$ has the bit $`2^{i-1}`$), and $`C=\{1\}`$, the type that only agent $`1`$ dislikes. The degrees of $`s`$ are $`(5,5,5,5,5)`$. So $`s`$ itself is normalized, with $`k=5`$, and it is one of the exceptions counted below. More chores of type $`1`$ raise only the degree of agent $`1`$, so they give no further normalized multiset.

The search ends and finds only normalized multisets with $`k=h`$: 36 for $`n=5,r=1`$, one for $`n=5,r=2`$, none for $`n=4`$.

What remains are the normalized multisets without flat allocation for $`k\le h`$. There are 3 for $`n=3`$, 47 for $`n=4`$ and 3941 for $`n=5`$, up to renaming. For each of them `certificates/` contains a good lottery with rational probabilities, found by linear programming and verified in exact arithmetic from the definitions by `verify.py`. All these lotteries are for the instance with one additional chore that costs nobody anything. Without this chore they stay good, since taking it away changes no cost and only removes conditions. Several such chores go to the agent who gets this one. In a flat allocation they can go to anybody. $`\blacksquare`$

## 5. A linear system for $`K\lt n`$

For $`K\lt n`$ we looked for lotteries of the following simple form. With probability $`q_l`$ agent $`l`$ gets all chores with cost $`0`$ for $`l`$, and the $`K`$ chores of $`D_l`$ go to $`K`$ different other agents. All outcomes are EFX and EQX.

**Proposition 5.** Such a lottery is good if the own costs have the same expectation and every agent $`j`$ gets each chore of $`D_j`$ with probability at most $`q_j`$.

*Proof.* Let $`x_{ej}`$ be the probability that $`j`$ gets $`e`$. For $`e\notin D_j`$ it is at least $`q_j`$. As $`|D_i\setminus D_j|=|D_j\setminus D_i|`$,

```math
\mathbb E\,c_i(A_j)=\sum_{e\in D_i\cap D_j}x_{ej}+\sum_{e\in D_i\setminus D_j}x_{ej}\ \ge\sum_{e\in D_i\cap D_j}x_{ej}+\sum_{e\in D_j\setminus D_i}x_{ej}=\mathbb E\,c_j(A_j)=\mathbb E\,c_i(A_i).\qquad\blacksquare
```

These conditions form a linear system in $`q`$ and the probabilities. It had a solution in all 13900 random instances with $`3\le n\le9`$ that we tried (`one_rich.py`, floating point). With all $`q_l`$ equal it often has none. We could not prove that it is always solvable. If it is, the question has the answer yes for $`K\lt n`$.

## 6. Open

The general question is open here for $`n\ge6`$, for the instances not covered by Theorems 2 and 3; for each $`n`$ these are finitely many, up to the reductions of Lemma 1 and Section 3. For $`K\ge n`$ a flat allocation often exists, but not always: the 36 exceptions for $`n=5`$ above have $`K=6`$.

## 7. Checks, origin and prior work

`run_all.sh` repeats the lists, the extension search, the verification of the certificates and the tests of the constructions in Theorems 2 and 3. `verify.py` also compares the lists with a second program (`flat.py`: other enumeration, other search): completely for all normalized multisets with $`n\le4`$, $`1\le k\lt h`$ and with $`n=5`$, $`1\le k\le3`$, $`k\lt h`$, and on random samples for the rest (4500 instances with $`n=5`$ from the remaining lists, and 8400 with larger $`k`$). For $`k=0`$ nothing has to be compared: all chores that somebody dislikes are universal, there are $`r\lt n`$ of them, and Theorem 2 applies after chores that cost nobody anything are set aside; these go to an agent without a universal chore. Controls: the two-agent example without normalization from [HPXZ] is reported to have no good lottery, and the first outcome of each of the 3991 lotteries, taken alone, is rejected.

The lists of minimal multisets in Section 4 were made by two different programs, `cover.cpp` and `second.cpp`, and then reproduced independently by the reviewer. `cover.cpp` runs through the multiplicities type by type. `second.cpp` adds one chore at a time, always for an agent of least degree, and looks for flat allocations in another order. `compare.py` finds that the two agree in all nine rows, in the totals and in the multisets without flat allocation; the other multisets are compared only by number. The two programs do not count as independent proofs, because they have the same author and share the argument: both rest on the three facts of Section 4 and on the same description of a flat allocation (one costly chore for each agent without a universal chore, then chores that are free for this agent until everybody is served), both drop a multiset as soon as all agents who dislike one of its types have degree above $`h`$, and both identify multisets by trying all renamings of the agents. An error in this common reasoning would not be noticed by the comparison. The extension search `extend.py` has no second program by the author.

The reviewer wrote other programs, which are not included here; `second.cpp` was not part of the reviewed text. The reviewer's programs build the multisets agent by agent and decide by packing disjoint minimal covers; the review also checks the common reasoning by proof. They reproduced all nine rows of the table in Section 4, including the 724420 minimal multisets for $`n=5`$, $`r=1`$, the multisets without flat allocation for all $`1\le k\le h`$, and the result of the extension search without the cap and without linear programming. They also verified the 3991 lotteries exactly. The random tests and the search for the lotteries were not repeated by the reviewer.

*Changes after the review* (not reviewed again): in Section 4, the explanation of saturated types and of the one `ray`; in this section, the range $`k\ge1`$ of the comparison, the case $`k=0`$ and the paragraphs on the second program and on the review; in the abstract and in Section 6, the words "up to" the reductions; the Status. The programs `second.cpp` and `compare.py` and their outputs were added, and `run_all.sh` now runs them. No statement of a theorem, no other program and no certificate was changed.

The proofs, programs and text are by Claude. Searches on 26 December 2026 (arXiv, DataCite by topic, authors and number, web, GitHub issues by the number of the source, and the one paper that Semantic Scholar listed as citing the source) did not find an answer to the question for chores. The Zenodo record 24978977 on the same source treats goods. The searches are not complete, and novelty is not claimed.

## References

- [HPXZ] H. Hosseini, S. Pathak, L. Xia, C. Zhang, Simultaneous envy and equitability guarantees, arXiv:2608.26410v3.
- [R] Z. Lin, X. Wu, S. Zhou, Revisiting EFX and fPO allocations for binary chores, arXiv:2609.13970.
- [SC] A. Sun, B. Chen, Randomized strategyproof mechanisms with best of both worlds fairness and efficiency, arXiv:2408.01027; quoted after [HPXZ].
