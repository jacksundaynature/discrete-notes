# Shortened universal cycles for multidimensional permutations exist for every length in Kitaev and Qiu's range

2026-12-26 (version 1).

> **Status.** AMR-2026-151. Produced by AI systems only. OpenAI Codex found the construction (request 886 of this project). Anthropic Claude checked it, rewrote it and wrote the verification program. OpenAI Codex then reviewed the text in a separate run ([ANS-951](../../reviews/ANS-951-codex-review-ucycles-151.md)): correct and proved, no gap found in the mathematics; an independent generator and checker passed all 1893 triples $`(n,d,i)`$ it tried, and two deliberately broken arrays were rejected. Following the review, the account of earlier work and of the limits of the search (abstract, Section 6 and references) was changed afterwards and not reviewed again. The search for earlier work is incomplete: no GitHub code search, and no complete list of citing papers. The theorem was afterwards also proved in Lean (Section 7; written by Anthropic Claude, recompiled independently, and compared with the question and the report by a further run of Codex, [ANS-974](../../reviews/ANS-974-codex-lean-fidelity-151.md)). Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed; Section 6 says what was searched.

## Abstract

Kitaev and Qiu [1] shortened universal words for $`d`$-dimensional permutations of length $`n`$ by means of incomparable elements, and asked whether universal *cycles* exist for all the lengths they obtained for words. They do, for all $`n\ge3`$ and $`d\ge2`$. For $`d=2`$ this is the theorem of Kirsch, Lidický, Sibley and Sprangel [2]. For $`n\ge4`$ the step to all $`d`$ is a short row-by-row application of their proof, on the graph compression that comes from [1]; for $`n=3`$ and $`d\ge3`$ we give a separate construction. The theorem is also proved in Lean 4.

## 1 The question and the result

Let $`r=d-1`$, $`m=n-1`$, $`F=m!`$. A $`d`$-dimensional permutation of length $`n`$ is here an $`r`$-tuple of permutations of $`\{1,\dots,n\}`$. A cyclic array with $`r`$ rows has as *windows* its sets of $`n`$ consecutive columns, read cyclically. In a row of a window, equal entries are incomparable, so the row stands for all permutations that are linear extensions of its order; the window covers all tuples obtained by choosing one for each row. The array is a *universal cycle* if every tuple is covered by exactly one window.

Question 1 of [1] reads: "Is it true that u-cycles of length $`(n!)^{d-1}-i(n-1)`$, for $`d\ge2`$ and
```math
0\le i\le\frac{2^{d-1}}{n-1}\left[(1+(n-1)!)^{d-1}-\left(1+\frac{(n-1)!}{2}\right)^{d-1}\right],
```
for $`d`$-dimensional permutations of length $`n`$ exist?" The paper assumes $`n\ge3`$. The upper limit equals $`B=\big(2^r(1+F)^r-(2+F)^r\big)/m`$.

**Theorem.** For all $`n\ge3`$, $`d\ge2`$ and $`0\le i\le B`$ there is a universal cycle of length $`(n!)^r-mi`$. In it, equal entries in a window occur only in its first and last column.

## 2 The graph and its compression

For a word $`w`$ with distinct entries let $`\bar w`$ be its pattern (the entries replaced by their ranks). Let $`G`$ be the directed graph on $`S_m^r`$ with one arc for every tuple $`(\sigma_1,\dots,\sigma_r)\in S_n^r`$, from the patterns of the first $`m`$ letters to the patterns of the last $`m`$ letters, row by row. All in- and out-degrees are $`n^r`$.

Call $`\sigma\in S_n`$ a *twin* if its first and last letters differ by 1. Exchanging them gives another twin with the same two patterns; the two are covered together by the word obtained from $`\sigma`$ by making the first and last entries equal. If $`\alpha`$ is the pattern of the first $`m`$ letters of a twin, the pattern of the last $`m`$ letters is the rotation $`\rho\alpha=(\alpha_2,\dots,\alpha_m,\alpha_1)`$, and every $`\alpha\in S_m`$ occurs, with exactly one pair of twins. Since $`n\ge3`$, the monotone permutations are not twins.

