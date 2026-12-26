# Are the spans of unextendible biseparable bases locally indistinguishable? A three-qubit counterexample and a computation for 27 three-qutrit examples

2026-12-26 (version 1).

> **Status.** AMR-2026-166. Written by AI systems. The argument started from an answer produced by Codex; the three-qubit vectors and both computations were redone with separately written programs by Claude, which also wrote the Lean file. A review by Codex ([ANS-981](../../reviews/ANS-981-codex-review-ubb-166.md)) found both theorems correct. The changes it asked for, and one clarification of wording in the Lemma that it suggested, were made afterwards and not reviewed again. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## Abstract

Bera, Bhunia, Biswas, Chattopadhyay and Sarkar (arXiv:2508.17154v1) say it is natural to expect that every unextendible biseparable basis (UBB) constructed in their paper spans a locally indistinguishable subspace, and that the complementary subspaces do too. For their six-state three-qubit UBB neither is so: we write down an orthogonal basis of the span, and of its two-dimensional complement, each identified with certainty by one product measurement with one-way communication. The complement half also follows from the two-state theorem of Walgate, Short, Hardy and Vedral. For the 27 three-qutrit UBBs of the same paper our computation gives the opposite answer for the spans: no orthonormal basis of the span can be perfectly discriminated by LOCC among the three parties. This second statement is computer-assisted.

## 1. The question

The source calls a subspace *indistinguishable* if every orthonormal basis of it is locally indistinguishable. On page 6, after Theorem 6, it says:

> "Motivated by these results, it is natural to expect that every UBB constructed in this work forms an indistinguishable subspace, and that their complementary subspaces also exhibit this property. However, a formal proof of this remains a challenging open problem."

"Locally" is read here as LOCC with the three parties $`A,B,C`$ separate. A UBB is an orthogonal family of biseparable vectors whose orthogonal complement is non-zero and contains no vector that is a product across any bipartition; that the families below are UBBs is taken from the source.

Notation: vectors are unnormalised, $`\pm=|0\rangle\pm|1\rangle`$, $`u=2|0\rangle+|1\rangle`$, $`v=|0\rangle-2|1\rangle`$, and tensor factors are in the order $`A,B,C`$.

## 2. Three qubits

The source's set $`\mathcal U`$ (its Eq. (6)) consists, up to scaling, of

```math
|i\rangle(|00\rangle-|10\rangle),\quad |i\rangle(2|i1\rangle-|00\rangle-|10\rangle)\quad(i=0,1),\quad(|01\rangle-|10\rangle)|1\rangle,\quad +++ .
```

Its orthogonal complement is the two-dimensional space

```math
W=\{(a,a,a,b,c,b,c,c):\ 3a+2b+3c=0\}
```

(coordinates in the order $`000,001,\dots,111`$). Let $`S=\mathrm{span}\,\mathcal U=W^\perp`$, of dimension 6.

**The measurement.** $`A`$ and $`B`$ each measure in the basis $`\{+,-\}`$ and announce the results. Then $`C`$ measures in $`\{+,-\}`$ if the results are $`(+,+)`$, in $`\{u,v\}`$ if they are $`(-,+)`$, and in $`\{0,1\}`$ otherwise. The eight outcomes are the rank-one projectors onto the orthogonal product vectors

| | $`e_0`$ | $`e_1`$ | $`e_2`$ | $`e_3`$ | $`e_4`$ | $`e_5`$ | $`e_6`$ | $`e_7`$ |
|---|---|---|---|---|---|---|---|---|
| vector | $`+-1`$ | $`-+u`$ | $`++-`$ | $`--1`$ | $`+-0`$ | $`+++`$ | $`-+v`$ | $`--0`$ |
| $`\lVert e_i\rVert^2`$ | 4 | 20 | 8 | 4 | 4 | 8 | 20 | 4 |

**Theorem 1.** The following are orthogonal bases of $`S`$ and of $`W`$:

```math
S:\quad 5e_0-e_1,\; e_2-e_3,\; e_4,\; e_5,\; e_6,\; e_7;\qquad W:\quad e_0+e_1,\; e_2+2e_3 .
```

The measurement above identifies every member of either basis with certainty. Hence neither $`S`$ nor $`W`$ is indistinguishable.

*Proof.* The $`e_i`$ are pairwise orthogonal. The two vectors for $`W`$ are $`(2,2,2,0,-2,0,-2,-2)`$ and $`(1,1,1,-3,1,-3,1,1)`$; they satisfy the description of $`W`$, are orthogonal to each other and are non-zero. Within each of the two lists, different members involve disjoint sets of the $`e_i`$, so they are orthogonal; all are non-zero. They are orthogonal to $`W`$: the only overlaps to check are $`\langle 5e_0-e_1,e_0+e_1\rangle=5\cdot4-20=0`$ and $`\langle e_2-e_3,e_2+2e_3\rangle=8-2\cdot4=0`$. So they form a basis of $`W^\perp=S`$. For the same reason an outcome that occurs determines the member. $`\square`$

