# Independent referee report — Packing Boolean intervals across three consecutive ranks near the center, an earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-274](../papers/boolean-interval-packing/paper.md) in a separate session of the same kind of system as the author. The reviewer found that the second row already covers (10,4). Another separate OpenAI Codex session checked the corrected case count, the index shift and the joining argument. The full revision was not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `2f54226f0472accfe287d2ba5ba37ee9f11f5437b192f646bfbf4d9d543c38e7`.

CORRECT

## Results

**PROVED — CORRECT, `paper.md` lines 9, 25–29, 91.** In the central range \((3\ell+4)/2<n<3\ell+2\), put \(k=\ell+1\). For \(|n-2k|\le4\), the maximum number of pairwise disjoint maximal intervals is
\[
\nu_{n;k-1,k+1}=\left\lfloor\frac{\binom nk}{2}\right\rfloor .
\]
The proof is computer-assisted. I independently verified every required certificate and found the reduction from arbitrary dimensions to the finite cases valid. The additional equality \(\nu_{19;6,8}=25{,}194\) also holds.

**COMPUTED — CORRECT, lines 80–91.** My independent checker accepted all 134 local cases and all three direct cases. It checked 704,525 local intervals and 25,316 direct intervals, for **729,841 intervals in total**. I also assembled and checked complete packings for all four parameter rows with \(0\le s\le3\).

**OPEN — CORRECT, lines 9, 93.** The argument leaves the general central range \(5\le d\le k-2\) after complementation, where \(d=n-2k\). The first pair in this range beyond the cited finite cutoff is \((24,9)\). The report accurately limits its conclusion.

## Claim-by-claim review

### 1. Source, definitions and counting bound

