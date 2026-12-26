# Referee report on AMR-2026-190, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier draft of [AMR-2026-190](../papers/zero-sum-modulo-p-not-p2/paper.md), called version 1 there; the line numbers refer to it. The corrections it asks for (the authors of the source, the earlier proof of w₃(3) = 13, a comment in a program) were made afterwards and not reviewed again. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `749042a3df4697ca3a714009c2bc56fe5565e6fd040af0a3c1ea39a0180ac5ae`.

**Verdict: CORRECT on Lemma 1, Corollary 2, the \(p=3\) reduction, and both computer-assisted equalities.** I independently reproduced the decisive finite searches. I found no mathematical counterexample. Two corrections are needed before publication. The report omits two authors of the source paper, and an earlier public record already gives \(w_3(3)=13\).

Line numbers below refer to the frozen `paper.md` unless another file is named. **PROVED** denotes a mathematical argument. **COMPUTED** denotes a finite calculation with its range specified. **HEURISTIC** denotes the scope of the randomized search.

## 1. Source, attribution, and prior work

**CORRECT — Question and definition, lines 5, 9, 13–15.** The source defines \(w_r(n)\) using any nonempty set of indices, with every input vector nonzero modulo \(n\). On page 15, Question 3.1 reads

> Does \(w_r(n)=2r(n-1)+1\) hold for every \(r\ge1\) and \(n>1\)?

