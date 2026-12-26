# ANS-772 (excerpt): average-tree phylogenetic diversity of a prescribed set of taxa on normal networks

> *Editorial note (2026-12-26; not part of the report).* This is an excerpt from a research report by OpenAI Codex, not a review. Only its Section 3 is reproduced, without changes; it is Theorem 2 of [AMR-2026-105](../papers/phylogenetic-diversity-orchard-networks/paper.md), which adds the case of all taxa on orchard networks. "C1" is the question from arXiv:2604.27745, Section 6, about orchard networks. The omitted sections contain other candidate questions, the search for earlier work and a description of programs. For one of the omitted questions, about tie-permitting labeled histories (arXiv:2511.16799, Conjecture 14(i)), a later search found a record that claims a proof: Zenodo 10.5281/zenodo.24803066. SHA-256 of the complete report: `3f15aafba81365b3397cb38a11fc7ad0a7781b844a9835bfa8b850dff65b3ac0`.

**3. Complete proof for C1**

**Definitions.** A rooted binary phylogenetic network has a root of indegree zero and outdegree two; leaves have degree pair \((1,0)\); other vertices have degree pair \((1,2)\) or \((2,1)\). The latter are reticulations.

A network is **tree-child** if every nonleaf has a child of indegree one. An arc is a **shortcut** if another directed path joins its endpoints. A **normal** network is tree-child and has no shortcuts.

A switching \(\sigma\) retains one incoming arc at each reticulation. Its probability \(P(\sigma)\) is the product of those incoming-arc probabilities. Write \(U_\sigma(Z)\) for the arcs on root-to-\(Z\) paths in that switching. Thus
\[
\operatorname{APD}_{N,w}(Z)
=
\sum_\sigma P(\sigma)
\sum_{e\in U_\sigma(Z)}w(e).
\]

**External ingredient.** Theorem 3.1 of *Average-Tree Phylogenetic Diversity of Networks* proves #P-hardness of exact APD evaluation on unrestricted rooted binary networks, even when every original taxon is selected. Its proof reduces counting perfect matchings to exact APD. This is the only external hardness theorem used here. [Theorem 3.1 and proof](https://drops.dagstuhl.de/storage/00lipics/lipics-vol344-wabi2025/html/LIPIcs.WABI.2025.15/LIPIcs.WABI.2025.15.html)

**Theorem.** Exact APD evaluation for a supplied nonempty taxon subset is #P-hard on binary normal networks. The result remains true with strictly positive integer arc lengths under polynomial-time oracle reductions.

**Construction.** Let \(N=(V,E)\) be an unrestricted binary instance. For every arc \(e=(u,v)\), introduce a subdivision vertex \(s_e\) and a new taxon \(a_e\), replacing \(e\) by
\[
u\longrightarrow s_e\longrightarrow v,
\qquad
s_e\longrightarrow a_e.
\]
Call the resulting network \(N^+\).

Assign lengths
\[
w^+(u,s_e)=w(e),\qquad
w^+(s_e,v)=w^+(s_e,a_e)=0.
\]
When \(v\) is a reticulation, give \(s_e\to v\) the original probability of \(u\to v\). All other new arcs have their unique-parent probability one.

Keep the selected set equal to the original \(Z\). In particular, **none of the new taxa is selected**.

**Lemma 1 — PROVED: \(N^+\) is binary and normal.**

Subdivision preserves every original degree pair. Each \(s_e\) has degree pair \((1,2)\), and each \(a_e\) is a leaf. Acyclicity is preserved.

Every original nonleaf now has a subdivision vertex as a child, and every subdivision vertex has its new taxon as a child. Hence \(N^+\) is tree-child.

An arc whose head has indegree one cannot be a shortcut: an alternative path would have to re-enter that head through its unique incoming arc, creating a directed cycle. The remaining arcs have form \(s_e\to v\), where \(v\) is a reticulation. The only other outgoing arc of \(s_e\) leads to the leaf \(a_e\), so there is no alternative path from \(s_e\) to \(v\). Thus there are no shortcuts. ∎

**Lemma 2 — PROVED: every binary tree-child network is orchard.**

Choose a tree vertex maximal under descent, treating the root as a tree vertex. It has no tree-vertex descendant. By the tree-child property, at least one child is therefore a leaf.

