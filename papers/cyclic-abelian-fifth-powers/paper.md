# Binary words of every length avoiding abelian 5-powers cyclically

2026-12-26 (version 1)

> **Status.** AMR-2026-154. Written by an AI system (Anthropic Claude): statement, proof and programs. The upper bound $`A(2)\le5`$ is a **computer-assisted proof**: Lemma 1 and Proposition 2 are proved by hand, and the theorem also needs the finite computations (a) and (b) of Section 4. The lower bound $`A(2)\ge5`$ is due to Peltomäki and Whiteland. A second AI system (OpenAI Codex, report [ANS-952](../../reviews/ANS-952-codex-review-abelian-5powers-154.md)) reviewed a working note with the same statements, proofs, data and checking program. It found Lemma 1, Proposition 2 and the induction correct. Its own programs accepted all 499 certificates and confirmed all 1997 base words. The reviewer had the proofs, so the review was not blind. The text was edited after the review; Section 7 lists the changes. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed, and the search for earlier work is incomplete (Section 6).
>
> **Closest earlier work.** A note by A. Manrique de Lara Martín, written with an AI assistant [M], proves the corresponding statement $`A(3)=3`$ for ternary words and abelian cubes, also by a uniform morphism together with one marker word for each residue, and a finite certificate. The present proof has the same framework. What differs is explained in Section 5. For binary words, the weaker bound $`A(2)\le6`$ was proved before in Lean in a public repository [T].

## Abstract

A word $`W`$ avoids abelian $`N`$-powers cyclically if every abelian $`N`$-power occurring in the infinite periodic word $`W^\omega`$ has period at least $`|W|`$. Let $`A(k)`$ be the least $`N`$ such that for every length $`n`$ some word of length $`n`$ over $`k`$ letters avoids abelian $`N`$-powers cyclically. Peltomäki and Whiteland proved $`5\le A(2)\le 8`$ and asked whether $`A(2)=5`$. We give a computer-assisted proof that $`A(2)=5`$: for every $`n\ge1`$ there is a binary word of length $`n`$ that avoids abelian 5-powers cyclically. The words are $`\sigma(w)x`$ with a shorter word $`w`$, a uniform morphism $`\sigma`$ of length 499 and a marker word $`x`$ that depends on the residue of $`n`$ modulo 499. The framework of a uniform morphism with one marker word per residue was used before by Manrique de Lara Martín (Zenodo, 4 December 2026) to prove $`A(3)=3`$. Here the induction runs over a stronger statement, that both $`W`$ and $`W0`$ avoid abelian 5-powers cyclically. The proof uses 499 certificates and 1997 explicit words, which are checked by short programs.

## 1. Statement

The words are binary. For a word $`u`$ let $`|u|`$ be its length, $`|u|_1`$ the number of letters 1, and $`\psi(u)=(|u|,|u|_1)`$. An *abelian $`N`$-power of period $`m\ge1`$&#8203;* is a word $`u_1u_2\cdots u_N`$ with $`|u_i|=m`$ for all $`i`$ and $`|u_1|_1=\cdots=|u_N|_1`$. A word $`W`$ of length $`n`$ *avoids abelian $`N`$-powers cyclically* if every abelian $`N`$-power that occurs in $`W^\omega=WWW\cdots`$ has period at least $`n`$ [PW].

**Theorem.** [hand proof and finite computations] For every $`n\ge1`$ there is a binary word of length $`n`$ that avoids abelian 5-powers cyclically. Hence $`A(2)=5`$.

The lower bound $`A(2)\ge5`$ is due to Peltomäki and Whiteland: no binary word of length 8 avoids abelian 4-powers cyclically. The program `small.cpp` repeats this finite search.

Call $`W`$ *good* if it avoids abelian 5-powers cyclically. For $`n\ge1`$ let $`H(n)`$ be the statement: there is a word $`W`$ of length $`n`$ such that $`W`$ and $`W0`$ are both good. We prove $`H(n)`$ for all $`n\ge1`$.