For a non-empty set $`J`$ of $`j`$ rows take a vertex $`v`$ whose rows outside $`J`$ are monotone. The *bundle* $`(J,v)`$ consists of the $`2^j`$ arcs that leave $`v`$ with a twin in each row of $`J`$ and the monotone permutation continuing $`v`$ in each other row. All of them end in the vertex $`\rho_Jv`$ obtained by rotating the rows of $`J`$. A tuple lies in at most one bundle, since $`J`$ is the set of its rows that are twins. Because $`\alpha`$ has $`m`$ different rotations, the bundles $`(J,v),(J,\rho_Jv),\dots,(J,\rho_J^{m-1}v)`$ are $`m`$ different ones and form a closed cycle. The number of such cycles with $`|J|=j`$ is $`\binom rjF^j2^{r-j}/m`$.

Index the arcs of a bundle by $`\{0,1\}^J`$. For every $`b`$ with $`1\le b\le2^j`$ this cube can be cut into $`b`$ subcubes: start with the whole cube and split one part of positive dimension at a time. Replace each part by one arc, whose window is tied (first entry equal to last) in the free rows and is the twin given by the fixed coordinate in the other rows of $`J`$. Use the same number $`b`$ of parts in all $`m`$ bundles of a cycle. The graph stays balanced, and $`m(2^j-b)`$ arcs disappear. Each cycle can thus save $`ms`$ arcs for any $`s\in\{0,\dots,2^j-1\}`$, and
```math
\sum_{j=1}^r\frac1m\binom rjF^j2^{r-j}(2^j-1)=\frac{2^r(1+F)^r-(2+F)^r}{m}=B.
```
So for every $`i\le B`$ we get a balanced graph with $`\ell=(n!)^r-mi`$ arcs that covers every tuple exactly once and has at least one arc from $`u`$ to $`v`$ whenever $`G`$ has one. Since $`nF\ge2F+2`$ and $`\ell\ge(nF)^r-(2F+2)^r+(F+2)^r`$, we have $`\ell\ge(F+2)^r\ge n`$, and also $`\ell\ge mF`$.

**Lifting a walk.** Start with any array of $`m`$ columns showing the patterns of the first vertex. For the next arc append a column: in a tied row copy the entry $`m`$ places back; in a strict row insert a new rational number in the place among the last $`m`$ entries that the arc's permutation prescribes. The last window then shows the arc, its last $`m`$ columns show the new vertex, and no earlier entry changes. So every walk of $`s`$ arcs is shown by the $`s`$ windows of an array with $`s+m`$ columns. It remains to close it up.

## 3 Closing the cycle, $`n\ge4`$

Consider in one row the word
```math
X_1>\dots>X_m,\qquad L_1<\dots<{}L_m,\qquad H,\qquad T,\qquad A_1>\dots>A_m,
```
where all $`L`$ lie below $`T`$, all $`X`$ and $`A`$ lie above $`T`$, and $`H`$ is larger than everything. Its first $`2n`$ windows, starting at $`X_1,\dots,X_m,L_1,\dots,L_m,H,T`$, show $`2n`$ different permutations $`p_1,\dots,p_{2n}`$; this is the set $`P`$ of [2, equation (1)]. The only twins among them are $`p_m=(n,1,2,\dots,n-1)`$ (window at $`X_m`$) and $`p_{2n}=(1,n,n-1,\dots,2)`$ (window at $`T`$), and the exchanged twins of these two are not in $`P`$. Let $`P^\star`$ be $`P`$ with these two added. By inspection, for $`n\ge4`$ no element of $`P^\star`$ has three consecutive letters ordered as 213 or 231 [2, Remark 4].

Put this word in all rows. Its windows form a closed walk of length $`2n`$ in $`G`$ from $`D=(\delta,\dots,\delta)`$ to $`D`$, where $`\delta`$ is the decreasing pattern. For each of the $`2n`$ tuples $`(p_t,\dots,p_t)`$ *reserve* the arc of the compressed graph that covers it. These $`2n`$ arcs are different, as an arc covering two of them would need two elements of $`P`$ that are twins of each other. Remove them; the remaining graph is balanced.

**It is strongly connected.** (The argument of [2, Lemma 5].) Given patterns $`a,b`$ of length $`m`$ in one row, take the word $`a\,x\,b'`$, where $`x=n`$ if $`a_{m-1}>a_m`$ and $`x=0`$ otherwise, and $`b'_k`$ is $`b_k+n`$ if $`b_k>(b_1+b_2)/2`$ and $`b_k-n`$ otherwise. The triples $`a_{m-1}a_mx`$ and $`xb'_1b'_2`$ are ordered as 213 or 231, and every one of the $`n`$ windows of length $`n`$ contains one of these triples, as $`m\ge3`$. Do this in every row, from the rows of one vertex to the rows of another. The permutation of the first row of each window is not in $`P^\star`$, so no arc of this walk is reserved.

