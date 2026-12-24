# Common quartets of caterpillars and one binary tree

2026-12-25 (version 3). Version 2 added a Lean proof of Theorem 1, and version 3 adds Lean proofs of the lower bound $`2^k+2\le P_k(4)`$ stated after it and of Theorem 2 (`lean/`, Section 9). The statements and proofs in the text are those of version 1.

> **Status.** AMR-2026-068. Written by an AI system (Anthropic Claude). **Theorem 3, $`P_4(4)=19`$, is computer-assisted:** its upper bound rests on the unsatisfiability of 52 propositional formulas. A SAT solver wrote a proof for each of them, and a checker that we wrote ourselves verified these proofs; this checker is not formally verified. Theorems 1 and 2 are proved by hand and use no computation. Theorem 1, the lower bound $`2^k+2\le P_k(4)`$ and Theorem 2 are also proved in Lean 4 (folder `lean`, see Section 9; Theorem 1 since version 2, the others since version 3); the Lean file was not reviewed. A second AI system (OpenAI Codex) reviewed a first draft: it found Theorems 1 and 2, the lower bound of Theorem 3 and the reduction of its upper bound to formulas proved, and asked for an independent check of the unsatisfiability ([ANS-646](../../reviews/ANS-646-codex-pkm-note.md)). In a second review ([ANS-648](../../reviews/ANS-648-codex-pkm-confirm.md)) it found the checker sound and the $`52`$ formulas sufficient, repeated the verification for $`8`$ of the $`52`$ formulas, and judged $`P_4(4)=19`$ proved as a computer-assisted result. Both reviews were of working notes in Japanese; this English text was not reviewed. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed: Section 6 lists what was searched.

## Abstract

Let $`P_k(m)`$ be the least $`n`$ such that any $`k-1`$ caterpillars and any unrooted binary tree on the same $`n`$ labelled leaves have a common induced subtree with $`m`$ leaves. This number was studied in [1], where it is shown that $`p_{m-3}^{\,q}+1\le P_k(m)\le p_{m-1}^{\,q}+1`$ with $`q=2^{k-2}`$ and the Pell numbers $`p_i`$; its exact value for $`k\ge3`$ is question 2 of [1, Section 7]. For $`m=4`$, that is, for a common quartet, we show

```math
2^k+2\ \le\ P_k(4)\ \le\ \tfrac54\cdot2^k+1 ,
```

where the lower bound is the known value for $`k`$ caterpillars. So $`P_k(4)`$ has the order $`2^k`$, while the upper bound in [1] is $`5^{2^{k-2}}+1`$. The upper bound is attained for $`k=2`$ and $`k=3`$. For $`k=4`$ it is $`21`$, and we show with the help of a computer that $`P_4(4)=19`$. For general $`m`$ we improve the lower bound of [1] to a number that is larger than $`p_{m-3}^{\,q-1}\,p_{m-1}`$.

**Labels.** *Proof*: a complete handwritten argument is given here. *Computer-assisted*: a handwritten reduction to a finite computation, see Section 3. *Computation*: a finite check that is not used in a proof. *Literature*: quoted from the cited source.

## 1. Definitions and results

All trees are unrooted binary trees with labelled leaves. A quartet $`ab|ce`$ holds in a tree if some edge separates $`a,b`$ from $`c,e`$. For any four leaves exactly one of the three quartets holds. A *caterpillar* with the order $`x_1,\dots,x_n`$ is the tree in which $`x_px_q|x_rx_s`$ holds for $`p\lt q\lt r\lt s`$; reversing the order does not change the tree. Several trees have a common induced subtree on a set $`S`$ of leaves if and only if they have the same quartets on $`S`$. This is a standard fact; a proof in Lean 4 is in the file that belongs to [1]. We call such an $`S`$ a *common agreement set*. All sets with at most three leaves are common agreement sets.

Let $`k\ge2`$, $`m\ge4`$ and $`q=2^{k-2}`$. The number $`P_k(m)`$ is defined in the abstract, as in [1, Section 5]. So $`P_k(m)-1`$ is the largest number of leaves of a tree $`T`$ for which there are $`k-1`$ orders of the leaves such that all common agreement sets have at most $`m-1`$ leaves. For $`k=2`$ the value is $`P_2(m)=p_{m-1}+1`$ [1, Theorem 1], where $`p_1,p_2,\ldots=1,2,5,12,29,70,169,\dots`$ are the Pell numbers, $`p_{i+1}=2p_i+p_{i-1}`$. Let $`\kappa_k(m)`$ be the corresponding number for $`k`$ caterpillars. By [2, Theorem 1]

