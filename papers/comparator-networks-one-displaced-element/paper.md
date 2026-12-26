# The minimum size of comparator networks that repair one displaced element

2026-12-26 (version 2). Version 2 adds a Lean proof of the Theorem and the Corollary (`lean/`, Section 8) and an earlier source for the network with $`2n-3`$ comparators (Section 6). The statements and the proofs are those of version 1.

> **Status.** AMR-2026-083. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed a working note with the same results ([ANS-712](../../reviews/ANS-712-codex-correction-networks.md)). It found the theorem and its proof correct, and asked for a correction of a search program, a correction of a sentence about the literature, and one more reference. These changes were made afterwards. Codex then audited version 1 of this report, which contains them, and asked for no correction ([ANS-737](../../reviews/ANS-737-codex-audit-published.md)). The changes of the text in version 2 were not reviewed again. Since version 2 the Theorem and the Corollary are also proved in Lean 4 (folder `lean`, Section 8), for permutations of finitely many wires, with standard comparators and with comparators in either direction. Codex compared the definitions and the final statements in Lean with the text and found them adequate ([ANS-756](../../reviews/ANS-756-codex-083-lean.md)); it did not compile the file. Not in Lean are sequences with ties or with other ordered values, the remark on 1-correction networks, the depth, the computations and the statements about the literature. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed. The network with $`2n-3`$ comparators and its repair property are in a report of Yao and Yao of 1979 (Section 6). **We could not read the full papers of Schimmler and Starke (1989) and of Stachowiak (2000, 2003) on correction networks. They may contain a part of the theorem, in particular the value 2n − 3** (Section 6).

## Abstract

Take a sorted sequence of n elements and move one element by at most d places. How many comparators does a network need that sorts every sequence obtained in this way? We show that the minimum is n − 1 for d = 1, n − 1 + ⌊(n − 1)/2⌋ for d = 2, and 2n − 3 for every d ≥ 3. The cost therefore stops growing at d = 3: repairing a displacement by at most three places is as expensive as repairing an arbitrary one. The same values hold if two elements at distance at most d are exchanged instead. The upper bound 2n − 3 is a pair of sweeps of the bubble sort type, which Yao and Yao used in 1979. The lower bound is a counting argument about the comparators between neighbouring wires that occur only once.

## 1 Definitions and result

The wires are $`1,\dots,n`$ and the values are $`1,\dots,n`$, with $`n\ge2`$. A *comparator* $`(a,b)`$ with $`a\lt b`$ puts the smaller of the two values on wire $`a`$ and the larger one on wire $`b`$. A *network* is a finite sequence of comparators; its *size* is their number. It *sorts* an input if the output has value $`i`$ on wire $`i`$ for all $`i`$.

Let $`1\le d\le n-1`$.

- $`D(n,d)`$ consists of the identity and all permutations obtained from it by taking out one element and inserting it again at most $`d`$ places away.
- $`T(n,d)`$ consists of the identity and all transpositions $`(i\;j)`$ with $`|i-j|\le d`$.

**Theorem.** The least size $`f(n,d)`$ of a network that sorts every member of $`D(n,d)`$ is

```math
f(n,1)=n-1,\qquad f(n,2)=n-1+\Big\lfloor\frac{n-1}2\Big\rfloor,\qquad f(n,d)=2n-3\quad(d\ge3).
```

The same values hold for $`T(n,d)`$ and for $`D(n,d)\cup T(n,d)`$. They do not change if comparators that put the larger value on the wire with the smaller number are also allowed.

For $`n=3`$ and $`d=2`$ the second expression is also $`2n-3`$. In the literature, a network that sorts every sequence obtained from a sorted one by changing the value of one element is called a 1-correction network. Up to ties, these are the inputs in $`D(n,n-1)`$; so for $`n\ge3`$ the least size of a 1-correction network is $`2n-3`$. This remark is not in Lean.

**Corollary.** Let $`n\ge4`$. Every class of permutations that contains $`D(n,3)`$ or $`T(n,3)`$ needs at least $`2n-3`$ comparators. For fixed $`d\ge3`$ this applies to the class of all permutations $`p`$ with $`|p(i)-i|\le d`$ for all $`i`$.

## 2 Reductions

**Words.** Comparators commute with monotone maps. Hence a network sorts a permutation if and only if it sorts all its images under the threshold maps $`v\mapsto[v\ge t]`$, which are words over $`\lbrace0,1\rbrace`$. For $`x\ge1`$ and $`1\le l\le d`$ with $`x+l\le n`$ let

