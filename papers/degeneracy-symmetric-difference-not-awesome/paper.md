# Symmetric difference and degeneracy of graphs are not weakly awesome, and a weakly awesome hyperparameter that is not awesome

2026-12-26 (version 2). Version 2 adds a Lean proof (`lean/`, Section 5) and one explanation at the definition of awesome in Section 1. The statements and the proofs in the text are those of version 1.

> **Status.** AMR-2026-101. Produced by AI systems only. Anthropic Claude found Theorem 1, with a random construction. OpenAI Codex reviewed that draft ([ANS-802](../../reviews/ANS-802-codex-degeneracy-awesome.md)), found the theorem proved, and gave the shorter deterministic construction that is used here. Section 4 has three examples for Question 6.5 of [1], two by Claude and one found independently by Codex ([ANS-805](../../reviews/ANS-805-codex-weakly-awesome.md)). Codex then reviewed the whole text ([ANS-811](../../reviews/ANS-811-codex-weakly-awesome-confirm.md)) and found Lemma 3, Theorems 4 and 5 and the construction and proof in Sections 2 and 3 correct. The construction and the third example are due to Codex itself; Claude checked these two by hand. The review asked for a convention for the null graph in Section 1 and for the condition $`t\ge2`$ at the end of Section 4.1. Both were added afterwards and not reviewed again. **Part of Corollary 2 was announced before:** two documents of 2023 state that degeneracy is not awesome, as a result of Girão, McCarty, Steiner and Wiederrecht. We found no published proof (Section 1). Theorem 1, Corollary 2, Lemma 3, Theorems 4 and 5 and the two conclusions of Section 4.3 are proved in Lean 4 ([lean/](lean/README.md)). Two reviews by Codex ([ANS-840](../../reviews/ANS-840-codex-lean-fidelity-awesome.md), [ANS-842](../../reviews/ANS-842-codex-lean-fidelity-awesome2.md)) found that the formal statements agree with the ones here; Codex did not run Lean. What is not formalized is listed in Section 5. Not peer reviewed. No human has checked any proof or citation. Novelty is not claimed.

## Abstract

For every $`k`$ we construct a graph $`G_k`$ in which every vertex has $`k`$ pairwise non-adjacent neighbours, while every induced subgraph $`H`$ of $`G_k`$ has degeneracy at most $`2\omega(H)`$. The graph is the union of a $`k`$-regular graph of large girth and a partition of its vertices into a bounded number of cliques. The symmetric difference of $`H`$ is at most $`4\omega(H)`$, while its independence variant is at least $`k-2`$ for $`G_k`$. So, in the terms of Bešter Štorgel, Dallard, Lozin, Milanič and Zamaraev, neither the symmetric difference nor the degeneracy is weakly awesome, and hence neither is awesome. These authors asked whether the two parameters are awesome. That degeneracy is not awesome was announced in 2023 as a theorem of Girão, McCarty, Steiner and Wiederrecht; we found no published proof. We also show that there are basic hyperparameters that are weakly awesome but not awesome; the authors of the question knew none. The examples are artificial; one of them is monotone and inheritable.

## 1 Definitions, result and earlier work

All graphs are finite and simple. $`G[S]`$ is the subgraph induced by $`S`$, $`N_G(v)`$ is the set of neighbours of $`v`$, and $`\alpha`$, $`\omega`$ are the independence number and the clique number. The *degeneracy* and its independence variant are

$$\mathrm{dgn}(G)=\max_{H}\min_{v\in V(H)}|N_H(v)|,\qquad \alpha\text{-dgn}(G)=\max_{H}\min_{v\in V(H)}\alpha(H[N_H(v)]),$$

where $`H`$ runs over the non-null induced subgraphs of $`G`$. For the null graph both values are 0. The second is known as the inductive independence number. For distinct vertices $`x,y`$ of $`H`$ let $`D_H(x,y)`$ be the set of vertices other than $`x`$ and $`y`$ that are adjacent to exactly one of them. The *symmetric difference* and its independence variant are