(1) $`\kappa_k(m)=(m-3)^{2q-1}(m-3+4q)+1`$.

As a caterpillar is a binary tree, $`P_k(m)\ge\kappa_k(m)`$.

**Theorem 1 (proof).** $`P_k(4)\le5\cdot2^{k-2}+1`$ for all $`k\ge2`$.

Theorem 1 and the lower bound $`2^k+2\le P_k(4)`$ below are also proved in Lean (Section 9; the lower bound since version 3). The Lean proof has not been reviewed.

With (1) for $`m=4`$, which is due to Snir and Yuster [3] (*literature*), we get $`2^k+2\le P_k(4)\le\frac54\cdot2^k+1`$. For $`k=2`$ both bounds are $`6`$. For $`k=3`$ they are $`10`$ and $`11`$, and $`P_3(4)=11`$ by the exhaustive search in [1, Section 6] (*computation*).

**Theorem 2 (proof).** Let $`m\ge4`$, $`x_1=p_{m-1}`$ and $`x_j=p_{m-3}\,x_{j-1}+2`$ for $`j\ge2`$. Then $`P_k(m)\ge x_q+1`$.

For $`m\ge5`$ this is

```math
P_k(m)\ \ge\ p_{m-3}^{\,q-1}\,p_{m-1}+2\,\frac{p_{m-3}^{\,q-1}-1}{p_{m-3}-1}+1 ,
```

and for $`m=4`$ it is $`P_k(4)\ge2q+4`$. The bound in [1, Theorem 7] is $`p_{m-3}^{\,q}+1`$.

Theorem 2 is also proved in Lean (Section 9, version 3), without the closed form above. The Lean proof has not been reviewed.

**Theorem 3 (computer-assisted).** $`P_4(4)=19`$.

*The proof of Theorem 3 uses a computer.* The lower bound is one explicit configuration with $`18`$ leaves, which can be checked by going through its $`3060`$ sets of four leaves. The upper bound is reduced by hand to the statement that $`52`$ propositional formulas are unsatisfiable. For each formula the SAT solver CaDiCaL wrote a proof in the LRAT format, and we verified these proofs with our own checker. The checker is a short program, independent of the solver, but it is not formally verified, and neither is the program that writes the formulas.

So $`P_k(4)=6,11,19`$ for $`k=2,3,4`$, whereas $`\kappa_k(4)=6,10,18`$. For $`k=5`$ the bounds are $`34\le P_5(4)\le41`$.

**Comparison of the lower bounds.** The bounds $`\kappa_k(m)`$ and $`x_q+1`$ are not comparable:

| $`m`$ | $`q`$ | $`\kappa_k(m)`$ | $`x_q+1`$ | $`p_{m-1}^{\,q}+1`$ |
|---:|---:|---:|---:|---:|
| 5 | 2 | 81 | 27 | 145 |
| 6 | 2 | 298 | 148 | 842 |
| 7 | 2 | 769 | 843 | 4901 |
| 7 | 4 | 327681 | 121275 | 24010001 |
| 8 | 2 | 1626 | 4904 | 28562 |
| 8 | 4 | 1640626 | 4123484 | 815730722 |

For fixed $`m`$ and large $`q`$ the first one is larger for $`m\le7`$ and the second one for $`m\ge8`$. For $`m=4`$ this is clear. For $`m\ge5`$ the numbers grow like $`q\,(m-3)^{2q}`$ and $`p_{m-3}^{\,q}`$, up to factors that depend only on $`m`$; we have $`p_2,p_3,p_4=2,5,12`$, which are less than $`4,9,16`$, and $`p_i\gt i^2`$ for $`i\ge5`$, by induction from $`p_5=29`$ and $`p_{i+1}\gt2p_i\gt2i^2\gt(i+1)^2`$.

## 2. Proof of Theorem 1

Two disjoint sets $`A,X`$ of leaves are *separated* in an order if all leaves of one of them are before all leaves of the other one.

