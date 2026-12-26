# Confirmation review of Report 185, frozen revision 4

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a later draft of [AMR-2026-185](../papers/sharp-ternary-bwt-images/paper.md), which it calls frozen revision 4; the line numbers refer to it. The false remark and the two points of wording that it names were corrected afterwards, and a sentence on citing papers was updated; this was not reviewed again. The programs of the reviewer are not included. In this copy every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `f2a6e5c935aebb3dc0a5ca3faf015e9f9d91cabb850ce87dd6a9e9756ef4a126`.

**Verdict — CORRECT, PROVED for the theorem.** The argument gives
\[
S_3(4m),\ S_3(4m-1)\ \ge\ \varphi^{\,2m-o(m)},
\qquad
\liminf_{\substack{n\to\infty\\n\equiv0,3\pmod4}}
\frac{\log_2 S_3(n)}n\ge \frac12\log_2\varphi.
\]
I withdraw no further claim. The earlier withdrawal of the unconditional common rate \(\sqrt2\) stands.

**WRONG in one local assertion, line 85.** The chosen Fibonacci summand need not be the largest. Its stated exponential size is correct by Stirling’s formula. Deleting “the largest term of the sum” and giving the calculation below repairs the text without changing the theorem.

I compared frozen revisions 2 and 4. All eight files in the revision 4 manifest passed SHA-256 verification. The manifest and paper have the requested prefixes `94efdb5a` and `966a8765`. Paper line numbers below refer to frozen revision 4.

## 1. The correction argument

### Lemma 4, lines 51–55 — CORRECT, PROVED

The extension \(F\) is defined everywhere because \(1\le \rho(x)\le t\). Its restriction to the positions carrying \(2\) is \(f\). Thus the cycles of \(f\) are exactly the cycles of \(F\) supported entirely on those positions.

For \(u_x=2t+1-\rho(x)\) with \(v_2(u_x)=v\),
\[
F(x)=\frac{u_x}{2^{v+1}}+\frac12.
\]
On a common valuation class the distance between images is at most half the original distance, since \(\rho\) increases by zero or one per step. This argument allows coincident images. Two fixed points of \(F^\ell\) with the same valuation itinerary would have their distance reduced by a factor at most \(2^{-\ell}\) and then restored, forcing equality.