**The last arc.** Let $`q=(3,n,n-1,\dots,4,2,1)`$. The arc of the tuple $`(q,\dot\delta,\dots,\dot\delta)`$, with $`\dot\delta=(n,n-1,\dots,1)`$, ends in $`D`$. Since $`q`$ is neither a twin nor monotone, this arc lies in no bundle; since $`q\notin P^\star`$, it is not reserved. Take an Euler circuit of the remaining graph, starting and ending at $`D`$, with this arc last, and lift it. In every row the first $`m`$ columns are decreasing, call them $`A_1>\dots>A_m`$, the last $`m`$ are decreasing, call them $`X_1>\dots>X_m`$, and the last column is smaller than the $`m`$ columns before it.

**Joining.** Append in every row $`m`$ increasing numbers $`L_1<\dots<L_m`$ below all entries, then $`H`$ above all entries, then $`T`$, and read the array cyclically. Choose row by row:

- if the reserved arc of $`p_m`$ is tied in this row, lower the last column $`X_m`$ to the value $`L_m`$; otherwise leave it;
- if the reserved arc of $`p_{2n}`$ is tied in this row, put $`T=A_m`$; otherwise take $`T`$ above $`L_m`$ and below all entries of the lifted array.

Lowering $`X_m`$ does not change any window of the lifted walk: only the last of them contains that column, where the entry was already the smallest and stays below the others. In the windows of the joining word the two choices change exactly the comparison of the first with the last entry in the windows starting at $`X_m`$ and at $`T`$; all other comparisons are as above, since $`L_m<A_m<A_{m-1}`$. So the $`2n`$ windows show the reserved arcs. The array has $`(\ell-2n)+m+m+2=\ell`$ columns, and its $`\ell`$ windows are all arcs of the compressed graph. (Here $`\ell-2n\ge mF-2n\ge m`$, so the columns $`A`$ and $`X`$ are different.) ∎

## 4 The case $`n=3`$

For $`d=2`$ the words $`145243`$ ($`i=0`$) and $`1232`$ ($`i=1`$) do it, see [2, Theorem 2]. Let $`r\ge2`$. Write 0 for an increasing and 1 for a decreasing pattern of length 2, so the vertices are $`\{0,1\}^r`$, and $`G`$ has arcs between any two vertices in both directions. Take the closed walk
```math
00,\;01,\;01,\;11,\;10,\;10,\;00,
```
where the first digit is used in all rows except row 2, and the second digit in row 2. In a row whose digit changes, two permutations are possible (twins); choose 231 for $`0\to1`$ and 312 for $`1\to0`$, except in row 2, where we choose 231 for $`0\to1`$ and 213 for $`1\to0`$. Reserve for each of the six steps the arc of the compressed graph that covers the chosen tuple. The six arcs join different ordered pairs of vertices.

The remaining graph is balanced. It is strongly connected: among the four vertices above, the arcs $`00\leftrightarrow11`$, $`01\leftrightarrow10`$ and the cycle $`00\to10\to11\to01\to00`$ are untouched, and every other vertex keeps all its arcs. Lift an Euler circuit that starts and ends at the all-increasing vertex. In each row let $`b<c`$ be its first two columns and $`x<y`$ its last two. Say that step $`k\in\{0,\dots,5\}`$ is tied in a row if the reserved arc of that step is tied there. Append four columns:

- in rows other than row 2: $`u,\;u+1,\;w,\;a`$, where $`u=\max(y,b,c)+3`$, $`w=u`$ if step 2 is tied and $`u-1`$ otherwise, and $`a=c`$ if step 5 is tied and $`c+1`$ otherwise;
- in row 2: $`u,\;v,\;v-1,\;a`$, where $`u=x`$ if step 0 is tied and $`x-1`$ otherwise, $`v=\min(x,u,b)-3`$, and $`a=v`$ if step 3 is tied and $`v+1`$ otherwise.

The six windows meeting the new columns are the windows of length 3 in $`x\,y`$, the four new entries and $`b\,c`$. The successive rises (0) and falls (1) in this word of eight letters are $`0001110`$ in rows other than row 2 and $`0111000`$ in row 2, which is the walk above; and at the steps where the digit changes, the three letters form the chosen permutation or are tied, as prescribed. No entry of the lifted array is changed. The length is again the number of arcs. ∎