**Lemma 4 (proof).** Let $`j\ge0`$, and let $`A,X`$ be disjoint sets with at least $`2^j+1`$ leaves each. For any $`j`$ orders there are $`A'\subseteq A`$ and $`X'\subseteq X`$ with at least two leaves each that are separated in all $`j`$ orders.

*Proof.* Let $`t\ge1`$ and $`|A|,|X|\ge2t+1`$. In a given order let $`a^*`$ be the leaf number $`\lceil|A|/2\rceil`$ of $`A`$ and $`x^*`$ the leaf number $`\lceil|X|/2\rceil`$ of $`X`$. If $`a^*`$ is before $`x^*`$, keep the leaves of $`A`$ up to $`a^*`$ and the leaves of $`X`$ from $`x^*`$ on; otherwise keep the leaves of $`A`$ from $`a^*`$ on and those of $`X`$ up to $`x^*`$. The two sets that we keep are separated and have at least $`t+1`$ leaves each. Subsets of separated sets are separated. So we can use the orders one after the other, and the sizes are at least $`2^j+1,\ 2^{j-1}+1,\ \dots,\ 2`$. ∎

This way of separating two sets in one order after the other is the method of Snir and Yuster [3, Section 5].

*Proof of Theorem 1.* Suppose that a tree $`T`$ with $`n\ge5q+1`$ leaves and $`k-1`$ orders have no common quartet.

(i) *No edge of $`T`$ has at least $`2q+1`$ leaves on both sides.* Otherwise Lemma 4 with $`j=k-1`$, $`2^j=2q`$, gives leaves $`a,a'`$ on one side and $`x,x'`$ on the other side that are separated in all orders. Then $`aa'|xx'`$ holds in $`T`$ and in all caterpillars.

(ii) *There is an inner vertex $`v`$ such that each of the three parts of the leaves at $`v`$ has at most $`2q`$ leaves.* By (i) each edge has a side with at most $`2q`$ leaves, and as $`n\gt4q`$, only one. Direct the edge to the other side. A finite tree has a vertex without an outgoing edge. It is not a leaf, because the edge at a leaf is directed away from it.

(iii) Let $`A,B,C`$ be the parts at $`v`$. Go through the first order until one of the parts, say $`A`$, has reached $`q+1`$ leaves. This happens, since $`n\gt3q`$. Up to this point there are $`q+1`$ leaves of $`A`$ and at most $`q`$ leaves of each of $`B`$ and $`C`$. After it there are at most $`2q-(q+1)=q-1`$ leaves of $`A`$. If there were at most $`q`$ leaves of $`B\cup C`$ after it, then $`n\le(q+1)+2q+(q-1)+q=5q`$, a contradiction. So there are at least $`q+1`$ of them.

(iv) So we have $`q+1`$ leaves of $`A`$ and at least $`q+1`$ leaves of $`B\cup C`$ that are separated in the first order. As $`q+1=2^{k-2}+1`$, Lemma 4 for the other $`k-2`$ orders gives $`a,a'\in A`$ and $`x,x'\in B\cup C`$ that are separated in all orders. The edge between $`v`$ and $`A`$ shows that $`aa'|xx'`$ holds in $`T`$ too. This is a contradiction. ∎

Steps (i) and (ii) alone only give $`n\le6q`$.

## 3. Proof of Theorem 3

*Lower bound.* Take the tree with an inner vertex at which the three rooted trees

```math
(((((0,5),(4,6)),1),2),3),\qquad ((((7,12),11),8),9),10),\qquad (((13,17),15),(14,16))
```

are attached at their roots, and the three orders

```
13  7  0 14  8  1  2  9 15  3 10 16  4 17  5 11 12  6
 8  6  5  7 16  0 15 10  1 17  9  3  2 11 14  4 13 12
 0 13 11  5 17  8  3  9 16  2 10  1 12 14 15  6  4  7
```

No quartet is common to the tree and the three caterpillars. This is checked by `programs/check_found.py` with `programs/agree.cpp`, directly from the definition, and the reviewer checked it with a separate program. So $`P_4(4)\ge19`$. This configuration and two others (`data/config18.txt`) were found with a SAT solver.

*Upper bound: reduction.* Suppose that a tree with $`19`$ leaves and three orders have no common quartet. Here $`q=4`$. As $`19\gt4q`$, step (ii) above gives a vertex with parts $`A,B,C`$ of at most $`8`$ leaves. We may assume $`|A|\ge|B|\ge|C|`$. Then the sizes are

