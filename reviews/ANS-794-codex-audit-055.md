# Adversarial audit of AMR-2026-055–060

> *Editorial note (2026-12-26; added on publication, not part of the report).* (ANS-794) The report is an audit of the published texts of the six reports named in the title. The corrections that it asks for in [AMR-2026-056](../papers/subtraction-games-near-odd-multiple-preperiods/paper.md), [AMR-2026-057](../papers/push-pull-minimum-degree/paper.md) and [AMR-2026-058](../papers/fault-tolerant-identifying-codes-orders/paper.md) are made on 2026-12-26; its repair of the proof in Section 1.1 is quoted in Section 6 of AMR-2026-058. No new version was made, and the corrections were not reviewed. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `aea1d9f1990cb4163acc0b3fedfe71188cb821449e94e1c282eded5897b46335`.

Audit date: **26 December 2026, JST**.

**No main theorem was refuted.** I found a small repairable omission in the proof of AMR-2026-058, a false boundary claim in the abstract of AMR-2026-056, and a false auxiliary assertion in AMR-2026-058. The standalone summaries of AMR-2026-057 should also carry its restriction \(n\ge3\).

**I found no error in AMR-2026-055, AMR-2026-059, or AMR-2026-060.**

Labels used below:

- **PROVED:** a mathematical argument or repair is supplied.
- **COMPUTED:** an exact finite computation, with its range specified.
- **CONJECTURED:** an assertion for which the audited material does not supply a proof.

Line references refer to the inspected `paper.md` files: versions 6, 1, 2, 3, 1, and 6, respectively. “Root README” means the repository’s `README.md`.

## 1. Findings, ordered by severity

### 1.1 AMR-2026-058: an omitted boundary argument in the lower bound for Theorem 8(b)

**Verdict: GAP, minor and completely repairable.**

At line 215:

> “By Lemma 10 there is a constant \(C\) such that such a code satisfies \(s\ge2d-C\).”

Lemma 10 alone does not imply this. Its inequalities are automatically satisfied when \(s\le8\), regardless of how large \(d\) is. Before extracting the large root of the quadratic inequality, the proof should exclude that small-\(s\) branch.

**PROVED repair.** All identifying signatures \(N_S[v]\) are distinct nonempty subsets of \(S\). Consequently,
\[
d+1\le n\le2^s-1.
\]
Thus \(s\to\infty\) whenever \(d\to\infty\); in particular, \(s\ge9\) for \(d\ge255\).

For DET:IC, Lemma 10 then gives
\[
6d+7
 <\frac{3s(s+8)}{s-8}
 =3s+48+\frac{384}{s-8}
 \le3s+432.
\]
Hence \(s>2d-425/3\).

For ERR:IC,
\[
5d+3
 <\frac{(5/2)s(s+5)}{s-8}
 =\frac52s+\frac{65}{2}+\frac{260}{s-8}
 \le\frac52s+\frac{585}{2}.
\]
Again \(s\ge2d-O(1)\). The finitely many smaller degrees can be absorbed into the constant.

The rest of line 215’s argument now applies and proves
\[
n_0(d)\ge\frac23d^2-O(d).
\]

**Effect:** no change to Theorem 8(b), its abstract, or its README summary. Add the signature-counting sentence before using Lemma 10.

### 1.2 AMR-2026-056: the abstract’s bound for \(T\) includes a false boundary case

**Verdict: WRONG as written; the numbered corollary is correctly scoped.**

The abstract, line 9, says:

> “\(T\le2N-3\) in all cases.”

The paper allows \(N=1\) for the positive sign. In that case \(T=0\), whereas \(2N-3=-1\).

**PROVED counterexample.** Take
\[
N=1,\quad a=2,\quad D=1,\quad I=0,\quad y=0,\quad
\sigma=+1,\quad M=2.
\]
Then
\[
b=3,\qquad h=5,\qquad c=12.
\]
The packet process starts with its sole packet equal to zero, so \(T=0\). Thus the claimed inequality becomes \(0\le-1\).

The game’s Grundy sequence is \((00112)^\infty\), with least period \(5\) and preperiod \(0\); the independent mex calculation confirmed these values.

Corollary 4, line 79, correctly assumes \(N\ge2\), and line 81 explicitly handles \(N=1\).

**Repair:** say “\(T\le2N-3\) for \(N\ge2\), while \(T=0\) for \(N=1\).” The unqualified bound in root README line 57 should receive the same qualification.

### 1.3 AMR-2026-058: slack \(1\) is possible in the domain of the construction

**Verdict: WRONG auxiliary assertion; the construction remains valid.**

At line 227, the proof says that \(X=(\delta-r)/2\) is nonnegative:

> “because \(\delta\ne1\).”

Here the proposition allows even \(d\), for which RED:IC does not exclude slack \(1\).

**PROVED counterexample within the proposition’s domain.** There is a \(6\)-regular graph with
\[
n=29,\qquad s=9=F(6,29),\qquad
\delta=13\cdot9-4\cdot29=1.
\]

A complete construction is as follows.

Let \(S=\{0,\ldots,8\}\). On \(S\), put
\[
E(H)=\{02,12,23,24,56,67,68\}.
\]
Thus \(H\) consists of \(K_{1,4}\) and \(K_{1,3}\). Let
\[
E(M)=\bigl\{\{i,i+4\bmod9\}:i\in\mathbb Z_9\bigr\}.
\]
For each of the twenty pairs outside \(E(H)\cup E(M)\), add a non-detector adjacent to precisely that pair of detectors. List these twenty non-detectors as \(x_0,\ldots,x_{19}\), and add the edges
\[
x_i x_{i+1},\qquad x_i x_{i+2}
\quad(i\in\mathbb Z_{20}).
\]

Every detector has degree \(6\), and every non-detector has two detector neighbours and four non-detector neighbours. The identifying signatures consist of twenty-seven distinct pairs and the two disjoint star vertex sets, of sizes \(5\) and \(4\). Every signature has size at least two, and every two have symmetric difference at least two. This is a RED:IC.

