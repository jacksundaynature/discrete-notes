# ANS-1055 — Referee review of AMR-2026-197, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier draft of [AMR-2026-197](../papers/perfect-partitions-orders-8-10/paper.md); line numbers and the checksum refer to it. The restriction and the limits of step 4 of the search are now stated, and the exit status of `verify.py` now includes the checks of the second partition; this was not reviewed again. On its Section 1: the quotation of Conjecture 5.1 in the draft already had the word "multiple"; the words "at least two" are in Theorem 1. The quotations were compared with the source again and not changed. In the first table of its Section 4 the row for n = 9 is to be read with the histogram given below the table. The reviewer's program is not included. In this copy the title is replaced; apart from this, this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `ac22fe3285fc4c4b13c6d6ac58715a4848043c001148cdc34c4c3c85562b3c04`.

**Theorem 1 is CORRECT for all three orders.** I withdraw no existence, symmetry, or multiplicity claim. Both the supplied verifier and an independent exhaustive checker confirmed perfect partitions for \(n=8,9,10\). In each case conjugation by \((0\,1)\) gives a second labelled partition with **zero common blocks**. The two partitions are isomorphic by relabelling, as the report states.

**One search claim needs correction.** At `paper.md:61`, the count 698 for \(n=10\) is correct under the program’s restriction to nine distinct derangement orbits per block. The unrestricted count for the same 18 remaining orbits is **705**. I give a counterexample to the exhaustive wording below. This affects the description of the search. The explicit certificates prove Theorem 1 independently of that search.

I checked the frozen `SHA256SUMS` digest beginning `e208ee7c` and verified every listed file against it. Line references below refer to that version.

## 1. Definitions and the meaning of multiplicity

