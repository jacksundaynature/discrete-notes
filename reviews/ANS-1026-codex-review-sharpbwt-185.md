# Referee report on Report 185, frozen revision 2

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier draft of [AMR-2026-185](../papers/sharp-ternary-bwt-images/paper.md), with the weaker exponent n/3, which it calls frozen revision 2; the line numbers refer to it. The changes for the present exponent are the subject of [ANS-1031](ANS-1031-codex-confirm-sharpbwt-185r4.md). The programs of the reviewer are not included. In this copy every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `273dd619f4dfd93ca120f01df5dc0988d9e8adca2cebba61230f0ebdf667ca95`.

**Verdict — CORRECT, PROVED.** The paper proves
\[
\liminf_{\substack{n\to\infty\\n\equiv0,3\pmod4}}
\frac{\log_2 S_3(n)}n\ge\frac13.
\]
The earlier claim in ANS-1017 of a common rate \(\sqrt2\) remains withdrawn. Its unproved connectivity step is unnecessary for this theorem. I withdraw no further claim in this review.

**Version discrepancy.** The `paper.md` in the requested `frozen-r2` folder has SHA-256 prefix `ae668778`. The request gives `5d7ec910`. All eight files passed the folder’s `SHA256SUMS` check. The line numbers below refer to the copy I could verify against that manifest. I could not establish that it is identical to the copy intended by the request’s prefix.

I found two local errors in the wording, at lines 29 and 99. Both have short corrections. Neither affects the theorem.

## 1. Cycle bound and repair

### Lemma 6, lines 65–67 — CORRECT, PROVED

The contraction holds for two positions with the same letter, even when other letters occur between them. If \(i<j\) and \(L_i=L_j=a\), stable ranking gives
\[
\pi(j)-\pi(i)=\#\{r:i<r\le j,\ L_r=a\}.
\]
The \(s\)-th further occurrence of \(a\) is at least \(2s\) places after \(i\). Thus the difference is positive and at most \(\lfloor(j-i)/2\rfloor\).

If two fixed points of \(\pi^\ell\) have the same length-\(\ell\) itinerary, their order is preserved at every step and their distance contracts by a factor of at least two each time. Returning to their original distance is impossible. Hence
\[
|\mathrm{Fix}(\pi^\ell)|\le 3^\ell,\qquad
\#\{\ell\text{-cycles}\}\le 3^\ell/\ell.
\]
Even dropping the divisor \(\ell\) gives the stated bound after summing through \(M\) and charging at least \(M+1\) positions per longer cycle. The choice in line 67 gives \(O(n/\log n)\) uniformly for sufficiently large \(n\). For small \(n\) one can take \(M\ge1\) or simply use \(n\) as the bound.

### Lemma 5, lines 61–63 — CORRECT, PROVED

Neither exchanged occurrence crosses an occurrence of its own letter. The standard permutation therefore changes by right composition with the transposition of the two source positions. Preservation of unequal neighbours outside the triple requires checking the application separately, as done below.

### Lemma 7, lines 69–71 — CORRECT, PROVED

Keep **all** pair edges in the undirected graph throughout the repair. For a pair \(p,q\) with current images \(u,v\), the edges
\[
\{p,q\},\{p,u\},\{q,v\}
\]
connect the same vertices as \(\{p,q\},\{p,v\},\{q,u\}\). This remains true if some of the four vertices coincide. Consequently every intermediate graph is connected.

The disjointness and middle-position hypotheses let each active triple retain its three distinct letters in any order of execution or reversal. The occurrence-rank argument of Lemma 5 works locally even if an intermediate word in the abstract lemma acquires an equal neighbour elsewhere.

Whenever there are several cycles, connectivity supplies a pair crossing two cycles. Undoing it joins those cycles by swapping their outgoing arrows. Its endpoints then stay together because every later operation also merges cycles. Thus a crossing pair is always available among the still-applied exchanges. Exactly \(c-1\) reversals suffice, including zero when \(c=1\).

### Rounds and disjointness, lines 73–77 — CORRECT, PROVED

The actual number of full blocks is
\[
g=\left\lfloor\frac{N-1}{k}\right\rfloor+
  \left\lfloor\frac N k\right\rfloor.
\]
One scheduled move per block gives disjoint endpoints. The intervening positions are fixed separators outside the lists. In I every movable letter is in \(\{1,2\}\) and its separator is \(0\). In III the corresponding sets are \(\{0,1\}\) and \(\{2\}\). The exterior neighbours at the ends of the lists are also safe, including the \(1\) immediately before the first \(2\) of III. The middle slots stay fixed. These invariants preserve adjacency, content and the mismatch count through every intermediate exchange.

