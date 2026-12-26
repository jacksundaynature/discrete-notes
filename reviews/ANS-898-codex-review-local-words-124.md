# Main review of report 124 — Odd wheels and the graphs of \(k\)-local words

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-124](../papers/local-words-odd-wheels/paper.md); the line numbers refer to it. The corrections it asks for, of a statement about a cited paper and of the author lists, and a reference for the upper bound in the remark on the factorial layer were made afterwards and not reviewed again. The programs of the reviewer and ANS-821, an earlier answer with other graphs, are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `d3978d2b236a99bdf4cb6bb7ae6c9e97a5f221d35bf5474cc34df07058efc4db`.

**Both main results are CORRECT and PROVED.** Every odd wheel \(W_s\) with \(s\ge5\) rim vertices is a minimal forbidden induced subgraph of \(\mathcal L^k\) for every \(k\ge2\). For each fixed \(k\ge2\), \(\mathcal R^k\) belongs to the factorial layer. **ANS-821, Lemma 1 is also CORRECT.** The two internal gaps already account for both available marked blocks before \(x\) is marked.

I found a **WRONG citation claim on line 49** and incomplete author lists on lines 53 and 59. Neither affects the proofs. I verified all eight entries in the frozen version’s `SHA256SUMS`. Line numbers below count blank lines in that version of `paper.md`.

## 1. Source text and conventions

