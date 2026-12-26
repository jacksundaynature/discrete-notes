# Audit of AMR-2026-082, 083, 086, and 070 version 4

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about published versions: version 1 of AMR-2026-082, AMR-2026-083 and [AMR-2026-086](../papers/power-law-reversible-reaction-steady-states/paper.md), and version 4 of AMR-2026-070. The line numbers refer to these versions. The two repairs it asks for, both in AMR-2026-086, are made in version 2 of that report. The programs of the reviewer are not included. Nothing else was changed. SHA-256 of the original report: `e3fc3f5279702b8aa9fd5760613978de73709c9457e43319ad79d90be6be67d4`.

**[PROVED] Verdict:** I found no false main theorem or incorrect published numerical value. I recommend two repairs in AMR-2026-086: supply the missing argument connecting its fewnomial bound to degenerate steady states, and state assumption (S) in the abstract and README. Both are repairable without changing Theorems 1–3.

**[COMPUTED]** The reproduction suites for 082, 083, and 086 passed. All 68 entries in the four top-level checksum manifests matched. All relative Markdown links in their `paper.md` and `README.md` files resolved.

**[PROVED] Scope:** Both requested files were read for all four reports. For 070, the audit was restricted to additions and changes in version 4, identified by comparison with version 3. The large strip computations and Lean compilation were not repeated.

## 1. Findings and corrected wording

### 1.1. AMR-2026-086: the unqualified finite bound needs a perturbation argument

**[PROVED — GAP, repairable]**

**File:** `papers/power-law-reversible-reaction-steady-states/paper.md`, line 33.

**Sentence:**

> “For each fixed \(n\) there is a finite bound: the right sides of (1) contain at most \(n+3\) monomials in \(n\) variables, so the bound of Bihan and Sottile [BS] for systems with real exponents (with \(k=2\) in their notation) gives fewer than \(\frac{e^2+3}2\,n^2\) nondegenerate positive steady states.”

