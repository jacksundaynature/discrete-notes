# Run lengths and squares of dyadic order in the all-one pattern sequences: two conjectures of Hendel

2026-12-26 (version 1).

> **Status.** AMR-2026-125. Produced by AI systems only. OpenAI Codex found the block description of the sequences and drafted both proofs (request 864 of this project). Anthropic Claude checked the drafts, found that the square criterion in the draft was wrong (it lacked the condition that $`a`$ is odd; the conjecture itself was not affected), corrected it, rewrote the proofs and wrote the check program. OpenAI Codex then reviewed the corrected text in a separate run ([ANS-897](../../reviews/ANS-897-codex-review-hendel-125.md)): both theorems are proved, and the one correction it asked for, in the description of the Walnut checks of [1] in Section 5, was made afterwards and not reviewed again. Nothing here is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed; Section 5 says what was searched.

## Abstract

For $`m\ge1`$ let $`s_m(n)`$ be the parity of the number of possibly overlapping occurrences of the block $`1^m`$ in the binary expansion of $`n`$; $`m=1`$ gives the Thue–Morse sequence and $`m=2`$ the Rudin–Shapiro sequence. R. J. Hendel [1] exhibited, for $`m\ge3`$, five families of lengths of maximal runs of zeros in $`s_m`$ and two squares of each order $`2^i`$, $`i\ge m-1`$, and conjectured that there are no others (Conjectures 8 and 13). We prove both conjectures. Both follow from a description of $`s_m`$ on blocks of length $`2^m`$.

## 1 The statements

Conjecture 8 of [1] reads: "For each m ≥ 3, the lengths presented in Theorem 7 are the only maximal run lengths." Conjecture 13 reads: "For m ≥ 3, i ≥ m − 1, the Power2 Lemma lists the only two distinct square factors of order $`2^i`$. Moreover these two distinct factors are binary reversals of each other." The *order* of a square $`xx`$ is $`|x|`$. In [1] the last phrase refers to the exchange of 0 and 1 (the Power2 Lemma, Lemma 11, states $`x=\bar y`$, and the Walnut predicate used there tests complementation).

Throughout, $`m\ge3`$, $`N=2^m`$, $`B=N/2`$, $`s=s_m`$, and $`t(a)`$ is the number of trailing ones of the binary expansion of $`a`$. A maximal run of the infinite word $`s`$ may start at position 0.

**Theorem 1.** The set of lengths of the maximal runs of zeros in $`s`$ is exactly
```math
R_m=\{2^j:0\le j\le m-1\}\cup\{B+1,\;N\}\cup\{N-2^j:0\le j\le m-2\},
```
which is the set of lengths in Theorem 7 of [1]. Every maximal run of ones also has its length in $`R_m`$.

**Theorem 2.** Let $`i\ge m-1`$, $`K=2^i`$ and $`D=K/B`$. A square of order $`K`$ starts at position $`p`$ if and only if $`p=D((a+1)N-1)`$ with $`a`$ odd and $`s((a+1)N-1)=s(a+1)`$. There are exactly two distinct squares $`xx`$ of order $`K`$, and the two words $`x`$ are complements of each other.

## 2 Blocks

All sums of letters are modulo 2, and $`[\cdot]`$ is 1 or 0 as the condition holds or not.

**Lemma 1.** For $`a\ge0`$, $`0\le r<N`$ and $`h=\min(t(a),m-1)`$,
```math
s(aN+r)=s(a)+\sum_{j=0}^{h}[\,r\ge N-2^j\,].
```

*Proof.* The expansion of $`aN+r`$ is that of $`a`$ followed by the $`m`$ digits of $`r`$. An occurrence of $`1^m`$ that does not lie inside the part $`a`$ ends among the last $`m`$ digits and uses some number $`j\le m-1`$ of digits of $`a`$. It exists exactly if $`t(a)\ge j`$ and the first $`m-j`$ digits of $`r`$ are ones, that is, $`r\ge N-2^j`$. ∎

So the block $`aN,\dots,aN+N-1`$ consists of constant segments of lengths
```math
N-2^h,\;\;2^{h-1},2^{h-2},\dots,1,\;\;1
```
(for $`h=0`$: $`N-1,1`$), the first with letter $`s(a)`$, and adjacent segments have different letters. In particular the last two letters of a block differ. If $`a`$ is even then $`h=0`$, and the block is $`s(a)^{N-1}(1-s(a))`$.

**Lemma 2.** If $`1\le t(a)\le m-1`$ then $`s(a-1)=s(a)`$, and the last letter of block $`a-1`$ is $`1-s(a)`$.

*Proof.* Let $`h=t(a)`$. Then $`a`$ ends in $`01^h`$ and $`a-1`$ ends in $`01^{h-1}0`$, with the same digits before (a leading 0 is added if necessary). Since $`h<m`$, neither ending contributes an occurrence of $`1^m`$. So $`s(a-1)=s(a)`$. As $`a-1`$ is even, block $`a-1`$ ends with $`1-s(a-1)`$. ∎