I used Böll et al., [*Word-Representable Graphs and Locality of Words*, arXiv:2506.19493v1](https://arxiv.org/abs/2506.19493v1). The PDF and HTML number some results differently. In particular, the Bell-number lower bound is **Theorem 4.4 in HTML and Theorem 25 in the PDF**. The report uses the HTML numbering. The quotations below preserve the wording, with mathematical typography normalized.

**Both questions, §6, PDF p. 14.** [Source](https://arxiv.org/pdf/2506.19493v1#page=14)

> In particular, it is unknown if \(\mathcal{L}^{k}\) is finitely defined for \(k>1\). It is unclear if \(\mathcal{R}^{k}\) also belongs to the factorial layer.

**Locality, §2, PDF Definitions 4–5, HTML Definitions 3–4.** [Source](https://arxiv.org/pdf/2506.19493v1#page=4)

> A marked block (or just block) is a maximal consecutive factor of marked letters.

> A word \(w\in\Sigma^{\ast}\) is called \(k\)-local for some \(k\in\mathbb{N}\) if there is a marking sequence \(\sigma\) such that \(w_i\) contains at most \(k\) marked blocks at every stage \(i\). It is called strictly \(k\)-local if it is \(k\)-local but not \((k-1)\)-local.

Here \(\sigma\) enumerates the alphabet of the word. At stage \(i\), every occurrence of each of the first \(i\) letters is marked.

**The graph classes, §2, PDF Definitions 2 and 6, HTML Definitions 2 and 5.** [Source](https://arxiv.org/pdf/2506.19493v1#page=4)

> A graph is \(k\)-representable for some \(k\in\mathbb{N}\) if there exists a \(k\)-uniform word representing it.

> We denote the class of word-representable graphs by \(\mathcal{R}\). For every \(k\in\mathbb{N}\), we denote the class of \(k\)-representable graphs by \(\mathcal{R}^{k}\) and the class of graphs representable by \(k\)-local words by \(\mathcal{L}^{k}\).

**Factorial layer, §5, PDF p. 13, after the bounded-clique-width counting corollary.** [Source](https://arxiv.org/pdf/2506.19493v1#page=13)

> A class with speed \(f(n)\) belongs to the factorial layer if there are constants \(C_1,C_2>0\) such that
> \[
> n^{C_1n}\le f(n)\le n^{C_2n}.
> \]

The speed counts graphs with vertex set \([n]\). The source defines finite definability using a finite set of forbidden **induced** subgraphs. These conventions matter for both arguments. [Source, §4, HTML Definitions 6 and 8](https://arxiv.org/html/2506.19493v1#S4)

## 2. Line-by-line mathematical review

### 2.1. Questions, definitions and scope

| Lines | Verdict | Finding |
|---|---|---|
| 5 | **CORRECT** on the earlier mathematical result | The objection to ANS-821 Lemma 1 fails for the reason in §4 below. The wheel proof is independent of that lemma. I make no priority judgment. |
| 9, 13 | **CORRECT** on the questions and answers | Line 13 reproduces the two sentences of §6. On line 9 use “Böll et al.” because the source has seven authors. |
| 15 | **CORRECT** | Both letters under consideration occur in the word and are distinct. Their projection has no equal consecutive symbols exactly when it is one of the alternating forms in [1]. The block, uniformity, heredity and finite-basis conventions agree with the source. |
| 17 | **CORRECT** | \(W_s\) has \(s+1\) vertices and \(F_r\) has \(r+1\). Thus \(W_5\) has six vertices. |
| 19 | **CORRECT — PROVED** | The proof establishes minimality for every fixed \(k\ge2\) and every odd \(s\ge5\). |
| 21 | **CORRECT — PROVED** | The \(k=1\) class is the threshold graphs, with forbidden induced subgraphs \(2K_2,P_4,C_4\). The stated dichotomy follows for positive integral \(k\). [Source, Theorem 4.2 and Fig. 2](https://arxiv.org/html/2506.19493v1#S4) |

### 2.2. Odd wheels and minimality

**Line 25 — CORRECT, PROVED.** The cited neighbourhood statement appears in Kitaev’s survey, Theorem 17. The apex version in Theorem 16 and the odd-wheel paragraph immediately following it already suffice. The survey attributes the result to Kitaev and Pyatkin. [Kitaev, §3, Theorems 15–17](https://arxiv.org/pdf/1705.05924#page=13)

Here is a self-contained verification of the part needed. A representing word can be made uniform by repeatedly prefixing the letters whose counts are below the current maximum, once each in order of first appearance. For a pair receiving two prefixed letters, the prefix repeats its initial order. For a pair receiving just one, only the less frequent letter is prefixed. If the pair alternated, the more frequent letter had to occur first, so alternation persists. An existing equal consecutive pair in a projection persists under prefixing. Repetition therefore gives a uniform representation.

Rotate the uniform word to start at the hub \(h\). Rotation preserves alternation because the two letters in each pair have equal multiplicity, so an alternating projection alternates cyclically. Each rim letter alternates with \(h\), giving a word
\[
hP_1hP_2\cdots hP_t
\]
with each \(P_i\) a permutation of the rim. Two rim letters alternate exactly when their relative order is the same in every \(P_i\). Intersecting these linear orders gives a partial order whose comparability graph is the rim.

A transitively oriented triangle-free graph has no directed two-edge path, since transitivity would require the third edge. Thus every vertex of the cycle must be a source or a sink, alternating around the rim. This is impossible for odd \(s\ge5\). The hub therefore excludes \(W_s\) from all word-representable graphs and hence every \(\mathcal L^k\).

**Line 27 — CORRECT, PROVED.** The inclusion
\[
\mathcal L^2\subseteq\mathcal L^k\qquad(k\ge2)
\]
uses the **same word and the same marking sequence**. At most two blocks implies at most \(k\). The source separately defines strict locality.

For heredity, restrict the word to the retained alphabet and restrict the marking order accordingly. Every surviving pair has its original two-letter projection. At each retained stage, deleting positions can shorten, erase or join old marked blocks. It cannot split one into two, since the surviving positions within a marked block remain consecutive after deletion. This proves the needed restriction property directly. [Source, Theorem 4.1](https://arxiv.org/html/2506.19493v1#S4)

Deleting the hub gives \(C_s\). Deleting a rim vertex breaks the rim into \(P_{s-1}\) and retains the universal hub, giving \(F_{s-1}\). Every proper induced subgraph omits some \(v\), so it is induced in one of these \(W_s-v\). This covers arbitrary further deletions, including disconnected subgraphs.

### 2.3. Cycle word

**Lines 29–31 — CORRECT, PROVED.** Number the factors \((i+1,i)\) by \(i=1,\ldots,s-1\). The occurrence positions are
\[
1:\{2\},\qquad
i:\{2i-3,2i\}\quad(2\le i\le s-1),\qquad
s:\{2s-3\}.
\]

- The two singletons give the closing edge \(1s\).
- The projections at the ends are \(212\) and \((s-1)s(s-1)\). Interior successive pairs give \(i(i+1)i(i+1)\).
- For \(j\ge i+2\), the last \(i\) precedes the first \(j\). Except for \(1,s\), at least one multiplicity is two, which prevents alternation. This includes the boundary cases where exactly one letter is a singleton.
- After marking \(1,\ldots,j\), \(2\le j<s\), the marked set is \([1,2j-2]\cup\{2j\}\). Position \(2j-1\) is the unmarked \(j+1\). The first stage marks just position 2 and the last marks everything.

The formula works at \(s=3\) as well. The word \(2132\) represents the triangle and has block counts \(1,2,1\).

### 2.4. Fan word

**Lines 33–34 — CORRECT, PROVED.** Both \(A\) and \(B\) are permutations. The factors of \(A\) pair each even number with its successor, in decreasing order of the pairs, with the terminal \(1\) and any initial unpaired \(r\). Those of \(B\) pair each odd number with its successor in reverse within-pair order, with any unpaired \(r\) at the end. The \(r=6\) example is correct.

**Line 35 — CORRECT, PROVED.** Each hub projection is \(ihi\). For \(i<j\), agreement of the two orders gives \(ijij\) or \(jiji\), while disagreement gives \(ijji\) or \(jiij\). The order in \(A\) is increasing on the pair exactly when \(i\) is even and \(j=i+1\). The order in \(B\) is decreasing on the pair exactly when \(i\) is odd and \(j=i+1\). These two exceptions are disjoint. Exactly one occurs for each path edge, and neither occurs for any other pair. Thus the graph is exactly the fan.

**Line 37 — CORRECT, PROVED.** The completely marked suffix of \(A\), the hub and the completely marked prefix of \(B\) form one contiguous block, allowing empty portions. For \(1\le j<r\), exactly one pair straddles the cutoff between \(j\) and \(j+1\). It is in \(B\) for odd \(j\) and in \(A\) for even \(j\). In either case the unmarked \(j+1\) faces the hub, separating the extra marked \(j\) from the central block. No third block occurs. For \(r=1\) the word is \(1h1\), and there is no intermediate stage.

**Lines 19 and 27–37 — CORRECT, PROVED.** To make the last implication explicit, if \(\mathcal L^k=\operatorname{Free}(M)\) with finite \(M\), every \(H\in M\) is itself outside the class. Each excluded wheel must contain some \(H\in M\) induced. Minimality forces \(H\cong W_s\). Their orders \(s+1\) are unbounded, contradicting finiteness. This resolves the finite-definition question without giving a complete obstruction list.

### 2.5. Uniform representations and the factorial layer

**Line 41 — CORRECT, PROVED.** The two constructions have maximum multiplicity two. The prefix operation above makes them 2-uniform, and prefixing the initial permutation of all letters repeatedly raises uniformity to any prescribed \(k\ge2\). Restriction preserves uniformity on retained letters. Thus the same wheels are minimal obstructions for all those \(\mathcal R^k\), as well as for \(\mathcal R\). The cited Remark 1 is the HTML numbering, Remark 3 in the PDF. [Source, §2](https://arxiv.org/html/2506.19493v1#S2)

**Line 42 — CORRECT, PROVED for fixed \(k\ge2\).** The labelled lower bound is exactly [1, HTML Theorem 4.4, PDF Theorem 25]. It can also be seen directly. Make each block of a partition a clique and repeat its permutation \(k\) times before moving to the next block. Within a block all pairs alternate. Between blocks the projection is \(a^kb^k\), which fails to alternate for \(k\ge2\). The connected components recover the partition. [Source, §4](https://arxiv.org/html/2506.19493v1#S4)

For an elementary lower estimate put \(m=\lfloor n/2\rfloor\). Keep \(1,\ldots,m\) in distinct blocks and assign each other label independently to one of those blocks. This gives
\[
B_n\ge m^{\,n-m}\ge n^{n/4}\quad(n\ge6),
\]
since \(m\ge\sqrt n\) there. For \(n=1,\ldots,5\) the Bell numbers \(1,2,5,15,52\) also satisfy this bound. This dispenses even with the possible ambiguity about small \(n\) in the displayed definition.

Each \(k\)-uniform word on \([n]\) determines one labelled graph. Surjectivity onto \(\mathcal R^k_n\) is enough. In fact
\[
n^{n/4}\le B_n\le |\mathcal R^k_n|
\le\frac{(kn)!}{(k!)^n}\le n^{kn}.
\]
One can take \(C_1=1/4,\ C_2=k\). For \(k=1\) every permutation represents \(K_n\), so the speed is 1. The \(k>1\) scope is essential.

## 3. Independent computations

**COMPUTED.** I wrote and ran `audit.py` and `locality.py` independently of the report’s search procedure. Both exited successfully. The odd-wheel test decides unrestricted word-representability, so its negative answers cover arbitrarily long words.

### Words and marking orders

For each letter I collected its positions. For each unordered pair I merged the two position lists, tested successive projected symbols for inequality and compared the result with the intended edge predicate. At each stage I counted marked positions whose predecessor was absent or unmarked. The fan permutations were constructed by sorting with keys \((-\lfloor i/2\rfloor,i)\) and \((\lfloor(i-1)/2\rfloor,-i)\), respectively.

| Family | Range | Cases | Pair or block-count failures |
|---|---:|---:|---:|
| \(C_s\) | \(3\le s\le300\) | 298 | 0 |
| \(F_r\) | \(1\le r\le300\) | 300 | 0 |

Every stage count agreed with the exact sequence \(1,2,\ldots,2,1\), with an empty middle for \(F_1\).

### Unrestricted wheels

The hub reduction in §2.2 turns the search into a finite test. Group all rim permutations by their comparisons on the rim edges. Within each group, take the pairs whose comparison is constant across **all** permutations. The group realizes the rim exactly when this set equals the rim edges. Any additional forced pair persists in every subfamily. Conversely, the whole group witnesses an exact intersection when no extra pair is forced.

| Wheel | Rim permutations | Edge-order patterns | Exact intersections |
|---|---:|---:|---:|
| \(W_4\) | 24 | 14 | 2 |
| \(W_5\) | 120 | 30 | **0** |
| \(W_6\) | 720 | 62 | 2 |
| \(W_7\) | 5,040 | 126 | **0** |

Thus the independent exhaustive test rejects \(W_5,W_7\) and accepts both even controls. The mathematical odd-wheel proof covers every odd \(s\ge5\).

### Lines 43 and 47

**Line 43 — CORRECT, COMPUTED.** I independently reproduced the locality claims for the two even wheels. Lemma 1 reviewed below supplies a singleton on the rim by projection. Alternation with it limits the hub to one or two occurrences. With one hub the word has form \(P h S\). With two it has form \(P h Q h S\), where \(Q\) is a full rim permutation. In both cases \(P,S\) are ordered subsets without repetition. I enumerated these possibilities on the labelled rim, required the exact wheel, then tested marking orders by recursion on subsets.

| Rim size | Hub copies | Representing words | Words admitting a 2-local order |
|---:|---:|---:|---:|
| 4 | 1 | 32 | 32 |
| 4 | 2 | 544 | 240 |
| 6 | 1 | 0 | 0 |
| 6 | 2 | 6,912 | 0 |

This gives \(W_4\in\mathcal L^2\) and \(W_6\notin\mathcal L^2\). Word-representability of \(W_6\) follows independently from the permutation test. The cycle and fan proofs cover all one-vertex deletions.

**Line 47 — CORRECT on the algorithm and reported ranges.** In `member.py`, lines 15–34 and 36–54, a previously marked block must stay contiguous. The next letter can therefore be inserted only in gaps or at the ends. All ways to join neighbouring pieces are enumerated. Each actual witness yields such a history. Conversely, any later insertion respects every earlier block and can only leave earlier blocks separate or join them when projected back. Checking the new letter against the marked ones suffices because later letters disappear in those projections. The multiplicity cutoff is justified by [1, HTML Lemma 3]. For wheels it also follows because each letter has a neighbour, so every internal gap between copies contains that neighbour and occupies a distinct block before the letter is marked if the neighbour is earlier. If it is later, the copies must occupy separate blocks after marking.

I also independently enumerated double-occurrence words in order of first appearance and took all relabellings of their graphs. For \(n=1,\ldots,6\) the labelled counts were \(1,2,8,64,1024,32636\), agreeing with `circle6.py`. I inspected the frozen output for the four damaged inputs and the threshold-graph controls through \(n=5\). I did not independently rerun those controls or the report’s entire membership search.

## 4. ANS-821, Lemma 1

**CORRECT — PROVED, lines 124–138.** The disputed sentence at line 130 is “Marking \(x\) produces a single contiguous marked block containing all the letters marked so far.” The preceding argument forces this. The distinction between a gap **containing** a marked position and a gap **completely filled** by marked positions is worth spelling out.

1. **Lines 126–128.** Assume all letters occur at least twice. If \(x\) occurs \(t\ge3\) times, at most two marked blocks cover its copies just after marking it. At least one block contains two consecutive copies. No later neighbour could occur between them, so all neighbours are earlier.
2. **Line 130.** Fix an earlier neighbour \(y\). Each of the \(t-1\) internal gaps contains \(y\). Before marking \(x\), the unmarked copies of \(x\) separate these gaps, hence they require at least \(t-1\) distinct marked blocks. Thus \(t=3\). Each gap contains exactly one block and there is no marked position outside the two gaps.
3. **The decisive point at line 130.** The same-block pair from line 128 gives **one completely marked gap** before marking \(x\). In the other gap there is a marked block, but it could a priori have unmarked letters on either side. Here one must use the multiplicities of the earlier neighbours carefully. Every earlier neighbour \(y\) occurs once in each gap and cannot occur outside them. Thus it has exactly two copies. Every earlier letter with a later neighbour must likewise have one copy in each of the two blocks, since it occurs at least twice. Such a letter has identical projections onto any later letter, up to renaming, as \(y\) has. This observation alone does **not** force the second gap to be full.

In fact, the proposed objection identifies a genuine missing inference in the **one-block sentence**. A direct repair avoids that sentence altogether, as follows.

**Repair of lines 130–132.** Let \(B_1,B_2\) be the two pre-\(x\) blocks, one in each internal gap. Write the marked part with its surrounding unmarked letters as
\[
U\,x\,U_1B_1V_1\,x\,U_2B_2V_2\,x\,V .
\]
All the \(U,V,U_i,V_i\) use later letters only. One gap is full. Suppose the first is full, by reversal if necessary. If both \(U_2,V_2\) are nonempty, marking \(x\) creates three blocks, impossible. If exactly one is nonempty, there are two blocks. When \(V_2\) alone is nonempty, both \(B_1,B_2\) lie in the same resulting block, so the connectivity argument applies. When \(U_2\) alone is nonempty, the two resulting blocks are \(xB_1x\) and \(B_2x\). Any earlier letter having a later neighbour must occur once in each \(B_i\). For a later letter \(z\) to alternate with it, \(z\) must occur in \(U_2\).

There is a shorter complete repair that covers this last configuration too. **Choose \(x\) to be the first letter marked at least three times.** All earlier letters now occur exactly twice. Every earlier letter is confined to \(B_1,B_2\). A letter appearing twice within one \(B_i\) has no later neighbour and cannot be adjacent to \(x\). A letter crossing the two blocks alternates with \(x\), since its projection is \(xyxyx\). Consequently exactly the two neighbours \(a,b\) of \(x\) cross the blocks. For every later \(z\), their projections against \(z\) coincide up to renaming. Since \(a,b\) are nonadjacent and have no common neighbour other than \(x\) in \(C_s\), neither has a later neighbour. Thus no earlier vertex, and no \(x\), has a later neighbour. Connectivity forces \(x\) last.

**Lines 134–138 — CORRECT after that repair.** The first two marked letters occur twice each. Both have an outside neighbour, so each has one occurrence in each of the two blocks. Their projections against every unmarked letter agree after renaming. A cycle of length at least five has no such twins. This proves the lemma.

**Final verdict on the old proof — GAP, repairable.** The stronger one-block inference in line 130 does not follow merely from having one block in each gap. For instance, in \(x\,a\,b\,x\,z\,b\,a\,x\), marking \(a,b,x\) gives two blocks at the third stage, with both \(a,b\) alternating with \(x\). This illustrates the local inference, without claiming a cycle counterexample. The first-triple argument above proves the lemma and justifies its use in the independent even-wheel check. My initial assessment of that sentence was too strong.

## 5. Prior work and corrections

**Search record, 2026-12-26 JST, last time check 13:08:22.** These are search findings and specialist judgments. I make no novelty claim.

### Citation trail

- OpenAlex merged the arXiv DOI with the conference record. Its citing-work query returned two records. [OpenAlex citing works](https://api.openalex.org/works?filter=cites:W4411806317&select=id,title,doi,publication_date) · [Published source](https://doi.org/10.1007/978-3-031-97100-6_4)
- **[4] cites [1]** in the introduction and reference 2. It studies a different representation by two words. Theorem 3.9 and Remark 8 discuss a related speed upper bound. I found neither requested answer stated there. [Adamson et al., *2-word-\(\pi\)-representable Graphs*](https://arxiv.org/abs/2605.27183)
- **The other indexed citation is *Word-Representability of Directed Graphs*.** Crossref reference 6 explicitly gives the DOI of [1]. I verified the bibliographic link. The full chapter was unavailable to me, so whether it discusses either answer remains unverified. [Chapter](https://doi.org/10.1007/978-3-032-41167-9_3) · [Crossref record](https://api.crossref.org/works/10.1007/978-3-032-41167-9_3)
- **Line 49 — WRONG as to [5].** The phrase “two later papers that cite [1], [4] and [5]” misclassifies [5]. Its arXiv v1 bibliography contains no entry for Böll et al. or the source title. Its reference 7 points to *Determining Factorial Speed Fast*. Replace the phrase with “two related later papers [4, 5], of which [4] cites [1].” The report’s statement about its own earlier API failures is compatible with the successful OpenAlex lookup in this review. Semantic Scholar returned HTTP 429 here. [Fernau et al., references](https://arxiv.org/pdf/2604.19719#page=20)
- **Relevant general theorem for line 42.** Feng, Fernau, Fleischmann, Kindermann and Sacher, Theorem 1, give at-most-factorial speed for finite binary representation languages. Take the two alternating strings of length \(2k\). Every \(k\)-uniform representation is a witness in that language model, so the general theorem supplies the upper bound by containment. The Bell lower bound in [1] completes the argument. Their Remark 1 already applies this method to bounded representation number in a special case. This deserves a citation even if the elementary count is kept. [*Determining Factorial Speed Fast*, Theorem 1 and Remark 1](https://arxiv.org/pdf/2602.24064#page=7)

**Lines 9, 53 and 59 — incomplete attribution.** Use “Böll et al.” on line 9. Reference [1] omits Jana Kreiß, Tim Löck, Kajus Park and Max Wiedenhöft. Reference [4] omits Silas Cato Sacher. Use the complete author lists or indicate truncation with “et al.” [Source author list](https://arxiv.org/abs/2506.19493) · [Reference [4] author list](https://arxiv.org/abs/2605.27183)

### DataCite, web and GitHub

- **DataCite.** I searched the exact source title and ID, `k-local words` with `graphs`, `word-representable` with `factorial layer`, `Bell number`, `finitely defined`, and `odd wheels`. The title and local-word topic queries returned the source. Other hits included Andrew Collins’s thesis on hereditary speed, near-triangulation records and formalization collections. I found no direct resolution in the returned metadata. The creator query for **He, Zixuan** combined with word-representability, locality of words, \(k\)-local words, odd wheels or factorial layer returned zero. Broadening to wheel graphs returned three unrelated records, including a directed-wheel invariant-factor paper. One additional forbidden-induced-subgraphs query timed out. [DataCite topic query](https://api.datacite.org/dois?query=%22k-local%20words%22%20AND%20%22graphs%22) · [Creator and topic query](https://api.datacite.org/dois?query=creators.name%3A%22He%2C%20Zixuan%22%20AND%20%28%22word-representability%22%20OR%20%22word-representable%22%20OR%20%22locality%20of%20words%22%20OR%20%22k-local%20words%22%20OR%20%22odd%20wheels%22%20OR%20%22factorial%20layer%22%29)
- **Web and arXiv.** I searched the source title and identifier with locality, finite definability, forbidden induced subgraphs, odd wheels, fans, cycles, fixed uniformity, representation number and factorial speed. I checked the relevant statements of the survey and the later papers above. The classical odd-wheel obstruction is explicit in Kitaev’s survey. I found no explicit treatment of the two marking orders in these results. [Kitaev, §3](https://arxiv.org/pdf/1705.05924#page=13)
- **GitHub.** I searched default-branch code for `2506.19493`, `word-representable`, `k-local words`, `locality of words`, and combinations involving wheels and factorial growth. I also searched open-math-agents PRs and unsolved-science issues. The wheel code hit concerned a separate small-graphs formalization. The local-words PR hit concerned a binary-word OEIS problem. I found no matching resolution in the returned results. A separate exact-title code search hit HTTP 429. The repositories searched were [trureturing](https://github.com/the-omega-institute/trureturing), [open-math-agents](https://github.com/lefttosolve2/open-math-agents), [kiwi-math-slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop), [open-math-swarm](https://github.com/AccelerateHumanity/open-math-swarm), [unsolved-science issues](https://github.com/Okidoki9903/unsolved-science/issues), [formal-papers-2025](https://github.com/google-deepmind/formal-papers-2025) and [formal-papers-2026](https://github.com/google-deepmind/formal-papers-2026).

### Specialist assessment

**The factorial-layer answer is immediate** once \(k\) is fixed and one reads the labelled-speed convention. The source supplies the lower bound, and the length of the encoding supplies the upper bound. The general finite-language theorem gives a second route.

**The wheel answer is a short construction.** A specialist would likely recognize the odd-wheel obstruction and the two deletion types immediately. The classical word-representability result alone supplies no two-block marking order for the deletions. The cycle and fan witnesses, especially the split pair in the fan at each marking stage, are the substantive additional step.

**Editorial recommendation.** Keep both mathematical results. Correct line 49 and the author lists, add the finite-language citation, and give the one-line partition estimate on line 42. The frozen proof does not depend on the repair to ANS-821.
