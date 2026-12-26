# ANS-791 — Adversarial audit of AMR-2026-035, 036, 038, 039, 040 and 041

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is an audit of the published texts of the six reports named in the title. The sentence on the number 48 in Section 8 of [AMR-2026-040](../papers/sound-colless-like-indices/paper.md) is corrected on 2026-12-26. No new version was made, and the corrections were not reviewed. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `7c9dd51a3ade114a6cc071b8939989daa0ede06862e8864f09c192e630d130b5`.

Audit date: **2026-12-26 JST**.

**Result:** I found no counterexample to a main theorem and no definite new mathematical error in these six reports. I found one wording ambiguity worth correcting in AMR-2026-040, described first below. I do **not** count that ambiguity as a refutation: its restricted interpretation is supported by the surrounding text.

The independent computations were written from the mathematical definitions and executed before I read the reports’ programs. I did not consult the earlier review files. This was not a blind reading of the mathematical texts.

Throughout:

- **PROVED** means supported by the argument given here or by the proof steps assessed below.
- **COMPUTED** means verified only in the stated finite range.
- **CONJECTURED** means neither proved nor established by a finite check.

Line numbers refer to the audited local copies. Paths below are relative to `papers/`, except for the repository’s main `README.md`.

## 1. Findings, ordered by significance

### 1.1 No substantive error found in the main results

| Report | Result of this audit |
|---|---|
| AMR-2026-035 | No error found in Theorem 1, Corollary 2 or Theorem 3. The certificate method for Theorem 4 is sound; I did not replay its entire certificate collection. |
| AMR-2026-036 | No error found in either main theorem, the rational-kernel proposition or its supporting lemma. |
| AMR-2026-038 | No error found in Theorem 1.1 or Corollary 1.2. The second set of interval certificates was successfully rerun. |
| AMR-2026-039 | No error found in Theorems 1–3, Proposition 4, Lemma 5 or the additional assertions about squared spread. |
| AMR-2026-040 | No error found in the theorems. One numerical-minimum sentence should state its alphabet restriction explicitly. |
| AMR-2026-041 | No error found in Theorems 1–2, Corollary 3 or Lemmas 4–6. |

The instruction to assume an error exists was useful as an adversarial stance, but it does not justify inventing an error when the attempted counterexamples fail.

### 1.2 AMR-2026-040: clarify the scope of the “48 leaves” minimum

**Location:** `sound-colless-like-indices/paper.md:238`.

The sentence says, in part:

> “For \(f=1\), where \(\delta_f\) is the number of vertices, it is 48…”

This is correct for the search over words with letters in \(\{2,3,4\}\), which is the search described at lines 230 and implemented in `programs/check_sound.py:47–54`.

It is false if read as a minimum over all allowed out-degrees.

**PROVED:** With all out-degrees allowed, the distinct words
\[
u=(2,2,3),\qquad w=(6,2)
\]
give fully symmetric trees with 12 leaves and 19 vertices:
\[
\delta_1(\mathrm{FS}(u))=1+2+4+12=19,
\]
\[
\delta_1(\mathrm{FS}(w))=1+6+12=19.
\]
A binary root joining these two trees therefore gives a non-fully-symmetric tree whose Colless-like index is zero for every dissimilarity in the report’s definition.

**COMPUTED:** An independent enumeration found this first collision at 12 leaves when all degrees are allowed.

**Verdict:** **CORRECT under the surrounding restricted scope; ambiguous in isolation.** A sufficient repair is:

> “Among words over \(\{2,3,4\}\), the least common leaf count for \(f=1\) is 48.”

This does not affect any theorem.

### 1.3 Limits of the audit

These are limitations of my verification, **not demonstrated gaps in the reports**:

- I did not replay every symbolic certificate and small-\(a\) certificate supporting AMR-035, Theorem 4.
- I did not compile Lean. Consequently, this answer supplies no fresh confirmation of compilation or axiom output.
- Several literature endpoints were inaccessible. The prior-work search is therefore explicitly incomplete.
- I checked selected formal theorem declarations, not every line of the Lean developments.

No repository file was changed. Scratch programs were written only in the assigned working folder.

## 2. Independent computations

The saved independent sources are `audit_exact.py` and `game_audit.py` in the assigned working folder. They can be rerun with:

```sh
python3 -B audit_exact.py binary kary sound graphs boundaries
python3 -B game_audit.py
```

### 2.1 Results

