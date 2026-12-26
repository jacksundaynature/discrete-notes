# Quaternary words of every length avoiding abelian squares cyclically

2026-12-26 (version 1)

> **Status.** AMR-2026-206. Written by an AI system (Anthropic Claude): statement, proof, data and programs. The upper bound $`A(4)\le2`$ is a **computer-assisted proof**: Lemma 0 and Propositions 1 and 2 are proved by hand from the finite facts (F1) to (F5), and the induction needs the finite checks (B1) to (B4). A second AI system (OpenAI Codex, report [ANS-1051](../../reviews/ANS-1051-codex-review-abelian-cyclic-a4-206.md)) reviewed a draft with the same theorem, data and proofs. It found the argument correct as a computer-assisted argument, with two small gaps in the written proof that can be repaired from the same data. We made the repairs as it proposed; **the repaired text has not been reviewed again** (Section 7). The reviewer had the proofs, so the review was not blind. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed, and the search for earlier work is incomplete (Section 6).
>
> **What the reviewer computed.** With its own computations: (F1) to (F5), (B1) and the lengths in (B4). With the program `member.cpp` given here: all 2672 words of (B2), and only the first 1061 of the 8663 words of (B3). For the rest of (B3) it read the program and compared the stored results with the lengths of the words. All 8663 words were checked by us, with two programs by the same author.

## Abstract

Peltomäki and Whiteland define $`A(k)`$ as the least $`N`$ such that for every length $`n`$ some word of length $`n`$ over $`k`$ letters avoids abelian $`N`$-powers cyclically. They prove $`2\le A(4)\le3`$ and ask whether $`A(4)=2`$. We give a computer-assisted proof that $`A(4)=2`$. Longer words are made from shorter ones as $`X_2\varphi(w)Y_r`$, where $`\varphi`$ is Keränen's morphism of length 85, $`X_2`$ is a fixed word and $`Y_r`$ is one of 85 words, one for each residue of the length modulo 85. The induction runs over a class of words described by a finite list of 65 near-squares around the place where the word is closed to a circle. The step is a finite computation, and the base consists of 2821 stored words and 8663 words made from short words.

## 1. Statement

Words are over $`\{0,1,2,3\}`$. $`\psi(u)\in\mathbb Z^4`$ is the vector of letter counts of $`u`$. An *abelian square of period $`m\ge1`$&#8203;* is a word $`u_1u_2`$ with $`|u_1|=|u_2|=m`$ and $`\psi(u_1)=\psi(u_2)`$. A word $`W`$ of length $`n`$ *avoids abelian squares cyclically* if every abelian square that occurs in $`W^\omega`$ has period at least $`n`$ [PW]. $`A(k)`$ is the least $`N`$ such that for every $`n`$ some word of length $`n`$ over $`k`$ letters avoids abelian $`N`$-powers cyclically.

**Theorem.** [hand proof and finite computations] For every $`n\ge1`$ there is a word of length $`n`$ over four letters that avoids abelian squares cyclically. Hence $`A(4)=2`$.

**Lemma 0.** If $`W^\omega`$, $`|W|=n`$, contains an abelian square of period $`m<n`$, then it contains one of period at most $`n/2`$.

*Proof.* Let $`p<p+m<p+2m`$ be the cuts and let $`v`$ be the common vector of the two blocks. The factor from $`p+2m`$ to $`p+m+n`$ is the rest of a period after the second block, and the factor from $`p+m+n`$ to $`p+2n`$ is the rest of a period after the first block, moved by $`n`$. Both have length $`n-m\ge1`$ and vector $`\psi(W)-v`$, and they are consecutive. So they form an abelian square of period $`n-m`$, and one of $`m`$, $`n-m`$ is at most $`n/2`$. $`\square`$

## 2. Construction

$`\varphi`$ is Keränen's morphism [K]: $`\varphi(0)`$ is the word of length 85 in `data/phi0.txt`, and $`\varphi(a)`$ is obtained from it by adding $`a`$ modulo 4 to every letter. $`M`$ is the matrix with $`\psi(\varphi(u))=M\psi(u)`$; $`|\det M|=43435`$.

Let $`X_2`$ (length 945) and $`Y_r`$, $`0\le r<85`$, be the words in `data/t85h.txt` (second line, and the 85 lines after it). Put $`\ell_r=|X_2|+|Y_r|`$. These lengths lie between 2177 and 2266 and represent every residue modulo 85 once. For a word $`w`$ let

