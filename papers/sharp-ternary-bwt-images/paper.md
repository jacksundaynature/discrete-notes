# At least φ^(n/2 − o(n)) sharp ternary Burrows–Wheeler images for n ≡ 0, 3 (mod 4)

2026-12-26 (version 1).

> **Status.** AMR-2026-185. Produced by AI systems only. Anthropic Claude wrote the proofs and the check programs; the family of Section 2, the correction of Section 3 and the cycle bounds are Claude's. The method of Section 4 (rounds of exchanges, each followed by a repair) is due to OpenAI Codex, from an earlier step of this project which aimed at the rate $`\sqrt2`$, left a gap and withdrew that claim. The single-cycle shuffle (Lemma 2) is taken from [1]. OpenAI Codex reviewed an earlier draft with the weaker exponent $`n/3`$ in a separate run ([ANS-1026](../../reviews/ANS-1026-codex-review-sharpbwt-185.md): correct and proved) and then, in one round, what changed for the present exponent ([ANS-1031](../../reviews/ANS-1031-codex-confirm-sharpbwt-185r4.md): the theorem is correct and proved; one false remark about a binomial term and two points of wording). Those three points were corrected afterwards, and the sentence on citing papers in Section 8 was updated; these changes were not reviewed again. Not formalized, not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed; Section 8 says what was searched. The question of [1] about a common growth rate is **not** answered here.

## Abstract

Let $`S_3(n)`$ be the number of sharp Burrows–Wheeler images of length $`n`$ on three letters in the sense of Kumallagov [1]: words with no two equal adjacent letters that are the transform of a single primitive necklace with $`\lceil n/2\rceil`$ runs. Theorem 1.1 of [1] gives $`S_3(n)\ge 2^{n/64-8}`$. With $`\varphi=(1+\sqrt5)/2`$ we prove
```math
S_3(4m),\ S_3(4m-1)\ \ge\ \varphi^{\,2m-o(m)}\qquad(m\to\infty),
```
that is, about $`2^{0.347n}`$ in these two residue classes; the upper bound of [1] is of order $`2^{n/2}`$ up to a factor $`n`$. We use a family with mirrored outer blocks. Choices of the first block can be corrected by $`o(n)`$ moves, losing only a factor $`2^{o(n)}`$ in their number, so that the family contains a sharp word over them; then short pieces of the third block are rearranged freely, repairing the single cycle after every round of exchanges. Both steps rest on the fact that certain maps with a halving property have only $`o(n)`$ cycles.

## 1 The question and the result

A primitive necklace is the rotation class of a word all of whose rotations are different, and its Burrows–Wheeler transform (BWT) is the word of last letters of the sorted rotations. In [1] an image is *totally unclustered* if neighbouring letters are different, and *sharp* if it is totally unclustered and its necklace has $`\lceil n/2\rceil`$ runs; $`S_k(n)`$ counts sharp images on $`k`$ letters, unused letters allowed. Section 7 of [1] (version 2) asks: "The second question concerns the growth of $`S_3(n)`$. Is there a common exponential growth rate along the even and odd lengths? In particular, can the single-cycle requirement and the boundary conditions be imposed on the balanced lists of Section 3.7 at a cost that is only polynomial in the length?" The upper bounds of [1, (11)] are $`S_3(2r)=O(2^r)`$ and $`S_3(2r-1)=O(r\,2^r)`$.

**Theorem.** $`\liminf\ \log_2 S_3(n)/n\ge \tfrac12\log_2\varphi`$ as $`n\to\infty`$ through $`n\equiv0,3\pmod 4`$.

**The test we use** [1, Section 2.1]. Let $`L`$ be a word of length $`n>1`$ over $`\{0,1,2\}`$, $`F`$ its letters in non-decreasing order, and $`\pi`$ the standard permutation: the $`j`$-th occurrence of a letter in $`L`$ is sent to the position of the $`j`$-th occurrence of that letter in $`F`$, which we call its *rank*. Then $`L`$ is the BWT of one primitive necklace exactly when $`\pi`$ is an $`n`$-cycle, and that necklace has as many runs as there are positions with $`L_i\ne F_i`$.

