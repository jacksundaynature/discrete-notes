**ANS-789 — Adversarial audit of AMR-2026-022, 023, 024, 025, 026 and 028**

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is an audit of the published texts of the six reports named in the title. The sentence on the shell that it asks for is added to the README of [AMR-2026-022](../papers/sparse-determinants/paper.md) on 2026-12-26. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `157dacf34bf85f1ff1f5cbf974921a1803d991c3fbf5abceff88c5fe3b7e55aa`.

**One low-severity reproducibility defect was confirmed: the reproduction loop in AMR-2026-022 fails in the supplied zsh environment. No false main theorem or substantive mathematical proof gap was found in the six reports.**

| Report | Mathematical verdict | Other finding |
|---|---|---|
| AMR-2026-022 | No mathematical error found | **GAP:** reproduction instructions omit a required shell assumption |
| AMR-2026-023 | No error found | None substantiated |
| AMR-2026-024 | No error found | Resource profiling was blocked; this is an audit limitation |
| AMR-2026-025 | No error found in the main theorems | Larger minimum-value certificates were not independently reproduced in this audit |
| AMR-2026-026 | No error found | All selected exact certificate replays passed |
| AMR-2026-028 | No error found | A new checker accepted all 21,027 saved certificates |

**Method and labels.** **PROVED** identifies an argument rederived and checked; **COMPUTED** identifies executed finite calculations with their ranges; **CONJECTURED** identifies statements still lacking proof.

The definition-based initial programs were written and executed before reading the reports’ programs. No earlier review report was read. However, proof statements and their justifications were sometimes displayed together before detailed rederivation. Consequently, the requested strict “derive every step before reading the author’s justification” protocol was **not fully met**. The proof audits below must not be described as completely blind reconstructions.

All programs and scratch outputs were created in the assigned working folder. Computations were serialized. The target repository’s final `git status --short` output was empty.

All paper line references below refer to the named report’s `paper.md`. Root README references refer to `discrete-notes/README.md`.

---

**Finding F1 — LOW severity: the sparse-determinant reproduction loop fails under zsh**

**Location:** `papers/sparse-determinants/README.md`, line 45.

The documented command contains:

```sh
for a in "3 9 1" "4 16 1" "5 20 1" "6 24 1" "7 21 2"; do
    ../../../build/exhaustive $a
done
```

**COMPUTED:** I compiled the published, unchanged `exhaustive.c` into the scratch folder and executed the same argument loop with `/bin/zsh`, changing only the executable’s location. It printed:

```text
usage: exhaustive n tmax wmin
usage: exhaustive n tmax wmin
usage: exhaustive n tmax wmin
usage: exhaustive n tmax wmin
usage: exhaustive n tmax wmin
```

The exit status was 2. Default zsh does not perform the POSIX-style field splitting that this use of `$a` requires. Each invocation receives one argument rather than three.

A direct invocation with separated arguments succeeded:

```text
n 3 tested 18
3 3 1
3 4 1
3 5 1
3 6 2
3 7 1
3 8 0
3 9 0
```

**Verdict: GAP — missing shell requirement, repairable.** Explicitly require POSIX `sh`, or replace the loop with five direct invocations. This affects the documented reproduction procedure in the supplied environment; it does not affect the determinant proofs or establish an incorrect saved maximum.

---

**1. AMR-2026-022 — Sparse determinants**

**Main theorems, with quantifiers**

For each integer \(k\ge2\), define

\[
q=k-1,\qquad N=k^2-k+1,\qquad
C_k=\frac{\log k+\frac{N-1}{2}\log q}{N},
\]

and

\[
\gamma=\frac{N/q-\log(k^2/q)}{N^2}.
\]

The principal claims are:

1. For every integer \(k\ge8\), every integer matrix order \(n\ge0\), and every binary \(n\times n\) matrix \(A\) with \(t\) ones,

   \[
   |\det A|\le
   \exp\!\left(nC_k+s(t-kn)\right),
   \qquad
   s=(k-1)\left(\gamma+\frac1{2k^2}\right).
   \]

   Equality occurs exactly for direct sums of projective-plane incidence blocks of order \(k-1\), up to independent row and column permutations. In particular, \(t\le kn\) implies \( |\det A|\le e^{nC_k}\), with the same equality characterization.

2. For every integer \(k\ge2\), every binary square matrix whose row sums all equal \(k\) satisfies \( |\det A|\le e^{nC_k}\), with the same block characterization. At \(k=2\), “plane block” has the paper’s explicit \(J_3-I_3\) convention.

3. For every fixed \(k\) admitting such a block, the maximum determinants under the fixed-row-sum and exact-total-sum conditions both have \(n\)-th-root limit \(e^{C_k}\), along all sufficiently large orders.

**Independent tests**

**COMPUTED:** `audit_exact.py sparse` uses integer Bareiss elimination.

- It enumerated **all 66,067 binary matrices of orders \(0\) through \(4\)**.
- For every \(2\le k\le9\), whenever \(t\le kn\), it checked the exact integer inequality

  \[
  |\det A|^{2N}\le
  \left(k^2(k-1)^{N-1}\right)^n.
  \]

- The unrestricted maxima for orders \(0,1,2,3,4\) were \(1,1,1,2,3\).
- Independently constructed equality examples had:
  - \(k=2,n=3,|\det|=2\);
  - \(k=3,n=7,|\det|=24\);
  - \(k=8,n=57,|\det|=3679892292357919687814408\).
- For each equality example, 24 additional deletion or random fixed-row-sum instances satisfied the bound.

**COMPUTED:** `sparse_affine_audit.py` checked **319 sample instances** of the stronger affine inequality. It used exact rational logarithm enclosures from the positive \(\operatorname{artanh}\) series and a rigorous geometric remainder. Parameters included \(k=8,9,15,16,50,1000\), empty and small matrices, and order-57 plane matrices with one or five entries added or removed. No violation occurred.

These tests include singular matrices, the empty determinant convention, exact equality, and totals on both sides of \(kn\).

**Proof audit**

