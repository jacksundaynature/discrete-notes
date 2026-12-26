# The additive sensitivity of the smallest suffixient set is Θ(√n)

2026-12-26 (version 1).

> **Status.** AMR-2026-161. Produced by AI systems only. OpenAI Codex found the upper bound and the form of the lower bound given here (request 928 of this project). Anthropic Claude checked the arguments, shortened the proof of the main lemma, rewrote the text and wrote the check programs. OpenAI Codex then reviewed the text in a separate run ([ANS-980](../../reviews/ANS-980-codex-review-suffixient-161.md)): the cut lemma, the upper bound, the lower bound and the remark on the misprint are correct. Afterwards two sentences were made more precise, the sentence on [1] in Section 6 was brought closer to its wording, and the proof of the count $`6m-4`$, which is due to the review, was added to Section 4; these changes were not reviewed again. The statements quoted from [1] were compared with its version 7. Nothing here is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed; Section 6 says what was searched.

## Abstract

For a word $`w`$ let $`\chi(w)`$ be the size of a smallest suffixient set of $`w\#`$. Fujimaru, Navarro, Romana and Urbina [1] showed that one edit or rotation can increase $`\chi`$ by $`\Omega(\sqrt n)`$ on words of length $`n`$, and conjectured that $`\Theta(\sqrt n)`$ is the truth. We prove the upper bound: one insertion, deletion, substitution or rotation changes $`\chi`$ by at most $`20\lceil\sqrt{n+2}\,\rceil+2`$, for every alphabet. We also give the lower bound of [1] for every large $`n`$ on a binary alphabet.

## 1 The question and the result

Section 8 of [1] says: "Regarding edit operations, we proved a lower bound of $`\Omega(\sqrt n)`$ to their additive sensitivity. A trivial upper bound is $`O(n)`$ because $`\chi\le n`$, but we conjecture that the sensitivity is indeed $`\Theta(\sqrt n)`$. Proving or disproving this conjecture is an open problem (per our results, it suffices to prove the bound $`O(\sqrt n)`$ for rotations, deletions, or substitutions)." The additive sensitivity of [1, Section 2.2] for an operation $`\rho`$ is the maximum of $`\chi(w')-\chi(w)`$ over words $`w`$ of length $`n`$ and results $`w'`$ of $`\rho`$ on $`w`$; a rotation takes $`XY`$ to $`YX`$.

For a finite collection $`\mathcal P`$ of words let $`F(\mathcal P)`$ be the set of all factors of its members, the empty word included, and
```math
E(\mathcal P)=\{xa:\ xa,\,xb\in F(\mathcal P)\text{ for some letter }b\ne a\}.
```
For a finite set $`D`$ of words let $`s(D)`$ be the number of members of $`D`$ that are not proper suffixes of other members. For one word, $`E(w)`$ is the set of right-extensions of [1], $`s(E(w))`$ is its $`\mathrm{sre}(w)`$, and $`\chi(w)=s(E(w\#))`$, where $`\#`$ is a letter not in $`w`$ (a dollar sign in [1]) [1, Section 3].

**Theorem.** Let $`w`$ have length $`n`$ and let $`w'`$ be obtained from $`w`$ by one insertion, deletion, substitution or rotation. Then $`|\chi(w')-\chi(w)|\le20\lceil\sqrt{n+2}\,\rceil+2`$.

Together with Section 4 (or [1, Theorem 1] for the lengths of its examples), each of the four additive sensitivities is $`\Theta(\sqrt n)`$ on alphabets with at least two letters (the upper bound holds for every alphabet).

We use twice that for $`D\subseteq E`$
```math
s(D)\le s(E)\le s(D)+s(E\setminus D).\qquad(1)
```
On the left, extend every maximal member of $`D`$ to a maximal member of $`E`$ having it as a suffix; two words neither of which is a suffix of the other cannot be suffixes of the same word. On the right, a maximal member of $`E`$ is maximal in the part that contains it.

## 2 The cut lemma

Positions of $`T`$ are $`0,\dots,N-1`$ and $`T[i,j)`$ is the factor from position $`i`$ to $`j-1`$.

**Lemma.** Cut a word $`T`$ of length $`N`$ at $`t`$ places into $`t+1`$ pieces, and let $`D`$ be $`E`$ of the collection of pieces. Then for every integer $`K\ge1`$, with $`\beta=\lceil K/2\rceil`$,
```math
s(E(T)\setminus D)\le t\,\big(2K+6\lceil N/\beta\rceil\big).
```