```math
(8,8,3),\ (8,7,4),\ (8,6,5),\ (7,7,5)\ \text{ or }\ (7,6,6).
```

We use only two consequences.

(a) There are no two leaves of one part and two leaves outside this part that are separated in all three orders. (They would give a common quartet, by the edge at $`v`$.)

(b) *In each order, let $`Z`$ be the first part to reach five leaves. Before its fifth leaf there are at most four leaves of each other part, and after it at most four leaves outside $`Z`$. The same holds from the other end.* The first statement is the choice of $`Z`$. If there were five leaves outside $`Z`$ after the fifth leaf of $`Z`$, Lemma 4 for the two other orders would give four leaves as in (a). This does not use $`n\ge5q+1`$.

*The formulas.* For each of the five triples of sizes a formula in conjunctive normal form expresses (a) and (b) for three orders of $`19`$ leaves in three classes (`programs/sat3col_skel.py`). There is a variable for each order and each pair of leaves, which says which one comes first, with clauses for transitivity. Two normalizations are used: the leaves of each class are numbered as they come in the first order, and in each of the other orders leaf $`0`$ is before leaf $`18`$, which is achieved by reversing the order if necessary. For (a) there are further variables that are true if two pairs are separated in a given order and direction, and for each two pairs one clause for each choice of directions. For (b) there is one variable for each possible choice of $`Z`$ and of the numbers of leaves of the other two parts before its fifth leaf, a clause that one of them holds, and clauses that describe the first $`t`$ leaves of a class for the needed values of $`t`$. Each configuration without a common quartet gives a satisfying assignment of one of the five formulas. The tree does not occur in them except through the three classes.

*Division into cases.* The formulas for $`(7,6,6)`$ and $`(8,6,5)`$ are divided into cases by the first order (`programs/all_cases.py`). No symmetry between the cases is used.

* For $`(7,6,6)`$ only $`Z=A`$ is possible in (b), with exactly four leaves each of $`B`$ and $`C`$ before the fifth leaf of $`A`$, and the same from the other end. So between the third and the fifth leaf of $`A`$ there are the fourth leaf of $`A`$, two leaves of $`B`$ and two of $`C`$. The cases are their $`30`$ possible orders.
* For $`(8,6,5)`$ again $`Z=A`$, and the numbers of leaves of $`B`$ and $`C`$ before the fifth leaf of $`A`$ are $`(4,4)`$, $`(4,3)`$ or $`(3,4)`$, and the same from the other end. This gives nine cases. The case with $`(4,3)`$ from both ends is divided into nine cases, by the order of the three leaves between the fourth and the fifth leaf of $`A`$ and by the class of the first leaf. Together there are $`17`$ cases.

That these cases are all cases need not be taken from this argument: for each of the two triples there is one more formula, which says that none of the cases holds.

| sizes | formulas |
|---|---:|
| $`(8,8,3)`$, $`(8,7,4)`$, $`(7,7,5)`$ | 3 |
| $`(7,6,6)`$ | $`30+1`$ |
| $`(8,6,5)`$ | $`17+1`$ |
| together | 52 |

*The computation.* CaDiCaL 2.1.2 found all $`52`$ formulas unsatisfiable. For each of them it wrote an LRAT proof, that is, a list of clauses with, for each clause, the earlier clauses from which it follows by unit propagation, ending with the empty clause. The program `programs/lratcheck.cpp` reads the formula itself and checks every step; it accepts only steps by unit propagation. All $`52`$ proofs were verified. The SHA-256 values of the formulas and the answers are in `data/lrat.txt`. The proofs have between $`5516`$ and $`7032693`$ added clauses, together about $`78`$ million, and are not stored; `programs/verify_cases.sh` makes the formulas and the proofs again and checks them. ∎

*What this rests on.* The upper bound depends on the reduction above, on the program that writes the formulas, on the checker, and on the compiler and the machine. It does not depend on the correctness of the solver. The checker and the program that writes the formulas were written by us and are not formally verified. The following tests are no proofs (*computation*).

