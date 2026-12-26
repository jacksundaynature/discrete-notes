# ANS-712: Review of correction networks

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note (`NOTE.md`) with the same results as version 1 of [AMR-2026-083](../papers/comparator-networks-one-displaced-element/paper.md); the note is not included, and the line numbers and `SHA256SUMS` refer to its folder. `search/bfsd.cpp` is an earlier form of `programs/search.cpp` of the paper. The corrections of Section 6 (the search with transpositions ignored d) and Section 7 (the network of Schimmler and Starke is not the one of Section 4 of the paper; the reference to Yao and Yao) were made in the published files and not reviewed again. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `7c92c22a6b6a163dd500a08b2eecde6f4ce97adc3e5b5366887c57e17bb52e6b`.

**Overall verdict: PROVED for the mathematical theorem; NEEDS FIX for two supporting details.**

The claimed minimum sizes are correct:
\[
f(n,d)=
\begin{cases}
n-1,&d=1,\\[2mm]
n-1+\lfloor(n-1)/2\rfloor,&d=2,\\[2mm]
2n-3,&d\ge3.
\end{cases}
\]
They hold separately for \(D(n,d)\), for \(T(n,d)\), and for their union. Allowing reversed comparators does not reduce these minima.

I found no counterexample. The nesting argument in Section 3 is valid, including its propagation through arbitrarily long windows. The required fixes concern the bounded-\(d\) implementation of the search program’s T mode and the literature paragraph’s identification of a logarithmic-depth network with the displayed sweep network.

All line references below refer to the frozen `NOTE.md`, unless another filename is specified. All five entries in `SHA256SUMS` matched.

**Procedural limitation.** My initial context read exposed the proof before the counterexample search. Consequently, this was not a blind, proof-first independent derivation as requested by the local instructions. The checking programs were independently written from the definitions, before I inspected the supplied programs.

## 1. Counterexample searches and numerical checks

**NUMERICAL.** The independently written `independent_search.cpp` generated permutations by deletion/reinsertion or transposition, formed their binary threshold images, and searched all effective standard-comparator continuations. It used memoization and the elementary necessity of comparators for surviving adjacent-inversion words; it did not use the window lemma.

For every \(2\le n\le6\), every \(1\le d<n\), and both families separately, it excluded size \(f(n,d)-1\) and found a network of size \(f(n,d)\). Thus all 30 family/parameter cases agreed with the claim:

| \(n\) | Minima for \(d=1,\ldots,n-1\), for both D and T |
|---:|:---|
| 2 | \(1\) |
| 3 | \(2,3\) |
| 4 | \(3,4,5\) |
| 5 | \(4,6,7,7\) |
| 6 | \(5,7,9,9,9\) |

The independent permutation checker `independent_verify.py` additionally established:

- The proposed constructions sort both families for all **435** pairs \(2\le n\le30,\ 1\le d<n\).
- For \(n\le20\), all **4,498** single-comparator deletions from the displayed constructions fail on D, reproducing the stated count.
- The threshold-image descriptions agree with the permutation definitions for every \(n\le10\) and valid \(d\).
- Exhaustive search allowing both comparator orientations gives the same minima for every \(n\le4\), every valid \(d\), and both families.
- Dynamic normalization of comparator orientations was checked on **700** random networks, against every binary input for their respective sizes \(2\le n\le8\).

To target the window lemma directly, `window_schedules.cpp` enumerated every edge-only ordering with the two endpoint edges occurring once and every interior edge occurring twice:

| Window gap | Schedules enumerated | Sorting all supported R/L words of lengths \(\le3\) |
|---:|---:|---:|
| 1 | 2 | 0 |
| 2 | 12 | 0 |
| 3 | 180 | 0 |
| 4 | 5,040 | 0 |
| 5 | 226,800 | 0 |
| 6 | 14,968,800 | 0 |

For the \(d=2\) control, valid schedules existed for every tested gap \(2,\ldots,6\), confirming that the stronger lemma cannot simply be asserted for \(d=2\).

These are finite computational results. The all-\(n\) conclusions follow from the proofs below.

The programs and logs are retained in the designated working folder. Computations ran sequentially, without `nice`. Attempts to set hard memory limits were rejected by the host; the largest measured resident-memory peak among the three independent checking programs was **19,496,960 bytes**, below 4 GB.

## 2. Reductions and mandatory adjacent comparators

**PROVED — threshold reduction, lines 22–27.**