For the \(k^2\) bound, label equal letters in their original order and match them in order to the target. Only unlike pairs can be inverted, and there are \(k^2\) such pairs. Adjacent inversion removal gives the required schedule.

In round \(\rho\), take \(Q_\rho\) to consist precisely of scheduled pairs with unequal letters **in \(W_{\rho-1}\)**. Equal-letter steps act as the identity on this word. Lemma 6 applies to the word after the active exchanges, and Lemma 7 starts from the single cycle of \(W_{\rho-1}\). It therefore undoes exactly the current cycle count minus one, using only \(Q_\rho\). This proves the induction through the last round. Positions may be reused in later rounds.

### Distinctness and exponent, lines 75–87 — CORRECT, PROVED

The scheduled permutation of positions acts on both trajectories, including where it happens to exchange equal letters in one of them. Writing \(u_\rho\) for the number undone,
\[
d_H(W_\rho,T_\rho)\le d_H(W_{\rho-1},T_{\rho-1})+2u_\rho.
\]
For fixed \(k\) the total distance is at most \(2k^2c(n)=o(n)\). Every target is a distinct word because its blocks occupy fixed disjoint positions. Several targets can produce the same repaired word. For any fixed output the set of differing coordinates determines the target uniquely, since each of the \(2t\) outer coordinates has a prescribed binary alphabet. The fibre size is therefore at most
\[
\sum_{j\le \lfloor d\rfloor}\binom{2t}{j}=2^{o(n)}.
\]
Indeed \(2t=\Theta(n)\), and the binary entropy bound applies with \(d/(2t)\to0\). Choosing one repair history per target suffices.

Since \(N=m/3-O(1)\), dividing the logarithm by \(4m\) gives
\[
\liminf_{m\to\infty}\frac{\log_2 S_3(4m)}{4m}
\ge \frac{2k-\log_2(2k+1)}{6k}.
\]
Taking \(k\to\infty\) **after** the liminf gives \(1/3\). The order of limits matters because the repair radius depends on \(k\).

## 2. Deletion and the seed family

### Section 5, line 91 — CORRECT, PROVED

The protected first pair gives \(A_1\ne A_2\). The deleted zero is the first zero, so \(\pi(2)=1\). In the new word old source \(1\) retains index \(1\), old sources \(i\ge3\) move to \(i-1\), and every surviving target \(j\ge2\) moves to \(j-1\). Thus the old arrow into \(2\) now leads to the vertex represented by \(1\), whose outgoing arrow is the old one from \(1\) with reindexed target. This contracts \(2\to1\) in the single cycle.