**Lemma 1.** [hand proof] If $`U`$ is not good and $`N=|U|`$, then $`U^\omega`$ contains an abelian 5-power of period $`m\le N/2`$.

*Proof.* $`U^\omega`$ contains an abelian 5-power of period $`m<N`$. Let $`p_j=p_0+jm`$, $`0\le j\le5`$, be its cuts, taken on the circle $`\mathbb Z/N`$, and let $`v`$ be the common vector $`\psi`$ of the blocks. The arc of length $`N-m`$ that starts at $`p_{j+1}`$ ends at $`p_j`$ and has the vector $`\psi(U)-v`$. The five arcs from $`p_5`$ to $`p_4`$, from $`p_4`$ to $`p_3`$, and so on to $`p_0`$, are consecutive. So they form an abelian 5-power of period $`N-m`$. One of $`m`$ and $`N-m`$ is at most $`N/2`$. $`\square`$

## 2. Certificates

Let $`d=499`$. For $`2\le r\le500`$ we consider triples $`(\sigma_0,\sigma_1,x)`$ of binary words with $`|\sigma_0|=|\sigma_1|=d`$, $`|x|=r`$ and $`|\sigma_0|_1\ne|\sigma_1|_1`$. Let $`\sigma`$ be the morphism $`0\mapsto\sigma_0`$, $`1\mapsto\sigma_1`$. There is a linear map $`\Sigma`$ on $`\mathbb Q^2`$ with $`\Sigma\psi(u)=\psi(\sigma(u))`$ for every word $`u`$, and it is injective because $`\psi(\sigma_0)`$ and $`\psi(\sigma_1)`$ are linearly independent. Let $`L`$ be the lattice spanned by $`\psi(\sigma_0)`$ and $`\psi(\sigma_1)`$. Let $`y`$ be the empty word $`\varepsilon`$ or the word $`0`$, and $`X=\psi(xy)`$.

*Cut types.* Each cut type $`c`$ has a vector $`\pi(c)`$:

- the boundary, with $`\pi=0`$;
- $`(a,t)`$ with $`a\in\{0,1\}`$ and $`1\le t<d`$, where $`\pi`$ is $`\psi`$ of the prefix of $`\sigma_a`$ of length $`t`$;
- the marker cuts $`s`$ with $`1\le s<|xy|`$, where $`\pi`$ is $`\psi`$ of the prefix of $`xy`$ of length $`s`$.

*Representatives.* Let $`z\in\{\varepsilon,0\}`$. The boundary has the only representative $`0`$. The type $`(a,t)`$ has the representatives $`\pi`$ and $`\pi-\psi(\sigma_a)`$. A marker cut has the representatives $`\pi`$ and $`\pi-\Sigma\psi(z)`$.

*Admissible sequences.* These are integers $`0=E_0\le E_1\le\dots\le E_5`$ whose increments $`E_{j+1}-E_j`$ are 0 or 1, with no two consecutive increments equal to 1. In particular $`E_5\le3`$.

The triple is a **valid certificate** for $`r`$ if the following holds for both choices of $`y`$.

1. Let $`c_0,\dots,c_5`$ be cut types and $`E`$ an admissible sequence such that the vectors $`\pi(c_j)+E_jX`$ form an arithmetic progression modulo $`L`$. Then there are $`z\in\{\varepsilon,0\}`$ and representatives $`\pi'_j`$ of $`c_j`$ such that the vectors $`\rho_j=\pi'_j+E_j(X-\Sigma\psi(z))`$ form an arithmetic progression in $`\mathbb Z^2`$ whose difference $`C`$ has first coordinate at most $`d`$.
2. For all letters $`a,b`$, the words $`\sigma_a\sigma_b`$ and $`\sigma_a\,xy\,\sigma_b`$ contain no abelian 5-power.

This is a finite condition.

## 3. The induction step