**COMPUTED:** `audit_aux.py` independently constructed and checked this graph.

**Repair:** justify \(X\ge0\) from the choice of \(r\). When \(d\) is even, \(\delta=1\) gives \(r=1\) and \(X=0\), which causes no difficulty. Only the odd-\(d\) case excludes slack \(1\).

### 1.4 AMR-2026-057: standalone summaries omit \(n\ge3\)

**Verdict: GAP in scope in the summaries; no error in the theorem under its stated convention.**

The paper establishes \(n\ge3\) at line 13. Its local README, line 5, and root README, line 58, describe the result for all connected regular graphs without repeating that restriction.

Read literally as standalone statements, they include \(K_2\). Its transmission rate is \(2\), so
\[
a(K_2,v)=\frac12>\frac13=2-\frac53.
\]
The path-value formula \(n-5/3\) also fails at \(n=2\).

**Repair:** add “with \(n\ge3\)” to the standalone summaries. I do not classify this as a counterexample to the paper’s theorems, which operate under line 13’s convention.

## 2. Method and independent computations

I did not open or rely on the earlier review files. References to those reviews inside the manuscripts were not treated as mathematical evidence.

The initial definition-level tests preceded inspection of the supplied programs. Later checks included reading the programs and separately implementing the printed finite conditions. These later checks are not claimed to be blind code audits.

All programs and scratch files were confined to the assigned working folder. No repository file was changed.

| Independent program | Exact checks completed |
|---|---|
| `audit_games.py` | 13,878 parameter sets for 056; 1,650 games for 059 |
| `audit_aux.py` | 33,495 packet processes; all 533,417 pairs of permutations through six points for 060’s pattern lemma; the slack-one witness |
| `audit_caterpillars.py` | All normalized pairs through seven points; quartet/configuration comparison through six; grid and exact-block constructions |
| `audit_graphs.py` | 38,322 admissible orders and 3,804 exact expected-time calculations on connected labelled graphs of orders 3–5; code checks on small graphs |
| `audit_code_data.py` | All 289 supplied code graphs and 31 supplied minimum-size witnesses; exact regular-graph minima through order eight |
| `audit_more.py` | Six recursive caterpillar constructions; 576 successive code-gluing operations; the \(N=1\) example |
| `audit_finite057.py` | Both complete finite-condition checks for minimum degrees 28 and 40 |
| `audit_w057.py` | All 59 maxima defining \(w_d\), for \(2\le d\le60\) |

All completed comparison runs recorded zero discrepancies with the correctly scoped main statements.

For subtraction games, a match was not accepted merely because a long suffix looked periodic. The checker verified equality over a full memory block of length \(\max\{a,b,c\}\), which certifies continuation by the recurrence. It then checked the fundamental period of the repeating word and located the last mismatch to obtain the least preperiod.

## 3. AMR-2026-055 — Common subtrees of caterpillars

### Main statements and quantifiers

Let \(\kappa_k(m)\) be the least leaf-set size forcing an agreement subtree on \(m\) leaves in every collection of \(k\) unrooted binary caterpillars with the same leaf labels.

The principal claims are:

1. For every integer \(m\ge4\),
   \[
   \kappa_2(m)=m^2-2m-2.
   \]
2. For every integer \(k\ge2\) and \(m\ge5\),
   \[
   \kappa_k(m)\le2^k(m-3)^{2^{k-1}}+1.
   \]
3. For every \(k\ge2,m\ge4\), define
   \[
   N_2=(m-3)(m+1),\qquad N_{j+1}=(m-3)N_j+2.
   \]
   There are \(k\) caterpillars on \(N_{2^{k-1}}\) leaves with no agreement subtree on \(m\) leaves.
4. The logarithmic bounds are uniform in \(m\ge5\), and
   \[
   \kappa_k(m)\le\bigl((m-3)(m+1)\bigr)^{2^{k-2}}+1
   \quad(k\ge2,m\ge4).
   \]

### Independent exact tests

**COMPUTED.**

- All normalized permutation pairs on \(0\le n\le7\), including the degenerate permutation conventions below four points.
- For \(4\le n\le6\), the maximum size obtained from agreement of all induced quartets agreed with the independently implemented configuration definition.
- On five leaves, 16 of the 120 permutations have no common quartet with the natural order. On six leaves, all 720 have a common quartet. This independently establishes the boundary value \(\kappa_2(4)=6\).
- The corner-deleted grids for every \(3\le t\le10\) had exactly \(t^2-4\) points and maximum agreement size \(t\).
- The recursive construction was checked for
  \[
  (k,m)=(2,4),(3,4),(3,5),(3,6),(4,4),(4,5),
  \]
  up to 894 points. Its maximum agreement size was \(m-1\).

The larger construction checks used the configuration characterization, whose implementation had first been compared with direct quartets on the exhaustive small range. They are not exhaustive searches over all large caterpillar systems.

### Proof audit

**PROVED: no gap found in the handwritten arguments.**

