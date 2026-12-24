# Common subtrees of caterpillars and one binary tree

2026-12-25 (version 2). Version 2 adds a Lean proof of Theorem 1 and of the first statement of Corollary 2 (`lean/`, Section 10). The statements and the proofs in the text are those of version 1. The changes of version 2 have not been reviewed.

> **Status.** AMR-2026-062. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed drafts with the same statements and proofs and found all of them proved: Sections 1 to 4 in [ANS-616](../../reviews/ANS-616-codex-onecat-pell.md) and Section 5 in [ANS-622](../../reviews/ANS-622-codex-onecat-v3.md). The changes made after these reports were checked in a confirmation review and found correct ([ANS-627](../../reviews/ANS-627-codex-062-confirm.md)); see Section 9. The reviewer also checked small cases with its own programs; no proof uses them. Theorem 1 and the first statement of Corollary 2 are also proved in Lean 4 (folder `lean`, see Section 10); the Lean file was not reviewed. Theorem 3 and the results of Section 5 are not proved in Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed: Section 8 lists what was searched. What is said here about the theses of Humphries and of Kleinman is taken from the review reports; we have not read these theses ourselves.

## Abstract

Let $P(m)$ be the least $n$ such that any caterpillar and any unrooted binary tree on the same $n$ labelled leaves have a common induced subtree with $m$ leaves. We show for all $m\ge4$

```math
P(m)=p_{m-1}+1,
```

where $p_1,p_2,\ldots=1,2,5,12,29,70,\dots$ are the Pell numbers, $p_{i+1}=2p_i+p_{i-1}$. So $P(4)=6$, $P(5)=13$, $P(6)=30$, $P(7)=71$. For $n$ leaves the largest common subtree that can be guaranteed has $\log n/\log(1+\sqrt2)+O(1)$ leaves; this is $0.786\ldots\cdot\log_2n$, where the bounds $\frac13\log_2n$ and $2\log_2n$ were known. For rooted trees we show a similar exact result for monotone chains, with the Delannoy numbers. For $k-1$ caterpillars and one binary tree the least number of leaves is between $`p_{m-3}^{\,q}+1`$ and $`p_{m-1}^{\,q}+1`$ with $q=2^{k-2}$, so for fixed $k$ the guaranteed size is $\log n/(2^{k-2}\log(1+\sqrt2))+O(1)$.

**Labels.** *Proof*: a complete handwritten argument is given here. *Computation*: a finite check by the enclosed programs, not used in a proof. *Literature*: quoted from the cited source. *Lean*: also proved in the file `lean/OneCat.lean`, see Section 10.

## 1. Definitions and results

The leaves are distinct integers, and the caterpillar is the unrooted binary tree in which $ab|ce$ holds for all $a\lt b\lt c\lt e$. By renaming the leaves every caterpillar has this form. Let $T$ be any unrooted binary tree on the same leaves. A set $S$ of leaves is an *agreement set* if $T$ and the caterpillar induce the same tree on $S$. All sets with at most three leaves are agreement sets. A set $S=\lbrace c_1\lt\dots\lt c_s\rbrace$ with $s\ge4$ is an agreement set if and only if

(1) along the path of $T$ from $c_1$ to $c_s$ the leaves $c_2,\dots,c_{s-1}$ branch off at different vertices and in this order.

(Both conditions say that $T|S$ is the caterpillar with the order $c_1,\dots,c_s$.) For $s=3$ condition (1) always holds.

For $r\ge1$ let $U(r)$ be the largest number of leaves of a tree $T$ all of whose agreement sets have at most $r+1$ leaves. The tree with two leaves is one edge. As all sets of three leaves are agreement sets, $U(1)=2$. We have $P(m)=U(m-2)+1$ for $m\ge4$.

**Theorem 1 (proof; Lean).** $U(r)=p_{r+1}$ for all $r\ge1$. Equivalently, $P(m)=p_{m-1}+1$ for all $m\ge4$.

**Corollary 2 (proof; first statement also Lean).** Let $g(n)$ be the largest $m$ such that every caterpillar and every binary tree on the same $n$ leaves have a common subtree with $m$ leaves. For $m\ge4$ we have $g(n)=m$ exactly for $p_{m-1}\lt n\le p_m$. So $g(n)=\dfrac{\log n}{\log(1+\sqrt2)}+O(1)$.

*Proof.* The first statement is Theorem 1, because $g(n)\ge m$ if and only if $n\ge P(m)$. The second one follows from $p_i=\big((1+\sqrt2)^i-(1-\sqrt2)^i\big)/(2\sqrt2)$. ∎

*Literature.* Martin and Thatte [1, Proposition 13] show $g(n)\ge\frac13\log_2n$, following Steel and Székely [2], and for the upper bound they mention that a balanced tree has no caterpillar with more than $2\log_2n$ leaves [1, Section 1]. Here $1/\log_2(1+\sqrt2)=0.7864\ldots$. For two arbitrary trees Markin [3] showed that the guaranteed size is still of the order $\log n$. The upper bound for $g(n)$ holds for two arbitrary trees as well; the lower bound does not follow from Theorem 1.