| Subject | Independent test | Result |
|---|---|---|
| AMR-036 | Exact dynamic programming over every binary root split, for \(n\le32\), thresholds \(3\le s\le24\), and \(u=0,1/100,1/3,1,10,100\) | 4,092 comparisons passed |
| AMR-036, Lemma 4 | Exact rational checks of (P) and (Q), including \(b=0\), thresholds exceeding \(n\), \(u=0\), and \(u=1000\), with \(a+b\le50\) | 16,200 cases passed |
| AMR-039 | Exact dynamic programming over all unordered root-size partitions; \(k=2,\ldots,8\), with \(m\le28\) for \(k\le4\) and \(m\le20\) otherwise | All asserted optimality statements passed |
| AMR-039, Proposition 4 | Extended recurrence with \(F(-1)=-1\), all nondecreasing tuples \(x_i\in\{-1,\ldots,12\}\) satisfying \(1+\sum x_i\ge-1\), for \(k=3,4\) | 2,937 cases passed |
| AMR-040, Theorem 7 | Exact rational-coordinate encoding of all words with at most 256 leaves | 4,743 words; no collision |
| AMR-040, Theorem 8 | Same test with letters at most 26 | 3,721 words; no collision |
| AMR-040, finite packing | All 300 pairs of seed squares; \(R(d)<d^2\) for \(27\le d<65\) | Passed |
| AMR-038 | Exact subset dynamic programming covering every admissible occupation order and every selection of stages on 24 graphs, with at most 12 vertices | No violation of (II) |
| AMR-035/041 | Direct mex sequences, all residues for \(k=4,6,8,10,12\), \(1\le a\le5\), at the least \(c\) in each residue satisfying AMR-041 condition (1) | 675 games passed |
| AMR-035 | Same comparison at the original Theorem 1 threshold, for \(k=4,6,8,10\), \(1\le a\le3\), all residues | 192 games passed |
| AMR-035, Theorem 3 | \(k=4,6,\ldots,24\), \(2\le a\le6\), all \(0<s<a\), at the boundary \(q=m-1\) | 165 games passed |
| AMR-041, sharp slope | \(k=4,6,\ldots,30\), with \(a=m+2,m+3,2m+3\) | 42 checks of \(E=k-1\) and \(\ell=(k-1)c-m\) passed |

The game tests included all three survivor outcomes and 150 cases with \(E=0\). The largest directly computed mex prefix had 80,732 entries.

### 2.2 Why these tests are independent and exact

For binary and \(k\)-ary trees, the optimum was computed by minimizing over **all root-size splits**, using previously computed optima for the children. It was not calculated from the claimed balanced-tree formula.

For colonization, the graph was built from adjacency sets and
\[
A(S)=\sum_{v\in S}\frac{|N(v)\setminus S|}{d(v)}
\]
was evaluated using fractions. The dynamic program retained, for each occupied set \(S\) and selected-stage count \(j\), the smallest product attainable along any admissible history. A transition either selected the current factor \(A(S)\) or omitted it. Thus the test covered all orders and all stage subsets without sampling them.

The graph collection included:

- leaf-free complete graphs;
- zero and unequal leaf counts;
- \(K_3\) with leaf counts \((0,3,3)\) and \((3,3,3)\);
- \(K_4\) with leaf counts \((0,0,4,4)\).

The latter examples have multiple heavy cores, so the test was not confined to the easier case inherited from AMR-024.

For the games, a direct simulation of signs and remaining lives supplied a prediction independently of the published cumulative-\(B\) implementation. A separate mex calculation supplied the actual sequence. A final block of length equal to the largest move was checked against its shifted copy, which certifies continuation by the recurrence. The least period of the certified tail was then determined, and the last mismatch gave the preperiod.

## 3. AMR-2026-035 — Subtraction games \(\{a,ka,c\}\)

### 3.1 Main theorem with quantifiers

**Location:** `subtraction-games-a-ka-c/paper.md:13–35`.

For every pair of integers \(m\ge2\), \(a\ge1\), put \(k=2m\), \(K=k+1\). Write the integer \(c>ka\) uniquely as
\[
c=Kaq+ja+s,\qquad 0\le j\le k,\quad 0\le s<a.
\]
Put
\[
N=\frac a{\gcd(a,s)},\qquad T=N(N+m),
\]
with \(N=1\) when \(s=0\).

If
\[
c/a\ge2\bigl((T+1)(K+1)+(m+8)K\bigr),
\]
then the least preperiod satisfies \(\ell\le(T+3)c\). The least eventual period is determined as follows:

- For \(j=2i<k\), it is \(c+a\) exactly when
  \[
  (m+1)s<(m-i)a,
  \]
  and \(c+ka\) exactly when
  \[
  (m+1)s>(m+1-i)a.
  \]
- For \(j=k\), it is \(c+a\) exactly when \(s>0\); the \(c+ka\) case never occurs.
- For \(j=2i+1\), it is \(c+a\) exactly when \(ms>(i+1)a\), and \(c+ka\) exactly when \(ms<ia\).
- In every remaining case, including equality boundaries, it divides \(Ka\).

The statement deliberately does not specify the exact divisor in the last case.

### 3.2 Proof audit