| Result | Verdict and line references | Re-derivation and extreme cases |
|---|---|---|
| Lemma 5 | **CORRECT**, 45–51 | Restricting an unrooted caterpillar determines its leaf order up to reversal and exchanges within its two end cherries. These are exactly the permitted two-point endpoint groups. For \(m=4\), the condition is the common split into two pairs. |
| Lemma 6 | **CORRECT**, 59–77 | An additional predecessor of the second point of a \(t\)-chain immediately creates an endpoint fork. The first two points of distinct full chains must therefore be mutually incomparable, with consistent decreasing orientation. If the short chain has no suitable predecessor, its first two points create a decreasing configuration. Applying this at both ends supplies the increasing configuration. The special case \(t=3\) in line 77 is necessary and correct. |
| Proposition 7 | **CORRECT**, 79–83 | Greene’s theorem bounds the permutation shape inside a \(t\times t\) square. Lemma 6 excludes a union of \(t-1\) chains with \(t(t-1)-1\) points. Applying the same exclusion to columns gives \(\lambda_t\le t-2\), hence \(n\le t^2-4\). The calculation remains valid at \(t=3\). |
| Proposition 8 | **CORRECT**, 89–99 | Across increasing groups, the \(a\)-coordinate strictly increases. There are too few coordinate values to permit both endpoint groups to span different rows. The exchanged boundary ties then exclude a two-point endpoint group in row \(1\) or row \(t\). The decreasing case uses the \(b\)-coordinate and the missing corners. The separate \(t=3\) treatment avoids assuming a nonexistent intermediate singleton. |
| Theorem 1 | **CORRECT**, 23, 85, 101 | The upper bound forces agreement at \(t^2-3\) points; Proposition 8 supplies a counterexample at \(t^2-4\), with \(t=m-1\). |
| Theorem 2 | **CORRECT**, 105–119 | The merged fork-rank labels have at most \(m-3\) values per type. In a class of size \(s\), every type contributes at most \(s-1\) pairs. Thus \(\binom{s}{2}\le2^{k-1}(s-1)\), giving \(s\le2^k\); \(s=1\) is immediate. |
| Theorem 3 | **CORRECT**, 121–125 | Adding a previously absent type replaces a system of size \(n\) by one of size \((m-3)n+2\). A configuration of an old type must stay inside one block. A configuration of the new type needs more block positions than are available. The \(m=4\) endpoint argument is explicitly covered. |
| Corollary 4 | **CORRECT**, 127 | The logarithmic bound follows from the two size bounds. For the recursive upper bound, Erdős–Szekeres produces a sufficiently large subset on which the next order agrees with, or reverses, the previous order. Iteration starts from the exact two-order value. |

The limit at line 41 also follows: for fixed \(m\ge5\), the additive \(O(k)\) error in \(\log\kappa_k(m)\) is negligible compared with \(2^{k-1}\log(m-3)\).

### Abstract, status, and README

The abstract, status box, local README, and root README line 56 match the handwritten conclusions. They distinguish the Greene-based proof from the different formal derivation in 060.

I did not recompile the Lean files and do not independently certify their compilation history.

**Report verdict: no error found.**

## 4. AMR-2026-056 — Preperiods in the odd band

### Main statements and quantifiers

All parameters are integers. The domain is
\[
\begin{gathered}
N\ge1,\quad 1\le D\le a,\quad
b=(2N-1)a+\sigma D,\quad h=a+b,\\
0\le I\le N-1,\quad 0\le y\le D,\quad
c=Mh+(2I+1)a+\sigma y.
\end{gathered}
\]
For \(\sigma=-1\), additionally
\[
N\ge2,\quad D<a,\quad
I\le N-2\ \text{or}\ 2D-y\le a.
\]

Write the rows as
\[
B:Ny<ID,\qquad H:ID\le Ny\le(I+1)D,\qquad
A:Ny>(I+1)D.
\]

For \(M\ge\max(N,T)+2\), the least period is \(b+c\) in row \(B\), \(a+c\) in row \(A\), and the specified divisor of \(h\) in row \(H\).

The preperiod is the packet formula in lines 38–51. For the negative sign those formulas hold without \(a\ge2D\), except precisely when \(I=0\), \(D<a<D+y\), and either:

- \(N=2,\ 0<y<D\): add \(a\);
- \(N=3,\ D\le2y\): add \(4a\).

Theorem 3 computes \(T\) from the stated Euclidean-type reduction and a first-passage count. Its bound
\[
T\le2N-3
\]
is asserted and proved for \(N\ge2\). For \(N=1\), \(T=0\). Hence \(M\ge2N\) is sufficient throughout the stated domain.

### Independent exact tests

**COMPUTED.**

The mex checker tested every admissible choice with
\[
1\le N\le6,\quad 1\le a\le9,\quad1\le D\le a,
\]
both signs where allowed, every \(I,y\), and the distinct choices
\[
M=\max(N,T)+2,\qquad M=2N.
\]
There were **13,878 games**, with no mismatch in least period or least preperiod.

This includes \(D=a\), \(y=0,D\), both middle-row equalities, and the two small-\(a\) exceptional families.

A separate implementation compared Theorem 3 with direct packet evolution for
\[
2\le N\le12,\quad2\le D\le30,\quad
0\le I<N,\quad0<y<D.
\]
All **33,495** comparisons agreed: 14,168 in each outer row and 5,159 in the middle row.

### Proof audit