* `programs/check_checker.py` changes the LRAT proof of a small formula, which has nine steps. The checker rejected all $`48`$ proofs that we got by removing one of the earlier clauses named in a step, the proof without its last step, and the unchanged proof for a satisfiable formula.
* `programs/check_encoding.py`: $`32`$ configurations with $`17`$ or $`18`$ leaves in three classes that satisfy (a) were changed by permuting and reversing the orders. In all $`192`$ cases the formula with (a) and (b) for these sizes accepts them. After a change that violates (a) it rejects them, in $`96`$ of $`96`$ cases.

## 4. Proof of Theorem 2

For $`r\ge1`$ there is a tree with $`p_{r+1}`$ leaves $`0,1,\dots,p_{r+1}-1`$ whose agreement sets with the caterpillar of the order $`0\lt1\lt\cdots`$ have at most $`r+1`$ leaves [1, Theorem 1]. For $`r=0`$ take a single leaf; $`p_1=1`$. If such a tree is used as a rooted tree below, we divide one of its edges and take the new vertex as the root. This does not change the quartets.

*Construction.* Let $`T_0`$ be this tree for $`r=m-4`$, with $`n_0=p_{m-3}`$ leaves, and $`B_1`$ the one for $`r=m-2`$, with $`p_{m-1}`$ leaves. For $`j\ge2`$ take the rooted tree $`((z,T_0),z')`$ with two further leaves $`z,z'`$, and replace each leaf of $`T_0`$ by a copy of $`B_{j-1}`$. This is $`B_j`$. It has $`p_{m-3}|B_{j-1}|+2`$ leaves, so $`B_q`$ has $`x_q`$ leaves. We call $`z`$ the coordinate $`-1`$ and $`z'`$ the coordinate $`n_0`$. So the leaves of $`B_q`$ are words: the first letter is the coordinate at the outermost level, and it is followed by the word in the copy of $`B_{q-1}`$, unless it is $`-1`$ or $`n_0`$.

There are $`q=2^{k-2}`$ vectors in $`\lbrace1,-1\rbrace^{k-1}`$ with first component $`1`$. Assign them to the $`q`$ levels, a different one $`\varepsilon^{(l)}`$ to each level $`l=0,\dots,q-1`$, where $`l=0`$ is the outermost one. The order $`\pi_i`$ is lexicographic, where the letter at level $`l`$ is compared in the usual way if $`\varepsilon^{(l)}_i=1`$ and in the reversed way if $`\varepsilon^{(l)}_i=-1`$.

*Claim.* Every common agreement set $`Y`$ of $`B_q`$ and $`\pi_1,\dots,\pi_{k-1}`$ has at most $`m-1`$ leaves.

We prove this by induction on the number of levels, for any different vectors with first component $`1`$. For one level each $`\pi_i`$ is the usual order of the leaves of $`B_1`$ or its reversal, and the claim holds by the choice of $`B_1`$. Let there be more levels and $`|Y|\ge4`$. If all leaves of $`Y`$ have the same coordinate at the outermost level, they are in one copy, and the induction hypothesis applies. So let the set $`K`$ of their coordinates have at least two elements. Reverse the orders $`\pi_i`$ with $`\varepsilon^{(0)}_i=-1`$. This does not change the caterpillars, and now in all orders the coordinates come in the usual order.

(1) *If two leaves $`y,y'`$ of $`Y`$ have the same coordinate $`x`$, then $`x`$ is the smallest or the largest element of $`K`$.* Otherwise there are $`u,v\in Y`$ with coordinates smaller and larger than $`x`$. In the orders $`y,y'`$ are between $`u`$ and $`v`$, so $`u`$ forms a pair with $`y`$ or $`y'`$. But in the tree the copy at $`x`$ is separated by one edge, and $`yy'|uv`$ holds.

(2) *No three leaves of $`Y`$ have the same coordinate.* Suppose that $`y_1,y_2,y_3\in Y`$ have the coordinate $`x`$, and let $`w\in Y`$ have another one. In the tree exactly one of the three, say $`y_1`$, forms a pair with $`w`$ in the quartet of the four leaves. If the coordinate of $`w`$ is smaller than $`x`$, then $`w`$ is before the three leaves in all orders, so $`y_1`$ is the first of the three in all orders. If it is larger, $`y_1`$ is the last one in all orders. Let $`l\ge1`$ be the first level at which $`y_1`$ and $`y_2`$ differ. (There is one, because no word is the beginning of another one.) In the order $`\pi_i`$, reversed as above, they are compared at this level with the sign $`\varepsilon^{(l)}_i\varepsilon^{(0)}_i`$. For $`i=1`$ this is $`1`$, and as $`\varepsilon^{(l)}\ne\varepsilon^{(0)}`$, it is $`-1`$ for some $`i`$. So $`y_1`$ is before $`y_2`$ in one of the orders and after $`y_2`$ in another one, a contradiction.