For a threshold map \(h_t(v)=\mathbf1_{\{v\ge t\}}\),
\[
h_t(\min(a,b))=\min(h_t(a),h_t(b)),
\]
and similarly for maximum. Hence thresholding commutes with every comparator.

Conversely, any inversion in an output permutation is detected by a threshold between its two values. Sorting every threshold image is therefore equivalent to sorting the permutation.

Moving one element in a sorted permutation produces exactly the stated nonsorted threshold words \(R(x,\ell)\) and \(L(x,\ell)\). For the transposition \((x,x+\ell)\), thresholds \(x+\ell\) and \(x+1\), respectively, produce these two words. This supplies the required lower-bound tests for both families; it does not assert that their complete threshold-image sets coincide for larger \(d\).

**PROVED — path confinement, lines 34–36.**

On \(R(x,\ell)\), let the exceptional 1 currently occupy wire \(c\). Every wire before \(c\) is 0, every wire in \((c,x+\ell]\) is 0, and every wire after \(x+\ell\) is 1. The only active comparator is therefore of the form
\[
(c,y),\qquad c<y\le x+\ell.
\]
Thus the exceptional 1 moves monotonically right and remains inside its original interval. The symmetric statement holds for \(L(x,\ell)\).

In particular, comparators crossing the boundary of a supported interval cannot assist its repair.

**PROVED — necessity of every adjacent comparator, line 40.**

The word \(R(k,1)\) has exactly one inverted pair, on wires \(k,k+1\). Every comparator except \(a_k=(k,k+1)\) fixes it. Therefore every successful standard network contains every \(a_k\).

## 3. The window lemma

**PROVED — lines 44–54.** No gap was found in the long-window propagation.

Suppose two consecutive single edges are \(a_i,a_j\), with \(i<j\), and the lemma fails for their window. By the preceding necessity argument and the definition of consecutive singles, every interior edge occurs exactly twice. Write its occurrence times as
\[
e_k<f_k\qquad(i<k<j).
\]
There is no long comparator wholly within the window. Path confinement therefore makes every supported R/L test an edge-only test.

For edge-only repair, \(R(x,\ell)\) requires the chronological subsequence
\[
a_x,a_{x+1},\ldots,a_{x+\ell-1},
\]
while \(L(x,\ell)\) requires the reverse subsequence.

**Gaps 1 and 2 — PROVED, lines 48–49.** If \(a_i,a_j\) occur at times \(t,u\), the applicable R word forces \(t<u\), while the corresponding L word forces \(u<t\).

**Gap at least 3 — PROVED, lines 50–54.** At the left endpoint, \(R(i,3)\) requires \(a_{i+1},a_{i+2}\) after \(t\), in that order. The reverse test requires them before \(t\), in reverse order. Since both edges occur exactly twice, this forces
\[
e_{i+2}<e_{i+1}<t<f_{i+1}<f_{i+2}.
\]
In particular, the two occurrences of \(a_{i+1}\) are strictly nested between those of \(a_{i+2}\).

Here is the propagation step explicitly. Suppose
\[
e_{k+1}<e_k<f_k<f_{k+1},
\qquad k+2<j.
\]
In any successful chronological subsequence
\[
a_k,a_{k+1},a_{k+2},
\]
the \(a_{k+1}\) occurrence must be \(f_{k+1}\): its earlier occurrence precedes both occurrences of \(a_k\). Hence
\[
f_{k+2}>f_{k+1}.
\]
In the reverse subsequence
\[
a_{k+2},a_{k+1},a_k,
\]
the middle occurrence must instead be \(e_{k+1}\), since its later occurrence follows both occurrences of \(a_k\). Consequently
\[
e_{k+2}<e_{k+1}.
\]
Thus nesting propagates one edge to the right.

It follows that
\[
e_{j-1}<e_{j-2},
\qquad
f_{j-2}<f_{j-1}.
\]
But the tests \(R(j-2,3)\), \(L(j-2,3)\), using the single occurrence \(u\) of \(a_j\), force
\[
e_{j-2}<e_{j-1}<u<f_{j-1}<f_{j-2},
\]
a contradiction. This also covers gap 3, where no intermediate propagation step is needed.

## 4. Counting the lower bounds

**PROVED — \(d\ge3\), lines 56–59.**

There are \(n-1\) required first occurrences and \(n-1-s\) required second occurrences of nonsingle edges.