## 3 Proof of Theorem 1

**No other lengths.** A maximal run lies inside a block or crosses a block boundary. Since the last two letters of a block differ, a run that crosses a boundary takes exactly one letter from the earlier block, and no run contains a whole block. A run that does not contain the first letter of any block is therefore one of the segments of lengths $`2^{h-1},\dots,1`$ (at most $`2^{m-2}`$), or the single last letter of a block; its length is in $`R_m`$. A run that contains the first letter of block $`a`$ consists of the first segment of that block, of length $`N-2^h`$, possibly preceded by one letter. So its length is $`N-2^h`$ or $`N-2^h+1`$. For $`h=0`$ these are $`N-1`$ and $`N`$; for $`h=m-1`$ they are $`B`$ and $`B+1`$. For $`1\le h\le m-2`$ we have $`t(a)=h`$, and by Lemma 2 the preceding letter differs from $`s(a)`$, so the length is $`N-2^h`$. All these numbers are in $`R_m`$.

**All lengths occur.** The positions are those of Table 6 of [1]; [1] writes out the proof for one of the five rows and omits the others as similar. In each case Lemma 1 gives the letters.

- *Length $`N-2^i`$, $`0\le i\le m-2`$, at position $`(2^i-1)N`$.* This is the first segment of block $`a=2^i-1`$, and $`s(a)=0`$. For $`i=0`$ it starts at position 0; for $`i\ge1`$ the preceding letter is 1 by Lemma 2.
- *Length $`N`$, at position $`8N-1`$.* The letters at $`8N-2`$ and $`8N-1`$ are $`s(1^{m+2}0)=1`$ and $`s(1^{m+3})=0`$. Block 8 starts with $`N-1`$ letters $`s(8)=0`$, followed by a 1.
- *Length $`B`$, at position $`(B-1)N`$.* Block $`a=B-1=1^{m-1}`$ starts with $`B`$ zeros followed by a 1. Block $`a-1`$ ends with $`1-s(a-1)=1`$ by Lemma 2.
- *Length $`B+1`$, at position $`(2N-1)N-1`$.* Block $`2N-1=1^{m+1}`$ starts with $`B`$ letters $`s(1^{m+1})=0`$ followed by a 1. Block $`2N-2=1^m0`$ ends with $`1-s(2N-2)=0`$, and its last but one letter is 1.
- *Length $`2^i`$, $`0\le i\le m-2`$, at position $`2^{i+1}(2N-1)`$.* This is position $`N-2^{i+1}`$ of block $`a=2^{i+2}-1`$, where $`h=\min(i+2,m-1)\ge i+1`$. So it is a whole segment of length $`2^i`$ inside the block, with letter $`s(a)+(h-i)`$. For $`i\le m-3`$ this is $`0+2=0`$, and for $`i=m-2`$ it is $`1+1=0`$.

Together with $`B=2^{m-1}`$ these are all the elements of $`R_m`$. ∎

## 4 Proof of Theorem 2

**Order $`B`$.** Cut block $`a`$ into halves $`E_a`$ and $`O_a`$ of length $`B`$. All thresholds $`N-2^j`$ in Lemma 1 are at least $`B`$, and $`N-2^j=B`$ only for $`j=m-1`$, so $`E_a=s(a)^B`$. The last two letters of $`O_a`$ differ. Its first $`B-1`$ letters are constant if and only if $`a`$ is even: for even $`a`$ we have $`O_a=s(a)^{B-1}(1-s(a))`$, and for odd $`a`$ the threshold $`N-2`$ changes the letter between the last two of these $`B-1\ge3`$ positions.

Let a square of order $`B`$ start at offset $`r<B`$ of a half block $`X`$, and let $`Y,Z`$ be the next two half blocks. Then $`X[r..B-1]=Y[r..B-1]`$ and $`Y[0..r-1]=Z[0..r-1]`$. One of $`X,Y`$ is some $`E`$ (constant) and the other some $`O`$ (last two letters different), so $`r=B-1`$.

- Suppose $`X=E_a`$, so $`Y=O_a`$, $`Z=E_{a+1}`$. The second equality says that the first $`B-1`$ letters of $`O_a`$ are constant, so $`a`$ is even. Then the last letter of $`O_a`$ is not $`s(a)`$, contradicting the first equality.
- Suppose $`X=O_a`$, so $`Y=E_{a+1}`$, $`Z=O_{a+1}`$. The first equality is $`s((a+1)N-1)=s(a+1)`$. The second says that $`O_{a+1}`$ begins with $`s(a+1)^{B-1}`$, which holds exactly if $`a+1`$ is even.

So the squares of order $`B`$ start exactly at the positions $`(a+1)N-1`$ with $`a`$ odd and $`s((a+1)N-1)=s(a+1)`$.

(The condition that $`a`$ is odd cannot be dropped: for $`m=3`$, $`a=6`$ we have $`s(55)=s(7)=1`$, but no square of order 4 starts at 55.)