$$\mathrm{sd}(G)=\max_{H}\min_{x\ne y}|D_H(x,y)|,\qquad \alpha\text{-sd}(G)=\max_{H}\min_{x\ne y}\alpha(H[D_H(x,y)]),$$

where $`H`$ runs over the induced subgraphs with at least two vertices. For a graph with at most one vertex both values are 0.

In [1] a graph parameter has an independence variant only with respect to a *hyperparameterisation* (Section 4 repeats the definition). For the degeneracy, [1] uses opt = maxmin and the hypergraphs $`\{N_H(v):v\in V(H)\}`$, one for every non-null induced subgraph $`H`$ of $`G`$. For the null graph this family would be empty, so there we take the one hypergraph $`\{\emptyset\}`$. This gives the formulas above. For the symmetric difference, [1] does not write down a hyperparameterisation. We chose the one of the same form: opt = maxmin and the hypergraphs $`\{D_H(x,y):x,y\in V(H),x\ne y\}`$, one for every induced subgraph $`H`$ with at least two vertices, and $`\{\emptyset\}`$ if $`G`$ has at most one vertex. These are non-empty sets of subsets of $`V(G)`$, there are finitely many, and isomorphisms preserve them. Our statements on the symmetric difference are about this choice, not about every possible hyperparameterisation. The symmetric difference is a maximum over all induced subgraphs. It must not be confused with the sd-degeneracy of Bonnet, Duron, Sylvester and Zamaraev [4], which is defined by a deletion order and is in general not monotone under induced subgraphs.

Let $`\rho`$ be one of the parameters dgn and sd. In [1] a class of graphs has *clique-bounded* $`\rho`$ if there is a function $`f`$ with $`\rho(H)\le f(\omega(H))`$ for all induced subgraphs $`H`$ of its members. The parameter $`\rho`$ is *awesome* if every class with clique-bounded $`\rho`$ has bounded $`\alpha\text{-}\rho`$, and *weakly awesome* if this holds for every class for which $`f`$ can be chosen as a polynomial. (The converse implications always hold [1, Proposition 3.4]. In [1] "bounded $`\alpha\text{-}\rho`$" refers to all induced subgraphs of the members of the class. Since we speak of every class, and the assumption passes to the class of all induced subgraphs, the notions of awesome and weakly awesome are the same.)

Section 4 has further results, on artificial examples.

**Theorem 1.** For every $`k\ge1`$ there is a graph $`G_k`$ with $`\alpha\text{-dgn}(G_k)\ge k`$ and $`\alpha\text{-sd}(G_k)\ge k-2`$, such that every induced subgraph $`H`$ of $`G_k`$ satisfies

$$\mathrm{dgn}(H)\le2\omega(H)\qquad\text{and, if } |V(H)|\ge2,\qquad\mathrm{sd}(H)\le4\omega(H).$$

**Corollary 2.** Neither the degeneracy nor the symmetric difference is weakly awesome. In particular neither is awesome.

*Proof.* The class $`\{G_k:k\ge1\}`$ has clique-bounded degeneracy and symmetric difference with linear functions, and both independence variants are unbounded. ∎

**The questions.** Section 6 of [1] (version 3) says: "it would be interesting to determine whether degeneracy is awesome or not, with respect to its canonical hyperparameterisation", and names the symmetric difference as a parameter "worthy of investigation with respect to awesomeness". Question 6.5 asks which basic hyperparameters are weakly awesome; the authors know no weakly awesome one that is not awesome. The corollary does not give one; Section 4 does.

**Earlier work.** The problem list of a workshop of 2023 [2] asks "Is every (degeneracy, ω)-bounded graph class also of bounded α-degeneracy?" (Problem 18.2, by Cook and Wiederrecht) and adds: "Question 18.2 was answered in the negative by Rose McCarty, António Girão, and Raphael Steiner (and others?)". The slides [3] of a talk of the same year by authors of [1] say: "Using a random construction, Girão, McCarty, Steiner, and Wiederrecht recently proved: Theorem Degeneracy is not an αωesome parameter." Neither document contains a proof, a reference, or a statement on the size of the binding function. The later paper [1] calls the question open and does not mention this theorem. On 2026-12-26 we searched arXiv, DataCite, OpenAlex and the web, and the reviewer searched the publication pages of several of these authors. No text with a proof was found. We do not know whether that construction is similar to ours. For the symmetric difference, for weak awesomeness of either parameter, and for the examples of Section 4 we found no earlier statement.

