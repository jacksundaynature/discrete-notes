# Independent referee report on report 125

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-125](../papers/run-lengths-all-one-patterns/paper.md); the line numbers refer to it. Afterwards the description of the Walnut checks of the source in Section 5 was corrected, as the report asks, and the statements on the review and the search were changed. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `10ac02a71f9f1ca20c4345e49a027ec48a93b5a933de4efc1f488a133a63daec`.

**Both theorems are CORRECT and PROVED.** The corrected square criterion is necessary and sufficient, including at \(i=m-1\). The condition that \(a\) be odd is essential. I found one qualification to the account of Hendel’s Walnut checks at line 83. It has no bearing on either proof.

I reviewed the frozen `paper.md` with SHA-256 `330acce24cc535f5c2c4f16b2c47db1a21ae205da12023952a5d283b6c9a7cb1`. Line numbers below count blank lines. The SHA-256 of the manifest begins `a544e92c`, as requested.

| Result | Lines | Verdict | Evidence |
|---|---:|---|---|
| Block formula and preceding letter | 27–44 | **CORRECT** | **PROVED** |
| Theorem 1, including the additional assertion about ones | 17–21, 48–58 | **CORRECT** | **PROVED** |
| Theorem 2, all starting positions | 23, 62–73 | **CORRECT** | **PROVED** |
| Theorem 2, exactly two complementary square factors and identification with Lemma 11 | 23, 75–77 | **CORRECT** | **PROVED** |
| Earlier criterion with the parity condition deleted | Compare 67–71 | **WRONG** | Explicit counterexample below |
| Independent finite checks | Compare 81 | **CORRECT** in the ranges specified below | **COMPUTED** |

## 1. Source and scope