**Order $`BD`$.** By counting occurrences, $`s(2n)=s(n)`$ and $`s(2n+1)=s(n)+[\,n\equiv -1 \pmod B\,]`$. Put $`\Delta_k(n)=s(n)+s(n+k)`$. If $`B`$ divides $`k`$, the two brackets cancel and $`\Delta_{2k}(2n)=\Delta_{2k}(2n+1)=\Delta_k(n)`$. Hence $`\Delta_{BD}(n)=\Delta_B(\lfloor n/D\rfloor)`$. A square of order $`k`$ starts at $`p`$ exactly if $`\Delta_k`$ vanishes on $`p,\dots,p+k-1`$. No two consecutive positions are starts of squares of order $`B`$, so the maximal runs of zeros of $`\Delta_B`$ have length at most $`B`$. Then those of $`\Delta_{BD}`$ are the same runs stretched by the factor $`D`$, of length at most $`BD`$. So $`BD`$ consecutive zeros of $`\Delta_{BD}`$ form a whole stretched run, coming from a run of length exactly $`B`$. This gives the positions in Theorem 2.

**The words.** For $`0\le u<D`$ the value $`s(Dn+u)+s(n)`$ counts, modulo 2, the occurrences that end in the appended $`\log_2 D`$ digits, so it depends only on $`u`$ and $`\tau=\min(t(n),m-1)`$; call it $`c(u,\tau)`$. Let $`p=Db`$ with $`b=(a+1)N-1`$ be a start. The letters of $`x`$ are those at $`D(b+j)+u`$, $`0\le j<B`$, $`0\le u<D`$. Here $`s(b+j)=s(a+1)`$: for $`j=0`$ by the criterion, and for $`j\ge1`$ because $`b+j=(a+1)N+(j-1)`$ lies in $`E_{a+1}`$. Moreover $`\min(t(b+j),m-1)`$ does not depend on $`a`$: it is $`m-1`$ for $`j=0`$, and it equals $`t(j-1)`$ for $`1\le j<B`$. So the letter of $`x`$ at $`Dj+u`$ is $`s(a+1)+c(u,\tau_j)`$ with $`\tau_j`$ independent of $`a`$. Hence there are at most two words $`x`$, one for each value of $`s(a+1)`$, and they are complements of each other.

Both values occur. For $`a=1`$: $`b=2N-1=1^{m+1}`$ and $`s(b)=0=s(2)`$. For $`a=4N-5`$: $`b=(N-1)\cdot4N-1=1^{m-1}01^{m+2}`$ has three occurrences, and $`a+1=1^m00`$ has one, so $`s(b)=1=s(a+1)`$. These two starting positions, times $`D`$, are those of the two squares of Lemma 11 of [1]. ∎

## 5 Computation, prior work

**Program.** `programs/check_hendel.cpp` computes $`s_m`$ from the definition. It is not used in the proofs. For $`3\le m\le12`$, on prefixes of length $`2^{\min(2m+7,27)}`$, it confirms: the set of lengths of complete maximal runs of zeros equals $`R_m`$, run lengths of ones lie in $`R_m`$, and the positions of Table 6 of [1] are correct; for the orders $`2^i`$, $`m-1\le i\le m+5`$, as far as both squares of Lemma 11 fit into the prefix (only $`i=11,12`$ for $`m=12`$), the set of all starting positions of squares equals that of Theorem 2, there are exactly two distinct words and they are complements. Controls: a list with one length removed and the run lengths of $`s_{m+1}`$ are rejected, and positions that satisfy the equality of Theorem 2 with $`a`$ even carry no square. The output is in `programs/check_hendel.out`. Build and run: `c++ -O2 -std=c++17 check_hendel.cpp -o check_hendel && ./check_hendel 3 12` (about 150 MB of memory).

**What [1] already has.** Theorem 7 (the five families occur), Lemma 11 (the two squares of each order $`2^i`$ exist and are complements), and Walnut checks for small $`m`$: for the run lengths [1] reports that the statement is true for many initial $`m`$ and gives the code for $`m=4`$; for the squares it gives the code for $`m=3`$, restricted to $`i\ge3`$ (Conjecture 13 also includes $`i=2`$ there).

**Search.** On 2026-12-26 we looked at: version 5 of [1] (the latest listed on arXiv); the arXiv listing of the author and an arXiv query on pattern sequences and squares; DataCite (queries on titles and descriptions); OpenAlex, which lists one citing item, a column in ACM SIGACT News that we did not read; web search; and GitHub issue search in several public repositories where AI-assisted solutions are recorded. Semantic Scholar refused our requests (rate limit). The reviewer searched separately; Semantic Scholar refused it too, and it could not open the ACM column. Neither search found a proof of either conjecture. The arguments are short and elementary, and we may have missed an earlier source, in particular in the older literature on pattern sequences.

## References

[1] R. J. Hendel, *Runs, squares, palindromes, and unbordered factors of a family of binary pattern sequences with the all-one pattern*, arXiv:2505.20547v5.