In both cases, replacing the entries of each row by their ranks gives an integer array.

## 5 Computation

`programs/check_cycles.py` (Python 3, standard library; about ten minutes) builds the arrays of Sections 2 to 4 and tests them with a routine that uses only the definition: it takes every cyclic window, forms all linear extensions row by row, and checks that each tuple appears exactly once. It does this for $`(n,d)`$ and all $`i\le B`$ for $`n=3`$, $`d\le5`$; $`n=4`$, $`d\le3`$; $`n=5`$, $`d\le3`$; $`n=6`$, $`d=2`$; and for 108 values of $`i`$ for $`(n,d)=(4,4)`$: 1256 cycles. Controls: one changed entry is rejected, and ignoring the required tie at the join is rejected in all 40 trials. The general statement rests on the proof.

## 6 Relation to earlier work, and search

For $`d=2`$ the theorem is [2, Theorem 2], and for $`i=0`$ and every $`d`$ universal cycles were constructed earlier in [3]. The counting of the savings is that of [1], which obtains the same range for universal *words*.

For $`n\ge4`$ the closing of the cycle is a short row-by-row application of the *proof* in [2]: once the compressed graph of [1] is available, the joining word and the connectivity argument of [2, Lemmas 5 and 7] are used in every row, with the ties chosen row by row. The one-row existence theorem alone does not give this (two cycles of period $`n!`$ run in phase have period $`n!`$, not $`(n!)^2`$), but the step from its proof is routine, and the ideas are those of [1] and [2]. The construction of Section 4 for $`n=3`$, $`d\ge3`$ does not use this reduction.

On 2026-12-26 we looked at: [1] (arXiv version 1, the only one listed); DataCite (topic words, the authors' names, and the records of a frequent author of short notes on universal cycles, among them a greedy construction for $`d=2`$, a count of multidimensional universal words with ties and a determination of the smallest alphabet, none of which states this result); OpenAlex, which lists no work citing [1]; web searches; and GitHub issue search in several repositories where AI-assisted solutions are recorded. Semantic Scholar refused our request (rate limit). The search is incomplete: we did not search GitHub code (the review tried and could not), we have no complete list of citing papers (the review could not confirm the OpenAlex count), and the full texts of the Zenodo records were not checked by the review. We found no earlier solution of the whole range for $`d\ge3`$.

## 7 Lean proof

[`lean/ShortCycles.lean`](lean/ShortCycles.lean) (Lean 4.33.1; SHA-256 `20fe08cde05b680fd22579acd6f8d164c08406ff4ae37ef72c60b0ab80e9dbbe`) proves the theorem as `ShortCycles.question_1`: for $`n\ge3`$, $`d\ge2`$ and every natural number $`i`$ up to the bound of Question 1, taken as an inequality of real numbers as in [1], one has $`i(n-1)\le(n!)^{d-1}`$, the length $`(n!)^{d-1}-i(n-1)`$ is at least $`n`$, and there is a cyclic array of that length with $`d-1`$ rows in which every tuple is covered by exactly one window and equal entries in a window occur only in its first and last column. The file has no `sorry` and no `native_decide`, uses only the axioms `propext`, `Classical.choice` and `Quot.sound`, and assumes no result from the literature. It does not formalize the program of Section 5, its computations, or anything in Section 6.

The Lean proof differs from the text in places. It starts with the most compressed graph and splits one closed cycle of bundles in one row at a time, each step adding $`n-1`$ arcs, so no sum of binomial coefficients is needed; it proves the Euler circuit theorem itself; and it does not use the remark that the first and last $`m`$ columns are different. [`lean/README.md`](lean/README.md) lists the correspondence and how to check the file. The review [ANS-974](../../reviews/ANS-974-codex-lean-fidelity-151.md) found the formal statement adequate on all points compared (the cyclic windows, covering exactly once, ties only at the ends, the length and the full range).

## References

[1] S. Kitaev, D. Qiu, *On shortening universal words for multi-dimensional permutations*, arXiv:2603.01005v1.

[2] R. Kirsch, B. Lidický, C. Sibley, E. Sprangel, *Shortened universal cycles for permutations*, Discrete Appl. Math. 324 (2023), 219–228, arXiv:2204.02910v2.

[3] S. Kitaev, D. Qiu, *On a family of universal cycles for multi-dimensional permutations*, arXiv:2408.05984.