Normalised, the basis of $`S`$ is $`(5e_0-e_1)/\sqrt{120}`$, $`(e_2-e_3)/\sqrt{12}`$, $`e_4/2`$, $`e_5/\sqrt8`$, $`e_6/\sqrt{20}`$, $`e_7/2`$.

**What was already known.** Any two orthogonal pure states can be distinguished by LOCC with certainty (Walgate et al.), so every orthonormal basis of the two-dimensional $`W`$ is distinguishable; the complement half of the expectation fails for that reason alone. Across any single bipartition, the existence of a distinguishable basis follows from the theorem of Yu, Duan and Ying that every $`2\otimes n`$ subspace is locally distinguishable, which the source quotes. Theorem 1 gives a basis of $`S`$ with all three parties separate. It does not contradict the source's theorem that the members of a UBB cannot be perfectly distinguished: the basis in Theorem 1 is a different basis of the same span.

## 3. Three qutrits

For $`h,q,m\in\{0,1,2\}`$ the source defines a 19-member set $`\mathcal U_{hqm}`$ (its Eq. (7); the source writes it out for $`h=q=m=0`$). With $`g\in\{0,1,2\}`$ denoting the cyclic rotation of the parties ($`|\alpha\beta\gamma\rangle`$, $`|\gamma\alpha\beta\rangle`$, $`|\beta\gamma\alpha\rangle`$ for $`g=0,1,2`$), it consists of the rotations $`g=0,1,2`$ of

```math
|0\rangle(|01\rangle-|12\rangle),\;|1\rangle(|10\rangle-|21\rangle),\;|2\rangle(|10\rangle-|21\rangle),\;|0\rangle(|01\rangle+|12\rangle-2|20\rangle),\;|2\rangle(|10\rangle+|21\rangle-2|02\rangle),
```

the rotation $`h`$ of $`|1\rangle(|10\rangle+|21\rangle-2|11\rangle)`$, the rotation $`q`$ of $`|0\rangle(|01\rangle+|12\rangle+|20\rangle-3|00\rangle)`$, the rotation $`m`$ of $`|2\rangle(|10\rangle+|21\rangle+|02\rangle-3|22\rangle)`$, and $`(|0\rangle+|1\rangle+|2\rangle)^{\otimes3}`$. Put $`S=\mathrm{span}\,\mathcal U_{hqm}`$ and $`W=S^\perp`$; here $`\dim S=19`$ and $`\dim W=8`$.

**Lemma.** Suppose a measurement with fully separable elements $`E_i`$ perfectly discriminates an orthonormal basis $`(s_i)`$ of $`S`$. Then $`W`$ is spanned by fully product vectors lying in $`W`$ and by differences $`x-y\in W`$ of fully product vectors $`x,y`$.

*Proof.* Perfect discrimination means $`\langle s_j,E_is_j\rangle=\delta_{ij}`$. Since $`0\le E_i\le I`$, this gives $`E_is_j=\delta_{ij}s_j`$. Hence $`E_i=|s_i\rangle\langle s_i|+F_i`$ with $`F_i\ge0`$ supported on $`W`$, and $`\sum_iF_i=P_W`$, the projector onto $`W`$. Write $`E_i=\sum_k|\pi_k\rangle\langle\pi_k|`$ with product vectors $`\pi_k`$ (depending on $`i`$). Each $`\pi_k`$ lies in the range of $`E_i`$, so $`\pi_k=\alpha_ks_i+w_k`$ with $`w_k\in W`$. From $`E_is_i=s_i`$ we get $`\sum_k\overline{\alpha_k}\pi_k=s_i`$, that is, $`\sum_k|\alpha_k|^2=1`$ and $`\sum_k\overline{\alpha_k}w_k=0`$. If $`\alpha_k=0`$, then $`\pi_k`$ is a product vector in $`W`$. Otherwise put $`w'_k=w_k/\alpha_k`$ and $`p_k=|\alpha_k|^2`$; then $`s_i+w'_k`$ is a product vector, $`\sum_kp_k=1`$ and $`\sum_kp_kw'_k=0`$, so $`w'_a=\sum_bp_b(w'_a-w'_b)`$, and $`w'_a-w'_b`$ is a difference of two product vectors. The range of $`F_i`$ is spanned by the vectors $`P_W\pi_k`$, each a multiple of some $`w'_a`$ or a product vector in $`W`$. Finally, $`\sum_iF_i=P_W`$ shows that these ranges together span $`W`$. $`\square`$