Each of the \(s-1\) windows requires an additional comparator occurrence: either a long comparator within the window or a third occurrence of a strictly interior edge.

These charges are distinct. Different windows intersect in at most two consecutive wires, so their intersection cannot contain both endpoints of a long comparator. Their strictly interior edge sets are disjoint. A third occurrence is also distinct from either baseline occurrence.

Therefore, for \(s\ge1\),
\[
|N|\ge(n-1)+(n-1-s)+(s-1)=2n-3.
\]
For \(s=0\), the stronger bound \(2n-2\) holds.

**PROVED — \(d=2\), lines 61–64.**

Only the gap-1 windows necessarily require an extra comparator. If \(G\) windows have gap at least 2, then
\[
2G\le k_s-k_1\le n-2,
\]
and hence \(G\le\lfloor(n-2)/2\rfloor\). Thus
\[
\begin{aligned}
|N|
&\ge(n-1)+(n-1-s)+(s-1-G)\\
&=2n-3-G\\
&\ge n-1+\lfloor(n-1)/2\rfloor.
\end{aligned}
\]
The separate \(s=0\) case is correctly handled.

**PROVED — \(d=1\), line 64.** The mandatory adjacent comparators give \(n-1\).

## 5. Upper bounds, extensions, and reversed comparators

**PROVED — \(d=1\), line 67.** Each nonsorted input is an adjacent transposition. Until its own adjacent comparator appears, every other standard comparator fixes it. Afterwards it is sorted and remains fixed. Any ordering of all adjacent comparators works.

**PROVED — \(d=2\), lines 68–70.** Consecutive edges have opposite parity. In E–O–E, both chronological orders of any consecutive pair occur, so every R/L word of length 2 is repaired. Length-1 words are repaired as well. These exhaust the required nonsorted threshold images for D and T when \(d=2\).

**PROVED — arbitrary displacement, lines 71–73.** For a nonsorted binary word, an increasing adjacent sweep deletes its first 1 and appends a 1 at the end.

For the relevant mixed form
\[
0^p1\,0^q1^r0\,1^s,
\]
this produces
\[
0^{p+q}1^r0\,1^{s+1},
\]
which is sorted or an L word. R/L inputs have the same stated consequence. The reverse sweep then moves the remaining exceptional 0 to its place.

The first sweep leaves wire \(n\) equal to 1, so a second occurrence of \(a_{n-1}\) would do nothing. Omitting it gives exactly \(2n-3\) comparators.

**PROVED — T and union claims, line 12.** Both families supply the lower-bound R/L tests, and the displayed constructions sort both simultaneously.

**PROVED — corollary, lines 18–19.** Containment gives the lower bound. Every permutation in \(D(n,3)\) or \(T(n,3)\) has maximum positional displacement at most 3.

**PROVED; exposition ADEQUATE — reversed comparators, lines 29–32.** The relabeling argument works, provided “reversed” is interpreted relative to the current labels.

Maintain a bijection from physical wires to simulated standard-wire labels. If an original comparator sends its minimum to physical wire \(u\) and maximum to \(v\), compare their current labels in increasing order. If the label of \(u\) exceeds that of \(v\), swap the labels attached to \(u,v\) afterwards.

Inductively, this yields a standard network with the same number of comparators and an output differing from the original by a fixed wire permutation \(P\). The standard network fixes the distinct identity input. The original network also sorts that input, so \(P\) must fix every coordinate of the identity and hence must be trivial.

Therefore normalization preserves the complete input-output function here. Reversed comparators cannot improve the minimum.

## 6. Supplied computational evidence

**ADEQUATE within the recorded scope — lines 75–81.**

The supplied permutation verifier and binary search use sound state transitions. The search’s subset-dominance rule is valid: at a fixed prefix length, a reachable smaller output set needs no harder a continuation than a reachable superset.

I independently reproduced the construction checks and 4,498-deletion count. I did not rerun the complete supplied \(n=7,8\) searches or its random-network experiment; those remain inspected source/log evidence.

**NEEDS FIX — `search/bfsd.cpp`, lines 18–21: T mode ignores \(d\).**

The displacement restriction is applied only in the deletion/reinsertion branch. The T branch generates every transposition, regardless of the supplied bound.

I reproduced:
```text
./frozen_bfsd T 4 100000 1
T n=4 D=1 min=5
```
The correct minimum for \(T(4,1)\) is 3. This run actually searches unrestricted transpositions.

