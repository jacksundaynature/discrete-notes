# Referee report on AMR-2026-142, frozen v1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the first fixed text of [AMR-2026-142](../papers/schur-numbers-single-green-equation/paper.md); line numbers refer to it. The correction it asks for (the paragraph on earlier work) was made afterwards, together with two small additions it suggests. A second AI review (ANS-970) checked the revised passages and the fidelity of the Lean statements by reading the source without recompiling it. It confirmed the mathematical statements and identified two comments that overstate the mask checks. Those two comments have since been rewritten. The programs of the reviewer are not included. Apart from this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `3b600d2f723f1aaa24a35c8d79d2aea746169cfd68ed78afeb87f53355d61d64`.

**Verdict: CORRECT for both theorems.** Theorem 1 is **PROVED**. Theorem 2 is **PROVED with finite COMPUTED cases**, using the source’s Theorem 1.1 for \(S_k\). I independently reproduced all six nonexistence results, all six extremal counts, the entire \(k=12\) surplus, and all 41 finite counterexamples. **Section 6 has a scope GAP** in its description of the source’s minimum-number-of-tests result. The repair is given below.

Among the \(k\) asked about in §8, the single equation gives the correct threshold **exactly for \(10,11,12\)**. It gives exactly the extremal colorings for **10 and 11**. For **12**, it admits **2,048 additional labeled colorings**, or **1,024** after interchanging red and blue.

Line numbers below refer to frozen `paper.md` unless a different file is named. Source line numbers refer to the v1 `main.tex`. I verified all 20 entries in `SHA256SUMS` and left the frozen folder untouched.

## 1. Source statements and interpretation

### Verbatim source text

