# Referee report on AMR-2026-199

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-199](../papers/nash-welfare-friends-constant-factor/paper.md), which is not included; its line numbers refer to that draft, and so do its checksums. The programs of the reviewer are not included. In this copy this note and a newline at the end of the file are added, and the command for operator names was replaced by `\mathrm` in two places; nothing else was changed. SHA-256 of the original report: `6698526baa308bad0859ae63fe25a34c5de2b33fade578268c4747404634f60f`.

**Verdict — CORRECT constant-factor approximation, with two local corrections required.** Five-wise independence suffices throughout. The proof gives the stated \(2^{9.76}(n+1)^{3/n}\) guarantee and a uniform approximation factor below 3000. Line 57 contains a false decimal inequality, and line 23 incorrectly says the displayed bound itself is below 3000 for every \(n\). Both corrections preserve the algorithm and its guarantees.

Line numbers refer to the frozen `paper.md`. I verified all four entries in `SHA256SUMS`. The manuscript SHA-256 begins `00b0fb56` and the manifest SHA-256 begins `cb3c9c67`.

## 1. Mathematical review — PROVED

### Model and zero optimum, lines 11–21 — CORRECT

The model agrees with [PS]. In a coalition of size \(k\) with \(f\) friends, the other \(k-1-f\) agents contribute \(-1\) each, so the utility is
\[
nf-(k-1-f)=(n+1)f-k+1.
\]
For \(f\ge1\) this is at least 2. For \(f=0\) it is nonpositive and equals zero only for a singleton. Thus an isolated vertex forces welfare zero in every individually rational partition, and singletons attain zero. With no isolates the grand coalition has positive welfare, so every optimum is feasible. This also justifies taking logarithms later.

### Lemma 2, parity repair, lines 29–33 — CORRECT

Each component meets \(R\). Both endpoints of every initially same-side friendship edge belong to \(R\), so all such edges survive. An initially unhappy vertex at distance \(k>0\) has a neighbor at distance \(k-1\). They start on opposite sides and exactly one flips. An unhappy vertex at distance zero is the unique root selected in its component and has at least one neighbor, all of whose distances are one. This covers components containing no happy vertex, including components consisting of one edge. Hence \(f_v\ge\max(1,b_v)\) simultaneously for all vertices.

### Lemma 3, tied classes, lines 37–43 — CORRECT

The proof establishes the stronger equivalence that two distinct vertices can be separated in a feasible partition exactly when they have disjoint incident witness edges, one at each vertex. Given those edges, place them on opposite sides, assign the other vertices arbitrarily, and apply Lemma 2.

Conversely, put \(A=N(v)\setminus\{w\}\) and \(B=N(w)\setminus\{v\}\). If either is empty, a leaf must accompany its unique friend. If both are nonempty and no distinct representatives exist, every element of \(A\) equals every element of \(B\), so \(A=B=\{z\}\). Nonadjacent \(v,w\) must both accompany \(z\). Adjacent \(v,w\), if separated, would both need \(z\) in their respective coalitions. This is impossible.

For a tied pair of degrees at least two, only the adjacent case survives, giving \(N(v)=\{w,z\}\) and \(N(w)=\{v,z\}\). Every further member of degree at least two must be adjacent to \(v\), leaving room only for \(z\). The bound three is attained by a triangle.

### Lemma 4, balance, lines 45–47 — CORRECT

A largest tied class lies on one side, so the opposite side has at most \(q=n-s\) vertices and \(\mu\le q\). For each untied ordered pair, fix witnesses before drawing the bits. Exactly two of the sixteen equally likely four-bit patterns put the two witness edges on opposite sides with both edges monochromatic. Repair preserves this separation.

Writing \(s_j\) for the class sizes gives
\[
2n\,\mathbb E\mu
\ \ge\ \mathbb E[2\mu(n-\mu)]
\ \ge\ \frac{n^2-\sum_j s_j^2}{8}
\ \ge\ \frac{nq}{8}.
\]
For \(q>0\), put \(p=\Pr(\mu\ge q/32)\). Then
\[
\frac1{16}\le\frac{\mathbb E\mu}{q}
\le p+\frac{1-p}{32},
\]
which gives \(p\ge1/31\). No independence between different pairs is used.