| Item and lines | Verdict | Independent assessment |
|---|---|---|
| Column recurrence, 55–63 | **CORRECT** | Subtracting \(c\) changes the column by \(-s\), with the stated carry in the vertical delay. Omitting negative arguments preserves the initial conditions. |
| Lemma 5, 65–67 | **CORRECT** | The three parity cases for the type index give the stated mex values. Wraparound at indices \(0\) and \(k\) causes no exception. |
| Lemma 6, 88–96; proof 106–154 | **CORRECT** | The transition rows satisfy the mex rule. The coordinate shifts give delays \(K+1,k,1,k\), respectively. The terminal states \(O_1\) and \(S_{m,0}\) are handled explicitly. |
| Lemma 7, 98–102; proof 158–172 | **CORRECT** | The initial disturbances follow from switching on the input. The exceptional \(P=k\) case needs its extra row and has it. |
| Separation of visits, 182–200 | **CORRECT** | The band width is bounded by \(aW\). Condition (1) leaves a gap longer than one type period in every column, permitting the transition induction. |
| Lemma 8, 204–206 | **CORRECT** | If no particle dies, an O particle immediately following an alive S particle eventually encounters only S signs and loses its bounded life. The \(N+m\) allowance is sufficient. |
| Stabilization, 208 | **CORRECT** | At most \(N-1\) deaths remove coexistence; the additional propagation and S-state settling time fit within \(T=N(N+m)\). |
| Eventual periods and preperiod bound, 212–218 | **CORRECT** | Stable S and O disturbances reproduce the input shifted by 1 and \(k\), giving global shifts \(c+a\) and \(c+ka\). With no survivors, columns have period \(K\). |
| Excluding proper divisors, 220 | **CORRECT** | The constant-type window is long enough for Fine–Wilf. A smaller divisor would force eventual column period \(K\), contradicting the recurring nonzero type change of an alive particle. |
| Survivor calculation, 222–243 | **CORRECT** | Counting SO and OS changes gives the loss identity. Its three alternatives yield exactly the strict inequalities in the theorem. |
| Theorem 1, 19–33 | **CORRECT** | The preceding steps establish both the period classification and the stated preperiod bound. |
| Corollary 2, 37–43 | **CORRECT** | The uniform bound \(T\le a(a+m)\) permits Pan’s theorem to be applied. The odd-\(k\) dilation must be made before applying the primitive classification, as the text does. |
| Lemma 9, 264–277 | **CORRECT** | The preceding/current/next block distinction gives the required three predecessor letters. The interval excludes precisely the unavailable boundary comparisons. |
| Lemma 10, 279–281 | **CORRECT** | The cyclic seam satisfies the same recurrence. The unique group of maximal intervening \(E\)-runs rules out a nontrivial rotation. |
| Theorem 3, 247–298 | **CORRECT** | The word construction has the stated lengths and tail. Removing the maximal common suffix gives the two preperiod formulas, including the \(m=2\) exception. |
| Theorem 4, 51 and 300–310; `METHOD.md` | **CORRECT certificate method; full data replay not repeated** | Symbolic recurrence checks, insertion beyond a uniform threshold, primitive cyclic markers and exact covering of integer regions suffice. I found no defect in this argument, but did not independently recertify every stored record. |

The survivor calculation can be summarized without the state notation. If \(\Lambda_O,\Lambda_S\) are initial total lives and \(n_O,n_S\) the initial class counts, the sign-change identity yields
\[
S\text{ survives}\iff\Lambda_S>\Lambda_O+n_O,
\]
\[
O\text{ survives}\iff\Lambda_O>\Lambda_S+n_S.
\]
Substituting the two possible initial classes gives the theorem’s table. At equality neither strict survival criterion holds, explaining the boundary cases.

### 3.3 Abstract, status and README

**CORRECT in scope.** The abstract at lines 7–9 distinguishes the hand proof from the computer-assisted tables. The status box at line 5 and the main README row at line 36 correctly restrict the formalized results, especially Theorem 3’s stronger lower bound on \(c\) in Lean.

I found no claim that the exact divisor of \(Ka\) is determined by Theorem 1.

## 4. AMR-2026-036 — Powers of the imbalance

### 4.1 Main theorem with quantifiers

**Location:** `colless-imbalance-powers/paper.md:15–29`.

For every integer \(n\ge3\), every real \(p\in[1,2]\), and every real weight sequence on \(3,\ldots,n\) satisfying
\[
w(3)\ge0,\qquad j^{p-1}w(j)\text{ nondecreasing},
\]
the maximally balanced binary tree minimizes
\[
\sum_{v:n_v>2}(a_v-b_v)^p w(n_v)
\]
among all rooted binary tree shapes with \(n\) leaves.

If the transformed weights are strictly increasing, that shape is the unique minimizer. Trees with one or two leaves have zero cost and present no additional case.

Theorem 2 extends this to costs \(h(d,j)\) that vanish at \(d=0\), have the required monotonicity at \(d=1\), and dominate \(d^p h(1,j)\).

### 4.2 Proof audit

