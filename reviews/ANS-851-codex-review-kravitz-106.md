# ANS-851 — Main review of report 106, frozen version 1b

> Editorial note (not part of the review): in this copy only this note is added. The line numbers belong to the first version of the text. The proposals for the wording, the missing output of the axioms of `steps_sound` and the wrong file name in a comment were corrected; the Lean files were then run again. The file of Lean axioms was added after the review.

**Overall verdict — CORRECT for Lean fidelity and Corollary 2. ADEQUATE for the literature account, with one bibliographic GAP.** The Lean statements match the integer-window problem and both finite-group conclusions. The proof from the length-308 window works for every positive modulus, including moduli smaller than 308. Section 5 accurately identifies the additional trust required by the four native computations. I could confirm the journal DOI and the arXiv result, but could not independently verify the exact journal publication date or the contents and version coverage of the OpenAlex abstract.

I read the Lean definitions and theorem statements before the paper and proof bodies. I reviewed the source and supplied output without building Lean. I verified the requested manifest hash prefix `87d9e794` and all 20 entries in `SHA256SUMS`. Line numbers below refer to the frozen files unless another source is named.

## 1. Lean fidelity and trust boundary

### 1.1 Independent reading of the statements — CORRECT

My reading of the declarations alone was as follows.

| Lean location | Mathematical content |
|---|---|
| `KravitzSound.lean:10–16,97–98` | `Avoid X` excludes \(x+y-2z=42\) for every ordered triple in \(X\subseteq\mathbb Z\), allowing repetitions. `cnt X a m` counts the elements in \([a,a+m)\). `Good f n` bounds these counts by `f[m]!` for **every** \(m<n\), avoiding set and integer starting point. |
| `KravitzSound.lean:275–285` | `localMaxInt d Y` is the supremum in \(\mathbb N\) of the cardinalities of finite \(X\subseteq Y\) missing \(d\) from \(X+X-\{2z:z\in X\}\). `sumsetMod` uses pointwise dilation by the ring element \(2\). |
| `Kravitz462.lean:8–12` and `Kravitz308.lean:15–18` | The maxima for the inclusive integer intervals \([0,461]\) and \([0,307]\) at \(d=42\) are exactly \(126\) and \(84\), respectively. |
| `Kravitz308.lean:20–24` | For every positive \(n\), missing the residue of 42 in `ZMod n` implies \(11|A|\le3n\). |
| `Kravitz308.lean:26–32` | For every prime \(p\ge11\), any proper sumset \(A+A-2A\) implies \(11|A|\le3p\). |
| `Kravitz308.lean:34–36` | There exists a three-element subset modulo 11 whose sumset is proper. |

These agree with `paper.md:13–25,59–67`. The set of cardinalities contains zero and is bounded by \(|Y|\), so its natural-number supremum is the intended maximum. The equivalence at `KravitzSound.lean:285–292` allows repeated entries. In the modular definition, the scalar action sends each \(z\) to \(2z\), as the membership expansion at lines 370–375 confirms. This distinction matters for both the forbidden differences and the examples.

### 1.2 Source and DeepMind comparison — CORRECT