### Lemma 5, conditional logarithmic loss, lines 51–57 — GAP, repairable

**WRONG arithmetic at line 57.** The manuscript says “\(3+31\cdot0.0394\lt4.22\).” The left side is \(4.2214\). The lemma itself is true.

**CORRECT through line 55.** For any \(k\le4\) distinct neighbors, the center bit and those \(k\) bits are jointly uniform. Each prescribed pattern of \(k\) equality indicators has exactly two preimages among the \(2^{k+1}\) assignments. Thus the indicators are unbiased and four-wise independent. For their centered sum the fourth moment is
\[
\frac{d+6\binom d2}{16}=\frac{3d^2-2d}{16}.
\]
For \(d>8\), \(X>3\) implies \(b_v<d/8\), a deviation of more than \(3d/8\). The fourth-moment bound and \(X\le\log_2 d\) give
\[
\mathbb E (X-3)_+\le\frac{256}{27d^2}\log_2(d/8).
\]
For \(d\le8\) the excess vanishes. The event \(F\) may depend on the entire repaired split. The only conditioning estimate needed is
\[
\mathbb E[X\mid F]\le3+
\frac{\mathbb E[(X-3)_+\mathbf1_F]}{\Pr(F)}
\le3+31\,\mathbb E(X-3)_+.
\]
All moment calculations precede conditioning.

**Repair for line 57.** The continuous maximum at \(d=8\sqrt e\) equals \(2/(27e\ln2)\). Replace both occurrences of \(0.0394\) by \(0.03935\). Indeed,
\[
\frac{2}{27e\ln2}<0.03935,\qquad
3+31(0.03935)=4.21985<4.22.
\]
For explicit rational certificates, \(e>\sum_{j=0}^6 1/j!=1957/720\) and \(\ln2>2\sum_{j=0}^3 3^{-(2j+1)}/(2j+1)=53056/76545\) suffice. The same bounds give \(1/(e\ln2)<0.531\) at line 78.

### Sample space and derandomization, lines 61–65 — CORRECT

A binary dependence among at most five distinct columns has even support by the first coordinate. Two columns cannot cancel. For four, equality of pair sums gives a common nonzero \(\sigma\). Equality of cube sums and
\[
a^3+b^3=\sigma(\sigma^2+ab)
\]
give equality of pair products. Both pairs are then the roots of the same quadratic, contradicting distinctness. Every projection onto at most five coordinates therefore has full rank and is uniform.

There are \(2^{1+2m}\le8n^2\) parameter triples. Repeated splits are harmless. Probabilities count triples with multiplicity, and enumeration visits every supported split. Four bits suffice for Lemma 4. Lemma 5 uses the center and at most four neighbors. Repair, conditioning, summation of logarithms and selection of a candidate need no further independence.

For explicit determinism, order vertices by input index and choose the least-index root where needed. One can find a degree-\(m\) irreducible binary polynomial by enumerating monic candidates and testing divisibility by monic factors through degree \(\lfloor m/2\rfloor\). This takes polynomial time since \(2^m\le2n\). The products have \(O(n\log n)\) bits since every feasible utility is at most \(n(n-1)\). Exact integer comparison suffices. The algorithm never needs to compute the tied classes or recognize \(F\).

### Theorem 1, utility comparison, lines 67–78 — CORRECT

For \(q=0\) the grand coalition is the only feasible partition. For \(q>0\), on \(F\) each coalition has size at most \(n-\mu\), hence
\[
u_v\ge(n+1)(f_v-1)+\mu+2,\qquad u_v^*\le(n+1)d_v.
\]
The four cases in lines 73–76 cover every vertex.