| Item and lines | Verdict | Assessment |
|---|---|---|
| Threshold decomposition, 43–49 | **CORRECT** | It is a finite telescoping decomposition of \(z(j)=j^{p-1}w(j)\), with nonnegative coefficients. |
| Integral mixture, 57–69 | **CORRECT** | Substitution \(t=d/n\) gives the stated kernel representation for \(1<p<2\). The zero-imbalance case is harmless. The endpoints are treated separately by \(u=0\) and a scaled limit. |
| Lemma 4 recurrences and remainders, 79–140 | **CORRECT** | Expanding the balanced recurrence gives the four parity identities. The remainder formulas follow from the two-term quadratic-over-linear identity. The singular-looking \(D=1,u=0\) case is explicitly separated. |
| Lemma 4(Q), 142–188 | **CORRECT** | The small cases \(D=1\) and \(D=2\) cannot be absorbed into the general bound and are correctly treated separately. The remaining comparisons reduce to nonnegative rational numerators. |
| Lemma 4(P), 190–210 | **CORRECT** | The same-sum use of (Q) is legitimate because (Q) is proved first using only smaller-sum induction hypotheses. The two mixed-parity denominator comparisons have the correct signs. |
| Proposition 3, 71 and 96 | **CORRECT** | Induction over root splits turns (P) into global optimality for every threshold kernel. |
| Theorem 1, 73–75 | **CORRECT** | Finite vertex sums may be integrated termwise. Strictness follows by replacing a deepest nonbalanced subtree at its own size threshold. Ancestor leaf counts do not change. |
| Theorem 2, 31 | **CORRECT** | Pointwise domination is equality on the balanced tree. Strict domination at every \(d\ge2\) excludes all nonbalanced minimizers. |
| Power-weight corollary, 33–35 | **CORRECT** | For \(p\le2\), the six-leaf comparison gives necessity of \(q\le p-1\). For \(p\ge2\), the cited AMR-034 result supplies the \(q\le1\) criterion. |
| Uniqueness remark, 37 | **CORRECT** | The two six-leaf trees tie at the boundary \(q=p-1\). |
| Nonnecessity example, 39 | **CORRECT** | Raising only \(w(4)\) leaves the balanced-tree cost unchanged and cannot lower any competing cost. |
| General mixtures, 214 | **CORRECT** | Nonnegative sums, threshold decompositions and pointwise limits preserve the inequalities. |

The essential reduction is:
\[
d^p n^{1-p}
=C_p\int_0^\infty \frac{d^2}{d+un}u^{p-2}\,du,
\qquad C_p>0.
\]
Thus it suffices to prove each rational-kernel inequality. The proof does not require a single simultaneous optimizer chosen separately for different \(u\): the same balanced tree is optimal for every kernel.

### 4.3 Computation and presentation checks

**COMPUTED:** The published `check_pp.py` completed with:

```text
ALL OK 6292286
```

Its integer-root enclosures support the description of exact arithmetic for rational exponents; the program is not silently using floating-point powers.

The abstract, status box and main README row at line 37 match the theorem. In particular, the monotonicity condition is presented as sufficient for general weights, and the report expressly states that it is not necessary.

## 5. AMR-2026-038 — Complete cores with pendant leaves

### 5.1 Main theorem with quantifiers

**Location:** `colonization-complete-graphs-leaves/paper.md:17–36`.

For every integer \(m\ge3\), every tuple of nonnegative integers \(c_1,\ldots,c_m\), and the graph formed by attaching \(c_i\) pendant leaves to core vertex \(i\) of \(K_m\), the following holds.

For every admissible occupation order, every integer \(0\le j\le N=n-1\), and every set \(\mathcal J\) of \(j\) stages,
\[
\prod_{k\in\mathcal J}A_k\ge \frac{j!}{N^j}.
\]
The \(j=0\) case is the empty-product identity.

Corollary 1.2 extends this to the stated bridge-composed class. For every starting vertex it gives the continuous-time stochastic bound and the discrete-time mean bound; it does not assert discrete-time stochastic domination or characterize equality.

### 5.2 Proof audit

| Item and lines | Verdict | Assessment |
|---|---|---|
| Lemma 2.1, 59–61 | **CORRECT** | Taking logarithms bounds any selected sum by the total positive-part cost. |
| Proposition 2.2, 63–77 | **CORRECT** | The pre-final rates are bounded in the correct direction. An adjacent exchange shows that increasing core degree maximizes the final cost. |
| Lemma 3.1, 93–113 | **CORRECT** | Stirling’s two-sided remainder bounds give the stated estimates. The \(y<1\) case is separately necessary and correctly handled. |
| Lemma 4.1, 133–135 | **CORRECT** | A positive claimant has smaller degree. Counting claimants before and after \(e_q\) gives both cardinality bounds. |
| Lemma 4.2, 137–145 | **CORRECT** | Adding the claims cancels the negative summands in the displayed decomposition. |
| Lemma 4.3, 149–174 | **CORRECT** | The midpoint integral estimate and the four cases in \(a,xd,\mu\) yield the stated lower bounds. The free-core conclusion is an inequality, as required. |
| Lemma 4.4, 176–192 | **CORRECT** | The small-\(x\) estimate follows from the preceding bounds and the displayed logarithmic inequalities. |
| Proposition 5.1, 196–242 | **CORRECT** | Bounding the final phase by \(g(y)\), absorbing free cores, and splitting the remaining cases covers all possibilities. The two-heavy-core assumption is used in the product surplus. |
| Lemma 6.1, 274–276 | **CORRECT** | Cancellation against \(g(y)\) leaves the required \(M-1\) logarithmic terms, after the core cost is removed. |
| Lemma 6.2, 278–284 | **CORRECT** | Convexity bounds the discrete leaf costs by integrals; concavity permits the stated shift of their starting point. |
| Reduction from Proposition 6.3, 298–313 | **CORRECT** | The \(P\)-differences telescope. Cores outside the telescoping sum have enough surplus, with \(f\) properly excluded. |
| Lemma 7.1, 361–363 | **CORRECT** | The midpoint errors are nonnegative. The interval crossing the cutoff needs the extra term included in the statement. |
| Lemma 7.2, 367–389 | **CORRECT** | Differentiation gives the displayed density. Its positive-part bounds yield (J1) and (J3); monotonicity of the logarithmic difference yields (J2). |
| Lemma 8.1, 395–405 | **CORRECT** | Concavity reduces the estimates to endpoints, with the \(k=0\) exception retained. |
| Lemma 8.2, 407–452 | **CORRECT, computer-assisted** | The one-variable finite certification covers the remaining bounded values of \(M\); the analytic estimate handles larger \(M\). |
| Section 9, 460–559 | **CORRECT** | The partitions by \(u,c,x\) cover the domain. The concavity arguments retain the relevant endpoints and the small-loss allowance. |
| Section 10, 561–597 | **CORRECT, computer-assisted** | The domain relaxation and elimination of \(x\) are valid. The two affine upper bounds for the target allow certification from endpoint inequalities. |
| Proposition 6.3, 294–296 | **CORRECT** | The three-\(a\) reduction, analytic cases and finite certificates establish the required single-core bound. |
| Theorem 1.1, 30 | **CORRECT** | The cost bound implies (II), with the two explicitly cited AMR-024 results supplying the excluded cases. |
| Corollary 1.2, 36–40 | **CORRECT** | Bridge induction preserves the allowed pieces. The stochastic and mean conclusions are the appropriate consequences of (II). |