**Proposition 2.** [hand proof] Let $`(\sigma_0,\sigma_1,x)`$ be a valid certificate for $`r`$, let $`K\ge4`$, and let $`w`$ be a word of length $`K`$ such that $`w`$ and $`w0`$ are good. Then $`\sigma(w)x`$ and $`\sigma(w)x0`$ are good. So $`H(K)`$ implies $`H(499K+r)`$.

*Proof.* Let $`y\in\{\varepsilon,0\}`$, $`U=\sigma(w)xy`$ and $`N=|U|=dK+r+|y|\le dK+501`$. Suppose that $`U`$ is not good. By Lemma 1 there is an abelian 5-power in $`U^\omega`$ with period $`m\le N/2`$. Let $`P`$ be the common vector of its blocks and let cuts $`0,\dots,5`$ be its cuts.

*Coordinates.* We write $`U^\omega`$ as a sequence of copies of $`U`$. A cut between two copies is counted as the beginning of the later copy. Let cut $`j`$ lie in the copy with number $`E_j`$, counted from the copy of cut 0. Two consecutive blocks have total length $`2m\le N`$, so they advance the number of the copy by at most 1. Hence $`E`$ is admissible. Inside its copy, each cut is a boundary (before or after the image of a letter of $`w`$), a cut $`(a,t)`$ inside the image of a letter $`a`$ of $`w`$, or a marker cut. Let $`c_j`$ be its type, and let $`i_j`$ be the number of letters of $`w`$ whose images lie completely before the cut in its copy; so $`i_j=K`$ for marker cuts and for the boundary between $`\sigma(w)`$ and $`x`$. The vector of the part of $`U^\omega`$ from the beginning of copy 0 to cut $`j`$ is

```math
\Phi_j=E_j\bigl(\Sigma\psi(w)+X\bigr)+\Sigma\psi(w_1\cdots w_{i_j})+\pi(c_j),\qquad \Phi_{j+1}-\Phi_j=P .
```

Modulo $`L`$ this says that the vectors $`\pi(c_j)+E_jX`$ form an arithmetic progression. Take $`z`$, $`\pi'_j`$, $`\rho_j`$ and $`C`$ from condition 1.

*Lift.* Let $`\varphi_j`$ be $`\psi`$ of the following prefix $`q_j`$ of $`(wz)^\omega`$: first $`E_j`$ copies of $`wz`$, then $`w_1\cdots w_{i_j}`$; then one more letter $`w_{i_j+1}=a`$ if $`c_j=(a,t)`$ and $`\pi'_j=\pi(c_j)-\psi(\sigma_a)`$; and then $`z`$ if $`c_j`$ is a marker cut and $`\pi'_j=\pi(c_j)-\Sigma\psi(z)`$. In all cases $`\Phi_j=\Sigma\varphi_j+\rho_j`$. Hence $`\Sigma(\varphi_{j+1}-\varphi_j)=P-C`$ for all $`j`$. Since $`\Sigma`$ is injective, $`\varphi_{j+1}-\varphi_j`$ is the same vector $`(k',h')`$ for all $`j`$.

*Range of $`k'`$.* Let $`\lambda`$ be the first coordinate of $`C`$. Then $`dk'=m-\lambda`$. As $`m>0`$ and $`\lambda\le d`$, we get $`k'>-1`$, so $`k'\ge0`$. The first coordinates of the $`\pi'_j`$ lie between $`-498`$ and $`500`$, that of $`X-\Sigma\psi(z)`$ lies between $`-497`$ and $`501`$, and $`E_5\le3`$. So $`|5\lambda|\le998+3\cdot501=2501`$ and $`|\lambda|\le500`$. Therefore

```math
k'\le\frac{N/2+500}{499}\le\frac K2+\frac{750.5}{499}<\frac K2+2\le K .
```

*The case $`k'\ge1`$.* The ends of the prefixes $`q_0,\dots,q_5`$ delimit five consecutive factors of $`(wz)^\omega`$ of length $`k'`$ with the same number of letters 1. This is an abelian 5-power of period $`k'<K\le|wz|`$. So $`wz`$ is not good. But $`wz`$ is $`w`$ or $`w0`$, a contradiction.

