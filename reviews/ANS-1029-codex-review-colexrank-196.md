# Referee report on AMR-2026-196, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-196](../papers/colex-ranking-necklaces/paper.md); the line numbers refer to it. The title, the sentence on reference [5] and some wording were changed afterwards; this was not reviewed again. ANS-1006, which it mentions, is the answer of Codex with the algorithm; it and the programs of the reviewer are not included. In this copy every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `8ceee1ed3d2e568a4966e982d7eb37ba9b1b1df45de065f5248ea4eb86a4779f`.

**I withdraw no mathematical claim from ANS-1006 or from the report.** The counting algorithm, its bit-complexity bound, the reduction to ranking and unranking, and the automaton and trace lower bounds are **CORRECT**. I found two wording issues worth correcting before release. The title needs the fixed-alphabet qualification, and the description of reference [5] should identify its order as lexicographic. The polynomial-time question remains unresolved by this work.

I verified the requested `SHA256SUMS` digest beginning `ef0a2f36` and all four entries in the manifest. Line numbers below refer to the frozen `paper.md` unless a program or earlier answer is named.

## 1. PROVED — Definitions, reduction, and marker

**CORRECT — lines 15–23, ranking and unranking.** For a predecessor \(v\) of \(w\), let \(i\) be the largest index at which they differ. Then \(v\) ends in \(c w_{i+1}\cdots w_n\) for exactly one \(c<w_i\). Conversely, every member with this suffix precedes \(w\) and has rightmost difference \(i\). This proves the rank sum with no multiplicity. Within a fixed suffix class, the next letter to its left partitions the class into consecutive blocks in increasing letter order. Subtracting whole blocks preserves the zero-based index within the surviving block. At length \(n\) the block is a singleton. Both operations use at most \(nk\) counts for valid inputs.

**CORRECT — lines 19–23, passage to necklaces.** The shortest root of a least rotation is primitive and least among its rotations, hence Lyndon. Conversely, powering a Lyndon word gives a least rotation with that primitive root. For \(d\ge m\) the suffix lies in the final copy of the root. For \(d<m\) that entire copy is forced by the last \(d\) symbols of \(s\), and checking the power against \(s\) is necessary and sufficient. Uniqueness of the primitive root makes the divisor contributions disjoint. This includes \(m=0\) and \(d=m\).

**CORRECT — lines 25, 29, prefix rule and marker enumeration.** After every successful comparison the prefix read so far agrees with the infinite repetition of its length-\(p\) Lyndon prefix. A downward mismatch loses to the shift by \(p\) in every extension. Equality preserves periodicity and gives a border. At an upward mismatch, compare the new prefix with each proper suffix. Before the new letter, a shift of the periodic word either ties or already favors the prefix by minimality of the length-\(p\) word among its rotations. In a tie the raised final letter makes the suffix larger. Thus each reset creates a Lyndon prefix and all intervening lengths fail to be Lyndon. This also proves the rule over the ordered alphabet of gaps.

For \(h\ge2\), the last reset before \(h\) recovers \(A\) uniquely. The first subsequent reset supplies \(b,c\). Conversely every enumerated choice has those resets, so the marker occurs once in the enumeration. Testing all words of lengths below \(h\), then trying \(b,c\), costs \(\mathrm{poly}(n,k)k^h\). For \(h=1\) there are \(k\) choices.

## 2. PROVED — Comparison blocks and Lemma 2

**CORRECT — lines 33–39, Lemma 1.** A Lyndon word is unbordered. Indeed, if \(w=av=vb\) with \(v\) a nonempty proper border, comparison with \(va\) gives \(b<a\), and comparison with \(bv\) gives \(a<b\). Thus every nonempty proper suffix of a Lyndon word beats its same-length prefix at a first mismatch.

For a block of length \(i\) and a suffix starting after \(j\) letters, the factor \(\ell_{j+1}\cdots\ell_i\) is at least the prefix of length \(i-j\). Raising its final letter makes this strict. This proves the required comparison even at the **first** letter of a block, at \(i=b\), and at \(b=1\). The inclusive upper bound in line 33 is essential. The initial \(i<b\) display in ANS-1006, lines 141–144, was already corrected there at lines 151–155. The frozen report uses the correct bound throughout.