## 2 Construction

Fix $`k\ge1`$ and let

$$t=k^2+1,\qquad L=\max(4,kt).$$

Let $`Q`$ be a finite $`k`$-regular graph without cycles of length at most $`L`$. Such graphs are well known to exist (Erdős and Sachs, 1963). Here is a short explicit one.

*A graph $`Q`$.* Let $`W`$ be the set of all words of length at most $`L`$ over the letters $`1,\dots,k`$ without two equal consecutive letters, with the empty word included. For a letter $`i`$ let $`s_i`$ be the following permutation of $`W`$. If $`w`$ begins with $`i`$, delete this letter. If $`w`$ does not begin with $`i`$ and is shorter than $`L`$, put $`i`$ in front of it. Otherwise $`w`$ is fixed. Every $`s_i`$ is an involution. For a word $`i_1\cdots i_\ell\in W`$ with $`\ell\ge1`$ the product $`s_{i_1}\circ\cdots\circ s_{i_\ell}`$ maps the empty word to $`i_1\cdots i_\ell`$, so it is not the identity. Let $`\Gamma`$ be the finite group generated by $`s_1,\dots,s_k`$, and let $`Q`$ be the graph on $`\Gamma`$ with the edges $`\{\gamma,\gamma s_i\}`$. The $`s_i`$ are distinct and not the identity, so $`Q`$ is simple and $`k`$-regular. A cycle of length $`\ell\le L`$ would give a product of $`\ell`$ generators that is the identity, with no two consecutive ones equal, a contradiction.

*The graph $`G_k`$.* Every vertex of $`Q`$ has at most $`k+k(k-1)=k^2`$ other vertices at distance at most two. So the vertices of $`Q`$ can be coloured greedily with $`t`$ colours such that vertices at distance one or two have different colours. Let $`G_k`$ be obtained from $`Q`$ by adding all edges between vertices of the same colour.

The neighbours of a vertex $`v`$ in $`Q`$ have pairwise distance two, since $`Q`$ has no triangle. So they have different colours, and

(A) *for every vertex $`v`$ the set $`N_Q(v)`$ is independent in $`G_k`$, and it has $`k`$ elements.*

## 3 Proof of Theorem 1

*Lower bounds.* By (A) every vertex $`v`$ of $`G_k`$ satisfies $`\alpha(G_k[N(v)])\ge k`$. So $`\alpha\text{-dgn}(G_k)\ge k`$.

Let $`x\ne y`$ be vertices of $`G_k`$. If $`xy`$ is an edge of $`Q`$, let $`A=N_Q(x)\setminus\{y\}`$. No element of $`A`$ is adjacent to $`y`$ in $`Q`$, since $`Q`$ has no triangle, and none has the colour of $`y`$, since the neighbours of $`x`$ have different colours. So the $`k-1`$ elements of $`A`$ lie in $`D(x,y)`$. If $`xy`$ is not an edge of $`Q`$, let $`A=N_Q(x)`$. At most one element of $`A`$ is adjacent to $`y`$ in $`Q`$, since $`Q`$ has no cycle of length four, and at most one has the colour of $`y`$. So at least $`k-2`$ elements of $`A`$ lie in $`D(x,y)`$. In both cases these elements are independent by (A). Hence $`\alpha\text{-sd}(G_k)\ge k-2`$.

*Degeneracy.* Let $`H`$ be a non-null induced subgraph of $`G_k`$, let $`S=V(H)`$ and $`p=\omega(H)`$. We show that $`H`$ has a vertex of degree at most $`2p`$. This is enough, because it applies to all induced subgraphs of $`H`$, whose clique numbers are at most $`p`$. The vertices of $`S`$ with the same colour form a clique. So there are at most $`p`$ of them for every colour, and $`|S|\le tp`$. Every vertex has at most $`p-1`$ neighbours in $`H`$ of its own colour.