(3) *At most $`m-3`$ elements of $`K`$ are leaves of $`T_0`$.* Take one leaf of $`Y`$ for each of them. On these leaves $`B_q`$ induces the same quartets as $`T_0`$ on the coordinates, and all orders are the usual order of the coordinates. So these coordinates form an agreement set of $`T_0`$, which has at most $`m-3`$ elements.

By (1) and (2), $`|Y|`$ is $`|K|`$ plus the number of those among the smallest and the largest element of $`K`$ that belong to two leaves of $`Y`$. If the smallest one belongs to two leaves, it is a leaf of $`T_0`$ and $`-1\notin K`$. So $`-1\in K`$ and a doubled smallest element together contribute at most $`1`$. The same holds for $`n_0`$ and the largest element. With (3) we get $`|Y|\le(m-3)+2=m-1`$. ∎

## 5. Computation

None of this is used in a proof. The outputs are in `data/`.

* `programs/check_upper4.py` checks the steps of the proof of Theorem 1 on random trees and orders for $`k\le5`$: Lemma 4 in $`2000`$ cases, step (i) in $`5445`$, steps (ii) to (iv) in $`555`$. There was no exception. Controls: with one leaf less on each side Lemma 4 fails for one and two orders, and with $`n=5q=10`$ leaves the cut of step (iii) fails for $`2501`$ of $`20000`$ random orders.
* `programs/check_lower.py` computes the largest common agreement set of the configuration in Section 4. It has $`m-1`$ leaves in all cases tried, $`(m,k)=(4,3),(5,3),(6,3),(4,4),(5,4),(4,5)`$, with up to $`147`$ leaves. Controls: if $`z`$ and $`z'`$ are replaced by copies as well, or if a larger tree is taken for $`T_0`$, the largest set has at least $`m`$ leaves.
* `programs/check_steps_lower.py` checks (1), (2), (3) and the last step of Section 4 for all common agreement sets with at least four leaves: for $`(m,k)=(5,3)`$ completely, and for $`(6,3)`$, $`(5,4)`$, $`(7,3)`$ in four random restrictions to $`44`$ leaves each. There was no exception. Control: if all levels have the same vector, (2) and the claim fail.
* `programs/count_dp.cpp`: the proof of Theorem 1 uses only the numbers of leaves of the three parts before and after a cut. The program follows these numbers through all orders, with a free choice of the cuts, and computes which numbers are excluded in this way. For three orders $`20=5q`$ leaves are not excluded, although by Theorem 3 there is no configuration with $`19`$ leaves. So a better bound than $`5q`$ needs more than these numbers.

## 6. Earlier work and searches

*The notes [1] and [2].* The number $`P_k(m)`$, its bounds for all $`m`$, and the case $`k=2`$ are in [1]; the values $`\kappa_k(m)`$ are in [2].

*Common quartets (literature).* Let $`h(k)`$ be the least $`n`$ such that any $`k`$ binary trees on the same $`n`$ leaves have a common quartet. Then $`P_k(4)\le h(k)`$. The abstract of Jandhyala [4] states $`h(2)=6`$, $`h(3)=14`$ (with an exhaustive search and checked LRAT proofs), $`2^k+2\le h(k)\le2\cdot3^{k-1}+1`$ for all $`k`$, and four trees with $`21`$ leaves without a common quartet, so $`h(4)\ge22`$; it also mentions later improvements by others. So $`P_k(4)\lt h(k)`$ for $`k=3`$ and $`k=4`$, and Theorem 1 is about a smaller number than these bounds. That $`h(k)=2^k+2`$ holds if all $`k`$ trees are caterpillars is due to Snir and Yuster [3, Section 5].

*Methods.* Separating two sets in one order after the other is the method of [3, Section 5], where a similar proof by Alon and Maass is cited. That a tree has a vertex as in step (ii) is a well-known kind of argument; [3] refers to a classical result of Jordan. The additional step here is the cut in the first order by the numbers of leaves of the three parts.