```math
R(x,l)=0^{x-1}\,1\,0^{l}\,1^{n-x-l},\qquad L(x,l)=0^{x-1}\,1^{l}\,0\,1^{n-x-l}.
```

In $`R(x,l)`$ a 1 on wire $`x`$ must reach wire $`x+l`$; in $`L(x,l)`$ a 0 on wire $`x+l`$ must reach wire $`x`$. The images of $`D(n,d)`$ that are not sorted are exactly these words. The transposition $`(x\;\;x+l)`$ has the images $`R(x,l)`$ and $`L(x,l)`$, for the thresholds $`x+l`$ and $`x+1`$. So a network that sorts $`D(n,d)`$ or $`T(n,d)`$ sorts all these words.

**Paths.** While a network works on $`R(x,l)`$, let the misplaced 1 be on wire $`c`$, where $`x\le c\lt x+l`$. The wires before $`c`$ and those in $`(c,x+l]`$ carry 0, and the wires after $`x+l`$ carry 1. So a comparator changes the word if and only if it is $`(c,y)`$ with $`c\lt y\le x+l`$, and then the 1 moves to $`y`$. Hence the 1 only moves to the right, and only comparators with both ends in $`[x,x+l]`$ matter. In the same way, the misplaced 0 of $`L(x,l)`$ only moves to the left, by comparators with both ends in $`[x,x+l]`$.

**Reversed comparators.** Suppose that some comparators put the larger value on the wire with the smaller number. Go through the network and keep a labelling of the wires, at first the identity. Replace each comparator by the standard comparator between the current labels of its wires; if it puts its minimum on the wire with the larger label, exchange the two labels afterwards. This gives a standard network of the same size whose output is that of the old network up to a fixed permutation of the wires. The identity belongs to our classes, and every standard network leaves it unchanged. As the old network sorts it too, the fixed permutation is trivial. So the lower bound for standard networks holds for these networks as well.

## 3 The lower bound

Write $`a_k=(k,k+1)`$ for $`1\le k\le n-1`$ and call these comparators *edges*. All other comparators are *long*. Let a network sort all words $`R(x,l)`$ and $`L(x,l)`$ with $`l\le d`$.

Every edge occurs in it, since only $`a_k`$ changes $`R(k,1)`$. This proves the bound $`n-1`$ for $`d=1`$.

Let $`k_1\lt\dots\lt k_s`$ be the indices of the edges that occur exactly once, the *single* edges. If $`s=0`$, the size is at least $`2n-2`$, and we are done. Let $`s\ge1`$. For two consecutive single edges $`a_i,a_j`$ with $`i\lt j`$, the *window* is the set of wires $`[i,j+1]`$, and its *gap* is $`j-i`$.

**Lemma.** Let $`d\ge3`$. For every window, there is a long comparator with both ends in the window, or some edge $`a_k`$ with $`i\lt k\lt j`$ occurs at least three times.

*Proof.* Suppose that this fails for a window. Then every $`a_k`$ with $`i\lt k\lt j`$ occurs exactly twice, say at the times $`e_k\lt f_k`$. Let $`t`$ and $`u`$ be the times of $`a_i`$ and $`a_j`$. By Section 2, a word $`R(x,l)`$ or $`L(x,l)`$ with $`[x,x+l]`$ in the window is repaired by edges only. So $`R(x,l)`$ requires occurrences of $`a_x,a_{x+1},\dots,a_{x+l-1}`$ in this order in time, and $`L(x,l)`$ requires occurrences of the same edges in the opposite order.

*Gap 1 or 2.* With $`l=2`$ or $`l=3`$, respectively, $`R(i,l)`$ gives $`t\lt u`$ and $`L(i,l)`$ gives $`u\lt t`$, a contradiction.

*Gap at least 3.* By $`R(i,3)`$ there are occurrences of $`a_{i+1}`$ and $`a_{i+2}`$, in this order, after $`t`$. By $`L(i,3)`$ there are occurrences of $`a_{i+2}`$ and $`a_{i+1}`$, in this order, before $`t`$. Since both edges occur twice,

```math
e_{i+2}\lt e_{i+1}\lt t\lt f_{i+1}\lt f_{i+2}.
```