If $`p\le k`$, then $`|S|\le tk\le L`$. So $`Q[S]`$ has no cycle, and it has a vertex of degree at most one. In $`H`$ this vertex has degree at most $`p`$.

If $`p>k`$, every vertex has degree at most $`(p-1)+k<2p`$ in $`H`$.

*Symmetric difference.* Let $`H`$ be an induced subgraph of $`G_k`$ with at least two vertices and $`\omega(H)=p`$. Again it is enough to find $`x\ne y`$ with $`|D_H(x,y)|\le4p`$. By the bound for the degeneracy, $`H`$ has a vertex $`x`$ with at most $`2p`$ neighbours, and $`H-x`$ has a vertex $`y`$ with at most $`2p`$ neighbours in $`H-x`$. Every element of $`D_H(x,y)`$ is a neighbour of $`x`$ in $`H`$ or of $`y`$ in $`H-x`$. ∎

*The first proof.* The reviewed draft used, in the place of $`Q`$, a sparse random graph after the deletion of a few edges, with a fixed partition of the vertices into large blocks in the place of the colours. ANS-802 contains a check of that proof.

## 4 A weakly awesome basic hyperparameter that is not awesome

After Question 6.5 the authors of [1] write: "we are in fact not aware of any weakly awesome basic hyperparameter that is not awesome". We give three. All of them were made for this purpose and are artificial. The first and the third are very simple, the second has more of the properties studied in [1]. For every basic hyperparameter, a bounded independence variant implies polynomially clique-bounded values, since Ramsey numbers $`R(p+1,m+1)`$ with fixed $`m`$ are polynomially bounded in $`p`$ [1, Proposition 3.4]. So in each case only the other direction has to be proved. Claude found the first two, and Codex the third. Claude wrote down the first two before reading the answer of Codex, and Codex was not given those of Claude.

**The definition in [1].** A *hypergraph over* $`G`$ is a non-empty set of subsets of $`V(G)`$. A *hypermapping* $`\mathcal F`$ assigns to every graph $`G`$ a finite non-empty family $`\mathcal F_G`$ of hypergraphs over $`G`$, such that every isomorphism from $`G`$ to $`G'`$ maps $`\mathcal F_G`$ to $`\mathcal F_{G'}`$. A *basic hyperparameter* is a triple $`\rho=(\mathrm{card},\mathrm{opt},\mathcal F)`$, where opt is minmax or maxmin. Its value is $`\min_{\mathcal H\in\mathcal F_G}\max_{X\in\mathcal H}|X|`$ or $`\max_{\mathcal H\in\mathcal F_G}\min_{X\in\mathcal H}|X|`$. In $`\alpha\text{-}\rho`$ the number $`|X|`$ is replaced by $`\alpha(G[X])`$. We allow the null graph, with $`\omega=\alpha=0`$.

### 4.1 First example

Let $`\mathcal S_G=\{X\subseteq V(G):|X|\le2^{\omega(G[X])}\}`$ and

$$\sigma(G)=\max_{X\in\mathcal S_G}|X|,\qquad\alpha\text{-}\sigma(G)=\max_{X\in\mathcal S_G}\alpha(G[X]).$$

This is the basic hyperparameter with opt = minmax and $`\mathcal F_G=\{\mathcal S_G\}`$. We check the definition. The set $`\mathcal S_G`$ contains $`\emptyset`$, so it is a hypergraph over $`G`$. The family $`\mathcal F_G`$ has one element. An isomorphism preserves $`|X|`$ and $`\omega(G[X])`$, so it maps $`\mathcal S_G`$ to $`\mathcal S_{G'}`$. In [1] the independence number has the same form, with the independent sets in the place of $`\mathcal S_G`$.

**Lemma 3.** $`\sigma(G)=\min(|V(G)|,2^{\omega(G)})`$. *In particular $`\sigma`$ is monotone under induced subgraphs.*