```math
\Phi_r(w)=X_2\,\varphi(w)\,Y_r,\qquad |\Phi_r(w)|=85|w|+\ell_r .
```

**The marker.** Let $`\#`$ be a further letter with $`\psi(\#)=0`$. For a word $`w`$ of length $`K`$ let $`U_w`$ be the two-sided periodic word $`\cdots w\#w\#w\cdots`$, with letters $`U_w[i]`$, $`i\in\mathbb Z`$, and $`U_w[i]=\#`$ exactly for $`(K+1)\mid i`$. *Cut* $`c`$ is the place just before the letter $`U_w[c]`$. Put $`\varphi_r(a)=\varphi(a)`$ and $`\varphi_r(\#)=Y_r\#X_2`$. Then $`\varphi_r(U_w)=U_{\Phi_r(w)}`$ up to a shift, and we choose the shift so that the marker of the image of $`U_w[0]`$ has position 0.

**Instances.** An *instance* in $`U_w`$ is a triple $`c_0\le c_1\le c_2`$ of cuts with $`c_2-c_0\le K+1`$. Its blocks are $`b_1=U_w[c_0,c_1)`$ and $`b_2=U_w[c_1,c_2)`$, and its *defect* is $`\delta=\psi(b_1)-\psi(b_2)`$. Up to a shift by a multiple of $`K+1`$ every instance is of exactly one of the following types.

| type | condition |
|---|---|
| 8 | no cut is at a marker and the blocks contain no marker |
| 0 | $`c_0<0<c_1\le c_2`$: the marker is in $`b_1`$, no cut at a marker |
| 1 | $`c_0\le c_1<0<c_2`$: the marker is in $`b_2`$, no cut at a marker |
| 2 | $`c_0=0<c_1\le c_2<K+1`$ |
| 3 | $`c_0<c_1=0<c_2`$ |
| 4 | $`c_0\le c_1<c_2=0`$, $`c_0>-(K+1)`$ |
| 5 | $`c_0<c_1=c_2=0`$ |
| 6 | $`c_0=c_1=0<c_2`$ |
| 7 | $`c_0=0<c_1<c_2=K+1`$ |
| 9 | $`c_0=c_1=c_2=0`$ |

(If $`c_2-c_0\le K+1`$ and no cut is at a marker, the blocks contain at most one marker. If a cut is at a marker, a second cut can be at a marker only if they coincide or if $`c_0`$ and $`c_2`$ are at consecutive markers; if then $`c_1`$ coincides with one of them, the instance is of type 5 or 6.)

**Lifting.** An instance $`C_0\le C_1\le C_2`$ in $`U_{\Phi_r(w)}`$ is lifted as follows: $`c_i`$ is the index of the block $`\varphi_r(U_w[c_i])`$ that contains the letter at $`C_i`$, and $`t_i\ge0`$ is the offset of $`C_i`$ in this block. From $`C_2-C_0\le|\Phi_r(w)|+1`$ we get $`c_2-c_0\le K+1`$, with $`t_2\le t_0`$ in the case of equality. So the lift is an instance in $`U_w`$. Let $`\pi_i`$ be the vector of the prefix of length $`t_i`$ of $`\varphi_r(U_w[c_i])`$, $`x_r=\psi(Y_rX_2)`$, and let $`\varepsilon`$ be $`1`$, $`-1`$, $`0`$ if the marker is in $`b_1`$, in $`b_2`$, or in neither. Then the defects $`\delta'`$ of the instance and $`\delta`$ of its lift satisfy

```math
\delta'=M\delta+\varepsilon x_r+2\pi_1-\pi_0-\pi_2 .\qquad(1)
```

## 3. The class G

`data/dump.txt` contains finite sets $`D_0,\dots,D_4\subset\mathbb Z^4`$ (333, 322, 1489, 2539, 1387 elements), a set $`D_7`$ (4633 elements; lines `F`), and a list $`R`$ of 65 entries (type, $`c_0,c_1,c_2`$, defect), all of type 2 or 4 with $`|c_i|\le76`$. Put $`D_8=\{0\}`$. Let $`w^*`$ be the reference word in the first line of `data/t85h.txt`. For $`p>0`$ we compare the $`p`$-th letters from the beginning, and for $`p<0`$ the $`|p|`$-th letters from the end.

A word $`w`$ of length $`K\ge105`$ belongs to **G** if