**CORRECT — PROVED.** `paper.md:13–25,52`. The source fixes a labelled bipartite graph. Definition 1.1 partitions the set of all perfect matchings into perfect sets. Conjecture 5.1 asks for existence for every \(n\ge2\) and multiple partitions for every \(n\ge5\). Section 4.2 counts maximum cliques in the graph on labelled perfect sets, giving 42 partitions at order 5. This counts partitions as families of blocks on a fixed ground set. Relabelled copies count whenever the resulting families differ. The explicit qualification at line 52 correctly states the scope of the result. [Ferreri, Parameswaran and Yu, pp. 1–3, 14, Definition 1.1, Lemma 1.3, Theorem 1.5 and Conjecture 5.1](https://arxiv.org/pdf/2611.07118v1)

Identify the matching of \(\sigma\) with the edges \((i,\sigma(i))\). Removing the diagonal forces \(\sigma(i)\ne i\). Two matchings have no common edge precisely when their images disagree at every input. Thus \(n-1\) such derangements supply \(n(n-1)\) distinct off-diagonal edges and exhaust the graph. Adjoining the identity gives a Latin square. Ordering the rows by their first entries gives the unique reduced square for that block. This proves the equivalences at line 23 and justifies the verifier’s column test.

**CORRECT — source attribution, with a quotation correction.** `paper.md:9,15–21,77,149`. The source reports the order-7 result and describes \(n\ge8\) as open there. The counts quoted at line 77 agree with Theorem 1.5. The published arXiv PDF uses “multiple” at Conjecture 5.1, where line 19 uses “at least two” in the supplied report. These have the same mathematical meaning. For a verbatim quotation, use the wording of the cited PDF or present the statement as a paraphrase. The same applies to the normalized wording of Question 1.2 at line 17. [Source, pp. 1–3 and 14](https://arxiv.org/pdf/2611.07118v1)

## 2. Certificate verification

**CORRECT — COMPUTED exhaustively for \(n=8,9,10\).** `paper.md:9,23–25,31–50,85–143`, `programs/verify.py:24–60,62–83`, `data/logs/verify.log:1–16`.

I ran `python3 programs/verify.py data`. It exited with status 0. I checked the individual output lines for the original partitions, their conjugates, the intersections and both negative controls.

| \(n\) | Group order | Base blocks | Expanded blocks | Derangements covered exactly once | Invalid blocks | Common blocks with \((0\,1)P(0\,1)\) |
|---:|---:|---:|---:|---:|---:|---:|
| 8 | 56 | 56 | 2,119 | 14,833 | 0 | 0 |
| 9 | 144 | 128 | 16,687 | 133,496 | 0 | 0 |
| 10 | 720 | 281 | 148,329 | 1,334,961 | 0 | 0 |

The conjugate passed both tests at every order. Swapping the two selected permutations caused exactly two defective blocks in each run. Omitting one block left respectively 7, 8 and 9 derangements uncovered. The 56 numbered appendix entries at `paper.md:88–143` agreed row for row with the order-8 data.

**CORRECT — independent COMPUTED check.** I wrote `check.py` before reading the supplied verifier or search code and ran it for all three orders. It uses the base files alone. Lines 7–38 generate the groups using one translation and a primitive multiplier, with Frobenius or inversion where appropriate. Lines 41–65 relabel both endpoints of each edge under every group element and reject any overlap between distinct base-block orbits. Lines 66–81 check each column against exactly the symbols other than its index, reject repeated rows globally, and remove every fixed-point-free permutation enumerated from \(S_n\) from the set of observed rows. The set was empty at the end of each run. The checker also compares every relabelled block with the original family as an unordered block. It reproduced every entry above.

**GAP — verifier exit status only, repairable.** `programs/verify.py:71–77,83`. Line 75 prints the result of `errors(Q, n)` and the intersection size. Neither contributes to `ok`. Thus the final success message alone cannot certify the zero-intersection claim. The actual output at `data/logs/verify.log:3,8,13` and both fresh computations establish it. Store the errors and update `ok` before deleting `Q`.

```python
q_errors = errors(Q, n)[1]
common = len(P & Q)
ok &= not q_errors and common == 0
```

## 3. Group actions, orbit sizes and the second partition

**CORRECT — PROVED.** `paper.md:29–37,52`, `programs/verify.py:10–48`. For every \(g\in S_n\),

\[
(g\sigma g^{-1})(g(i))=g(\sigma(i)).
\]

Since \(g\) is bijective, this preserves fixed-point freeness and pointwise disagreement. Its inverse is conjugation by \(g^{-1}\), so it preserves exact coverage as well. A union of full \(G\)-orbits of blocks is \(G\)-invariant. For \(t=(0\,1)\), the computed equality \(|P\cap tPt^{-1}|=0\) implies \(P\ne tPt^{-1}\) because \(P\) is nonempty. Both partitions cover the same derangements. The zero counts concern entire blocks.

The group identifications follow from the stated field encodings.

- **\(n=8\).** The cubic \(X^3+X+1\) has no root in \(\mathbb F_2\), hence is irreducible. Its root \(w\ne0,1\) has order 7. Multiplication by \(w\) and translations give \(\mathrm{AGL}(1,8)\) of order \(8\cdot7=56\).
- **\(n=9\).** In \(\mathbb F_9\), \((1+i)^2=-i\) and \((1+i)^4=-1\), so \(1+i\) has order 8. Frobenius sends \(x+yi\) to \(x-yi\) and doubles the affine group’s order to \(9\cdot8\cdot2=144\).
- **\(n=10\).** The affine maps fixing infinity and inversion generate \(\mathrm{PGL}(2,9)\). For \(c\ne0\), write a fractional linear map as \(a/c+(bc-ad)c^{-2}/(x+d/c)\). This gives the required decomposition. The order is \((9^2-1)(9^2-9)/(9-1)=720\).

In the independent checker, conjugating translation by 1 by the powers of the primitive multiplier supplies all nonzero translations. The computed group sizes agree with the proofs.

**CORRECT — COMPUTED.** `paper.md:39–43,56`, `programs/search.cpp:100–106`, `data/logs/search-8.log:1`, `search-9.log:1`, `search-10.log:1`. I obtained the following complete histograms. Each entry gives orbit length followed by the number of base blocks of that length.

| \(n\) | Block-orbit histogram | Derangement orbits |
|---:|---|---:|
| 8 | 7 × 1, 8 × 5, 14 × 8, 28 × 14, 56 × 28 | 294 |
| 9 | 4 × 1, 9 × 1, 12 × 1, 18 × 5, 24 × 3, 36 × 1, 48 × 1, 72 × 2, 144 × 113 | 940 |
| 10 | 36 × 3, 45 × 1, 72 × 3, 90 × 6, 180 × 9, 360 × 113, 720 × 146 | 2,000 |

The multiplicities sum to 56, 128 and 281. The weighted sums give the expanded block counts above. I separately formed the orbits of individual derangements and reproduced the stabilizer histograms in all three search logs. In particular, the numbers of derangement orbits with trivial stabilizer are 241, 920 and 1,730.

**CORRECT — PROVED from the verified certificates.** `paper.md:25,50,52`. The column checks prove that every block is a perfect set. Exact coverage proves that each family is a perfect partition. Conjugation and the zero intersections prove multiplicity in the source’s labelled sense. This establishes both clauses of Conjecture 5.1 at the three stated orders.

## 4. Search description

**CORRECT — PROVED.** `paper.md:56–60`, `programs/search.cpp:54–74,118–145`. If \(B\) belongs to an invariant partition and \(gB\) meets \(B\), uniqueness of the block containing a common derangement gives \(gB=B\). In particular \(G_\sigma\le G_B\) for \(\sigma\in B\). Conversely, if distinct translates of a block are pairwise disjoint, their union covers every derangement orbit met by the block exactly once. Choosing such block orbits with disjoint supports covering all derangement orbits therefore suffices. The random choices affect discovery of the certificates.

**WRONG as an unrestricted enumeration — COMPUTED counterexample, repairable.** `paper.md:61` says “the possible sets are enumerated” and gives 698 for order 10. `programs/search.cpp:75–81,149–153` enforces distinct derangement orbits within each candidate at order 10. The final 18 orbits admit seven additional supports under the invariant-partition criterion of line 56.

I reconstructed the residual instances from the last 4, 5 and 2 base blocks, respectively, in the three data files. These are the final exact-cover choices in the output order of `search.cpp:147–163`. All remaining derangement orbits have trivial point stabilizers for the conjugation action. The independent counts of distinct supports were as follows.

| \(n\) | Remaining orbits | Support size × number of supports | Total |
|---:|---:|---|---:|
| 8 | 28 | 7 × 509 | 509 |
| 9 | 40 | 1 × 2, 2 × 10, 4 × 110, 8 × 12, 8 × 12,738 | 12,884 |
| 10 | 18 | 3 × 7, 9 × 698 | 705 |

For clarity, the order-9 count for support size 8 is **12,762**. Its complete histogram is \(1:2,\ 2:10,\ 4:110,\ 8:12762\).

The enumeration uses the following fact. For a valid block \(B\) let \(H=G_B\). If two members of \(B\) lie in the same \(G\)-orbit, a group element carrying one to the other stabilizes \(B\). Thus each nonempty intersection of \(B\) with a derangement orbit is one \(H\)-orbit. On the residual free orbits its size is \(|H|\), which divides \(n-1\). Conversely, choosing one such \(H\)-orbit from each selected \(G\)-orbit and covering every off-diagonal pair exactly once suffices. Any translate meeting the block then agrees with an element of \(H\) on one derangement, hence equals that element by freeness. I enumerated these subgroup choices and solved the resulting edge covers, retaining distinct supports.

A reproducible order-10 example uses \(H=\langle x\mapsto x+1\rangle\), fixing infinity. Form the nine rows by taking all three \(H\)-conjugates of each of

```text
3215690478
8736021945
9841567032
```

I checked that this is a perfect set, that its 240 distinct \(\mathrm{PGL}(2,9)\)-translates cover exactly three full derangement orbits once each, and that these are the orbits of the second and fourth entries of data line 281 and the ninth entry of line 282, counting the header as line 1. This candidate is excluded by the distinct-orbit filter. It already disproves the unrestricted enumeration claim.

**GAP — completeness wording, repairable.** `paper.md:61`, `programs/search.cpp:79,149–159`. The enumeration and exact-cover routines have node limits. The successful output certifies a cover, and the supplied logs do not record exhaustion of a search tree. A sufficient replacement for step 4 is

> For the remaining orbits we obtained 509, 12,884 and 698 distinct candidate supports, respectively. At order 10 we required the nine members of a block to lie in distinct derangement orbits. A bounded backtracking search found an exact cover in each case.

**CORRECT — COMPUTED as recorded in the logs.** `paper.md:63`, `README.md:8`, `data/logs/search-8.log:2–4`, `search-9.log:3–5`, `search-10.log:3–5`. All three logs record success on attempt 1. I checked the certificates and residual counts independently. I did not rerun the randomized discovery process or measure the historical runtime and memory figures.

## 5. The order-10 congruence

**CORRECT — PROVED and independently COMPUTED.** `paper.md:65`, `programs/search.cpp:107–116,124–141`, `data/logs/search-10.log:2–3`. Each perfect set uses each off-diagonal ordered pair once, proving the constant-sum identity. I also checked the weight on every member of all 2,000 derangement orbits and the sum on all 281 base blocks. The two field assertions admit a short proof.

Write \(Av_i=\lambda_i v_{g(i)}\) for a matrix representative \(A\) of \(g\). Put \(D(\sigma)=\prod_i\det(v_i,v_{\sigma(i)})\). Then

\[
\frac{D(g\sigma g^{-1})}{D(\sigma)}
=\frac{\det(A)^{10}}{(\prod_i\lambda_i)^2}.
\]

For an affine transformation \(x\mapsto ax+b\), the ratio is \(a^{10}/a^2=a^8=1\). For inversion, the matrix swaps coordinates, its determinant is \(-1\), and the product of the \(\lambda_i\) is the product of the nonzero field elements, namely \(-1\). The ratio is again 1. These transformations generate the group, proving orbit invariance.

For each finite \(i\), the product of \(i-j\) over finite \(j\ne i\) is \(-1\), cancelled by \(\det(v_i,v_\infty)=-1\). All determinants with first point infinity are 1. The full product is therefore 1, giving weight 0 modulo 8. A completion using blocks with nine distinct orbits must have remaining orbit-weight sum 0.

**CORRECT — HEURISTIC only.** `paper.md:65,67`. The proposed explanation for the earlier failures is explicitly speculative. The earlier residual instances and failed runs were outside the supplied certificates. Their cause remains unverified.

## 6. Scope and disposition

The frozen data establish the three existence and multiplicity results. The search description at line 61 needs the restriction above, and the verifier would benefit from making its exit status enforce the second-partition checks. Neither issue changes Theorem 1. The review makes no novelty assessment.

One workspace operation was blocked. The command policy rejected cleanup of two locally generated scratch files, `candidates.txt` and `count`. They remain in the review working folder. The frozen report directory was read only.
