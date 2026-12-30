# Decomposition before assembly for the operations named in Conjecture D of Rabel and Runge

2026-12-30 (version 2)

> **Status.** AMR-2026-121. Written by AI systems. The proof of Theorem 1, the counterexample (Theorem 2) and the computations that first tested them are due to OpenAI Codex ([ANS-784](../../reviews/ANS-784-codex-rabel-runge-excerpt.md)). Anthropic Claude checked them, wrote its own program, added Theorem 3 (with its proof) and wrote this text. A second Codex run reviewed the three theorems and this text ([ANS-873](../../reviews/ANS-873-codex-review-rabel-runge-121.md)) and found the theorems correct; it asked for a narrower statement about the conjecture and two corrections in Section 6, which were made after the review and not reviewed again. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 6 says what was searched.
>
> **Lean 4 (version 2).** Lean checks Theorem 1. It puts decomposition before gluing for operations S, C and G, including the variant with structural component extraction followed by H, S and C operations. The file represents each model by its vertex set and hidden set, with a fixed parent relation. The counterexample in Theorem 2 and the result of Theorem 3 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

## 1. The question

Rabel and Runge [RR] compute "structured kernels", given by a causal graph with hidden nodes, from other such kernels by graphical operations: simplification (Lemma 4.5), computation of c-components (Lemma 4.7) and gluing (Lemma 4.8). Version 3 (9 December 2026) states on page 29:

> **Conjecture D (Decomposition Before Assembly).** If a regular computation is possible by graphical operations, then it is possible to first perform all required decompositions, via Lemmas 4.5, 4.7, followed by all required gluing operations, Lemma 4.8, afterwards.

**What we answer.**

* The conclusion of the conjecture names Lemmas 4.5, 4.7 and 4.8. For derivations that use these operations, as stated in the main text of [RR], we prove it (Theorem 1). The same holds when the decompositions are those of the authors' algorithm `CGDecomp`. The hypothesis, "by graphical operations", does not list the operations, so this does not settle every reading of the conjecture.
* The appendix of [RR] contains a more detailed form of Lemma 4.5 (Lemma B.12), which also says that any further inner nodes may be hidden by marginalization. If this *hiding* is allowed at any point as an operation of its own, then "all decompositions first, then only gluing" is false, already for two nodes (Theorem 2).
* With hiding, one marginalization at the very end is enough: every derivation can be replaced by decompositions, then gluings, then one hiding step (Theorem 3).

Which of these readings the authors intend we do not know. In a worked example of their appendix they marginalize after gluing; their identification algorithm takes a fixed set of hidden nodes as part of its target, and we have not shown that it searches over targets with fewer hidden nodes. In all statements below, the rearranged derivation starts from the same known models and yields the same model; we do not claim equality of the two computations as functionals on inputs that do not come from a model. None of this says anything about the other conjectures of [RR] (completeness of the operations, of extraction from data, or of the identification algorithm).

## 2. Definitions

We use the definitions of [RR, Section 4 and Appendix B]. A *model* (G, L) consists of an acyclic graph G with *inner* and *outer* nodes, edges ending only in inner nodes, and a set L of *hidden* inner nodes. Inner nodes carry fixed kernels with a fixed assignment of parents; the other inner nodes are *observed*. A *submodel* A of (G, L) (Definition 4.4) has inner nodes among those of G, contains all their parents, has exactly the edges of G into its inner nodes, the same kernels, and the hidden set L ∩ (inner nodes of A). We take the outer nodes of every model to be the parents of inner nodes that are not inner; outer nodes without children only add an argument on which nothing depends. In an operand of a gluing, no outer node is hidden in the target (the operand carries the hidden set of the target restricted to its nodes, and hidden nodes are inner).

A *witness path* is a directed path from a hidden node h to an observed node y whose intermediate nodes are all hidden. Call h *idle* if no witness path starts at h. Two nodes are linked if a witness path joins them or if they are observed nodes reached by witness paths from the same h. The classes of the generated equivalence relation on the observed and non-idle hidden nodes are the inner node sets of the *structural c-components* (Definitions 4.6 and B.16). Each comes with its parents as outer nodes and with the inherited hidden set. So every non-idle hidden node lies in exactly one structural c-component, the parents of a c-component that lie outside it are observed or outer, and the set of idle nodes is closed under descendants (all their children are idle hidden nodes).

The operations are as follows.

* **S** (Lemma 4.5): delete a set D of inner nodes with Desc(D) ⊆ D.
* **C** (Lemma 4.7): pass to one structural c-component.
* **G** (Lemma 4.8): from submodels A and B of (G, L) such that every structural c-component of (G, L) is a submodel of A or of B, obtain (G, L).
* **H** (Lemma B.12, first claim): from (G, L) obtain H_R(G, L) = (G, L ∪ R) for a set R of observed nodes.

A *derivation* of a model from a set K of known models is a finite tree of operations with leaves in K. The revealing operation (Corollary 4.9) is obtained in [RR] from C and G (Corollary B.23), so it needs no separate treatment.