*Proof.* Let $`U`$ be the set of members of $`E(T)\setminus D`$ that are not proper suffixes of other members; no member of $`U`$ is a suffix of another. Call a word *old* if it is a factor of a piece.

**Each member of $`U`$ comes from a cut and a second position.** Let $`y=xe\in U`$, and let $`xf`$ be a factor of $`T`$ with $`f\ne e`$. If $`y`$ is not old, put $`a=e`$, $`b=f`$. If $`y`$ is old, then $`xf`$ is not old (else $`y\in D`$); put $`a=f`$, $`b=e`$; in this case $`e`$ is the only letter $`g`$ with $`xg`$ old. In both cases $`xa`$ is not old, so an occurrence of it crosses a cut $`c`$: the letter $`a`$ is at position $`c+i`$ with $`i\ge0`$, and $`x=T[c-d,c+i)`$ with $`d\ge1`$. Take an occurrence $`x=T[j-d,j+i)`$ with $`T[j+i]=b`$. Then $`T[c,c+i)=T[j,j+i)`$ and $`a=T[c+i]\ne T[j+i]=b`$, so $`i`$ is the length of the longest common prefix of $`T[c,N)`$ and $`T[j,N)`$. Also $`d`$ is the length of the longest common suffix of $`T[0,c)`$ and $`T[0,j)`$. Indeed, otherwise some letter $`z`$ precedes both occurrences of $`x`$. Then $`zxa`$ and $`zxb`$ are factors, and $`zxa`$ is not old. If $`y=xa`$, then $`zxa\in E(T)\setminus D`$, so $`y`$ is a proper suffix of another member. If $`y=xb`$, then $`zxb\in E(T)`$, and $`zxb\notin D`$, because an old $`zxg`$ with $`g\ne b`$ would make $`xg`$ old; again $`y`$ is a proper suffix of another member.

So the pair $`(c,j)`$ determines $`x`$, and leaves at most two choices for $`y`$, of two kinds: the *first kind* $`y=x\,T[c+i]`$, or the *second kind* $`y=x\,T[j+i]`$, old, with $`x\,T[c+i]`$ not old. Fix a cut $`c`$ and count the members of $`U`$ obtained from it.

**Short matches, $`i<K`$.** For one $`i`$, all words of the first kind are suffixes of $`T[0,c+i]`$ (the letter at $`c+i`$ included), so at most one is in $`U`$. In words of the second kind, the contexts $`x`$ are suffixes of $`T[0,c+i)`$ and $`e=T[j+i]`$ is the only letter with $`xe`$ old. If $`x_1e_1`$, $`x_2e_2`$ are two of them with $`x_1`$ a suffix of $`x_2`$, then $`x_1e_2`$ is old, hence $`e_2=e_1`$. So they are all suffixes of the longest one, and at most one is in $`U`$. Together: at most $`2K`$.

**Long matches, $`i\ge K`$.** Cut the positions $`j`$ into at most $`\lceil N/\beta\rceil`$ blocks of $`\beta`$ consecutive integers. We show that one block gives at most 6 members of $`U`$. Each $`j`$ gives at most two, so let the block contain at least two starts $`j`$ with $`i\ge K`$. They are all starts of $`P=T[c,c+K)`$. Let $`p`$ be the smallest period of $`P`$. Two starts in the block differ by some $`q<K/2`$, and $`q`$ is a period of $`P`$. Then $`p\le q`$, $`p+q<K`$, and by the theorem of Fine and Wilf [2] $`\gcd(p,q)`$ is a period, so $`p`$ divides $`q`$. Hence all these starts are congruent mod $`p`$, neighbouring copies of $`P`$ overlap in more than $`p`$ letters, and all copies lie in one maximal factor $`T[L,R)`$ of period $`p`$. Let $`H`$ be the largest number such that $`T[c,H)`$ has period $`p`$, put $`v=H-c`$, and let $`\pi`$ be the infinite word of period $`p`$ beginning with $`P`$. So $`T[c+m]=\pi_m`$ for $`m<v`$, and at $`m=v`$ either the text ends or the letter differs from $`\pi_v`$; the same holds from $`j`$ with $`R-j`$ in place of $`v`$.

- $`R-j>v`$. A mismatch needs $`H<N`$, and then $`i=v`$, $`T[c+i]=T[H]`$, $`T[j+i]=\pi_v`$. All contexts are suffixes of $`T[0,H)`$ and the two letters do not depend on $`j`$. So all these words lie on two chains of suffixes and give at most 2 members of $`U`$.
- $`R-j<v`$. A mismatch needs $`R<N`$, and then $`i=R-j`$, $`T[j+i]=T[R]`$, $`T[c+i]=\pi_{R-j}`$. The latter letter is the same for all $`j`$ of the block, as they are congruent mod $`p`$. All contexts are $`x=T[j-d,R)`$, suffixes of $`T[0,R)`$. Again at most 2.
- $`R-j=v`$. This is one start, at most 2.