**CORRECT — lines 41–45, unique parsing and all marker occurrences.** Every nonempty remainder after a consumed piece is a proper suffix of the original Lyndon word. It must exceed that word, so it cannot stop on a proper prefix of \(\ell\) or have a downward first mismatch. The other possibilities consume exactly one marker or one comparison block. Two pieces of different lengths disagree at the end of the shorter one, which proves the prefix-code assertion. Grouping consecutive comparison blocks after each marker is therefore unique.

For the converse, start with any tuple of legal gaps. At **every** position in a comparison block, including its start, Lemma 1 decides against that rotation before leaving the block. At any noninitial marker position the same follows from unborderedness and Lyndon minimality. This argument works across the circular cut because the deciding mismatch is already within the piece. Line 45 would be clearer with “at any position of a comparison block or strictly inside a marker.” The \(j=0\) case of line 37 supplies the block starts.

**CORRECT — lines 41–45, order and strictness.** After equal markers, a first differing gap letter decides the rotation comparison. If one gap is a proper prefix of the other, unique block decoding puts the shorter endpoint at a block boundary in the longer gap. The next marker on the shorter side beats the next comparison block on the longer side. Equal gaps advance both comparisons by the same length. If all \(r\) gaps tie, the two full rotations coincide. This preserves strict comparisons and equality, including periodic tuples, empty gaps, and \(r=1\). The first \(b\) letters determine the first qualifying Lyndon prefix, so the converse recovers the chosen marker.

**Editorial qualification — line 9.** The bound \(n/h\) is on the **length of the gap sequence**. The alphabet \(D^*\) can be infinite. I suggest “a Lyndon word of length at most \(n/h\) over the lexicographically ordered alphabet \(D^*\).”

## 3. PROVED — Suffix cases

**CORRECT — lines 49–54.** The complete marker occurrences in a suffix must be precisely the last \(q\) marked starts. Unborderedness excludes overlap, and Lemma 2 excludes hidden occurrences. Their intervening strings and the final string are forced, including any empty ones. An illegal \(H_j\) contributes zero through the gap-language test.

If \(t=\varepsilon\), the specified final gaps suffice. This covers the empty suffix when \(q=0\). If \(t\ne\varepsilon\), there must be a preceding marker, so \(q<r\). With \(i=r-q\), consider the length of \(G_i\).

- If \(|G_i|\ge |t|\), its last \(|t|\) letters must equal \(t\).
- If \(|G_i|<|t|\), put \(a=|t|-|G_i|\). Then \(a\ge1\), and \(a\ge b\) would put a complete marker in \(t\). Thus \(a\le\min(b-1,|t|)\). The final \(a\) marker letters and the entire gap must give exactly the split in line 52.

These conditions are sufficient by concatenation. The second cases force distinct lengths strictly below \(|t|\), so the sum is disjoint. This also handles \(q=0\), \(q=r\), \(a=|t|\), and \(b=1\).

## 4. PROVED — Recursion and running time

**CORRECT — line 58, reset patterns.** For each position, the previous reset determines the comparison index uniquely. A strict increase resets, equality preserves the period, and a decrease rejects. The final reset is necessary and sufficient for \(r>1\). For \(r=1\) there is one unconstrained pattern. Two opposite weak edges enforce equality. Each Lyndon tuple contributes once.

**CORRECT — lines 60–64, state sufficiency.** At a shared prefix the comparison-block parser is deterministic. A larger letter finishes a block, a smaller letter fails, and matching all \(b\) letters would consume a forbidden marker. Termination requires \(j=0\). For the suffix state, include \(\varepsilon\) even when there are no required words. Removing the last letter from any nonempty new matching suffix gives a previously matching suffix, hence a suffix of \(u\). This proves the update from \(ux\). A complete required word \(H\) of length \(d\) matching at termination must be the whole prefix, and a required tail matches exactly when it is a suffix of \(u\). The actual shared prefix has no other effect on internal comparisons or lengths.

**CORRECT — line 66, subset recurrence.** Read “Multiply into the entry” as the following sum of products, as implemented in `check.py`, lines 66–98. Initialize \(F(\varnothing)=1\), all other entries zero. For each symbol use a fresh table and accumulate

\[
F_{\rm next}(P\cup T)\mathrel{+}=F(P)\,W(T)\pmod {z^{B+1}}.
\]

Here \(W(\varnothing)=1\), and a forbidden letter can only take the empty set. Start the outer call at \(([r],0,0,\varepsilon)\) and take the coefficient of \(z^B\). I recommend making this initialization and addition explicit in line 66.