The source defines dilation on page 1 and the integer maximum on page 6. Page 7 explicitly uses equal variables to exclude differences \(3,6\) for the equation with right-hand side 6. The corresponding exclusions for 42 are \(21,42\). The source conjectures the **equality** \(126\) on the inclusive interval ending at 461. The abstract’s upper-bound paraphrase at `paper.md:9` is equivalent given the witness at line 29. [Lev–Matolcsi–Pach–Varga, arXiv v1, pp. 1, 6–7](https://arxiv.org/pdf/2510.16522v1)

I compared the downloaded DeepMind `Combinatorial.lean` with the GitHub file. The Git blob hash agreed, `af80da46d8dd9d6b09048c4a0790a075bb1ad302`.

- Lines 226–227 and 249–252 use `X + X - X.image (2 * ·)` and the same `sSup` over cardinalities as `KravitzSound.lean:276–280`. The change of bound variable and helper name has no mathematical effect. [DeepMind, `Combinatorial.lean:225–252`](https://github.com/google-deepmind/formal-papers-2025/blob/main/arxiv/2510.16522/Papers/arxiv_2510_16522/Combinatorial.lean#L225-L252)
- Lines 953–960 define `localMaxInt42Conjecture` by the equality at \(42,[0,461],126\). Lines 964–967 explicitly take it as `h126` and require \(461<p\). The report proves the matching equality in its own namespace. Its statement about the lack of a Lean connection is accurate. [DeepMind, `Combinatorial.lean:953–967`](https://github.com/google-deepmind/formal-papers-2025/blob/main/arxiv/2510.16522/Papers/arxiv_2510_16522/Combinatorial.lean#L953-L967)

The report’s stronger range in `paper.md:22` comes from the periodic lift. DeepMind’s interval argument uses an injective reduction of the window, explicit at `Combinatorial.lean:322–325`. The periodic lift counts positions with multiplicity and removes that restriction.

### 1.3 Search soundness — CORRECT, with one wording refinement

`paper.md:37–45,69`, `KravitzCheck.lean:25–65`, `KravitzSound.lean:73–271`.

- **CORRECT — greedy bound.** In each residue class modulo 21, feasible positions must be at least three steps apart in that class. Moving the first selected position left to the earliest available position preserves every later separation. Induction on the remaining positions proves the prefix bound. In Lean, `word_step` charges a possible advantage of the competing set to a credit from the preceding two words. The inequality telescopes, and the initial credits are zero. `cnt_le_split` at lines 28–33 permits the last word to extend past the window, which only increases the upper bound. `cut_sound` at lines 100–137 uses the shorter suffix bound. Exhausting the recursion budget returns `false`, so it cannot justify a spurious cut.
- **CORRECT — state and branches.** `Inv` at lines 140–143 gives one-way implications for selected positions, available values of \(42+2w-2i\), and forbidden positions. Taking \(i\) marks \(42+2i-w\), \(42+2w-i\), \(i+21\) and \(i+42\). Advancing changes the offsets by \(+1,-2,-1\), respectively. `go_sound` at lines 184–211 handles both branches and justifies rejecting a branch that forbids the required last element.
- **CORRECT — induction and endpoints.** `step_sound` at lines 213–260 forces both endpoints in a hypothetical violating window when the previous upper bound does not increase. The restriction to elements below the right endpoint plus one justifies the initial forbidden bits beyond the window. `good_one` covers length zero. Thus the literal array is a candidate whose upper bounds are certified inductively. The periodic witness supplies the opposite inequality at the two target lengths through `localMax_of_good`, lines 307–321.
- **ADEQUATE — wording at `paper.md:69`.** The phrase “if the program answers `true` for a range of lengths” omits the starting invariant in `steps_sound`. Its exact hypotheses at `KravitzSound.lean:262–268` include `Good f a` and \(0<a\). All applications supply them. For precision, write “Given upper bounds below a positive starting length \(a\), a successful check of \(k\) steps extends them through length \(a+k-1\).” The theorem certifies upper bounds. Attainment for every intermediate length uses the separate witnesses.

### 1.4 Native computation and axioms — CORRECT

`paper.md:5,59,69–71`, `lean/README.md:5–18`, `lean/run_lean.sh:7–13`, `output/run_lean.out:1–31`.

Each `KravitzPart*.lean:4` proves one closed Boolean equality with `native_decide`. The four half-open ranges are \([1,228)\), \([228,230)\), \([230,309)\), and \([309,463)\). They cover exactly lengths 1 through 462. `Kravitz308.lean:11–13` obtains `Good table 309` from the first three. `Kravitz462.lean:9–12` extends that to `Good table 463`.

| Result | Additional native axioms in the supplied transcript |
|---|---|
| `localMaxInt_42_Icc_307`, `card_le_of_42`, `card_le_three_elevenths` | Parts 1–3, `output/run_lean.out:5–22` |
| `eleven_sharp` | None, line 23 |
| `localMaxInt_42_Icc_461` | Parts 1–4, lines 24–30 |

The three ordinary axioms in the transcript are `propext`, `Classical.choice` and `Quot.sound`. `steps_sound` is generic and imports the checker and Mathlib through `KravitzSound.lean:1–3`. Its proof uses the induction above, with no dependency on the four part theorems. The supplied transcript does **not** print `steps_sound` separately. Its standard-axiom status is supported by the source review. Adding `#print axioms KravitzWindow.steps_sound` would document it directly.

The script compiles the checker to C, builds and loads a shared library, then runs the four part files. A native evaluation result enters the proof through a generated axiom. Correctness therefore depends on the compiled implementation and its execution, including Lean’s compiler, the C toolchain, the runtime and large-natural arithmetic, and the machine. Section 5 describes this accurately. The final table lookups and witness counts use `decide +kernel` at `Kravitz308.lean:17,23,36` and `Kravitz462.lean:11`. The C++ programs are independent evidence outside this Lean dependency chain.

I found four `native_decide` occurrences and no `sorry`, `admit`, explicit `axiom` or `unsafe` declarations in the eight Lean files. The claim that the search is too long for the kernel is a practical assessment. I did not benchmark kernel reduction. Corollary 2(3) is correctly identified as outside the formalization.

## 2. Corollary 2, line by line

**CORRECT throughout, conditional only on the computer-assisted upper bound \(f(308)\le84\).** The lower bound at 308 and the computation beyond 308 are unnecessary for the upper-density arguments.

| `paper.md` | Verdict and derivation |
|---|---|
| 19, 21, 51, first sentence | **CORRECT.** The inverse image \(B\) of \(A\) is defined for every \(n\ge1\). Reduction preserves \(x+y-2z=42\). Translating all three entries by \(-t\) preserves the expression, so \(B\cap[t,t+308)\) translates to an admissible subset of \([0,307]\) for every integer \(t\). |
| 51, counting sentence | **CORRECT.** For each fixed \(j\in\{0,\ldots,307\}\), the map \(t\mapsto t+j\bmod n\) permutes the \(n\) residues as \(0\le t<n\). Thus \(\sum_{t=0}^{n-1}\sum_{j=0}^{307}1_A((t+j)\bmod n)=308|A|\le84n\). This counts pairs \((t,j)\), even when one window contains several lifts of a residue. Dividing by \(28\) gives \(11|A|\le3n\). See `KravitzSound.lean:323–360`. |
| 22, 53, first three sentences | **CORRECT.** The empty set satisfies the inequality. Otherwise \(0=a+a-2a\) belongs to the sumset, so a missing \(c\) is nonzero. |
| 53, dilation | **CORRECT.** The prime factors of \(42\) are \(2,3,7\). For \(p\ge11\), \(u=42c^{-1}\) is a unit. Then \(|uA|=|A|\) and \(uA+uA-2(uA)=u(A+A-2A)\) misses \(uc=42\). Apply part 1 with \(n=p\). See `KravitzSound.lean:362–389` and `Kravitz308.lean:27–32`. |
| 53, equality | **CORRECT.** For \(\{0,1,2\}\), subtracting \(0,2,4\) from \([0,4]\) gives the union \([-4,4]\). These are nine residues modulo 11. The set has size \(3=3\cdot11/11\). |
| 23, 55, upper bound | **CORRECT.** Write \(N=308q+r\), \(0\le r<308\). Uniformly in \(t\), the interval count is at most \(84q+r\le(3/11)N+(8/11)307\). Divide by \(N\), take the supremum over \(t\), then take the limsup as \(N\to\infty\). Uniformity gives upper Banach density. |
| 29, 55, attainment | **CORRECT.** Modulo 11 the proposed set is \(4\{0,1,2\}\). Its expression set is contained in \(4[-4,4]\), whereas \(42\equiv4\cdot5\pmod{11}\). Every 11 consecutive integers contain exactly three selected elements. This gives upper Banach density \(3/11\), as well as \(28\cdot3=84\) and \(42\cdot3=126\) in the two windows. |
| 25, exceptional prime and optimality | **CORRECT.** At \(p=7\), \(\{0,1\}\) gives the five residues \([-2,2]\) and \(22>21\). Here \(42=0\) in the field, so the scaling step fails. The periodic example has a translate with at least \(3m/11\) elements in every length \(m\), by averaging over the eleven starting residues. Thus no window ratio for this fixed equation can improve the constant. |

**Numerical cross-checks.** I enumerated all subsets modulo \(1\le n\le16\) and computed the expression set from all ordered triples with repetitions. No set missing 42 violated part 1. Among all subsets modulo 11, 122 had proper sumset and none violated part 2. Modulo 7, 21 of the 29 subsets with proper sumset violated the proposed extension. I also compared all 463 Lean entries, including index zero, with the supplied table augmented by \(f(0)=0\), and independently checked all 462 witnesses by testing \(42+2z-x\notin X\) for every \(x,z\in X\). All matched. These checks establish the witness lower bounds and table agreement. The large-window upper bounds retain the computational dependencies in Section 1.4.

## 3. Sources and earlier work

### 3.1 Original paper and journal metadata

**CORRECT — `paper.md:9,13,17,47,75,85` for arXiv v1.** Theorem 1 on page 2 gives the stated \(2p/7\) bound by contraposition for primes \(p>3\). Section 3, pages 6–7, defines the integer parameter, gives \(\Delta_{6,0}([0,41])=12\), and explicitly conjectures \(\Delta_{42,0}([0,461])=126\) with the \(3/11\) consequence. The report appropriately supplies its own argument for small moduli. The \(p=7\) example at line 25 also prevents reading the source’s proposed improvement as applying to every prime \(p>3\). [Source text, arXiv:2510.16522v1](https://arxiv.org/pdf/2510.16522v1)

**CORRECT — `paper.md:75,85` for title, authors, venue and DOI.** The AMS listing associates the paper with DOI `10.1090/proc/17981`. Ju’s reference [3] also describes online publication in 2026 and gives the same DOI. [AMS listing](https://www.mathjournals.org/cgi-bin/mstrack/accepted_papers/proc?active=press) · [Ju, references](https://arxiv.org/pdf/2612.13971v1)

**GAP — `paper.md:75`, “published 17 November 2026” and “OpenAlex has one abstract for both versions, with the bound \(\frac27p\)”.** I could identify OpenAlex work `W4415954365` and its association with the journal DOI in the earlier saved metadata. That extract contains the title, DOI and citation count. The live OpenAlex record and publisher text were inaccessible in this review. I could verify \(2/7\) directly in the arXiv abstract. I could not independently confirm the exact date, the two locations on the same OpenAlex record, or its abstract field. This is an evidence gap in my verification of the metadata. I found no contradiction. [OpenAlex work](https://openalex.org/W4415954365) · [Journal DOI](https://doi.org/10.1090/proc/17981) · [arXiv abstract](https://arxiv.org/abs/2510.16522v1)

**ADEQUATE — `paper.md:75`, “we do not know whether the journal version goes further.”** A merged work record with one abstract would support a claim about the indexed abstract alone. The paper correctly leaves the journal text open. A repair using only the evidence confirmed here would be “The arXiv v1 abstract gives \(2p/7\). The paper is listed by Proc. Amer. Math. Soc. under DOI 10.1090/proc/17981. We have not checked whether the journal text gives a further improvement.” If retaining the precise date and OpenAlex description, cite the record and identify the date as the recorded online publication date.

### 3.2 The \(5p/18\) note and other comparisons

**CORRECT — `paper.md:75,87`.** I read the available batch 7 summary PDF, page 1, item 2, and checked its title and date against the cited project entry. It states density at most \(5/18\) for **every prime \(p>7\)** when a residue is missing. It attributes exact conjectured values for 14 consecutive primes from 151 to 227 to the supplement. The count is correct. The disclosure identifies AI generation and says the work was not peer reviewed. The report accurately limits its attribution to what the summary states. I did not verify the proof archive, SAT certificates or individual extremal values. Ju’s introduction and reference [4] independently corroborate the attribution and range. [Project Diderot, batch 7, item 2](https://projectdiderot.com/papers/f1fd6e43-efe5-4b1f-a4d6-f125527d8dda) · [Ju, §1 and reference 4](https://arxiv.org/pdf/2612.13971v1)

**CORRECT — `paper.md:9,75,86`.** Ju’s Theorem 1.1 gives the prime-order limit \(1/4\). The asymptotic comparison follows from \(3/11-1/4=1/44>0\). The paper gives no explicit threshold for that comparison. The finite constants satisfy \(3/11<5/18<2/7\) by \(54<55\) and \(35<36\). [Ju, Theorem 1.1](https://arxiv.org/abs/2612.13971)

**CORRECT — `paper.md:59,75,88` for the conditional theorem in [4]. ADEQUATE — `paper.md:75,89` for [5].** The DeepMind comparison is detailed in Section 1.2. Varga’s README, lines 1–10, identifies the formalized result as Theorem 1 and gives the strict \(2p/7\) threshold for primes \(p>3\). I checked the repository’s stated scope without building it. [Varga, repository README](https://github.com/danielvarga/kravitz_sets/blob/main/README.md)

## 4. Remaining paper text and editorial points

- **CORRECT — `paper.md:29–33`.** The six blocks are disjoint, contain \(6\cdot21=126\) integers and end at \(5\cdot83+20=435\). The nearest multiples of 83 to 42 are 0 and 83, at distances 42 and 41, both greater than 40. The witness checks above cover line 33.
- **CORRECT — `paper.md:37–45`.** The endpoint reduction, completion marks and greedy exchange give a valid upper-bound search. At line 37, define \(f(0)=0\) explicitly to cover the first recurrence step, since line 13 begins at \(n=1\). At line 45, specify \(i\le m\le n\) with a previously bounded suffix length. These are minor clarifications.
- **ADEQUATE — `paper.md:47,81`.** The historical account agrees with ANS-812, lines 70–84, 112–128, 216–259 and 261–308. The current zero-thread guard is present in `programs/first.cpp:31`. The frozen `output/run_checks.out:1–8` reports agreement and the \(d=6\) check. I did not rerun the two full searches in this review.
- **ADEQUATE — `paper.md:5,77,81` and `lean/README.md:14`.** The review-status language describes the freeze. For a subsequent edition, distinguish this source review from an independent Lean build. The historical search paragraph makes no priority claim.
- **CORRECT with a documentation typo — `lean/KravitzCheck.lean:1`.** The comment points to `KravitzWindow.lean`. The soundness file in this distribution is `KravitzSound.lean`. Replace the filename in the comment.

**Disposition.** The new length-308 derivation, the statement matching DeepMind’s conjecture, and the stated native trust boundary pass review. The outstanding source question concerns the exact publication metadata and OpenAlex record at `paper.md:75`. The journal version’s mathematical contents remain unverified.