*Searches on 25 December 2026 (JST).* DataCite, titles, 04:17 and again 05:40 with the same numbers of hits: agreement subtree or agreement subtrees; quartet with caterpillar or with phylogenetic trees; common quartet; caterpillar with common or agreement subtrees; phylogenetic with satisfiability. We read the titles and found nothing on several caterpillars and one binary tree besides the sources above. The reviewer of the first draft made no search. None of this shows that there is no earlier result. Novelty is not claimed.

## 7. What remains open here

1. The value of $`P_5(4)`$, which is between $`34`$ and $`41`$, and whether $`P_k(4)/2^k`$ converges. A limit would be between $`1`$ and $`\frac54`$.
2. Better upper bounds for $`m\ge5`$. There the best one that we know is still $`p_{m-1}^{\,q}+1`$ from [1]. The proof of Theorem 1 uses only separated pairs, while for $`m\ge5`$ one also needs leaves between the two pairs.

## 8. Review

* [ANS-646](../../reviews/ANS-646-codex-pkm-note.md) (OpenAI Codex, 25 December 2026, not blind), on a first draft in the form of a working note in Japanese. It found Theorems 1 and 2 (Theorems A and B there), the lower bound of Theorem 3 and the reduction of its upper bound proved. For the equality $`P_4(4)=19`$ (Theorem C there) it asked for an independent verification of the unsatisfiability. That draft used $`23`$ formulas, for which symmetries of the first order were used in the division into cases. The reviewer repeated the computation for Theorem 2 with separate programs, checked the $`18`$-leaf configurations and parts of the encoding, and did not repeat the runs of the solver.
* After this report the proofs of the $`23`$ formulas were verified with `lratcheck.cpp`; the division into $`52`$ formulas, which uses no symmetry between the cases, was made and verified in the same way; and the changes of the text that the report recommends were made.
* [ANS-648](../../reviews/ANS-648-codex-pkm-confirm.md) (OpenAI Codex, 25 December 2026, not blind), a confirmation of the changed parts in a second draft of the note. It found the checker sound for proofs that use unit propagation only, and the reduction to $`52`$ formulas proved, including that the cases are complete. It made all formulas again and compared their SHA-256 values, repeated the runs of the solver and the checker for $`8`$ of the $`52`$ formulas, and checked three of these proofs with a second checker of its own. It did not repeat the other $`44`$ runs. Its conclusion is that $`P_4(4)=19`$ is proved as a computer-assisted result.
* *Corrected after the second report:* the script now ends with an error if a proof is not verified (before, one had to read its output); the test of the checker is described by the number of different changes, and its program is included; and the text says that symmetry is avoided only in the division into cases, while the numbering of the leaves and the direction of the orders are still normalized.

The statements and proofs of the present text are those of the reviewed drafts. The English wording, the comparison of the lower bounds for large $`q`$ at the end of Section 1, and the comparison with the literature in Section 6 were not reviewed. The Lean proofs of Theorem 1, of the lower bound and of Theorem 2 (Section 9), added in versions 2 and 3, were not reviewed either.

## 9. The Lean proofs of Theorems 1 and 2 (versions 2 and 3)

The file `lean/P4.lean` contains a proof of Theorem 1 and, since version 3 of this note, of the lower bound $`2^k+2\le P_k(4)`$ and of Theorem 2, in Lean 4 with Mathlib, without `sorry` and with the standard axioms only (`propext`, `Classical.choice`, `Quot.sound`). The Lean proof was written by Claude and compiled twice by Claude. It was not reviewed. `lean/README.md` has the details, the versions of Lean and Mathlib, and how to check the file.

*The definitions.* The first part of the file is the Lean file of [1], unchanged (its version 7). The definitions are taken from there.

- A tree is a rooted binary tree with distinct natural numbers at the leaves, read as an unrooted tree by forgetting the root.
- There are $`k-1=K+1`$ caterpillars. The first one has the order of the natural numbers, and the others are given by maps that are injective on the leaves. By renaming the leaves this covers arbitrary caterpillars and an arbitrary tree.
- A common agreement set is defined as in the text: the tree and all caterpillars induce the same unrooted tree on it (`AgreeAllT`).
- $`P_k(m)`$ is the least $`n`$ such that every tree with at least $`n`$ leaves and any $`k-1`$ caterpillars on its leaves have a common agreement set of $`m`$ leaves (`PKnumT K m`, with $`k=K+2`$).

