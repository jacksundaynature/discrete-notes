# Four states are not enough to make two coalition announcements do more than one

2026-12-26 (version 1).

> **Status.** AMR-2026-186. Written by AI systems (Anthropic Claude). The statement proved here is Conjecture 1 of V. Dolgorukov, arXiv:2612.30854v1. The proof is a short reduction to finitely many cases, which are checked by computer (two programs, Section 4). It is a finite check that runs in a few seconds, and its mathematical value is small. Nothing is formalized in Lean. Not peer reviewed by humans; no human has checked the proof or the programs. An independent AI review of the first frozen text is included ([ANS-1013](../../reviews/ANS-1013-codex-review-cal-186.md); its line numbers refer to that text); this version makes the two corrections it asked for. We claim no novelty: the reduction uses standard facts on bisimulation.

## Abstract

For two agents $`a,b`$ and every model with at most four states, the formula $`\langle[a]\rangle\langle[a]\rangle\varphi\to\langle[a]\rangle\varphi`$ of coalition announcement logic is true at every state, for every formula $`\varphi`$. This proves Conjecture 1 of [1]. Since [1] gives a five-state model in which the formula fails, five is the smallest possible number of states.

## 1 Setting

We use the definitions of [1], Section 2. A model is $`M=(W,\sim_a,\sim_b,V)`$ with equivalence relations $`\sim_a,\sim_b`$. An announcement of agent $`i`$ is a formula $`K_i\psi`$ with $`\psi`$ in the epistemic language $`\mathcal L_{EL}`$. $`M,w\models\langle[a]\rangle\varphi`$ means that there is $`\psi\in\mathcal L_{EL}`$ with $`M,w\models K_a\psi`$ such that for all $`\chi\in\mathcal L_{EL}`$ with $`M,w\models K_b\chi`$ we have $`M^{K_a\psi\wedge K_b\chi},w\models\varphi`$, where $`M^\theta`$ is the restriction of $`M`$ to the states satisfying $`\theta`$. The source states:

> **Conjecture 1.** Let $`A=\{a,b\}`$. If $`M`$ is a model with at most four states, then $`\langle[a]\rangle\langle[a]\rangle\varphi\to\langle[a]\rangle\varphi`$ is true in every state of $`M`$, for every formula $`\varphi`$ of CAL.

**Theorem.** Conjecture 1 is true.

## 2 Announcements in finite models

Let $`M`$ be finite. By the Hennessy-Milner property, two states that are not bisimilar are separated by an epistemic formula (this also holds with infinitely many variables). Hence the sets definable in $`\mathcal L_{EL}`$ are exactly the sets closed under bisimilarity, and the extensions of the announcements $`K_i\psi`$ are exactly the sets that are closed under bisimilarity and are unions of $`\sim_i`$-classes. Call such a set containing $`w`$ a *move* of $`i`$ at $`(M,w)`$. So $`M,w\models\langle[a]\rangle\varphi`$ if and only if there is a move $`U`$ of $`a`$ such that for every move $`V`$ of $`b`$ we have $`M|(U\cap V),w\models\varphi`$.

**Lemma.** Truth of CAL formulas is the same at bisimilar pointed finite models.

*Proof.* Induction on the formula, over all pairs of bisimilar pointed finite models at once. Only the announcement operators need an argument. Let $`(M,w)`$ and $`(N,v)`$ be bisimilar, and let $`\equiv`$ be bisimilarity between states of $`M`$ and states of $`N`$. For $`[\psi]\varphi`$: by induction $`s\equiv t`$ implies that $`\psi`$ has the same value at $`s`$ and $`t`$, so $`\equiv`$ restricts to a bisimulation between $`M^\psi`$ and $`N^\psi`$. For $`\langle[G]\rangle\varphi`$: for a move $`U`$ in $`M`$ let $`U'`$ be the set of states of $`N`$ bisimilar to a state of $`U`$. It is closed under bisimilarity; it is a union of $`\sim_i`$-classes by the back condition; it contains $`v`$. In the same way a move $`Y'`$ of an opponent in $`N`$ gives a move $`Y`$ in $`M`$. If $`s\equiv t`$, then $`s\in U\cap Y`$ if and only if $`t\in U'\cap Y'`$, because both sets are closed. Hence $`\equiv`$ restricts to a bisimulation between $`M|(U\cap Y)`$ and $`N|(U'\cap Y')`$ linking $`w`$ and $`v`$. So a move of $`G`$ that guarantees $`\varphi`$ in $`M`$ gives one in $`N`$. The converse is symmetric. $`\square`$

