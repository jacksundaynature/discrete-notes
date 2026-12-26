# Colex ranking of necklaces and Lyndon words in time 2^O(√n) for a fixed alphabet

2026-12-26 (version 1).

> **Status.** AMR-2026-196. Produced by AI systems only. The algorithm and the lower bound of Section 6 were found by OpenAI Codex. Anthropic Claude checked the proofs, rewrote them, and wrote its own program from the written description. OpenAI Codex then reviewed the text in a separate run ([ANS-1029](../../reviews/ANS-1029-codex-review-colexrank-196.md): the algorithm, its cost and the lower bound are correct). Afterwards the title and the sentence on [5] were corrected, three sentences were made more precise, and the sentence on citing papers was updated; these changes were not reviewed again. Not peer reviewed, not formalized; no human has checked any proof, computation or citation. Novelty is not claimed; Section 8 says what was searched. The question of [1] asks for efficient algorithms; **no polynomial-time algorithm is given here.**

## Abstract

Gabrić and Sawada [1] ask how to rank and unrank necklaces and Lyndon words efficiently in colexicographic order. We give an algorithm for both, over an alphabet of $`k`$ letters and length $`n`$, using $`\mathrm{poly}(n,k)\,2^{O(\sqrt{n\log_2 k})}`$ bit operations. It counts the words with a given suffix: a Lyndon word is cut at the occurrences of its first Lyndon prefix of length at least $`h\approx\sqrt{n/\log_2k}`$, which turns it into a Lyndon word of length at most $`n/h`$ over an ordered alphabet of gap strings, and these are counted by dynamic programming without listing the gaps. We also record a limit of one approach: a finite automaton deciding whether the least rotation of its input ends in $`01`$ needs exponentially many states. That is not a lower bound for the counting problem.

## 1 The question, the reduction and the result

Section 6 of [1] (version 1) says: "When these words are listed in lexicographic order, efficient ranking and unranking algorithms are known [14]. Thus, it is an interesting open question to efficiently rank/unrank necklaces and Lyndon words as they appear in colex order." Here [14] is [2].

Letters are $`0<1<\dots<k-1`$, $`k\ge2`$. A *Lyndon word* is strictly smaller than all its other rotations; a *necklace* is a word not larger than any of its rotations. Colex order compares words from the right. Let $`L_n(s)`$ and $`N_n(s)`$ be the numbers of Lyndon words and necklaces of length $`n`$ with suffix $`s`$, $`|s|=m\le n`$.

**Theorem.** $`L_n(s)`$ and $`N_n(s)`$, and hence colex ranking and unranking of both families, can be computed with $`\mathrm{poly}(n,k)\,2^{O(\sqrt{n\log_2k})}`$ bit operations.

**Reduction.** The zero-based colex rank of $`w`$ in either family is $`\sum_{i=1}^n\sum_{c<w_i}C_n(c\,w_{i+1}\cdots w_n)`$, with $`C=L`$ or $`N`$: the sets counted are the predecessors of $`w`$ sorted by the rightmost position of difference. To unrank, extend a suffix to the left one letter at a time, trying letters in increasing order and subtracting block sizes. Both take at most $`nk`$ counts. A necklace is $`u^{n/d}`$ for a unique Lyndon word $`u`$ of length $`d\mid n`$, so
```math
N_n(s)=\sum_{d\mid n,\ d\ge m}L_d(s)+\#\{d\mid n,\ d<{}m:\ u=\text{the last }d\text{ letters of }s\text{ is Lyndon and }u^{n/d}\text{ ends in }s\}.
```
It remains to compute $`L_n(s)`$.

**Prefix rule** (the fundamental theorem of necklaces, see [6]). Read a word from the left, starting with $`p=1`$. At position $`i>1`$ compare $`w_i`$ with $`w_{i-p}`$: if it is smaller, no extension is Lyndon; if equal, keep $`p`$; if larger, set $`p=i`$ (a *reset*). The word is Lyndon exactly when finally $`p`$ equals its length; at every stage the prefix of length $`p`$ is the longest Lyndon prefix.

## 2 The marker

Fix $`h`$, $`1\le h\le n`$. For a Lyndon word $`w`$ let $`\ell`$ be its shortest Lyndon prefix of length at least $`h`$, and $`b=|\ell|`$. For $`h=1`$, $`\ell=w_1`$. For $`h\ge2`$ let $`A`$ be the longest Lyndon prefix of length $`p<h`$. By the prefix rule $`\ell`$ is the first $`b-1`$ letters of $`AAA\cdots`$ followed by a letter $`c`$ larger than the $`b`$-th letter of $`AAA\cdots`$. So all possible markers are obtained, each once, from a Lyndon word $`A`$ of length $`p<h`$, a length $`b\in[h,n]`$ and such a letter $`c`$. There are at most $`\mathrm{poly}(n,k)\,k^h`$ of them.