*The case $`k'=0`$.* Then $`(k',h')=0`$, and all $`q_j`$ end at the same position of $`(wz)^\omega`$. Suppose first that this position lies between two letters $`w_i,w_{i+1}`$ of one copy of $`w`$. Then every cut lies in the part $`\sigma(w_iw_{i+1})`$ of the corresponding copy of $`U`$, ends included, and this word contains the abelian 5-power. Otherwise the position lies between the last letter of a copy of $`w`$ and the first letter of the next one, before or after $`z`$. (If it is the beginning of copy 0, take one more copy of $`U`$ on the left.) Then every cut lies in the factor $`\sigma(w_K)\,xy\,\sigma(w_1)`$ of $`U^\omega`$ between these copies, and this factor contains the abelian 5-power. Both contradict condition 2. $`\square`$

## 4. Computations

**(a) Base words.** [computation] The file `data/base.txt` gives, for every $`n`$ with $`1\le n\le1997`$, a word $`W`$ of length $`n`$ such that $`W`$ and $`W0`$ are good. Two programs test this from the definition: `cyc.cpp` with all periods $`1\le m<|W|`$, and `verify_base.py`, which uses Lemma 1 and tests $`m\le|W|/2`$.

**(b) Certificates.** [computation] The file `data/certificates.txt` gives a triple $`(\sigma_0,\sigma_1,x)`$ for every $`r`$ with $`2\le r\le500`$. The program `check.cpp` tests the conditions of Section 2 and accepts all 499. It finds the progressions modulo $`L`$ with a hash table on an invariant that determines the class modulo $`L`$.

**(c) Small lengths.** [computation] No binary word of length 8 avoids abelian 4-powers cyclically. Exactly 64 binary words of length 8 avoid abelian 5-powers cyclically.

`check.cpp` takes $`d`$ from the length of the first image and does not test the form of its input. That the 499 rows are binary words with $`|\sigma_0|=|\sigma_1|=499`$, $`|x|=r`$ and $`r=2,\dots,500`$ is tested separately in `run_checks.sh`.

**Independent check.** The reviewer wrote separate programs, with a different description of the classes modulo $`L`$, and obtained the same results for (a), (b) and (c); see ANS-952, Section 4. These programs are not included here.

**Controls.** Sixty certificates were damaged by five random transpositions of adjacent letters. `check.cpp` rejects 59 of them. The conditions can survive a small change, so the one that is accepted is not an error. For each of the 499 certificates one word $`\sigma(w)x`$, with $`w`$ from (a) of length 4 to 9 or 12, was tested directly, together with $`\sigma(w)x0`$; all are good, as Proposition 2 says. Six words made with $`w=000000`$, which is not good, were tested in the same way and all are rejected. These tests are not part of the proof.

The certificates and base words were found by simulated annealing. How they were found does not matter for the proof, and the search programs are not included.

*Proof of the theorem.* By (a), $`H(n)`$ holds for $`1\le n\le1997`$. Let $`n\ge1998`$ and suppose that $`H(n')`$ holds for all $`n'<n`$. Write $`n=499K+r`$ with $`2\le r\le500`$. Then $`4\le K<n`$, so $`H(K)`$ holds, and Proposition 2 with the certificate for $`r`$ gives $`H(n)`$. So for every $`n`$ there is a good word of length $`n`$, and $`A(2)\le5`$. With the lower bound of Peltomäki and Whiteland, $`A(2)=5`$. $`\square`$

## 5. Remarks

These remarks are not used in the proof.