The central mechanism is sound. With
\[
\varphi(A)=\ln^+(j/(NA)),
\]
a bound on total cost implies every selected-product inequality. The proof bounds this cost by \(B\), then establishes \(B\le g(j)\). In the difficult orderings, the largest-degree core supplies \(P(\zeta_1)\), and other cores consume only successive differences of \(P\). Those differences telescope rather than being charged repeatedly.

### 5.3 Fresh certificate results

**COMPUTED:** I reran the second certificate set with numerical-library thread counts restricted to one.

`cert_boxes.py` returned:

| \(M\) | Evaluated boxes | Result |
|---:|---:|---|
| 2 | 47,427 | CERTIFIED |
| 3 | 31,378 | CERTIFIED |
| 4 | 30,465 | CERTIFIED |

The smallest accepted lower bounds were approximately \(1.27\cdot10^{-6}\), \(2.71\cdot10^{-5}\), and \(1.40\cdot10^{-5}\). These agree with the report’s descriptions. All three controls returned `NOT CERTIFIED`.

`cert_slope.py` certified all \(M=5,\ldots,100\). Its controls certified zero values with \(D=\lfloor1.9M\rfloor\), and eight values with target \(0.2\).

`consts.py` reported 89 comparisons with every lower endpoint positive.

I also inspected the interval operations and their use in the box bounds. The logarithm is enclosed by an explicit series remainder; acceptance is not based on an unbounded library-logarithm error.

### 5.4 Abstract, status and README

**CORRECT.** The abstract at lines 11–13, status box at lines 5–9, and main README row at line 39 accurately identify the finite-computation dependence. They do not upgrade the discrete-time mean result to a discrete-time stochastic statement. They also leave the general-graph product inequality conjectural.

## 6. AMR-2026-039 — \(k\)-ary trees

### 6.1 Main theorems with quantifiers

**Location:** `colless-k-ary-trees/paper.md:13–33`.

For each \(k\in\{3,4\}\), each integer \(m\ge0\), and each function \(f:\mathbb N\to\mathbb R\) satisfying
\[
f(0)=0,\quad f(1)\ge0,\quad f(d)\ge d f(1)\quad(d\ge2),
\]
the balanced full \(k\)-ary tree minimizes \(\sum_v f(d_v)\) among trees with \(m\) inner vertices.

It is the unique minimizing shape if every inequality for \(d\ge2\) is strict.

For every integer \(k\ge5\), balanced trees fail to minimize linear range cost at \(m=2k\), and at infinitely many sizes.

Theorem 2’s formula for the **balanced-tree value** holds for every \(k\ge3\). The claim that this value is the minimum is restricted to \(k=3,4\).

### 6.2 Proof audit