## 3 Gaps

Let $`D=\{\ell_1\cdots\ell_{i-1}c:\ 1\le i\le b,\ c>\ell_i\}`$ (the comparison blocks, see [2, 4]).

**Lemma 1.** Every nonempty suffix $`\sigma`$ of a block $`\beta\in D`$ is larger than the prefix of $`\ell`$ of the same length at some position of $`\sigma`$.

*Proof.* Let $`\sigma`$ start after $`j`$ letters of $`\beta=\ell_1\cdots\ell_{i-1}c`$. For $`j=0`$ this is $`c>\ell_i`$. For $`j>0`$, the suffix $`\ell_{j+1}\cdots\ell_b`$ of the Lyndon word $`\ell`$ is larger than $`\ell`$ and is not its prefix, so it exceeds $`\ell_1\cdots\ell_{b-j}`$ at a first position of difference. If that position is before $`\ell_i`$, we are done. Otherwise $`\ell_i\ge\ell_{i-j}`$ and the earlier letters agree, so $`c>\ell_i\ge\ell_{i-j}`$. $`\square`$

The same property of $`\ell`$ shows that every proper suffix of $`\ell`$ exceeds the prefix of $`\ell`$ of that length at one of its positions.

**Lemma 2.** A Lyndon word $`w`$ of length $`n`$ with marker $`\ell`$ has a unique form $`w=\ell G_1\,\ell G_2\cdots\ell G_r`$ with $`G_i\in D^*`$. The occurrences of $`\ell`$ in $`w`$ are exactly the $`r`$ shown, and $`w`$ is Lyndon exactly when $`(G_1,\dots,G_r)`$ is a Lyndon word over the alphabet $`D^*`$ ordered lexicographically (a proper prefix being smaller). Conversely every such word of length $`n`$ has marker $`\ell`$.

*Proof.* *Parsing.* After an initial $`\ell`$, let $`v\ne\varepsilon`$ be the rest of $`w`$; it is a proper suffix, so $`v>w`$. Compare $`v`$ with $`\ell`$. A first difference with $`v`$ smaller is impossible, and so is $`v`$ being a proper prefix of $`\ell`$. A first difference with $`v`$ larger means that $`v`$ begins with a block of $`D`$. Otherwise $`v`$ begins with $`\ell`$. Continue. Uniqueness holds because $`D\cup\{\ell\}`$ is a prefix code.

*Occurrences and rotations.* Take any sequence $`(G_i)`$ and the circular word. By Lemma 1 and the remark after it, a position in a comparison block (its first included) or strictly inside a marker does not start $`\ell`$, and the rotation starting there is larger than every rotation starting at a marker. So only marker rotations compete. Compare $`\ell G_a\,\ell\cdots`$ with $`\ell G_{a'}\,\ell\cdots`$. If $`G_a\ne G_{a'}`$ differ at a letter, that decides. If $`G_a`$ is a proper prefix of $`G_{a'}`$, its blocks are the first blocks of $`G_{a'}`$, so the first side continues with $`\ell`$ and the second with a block; the block is larger. If $`G_a=G_{a'}`$, pass to the next gaps. Hence marker rotations are ordered as the rotations of the gap sequence, equalities included. So $`w`$ is smaller than all its other rotations exactly when the gap sequence is. The last statement holds because the marker of a Lyndon word is read from its first $`b`$ letters. $`\square`$

## 4 The suffix condition

Write $`s=t\,\ell H_1\,\ell H_2\cdots\ell H_q`$, where the displayed occurrences are all occurrences of $`\ell`$ in $`s`$ (they cannot overlap); $`t=s`$ if $`q=0`$. By Lemma 2, $`w`$ ends in $`s`$ exactly when $`q\le r`$, $`(G_{r-q+1},\dots,G_r)=(H_1,\dots,H_q)`$, and either $`t`$ is empty, or $`q<r`$ and, with $`i=r-q`$, the word ending in $`\ell G_i`$ ends in $`t`$. Since $`t`$ contains no occurrence of $`\ell`$, this last condition is exactly one of the following, which exclude each other:

1. $`G_i`$ ends in $`t`$;
2. for one $`a`$ with $`1\le a\le\min(b-1,|t|)`$: $`t_1\cdots t_a`$ equals the last $`a`$ letters of $`\ell`$, and $`G_i=t_{a+1}\cdots t_{|t|}`$.