*Proof.* The inequality $`\le`$ is clear. For $`\ge`$, extend a largest clique to a set $`X`$ with $`\min(|V(G)|,2^{\omega(G)})`$ elements. Then $`\omega(G[X])=\omega(G)`$, so $`X\in\mathcal S_G`$. ∎

**Theorem 4.** $`\sigma`$ is weakly awesome and not awesome.

*Proof.* *Not awesome.* By Lemma 3 the class of all graphs has clique-bounded $`\sigma`$, with $`f(p)=2^p`$. Let $`G`$ consist of a clique with $`t\ge1`$ vertices and $`2^t-t`$ isolated vertices. Then $`V(G)\in\mathcal S_G`$, so $`\alpha\text{-}\sigma(G)\ge2^t-t`$, which is unbounded.

*Weakly awesome.* Let $`q`$ be a nondecreasing polynomial, and let $`G`$ be a graph such that $`\sigma(H)\le q(\omega(H))`$ for all induced subgraphs $`H`$ of $`G`$. Let $`X\in\mathcal S_G`$ and $`a=\alpha(G[X])\ge2`$. We bound $`a`$ in terms of $`q`$. Let $`t=\lceil\log_2a\rceil\ge1`$. Since $`a\le|X|\le2^{\omega(G[X])}`$, we have $`t\le\omega(G[X])`$. So $`X`$ contains a clique $`K`$ with $`t`$ vertices and an independent set $`I`$ with $`a`$ vertices. Let $`H=G[K\cup I]`$. Then $`t\le\omega(H)\le t+1`$, because a clique contains at most one vertex of $`I`$. By Lemma 3, $`\sigma(H)\ge\min(a,2^t)=a`$. Hence $`a\le q(t+1)\le q(\log_2a+2)`$, which bounds $`a`$. ∎

In [1] a basic hyperparameter $`\rho`$ is *inheritable* if $`\lambda\text{-}\rho(G)\le\rho(G-S)+\lambda(G,S)`$ for all $`G`$ and $`S\subseteq V(G)`$, both for $`\lambda(G,S)=|S|`$, where $`\lambda\text{-}\rho=\rho`$, and for $`\lambda(G,S)=\alpha(G[S])`$. The parameter $`\sigma`$ is not inheritable: if $`G`$ is the graph in the proof above with $`t\ge2`$ and $`S`$ consists of one vertex of the clique, then $`\sigma(G)=2^t`$ and $`\sigma(G-S)=2^{t-1}`$, and $`2^t>2^{t-1}+1`$.

### 4.2 An inheritable example

A *cluster graph* is a disjoint union of complete graphs. We call a graph $`G`$ *bad* if it is a non-null cluster graph and $`|V(G)|<2^{\omega(G)}`$, and *good* otherwise. For a graph $`G`$ and $`J\subseteq V(G)`$ let

$$\mathcal M_J=\{X\subseteq J:G[J\setminus X]\text{ is good}\},\qquad\tau(G)=\max_{J\subseteq V(G)}\ \min_{X\in\mathcal M_J}|X|,\qquad\alpha\text{-}\tau(G)=\max_{J\subseteq V(G)}\ \min_{X\in\mathcal M_J}\alpha(G[X]).$$

This is the basic hyperparameter with opt = maxmin and $`\mathcal F_G=\{\mathcal M_J:J\subseteq V(G)\}`$. The set $`\mathcal M_J`$ contains $`J`$, since the null graph is good, so it is a hypergraph over $`G`$. The family $`\mathcal F_G`$ is finite and not empty. Being good is invariant under isomorphism, so an isomorphism $`\varphi`$ maps $`\mathcal M_J`$ to $`\mathcal M_{\varphi(J)}`$. We write $`\mu(G)`$ and $`\alpha\text{-}\mu(G)`$ for the inner minimum with $`J=V(G)`$. So $`\tau(G)`$ and $`\alpha\text{-}\tau(G)`$ are the maxima of $`\mu(H)`$ and $`\alpha\text{-}\mu(H)`$ over all induced subgraphs $`H`$ of $`G`$.

