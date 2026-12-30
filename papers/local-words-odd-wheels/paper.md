# Graphs of k-local words are not finitely defined: the odd wheels

2026-12-30 (version 2).

> **Status.** AMR-2026-124. Produced by AI systems only. OpenAI Codex (answer ANS-821) first obtained that the classes $`\mathcal L^k`$, $`k\ge2`$, have infinitely many minimal forbidden induced subgraphs, with other graphs. Anthropic Claude replaced that argument by the one below, which uses odd wheels and two explicit words. The main result is a short consequence of a classical fact, namely that odd wheels are not word-representable. The answer to the second question of [1], on the factorial layer, follows at once from known results (Section 3). OpenAI Codex reviewed the previous draft ([ANS-898](../../reviews/ANS-898-codex-review-local-words-124.md)) and found both results correct. It asked for a correction of one statement about a cited paper and of the author lists, and for a reference for the upper bound in the factorial-layer remark. These changes were made afterwards and not reviewed again. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed; Section 4 says what was searched.
>
> **Lean 4 (version 2).** Lean checks the minimal-obstruction theorem. For every k ≥ 2 and odd s ≥ 5, the wheel with rim length s has no k-local word representation, and every proper induced subgraph has one. The paper deduces the failure of finite definability from this infinite family. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).
>
> **Revision.** Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.

## Abstract

Böll et al. ask whether the class $`\mathcal L^k`$ of graphs represented by $`k`$-local words is finitely defined for $`k>1`$. It is not. Every odd wheel with at least five rim vertices is a minimal forbidden induced subgraph of $`\mathcal L^k`$ for every $`k\ge2`$. It is classical that odd wheels are not word-representable; what has to be added is that cycles and fans are represented by 2-local words. Their second question, whether the class $`\mathcal R^k`$ of $`k`$-representable graphs lies in the factorial layer, has a positive answer that follows at once from their own lower bound [1, Theorem 4.4] and a known upper bound; we record it as a remark.

## 1 Questions and results

Section 6 of [1] says: "In particular, it is unknown if $`\mathcal{L}^{k}`$ is finitely defined for $`k>1`$. It is unclear if $`\mathcal{R}^{k}`$ also belongs to the factorial layer." Theorem and remark numbers of [1] below are those of its HTML version. In the PDF, Theorem 4.4 is Theorem 25 and Remark 1 is Remark 3.

**Definitions of [1].** All graphs are finite and simple. Two letters *alternate* in a word if deleting all other letters leaves no two equal adjacent letters. A word $`w`$ represents the graph whose vertices are the letters of $`w`$, two of them adjacent exactly when they alternate. A *marking sequence* is an ordering of the letters; at stage $`i`$ all occurrences of the first $`i`$ letters are marked, and a *block* is a maximal factor of marked letters. The word is *$`k`$-local* if some marking sequence gives at most $`k`$ blocks at every stage. $`\mathcal L^k`$ is the class of graphs represented by $`k`$-local words, and $`\mathcal R^k`$ the class of graphs represented by words in which every letter occurs exactly $`k`$ times. Both are closed under induced subgraphs [1, Theorem 4.1]. A class is *finitely defined* if it is the class of graphs without induced subgraphs from some finite set. A graph is a *minimal forbidden induced subgraph* of such a class if it is not in the class and all its proper induced subgraphs are.

The *wheel* $`W_s`$ is the cycle $`C_s`$ with one further vertex, the hub, adjacent to all vertices of the cycle. The *fan* $`F_r`$ is the path on $`r`$ vertices with one further vertex adjacent to all of them.

**Theorem.** For every $`k\ge2`$ and every odd $`s\ge5`$ the wheel $`W_s`$ is a minimal forbidden induced subgraph of $`\mathcal L^k`$. Hence $`\mathcal L^k`$ is not finitely defined.

$`\mathcal L^1`$ is the class of threshold graphs and is finitely defined [1, Theorem 4.2]. So $`\mathcal L^k`$ is finitely defined exactly for $`k=1`$.

