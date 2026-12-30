# Referee report on *Marked gaps in Stirling permutations and consecutive elements of partition blocks*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-412](../papers/marked-stirling-gaps/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the revised inverse, path count and worked example and reproduced the finite totals. Section 6 now credits both earlier marked-object arguments. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `2b45f3ea6f07a2bdc40600d8acfdf67fc0bce25d7de471af0bfe2c534c7ff591`.

CORRECT

**PROVED — CORRECT.** The bijection answers Question 6.17. The two summands, inverse, consecutive-element refinement and fixed-path product all hold, including the empty and infeasible cases. The paper explicitly identifies the boundary case it adds to the source.

**COMPUTED — CORRECT.** Independent enumeration reproduced all 84,455 objects including the beginning choices through order six. Independent integer calculations reproduced all 943 cases through order 40 and both failure counts. The release programs reproduced the saved outputs byte for byte.

Line references below count blank lines and start at one in each release file.

## 1. Source, identity and indexing

**PROVED — CORRECT.** `paper.md` lines 9–28 and 43. The quotation matches Question 6.17, including the wording “appearing the second part.” The upper and lower binomial indices, summation limits and both summands agree with Equation (14). Definition 6.1 requires every block to have size at least two. Remark 6.16(1) excludes \(n-1=2(b-1)\), which the paper correctly identifies as \(n=2b-1\). The source also restates the question in §8(3)(a). [Bagno and Garber, pp. 29, 39–40 and 42](https://arxiv.org/pdf/2606.20185v1#page=39)

Write \(S(N,k)=S_{\ge2}(N,k)\), with \(S(0,0)=1\) and infeasible counts zero. For \(n\ge b\ge1\), put
\[
m=n-b,\qquad r=n-2b+1=m-b+1.
\]
The identity under review is
\[
\sum_{j=0}^{m}\binom{m-j}{r}E_2(m,j)
=S(n,b)+S(n-1,b-1).
\]

For \(m>0\), the two copies of \(m\) must be adjacent. Deleting them gives a unique word of order \(m-1\) and a unique insertion gap. Of the \(2m-1\) gaps in a word with \(h\) strict descents, the \(h\) descent gaps and the final gap preserve the count. Every other gap adds one descent. For the empty word the unique gap is final. Thus
\[
E_2(m,j)=(j+1)E_2(m-1,j)+(2m-1-j)E_2(m-1,j-1),
\qquad E_2(0,j)=[j=0].
\]
This gives row \(4\) equal to \((1,22,58,24,0)\). The alternative convention adds a terminal descent at every positive order. At \((n,b)=(2,1)\), the left side is \(E_2(1,0)\) and the right side is \(1+0\), so the shift matters. The paper uses the correct indexing. [OEIS A201637](https://oeis.org/A201637) · [OEIS A340556](https://oeis.org/A340556/internal)

## 2. Marking rule, summands and boundaries

**PROVED — CORRECT.** `paper.md` lines 32–43. Reversal preserves the condition between equal letters and exchanges strict descents with strict ascents. A second copy follows either its first copy or a larger letter. Hence each ascent ends at a first copy. Of the \(m\) first copies, precisely \(j\) follow a smaller letter. The other \(m-j\) can be marked, giving the binomial coefficient.

For \(m>0\), let \(\epsilon\) indicate the beginning mark and put \(s=r-\epsilon\). The internal bijection proved below gives
\[
N=2m-s=n-1+\epsilon,\qquad
k=m-s=b-1+\epsilon.
\]
Thus the beginning mark selects \(S(n,b)\), and its absence selects \(S(n-1,b-1)\). The ground set size recovers \(\epsilon\) for fixed \(n,b\). Restoring that mark and reversing recovers the original marked object.

The boundary cases exhaust the possible exceptions.

- If \(r<0\), then \(n<2b-1\). Both \(n<2b\) and \(n-1<2(b-1)\), and every binomial coefficient vanishes.
- If \(m=0\), then \(n=b\) and \(r=1-b\). Only \(n=b=1\) contributes. The empty word has no mark, and the second summand counts the empty partition.
- If \(r=0\), then \(n=2b-1\). Only the second term contributes. The construction pairs the maximum with the unfiltered gap rank at every step, exactly the matching algorithm of Remark 6.16 after accounting for reversal.
- If \(m>0\) and \(r=m\), then \(b=1\). All first occurrences must be marked, including the beginning. The unique reversed word is \(mm\cdots2211\), with each letter doubled in decreasing order. Its image is the single block \([m+1]\). The alternative would require zero blocks on a nonempty set.
- For the internal theorem, \(s=m>0\) is impossible because the first letter has no internal mark. The target would have zero blocks on \([m]\). At \(m=s=0\) both sides contain one object.

The interpretation of \(T(n-1,b-1)\) also works. Keep a partition with no singletons on \([n-1]\). Otherwise merge all singleton elements with \(n\) into a new block. Conversely, in an image on \([n]\), remove \(n\) and make each other element of its block a singleton. There is at least one such element. This restores exactly \(b-1\) nonsingleton blocks and recovers the original object. The source gives this argument in Lemma 6.12 for \(b>1\). The same construction covers \(b=1\). [Bagno and Garber, pp. 35–36](https://arxiv.org/pdf/2606.20185v1#page=36)

## 3. Bijection and refinement

### Marked insertion history

**PROVED — CORRECT.** `paper.md` lines 47–49. The potentially delicate statement is “Once created, a mark freezes its gap.” It follows from the reverse history.

Delete the adjacent largest pair \(tt\). Its first copy cannot have an internal mark since no larger predecessor exists. If the pair is followed immediately by a marked first \(x\), erase that mark. Every other marked first copy keeps its predecessor and stays internal. Deletion preserves the Stirling condition. In particular, a first occurrence that becomes initial on deletion has lost its mark if it had one.

Conversely, a larger letter \(y\) immediately before a first \(x\) must be the second \(y\). A first \(y\) there would enclose the smaller \(x\) between the two copies of \(y\). Deleting letters larger than \(y\) preserves this adjacency until \(yy\) is deleted. Hence the mark was created at step \(y\) in the unique history obtained by reversing the deletions. No later insertion in this history splits that marked adjacency. This proves the frozen-gap rule even when the final unmarked word alone admits many eligible gaps.

### Moves and mutual inversion

**PROVED — CORRECT.** `paper.md` lines 51–58. At order \(t-1\) with \(q\) internal marks there are \(k=t-1-q\) unmarked letters and \(L=2(t-1)-q\) labels. The induction starts with the empty word and partition.

1. For a new mark there are \(k\) choices, one before each unmarked first letter \(x\). This gap is free, and after insertion it follows the second \(t>x\). Match \(x\) by increasing rank to a block ordered by maximum and append \(L+1\). The block count stays \(k\), and the new size is \(2t-(q+1)\).
2. Without a new mark there are \(2t-1-q=L+1\) free gaps. For rank \(i\in[ L+1]\), the increasing injection that skips \(i\) sends the old labels onto \([L+1]\setminus\{i\}\). Adding \(\{i,L+2\}\) gives \(k+1\) blocks on \(2t-q\) labels. The endpoints \(i=1,L+1\) both work. For \(t=1\) the empty word has one gap.

Inserting a larger adjacent pair preserves every older interval condition. The size changes give \(N-\#\text{blocks}=t\) in either branch.

For a nonempty target partition, let \(N\) be its maximum. If its block has size at least three, deleting \(N\) leaves a valid block. Its rank by maximum in the shortened partition recovers the unmarked letter to use after recursion. If its block is \(\{i,N\}\), deleting both labels and standardizing leaves \(N-2\) labels and exactly \(N-1\) available gaps on reconstruction. The inequality \(1\le i\le N-1\) guarantees that the prescribed gap exists. Standardization reverses the injection skipping \(i\). Each branch decreases \(N-\#\text{blocks}\) by one, and the only terminal partition is empty.

On the word side the presence of a mark immediately after the largest pair distinguishes the same branches. In the extension branch the following letter identifies the old block by rank. In the pair branch the recovered gap has its original rank after excluding the surviving marks. Induction therefore proves both inverse identities.

### Consecutive elements and the product

**PROVED — CORRECT.** `paper.md` lines 13, 47 and 60–68. After removing block minima, the number of surviving labels is \(N-k=t\). In a pair creation the inserted partner is a minimum, and the relabeling preserves the order of all old nonminima. In an extension the old minimum stays put. In either case the new maximum receives global rank \(t\).

Inductively the ends of the rank lists are the unmarked letters in increasing order of block maxima. A pair adds the singleton list \((t)\). An extension replaces the end \(x\) by \(t\), appending precisely the edge \(x\to t\) and marking \(x\). The new end is the largest, as is the new block maximum. This proves the invariant and the exact equality of arrow sets in the theorem.

Each letter has at most one outgoing edge because its first occurrence can be marked only once. Each has at most one incoming edge because its second occurrence has at most one immediate successor. Every edge increases, so the components are increasing paths, including isolated vertices.

For any prescribed path cover let \(D\) be the targets. At \(t\in D\) the unique prescribed predecessor \(x\) has no earlier outgoing edge, so it is unmarked and its first gap is free. The extension is forced. At \(t\notin D\) there are exactly \(2t-1-|D\cap[t-1]|\) free gaps. Every choice permits the same later forced extensions, since their availability depends only on earlier arrows. The factors are at least \(t\). This proves occurrence and multiplicity
\[
\prod_{t\in[m]\setminus D}\bigl(2t-1-|D\cap[t-1]|\bigr).
\]
The empty path family has product one. This establishes the full opening claim, including the meaning of consecutive elements after removing minima.

## 4. Worked examples and controls

**PROVED — CORRECT.** `paper.md` lines 72–80 and 84. For \((n,b)=(7,3)\), \(m=4\) and \(r=2\). The only descent of \(22441133\) is \(4>1\). In \(33114422\) the eligible first letters are \(3,1,2\). Starting with \(1122\) and blocks \(12\mid34\), the three histories are as follows. Digits in a group denote one block.

| Marks including beginning | After inserting \(33\) | Action for \(44\) | Final partition | Arrows |
|---|---|---|---|---|
| \(1,2\) | \(125\mid34\) | Extend \(34\) by \(6\) | \(125\mid346\) | \(1\to3,\ 2\to4\) |
| \(1,3\) | \(125\mid34\) | Create pair \(47\) at free rank \(4\) | \(126\mid35\mid47\) | \(1\to3\) |
| \(2,3\) | \(12\mid34\mid56\) | Extend \(34\) by \(7\) | \(16\mid23\mid457\) | \(2\to4\) |

In the last row, inserting \(33\) at rank one shifts \(12\mid34\) to \(23\mid45\) and adds \(16\), giving \(16\mid23\mid45\). Thus the intermediate partition in that row is **\(16\mid23\mid45\)** and the extension is **\(45\) by \(7\)**. With these intermediate blocks the stated final partition follows. The paper prints only the final partition for this row.

In the middle row the raw fifth gap loses one preceding frozen gap. Skipping label \(4\) sends \(125\mid34\) to \(126\mid35\), then \(47\) completes the image. For inversion, remove \(47\), standardize to \(125\mid34\), and remove \(5\) from \(125\). The shortened block \(12\) has maximum rank one, so \(33\) goes before the first \(1\) and marks it. Free rank four restores \(44\) before the first \(2\). Size seven restores the beginning mark on \(3\).

For the control \(221133\) with \(1\) marked, deleting \(33\) leaves \(2211\) with the gap before \(1\) frozen. The final gap has raw rank five and free rank four. The old partition is \(123\), so the correct result is \(123\mid45\). The raw rank would require \(\{5,5\}\), which cannot be a pair.

## 5. Programs and numerical scope

**COMPUTED — CORRECT.** `paper.md` lines 82–92, `programs/objects.py` lines 7–148, `output/objects.txt` lines 1–13. I wrote and ran `referee.py` independently. I generated words left to right by opening an unused letter larger than every open letter or closing the most recently opened letter. This is exhaustive because crossing copies would trap a smaller letter inside a larger pair. I generated partitions by choosing all companions of the least remaining element, then recursing on the complement.

For the forward map I assigned final labels backwards, carrying unfinished lists along the arrows. For the inverse I ranked nonminima directly and counted only labels already introduced when determining a pair's partner rank. I checked uniqueness, exhaustion, restoration of the initial choice, reversal and the complete arrow sets. I separately generated every path cover by appending each successive vertex to one existing path or starting a new path. This also tests for missing patterns beyond the release program's loop over observed patterns at lines 122–125.

| Order | Internally marked | Including beginning choices | Path covers |
|---:|---:|---:|---:|
| 0 | 1 | 1 | 1 |
| 1 | 1 | 2 | 1 |
| 2 | 4 | 8 | 2 |
| 3 | 26 | 52 | 5 |
| 4 | 236 | 472 | 15 |
| 5 | 2,752 | 5,504 | 52 |
| 6 | 39,208 | 78,416 | 203 |

The third column totals **84,455**. All object comparisons and path frequencies agreed. The release's restricted growth enumeration at lines 42–60 prunes only when the remaining labels cannot supply one element per singleton and two per missing block. Its inverse at lines 63–82 correctly counts labels of blocks already started when a new minimum is inserted. Its test at lines 127–130 exhausts the target partitions and checks for leftover images.

**PROVED — CORRECT.** `paper.md` lines 86–92 and `programs/counts.py` lines 6–40. If the maximum belongs to a block of size at least three, deleting it leaves \(k\) choices for reinsertion. If it belongs to a pair, its partner has \(N-1\) choices and the other \(k-1\) blocks remain. These disjoint cases give
\[
S(N,k)=kS(N-1,k)+(N-1)S(N-2,k-1)
\]
for \(N\ge2\), with \(S(0,0)=1\) and infeasible entries zero. The Eulerian update at lines 39–40 advances from order \(m\) to \(m+1\), so its second coefficient is \(2m+1-j\), as required.

**COMPUTED — CORRECT.** `programs/counts.py` lines 19–47 and `output/counts.txt` lines 1–3. I used inclusion–exclusion on singleton labels with ordinary Stirling numbers of the second kind,
\[
S(N,k)=\sum_{i=0}^k(-1)^i\binom Ni
\left\{\begin{matrix}N-i\\k-i\end{matrix}\right\}.
\]
Indeed, choosing \(i\) specified singleton labels leaves an arbitrary partition of the complement into \(k-i\) blocks. Inclusion–exclusion retains exactly the partitions with no singleton.

For an independent Eulerian calculation I used unsigned first-kind Stirling numbers \(c(a,h)\), counting permutations of \(a\) letters with \(h\) cycles, and triangular inversion of
\[
c(a,a-m)=\sum_{j=0}^{m} E_2(m,j)\binom{a+j}{2m},\qquad a\ge m.
\]
Here is a verification of the inversion identity. At \(m=0\) both sides equal one. At \(a=m>0\) both vanish since \(E_2(m,m)=0\). For \(a>m\), take the difference of the right side at \(a\) and \(a-1\), apply Pascal's identity and substitute the Eulerian recurrence. Writing \(A=a-1+h\), the coefficient of \(E_2(m-1,h)\) becomes
\[
(h+1)\binom A{2m-1}+(2m-2-h)\binom{A+1}{2m-1}
=(a-1)\binom A{2m-2}.
\]
This follows by expanding both binomials in multiples of \(\binom A{2m-2}\). By induction the difference is \((a-1)c(a-1,a-m)\), exactly the difference on the left by inserting \(a\) into an existing cycle or making it a singleton cycle. This proves the identity. Taking \(a=m+1,\ldots,2m\) recovers columns \(m-1,\ldots,0\) in that order with diagonal coefficient one.

All \(943=\sum_{m=0}^{40}(m+3)\) cases with \(-2\le r\le m\) agreed. For \(m>0\) the two sums with coefficients \(\binom{m-j-1}{r-1}\) and \(\binom{m-j-1}{r}\) also agreed separately with their respective partition counts. At \((7,3)\) the calculation gives
\[
6\cdot1+3\cdot22+1\cdot58=130,\qquad
S(7,3)=7\cdot15=105,\qquad
S(6,2)=\binom62+\tfrac12\binom63=25.
\]
The first count chooses a triple and pairs the other four labels. The second uses sizes \(2+4\) or \(3+3\).

**PROVED — CORRECT.** The two failure totals at `paper.md` line 92 can also be derived exactly. For \(m>0\), shifting the upper index down leaves only the second class, so it fails precisely for \(1\le r\le m\). Omitting the second class fails precisely for \(0\le r<m\). In each stated feasible range a partition exists by starting with pairs and adding surplus labels to one block. At \(m=r=0\) both controls fail. Each therefore fails \(1+\sum_{m=1}^{40}m=821\) times among \(\sum_{m=0}^{40}(m+1)=861\) cases.

**COMPUTED — CORRECT.** `README.md` lines 5–14 and `run_checks.sh` lines 1–25. I verified all seven manifest entries and executed the runner's Python body in a single process with bytecode writes disabled. It reported `Checksums OK`, `objects OK` and `counts OK`. Both fresh outputs matched the saved bytes. The runner rejects disabled assertions.

## 6. Tree interpretation and scope

**PROVED — CORRECT.** `paper.md` line 96. In (43a) set the order to \(m\), \(k=b-1\) and \((\nu,s,t)=(1,1,0)\). Then \(m-k=r\), and the coefficient is \(\binom{m-j}{r}\). For \(0\le k\le m\), terms with \(j>k\) vanish. For \(k>m\) the manuscript's zero convention handles \(r<0\) directly. The cited tree interpretation explicitly includes \(t=0\) and \(\nu=1\). [Barbero G., Salas and Villaseñor, Corollary 19 and Theorem 20](https://arxiv.org/pdf/1307.5624#page=15) · [Theorem 20, typeset inequalities](https://e-archivo.uc3m.es/rest/api/core/bitstreams/a077f496-feb1-4c68-9fbb-d89c73183fc8/content#page=16)

Cutting at the two smallest letters gives three pieces. A larger letter split across pieces would enclose a smaller one, so recursion gives a unique increasing ternary tree. Conversely, recursively reading left, node, middle, node, right puts only larger letters between equal copies. With a nonempty left subtree the predecessor of the first copy is larger. With an empty left subtree, climb through left-child links until reaching the root or a middle or right child. At the root the word begins, and in the other cases the preceding letter is the smaller parent at that cut. Thus the eligible internal gaps correspond exactly to nonempty left children via their parents. The root supplies the beginning choice. This proves the stated correspondence and supports the scope of the opening claim.

## What failed

**PROVED — CORRECT.** The deliberately incorrect formulas and the unfiltered-gap control fail as reported. The smallest common numerical counterexample to both formulas is \((n,b)=(1,1)\), where the true value is one and each altered expression gives zero. The word \(221133\) above exhibits the invalid partner. I found no mathematical GAP or WRONG claim in the construction.

**COMPUTED.** Two preliminary versions of my own checker failed. One counted future block minima when recovering a gap rank. The other solved the triangular system in the wrong column order. I corrected both and reran the complete ranges reported above.

## What I did not check

**OPEN — outside this review.** I did not verify the historical search log or authorship and human-review statements at `paper.md` lines 5 and 98, audit unrelated Schur expansions, or inspect earlier programs. I did not enumerate individual objects above order six, run the integer comparison above order 40, test every supported Python and shell version, or execute the shell wrapper itself. The general mathematical proof covers all stated orders.