*Rooted trees.* Let $R$ be a rooted binary tree whose leaves are distinct integers. An *increasing chain with $a$ steps* is a set of leaves $x_1\lt x_2\lt\dots\lt x_a\lt w$ such that for each $i$ the leaf $x_i$ is separated from all later ones, that is, the triple $x_i|yz$ holds for any two later leaves $y,z$. Going down from the root to $w$, one leaves $x_1$ first, then $x_2$, and so on. A *decreasing chain* is defined in the same way with $x_1\gt x_2\gt\dots\gt x_a\gt w$. Let $a(R)$ and $d(R)$ be the largest numbers of steps of increasing and decreasing chains. A single leaf has $a=d=0$, and a tree with at least two leaves has $a,d\ge1$. Both numbers can only decrease if leaves are removed.

Let $D(a,d)$ be the Delannoy numbers: $D(a,0)=D(0,d)=1$ and $D(a,d)=D(a,d-1)+D(a-1,d)+D(a-1,d-1)$ for $a,d\ge1$.

**Theorem 3 (proof).** The largest number of leaves of a rooted binary tree $R$ with $a(R)\le a$ and $d(R)\le d$ is $D(a,d)$, for all $a,d\ge0$.

The trees $R(a,d)$ that attain this number are used in Section 3. The upper bound in Theorem 3 is not used for Theorem 1. The results for several caterpillars are in Section 5.

## 2. Rooted trees: proof of Theorem 3

*Upper bound.* We use induction on the number of leaves. If $R$ is a single leaf, there is nothing to show. Otherwise $a,d\ge1$, and $R$ has two subtrees $R_1,R_2$ at the root. We use the following: if $x$ is a leaf of $R_1$ and $C$ is an increasing chain of $R_2$ all of whose leaves are larger than $x$, then $x$ followed by $C$ is an increasing chain with one more step; and similarly for decreasing chains, and with $R_1$ and $R_2$ exchanged.

*Case 1: the smallest leaf $\mu$ of $R$ is in $R_1$ and the largest leaf $M$ in $R_2$ (or conversely).* Then $a(R_2)\le a-1$ because of $\mu$, and $d(R_1)\le d-1$ because of $M$. By induction $R$ has at most $D(a,d-1)+D(a-1,d)\le D(a,d)$ leaves.

*Case 2: $\mu$ and $M$ are both in $R_1$ (or both in $R_2$).* Then $a(R_2)\le a-1$ and $d(R_2)\le d-1$, so $R_2$ has at most $D(a-1,d-1)$ leaves. Let $y$ be any leaf of $R_2$. Let $R_1^+$ and $R_1^-$ be the trees induced on the leaves of $R_1$ that are larger or smaller than $y$. Because of $y$ we have $a(R_1^+)\le a-1$ and $d(R_1^-)\le d-1$. So $R_1$ has at most $D(a-1,d)+D(a,d-1)$ leaves, and together there are at most $D(a,d)$. ∎

*Lower bound.* Let $R(a,0)=R(0,d)$ be a single leaf. For $a,d\ge1$ take disjoint copies $A$ of $R(a,d-1)$, $M$ of $R(a-1,d-1)$ and $H$ of $R(a-1,d)$ such that all leaves of $A$ are smaller than those of $M$, and these smaller than those of $H$. Let $R(a,d)=((A,H),M)$: one subtree at the root is $M$, and the other one has the two subtrees $A$ and $H$. It has $D(a,d)$ leaves.

Consider an increasing chain $x_1\lt\dots\lt w$. If it is contained in one of $A,M,H$, it has at most $a$ steps by induction. Otherwise the first vertex where it branches is the root or the root of $(A,H)$, and there $x_1$ is on one side and all the others are on the other side. If $x_1\in M$, the others are larger, so they are in $H$, and there are at most $1+(a-1)$ steps. If $x_1$ is in $A$ or $H$ and the others in $M$, there are at most $1+(a-1)$ steps. If $x_1$ is in one of $A,H$ and the others in the other one, they are in $H$, and there are at most $1+(a-1)$ steps. For decreasing chains exchange the roles of $A$ and $H$. ∎

## 3. The lower bound

*The sum.* Put $q_r=\sum_{j=0}^rD(r-j,j)$. The recursion of the Delannoy numbers holds also for $a=0$ or $d=0$, $(a,d)\ne(0,0)$, if $D$ is $0$ for negative arguments. So $q_r=2q_{r-1}+q_{r-2}$ for $r\ge2$, with $q_0=1$, $q_1=2$, and $q_r=p_{r+1}$.

*The tree.* Let $X_j$ be a copy of $R(r-j,j)$ for $0\le j\le r$, with all leaves of $X_j$ smaller than those of $X_{j+1}$. For $r\ge1$ take a path and attach $X_0,X_1,\dots,X_r$ to it in this order, each at its root; the first and the last one are single leaves at the ends of the path. The resulting unrooted tree $T$ has $p_{r+1}$ leaves.