Consequently \(\#\mathrm{Fix}(F^\ell)\le w^\ell\). Counting short cycles by their points and long cycles by their minimum size gives
\[
\#\mathrm{cycles}(F)\le 2w^M+\frac{t}{M+1}.
\]
With the paper’s choice of \(M\), \(w^M\le\sqrt t\) and \(M\to\infty\) because \(w=O(\log t)\). The floor in \(e(t)\) is valid by integrality. The small-\(t\) convention covers \(M=0\). The bound is uniform in the word.

### Lemma 5, lines 57–65, events and reserve — CORRECT, PROVED

The edges already written at positions carrying \(2\) form an acyclic partial map by induction. Adding the edge from \(x\) can create a cycle only if the path from its proposed target reaches \(x\), including the self-loop case. The path uses only previously written twos up to that last point.

At an event, writing \(1\) leaves the count of earlier twos for the next trial unchanged. The pending \(2\) therefore has the same target at \(x+1\), and its path now ends at \(x\), a position carrying \(1\). It cannot close a cycle at \(x+1\).

The reserve argument also covers a hypothetical failure at the last position. Count an attempted event **before** borrowing its \(1\). For any completion of the prefix already written, \(F(x)\) is fixed, and the return path to \(x\) uses only earlier fixed edges. This gives a cycle with maximum \(x\) in the same completed map as all previous event cycles. Distinct maxima distinguish them. Including the attempted event there are at most \(e\), so at most \(e-1\) earlier borrowings have occurred. While the first unread letter is \(2\), ordinary front removals cannot have consumed any of the original trailing reserve still needed behind it. A \(1\) is available. This proves completion without presupposing it.

The prefix \(21\) works when \(H(2t)\ne1\). Otherwise the initial \(1\) leaves \(F(2)=1\), where the path stops, so \(12\) works. Both cases preserve one occurrence of each letter in the first two positions.

### Lemma 5, line 67, preimages and input count — CORRECT, PROVED

Deleting the event positions from the output and the borrowed ones from the input leaves the same ordered subsequence. For fixed \(k\), the deleted output positions and the positions of the reinserted ones in the length-\(t\) input determine that input. The event history requires no additional encoding. Hence the fibre size is at most
\[
\sum_{k=0}^{e}\binom tk^2
\le (e+1)2^{2tH_2(e/t)}=2^{o(t)}
\]
for all sufficiently large \(t\), where \(H_2\) denotes binary entropy.

The prescribed prefix and reserve fit eventually because both letter counts grow linearly and \(e=o(t)\). In fact, writing \((u)_j\) for a falling factorial,
\[
\frac{\binom{t-2-e}{N-1}}{\binom tN}
=\frac{N}{t}\frac{(t-N)_{e+1}}{(t-1)_{e+1}}.
\]
Each factor is bounded below by a positive constant depending only on \(\alpha\) for sufficiently large \(t\). The input loss is \(2^{o(t)}\), as claimed.

The precise scope of “any first block” matters. The cycle bound applies to every word. The count-preserving correction in Lemma 5 uses the stated prefix and reserve. For \(N=\alpha t+O(1)\), one can also start from an arbitrary word of that composition by first moving one of each letter to the prescribed prefix and \(e\) further ones to the end, preserving the order of the other letters. This costs \(O(e+1)\) single-letter relocations. The proof gives no uniform \(o(t)\) bound on the number of **adjacent** swaps needed for those relocations.

## 2. Cycle bound and counting

### Lemma 7, lines 75–77 — CORRECT, PROVED

For \(i<j\) carrying the same letter, the \(s\)-th further occurrence is at distance at least \(2s\) from \(i\). Stable ranking therefore gives
\[
0<\pi(j)-\pi(i)\le\lfloor(j-i)/2\rfloor.
\]
Equal itineraries preserve order and contract distance at every step. Thus \(\#\mathrm{Fix}(\pi^\ell)\le3^\ell\). Summing through \(M\) gives at most \((3^{M+1}-3)/2\) short cycles. The remaining cycles use at least \(M+1\) points each. This proves the displayed bound, with \(c(n)=O(n/\log n)\) for large \(n\). For small \(n\) where the proposed floor is zero, one can take \(c(n)=n\).

### Section 5, line 85, Fibonacci term — WRONG as to maximality, CORRECT and PROVED as to size

The phrase “the largest term of the sum” fails already at \(m=6\). The prescribed \(b=1\) gives \(\binom51=5\), while \(b=2\) gives \(\binom42=6\). At \(m=100\) the prescribed \(b=27\) gives \(74{,}604{,}711{,}829{,}408{,}425{,}056\), smaller than \(75{,}553{,}695{,}443{,}676{,}829{,}680\) at \(b=28\).

A direct replacement for the disputed inference is
\[
\frac bt=\varphi^{-2}+O(m^{-1}),\qquad
\frac Nt=\varphi^{-1}+O(m^{-1}).
\]
Since \(t=N+b\) and \(N+2b=m\), Stirling’s formula gives
\[
\log\binom tN
=N\log(t/N)+b\log(t/b)+O(\log m)
=m\log\varphi+O(\log m).
\]
Also \(N=\varphi^{-1}t+O(1)\), as required by Lemma 5. Thus \(|\mathcal A|\ge\varphi^{m-o(m)}\).

### Section 5, lines 87–95, double counting and repair — CORRECT, PROVED

Fix \(K\) before taking \(m\to\infty\). The vector of block counts has at most \((K+1)^{\lceil t/K\rceil}\) values. In the selected class, the distinct reflected lists \(C(A)\) all belong to the same set of \(T\) admissible lists. Hence \(T\ge|\mathcal A_0|\). Only one seed filling per \(A\) is needed.

For each \(A\), all \(T\) choices of the third list give distinct targets. After the first round the repaired and unrepaired words can differ, so it matters that the schedule names positions. The same coordinate permutation preserves their Hamming distance even when a scheduled exchange acts trivially on one word. Removing equal-letter pairs from the actual repair set is valid. The active pairs in a round are disjoint, their middle letters stay fixed, and the outer separators preserve unequal neighbours and the mismatch count.

Each round adds at most \(2(c(n)-1)\) to the distance. For fixed \(K\), the final radius \(2K^2c(n)\) is \(o(t)\). A binary Hamming ball therefore contains at most \(2^{o(m)}\) targets for each fixed \(A\). The first block recovers \(A\) exactly, so the output sets for different \(A\) are disjoint. This justifies both factors in
\[
S_3(4m)\ge |\mathcal A_0|T\,2^{-o(m)}
\ge |\mathcal A|^2(K+1)^{-2t/K-2}2^{-o(m)}.
\]
No independence of the initial mirrored lists or multiplicity of the middle filling is required.

### Final exponent and deletion, lines 9–13, 19, 95–105 — CORRECT, PROVED

Using \(t\le m\) gives the stated lower bound on the liminf divided by \(m\). Taking \(K\to\infty\) **after** that liminf yields \(2\log_2\varphi\). Division by four gives \(\frac12\log_2\varphi\approx0.347121\) per letter.

For deletion, \(\pi(2)=1\). Removing source \(2\) and target \(1\) identifies old source \(1\) with old target \(2\) in the new indexing, contracting the edge \(2\to1\). The first two sorted letters are both zero, so exactly one match disappears. The preserved prefix makes the new neighbours distinct. Reinsertion at position \(2\) recovers the word. This transfers the entire count to \(4m-1\), giving the claimed exponent on both classes.

## 3. Scope and wording

- **CORRECT, lines 5, 17–19, 109–114.** The common even/odd rate and the polynomial-loss question are explicitly left open. The theorem concerns the two indicated residue classes.
- **CORRECT, CONDITIONAL, line 111.** In the three-list layout, freeze the central two slots and split the middle list there. With alternating pairs, fixed even \(K\) gives balanced full blocks up to bounded boundary losses. Their combined \(n/2-O(K)\) free slots give \(\binom K{K/2}^{\,n/(2K)-O(1)}\) choices for even lengths. The same repair and Hamming-ball count give the conditional exponent on letting \(K\) grow. For deletion one can also freeze the first unequal pair. Existence of the required seeds at all sufficiently large lengths remains unproved.
- **CORRECT, COMPUTED, line 112.** The attribution agrees with ANS-1017, lines 132 and 208–214. I independently reconstructed the lists and merged cycles using the allowed pairs for all **901** half-lengths \(600\le r\le1500\). Every case reached one cycle. The maximum initial cycle count was 18. I checked adjacent inequality, mismatch count and the full orbit at both \(2r\) and \(2r-1\). This finite result leaves the general connectivity question open.
- **CORRECT, line 29.** “Exactly half” fixes the former alternation error. The match counts in I, II and III are \(t,2b,t\), including the phase change in II.
- **CORRECT, line 118.** Both restrictions \(b\le4,\ t\le12\) now appear for the failed-filling control. They agree with `check_family.py`, lines 116–120. The rerun gave 63,046 control fillings and no single cycle.

## 4. Computational verification

**CORRECT, COMPUTED, paper line 118.** I reran `check.py` and `check_family.py` with assertions enabled. I also made independent enumerations and checked the construction with a separate occurrence-counter and full-orbit test.

| Check | Result |
|---|---|
| Lemmas 4–5, `check.py` lines 94–111 | All 65,534 binary words of lengths 1–15 were tried. 55,382 completed and 10,152 exhausted their ones. The maximum was four events. The successful counts for \(0,1,2,3,4\) events were \(35{,}510,15{,}189,3{,}935,616,132\). |
| Reserved inputs, `check_lemma5_exact.py` lines 7–30 | Independently recomputed the maximum cycle count of \(F\) over all words at each \(3\le t\le18\), then used that reserve. All 2,940 admissible inputs completed. At \(t=3\) there were no inputs. The largest fibre was 12 at \(t=15\), and the maximum event count was two. |
| Lemma 7, `check.py` lines 113–134 | All \(3(2^{16}-1)=196{,}605\) words passed. The maximum cycle counts in increasing order of length were \(1,2,3,3,4,4,5,5,6,6,6,6,7,7,8,8\). The constant-word control gave 50 fixed points. |
| Random control, `check.py` lines 207–217 | Reproduced 112 cyclic partial maps \(f\) among 200 shuffled words with \(t=724,\ N=447\). |

The frozen program tests the fixed-point bound for \(1\le\ell\le6\) in Lemma 4 and \(1\le\ell\le8\) in Lemma 7. It tests the latter cycle inequality for \(1\le M\le8\). My independent enumeration also checked the \(F\) fixed-point bound through \(\ell=t\) and the number of points on exact \(\ell\)-cycles of the standard permutation against \(3^\ell\) for every occurring cycle length.

**CORRECT, COMPUTED, lines 118 and `check.py` 143–209.** The construction uses six sampled even lengths. The following results reproduced the archived output.

| \(n\) | \(K\) | Correction events | Rounds | Max cycles before repair | Exchanges undone | Final distance | Unrepaired target cycles |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 80 | 3 | 0 | 2 | 2 | 2 | 4 | 3 |
| 240 | 4 | 2 | 2 | 3 | 2 | 4 | 3 |
| 1,000 | 4 | 0 | 4 | 6 | 9 | 18 | 8 |
| 4,000 | 5 | 0 | 6 | 9 | 20 | 36 | 7 |
| 16,000 | 5 | 1 | 6 | 7 | 22 | 44 | 7 |
| 40,000 | 6 | 0 | 8 | 8 | 39 | 74 | 10 |

The separate sharpness test passed for all six seeds, all 28 round outputs and all six final deletions. For precision, line 118 could say “at six lengths from 80 through 40000.” The samples use rounded \(b\) and a practical reserve starting at \(\max(4,\lfloor t/8\rfloor)\). The asymptotic proof uses the floor and \(e(t)\). The program’s lines 201–202 label the pre-correction count “cycles of F” while filtering to cycles wholly on twos, which counts \(f\). The paper correctly uses \(f\) for the 200-word control.

**Final assessment.** Both revision 2 wording fixes were applied correctly. The only mathematical correction needed in the reviewed changes is the maximality phrase at line 85. The stronger lower bound follows unconditionally from the written argument with the direct binomial estimate above.