| Result or step | Verdict and line references | Re-derivation |
|---|---|---|
| Lemma 1, inverse profiles | **CORRECT**, 181–225 | Substitution in the two inverse recurrences gives the printed cases. The \(i=t\) positive-packet case requires \(c-1\ge N-I-2-t=\mu(t)\), which is exactly supplied by (11). Negative indices are handled separately. |
| Packet stopping criterion and persistence | **CORRECT**, 227–233 | In row \(A\), a negative packet at time \(T-1\) would leave a zero bit at time \(T\); thus none remains. Conservation of bits plus packet values leaves positive mass. Row \(B\) is the sign-reversed argument. |
| Translation and comparison scheme | **CORRECT**, 235–259 | Equality of inverse thresholds determines equality of the underlying sequences once nonnegativity is available. The separate \(K^\ast\ge N\) and \(K^\ast=-1\) conditions supply that requirement. A block of \(J+1\) equal states then propagates through the recurrence. |
| Lemma 2, late profiles for \(I=0\) | **CORRECT**, 263–267 | After \(\max(T,N-2)\), all bit-change terms and moving-index correction terms vanish. Translation invariance propagates through the inverse recurrences. |
| Last differing indices and values | **CORRECT**, 273–319 | In \(B\), the surviving inverse jumps occur at the last changing negative packets. In \(A\), the late and early cases are separated at \(T=N-I-1\). Taking the first or last cell at the threshold gives (12)–(14), including their \(-1\) offsets. |
| Least period in the outer rows | **CORRECT**, 325–341 | For the positive sign, maximal odd runs survive even when zero runs disappear. For the negative sign, nonempty zero runs identify the unit translation. In \(B\), the single short interval with \(x_K<A_K\) forces divisibility. In \(A\), the separated clusters of the set \(E\) exclude a proper subtranslation. |
| Theorem 1 | **CORRECT**, 343–357 | Each of the four final block-boundary comparisons supplies an actual last mismatch and equality thereafter. Substituting (12)–(14) gives the table. |
| Inequalities (15)–(17) | **CORRECT**, 365–385 | Each possible term attaining the recurrence maximum satisfies the required bound. The mutual induction uses (16) before (17), avoiding circularity. |
| Lemma 3 | **CORRECT**, 389–397 | The inequalities exclude a third option of value \(2\) on the blocks that should carry standard value \(2\). The condition \(D+e\le a\) is exactly what the two parameter alternatives provide. |
| Lemma 4 | **CORRECT**, 408–430 | The inverse-profile differences are too large except at the designated initial levels, forcing the two possible overlaps to units \(J\) and \(2J\). |
| Lemma 5 | **CORRECT**, 441–457 | Propagating the nonstandard values by the three moves gives the three listed interval families. The final interval at \(J+N\) is required. |
| Theorem 2, \(N\ge3\) | **CORRECT**, 459–465 | The last nonstandard position gives \(\ell=\max(f,c+h+D-a+y)\). Comparing unit indices leaves only the stated \(N=3\) exception. |
| Theorem 2, \(N=2\) | **CORRECT**, 467–489 | The separate argument establishes the last mismatch at \(f+a-1\) when \(0<y<D\), while \(y=D\) is purely periodic. |
| Lemma 6 | **CORRECT**, 523–531 | Summing the indicator of crossing a multiple of \(D'\) telescopes to the floor difference. It works without a coprimality assumption. |
| Theorem 3 | **CORRECT**, 537–573 | The extremal starting letters minimize the relevant counts at every length. Monotonicity then maximizes the stopping time there. The effective bracket word is needed when \(Q<P<Q+o\); the text now distinguishes it from the word actually present at \(t_1\). |
| Corollary 4 | **CORRECT**, 575–583 | The first-passage bounds and state invariant give \(T\le2N-1-Q-o\le2N-3\) when a passage is needed. The other case has \(T=t_1\le N-1\). Both require \(N\ge2\), as stated. |

### Abstract, status, and README

The numbered statements and status box are appropriately qualified. The definite abstract error is Finding 1.2. Root README line 57 repeats the unqualified bound and should be corrected.

The Farey-interval observation at line 612 remains **COMPUTED**, not proved. I did not upgrade it to a theorem.

## 5. AMR-2026-057 — Asynchronous push&pull

### Main statements and quantifiers

For every finite connected simple graph \(G\) of order \(n\ge3\), define \(F=\sum_{k=1}^{n-1}A_k^{-1}\) for an admissible informing order. Its expectation is the mean completion time \(a(G,v)\).

The report claims:

- For every connected \(d\)-regular graph with \(d\ge2\), every admissible order satisfies \(F\le n-5/3\), together with the stated \(w_d\)-dependent linear bound.
- For every graph of minimum degree \(\delta\ge2\) satisfying all three conditions (1.1), the same orderwise bound holds.
- For every graph of minimum degree \(\delta\ge2\) and every \(0<\varepsilon<1/2\),
  \[
  F\le\frac{\varphi n}{1-2\varepsilon}
       +\frac n{\delta+1}\left(\frac1\varepsilon+8H_\delta\right),
  \]
  and, for every starting vertex,
  \[
  a(G,v)\le\frac n{2(1-2\varepsilon)}
       +\frac n{\delta+1}\left(\frac1\varepsilon+8H_\delta\right).
  \]
- Minimum degree \(40\) suffices for the orderwise path bound; minimum degree \(28\) suffices for its expectation.
- The asymptotic expected-time coefficient \(1/2\) is optimal, while an orderwise coefficient cannot be below \(0.5329\).

The regular-graph orderwise coefficient is claimed sharp only for odd \(3\le d\le59\), not for every fixed degree or for the expected time.

### Independent exact tests

**COMPUTED.**

For all connected labelled graphs of orders \(3,4,5\):

- all **38,322 admissible orders** satisfied the path bound;
- exact rational dynamic programming checked **3,804 starting-vertex expectations**, also without a violation.

I independently recomputed \(w_d\) for every \(2\le d\le60\). All maxima were attained at \(\beta=1\), and the displayed degree-range table was reproduced.

The complete finite-condition calculation used rational arithmetic and conservative integer rounding:

| Minimum degree | Cutoff \(s_0\) | Window evaluations | Minimum short-interval margin | Minimum long-interval margin |
|---:|---:|---:|---:|---:|
| 28 | 1107 | 5,006,974 | 4.595285014 | 2.999652223 |
| 40 | 4290 | 222,534,727 | 3.610820841 | 1.606804968 |

These checks verify the finite inequalities in Lemma 5.4. They are not enumeration of every graph of those minimum degrees.

For Theorem 1.8, I obtained the exact fraction
\[
\frac{203019424857024864149484364275}
     {380904623187052393481377715572}
 =0.5329928084315408\ldots.
\]

### Proof audit

| Result | Verdict and line references | Re-derivation |
|---|---|---|
| Lemma 2.1 | **CORRECT**, 89–95 | Every vertex of the intervening set has at most \(m-1\) internal neighbours. Its other incident edges belong to one of the two end cuts, with no double counting. |
| Window bound | **CORRECT**, 103–115 | Distances on the two sides of a minimizing index use the list \(c_1,\ldots,c_\delta\) once, using \(c_m=c_{\delta+1-m}\). The partial-window version follows by deleting terms. |
| Theorem 1.1 | **CORRECT**, 119–129 | The initial \(\delta\) terms supply the \(2/3\) saving, full windows cost at most their length, and each final term costs at most one. |
| Theorem 1.2 | **CORRECT**, 131–139, 380–382 | Convexity on \(1\le\beta\le d/2\) and the endpoint estimates establish the universal bound. The block chain has the asserted cut sizes. The finite \(w_d=f_d(1)\) calculations establish the limited sharpness statement. |
| Lemma 4.1 | **CORRECT**, 145–177 | The Cauchy–Schwarz inequality gives (4.1). Its insertion in the recurrence telescopes the negative potential term. Summing over parents charges each child weight once. Minimizing \(\alpha+\beta\) gives \(\varphi\). |
| Lemma 5.1 | **CORRECT**, 187–201 | Two small cuts cannot enclose at most \(\delta\) vertices. Incident cut rates bound exterior neighbours, and the selected parent edges are distinct. |
| Theorem 1.3 | **CORRECT**, 203–221 | The weighted-tree estimate controls small cuts; the convex window estimate controls the others. Both constants are uniform in maximum degree. |
| Lemma 5.2 | **CORRECT**, 247–276 | The additional endpoint contributions are disjoint. Convexity reduces the extra-payment inequality to its two endpoints; (5.4) handles the nonzero endpoint. Summing telescopes as stated. |
| Lemma 5.3 | **CORRECT**, 279–301 | Its denominator is positive because \(s-1-h>(1-2\varepsilon)D\). Counting neighbours on either side of \(x\) gives the three bounds in (5.10). Their extrema occur at the stated endpoint values of \(\bar p\). |
| Lemma 5.4 | **CORRECT**, 303–372 | The maxima defining window costs occur at the lower endpoint or a breakpoint \(c_m/2\). The short, long, and very long interval estimates cover all sizes. The independent finite calculation verified both parameter sets. |
| Theorem 1.4 | **CORRECT**, 319 | Combining Lemmas 5.2 and 5.4 gives the required saving, with a separate \(T=0\) case. |
| Theorem 1.5 | **CORRECT**, 380–384 | The bridges must be crossed serially. Each becomes usable with an uninformed far endpoint and has exponential mean waiting time \(d/2\). |
| Lemma 7.1 | **CORRECT**, 400–419 | The conditional edge-payment bound covers one or several crossing tree edges. The active-class potential telescopes pathwise. Although \(p_j\) depends on the later interval, the pathwise inequality \(p_j\le|\partial S_{t_j}|\) justifies its conditional expectation bound. |
| Theorem 1.6 | **CORRECT**, 423 | Lemma 7.1 supplies coefficient \(1/2\) for small cuts; the deterministic estimate handles the remaining cuts. |
| Theorem 1.7 | **CORRECT**, 425–437 | The extra payment absorbs \(\bar p_i-1\); Lemma 5.4 then leaves a saving exceeding \(5/3\). The \(T=0\) branch is separate. |
| Theorem 1.8 | **CORRECT**, 441–455 | Distinct bridge endpoints have the asserted degrees. Each completed clique gives the stated boundary rate; discarding other positive contributions yields the limiting lower bound. |

### Abstract, status, and README

The distinction between expected time and every admissible order is correctly maintained. The paper also correctly identifies its finite computations as part of the proofs of the degree thresholds.

The standalone \(n\ge3\) omission is Finding 1.4. Under the paper’s explicit convention, I found no error in the principal results.

The universal path bound for all connected graphs remains **CONJECTURED**. The numerical values \(0.533044\) and \(0.594\) are correctly presented as search evidence, not established optimal constants.

## 6. AMR-2026-058 — Fault-tolerant identifying codes

### Main statements and quantifiers

For each integer \(d\ge3\), and separately for RED:IC, DET:IC, and ERR:IC, put
\[
(p,q)=(4,2d+1),\quad(18,6d+7),\quad(15,5d+3),
\]
respectively. Let
\[
s_0=\left\lceil\frac{pn}{q}\right\rceil,\qquad
\delta_0=qs_0-pn.
\]
Increase \(s_0\) by one precisely for the listed exceptional slacks:

- RED:IC: odd \(d\) and \(\delta_0=1\), or \(d=3\) and \(\delta_0=3\);
- DET:IC: \(\delta_0=1\);
- ERR:IC: \(\delta_0\in\{1,3\}\).

Call the resulting value \(F(d,n)\).

The main claims are:

1. Every code of the specified kind in every finite graph of maximum degree at most \(d\) has size at least \(F(d,n)\).
2. For every \(d\ge3\), there is a threshold such that every sufficiently large \(n\) with \(nd\) even admits a connected \(d\)-regular graph attaining \(F(d,n)\).
3. The report determines all admissible orders for \(d=3,4,5\).
4. With \(n_0(d)\) required even when \(d\) is odd, the RED:IC threshold is the formula in Theorem 7, including its exceptions at \(d=3,4,7\).
5. For DET:IC and ERR:IC, for all \(d\ge3\),
   \[
   n_0(d)\le17d^2,
   \qquad
   n_0(d)=\frac23d^2+O(d)\quad(d\to\infty).
   \]

### Independent exact tests

**COMPUTED.**

- All **289** graphs in `graphs.json` passed degree and code-condition checks from the definitions.
- All **31** non-null witnesses in `minima.json` passed.
- All **176** required progression seeds and special continuation entries were present.
- Two successive gluing operations were checked for each of the 288 usable seed graphs: **576 operations**. The unusable seed was exactly DET:IC, \(d=3,n=10\), as the text states.
- All labelled \(d\)-regular graphs with \(d\in\{3,4,5\}\), \(d+1\le n\le8\), and \(nd\) even were enumerated: **42,770 graphs**. Prefix detector sets suffice for the global minimum because all labellings are included.

The independent small minima were:

| \(d,n\) | RED:IC | DET:IC | ERR:IC |
|---|---:|---:|---:|
| 3,4 | none | none | none |
| 3,6 | 6 | none | none |
| 3,8 | 6 | 7 | 7 |
| 4,5 | none | none | none |
| 4,6 | 6 | none | none |
| 4,7 | 7 | none | none |
| 4,8 | 6 | none | none |
| 5,6 | none | none | none |
| 5,8 | 8 | none | none |

All agree with the paper.

The attempted replay of the supplied 45-case nonexistence search did not start: the environment rejected the requested address-space cap with `ValueError: current limit exceeds maximum limit`. Therefore I do not claim an independent replay of its larger nonexistence cases.

### Proof audit

| Result | Verdict and line references | Re-derivation |
|---|---|---|
| Lemma 4 | **CORRECT**, 81–108 | Counting detector memberships gives \((d+1)s-D\). Substitution of the low/high detector degree identities produces the three slack formulas. The local separation restrictions supply nonnegativity of their terms. |
| Theorem 1(a) | **CORRECT**, 112–120 | DET slack one contradicts parity and the coefficient-three term. ERR slacks one and three cannot be sums of twos, fours, and fives. The RED component congruences exclude the designated odd-degree slacks. |
| Lemma 5 | **CORRECT**, 124–126 | Only the two non-detector signatures change. Their overlaps with signatures in the other component are at most one, and the DET size-three assumption is exactly what is needed. The non-bridge assumption gives connectedness. |
| Theorem 2 | **CORRECT**, 130–140 | Lower bounds, verified progression seeds, and gluing prove the infinite ranges. The special order-ten DET seed is correctly replaced by order sixty for continuation. The independently exhausted small cases agree. |
| Theorem 3 | **CORRECT as a computer-assisted argument**, 130–140 | The data witnesses and progression coverage check out. The search reduction to \(H\), detector-neighbour sets, and a graphical residual degree sequence is sound. Independent exhaustive replay here stops at order eight; the larger nonexistence computations were not rerun. |
| Lemma 6 | **CORRECT**, 169–179 | A far membership exists once total incidence exceeds the bounded forbidden neighbourhood count. The first switch decreases repeated entries. The second creates no forbidden or repeated pair and decreases bad memberships. |
| Theorem 1(b) | **CORRECT**, 146–185 | The bounded slack is absorbed into \(H\), Lemma 6 supplies non-detector signatures, Erdős–Gallai supplies residual edges, and the final switching argument joins components. The zero-residual-degree case \(d=3\), ERR is separately handled. |
| Lemma 9 | **CORRECT**, 191–205 | High–high edges are paid for by component slack. Available two-element signatures are bounded by the pairs not excluded by low-degree detector edges. Incidence counting gives the stated inequality. |
| Lemma 10 | **CORRECT**, 207–213 | Distinct three-element signatures consume disjoint detector pairs. Bounding the numbers of two-element and larger signatures gives the two inequalities. |
| Lower bound of Theorem 8(b) | **GAP, repaired above**, 215 | The printed deduction needs the additional signature-counting argument to exclude \(s\le8\) as \(d\to\infty\). |
| Lemma 11 | **CORRECT**, 221–223 | The three ranges \(k\le d-4\), \(d-4<k\le d-2\), and \(k>d-2\) verify Erdős–Gallai, including \(d=6\). |
| Section 7 proposition | **CORRECT after deleting the false auxiliary premise**, 225–248 | The complement construction supplies the required detector incidences. The pairing count leaves enough choices for the four-element sets; the finite exceptions are explicitly delegated to computation. Slack one for even \(d\) is valid, as Finding 1.3 shows. |
| Theorem 7 | **CORRECT**, 217, 250–254 | Lemma 9 gives the last obstructed order. The proposition covers subsequent orders, and the separately described \(d=7,n=24\) example fills its exception. |
| Theorem 8(a) | **CORRECT**, 260–276 | The switching obstruction count is at most \(7(3d+7)(d-1)\). The lower bounds on total memberships and \(s\ge42d\) imply the required strict inequality. The parity adjustment in \(17d^2-1\) is correct. |
| Lemma 12 | **CORRECT**, 278–284 | The random graph starts below all target degrees. Degree deficits can be paired, and each switch adds the required degree while preserving the auxiliary degrees. The per-vertex use cap changes neighbourhoods by \(o(s)\), preserving typicality. |
| Lemma 13 | **CORRECT**, 286–290 | Loop removal and then forbidden/parallel-edge switching preserve degrees. The bad-edge count is \(o(sm_0)\), including when \(m_0\) is bounded. |
| Upper bound of Theorem 8(b) | **CORRECT**, 292–298 | Bounded-incidence four-sets leave a bounded forbidden graph. Lemma 12 handles limiting density below one; Lemma 13 handles density one. The resulting graph is triangle-divisible and typical, so the cited decomposition theorem applies. |

I checked the statement of the cited typical-hypergraph decomposition theorem. For triangles, its divisibility requirements are even vertex degrees and an edge count divisible by three, exactly the conditions used here. Its typicality requirement also matches the common-neighbour estimates supplied by Lemma 12. [Glock–Kühn–Lo–Osthus, Theorem 1.1](https://arxiv.org/pdf/1611.06827)

### Abstract, status, and README

The summaries correctly distinguish eventual attainability from the small-order exceptions and identify which results are computer-assisted. The claimed asymptotic remains valid after the repair in Finding 1.1.

The descriptions of the Lean coverage are not treated as independently verified in this audit.

## 7. AMR-2026-059 — Supplement to Part I

### Main statements and quantifiers

Let
\[
N\ge2,\quad a\ge3,\quad2\le\delta<a,\quad
b=(2N-1)a+\delta,\quad h=a+b,
\]
and choose an integer \(f\) with \(0<f<\delta\). Let
\[
c\equiv-f\pmod h,\qquad
Q=\left\lceil\frac{a-f}{\delta}\right\rceil,\qquad
T=NQ-1.
\]

For every such \(c\ge(T+6)h\), Theorem A claims
\[
p=a+c,
\]
and
\[
\ell=
\begin{cases}
c+a+h,&T=1,\\[2mm]
T(a+c)+((N-1)Q-1)h+a,&T\ge2.
\end{cases}
\]

For \(N=1\), every integer \(M\ge1\) and \(0<f<\delta<a\), with \(c=Mh-f\), gives
\[
\ell=0,\qquad p=a+c.
\]

### Independent exact tests

**COMPUTED.** I tested every choice with
\[
3\le a\le11,\quad2\le\delta<a,\quad0<f<\delta,\quad1\le N\le5.
\]

For \(N\ge2\), I used the two smallest allowed representatives:
\[
c=(T+7)h-f,\qquad c=(T+8)h-f.
\]
For \(N=1\), I used \(M=1,3\).

All **1,650 games** agreed in least period and least preperiod.

The distinction between \(c\ge(T+6)h\) and \(c=Mh-f\) matters: because \(f>0\), the smallest allowed integer \(M\) is \(T+7\).

### Proof audit

| Result or step | Verdict and line references | Re-derivation |
|---|---|---|
| Exponents and inequality (H) | **CORRECT**, 57–74 | The initial window exponents are positive. The unique failure of (H) is the initial marked unit, where the left side equals \(e>a\). The other units have the required \(\delta\)-saving. |
| Lemma 1 | **CORRECT**, 76–110 | Applying mex to the six intervals of each unit gives \(V\). The tail calculation and the following long row have the stated boundary letters. Empty subintervals cause no problem. |
| One-turn transfer | **CORRECT**, 112 | Exchanging \(2\) and \(3\) preserves the predicates used for the incoming letter except at the already isolated failed-(H) location. There the incoming letter is \(3\) or \(0\), and mex remains \(2\). |
| Theorem A, eventual period | **CORRECT**, 114 | The terminal word has the same stationary recurrence and period-marker argument as Part I. The altered initial word does not change the terminal marker gaps. |
| Theorem A, preperiod | **CORRECT**, 116–121 | For \(T\ge2\), the final comparison no longer involves the altered first word. For \(T=1\), its final exchanged letter is at \(4a+e+\delta-1\), producing \(c+a+h\). |
| Proposition B | **CORRECT**, 126–139 | The displayed periodic word agrees with the two-move sequence below \(c\). Its four letter classes satisfy mex thereafter. Its unique nonempty run of \(3\)'s per cycle forces the full least period. |

### Abstract, status, README, and attribution

The abstract and root README line 60 describe the proved domain and exception correctly. The smaller-\(c\) claim remains explicitly **COMPUTED**, not proved.

Proposition B is correctly identified as known. Manabe’s **version 3**, not just the earlier sufficient-criterion version, contains the complete classification; its small-second-move row \(b<\rho<a+b\) contains this proposition. [Manabe, Table 1, version 3](https://arxiv.org/html/2609.05358v3)

**Report verdict: no error found.**

## 8. AMR-2026-060 — Exact common-subtree threshold

### Main statement and quantifiers

For every integer \(k\ge2\) and \(m\ge4\),
\[
\boxed{\displaystyle
\kappa_k(m)
=(m-3)^{\,2^{k-1}-1}(m-3+2^k)+1.}
\]

The pattern lemma claims, for every assignment
\[
\sigma:\{1,-1\}^{k-1}\longrightarrow\{L,H,M\},
\]
that the largest possible order-system size satisfying its conditions is
\[
s(\sigma)=1+j(\sigma),
\]
where \(j(\sigma)\) counts types not assigned \(M\).

### Independent exact tests

**COMPUTED.**

- All **533,417** pairs of permutations on one through six points, with the third order fixed, were tested against all compatible patterns.
- For every one of the **81 patterns**, the largest size was exactly \(1+j(\sigma)\).
- No system on six points satisfied any pattern.
- The exact block construction was independently built for
  \[
  (k,m)=(2,5),(2,6),(2,7),(3,5),(3,6).
  \]
  Its sizes were \(12,21,32,80,297\), with maximum agreement sizes \(4,5,6,4,5\), respectively.
- The twelve-point block example was also checked directly by induced quartets.
- The exhaustive small-pair and triple-quartet checks described above supplied additional boundary tests.

These construction checks verify lower-bound witnesses, not exhaustive upper bounds at sizes such as 81 or 298.

### Proof audit and re-derivation

**PROVED: no gap found.**

1. **Configuration equivalence — CORRECT, lines 21–23.**  
   This is Lemma 5 of 055, checked above.

2. **Lemma 2, construction — CORRECT, line 51.**  
   Add one point for each active type. Inserting it at the appropriate end of each order makes all new pairs have that type. In an \(L\)-type each old point has one new predecessor; in an \(H\)-type each old point has one new successor. Later additions have different types.

3. **Lemma 2, upper bound — CORRECT, lines 53–61.**  
   The weighted separation claim is true at a complete type: it gives a forbidden pair, two predecessors, or two successors. At the induction step, the selected end portions either separate in the positive direction or separate in the negative direction. The possible coincidence of the two selected endpoints within \(A\) or within \(B\) is explicitly allowed; \(A\) and \(B\) themselves are disjoint. Starting with \(j+2\) points therefore forces a violation.

4. **Case \(m=4\) — CORRECT, lines 47 and 63.**  
   The same separation induction with weights counting all types gives the upper threshold \(2^k+2\). The construction in 055 gives \(2^k+1\) leaves without a common quartet.

5. **Proposition 3, upper bound — CORRECT, lines 67–74.**  
   The fork-rank classes satisfy the assigned \(L,H,M\) conditions. Middle values contribute \(q-2\) choices; endpoint values contribute the active conditions. This remains valid at \(m=5\), where \(q=2\) and no middle value exists.

6. **Proposition 3, lower bound — CORRECT, lines 76–80.**  
   First differing word coordinates define genuine lexicographic orders. A pair of type \(\varepsilon\) in different blocks must first differ at \(\varepsilon\). Along a supposed configuration, the \(\varepsilon\)-letters therefore do not decrease. There are \(q+1\) groups but only \(q\) letters, forcing a repeated adjacent letter. The two selected points then lie in the same block. A middle-letter block forbids the pair; a letter-1 or letter-\(q\) block violates the corresponding endpoint condition.

7. **Evaluation of the sum — CORRECT, lines 41–45.**  
   With \(K=2^{k-1}\),
   \[
   \sum_{j=0}^K\binom Kj2^j(q-2)^{K-j}(1+j)
   =q^K+2Kq^{K-1}.
   \]
   The identity also holds for \(q=2\), using \(0^0=1\).

8. **Consequences — CORRECT, lines 27 and 129–138.**  
   Expanding for fixed \(K\) gives \(m^K-Km^{K-1}+O_K(m^{K-2})\). Dividing by \((m-3)^K\) gives the stated ratio, unbounded for fixed \(m\ge4\). The advertised explicit error bound \(11K^2m^{K-2}\) is also consistent with Taylor bounds for the two powers.

### Abstract, status, README, and attribution

The exact formula and its stated consequences agree across the abstract, status, local README, and root README line 61.

The attribution of \(\kappa_k(4)=2^k+2\) is supported directly by Section 5 of Snir and Yuster, which states the caterpillar threshold and describes both directions. [Snir–Yuster, Section 5](https://arxiv.org/html/2602.23096v1)

I did not recompile the Lean file.

**Report verdict: no error found.**

## 9. Prior-work search covering the last six months

The search window was **26 June–26 December 2026**, with additional checks of older cited sources. Searches were conducted on 26 December 2026 JST.

I searched the web and domain-restricted arXiv and Zenodo results, together with GitHub web results and connected GitHub issue/PR searches. GitHub searches included `the-omega-institute/trureturing` and `lefttosolve2/open-math-agents`, with creation-date restrictions and topic/title queries. Results were bounded searches, not complete repository or citation-graph searches.

| Reports | Topic words and expressions searched | Result |
|---|---|---|
| 055, 060 | “common subtrees”, “maximum agreement subtree”, caterpillars, common quartets, exact, kappa, and the quadratic expression | No newly verified record containing the full general-\(m\) formula was found. Snir–Yuster confirms the already credited quartet case. A recent Jandhyala record concerns common quartets, but its full archive was not retrieved here. |
| 056, 059 | subtraction games, odd multiple, preperiod, varying move, purely periodic three-move games | Manabe v3 confirms the already credited purely periodic classification. Low’s recent result concerns equality of eventual outcome and Grundy periods, not these preperiod formulas. A November paper on quadratic periods/preperiods uses four moves, so its abstract does not duplicate the three-move statements. [Low](https://arxiv.org/abs/2612.36820), [Zhao–Zhang–Shi](https://arxiv.org/abs/2611.28065) |
| 057 | asynchronous push/pull, rumor/rumour spreading, minimum degree, regular graphs, expected time, coefficient \(1/2\) | No recent matching full result was found in the searched records. Older conductance and dynamic-graph bounds appeared, but did not establish the constants or thresholds audited here. |
| 058 | redundant/error-detecting/error-correcting identifying codes, regular/cubic graphs, given order, minimum size, Steiner | The GitHub record for the cubic \(18/25\) construction was found; this is already acknowledged background, rather than the full fixed-order formula or threshold theorem. [trureturing issue 19618](https://github.com/the-omega-institute/trureturing/issues/19618) |

The GitHub common-partition record encountered in the tree searches concerns partitions induced by cuts, rather than the agreement-subtree threshold of 055/060. It did not provide a duplicate of their main formula. [trureturing issue 44873](https://github.com/the-omega-institute/trureturing/issues/44873)

A version distinction matters for 056/059: Manabe v1 leaves necessity conjectural, but the cited v3, revised on 8 December 2026, states and proves a complete pure-periodicity classification. The papers’ attribution should not be rejected on the basis of v1 alone. [Manabe v3](https://arxiv.org/html/2609.05358v3)

### Access limitations

- The direct Zenodo records `24406672` and `24641739`, and the attempted Zenodo record-search API URL, were not accessible through the browsing tool.
- The linked Hexagon PDF for the recent common-quartet record was not retrieved.
- Humphries’s and Kleinman’s theses were not independently reread in full during this audit. I therefore make no new certification of the detailed priority comparisons based on them.
- The arXiv sources for Manabe v3, Snir–Yuster, and the GKLO decomposition theorem were reached.

**No priority conclusion follows from the absence of a match in these searches.**

## 10. Final disposition and limits

| Report | Disposition |
|---|---|
| **055** | **No error found.** Handwritten main arguments and independent small tests agree. |
| **056** | Main theorems **CORRECT**; abstract and root README need the \(N\ge2\) qualification on \(T\le2N-3\). |
| **057** | Main arguments **CORRECT** under \(n\ge3\); both finite-condition checks reproduced. Standalone summaries should repeat the size restriction. |
| **058** | One small proof omission, repaired above, and one false auxiliary assertion about slack one. No main result refuted. Larger small-order nonexistence searches were not independently replayed. |
| **059** | **No error found.** The exceptional preperiod and known purely periodic case both pass independent checks. |
| **060** | **No error found.** The pattern lemma, block argument, and exact sum support the formula. |

No Lean compilation was performed. In particular, the reported 058 compilation exceeds this request’s memory budget, and I do not certify the formalization claims from a fresh kernel run. The 22-minute secondary search for 058 was also not run.

The findings above require local textual repairs; they do not supply a counterexample to a correctly scoped main theorem.