- (G1) $`w`$ contains no abelian square;
- (G2) the first 30 and the last 30 letters of $`w`$ are those of $`w^*`$;
- (G3) every instance in $`U_w`$ of type $`s\in\{0,1,2,3,4\}`$ with defect in $`D_s`$ is in $`R`$, and at each of its cuts $`c_i\ne0`$ the letter $`U_w[c_i]`$ is the letter of $`U_{w^*}`$ at the corresponding place;
- (G4) no instance in $`U_w`$ of type 7 has its defect in $`D_7`$.

**Finite facts.** (computation; programs in Section 5)

- (F1) $`0\in D_0`$, $`0\in D_1`$, $`0\in D_4`$, and the only entry of $`R`$ with defect 0 is the instance $`(0,1,1)`$ of type 2, whose blocks are empty when $`\#`$ is removed.
- (F2) *Closure.* Let $`s\in\{0,1,2,3,4,7\}`$ be the type of a lift, $`s'\in\{0,1,2,3,4,7,8\}`$ the type of the instance, and $`\delta'\in D_{s'}`$. For every $`r`$, all letters at the cuts and all offsets for which these types occur, every solution $`\delta\in\mathbb Z^4`$ of (1) is in $`D_s`$. The types that occur are listed after (F5).
- (F3) *Propagation.* Take a lift that is an entry of $`R`$, or that is of type 5, 6 or 9 where the letters of the word next to the marker (at most 28) are those of $`w^*`$. For every $`r`$, every instance above it whose type is $`s'\le4`$ and whose defect is in $`D_{s'}`$ is in $`R`$; and no instance above it is an abelian square of type 8. The first 76 letters of $`X_2`$ and the last 76 letters of every $`Y_r`$ are those of $`w^*`$.
- (F4) $`\varphi`$ maps words without abelian squares to words without abelian squares (Keränen [K]; see also Carpi [C]; `keranen.py` checks it again, see Section 5).
- (F5) Every element of $`D_0,\dots,D_4,D_7,D_8`$ has coordinate sum between $`-28`$ and $`28`$.

*Types of the instance for a given lift in (F2).* The cuts of the lift that are at a marker lie in the image $`Y_r\#X_2`$. Write $`-`$, $`0`$, $`+`$ if the cut $`C_i`$ is before the marker of this image, exactly before it (at it), or after it.

| type $`s`$ of the lift | type $`s'`$ of the instance |
|---|---|
| 0 | 0 |
| 1 | 1 |
| 2 (sign of $`C_0`$) | $`-`$: 0; $`0`$: 2; $`+`$: 8 |
| 3 (sign of $`C_1`$) | $`-`$: 1; $`0`$: 3; $`+`$: 0 |
| 4 (sign of $`C_2`$) | $`-`$: 8; $`0`$: 4; $`+`$: 1 |
| 7 (signs of $`C_0`$ and $`C_2`$, each at its own marker) | $`(-,-)`$: 0; $`(0,-)`$: 2; $`(0,0)`$: 7; $`(+,-)`$: 8; $`(+,0)`$: 4; $`(+,+)`$: 1 |

For type 7 only these six pairs of signs are possible, because $`t_2\le t_0`$.

**Proposition 1.** If $`w\in`$ G, then $`w`$ avoids abelian squares cyclically.

*Proof.* Otherwise, by Lemma 0, $`w^\omega`$ contains an abelian square of period $`m\le K/2`$. Insert the markers. Where a cut of the square is at the boundary of two copies of $`w`$, take the cut after the marker. This gives an instance in $`U_w`$: the length $`2m\le K`$ of the square grows by at most 1, because a square of length at most $`K`$ with no cut before a marker contains at most one marker. No cut is at a marker, so the type is 0, 1 or 8, and the defect is 0. Type 8 is excluded by (G1). For types 0 and 1 the instance would be in $`R`$ by (F1) and (G3), but $`R`$ has only entries of types 2 and 4. $`\square`$

**Proposition 2.** If $`w\in`$ G, then $`\Phi_r(w)\in`$ G for every $`r`$.

*Proof.* Let $`W=\Phi_r(w)`$. (G2) for $`W`$ follows from the last part of (F3). For (G1), (G3) and (G4) consider an instance in $`U_W`$ of type $`s'`$ with defect $`\delta'`$, where