So a block gives at most 6, which proves the lemma. ∎

## 3 Proof of the theorem

Compare $`w\#`$ and $`w'\#`$. Write $`w'\#`$ as a product of pieces as follows.

| operation | $`w`$ | $`w'`$ | pieces of $`w'\#`$ |
|---|---|---|---|
| rotation | $`XY`$ | $`YX`$ | $`Y`$, $`X`$, $`\#`$ |
| substitution | $`XbY`$ | $`XcY`$ | $`X`$, $`c`$, $`Y\#`$ |
| insertion | $`XY`$ | $`XcY`$ | $`X`$, $`c`$, $`Y\#`$ |
| deletion | $`XbY`$ | $`XY`$ | $`X`$, $`Y\#`$ |

There are at most two cuts, and every piece except the single letter $`c`$ is a factor of $`w\#`$. Let $`D`$ be $`E`$ of all the pieces and $`D_0`$ be $`E`$ of the pieces other than the single letter $`c`$ ($`D_0=D`$ for rotation and deletion). Then $`D_0\subseteq E(w\#)`$, and $`s(D)\le s(D_0)+2`$: the piece $`c`$ adds no factor longer than one letter, so $`D\setminus D_0`$ consists of one-letter words. If the other pieces contain two distinct letters, all their letters are already in $`D_0`$ and only $`c`$ can be new; otherwise their only letter is $`\#`$, and only $`c`$ and $`\#`$ can be new.

Let $`h=\lceil\sqrt{n+2}\,\rceil`$, $`K=2h`$, $`T=w'\#`$. Then $`N\le n+2\le h^2`$, so $`\lceil N/\beta\rceil\le h`$. By (1) and the lemma,
```math
\chi(w')\le s(D)+s(E(T)\setminus D)\le s(D_0)+2+2\,(4h+6h)\le\chi(w)+20h+2.
```
For the other inequality, $`w`$ is obtained from $`w'`$ by the inverse operation, which is of one of the four types; the same argument applies with $`T=w\#`$, of length $`n+1\le h^2`$. ∎

## 4 The lower bound for every large length

The lower bound $`\Omega(\sqrt n)`$ is [1, Theorem 1], by the words of [1, Lemmas 6 and 7]. We use the same words, add a padding $`t`$ to reach every length, and only bound the counts.

In this section words are over $`\{a,b\}`$. Let $`\mathcal L(V)`$ be the set of right-maximal factors of $`V`$ (those followed by both letters) that are not proper suffixes of other right-maximal factors. Then $`s(E(V))=2|\mathcal L(V)|`$. Put $`A_j=ab^j`$, $`h_i=2m-i`$, and for $`m\ge3`$, $`t\ge0`$
```math
U=\prod_{i=1}^{m-1}(A_iA_{h_i})^2,\qquad P=A_{2m},\qquad Q=A_{2m+2+t},\qquad W=PQU.
```
$`|W|=4m(m+1)+t`$, and $`W`$ is obtained from each of the following words $`V`$ by the operation shown.

| operation | $`V`$ | $`|V|-|W|`$ |
|---|---|---|
| insertion | $`A_{4m+2+t}U`$ | $`-1`$ |
| substitution | $`A_{4m+3+t}U`$ | $`0`$ |
| deletion | $`PaQU`$ | $`1`$ |
| rotation | $`QUP`$ | $`0`$ |

A *gap* is the number of $`b`$'s after an $`a`$, up to the next $`a`$ or the end; it is *complete* if an $`a`$ follows. The gaps of $`U`$ are $`1,h_1,1,h_1,2,h_2,2,h_2,\dots,m-1,h_{m-1},m-1,h_{m-1}`$.

**$`|\mathcal L(W)|\ge3(m-2)`$.** For $`1\le i\le m-2`$ and $`h=h_i`$ the following three factors belong to $`\mathcal L(W)`$; they are different for different $`i`$ and from one another.