For the mismatch count, \(F_1=F_2=0\). The new first comparison is \(L_1\) against \(F_2\), with the same result as before. All later comparisons align with the old ones starting at position \(3\). The lost comparison was a match. Hence \(2m\) mismatches remain, and inserting \(0\) at position two recovers the even word uniquely. The lower bound transfers to \(4m-1\). This agrees with [Kumallagov, §3.3](https://arxiv.org/pdf/2606.01267v2).

### Definitions and family, lines 17–33 — CORRECT, PROVED, with one WRONG sentence fragment

The single-cycle and run tests agree with [Kumallagov, §2.1](https://arxiv.org/pdf/2606.01267v2). The content is \((t+b+N,4b,t+b+N)=(2t,4b,2t)\). The three blocks have \(t,2b,t\) matches. The only possible equal neighbours are the two central slots.

**WRONG literally, line 29.** “In each block exactly every other position has \(L_i=F_i\)” fails across the centre of II. For \(b=1,z=02\), block II is \(1021\) against \(1111\), with matches at positions \(1,4\). Replace the quoted words by “In each block exactly half the positions have \(L_i=F_i\).” The rest of the argument uses only this count.

All non-slot ranks are fixed because each outer occurrence sees either all or none of the slot occurrences of its letter, and the slots contain no \(1\). One reverse-complement filling establishes equivariance on the fixed arrows for every filling.

### Lemma 1, lines 35–41 — CORRECT, PROVED

Each odd number in \([1,2t]\) has exactly one power-of-two multiple in \((t,2t]\), proving the bijection for \(H\). In II the local map \(b+k\) moves strictly toward the centre within the same half until a slot is reached. In I, halving even coordinates reaches the odd coordinate indexed by \(H\). The \(j\)-th exceptional entry jumps to the reflected coordinate \(2t+1-j\), so the next outer index is \(f(a_j)\) on the opposite side. Reflection justifies repeating the argument on alternating sides. An acyclic partial map on this finite set must leave its domain.

The converse used in the control also follows. An \(f\)-cycle lifts by switching sides at each step. After one traversal for even cycle length, or two for odd length, the path returns to the original outer position without visiting a slot. Any filling therefore leaves a cycle disjoint from the slots.

### Lemmas 2 and 3, lines 45–49 — CORRECT, PROVED

Lemma 2 is the needed part of [Kumallagov, Lemma 3.1](https://arxiv.org/pdf/2606.01267v2). The unused zero targets are \(t+1,\ldots,t+b\). The unused two targets start at \(n-2t+N+1=n-t-b+1\) and end at \(n-t\). They are exactly the indegree-zero vertices after erasing slot arrows. The remaining partial permutation has no cycle, so its paths pair those starts bijectively with the slots. Reflection reverses both orders. The first-return permutation therefore realizes the stated shuffle, and the two central positions take entries from opposite lists. Every full cycle meets the slots, which makes the single-cycle inference valid.

### Lemmas 4 and \(4'\), lines 51–57 — CORRECT, PROVED

The old path from \(h_j\) has one first exit \(e\) from the old domain. A new cycle must use the new arrow and is possible exactly when its tail is \(e\). For the gap encoding, every prefix satisfies \(a_j\le \sum_{i\le j}g_i+j\le t\), and the allowed ranks can be recovered successively. The partial sums of the positive \(g_i\) form an \(N\)-subset of \([t-N]\). The empty case contributes one.

In Lemma \(4'\) each prescribed pair offers two fresh positions in increasing order, at most one forbidden. The \(N\) pairs and \(2e\) trailing ones give \(N+2e=h+e=b\) ones and \(2N+2e=2h=t\) entries. This supplies the sharp seed needed for every sufficiently large \(m\).

### Explicit bound, line 97 — CORRECT, PROVED

Different \(b\)'s give different contents, and \(A\) is readable from I. The sum counts compositions into parts \(2,3\) by the number \(b\) of parts and \(m-2b\) parts of size \(3\). For the odd bound, force the first \(2\) of \(A\) to be at one of positions \(1,2\) avoiding the forbidden choice. For the remaining \(N-1\) positions use the gap argument starting after position \(2\). This gives at least \(\binom{b-1}{N-1}\) choices for \(N\ge1\), summing to \(P_{m-3}\). The positive root \(\lambda\) of \(\lambda^3=\lambda+1\) gives \((\log_2\lambda)/4\approx0.1014213\) per letter. The printed \(0.101\) is rounded.

## 3. Computational audit

**COMPUTED.** Both Python programs reproduced their saved outputs exactly. I compiled `s3.c` in the working folder and ran both modes. The complete fast output agreed with every saved numerical row for \(1\le n\le42\), and brute force agreed with fast for \(1\le n\le18\).

| Item | Verdict and scope |
|---|---|
| `check_rounds.py`, lines 37–97, paper line 99 | **CORRECT.** Six sampled lengths \(72,244,728,2400,7204,24000\). The unrepaired cycle counts were \(2,4,6,10,7,8\). At \(24000\) the maximum before repair was \(9\), with \(64\) reversals and final distance \(120\). The program also checks deletion. |
| `check_rounds.py`, lines 99–117 | **CORRECT** for the fixed-point estimate of Lemma 6. It tests \(1\le\ell\le8\) on 400 random words of lengths \(20\)–\(399\). The largest fixed-point count seen was \(20\). The constant word has 50 fixed points. The comment names Lemma 2 in place of Lemma 6. |
| `check_family.py`, lines 103–133 | **CORRECT** for the positive construction over \(2\le m\le16\). The odd test uses the additional condition \(A_1\ne A_2\) with \(t\ge2\). At \(m=16\) the counts were \(695\) and \(344\). |
| `check_family.py`, lines 116–121, paper line 99 | **GAP in reporting the control range.** The phrase “checks as a control that no filling gives a single cycle when \(f\) has a cycle” omits `if b <= 4 and t <= 12`. The supplied run checks 63,046 fillings. Add those two restrictions to the description of the program. The general exclusion is proved above. |
| `s3.c`, lines 9–45, paper line 99 | **CORRECT.** Stable occurrence counters give a permutation, so the orbit length from zero suffices. The global match tests are necessary. By [Theorem 2.1 of the source](https://arxiv.org/pdf/2606.01267v2), a sharp single cycle for \(n>1\) has exactly \(n\bmod2\) odd multiplicities and \(\lfloor m_a/2\rfloor\) matches per block. The fast upper allowance in an odd block is harmless. At \(n=1\) the mismatch test gives zero. The last four counts are \(270550,27079,539202,50264\). |

I also ran independent checks from the definitions.

- **Direct BWT enumeration.** For \(1\le n\le14\), I generated primitive necklaces by least representatives, counted circular changes and sorted the rotations explicitly. The counts were \(0,0,0,3,2,0,4,3,4,2,18,12,28,4\), agreeing with the table.
- **Cycles and repairs.** For all 24,573 ternary words with unequal neighbours of lengths \(1\) through \(13\), I used the inverse permutation obtained by stable sorting of indices. The fixed-point inequality held for powers \(1\) through \(8\). For single-cycle words through length \(11\), I tested 3,474 word and disjoint-exchange-set combinations including empty sets. Greedily reversing crossing pairs always restored one cycle in exactly the predicted number of steps.
- **Family control.** For \(2\le m\le16\) I compared cycles of the partial map with slot-avoiding cycles found from the full sorted-index permutation. The classifications agreed. Exhausting all balanced fillings of the cyclic cases over that whole range gave **322,866** words, all with more than one cycle.
- **Collisions.** For \(k=2\) and \(n=48,64,80\), I chose one sharp paired seed per length and enumerated all \(6^3=216\) targets per seed. With shortest local schedules and the rightmost available crossing pair undone first, I obtained respectively \(7,11,15\) distinct repaired words. Deletion preserved those counts. All rounds passed sharpness and distance checks. This illustrates why the fibre bound at lines 79–81 is necessary.

## 4. Scope and earlier work

**CORRECT, lines 5, 9–19 and 95.** The proved lower bound covers one even and one odd residue class. It leaves the other two classes, the existence and equality of the full parity limits, and the polynomial-cost question unresolved. Even on the covered classes the exponent gap to the upper bound is \(1/6\). The numerical suggestion at line 99 is **HEURISTIC**. [Kumallagov, §§3.7 and 7](https://arxiv.org/pdf/2606.01267v2)

The conditional observation at line 95 is **CORRECT** with a precise interpretation of short-block balance. For example, bounded-length balanced binary pieces covering all but \(o(n)\) list positions suffice, with the exceptional boundaries protected. Group the pieces into larger fixed-size balanced blocks, discarding a bounded remainder per uninterrupted segment. On the two sides of the central pair, keep that pair fixed. This permits the same argument on \(n/2-o(n)\) positions. The source’s global balance condition alone does not give this local hypothesis. Also, local balance of \(z\) does not follow from reflected opposite choices. The literal family of Section 2 has length \(4m\), so a claim for every length would require suitable block forms at the other lengths as well.

**CORRECT, lines 103–110, for the source bounds and attribution.** The result does not follow immediately from the cited estimates. The source already supplies the outer halving rule, the reflected shuffle and the deletion. Its counting argument in §3.6 counts shuffle choices with very few exceptional outer entries. Here the independent choice avoiding one forbidden position per pair supplies linearly many outer entries of both kinds. The uniform cycle bound and repeated repairs then permit independent variation of both outer lists with subexponential loss. The existence theorem of Fici, Gabory, Romana and Sciortino addresses total unclustering at each length. [Kumallagov, Theorem 1.1 and §§3.2–3.7](https://arxiv.org/pdf/2606.01267v2) · [Fici et al., CPM 2026, Theorem 27](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.CPM.2026.13)

**Search scope, lines 103–105.** On 2026-12-26 JST I made one plain web search for `"Burrows–Wheeler" "sharp" ternary totally unclustered images growth rate S3 Kumallagov single cycle lower bound -site:mathoverflow.net`. The results included versions of the source and related existence work. I found no earlier result in those results giving the claimed exponent or settling the common-rate question. The supplied search log contains the He record and a description excerpt. Direct access to the Zenodo record and DataCite endpoint failed, so I could not independently verify the full description or availability history. The authors’ search history at line 105 is their own account. I make no novelty claim. [Source, version 2](https://arxiv.org/pdf/2606.01267v2) · [He record](https://doi.org/10.5281/zenodo.25145327)
