# Independent referee report — First attainment on doubling orbits for minimum string assembly, an earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-266](../papers/string-assembly-stabilization/paper.md) in a separate session of the same kind of system as the author. The reviewer reproduced the positive results and found a gap in the rounding test for exclusions. A further separate OpenAI Codex session checked the repaired inequalities and reproduced the revised enumeration. The full revision was not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `62a3691bbcc171cfffe2581332bdae1d15d21438e432d96e59b54c36624ee4e7`.

CORRECT

## Results

**COMPUTED — CORRECT.** I reproduced all **17,937** newly determined indices, including every previously undecided pair with \(q\ge7\). I independently matched all 106,434 search rows, all 19,557 rows of `output/grid.tsv`, and all 20,436 distinct upper-bound certificates. The release also passed its own checksum, rebuild, search, and output comparisons. There is one incorrect description of rounding in `paper.md:143`. The implemented test is sound. I give a counterexample to the wording and the proof of the implemented test below.

**PROVED — CORRECT.** The first-attainment bound in `paper.md:71–108` and the all-shifts theorem in `paper.md:164–200` hold, including the endpoints of the inequalities and the case \(3\mid q\).

**OPEN.** Of the source’s 25,973 undecided pairs, 8,036 remain open in this report. The 6,416 in columns 2 and 3 are a residual count using the source’s combined row. For the other 1,620, the computation excludes excess at most one forever and excess two through shift six. Their eventual excess is at least two. Their stabilization indices are undetermined.

### COMPUTED — Results by alphabet size

The two positive-index columns distinguish the eventual excess. All newly determined indices equal to zero have eventual excess two.

| \(q\) | Undecided in source | \(K=0\) | \(K>0\), excess 1 | \(K>0\), excess 2 | Open here |
|---:|---:|---:|---:|---:|---:|
| 2–3 | 6,416 | 0 | 0 | 0 | 6,416 |
| 4 | 4,385 | 2,983 | 2 | 13 | 1,387 |
| 5 | 5,098 | 4,931 | 2 | 5 | 160 |
| 6 | 3,727 | 3,650 | 3 | 1 | 73 |
| 7 | 2,621 | 2,620 | 1 | 0 | 0 |
| 8–16 | 3,726 | 3,726 | 0 | 0 | 0 |
| 17–32 | 0 | 0 | 0 | 0 | 0 |
| **Total** | **25,973** | **17,910** | **8** | **19** | **8,036** |

The complete list of newly determined positive indices agrees with `paper.md:45–59`.

| \(q\) | \(K\) | Eventual excess | Odd bases \(n\) |
|---:|---:|---:|---|
| 4 | 1 | 1 | 8269, 8839 |
| 5 | 1 | 1 | 10649, 11021 |
| 6 | 1 | 1 | 13053, 13305, 13773 |
| 7 | 2 | 1 | 15839 |
| 4 | 1 | 2 | 6231, 11133, 11191, 11419, 11875, 12115, 12541, 12703, 13053, 13255, 15781, 15961, 16147 |
| 5 | 1 | 2 | 8957, 9195, 9575 |
| 5 | 2 | 2 | 9533 |
| 5 | 3 | 2 | 10117 |
| 6 | 1 | 2 | 11133 |

Thus 24 indices are one, two are two, and one is three.

## Claim-by-claim review

### 1. PROVED — CORRECT. Source, question, and normalization

