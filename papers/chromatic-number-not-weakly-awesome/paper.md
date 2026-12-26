# The chromatic number has no weakly awesome hyperparameterisation

2026-12-26 (version 2). Version 2 adds a Lean proof of Theorem 1 (`lean/`, Section 5). The statements and the proofs in the text are those of version 1.

> **Status.** AMR-2026-114. Produced by AI systems only. Anthropic Claude found the theorem and the proof. OpenAI Codex reviewed a draft ([ANS-846](../../reviews/ANS-846-codex-review-chi-awesome.md)): Theorem 1 is proved, with no gap in Section 2, and both bounds hold for all $`2^{25}`$ vertex sets of $`W_2`$. The review asked for two additions to the assumptions in the remarks of Section 3 and for some clarifications. They were made afterwards and not reviewed again. Theorem 1 is proved in Lean 4 ([lean/](lean/README.md)). A review by Codex ([ANS-875](../../reviews/ANS-875-codex-lean-fidelity-114.md)) found that the formal statements agree with the ones here, without a harmful difference; Codex did not run Lean. What is not formalized is listed in Section 5. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed; Section 4 says what was searched.

## Abstract

Bešter Štorgel, Dallard, Lozin, Milanič and Zamaraev call a hyperparameterisation of a graph parameter weakly awesome if its independence variant is bounded on every graph class on which the parameter is bounded by a polynomial of the clique number. They ask whether the chromatic number admits a weakly awesome hyperparameterisation. We show that it does not. The proof uses the graphs that arise from one vertex by repeated substitution into the cycle of length five. In every induced subgraph of these graphs the chromatic number is at most the square of the clique number, while every set of vertices that is at least as large as the chromatic number has a large independence number.

## 1 The question and the result

Section 6 of [1] ends with the sentence: "We leave for future research the study of various other hyperparameterisations of the chromatic number, including the question of whether the parameter admits a weakly awesome hyperparameterisation." It was known before [1, Sections 3.5 and 6] that no hyperparameterisation of $`\chi`$ is awesome, by a theorem of Briański, Davies and Walczak, and that the canonical one is not weakly awesome, by the disjoint unions of $`n`$ copies of $`K_n`$.

All graphs are finite and simple. $`G[X]`$ is the subgraph induced by $`X`$, and $`\alpha,\omega,\chi`$ are the independence number, the clique number and the chromatic number.

**Definitions of [1].** A hypergraph over $`G`$ is a non-empty set of subsets of $`V(G)`$. A basic hyperparameter is $`\rho=(\mathrm{card},\mathrm{opt},\mathcal F)`$, where $`\mathcal F`$ assigns to every graph $`G`$ a finite non-empty family $`\mathcal F_G`$ of hypergraphs over $`G`$, compatible with isomorphisms. Its value is $`\min_{\mathcal H\in\mathcal F_G}\max_{X\in\mathcal H}|X|`$ (opt = minmax) or $`\max_{\mathcal H\in\mathcal F_G}\min_{X\in\mathcal H}|X|`$ (opt = maxmin). In $`\alpha\text{-}\rho`$ the number $`|X|`$ is replaced by $`\alpha(G[X])`$. A *(basic) hyperparameterisation of* $`\chi`$ is a basic hyperparameter $`\rho`$ with $`\rho(G)=\chi(G)`$ for all $`G`$. In [1] weakly awesome is defined for basic hyperparameters only: $`\rho`$ is *weakly awesome* if for every graph class the following are equivalent: there is a polynomial $`q`$ with $`\rho(H)\le q(\omega(H))`$ for all induced subgraphs $`H`$ of its members; there is a constant $`c`$ with $`\alpha\text{-}\rho(H)\le c`$ for all these $`H`$. The second statement always implies the first [1, Proposition 3.4].

**Theorem 1.** No basic hyperparameterisation of the chromatic number is weakly awesome. More precisely, there are graphs $`W_k`$, $`k\ge0`$, such that $`\chi(H)\le\omega(H)^2`$ for all induced subgraphs $`H`$ of all $`W_k`$, while $`\alpha\text{-}\rho(W_k)\ge(5/4)^{k/2}`$ for every basic hyperparameterisation $`\rho`$ of $`\chi`$.

## 2 Proof