## 2 The family

Fix $`m\ge2`$ and $`b\ge1`$ with $`2b\le m`$, and put $`t=m-b`$, $`N=m-2b`$, $`n=4m`$. Let $`A=A_1\cdots A_t`$ be a word over $`\{1,2\}`$ with $`b`$ letters $`1`$ and $`N`$ letters $`2`$, let $`\varphi(1)=1`$, $`\varphi(2)=0`$, $`C_k=\varphi(A_{t+1-k})`$, and let $`z=z_1\cdots z_{2b}`$ be a word over $`\{0,2\}`$ with $`b`$ letters of each kind. Define
```math
L=\underbrace{A_1 0\,A_2 0\cdots A_t 0}_{\mathrm{I}}\ \ \underbrace{1z_1\cdots 1z_b\ \ z_{b+1}1\cdots z_{2b}1}_{\mathrm{II}}\ \ \underbrace{2C_1\,2C_2\cdots 2C_t}_{\mathrm{III}} .
```
The length is $`2t+4b+2t=4m`$. The letters $`0,1,2`$ occur $`2t,4b,2t`$ times, so blocks I, II, III are also the places of $`0,1,2`$ in $`F`$. In each block exactly half the positions have $`L_i=F_i`$, so $`L_i\ne F_i`$ at $`n/2`$ positions. Neighbouring letters are different everywhere, except possibly at $`z_b z_{b+1}`$. So $`L`$ is sharp exactly when $`z_b\ne z_{b+1}`$ and $`\pi`$ is a single cycle.

Call the $`2b`$ positions of $`z`$ the **slots**, numbered $`1,\dots,2b`$ from the left. Ranks of positions that are not slots do not depend on $`z`$. So $`\pi`$ on the non-slots does not depend on $`z`$.

**Reflection.** Let $`R(i)=n+1-i`$. The word $`L`$ with its slots left blank is unchanged when it is reversed and the letters $`0,2`$ are exchanged: this turns block I into block III, by the definition of $`C`$, and block II into itself, slots going to slots. Choose a filling with $`z_{2b+1-k}=2-z_k`$. Then the whole word has this symmetry, which turns the $`k`$-th occurrence of $`a`$ from the left into the $`k`$-th occurrence of $`2-a`$ from the right. Since $`0`$ and $`2`$ are equally frequent, $`\pi(R(i))=R(\pi(i))`$. By the previous paragraph this holds at every non-slot $`i`$ for the fixed part of $`\pi`$.

**The map $`f`$.** For $`v\ge1`$ let $`H(v)=(\mathrm{odd}(v)+1)/2`$, where $`\mathrm{odd}(v)`$ is the largest odd divisor. $`H`$ is a bijection from $`\{t+1,\dots,2t\}`$ to $`\{1,\dots,t\}`$. Let $`a_1<\dots<a_N`$ be the positions with $`A_a=2`$, and define $`f(a_j)=H(2t+1-j)`$. It is an injective partial map on $`\{1,\dots,t\}`$, defined on $`T=\{a_1,\dots,a_N\}`$.

**Lemma 1.** If $`f`$ has no cycle, then every path of $`\pi`$ that starts at a non-slot reaches a slot. In particular $`\pi`$ has no cycle avoiding the slots.

*Proof.* *Block II.* Write $`h`$ for the position inside the block, $`1\le h\le 4b`$. The ranks of the letter $`1`$ are: the $`b`$ letters $`1`$ of $`A`$, then those of block II, then those of $`C`$. A non-slot of block II holds a $`1`$; it is at $`h=2k-1`$ ($`k\le b`$) or at $`h=2k`$ ($`k>b`$), and in both cases it is sent to $`h'=b+k`$ inside block II. If $`h\le 2b`$, then $`h'>h`$ and $`h'\le 2b`$: odd positions of the left half are non-slots and even ones are slots, and the position strictly increases until it is a slot. If $`h>2b`$, then $`h'<h`$ and $`h'>2b`$: the position strictly decreases until it is an odd one, which is a slot.