We say that $`k`$ is nested in $`k+1`$ if $`e_{k+1}\lt e_k`$ and $`f_k\lt f_{k+1}`$. So $`i+1`$ is nested in $`i+2`$. Suppose that $`k`$ is nested in $`k+1`$ and $`k+2\lt j`$. By $`R(k,3)`$ some occurrence of $`a_{k+1}`$ comes after one of $`a_k`$ and before one of $`a_{k+2}`$. It is not the first one, because $`e_{k+1}\lt e_k`$; so it is the second one, and $`f_{k+1}\lt f_{k+2}`$. By $`L(k,3)`$ some occurrence of $`a_{k+1}`$ comes before one of $`a_k`$ and after one of $`a_{k+2}`$. It is not the second one, because $`f_k\lt f_{k+1}`$; so it is the first one, and $`e_{k+2}\lt e_{k+1}`$. Thus $`k+1`$ is nested in $`k+2`$. By induction, $`j-2`$ is nested in $`j-1`$.

On the other hand, $`R(j-2,3)`$ and $`L(j-2,3)`$ give at the right end of the window, in the same way as above,

```math
e_{j-2}\lt e_{j-1}\lt u\lt f_{j-1}\lt f_{j-2},
```

which contradicts this. ∎

**Count for d ≥ 3.** There are $`n-1`$ first occurrences of edges and $`n-1-s`$ second occurrences of edges that are not single. In addition, the Lemma gives one comparator for each of the $`s-1`$ windows: a long comparator, or a third occurrence of an edge. These are different for different windows. Indeed, two windows have at most two wires in common, and these are neighbours, so a long comparator has both ends in at most one window; and an edge $`a_k`$ satisfies $`i\lt k\lt j`$ for at most one window. The size is therefore at least

```math
(n-1)+(n-1-s)+(s-1)=2n-3.
```

**Count for d = 2.** The proof for gap 1 uses only $`l=2`$, so every window with gap 1 contains a long comparator. Let $`G`$ be the number of windows with gap at least 2. The gaps add up to $`k_s-k_1\le n-2`$, so $`G\le\lfloor(n-2)/2\rfloor`$. The size is at least

```math
(n-1)+(n-1-s)+(s-1-G)=2n-3-G\ge n-1+\Big\lfloor\frac{n-1}2\Big\rfloor .
```

## 4 Networks of these sizes

**d = 1.** Every input that is not sorted is an exchange of two neighbours. All edges, in any order, sort it.

**d = 2.** Let $`E`$ be the sequence of all $`a_k`$ with $`k`$ even and $`O`$ that of all $`a_k`$ with $`k`$ odd. The network $`E,O,E`$ has $`n-1+\lfloor(n-1)/2\rfloor`$ comparators. For $`d=2`$, all images of $`D(n,d)`$ and $`T(n,d)`$ that are not sorted are words $`R(x,l)`$ or $`L(x,l)`$ with $`l\le2`$. If $`l=1`$, one edge is needed, and it is there. If $`l=2`$, the edges $`a_x`$ and $`a_{x+1}`$ are needed, in this order for $`R`$ and in the opposite order for $`L`$. One of the two indices is even and the other one is odd, and $`E,O,E`$ contains both orders.

**d ≥ 3.** The network $`a_1,a_2,\dots,a_{n-1},a_{n-2},\dots,a_1`$ has $`2n-3`$ comparators. An image of $`D(n,d)`$ or $`T(n,d)`$ that is not sorted is a word $`R(x,l)`$ or $`L(x,l)`$, or a word $`0^p1\,0^q1^r0\,1^s`$. The first sweep $`a_1,\dots,a_{n-1}`$ removes the first 1 of a word and appends a 1 at the end. The result is sorted or is a word $`L(x,l)`$ whose misplaced 0 is on a wire before $`n`$. The second sweep $`a_{n-2},\dots,a_1`$ takes this 0 to its place.

This network is the network θ of Yao and Yao [YY79]; see Section 6.

This proves the Theorem. The Corollary follows, since all members of $`D(n,3)`$ and $`T(n,3)`$ satisfy $`|p(i)-i|\le3`$. ∎

## 5 Computations

The theorem does not depend on these checks. `run_checks.sh` runs A to D in the ranges given here.