| Case | Bound on \(u_v^*/u_v\) | Reason |
|---|---:|---|
| \(f_v\ge2\) | \(2d_v/f_v\) | \(f_v-1\ge f_v/2\). |
| \(f_v=1,\ v\in T,\ d_v=1\) | \((q+2)/(q/32+2)\le32\) | The optimal coalition contains all \(s\) members of \(T\), and the leaf has only one possible friend. |
| \(f_v=1,\ v\in T,\ d_v\ge2\) | \(d_v(n+1)/2\) | Feasibility gives utility at least 2. Lemma 3 limits this group to three vertices. |
| \(f_v=1,\ v\notin T\) | \(32d_v(n+1)/(q+64)\le32d_v n/q\) | The last inequality reduces to \(q\le64n\). |

The distinction between \(f_v=1\) and \(d_v=1\) is essential. Line 75 covers high-degree vertices retaining just one friend inside \(T\), and line 76 covers all such vertices outside \(T\). The charge for the \(q\) outside vertices is bounded using \(t\log_2(1/t)\le1/(e\ln2)\) with \(t=q/n\). The exponent sum at line 78 follows.

### Expected logarithm and selection, lines 78–82 — CORRECT after the line 57 repair

For each repaired outcome \(y\), let
\[
L(y)=\frac1n\sum_v\log_2\frac{u_v^*}{u_v(y)}
=\log_2\frac{\mathrm{NW}^*}{\mathrm{NW}(y)}.
\]
Linearity of conditional expectation gives
\[
\mathbb E[L\mid F]\le 4.22+5+0.531+\frac{3\log_2(n+1)}n
<9.76+\frac{3\log_2(n+1)}n.
\]
Since \(F\) has positive probability, some supported outcome in \(F\) has \(L\) at most this conditional average. Exponentiating for that outcome gives the advertised factor. Maximizing the product can only improve it. This argument needs no bound on the expectation of an exponential.

### Theorem 1, numerical wording, lines 23 and 82 — WRONG as written at line 23, repairable

The sentence “This is less than \(3000\) for every \(n\)” is false for the displayed expression \(B(n)=2^{9.76}(n+1)^{3/n}\). Explicit counterexamples are \(K_2\) and \(K_3\), for which
\[
B(2)=2^{9.76}3^{3/2}>3000,\qquad B(3)=2^{9.76}4>3000.
\]
The algorithm is optimal on both. Line 82 correctly handles every isolate-free graph for \(n=2,3\), and line 21 handles isolates. For \(n\ge4\), \(\ln(1+n)/n\) decreases because \(\ln(1+n)>n/(1+n)\). Thus \(B(n)\le2^{9.76}5^{3/4}<868\cdot3.35<3000\). Its limit is \(2^{9.76}<868<870\).

Suggested replacement for line 23:

> The algorithm is exact for \(n\le3\). For \(n\ge4\) its approximation ratio is at most \(2^{9.76}(n+1)^{3/n}<3000\). This bound tends to \(2^{9.76}<870\).

## 2. Source and scope