Let $S$ be an agreement set with $s\ge4$ leaves. We can write $S=\lbrace c_1\lt\dots\lt c_s\rbrace$, where along the path of $T$ from $c_1$ to $c_s$ the leaves $c_2,\dots,c_{s-1}$ branch off in this order, at different vertices. Let $c_1\in X_i$ and $c_s\in X_j$. Then $i\le j$, and all leaves of $S$ are in $X_i\cup\dots\cup X_j$.

If $i\lt j$, then each $X_l$ with $i\lt l\lt j$ is attached to the path from $c_1$ to $c_s$ at one vertex, so it contains at most one leaf of $S$. The leaves of $S$ in $X_i$ form a decreasing chain, with $c_1$ as the last leaf, so there are at most $i+1$ of them. Those in $X_j$ form an increasing chain, and there are at most $r-j+1$. Together $s\le(i+1)+(r-j+1)+(j-i-1)=r+1$.

If $i=j$, then $S\subset X_j$. Let $v$ be the last common vertex of the paths from the root of $X_j$ to $c_1$ and to $c_s$. Let $S_1$ and $S_2$ be the sets of leaves of $S$ below $v$ on the side of $c_1$ and of $c_s$. They form a decreasing chain with $|S_1|-1$ steps and an increasing one with $|S_2|-1$ steps, and all leaves of $S_1$ are smaller than those of $S_2$. At most one leaf $z$ of $S$ is not below $v$, and then $S_1\lt z\lt S_2$. Put $z$ in front of $S_2$ and in front of $S_1$, or, if there is no $z$, the largest leaf of $S_1$ in front of $S_2$ and the smallest leaf of $S_2$ in front of $S_1$. This gives an increasing chain with $|S_2|$ steps and a decreasing one with $|S_1|$ steps in $X_j$. So $|S_2|\le r-j$, $|S_1|\le j$ and $s\le r+1$. ∎

So $U(r)\ge p_{r+1}$ for $r\ge2$, and for $r=1$ this is clear.

## 4. The upper bound

We show $U(2)\le5$ and $U(r)\le2U(r-1)+U(r-2)$ for $r\ge3$. With $U(1)=2$ this gives $U(r)\le p_{r+1}$.

**Lemma 4 (proof; also literature; Lean).** $U(2)\le5$: if $T$ has six leaves, there is an agreement set with four leaves.

*Proof.* This is known even for any two trees, see [4, Section 5]. Here is a proof for our case. Let the leaves be $1,\dots,6$. If $T$ is a caterpillar, the statement is [6, Theorem 1] for two caterpillars and $m=4$. Otherwise $T$ has three cherries, and for a cherry $\lbrace a,b\rbrace$ and any two other leaves $c,e$ the quartet $ab|ce$ holds in $T$. So it is enough to find a cherry and two other leaves that are both larger or both smaller than its two leaves. Let $\lbrace p,6\rbrace$ be a cherry. If $p\ge3$, take the leaves $1,2$. Let $p=1$, and let $q$ be the partner of $2$. If $q\le4$, take $\lbrace2,q\rbrace$ and $5,6$; if $q=5$, take the cherry $\lbrace3,4\rbrace$ and $1,2$. Let $p=2$. If the partner of $1$ is at most $4$, take this cherry and $5,6$. Otherwise it is $5$, and then $\lbrace3,4\rbrace$ is a cherry, and we take $1,2$. ∎

Now let $r\ge3$, and let $T$ be a tree with at least $4$ leaves all of whose agreement sets have at most $r+1$ leaves. For a leaf $c$ let $v_c$ be its neighbour. The other two edges at $v_c$ lead to two *branches*; these are nonempty disjoint sets of leaves which together contain all leaves except $c$. We consider a branch as a rooted tree, with the root next to $v_c$. We use the following extension, which follows from (1).

(2) Let $B,B'$ be the two branches of $c$, let $B$ contain a decreasing chain $y_1\gt\dots\gt y_i$ with leaves smaller than $c$, $i\ge1$, and let $B'$ contain an increasing chain $z_1\lt\dots\lt z_j$ with leaves larger than $c$, $j\ge1$. Then $\lbrace y_i,\dots,y_1,c,z_1,\dots,z_j\rbrace$ is an agreement set, so $i+j\le r$.

(Here a chain is given with all its leaves, the last one included; a chain with $i$ leaves has $i-1$ steps. Any single leaf and any two leaves form a chain in the suitable order. For $i=j=1$ the inequality is trivial.)

*The types of leaves.* We call $c$

* *upper-free* if, whenever one branch of $c$ contains a leaf smaller than $c$, the other branch contains a leaf larger than $c$;
* *lower-free* if, whenever one branch of $c$ contains a leaf larger than $c$, the other branch contains a leaf smaller than $c$;
* *mixed* if both branches contain leaves smaller than $c$ and leaves larger than $c$.

A mixed leaf is upper-free and lower-free.

(3) *Every leaf is upper-free or lower-free.* Suppose that $c$ is neither. Then there is a branch $B_1$ with a leaf smaller than $c$ such that all leaves of the other branch $B_1'$ are smaller, and a branch $B_2$ with a leaf larger than $c$ such that all leaves of the other branch $B_2'$ are larger. Then $B_2'\ne B_1'$, so $B_2'=B_1$, which contains a smaller leaf. This is a contradiction.