- **A.** The networks of Section 4 sort $`D(n,d)`$ and $`T(n,d)`$ for all $`n\le20`$ and all $`d`$. Controls: if any one comparator is left out, the network no longer sorts $`D(n,d)`$ (4498 cases); the networks for $`d=1`$ and $`d=2`$ do not sort $`D(n,d+1)`$ for $`4\le n\le20`$.
- **B.** An exhaustive search over networks, which works with permutations, finds no network of size $`f(n,d)-1`$ for $`2\le n\le6`$, all $`d`$ and both classes. Control: for $`n\le5`$ the same search finds networks of size $`f(n,d)`$.
- **C.** The conclusion of the Lemma holds in 1868 random networks for $`D(n,3)`$ with $`4\le n\le8`$, from which no comparator can be left out. Control: it fails, as it must, in networks of Section 4 for $`d=2`$.
- **D.** A second search program, which works with words and shares no code with the first one, finds the values of the Theorem for $`3\le n\le7`$, all $`d`$ and both classes. We also ran it for $`n=8`$, with the same result; this is not part of `run_checks.sh`.

The reviewer wrote separate programs. They confirm the values for $`2\le n\le6`$ and both classes, and the networks of Section 4 for $`n\le30`$; with reversed comparators allowed, they confirm the values for $`n\le4`$. They also confirm by enumeration the contradiction in the proof of the Lemma for gaps up to 6 (ANS-712, Section 1).

## 6 Related work

- Yao and Yao studied networks that sort although some comparators are faulty, in a technical report of 1979 [YY79] and in a journal paper of 1985 [YY]. Section 3 of the report (pp. 5–9) uses exactly the network of Section 4 for $`d\ge3`$, called θ there (p. 6 and Figure 5). It states that θ carries out the swap if a 0-1 vector differs from its sorted version by a transposition (p. 8), and Lemma 5 proves that θ reduces the Hamming distance of an unsorted 0-1 vector to its sorted version by at least 2. All unsorted words in the last part of Section 4 differ from their sorted versions in exactly two places, so the upper bound $`2n-3`$ of the Theorem follows from this lemma by the reduction of Section 2. The report uses θ to show that $`k(2n-3)`$ additional comparators suffice to tolerate $`k`$ faulty ones. We did not find in it a bounded displacement, or a statement that a network with this repair property needs $`2n-3`$ comparators. We read pp. 6–9 of a scan and the rest only in the machine-made text of the scan, which has errors. We have not seen the text of the journal paper.
- Schimmler and Starke [SS] introduced a correction network for single faults, which is asymptotically optimal according to the abstract. It is not the network of Section 4: it has depth $`2\lceil\log_2n\rceil-1`$ according to [K], while the network of Section 4 has depth $`2n-3`$. According to the introduction of [S1], as reported by the reviewer, it has about $`3.5n`$ comparators. **We have not seen the full text and cannot exclude that it contains the exact minimum size.**
- Kik [K] defines $`k`$-correction networks and constructs networks of small depth. We searched the extracted text of this thesis, in which some letters were lost, for statements about the number of comparators, and did not find a minimum size. We did not read it in full.
- Stachowiak [S1, S2] determined the leading term of the depth, about $`1.44\log_2n`$ for a fixed number of disturbed elements. The number of comparators in [S1] is optimal up to a constant factor. **We have not seen the full texts**; the reviewer saw parts of them.

On 2026-12-26 we searched the web, arXiv and DataCite (which covers Zenodo) for minimum sizes of correction networks, for the number $`2n-3`$, for bounded displacement, and for networks for nearly sorted inputs. We did not find the theorem. The reviewer made separate searches with the same outcome (ANS-712, ANS-736). Neither search was exhaustive.

## 7 What is not shown

- *Size and depth together.* The network of Section 4 for $`d\ge3`$ has depth $`2n-3`$. We do not determine the least size of networks of depth $`O(\log n)`$.
- *More than one displaced element.* We do not treat it, and for the class of all permutations with $`|p(i)-i|\le d`$ we only have the lower bound of the Corollary.
- *In Lean.* See the end of Section 8.

## 8 The Lean proof (version 2)

The file `lean/Comparators.lean` contains a proof of the Theorem and the Corollary in Lean 4 with Mathlib, without `sorry` and with the standard axioms only (`propext`, `Classical.choice`, `Quot.sound`). `lean/README.md` has the definitions, the versions and how to check the file.

- `main_theorem`: for $`n\ge2`$ and $`d\ge1`$ the values of the Theorem are the least sizes of networks of standard comparators, for $`D(n,d)`$, for $`T(n,d)`$ and for their union. `main_theorem_any_direction` is the same with comparators in either direction.
- `corollary_class` and `corollary_bounded` are the two sentences of the Corollary, also with comparators in either direction.