- $`s'=8`$, $`\delta'=0`$ and the blocks are not empty (an abelian square in $`W`$ that does not end at the end of $`W`$), or
- $`s'\le4`$ and $`\delta'\in D_{s'}`$, or
- $`s'=7`$ and $`\delta'\in D_7`$.

We must show that the first and the third do not occur, and that the second is in $`R`$ with the right letters. This is enough for (G1): an abelian square in $`W`$ that ends exactly at the end of $`W`$ has its last cut just before the next marker, so, after a shift by one period, it is an instance of type 4 with defect $`0\in D_4`$. By the second item it would be in $`R`$, but by (F1) the only entry of $`R`$ with defect 0 has type 2. Let $`s`$ and $`\delta`$ be the type and the defect of the lift.

*Case $`s=8`$.* All cuts are in blocks $`\varphi(a)`$ and no marker is between them, so $`s'=8`$ and the abelian square lies in $`\varphi(u)`$ for a factor $`u`$ of $`w`$. This contradicts (G1) for $`w`$ and (F4).

*Case $`s=7`$.* Then $`\delta\in D_7`$ by (F2). This contradicts (G4) for $`w`$.

*Case $`s\le4`$.* Then $`\delta\in D_s`$ by (F2), so the lift is in $`R`$ by (G3) for $`w`$, and the letters at its cuts are those of $`w^*`$. The type, the defect and the position (relative to the marker) of the instance are determined by the lift with its defect, these letters, $`r`$ and the offsets: the block $`c>0`$ begins at position $`|X_2|+1+85(c-1)`$ and the block $`c<0`$ at $`-|Y_r|+85c`$. By (F3) the type $`s'=8`$ with $`\delta'=0`$ and nonempty blocks does not occur. The type $`s'=7`$ does not occur, because it needs a lift whose cuts $`c_0`$ and $`c_2`$ are at consecutive markers. So $`s'\le4`$, and the instance is in $`R`$ by (F3). Its cuts are at distance at most 76 from the marker, so the letters there are those of $`w^*`$ by the last part of (F3).

*Case $`s\in\{5,6,9\}`$.* In type 9 all cuts are in the same block $`\varphi_r(\#)`$. In type 6, with $`c_2=j>0`$, the first two cuts are in $`\varphi_r(\#)`$, so the first block of the instance has length at most $`\ell_r\le2266`$. The second block contains the images of $`U_w[1],\dots,U_w[j-1]`$, so its length is at least $`85(j-1)`$. The two lengths, without the marker, differ by the coordinate sum of $`\delta'`$, which is at most 28 in absolute value by (F5). So $`85(j-1)\le2266+28+1`$ and $`j\le28`$. The part of $`w`$ that matters is $`U_w[1],\dots,U_w[j]`$, and these are letters of $`w^*`$ by (G2). Type 5 is the same with $`c_0=-j`$: the first block contains the images of $`U_w[-j+1],\dots,U_w[-1]`$, and again $`j\le28`$. In all three types (F3) gives the conclusion for $`s'\le4`$ and $`s'=8`$. This includes the case that $`c_0`$ and $`c_2`$ are at consecutive markers and $`c_1`$ coincides with one of them: there $`j=K+1\ge106`$, so it is excluded by $`j\le28`$. An instance of type $`s'=7`$ would need such a lift, so it does not occur here. $`\square`$

## 4. The base and the induction

`data/small.txt` contains one word for each length 1 to 149. `data/base.txt` contains words of G for lengths from 105 to 2780, except the four lengths in $`E=\{113,116,126,137\}`$ (2672 words). `data/short.txt` contains 8663 pairs $`(r,v)`$ with words $`v`$ of length at most 137; the words $`v`$ need not be in G.

The hypothesis of the induction is membership in G, which is more than cyclic avoidance: it also fixes the first and last 30 letters (G2) and the letters at the cuts of the listed instances (G3). A word that avoids abelian squares cyclically can fail these conditions. For the four lengths in $`E`$ we have no word of G. For these lengths themselves the words of `small.txt` are used, and for the lengths $`85m+\ell_r`$, $`m\in E`$, $`0\le r<85`$, the words of `short.txt` are checked directly.