**PROVED — CORRECT, lines 13–23, 31, 97–98.** I read the source PDFs supplied alongside the release. Dong and Mao v2, p. 1, define maximality by the two endpoint ranks and require pairwise disjointness as families of sets. Section 4.2, pp. 9–10, gives the three-term bound and asks Problem 4.2 with exactly the two strict inequalities in the paper. Theorem 1.2 on p. 2 has threshold \(n\ge(\ell+1)r+\ell\), which gives \(3\ell+2\) at \(r=2\). Substituting \(n-\ell-2\) for \(\ell\) gives \(2n\le3\ell+4\) at the opposite end. The first-page note supports the attribution concerning Stanley depth. [Dong and Mao, v2](https://arxiv.org/pdf/2607.04794v2#page=10)

For a bottom \(D\) of size \(k-1\) and a top \(T\supset D\) of size \(k+1\), write \(T\setminus D=\{a,b\}\). The interval consists exactly of
\[
D,\quad D\cup\{a\},\quad D\cup\{b\},\quad T.
\]
The two middle sets have intersection \(D\) and union \(T\). Conversely, two \(k\)-sets with symmetric difference of size two give this interval. Since the three ranks are distinct, checking disjointness separately at each rank is sufficient. Counting at each rank gives precisely the stated minimum.

The ratios of the middle cardinality to the lower and upper cardinalities are
\[
\frac{n-k+1}{k},\qquad \frac{k+1}{n-k}.
\]
Both are below two exactly when \(n<3k-1\) and \(2n>3k+1\). Thus the floored half-middle bound attains the minimum in this range. Complementing all sets sends \([D,T]\) to \([T^c,D^c]\) and \(k\) to \(n-k\), preserving the packing size. For \(n=2k+d\), \(d\ge0\), the inequalities become \(k>d+1\) and \(k+2d>1\). The first implies the second, giving exactly \(k\ge d+2\).

**PROVED — CORRECT, lines 31, 93, 98, as statements about the cited source.** Zheng’s two unspecified positions give the two freely varying coordinates. With prescribed ones \(D\) and prescribed zeros \(Z\), the set of possible outputs is precisely \([D,[n]\setminus Z]\). Conversely each interval uniquely specifies those ones, zeros and free positions. This preserves disjointness in both directions. I checked §I.B, §VIII, equation (20), Corollary 11 on p. 23 and the finite-construction statement on p. 24. The latter reports equality for all 70 central pairs through \(n=23\). The local PDF’s MD5 matched the supplied Zenodo record, `3716e09e481c169a0140273571099952`. [Zheng, §§I.B and VIII](https://doi.org/10.5281/zenodo.25117561)

**COMPUTED — CORRECT, lines 31, 93.** Enumerating \(4\le n\le23\), \(1\le k<n\), with \(3k+1<2n\) and \(n<3k-1\), gave 70 pairs, 40 with \(2k\le n\), and a sum of 3,626,910 target intervals over those 40 representatives. These agree with Zheng’s reported parameter and interval counts. All three direct cases fall in that range.

### 2. Balanced case and the fixed-point limitation

**PROVED — CORRECT, line 35.** On \(2k-1\) points a \((k-1)\)-set has \(k\) immediate supersets and a \(k\)-set has \(k\) immediate subsets. For any lower family \(F\), counting incident edges gives \(k|F|\le k|N(F)|\). Hall’s theorem gives a matching covering the lower side. The two sides have equal cardinality by complementation, so it is perfect.

For a matched pair \(S\subset f(S)\), the interval \([S,f(S)\cup\{z\}]\) has middles \(S\cup\{z\}\) and \(f(S)\). These cover respectively all middle sets containing and avoiding \(z\), each once. The matching makes the bottoms and tops separately injective. Hence the packing attains \(\binom{2k-1}{k-1}=\binom{2k}{k}/2\).

If every exchange involves \(z\), each interval consumes a distinct middle set containing \(z\). For \((7,3)\) this caps the count at \(\binom62=15\), below \(\lfloor35/2\rfloor=17\).

### 3. Local condition and finite reduction

**PROVED — CORRECT, lines 39–42.** A Boolean part \(S\) of size \(i\) forces index \(j=r+h-i\). The constraint \(0\le j\le2h+1\) gives \(r-h-1\le i\le r+h\). Intersecting with \([0,m]\) proves the displayed \(N_h\). If both added points are chain coordinates, the middle obtained by adding just the later coordinate lacks the earlier one and fails the prefix condition. Checking all four vertices excludes this case.

**PROVED — CORRECT, lines 44–52.** The common part of \(A_i\) has \(r-1\) elements and contains \(0\) because \(r\ge2\). The four special indices run from \(r-1\) to \(r+2\le m-1\). Consequently the \(A_i\) are distinct \(r\)-sets and the \(B_i\) are distinct \((r-1)\)-sets. The two reserved ranks are \(r+h-1,r+h+1\), and both types of omission have rank \(r+h\). The prescribed omissions are distinct, including across the two sides because their indices differ. Any bijection from the canonical color lists to the requested disjoint lists extends to a permutation of the four special coordinates fixing the common part and every chain coordinate.

Let \(h_0=m-r\). Then \(2h_0+1\ge m\) by \(2r\le m+1\). At \(h_0\), every \(S\subseteq M\) occurs at middle index \(m-|S|\). For \(h=h_0+t\), \(t\ge0\), map \((S,j)\) to \((S,j+t)\). This fits because the new maximum index is \(2h_0+1+2t\). On actual sets the map adjoins a fixed prefix of \(t\) new points and relabels the old chain points in the next positions. It preserves inclusion, endpoint differences, all four vertices and disjointness. The two special indices become \(h,h+1\). Every new middle has index \(m-|S|+t\), so the image covers the entire new middle rank apart from the intended omissions. In particular \(N_h=2^m\) throughout this tail, and the required parities agree.

**COMPUTED — CORRECT, line 52.** I shifted all five admissible terminal certificates in each row by both \(t=1\) and \(t=4\), giving 40 tests. I checked prefix membership, disjointness, reservations and coverage by iterating all \(2^m\) Boolean parts in each test. All passed.

### 4. Joining the cells

**PROVED — CORRECT, lines 56–64.** Suppose an old saturated chain has endpoint ranks \(a,b\) with \(a+b=D\). The first new chain has endpoint ranks \(a,b+1\). When the second is nonempty its endpoint ranks are \(a+1,b\). Each has sum \(D+1\), and the two together use every old set once without the new point and once with it. A singleton old chain produces just the first chain. Induction from dimension zero proves the required partition.

In dimension \(2s+1\) a symmetric chain starts at \(s-h\) and ends at \(s+1+h\) for some \(0\le h\le s\). It has \(2h+2\) members. Removing its fixed starting set leaves the prefixes of its successive added points. A global middle set in that cell has local rank \(k-(s-h)=r+h\). Each cell has exactly one member at each of ranks \(s,s+1\) on the chain side. Thus the cells partition the cube and their middle counts sum to \(\binom nk\).

**PROVED — CORRECT, lines 66, 99.** Mütze’s theorem concerns bitstrings of length \(2s+1\) of weights \(s,s+1\) with Hamming distance one as adjacency, exactly the inclusion graph used here for every \(s\ge1\). Identifying the middle pair of each chain preserves connectivity because the image of each cycle path is a walk. This works even if the pair being identified is not an edge of the cycle. Removing loops preserves connectivity between distinct cells. Taking a spanning tree retains at most the original two incidences at each individual \(L\) and \(U\), provided each retained edge keeps its original endpoints, as specified. Parallel edges cause no difficulty. At \(s=0\) there is just one chain. [Mütze, *Proof of the middle levels conjecture*](https://arxiv.org/abs/1404.4442)

**PROVED — CORRECT, lines 68–70.** For a cell \(v\), let \(T_v\) be the sum of the middle counts over its rooted subtree, and let \(N_v\) be its own count. At a nonroot vertex the selected degree modulo two is
\[
T_v+\sum_{w\text{ child of }v}T_w
\equiv N_v\pmod2.
\]
At the root the fictitious incidence contributes \(T_{\rm root}\bmod2\), giving the same identity. The leaf root has at most one actual incidence, so even if it already uses \(L\), adding the fictitious lower incidence respects the cap of two. A sole root has no actual edges.

At the root assign distinct colors to all selected incidences, including the fictitious one. At each subsequent vertex there is at most one previously colored incidence, and at most four in total. Assign distinct available colors to the rest. This also works when its parent edge was unselected. Thus \(P,Q\) are disjoint, each has size at most two, and \(N_v-|P|-|Q|\) is even. These are exactly the hypotheses verified locally.

**PROVED — CORRECT, lines 70–76.** For an original inclusion \(L\subset U'\) joining distinct cells, let \(a\) be the unique point of \(U'\setminus L\). Its bridge of color \(i\) has all four sets
\[
B_i\cup L,\qquad A_i\cup L,\qquad B_i\cup U',\qquad A_i\cup U'.
\]
The two added points are \(0\in M\) and \(a\notin M\). The first cell supplies its reserved bottom and omitted lower-side middle. The second supplies its omitted upper-side middle and reserved top. Reserving both endpoints for every used color is sufficient even though each incidence consumes just one endpoint. The extra reservations impose no coverage requirement at those ranks.

Within a cell, incidences on the same side have distinct colors and hence distinct Boolean parts at each relevant rank. Opposite sides have different chain projections. Across cells each chain projection belongs to a unique chain. These facts exclude all collisions, including between two bridges. Every real incidence fills its one omitted middle, and the sole possible fictitious incidence leaves exactly one uncovered. Thus the number of intervals is \(\lfloor\binom nk/2\rfloor\).

**COMPUTED — CORRECT, lines 56–76, independent assembly tests.** I constructed the symmetric chains, built a tree directly from middle-rank inclusions respecting the two incidences per side, rerooted it at a leaf, applied the parity and coloring rules, embedded the certificates and inserted the bridges. I checked all four actual cube vertices of every resulting interval in one shared occupancy array per instance. The table gives the interval count with the number of bridges in parentheses.

| \(d\) | \(s=0\) | \(s=1\) | \(s=2\) | \(s=3\) |
|---:|---:|---:|---:|---:|
| 1 | 63 (0) | 231 (0) | 858 (0) | 3,217 (3) |
| 2 | 105 (0) | 396 (0) | 1,501 (2) | 5,720 (6) |
| 3 | 643 (0) | 2,502 (1) | 9,724 (8) | 37,791 (23) |
| 4 | 4,004 (0) | 15,912 (0) | 62,985 (0) | 248,710 (0) |

For example, \((m,r,s)=(12,5,1)\) gives \((n,k)=(15,6)\). The three chain lengths are \(4,2,2\), with middle counts \(2431,1287,1287\). Their sum is \(5005\). One bridge joins two odd cells and the remaining odd cell has the fictitious omission. The local intervals number \(1215+643+643=2501\). The bridge gives \(2502=\lfloor5005/2\rfloor\), leaving one middle set. The test checked the embedded endpoints and middles as well as this count.

### 5. Certificates, verifier and coverage of the theorem

**COMPUTED — CORRECT, lines 80–89, `programs/check.py` lines 15–101, `output/check.txt` lines 1–9.** I wrote `audit.py` from the definitions before reading the distributed checker. It generated the middle universe by varying the prefix length and Boolean mask, selected cases by the parity of that universe, and removed each expected header from a dictionary exactly once. It preoccupied the two reserved endpoints for each color and deleted the prescribed middle sets from the required universe.

For each nested endpoint pair \(x,y\) of the required weights, my final check used the least set bit \(e\) of \(y-x\) to form \(u=x+e,\ v=y-e\). It checked \(u\ne v,\ u\mathbin{\&}v=x,\ u\mathbin{|}v=y\). All four masks had to be in range, have prefix high bits and avoid a single occupancy set containing all previously used vertices and reservations. Each local middle had to be removed successfully from the required universe, which had to end empty. Direct cases were checked against the floor bound and independently scanned for missing middle sets.

| \(d\) | \((m,r)\) | Checked \(h\) | \(h\) with odd \(N_h\) | Cases | Intervals |
|---:|---:|---:|---|---:|---:|
| 1 | (8,4) | 0–4 | 3 | 24 | 2,581 |
| 2 | (9,4) | 0–5 | 2, 4 | 28 | 5,914 |
| 3 | (12,5) | 0–7 | 0, 1, 2, 4, 5, 6 | 34 | 58,100 |
| 4 | (15,6) | 0–9 | 6, 8 | 48 | 637,930 |
| **Total** | | | | **134** | **704,525** |

For even \(N_h\), the admissible pairs are \((0,0),(0,2),(1,1),(2,0),(2,2)\). For odd \(N_h\), they are \((0,1),(1,0),(1,2),(2,1)\). This gives the case counts independently of the file headers.

| \((n,k)\) | Middle sets | Intervals | Uncovered middle sets |
|---:|---:|---:|---|
| (7,3) | 35 | 17 | `0x52`, or \(\{2,5,7\}\) in one-based notation |
| (10,4) | 210 | 105 | None |
| (19,7) | 50,388 | 25,194 | None |

**PROVED — CORRECT, `programs/check.py` lines 15–58, 61–102.** The supplied verifier independently enforces containment and both ranks. Their difference makes `delta` a two-bit mask. The submask iteration visits both bits together, each singleton and zero, so the prefix check includes both endpoints and both middles. Prefix membership also excludes out-of-range high bits. Separate endpoint sets suffice because the ranks differ. Deletion from `unused` disallows repeated middles and its final size enforces coverage. In `local`, subtracting one clears precisely bit zero because the low \(r-1\) bits of \(A_i\) are all set. The header comparisons, inclusive \(h\) loop, parity filter, count checks and final exhaustion test cover the exact required list. The direct calls use length zero and slack \(\binom nk\bmod2\).

**COMPUTED — CORRECT, `programs/check.py` lines 105–139, `README.md` lines 7–13, `run_checks.sh` lines 1–11.** I reran the distributed Python verifier and compared its captured output with the saved transcript. They matched exactly. I independently recomputed all six SHA-256 values in the manifest and verified the executable mode of the wrapper.

The positive control has endpoint pairs \((1,7),(8,13),(2,14)\) with middle pairs \((3,5),(9,12),(6,10)\), covering all six weight-two masks. The nine negative controls triggered the specified failures for short coverage, repeated bottom, repeated middle, bad shape, repeated top, nonprefix chain vertex, reserved top, reserved bottom and forbidden middle. In particular, \([0,12]\) with two Boolean and two chain bits has a middle mask \(8\) whose chain bits are `10`. This detects a checker that accepts the two prefix endpoints alone.

**PROVED — CORRECT, lines 25–29, 91–93.** For each row, \(s=k-r\) gives \(n=m+2s+1=2k+d\). The lower limits are as follows.

| \(d\) | First central \(k=d+2\) | First \(k\) covered by the row | Direct cases needed |
|---:|---:|---:|---|
| 1 | 3 | 4 | (7,3) |
| 2 | 4 | 4 | None |
| 3 | 5 | 5 | None |
| 4 | 6 | 6 | None |

The direct case \((10,4)\) is redundant. **Line 91 contains a minor enumeration error** in saying that both \((7,3)\) and \((10,4)\) remain after applying the lemma. For \((10,4)\), the second row has \(m=9,r=4,s=0\), and its \(h=p=q=0\) certificate already gives 105 intervals. My assembly test reproduced this case. Replace the sentence with “Only \((7,3)\) remains. We also verify \((10,4)\) directly.” The extra direct check is valid, and the error leaves every case of the theorem covered.

For \((19,7)\), \(d=5=k-2\), so this genuinely lies beyond the four differences and has \(\binom{19}{7}/2=25{,}194\). For \(n=24\), the remaining range requires \(k\ge\lceil26/3\rceil=9\) and \(k\le\lfloor19/2\rfloor=9\), proving the stated first pair beyond the cutoff.

## What failed

**WRONG — PROVED, `paper.md` line 91, only the assertion that two cases remain.** The counterexample to that enumeration is \((10,4)=(9+2\cdot0+1,4+0)\). It satisfies every hypothesis of the second row and the joining lemma. The table above gives the complete correction. The theorem, the three direct counts and the abstract’s central-range conclusion survive this correction.

**CORRECT — PROVED, lines 9, 25–29.** I read the abstract’s equality in the central range specified in its opening sentence. To make the scope explicit in isolation, the second sentence could say “In that range we prove equality for \(|n-2k|\le4\).” The central restriction matters for the half-middle formula. For example, at \((5,1)\) the unique possible bottom is \(\varnothing\), so the maximum is one, attained by \([\varnothing,\{1,2\}]\), while \(\lfloor\binom51/2\rfloor=2\).

**COMPUTED — Source access.** The web tool could not retrieve the Dong–Mao PDF or the Zheng DOI landing page directly. I read the available local PDFs, checked the arXiv version printed in the first and matched the second against the deposited-file checksum in the local record. The middle-levels source was accessible online.

## What I did not check

- I used Hall’s theorem and the published middle levels theorem. I did not reprove the latter or audit the proofs of the external results attributed to Dong–Mao and Zheng.
- I did not run Zheng’s supplement or independently construct all 70 packings through \(n=23\). I checked the reported scope, parameter counts and target sum.
- I did not rerun the heuristic certificate search. I verified the supplied endpoints directly.
- I checked the shell wrapper by inspection and ran its digest and transcript checks independently. I did not execute the wrapper itself or test multiple Python versions.
- I did not reproduce the historical searches listed on line 101. The explicit assembly tests covered \(0\le s\le3\), and the extra shift tests covered offsets \(1,4\). The arguments above establish the extensions to arbitrary \(s\) and \(h\).