(4) *If both branches of $c$ contain smaller leaves, then $c$ is lower-free, and $c$ is upper-free only if it is mixed.* The first part is clear. If $c$ is upper-free, both branches contain larger leaves too. The same holds with "smaller", "larger" and "lower", "upper" exchanged.

A mixed leaf $c$ is called *top-critical* if one of its branches contains a decreasing chain with $r-1$ leaves, all smaller than $c$, and *bottom-critical* if one of its branches contains an increasing chain with $r-1$ leaves, all larger than $c$.

**Lemma 5 (proof; Lean).** Let $S$ be an agreement set with $r+1$ leaves. Then (a) $S$ contains a leaf that is not upper-free or that is mixed and top-critical; (b) $S$ contains a leaf that is not lower-free or that is mixed and bottom-critical.

*Proof.* By symmetry it is enough to show (a). Let $S=\lbrace c_1\lt\dots\lt c_{r+1}\rbrace$ as in (1), let $c=c_{r+1}$, and let $w$ be the vertex where $c_r$ branches off from the path from $c_1$ to $c$.

*Case 1: $v_c\ne w$.* Then all other leaves of $S$ are in the same branch of $c$, and they are smaller than $c$. Suppose that $c$ is upper-free. Then the other branch contains a leaf $z\gt c$. On the path from $c_1$ to $z$ the leaves $c_2,\dots,c_r$ branch off as before and then $c$ at $v_c$. So $S\cup\lbrace z\rbrace$ is an agreement set with $r+2$ leaves, a contradiction. So $c$ is not upper-free.

*Case 2: $v_c=w$.* Then $c_r$ is in one branch of $c$ and $c_1,\dots,c_{r-1}$ are in the other one, where $c_{r-1}\gt\dots\gt c_1$ is a decreasing chain. All these leaves are smaller than $c$. By (4) $c$ is not upper-free, or it is mixed, and then it is top-critical. ∎

**Proposition 6 (proof; Lean).** $U(r)\le2U(r-1)+U(r-2)$ for $r\ge3$.

*Proof.* Divide the leaves of $T$ into three sets:

* $M$: the mixed leaves that are top-critical and bottom-critical;
* $L$: the upper-free leaves that are not both mixed and top-critical;
* $H$: all other leaves. These are the leaves that are not upper-free, and the mixed leaves that are top-critical and not bottom-critical.

By Lemma 5(a) $L$ contains no agreement set with $r+1$ leaves. The leaves of $H$ are lower-free, by (3), and none of them is mixed and bottom-critical, as a leaf that is not upper-free is not mixed. So by Lemma 5(b) $H$ contains no agreement set with $r+1$ leaves. A subset of an agreement set is an agreement set, so all agreement sets in $L$ and in $H$ have at most $r$ leaves. Hence $|L|,|H|\le U(r-1)$.

*The leaves in $M$.* Let $y\in M$. Let $B$ be a branch of $y$ with a decreasing chain of $r-1$ leaves smaller than $y$, and $B'$ the other one. By (2) an increasing chain in $B'$ with leaves larger than $y$ has at most one leaf. As two leaves always form such a chain, and $y$ is mixed, $B'$ contains exactly one leaf $z_y$ larger than $y$. In the same way one of the two branches contains an increasing chain of $r-1\ge2$ leaves larger than $y$, and the other one contains exactly one leaf smaller than $y$. The former is not $B'$, so it is $B$, and $B'$ contains exactly one leaf $x_y$ smaller than $y$. So $B'=\lbrace x_y,z_y\rbrace$ is a cherry, $x_y\lt y\lt z_y$, and the set $C_y=\lbrace x_y,y,z_y\rbrace$ is separated from all other leaves by one edge.

The leaves $x_y$ and $z_y$ are not in $M$, because one of their branches has only one leaf and they are not mixed. If $y\ne y'$ are in $M$, then $C_y\cap C_{y'}=\emptyset$: a common leaf would be in the cherry of both, so $x_y=x_{y'}$ and $z_y=z_{y'}$, and $y$, $y'$ would both branch off at the vertex next to this cherry. So this vertex would have the neighbours $y$, $y'$ and the vertex of the cherry, and $T$ would have only four leaves; but the branch $B$ of $y$ has at least $r\ge3$ leaves.

Suppose that $M$ contains an agreement set $S=\lbrace c_1\lt\dots\lt c_r\rbrace$. Let $x$ be the leaf $x_y$ for $y=c_1$, and $z$ the leaf $z_y$ for $y=c_r$. On the path from $x$ to $z$ first $c_1$ branches off, then $c_2,\dots,c_{r-1}$ as in (1), because they are not in $C_{c_1}\cup C_{c_r}$, and then $c_r$. As $x\lt c_1$ and $c_r\lt z$, the set $S\cup\lbrace x,z\rbrace$ is an agreement set with $r+2$ leaves. This is a contradiction. So all agreement sets in $M$ have at most $r-1$ leaves, and $|M|\le U(r-2)$. ∎

In the tree of Section 3 the three sets have exactly $p_r$, $p_{r-1}$ and $p_r$ leaves for $3\le r\le7$ (*computation*).

