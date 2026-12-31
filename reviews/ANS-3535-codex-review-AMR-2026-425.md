# Referee report on *Maximum Sidon subsets of multinomial coefficients of orders 17 and 18*, version 1

> *Editorial note (2026-12-31, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-425](../papers/sidon-multinomial-coefficients/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. The referee confirmed both maxima with an independent exhaustive calculation. After the overlap check a reference to an earlier lower bound was added. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `fd0cc1b6c31128ae5ce0637190c1b191aa26ca9057c9e3611abdc97ae702ceaa`.

CORRECT

**CORRECT — COMPUTED.** The computer-assisted theorem is supported by the supplied programs and an independent exhaustive calculation. I obtained \(s(17)=96\) and \(s(18)=119\). All 436 nonempty prefix maxima agreed with the paper, including the 221 steps where the proposed maximum stayed constant.

**CORRECT — PROVED.** The order-18 witness implies \(s(n)\ge n+101\) for every integer \(n\ge18\).

| Order | Distinct coefficients | Maximum Sidon size | Minimum deletions | Distinct witness sums | Distinct positive witness differences |
|---:|---:|---:|---:|---:|---:|
| 17 | 193 | 96 | 97 | 4,656 | 4,560 |
| 18 | 243 | 119 | 124 | 7,140 | 7,021 |

## 1. Source and scope

**CORRECT — PROVED by direct comparison.** `paper.md:9–22` accurately quotes Felix Huber’s Question 14.3 in §14.4, p. 22, “Determine \(s(17)\) and compute further exact values.” I read the local PDF of [Huber, *Large Sidon Subsets and Pair-Sum Multiplicities of Distinct Multinomial Coefficients*, arXiv:2608.02667v2](https://arxiv.org/pdf/2608.02667v2). The quotation agrees with the PDF. I withdraw my preliminary observation about a wording discrepancy, which arose from a different text extraction.

Huber’s pp. 1–2 allow equal summands, p. 4 takes distinct coefficient values over integer partitions, and pp. 20–21 report exact sizes through 16 and a lower bound of 89 at 17. The manuscript uses these conventions throughout. The result supplies the requested value at 17 and one further exact value at 18. The opening theorem and table make claims of the same strength as the computation.

## 2. Coefficient sets and complete witnesses

**CORRECT — PROVED.** `paper.md:33–33,65–71`, `programs/check.py:10–25`, `programs/bound.cpp:41–54`. For an independent enumeration, write \(m_j\) for the number of parts equal to \(j\). At stage \(j\), with residual total \(r\), I tried each \(m_j=0,\ldots,\lfloor r/j\rfloor\), passed \(r-jm_j\) to stage \(j-1\), and multiplied the denominator by \((j!)^{m_j}\). At \(j=1\) the residual uniquely determines \(m_1\). This gives each partition exactly once. Exact division of \(n!\) by each denominator, followed by deduplication and sorting, gives the required universe.

For the release recurrence, removing a part \(j\) from a partition of \(i\) gives a value \(v\in D_{i-j}\) and the original value is \(\binom ijv\). Conversely, adjoining \(j\) realizes every such product, including \(j=i\) via \(D_0=\{1\}\). Every product is at most \(18!=6,402,373,705,728,000\). Even twice this number fits in signed 64 bits. The multiplication before division in the binomial update is bounded by \(18\cdot2^{18}\). The array of 19 sets includes both endpoints 0 and 18.

**CORRECT — COMPUTED.** `paper.md:24–27,35–73`, `programs/check.py:33–49,69–85`. I obtained 297 partitions at 17 and 385 at 18, with 193 and 243 distinct coefficients. I checked the full witnesses by direct pair sums including doubles, positive differences, and a separate forbidden-support test.

Here are complete examples in compact form. Sort the distinct coefficients increasingly, convert the hexadecimal integer to binary, and left-pad to exactly \(N\) bits. The leftmost bit selects the smallest coefficient. `W` gives a full witness and `J` gives the successive increments of the maximum. The hexadecimal digits represent a single integer per line.

```text
17  N=193
W  1fbbf730e6f72c9a640c8ca24b2232192a58c8b338cc65b77
J  1fddfd6d569e5592644c99a42346891930ccaa1351554ad77

18  N=243
W  7fdafe6b3cd81b586af74c8266855113462129c81565526322b410a9edb5f
J  7fdb7ede6d59659632ea6548c54543322989516115255263464552a665adb
```

The first witness has 96 points and \(96\cdot97/2=4,656\) distinct sums. The second has 119 points and \(119\cdot120/2=7,140\) distinct sums. Their positive difference counts are \(96\cdot95/2=4,560\) and \(119\cdot118/2=7,021\). These give the lower bounds independently of the upper-bound search.

## 3. Forbidden supports

**CORRECT — PROVED.** `paper.md:77–81`, `programs/bound.cpp:56–81`. Two distinct unordered representations of one sum have disjoint sets of summands, since cancelling a shared summand forces the other summands to agree. If the least value is \(a\), its partner must be the greatest value \(d\). Otherwise the other pair has both a larger minimum and a maximum at least as large, which makes its sum larger. Thus the equality has the form
\[
a+d=b+c,\qquad a<b\le c<d.
\]
It gives \(b-a=d-c>0\). The case \(b=c\) produces a three-point support and includes every collision with a double. Two different doubles cannot coincide.

Conversely, \(b-a=d-c>0\) from distinct ordered difference representations gives \(b+c=d+a\). Equality of these unordered pairs would require either \(b=d,\ c=a\), making the representations identical, or \(b=a,\ c=d\), contradicting positivity. Hence the support is forbidden. A set is Sidon exactly when it contains no full support. Retaining a support that contains another forbidden support preserves this equivalence.

**CORRECT — COMPUTED.** `paper.md:81–86`, `programs/check.py:76–85`. I grouped all pairs \(i\le j\) by \(a_i+a_j\) and took the union of the indices of every two different pairs in a group. I checked the resulting supports for repetitions. The counts were as follows.

| Order | Distinct sums in full universe | Sums with multiple representations | Largest multiplicity | Triples | Quadruples | Total supports |
|---:|---:|---:|---:|---:|---:|---:|
| 17 | 16,116 | 1,623 | 8 | 478 | 3,737 | 4,215 |
| 18 | 25,841 | 2,311 | 9 | 656 | 5,755 | 6,411 |

These agree with the release’s difference-based edge construction and the source’s full-universe statistics on p. 21.

## 4. Upper-bound proof and implementation

### Prefix induction

**CORRECT — PROVED.** `paper.md:88–95`, `programs/bound.cpp:159–194`. Let \(f(k)\) be the true maximum in the first \(k\) positions. Removing position \(k\), if present, proves \(f(k)\le f(k-1)+1\). Starting with \(f(0)=0\), assume \(f(i)\le F(i)\) for \(i<k\). A proposed increase is thus a valid upper bound immediately. At a proposed zero, it suffices to exclude size \(F(k-1)+1\), because any larger feasible set contains a feasible subset of that size.

During the search the code assigns the provisional bound \(F(k-1)+1\) at \(k\). The list at \(k\) is still empty. Only after the exclusion search succeeds in proving absence does the code decrement this bound. A list for a jump is installed after its enumeration finishes. There is no circular use of the desired bound or of a partially constructed list.

### Descending search and restoration

**CORRECT — PROVED.** `paper.md:92–99`, `programs/bound.cpp:105–157`. At a node, the selected points are larger than every candidate. For positive remaining demand \(r\), if \(x=\max A\), a completion is a Sidon subset of \(P_x\), so \(F(x)<r\) rules it out. The empty candidate set uses \(x=0\) and \(F(0)=0\). Demand zero is handled before this test.

For a triple \(a<b<c\), selecting \(c\) makes \(a,b\) incompatible. For a quadruple \(a<b<c<d\), selecting \(c\) has this effect exactly when \(d\) was selected. At that stage a missing lower endpoint cannot reappear in the subtree. Otherwise, selecting \(b\) removes \(a\). Every point removed this way completes a forbidden support with selected points, and every attempted completed support loses its least point by this rule. The selected set therefore remains feasible.

Every extension either omits \(x\) or includes it. In the inclusion case the remaining \(r-1\) points must lie in \(B\), so \(1+F(\max B)<r\) is sufficient to skip that branch, also when \(B\) is empty. The exclusion loop continues with \(x\) removed. Passing availability by value, restoring the selected bit and reversing every mask change back to the saved mark restore the parent state, including repeated changes to one row. Each descent or exclusion decreases the available universe, giving termination.

### Complete-list shortcut

**CORRECT — PROVED.** `paper.md:101–110`, `programs/bound.cpp:85–103,119–157,177–192`. When \(r=F(x)\), every completion is among a complete list of feasible \(F(x)\)-subsets of \(P_x\). A candidate \(Z\) must lie in \(A\). Edges wholly below the cut are excluded by feasibility of \(Z\), and edges wholly above by feasibility of the selected set \(S\).

For a crossing edge, an omitted lower member makes the edge harmless. If all lower members are present, one upper member requires a singleton test and two require the pair test. In the latter case the smaller upper member indexes the row, and the selected stack visits it whenever both members are selected. Three upper members are possible only for a quadruple with one lower member. Selecting the three upper members has already removed that lower member from availability. This accounts for every split.

In the entry constructor the scan over included lower members must encounter an upper member at the latest at the last index, since the edge crosses the cut. The indexing is therefore valid. The enumeration records every surviving union. Induction over increasing list endpoints proves list completeness, since only earlier completed lists can be used. Empty lists fall back to ordinary branching.

### Capacity and boundary checks

**CORRECT — PROVED and COMPUTED.** `paper.md:71,110`, `programs/bound.cpp:15–39,105–124,159–194`. Both universes fit indices \(1,\ldots,255\), with zero reserved. The nonzero-word test precedes the leading-zero count, and the shift index lies in \(0,\ldots,63\). Every rule can change a row at most once along a descending path because its triggering vertex occurs at most once. Even when several rules change the same row, the total live undo count is bounded by the edge count. The larger count is 6,411, below 10,000. The largest stored lists had 425 and 498 entries, below the 5,000-solution limit. The order-18 cutoff at 204 affects storage only. The program continues testing zero steps through position 243.

## 5. Independent finite verification

**CORRECT — COMPUTED.** `paper.md:112–125`, `run_checks.sh:1–19`, `output/upper17.txt`, `output/upper18.txt`. I copied the release into the permitted working directory and ran `./run_checks.sh` there. All ten checksum entries passed, the audit and both search logs matched by `diff`, and the script exited successfully.

I also wrote `independent.py` and `confirm.cpp` in the review working folder. The independent search used the sum supports from Section 3. It used the release’s choice of list positions as a scheduling hint and the independently checked prefix witnesses for increases at which it skipped enumeration. It took no reported maximum or list content from the logs as an upper bound.

The independent recursion loops over all possible next largest selected members. With \(h\) the largest permitted index and \(r\) points still required, it tries \(x=h,h-1,\ldots\) while the established prefix bound at \(x\) is at least \(r\). It skips banned points. For each selected \(x\), it reduces constraints as follows.

- A quadruple \(a<b<c<x\) adds the constraint \((a,b)\) to the list triggered by \(c\).
- A triple \(a<b<x\), including a constraint created by a previously selected larger point, puts \(a\) on the ban list triggered by \(b\).
- Selecting a point increments the ban counters for all entries on its ban list. Returning reverses the changes.

A constraint with an already unavailable required point can be skipped because bans persist throughout that descent. Otherwise the constraint is shortened at each selected largest member until it bans its last member. This proves the same exclusion property directly from the sum supports. The loop visits each possible largest member once. Recursing below that member partitions the candidate subsets uniquely, and stopping when the prefix maximum drops below the demand cannot discard a solution.

For cached prefixes I grouped completions into blocks of 64, one bit per completion. I removed bits for banned lower members occurring in the completion and for selected upper singletons or pairs completing a crossing support. A crossing support with three upper points is covered by the ban counter on its sole lower member. Every emitted set was checked against all supports and the target cardinality. At each tested prefix the target was the previous maximum plus one. An empty enumeration kept the previous maximum, and a successful enumeration established the increase. Every skipped increase had a separately verified witness and the elementary one-point upper bound.

| Order | Prefixes compared | Zero steps excluded | Lists | Total entries across lists | Largest list | Release calls | Independent calls |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 17 | 193 | 97 | 91 | 2,031 | 425 | 358,999,583 | 382,022,066 |
| 18 | 243 | 124 | 75 | 1,433 | 498 | 638,119,467 | 664,744,307 |

The prefix index, maximum and stored count agreed on every row. The two implementations count calls differently. In particular, the independent recursion can stop at a banned largest point before making a recursive call, and it maintains constraints through successive reductions. The release call totals reproduced exactly in the release rerun.

Consequently the full-prefix upper bounds are 96 and 119. The witnesses attain them. Taking complements in universes of sizes 193 and 243 gives the minimum deletion counts 97 and 124.

## 6. Auxiliary witnesses and controls

**CORRECT — COMPUTED.** `paper.md:121–125`, `programs/check.py:51–115`, `output/prefix17.txt`, `output/prefix18.txt`. I verified all 96 and 119 jump witnesses, including their lengths, cardinalities, sums and differences. At a zero the preceding witness remains in the larger prefix. I also tested every one of the \(2^{16}\) subsets of the first 16 positions at each order, including the empty set. The maxima for \(k=0,\ldots,16\) were

```text
17   0 1 2 3 4 5 6 7 7 8 9 10 10 11 12 13 14
18   0 1 2 3 4 5 6 7 8 9 9 10 11 11 12 13 13
```

The release’s shorter calculation is valid because any increase must use the new point and a previous maximum-size subset. All 97 and 124 single additions to the respective full witnesses failed.

The size-preserving controls take the indicated triple and fill with the smallest remaining values until reaching the witness size. The triples have indices \((5,7,8)\) and \((8,9,10)\). The explicit collisions are
\[
680+4080=2\cdot2380=4760,\qquad
4896+12240=2\cdot8568=17136.
\]
Both controls were rejected. The false-bound tests also have explicit counterexamples. At order 5 the first four values are \(1,5,10,20\), with sums \(2,6,10,11,15,20,21,25,30,40\). At orders 17 and 18 the first six values are respectively
\[
(1,17,136,272,680,2040),\qquad
(1,18,153,306,816,2448).
\]
Each six-point set is Sidon by the independently verified first-six maxima. The release reported counterexamples at exactly prefixes 4, 6 and 6 in the three altered inputs.

## 7. Lifting corollary

**CORRECT — PROVED.** `paper.md:29`, Huber §3, Lemma 3.1 and Proposition 3.2, p. 5. If \(x=n!/\prod_i p_i!\), appending a part 1 gives \((n+1)x\). The single-part partition of \(n+1\) gives 1. For \(q=n+1\ge3\), the sums of \(\{1\}\cup qS\) have residues \(2,1,0\pmod q\) according as they use two, one or zero copies of 1. These residues are distinct even for \(q=3\). Within the mixed class equality gives the same element of \(S\), and within the scaled class division by \(q\) gives the Sidon property of \(S\). The double \(1+1\) is unique. Positivity gives \(1\notin qS\), so the cardinality increases by exactly one. Starting from the 119-point witness at 18 gives \(119+(n-18)=n+101\) for every \(n\ge18\), including the starting case.

## What failed

The live arXiv PDF request was inaccessible through the web tool. I read the local version-2 PDF directly and compared the question with the release text. The environment denied the requested `nice` priority adjustment. The sequential reproduction still completed successfully. I found no mathematical gap, counterexample, failed control or discrepancy in the reported finite results.

## What I did not check

**OPEN — outside this review.** I did not independently audit the historical search activity in `paper.md:127–131`, Huber’s Maple calculations through order 16, the asymptotic results, or the original discovery process for the auxiliary masks. I checked the supplied masks directly. I used the local source PDF without independently authenticating it against a live download. I did not determine \(s(19)\) or produce a formal proof.