| Item and lines | Verdict | Assessment |
|---|---|---|
| Quoted Lev identities, 49–64 | **CORRECT** | The cited interpolation lemma and relaxed-convexity inequality have the stated parameters. |
| Scaling and tree potential, 66–108 | **CORRECT** | The change of scale gives \(W_r\). Applying the inequality at each vertex telescopes to leaf terms whose sum is \(N_r-m\). |
| Theorem 2, 110 | **CORRECT** | The balanced tree has the required height, and the congruence replacing \(N_h\) by \(N_j\) is valid. |
| Theorem 1, 112–114 | **CORRECT** | The linear lower bound follows from the potential inequality. Pointwise domination by \(d f(1)\) gives the general case and its uniqueness condition. |
| Theorem 3, 118–122 | **CORRECT** | The competing tree has cost \(\lceil(k+1)/2\rceil+1<k\). Replacing every balanced child at the next level propagates strict improvement. |
| \(m=k+5\) remark, 134 | **CORRECT** | The stated two-\(B_3\) construction has cost 4, against balanced cost 5. |
| Extended recurrence, 140–146 | **CORRECT** | \(F(-1)=-1\) makes both exceptional arguments \(-1,0\) satisfy the recurrence. |
| Lemma 5, 156–176 | **CORRECT** | The union/intersection case division is exhaustive. The possible equality exceptions force \(\delta=0\). |
| Proposition 4, 178–200 | **CORRECT** | Cyclic placement balances column counts. Lemma 5 controls the extra range cost, completing induction. The negative base cases are valid. |
| Squared pairwise spread, 206–212 | **CORRECT** | Summing the vertex identity gives the stated potential. Strict convexity of its optimal-value recurrence forces the balanced split. |
| Colless-like specializations, 214 | **CORRECT** | On full \(k\)-ary trees, \(f\)-size is affine in inner-vertex count. The variance and ternary median-deviation reductions follow. |
| Other \(k=4\) measures, 216 | **CORRECT as COMPUTED claims** | Independent dynamic programming reproduced the first failures: \(m=11\), values \(8\) versus \(6\), and \(m=16\), values \(16\) versus \(15\). |