**1. A lower bound for all hyperparameterisations.** Let $`\psi(G)=\min\{\alpha(G[X]):X\subseteq V(G),\ |X|\ge\chi(G)\}`$. Then $`\alpha\text{-}\rho(G)\ge\psi(G)`$ for every basic hyperparameterisation $`\rho`$ of $`\chi`$. If opt = minmax, every $`\mathcal H\in\mathcal F_G`$ has an element $`X`$ with $`|X|\ge\rho(G)=\chi(G)`$, so $`\max_{X\in\mathcal H}\alpha(G[X])\ge\psi(G)`$. If opt = maxmin, some $`\mathcal H\in\mathcal F_G`$ has $`|X|\ge\chi(G)`$ for all $`X\in\mathcal H`$, so $`\min_{X\in\mathcal H}\alpha(G[X])\ge\psi(G)`$.

**2. The graphs.** Let $`W_0=K_1`$, and let $`W_k`$ be obtained from the cycle $`C_5`$ by substituting a copy of $`W_{k-1}`$ for every vertex. Then $`|V(W_k)|=5^k`$ and $`\omega(W_k)=\alpha(W_k)=2^k`$, so $`\chi(W_k)\ge(5/2)^k`$. Since $`C_5`$ is isomorphic to its complement, $`W_k`$ is isomorphic to its complement, by induction.

**3. Weighted colourings of $`C_5`$.** Let $`w_1,\dots,w_5\ge0`$ be integers and let $`B`$ be obtained from $`C_5`$ by substituting a clique with $`w_i`$ vertices for the vertex $`i`$. Let $`M=\max\bigl(\max_i(w_i+w_{i+1}),\lceil\frac12\sum w_i\rceil\bigr)`$, indices modulo 5. Then $`\chi(B)\le M`$. We use induction on $`\sum w_i`$. If some $`w_i=0`$, then $`B`$ is a substitution of cliques into a path; so it is perfect and $`\chi(B)=\omega(B)\le M`$. Let all $`w_i\ge1`$. It is enough to find two non-adjacent vertices $`i,j`$ of $`C_5`$ such that $`M`$ decreases when $`w_i,w_j`$ decrease by 1; then one new colour is used for one vertex in each of the two cliques. The term $`\lceil\frac12\sum w_i\rceil`$ always decreases by 1. If some edge of $`C_5`$ has $`w_l+w_{l+1}<M`$, take the two non-adjacent vertices that meet the other four edges. If all five edges have $`w_l+w_{l+1}=M`$, then all $`w_i`$ are equal to some $`w\ge1`$, and $`M\ge\lceil5w/2\rceil>2w`$, a contradiction.

**4. $`\chi(H)\le\omega(H)^2`$ for every induced subgraph $`H`$ of $`W_k`$.** Induction on $`k`$; $`k=0`$ is clear. The null graph has $`\chi=\omega=0`$. $`H`$ arises from $`C_5`$ by substituting induced subgraphs $`H_1,\dots,H_5`$ of $`W_{k-1}`$ (possibly null). Let $`x_i=\omega(H_i)`$ and $`p=\omega(H)=\max_i(x_i+x_{i+1})`$. By induction $`H_i`$ has a colouring with $`w_i=x_i^2`$ colours, and together with a colouring of $`B`$ from step 3 this gives $`\chi(H)\le M`$. We have $`w_i+w_{i+1}\le(x_i+x_{i+1})^2\le p^2`$. It remains to show $`\sum x_i^2\le2p^2`$; then $`M\le p^2`$, since $`p^2`$ is an integer. Let $`x_1`$ be the largest of the $`x_i`$. If $`x_1\le p/2`$, the sum is at most $`5p^2/4`$. Otherwise let $`y=p-x_1<p/2`$. Then $`x_2,x_5\le y`$, and $`x_3+x_4\le p`$ with $`x_3,x_4\le x_1`$, so $`x_3^2+x_4^2\le x_1^2+y^2`$ (if both are at most $`p/2`$, the left side is at most $`p^2/2\le x_1^2+y^2`$; if one of them is $`a>p/2`$, the left side is at most $`a^2+(p-a)^2`$, which increases with $`a\le x_1`$). So the sum is at most $`2(p-y)^2+3y^2=2p^2-y(4p-5y)\le2p^2`$.