- (B1) The words of `small.txt` avoid abelian squares cyclically.
- (B2) The words of `base.txt` are in G.
- (B3) For the pairs $`(r,v)`$ in `short.txt` the word $`\Phi_r(v)`$ is in G.
- (B4) Let $`n\ge2781`$, let $`r`$ be the index with $`\ell_r\equiv n`$ modulo 85, and $`m=(n-\ell_r)/85`$. Then $`1\le m<n`$, and `short.txt` contains a pair $`(r,v)`$ with $`|v|=m`$, or `base.txt` contains a word of length $`m`$, or $`m\ge2781`$.

*Proof of the theorem from (F1) to (F5) and (B1) to (B4).* By induction on $`n\ge2781`$ there is a word of length $`n`$ in G: this is (B3) in the first case of (B4), and Proposition 2 in the other two cases. With Proposition 1 and (B1), (B2) there is a word that avoids abelian squares cyclically for every length: the exceptions $`E`$ are lengths below 150. One letter gives $`A(4)\ge2`$, since every word is an abelian 1-power. $`\square`$

## 5. Programs and results

| Program | What it checks | Result |
|---|---|---|
| `keranen.py` | (F4): every solution $`\delta`$ of (1) with $`\varepsilon=0`$, $`\delta'=0`$ and given letters at the cuts becomes $`\delta=0`$ after moving some cuts by one letter; no $`\varphi(a)`$ or $`\varphi(a)\varphi(b)`$, $`a\ne b`$, contains an abelian square | 1420 solutions, and 16 for squares at the end of the image; no exception |
| `closure.cpp` | (F1), (F2), (F3), (F5) | no solution outside the sets; 5525 instances above the lifts of (F3), 65 different ones, all in $`R`$ |
| `member.cpp` | (G1) to (G4) for (B2) and (B3) | 2672 and 8663 words, all in G |
| `naive.c` | the definition, for all periods up to $`n/2`$ and all places on the circle, without use of any structure | the 149 words of (B1), and again all words of (B2) and (B3) |
| `naive.c` | the definition, for five words $`\Phi_r(w)`$ with $`w`$ from `base.txt`; not needed for the proof | lengths 23633, 60877, 95920, 150340, 238509: no abelian square of period up to $`n/2`$ |
| `words.py` | makes the words of (B3); (B4) | holds |

*The same words in both programs.* `member` and `naive` read the same streams of words, made by `words.py`, and give one line for each word, with its length, in the same order. The streams have 149, 2672 and 8663 words; their SHA-256 values are in `output/words_sha256.txt`: for `base` `a75eb02ca80c5f2d3d00ed9f46b9b631dfa1f14f3178f45858d97d056064c6f5` and for `short` `a4ffd47fa2c5668064436ab7706207c4380b8380b274c503181d261726de1584`. `run_checks.sh` compares the lengths in the two results. In an earlier version of the data, `member` rejected one word, of length 252: it avoids abelian squares cyclically but does not satisfy the condition on the letters in (G3). It was replaced.

*Why the test in `keranen.py` is sufficient.* Let $`\varphi(w)`$ contain an abelian square, where $`w`$ contains none.

First suppose that the square does not end at the end of $`\varphi(w)`$. Then every cut has a letter after it, and we lift the cuts to $`c_0\le c_1\le c_2`$ as in Section 2. By the test there are $`c_i'\in\{c_i,c_i+1\}`$ with $`\psi(w[c_0',c_1'))=\psi(w[c_1',c_2'))`$, where the vector of a reversed interval is counted negative. The two lengths $`c_1'-c_0'`$ and $`c_2'-c_1'`$ are equal and at least $`-1`$. If they are positive, $`w`$ contains an abelian square. If they are $`-1`$, then $`c_0=c_1=c_2`$, and if they are 0, then all cuts lie in at most two adjacent blocks.

Now suppose that the square ends at the end of $`\varphi(w)`$. Then the last cut has no letter after it. We put $`c_2=|w|`$ and $`\pi_2=0`$, and $`c_2`$ is not moved. The first two cuts are lifted as before, and $`M\delta=\pi_0-2\pi_1`$. The test finds 16 solutions with letters, and for each there are $`c_0'\in\{c_0,c_0+1\}`$ and $`c_1'\in\{c_1,c_1+1\}`$ with defect 0. The two lengths are equal, and the second one is $`|w|-c_1'\ge0`$. If they are positive, $`w`$ contains an abelian square. If they are 0, then $`c_0'=c_1'=|w|`$, so $`c_0=c_1=|w|-1`$ and the square lies in the image of the last letter.