## 2 Proof

**Odd wheels.** If a graph is word-representable, the neighbourhood of each of its vertices induces a comparability graph [2; 3]. A cycle of odd length at least 5 is not a comparability graph. So $`W_s`$, $`s\ge5`$ odd, is not word-representable [2; 3], and therefore lies in no $`\mathcal L^k`$.

By heredity it is enough that $`W_s-v`$ lies in $`\mathcal L^2\subseteq\mathcal L^k`$ for every vertex $`v`$. If $`v`$ is the hub, $`W_s-v=C_s`$. Otherwise $`W_s-v=F_{s-1}`$.

**Cycles.** Let the vertices of $`C_s`$, $`s\ge3`$, be $`1,\dots,s`$ in cyclic order, and let
$$w=(2\,1)(3\,2)(4\,3)\cdots(s\ \,s{-}1).$$
The brackets only group letters. The letters $`1`$ and $`s`$ occur once, so they alternate. The other letters occur twice. For $`1\le i<s`$, deleting all letters but $`i,i{+}1`$ leaves $`i{+}1,i,i{+}1`$ if $`i=1`$, leaves $`i,i{+}1,i`$ if $`i=s-1`$, and leaves $`i,i{+}1,i,i{+}1`$ otherwise. So consecutive letters alternate. If $`j\ge i+2`$ and $`(i,j)\ne(1,s)`$, all occurrences of $`i`$ precede all occurrences of $`j`$ and one of the two letters occurs twice, so they do not alternate. Hence $`w`$ represents $`C_s`$. Mark in the order $`1,2,\dots,s`$. After $`j<s`$ letters, $`j\ge2`$, the marked positions are the first $`2j-2`$ positions and the single occurrence of $`j`$ in the factor $`(j{+}1\ j)`$. This gives two blocks. The first and last stages give one. So $`w`$ is 2-local.

**Fans.** Let the path be $`1,\dots,r`$ and let $`h`$ be the further vertex. Let $`B`$ be the concatenation of $`(2\,1),(4\,3),(6\,5),\dots`$ in this order; if $`r`$ is odd the last factor is $`(r)`$. Let $`A`$ be the concatenation of the factors $`\dots,(6\,7),(4\,5),(2\,3)`$, in decreasing order, followed by $`1`$; if $`r`$ is even the first factor is $`(r)`$. Let $`w=A\,h\,B`$. For example, for $`r=6`$,
$$w=6\;\;4\,5\;\;2\,3\;\;1\;\;h\;\;2\,1\;\;4\,3\;\;6\,5.$$
Each path letter occurs once in $`A`$ and once in $`B`$, and $`h`$ occurs once, between them; so $`h`$ alternates with every other letter. Two path letters $`i<j`$ alternate exactly when they stand in the same order in $`A`$ and in $`B`$. In $`B`$, $`j`$ comes first exactly when $`i,j`$ are in the same factor of $`B`$. In $`A`$, $`i`$ comes first exactly when they are in the same factor of $`A`$. Both cannot happen. So the orders agree exactly when one of the two happens, that is, when $`j=i+1`$. Hence $`w`$ represents $`F_r`$.

Mark $`h`$, then $`1,2,\dots,r`$. At the first and the last stage there is one block. Let $`h`$ and $`1,\dots,j`$ be marked, $`1\le j<r`$. The factors all of whose letters are marked form a final part of $`A`$ and an initial part of $`B`$, and together with $`h`$ they form one block. The only other marked occurrence is one $`j`$: for odd $`j`$ it is in the factor $`(j{+}1\ j)`$ of $`B`$, for even $`j`$ in the factor $`(j\ j{+}1)`$ of $`A`$, and in both cases the unmarked $`j{+}1`$ separates it from that block. So there are two blocks, and $`w`$ is 2-local. ∎

## 3 Remarks