*Block I.* The position $`2k`$ holds a $`0`$ of rank $`k`$, so it is sent to position $`k`$. Halving repeatedly, position $`p`$ reaches $`2a-1`$ with $`a=H(p)`$, which holds $`A_a`$. If $`A_a=1`$, the next position is in block II. If $`A_a=2`$ and $`a=a_j`$, this is the $`j`$-th letter $`2`$ of the word, so the next position is $`n-2t+j=R(2t+1-j)`$, in block III. By reflection, the path from $`R(2t+1-j)`$ is the mirror image of the path from $`2t+1-j`$ in block I. That path halves to the list position $`2f(a)-1`$, since $`t<2t+1-j\le 2t`$. If $`A_{f(a)}=1`$ the path goes to block II, and so does its mirror image. Otherwise it goes on as before with $`f(a)`$ in place of $`a`$, now in the mirror image, that is, back and forth between blocks I and III. So the path visits list positions $`a,f(a),f(f(a)),\dots`$ and reaches block II as soon as one of them holds a $`1`$ in $`A`$. As $`f`$ has no cycle, this happens. Block III is the mirror image of block I. $`\square`$

## 3 Seeds

**Lemma 2 ([1, Lemma 3.1]).** Let $`D=(d_1,\dots,d_b)`$ and $`D'=(2b+1-d_b,\dots,2b+1-d_1)`$ together contain each of $`1,\dots,2b`$ once. Then some shuffle of $`D`$ and $`D'`$, read as a permutation in one-line notation, is a single cycle and takes its entries at positions $`s`$ and $`2b+1-s`$ from different lists.

**Lemma 3.** If $`f`$ has no cycle, there is $`z`$ with $`L`$ sharp.

*Proof.* By Lemma 1 the fixed part of $`\pi`$ is a disjoint union of paths ending at the slots. Let $`d_j`$ be the number of the slot reached from position $`t+j`$, and $`d'_j`$ the number of the slot reached from position $`n-t-b+j`$ $`(1\le j\le b)`$. The first are the ranks of the zeros in the slots, the second those of the twos, whatever $`z`$ is. These $`2b`$ starting points are different and are targets of slots only, so the $`2b`$ paths end at different slots. Since $`R(t+j)`$ is the starting point number $`b+1-j`$ of the second kind, reflection gives $`d'_{b+1-j}=2b+1-d_j`$. For any filling, the first return of $`\pi`$ to the slots sends the $`i`$-th slot holding $`0`$ to $`d_i`$ and the $`i`$-th slot holding $`2`$ to $`d'_i`$. So it is a shuffle of $`D`$ and $`D'`$, and each such shuffle comes from one filling. Take the shuffle of Lemma 2. Every cycle of $`\pi`$ meets a slot, so $`\pi`$ is a single cycle. Positions $`b`$ and $`b+1`$ take entries from different lists, so $`z_b\ne z_{b+1}`$. $`\square`$

It remains to see that many words $`A`$ give a map $`f`$ without cycles. Let $`t\ge2`$ and let $`A\in\{1,2\}^t`$ be any word. For $`1\le x\le t`$ let $`\rho(x)`$ be one plus the number of letters $`2`$ before position $`x`$, and $`F(x)=H(2t+1-\rho(x))`$. Then $`f(a)=F(a)`$ at the positions $`a`$ of the letters $`2`$. So $`f`$ has no cycle exactly when no cycle of the map $`F:\{1,\dots,t\}\to\{1,\dots,t\}`$ consists of such positions only.

**Lemma 4.** $`F`$ has at most $`e(t)`$ cycles, where $`e(t)=o(t)`$ does not depend on $`A`$.