The lower bound is Lemma 3.1. Remark 3.1 lists the equality cases stated on line 9, with \(k,\ell\ge0\) integers and \(p\) prime. Theorem 1.2(i) gives the binary case. I checked the version-marked PDF and the source text, including `src.txt` lines 557–569 and 1434–1445. [Source paper, pp. 2 and 15](https://arxiv.org/pdf/2610.19965#page=15)

**WRONG — Attribution, lines 1, 5, 9, 14, 61.** The byline lists **Yang Li, San Ling, Zhonghua Sun, and Shixin Zhu**. Line 61 lists only “Y. Li, S. Ling,” and the title and text repeatedly attribute the paper to the same two authors. Replace these attributions with “Li, Ling, Sun and Zhu” or “Li et al.” and include all four authors in the reference. The paper’s third author, Zhonghua Sun, is distinct from Zhi-Wei Sun, who introduced the constants. [Source byline](https://arxiv.org/abs/2610.19965) · [Z.-W. Sun’s paper](https://arxiv.org/abs/2606.18234)

**CORRECT — Scope of the cited pull request, line 57.** The PR concerns \(s_2(n)\), where the selected subsequence must have exactly \(n\) terms. It gives \(s_2(n)\ge6n-5>4n+1\) for \(n\ge4\). Question 3.1 permits every positive subsequence length. The PR explicitly limits its formalization to the \(s_2\) result. There is no conflict with either equality in Theorem 3. [PR #25528, “What is proved”](https://github.com/facebookresearch/atlas-lean/pull/25528) · [Source definitions, p. 2](https://arxiv.org/pdf/2610.19965#page=2)

**GAP — Earlier work, lines 5, 45, 57.** Line 57 says “Within these searches we did not find \(w_3(3)\), \(w_4(3)\) or Lemma 1.” This is explicitly limited to the authors’ search. The literature discussion should now cite an earlier result for the first equality.

I made one plain web search on 2026-12-26 JST, using `"zero-sum problems of new types" "w_3(3)" OR "w_4(3)" OR "Question 3.1" Li Ling Sun Zhu 2610.19965`. The returned theorem record and accompanying article dated 7 November 2026 state \(w_3(3)=13\) and describe a Lean verification using residue patterns and carry equations. The search snippets were available, but direct opening of those two pages failed. I did not check the Lean proof. The search surfaced no corresponding result for \(w_4(3)\) or Lemma 1. No novelty conclusion follows. [Theorem record `zero_sum_w_three_three`](https://rainwangphy.github.io/aftd-platform/d/zero_sum_w_three_three/) · [Accompanying article](https://rainwangphy.github.io/aftd-platform/blog/2026-11-07-op-259/)

## 2. Hand arguments

### CORRECT — PROVED. Definition, heredity, and lower bound, lines 9–11, 33, 45–49

A good index set in a subsequence is also good in the original sequence. Thus badness is hereditary. For the lower bound take \(n-1\) copies of each \(e_i\) and \(-e_i\). Each coordinate of a subset sum belongs to \([-(n-1),n-1]\), so divisibility by \(n\) forces the integer sum to vanish. This proves \(w_r(n)\ge2r(n-1)+1\), including the lower halves of all three equalities.

### CORRECT — PROVED. Lemma 1, lines 13 and 19–29

Both hypotheses matter. The length threshold is \(2r(p-1)+1\), and the proof uses the stated rank-\((r-1)\) upper bound. The assertion concerns multiplicities among the residues \(b_i\).

- **Line count, line 21.** Choose a coordinate where \(v\) is nonzero. Its projection is injective modulo \(p\) on \(\langle v\rangle\), and every admissible term on that line projects to a unit. A scalar good subsequence there would therefore be good in the original group. The rank-one bound gives at most \(2p-2\) such terms, leaving at least \(2(r-1)(p-1)+1\) off the line.
- **Quotient, line 23.** Write \(D=\sum_{k\in K}d_k\). Then \(w=\tilde v-pD=-\sum_{k\in K}a_k\) in \(G\), and \(\sum_{k\in K}c_k=pD\). Since \(w\) has a unit coordinate, it extends to a basis over \(\mathbb Z/p^2\). In that basis the quotient deletes the first coordinate. Its reduction has kernel \(\langle v\rangle\), so every off-line term remains admissible. A good quotient sum has the form \(\mu w+ph\) with \(h\bmod p\notin\langle v\rangle\). This last condition follows because the quotient sum is nonzero modulo \(p^2\).
- **Completion, lines 25–29.** The set \(I\) is nonempty and disjoint from \(K\). Adding \(j\equiv-\mu\bmod p\) terms gives the displayed sum because \(pw=p\tilde v\). For \(j=0,p-1\), the correction sum vanishes modulo \(p\). For \(0<j<p-1\), if \(c_u\ne c_v\bmod p\), choose \(j-1\) other indices from the remaining \(p-3\). Adjoining \(u\) or \(v\) gives two different correction sums, so at most one cancels the fixed vector. If all corrections agree, their sum gives \((p-1)c=0\), hence \(c=0\). This also covers the endpoint-only situation at \(p=2\).

A shorter independent check of the completion uses all \(j\)-subsets. If every completion vanished, summing their equations modulo \(p\) would give
\[
\binom{p-1}{j}(\tau v+\bar h)=0,
\]
since every correction occurs equally often and their total is zero. The binomial coefficient is \((-1)^j\bmod p\), a contradiction.

### CORRECT — PROVED. Corollary 2, lines 14 and 33

The induction starts with \(w_1(2)=3\). At \(p=2\), one occurrence already meets Lemma 1’s forbidden multiplicity. Thus a bad sequence of length \(2r+1\) cannot exist. The lower bound on line 9 supplies equality. The cited source already proves this value. [Theorem 1.2(i)](https://arxiv.org/pdf/2610.19965#page=3)

### CORRECT — PROVED. One term per line for \(p=3\), line 35

Lemma 1 excludes equal residues. Opposite residues force \(a_1+a_2=0\) **in \(G\)** by badness. Quotienting by \(w=a_1\) leaves at least \(4(r-1)+1\) admissible off-line terms. For \(\mu\bmod3=0,1,2\), adding respectively \(0,-w,w\) makes the coefficient of \(w\) divisible by 3. After division by 3, the transverse component of \(h\) survives modulo 3. The resulting subsequence is good. The two nonzero elements of a ternary line exhaust the possibilities.

## 3. Computation and logical dependencies

### CORRECT — PROVED. Lift criterion and enumeration, lines 39–43

For every zero-residue index set \(I\), badness requires the integer lift sum to vanish modulo \(p^2\). Substitution of \(a_i=\tilde b_i+pc_i\) and division by \(p\) give exactly line 41. All index sets must use the same unknowns. The empty set contributes a tautology.

A matrix invertible modulo \(p\) has a lift with unit determinant modulo \(p^2\). After a change of basis placing the residue span in the first \(d\) coordinates, projection preserves every required vanishing sum and every term’s admissibility. Conversely, append zero coordinates to a bad lift. This proves the ambient-rank assertion and justifies the lower-rank cases in both searches.

**Code audit.** In `wbad.cpp` and `wbad_lines.cpp`, lines 16–47 implement simultaneous elimination for all right-hand sides. The maximum index and Gray-code loop cover each nonempty subset exactly once. The right-hand side has the correct negative sign. Lines 49–74 enumerate ordered bases from the support and minimize the sorted coordinate list, retaining multiplicities. Every support isomorphism extends to an ambient invertible map. Lines 82–94 extend each surviving representative by every allowed nonzero vector. Deleting one occurrence from a putative survivor proves coverage inductively. In `wbad_lines.cpp:85`, the extra argument in `run_all.sh:15–16` activates exclusion of both \(v\) and \(-v\), exactly the ternary line condition.

### CORRECT — COMPUTED. Independent enumeration through length 13, lines 45, 47, 53

I wrote a separate checker fixing a residue basis and making its **lifts** exactly \(e_1,\ldots,e_r\) by inverting the lifted basis modulo 9. For a subset of the remaining columns with ordinary digit sum \(S\), completion by basis terms is possible precisely when every coordinate of \(S\bmod3\) is 0 or 2. The unique completion uses the indicator vector \(u\) of the 2s. I imposed
\[
\sum_{i\in I} c_i=-(S+u)/3\pmod3.
\]
I retained integer carries, grouped subsets by residue, and used packed ternary elimination. I ran both ascending and descending extension orders. In ascending order the tested and surviving counts agree at every logged depth with `check_r3.txt:1–10` and `check_r4_summary.txt:1–9`.

| Full-span search over \(\mathbb F_3\) | Last positive length | Survivors there | Next length | Tested there | Survivors there |
|---|---:|---:|---:|---:|---:|
| Rank 3, unrestricted | 12 | 1 | 13 | 9 | 0 |
| Rank 3, distinct lines | 9 | 136 | 10 | 175 | 0 |
| Rank 4, distinct lines | 12 | 11,998 | 13 | 141,282 | 0 |

These counts fix the standard basis and sort the remaining terms. I also grouped the terminal survivors by exchanging basis columns with independent replacements and renormalizing. Basis exchange connects all choices of basis, and basis permutations are obtainable by reordering the basis. The rank-three searches each yielded one class. The seven rank-four components had sizes \(420,784,1914,2160,2184,2184,2352\), totaling 11,998. The submitted orbit program independently reports seven classes.

### CORRECT — COMPUTED. \(w_3(3)=13\), lines 5, 15, 45

`output/p3r3.txt:12–13` gives one class at 12 and zero at 13. `check_noSym.cpp:12–40` fixes a basis, allows repetitions, and adds exactly the equations involving the latest term. Its positive carry is stored on the left of the equation. `output/check_r3.txt:9–11` agrees with the independent count. Rank at most two is covered by projection and \(w_2(3)=9\). The length-12 lower construction proves equality. **Lemma 1 is unnecessary for this case.**

### CORRECT — PROVED reduction plus COMPUTED exclusion. \(w_4(3)=17\), lines 5, 15, 35, 47

The dependence is completely stated across these lines. The argument runs in this order.

1. The unrestricted rank-three computation gives \(w_3(3)=13\).
2. Apply Lemma 1 and line 35 to a hypothetical bad **length-17** sequence in rank four. Its residues occupy distinct lines.
3. Any 13 positions inherit both badness and the distinct-line property. The threshold for applying Lemma 1 was met at length 17.
4. The rank-four distinct-line enumeration excludes length 13. A nonspanning 13-term candidate is already impossible by projection and \(w_3(3)=13\). The stronger rank-three distinct-line maximum of 9 is an additional check.
5. Two copies of each \(\pm e_i\) in rank four give length 16, proving equality.

`output/lines_p3r4.txt:12–13` gives seven classes at length 12 and zero among 392 extensions at length 13. The auxiliary search in `check_noSym_r4lines.cpp:29–43` fixes four basis terms and partitions the first extra residue into the half-open intervals \([v,v+1)\) for \(1\le v\le80\). Eight branches are empty because the basis already occupies four lines. I checked all 80 files, their length rows, first-step eligibility, recorded maxima, and aggregate counts. The 45 branches reaching a length-13 test together reject all 141,282 candidates. `output/check_r4_summary.txt:8–10` agrees.

**WRONG — Comment only, `check_noSym_r4lines.cpp:2`.** “Any sequence spanning F_3^3” and “the r<=2 case” describe the rank-three checker. Replace them with \(\mathbb F_3^4\), \(e_1,\ldots,e_4\), and rank at most three. Lines 8, 10, 15–23 and 40 implement rank four correctly.

**GAP — Standalone log validation only, `summarize_r4.py:4–12`.** The condition “`done != 80 or B[13] != 0 or T[13] == 0`” can accept incomplete data. For example, deleting the length-13 row of branch 4 while retaining its footer leaves 80 footers, positive aggregate tests and zero survivors. Require the exact branch filenames, one row for every length 5–13 and one footer per file. The frozen files pass these stronger checks. This weakness does not affect the theorem.

### CORRECT — COMPUTED. Controls and reproduction, line 49

The manifest digest has the requested prefix `63d8644b`. All 99 listed file hashes matched. I rebuilt the two orbit programs and the rank-three basis checker in the review workspace. The six controls, unrestricted rank three, both distinct-line orbit searches, rank-three basis check, lower-bound script and rank-four summary reproduced the saved results, disregarding elapsed-time fields. I used my independent rank-four enumeration and audited the saved branches in place of rerunning the long 80-branch executable.

`run_all.sh:11–17` and `output/controls.txt:5,12,17,26,35,52` give first empty lengths \(5,7,5,9,9,17\) in the listed order. The preceding levels are nonempty. `verify_lower.py:3–14` and `output/verify_lower.txt:1–3` give `True, False, False`. Three copies of \(e_1\) expose the first alteration, and \(4e_1,-e_1\) expose the second. Both sums are \(3e_1\). The controls support the implementation, while the exhaustive searches supply the upper bounds.

## 4. Distinct-line observations and open cases

**CORRECT — PROVED and COMPUTED, line 53.** The proposed bound \(4r\) for bad sequences on distinct lines would close the induction at \(p=3\). The rank-one maximum is 1. Rank two has four lines and the four vectors \(e_1,e_2,e_1+e_2,-e_1+e_2\) admit a bad lift, for example the same integer vectors. The rank-three and rank-four maxima are 9 and 12 by the searches above. The general bound remains a proposed induction step.

**CORRECT — HEURISTIC search, COMPUTED witnesses, line 53.** `search_lines.cpp:54–68` uses a time-limited randomized greedy search with deletion and regrowth. `output/search_r5.txt:4–5` and `output/search_r6.txt:5–6` record best lengths 15 and 18 in 782 and 58 runs respectively. I solved for lifts independently for all nine printed examples, checked distinct lines, and tested every subset of each resulting integer sequence modulo 3 and 9. The two longest witnesses had 63 and 127 nonempty zero-residue subsets respectively, all vanishing modulo 9. These certify lower bounds of 15 and 18 for the **distinct-line** maxima. The phrase “nothing longer” is correctly scoped to those runs. No upper bound follows from the randomized search.

**Final assessment.** The mathematical claims survive review. Correct the source authorship, add the earlier rank-three reference, and fix the rank-four checker comment. The saved computations and independent enumeration support both stated equalities with the dependencies given in the report.