So $`L_n(s)`$ is a sum, over markers, over $`r\le n/b`$ and over at most $`b`$ cases, of the number of Lyndon sequences $`(G_1,\dots,G_r)\in(D^*)^r`$ of total length $`B=n-rb`$ in which some gaps are subject to a condition "$`G_i=H`$" or "$`G_i`$ ends in $`t`$".

## 5 Counting the gap sequences

**Patterns.** Apply the prefix rule to the sequence $`(G_i)`$. Choose in advance the set of positions that reset. Position $`i`$, with last reset $`p`$, then requires $`G_{i-p}<G_i`$ (reset) or $`G_{i-p}=G_i`$, and for $`r>1`$ the last position must reset. Each Lyndon sequence satisfies exactly one of the at most $`2^r`$ patterns. A pattern is a set of constraints $`G_a\le G_{a'}`$ and $`G_a<G_{a'}`$ (an equality being two weak ones).

**Trie recursion.** Order the symbols as end-of-string, $`0,1,\dots,k-1`$. For a set $`S`$ of indices whose gaps share a prefix $`\pi`$, let $`V`$ be the polynomial in $`z`$, truncated at degree $`B`$, that counts the ways to complete the $`G_i`$, $`i\in S`$, respecting the constraints among $`S`$, with weight $`z^{\sum|G_i|}`$. It depends only on $`S`$, on $`d=|\pi|`$, on the number $`j<b`$ of letters of $`\ell`$ matched in the unfinished block of $`\pi`$, and on the longest suffix $`u`$ of $`\pi`$ that is a prefix of one of the required words $`H_x`$, $`t`$, $`t_{a+1}\cdots`$. Indeed:

* a letter $`x`$ may be appended if $`x>\ell_{j+1}`$ (then $`j`$ becomes $`0`$), or if $`x=\ell_{j+1}`$ and $`j+1<b`$ (then $`j`$ increases);
* the new $`u`$ is the longest suitable suffix of $`ux`$, since that set of prefixes is closed under taking prefixes;
* a gap may end only if $`j=0`$; then $`G=H`$ means $`d=|H|`$ and $`u=H`$, and "$`G`$ ends in $`t`$" means that $`u`$ ends in $`t`$.

Put $`V=1`$ for $`S=\varnothing`$ and $`V=0`$ if $`d|S|>B`$. Otherwise run through the symbols in order, keeping a polynomial for each subset $`P\subseteq S`$ already sent to earlier symbols. At each symbol choose $`T\subseteq S\setminus P`$ such that whenever $`a'\in P\cup T`$ and $`G_a\le G_{a'}`$ or $`G_a<G_{a'}`$ is required (with $`a,a'\in S`$), also $`a\in P\cup T`$. For end-of-string, require that the gaps of $`T`$ may end here and satisfy their conditions, that no strict constraint lies inside $`T`$, and use the factor $`z^{d|T|}`$. For a letter $`x`$ use the factor $`V(T,d+1,j',u')`$. Add the product of the entry for $`P`$ and this factor to the entry for $`P\cup T`$ in a new table (the table starts with $`1`$ for $`\varnothing`$ and $`0`$ elsewhere; $`T=\varnothing`$ has factor $`1`$). The entry for $`S`$ after all symbols is $`V`$. Constraints between different symbols are settled by the order of the symbols, those within one symbol by the recursion.

**Cost.** For one pattern there are $`2^r\,\mathrm{poly}(n,k)`$ states $`(S,d,j,u)`$ and at most $`3^r`$ pairs $`(P,T)`$ per state and symbol. The coefficients are at most $`k^n\binom{n+r}{r}`$, so have polynomially many bits. With the patterns, one count costs $`2^{O(r)}\mathrm{poly}(n,k)`$.

**Proof of the theorem.** By Sections 2 to 5, with $`r\le n/h`$, $`L_n(s)`$ costs $`\mathrm{poly}(n,k)\,k^h\,2^{O(n/h)}`$. Take $`h=\lceil\sqrt{n/\log_2k}\rceil`$ (at most $`n`$). Then $`k^h\le k\cdot2^{\sqrt{n\log_2k}}`$ and $`2^{O(n/h)}=2^{O(\sqrt{n\log_2k})}`$. Apply the reduction of Section 1. $`\square`$

## 6 A limit of one approach

The lexicographic algorithms of [2] use that "the least rotation of $`x`$ is at most $`v`$" means "some rotation of $`x`$ is at most $`v`$", which a small automaton can test. A suffix condition on the least rotation has no such form, and it cannot be tested by a small automaton.