## 3. Theorem 1: the three operations named in the conjecture

**Theorem 1.** Every derivation with S, C and G can be replaced by a derivation of the same model in which no S or C comes after a G. The same holds if in addition a block "extract a structural c-component, then apply any finite sequence of H, S and C" may be used as a decomposition.

**Lemma 1.** If T is obtained by gluing A and B, and Q is a structural c-component of T, then Q is a structural c-component of A or of B.

*Proof.* By the hypothesis of G, Q is a submodel of one operand, say A. The witness paths that connect Q lie in Q, hence in A. Every witness path of A is one of T, because A is a submodel of T. So the class of A that contains the nodes of Q is exactly the node set of Q. Parents and kernels agree. ∎

**Lemma 2.** If T is obtained by gluing A and B, and T' is obtained from T by S with the set D, then T' is obtained by gluing A' and B', where A' and B' arise from A and B by S with D ∩ (inner nodes of A) and D ∩ (inner nodes of B).

*Proof.* A descendant in A of a deleted node is an inner node of A and a descendant in T, so it is deleted; the two simplifications are therefore allowed. No deleted node is a parent of a retained inner node, so A' and B' are submodels of T'. A structural c-component Q' of T' is connected by witness paths that are also witness paths of T, so all its nodes lie in one structural c-component Q of T. Say Q is a submodel of A. The nodes of Q' are inner nodes of A that are not deleted, and their parents are kept, so Q' is a submodel of A'. ∎

*Proof of Theorem 1.* If an S or C comes after a G somewhere in the tree, then some S or C is applied directly to the result of a G. Replace it: by Lemma 2 an S above G(A, B) becomes G(S(A), S(B)); by Lemma 1 a C above G(A, B) becomes a C applied to A or to B alone. In each step the number of pairs (S or C, a G in the subtree below it) decreases, so the process stops. A block begins with C; by Lemma 1 the whole block can be performed in the same way on an operand. ∎

## 4. Theorem 2: hiding cannot be moved before gluing

**Theorem 2.** Let G be the graph X → Y. Let K consist of the model with the one inner node X (kernel μ(dx)) and the model with the one inner node Y and outer node X (kernel ν(dy | x)), both without hidden nodes. The model (G, {X}), with kernel ∫ ν(dy | x) μ(dx), is derivable by one G followed by one H, but by no derivation in which S, C and H all precede the gluings.

*Proof.* Gluing the two known models gives (G, ∅), since {X} and {Y} are its structural c-components; then hide X. For the second claim, S, C and H never increase the number of inner nodes, so before the first gluing every model has at most one inner node. Suppose a derivation with gluings only from there produces (G, {X}), and look at its first gluing whose result has both X and Y as inner nodes with X hidden and Y observed. The structural c-component of Y in that model contains X, because X → Y is a witness path. By the hypothesis of G one operand contains this component, so it already has X and Y with these statuses, a contradiction. ∎

For example, with P(X=1) = 1/3, P(Y=1 | X=0) = 1/4 and P(Y=1 | X=1) = 3/4 the target is P(Y=1) = 5/12.

It follows that a procedure that only glues cannot assemble the query (G, {X}) from these two pieces. We have not analysed whether the extraction step of the algorithm of [RR] can produce such a set of pieces.

## 5. Theorem 3: one marginalization at the end is enough

**Theorem 3.** Let M be derivable from K with S, C, G and H. Then there are a model M̃, derivable from K by applying S and C to members of K and then only G, and a set R of observed nodes of M̃ with M = H_R(M̃).

Call a derivation *normal* if it applies S and C to members of K and then only G (this is the derivation of M̃, before the final H). By Theorem 1, applying S or C to the end of a normal derivation again gives a model with a normal derivation.

**Lemma 3 (assembly).** A model whose structural c-components P₁, …, P_k all have normal derivations has a normal derivation, provided that K is not empty.

*Proof.* Let U_j be the union of P₁, …, P_j. It is a submodel of the model, and its structural c-components are P₁, …, P_j. So U_j is obtained by gluing U_{j−1} and P_j. Finally, gluing U_k with itself gives the whole model: the nodes outside U_k are idle and lie in no c-component. If k = 0, the model has no structural c-component, and the condition of G is empty; glue two copies of the empty model, obtained from a member of K by S. ∎

**Lemma 4.** Let M = H_R(M̃) with M̃ normal, and let Q be a structural c-component of M. Let M' be obtained from M̃ by deleting with S the set D of idle nodes of M, and let Q̂ be the graph of Q with the hidden set of Q minus R. Then the structural c-components of Q̂ are structural c-components of M', and they cover the nodes of Q.

