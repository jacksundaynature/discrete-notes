# Marked gaps in Stirling permutations and consecutive elements of partition blocks

2027-01-03 (version 2). The changes are listed at the end.

> **Status.** AMR-2026-412, version 2. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof gives inverse insertions and a prescribed-path count. The computations test them. In version 2, OpenAI Codex added a [Lean 4 proof](lean/Gaps.lean) covering the main identity for n ≥ b ≥ 1 and the arrow-preserving bijection of Section 3. The proof counts Stirling words by adjacent descents and partitions without singleton blocks. It covers the boundary cases and the split by the beginning mark. It excludes the product formula for prescribed paths. A separate OpenAI Codex session ([ANS-3391](../../reviews/ANS-3391-codex-review-AMR-2026-412.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the revised inverse, path count and worked example and reproduced the finite totals. Section 6 now credits both earlier marked-object arguments. The publication edits received no further referee review. Barbero G., Salas and Villaseñor give the Ward transform. Elvey Price and Sokal use augmented matchings. Deb and Sokal describe a related rule allowing marks on all ascents. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## 1. The question

Eli Bagno and David Garber ask for a combinatorial explanation of [Equation (14) in Remark 6.16](https://arxiv.org/pdf/2606.20185v1#page=39). See [Question 6.17](https://arxiv.org/pdf/2606.20185v1#page=40) and [§8(3)(a)](https://arxiv.org/pdf/2606.20185v1#page=42).

**Proved.** A bijection separates the two summands by a mark at the beginning of a reversed Stirling permutation. Each internal mark gives one step between consecutive entries of a block after removal of its minimum and global ranking of the remaining labels. We count the objects with any prescribed collection of these steps in Section 3.

For $`n\ge b\ge1`$, the identity is

```math
\sum_{j=0}^{n-b}\binom{n-b-j}{n-2b+1} E_2(n-b,j)
= S_{\ge2}(n,b)+S_{\ge2}(n-1,b-1).
```

Write $`[N]=\{1,\ldots,N\}`$. The number $`S_{\ge2}(N,k)`$ counts partitions of $`[N]`$ into $`k`$ blocks of size at least two ([Definition 6.1](https://arxiv.org/pdf/2606.20185v1#page=29)). A Stirling permutation of order $`m`$ has two copies of each letter in $`[m]`$ and only larger letters between equal copies. Let $`E_2(m,j)`$ count these words with $`j`$ strict descents between adjacent letters. We take $`E_2(0,0)=S_{\ge2}(0,0)=1`$ and set infeasible counts to zero. We take $`\binom{a}{c}=0`$ unless $`0\le c\le a`$.

The indexing matters. At $`(n,b)=(2,1)`$ the left side is $`E_2(1,0)`$ and the right side is one. The word $`11`$ has zero internal descents. Counting the last position as a descent shifts the column by one at positive orders. Compare [A201637](https://oeis.org/A201637) and [A340556](https://oeis.org/A340556/internal).

For $`m\ge1`$, the two copies of the maximum are adjacent. Deleting them gives a unique shorter word and insertion gap. Among the $`2m-1`$ gaps of a word with $`h`$ descents, the $`h`$ descent gaps and the final gap preserve the count when we insert $`mm`$. Every other gap adds one descent. The empty word has a single final gap. Thus

```math
E_2(m,j)=(j+1)E_2(m-1,j)+(2m-1-j)E_2(m-1,j-1).
```

## 2. The two classes

Set $`m=n-b`$, $`r=n-2b+1`$. Reverse each word counted by $`E_2(m,j)`$. Reversal preserves the letters between each equal pair and turns descents into ascents, so we get a Stirling permutation $`w`$ with $`j`$ strict ascents. Allow marks just before first occurrences that start the word or follow a larger letter. Every ascent ends at a first occurrence, since the predecessor of a second copy is equal or larger. Thus exactly $`m-j`$ gaps are available. Choose $`r`$ of them.

For $`m>0`$ set aside the mark at the beginning if present. Section 3 maps a word with $`s`$ remaining marks to a partition of $`[2m-s]`$ into $`m-s`$ blocks of size at least two. The two possibilities give

| Beginning marked | Internal marks | Ground set size | Blocks |
|---|---:|---:|---:|
| Yes | $`r-1`$ | $`n`$ | $`b`$ |
| No | $`r`$ | $`n-1`$ | $`b-1`$ |

For fixed $`n,b`$ the ground set size recovers the choice. Restore the beginning mark when indicated, then reverse back. Thus for $`m>0`$ the two sums with coefficients $`\binom{m-j-1}{r-1}`$ and $`\binom{m-j-1}{r}`$ give the first and second summands respectively.

In Equation (14), the bracketed $`T(n-1,b-1)`$ counts partitions of $`[n-1]`$ with exactly $`b-1`$ nonsingleton blocks. Keep a partition without singletons. Otherwise combine all singleton elements with $`n`$ in a new block. Inverting an image on $`[n]`$ removes $`n`$ and turns the remaining members of its block into singletons. There is at least one such member. This extends the argument of [Lemma 6.12](https://arxiv.org/pdf/2606.20185v1#page=36) to the full range here.

If $`r<0`$, then $`n<2b-1`$, so both ground sets are too small and no marks can be chosen in the required number. For $`m=0`$, we have $`r=1-b`$. Only $`n=b=1`$ contributes, via the empty unmarked word and the empty partition in the second term. Remark 6.16(1) excludes $`n=2b-1`$. Here $`r=0`$, so only the second term contributes. With no marks, every insertion in Section 3 pairs the maximum with the gap rank, giving the matching construction of Remark 6.16(2) on the reversed word.

## 3. The bijection and its refinement

**Theorem.** For $`0\le s\le m`$, Stirling permutations of order $`m`$ with $`s`$ internal marks as in Section 2 and no beginning mark correspond bijectively to partitions of $`[2m-s]`$ into $`m-s`$ blocks of size at least two. For a marked first $`x`$ immediately preceded by $`y`$, record the arrow $`x\to y`$. In the partition, discard all block minima, rank the remaining elements globally from smallest to largest starting at one, and read each remaining block in increasing order. The union of the forward steps between adjacent entries in these lists is exactly the recorded arrow set.

**Proof.** Set aside any beginning mark throughout. Construct the reversed word by inserting adjacent pairs $`tt`$ in increasing order of $`t`$. The deletion argument in Section 1 determines the unmarked history. Call a letter marked if its first occurrence carries an internal mark. The following rule determines the history of these marks uniquely.

Delete the largest pair $`tt`$ and erase the mark immediately after it if present. The first copy of $`t`$ has no larger predecessor, so it cannot carry an internal mark, and every surviving marked first occurrence keeps its larger predecessor. Conversely, a larger letter $`y`$ just before a marked first $`x`$ must be the second $`y`$, since a first $`y`$ would trap $`x<y`$ between its copies. Deleting letters larger than $`y`$ preserves this adjacency. Hence in the forward history the mark is made when $`yy`$ is inserted and its gap is frozen against all later insertions. This rule also applies if deleting $`yy`$ makes $`x`$ initial.

Start with the empty word and partition. At order $`t-1`$ with $`q`$ internal marks, the old partition has $`k=t-1-q`$ blocks on $`[L]`$, where $`L=2(t-1)-q`$. Match the $`k`$ unmarked letters in increasing order to the blocks in increasing order of their maxima.

1. **Extend a block.** Insert $`tt`$ before the first occurrence of an unmarked letter $`x`$ and mark that occurrence. Its gap was free and now follows the second copy of $`t`$, which exceeds $`x`$. Append $`L+1`$ to the block matched to $`x`$.
2. **Create a pair.** Insert $`tt`$ without creating a mark. Rank the free gaps from the left starting at one, including both ends and skipping the $`q`$ frozen gaps. There are $`2t-1-q=L+1`$ choices, including a single choice for the empty word. For rank $`i`$, increase every old label at least $`i`$ by one and add the block $`\{i,L+2\}`$.

The new letters exceed all old letters, so both moves preserve the Stirling condition. Move 1 increases the size by one and keeps the block count. Move 2 increases them by two and one respectively. Thus at order $`t`$ with $`s`$ marks the sizes are $`2t-s`$ and $`t-s`$. For $`s=m>0`$ both classes are empty since the first letter has no internal mark and zero blocks cannot cover $`[m]`$.

**Inverse.** The empty partition gives the empty word. For a nonempty partition on $`[N]`$ with $`K`$ blocks, put $`t=N-K`$. Each of the following reductions lowers $`t`$ by one and leaves all surviving blocks of size at least two.

- If the block of $`N`$ has size at least three, delete $`N`$ alone. Find the rank of the shortened block by maximum **after deletion**. Recover the shorter word recursively and perform move 1 with the unmarked letter of this rank.
- If the block is $`\{i,N\}`$, delete it and relabel the remaining elements in increasing order from one. Recover the shorter word recursively. Its partition has size $`N-2`$, so there are $`N-1`$ free gaps. Use rank $`i`$ in move 2, which reverses the relabeling since $`1\le i\le N-1`$.

The block size thus recovers the last move and its rank. In the word, a mark immediately after $`tt`$ identifies move 1 and its letter $`x`$. Otherwise the gap left by deletion has the original free rank since all frozen gaps survive. These recoveries undo each other at each step, proving both inverse identities by induction.

**Ranks.** In either move the new maximum has rank $`t`$ among the $`t`$ nonminima. The old ranks are unchanged because the relabeling preserves order and the partner in a new pair is a minimum. Inductively, the list ends in order of block maxima are the unmarked letters in increasing order. This holds for the empty family. A pair adds the list $`(t)`$ last. An extension appends $`t`$ to the list ending in $`x`$, moves that list to last place, and replaces $`x`$ by $`t`$ among the unmarked letters. Only an extension creates a step, namely $`x\to t`$, precisely the new marked adjacency. This proves the refinement.

**Corollary.** The arrows form disjoint increasing paths covering $`[m]`$, allowing isolated vertices. Fix any such family and let $`D`$ be its set of arrow targets. Put $`e=\#D`$. Internally marked words with these arrows correspond to partitions on $`[2m-e]`$ into $`m-e`$ blocks of size at least two with these rank lists. Their common count is

```math
\prod_{t\in[m]\setminus D}\left(2t-1-\#\{d\in D:d<t\}\right).
```

**Proof.** Each arrow increases. A letter has at most one outgoing arrow because only its first copy can carry a mark, and at most one incoming arrow because only its second copy can immediately precede a marked occurrence and it has at most one successor. Hence the components are paths.

At $`t\in D`$ the prescribed source $`x`$ of the arrow into $`t`$ has no earlier outgoing arrow. Its first occurrence is therefore unmarked and its gap is free, so move 1 is forced. At $`t\notin D`$ move 2 has the displayed number of choices, at least $`t`$. Every choice permits all later forced steps because the set of marked letters depends only on the arrows already prescribed. Uniqueness of the history gives the product, including the empty product one.

## 4. Example

For $`n=7,b=3`$, the word $`22441133`$ has one descent. Its reversal $`33114422`$ admits marks on $`3,1,2`$, with $`3`$ initial. Choose two. Each group of digits below denotes a block.

| Marked letters | Arrows | Partition |
|---|---|---|
| 1, 2 | $`1\to3,\ 2\to4`$ | 125, 346 |
| 1, 3 | $`1\to3`$ | 126, 35, 47 |
| 2, 3 | $`2\to4`$ | 16, 23, 457 |

In the middle row, set aside the mark on 3. Starting from 1122 with blocks 12 and 34, insert 33 before 1 and mark 1. This gives 125 and 34. The gap before 2 in 331122 is fifth, but the frozen gap before 1 makes its available rank four. Inserting 44 therefore adds the pair 47 and relabels the old blocks to 126 and 35.

In the last row, set aside the mark on 3 and insert 33 at the beginning of 1122 without an internal mark. Rank one shifts 12 and 34 to 23 and 45 and creates 16. The unmarked letters 1, 2, 3 now correspond to 23, 45, 16 in order of maxima. Inserting 44 before 2 marks 2 and extends 45 to 457. Removing the minima leaves 6, 3 and 57. In the global order 3, 5, 6, 7 the last list gives the step $`2\to4`$.

## 5. Numerical checks

**Computed.** [Object enumeration](programs/objects.py) generated words by insertion and partitions independently by restricted growth strings, assigning labels in order to an existing block or a new last block. Each unfinished singleton needs one more label and each missing block needs two. This gives the pruning bound. The program compared all images with these partitions and reconstructed the words using original block labels. When a block starts at its second-smallest label, its minimum has free gap rank one plus the number of labels below that minimum in blocks already started. Indeed, precisely those earlier blocks have contributed labels by this step, and later relabelings preserve relative order. Later entries use the preceding nonminimum's rank by Section 3.

For orders zero through six the program checked the inverse, restoration of the beginning mark, arrow sets and the product for each observed pattern. Including the choice at the beginning, the total was 84,455. The counts by order appear in the saved output. For $`221133`$ with 1 marked, the final insertion into $`2211`$ uses free rank four, giving blocks 123 and 45. Counting the frozen gap would pair 5 with itself. [Object output](output/objects.txt)

**Proved.** For $`N\ge2`$ and $`k\ge1`$ the partition recurrence is

```math
S_{\ge2}(N,k)=k S_{\ge2}(N-1,k)+(N-1) S_{\ge2}(N-2,k-1).
```

If the maximum lies in a block of size at least three, deleting it leaves $`k`$ possible blocks for reinsertion. Otherwise its partner has $`N-1`$ choices, and the remaining labels in order support the other $`k-1`$ blocks.

**Computed.** [Integer checks](programs/counts.py) used this recurrence and the Eulerian recurrence in Section 1. All 943 cases $`0\le m\le40,\ -2\le r\le m`$ agreed, including both separate sums for positive order. At $`(7,3)`$ the sum is $`6+3\cdot22+58=105+25=130`$. Among 861 cases with nonnegative $`r`$, lowering the upper binomial index by one and omitting the second summand each failed 821 times. Both fail already at $`n=b=1`$, giving zero instead of one. [Count output](output/counts.txt)

## 6. Prior work and scope

Barbero G., Salas and Villaseñor give the Ward transform in [Corollary 19, (43a)](https://arxiv.org/pdf/1307.5624#page=15). Set the order to $`m`$, the column to $`k=b-1`$ and $`(\nu,s,t)=(1,1,0)`$. For $`0\le k\le m`$ its coefficient is $`\binom{m-j}{m-k}=\binom{m-j}{r}`$, zero for $`j>k`$. Their [§8, (46) and the discussion of distinguished nodes](https://arxiv.org/pdf/1307.5624#page=16) give the tree interpretation.

For $`m>0`$, cut the word at the two copies of its smallest letter. A larger letter split between pieces would enclose that smaller letter. Use the smallest letter as root and the three pieces, in order, as its subtrees, with empty pieces giving empty subtrees. Recursion gives an increasing ternary tree. Conversely, read the left subtree, the node label $`x`$, the middle subtree, $`x`$ again and the right subtree. This restores the word since descendants are larger. A nonempty left subtree ends in a larger letter just before the first $`x`$. If the left subtree is empty, climb from $`x`$ through left-child links. Reaching the root means the first $`x`$ begins the word. Otherwise a middle or right child begins just after its smaller parent label. Thus a marked internal gap before $`x`$ distinguishes the root of its nonempty left subtree, and the beginning mark distinguishes the root of the whole tree. Section 3 maps these choices to partitions and identifies the steps in their ranked blocks.

Elvey Price and Sokal give a combinatorial proof of the Ward polynomial transform using augmented perfect matchings. They also describe the interpretation of Ward numbers by partitions with all blocks of size at least two. In their notation, (1.14) gives the internal-mark count by taking the coefficient of $`x^s`$. Multiplication by $`1+x`$ accounts for the independent beginning choice at positive order. See [§1, pp. 7–9, especially (1.11)–(1.15)](https://arxiv.org/pdf/2001.01468#page=7). Our map acts directly on the marked word and records the two endpoints of every marked step in the ranked blocks.

A related insertion argument for marked Stirling permutations appears in [Deb and Sokal, §3.2, Lemma 3.1](https://arxiv.org/pdf/2507.18959#page=16), credited there to David Callan. Their dots may occupy any ascent and give second-order Stirling **cycle** numbers. After reversal, our internal marks select only ascents starting at a second copy. This restriction gives one possible extension per unmarked letter and leads to the block correspondence in §3.

The beginning mark selects the first summand and its absence selects the second. The internal marks recover exactly the steps between adjacent entries of the ranked lists in Section 3. The proof covers all $`n\ge b\ge1`$, including the matching boundary. The finite checks cover only the ranges in Section 5. We consulted the cited passages and index conventions. We did not audit the other Schur expansions, reproduce earlier search logs or external programs, or conduct a comprehensive priority search. We checked the tree argument directly from the word decomposition. We could read the arXiv text but could not retrieve a page image or the separate repository copy of the tree paper.

## Changes

- 2026-12-27 (version 1). Made the boundary cases, frozen gaps and inverse ranks explicit. Proved the list-end invariant and the availability of each prescribed path step.
- Traced the last example through blocks 16, 23 and 45 before extending 45. Specified the scope of the product check and the recurrence domains.
- Paraphrased the question, pinpointed the Ward transform and removed a search record dated after the report date.
- 2027-01-03 (version 2). Added a Lean proof covering the main identity for n ≥ b ≥ 1 and the arrow-preserving bijection of Section 3 and instructions for checking it. The mathematical statements and written proofs are unchanged.