1. *Comparison with [M].* According to its abstract, [M] uses images $`\sigma(W)`$ of shorter solutions for the lengths divisible by 300, and words $`\sigma(w)x_r`$ with an arbitrary abelian-cube-free word $`w`$ for the other residues. Here $`w`$ has to be a solution of the stronger problem $`H(K)`$ for every residue. In return, condition 1 does not forbid all progressions modulo $`L`$. It allows those that come from a progression in $`w^\omega`$ or $`(w0)^\omega`$, where the marker is replaced by the empty word or by the letter 0. Some progressions modulo $`L`$ always remain, for the following reason, which is given in ANS-952. Let $`F_a(t)`$ be the number of letters 1 before position $`t`$ in the two-sided periodic word with period $`\sigma_a`$, with $`F_a(0)=0`$, and let $`X=(s,h)`$. The function $`F_0(t)-F_1(t-s)-h`$ changes by at most 1 in each step, and it changes by $`|\sigma_0|_1-|\sigma_1|_1\ne0`$ when $`t`$ is replaced by $`t+d`$. So it is zero for some $`t`$. At such a $`t`$ there are cut types $`c,c'`$ with $`\pi(c)\equiv\pi(c')+X`$ modulo $`L`$. Taking $`c`$ before one jump and $`c'`$ after it gives a constant progression.
2. *Parity.* If $`n`$ and $`|W|_1`$ are both even, then $`W`$ is not good. Let $`f(s)`$ be the number of letters 1 in the first half of the rotation of $`W`$ by $`s`$, minus $`|W|_1/2`$. Then $`f(s+n/2)=-f(s)`$, and $`f`$ changes by at most 1 in each step, so $`f(s)=0`$ for some $`s`$. This gives two halves with equal vectors, and hence abelian powers of period $`n/2`$ of every exponent.
3. The residues 0 and 1 modulo 499 are treated with $`|x|=499`$ and $`|x|=500`$, because our searches with $`|x|\le1`$ did not succeed.

## 6. Earlier work and searches

The question whether $`A(2)=5`$, $`A(3)=3`$ and $`A(4)=2`$ is asked in the last section of [PW]. Theorem 1.1 there states $`5\le A(2)\le8`$, $`3\le A(3)\le4`$, $`2\le A(4)\le3`$ and $`A(k)=2`$ for $`k\ge5`$. The note [M] proves $`A(3)=3`$ and says that the values $`A(2)`$ and $`A(4)`$ remain open. The question about $`A(4)`$ is not treated here. In a public repository, $`5\le A(2)\le6`$ was proved in Lean by another construction ([T], merged on 13 December 2026); the present upper bound is smaller by one, but it is not formalized.

On 2026-12-26 we searched DataCite (the subject words, the names of the authors of [PW], the arXiv number and the DOI of [PW]), arXiv listings and the web, and the reviewer searched DataCite and arXiv again. No proof of $`A(2)=5`$ was found. We also searched the issues and pull requests on GitHub for the arXiv number and, in the repository of [T], for the subject words and the authors of [PW]. This gave [T] and no proof of $`A(2)=5`$. **The search is incomplete:** the code search of GitHub failed because of access limits. So this does not show that there is no earlier proof.

## 7. Changes after the review

The review was made on a working note. The statements, the proofs, the data files and `check.cpp` are the same here. Changed: the notation and the wording of the case $`k'=0`$ in Proposition 2; the first remark of Section 5 (the argument from ANS-952 was added); the test of the form of the certificates in `run_checks.sh` and the sentence about it in Section 4; `e2e.py`, which now takes its files as arguments and tests the number of results; the first comment of `small.cpp`; the Status and Section 6, where [T] was added. These changes have not been reviewed.

## References

- [PW] J. Peltomäki, M. A. Whiteland, *Avoiding abelian powers cyclically*, Advances in Applied Mathematics 121 (2020); arXiv:2006.06307.
- [M] A. Manrique de Lara Martín, *Ternary words of every length avoiding abelian cubes cyclically: A(3) = 3*, Zenodo, 4 December 2026, doi:10.5281/zenodo.24822001.
- [T] *Cyclic avoidance of binary abelian 6-powers (5 <= A(2) <= 6)*, GitHub repository tomato414941/truth-mines, [pull request 378](https://github.com/tomato414941/truth-mines/pull/378), merged 13 December 2026.