**Theorem 5.** $`\tau`$ is monotone under induced subgraphs, strongly inheritable (so inheritable) in the sense of [1], weakly awesome, and not awesome.

*Proof.* Monotonicity is clear.

*Strongly inheritable.* For opt = maxmin this means: for all $`G`$, $`S\subseteq V(G)`$ and $`\mathcal H\in\mathcal F_G`$ there is $`\mathcal H'\in\mathcal F_{G-S}`$ such that every $`X'\in\mathcal H'`$ has the form $`Y\setminus S`$ with $`Y\in\mathcal H`$. For $`\mathcal H=\mathcal M_J`$ take $`\mathcal H'=\mathcal M_{J\setminus S}`$. If $`X'\in\mathcal M_{J\setminus S}`$, then $`Y=X'\cup(J\cap S)`$ satisfies $`J\setminus Y=(J\setminus S)\setminus X'`$. So $`Y\in\mathcal M_J`$, and $`Y\setminus S=X'`$. By [1, Lemma 5.14] $`\tau`$ is inheritable. This is also seen directly: $`|Y|\le|X'|+|S|`$ and $`\alpha(G[Y])\le|X'|+\alpha(G[S])`$.

*Not awesome.* If $`H`$ is good, then $`\mu(H)=0`$. If $`H`$ is bad, then $`\mu(H)\le|V(H)|<2^{\omega(H)}`$. So $`\tau(G)\le2^{\omega(G)}`$ for all graphs $`G`$, and the class of all graphs has clique-bounded $`\tau`$. For $`t\ge2`$ let $`m=\lfloor(2^t-1)/t\rfloor\ge1`$ and let $`G`$ be the disjoint union of $`m`$ copies of $`K_t`$. Let $`X\in\mathcal M_{V(G)}`$. If $`X`$ does not meet some copy, then $`G-X`$ is a cluster graph with clique number $`t`$ and at most $`mt<2^t`$ vertices, so it is bad, a contradiction. So $`X`$ meets every copy, and $`\alpha(G[X])\ge m`$. Hence $`\alpha\text{-}\tau(G)\ge m`$, which is unbounded.

*Weakly awesome.* Let $`q`$ be a nondecreasing polynomial, and let $`G`$ be a graph such that $`\tau(H)\le q(\omega(H))`$ for all induced subgraphs $`H`$ of $`G`$. Let $`a=\alpha\text{-}\tau(G)\ge2`$. We bound $`a`$ in terms of $`q`$. There is an induced subgraph $`H`$ of $`G`$ with $`\alpha\text{-}\mu(H)=a`$. Since $`a>0`$, the graph $`H`$ is bad. So $`H`$ is a cluster graph, and it has at least $`a`$ components, because $`\alpha(H)\ge a`$. Let $`k=\lfloor\log_2a\rfloor+1\ge2`$, so that $`2^{k-1}\le a<2^k`$.

*Claim: at least $`a`$ components of $`H`$ have at least $`k`$ vertices.* From every component with at least $`k`$ vertices we delete all but $`k-1`$ vertices. Let $`X`$ be the set of deleted vertices. Every component of $`H`$ keeps a vertex, so $`H-X`$ has at least $`a\ge2^{k-1}`$ vertices, and its clique number is at most $`k-1`$. So $`H-X`$ is good, and $`\alpha(H[X])\ge a`$. But $`\alpha(H[X])`$ is the number of components that $`X`$ meets, which proves the claim.

Let $`N=\lfloor a/k\rfloor`$. This is at least 1, since $`k\le2^{k-1}\le a`$. By the claim $`H`$ has an induced subgraph $`H'`$ that is the disjoint union of $`N`$ copies of $`K_k`$. If we delete fewer than $`N`$ vertices from $`H'`$, a copy of $`K_k`$ remains, and at most $`Nk\le a<2^k`$ vertices, so the remaining graph is bad. Hence $`\tau(H')\ge\mu(H')\ge N`$. Since $`\omega(H')=k`$, we get $`\lfloor a/k\rfloor\le q(k)`$ with $`k\le\log_2a+1`$. This bounds $`a`$. ∎