**[PROVED] Issue:** The monomial count and numerical constant are correct. However, the cited theorem bounds **nondegenerate** solutions. The opening statement, and the discussion of growth at line 198, concern steady states without that restriction. The published text supplies no argument bridging the two. Bihan–Sottile explicitly state their bound for nondegenerate positive solutions. [Bihan–Sottile, introductory theorem](https://arxiv.org/pdf/math/0609544).

**[PROVED] Corrected wording:**

> “For \(n\ge2\), put \(B_n=(e^2+3)n^2/2\). The right sides of (1) contain at most \(n+3\) distinct monomials, so Bihan and Sottile [BS], with \(k=2\), give fewer than \(B_n\) nondegenerate positive steady states. Under (S), the same bound holds for all distinct positive steady states, by the regular-level perturbation argument below. For \(n=1\), Theorem 1 gives the stronger bound three.”

**[PROVED] Complete repair:** Keep all parameters except \(k_1\) fixed. On the positivity interval \(I\), define
\[
H(t)=t\,x(t)^{-\alpha}+k_2x(t)^d.
\]
The steady-state equation is exactly \(H(t)=k_1\). This is a real-analytic function on \(I\), and
\[
H'(0)=x(0)^{-\alpha}
+k_2x(0)^d\sum_i\frac{d_i\sigma_i}{r_i}>0
\]
by (S). Thus \(H\) is nonconstant. Its critical points, and consequently its critical values, form countable sets.

**[PROVED]** Choose any finite collection of \(N\) distinct solutions of \(H(t)=k_1\), with disjoint small neighborhoods. For sufficiently small \(\varepsilon>0\), a root of odd multiplicity contributes at least one solution to each of \(H=k_1+\varepsilon\) and \(H=k_1-\varepsilon\). A root of even multiplicity contributes at least two solutions to one of these levels. Choose \(\varepsilon<k_1\) so that both levels are regular values. The two perturbed systems therefore have at least \(2N\) nondegenerate steady states in total. The determinant calculation at line 132 identifies regular scalar roots with nondegenerate steady states.

**[PROVED]** Both perturbed systems still satisfy the hypotheses and monomial bound. Each has fewer than \(B_n\) nondegenerate steady states. Hence \(2N<2B_n\), so \(N<B_n\). Since the finite collection was arbitrary, the original system also has fewer than \(B_n\) distinct positive steady states, including degenerate ones.

**[PROVED] Associated correction:** In `README.md`, line 20, replace the evidence description

> “known theorem of Bihan and Sottile, applied”

with

> “Bihan–Sottile for nondegenerate states; the regular-level perturbation argument in Section 1 extends the same bound to all distinct states.”

**[PROVED]** With this addition, the order-of-growth statement at `paper.md:198` needs no numerical correction.

### 1.2. AMR-2026-086: the summaries omit assumption (S)

**[PROVED — GAP in scope, repairable]**

**File:** `papers/power-law-reversible-reaction-steady-states/paper.md`, line 9.

**Sentences:**

> “We let the kinetic orders be real numbers that need not agree with the stoichiometry.”

> “We determine for which signs and gaps the bound three holds for all kinetic orders and all rate constants: on each side of the reaction there must be at most one species, or every gap must be zero or at least \(1\) in absolute value.”

**[PROVED] Issue:** The actual model assumes nonnegative kinetic orders and, crucially, that every nonzero gap has the sign of \(\nu_i\). The abstract omits both restrictions. Its classification should explicitly remain within (S). This is a scope correction; I found no counterexample to the formal theorems as stated under their standing assumptions.

**[PROVED] Corrected wording:**

> “We allow nonnegative real kinetic orders that need not agree with the stoichiometry. We assume that each nonzero gap \(d_i=\beta_i-\alpha_i\) has the sign of \(\nu_i\), as in (S). Under this assumption, the uniform bound three holds exactly when each side either contains at most one species or has every gap equal to zero or at least \(1\) in absolute value.”

**File:** `papers/power-law-reversible-reaction-steady-states/README.md`, line 3.

**Sentence:**

> “The report determines for which signs and differences of the orders there are always at most three positive steady states, shows that otherwise five are possible, already for two species, and shows that no bound holds for every number of species.”

**[PROVED] Corrected wording:**

> “For nonnegative kinetic orders satisfying assumption (S), the report characterizes the prescribed stoichiometric signs and gaps for which every admissible choice of kinetic orders and positive rate constants gives at most three positive steady states. When the condition fails, five nondegenerate states are possible, already with two species. The report also constructs families whose numbers of steady states are unbounded as the number of species grows.”

## 2. Mathematical verdicts

### AMR-2026-082

| Location | Verdict | Basis |
|---|---|---|
| `paper.md:61–69`, system (1), Proposition 1 | **PROVED — CORRECT** | Summing the overlap equations gives the lower bound. Positivity of every winning probability gives precisely the stated equality condition. |
| `paper.md:75–119`, Theorem 2 | **PROVED — CORRECT, computer-assisted** | The expansion, monotonicity, four cases, and equality count are consistent. The finite binary cases used in the proof passed reproduction. |
| `paper.md:123–141`, Theorem 3 | **PROVED — CORRECT** | The overlap-count upper bound, run-set count, uniform asymptotic, and second-moment lower bound all follow as written. |
| `paper.md:145–193`, Theorem 4 | **PROVED — CORRECT** | The border conditions and shift weights are consistent. The exceptional \(r=3,N=2\) and \(r=4,L_2=b\) arguments close the remaining cases. |
| `paper.md:49–55`, consequences and examples | **PROVED — CORRECT** | The admissibility conditions and fair-coin formula agree with Theorem 4. The length-eight example has mean \(294\). |
| `paper.md:57`, Observation 5 | **COMPUTED — CORRECT in its stated ranges** | `triples.py` reproduced the saved output. |
| Observation 5 beyond those ranges | **CONJECTURED** | The report appropriately does not claim a general proof. |

**[PROVED]** I found no correction worth reporting in this report or its README.

### AMR-2026-083

| Location | Verdict | Basis |
|---|---|---|
| `paper.md:34–44`, threshold, path, and reversed-comparator reductions | **PROVED — CORRECT** | The path restriction applies to \(R,L\). The transposition discussion identifies the two required threshold images without asserting that these exhaust all images for larger distances. The wire-labelling argument is valid. |
| `paper.md:54–74`, window lemma | **PROVED — CORRECT** | The two orders force the displayed nesting, its propagation, and the contradictory nesting at the opposite end. |
| `paper.md:76–85`, lower-bound counts | **PROVED — CORRECT** | Charges cannot be shared by distinct windows. The \(d=2\) gap count gives the stated floor expression. |
| `paper.md:90–96`, constructions and corollary | **PROVED — CORRECT** | The even–odd–even network contains both needed edge orders. The two sweeps also handle the mixed threshold images of transpositions. |
| `paper.md:102–105`, computational claims | **COMPUTED — CORRECT for the reproduced suite** | Checks A–D passed, including the corrected bounded-distance transposition search. |

**[PROVED]** I found no correction worth reporting in this report or its README. In particular, the literature section already distinguishes the sequential two-sweep network from the earlier shallow correction networks.

### AMR-2026-086

| Location | Verdict | Basis |
|---|---|---|
| `paper.md:39–53`, scalar reduction | **PROVED — CORRECT** | Positivity, direction exchange, monotonicity of \(w\), and concavity of \(s\) are consistent. |
| `paper.md:57–102`, Theorem 1 | **PROVED — CORRECT under (S)** | The power-series representation gives the required properties of \(E\); the derivative estimates force downward crossings of \(D=0\). |
| `paper.md:106–132`, Theorem 2 | **PROVED — CORRECT under (S)** | The strict local minimum, regular-level choice, compact approximation, and Jacobian argument establish five nondegenerate states. |
| `paper.md:136–157`, Theorem 3 | **PROVED — CORRECT** | The interpolation and uniform expansion give the stated alternating signs and parity-dependent root count. |
| `paper.md:33`, fixed-\(n\) bound | **PROVED — GAP repaired in §1.1 above** | The cited nondegenerate bound is correct; the extension requires the supplied argument. |
| `paper.md:161–177`, explicit examples and checks | **COMPUTED — CORRECT in the reproduced tests** | E1–E5, their simple-root checks, and the Theorem 3 examples passed. |

### AMR-2026-070: version 4 additions only

| Location | Verdict | Basis |
|---|---|---|
| `paper.md:213–230`, Proposition 8 | **PROVED — CORRECT** | Boundary completion makes the periodic tail reachable. Summing the potential inequalities gives the average-weight bound. |
| `paper.md:234–250`, strip data and compressed states | **PROVED / COMPUTED — consistent** | The weights have the required sums and symmetries. The compression preserves the transitions needed for the proof. The large certificate checks were not repeated. |
| `paper.md:252`, comparison with finite regions | **PROVED — CORRECT** | Horizontal averaging followed by the stated reflection gives equal weights for the other two directions. |
| `paper.md:424–436`, Proposition 15 | **PROVED — CORRECT** | Averaging over the quotient lattice gives \(DT\le nS\). |
| Proposition 15 numerical constants | **COMPUTED — CORRECT** | The published checker and an independent cell-geometric check confirmed the three periodic families. |
| `paper.md:422`, Lean descriptions | **PROVED — consistent with the declarations inspected** | The stated formalized scope matches the file. Compilation was not repeated. |

**[PROVED]** I found no correction worth reporting in the version 4 additions. The improved bounds are explicitly distinguished from the weaker lower bounds formalized in Lean.

## 3. Computations actually performed

**[COMPUTED] Published-program reproduction:**

- **082:** All five programs completed, and all five outputs matched the saved files.
- **083:** `run_checks.sh` exited successfully, including the stated upper-bound checks, deletion controls, exhaustive searches, and random window-lemma checks.
- **086:** `run_checks.sh` exited successfully. It reproduced E1–E5, the Theorem 3 examples for \(n=2,\ldots,8\), both 6,000-system searches, and the 1,500-system control.
- **070:** The small-strip comparisons passed all seven cases; the checker controls passed all 35 cases, including the unchanged valid input. `ceilings.py` reproduced all three constants and deletion-control ranges.

**[COMPUTED] Independent checks, importing no published program:**

- **082:** Prefix-automaton linear systems checked all **1,037 pairs** for binary lengths \(2\)–\(5\) and ternary lengths \(2\)–\(3\), including every equality classification. They also checked all **270 nonempty binary sets** of lengths \(2,3\).
- **082:** Direct border enumeration checked Theorem 4 in **99 admissible parameter/bias cases**, with \(2\le r\le6\), \(0\le N\le8\), and \(p=1/5,1/2,4/5\), including all maximizing words.
- **083:** Unpruned breadth-first search over permutation images recovered the minimum for every \(2\le n\le4\), every admissible \(d\), and both input classes.
- **086:** Separate 70-digit interval evaluations at six integer points for each E1–E5 gave signs \(+,-,+,-,+,-\), independently certifying five distinct steady states.
- **070:** Direct cell intersections checked all three Proposition 15 families at \(q=2,5\). The tested quotient windows numbered respectively \(108,294,867\) per value of \(q\).

**[COMPUTED]** The strip weight files give exactly
\[
3(180987)/10^6=0.542961,\quad
4(102564)/10^6=0.410256,\quad
5(66264)/10^6=0.331320.
\]

**[COMPUTED] Limits:** I did not regenerate or verify the three large strip potential files. The documented full 070 suite takes about 25 minutes and 2.3 GB, exceeding this request’s limits. Lean compilation was also omitted because its documented memory requirement exceeds 2 GB. The bounded small-strip runner reported a cumulative child-process peak of approximately **225 MiB**. Computations were run sequentially.

## 4. Literature search and attribution

**[COMPUTED] Search record:** Web searches were conducted on **2026-12-26 JST**, using exact titles, identifiers, and combinations including:

| Topic | Examples of exact search queries |
|---|---|
| Waiting times | `"The Penney's Game with Group Action" Proposition 6.2`; `"More on the waiting time" "Móri"`; `"expected waiting time" "fixed" "ones" word` |
| Correction networks | `"correction networks" "2n" "3" minimum size`; `"Fibonacci correction networks" "comparators"`; `"minimum size" "correction network" comparators` |
| Steady states | `"At most three positive steady states" Correia`; `"New fewnomial upper bounds" real exponents nondegenerate`; `"power-law" "one reversible reaction" steady states` |
| Triangular packings | `"clumsy" "triangular" "packing"`; `"triangular lattice" "k-mers" "jamming"`; `"minimum cycle mean" potentials Karp 1978 characterization` |

**[PROVED] Waiting times:** Móri’s Lemma 2 explicitly contains the overlap linear system. Lemma 5(a) contains the \(q^k/s\) lower bound under overlap hypotheses that can be satisfied uniformly. Khovanova–Li Proposition 6.2 gives the maximum waiting time for group orbits; exchanging the two letters yields the binary complementary-pair special case acknowledged in 082. These attributions are appropriate. [Móri](https://doi.org/10.4153/CJM-1990-048-2), [Khovanova–Li](https://arxiv.org/pdf/2009.06080).

**[COMPUTED]** The unrestricted-pair equality classification, all-size extremal order, and fixed-weight biased-coin theorem were **not found in searched literature**. This is not a novelty claim.

**[PROVED] Correction networks:** Yao–Yao’s abstract explicitly gives \(k(2n-3)\) additional comparators for fault tolerance. Schimmler–Starke’s abstract describes an asymptotically optimal single-fault correction network. Stachowiak’s indexed text concerns the asymptotically sharp depth constant approximately \(1.44\log_2 n\). These are relevant prior results and support retaining 083’s caution. [Yao–Yao](https://epubs.siam.org/doi/abs/10.1137/0214009), [Schimmler–Starke](https://epubs.siam.org/doi/10.1137/0218078), [Stachowiak](https://plouffe.fr/OEIS/archive_in_pdf/lcor.pdf).

**[COMPUTED]** The exact bounded-displacement size theorem was **not found in searched literature**. The full texts of Schimmler–Starke and *Fibonacci Correction Networks* were not obtained; the search does not establish their absence of related exact results.

**[PROVED] Steady states:** Correia’s version 2.1 record reports the mass-action bound three, including degenerate states. Bihan–Sottile explicitly cover real exponents and give the nondegenerate bound used in 086. Müller–Regensburger address generalized mass-action systems, complex balancing, and sign-vector conditions. [Correia](https://zenodo.org/records/25021451), [Bihan–Sottile](https://arxiv.org/pdf/math/0609544), [Müller–Regensburger](https://arxiv.org/abs/1406.6587v1).

**[COMPUTED]** The real-order good-side classification and the constructions of Theorems 2–3 were **not found in searched literature**. The fewnomial extension proved in §1.1 is supplied as a repair, without a novelty claim.

**[PROVED] Triangular packings:** Karp’s minimum-cycle-mean framework is established prior work relevant to Proposition 8. The triangular-lattice rod paper cited in 070 studies random sequential adsorption, jamming, and percolation; its abstract does not present an extremal minimum-density theorem. [Karp](https://doi.org/10.1016/0012-365X(78)90011-0), [Perino and coauthors](https://arxiv.org/abs/1703.07680).

**[COMPUTED]** The version 4 strip bounds and its three certificate ceilings were **not found in searched literature**. No novelty is claimed.

**[COMPUTED] Reference limitations:** No broken relative reference or demonstrated bibliographic mismatch was found. Several external full-text requests failed; those failures are access limitations, not evidence that the references are broken.