The relation to Lev is substantive and correctly acknowledged. His \(k=3,4\) inequality supplies the linear-range optimum after the tree-potential translation; the report does not claim that underlying functional inequality as new. The relevant statements are present in [Lev’s paper](https://arxiv.org/html/1202.2566v2).

### 6.3 Computation and presentation checks

**COMPUTED:** The published checker returned:

```text
ALL OK 699620
```

The abstract, status and main README row at line 40 preserve the distinctions between \(k=3,4\), \(k\ge5\), and the formula for the balanced-tree value for general \(k\). No overclaim was found.

## 7. AMR-2026-040 — Sound Colless-like indices

### 7.1 Main results with quantifiers

**Location:** `sound-colless-like-indices/paper.md:45–80`.

For every nonempty set \(S\subseteq\{2,3,\ldots\}\), finite or infinite, and every dissimilarity \(D\), the following are equivalent:

1. There exists \(f:\mathbb N\to\mathbb R_{\ge0}\), rational at every \(d\in S\), whose index is sound on all finite rooted trees with out-degrees in \(S\cup\{0\}\).
2. \(\sum_{d\in S}1/d\le1\).

The value \(f(0)\) need not be rational.

Consequently, rational values at all of \(2,3,4\) prevent soundness on unrestricted trees. Conversely, the report constructs sound weights in
\[
\mathbb Q+\mathbb Q\sqrt2+\mathbb Q\sqrt3,
\]
including weights \(f(d)=a_d+b_d\sqrt2\) with integers \(0\le a_d,b_d<d\), and \(f(0)=\sqrt3\).

### 7.2 Proof audit

| Item and lines | Verdict | Assessment |
|---|---|---|
| Lemma 1, 41–43 | **CORRECT** | Injectivity on fully symmetric trees gives soundness by induction. A collision gives a nonsymmetric zero-index parent. |
| Theorem 4, 88–108 | **CORRECT** | The telescoping prefix identity bounds an integer coordinate by \(A(n-1)\). Exponentially growing reciprocal-product mass exceeds the polynomial number of permutation classes. |
| Theorem 2, necessity, 112 | **CORRECT** | A finite subset already violates the reciprocal-sum bound. A collision can be joined under a root whose degree lies in \(S\). |
| Theorem 2, sufficiency, 116–132 | **CORRECT** | Disjoint half-open intervals decode the last letter. Irrational \(f(0)\) first determines the leaf product, removing the empty-word ambiguity. |
| Corollary 3, 52–54 | **CORRECT** | \(1/2+1/3+1/4=13/12>1\). |
| Corollary 5, 62–64 | **CORRECT** | Suitable multiples of the exponent denominator provide rational weights on a finite set with reciprocal sum greater than one. |
| Theorem 6, 138–144 | **CORRECT** | The word-count recurrence gives the strict lower bound; the integer-size pigeonhole estimate then gives the advertised \(X\). |
| Lemma 9, 152–166 | **CORRECT** | Independence of \(1,\sqrt2,\sqrt3\) determines the leaf product and both rational coordinates. Disjoint squares then decode the word. |
| Theorem 7, 168 | **CORRECT** | Dyadic horizontal positions and disjoint vertical strips pack the squares. The upper bound on \(f(d)\) follows from both coordinates being below 1. |
| Theorem 8, 170–186 | **CORRECT, with finite exact computation** | The grid-intersection bound is sufficient. The seed packing and all remaining finite inequalities were independently checked. |
| Necessary condition and dimension discussion, 192–200 | **CORRECT in stated scope** | The one-dimensional obstruction follows from Theorem 4. The dimension-two question is left open; the counting comparison is explicitly not asserted for arbitrary denominators. |
| Examples, 202 | **CORRECT** | The two displayed words have 48 leaves and matching quadratic and cubic prefix sums \(204,552\). |

For the counting proof, the decisive point is that a permutation class with product \(n\) has at most \((A+1)n\) distinguishable integer coordinates. Hence its contribution to the reciprocal-product sum is at most \(A+1\). Summing over polynomially many classes contradicts \(\sigma^L\) for \(\sigma>1\).

For the constructions, one must distinguish freeness of affine maps from injectivity of values at a chosen initial point. The report makes that extra step explicitly using the irrational leaf weight.

The cited nonfreeness theorem is correctly attributed: [Kolpakov–Talambutsa, Theorem 3](https://arxiv.org/pdf/2105.09387) has the required positive integral slopes, rational intercepts, and reciprocal-sum hypothesis.

### 7.3 Computation and presentation checks

**COMPUTED:** Fresh runs returned:

```text
check_sound.py: ALL OK 60053
check_plane.py: ALL OK 245766
```

The latter reproduced all 25 seed triples, 97,985 words for the dyadic construction, 64,682 words for the grid construction, and \(R(26)=26^2=676\).

The abstract, status box, local README and main README row at line 41 correctly distinguish known affine-semigroup results from the additional constructions and explicit bound. The only recommended wording change is the alphabet qualification in §1.2 above.

## 8. AMR-2026-041 — Explicit preperiod

### 8.1 Main theorem with quantifiers

**Location:** `subtraction-games-a-ka-c-preperiod/paper.md:13–50`.

For every even integer \(k=2m\ge4\), every integer \(a\ge1\), and every integer \(c\) satisfying
\[
c/a\ge2\bigl(k(k+2)+(m+8)(k+1)\bigr),
\]
write
\[
c=(k+1)aq+ja+s,\qquad 0\le j\le k,\quad0\le s<a.
\]

Assign each \(w\in\{0,\ldots,a-1\}\) the stated class and life, and evolve the finite recursion (2). Let \(D\) be the last hit turn. If S survives, let \(l\) be its largest initial life and set \(E=\max(D,l-1)\); otherwise set \(E=D\).

Then:

- \(E=0\) implies \(\ell=0\).
- For \(E\ge1\),
  \[
  \ell=Ec+\max_w(w+1+aC_w),
  \]
  with the eligible particles and coefficients in the four-row table at lines 39–44.
- Always \(E\le k-1\); for odd \(j\), \(E\le k-3\).
- Under the displayed lower bound on \(c\), \(\ell\le(k+2)c\).
- If \(j=k-2\), \(s=1\), and \(a\ge m+2\), then
  \[
  E=k-1,\qquad \ell=(k-1)c-m.
  \]

For each fixed \(k,j\), the survivor, slope and affine correction are constant in the stated sense on the rational subdivision of \(s/a\).

### 8.2 Proof audit

| Item and lines | Verdict | Assessment |
|---|---|---|
| Lemma 4, 60–66 | **CORRECT** | Counting S signs gives the max/min recursion. The extra \(+1\) comes from the particle’s own initial output sign. Zero life is covered. |
| Balanced class word, 72–79 | **CORRECT** | Rotation coding gives floor/ceiling counts in every interval. The cases \(s=0\) and \(j=k\) are properly separated. |
| Theorem 2, bounds for \(E\), 83–97 | **CORRECT** | Backtracking through at most \(W-1\) particles handles saturation of the min operation. The negative-drift case stabilizes at the bounded suffix maximum. Duality supplies the other class. |
| Preperiod bound, 99 | **CORRECT** | Once hits stop and S states finish growing, the earlier separation proof applies with \(T=k-1\). |
| Lemma 5(1), 107 and 111–117 | **CORRECT** | Comparing the last differing rows gives the three \(\gamma\) cases. The exceptional \(m=2,S_{1,0}\) offset is necessary and present. |
| Lemma 5(2), 108 and 119 | **CORRECT** | The two O outputs differ last at the first position of row 2, yielding the stated offset. |
| Lemma 5(3), 109 and 121 | **CORRECT for the listed states** | These are exactly the states used for the last surviving discrepancies when no class survives. |
| Lemma 6, 125–127 | **CORRECT** | The turn-zero row comparisons give \(2k-1\) and 2. |
| Anchor identity, 133–137 | **CORRECT** | Summing delays and hit-dependent shifts gives both affine formulas. |
| Theorem 1, 139–157 | **CORRECT** | Ordered bands identify the last relevant turn. The three survivor cases give the four table rows, including the additional 4 when \(m=2\). |
| Sharp-slope family, 159 | **CORRECT** | The displayed sign sequences satisfy the propagation rule. The last hit is at \(2m-1\), and its position gives the correction \(-m\). |
| Corollary 3, 163 | **CORRECT** | The first \(k-1\) turns depend only on cuts \(Q_h=(-hs)\bmod a\), \(0\le h\le k\). Their ordering changes only at the stated rational boundaries. |

The last-position argument is particularly sensitive to off-by-one errors. The independent mex tests exercised all survivor outcomes, the \(E=0\) case, and the \(m=2\) correction without finding a discrepancy.

### 8.3 Abstract, status and README

**CORRECT.** The abstract at lines 7–9 states the large-\(c\) setting. The status box and main README row at line 42 correctly identify which assertions are formalized and leave Corollary 3 outside Lean.

The larger formalization scope in AMR-041 is not incorrectly transferred to the smaller-\(c\) claim of AMR-035, Theorem 3.

## 9. Prior-work search

### 9.1 Search scope

Searches were made on **2026-12-26 JST**, targeting the six-month interval **2026-06-26 through 2026-12-26**. Older sources were also checked where necessary to assess attribution.

Actual query groups included:

| Reports | Representative searches |
|---|---|
| 035, 041 | `"subtraction games" "ka" "2026" period preperiod`; subtraction games linearity period; subtraction games preperiod; GitHub subtraction/preperiod/ka |
| 036 | Colless power balanced; weighted Colless; Colless weights; site-restricted arXiv, Zenodo and GitHub searches |
| 038 | colonization times complete graphs pendant leaves; asynchronous growth/star bounds; site-restricted arXiv, Zenodo and GitHub searches |
| 039 | Colless k-ary minimum; Colless ternary; Colless Takagi; site-restricted arXiv, Zenodo and GitHub searches |
| 040 | sound Colless rational weights; Colless-like sound; free affine semigroups; homotheties; site-restricted arXiv, Zenodo and GitHub searches |

I also ran targeted search-engine queries for the `the-omega-institute/trureturing` and `lefttosolve2/open-math-agents` repositories. These did not provide a matching prior result. That is not equivalent to searching every issue, pull request or source file.

### 9.2 Relevant records reached

- **AMR-035/041:** [Pan’s November 2026 paper](https://arxiv.org/html/2611.31336v2), Theorem 9, confirms the linear-bound-to-affine-formulas result used in AMR-035. It is already credited there.
- **AMR-035:** [Manabe’s September 2026 paper, revised December 8](https://arxiv.org/html/2609.05358v3), contains the primitive pure-periodicity classification used for odd \(k\). Its stated scope does not determine arbitrary positive-preperiod cases.
- **AMR-035/041:** [Low’s December 2026 record](https://arxiv.org/abs/2612.36820) concerns equality of outcome and Grundy periods. The accessible description does not supply the uniform explicit preperiod formula audited here.
- **AMR-036:** [Fischer–Hamann–Wicke, Theorem 3.8](https://arxiv.org/html/2506.08614v3), has the unweighted balance-value result described by the report. I found no mismatch in that attribution and no accessible record giving the report’s general nonconstant-weight theorem.
- **AMR-039:** [Lev’s paper](https://arxiv.org/html/1202.2566v2) contains the functional inequalities correctly acknowledged as the main source of the \(k=3,4\) linear result. The accessible [tskit discussion](https://github.com/tskit-dev/tskit/discussions/2245) also supports the report’s statement about earlier use of maximum-minus-minimum descendant counts.
- **AMR-040:** [Kolpakov–Talambutsa](https://arxiv.org/pdf/2105.09387) supplies the nonfreeness theorem. [Shamazov–Talambutsa](https://arxiv.org/abs/2507.06875) is relevant to the orbit-counting attribution. These are already acknowledged.
- **AMR-040:** [Hindes’s December 2026 record](https://arxiv.org/abs/2612.06467) is a relevant recent candidate concerning free semigroups of homotheties. I reached its abstract and indexed excerpts, but not enough primary full text to independently certify the report’s detailed comparison with every theorem in it.
- **AMR-038:** The accessible [Kopfová–Tkadlec paper](https://pmc.ncbi.nlm.nih.gov/articles/PMC12052132/) supports the originating model and extremal question. No accessible recent search result supplied the complete-core-with-arbitrary-leaves product theorem.

### 9.3 What could not be reached

The following attempts failed through the browsing tool:

- Zenodo records `24641740` and `24485895`;
- the Zenodo records-search API;
- the arXiv export search API;
- GitHub’s direct code-search page.

Consequently, I could not independently re-read the full Eriksson and Brink deposits during this audit. Search-engine results supplied only incomplete coverage of Zenodo and GitHub.

**Search conclusion:** I found no accessible record establishing an omitted prior attribution for the main contributions audited here. This is a limited negative search result, **not a novelty claim**.

## 10. Verification record and final disposition

Fresh published-program runs succeeded for:

- AMR-036: `check_pp.py`;
- AMR-038: `cert_boxes.py`, `cert_slope.py`, `consts.py`;
- AMR-039: `check_kary.py`;
- AMR-040: `check_sound.py`, `check_plane.py`.

I also checked **145 recorded file hashes** from the available manifests and README hash tables. None mismatched. This verifies consistency with those manifests, not mathematical correctness.

The general-graph product inequality remains **CONJECTURED**. The dimension-two question in AMR-040 remains unresolved by this audit. Finite tests of those subjects must not be promoted to proofs.

**Final disposition:** No substantive error found in AMR-2026-035, 036, 038, 039, 040 or 041. The concrete editorial recommendation is to qualify AMR-040’s 48-leaf minimum by its alphabet \(\{2,3,4\}\). The principal unfinished verification is a complete fresh replay of AMR-035’s Theorem 4 certificate collection; no defect in that collection has been demonstrated here.