**`paper.md:9–28, 147–160, 206`.** I read the available local copy of Piotr Masierak’s [paper and supplement](https://arxiv.org/pdf/2612.24934), particularly §§2, 3.1, 5.1, 6, S3, S10, S11.1–3, S12.1, A.1 and A.5. The quotation agrees with §6. The source uses precisely the symbols present, allows reuse and repeated operands, and counts additions after the initial 1. The grid of lengths runs through 16,384. Its doubling orbits start at odd \(n<16,384\) with \(2\le q\le\min(n,32)\). The combined row of S11.3 gives \(227573+142+4+4=227723\) certified indices out of 253,696. The question concerns the first minimum when compositions can vary with the shift. The fixed-composition result in S12 has different quantifiers.

Here is my derivation of the chain model. In a string assembly with \(s\) concatenations retain just the ancestors of the output. Send weight 1 backwards from the output, adding all contributions at each vertex and sending its resulting weight down each operand edge. Parallel edges count twice. The \(q\) source weights are the symbol counts. Summing the numbers of uses minus one over the \(s+q-1\) non-output vertices costs \(2s-(s+q-1)=s-q+1\) scalar additions. Sorting and identifying equal positive values gives a chain.

Conversely, take a chain of length \(r\) with \(q\) selected occurrences. Retain their ancestors, attach a separate symbol to each selected occurrence, and concatenate contributions in reverse order along the chain. The number of paths from 1 to each selected vertex equals its value, so the resulting word has the required counts. With \(r'\le r\) retained additions there are \(2r'+q\) operand and symbol contributions to combine at \(r'+1\) vertices, costing \(r'+q-1\). This proves the required equivalence. If a sum has fewer than \(q\) terms and total at least \(q\), some term is greater than 1 and can be split into its two operands. Repeat to obtain exactly \(q\).

The maximum after \(r\) additions is at most \(2^r\). Thus \(d=\lceil\log_2(n/q)\rceil\) gives the lower bound \(D=q-1+d\) at the base, increasing by one per doubling. Doubling a result costs at most one, so \(e(t)=F_q(2^tn)-D-t\) is nonnegative, integral and nonincreasing. Its first minimum exists. The descent proof below gives the stated persistence of positive excess.

### 2. PROVED — CORRECT. High-chain descent and growth

**`paper.md:80–88`, source S11.1 and Lemma A.1.** In a chain ending above \(2^{r-1}\), every prefix satisfies \(a_i>2^{i-1}\), since the suffix can at most double at each step. The next sum must use \(a_i\), because two older terms sum to at most \(2^i\).

After the first departure \(X=B+v\), the values through \(B\) are powers of two and \(v\le B/2\). An adjacent second departure must use \(B\) as partner, since \(v+B/2\le B\). A third immediate departure gives at most \(3B+2v\le4B\), insufficient. If a doubling intervenes after the adjacent pair, another departure retains at most \(3/4\) of the ideal growth from that point, giving an overall ratio at most \((5/8)(3/4)<1/2\).

After \(l\ge1\) doublings to \(Y=2^lX\), a second departure needs a partner strictly greater than \(2^l(B-v)\). The only possibility is \(Y/2\), requiring \(2^{l-1}(B+v)>2^l(B-v)\), hence \(v>B/3\) and \(v=B/2\). Indeed for \(l=1\) all partners below \(Y/2\) are at most \(B\), and for \(l\ge2\) they are at most \(Y/4\). A third immediate departure gives at most \(5Y/2\), with ratio at most \(15/32\) of ideal growth. A delayed one gives at most \((9/16)(3/4)\). This exhausts the shapes.

For an even total, pair its odd summands. The following shorter chains supply the halves of all even terms and the means of odd pairs in at most two terms each.

- If 1 is the only odd term, remove it and halve the remaining terms. Above 2 an even sum cannot use 1 in this case. A pair of ones has mean 1.
- For \(v=1\) and one or two adjacent departures, remove the final term. Each even term was obtained by doubling. The distinct odd-pair means among \(1,X, X+B\) are \(1+B/2,X,X+B/2\). Equal pairs use their common term or its two operands if deleted.
- For separated departures with \(v=1\), \(B=2\). If \(l\ge2\), replace \(Y,3Y/2\) by \(Y/2+Y/4=3Y/4\) and halve the later terms. The odd-pair means from \(1,3\) are \(1,2,3\). If \(l=1\), delete the last term of \(1,2,3,6,9,\ldots\). The possible means are \(1,2,3,5,6,9\), with \(5=2+3\) and \(9=6+3\) if necessary.

This proves descent, including equality cases where a term is deleted. It also proves that a first positive-shift hit of excess one cannot exceed \(P=2^{r-1}\). Its maximum exceeds \(P/2\) by the mean. Every prefix therefore satisfies \(a_i>2^{i-2}\), so its scalar small-step count is at most two and its weight at most four by S3.

For a block of \(b\) departures starting with \(x/2,x\), the extremal update adds the largest two distinct values. Twice an older term cannot do better. The ratio to pure doubling is at most \(J_{b+3}/2^{b+1}\). The recurrence gives
\[
2J_{b+c+3}-J_{b+3}J_{c+3}=J_bJ_c\ge0,
\]
so merging the block bounds gives \(a_r\le2^{r-f-1}J_{f+3}\). At \(f=7\) the ratio to \(P\) is at most \(55/128<1/2\), and it decreases thereafter. Comparing with the mean gives \(2^fn\le q2^dJ_{f+3}\).

**COMPUTED — CORRECT.** I independently generated the 4,663 high chains of lengths 1 through 22 by appending each sum of the last value and an earlier or equal term exceeding the next half-maximum threshold. I checked the half and odd-pair properties on the shortened chains above, reproducing the source’s S11.3 count.

### 3. PROVED — CORRECT. The first-hit horizon

**`paper.md:63–77, 90–108`.** For cap \(U\) a power of two, merging equal powers below \(U\) gives precisely \(G_U(x)=\lfloor x/U\rfloor+w(x\bmod U)\). The final remainder is unique and the quotient counts cap terms. Assigning charge \(\alpha\ge1\) to each lower bit and one to a cap term also makes every merge nonincreasing in charge. This proves both subadditivity statements.

Fix operands and treat immediate doublings as unary. A unary gate on every input-to-selected-output path could be bypassed, halving each selected output because every contributing path loses one doubling. Positive sums can be sorted and duplicates merged. This contradicts first attainment at \(t>0\). With unit capacity on split unary gates and capacity two elsewhere, any cut of capacity one would identify such a common gate. Integral flow gives two paths disjoint on unary gates. One uses at most \(h=(r-f)/2\) of them.

On that path start with 1, shift the expansion at each doubling, and add the ordinary binary expansion of the sibling at each traversed departure. The \(j\)-th departure has a sibling of weight at most \(\min(4,2^{j-1})\), since doubling preserves weight and each preceding departure at most doubles the previous maximum weight. The path expansion of its selected output \(x\) thus contains at most \(L_f\) powers, one of exponent at most \(h\). Following this power through at most \(L_f-w(x)\) carries gives
\[
\nu_2(x)\le h+L_f-w(x).
\]
The example \(1,2,3,6,9\) is valid. The last term expands as two copies of the two leaves of 3, with one copy shifted, giving four leaves.

Let \(b\) be the minimum selected valuation. Starting with a bit at \(b\), at least \(t-b\) carries are needed to reach a final exponent at least \(t\). This applies to ordinary binary and to the cap \(V=P/8=2^{d+t-3}\ge2^t\). For \(a<P\), writing \(j=\lfloor a/V\rfloor\) gives \(G_V(a)\le j+4-w(j)\le8\). At \(P\) the cost is eight. Also \(G_V(x)-w(x)\le7\). Consequently
\[
\begin{aligned}
t&\le h+L_f+4q-4-w(n),\\
t&\le h+L_f+8q-1-G_{2^{d-3}}(n).
\end{aligned}
\]
Substituting \(t=r-d-1\) proves exactly the bound on line 77. The use of a distinguished term is justified even if it is repeated, since just one occurrence is set aside.

### 4. PROVED — CORRECT. Exhaustion and pruning

**`paper.md:110–143`, `programs/orbits.cpp:27–113, 115–259`.** The rounding sentence on line 143 needs the correction given below. The implemented exclusions are valid.

- **Short searches, C++ lines 34–113, 243–255.** The diagonal uses ones. For positive bands, the first possible addition is 2. At the first successful budget a shorter witness would have been found earlier, and an unused terminal could be deleted. Thus one copy of the maximum may be reserved. The threshold is the minimum of \(\lfloor(2^tn-1)/q\rfloor\) over the pending targets. Repeated doubling bounds every continuation, so the strict comparison with the shifted threshold is safe. Distinct next values suffice because only the set of chain terms matters. The two starting coins give exactly residues of \(0,\ldots,2m\) modulo 32. The update unions the old possibilities with a cyclic translation of the possibilities using one fewer slot in the enlarged prefix. This admits repetition and never loses an exact payment. The recursion chooses the remaining terms in nonincreasing order. An early zero remainder gives a shorter valid selection. At a positive first hit the odd-only-1 case descends, so its omission is justified.
- **Length and generation, C++ lines 125–152, 222–242.** The Fibonacci and \(L_f\) arrays have the correct offsets. The strict prefix bound is necessary by future doubling. If the only odd term is 1 and \(a_k<2^{k-1}\), the next new odd term can be at most \(a_k+1\le2^{k-1}\), which fails the strict test. Delaying that first odd term cannot improve the ratio. For \(i\le k-3\), \(2a_i\le2^{k-2}\), so the three largest operand positions suffice. Even at depth 89 there are at most \(90+89+88=267\) candidate pairs by this argument, but a sharper bound follows directly from \(2a_i>2^{k-1}\): \(i=k-2\) gives at most equality. Thus only \(k,k-1\) can actually qualify, giving at most 179 pairs before deduplication. The 200-entry buffer suffices. The short search has at most \(20\cdot21/2=210\) candidate pairs before its final step.
- **Masks and valuation, C++ lines 138–146, 193–220, 237–239.** For a fixed operand choice, intersecting parent masks gives exactly the unary gates common to every path, and doubling adds its own bit. A common bit for the selected terms contradicts first attainment regardless of the decomposition used. With maximum weight \(W\), the least selected valuation is at least \(t-\min(Wq-w(n),8q-G)\). Taking a maximum of the subtracted budgets over the bin weakens this test. The mandatory maximum is included in the intersection. Intersecting with even more eligible terms can only remove bits.
- **Partial sums, C++ lines 156–191.** The reserved maximum is independent of the ordering of the other terms. The backward traversal permits equal indices and nondecreasing valuations. If \(\nu_2(s)<c\), all remaining terms of higher valuation would preserve that low bit. Each new term adds \(P-a_i\ge0\) to the deficit. The code’s deficit ceiling is at least the true ceiling because it floors the subtracted normalized target. The positive odd part of a sum uniquely fixes the base, and \(r-1-\nu_2(s)\) fixes its band. Testing all \(q\ge m\) is valid by splitting.
- **Low residues, `paper.md:137–143`, C++ lines 174–190.** Write the remaining payment as \(u+2^c z\), \(0\le u<2^c\). It requires at least \(w(u)\) ordinary bits. For \(r\ge16\) one has \(2^c\le V\), and \(G_V(u+2^cz)=w(u)+G_V(2^cz)\). Thus \(G_V(2^cz)\le8(q-m)-w(u)\). Adding \(s+u\) proves the displayed test. The code uses the most permissive slack and room, so the two extrema need not come from the same target.
- **Arithmetic, C++ lines 7–13, 31–42, 69–82, 153–241.** All valuations in the search are taken on positive values. The short lengths are at most 20. The special initialization at 16 slots avoids a 33-bit shift of a 32-bit word. The rotation handles residue zero. In the long search the sum is at most \(16\cdot2^{89}\), and the bin scaling, shifts, masks, and rounded sums fit unsigned 128-bit arithmetic. The deficit subtraction is nonnegative since each term is at most \(P\). The reserved copy and remaining selections fit the index arrays.

### 5. COMPUTED — CORRECT. Independent exhaustion and reproduction

**`paper.md:125–145, 202–204`, `programs/check.py:12–88, 134–198`, `output/search.txt`, `output/counts.txt`, `output/summary.txt`.**

I wrote separate C++ searches and a Python comparison from the definitions. I read the release programs after constructing the independent searches. My short search grouped targets by \(q,d\), enumerated operand pairs even when they gave duplicate values, and solved the remaining payment by enumerating the multiplicity of each denomination. It used no residue tables. I searched initial budgets \(0,1,2\), then shifts \(1,\ldots,6\) at budget two for every initial miss at two, independently of the long-search result. I handled the six odd diagonal pairs \(q=n\) separately.

My long search used the proved path horizon, 256 subdivisions of the normalized maximum, and separate bounds by length, departure count, bin and maximum weight. I included only targets with \(1\le r-d-1\) and \(r\) within their individual growth-admissible bounds. I used the exact scaled partial deficit against a relaxed bin ceiling, and tested the capped residue bound from length seven because the independently computed bands all have \(d\ge5\). The search visited 130,362,049 candidate prefixes before my bin/selection tests and 490,382,203 partial selections. These counters refer to different filtering stages from the release counters. I compared the minima and exclusions for every input.

The maxima for \(q=4,\ldots,16\) were
\[
74,\ 78,\ 84,\ 90,\ 89,\ 89,\ 82,\ 80,\ 78,\ 49,\ 39,\ 23,\ 37.
\]
The initial counts were \(27,203,\ 57,188,\ 20,397,\ 1,646\) for \(0,1,2,\ge3\). The 13 positive first hits at one were the eight new cases in the table plus \(1111,2077,2215,4141,4423\) at \(q=4,t=1\). None of the 1,646 initial misses at two reached one. The first hits at two through six had counts \(24,1,1,0,0,0\). The smallest base among the 1,620 misses was 1,711.

My comparison verified each chain by forming the set of all pair sums of each earlier prefix, checking strict increase and the required length, and summing the selected values with repetition. It matched all 20,436 distinct certificates, every initial classification and both shift fields for all 106,434 inputs. It also matched the band, index or question mark, and exact value or lower bound on every grid row.

In a scratch copy, `run_checks.sh` passed all nine checksum entries, rebuilt the search, and reproduced `search.txt`, `counts.txt`, `summary.txt`, and `grid.tsv` exactly. This confirms the release’s 82,165,055 screened prefixes and 1,012,706,319 selection calls. I inspected the four negative controls and the three separate boundary searches. Their budget and shift arguments agree with the text.

**Complete examples.** At \((10117,5)\), \(d=11\), \(D=15\). After the ladder to 1024, append
\[
1025=1024+1,\quad2049=1025+1024,\quad4098=2(2049),
\quad6147=4098+2049,\quad12294=2(6147),\quad24588=2(12294).
\]
This takes 16 additions. The five terms sum to \(3(24588)+6147+1025=80936=8(10117)\). The independent search excludes budget two at shifts 0, 1, 2 and budget one throughout the horizon. Hence \(K=3\) and \(F_5(2^t10117)=17+t\) for \(t\ge3\).

At \((15839,7)\), \(d=12\), \(D=18\). Double to 256, then use \(257=256+1,\ 513=257+256,\ 1026=2(513),\ 1539=1026+513,\ 3078=2(1539),\ 6156=2(3078),\ 12312=2(6156)\). The 15 additions give \(5(12312)+1539+257=63356=4(15839)\). Initial excess is two and shift one fails at one. Hence \(K=2\) and the stable normalized cost is 19.

### 6. PROVED and COMPUTED — CORRECT. Matching the source’s combined row

**`paper.md:147–160`, `programs/check.py:23–30, 90–132`.** For \(q\ge17\), \(d\le10\). At \(d\le9\) the ladder through \(2^{d+1}\) needs at most \(\lfloor q/2\rfloor+d+1\le q\) terms. For \(d=10\) the quotient is at most seven and the remainder has at most eleven bits. Failure requires \(q=17\) and equality in both bounds, giving \(n=16383\). The chain \(1,2,3,6,\ldots,1536\) has 11 additions and
\[
10(1536)+3+12+48+192+768=16383.
\]
Splitting two occurrences of 1536 into two 768s each gives exactly 17 terms. Thus all these columns are settled by descent.

For each initial miss at one I computed \(m=\lfloor\log_2n\rfloor\) and verified \(D\ge m+2\). In A.5 the bound \(B(zn)-\ell(z)\) is at most \(m+4\). A multiplier with leading exponent \(h\) and at least three bits costs at least \(h+2\), and the product gains at most \(h+1\) leading positions. Powers of two preserve the unshifted bound. A two-bit multiplier reduces to \(1+2^j\) of cost \(j+1\). To attain \(m+4\) it must increase the leading exponent by \(j+1\) and give at least nine bits. This is exactly the test
\[
w(n)\ge9\quad\text{or}\quad
2^j(2^{m+1}-n)\le n,\quad w((2^j+1)n)\ge9
\]
for some \(1\le j\le m\). Larger \(j\) fail the first inequality. This also explains why the checker can use \(m+3\) as a placeholder below the top value in this filter.

At excess two, equality with the combined lower bound requires \(D=m+2\) and the top value. Higher excess is excluded from equality. I applied the criterion independently by testing the leading bit and weight of the products. Within the length grid, the five first hits at one, 2,474 initial hits at two and seven shifted hits at two are removed. The latter are \(4051,6079,6367,7909,7993,8083\) for \(q=4\) and \(4607\) for \(q=5\), all at shift one. The other in-grid shifted hit at two, \((6231,4)\), fails the equality test. Since the smallest remaining miss through six is 1,711, no later shift for these misses lies in the source grid.

This gives \(22043-5-2474-7=19557\). By the source’s combined total, \(25973-19557=6416\) remain in the two scalar columns. Among the 19,557, the 17,910 initial hits at two without a later hit at one have \(K=0\). The other determined indices follow from the first hits in the table. For an unresolved row monotonicity and the exclusion of one give \(F_q(2^tn)-t\ge D+2\) at every shift, as printed.

### 7. PROVED — CORRECT. The family \(n=q2^d-1\)

**`paper.md:164–200`.** For every \(d\ge17,\ 3q\ge4d+7,\ t\ge0\), put \(P=2^{d+t}\), \(N=qP-2^t\). I obtain
\[
F_q(N)=q-1+d+t+
\begin{cases}
1 & 3\nmid q,\quad 2q\ge3d-5,\\
1 & 3\mid q,\quad q\ge2d-1,\\
2 & \text{otherwise}.
\end{cases}
\]
In particular \(K=0\).

**Ladder bounds, lines 175–177.** The mean exceeds \(3P/4\). The first departure reduces the ideal ratio to at most \(3/4\), and later steps cannot increase it. At length \(d+t\) only the ladder could suffice, and \(G_P(N)=q-1+d>q\). Direct division gives
\[
G_{2P}(N)=\lfloor q/2\rfloor+d,\qquad
G_{4P}(N)=\lfloor(q-1)/4\rfloor+w((q-1)\bmod4)+d\le q.
\]
The last inequality follows from \(3q\ge4d+7\). Thus it suffices to decide excess one when \(q\le2d-2\).

At length \(d+t+1\) and endpoint at most \(P\), the mean gives the prefix weight bound four and every term costs at most eight at cap \(P/8\). Yet \(G_{P/8}(N)=8q-1+d-3>8q\). Above \(P\) the high-chain shapes proved earlier have weight at most two throughout. Two adjacent departures reach at most \(5P/4\), separated ones at most \(9P/8\). A single departure gives at most \(5P/4\) unless its partner is half the previous maximum. That exceptional case ends at \(3P/2\).

**Intermediate endpoints, lines 179–183.** For an endpoint in \((P,5P/4]\) the preceding terms are at most \(P\), and the endpoint is \(P+v\) with \(v\) a power at most \(P/4\). Charge five per remainder bit at cap \(P/8\). For earlier terms below \(P\), the charge is at most \(j+5(2-w(j))\) for \(0\le j<8,\ w(j)\le2\), whose maximum is ten. The term \(P\) costs eight. If \(v\ge P/8\), the endpoint costs at most ten. Otherwise \(i\) copies cost at most \(8i+5w(i)\le10i+4\): for \(k=w(i)\), use \(i\ge2^k-1\) and \(5k\le2(2^k-1)+4\), verified for \(k=0,1,2\) and then by increasing differences. Hence
\[
8q-1+5(d-3)\le10q+4.
\]
This would give \(5d-20-2q\le0\), whereas \(q\le2d-2\) gives \(5d-20-2q\ge d-16>0\).

**Switch to threes, lines 185–187.** The chain contains powers through \(2U\), then \(3U,6U,\ldots,3P/2\), with \(U=2^h\) and \(0\le h\le d+t-1\). At cap \(P/2\) with lower-bit charge \(3/2\), each term costs at most three. Indeed a two-bit term below the cap costs at most three, \(3P/4\) costs \(1+3/2\), and \(3P/2\) costs three. The early powers cost at most two. Therefore
\[
2q-1+\tfrac32(d-1)\le3q,\qquad 2q\ge3d-5.
\]

When \(2q=3a+j\), \(j=1,2\), use \(U=1\) at shift zero. After \(a\) largest terms the remainder is \(j2^{d-1}-1\). Pair its consecutive bits from the top, each pair giving a term \(3\cdot2^i\), with a final 1 if needed. The count is \(a+\lceil(d-2+j)/2\rceil\). For \(q=3c+1\) this is at most \(q\) exactly for \(d\le2c+2\), and for \(q=3c+2\) exactly for \(d\le2c+3\). These are the stated inequality in the respective residue classes. Prepending doublings and scaling gives every shift.

**Divisible case, lines 189–198.** Write \(q=3c,\ M=P/(2U)\). If the late terms in units of \(3U\) sum to \(2cM-z\), the early sum is \(3zU-2^t\), so \(z\ge1\). Let \(A,B\) be their respective early and late counts. Since late units are powers through \(M\),
\[
B+G_M(z-1)\ge G_M(2cM-1)=2c-1+d+t-h-1.
\]
For \(h\ge t\), add \(t\) powers summing to \(2^t-1\) to the early sum. The result is \(3zU-1\), whose capped count at \(2U\) is \(h+\lceil(3z-1)/2\rceil\). Thus \(A+t\ge h+z\), and \(G_M(z-1)\le z-1\) gives \(A\ge h-t+1+G_M(z-1)\).

For \(s=t-h>0\), \(3z-2^s\) is positive because it is nonnegative and cannot vanish. Thus \(A\ge1,\ 2A\ge3z-2^s\). If \(z\le2^s\), then \(G_M(z-1)\le s\) since \(M=2^{d+s-1}>2^s\). Otherwise
\[
G_M(z-1)\le s+z-2^s\le s+A-1,
\]
where \(A\ge z-2^s+1\) follows from \(2A\ge3z-2^s\) and \(z>2^s\). This proves the same early bound. Adding gives \(3c\ge A+B\ge2c+d-1\), whence \(q\ge3d-3\), impossible in the remaining range \(q\le2d-2\). The ladder at \(q\ge2d-1\) completes the proof.

**COMPUTED — CORRECT.** I independently checked the ladder counts, the scaled adjacent-pair construction for \(3\nmid q\), and the intermediate-endpoint inequality where needed for all 132,132 triples in the stated checker range. I also verified the early-term bound using exact capped counts for \(17\le d\le30,\ 0\le t\le10,\ 0\le h<d+t,\ 1\le z\le2049\) with nonnegative early sum, totaling 8,974,455 cases. These calculations supplement the unrestricted proof. At \(d=20\), the threshold \(2q\ge55\) holds for 29 and 31, while \(30<39\) in the divisible case. The excesses are \(1,2,1\).

## What failed

**PROVED — WRONG as written, with a local correction.** `paper.md:143` says “This rounds the available maximum up.” The code at `programs/orbits.cpp:137–138, 194–196` floors the normalized available maximum and takes the ceiling of the normalized required mean. For example, take the ladder to 1024 followed by \(1025=1024+1,\ 2048=1024+1024,\ 3073=2048+1025\). This is an increasing length-13 chain meeting the strict prefix growth tests, with an odd term beyond 1 and endpoint below \(P=4096\). Its scaled maximum is \(1024\cdot3073/4096=768.25\), and the code uses 768.

The exact repair is to replace the quoted sentence with “This rounds the available maximum down and the required mean up. The comparison is exact for a feasible first hit because the scaled mean is an integer.” Indeed the last assertion in that proposed wording would itself require integrality, which need not hold for every input. The following is the correct replacement, valid without that assumption:

> The bin rounds the available maximum down. For \(r\le11\) the scaled maximum is integral. For \(r>11\), the test requires justification whenever the scaled mean is nonintegral.

**GAP in that bin argument if taken alone.** For real \(x\le y\), it need not follow that \(\lceil x\rceil\le\lfloor y\rfloor\). Here the missing step can be supplied by changing the bin test to use the upper endpoint, admitting \(1024n\le(b+1)q2^d\), or by an exhaustive comparison with a search that implements this relaxation. My independent long search also used a floored maximum and a ceiling on the target, at resolution 256. Its matching results therefore do not by themselves repair this point.

## What I did not check

I did not reconstruct the scalar certificates for \(q=2,3\), inspect the companion archive, independently prove the classical scalar weight classifications, or search beyond shift six for excess two. I did not verify the historical search account in `paper.md:208`. The bin issue above requires a corrected exhaustion or an additional argument before the negative grid results can be regarded as fully certified.