*Proof.* D is closed under descendants, so S is allowed. Take a witness path of M' from h to y. It is a path through nodes hidden in M. If y is observed in M, it is a witness path of M. Otherwise y ∈ R, and y is not idle in M since it was not deleted; so the path can be extended in M through hidden nodes to an observed node of M. In both cases all nodes of the path lie in one structural c-component of M. Hence a witness path of M' that has an end in Q lies entirely in Q, and is a witness path of Q̂. Witness paths of Q̂ are witness paths of M'. So the classes of M' that meet Q are exactly the classes of Q̂. Finally, a node of Q that is hidden in Q̂ has a witness path in M to an observed node; the first node on it after the start that is not hidden in M̃ is observed in Q̂. So no node of Q is idle in Q̂. ∎

*Proof of Theorem 3.* Induction on the derivation of M. For M ∈ K take R = ∅. For H only R grows.

*S.* Deleting a set closed under descendants does not depend on which nodes are hidden: S(H_R(M̃)) = H_{R∖D}(S(M̃)), and S(M̃) has a normal derivation.

*C.* Let Q be a structural c-component of M = H_R(M̃). By Lemma 4 and C, all structural c-components of Q̂ have normal derivations, so Q̂ has one by Lemma 3; and Q = H_{R∩Q}(Q̂).

*G.* Let T = (G, L) be obtained by gluing A and B, with A = H(Ã) and B = H(B̃) by induction. Let Q be a structural c-component of T. By Lemma 1 it is a structural c-component of A, say, and Lemma 4 gives Q̂ with a set R_Q of nodes of Q such that Q = H_{R_Q}(Q̂). The sets R_Q are disjoint; let R be their union and T̃ = (G, L ∖ R). A witness path of T̃ runs through nodes hidden in T and ends in a node that is observed in T or lies in R, and nodes of R are not idle in T. So it lies in one structural c-component Q of T and is a witness path of Q̂; conversely the witness paths of each Q̂ are witness paths of T̃. A node that is idle in T stays idle in T̃. Hence the structural c-components of T̃ are those of all the Q̂. Each is obtained by C from the model M' of Lemma 4, which has a normal derivation by Theorem 1, so T̃ has one by Lemma 3, and T = H_R(T̃). ∎

## 6. Computations, prior work and limits

**Computations (not premises of the proofs).** `programs/closure.py`, written from the definitions, represents a model over a fixed graph on nodes 0 < 1 < … by its sets of inner and hidden nodes and computes closures of sets of known models under the operations. It compares (A) the closure under S, C, G with "S, C first, then G"; (B) the same with `CGDecomp`-type blocks; (C) the closure under S, C, G, H with "S, C, then G, then one H". It runs over every graph with edges from smaller to larger numbers: all sets of known models for 1 and 2 nodes, all nonempty sets of at most 3 known models for 3 nodes, and random samples for 3, 4 and 5 nodes (`output/closure.log`; 52,928 pairs of graph and set of known models). There was no failure of (A), (B) or (C). The program also counts the cases in which the closure with H is strictly larger than "S and C first, then G" (without H); there are many. The review made, with its own program, the comparison with "S, C and H first, then G" and found the closure with H strictly larger in 12,440 of the 52,928 cases. `programs/closure.py` allows gluing operands in which a hidden node of the target is an outer node; with the option `strict`, which forbids them as in Section 2, there is again no failure (`output/strict.log`). Two deliberately broken versions are detected: without C in the first phase (`control-no-C.log`) and with only one node hidden at the end (`control-hide-one.log`). Codex's own programs, not included here, checked the two-node case (ANS-784, Section 3.5).

**Prior work.** On 26 December 2026 we found no resolution of Conjecture D in: the arXiv record of [RR] (version 3 is the latest); the one paper listed by Semantic Scholar and OpenAlex as citing it (arXiv:2610.09230; the review searched its text and found no treatment of the question); DataCite searches on titles and descriptions ("symmetries and causality", "decomposition before assembly", gluing with c-components, causal identification with gluing); the arXiv and Zenodo search interfaces (queries with "decomposition before assembly", gluing, c-components, "Rabel and Runge"); GitHub issue search for the identifier and the authors in the-omega-institute/trureturing, AccelerateHumanity/open-math-swarm, lefttosolve2/open-math-agents, aadrianvv/kiwi-math-slopdrop and Okidoki9903/unsolved-science; GitHub code search for the arXiv identifier (rate limits left some repositories uncovered). The catalogue 10m-u/open-problems-catalog lists the conjecture as open (question 803, its check dated 5 October 2026). ANS-784 adds web searches made the same day. The review repeated searches on DataCite, GitHub and the web and found no resolution. These searches are limited.

**Limits.** Theorem 1 is a short rearrangement argument. The paper [RR] states the gluing lemma for models with the same hidden nodes on the overlap, and so do we. Nothing here bounds the size of the rearranged derivation usefully or says which models are derivable.

## Reference

* [RR] M. Rabel, J. Runge, *Symmetries and Causality: Causal Effect Identification Beyond IID Data*, arXiv:2609.03697 (version 3, 9 December 2026).

## Changes

- Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.
- 2026-12-26 (version 1): first version.