If both children are leaves, they form a cherry. Otherwise its second child is a reticulation. That reticulation has an indegree-one child, which must be a leaf because a tree-vertex child would contradict maximality. The two leaves form a reticulated cherry.

A cherry reduction followed by suppression preserves tree-childness: the surviving leaf replaces its parent as an indegree-one child. A reticulated-cherry reduction likewise replaces the two suppressed parents by their leaf children, so tree-childness is preserved. Each reduction decreases the network size. Repeating reaches the one-leaf terminal network, equivalently its single-arc version. ∎

Consequently, the outputs of the construction belong to all three classes: normal, tree-child and orchard.

**Lemma 3 — PROVED: the construction preserves exact APD.**

There is a bijection between switchings of \(N\) and \(N^+\): choose \(s_e\to v\) precisely when the original switching chooses \(e=u\to v\). Corresponding switchings have identical probabilities.

Fix one such pair of switchings. For every original arc \(e=(u,v)\),
\[
e\in U_\sigma(Z)
\quad\Longleftrightarrow\quad
(u,s_e)\in U_{\sigma^+}(Z).
\]

If \(e\) is retained and leads to a selected taxon, subdivision preserves that path. Conversely, a selected path through \(u\to s_e\) cannot terminate at \(a_e\), because \(a_e\notin Z\). It must continue through the retained arc \(s_e\to v\), recovering the original selected path through \(e\).

This also handles an unchosen incoming reticulation arc: its upper half remains present in \(N^+\), but leads only to an unselected auxiliary leaf and contributes nothing.

Only upper halves carry nonzero lengths. Therefore, switching by switching,
\[
\operatorname{PD}_{\sigma^+,w^+}(Z)
=
\operatorname{PD}_{\sigma,w}(Z).
\]
Multiplying by the equal switching probabilities and summing gives
\[
\boxed{\operatorname{APD}_{N^+,w^+}(Z)
      =\operatorname{APD}_{N,w}(Z).}
\]
∎

**Hardness conclusion — PROVED.**

The transformation has
\[
|V(N^+)|=|V(N)|+2|E(N)|,\qquad
|E(N^+)|=3|E(N)|.
\]
It preserves probabilities and input bit lengths up to polynomial growth.

Apply it to the externally established hard instances with \(Z\) equal to their original full leaf set. An exact evaluator on binary normal networks would return their unrestricted APD values. Hence exact evaluation is #P-hard on normal networks, and therefore on tree-child and orchard networks. ∎

**Strictly positive lengths — PROVED.**

For nonnegative integer original lengths, use the same topology and two positive-length assignments:
\[
\begin{array}{c|cc}
\text{Arc}&b_1&b_2\\ \hline
u\to s_e&w(e)+1&2w(e)+1\\
s_e\to v&1&1\\
s_e\to a_e&1&1
\end{array}
\]
Every length is positive. Linearity in arc lengths and Lemma 3 imply
\[
\operatorname{APD}_{N^+,b_2}(Z)
-
\operatorname{APD}_{N^+,b_1}(Z)
=
\operatorname{APD}_{N,w}(Z).
\]
Thus two exact positive-length oracle calls recover the original answer. ∎

**The precise complexity consequence — PROVED.**

For rational inputs, exact APD reduces to a #P counting function. To see this, clear arc-length denominators with a common denominator \(W\). At binary reticulation \(r\), write its probabilities as
\[
a_r/b_r,\qquad (b_r-a_r)/b_r.
\]
Put \(D=\prod_r b_r\). Then
\[
WD\,\operatorname{APD}_{N,w}(Z)
=
\sum_\sigma
\left(W\operatorname{PD}_{\sigma,w}(Z)\right)
\prod_r c_{r,\sigma},
\]
where \(c_{r,\sigma}\) is \(a_r\) or \(b_r-a_r\).

Each summand is a nonnegative integer with polynomially many bits and is polynomial-time computable from \(\sigma\). A nondeterministic machine guesses \(\sigma\), then creates exactly that many accepting branches by guessing a sufficiently long binary integer and accepting below the summand. Its total accepting-path count is the displayed numerator. Both denominators have polynomial bit length.

Therefore exact evaluation on orchard networks is polynomial-time computable **if and only if every #P function is polynomial-time computable**.

The selected-set quantifier is essential. The construction does not select the auxiliary taxa. Restricting \(N^+\) back to its original taxa recovers the unrestricted network after suppression, so that induced network need not retain the tree-child or normal property.