## 5. Several caterpillars and one binary tree

Let $k\ge2$ and $q=2^{k-2}$. Let $P_k(m)$ be the least $n$ such that any $k-1$ caterpillars and any unrooted binary tree on the same $n$ labelled leaves have a common induced subtree with $m$ leaves. So $P_2(m)=P(m)=p_{m-1}+1$. Let $g_k(n)$ be the largest $m$ such that a common subtree with $m$ leaves always exists.

**Theorem 7 (proof).** For all $k\ge2$ and $m\ge4$

```math
p_{m-3}^{\,q}+1\ \le\ P_k(m)\ \le\ p_{m-1}^{\,q}+1 ,\qquad q=2^{k-2}.
```

**Corollary 8 (proof).** Let $n\ge2$, and let $L$ be the largest $m$ with $p_{m-1}^{\,q}\lt n$. If $L\ge4$, then $L\le g_k(n)\le L+2$. For fixed $k$

```math
g_k(n)=\frac{\log n}{2^{k-2}\log(1+\sqrt2)}+O(1).
```

*Proof.* We have $g_k(n)\ge m$ if and only if $n\ge P_k(m)$. By Theorem 7 $P_k(L)\le p_{L-1}^{\,q}+1\le n$, and $P_k(L+3)\ge p_L^{\,q}+1\gt n$. ∎

**Types.** Let the caterpillars have the leaf orders $\pi_1,\dots,\pi_{k-1}$. A *type* is a vector $\varepsilon\in\lbrace1,-1\rbrace^{k-1}$ with $\varepsilon_1=1$; there are $q$ types. For leaves $x\ne y$ with $x$ before $y$ in $\pi_1$, the type of the pair is given by $\varepsilon_i=1$ if $x$ is before $y$ in $\pi_i$, and $\varepsilon_i=-1$ otherwise. For a type $\varepsilon$ write $x\lt_\varepsilon y$ if $x$ is before $y$ in $\pi_1$ and the pair has type $\varepsilon$. This is a partial order, because it is the intersection of the linear orders $\pi_i$ (for $\varepsilon_i=1$) and reversed $\pi_i$ (for $\varepsilon_i=-1$). Each pair is comparable in exactly one of the $q$ partial orders.

On a chain of $\lt_\varepsilon$ all orders $\pi_i$ are equal to $\pi_1$ or its reversal. So all the caterpillars induce the same tree on it.

**Upper bound.** Let $T$ be a tree and $r=m-2$, and suppose that no $m$ leaves are a common agreement set. Let $C$ be a chain of $\lt_\varepsilon$. A subset of $C$ on which $T$ agrees with the first caterpillar is a common agreement set of all $k$ trees, so it has at most $r+1$ leaves. By Theorem 1 $|C|\le U(r)=p_{r+1}$. So the leaves can be divided into at most $p_{r+1}$ antichains of $\lt_\varepsilon$ (Mirsky's theorem [8]): put $x$ into the class number $i$ if the longest chain with the last element $x$ has $i$ leaves; if $x\lt_\varepsilon y$, the number of $y$ is larger. Do this for each of the $q$ types. Two different leaves are comparable for one of the types, so they are in different antichains for this type. Hence there are at most $p_{r+1}^{\,q}$ leaves. ∎

**Lower bound.** For $m=4$ the bound is $P_k(4)\ge2$, which is clear. Let $m\ge5$, $r'=m-4\ge1$ and $N=p_{r'+1}=p_{m-3}$. By Theorem 1 there is a tree $T_0$ with the leaves $0,\dots,N-1$ whose agreement sets with the order $0\lt1\lt\dots\lt N-1$ have at most $r'+1$ leaves. Let the leaves of $T$ be the words $w=(w_1,\dots,w_q)$ with $0\le w_j\lt N$. Make $T_0$ into a rooted tree $T_0'$ by dividing one edge. Start with $T_0$ for the letter $w_1$, replace each leaf by a copy of $T_0'$ for the letter $w_2$, and so on. Number the types $\varepsilon^{(1)},\dots,\varepsilon^{(q)}$. Let $\pi_i$ be the lexicographic order of the words in which the letter $w_j$ is compared in the usual way if $\varepsilon^{(j)}_i=1$, and in the reversed way if $\varepsilon^{(j)}_i=-1$. Two words whose first difference is at the letter $j$ then have the type $\varepsilon^{(j)}$.

Let $Y$ be a common agreement set with $s\ge5$ leaves. The common tree on $Y$ is a caterpillar; let $y_1,\dots,y_s$ be the leaves in its order along the path. A caterpillar determines its order up to reversal and up to exchanging the first two and the last two leaves. So each $\pi_i$ orders $Y'=\lbrace y_2,\dots,y_{s-1}\rbrace$ in this way or in the reversed way, and all pairs in $Y'$ have the same type $\varepsilon^{(j)}$. So any two words of $Y'$ have their first difference at the letter $j$. They agree in the letters before $j$, and their letters $w_j$ are different. Hence $T$ induces on $Y'$ the same tree as $T_0$ on the letters $w_j$, and $Y'$ corresponds to an agreement set of $T_0$. So $s-2\le r'+1$ and $s\le r'+3=m-1$. A tree with $p_{m-3}^{\,q}$ leaves without a common agreement set of $m$ leaves is found. ∎