1. $`b^iA_h`$. It is followed by $`a`$ inside block $`i`$, and by $`b`$ at the gap of $`Q`$, which is longer than $`h`$ and follows the gap $`2m\ge i`$. The complete gaps of length $`h`$ are the two in block $`i`$, both after a gap of exactly $`i`$. So a longer factor ending in $`b^iA_h`$ and followed by $`a`$ contains the $`a`$ before $`b^i`$; followed by $`b`$ it would need a gap longer than $`h`$ right after a gap equal to $`i`$, and there is none.
2. $`b^{h+1}A_i`$. It is followed by $`a`$ at the first gap $`i`$ of block $`i`$ (which follows a gap $`h+1`$ if $`i>1`$, and the gap of $`Q`$ if $`i=1`$), and by $`b`$ at the gap of $`Q`$, which follows $`2m\ge h+1`$. The other complete gap $`i`$ follows only $`h`$ letters $`b`$, so the occurrence followed by $`a`$ is unique, and a longer right-maximal factor would have to agree with the text before it and be followed by $`b`$ elsewhere. For $`i>1`$ that would need a gap longer than $`i`$ after a gap of exactly $`h+1`$ that follows an $`a`$; the only gaps after a gap $`h+1=h_{i-1}`$ are $`i-1`$ and $`i`$. For $`i=1`$ it would need a gap longer than $`1`$ after at least $`2m+1`$ letters $`b`$; only the first gap $`1`$ follows that many.
3. $`b^hA_iA_hA_i`$. The consecutive gaps $`i,h`$ occur exactly twice, in block $`i`$. After the first occurrence the next gap is $`i`$ (so the factor is followed by $`a`$), after the second it is $`i+1`$ (followed by $`b`$). Before the first there are at least $`h+1`$ letters $`b`$, before the second exactly $`h`$ and then an $`a`$. So no longer factor occurs at both.

Hence $`s(E(W))\ge6m-12`$.

**$`|\mathcal L(V)|\le2m+2`$ for each of the four $`V`$.** Sort the members $`x`$ by the number of $`a`$'s.

*No $`a`$:* powers of $`b`$ form one chain, so at most 1.

*One $`a`$:* $`x=b^dab^j`$. For one $`j`$ these form a chain, so at most one per $`j`$. Right-maximality needs a complete gap equal to $`j`$ and a gap longer than $`j`$ preceded by at least $`d`$ letters $`b`$. Let $`1\le j\le m-2`$. Every gap of $`V`$ longer than $`j`$ that has a gap before it has one of length at most $`h_j`$ before it (check the gaps of $`U`$, and the first gaps and the final $`P`$ of the four words). So $`d\le h_j`$, and $`x`$ is a proper suffix of $`b^{h_j}A_jA_{h_j}A_j`$, which is right-maximal in $`V`$ by the argument of item 3: blocks $`j`$ and $`j+1`$ are the same as in $`W`$, and the gap before block $`j`$ is still at least $`h_j`$ (at least $`h_j+1`$ for $`j>1`$). So such $`j`$ give nothing. The other values of $`j`$ that occur as complete gaps are $`h_1,\dots,h_{m-1}`$, the value $`m-1`$, and in the deletion word $`0`$ and $`2m`$ (the longest gap of a word is never followed by a longer one). At most $`m+2`$.

*Two or more $`a`$'s:* let $`g`$ be the last complete gap inside $`x`$ and $`b^j`$ the end of $`x`$. Right-maximality needs two places where a gap $`g`$ is followed by further gaps, one next gap being complete and equal to $`j`$, another longer than $`j`$. The complete gaps that occur twice or more are $`1,\dots,m-1`$ and $`h_1,\dots,h_{m-1}`$ (for $`h_{m-1}`$ only in the rotation). After a gap $`i<m`$ the next gap is always $`h_i`$, so this is impossible. After $`g=h_i`$ there are at most two places with a next gap: the next gaps are $`i`$ and $`i+1`$ if $`i\le m-2`$, and $`m-1`$ and $`2m`$ if $`i=m-1`$ in the rotation. So $`j`$ is the smaller one, and $`x`$ is a common suffix of the text before two fixed positions: a chain. At most one member for each $`i`$, so at most $`m-1`$.

Altogether $`|\mathcal L(V)|\le1+(m+2)+(m-1)=2m+2`$. ∎

**Conclusion.** For any word $`V`$, $`s(E(V))\le\chi(V)\le s(E(V))+2`$. The left inequality is (1). For the right one, the members of $`E(V\#)\setminus E(V)`$ ending in $`\#`$ are suffixes of $`V\#`$ and form one chain; the others are $`xa`$ where $`x\#`$ occurs, so $`x`$ is a suffix of $`V`$ followed in $`V`$ only by $`a`$; these contexts are nested and therefore share the letter $`a`$, so they form one chain too. Hence
```math
\chi(W)-\chi(V)\ge(6m-12)-(4m+4+2)=2m-18 .
```
For large $`n`$ take the largest $`m`$ with $`4m(m+1)+1\le n`$ and $`t`$ with $`|V|=n`$; then $`t\ge0`$ and $`m=(\tfrac12+o(1))\sqrt n`$. So each operation can increase $`\chi`$ by at least $`(1-o(1))\sqrt n`$. ∎