A product vector, and a difference of two product vectors, has all three one-party flattenings (the $`3\times9`$ matrices obtained by separating one party from the other two) of rank at most 2.

**Computation.** Take coordinates $`t_1,\dots,t_8`$ on $`W`$. The 252 minors of order 3 of the three flattenings are cubic forms in $`t`$; let $`M`$ be their linear span. If $`d`$ is a linear form with $`d^3\in M`$, then $`d`$ vanishes on every $`w\in W`$ whose three flattenings have rank at most 2. For each of the 27 choices of $`(h,q,m)`$, exact rational arithmetic gives $`\dim M=115`$, and the forms $`d`$ with $`d^3\in M`$ found among the differences of two of the 27 entries of $`w`$ have a common zero set of dimension 3.

**Theorem 2** (computer-assisted). For every $`(h,q,m)`$, the vectors of $`W`$ all of whose flattenings have rank at most 2 lie in a subspace of $`W`$ of dimension 3. Consequently, no orthonormal basis of $`\mathrm{span}\,\mathcal U_{hqm}`$ can be perfectly discriminated by a fully separable measurement, and hence none by LOCC among $`A,B,C`$.

*Proof.* The first statement is the computation. By the Lemma, a discriminable basis would make $`W`$, of dimension 8, spanned by vectors all of whose flattenings have rank at most 2. LOCC measurements have separable elements, and limits of separable operators are separable. $`\square`$

So the 27 spans are indistinguishable, in agreement with the source's expectation. As a control, for $`(h,q,m)=(0,0,0)`$ the same computation using only the first flattening finds no such nonzero coordinate difference $`d`$. Accordingly **nothing is claimed here about discrimination across a single bipartition**, nor about the eight-dimensional complements, nor about the other three-qutrit families that the source mentions (other off-diagonal positions).

## 4. Related work

- Bera, Biswas, Bhunia, Chattopadhyay and Sarkar (arXiv:2604.06412v1) give a different, five-state three-qubit UBB and state that its span *is* an indistinguishable subspace. So the answer depends on the UBB. We have not checked that statement; it does not concern the six-state set of Section 2.
- Z. He, *Local state elimination and perfect discrimination separate for multipartite subspaces* (doi:10.5281/zenodo.25037346), states, for a new UBB in $`39^{\otimes3}`$, that no orthonormal basis of its span is perfectly discriminated by separable measurements. According to its description, it does not assert this for the examples listed by the source.
- Duan, Xin and Ying proved that the span of a three-qubit unextendible product basis is indistinguishable.

Searched on 26 December 2026: DataCite, arXiv (the source has only version 1; we looked at the titles of recent papers of one author and the abstracts of two), and local copies of several public repositories of machine-generated proofs. Citing papers could not be listed (Semantic Scholar and OpenAlex refused the requests). Theorem 1 was not found there.

## 5. Checks

`run_checks.sh` checks Theorem 1 in exact arithmetic (with a control: $`5e_0-2e_1`$ is not orthogonal to $`W`$) and repeats the computation of Section 3 for all 27 cases. The Lean file `lean/QubitSpan.lean` checks the finite statements behind Theorem 1 (the integer vectors, orthogonality, membership of the basis in the span, and disjointness of the outcome sets); it uses only core Lean and the axiom `propext`. It does not formalise measurements, LOCC, the unextendibility of $`\mathcal U`$, or anything in Section 3.

## References

1. S. Bera, A. Bhunia, I. Biswas, I. Chattopadhyay, D. Sarkar, *Genuinely entangled subspaces beyond strongly nonlocal unextendible biseparable bases*, arXiv:2508.17154v1.
2. S. Bera, I. Biswas, A. Bhunia, I. Chattopadhyay, D. Sarkar, *Strong nonlocality with more imaginarity and less entanglement*, arXiv:2604.06412v1.
3. J. Walgate, A. J. Short, L. Hardy, V. Vedral, Phys. Rev. Lett. 85, 4972 (2000), arXiv:quant-ph/0007098.
4. N. Yu, R. Duan, M. Ying, *Any 2⊗n subspace is locally distinguishable*, Phys. Rev. A 84, 012304 (2011).
5. R. Duan, Y. Xin, M. Ying, *Locally indistinguishable subspaces spanned by three-qubit unextendible product bases*, Phys. Rev. A 81, 032329 (2010).
6. Z. He, doi:10.5281/zenodo.25037346.