The latest version listed by arXiv was **v5, 16 November 2025**. I checked the version history and the PDF. The following quotations preserve the wording, with the mathematical typography transcribed into Markdown. [Version history](https://arxiv.org/abs/2505.20547) · [Hendel, v5 PDF](https://arxiv.org/pdf/2505.20547v5)

**Definition 1, p. 2**

> For \(m\ge 1\), define \(P_m=1^m\). Define the family of sequences \((s_m)_{m\ge 1}\) by letting \(s_{m,n}\) equal the parity of (possibly overlapping) occurrences of \(P_m\) in \(n_2\), \(n\ge 0\).

**Conjecture 8, p. 11**

> For each \(m\ge 3\), the lengths presented in Theorem 7 are the only maximal run lengths.

**Conjecture 13, p. 16**

> For \(m\ge 3\), \(i\ge m-1\), the Power2 Lemma lists the only two distinct square factors of order \(2^i\). Moreover these two distinct factors are binary reversals of each other.

Three points determine the scope of the review.

- **Zero runs.** Section 8 defines maximal runs of zeros, including the initial run. Theorem 7 uses “maximum” in its introductory sentence, but the surrounding definition, Table 6, the Walnut predicate and Conjecture 8 all concern maximal runs. The table includes several different lengths for the same \(m\). [Hendel, p. 11](https://arxiv.org/pdf/2505.20547v5#page=11)
- **Order and distinctness.** The order of \(xx\) is \(|x|\). Distinctness concerns the words, while the starting positions can be numerous. Lemma 11 includes \(i=m-1\). [Hendel, pp. 12–14](https://arxiv.org/pdf/2505.20547v5#page=12)
- **“Binary reversals.”** Lemma 11 states \(x=\bar y\), the opening notation defines the bar as binary complement, and `br` on p. 15 compares opposite bits at the same offset. Thus line 13 correctly interprets this as bitwise complementation. Ordinary reversal of the order of letters would give a false assertion already for the two constant squares at \(i=m-1\). [Hendel, p. 1](https://arxiv.org/pdf/2505.20547v5#page=1) · [Lemma 11 and Walnut predicates, pp. 14–15](https://arxiv.org/pdf/2505.20547v5#page=14)

## 2. Line-by-line mathematical review — PROVED

I used the source definition to derive the block changes and the two possible alignments of an order-\(B\) square independently. The arguments below also check the implications in the frozen text. Write \(N=2^m\), \(B=N/2\), \(s=s_m\), and let \(t(a)\) count trailing ones, with \(t(0)=0\). Letter sums are in \(\mathbb F_2\).

### Statements and block lemmas

| Lines | Verdict | Check |
|---|---|---|
| 9, 13–15 | **CORRECT** | The definition counts overlapping occurrences. The quotations, square order, parameter ranges and initial-run convention agree with v5. |
| 17–21 | **CORRECT** | Rows (a)–(e) of Table 6 give \(N,B,2^j,B+1,N-2^j\), with \(0\le j\le m-2\) in the two variable rows. Combining \(B\) with the smaller powers gives exactly \(R_m\). The extra claim about ones is an inclusion. |
| 23 | **CORRECT** | \(D=2^{i-m+1}\) is an integer power of two, including \(1\). For clarity one could write “for some odd integer \(a\ge1\).” Nonnegative \(p\) and the displayed formula already force this domain. |
| 27–34 | **CORRECT** | Give \(r\) exactly \(m\) digits. A new occurrence using \(j\) digits of \(a\) has a unique possible end, after \(m-j\) appended digits. It occurs precisely when \(j\le t(a)\) and the leading \(m-j\) digits of \(r\) are ones. This is \(r\ge 2^m-2^j\). The case \(j=0\) counts the occurrence entirely inside \(r\). Padding \(a=0\) with leading zeros is harmless. |
| 36–40 | **CORRECT** | In increasing order the thresholds are \(N-2^h,\ldots,N-2,N-1\). Each changes the bit once. Successive differences are \(2^{h-1},\ldots,1\), followed by one final letter. For \(h=0\) the sole change is at \(N-1\). |
| 42–44 | **CORRECT** | The separating zero in \(01^h\) and \(01^{h-1}0\) prevents a crossing occurrence. Both suffixes have fewer than \(m\) consecutive ones. The prefix contributes equally, including when the separating zero is a leading zero. The preceding block has even index and ends with \(1-s(a)\). |

### Theorem 1 — Conjecture 8

**Line 48 — CORRECT.** Any run crossing a boundary uses exactly the last letter of the earlier block because its penultimate letter differs. Crossing two boundaries would contain a whole block. A run missing every block start is therefore an interior segment or a final singleton. A run containing a block start has length \(N-2^h+\epsilon\), where \(\epsilon\in\{0,1\}\). For \(1\le h\le m-2\), the cap on \(t(a)\) is inactive and Lemma 2 forces \(\epsilon=0\). For \(h=0,m-1\) the possibilities are respectively \(N-1,N\) and \(B,B+1\). This covers both letters and the left endpoint at zero. In particular, it excludes the potentially spurious intermediate lengths \(N-2^h+1\).

**Lines 50–58 — CORRECT.** I checked both ends of each proposed run, including the boundary values of the indices.

| Line | Table 6 row | Verification |
|---|---|---|
| 50 | All | The source gives the five rows and works out row (e) with \(1\le i\le m-2\). The report also handles \(i=0\). |
| 52 | (e) | \(a=2^i-1\) has \(i<m\) ones, so the first zero segment ends at the threshold \(N-2^i\). For \(i>0\) the previous bit is 1 by Lemma 2. For \(i=0\) this is the initial run. |
| 53 | (a) | \(8N-2\) and \(8N-1\) contain respectively three and four occurrences. Block 8 has \(N-1\) initial zeros and ends in 1. The join gives exactly \(N\) zeros. |
| 54 | (b) | \(B-1\) has exactly \(m-1\) trailing ones and parity zero. The first change is at \(B\), and Lemma 2 supplies the left boundary even at this upper endpoint. |
| 55 | (d) | \(2N-1\) has two occurrences and capped suffix length \(m-1\). The preceding even index \(2N-2\) has one occurrence. Its final two block letters are \(1,0\), giving the extension by exactly one. The start \((2N-1)N-1=(N-1)(2N+1)\) agrees with the source. |
| 56 | (c) | \(2^{i+1}(2N-1)=(2^{i+2}-1)N+N-2^{i+1}\). The segment lies between the changes at \(N-2^{i+1}\) and \(N-2^i\), so both neighbors differ. Exactly \(h-i\) thresholds have been reached at its start. The parity is \(0+2\) for \(i\le m-3\) and \(1+1\) for \(i=m-2\). This includes the singleton \(i=0\). |
| 58 | All | The witnesses cover the entire union on line 19. |

**Verdict on lines 17–21 and 48–58 — CORRECT, PROVED.** The proof supplies both exhaustion and occurrence for zeros. It proves the stated upper inclusion for ones.

### Theorem 2 — Conjecture 13 and every start

#### Base order \(B\)

**Line 62 — CORRECT.** At the threshold \(B\) the first affected index is the first index of \(O_a\), so \(E_a\) is constant even in the equality case. For odd \(a\), the threshold \(N-2\) flips the bit from \(N-3\) to \(N-2\). Both lie in the prefix of \(O_a\) of length \(B-1\), since \(B\ge4\). Other thresholds cannot cancel this flip at the same index. For even \(a\), only \(N-1\) changes the bit. Thus the stated characterization of the prefix is exact.

**Line 64 — CORRECT.** The two roots to be compared are
\[
X[r..B-1]\,Y[0..r-1],\qquad
Y[r..B-1]\,Z[0..r-1].
\]
Their corresponding pieces have matching lengths, so the two displayed equalities in the paper are jointly necessary and sufficient. At \(r=0\) the prefixes are empty. For every \(r\le B-2\), the suffix comparison includes the last two letters, constant on one side and different on the other. This forces \(r=B-1\).

**Line 66 — CORRECT.** In the \(E_a,O_a,E_{a+1}\) case the prefix comparison forces \(a\) even. The suffix comparison would then require \(s(a)=1-s(a)\), which is impossible. This rules out the entire class of starts \(aN+B-1\).

**Lines 67–69 — CORRECT.** In the \(O_a,E_{a+1},O_{a+1}\) case the one-letter comparison is \(s((a+1)N-1)=s(a+1)\). The other comparison requires the first \(B-1\) letters of \(O_{a+1}\) to equal the constant \(s(a+1)\). For even \(a+1\) they have exactly that value. For odd \(a+1\) they contain a change. Thus both comparisons hold **if and only if**
\[
b=(a+1)N-1,\qquad a\ \text{odd},\qquad s(b)=s(a+1).
\]
This verifies sufficiency as well as necessity. The parity test concerns the **next** block.

**Line 71 — CORRECT.** For \(m=3,a=6\), the eight letters at 55 are \(1111\,1001\). The equality \(s(55)=s(7)=1\) holds and the two halves differ. More generally, take \(a=N-2\). Then \(a\) is even, \(s(a)=0\), \(s((a+1)N-1)=1=s(N-1)\), but the first letter of \(O_{N-1}\) differs from \(s(N-1)\) because its first threshold is \(B\). The two roots already differ at offset 1. This gives a counterexample to the weakened criterion for every \(m\ge3\).

#### Lifting from \(B\) to \(BD\)

**Line 73 — CORRECT throughout.**

1. Appending 0 creates no occurrence. Appending 1 creates one precisely when the previous \(m-1\) bits were ones, equivalent to \(n\equiv-1\bmod B\).
2. For \(B\mid k\), \(n\) and \(n+k\) have the same residue modulo \(B\). The added indicators cancel in \(\mathbb F_2\), giving the stated identity at both parities. Every doubling step retains divisibility by \(B\).
3. Iteration gives \(\Delta_{BD}(n)=\Delta_B(\lfloor n/D\rfloor)\), including \(D=1\). A square at \(p\) requires precisely \(BD\) successive comparisons to agree.
4. A zero interval of length \(B+1\) in \(\Delta_B\) would give two consecutive starts. Line 69 places all starts in one residue class modulo \(N\), excluding this. This also rules out an infinite zero tail.
5. Each zero interval stretches by \(D\). More explicitly, writing \(p=Dq+r\) with \(0\le r<D\), the image of \([p,p+BD-1]\) under division and flooring has \(B+1\) indices if \(r>0\), and \(B\) if \(r=0\). Hence \(r=0\) and \(q\) is a base-order start. Conversely, every base-order start stretches to a square at \(Dq\). This proves the exact alignment even for a run touching the left endpoint.

#### Classification and existence of the words

**Line 75 — CORRECT.** Write \(D=2^d\) and append the \(d\)-digit, zero-padded representation of \(u\). A new occurrence crossing the join uses at most \(m-1\) old digits. An occurrence wholly in the appended part is determined by \(u\) for the fixed \(D\). Thus \(c\) may depend on the fixed \(m,D\), and its dependence on \(n\) is entirely through \(\min(t(n),m-1)\). This includes \(d=0\) and \(d\ge m\).

For \(j=0\), \(b\) ends in at least \(m\) ones and the start test fixes \(s(b)\). For \(1\le j<B\), the low \(m\) digits represent \(j-1\le B-2\), so they contain a zero, their trailing ones do not reach the preceding digits, and the position is in \(E_{a+1}\). Consequently all first halves have the form
\[
x[Dj+u]=s(a+1)\oplus c(u,\tau_j).
\]
The entire array of corrections is common to all starts. The two choices of the one constant bit give complementary words. Squaring preserves complementation and distinctness.

**Line 77 — CORRECT.** Both candidate indices are odd. For \(a=1\), \(b=2N-1\) has \(m+1\) ones, so the occurrence count is two and \(s(2)=0\). For \(a=4N-5\),
\[
a+1=4(N-1),\qquad b=4N(N-1)-1=(1^{m-1}0\,1^{m+2})_2.
\]
The first run of ones contributes zero, the second contributes three, and \(a+1=(1^m00)_2\) contributes one. Multiplication by \(D=2^{i+1-m}\) appends the exact number of zeros in Lemma 11, including none when \(i=m-1\). Both roots therefore occur, and the two specified witnesses are Hendel’s.

**Verdict on lines 23 and 62–77 — CORRECT, PROVED.** The correction removes the false positives from even \(a\). The proof covers all offsets, both half-block types, every allowed exponent, and both distinct words.

## 3. Independent computation — COMPUTED

I wrote `independent.cpp` from Definition 1 without reading the report’s program or its output. I used C++17 with assertions enabled. The final run exited successfully. Its main array uses \(2^{27}\) bytes. The computation ran serially within the requested resource limits.

For each \(m=3,\ldots,12\), I generated **\(2^{27}=134{,}217{,}728\) letters**, starting at zero. The generator shifts a copy of each index one bit at a time and toggles the output for each low \(m\)-bit window equal to \(2^m-1\). It counts overlaps directly. I scanned complete runs, included the initial run, and discarded the run touching the right edge if its terminating change was unavailable. I checked every Table 6 pair as a pair of start and length.

For each \(i=m-1,\ldots,m+5\), I tested **every** \(0\le p\le 2^{27}-2K\). A running count of consecutive equalities \(s(n)=s(n+K)\) detects a square whenever this count reaches or exceeds \(K\). At each candidate I compared that Boolean with the full criterion. I compared every detected root letter by letter with the first witness after normalizing by its first bit. I also evaluated both halves of both Lemma 11 witnesses directly, including witnesses extending outside the prefix.

The central scan is reproducible with the following pseudocode. The prediction is evaluated separately from the square detector.

```text
s[n] = parity of the windows equal to 1^m in the binary digits of n
for K = 2^(m-1), ..., 2^(m+5) by doubling:
    D = K / B
    streak = 0
    for n = 0, ..., L-K-1:
        streak = streak + 1 if s[n] == s[n+K] else 0
        if n < K-1: continue
        p = n-K+1
        b = floor(p/D)
        a = floor(b/N)
        weak = (p mod D == 0 and b mod N == N-1 and s[b] == s[a+1])
        assert (streak >= K) == (weak and a odd)
        if weak and a even: count a false positive of the weakened rule
        if streak >= K: compare the entire root with the two witness types
```

| \(m\) | Distinct complete zero-run lengths | Distinct complete one-run lengths | Exponents \(i\) scanned | Square starts summed over these orders |
|---:|---:|---:|---:|---:|
| 3 | 7 | 7 | 2–8 | 9,710,247 |
| 4 | 9 | 9 | 3–9 | 5,201,916 |
| 5 | 11 | 11 | 4–10 | 2,687,655 |
| 6 | 13 | 13 | 5–11 | 1,365,500 |
| 7 | 15 | 15 | 6–12 | 688,167 |
| 8 | 17 | 17 | 7–13 | 345,436 |
| 9 | 19 | 19 | 8–14 | 173,055 |
| 10 | 21 | 18 | 9–15 | 86,610 |
| 11 | 23 | 17 | 10–16 | 43,325 |
| 12 | 25 | 16 | 11–17 | 21,666 |

**Results.** The zero-run set equaled \(R_m\) in every row, every complete one-run length belonged to \(R_m\), and every Table 6 witness passed. Across **70** parameter pairs and **20,323,577** detected starts, there were zero disagreements with the corrected position test and zero roots outside the two complementary types. Both Lemma 11 squares passed for every pair. My earlier progress update understated the first, shorter scan’s coverage as 52 pairs. It covered 54. The table and totals here come from the final, expanded run.

**Negative control.** Removing oddness produced **5,548,708 false positives** across 66 of the 70 prefix scans. The remaining four scans had zero such candidates within their boundaries. At \(m=3\) the order-4 windows at \(15,223,55\) were respectively `00000000`, `11111111`, `11111001`. A separate direct binary-string count confirmed the first mismatch at offset 1 for \(a=N-2\) in every row \(m=3,\ldots,12\).

**Line 81 — CORRECT for the mathematical checks independently reproduced.** The initial scan used the report’s prefix bound and tested through the orders for which both witnesses fit. The expanded run above used a common longer prefix for the smaller \(m\) and evaluated distant witnesses separately. I did not audit the supplied executable, its output file, or its two additional run-list controls. The universal conclusions rest on the proofs in §§2–4 of the report.

## 4. Source attribution and prior work

Searches conducted **26 December 2026 JST**. The following records describe the scope and limitations of the search.

**Lines 83 and 89 — CORRECT on the cited results and reference.** Hendel states the five witness families in Theorem 7 and the two complementary examples in Lemma 11. The report proves all the needed existence assertions independently. The source’s proof of Theorem 7(e) starts at \(i=1\), and its Power2 proof omits two assertions as similar. Lines 52 and 75–77 cover those details. [Hendel, v5, pp. 11–15](https://arxiv.org/pdf/2505.20547v5#page=11)

**Line 83 — GAP in the description of the Walnut evidence, readily repaired.** The phrase “Walnut proofs of the conjectured statements for particular small \(m\)” can be read as covering the full range of Conjecture 13 in the displayed example. On p. 15 the prose and code for \(m=3\) use \(i\ge3\), or \(l\ge8\). Conjecture 13 also includes \(i=2\) for \(m=3\). The run example on p. 11 uses \(m=4\). I would replace the last clause with “Walnut checks for \(m=4\) on run lengths and for \(m=3,\ i\ge3\) on the two dyadic square factors.” The proof at lines 62–77 already handles the missing endpoint. [Run example](https://arxiv.org/pdf/2505.20547v5#page=11) · [Square example](https://arxiv.org/pdf/2505.20547v5#page=15)

**Line 85 — CORRECT as a limited search report.** I independently found the following.

- **DataCite.** I searched the identifier, the related DOI field, `"binary pattern sequences"`, `"all-one pattern" AND "runs"`, `Hendel` with squares or the pattern phrase, and `"He, Zixuan"` with the topic. The creator-field search combining the name with `"binary pattern sequences"`, `"Hendel"`, `"all-one pattern"` or `"2505.20547"` returned one record, *Explicit progression constants for binary patterns ending in zero*. Its abstract concerns Sobolewski’s progression constants for patterns ending in zero. I also inspected the broader creator-plus-`"binary pattern"` results, including *Reflected digit counts, colour control and progression-length boundaries*. That record discusses maximal monochromatic progression lengths and a reflection between patterns. I found no treatment of the two classifications under review in those records. A separate, more elaborate field query timed out. [DataCite topic search](https://api.datacite.org/dois?query=%22binary%20pattern%20sequences%22) · [He, Zixuan topic query](https://api.datacite.org/dois?query=creators.name%3A%22He%2C%20Zixuan%22%20AND%20%28%22binary%20pattern%20sequences%22%20OR%20%22Hendel%22%20OR%20%22all-one%20pattern%22%20OR%20%222505.20547%22%29) · [Progression constants](https://doi.org/10.5281/zenodo.25033428) · [Reflected digit counts](https://doi.org/10.5281/zenodo.25032228)
- **Citations.** OpenAlex indexed one citing work, Dean Kelley’s *Technical Report Column*, *ACM SIGACT News*, pp. 27–37, September 2025. Crossref’s abstract introduces the column. The ACM full-text request returned HTTP 403, so I could not inspect its discussion of Hendel. Semantic Scholar’s citation endpoint returned HTTP 429. The DataCite related-identifier query returned zero records. The citation search therefore leaves the column’s contents unresolved. [OpenAlex citing works](https://api.openalex.org/works?filter=cites:W4414455600) · [Column DOI](https://doi.org/10.1145/3767145.3767148) · [Crossref metadata](https://api.crossref.org/works/10.1145/3767145.3767148)
- **Related literature.** I searched the identifier, title fragments, Hendel with square factors and maximal runs, generalized Rudin–Shapiro sequences, and binary pattern sequences in web, arXiv, OpenAlex and Crossref results. The Walnut bibliography lists Hendel’s paper. Related results included Sobolewski’s work on monochromatic arithmetic progressions and papers on noncorrelation. I found no proof of either full statement in the results inspected. [Walnut bibliography](https://cs.uwaterloo.ca/~shallit/walnut-papers.html) · [Sobolewski](https://arxiv.org/abs/2204.05287) · [OpenAlex title search](https://api.openalex.org/works?filter=title.search:binary%20pattern%20sequences)
- **GitHub.** I searched the seven repositories below for the arXiv identifier in issues and PRs, including a separate issue query for each repository and dedicated PR searches for Open Math Agents. I also searched topic and title phrases, including `"binary pattern sequences"`, `"Hendel" "squares"` and `"Runs, Squares, Palindromes"`. The apparent topic hits I inspected concerned a Kenyon problem and Knuth’s one-four conjecture. Default-branch code search returned no match for the exact identifier. Some individual phrase searches received HTTP 429. A later combined identifier and title-phrase code query completed with no matches. I also checked the local Open Math Agents upstream index and found no matching identifier or title in `data/extra2.json`. These searches cover the indexed material returned by the services. [Kenyon issue](https://github.com/the-omega-institute/trureturing/issues/23048) · [Knuth PR](https://github.com/lefttosolve2/open-math-agents/pull/364648)

| GitHub source | Result in the searches above |
|---|---|
| [trureturing](https://github.com/the-omega-institute/trureturing) | No relevant proof identified |
| [open-math-agents](https://github.com/lefttosolve2/open-math-agents) | No relevant proof or PR identified |
| [kiwi-math-slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop) | No relevant proof identified |
| [open-math-swarm](https://github.com/AccelerateHumanity/open-math-swarm) | No relevant proof identified |
| [unsolved-science issues](https://github.com/Okidoki9903/unsolved-science/issues) | No matching identifier or targeted topic issue found |
| [formal-papers-2025](https://github.com/google-deepmind/formal-papers-2025) | No relevant formalization identified |
| [formal-papers-2026](https://github.com/google-deepmind/formal-papers-2026) | No relevant formalization identified |

The restricted citation access and incomplete indexing leave priority unresolved. The mathematical verdict is **CORRECT / PROVED for both results**, with the source-context edit at line 83.