**Remark 1 (proof).** The upper bound works in the same way if there are further trees. For a fixed number $l\ge0$, let $n_1$ be the largest number of leaves on which one caterpillar and some $l$ binary trees have no common subtree with $m$ leaves. Then $k-1$ caterpillars and $l$ binary trees without a common subtree with $m$ leaves have at most $n_1^{\,q}$ leaves.

**Remark 2 (literature).** Let $M_k(m)$ be the analogous number for $k$ arbitrary binary trees. The lower bound in Theorem 7 holds for $M_k(m)$ as well, but the upper bound does not: for fixed $k$, $\log M_k(m)$ has the order $m^{k/2}$ for even $k$ and $m^{(k-1)/2}\log m$ for odd $k\ge3$ [5, Theorem 2], while $\log P_k(m)$ has the order $m$. For fixed $k\ge3$ and $m\ge6$, [9, Theorem 2] gives a three times iterated exponential upper bound for $M_k(m)$. For $m=4$, a set of three trees with ten leaves and no common quartet is given in [4, Figure 4].

**Theorem 9 (proof).** Let $R$ be a rooted binary tree and let $\pi_1,\dots,\pi_{k-1}$ be linear orders of its leaves. For each type $\varepsilon$ let the chains of $\lt_\varepsilon$ that are increasing chains of $R$ have at most $a_\varepsilon$ steps, and the decreasing ones at most $d_\varepsilon$ steps. Here increasing and decreasing refer to $\pi_1$. Then $R$ has at most $\prod_\varepsilon D(a_\varepsilon,d_\varepsilon)$ leaves, and this number is attained for all $a_\varepsilon,d_\varepsilon\ge0$.

*Proof.* By Theorem 3 a chain of $\lt_\varepsilon$ has at most $D(a_\varepsilon,d_\varepsilon)$ leaves, and Mirsky's theorem gives the bound as above. For the lower bound replace the leaves successively by the trees $R(a_\varepsilon,d_\varepsilon)$, with the orders as in the proof of Theorem 7. (If $a_\varepsilon=0$ or $d_\varepsilon=0$, then $R(a_\varepsilon,d_\varepsilon)$ is a single leaf and $D(a_\varepsilon,d_\varepsilon)=1$.) A chain with all pairs of the type $\varepsilon^{(j)}$ consists of words that differ first at the letter $j$, so it corresponds to a chain of $R(a_{\varepsilon^{(j)}},d_{\varepsilon^{(j)}})$. ∎

## 6. Computation

None of this is used in a proof. The outputs are in `data/`.

* `programs/rooted.cpp` lists all rooted trees with leaves $1,\dots,n$, $a(R)\le a$ and $d(R)\le d$, if desired only those all of whose agreement sets have at most $r+1$ leaves, by adding one leaf at a time. The largest numbers of leaves are $3,5,7,9,13$ for $(a,d)=(1,1),(1,2),(1,3),(1,4),(2,2)$, as in Theorem 3. For $a=d=r$ the first condition is empty; the largest numbers are $5$ for $r=2$ and $12$ for $r=3$, as in Theorem 1.
* `programs/check_construct.py`: $R(a,d)$ for $1\le a,d\le5$, and the tree of Section 3 for $4\le m\le9$, up to 408 leaves; its largest agreement set has $m-1$ leaves. For $m\le7$ this is confirmed by a separate search that uses only the definition with quartets. Control: if the labels of $M$ and $H$ are exchanged in the construction, the largest agreement sets are larger, $6,8,10$ for $m=5,6,7$.
* `programs/check_partition.py` computes the sets $L,M,H$ of Section 4 and their largest agreement sets: for the trees of Section 3 with $3\le r\le7$, for 5973 random trees with 5 to 33 leaves and $r\ge3$, and for all 52920 rooted trees with 12 leaves and $r=3$ (listed by `rooted.cpp`). There was no exception. Control: with $r$ instead of $r-1$ in the definitions of top-critical and bottom-critical there are exceptions in 107 of 2000 random trees.
* `programs/quartet3.cpp`: two caterpillars and one tree, all cases, for up to $11$ leaves. The largest number of leaves without a common quartet is $10$, so $P_3(4)=11$; Theorem 7 gives only $2\le P_3(4)\le26$. Control: if the tree is a caterpillar as well, the largest number is $9$, in accordance with [7]. The reviewer confirmed both numbers with a separate program.
* `programs/rooted2.cpp`: two orders and one rooted tree, all cases. If all four bounds in Theorem 9 are $1$, the largest number of leaves is $9=D(1,1)^2$. With only one type present it is $3,5,5,7$ for $(a,d)=(1,1),(2,1),(1,2),(1,3)$, as in Theorem 3.
* `programs/check_product.py` with `programs/agree.cpp`: the trees of the lower bound in Section 5 with $4,25,144$ leaves (two orders) and $8,16,125$ leaves (three orders, with three or four types) have largest common agreement sets with exactly $m-1$ leaves. Control: if the orders are not reversed at the lower levels, the largest set is larger in all cases except the one with $4$ leaves. For $600$ random instances the antichains of the upper bound separate all leaves.