Wires and values are numbered from 0. An input is a function on all natural numbers that is the identity from $`n`$ on. The assumptions $`d\le n-1`$ and, in the Corollary, $`n\ge4`$ are not needed in Lean.

*Differences from the text.* The lower bounds follow the permutations themselves instead of the words $`R(x,l)`$ and $`L(x,l)`$; the threshold maps are used to pass from $`T(n,d)`$ to $`D(n,d)`$. For $`d\ge3`$ the comparators are counted by induction over the single edges instead of one comparator for each window. For $`d=2`$ the lower bound counts blocks of three consecutive wires.

*Review.* The first part of the file is by Codex ([ANS-736](../../reviews/ANS-736-codex-lean-comparators.md)): the upper bounds, the lower bounds for $`d\le2`$, the threshold argument and the nesting argument of the Lemma. Claude added the rest: the lower bound for $`d\ge3`$, the reversed comparators and the Corollary. A second report of Codex, [ANS-756](../../reviews/ANS-756-codex-083-lean.md), compared the definitions, the two forms of the Theorem and the two parts of the Corollary with the text and found them adequate. It asked for two changes of this text, the description of what is in Lean and the credit to [YY79], which are made. The reviewer did not compile the file; it was compiled several times by Claude. The changes of the text in version 2 were not reviewed again.

*Not in Lean:*

- sequences with ties or with values in another ordered set, and the remark of Section 1 on 1-correction networks;
- the depth of networks (Sections 6 and 7);
- the computations of Section 5;
- the statements about the literature and the searches (Section 6).

## 9 Provenance

- The question, the theorem, the proof, the programs and this text: Claude.
- The Lean proof: Codex and Claude (Section 8).
- The reference [YY79]: Codex (ANS-736, ANS-756); we checked it as described in Section 6.
- The correction of the search program for $`T(n,d)`$, the distinction between the networks of [SS] and of Section 4, the reference [YY], the figure $`3.5n`$, and the labelling argument in Section 2 in the form given here: Codex (ANS-712).

## References

- [K] M. Kik, *Efficient comparator networks*, PhD thesis, University of Wrocław, 2000, <https://cs.pwr.edu.pl/kik/papers.ps/praca.pdf>.
- [S1] G. Stachowiak, Fibonacci correction networks, in: *Algorithm Theory – SWAT 2000*, LNCS 1851, 535–548, <https://doi.org/10.1007/3-540-44985-X_45>. Full text not seen by us.
- [S2] G. Stachowiak, Lower bounds on correction networks, in: *Algorithms and Computation – ISAAC 2003*, LNCS 2906, 221–229, <https://doi.org/10.1007/978-3-540-24587-2_24>. Full text not seen by us.
- [SS] M. Schimmler, C. Starke, A correction network for N-sorters, *SIAM Journal on Computing* 18(6) (1989), 1179–1187, <https://doi.org/10.1137/0218078>. Full text not seen by us.
- [YY] A. C. Yao, F. F. Yao, On fault-tolerant networks for sorting, *SIAM Journal on Computing* 14(1) (1985), 120–128, <https://doi.org/10.1137/0214009>. Full text not seen by us.
- [YY79] A. C. Yao, F. F. Yao, *On fault-tolerant networks for sorting*, Report STAN-CS-79-721, Computer Science Department, Stanford University, February 1979, [scan](https://ftpmirror.your.org/pub/misc/bitsavers/pdf/stanford/Stanford_CS_TR_Collection_2025-12-12/OCR/CS-TR-79-721-ocr.pdf).

## Changes

- 2026-12-26 (correction, no new version), after an audit by OpenAI Codex ([ANS-797](../../reviews/ANS-797-codex-audit-075.md)): the checks in `programs/verify.py` are assertions, which Python skips with the option `-O` or with the variable PYTHONOPTIMIZE; the command then reported success without the exhaustive search. Now `run_checks.sh` removes this variable and `verify.py` stops if assertions are off. The output is the same as before. No theorem or proof changed.
- 2026-12-26 (version 2): a Lean proof of the Theorem and the Corollary (`lean/`, Section 8); the credit to [YY79] for the network with $`2n-3`$ comparators (Sections 4 and 6, the status and the abstract); the former Section 8 is Section 9. The statements, the proofs, the programs and the output are unchanged. The changes of the text were not reviewed again.
- 2026-12-26 (version 1): first version.