### 4.3 An example found independently by Codex

This example and its proof are from [ANS-805](../../reviews/ANS-805-codex-weakly-awesome.md). For $`t\ge1`$ let $`F_t`$ be the disjoint union of $`2^{t-1}`$ copies of $`K_t`$, and let $`\kappa(G)`$ be the largest $`|X|`$ such that $`X=\emptyset`$ or $`G[X]`$ is isomorphic to some $`F_t`$. As for $`\sigma`$, this is a basic hyperparameter with opt = minmax and one hypergraph for every $`G`$: it contains $`\emptyset`$, and isomorphisms preserve it. Let $`T`$ be the largest $`t`$ such that $`F_t`$ is an induced subgraph of the non-null graph $`G`$. Then $`\kappa(G)=T2^{T-1}`$ and $`\alpha\text{-}\kappa(G)=2^{T-1}`$, and both are monotone under induced subgraphs. Since $`T\le\omega(G)`$, all graphs satisfy $`\kappa(G)\le\omega(G)2^{\omega(G)-1}`$, while $`\alpha\text{-}\kappa(F_t)=2^{t-1}`$ is unbounded. So $`\kappa`$ is not awesome. If $`\kappa(H)\le q(\omega(H))`$ for all induced subgraphs $`H`$ of $`G`$, with a polynomial $`q`$, then $`H=F_T`$ gives $`T2^{T-1}\le q(T)`$. This bounds $`T`$, and so $`\alpha\text{-}\kappa(G)`$. So $`\kappa`$ is weakly awesome.

*What this does not show.* These examples do not say which of the parameters studied before are weakly awesome. So Question 6.5 as a whole remains open.

## 5 Remark

No proof in this report uses a computer calculation. The reviews contain some finite checks.

*Formal proof (added in version 2).* The folder `lean/` contains proofs in Lean 4 with Mathlib of Theorem 1, Corollary 2, Lemma 3 (the formula), Theorems 4 and 5, and the conclusions of Section 4.3 that $`\kappa`$ is weakly awesome and not awesome. They use only the axioms `propext`, `Classical.choice` and `Quot.sound`. Anthropic Claude wrote the file after the proofs given here; the construction of Theorem 1 and the example of Section 4.3 are due to OpenAI Codex. Some steps differ from the text; [lean/README.md](lean/README.md) lists them. Not formalized are the remark that $`\sigma`$ is not inheritable, the monotonicity of $`\sigma`$ as a separate statement, the formulas for $`\kappa`$ and $`\alpha\text{-}\kappa`$ in terms of $`T`$ and their monotonicity, Lemma 5.14 and Proposition 3.4 of [1], and the first, random construction.

## Changes

- Version 2 (2026-12-26): the Lean proof, the paragraph on it in Section 5, and the explanation of "bounded" in Section 1. These additions to the text were not reviewed again.
- Version 1 (2026-12-26): first public version.

## References

[1] K. Bešter Štorgel, C. Dallard, V. Lozin, M. Milanič, V. Zamaraev, *Awesome graph parameters*, arXiv:2511.05285v3.

[2] L. Cook, D. Wood (maintainers), *List of open problems, MATRIX-IBS Workshop: Structural Graph Theory Downunder III*, 2023, https://dimag.ibs.re.kr/home/cook/wp-content/uploads/sites/14/2023/04/Open_Problems_Matrix_IBS_2023-10.pdf, read on 2026-12-26.

[3] C. Dallard, V. Lozin, M. Milanič, K. Štorgel, V. Zamaraev, *Inverting Ramsey: from class properties to graph parameters*, slides, GRASTA 2023, http://www-sop.inria.fr/teams/coati/events/grasta2023/slides/Slides_Milanic_GRASTA_2023.pdf, read on 2026-12-26.

[4] É. Bonnet, J. Duron, J. Sylvester, V. Zamaraev, *Symmetric-difference (degeneracy) and signed tree models*, MFCS 2024, arXiv:2405.09011.