The reviewer also checked Sections 2 to 4 with separate programs, among others for all $146599$ unrooted trees with $3$ to $9$ leaves, agreement sets of the stated sizes in the trees of Section 5 and in the controls, and the case of Theorem 9 with all four bounds equal to $1$. It found no exception. It did not run all of our programs to the end.

## 7. What remains open here

1. Two arbitrary binary trees. The number $p_{m-1}+1$ is a lower bound for the least number of leaves that forces a common subtree with $m$ leaves, and it is the value for $m=4$ (*literature* [4]) and for $m=5$ (*literature*, from the report ANS-622: $13$ is stated in the thesis of Kleinman [11, p. 52]).
2. The exact value of $P_k(m)$ for $k\ge3$. For $k$ caterpillars without a further tree it is in [7].
3. One caterpillar and several binary trees. For a fixed number of trees the order of magnitude is in [5, Theorem 1].
4. Rooted trees with $a(R)\le a$, $d(R)\le d$, all of whose agreement sets have at most $r+1$ leaves, where $a,d\le r\le a+d$. In all cases that we computed the largest number of leaves is $\sum_{i=r-d}^aD(i,r-i)$: it is $6$, $10$, $11$ for $(r;a,d)=(3;3,1),(3;2,2),(3;3,2)$, $8$ for $(4;1,4)$ and $10$ for $(5;1,5)$. For $a+d=r$ this is Theorem 3 and for $a=d=r$ Theorem 1.

## 8. Earlier work and searches

The sources in Section 1: we have read the parts of [1] and [3] that are quoted; [2] is quoted from them. The note [5] contains the order of magnitude of $\log M_k(m)$ for fixed $k$, also if one of the trees is a caterpillar. Its first open question asks whether $\log M_k(m)$, divided by its order, converges. Corollary 2 answers the corresponding question for a caterpillar and one tree, and Corollary 8 for $k-1$ caterpillars and one tree. For arbitrary trees it remains open.

Mirsky's theorem [8] is a standard result, and its short proof is given in Section 5; we have not read the paper.

*The theses of Humphries [10] and Kleinman [11].* We have not read them; the following is taken from the review reports. Chapter 7 of [10] defines the numbers of leaves that force a common subtree, for arbitrary trees and for caterpillars. The reviewer found neither the numbers of Theorem 1 nor those of Theorem 3 there. Theorem 4.1.8 of [11] (page 54) gives $m^2-2m-2$ and $m^2-2m-1$ as bounds for two caterpillars, that is, for the number in [6, Theorem 1]; this is a different problem.

*Searches on 24 December 2026 (JST).* DataCite: agreement subtree or agreement subtrees in titles; phylogenetic with Delannoy, Pell, Erdős–Szekeres or Ramsey; common subtree with Ramsey, extremal, bound or logarithm; agreement subtree and caterpillar in descriptions. arXiv: abstracts with "agreement subtree". A later search (23:43) for agreement subtrees, and for caterpillars with subtrees or Erdős–Szekeres, in titles gave nothing on several caterpillars and one tree. We read the titles. In these places we found neither the numbers of Theorem 1 and Theorem 3 nor the constants of Corollaries 2 and 8. The reviewer searched as well and found no earlier statement of Theorem 1 or Theorem 3. None of this shows that there is no earlier result. Novelty is not claimed.

## 9. Review

OpenAI Codex reviewed three drafts of this note on 24 December 2026 and confirmed the changes in a fourth one on 25 December 2026 (JST). None of the reviews was blind.

* [ANS-613](../../reviews/ANS-613-codex-onecat.md), on Draft 1. That draft had Theorem 3, the lower bound of Theorem 1 and an upper bound for $P(m)$ that is larger by a factor $(m-1)^5$: proved. This upper bound is no longer used, and the lemma numbers and line numbers of that report belong to Draft 1.
* [ANS-616](../../reviews/ANS-616-codex-onecat-pell.md), on Draft 2, which had the present Sections 1 to 4: Theorem 1, Corollary 2, Theorem 3, Lemmas 4 and 5 and Proposition 6 proved; no mathematical change was asked for.
* [ANS-622](../../reviews/ANS-622-codex-onecat-v3.md), on Draft 3, which added Section 5: Theorem 7, Corollary 8, Remark 1 and Theorem 9 proved. *Corrected after the report:* Remark 2, which described the bound in [9, Theorem 2] as four times instead of three times iterated.
* [ANS-627](../../reviews/ANS-627-codex-062-confirm.md), a confirmation review of Draft 4: correct in all six items, no correction required. The items were the changes after ANS-622, among them Theorem 9 in its present form and Remark 2, the discussion of the literature, and that Sections 2 to 4 are identical to those of Draft 3. The complete searches of `quartet3.cpp` were not repeated in it.

The reports draw no conclusion on priority.