**5. Sets with small independence number.** Let $`X\subseteq V(W_k)`$ and $`m=\alpha(W_k[X])`$. In the complement of $`W_k`$, which is isomorphic to $`W_k`$, the set $`X`$ induces a graph with clique number $`m`$. By step 4 this graph has a colouring with $`m^2`$ colours. So $`X`$ is the union of at most $`m^2`$ cliques of $`W_k`$, and $`|X|\le m^2\,2^k`$. If $`|X|\ge\chi(W_k)\ge(5/2)^k`$, then $`m^2\ge(5/4)^k`$. Hence $`\psi(W_k)\ge(5/4)^{k/2}`$. With step 1 this proves the inequality of the theorem. The class of all induced subgraphs of the graphs $`W_k`$ then shows that $`\rho`$ is not weakly awesome. ∎

## 3 Remarks

- *What was used of $`\chi`$.* The proof works for every integer-valued graph parameter $`\pi`$ with $`\pi(G)\ge|V(G)|/\alpha(G)`$ for all non-null $`G`$ and $`\pi(H)\le q(\omega(H))`$, $`q`$ a polynomial, for all induced subgraphs $`H`$ of the $`W_k`$.
- *A criterion.* Let $`\pi`$ be an integer-valued graph parameter with $`0\le\pi(G)\le|V(G)|`$ for all $`G`$, and let $`\psi_\pi(G)=\min\{\alpha(G[X]):|X|\ge\pi(G)\}`$. Then $`\pi`$ has a weakly awesome (awesome) basic hyperparameterisation if and only if $`\psi_\pi`$ is bounded on every class in which $`\pi`$ is bounded by a polynomial (by any function) of $`\omega`$ for all induced subgraphs. Necessity is step 1. For sufficiency take opt = minmax and the single hypergraph of all $`X`$ with $`|X|=\pi(G)`$ and $`\alpha(G[X])=\psi_\pi(G)`$.
- *Not shown.* Nothing is said here about the degeneracy, the treewidth or the symmetric difference with other hyperparameterisations than those studied before.

## 4 Computation and search

`programs/check_chi.py` is not used in the proof. For $`k\le2`$ it enumerates the values of $`\omega`$, $`\alpha`$ and $`\chi`$ that occur for induced subgraphs of $`W_k`$, with the largest number of vertices for each triple, and confirms the bounds of steps 4 and 5 for them. It confirms the formula of step 3 for all weights 0, 1, 2 by exhaustive colouring.

On 2026-12-26 we searched DataCite with six queries, GitHub with a code search for the number and the title of [1] and for "weakly awesome", the titles of the papers that OpenAlex lists as citing [1], and the texts of 29 related papers for the word "hyperparameterisation". We found no answer to the question. The reviewer searched separately, but could not reach DataCite and OpenAlex, and found none. The proof is short, and we may have missed an earlier source. That substitution preserves polynomial $`\chi`$-boundedness is known [2, Theorem 2.3]; step 4 is a direct proof for the case needed here.

## 5 Formal proof (added in version 2)

The folder `lean/` contains a proof of Theorem 1 in Lean 4 with Mathlib. It uses only the axioms `propext`, `Classical.choice` and `Quot.sound`. Anthropic Claude wrote the file after the proof given here. It proves the bound $`\chi(H)\le\omega(H)^2`$ of step 4, the lower bound for $`\alpha\text{-}\rho(W_k)`$, and that no basic hyperparameterisation of $`\chi`$ is weakly awesome. It also proves that $`\chi`$ has a basic hyperparameterisation, so the theorem is not empty. In the file, weakly awesome is written as one implication for arbitrary sets of graphs. [lean/README.md](lean/README.md) explains why its negation gives the negation in the sense of [1], and where the proof differs from the text.

Not formalized are the remarks of Section 3, the equalities $`\omega(W_k)=\alpha(W_k)=2^k`$ (only $`\alpha(W_k)\le2^k`$ is proved, which is enough), and the computations of Section 4. That the definitions in the file agree with those of [1] is a matter of reading, not of proof.

**Versions.** Version 1 (2026-12-26): first version. Version 2 (2026-12-26): the Lean proof, this section and the corresponding sentences in the status. These additions to the text were not reviewed.

## References

[1] K. Bešter Štorgel, C. Dallard, V. Lozin, M. Milanič, V. Zamaraev, *Awesome graph parameters*, arXiv:2511.05285v3.

[2] M. Chudnovsky, I. Penev, A. Scott, N. Trotignon, *Substitution and χ-boundedness*, J. Combin. Theory Ser. B 103 (2013), 567–586, arXiv:1302.1145. Read by the reviewer only.