**CORRECT — lines 11, 15–25, 88 and 103.** I checked the version marked arXiv:2605.19030v1, dated 18 May 2026. Section 2, pp. 5–7, gives additive utility over other members, symmetry, individual rationality, geometric-mean Nash welfare and the multiplicative guarantee. Section 4, p. 10, assigns \(n\) to friends and \(-1\) to enemies. Lemma 3 covers zero optimum. Theorem 4, p. 12, explicitly restricts the \(2n\) guarantee to symmetric AFGs. [Pagano and Schlenga, *Nash Welfare in Additively Separable Hedonic Games*](https://arxiv.org/pdf/2605.19030#page=6)

**CORRECT — line 88.** Section 8, p. 15, says:

> For the subclasses of AEGs and AFGs, we obtained approximation algorithms with guarantees of \(n-1\) and \(2n\), respectively. It remains an open question, whether these ratios are tight.

The constant guarantee resolves the need for linear growth in the best achievable polynomial-time guarantee for symmetric AFGs. The worst-case performance of the specific packing algorithm in [PS] remains a separate question, as line 88 states. [PS, §8, p. 15](https://arxiv.org/pdf/2605.19030#page=15)

**CORRECT as a citation — lines 25 and 104.** The cited companion report’s Corollary 2 states the FPTAS exclusion even for connected symmetric instances unless \(\mathrm P=\mathrm{NP}\). I checked the statement only. The present proof is independent of that reduction.

**Search scope — line 90.** On 2026-12-26 JST I made one plain web search for `"Nash welfare" "appreciation of friends" hedonic games constant factor approximation symmetric 2605.19030 tightness -site:mathoverflow.net`. The results included [PS](https://arxiv.org/abs/2605.19030) and listings of that paper. I found no separate constant-factor result in the returned material. I did not reproduce the manuscript’s historical search log. No priority conclusion follows.

## 3. Computational support — COMPUTED

**CORRECT — lines 94–98.** Running `programs/verify.py` reproduced `output/verify.txt` byte for byte. Independently, I generated graphs by vertex extension and canonicalization within degree groups, optimized over feasible blocks by subset dynamic programming, and identified tied pairs by testing whether a feasible block could separate them with a feasible complement. I checked repair by distance layers, the disjoint-edge characterization, the three-vertex bound, pair separation, the mean smaller-side size and the balance-event probability. At \(2\le n\le7\) the sample distribution covered all \(2^n\) binary splits uniformly.

| \(n\) | Isomorphism classes without isolates | Maximum welfare ratio | Minimum untied separation probability | Minimum \(\mathbb E\mu/q\) for \(q>0\) |
|---:|---:|---:|---:|---:|
| 2 | 1 | 1 | — | — |
| 3 | 2 | 1 | — | — |
| 4 | 7 | 1 | 0.125 | 0.125 |
| 5 | 23 | 1 | 0.125 | 0.15625 |
| 6 | 122 | 1.310371 | 0.125 | 0.171875 |
| 7 | 888 | 1.211998 | 0.125 | 0.20625 |

The counts total **1,043**. The six-vertex extremizer \(3K_2\) has optimal utility product \(46656=6^6\) and best candidate product \(9216=6^2 4^4\). Each edge must remain together, and two sides can accommodate at best one edge and two edges respectively. The ratio is \((3/2)^{2/3}=1.310370697\ldots\), consistent with rounding upward to \(1.32\). I also checked all five-coordinate marginals at \(n=5,7,12\), covering respectively \(1,21,792\) coordinate sets.

**CORRECT — line 99.** I independently regenerated the eight families at \(n=20,60,180,540\), using the stated program’s seeds and 40 trials plus the grand coalition. For a hub and its degree-one neighbors, every feasible partition keeps the entire group together. Thus the group size \(c_v\) used for each hub or attached leaf is a lower bound on coalition size. Other vertices can use \(c_v=1\). This proves the upper product bound \(U=\prod_v((n+1)d_v-c_v+1)\). I checked \(P\le U<2^nP\) by integer arithmetic for the best product \(P\) in each of the 32 tests.

| Family | Largest observed \((U/P)^{1/n}\) across the four sizes |
|---|---:|
| Clique | 1.050000 |
| Two hubs with leaves | 1.011096 |
| Three hubs with leaves | 1.577634 |
| Ten hubs with leaves | 1.775529 |
| \(K_{2,n-2}\) | 1.987565 |
| Large star joined to a clique | 1.684373 |
| Geometrically decreasing stars | 1.277794 |
| Sparse graphs | 1.969216 |

**GAP in the abstract’s description of the tests — line 11, clarified at line 99.** The phrase “in our tests the ratio was at most 2” follows the description of the deterministic algorithm. Only the small-graph tests evaluate that algorithm against the exact optimum. The larger tests use random splits and an upper bound. A precise replacement is “The deterministic algorithm’s worst ratio on graphs through seven vertices was below 1.32. In 32 larger tests, 40 random repaired splits together with the grand coalition gave a factor below 2 against an upper bound on the optimum.”

The finite computations support the reported examples. The proof of the approximation guarantee stands independently after the line 57 correction.