*Proof.* Let $`v(x)`$ be the number of factors $`2`$ in $`2t+1-\rho(x)`$; it takes at most $`w=1+\lfloor\log_2 2t\rfloor`$ values. If $`v(x)=v(x')=v`$, then $`F(x)-F(x')=(\rho(x')-\rho(x))/2^{v+1}`$, and $`|\rho(x')-\rho(x)|\le|x'-x|`$, so $`|F(x)-F(x')|\le|x-x'|/2`$. Hence two points with $`F^\ell(x)=x`$ and the same values $`v(x),v(Fx),\dots,v(F^{\ell-1}x)`$ are equal. So there are at most $`w^\ell`$ points with $`F^\ell(x)=x`$. Thus for every $`M\ge1`$ there are at most $`\sum_{\ell\le M}w^\ell\le 2w^M`$ cycles of length at most $`M`$, and at most $`t/(M+1)`$ longer ones. Take $`M=\lfloor\log t/(2\log w)\rfloor`$, so that $`w^M\le\sqrt t`$, and $`e(t)=\lfloor 2\sqrt t+t/(M+1)\rfloor`$ (for the finitely many $`t`$ with $`M=0`$ take $`e(t)=t`$). $`\square`$

**Lemma 5 (correction).** Let $`0<\alpha<1`$ and $`N=\alpha t+O(1)`$. The number of words $`A\in\{1,2\}^t`$ with $`N`$ letters $`2`$, with $`A_1\ne A_2`$, and with $`f`$ free of cycles, is at least $`\binom tN 2^{-o(t)}`$.

*Proof.* Let $`e=e(t)`$. Take as input a word made of a prefix $`p`$, then any word with $`N-1`$ letters $`2`$ of length $`t-2-e`$, then $`e`$ letters $`1`$; here $`p=21`$ if $`H(2t)\ne1`$ and $`p=12`$ otherwise. We write an output word $`A'`$ from left to right. At position $`x`$ look at the first unread letter of the input. If it is $`2`$, and writing $`2`$ at $`x`$ would close a cycle of $`f`$ (that is, iterating $`F`$ from $`F(x)`$ through earlier letters $`2`$ of $`A'`$ arrives at $`x`$), we call this an *event*: we write $`1`$, removing the first unread letter $`1`$ from the input. Otherwise we write the first unread letter and remove it. Note that $`F(x)`$ depends only on the part of $`A'`$ before $`x`$.

*After an event* the same letter $`2`$ is still first. At position $`x+1`$ it has the same value of $`\rho`$, so $`F(x+1)=F(x)`$, and the iteration from this value again arrives at $`x`$, which now carries a $`1`$. So it stops there and does not reach $`x+1`$: the $`2`$ is written. In particular $`f`$ never acquires a cycle.

*There are few events.* At an event, $`x`$ lies on a cycle of the map $`F`$ of the final word $`A'`$ whose other points are earlier positions. This cycle depends only on what has been written so far, so it survives in the final word. Different events give different cycles (their largest points differ). By Lemma 4, applied to any completion of the part written, there are never more than $`e`$ events. Hence a letter $`1`$ is always available: the input ends in $`e`$ letters $`1`$, and fewer than $`e`$ have been removed before any event. So $`A'`$ has length $`t`$ and $`N`$ letters $`2`$.

*The prefix is kept.* For $`p=21`$ there is no event at $`x=1`$ because $`F(1)=H(2t)\ne1`$. For $`p=12`$, $`H(2t)=1`$, so $`F(2)=1\ne2`$.

*Few inputs give the same output.* If $`k\le e`$ events occurred, then deleting from $`A'`$ the $`k`$ letters written at events leaves the same word as deleting from the input the $`k`$ borrowed letters. So the input is obtained from $`A'`$ by deleting $`k`$ letters and inserting $`k`$ letters $`1`$; there are at most $`\sum_{k\le e}\binom tk^2=2^{o(t)}`$ possibilities. The number of inputs is $`\binom{t-2-e}{N-1}=\binom tN2^{-o(t)}`$. $`\square`$

## 4 Exchanges and repair

**Lemma 6 (exchange).** Let $`L`$ have no two equal neighbours and let $`L_p,L_{p+1},L_{p+2}`$ be three different letters. Exchanging $`L_p`$ and $`L_{p+2}`$ exchanges the values of $`\pi`$ at $`p`$ and $`p+2`$ and changes no other value.

*Proof.* Neither of the two exchanged letters passes another occurrence of itself, so each keeps its rank; all other occurrences are untouched. $`\square`$

