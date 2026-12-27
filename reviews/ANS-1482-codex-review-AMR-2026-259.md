# Independent referee report — Pure threshold words on 28 letters and all alphabets of size at least 640, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-259](../papers/pure-threshold-words/paper.md) in a separate session of the same kind of system as the author. The reviewer found the proof correct and independently checked the 28-letter certificate. No repair was needed. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `2ca473eb598780e64c44ffa50c88b9eb7c237119e28bde784e0e9028baaee1a7`.

CORRECT

**PROVED — CORRECT.** The construction satisfies all three hypotheses of Theorem 4 for every \(n\ge640\), including both parities. The proof covers the endpoint \(h=n-1=639\), overlapping matches, and binary windows that reuse random choices. The counting argument gives the stated bound at every positive integer length.

**COMPUTED — CORRECT.** The supplied 58 blocks give 29 disjoint two-element families for \(n=28\). I independently checked all 3,248 ordered compatible joins and all 782,130 binary window descriptions. I found zero impure joins and zero conflicting residues. The two length margins are 2,189 and 776.

**PROVED — CORRECT.** Combining these results with source-word existence gives
\[
C_{U_n}(\ell)\ge 2^{\ell/K},\qquad
K=
\begin{cases}
2(n-1)^2 & n\ge640,\\
6500 & n=28,
\end{cases}
\qquad \ell\ge1.
\]
The result answers the sufficiently-large-even question and supplies the particular witness requested for 28. [Gruznov, p. 6, “Further questions”](https://arxiv.org/pdf/2612.29453#page=6)

**OPEN — CORRECT as a statement of scope.** The paper leaves the even sizes \(30\) through \(638\), the minimum cutoff, and the optimization problem at fixed \(n,s\) untreated. The theorem makes no assertion about those cases or optima.

## 1. Source, definitions, and descent

### PROVED — CORRECT. Question and scope

`paper.md`, lines 1–27, 159–161, 172.

I read the source definitions, decoder, Theorem 4 and its proof, the counting argument, and the questions on page 6. The quoted question has the correct quantifier and asks about the same criterion. The next sentence specifies 29 pairwise disjoint two-element families for 28. The paper takes \(s=n+1\) and two blocks per family in both applications. Its assertion for both parities follows from a construction using every integer \(h\ge639\). The title, theorem, introductory summary, and closing description agree. [Gruznov, pp. 1–4 and 6](https://arxiv.org/pdf/2612.29453)

The historical summaries match Theorem 1 and the attribution in the introduction of [1]. Theorem 2 of [3] concerns \(T_n\). Its statement allows equality at higher least periods, which matters for the present question. In particular a match of length two at distance \(2h\) gives a span of length \(2h+2\) and period \(2h\). If this period is least, purity fails at equality. A smaller period gives an exponent strictly above threshold. [Gruznov, p. 2](https://arxiv.org/pdf/2612.29453#page=2) · [Currie, Mol and Rampersad, Theorem 2](https://cs.uwaterloo.ca/journals/JIS/VOL23/Mol/mol2.pdf#page=3)

### PROVED — CORRECT. Match test and decoder

`paper.md`, lines 25, 31–39.

A match at distance \(p\) of length \(r\) gives a factor of length \(p+r\) with period \(p\). Its exponent is at least \(1+r/p\), strictly larger if the least period is smaller. Thus \(hr>p\) violates the threshold, and \(hr=p\) in a pure word requires \(p=h\), hence \(r=1\). Conversely, any violating factor of length \(v\) and least period \(p\) has \(v>p\) and gives a match with \(r=v-p\). This proves both tests, including overlapping copies. Even the allowed match \((h,1)\) cannot conceal a smaller least period, since that period would itself yield a forbidden match.

The queue and spare always contain distinct letters. The two choices at the first differing bit emit different letters. Every update commutes with a permutation of the alphabet, so changing the initial state relabels the entire output consistently. After \(h\) steps the emitted letter is at the front. Consequently, for \(i\ge h\),
\[
x_i=0\iff w_i=w_{i-h}.
\]
In a match, both comparisons defining this identity agree at \(i\) and \(i+p\) for \(t+h\le i<t+r\). This proves the binary interval identity. The convention agrees with the source, including the example \(\gamma_5(10)=53\). [Gruznov, §2 and Lemma 3](https://arxiv.org/pdf/2612.29453#page=3)

### PROVED — CORRECT. All cases of the descent

`paper.md`, lines 41–55.

The ordered joins, congruence test, separate prefix and suffix maxima, aligned interval maximum, and weak and strict length inequalities agree with [Theorem 4](https://arxiv.org/pdf/2612.29453#page=3).

Adjacent source letters differ because a square of one letter exceeds the source threshold. Starting at offset at most \(K-1\), an interval of length at most \(K+1\) ends at or before the end of the second block. A compatible continuation can be appended for an interval in the final block, including a one-block input. The empty input has no match. Relabelling permits the chosen pair to be decoded in isolation.

For a potential violation \(p\le hr\) with \(r\le D\), the span is at most \(nr\le nD\le K+1\). Test 1 therefore admits only \((h,1)\).

For \(r>D\), the binary interval \(I=[t+h,t+r)\) has length at least \(S\). Its first \(S\) bits and those of \(I+p\) each fit in a pair since \(S\le D\le K+1\). The pair origins are multiples of \(K\), so test 2 forces \(p=qK\), \(q\ge1\).

Every fully covered block agrees with the translated block at all offsets. Disjointness of the families forces the corresponding source letters to agree. Only the two ends can be unequal, so the agreeing indices form one interval, possibly empty. If its length is \(e>0\), the source match gives \(q\ge(s-1)e\ge ne\), even if the source copies overlap. If \(e=0\), use \(q\ge1\).

When \(I\) meets several blocks, unequal first and last indices contribute at most a suffix of length \(b\) and a prefix of length \(a\). When it meets one unequal block, the interval can be wholly internal and contributes at most \(c\). Every equal-letter index contributes at most \(K\), including when its two chosen blocks differ. Therefore
\[
r-h\le eK+L,\qquad
hr\le heK+h(L+h)<(he+1)K\le qK=p.
\]
For the last inequality, \(ne=he+e\ge he+1\) when \(e\ge1\). This contradicts the proposed violation and completes the descent.

### PROVED — CORRECT. Counting at every length

`paper.md`, lines 13–25, 55–57.

For each application, \(s=n+1\ge27\). The cited existence theorem gives arbitrarily long source words, and prefixes give each desired length. Fix a source word of length \(\ell\). Independent choices at its \(\ell\) positions yield \(2^\ell\) different binary strings by fixed-length cutting, and injectivity gives as many pure outputs of length \(K\ell\). Cutting each into \(K\) consecutive factors of length \(\ell\) is injective into the \(K\)-fold product of the length-\(\ell\) language. Thus
\[
C_{U_n}(\ell)^K\ge C_{U_n}(K\ell)\ge2^\ell.
\]
All counts are positive. Factor closure gives subadditivity of their logarithms, hence the growth-rate limit and the claimed lower bound. [Currie and Rampersad, *Dejean’s conjecture holds for \(N\ge27\)*](https://www.numdam.org/item/10.1051/ita/2009017.pdf)

## 2. Infinite range

### PROVED — CORRECT. Rows and return times

`paper.md`, lines 61–73.

The padding lengths \(0,6,2,3,4\) have residues \(0,1,2,3,4\) modulo five. The remaining length is a nonnegative multiple of five. The tile and padding boundaries repeat every \(h\) positions. Each piece starts with zero and ends with one, with no `00` or `111` internally or across a join.

An emitted letter cannot recur before \(h\) steps. When it reaches the front, a zero emits it immediately. A one moves it to the spare, where the next one emits it. The possible additional delays are \(0,1,2\), since `00` is absent. Extending to the right preserves every previously decoded letter.

For \(r<S=\lceil h/2\rceil\) and \(p\le hr\), each corresponding pair of letters is separated by \(q\) successive returns with \(1\le q\le r\). Thus
\[
qh\le p\le qh+2q,\qquad 2q\le2r<h.
\]
For odd \(h\), \(2r\le h-1\). For even \(h\), \(2r\le h-2\). Hence every pair uses the same \(q=\lfloor p/h\rfloor\). If \(d=p-qh=0\), every delay vanishes. Two adjacent matched positions would require adjacent zero bits at their first return. Thus \(r=1\), forcing \(q=1\) and \(p=h\).

### PROVED — CORRECT. Marks, backward returns, and the last short cases

`paper.md`, lines 75–77.

If \(d>0\), then \(r\ge q+1\). A marked first-copy position \(i\) has zeros at \(i+h,\ldots,i+qh\) in steps of \(h\). These give exactly its next \(q\) occurrences, contrary to the distance \(qh+d\). For a marked second-copy position \(j\), the zero at \(j\) gives its immediately preceding occurrence at \(j-h\), since spacing is at least \(h\). Repeat at \(j-h,\ldots,j-(q-1)h\). All the bits used have index at least \(h\), since \(j\ge qh+d\). This locates the \(q\)-th predecessor at \(j-qh\), again a contradiction. Both copies avoid marks. Hence \(r\le4\) and \(q\le3\).

For \(q=1\), equality of two adjacent delays of 0 requires `00`, equality of two delays of 1 requires `111`, and a delay of 2 is followed by 0. This excludes \(r\ge2\).

For \(q=2,3\), a first copy of length at least three can occupy only offsets \(1,\ldots,4\) in a gap of five. The following row has a tile at the same location. Reading its offsets \(1,\ldots,4\) and the following marked zero gives

| Tile | First-return delays | Triples of delays |
|---|---|---|
| `01011` | \(2,0,1,2\) | \(2,0,1\) and \(0,1,2\) |
| `01101` | \(1,2,0,2\) | \(1,2,0\) and \(2,0,2\) |

A first delay of 2 forces \(d\ge2\), and a first delay of 0 forces \(d\le2(q-1)\le4\). For the triple at offsets \(1,2,3\), the shifts \(2,3,4\) produce \(3,4,5\), \(4,5,6\), \(5,6,7\). For the triple at \(2,3,4\), they produce \(4,5,6\), \(5,6,7\), \(6,7,8\). All contain 5. Adding \(qh\) preserves the mark there, contradicting avoidance in the second copy. This covers both triples, the length-four case, and a gap ending at the row boundary.

### PROVED — CORRECT. Coin count and decoded matches

`paper.md`, lines 81–89.

A window of length \(S<h-6\) can meet at most one padding region. Deleting that region joins complete tile streams at a tile boundary, possibly leaving partial tiles at the two outer ends. Among the remaining at least \(S-6\) consecutive tile-stream positions, each five consecutive positions contains one offset-2 bit. This gives at least \(m=\lfloor(S-6)/5\rfloor\) distinct coins.

In a compatible join each tile occurrence uses a fresh coin. For separation below \(h\), the first letters already differ. For separation at least \(h\), the first window has been decoded before the second starts since \(S\le h\). At each offset-2 position in the second window, the coin has not appeared earlier, and the front and spare are distinct. Conditional on the past, at most one outcome emits the required letter. Iterating gives probability at most \(2^{-m}\). This argument still applies if other bits of the second window depend on previous coins.

There are fewer than \(M^2\) ordered compatible joins and fewer than \((2K)^2/2\) unordered pairs of distinct starts per join. A longer match contains an equal length-\(S\) prefix. Thus the stated event count and the deduction of test 1 hold.

### PROVED — CORRECT. Synchronization with shared coins

`paper.md`, lines 93–107.

The internal starts are \(0,\ldots,K-S\). Crossing starts are \(K-S+1,\ldots,K-1\). The second block's internal starts duplicate the corresponding single-label descriptions modulo \(K\). These cases give the asserted upper bound \(W\).

For equal internal offsets in different labels, conditioning on one window leaves at least \(m\) fresh coins in the other. Excluding such equalities forces distinct blocks and \(a,b,c\le S-1\). Equal-residue crossing comparisons impose no extra condition.

For distinct residues, interchange the descriptions if necessary to obtain the directed difference \(-d\bmod K\), \(1\le d\le K/2\). Expose all coins except those whose offset-2 positions are in the first window. If its start is \(u\), a saved coin at position \(j\) can affect only residues \(u+j\) and \(u+j+1\). The second bit at position \(i\) has residue \(u-d+i\). Dependence on that coin therefore requires
\[
j\equiv i-d\quad\text{or}\quad j\equiv i-d-1\pmod K.
\]
Both expressions are strictly below \(i\). Wrapping a negative expression gives at least \(K/2-1>S-1\), outside the window. Thus any saved coin used on the right has \(j<i\). Label agreement can only reduce the possible dependencies. This includes a crossing in either direction, a shared label in opposite roles, displacement one, and displacement \(K/2\).

At each saved position the first bit is the coin itself. Processing these positions in increasing order leaves at most one successful assignment to all saved coins. The conditional probability is at most \(2^{-m}\), and the bound survives averaging. There are at most \(W^2/2\) comparisons. No independence between comparison events is required.

### PROVED — CORRECT. Union bound, boundary, and lengths

`paper.md`, lines 111–130.

For \(h\ge639\), \(M=2h+4\le2.1h\) and \(S\le(h+1)/2\le0.501h\). Therefore
\[
W\le MK+M^2S
 \le (4.2+4.41\cdot0.501)h^3
 =6.40941h^3<7h^3.
\]
The total failure probability is bounded above by
\[
\frac{M^2(2K)^2+W^2}{2}\,2^{-m}
<59.78h^6\,2^{-m}<64h^6\,2^{-m}.
\]
At \(h=639\), \(S=320\) and \(m=62\). At \(h=640\), \(m=62\) again. Both pass since
\[
64\cdot640^6=5^6\,2^{48}<2^{62}
\]
by \(15625<16384\). For \(h\ge640\), the largest remainder on division of \(S-6\) by five is four, giving \(m\ge(S-10)/5\ge(h-20)/10\). The tenth power of the ratio of successive values of \(2^{(h-20)/10}/h^6\) is \(2/(1+1/h)^{60}>1\), because
\[
(1+1/h)^{60}\le\sum_{j\ge0}(60/h)^j
=\frac{h}{h-60}<2.
\]
This proves positive success probability for every claimed \(h\).

Finally \(L\le2S-2\le h-1\). Since \(D\le(3h-1)/2\),
\[
2h^2-\frac{(h+1)(3h-1)}2=\frac{(h-1)^2}{2}\ge0,\qquad
K-h(L+h)\ge h>0.
\]
All tests are decidable on a finite assignment, so lexicographic enumeration terminates for each fixed \(h\) in range. No uniform bound on the search time is needed.

## 3. Finite certificate and programs

### COMPUTED — CORRECT. Independent verification at 28

`paper.md`, lines 134–151. `programs/pairs.cpp`, lines 20–60, 74–95, 116–148.

I wrote `independent.cpp` using a ring of \(h\) slots and one spare. At step \(i\) the slot \(i\bmod h\) holds the front. I exchanged that slot with the spare on a one and emitted the slot. This implements a single decoder over the whole join.

For purity I sorted the suffixes of each decoded word and computed adjacent longest common prefixes. For each \(r\) from 1 through the maximum such length, I cut the sorted list wherever the adjacent common prefix was shorter than \(r\). Each group with valid starts then contains exactly the occurrences of a single length-\(r\) factor, since suffixes beginning with a specified prefix form an interval. I scanned starts in increasing **text position** within each group, rejecting gaps \(p\le27r\) except \((27,1)\). For \(r\ge2\), if a pair violates the test, some consecutive gap in that text interval is at most the violating distance. For \(r=1\), every forbidden gap is strictly below 27 and has the same property. Any repeated factor contributes to an adjacent common prefix of at least its length. This proves coverage of the independent test.

For synchronization I sorted exact pairs of a 128-bit string and its offset, removing identical pairs. Consecutive entries with the same string would then exhibit two different offsets. I checked aligned agreement runs separately.

| Quantity | Independent result |
|---|---:|
| Distinct binary rows of length 6500 | 58 |
| Families of size two | 29 |
| Ordered compatible joins | 3,248 |
| Impure joins | 0 |
| Internal descriptions | 369,634 |
| Crossing descriptions | 412,496 |
| Total descriptions | 782,130 |
| Distinct window-offset pairs | 376,698 |
| Conflicting residues | 0 |
| \(a,b,c\) | \(95,90,95\) |
| \(L,D\) | \(185,154\) |
| \(6501-28\cdot154\) | 2,189 |
| \(6500-27(185+27)\) | 776 |

With zero-based indices, blocks 41 and 8 attain the prefix maximum 95, hence also the maximum aligned run. Blocks 14 and 6 attain the suffix maximum 90. The two maxima can come from different pairs. The absence of conflicting residues makes the number of distinct strings equal to the number of distinct window-offset pairs.

The supplied program's separate method is also sound. The single-letter and digram tables retain nearest earlier starts, with initial sentinels outside the rejection ranges. The linked list for each triple retains every earlier start. For fixed starts the longest match maximizes \(27r\), and the later start reaches the end first, so the extension loop includes every valid last letter. The full-string map checks every insertion against the stored residue. Internal offsets \(0\) through \(6372\) and crossing offsets \(6373\) through \(6499\) exhaust the possibilities. The run scan records a prefix only while all preceding positions agree, and the final run is exactly the suffix. These checks suffice for all three hypotheses.

### COMPUTED — CORRECT. Small words and negative controls

`paper.md`, line 155. `programs/pairs.cpp`, lines 62–72, 96–114.

I enumerated the \(\sum_{j=0}^{12}2^j=8191\) binary inputs for \(n=5\). For each nonempty output factor of length \(v\), I tried positive periods \(p\) in increasing order until its prefix and suffix of length \(v-p\) agreed. I rejected \(4v>5p\) or equality with \(p\ne4\). The independent suffix test agreed on all inputs, with 959 accepted including the empty input.

The supplied loop removes the leading one of each integer from 1 through 8191 and reads the other bits in reverse order. This covers each string exactly once, including the empty one. The literal period loop always terminates at latest at the factor length.

I also checked all three boundary examples.

- In the join of blocks 0 and 2, set bits 6499 and 6500 to zero. In one-based letter names the decoded digram at starts 6472 and 6499 is \((6,26)\) at both starts. Here \(p=27,r=2\), so \(27r=54>27\).
- Replace positions \([1,129)\) of block 1 by positions \([0,128)\) of block 0. The two internal windows now agree at residues 1 and 0. Each block can occur in a compatible join, for example followed by block 2.
- For \(L=213\), \(27(213+27)=6480<6500\). For \(L=214\), \(27(214+27)=6507>6500\). The other length test has margin 2,189 in both cases.

### COMPUTED — CORRECT. Row cases and integer ranges

`paper.md`, lines 156–157. `programs/rows.py`, lines 10–57.

I wrote `audit_rows.py` to enumerate the tile choices independently. For each gap I traversed the decoded sequence backwards, recording the full run of equal letters at that gap by extending the next run by one on equality and resetting it to zero otherwise. I tested the starts in the initial row using the match inequality.

| \(h\) | Four-row inputs | Starts per input | Gaps | Failures |
|---:|---:|---:|---:|---:|
| 12 | 256 | 12 | 1–42 | 0 |
| 13 | 256 | 13 | 1–45 | 0 |
| 14 | 256 | 14 | 1–48 | 0 |
| 15 | 4,096 | 15 | 1–51 | 0 |
| 16 | 256 | 16 | 1–54 | 0 |

For each \(h\), changing the first two supplied bits to `00` copied the first two queue letters at positions \(h,h+1\), giving \((t,p,r)=(0,h,2)\).

The supplied script uses a preceding row representing the initial queue. Its largest tested length is four. The latest exclusive endpoint is at most \((h-1)+(3h+6)+4=4h+9\le5h\). For \(p\ge h\), a forbidden match of length at least two contains a prefix of length \(\max(2,\lceil p/h\rceil)\). For \(p<h\), queue spacing already excludes a single repeated letter. Thus the script covers the finite claim.

I recomputed the integer event-count and length inequalities for every \(639\le h\le10000\), and also checked \(64h^6<2^m\) throughout. For \(639\le h\le700\) I counted window phases by incrementing every start whose cyclic window contains each offset-2 position. The minimum excess over \(m\) across this range was zero. At \(h=639\) the counts ranged from 63 to 64, and at \(h=640\) all were 64. The analytic proof supplies the universal quantifier.

### COMPUTED — CORRECT. Release integrity and transcripts

`README.md`, `run_checks.sh`, `SHA256SUMS`, `output/pairs.txt`, `output/rows.txt`.

I verified all eight listed SHA-256 digests. I compiled and ran the supplied C++ checker and ran the supplied Python checker serially, with generated files in the review folder. Both outputs agreed byte for byte with their distributed transcripts. I inspected the wrapper and ran its checks separately because it creates its temporary directory inside the release.

## 4. Scope and references

**PROVED — CORRECT.** `paper.md`, lines 159–168. The stated untreated even range follows from the two ranges proved. The source distinguishes the question about sufficiently large even alphabets, the sufficient 28-letter example, and the fixed-\(n,s\) optimization. The paper addresses the first two. I also checked the cited passage of [4] where verification is deferred. [Gruznov, p. 6](https://arxiv.org/pdf/2612.29453#page=6) · [Tunev, §3.4](https://arxiv.org/pdf/2512.24581#page=40)

## What failed

**COMPUTED.** My first independent checker missed the damaged `00` join. It compared neighboring suffixes in lexicographic order, which can miss the closest occurrences in text order. I replaced that step with the common-prefix grouping and text-order scan proved above. I also fixed an empty-input boundary error in the revised checker. I reran the full small-input comparison, all 3,248 joins, the window checks, and the damaged examples. The corrected checker rejected the damaged join. The supplied checker already uses text positions and detected it.

**PROVED.** I found no missing case, failed estimate, or unsupported mathematical conclusion in the stated theorem. The finite row tests cover restricted ranges exactly as described. The proof for \(h\ge639\) is independent of extrapolation from those tests.

## What I did not check

- I used the published source-word existence theorem. I did not independently reproduce its proof or computations.
- I did not rerun the discovery search for the 58 blocks, inspect discarded candidates, or verify the ancillary block collections of [1].
- I did not enumerate successful random assignments for \(h\ge639\), determine the smallest cutoff, optimize the family size and block length, or resolve the intervening even sizes.
- I did not reconstruct the historical search activity in line 163, audit the authorship and review-status statements, or verify every result cited by the background papers.
- I did not run `run_checks.sh` in the read-only release directory or formally verify the programs or proofs.