After ANS-622 we made these changes: in Theorem 9 the condition that $a_\varepsilon=0$ if and only if $d_\varepsilon=0$ was removed, as the report suggests; Remark 2 now compares with [5]; in Section 6 the sizes that `quartet3.cpp` tries are stated, and its output records them; items 1 and 3 of Section 7; the first three paragraphs of Section 8; the status, this section and the references. The other statements and proofs are unchanged. ANS-627 found these changes correct. After ANS-627, and before version 1 was published, only the statements about the reviews in the status, in this section and in `README.md`, and the reproduction commands in `README.md` (a missing argument of `rooted2`), were changed. No report covers version 2.

## 10. The Lean proof (version 2)

The file `lean/OneCat.lean` contains proofs in Lean 4 with Mathlib, without `sorry` and with the standard axioms only (`propext`, `Classical.choice`, `Quot.sound`), of

* Theorem 1 in the form $P(m)=p_{m-1}+1$ for all $m\ge3$ (`Pnum_eq`), where $P(m)$ is defined as the infimum of the numbers $n$ such that every tree with at least $n$ leaves agrees with the caterpillar on some $m$ leaves; the two bounds for $U(r)$ are also stated separately (`U_le`, `U_ge`);
* the first statement of Corollary 2, for a fixed number of leaves: for $m\ge3$ and $n\ge1$ every tree with exactly $n$ leaves has an agreement set with $m$ leaves if and only if $p_{m-1}\lt n$ (`exact_iff`);
* Lemma 4 (`lemma4`), Lemma 5 (`L5a`, `L5b`) and Proposition 6 (`upper_step`, in the form that the induction uses).

*Not in Lean.* The asymptotic formula in Corollary 2; Theorem 3; all of Section 5, that is, Theorem 7, Corollary 8, Remark 1 and Theorem 9; and the computations. Of Theorem 3 the file has only what the lower bound of Theorem 1 needs: the trees $R(a,d)$ with $D(a,d)$ leaves and the bounds on their chains. Its upper bound is not formalized.

*The form of the statements.* A tree is given as a rooted binary tree with distinct natural numbers at the leaves and is read as an unrooted tree by forgetting the root. The caterpillar is the one whose leaves come in the order of the natural numbers; by renaming the leaves this covers every caterpillar, as in Section 1. "Agree on $S$" means that all quartets of leaves of $S$ are the same in both trees. That this is the equality of the induced trees is the standard fact that a binary tree is determined by its quartets; it is not proved in Lean.

*Differences from the text.* The proof of Lemma 4 is different: it does not use the result for two caterpillars from [6] or the cherries. It takes the largest leaf $c$, considers the other leaves as a tree with the root next to $c$, and finds an agreement set with four leaves by going down from the root. The other proofs follow Sections 3 and 4, where chains and branches are expressed by quartets; `lean/README.md` has the details.

The Lean proof was written by Claude and compiled twice by Claude. It was not reviewed. The folder `lean` has its own README, with the correspondence of the definitions and the versions of Lean and Mathlib.

## References

1. D. M. Martin and B. D. Thatte, *The maximum agreement subtree problem*, Discrete Appl. Math. 161 (2013), 1805–1817, arXiv:1201.5168.
2. M. Steel and L. A. Székely, *An improved bound on the maximum agreement subtree problem*, Appl. Math. Lett. 22 (2009), 1778–1780.
3. A. Markin, *On the extremal maximum agreement subtree problem*, arXiv:1812.06951v1 (2018).
4. S. Snir and R. Yuster, *Simultaneous separation in bounded degree trees*, arXiv:2602.23096v1 (2026), Section 5.
5. [*Common subtrees of several leaf-labelled binary trees*](../common-subtrees-of-several-trees/paper.md), AMR-2026-052 (2026).
6. [*Common subtrees of caterpillars*](../common-subtrees-of-caterpillars/paper.md), AMR-2026-055 (2026).
7. [*The number of leaves that force a common subtree of caterpillars*](../common-subtrees-of-caterpillars-exact/paper.md), AMR-2026-060 (2026).
8. L. Mirsky, *A dual of Dilworth's decomposition theorem*, Amer. Math. Monthly 78 (1971), 876–877.
9. B. Currie, É. Czabarka, M. Fischer, H. Simmons, L. A. Székely, K. Wicke, *On agreement subtrees in multiple phylogenetic trees*, arXiv:2607.12778v2 (2026).
10. P. J. Humphries, *Combinatorial aspects of leaf-labelled trees*, PhD thesis, University of Canterbury (2008), doi:10.26021/1326.
11. A. D. Kleinman, *Combinatorial phylogenetics of reconstruction algorithms*, PhD thesis, University of California, Berkeley (2012), https://escholarship.org/uc/item/6cp9n3nj; quoted from the review reports.

## Changes

- Version 2 (2026-12-25): Lean proof of Theorem 1 and of the first statement of Corollary 2 (`lean/`, Section 10), and the notes on it in the status, the labels and the headings of Theorem 1, Corollary 2, Lemmas 4 and 5 and Proposition 6. The statements, the proofs in the text, the programs and the data are unchanged.
- Version 1 (2026-12-25): first public version.