| Item and lines | Verdict | Checked argument |
|---|---|---|
| Lemma 1, 67–69 | **CORRECT — PROVED** | The Hermite remainder is \((x-q)^2(x-k^2)/(3\xi^3)\). Its sign and equality points are correct, including \(k=2\). |
| Lemma 2, 71–73 | **CORRECT — PROVED** | The two-point distribution has the stated first and second moments and yields exactly \(2C_k\). |
| Lemma 3, 75–83 | **CORRECT — PROVED** | Degree normalization gives operator norm at most \(k\). The off-diagonal square expansion gives the trace-square lower bound with the correct subtraction of \(\sum z_{ij}^2\). |
| Basic inequality (1), 85–89 | **CORRECT — PROVED** | The determinant normalization and the direction of the trace-square inequality are correct because \(\gamma>0\). |
| Fixed-row reduction, 95–110 | **CORRECT — PROVED** | Column normalization makes \(Q_j=k\), while \(\sum_iP_i^2\ge nk^2\). The reciprocal correction sums to zero. |
| Lemma 4, 113–123 | **CORRECT — PROVED** | The derivative has the stated sign pattern. The endpoint checks establish strict positivity away from \(u=1\); the separate \(k=2\) estimate is valid. |
| Theorem 2 equality, 129–133 | **CORRECT — PROVED** | Equality first forces all column sums to \(k\). On each connected component, Perron simplicity and the two-point spectrum force size \(N\) and Gram matrix \(qI+J\). The column intersection property follows as written. |
| Tripodo-deficit comparison, 143–181 | **CORRECT — PROVED**, conditional on the quoted prior inequality | The deficit identity, derivative, and rational endpoint estimates are consistent. The exceptional negative \(k=2\) endpoint is explicitly excluded from that route. |
| Weights and distribution over ones, 187–206 | **CORRECT — PROVED** | The weights obey the required degree caps. Expanding \(P^2\ge2\tau P-\tau^2\) gives the displayed \(G(r,c)\). |
| Bounds for \(\gamma\), 208 | **CORRECT — PROVED** | Both bounds have the correct direction and apply throughout \(k\ge8\). |
| Diagonal, \(r>k\), 220–227 | **CORRECT — PROVED** | \(\psi'\le0\), with only an isolated zero, gives strict decrease from \(k\). The integer gap \(r-k\ge1\) makes the remaining term negative. |
| Diagonal, \(r=k-1\), 235–241 | **CORRECT — PROVED** | The negative coefficient of \(\gamma\) requires its lower bound, which is the bound actually used. P1 proves strictness. |
| Diagonal, \(1\le r\le k-2\), 243–268 | **CORRECT — PROVED** | P2 gives concavity, P3 gives positive derivative at the right endpoint, and P4 makes the endpoint negative. The displayed shifted polynomial coefficients are positive for \(k\ge8\). |
| Mixed degrees, 274–290 | **CORRECT — PROVED** | The cancellation identity is correct. All three degree regimes satisfy the required divided-difference bound, including the crossing \(r<k\le c\). |
| Theorem 1 equality, 294–296 | **CORRECT — PROVED** | Every one-position contribution is nonpositive and vanishes only at \((k,k)\). Thus equality reduces to Theorem 2. |
| Alternative \(k=15\) route, 302–307 | **CORRECT in the inspected argument** | The obstruction’s slope coefficients cancel. Degree-two peeling gives the stated exponent \(12s-C\). The certificate code and saved output are consistent; this separate certificate was not rerun here. |
| Theorem 3, 311–317 | **CORRECT — PROVED** | The block-triangular padding preserves row sum \(k\) and loses only a bounded number of plane-block rows. It supplies the limit along all orders. |
| Ryser comparison, 321–327 | **CORRECT — PROVED** | \(F''<0\), while \(F'\) decreases to a positive limit. The comparison on either side of \(n=N\) follows. |
| Hu–Zuo comparison, 329–338 | **CORRECT conditional on the quoted bound** | The algebraic comparison is valid. The primary-source statement itself was not retrieved in this audit. |

The most important infinite-degree step survives: the diagonal estimate is uniform, and the mixed-degree reduction bounds all degree pairs rather than a finite window.

**Abstract, status and README**

The abstract at line 15 and root README row 24 accurately distinguish the new all-\(k\ge8\) argument from the previously established range \(3\le k\le14\). The main proof does not depend on the numerical checks.

The local README distinguishes the affine logarithmic statement from the at-most-\(kn\) formal statements. No mathematical overclaim was found. Finding F1 concerns its reproduction command.

No Lean build was run. In particular, this audit does not newly certify compilation or the axiom reports. The README’s approximately 3.5 GB memory requirement for each Lean file exceeds this audit’s 3 GB cap.

---

**2. AMR-2026-023 — Equal-weights Colless index**

**Main theorems, with quantifiers**

For every unordered, unlabelled rooted full binary tree \(T\) with \(n\ge3\) leaves,

\[
I_2(T)=\frac1{n-2}
\sum_{v:n_v>2}\frac{a_v-b_v}{n_v-2},
\qquad a_v\ge b_v.
\]

For every \(n\ge3\), a tree minimizes \(I_2\) exactly when every internal vertex with \(s\) descendant leaves obeys these rules:

- At \(s=2^k+1\), \(k\ge2\), use split \((2^k,1)\).
- At \(s=2^k+2\), \(k\ge3\), use either \((2^k,2)\) or the GFB split.
- At every other size, use the GFB split.

Writing \(m(n)=(n-2)\min I_2\), with \(m(1)=m(2)=0\), the minimum is given by the dyadic formula at lines 40–44. The number of minimizing shapes is \(k-1\) if

\[
n\equiv 2^k+2\pmod{2^{k+1}}
\quad\text{for some }k\ge3,
\]

and one otherwise.

The additional weight results quantify over every leaf count:

- Positive mixtures of \(1/(n-\theta)\), \(\theta\le1\), plus a nonnegative constant have GFB minimizers; positive mass on \(\theta<1\) gives uniqueness.
- For \(w(n)=n^{-\alpha}\), GFB is optimal at every leaf count exactly when \(0\le\alpha\le1\), and uniquely so when \(0<\alpha\le1\).
- For every real \(1<\theta<2\), the unique minimizer uses the exceptional \((2^k,1)\) split and GFB elsewhere.

**Independent tests**

**COMPUTED:** `trees_independent.py` directly generated unordered tree shapes and summed the defining costs. A separate exact rational split dynamic program gave:

- Agreement for every shape through **12 leaves**.
- Agreement of all optimal root-split sets through **128 leaves** at
  \(\theta=-3,0,1,3/2,2\).
- Agreement of the minimum-value formula and minimizer-count formula through **128 leaves**.
- GFB optimality through 128 leaves at \(\alpha=0,1\).
- Successful negative controls: GFB first fails at \(n=6\) for \(\alpha=-1\), and at \(n=5\) for \(\alpha=2\).

One- and two-leaf empty-sum conventions were included. No singular cherry weight was evaluated.

**Proof audit**

| Item and lines | Verdict | Checked argument |
|---|---|---|
| Representative recursion and digit formula, 99–134 | **CORRECT — PROVED** | Removing dyadic parts terminates and gives the displayed denominator sequence, including the carry boundary. |
| Monotonicity (M), 140 | **CORRECT — PROVED** | The derivative has the required sign. The stipulated \(\theta=2,A=1\) exceptional value is compatible with monotonicity. |
| Power-of-two lemma (S), 142–150 | **CORRECT — PROVED** | Clearing denominators gives \((D-b)(b-\theta)\). Its zero cases account for the endpoint equality cases. |
| Exchange lemma (X), 152–198 | **CORRECT — PROVED** | The three sign regimes are covered. At \(\theta=2\), the delicate numerator becomes \(2((P-1)(b-1)+1-A)\), with the stated sole zero. |
| Increment lemma (G), 202–219 | **CORRECT — PROVED** | The dyadic induction and its smallest permitted endpoint have positive residuals. |
| (G1), 221–236 | **CORRECT — PROVED** | The negative leading term dominates the remaining geometric upper bound, including the dyadic boundary. |
| (G2), 238–257 | **CORRECT — PROVED** | Both the noncarry and carry cases hold; the latter’s size restrictions are sufficient. |
| Proposition 1, 261–412 | **CORRECT — PROVED** | The subsidiary induction is well ordered. Cases C2–C6 cover the remaining split types; clearing denominators preserves signs at their extreme values. The exceptional \(b=1,2\) cases are removed before the relevant exchange step. |
| Corollary 2, 418–420 | **CORRECT — PROVED** | The vertex inequalities telescope. A zero total deficit forces equality at every vertex. |
| Theorem A, 422–424 | **CORRECT — PROVED** | The equality splits are exactly those stated. There is at most one nonperfect child, so unordered-tree counting introduces no missing symmetry factor. The recurrence gives \(k-1\). |
| Theorem B, 426–436 | **CORRECT — PROVED** | Finite vertex sums permit integration. The domination by \(1/(3-\theta)\) handles measures of infinite total mass. Strictness on positive measure gives uniqueness. |
| Theorem C, 438–448 | **CORRECT — PROVED** | The Stieltjes representation covers \(0<\alpha<1\). The \(n=6\) comparison excludes all \(\alpha<0\); the growing exceptional family excludes every \(\alpha>1\). |
| Proposition 3, 505–615 | **CORRECT — PROVED** | The carried cases become strict for \(1<\theta<2\). The new increment and carry estimates, including the smallest admissible sizes, have the stated signs. |
| Theorem D and Corollary 4, 617–633 | **CORRECT — PROVED** | Telescoping and uniquely prescribed recursive splits prove uniqueness. Mixtures preserve optimality and interior positive mass preserves strictness. |
| Outside-range controls, 635–641 | **CORRECT — PROVED** | The rational differences have the stated signs and positive denominators on the specified ranges. |

**Abstract, status and README**

The abstract, status box and root README row 25 accurately state the minimization and uniqueness results. They correctly exclude the number-of-minimizers result from the Lean claim.

The program descriptions at lines 477–489 distinguish checks of implemented final comparisons from checks of every intermediate estimate. No unsupported promotion of finite evidence to a theorem was found.

**Verdict: no error found.** Lean compilation was not independently rerun.

---

**3. AMR-2026-024 — Colonization times**

**Main theorems, with quantifiers**

Let \(G\) be any finite connected simple undirected graph with \(n\ge2\), \(N=n-1\), and let \(v\) be any starting vertex. In continuous time, every occupied vertex pushes at rate one. Let \(\tau(G,v)\) be completion time and \(T(G,v)=n\,\mathbb E\tau(G,v)\).

1. If every bridge piece, **including its attached bridge leaves**, has diameter at most two, then for every \(v\),

   \[
   \tau(G,v)\le_{\mathrm{st}}\max_{1\le i\le N}E_i,
   \]

   where the \(E_i\) are independent exponentials of mean \(N\). Consequently,

   \[
   T(G,v)\le nNH_N,
   \]

   with equality exactly when \(G\) is a star.

2. For every connected nonstar graph with integer \(n>300000\), and every \(v\),

   \[
   T(G,v)<nNH_N.
   \]

   This is a mean theorem, not a stochastic-order theorem.

3. The stochastic and mean upper bounds also hold when each bridge piece is either of diameter at most two or is a complete graph \(K_m\), \(m\ge3\), with pendant leaves, at most one core vertex having more than \(m-1\) leaves. This statement does not classify equality.

**Independent tests**

**COMPUTED, before reading author programs:** `colon_independent.py` constructed rates from adjacency sets and solved the exact subset recurrence

\[
E(S)=
\frac{1+\sum_{y\notin S}q_S(y)E(S\cup\{y\})}{A(S)}.
\]

It also enumerated admissible occupation orders and checked both the reciprocal-sum bound and every selected-stage product bound.

| Range | Graph instances | Admissible orders |
|---|---:|---:|
| All connected labelled graphs, \(n=2\) | 1 | 2 |
| \(n=3\) | 4 | 18 |
| \(n=4\) | 38 | 504 |
| \(n=5\) | 728 | 37,800 |
| Twenty selected families | 20 | 104,526 |
| **Total** | **791** | **142,850** |

All checks passed. The selected families included paths, stars, cycles, cliques, and pendant-complete graphs at \(c_2=0,m-1,m\). Every tested nonstar had strict mean inequality for every start.

**COMPUTED:** `colon_exceptions.py` independently checked all fourteen finite exceptions, for every starting vertex and selected-stage cardinality, on graphs up to **14 vertices**. All passed. The smallest normalized product was exactly \(5/4\).

**Proof audit**

| Item and lines | Verdict | Checked argument |
|---|---|---|
| Model and star law, 13–17, 49–51 | **CORRECT — PROVED** | Poissonization gives the factor \(n\). Conditional holding times are independent exponentials. The star law is independent of its starting vertex. |
| Lemma 2.1, 56–64 | **CORRECT — PROVED** | The two-variable survival derivative has numerator \(\delta\cosh\delta-\sinh\delta\ge0\). Weak majorization of logarithms gives the claimed stochastic comparison. |
| Lemma 2.2, 68–70 | **CORRECT — PROVED** | The star maximum has exponential spacings with means \(N,N/2,\ldots,N/N\). Statement (II) gives exactly the required product comparisons. |
| Lemma 3.1, 74–90 | **CORRECT — PROVED** | The harmonic difference is strictly increasing after \(M=1\). The binomial-product argument also covers \(a=0,b=0,M=1\). |
| Proposition 3.2, 93–118 | **CORRECT — PROVED** | The augmented-side degrees and stage partition are preserved. The omitted initial stage has rate one. Both bounds combine in the stated direction. |
| Lemma 3.3, 120–122 | **CORRECT — PROVED** | Cutting a nonleaf bridge preserves the required pieces. Such a bridge would force distance at least three in a diameter-two graph. |
| Proposition 3.4, 126–132 | **CORRECT — PROVED** | Charging births to parents yields \(d(x)H_{c(x)}\), with the correct distinct root degree. |
| Theorem 4.1 and Corollary 4.2, 136–146 | **CORRECT — PROVED** | The two alternatives give the rate lower bound. Distinct remaining-vertex counts yield the factorial product. |
| Theorem 1.1, 150–160 | **CORRECT — PROVED** | Bridge induction terminates. Strictness comes from a nonleaf bridge or, for every start, a positive-probability strict order in the remaining diameter-two case. |
| Theorem 6.1, 164–192 | **CORRECT — PROVED** | The shortest-path degree sum is at most \(3N\). Convex-order concentration, the stop-loss tail, and its integral give the stated \(2\log\log n\) term. |
| Proposition 6.3, 200–214 | **CORRECT — PROVED** | The minimal-stage reduction and single-frontier replacement preserve the relevant rates. The final inequality remains valid at \(E=1\) and \(s=E\). |
| Theorem 6.4, 224–274 | **CORRECT — PROVED** | The stage charges, final-phase exchange and cancellations give condition (6.1). |
| Corollaries 6.5–6.6, 276–295 | **CORRECT** | The reductions and bridge induction work. The older finite calculation was not separately replayed; the stronger replayed Section 8 result also proves this conclusion. |
| Lemma 7.2, 327–343 | **CORRECT — PROVED** | The potential and generator comparison hold; the relevant maximum is attained at an endpoint. |
| Lemma 7.3, 345–349 | **CORRECT — PROVED** | The shortest-route argument gives \(3m+\beta(h)\); the sharper \(m=1\) calculation is valid. |
| Lemma 7.4, 351–355 | **CORRECT — PROVED** | Remaining-time moment bounds give \(\mathbb E t^i\le i!B^i\), hence the exponential-moment estimate. |
| Lemma 7.5, 359–397 | **CORRECT — PROVED** | Both initial alternatives and later path contributions satisfy the stated exponential bounds. Fresh variables after stopping times address dependence. |
| Sections 7.4–7.7, 408–490 | **CORRECT — PROVED** | Association, integration, the special \(m=1\) argument and the rearranged numerical conditions are valid. |
| Lemma 7.6, 494–496 | **CORRECT — PROVED** | Closed neighbourhoods in one shortest-path residue class modulo three are disjoint, giving degree sum at most \(n-1\). |
| Section 7.8, 498–523 | **CORRECT — PROVED** | Padding is explicit. The six concentrated exponential means, partial fractions and all-\(N\) extension are valid. |
| Theorems 1.2/7.1, 305–540 | **CORRECT — computer-assisted proof** | The cases cover all maximum degrees and shared endpoints. The required interval conditions were replayed successfully. |
| Proposition 8.1, 550–554, 580–586 | **CORRECT — PROVED** | Nonfinal rates and distinct final-stage remaining-leaf counts give the stronger \(D^j\) denominator for \(j\le M\). |
| Theorem 8.2, 556–564, 604–638 | **CORRECT — PROVED** | Slot assignment is feasible. Reduced slots remain above the extra-value threshold; the factorial and monotonicity estimates have the correct directions. |
| Corollary 8.3, \(m\ge11\), 640–667 | **CORRECT — PROVED** | The four possible loss factors, concavity and rational endpoint estimates suffice. |
| Lemma 8.5, 681–683 | **CORRECT — PROVED** | Checking products using zero, one or both replaced entries proves the claim; componentwise comparison is not incorrectly assumed. |
| Section 8.4, 669–738 | **CORRECT — computer-assisted proof** | Pair availability, degree monotonicity and loss bounds are valid. All finite certificate cases and exact exceptions were checked. |
| Theorem 1.3/Corollary 8.4, 570–574 | **CORRECT — PROVED from the preceding results** | Piece-preserving bridge induction and Lemma 2.2 give both conclusions. |

**Certificate replays**

**COMPUTED:** `large_n_conditions.py` accepted the conditions at \(N=300000\), including the expected damaged-input controls. Lower margins included:

\[
\begin{array}{c|r}
(7.5)&0.218779\\
(7.6)&5976.892557\\
(7.7)&2.071238\\
(7.8),\,m=2&1.187764\\
(7.8),\,3\le m\le100&4.431004\\
(7.8),\,m>100&2.961691\\
(7.9)&0.161658\\
(7.10)&0.041947\\
(7.11)&0.323147
\end{array}
\]

Thus the strict boundary is correctly \(n=300001\); \(n=300000\) is excluded.

**COMPUTED:** A scratch copy of the finite certificate program, changing only its output filename, accepted **545,480 cases**, left the stated **14 exact exceptions**, and reached a maximum tail threshold \(D=53\). Its smallest certified margin was

\[
\frac{49848990957673}{10^{18}}>4.98\cdot10^{-5}.
\]

The generated witness JSON was byte-for-byte identical to the repository’s file.

**Abstract, status and README**

The abstract at line 9 and root README row 26 correctly separate:

- continuous-time stochastic bounds;
- the large-graph result for the mean only;
- uniqueness where proved;
- the pendant-complete result without an equality classification.

**CONJECTURED:** Statement (II) for arbitrary connected graphs remains open. The paper does not present the large-graph mean theorem as proving it.

The full historical enumerations at \(n=7,8\), the older 143-graph calculation and the eleven-minute second certificate were not rerun. Lean was not run.

**Blocked measurement:** `/usr/bin/time -l` reported a denied `sysctl kern.clockrate` operation after the certificate child completed. The profiling wrapper exited 1. That profiling line was stopped without a workaround; peak memory was not measured. Acceptance output and matching JSON establish completion of the certificate computation independently of that profiling failure.

**Verdict: no mathematical error found.**

---

**4. AMR-2026-025 — Minimum matching coalescent histories**

**Main theorems, with quantifiers**

Let \(h^-_m\) be the minimum matching-history count over all rooted full binary tree shapes with exactly \(m\ge2\) leaves.

1. For every real \(0<\lambda<4\), there is \(c(\lambda)>0\), independent of \(m\) and the tree, such that every such tree satisfies

   \[
   h(T)\ge c(\lambda)\lambda^{m-1}.
   \]

   Consequently \((h^-_m)^{1/m}\to4\).

2. There are absolute constants \(c,K>0\) and an integer \(N_0\) such that every integer \(N\ge N_0\) satisfies

   \[
   cN^{3/5}(\log N)^{-2/5}
   \le N\log4-\log h^-_{N+1}
   \le KN^{3/5}(\log N)^{-2/5}.
   \]

**Independent tests**

**COMPUTED:** The initial program directly enumerated ancestor-valued maps and rejected maps violating the parent–child order condition. It did not use the allowance recurrence to count them.

All **93 unordered shapes with 2–9 leaves** agreed with a separate allowance-recurrence evaluator. The minimum counts were:

| Leaves | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Minimum | 1 | 2 | 4 | 10 | 25 | 65 | 169 | 481 |

These finite calculations check the definitions and recurrence, not the asymptotic rate or correction exponent.

**Proof audit**

| Item and lines | Verdict | Checked argument |
|---|---|---|
| Definition and recurrence, 23–40 | **CORRECT — PROVED** | Fixing the root image gives each child allowance \(j+1\), and the child choices are independent. |
| Lemma 2, 61–69 | **CORRECT — PROVED** | Permanent increase would force successive ratios to decrease by at least \(1-\lambda/4>0\), a contradiction. The endpoint \(\lambda=3\) is included. |
| Lemma 3, 74–77 | **CORRECT — PROVED** | Truncating at the first nonincrease only enlarges the required partial sums. No positivity assumption on the next term is missing. |
| Proposition 4, 81–91 | **CORRECT — PROVED** | Retaining \(j=L,\ldots,a\) is legal. Both one-child and two-child skeleton vertices satisfy the induction. |
| Theorem 1, 93–103 | **CORRECT — PROVED** | Sending the shallow prefix to the root leaves independent allowance-\(L+1\) subproblems. The caterpillar Catalan upper bound gives the opposite limiting inequality. |
| Ballot formula and bounds, 113–135 | **CORRECT — PROVED** | Factorial ratios and the linear-extension construction have the stated directions and constants. |
| Lemma 5, 145–180 | **CORRECT — PROVED** | The transition kernel is TP2; finite restriction legitimizes Cauchy–Binet. The fixed-composition word lattice supports FKG. The hypergeometric estimate is uniform under the stated small-\(k\) condition and leaves positive slack. |
| Proposition 6, 184–242 | **CORRECT — PROVED** | The base range, shifted paths and branching normalization are consistent. All four comparison cases work at their boundary values. The \(2/5\) retention factor is correctly cancelled. |
| Corollary 7, 244–246 | **CORRECT — PROVED** | The allowance threshold lies within the lemma’s permitted range for large sizes; monotonicity covers larger allowance. |
| Theorem 2, uniform lower bound on \(h\), 250–269 | **CORRECT — PROVED** | Deepness is hereditary. The bad prefix can be sent to the root, and the dyadic depth sum balances at \(2^D\asymp N^{3/5}(\log N)^{-2/5}\). |
| Theorem 2, construction, 273–301 | **CORRECT — PROVED** | Chain and branching ratios give the stated geometric factors. Choosing the block size cancels the logarithmic terms; sufficiently small fixed \(\delta\) handles dyadic rounding. |
| Dominance pruning, 366–369 | **CORRECT — PROVED** | Coordinatewise replacement is preserved by nonnegative products and prefix sums. Keeping one equal-profile representative preserves values, though not necessarily every minimizer, as disclosed. |
| Lemma 8, 407–409 | **CORRECT — PROVED** | Strict log-convexity makes successive ratios increase, so transferring one vertex toward the smaller part lowers the product. |
| Lemma 9, 413–421 | **CORRECT — PROVED** | The Binet–Cauchy expansion has nonnegative products under the ratio assumptions. Empty subtrees cause no denominator problem. |
| The 106-leaf conclusion, 394–402 | **CORRECT conditional on the stated certified \(G(52)\)** | A balanced root requires the \(52\mid52\) split in internal vertices. The smaller \(49\mid55\) witness then excludes every balanced root. That large certification was not rerun here. |

After the initial tests, inspection of `g_values.cpp`, `minima.py` and `check_proofs.py` found no scope mismatch. Floating-point screening in `g_values.cpp` does not alone discard a candidate; exact comparisons confirm domination. Fixed-width arithmetic has explicit overflow exits.

**Abstract, status and README**

The abstract at lines 9–19 accurately states the asymptotic theorems. The logarithmic correction is proved analytically rather than inferred from the displayed numerical quotients.

The paper distinguishes the certified 106-leaf conclusion from the weaker single-implementation evidence for the first failure. Status line 5 and root README row 27 disclose the limited independent reproduction of larger minimum values.

No convergence of the normalized correction quotient is claimed: line 51 expressly leaves that open.

**Verdict: no error found in the main theorems.** The larger minimum-value computations remain outside this audit’s independently reproduced range.

---

**5. AMR-2026-026 — Most frequent subsequences of short-period words**

**Main statements, with quantifiers**

For a nonempty word \(w\), let \(P(w)\) mean that there is a fixed nonempty word \(v\) such that, for every sufficiently large integer \(m\), at least one most frequent subsequence of \(w^m\) has form

\[
uv^ru',\qquad r\ge0,\qquad |u|,|u'|\le|v|.
\]

For every nonempty binary word of length at most 15, \(P(w)\) fails exactly for rotations, reversals and letter exchanges of `0001011` and its square.

For `0001011`, the stronger negative statement has quantifier order:

\[
\exists\mathcal M\text{ of positive lower density}\;
\forall v,B\;
\exists m_0(v,B)\;
\forall m\in\mathcal M,\ m\ge m_0:
\]

no maximizing subsequence has bounded-end form \(uv^ru'\) with both ends at most \(B\). A transformed word may have a different set \(\mathcal M\).

The general results say that a certificate (P) bounds the number of noncycle steps in every fixed-fraction maximizer; a single critical cycle gives bounded endpoints. The multiple-cycle theorem gives the stated limiting constant and sufficient strict or nonattainment criteria, without claiming to settle all ties.

**Independent tests**

**COMPUTED:** `subseq_independent.py` used direct position-based occurrence counting and a separate exhaustive subsequence-word enumerator.

- Formula (1) matched direct counts in **3,720 exact instances**: all binary periods of lengths 1–4, all binary patterns of lengths 0–4, and \(m=0,1,2,3\).
- These include empty patterns and texts, constant periods, absent letters and overlong patterns.
- Exhaustive enumeration for `(0001011)^m` gave:

| \(m\) | Distinct subsequences | Maximum multiplicity | Maximizing word |
|---:|---:|---:|---|
| 0 | 1 | 1 | empty |
| 1 | 31 | 15 | `001` |
| 2 | 637 | 258 | `001001` |
| 3 | 12,727 | 4,464 | `001001001` |

- Complete feasible-\(r\) comparisons of \(W_0,W_1\) for \(0\le m\le12\) included:

  \[
  \max_r\operatorname{occ}(W_1(r),w^6)=31862592
  >30933792=\max_r\operatorname{occ}(W_0(r),w^6),
  \]

  and the same strict direction at \(m=12\).

- Fresh enumeration produced the primitive-class counts for lengths 2–15:

  \[
  1,1,2,3,5,8,14,21,39,62,112,189,352,607,
  \]

  summing to **1,416**.
- Independent coverage checking found exactly the stated exceptional classes.

For a constant period \(w=a^j\), **PROVED** directly,

\[
M(w^m)=\binom{jm}{\lfloor jm/2\rfloor},
\]

so the unary boundary satisfies the conjectured form.

**Proof audit**

| Item and lines | Verdict | Checked argument |
|---|---|---|
| Formula (1), 29–37 | **CORRECT — PROVED** | Residue transitions count period crossings correctly; the final factor sums unused trailing periods. |
| Lemma 1, 48 | **CORRECT — PROVED** | Domination by the positive state sum and labelled-path expansion gives the contraction factor \(\theta^{\kappa(u)}\). |
| Lemma 2, 50–53 | **CORRECT — PROVED** | Geometric gaps give the negative-binomial point-mass bound \(O(|u|^{-1/2})\); endpoint weights sum geometrically. |
| Lemma 3, 55–56 | **CORRECT — PROVED** | Positive Perron residue chains and geometric-gap smoothing give the required lower bound after tuning the power. |
| Theorem A, 58–60 | **CORRECT — PROVED** | Exponential multiplicity forces linear pattern length, after which the upper and lower estimates bound \(\kappa\). |
| Lemma 4, 72–86 | **CORRECT — PROVED** | Geometric denominators suppress nonzero Fourier angles. Perron projections give a uniform Gaussian estimate even with unequal diverging block lengths. |
| Theorem B, 90–97 | **CORRECT — PROVED** | Repeated nonperiodic insertions force contraction. Rank-one limits give \(g(u)\le\theta\); deleting an interior insertion improves the leading term. The enlarged fixed period handles the original endpoint bound. |
| Lemma 4a, 101–104 | **CORRECT — PROVED** | Fine–Wilf separates long powers of distinct primitive cycles, extending the insertion argument. |
| Theorem D, 106–117 | **CORRECT — PROVED** | At a least-variance block, prefix and suffix limits are bounded by the stated suprema. Strict transitions or nonattainment exclude the relevant alternative families. |
| Lemma 5, 138–139 | **CORRECT — PROVED** | The free automaton forces eventual `100` repetition; every other primitive periodic input loses mass. |
| Lemma 6, 141–142 | **CORRECT — PROVED** | Equality requires all mass at the unique maximizing endpoint state. Splitting leaves residual mass or causes contraction. |
| Lemma 7, 154–170 | **CORRECT — PROVED** | The saddle expansion and mixed cubic term give exactly \(\kappa'=\gamma_2-\gamma_1\sigma^2/\nu\). The tilted-circle bound excludes unbounded maximizing offsets. |
| Theorem E, 123, 172–177 | **CORRECT — computer-assisted proof** | The strict quadratic-cost advantage on an interval and irrational rotation give positive density. Endpoint equality and strict spectral contraction exclude every fixed bounded-end periodic family there. |
| Proposition G, 183–186 | **CORRECT — computer-assisted proof** | Exact replay verifies the two-cycle certificate and strict inequalities for all twelve rotations. |
| Census, 192–207 | **CORRECT — computer-assisted** | Fresh enumeration and coverage checks agree with full exact certificate replays. |
| Corollary H, 211–214 | **CORRECT — computer-assisted proof** | All primitive classes are covered. Certificate conjugacy handles shifts; irrationality of \(2/\nu\) supplies positive-density failure for the square. |
| Three-/four-letter bounds, 220–227 | **CORRECT**, using the predecessor’s implication | The integer certificate checker passed. The general certificate-to-\(\mu_k\) implication is an external input from AMR-2026-021. |

For the delicate second-order calculation, the rederived coefficient correction is

\[
-\frac{(\delta-\alpha_1)^2+\alpha_2}{2\sigma^2r}
-\frac{(\delta-\alpha_1)\kappa_3}{2\sigma^4r}
+\frac Cr.
\]

Substituting \(r=(m-\delta)/\nu\) and completing the square gives the paper’s \(Q_j\), including the sign of \(j\kappa'\). No sign error was found.

**Exact replays**

**COMPUTED:** Sequential replays passed for:

- all 455 certificates through length 13;
- all 351 length-14 and 607 length-15 certificates;
- the period-7, period-12 and period-14 checkers, including damage controls;
- the three-/four-letter integer checker;
- the published separate cubic-field checker.

The selected replay sequence completed in **236.617 seconds**. The cubic-field checker confirmed

\[
Q_0-Q_1>9/100
\quad\text{on }(14/25,33/50).
\]

That published separate implementation was a replay, not a newly written independent implementation.

**Abstract, status and README**

The abstract at lines 21–25 correctly limits the classification count to primitive classes and the negative result to positive-density exponents. Root README row 28 correctly adds the nonprimitive square.

Line 216 explicitly leaves the other exponents unresolved. The paper does not claim failure for every sufficiently large exponent of `0001011`.

**Verdict: no error found.** AMR-2026-021 was not re-audited in full.

---

**6. AMR-2026-028 — Three-move subtraction games**

**Main theorems, with quantifiers**

For every positive move set \(S\), let

\[
g(n)=\operatorname{mex}\{g(n-s):s\in S,\ s\le n\}.
\]

Let \(p\) be its least eventual period and \(\ell\) its least preperiod.

For \(S=\{3,8,c\}\), every integer \(c>8\) has:

| \(c\bmod11\) | \(\ell(c)\) | \(p(c)\) | Exceptions |
|---:|---:|---:|---|
| 0 | \(3c+21\) | \(c+3\) | \(c=11:(0,54)\); \(c=22:(87,5)\) |
| 1 | \(c+4\) | \(c+3\) | \(c=12:(16,5)\) |
| 2 | \(0\) | \(c+3\) | — |
| 3 | \(0\) | \(11\) | — |
| 4 | \(0\) | \(c+8\) | — |
| 5 | \(0\) | \(c+8\) | — |
| 6 | \(3c+21\) | \(c+3\) | \(c=17:(72,5)\) |
| 7 | \(c+4\) | \(c+3\) | — |
| 8 | \(0\) | \(11\) | — |
| 9 | \(0\) | \(c+8\) | — |
| 10 | \(0\) | \(c+8\) | — |

The paper separately computes \(c=1,\ldots,8\), interpreting the moves as a set.

For every pair of integers \(1\le a<b\), \(a+b\le52\), and every residue class modulo \(h=a+b\), the least preperiod and period are eventually affine in \(c\). The common threshold \(c\ge1393\) suffices.

For the 585 pairs whose ratio \(b/a\) is not an odd integer, the certificate theorem states more: for each residue \(r\), there are integers \(q_1,\alpha,\beta\) such that every \(c=hq+r\), \(q\ge q_1\), satisfies

\[
\ell(c)=\alpha c+\beta,
\]

and its period is one fixed choice of \(d,c+a,c+b\), where \(d\mid h\). A positive growing preperiod has \(\alpha\ge1\).

The other 65 pairs satisfy the stated odd-multiple formula. No theorem for all two-move bases is claimed.

**Independent tests**

**COMPUTED:** `audit_exact.py games` generated Grundy values from the mex definition and detected repetition of the complete finite state of length \(\max S\).

- Theorem 1 agreed for **every \(1\le c\le500\)**, including duplicate-move and exceptional cases.
- All four Theorem 2 families agreed through \(q=40\), starting at their respective lower endpoints: **156 games**.
- Proposition 4 agreed for **1,200 games**, covering \(1\le a\le6\), odd multipliers \(3,5,7,9,11\), and forty consecutive \(c>b\).

**COMPUTED:** `games_cert_audit.py`, written for this audit without importing a published checker, accepted all **21,027 certificates for 585 pairs**. It verified coverage, affine lengths, exponent conditions, endpoint stabilization, representative mex equations, minimality markers and preperiod witnesses.

Its totals were:

```text
classes:          21027
pairs:              585
symbolic mex:  14357801
direct mex:      998733
maximum threshold: 1393
period c+a:        9742
constant period:   4610
period c+b:        6675
```

A damaged certificate was rejected.

**COMPUTED:** `game_seed_audit.py` independently verified Example 10 for every \(1\le q\le40\), including its unique seven-zero marker and least period \(3c+7\). It also checked the ordinary empty-heap start, whose period is \(c+4\).

**Proof audit**

| Item and lines | Verdict | Checked argument |
|---|---|---|
| Definitions, 18–28 | **CORRECT — PROVED** | Least eventual period divides every eventual period; the stated least-preperiod convention follows. |
| Lemma 6, 85–87 | **CORRECT — PROVED** | Once all predecessors lie in the periodic tail, a full period of recurrence checks suffices. The condition \(P\ge\max S\) supplies that full interval. |
| Lemma 7, 89–104 | **CORRECT — PROVED** | The chosen \(Q\) fixes endpoint order and gives every growing interval width at least \(h\). Endpoint slopes and local word periods make the first \(h\) offsets sufficient uniformly in \(q\). |
| Lemma 8, 110–112 | **CORRECT — PROVED** | The long powers prevent an occurrence from spanning one completely. Pumping preserves marker occurrences, and a unique circular marker forbids a nontrivial rotation. |
| Lemma 9, 114–116 | **CORRECT — PROVED** | An earlier preperiod would force equality at the two displayed positions because every eventual period is a multiple of the primitive tail period. |
| Theorem 1 templates, 126–155 | **CORRECT — computer-assisted proof** | The fixed and affine templates satisfy the finite-to-infinite reduction. Initial direct tests include all listed exceptions. |
| Theorem 1 minimality, 157–167 | **CORRECT — PROVED** | Unique larger gaps or unique markers prove primitive periods. The \(D^j\) degeneracies give precisely the three period-five exceptions. Final prefix letters certify the preperiods. |
| Theorem 2, 171–190 | **CORRECT — computer-assisted proof** | The enlarged period in the \(\{3,7,c\}\) row meets Lemma 6’s length requirement. Marker/gap arguments give the least periods; the \(q=3\) exception in the last family is correctly separated. |
| Theorem 3, 194–201 | **CORRECT — computer-assisted proof** | Template guessing is followed by a uniform certificate, not treated as proof itself. The new full checker verified the necessary conditions for every class. |
| Proposition 4, 222–229 | **CORRECT — PROVED from the cited classifications** | The gcd reduction correctly separates \(d<a\) from \(d=a\). The finite definition-based tests cover both branches. |
| Corollary 5, 231 | **CORRECT — PROVED from the preceding results** | For odd multiples, residue modulo \(h\) determines divisibility by \(a\) and the relevant parity. The maximum certificate threshold is independently confirmed as 1393. |
| Example 10, 243–251 | **CORRECT — computer-assisted proof** | The proposed initial pattern and continuation satisfy the recurrence; the unique seven-zero run proves the stated least period. |
| Section 8 change rules, 261–266 | **CORRECT — PROVED** | A drop forces the specified earlier rise; a rise requires an earlier drop among its options. The text does not turn this into an unproved global chain bound. |
| Section 8 reduction, 259 | **CORRECT conditional on the quoted Low/Pan results** | The stated implications yield the equivalence. The paper explicitly discloses that Low’s proofs were not checked. |

**Abstract, status and README**

The abstract at lines 9–14 correctly distinguishes the full finite range from the unresolved all-pairs problem. Status line 5 and the local README disclose the computational certificates and the unreviewed sections.

Root README row 29 acknowledges Brink’s prior overlap and separates this report from later reports. The correction at lines 314–318 removes the earlier attribution omission; this audit found no new contradiction in it. Some primary sources for those credits were inaccessible, as recorded below.

**Verdict: no error found.**

---

**7. Prior-work searches**

The target recent window was **2026-06-26 through 2026-12-26**. Searches were performed on **2026-12-26 JST** using general web searches, arXiv-, Zenodo- and GitHub-restricted searches, exact titles and identifiers, and topic combinations. These were bounded searches, not exhaustive catalogue or citation-graph audits.

| Report | Search terms and relevant results | Assessment and limits |
|---|---|---|
| **022** | “sparse binary matrices”, “projective-plane determinant”, “fixed row sums”, Tripodo, Iyer; arXiv, Zenodo and GitHub variants | [Tripodo’s accessible manuscript](https://hexagonmath.org/pdf/2610.00457v2) contains the \(3\le k\le14\) result and explicitly mentions a separate density-16 proof. This agrees with the report’s attribution. I did not retrieve that companion, Iyer’s repository or the primary Hu–Zuo article. A [MathWorld listing](https://mathworld.wolfram.com/HadamardsMaximumDeterminantProblem.html) surfaced a December 3 Palomar record with a closely related title; its record could not be retrieved, so its scope remains unresolved. |
| **023** | “equal weights Colless minimum”, “I2 minimum”, “Colless greedy minimum”; arXiv, Zenodo and GitHub variants | The [Tree Balance page](https://treebalance.wordpress.com/i%E2%82%82-index-equal-weights-colless-index/) describes the arbitrary-\(n\) minimum problem. Recent [Knüver–Fischer work](https://link.springer.com/article/10.1007/s00026-026-00860-8) concerns ordinary Colless/Sackin building blocks in the accessible indexed text. Bauman–Rosenberg work concerns basis statistics and moments. No accessible source stating this minimum classification was found. Full-text access was incomplete. |
| **024** | “colonization times”, “slowest undirected graph”, “Moran colonization star”, “sequential push”, “colonization diameter two” | The [Kopfová–Tkadlec paper](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1012868) leaves the slowest undirected graph open. A recent [formalization of that paper](https://github.com/google-deepmind/formal-papers-2024/tree/main/arxiv/2410.09476) documents the original results, not these extremality theorems. The [Toolbloxindex manuscript](https://github.com/Toolbloxindex/solved-problems/blob/main/research/evo-moran-sharp-asymptotics/paper.tex) concerns finite-fitness fixation, a different question. No duplicate main result was found. |
| **025** | “minimum matching coalescent histories”, “minimum rate 4”, “coalescent histories 3/5”; arXiv, Zenodo and GitHub variants | [Fargo–Hazel–Platt](https://www.alphaxiv.org/id/abs/2609.32009) supplies related tree-map background in its accessible description. [Parker’s December work](https://mind37.com/combinatorics/coalescent-histories) concerns maximum counts. Neither accessible description states the minimum asymptotics. Direct access to some arXiv, GitHub and Zenodo records failed. |
| **026** | “most frequent subsequences periodic”, “Fang Conjecture 5.5”, “0001011 subsequence”; recent arXiv, Zenodo and GitHub searches | [Fang’s text](https://arxiv.org/html/2406.02971v3) supports the conjecture attribution. [Bukh–Saatashvili](https://arxiv.org/abs/2509.22619) concerns extremal frequency growth. A [December Kapre preprint](https://sarveshkapre.com/papers/fang-subsequences/) surfaced on Conjecture 5.7, not this classification; its full text was not retrieved. [Fang’s code repository](https://github.com/fwjmath/maxocc-subword) surfaced finite-word computations and a periodic generating-function notebook. No duplicate short-period classification was found. |
| **028** | “subtraction game period preperiod linearity three moves Grundy”, fixed pairs, Brink, Zeng; arXiv, Zenodo and GitHub variants | [Manabe v3](https://arxiv.org/abs/2609.05358v3), revised December 8, gives the pure-periodicity classification and expressly leaves general positive-preperiod least periods unresolved. [Low’s December paper](https://arxiv.org/abs/2612.36820) concerns equality of outcome and Grundy periods. These overlap with disclosed inputs, not the complete 650-pair certificate result. Brink’s Zenodo record, Zeng’s record and Lyons’s repository were not retrieved, so those particular corrected credits were not independently authenticated. |

Repository-restricted searches included `the-omega-institute/trureturing` and `lefttosolve2/open-math-agents`. No matching duplicate main result was identified in the returned material. GitHub coverage was incomplete; one broader query was rate-limited. Direct Zenodo search/API access and some arXiv API requests were unavailable. No MathOverflow page was fetched.

**No priority or novelty conclusion follows from these negative searches.**

---

**8. Verification limits and retained artifacts**

The fresh audit programs retained in the working folder are:

| Program | Purpose |
|---|---|
| `audit_exact.py` | Exact sparse determinants and finite-state Grundy sequences |
| `sparse_affine_audit.py` | Rational-interval checks of the affine determinant bound |
| `trees_independent.py` | Exact Colless optimization and direct history-map enumeration |
| `colon_independent.py` | Definition-based graph rates, means and occupation orders |
| `colon_exceptions.py` | Exact checks of the fourteen finite graph exceptions |
| `subseq_independent.py` | Definition-based subsequence counts and class enumeration |
| `games_cert_audit.py` | New full verifier for all subtraction-game certificates |
| `game_seed_audit.py` | Independent checks of Example 10 |

The principal remaining limitations are:

- The strict before-justification proof-reading protocol was not fully met.
- No Lean build was run; compilation and axiom claims were not newly certified.
- Several historical large enumerations and the larger coalescent minimum certificates were not rerun.
- Cross-referenced reports outside these six were not audited in full.
- Peak-memory profiling failed on a denied system query; no workaround was attempted.
- Inaccessible primary sources prevent a complete attribution and novelty audit.

**CONJECTURED:** The reports’ expressly open statements remain open in this audit. No conjectural repair was needed for a main proof. The only substantiated defect found was the repairable zsh reproduction issue F1.