For an edge \(a\to a'\), the initial segment of children already processed must contain \(a\) whenever it contains \(a'\). If the two symbols differ, applying this test when \(a'\) enters ensures that \(a\) came earlier. If they agree, recursion retains the edge, with strict edges forbidden at a common end. Opposite weak edges thus force the same child at every level. Each assignment determines a unique sequence of child sets. The terminal monomial charges each gap's full length exactly once. A nonempty child increases depth, and the degree cutoff stops all such paths. This proves the recursion by induction.

**CORRECT — lines 68–70 and 17, bit complexity.** There are polynomially many required prefixes, depths and block positions. For each \(S\), every index has three possibilities in a pair \((P,T)\), giving \(3^{|S|}\) choices. The sum over \(S\) is \(4^r\) per symbol and polynomial state component. The reset patterns add at most \(2^r\). For fixed assigned indices, length vectors of total at most \(n\) number at most \(\binom{n+r}{r}\), and each has at most \(k^n\) fillings. Unique child assignments give the same bound for partial table entries. Truncated convolution and addition therefore take polynomial bit cost per transition.

There are at most \(n/h\) gaps, and the marker, suffix-case and divisor loops give the claimed bound after choosing \(h=\lceil\sqrt{n/\log_2 k}\rceil\). This works also when \(\log_2 k>n\), where \(h=1\). One can select the least integer \(h\) with \(k^{h^2}\ge2^n\) by integer comparisons. The reduction adds only polynomially many calls on lengths at most \(n\).

**CORRECT for fixed \(k\) — line 1 and README line 1.** Add “for fixed alphabet size” to the title. Lines 9 and 17 give the correct uniform bound. An unrestricted \(2^{O(\sqrt n)}\) bound independent of \(k\) would already fail for the bit length of \(N_1(\varepsilon)=k\).

## 5. PROVED — Automaton and trace lower bounds

**CORRECT — lines 74–80.** Both encoded blocks have length \(2t+5\). The intervening ones and the final ones prevent additional circular `00` starts. The encoding preserves lexicographic order, and at equality the `01` tag wins over `11`. Thus the winning start is unique and the suffix indicator is \(\mathbf1\{a<a'\}\). Distinct rows require distinct deterministic states at the common cut. All the witnesses are primitive, since a proper power would repeat its minimizing start.

Writing \(M=2^t\), the original matrix has rank \(M-1\). Deleting the first column and appending the all-ones column from \(Y_*\) gives entries \(\mathbf1\{i\le j\}\) in one-based indices, hence determinant \(1\) over every field. The factorization
\[
\mathrm{tr}(M_XM_Y)=\sum_{i,j=1}^{Q}(M_X)_{ij}(M_Y)_{ji}
\]
has cut rank at most \(Q^2\). This proves the trace bound and also confirms the width-\(M\) lower bound for ordinary linear evaluation in ANS-1006, lines 88–98.

On the witness family the only possible endings are `01` and `11`. The threshold of line 80 is the greatest word ending in `01` in colex order, and every word ending in `11` exceeds it. The restriction to these inputs is sufficient. The proof gives no complexity lower bound for computing a suffix count, a rank, or an unrank. For line 74, the precise failed test is “some rotation ends in the suffix.” For example, `00011` is least in its orbit and has a rotation ending in `01`, while its own ending is `11`.

## 6. COMPUTED — Reproduction and independent checks

**CORRECT — line 84, `check.py` lines 103–183, `check.out` lines 1–7.** I reran the frozen program with bytecode writing disabled. It exited successfully. All counts and failure totals agreed with the saved output.

| Alphabet size | Lengths | Sampled \(L,N\) comparisons | Mismatches | Necklace rank/unrank length | Necklaces | Failures |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 1–10 | 3,252 | 0 | 9 | 60 | 0 |
| 3 | 1–6 | 1,740 | 0 | 6 | 130 | 0 |
| 4 | 1–5 | 1,414 | 0 | 4 | 70 | 0 |

The count tests sample up to 60 suffixes **per \((k,n,h)\)** and exhaustively enumerate the reference words. The rank/unrank loop uses \(h=3\) and tests all 260 necklace representatives in the three stated instances. Line 84 describes that scope accurately.

**CORRECT — negative control, `check.py` lines 83–86 and 181–183.** The switch removes the \(j=0\) terminal test. I independently enumerated binary words, selected the shortest Lyndon prefix of length at least two by strict rotations, enumerated possible marker cuts, and allowed each gap a final unfinished proper prefix of the marker. I compared against strict rotation counts for all 498 suffix queries at \(2\le n\le7\), \(h=2\). The mismatch counts by increasing \(n\) were \(0,4,7,17,35,71\), totaling **134**. For instance, `010` is spuriously accepted with marker `01` and unfinished gap `0`. Its rotation `001` is smaller. The empty-suffix count at \(n=3\) rises from 2 to 3.

**COMPUTED — additional independent checks.** I used direct rotation comparisons for the reference families and tested the frozen counting functions on every suffix, including absent suffixes, at every \(1\le h\le n\). For Lyndon ranking and unranking I applied the reduction independently with \(h=\min(2,n)\).

| \(k\) | Lengths | \(L,N\) comparisons | Lyndon rank/unrank pairs | Disagreements |
|---:|---:|---:|---:|---:|
| 2 | 1–7 | 6,096 | 41 | 0 |
| 3 | 1–5 | 4,908 | 80 | 0 |
| 4 | 1–4 | 3,332 | 90 | 0 |

I also tried every Lyndon prefix of every word for \(k=2,n\le10\), \(k=3,n\le7\), and \(k=4,n\le5\), starting at \(n=1\). Across 6,689 successful full parses I checked circular marker positions, the equivalence of strict rotation minimality for the word and gap tuple, and the suffix split at every cut. Every Lyndon input parsed for each of its Lyndon prefixes. The automaton construction agreed with direct rotation minimization and primitivity on all 87,892 pairs including the extra column for \(0\le t\le8\).

For ANS-1006, lines 212–228, independent binary rotation enumeration reproduced all 210 supplied entries for \(4\le n\le18\), suffix lengths 1–3, and the 127 disagreements when periodic necklaces are included. These finite checks support the reported computations. The complexity result follows from the proof in Section 5.

## 7. Source question and earlier work

**CORRECT — lines 5, 13, 17, 80 and 90, with a qualification on “efficient.”** The quotation and identification of reference [14] agree with Gabrić and Sawada, version 1, Section 6. The authors use “efficient” without specifying a polynomial bound in that question. Their surrounding discussion includes a weight bound. The report treats the unrestricted families. For fixed \(k\) it gives a subexponential upper bound, and the existence of a polynomial-time colex algorithm remains unresolved **by this report**. That is the defensible reading of the status statement. [Gabrić and Sawada, §6](https://arxiv.org/pdf/2607.05324v1#page=15)

**WRONG as a description of the ordering — line 88, “in an order of their own.”** Kopparty, Kumar and Saks explicitly order the lexicographically least representatives lexicographically in Section 2 and reiterate this in Section 2.3. The distinction from colex is correct. For example, the binary representatives `00011` and `00101` occur in that order lexicographically and in the opposite order in colex. Replace the clause with “Kopparty, Kumar and Saks [5] index necklaces in polynomial time in lexicographic order of their least representatives.” The correction also avoids implying exclusive priority for [2] in the opening of line 88. [Kopparty, Kumar and Saks, §2](https://arxiv.org/pdf/1504.00572#page=5) · [Kociumaka, Radoszewski and Rytter](https://arxiv.org/abs/1510.02637)

**CORRECT — lines 88 and 97, quotation from [4].** I checked the quotation against the locally available version 1, pp. 26–27. The web tool could not retrieve that version. Its discussion identifies extending the counts to colex order as further work. [Zambonin, Custódio, Moura and Panario, pp. 26–27](https://arxiv.org/abs/2612.32331v1)

**Search record — 2026-12-26 JST.** I ran one plain web search, `"colex" ranking unranking necklaces Lyndon words polynomial time suffix Gabrić Sawada`. The relevant results included the general-alphabet generation paper and the earlier binary generation work. I found no polynomial-time colex ranking or unranking algorithm in the returned results. Line 90 records the authors’ own search history. My search was limited to the query above and direct source checks. I make no novelty claim. [Gabrić and Sawada](https://arxiv.org/pdf/2607.05324v1) · [Sawada, Williams and Wong](https://www.cis.uoguelph.ca/~sawada/papers/neck_brgc.pdf)