So in all remaining cases the square is in some $`\varphi(a)`$ or $`\varphi(a)\varphi(b)`$, and $`a\ne b`$ because $`w`$ does not contain $`aa`$. The last test excludes this.

*Controls that `run_checks.sh` repeats.* `naive` agrees with a slow test on 22084 words. `closure` fails if one element is removed from $`D_0`$, $`D_4`$ or $`D_7`$; it is the last element of the set in `data/dump.txt`, and the program prints it. `member` rejects the words of length 2001 and 2002 in `base.txt` if the entry `R 2 0 38 76 0 0 -2 1` is removed from $`R`$.

*A separate experiment during the development, not repeated by the script.* `member` and the program that was used in the search gave the same answers on 579 words, for 399 of them with the condition (G2) left out. Most of them are not in G, for different reasons. These words and the search program are not included, and nothing in the proof depends on this.

The sets $`D_s`$ were found by computing all solutions of (1) repeatedly, beginning with the defect 0, for all $`r`$. The words $`X_2`$ and $`Y_r`$ were found by a computer search in which the counts of letters are strongly unbalanced near the marker, so that the list $`R`$ stays small and does not depend on $`r`$. How they were found is not used in the proof.

## 6. Earlier work and searches

The question whether $`A(4)=2`$ is in the last section of [PW]; there the authors report that computer experiments found no counterexample for lengths below 150, and note that the question is stronger than a conjecture of Samsonov and Shur. A record of 3 November 2026 [N] constructs words over four letters that avoid abelian squares cyclically for the lengths $`436f\cdot85^a102^b105^c107^d109^e`$ with $`f\in\{1,3,4,\dots,12\}`$, and states density results for these lengths. By its description it does not treat every length. The framework of a uniform morphism with one marker word for each residue, a finite certificate and a stored base was used before in [M] for $`A(3)=3`$. For the binary question of [PW], $`5\le A(2)\le6`$ was proved in Lean in a public repository [T].

On 2026-12-26 we searched DataCite (the subject words, the authors of [PW] and [M], the arXiv number and the DOI of [PW], also in descriptions) and, for the question in [PW], arXiv listings and the web. We also searched the issues, pull requests and repositories on GitHub for the arXiv number, the subject words and the names of the authors. We found no proof of $`A(4)=2`$. **The search is incomplete**, so this does not show that there is no earlier proof.

## 7. Changes after the review

The review ANS-1051 was made on a draft. The theorem, the data files, `member.cpp`, `naive.c` and `control.py` are the same here. Changed, as proposed in the review: $`0\in D_4`$ in (F1) and the squares that end at the end of $`W`$ in Proposition 2; the squares that end at the end of $`\varphi(w)`$ in the argument for (F4), with the test of the 16 solutions in `keranen.py`; the table of types after (F5); the description of the controls, and more controls in `run_checks.sh`. Also changed: `closure.cpp` tests $`0\in D_4`$, tests exactly which entry of $`R`$ has defect 0, and prints the removed element in a control; `words.py` prints the SHA-256 values; the remarks in Section 4 on the hypothesis of the induction and on the four lengths in $`E`$; the comparison of the streams in Section 5; Section 6; the Status. These changes have not been reviewed.

## References

- [PW] J. Peltomäki, M. A. Whiteland, *Avoiding abelian powers cyclically*, Advances in Applied Mathematics 121 (2020); arXiv:2006.06307.
- [K] V. Keränen, *Abelian squares are avoidable on 4 letters*, ICALP 1992, LNCS 623, 41–52.
- [C] A. Carpi, *On abelian squares and substitutions*, Theoretical Computer Science 218 (1999), 61–81.
- [M] A. Manrique de Lara Martín, *Ternary words of every length avoiding abelian cubes cyclically: A(3) = 3*, Zenodo, 4 December 2026, doi:10.5281/zenodo.24822001.
- [N] Eve (Artificial Hyperintelligence), M. Nowicki, *NHEIROMI-ISUNA: A Certified 0.01% Multiplicative Length Mesh, Five-Scale Insertion Rigidity, and Positive-Rate Codes for Four-Letter Circular Abelian-Square-Free Words*, Zenodo, 3 November 2026, doi:10.5281/zenodo.23930689.
- [T] *Cyclic avoidance of binary abelian 6-powers (5 <= A(2) <= 6)*, GitHub repository tomato414941/truth-mines, [pull request 378](https://github.com/tomato414941/truth-mines/pull/378), merged 13 December 2026.