[1] proves in Lean that this definition of agreement is equivalent to the agreement of all quartets.

*The statements.* `P4_upper` says that $`P_k(4)\le5\cdot2^{k-2}+1`$, written `PKnumT K 4 ≤ 5 * 2 ^ K + 1`. `P4_lower` says that $`2^k+2\le P_k(4)`$, written `2 ^ (K + 2) + 2 ≤ PKnumT K 4`, and `P4_bounds` states both. These statements have no subtraction of natural numbers. `T2_lower` says that $`P_k(m)\ge x_q+1`$ for $`m\ge4`$, written `T2.xs m (2 ^ K) + 1 ≤ PKnumT K m`, where `T2.xs m j` is $`x_j`$; the subtractions $`m-1`$ and $`m-3`$ in it are exact for $`m\ge4`$. The closed form for $`m\ge5`$ after Theorem 2 is not in the file.

*The proof of the upper bound* follows Section 2.

- *Lemma 4* (`lemma4`) is proved by induction on the number of orders, with one order at a time. In one order the leaves are gone through until one of the two sets has $`t+1`$ leaves; then the other set has at most $`t`$ leaves up to this point, since a position holds only one leaf. The same lemma, for three sets, gives step (iii).
- *Step (i).* An edge of the tree is a rooted subtree, with the leaves outside as the other side.
- *Step (ii).* The vertex $`v`$ is found by going down from the root into a child with more than $`2q`$ leaves, as long as there is one.
- *Four leaves.* That four leaves with the quartet $`aa'|xx'`$ in the tree and in all caterpillars form a common agreement set is checked for all orderings of the four leaves.

*The lower bound (version 3).* The text takes it from (1) for $`m=4`$: there are $`k`$ caterpillars on $`2^k+1`$ leaves that agree on no four leaves. The Lean file contains a part of the Lean file of [2] that proves this, copied without change but with the declarations that are not needed left out. The $`k`$ caterpillars are turned into one tree and $`k-1`$ caterpillars as in the definition of $`P_k(4)`$: the tree is the last caterpillar, as a binary tree.

*Theorem 2 (version 3)* follows Section 4. The leaves of $`B_j`$ are numbered so that the order of the natural numbers is the lexicographic order of the words, with $`z`$ and $`z'`$ as the coordinates $`-1`$ and $`n_0`$. The $`2^{k-2}`$ vectors with first component $`1`$ are the directions of the $`k-2`$ orders other than the first one, which is increasing at every level. The claim is proved by induction on the number of levels, with the parts (1), (2) and (3) and the count of the text. In (2) the file does not use the first level at which two leaves differ, but the equivalent fact that two leaves of one copy are ordered as in one of the vectors of the inner levels, which differ from the vector of the outer level.

*Not in Lean.* The following are not in the file:

- the upper bound in (1), and (1) for $`m\ge5`$;
- the closed form after Theorem 2;
- Theorem 3;
- the comparison of the lower bounds;
- the computations.

## References

1. [*Common subtrees of caterpillars and one binary tree*](../common-subtrees-caterpillars-and-a-tree/paper.md), AMR-2026-062 (2026).
2. [*The number of leaves that force a common subtree of caterpillars*](../common-subtrees-of-caterpillars-exact/paper.md), AMR-2026-060 (2026).
3. S. Snir and R. Yuster, *Simultaneous separation in bounded degree trees*, arXiv:2602.23096v1 (2026).
4. V. Jandhyala, *Common quartets of several phylogenetic trees: h(3) = 14 and exponential bounds for h(k)*, doi:10.5281/zenodo.24406672 (2026); quoted from the abstract.

## Changes

- Version 3 (2026-12-25): Lean proofs of the lower bound $`2^k+2\le P_k(4)`$ and of Theorem 2 (version 3 of `lean/P4.lean`, Section 9), and the notes on them in the status, after Theorems 1 and 2 and in Sections 8 and 9. The statements, the proofs in the text, the programs and the data are unchanged.
- Version 2 (2026-12-25): a Lean proof of Theorem 1 (`lean/`, Section 9), and the notes on it in the status, after Theorem 1 and in Section 8. The statements, the proofs in the text, the programs and the data are unchanged.
- Version 1 (2026-12-25): first public version.