**Lemma 7 (few cycles).** Let $`L`$ have length $`n`$ and no two equal neighbours. For every $`M\ge1`$, $`\pi`$ has at most $`\tfrac32 3^M+n/(M+1)`$ cycles. Hence it has at most $`c(n)`$ cycles with $`c(n)=o(n)`$, uniformly in $`L`$.

*Proof.* Attach to a position $`i`$ with $`\pi^\ell(i)=i`$ the letters $`L_i,L_{\pi i},\dots,L_{\pi^{\ell-1}i}`$. Suppose that $`i<j`$ have the same letters. If $`L_i=L_j=a`$, then $`\pi(j)-\pi(i)`$ is the number of letters $`a`$ at the positions $`i+1,\dots,j`$. No two letters $`a`$ are adjacent and $`L_i=a`$, so there are at most $`(j-i)/2`$ of them, and $`0<\pi(j)-\pi(i)\le (j-i)/2`$. After $`\ell`$ steps, $`j-i=\pi^\ell j-\pi^\ell i\le (j-i)/2^\ell`$, which is impossible. So at most $`3^\ell`$ positions have $`\pi^\ell(i)=i`$. There are therefore at most $`3^\ell`$ cycles of length $`\ell`$, and at most $`n/(M+1)`$ longer cycles. Take $`M=\lfloor\tfrac12\log_3 n\rfloor`$. $`\square`$

**Lemma 8 (repair).** Let $`L`$ have no two equal neighbours and $`\pi`$ a single cycle. Let $`Q`$ be a set of pairs $`\{p,p+2\}`$ as in Lemma 6, no position in two pairs and no middle position $`p+1`$ in any pair, and let $`L'`$ be obtained by exchanging all of them. If $`\pi'`$ has $`c`$ cycles, then exchanging back $`c-1`$ suitable pairs of $`Q`$ gives a word with a single cycle.

*Proof.* Join $`i`$ to $`\pi(i)`$ for all $`i`$, and $`p`$ to $`p+2`$ for the pairs of $`Q`$. This graph is connected. Replacing $`\pi`$ by $`\pi'`$ keeps it connected, because at each pair the three edges join the same four points before and after. While the current permutation has more than one cycle, some edge joins two cycles, and it must be a pair edge. That pair has not been exchanged back yet (else its two points would lie in one cycle, and cycles are only merged from then on). Exchanging it back composes the permutation with a transposition of two points in different cycles, which merges them. $`\square`$

## 5 Proof of the theorem for $`n=4m`$

Let $`\beta=(1-1/\sqrt5)/2`$, $`b=\lfloor\beta m\rfloor`$, $`t=m-b`$, $`N=m-2b`$. Then $`N/t`$ tends to $`(1-2\beta)/(1-\beta)\in(0,1)`$. Moreover $`b/t=\varphi^{-2}+O(1/m)`$ and $`N/t=\varphi^{-1}+O(1/m)`$, so by Stirling's formula $`\log\binom tN=N\log\frac tN+b\log\frac tb+O(\log m)=m\log\varphi+O(\log m)`$. By Lemma 5 the set $`\mathcal A`$ of words $`A`$ with $`b`$ letters $`1`$, $`N`$ letters $`2`$, $`A_1\ne A_2`$ and $`f`$ without cycle has at least $`\varphi^{\,m-o(m)}`$ elements.

Fix $`K\ge1`$ and cut the positions of $`C_1\cdots C_t`$ into consecutive blocks of length $`K`$ (the last may be shorter). Sort the words of $`\mathcal A`$ by the numbers of letters $`0`$ that $`C`$ has in the blocks. There are at most $`(K+1)^{t/K+1}`$ classes, so some class $`\mathcal A_0`$ has $`|\mathcal A_0|\ge|\mathcal A|\,(K+1)^{-t/K-1}`$. Let $`T`$ be the number of words over $`\{0,1\}`$ with these block counts. Since $`A\mapsto C`$ is injective, $`T\ge|\mathcal A_0|`$.