Repair the T branch by checking `abs(i-j)>D` before inserting its transposition. The frozen `logs/search.txt` contains D-mode results only, so this defect does **not** invalidate that log or the theorem.

## 7. Prior work and editorial corrections

**Literature verdict: NEEDS FIX in presentation; novelty remains unestablished.**

The following distinguishes retrieved evidence from unread material. I rely on no unverified recollection.

- **Schimmler–Starke (1989).** The publisher’s indexed abstract confirms single-fault correction, repeated correction units for multiple faults, and asymptotic optimality. The citation is *SIAM Journal on Computing* **18**(6), 1179–1187, DOI 10.1137/0218078. I did not obtain the full paper and cannot exclude an exact size statement there. [Publisher record](https://epubs.siam.org/doi/abs/10.1137/0218078)

- **Kik (2000).** The author’s page identifies the thesis as *Efficient comparator networks*; indexed title-page text confirms Wrocław, 2000. Full-text access failed, so I did not independently repeat its claimed text search. [Author’s page](https://cs.pwr.edu.pl/kik/), [thesis](https://cs.pwr.edu.pl/kik/papers.ps/praca.pdf)

- **Important correction to lines 86–87.** The phrase “depth \(2\lceil\log n\rceil-1\) for the network above” is false if it refers to the Section 4 sweep. Every successive comparator in that sweep shares a wire with its predecessor, giving depth \(2n-3\). Kik–Kutyłowski–Piotrów’s 1999 paper attributes the logarithmic-depth bound to the **different Schimmler–Starke network** \(S_n\). Replace “the network above” accordingly. [Correction Networks, Section 3](https://cs.pwr.edu.pl/kutylowski/articles/correction.pdf)

- **Stachowiak (2000).** Relevant passages of *Fibonacci Correction Networks*, SWAT 2000, LNCS 1851, 535–548, were accessible as transcribed text. They concern depth asymptotic to \(\log_\varphi N\approx1.44042\log_2N\) for fixed disturbance count, together with comparator counts optimal up to a constant factor. Its introduction describes the earlier Schimmler–Starke construction as using approximately \(3.5N\) comparators. These passages do not establish the exact minimum claimed here. [Proceedings transcription](https://www.academia.edu/1456432/Algorithm_theory_SWAT_2000_7th_Scandinavian_Workshop_on_Algorithm_Theory_Bergen_Norway_July_5_7_2000_proceedings)

- **Stachowiak (2003).** Indexed excerpts of *Lower Bounds on Correction Networks*, ISAAC 2003, LNCS 2906, 221–229, establish that its principal lower bound concerns **depth**, with leading coefficient \(1/\log_2\varphi\). Full-document access failed; I inspected indexed excerpts rather than the complete paper. I found no exact comparator-count minimum in those excerpts. [Paper](https://plouffe.fr/OEIS/archive_in_pdf/lcor.pdf)

- **Additional relevant prior work: Yao–Yao (1985).** The abstract of *On Fault-Tolerant Networks for Sorting*, *SIAM Journal on Computing* **14**(1), 120–128, explicitly gives an additional \(k(2n-3)\) comparators as sufficient for tolerating \(k\) faulty comparators. This establishes that the expression \(2n-3\) already occurred in closely related work before 1989. The abstract alone does not establish the present exact lower bound or bounded-displacement theorem. This reference should be added. [Publisher record](https://epubs.siam.org/doi/abs/10.1137/0214009)

Searches were conducted on **2026-12-26 JST** for the named works, exact \(2n-3\) variants, minimum-size correction networks, and one displaced element. Targeted web-index searches also covered arXiv, OEIS, `the-omega-institute/trureturing`, and Left to Solve pull requests. OEIS A066983 links the Stachowiak papers and describes comparator lengths in Fibonacci correction networks; it does not establish this minimum-size theorem. The repository and arXiv searches produced no matching exact theorem, but they were not exhaustive repository/API audits. [OEIS A066983](https://oeis.org/A066983)

**ADEQUATE as a scope statement — lines 93–95.** The displayed sweep has depth \(2n-3\), and the note does not determine the exact size/depth tradeoff. Present this as an untreated question, without asserting that logarithmic-depth correction networks themselves are unknown.

**Final disposition:** accept the mathematical theorem and proofs. Correct the bounded-T search option, distinguish the logarithmic-depth literature construction from the sweep, and add Yao–Yao (1985). No mathematical GAP or FALSE theorem was found.