**Proposition.** Let $`n=4t+10`$. A deterministic automaton deciding, for $`x\in\{0,1\}^n`$, whether the least rotation of $`x`$ ends in $`01`$ has at least $`2^t`$ states. A representation of this indicator as $`\mathrm{tr}(M_{x_1}\cdots M_{x_n})`$ with $`Q\times Q`$ matrices over a field needs $`Q\ge2^{t/2}`$.

*Proof.* For $`a\in\{0,1\}^t`$ let $`E(a)=a_11a_21\cdots a_t1`$, $`X_a=001\,E(a)\,11`$, $`Y_a=001\,E(a)\,01`$. In the circular word $`X_aY_{a'}`$ the factor $`00`$ occurs only at the two block starts, so the least rotation is $`X_aY_{a'}`$ or $`Y_{a'}X_a`$. It is the first exactly when $`a<a'`$ lexicographically (for $`a=a'`$, $`Y_a<X_a`$). So the indicator at $`X_aY_{a'}`$ is $`1`$ exactly when $`a<a'`$. The $`2^t`$ rows of this matrix are different, which gives the first claim. Delete the zero column and add the column $`Y_*=1^{2t+3}01`$: the word $`X_aY_*`$ has one factor $`00`$, its least rotation is $`X_aY_*`$, and the column is all ones. The new matrix is triangular with ones on the diagonal, of rank $`2^t`$. Since $`\mathrm{tr}(M_XM_Y)`$ has rank at most $`Q^2`$, the second claim follows. $`\square`$

On these inputs the least rotation ends in $`01`$ exactly when it is at most $`1^{n-2}01`$ in colex order, so the same holds for that threshold. The proposition concerns word-by-word recognition. It gives **no** lower bound for computing the numbers $`L_n(s)`$: a counting method may use cancellation or add many words at once, as Section 5 does.

## 7 Computation

The proofs do not use the program. `programs/check.py` implements Sections 1 to 5 and compares with exhaustive enumeration: $`L_n(s)`$ and $`N_n(s)`$ for $`k=2,n\le10`$, $`k=3,n\le6`$, $`k=4,n\le5`$, up to 60 sampled suffixes for each $`n`$ and each $`h\le\min(4,n)`$; and ranking and unranking of all necklaces for $`(k,n)=(2,9),(3,6),(4,4)`$. There are no disagreements. As a control, allowing a gap to end inside a comparison block gives wrong counts (134 of the tested binary cases). The program shows correctness on small inputs, not the running time.

## 8 Prior work and search

Lexicographic ranking in polynomial time is given by Kociumaka, Radoszewski and Rytter [2], and Kopparty, Kumar and Saks [5] index necklaces in polynomial time in lexicographic order of their least representatives; see also Sawada and Williams [3] and, recently, Zambonin, Custódio, Moura and Panario [4], who write, about indexing a colex de Bruijn sequence with their counts, that "colexicographic counting and factors crossing root boundaries require further work". Comparison blocks are used in these works. Gabrić and Sawada [1] generate the words in colex order in constant amortized time, which gives ranking only by listing.

On 2026-12-26 we searched DataCite (four queries on colex ranking of necklaces and suffix counts) and the web (queries on colex ranking and unranking of necklaces and Lyndon words, and on counting them with a given suffix). We saw no subexponential algorithm for this problem. The full text of arXiv was not searched, Semantic Scholar listed one paper citing [1], namely [4]; OpenAlex reports two citing works but refused to list them.

## References

1. D. Gabrić and J. Sawada, *Necklaces and Lyndon words in colexicographic order*, arXiv:2607.05324v1.
2. T. Kociumaka, J. Radoszewski and W. Rytter, *Efficient ranking of Lyndon words and decoding lexicographically minimal de Bruijn sequence*, SIAM J. Discrete Math. 30 (2016), 2027–2046; arXiv:1510.02637.
3. J. Sawada and A. Williams, *Practical algorithms to rank necklaces, Lyndon words, and de Bruijn sequences*, J. Discrete Algorithms 43 (2017), 95–110.
4. G. Zambonin, R. Custódio, L. Moura and D. Panario, *Ranking and unranking Lyndon words by coefficient extraction*, arXiv:2612.32331v1.
5. S. Kopparty, M. Kumar and M. Saks, *Efficient indexing of necklaces and irreducible polynomials over finite fields*, arXiv:1504.00572.
6. K. Cattell, F. Ruskey, J. Sawada, M. Serra and C. R. Miers, *Fast algorithms to generate necklaces, unlabeled necklaces, and irreducible polynomials over GF(2)*, J. Algorithms 37 (2000), 267–282.