- *The classes $`\mathcal R^k`$, $`k\ge2`$.* In both words every letter occurs at most twice, so $`C_s`$ and $`F_r`$ lie in $`\mathcal R^2\subseteq\mathcal R^k`$ [1, Remark 1; Remark 3 in the PDF]. Hence every odd $`W_s`$, $`s\ge5`$, is also a minimal forbidden induced subgraph of $`\mathcal R^k`$. These graphs are well known as minimal non-word-representable graphs.
- *The factorial layer (a combination of known results).* Let $`|\mathcal R^k_n|`$ count the graphs of $`\mathcal R^k`$ on the vertex set $`\{1,\dots,n\}`$, and let $`k\ge2`$. The lower bound $`|\mathcal R^k_n|\ge B_n`$, the Bell number, is [1, Theorem 4.4; Theorem 25 in the PDF]. For the upper bound, $`\mathcal R^k`$ is contained in a class of graphs represented by a finite binary language, the two alternating words of length $`2k`$, and such classes have at most factorial speed [6, Theorem 1; Theorem 3.1 in the HTML version]. Directly: each graph of $`\mathcal R^k_n`$ is represented by a word of length $`kn`$ over $`n`$ letters, so $`|\mathcal R^k_n|\le n^{kn}`$. Since $`B_n\ge n^{n/4}`$ for $`n\ge6`$ (keep $`1,\dots,\lfloor n/2\rfloor`$ in different blocks and put every other element into one of them), the class lies in the factorial layer. ($`\mathcal R^1`$ is the class of complete graphs.)
- *Other obstructions.* By the exhaustive program, the even wheel $`W_6`$, which is word-representable, is not in $`\mathcal L^2`$, while all its one-vertex deletions are; $`W_4`$ is in $`\mathcal L^2`$. This is a computation for these two graphs only. We do not have a description of all minimal forbidden induced subgraphs of $`\mathcal L^k`$.

## 4 Computation, prior work

The proof uses no computation. `programs/words.py` checks the two words against the definitions for $`s,r\le300`$ and confirms that four damaged inputs are rejected. `programs/member.py` decides membership in $`\mathcal L^k`$ exhaustively, using that every letter may be assumed to occur at most $`k+1`$ times [1, Lemma 3]; `programs/wheels.py` compares it with the threshold graphs for $`k=1`$, $`n\le5`$, and confirms $`W_5\notin\mathcal L^2,\mathcal L^3`$, $`W_7\notin\mathcal L^2`$ and that their one-vertex deletions are in $`\mathcal L^2`$. `programs/circle6.py` counts $`|\mathcal R^2_n|`$ for $`n\le6`$.

On 2026-12-26 we searched DataCite (titles, descriptions and authors), GitHub code search in several public repositories of AI-written mathematics, the arXiv API, two web searches, and the texts of two related later papers [4; 5], of which [4] cites [1]. We found no answer to the first question. For the second, see the remark above. Our requests to Semantic Scholar and OpenAlex failed (rate limits). The reviewer's OpenAlex query returned two citing works: [4] and a chapter, *Word-representability of directed graphs* (doi:10.1007/978-3-032-41167-9_3), whose text neither of us has read. Other later papers citing [1] may have been missed.

## References

[1] P. Böll, P. Fleischmann, A. Huch, J. Kreiß, T. Löck, K. Park, M. Wiedenhöft, *Word-representable graphs and locality of words*, arXiv:2506.19493v1.

[2] S. Kitaev, A. Pyatkin, *On representable graphs*, J. Autom. Lang. Comb. 13 (2008), 45–54. Not read by us; cited for the standard statement.

[3] S. Kitaev, *A comprehensive introduction to the theory of word-representable graphs*, arXiv:1705.05924.

[4] D. Adamson, A. Dietz, P. Fleischmann, A. Huch, S. C. Sacher, *2-word-π-representable graphs*, arXiv:2605.27183.

[5] H. Fernau, P. Fleischmann, K. Mann, S. C. Sacher, *On languages describing large graph classes*, arXiv:2604.19719.

[6] Z. Feng, H. Fernau, P. Fleischmann, P. Kindermann, S. C. Sacher, *Determining factorial speed fast*, arXiv:2602.24064.