## 3 The finite statement

Fix $`(M,w)`$. For a submodel $`N=M|X`$ with $`w\in X`$ let $`\tau(N)`$ be the bisimilarity type of $`(N,w)`$. For a move $`U`$ of $`a`$ in $`N`$ let
```math
O_N(U)=\{\tau(N|(U\cap V)) : V\text{ a move of }b\text{ in }N\}.
```
**Property P$`(M,w)`$.** For every move $`U`$ of $`a`$ in $`M`$ and every choice, for each move $`V`$ of $`b`$, of a move $`U'_V`$ of $`a`$ in $`N_V=M|(U\cap V)`$, there is a move $`U''`$ of $`a`$ in $`M`$ with $`O_M(U'')\subseteq\bigcup_V O_{N_V}(U'_V)`$.

Property P implies the formula for every $`\varphi`$. Indeed, if $`\langle[a]\rangle\langle[a]\rangle\varphi`$ is true at $`w`$, there are $`U`$ and $`U'_V`$ such that $`\varphi`$ is true in all models of all types in $`\bigcup_V O_{N_V}(U'_V)`$ (by the Lemma the value of $`\varphi`$ depends only on the type). P gives $`U''`$ whose outcomes are among these types, so $`\langle[a]\rangle\varphi`$ is true.

By the Lemma we may also replace $`M`$ by the bisimulation contraction of the submodel generated by $`w`$; this does not increase the number of states. A model with at most four states uses at most four different valuations. So it suffices to check P for all pairs of partitions of $`\{1,\dots,n\}`$, all ways of grouping the states into classes of equal valuation, and all states $`w`$, with $`n\le4`$. This is a finite check.

## 4 The computation

Both programs are in `programs/` (Python 3, standard library) and their outputs in `logs/`.

* `check2.py 4` checks P for **every** pair (model, state) with $`n\le4`$ without any reduction: 1, 16, 375 and 13,500 pairs for $`n=1,2,3,4`$. It obtains the definable sets by closing the extensions of the variables under complement, intersection, $`K_a`$ and $`K_b`$, and compares types by computing the largest bisimulation. It finds no counterexample.
* `cal.py 5` is a separate implementation, with partition refinement for bisimilarity and canonical forms of contracted models. It finds no failure of P for $`n\le4`$ and finds failures for $`n=5`$.
* **Controls.** `check2.py` also reports failure of P for the five-state model of [1], Definition 1, and for the seven-state model of [2]. So the check can detect a counterexample. The Zenodo record of [2] is no longer available (HTTP 410, removed 2026-12-18); we compared our encoding of its model (designated world, valuation and both relations) with the description in the DataCite metadata of the DOI, read on 2026-12-26.

For a fixed finite pointed model, P fails exactly when some epistemic target witnesses failure of the implication. One direction is Section 3. For the other, there are only finitely many pointed restrictions containing the designated state. For each type in the witnessing union, conjoin epistemic formulas separating it from every realized type outside the union, then disjoin these conjunctions. The resulting formula holds on all selected two-round outcomes, while every one-round move has an outcome where it fails.

Together with [1], Theorem 1, the smallest number of states of a model in which $`\langle[a]\rangle\langle[a]\rangle\varphi\to\langle[a]\rangle\varphi`$ fails for some $`\varphi`$ is five.

## 5 Earlier work

That the formula is not valid at all was shown by He [2] (seven states, 7 December 2026) and by Dolgorukov [1] (five states, 18 December 2026), who states the conjecture proved here; the question goes back to Galimullin and Alechina. On 26 December 2026 we searched DataCite (the phrase "coalition announcement", the author He with that phrase, and the arXiv number of [1]) and found no work on the conjecture. OpenAlex records 0 citations of [1]; since [1] appeared on 18 December, the index may lag, and we could not obtain a list of citing works. The search is not exhaustive.

## References

1. V. Dolgorukov, Two consecutive coalition announcements can do more than one, arXiv:2612.30854v1, 2026.
2. Z. He, Two truthful coalition-announcement rounds need not compose, Zenodo, 2026, doi:10.5281/zenodo.24914757 (record removed; metadata available from DataCite).