The following quotations use the mathematical notation of [arXiv:2612.27463v1, §1](https://arxiv.org/html/2612.27463v1#S1) and [the end of §8](https://arxiv.org/html/2612.27463v1#S8).

**Definition, source lines 50–59.**

> For integers \(a\le b\), let \([a,b]=\{a,a+1,\ldots,b\}\) and, for \(b\ge1\), write \([b]=[1,b]\). Given integers \(r\ge2\) and \(k_1,\ldots,k_r\ge2\), the *off-diagonal generalized Schur number* \(S(r;k_1,\ldots,k_r)\) is the least positive integer \(N\) such that, for every coloring \(\Delta\colon[N]\longrightarrow[r]\), there are an index \(j\in[r]\) and integers \(x_1,\ldots,x_{k_j+1}\) of color \(j\) satisfying
> \[
> x_1+\cdots+x_{k_j}=x_{k_j+1}.
> \]
> The integers need not be distinct.

**Specialization, source lines 67–73.**

> Thus we seek the largest \(N\) for which there is a partition
> \[
> [N]=R\sqcup B\sqcup G
> \]
> with \(R\) and \(B\) sum-free and \(G\) \(k\)-sum-free. We call such a coloring *valid*. It is *extremal* if \(N=S(3;2,2,k)-1\). The colors red, blue and green are labeled, and a color class may be empty.

**Theorem 1.1, source lines 84–92.**

> For every integer \(k\ge2\),
> \[
> S(3;2,2,k)=
> \begin{cases}
> 9k-4,&\text{if }k\not\equiv1\pmod5,\\
> 9k-5,&\text{if }k\equiv1\pmod5.
> \end{cases}
> \]

The notation in source lines 100–106 is \(u=k-1\), \(\varepsilon=\mathbf1_{5\mid u}\), \(N_k=9u+4-\varepsilon=S_k-1\). The number of valid labeled colorings of \([N_k]\) is \(\mathcal E(k)\).

**Theorem 1.2, source lines 108–124.**

> Let \(k\ge2\) and put \(d=\lfloor(u+3)/8\rfloor\). Then
> \[
> \mathcal E(k)=
> \begin{cases}
> 18 & k=2,\\
> 2\cdot3^u & k\ge3,\ 5\nmid u,\\
> 8\cdot3^{u-1} & 10\mid u,\\
> 8\cdot3^{u-1}+(u+3-2d)2^u+2^d(2^{d+1}-1)&u\equiv5\pmod{10}.
> \end{cases}
> \]
> For \(k\ge3\) and \(5\nmid u\), up to an interchange of red and blue, the coloring is prescribed outside the progression \(\{2u+5i:1\le i\le u\}\), on which the colors may be chosen independently. For \(5\mid u\) the term \(8\cdot3^{u-1}\) counts precisely the colorings with least green element \(5\). The remaining colorings have least green element \(4\).

**Both questions, source lines 1585–1587.**

> For \(k\ge6\) with \(k\bmod11\notin\{6,7,8,9\}\), determine when the single equation \(x+y+(k-2)z=t\) in green gives the correct threshold. For those \(k\), does it also give exactly the extremal colorings?

### Reading of the questions

**CORRECT — lines 13–15, 19–21.** The coefficient \(k-2\) applies to the repeated green summand \(z\). The three summands \(x,y,z\) may coincide in any way. The source reiterates this for partition tests at lines 145–150. Positivity forces \(t\) to exceed each summand. Red and blue each forbid \(x+y=t\), including \(x=y\). Green carries \(k\). [Source, §1](https://arxiv.org/html/2612.27463v1#S1)

Write \(U_k\) for the least impossible length for the single test. Every full-valid coloring passes it, by taking \(k-2\) copies of \(z\), so \(U_k\ge S_k\). Restriction to prefixes preserves both kinds of validity. Consequently the correct threshold means precisely that no single-test coloring exists on \([S_k]\). Preservation of extremal colorings means equality of the two **sets of labeled colorings on \([S_k-1]\)**, as specified in source lines 150–156. Counting suffices once inclusion is established.

**CORRECT — lines 19–21.** The source asks the second question only for those \(k\) giving the correct threshold. The three surviving \(k\ge6\) have residues \(10,0,1\) modulo 11. All are in scope. The report answers both questions for every requested \(k\). It also covers \(3,4,5\) and the excluded residues. The separate classification problem on \([S_k-2]\) at source line 1588 lies outside these two questions.

## 2. Theorem 1, line by line

**CORRECT — PROVED, lines 17 and 25–41.**

| Lines | Verdict and derivation |
|---|---|
| 25–29 | **CORRECT.** In \([0,1)\), green is \([0,1/6)\cup[5/6,1)\). The remaining consecutive pieces are blue, red, blue, with cuts at \(1/6,1/3,2/3,5/6\). Each cut belongs to the piece on its right. |
| 31, red | **CORRECT.** Modulo one, \(R+R=[2/3,1)\cup[0,1/3)\). The endpoint \(1/3\) is excluded and \(2/3\) is outside red. |
| 31, blue | **CORRECT.** Adding the two blue components to themselves gives \([1/3,2/3)\) and \([4/3,5/3)\), equal modulo one. The mixed sum is \([5/6,7/6)\), wrapping to \([5/6,1)\cup[0,1/6)\). Neither contains a blue point. This also handles doubling a single point. |
| 33 | **CORRECT.** Put \(m=k-2\) and choose \(j=\lceil m/12-1/2\rceil\). Then \(1/12\le(j+1/2)/m<1/12+1/m\le5/48\). The strict upper inequality handles the half-open window even when \(m=48\). At \(k=50\) this gives \(9/96=3/32\). Also \(m\alpha=j+1/2\). |
| 35 | **CORRECT.** Since \(x+y\ge2\), \(mz\le10k-21=10m-1\). Thus \(1\le z\le9\), including the case \(x=y=1\). |
| 37 | **CORRECT.** Multiplication of the window by \(2,4,6,8\) gives exactly \([1/6,5/24),[1/3,5/12),[1/2,5/8),[2/3,5/6)\). All lie in \([1/6,5/6)\). In particular \(1/6\) is outside green and the green endpoint \(5/6\) is unattainable here. |
| 38 | **CORRECT.** The remaining \(z\) are odd, so \(mz\alpha\equiv z/2\equiv1/2\pmod1\). |
| 39 | **CORRECT.** Take representatives of the two green points in \([-1/6,1/6)\). Their sum belongs to \([-1/3,1/3)\). Translation by \(1/2\) puts it in \([1/6,5/6)\), disjoint from green. This argument permits coinciding variables. |
| 41 and 17 | **CORRECT.** The difference \((10k-19)-(9k-4)=k-15\) is positive throughout the claimed range. Source Theorem 1.1 gives \(9k-4\ge S_k\). The constructed word gives \(U_k\ge10k-18>S_k\). |

The rotation construction itself is independent of the source’s threshold computation. The comparison with \(S_k\) uses its upper bound.

## 3. Independent finite verification

**COMPUTED.** I used my own Python checker `direct.py` and C++17 enumerator `audit.cpp` in the working folder. I ran the computations sequentially. The independent search counted all labeled assignments, with no color fixed at position 1.

### Explicit words and rotation controls

**CORRECT — lines 45, 75–76, `output/words.txt` lines 1–41.** I required exactly one row per requested \(k\), exactly two fields per row, alphabet contained in `RBG`, and length \(9k-4-\mathbf1_{k\equiv1\bmod5}\). All 41 words passed, totaling 10,421 letters. The measured lengths, in increasing \(k\), were

```text
 6–9    49  59  68  77
13–19  113 122 131 139 149 158 167
20–29  176 184 194 203 212 221 229 239 248 257
30–39  266 274 284 293 302 311 319 329 338 347
40–49  356 364 374 383 392 401 409 419 428 437
```

For each red or blue set \(C\), I checked \(C\cap(t-C)=\varnothing\) for every \(t\in C\). For green I formed \(G+G\) and tested every \(t-(k-2)z\) with \(t,z\in G\) and positive residual at least 2. All intersections were empty. The sumset includes doubles. These checks also cover \(z=x\) or \(z=y\).

For every \(50\le k\le240\), I took the first positive odd numerator \(a\) with \(6a\ge k-2\), used \(\alpha=a/(2(k-2))\), and assigned colors by integer arithmetic on the six equal sectors of the circle. All 191 words of length \(10k-19\) passed. This is a finite check of the construction in addition to the proof for all \(k\ge50\).

The three controls at \(k=60\) gave explicit violations of the single test.

| Change | Monochromatic violation |
|---|---|
| \(\alpha=1/12-1/100=11/150\) | Green \(12+12+58\cdot1=82\) |
| \(\alpha=3/29\), so \(58\alpha\equiv0\pmod1\) | Green \(9+1+58\cdot1=68\) |
| Change position 2 from blue to red on \([S_{60}]\) | Red \(2+510=512\) |

The checker also rejected `RR`, `BB` and `GGG` at \(k=3\) through repeated summands, and accepted `RGB`.

### Independent exhaustive search

**CORRECT — lines 46, 50–61 and 77.** My encoding maintains sets of assigned and forbidden positions for each color, represented by unsigned 128-bit masks. It generates consequences of \(a+b+q=t\) arithmetically. For red and blue \(q=0\). For green the active offsets are \(q=(k-2)z\) for assigned green \(z\) with \(q\le N-2\).

When \(p\) enters a color with current set \(A\) including \(p\), the forbidden positions for each active \(q\) include

\[
p+q+A,\qquad A-p-q,\qquad
\{p-q-a:a\in A,\ a<p-q\},
\]

and \((p-q)/2\) whenever it is a positive integer. The midpoint deals with two equal, still unassigned summands. Activating a new offset applies the rule to every current green position. I reject a conflict with an assigned color, force a position when two colors are excluded, and branch over the remaining colors otherwise.

**PROVED search invariant.** Each exclusion completes an actual forbidden equation if the excluded color is used. A completed violation is detected when its offset becomes active or when its last required position enters the color. The updates use the newly assigned position itself, so coincidences are included. Every unforced branch partitions the remaining assignments by the color of one position. Thus each passing labeled word is reached exactly once. For the full test I started with the reachable set \(\{0\}\), added \(G\) exactly \(k\) times, discarding sums above \(N\), and intersected with \(G\). Positivity makes truncation exact.

The implementation shares the general idea of forward checking with `enum.cpp`. It uses arithmetic shifts and complements in place of the frozen lists of forbidden supports, activates green offsets during search, and explores both red/blue orientations. The following are my **COMPUTED** totals.

| \(k\) | \(S_k\) | Passing on \([S_k]\) | Passing on \([S_k-1]\), labeled | With full green violation, labeled | Passing with 1 blue | Surplus with 1 blue |
|---:|---:|---:|---:|---:|---:|---:|
| 3 | 23 | 0 | 18 | 0 | 9 | 0 |
| 4 | 32 | 0 | 54 | 0 | 27 | 0 |
| 5 | 41 | 0 | 162 | 0 | 81 | 0 |
| 10 | 86 | 0 | 39,366 | 0 | 19,683 | 0 |
| 11 | 94 | 0 | 157,464 | 0 | 78,732 | 0 |
| 12 | 104 | 0 | 356,342 | 2,048 | 178,171 | 1,024 |

**Line 50 needs a justification.** If 1 is green, exchanging red and blue leaves 1 green in both orientations. The condition “1 is not red” would retain both. I explicitly checked that **none** of the passing words at the six lengths \(S_k-1\) had 1 green. The table and doubling are correct in these instances. A simple repair is to add this observation to line 50, or normalize by making the first nongreen position blue. An all-green word fails at \(t=k\) on these intervals.

As a control, I compared the independent search on \([8]\) against direct inspection of all \(3^8=6,561\) labeled words for each of the six \(k\). The counts agreed in order at \(516,614,966,1589,1589,1589\), with zero full violations among the passing words. The first complete search also reproduced all six rows before the additional checks on position 1 and the \(k=12\) product structure were added.

### The \(k=12\) products

**CORRECT — lines 63–69.** In the independent enumeration, the 354,294 labeled full-valid words reduce under red/blue exchange to \(177,147=3^{11}\) words with a common restriction outside \(27,32,\ldots,77\). There are eleven free positions. Distinct normalized words and the product cardinality give every choice. This agrees with source Theorem 1.2 for \(u=11\).

For the surplus I compared every normalized word to line 66, including all fixed letters, and encoded the ten choices as a ten-bit integer. Each integer from 0 through 1023 occurred exactly twice before normalization, once in each orientation. I also generated the 1,024 words directly from the printed pattern and checked each independently.

A short additional certificate verifies the whole surplus product at once. For each color take its largest possible set of positions in the product, allowing that color at every compatible star. The maximal red and blue sets each have size 35 and each has empty intersection with its two-fold sumset. For the maximal green set \(H\), the only possible \(z\) with \(10z+2\le103\) are \(5,6,10\). My direct set checks gave

\[
(H+H)\cap(H-50)=(H+H)\cap(H-60)=(H+H)\cap(H-100)=\varnothing.
\]

Passing the test is inherited by subsets of each color. Every word has \(5,6,63\) green, and \(9\cdot5+3\cdot6=63\) uses twelve summands. In fact the second source equation detects the same violation with \(x=z=5,\ y=6\), since \(5+3\cdot6+8\cdot5=63\). The common violation is **PROVED**. The set intersections and exhaustive identification of the surplus are **COMPUTED**.

### Frozen programs and reproducibility

**CORRECT — lines 45–46, 61 and 73–77.** I also ran the frozen components separately, directing scratch output into the working folder.

- `enum.cpp` lines 16–33, 35–45 and 47–75 implement support propagation, repeated green sums and exhaustive branching. All 12 output rows, including the node counts, matched `output/enum.txt`.
- `sat.py` lines 10–26 encode exactly one color and forbid monochromatic supports, including repeated variables. Lines 28–52 encode existential green sums by recursively requiring a witness for each selected split. The one-way implications suffice because a genuine sum supplies a chain of witnesses.
- `cubes.py` lines 31–57 check disjointness and validity and block the whole product. Lines 62–68 test the maximal possible green set. A positive result there establishes existence in a product. Counting the whole positive product at \(k=12\) is justified separately by the common witness on line 69. `lrat.py` lines 3–29 check the supplied positive unit-propagation hints to a conflict and require the empty clause. The fresh CaDiCaL run with assertions enabled matched `output/sat.txt` after removing timing lines.
- `words.py` regenerated a byte-identical word list. `verify.py` lines 34–53 reproduced `output/verify.txt`. The independent checker additionally required the exact key set and alphabet.

I ran the components individually in place of invoking `run_checks.sh` as a shell script. I used the supplied LRAT checker for the SAT rerun. My separate nonexistence check was exhaustive enumeration. I did not independently reprove the source’s general Theorems 1.1 and 1.2 or rerun its affine-form certificates.

## 4. Theorem 2 and scope

**CORRECT — lines 9, 19–21, 45–46 and 50–69.** For every \(3\le k\le49\), the explicit words or the zero counts decide the threshold. Theorem 1 covers every \(k\ge50\). At the six equal thresholds, full-valid colorings form a subset of the single-test colorings at length \(S_k-1\). The first five rows have zero surplus. The last has exactly 2,048 extra labeled words. The source’s full counts for \(k=10,11,12\) are respectively \(2\cdot3^9,\ 8\cdot3^9,\ 2\cdot3^{11}\), in agreement with the independent subtraction. [Source, Theorems 1.1–1.2](https://arxiv.org/html/2612.27463v1#S1)

**Editorial qualification — line 1.** The title says “\(k\le5\)” while the theorem starts at \(k=3\). Specify \(3\le k\le5\) in the title or state the \(k=2\) convention. At \(k=2\) the source omits the zero-coefficient variable, and the single equation is exactly the full equation. [Source, equation (1)](https://arxiv.org/html/2612.27463v1#S1)

## 5. Section 6 and prior work

**CORRECT with a scope GAP — lines 21 and 81.** Source Theorem 1.3 covers the threshold and the extremal colorings with \(j\in\{1,3\}\), subject to \(j\le k-1\), omitting a zero coefficient. Source Theorem 1.4 states the minimum under the restriction to partitions with at most three parts. The report’s phrase “one equation does not suffice” needs that restriction or an explicit reference to the particular single equation. With unrestricted partitions, the single partition \((1,\ldots,1)\) gives the full condition itself. Also, §8 asks about the remaining \(k\ge6\) individually. Saying “the other classes” could include \(k=3,4,5\), which the source settles. [Source, lines 126–139 and 159–171](https://arxiv.org/html/2612.27463v1#S1)

A replacement for the first two mathematical sentences of line 81 is

> For \(k\ge3\), the tests \(x+jy+(k-1-j)z=t\) with \(j\in\{1,3\}\) and \(j\le k-1\) suffice for both purposes, with zero-coefficient variables omitted. Among tests with at most three summand variables, the minimum for either purpose is two when \(k\bmod11\in\{6,7,8,9\}\). Section 8 asks about the single \(j=1\) test for the remaining \(k\ge6\).

**Search record — 26 December 2026 JST.** The following are observations about search coverage. The citation and metadata checks were incomplete.

| Check | Result |
|---|---|
| Later versions | The arXiv submission history displayed only v1, submitted 16 December 2026. Searches for the identifier with `v2` and `v3` found no later version. [arXiv submission history](https://arxiv.org/abs/2612.27463) |
| Citing papers | Web and literature searches used the identifier, exact title, author surnames, “single green equation”, “correct threshold”, “extremal colorings”, and the equation with \(S(3;2,2,k)\). I identified the source, mirrors and listings, and no distinct paper answering the two questions. OpenAlex, Semantic Scholar and Google Scholar did not return usable citation lists. The citation count is **unverified**. [Source record](https://arxiv.org/abs/2612.27463) |
| DataCite | I attempted the DOI and identifier, “off-diagonal generalized Schur numbers”, “Schur numbers” with “extremal colorings”, “generalized AND Schur AND numbers”, “one green equation”, and the requested creator name “He, Zixuan” with Schur, extremal colorings, and each of Ahmed, Boza and Revuelta. The API queries were inaccessible. Web searches including DataCite Commons and author/topic combinations yielded no relevant follow-up. The direct DataCite search remains **blocked**. The arXiv record displayed pending DOI registration. [arXiv metadata](https://arxiv.org/abs/2612.27463) |
| GitHub code | The single permitted code-search request for `"2612.27463"` returned HTTP 429. No results were available. I made no retry. |

The version statement is supported by the history available at review. The prior-work search remains **incomplete**. The caveat at line 81 about later citing work should stay. No novelty conclusion follows from these searches.

## 6. Final disposition

| Result | Lines | Verdict | Basis |
|---|---:|---|---|
| Definitions, questions and answers | 13–21 | **CORRECT** | Source text and logical implication |
| Theorem 1 | 17, 25–41 | **CORRECT** | **PROVED** |
| Finite counterexamples | 45 | **CORRECT** | **COMPUTED**, all 41 words |
| Nonexistence at \(S_k\) | 46 | **CORRECT** | **COMPUTED**, all six cases |
| Extremal counts and symmetry | 50–61 | **CORRECT** | **COMPUTED**, including the check at position 1 needed for doubling |
| \(k=12\) product and surplus | 63–69 | **CORRECT** | **COMPUTED** coverage and **PROVED** common violation |
| Theorem 2 | 19–21 | **CORRECT** | **PROVED** from the source threshold, Theorem 1 and the finite computations |
| Reproduction and controls | 73–77 | **CORRECT** | **COMPUTED** |
| Earlier work | 81 | **GAP** | Restore the three-part restriction and qualify search coverage |

The Section 6 correction has no effect on either theorem or on the answers to the two questions.