Take $`A\in\mathcal A_0`$ and a sharp word $`L`$ as in Lemma 3. A *target* is obtained from $`L`$ by rearranging the letters $`C_k`$ inside each block; there are $`T`$ targets. Two consecutive entries of $`C`$ are at distance $`2`$ in $`L`$ with a letter $`2`$ between them, so Lemma 6 applies whenever they differ. Exchanging them keeps the number of positions with $`L_i\ne F_i`$ (the entries of $`C`$ are never $`2`$, the letter of $`F`$ there) and keeps the property of having no equal neighbours.

For a target, take in every block at most $`K^2`$ exchanges of neighbouring entries that turn the block of $`L`$ into the chosen one, and pad with empty steps to length $`K^2`$. A step names two positions, so it can be applied to any word. Let $`s_r`$ be the simultaneous exchange given by the $`r`$-th steps of all blocks, $`T_0=L`$, $`T_r=s_r(T_{r-1})`$; then $`T_{K^2}`$ is the target. Run the same steps again from $`W_0=L`$, repairing after every round: apply $`s_r`$ to $`W_{r-1}`$ (nothing happens where the two letters are equal), then exchange back at most $`c(n)-1`$ of the pairs exchanged in this round so that $`W_r`$ has a single cycle (Lemmas 7 and 8). Every $`W_r`$ is sharp. Positions outside $`C`$ are never touched; in particular $`W=W_{K^2}`$ has the word $`A`$ in its first block.

Applying the same $`s_r`$ to two words does not change the number of positions where they differ, and one exchange back adds at most $`2`$. So $`W`$ differs from the target in at most $`d=2K^2c(n)=o(n)`$ positions, all entries of $`C`$, where only two letters are possible. Hence, for given $`A`$, one word $`W`$ arises from at most $`\sum_{j\le d}\binom tj=2^{o(n)}`$ targets. Words obtained from different $`A`$ are different, since $`A`$ can be read in $`W`$. Therefore
```math
S_3(4m)\ \ge\ |\mathcal A_0|\cdot T\cdot 2^{-o(m)}\ \ge\ |\mathcal A|^2\,(K+1)^{-2t/K-2}\,2^{-o(m)},
```
and
```math
\liminf_{m\to\infty}\frac{\log_2S_3(4m)}{m}\ \ge\ 2\log_2\varphi-\frac{2\log_2(K+1)}{K}.
```
Let $`K\to\infty`$. $`\square`$

## 6 The other residue class

The words $`W`$ of Section 5 have outer blocks of the form $`A_i0`$ and $`2C_k`$, with $`A_1\ne A_2`$. Delete its second letter, a $`0`$. This is the operation of [1, Section 3.3]. The new neighbours $`A_1,A_2`$ differ. Position $`2`$ holds the first $`0`$, of rank $`1`$, so $`\pi(2)=1`$; removing this letter from $`L`$ and the first letter from $`F`$ contracts that edge of the cycle, and the other letters keep their order. So there is still one cycle. One position with $`L_i=F_i`$ is lost and no other changes, so there are $`2m`$ positions with $`L_i\ne F_i`$, which is $`\lceil(4m-1)/2\rceil`$. The word $`L`$ is recovered by putting the $`0`$ back. Apply this to the words $`W`$ of Section 5: it is injective, so $`S_3(4m-1)`$ is at least the number of these words, which has the lower bound just proved. This proves the theorem for $`n=4m-1`$. $`\square`$

## 7 What remains, an explicit bound, computation

**The rate $`\sqrt2`$ is open.** Here the first block determines the third one before the exchanges, and the middle list $`z`$ is whatever Lemma 2 gives. Two statements should be kept apart.

* *Conditional.* The repair works on any of the three lists (neighbouring entries of $`z`$ on the same side of the middle have a $`1`$ between them). If for every large length there were a sharp word in which each of the three lists is balanced on short blocks (for instance, alternates in pairs), then the same counting would give $`2^{n/2-o(n)}`$ there. We cannot prove that such words exist.
* *Computed, not proved.* The earlier step of this project mentioned above (Codex) wrote down explicit starting words with all three lists in alternating pairs and reduced their use to the connectivity of a certain graph. It reports that for every half-length from $`600`$ to $`1500`$ a greedy repair reached a single cycle. We have not repeated that computation, and connectivity for all large lengths is not proved.