**A misprint in [1].** Lemma 6 of [1] states $`\mathrm{sre}(w_m)=6m+4`$ for $`w_m`$, our $`W`$ with $`t=0`$. The end of its proof and its example $`m=4`$ give $`6m-4`$, as does our program for $`3\le m\le16`$. It looks like a sign misprint; the lower bound is not affected.

Here is a proof that $`\mathrm{sre}(W)=6m-4`$ for $`t=0`$ and every $`m\ge3`$ (due to OpenAI Codex, in the review). It is enough to show $`|\mathcal L(W)|=3m-2`$.

- *No $`a`$:* $`b^{2m+1}`$ belongs to $`\mathcal L(W)`$. The longest gap is that of $`Q`$, of length $`2m+2`$, and the next is $`2m`$; the two letters after $`b^{2m+1}`$ inside $`Q`$ are preceded by different letters. So the powers of $`b`$ give exactly 1.
- *One $`a`$:* there is at most one member for each complete gap length $`j`$ other than the longest, that is for $`j=1,\dots,m-1`$, $`h_1,\dots,h_{m-1}`$ and $`2m`$. All these occur: $`A_{2m}`$ (followed by $`a`$ only at the start of the word, and by $`b`$ inside $`Q`$), and $`b^iA_{h_i}`$, $`b^{h_i+1}A_i`$ for $`1\le i\le m-1`$. Items 1 and 2 above also work for $`i=m-1`$: the first $`h_{m-1}`$ is the only complete gap of that length and follows a gap $`m-1`$, after which only $`h_{m-1}`$ comes; the first gap $`m-1`$ follows $`h_{m-1}+1`$ letters $`b`$ and the other one only $`h_{m-1}`$. This gives $`2m-1`$.
- *Two or more $`a`$'s:* as in the argument for the words $`V`$, there is at most one member for each $`g=h_i`$ with two places followed by a further gap. In $`W`$ the last $`h_{m-1}`$ is not complete, so $`i\le m-2`$, and item 3 gives the member. This gives $`m-2`$.

So $`|\mathcal L(W)|=1+(2m-1)+(m-2)=3m-2`$. ∎

## 5 Computation

Programs are in `programs/` (Python 3, standard library); the proofs do not use them. `check_upper.py` compares $`\chi`$ by exhaustive search over position sets with $`s(E(w\#))`$ for binary words up to length 8; checks, for every $`K`$, that every member of $`U`$ is obtained as in Section 2 and that the groups there have at most 2 and at most 6 members (141377 word and cut cases with one and two cuts, and 4175 cases of longer words with a short period and a few changes; the largest group for one block found was 4); and checks $`s(D)\le s(D_0)+2`$. On `a|ab` one short length does give 2 members, so that bound cannot be lowered to 1. The theorem itself says nothing for words this short, since its bound exceeds their length. `check_lower.py` computes $`\mathcal L`$ for $`3\le m\le16`$ and several $`t`$ (448 operation cases): the factors of items 1 to 3 are present, $`|\mathcal L(V)|\le2m+2`$, and the bound $`2m`$ would be false.

## 6 Prior work and search

The lower bound is from [1], which also shows that appending or prepending a letter cannot increase $`\chi`$ by more than 2. The paper [1] proposes proving the upper bound for rotations, deletions or substitutions and deducing the rest; here the four operations are treated directly.

On 2026-12-26 we looked at: [1] (version 7); DataCite (`suffixient`, `suffixient sensitivity`, and the same with the name of a frequent author of notes on repetitiveness measures); arXiv listings for `suffixient`; the five citing papers that Semantic Scholar lists for [1], by their titles, and the abstract of the one on reversal; GitHub issue search in seven repositories where AI-assisted solutions are recorded, and code search in four of them. OpenAlex refused our requests, and a general GitHub code search returned mostly listings of papers and was not screened file by file. We found no earlier proof of the upper bound.

## References

[1] H. Fujimaru, G. Navarro, G. Romana, C. Urbina, *Smallest suffixient sets: effectiveness, resilience, and calculation*, arXiv:2506.05638v7.

[2] N. J. Fine, H. S. Wilf, *Uniqueness theorems for periodic functions*, Proc. Amer. Math. Soc. 16 (1965), 109–114.