Whether there is a common rate along even and odd lengths, and whether a loss polynomial in $`n`$ suffices, are open here.

**An explicit bound.** For $`N\le b`$ one can choose the positions of the letters $`2`$ of $`A`$ one after another with gaps $`g_j\ge1`$, $`\sum g_j\le t-N`$, skipping at each step the at most one position that would close a cycle; so at least $`\binom{t-N}{N}=\binom bN`$ words $`A`$ have no cycle. By Lemma 3, $`S_3(4m)\ge\sum_{b\ge1}\binom b{m-2b}=P_m`$ for $`m\ge2`$, with $`P_0=1,P_1=0,P_2=1`$, $`P_m=P_{m-2}+P_{m-3}`$, and by the deletion of Section 6, $`S_3(4m-1)\ge P_{m-3}`$ for $`m\ge3`$. These have no error term but grow only like $`2^{0.101n}`$.

**Computation.** The proofs do not use the programs. `programs/check.py` tests Lemmas 4 and 5 on all words with $`t\le15`$ (for Lemma 5 the reserve of letters $`1`$ is not imposed; the words where none is left are skipped), Lemma 7 on all 196605 words without equal neighbours of length $`n\le16`$, and runs the whole construction at six lengths from $`n=80`$ through $`40000`$, taking a random input in Lemma 5 and random targets: all words after a repair are sharp. For $`n=40000`$, $`K=6`$: at most 8 cycles before a repair, 39 exchanges undone, 74 positions of difference; the unrepaired target has 10 cycles (a control: it is not the image of one necklace). Without the correction of Lemma 5, 112 of 200 random words with $`t=724`$ have a cycle of $`f`$. `programs/check_family.py` builds the words of the explicit bound for $`m\le16`$ and, for $`b\le4`$, $`t\le12`$, checks as a control that no filling gives a single cycle when $`f`$ has a cycle. `programs/s3.c` computes $`S_3(n)`$ for $`n\le42`$; a search without any result of [1] and one using the block conditions of [1, Theorem 2.1] agree for $`n\le18`$.

## 8 Prior work and search

The source [1] proves the lower bound $`2^{n/64-8}`$ for every sufficiently large length by the same shuffle lemma, with the first and third blocks almost completely fixed, and the upper bounds quoted above. Existence of totally unclustered images of every length is due to Fici, Gabory, Romana and Sciortino [2]. A record by Z. He, "Necklaces with extremal Burrows–Wheeler run ratio" (doi:10.5281/zenodo.25145327), announces in its description a classification of the totally unclustered necklaces with run ratio 2, and says of it that it is "an exact finite parametrisation, not an efficient enumeration bound". We read the description as DataCite returns it, not the files of the record.

On 2026-12-26 we searched DataCite and the arXiv listing interface (titles and abstracts) for combinations of "Burrows-Wheeler", "BWT", "sharp", "image", "ternary", "growth rate" and the identifier of [1], Zenodo's record search for the identifier and related words, GitHub code search for the identifier (no hit), and the web (queries on counting totally unclustered and sharp ternary images). We also searched GitHub repositories and issues for the identifier and for "unclustered Burrows-Wheeler" and "sharp Burrows-Wheeler images", and issues for "totally unclustered BWT" (the matching repository query was stopped by a rate limit); we saw nothing on this question. In what we searched we found no lower bound for $`S_3(n)`$ better than that of [1]. Semantic Scholar listed one paper citing [1] (doi:10.5281/zenodo.25375558); its description concerns entropy bounds for compression, not this count. OpenAlex refused our requests, and the full text of arXiv was not searched.

## References

1. D. Kumallagov, *Totally unclustered Burrows–Wheeler transforms with the fewest input runs*, arXiv:2606.01267v2.
2. G. Fici, E. Gabory, G. Romana and M. Sciortino, *Totally unclustered BWT images of any length over non-binary alphabets*, CPM 2026, LIPIcs 369, 13:1–13:17, doi:10.4230/LIPIcs.CPM.2026.13.
