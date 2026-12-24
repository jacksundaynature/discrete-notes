**REQ-408 — Referee report on `WEAK.md`**

**Verdict: CORRECT.** The theorem is proved by the argument in lines 8–50. I found no mathematical gap in the recursion, auxiliary sequence, simultaneous induction, conclusion, or Lemma P.

The literature search found no prior theorem giving the stated uniform lower bound over all matching binary trees. Rate 4 is already known for fixed-seed caterpillar-like families; that result does not establish the uniform assertion here. This is a bounded literature-search conclusion, not a proof of novelty.

There is also a shorter proof: **(II) can be removed entirely**, using a cut at a fixed depth. A complete replacement argument appears below.

The frozen file reviewed has SHA-256
`6d2551055a6bca65e113ed5bca5cfef92bee96016798f44e754eaec83a7a1a95`.
All manuscript line references below refer to that file.

**1. Proof audit**

| Lines | Claim | Verdict and reason |
|---|---|---|
| 8–9 | Reduction to a rooted tree with \(N=m-1\) vertices and at most two children per vertex | **CORRECT.** Removing the original leaves gives precisely such a tree. Conversely, filling each vertex’s missing child positions with leaves recovers a full binary tree. Identifying each internal edge with its immediately descendant vertex gives the stated history maps. |
| 10–13 | Recursion (1), monotonicity, and singleton value | **CORRECT.** Conditional on the root using position \(j\), a child has its own position and the \(j\) ancestral positions available. The child choices are independent, giving the product and then the sum. The singleton has exactly \(m\) choices. This agrees with Rosenberg’s Theorem 3.1. |
| 20–24 | Existence of the first nonincrease \(H\) | **CORRECT.** Under the contrary assumption, all ratios \(r_k\) exist and exceed 1. The displayed quadratic inequality gives a uniform positive decrease \(r_k-r_{k+1}\ge d/\lambda\), contradicting their lower bound. Minimality of \(H\) gives the required positive increasing initial segment. |
| 25–28 | Inequality (U), including truncation | **CORRECT.** Before truncation there is the stronger exact identity \(\sum_{i=1}^{k+1}x_i=1+\lambda x_k\). At \(k=H\), replacing \(x_{H+1}\) by \(x_H\) increases the sum. Beyond \(H\), the right side is constant and the left side increases. |
| 32–37 | Simultaneous induction and base cases | **CORRECT.** The induction hypothesis is over smaller trees, simultaneously for every positive integer argument. For each current tree, prove (I) first; this supplies (II) for \(m>M\). Thus there is no circularity. Both singleton estimates are valid. |
| 39–40 | One child, (I) | **CORRECT.** Keeping \(j=M,\ldots,m\) makes every child argument \(j+1>M\). With \(k=m-M\), the shifted arguments are exactly \(1,\ldots,k+1\), as required by (U). |
| 41 | One child, (II), \(m\le M\) | **CORRECT.** Writing \(z=A2^{-m}\), one has \(z\ge2\log4\), hence \(e^{z/2}\ge4>\lambda\). This supplies the missing root factor. |
| 43–44 | Two children, (I) | **CORRECT.** The child exponents sum to \(n-1\), and \(\chi(i)^2\ge\chi(i)\). Applying (U) gives the desired factor \(\lambda\). |
| 45 | Two children, (II), \(m\le M\) | **CORRECT.** The two child exponential penalties multiply to \(e^{-A2^{-m}}\). Their prefactor is \(16\), whereas the required root prefactor is \(4\lambda\le16\). |
| 49–50 | Uniform lower bound and exponential-order conclusion | **CORRECT.** \(c(\lambda)=4e^{-A/2}>0\) is independent of the tree and its size. Caterpillars give the Catalan upper bound. Taking \(\lambda\uparrow4\) proves the limit. |
| 57–59 | Lemma P | **CORRECT.** Coordinatewise inequalities at arguments at least 2 pass through the nonnegative products and sums at the parent, for every parent argument at least 1. Iterating gives the root inequality. |
| 59–60 | Finite-coordinate dominance pruning | **CORRECT**, with the explicit argument bound given below. Infinite-coordinate comparison is unnecessary for a fixed target size. |

For the recursion’s attribution, I checked the actual formula in [Rosenberg (2007), Theorem 3.1, pp. 362–363](https://web.stanford.edu/group/rosenberglab/papers/Rosenberg2007-JCB.pdf): **both** child arguments are \(j+1\).

Two boundary details deserve explicit retention in a polished proof:

- At \(m=M\), the proof of (II) uses a child argument \(M+1\). The induction hypothesis already supplies (II) there through (I) for the smaller child tree.
- At \(m=M+1\), (I) starts with \(k=1\); its retained summands are \(j=M,M+1\). Neither endpoint is lost.

The telescoping identity used above follows directly from
\[
x_i=\lambda(x_{i-1}-x_{i-2})\qquad(i\ge2):
\qquad
\sum_{i=1}^{k+1}x_i
=1+\lambda x_k.
\]
This shortens lines 26–28.

The phrase “for every \(\lambda<4\)” in line 49 can simply be written “for every \(3\le\lambda<4\),” matching the theorem’s stated range. That range already suffices for the limit.

**Lemma P and the program.** If the target tree has at most \(K\) internal vertices, a subtree with \(s\) internal vertices has depth at most \(K-s\). Its argument can therefore never exceed
\[
i_{\max}=K-s+1.
\]
For a proper subtree, only arguments \(2,\ldots,i_{\max}\) can be read by its parent. Comparing vectors on this finite interval is sufficient.

I inspected `pareto.py`. Its stored vectors include more coordinates than this bound requires. It also records each size’s extremal \(B(1)\) **before** pruning on coordinates \(B(2),B(3),\ldots\). Thus discarding \(B(1)\) during subsequent subtree comparisons is legitimate. Equal vectors may be merged for finding an extremal value, but this does not preserve counts of minimizing shapes; line 61 appropriately avoids claiming uniqueness from the pruned computation.

**2. Independent exact computation**

**NUMERICAL — exact arithmetic, explicitly bounded range.** I wrote `check_weak.py` independently, without importing or copying the manuscript’s programs. Its output is `check_weak.out`, in the working folder.

The program generates unordered rooted shapes with zero, one, or two children. For an independent check of the counting interpretation, it also enumerates displacement assignments
\[
d(v)=\operatorname{depth}(v)-\operatorname{depth}(f(v)),
\]
whose defining constraints are
\[
0\le d(\mathrm{root})<m,
\qquad
0\le d(\mathrm{child})\le d(\mathrm{parent})+1.
\]
Direct Cartesian enumeration agreed with the counting vectors in all **96 cases** consisting of every shape with \(1\le n\le6\) internal vertices and arguments \(1\le m\le4\).

The final verification run took **8.052 seconds**, using one computation process.

For \(\lambda=3\), it obtained \(H=4\), \(x_H=9\), and \(M=108\), and checked all **8,861 shapes with at most 15 leaves**:

| Statement | Checked range | Result |
|---|---|---|
| (I) | Every shape, \(109\le m\le115\) | 62,027 exact comparisons passed |
| (II) | Every shape, \(1\le m\le115\) | 1,019,015 exact certificates passed |
| Caterpillar count | \(1\le n\le14\) internal vertices | Equal to \(\mathrm{Cat}(n)\) throughout |

The certificates for (II) require no floating-point exponential evaluation. For \(m\le M\), put
\[
p=2^{M+1-m}.
\]
Its right side is exactly
\[
3^n4^{1-p}.
\]
When \(p\ge n+1\), this is at most 1. Otherwise the program checks the equivalent integer inequality
\[
B_S(m)\,4^{p-1}\ge3^n.
\]
For \(m>M\), it verifies the stronger bound \(B_S(m)\ge4\cdot3^n\).

The independently obtained minima for **2 through 15 leaves** were
\[
1,2,4,10,25,65,169,481,1369,3922,11236,34132,103684,315560,
\]
with exactly one minimizing shape at each size. These agree with lines 54–55. I inspected the exhaustive-enumeration source and the supplied output, but **did not independently rerun the enumeration for 16–20 leaves or the pruned tables through 46 leaves**.

The broken controls detect failures:

- Replace \(M=108\) by \(M=3\), recomputing \(A=16\log4\). For the singleton, (I) at \(m=4\) falsely demands \(4\ge12\). Independently, (II) at \(m=5\) falsely demands
  \[
  5\ge12e^{-(\log4)/2}=6.
  \]
- Replace \(j+1\) by \(j\) in the recursion. The two-vertex chain at argument 1 then has computed count 1, while direct assignment enumeration gives 2.

I also checked (U) with exact fractions:

| \(\lambda\) | \(H\) | Verified \(k\)-range | First failure after replacing the right-side multiplier by \(\lambda+0.3\) |
|---|---:|---:|---:|
| \(3\) | 4 | \(1,\ldots,14\) | \(k=3\) |
| \(7/2\) | 7 | \(1,\ldots,17\) | \(k=2\) |
| \(19/5\) | 12 | \(1,\ldots,22\) | \(k=2\) |
| \(39/10\) | 18 | \(1,\ldots,28\) | \(k=2\) |

**PROVED endpoint observation.** At \(\lambda=4\),
\[
x_k=k2^{k-1}\qquad(k\ge1),
\]
so \(H\) never exists. This strengthens the manuscript’s finite endpoint check.

**3. A shorter proof eliminating (II)**

**PROVED.** Retain the auxiliary sequence and \(H\) from Step 1, but remove the factor 4. Define
\[
\psi(k)=x_{\min(k,H)},\qquad
L=\lceil\lambda x_H\rceil.
\]
Then \(\psi\ge1\), \(\psi\le x_H\), and
\[
\sum_{i=1}^{k+1}\psi(i)\ge\lambda\psi(k)
\qquad(k\ge1).
\tag{*}
\]

First prove only the following estimate:
\[
B_S(m)\ge\lambda^{|S|}\psi(m-L)
\qquad(m>L).
\tag{H}
\]

For a singleton, \(B_S(m)=m>L\ge\lambda x_H\), which proves (H). For a nonsingleton tree with \(r\in\{1,2\}\) children, apply induction to those children and retain the summands \(j=L,\ldots,m\). Writing \(k=m-L\), recursion (1) gives
\[
\begin{aligned}
B_S(m)
&\ge
\lambda^{|S|-1}
\sum_{i=1}^{k+1}\psi(i)^r\\
&\ge
\lambda^{|S|-1}
\sum_{i=1}^{k+1}\psi(i)
\ge
\lambda^{|S|}\psi(k).
\end{aligned}
\]
Here \(\psi\ge1\) handles both possible values of \(r\). This proves (H).

Now let \(T\) have \(N\) vertices, with its root at depth zero. Let \(Q\) contain the vertices at depths strictly less than \(L\), and write \(q=|Q|\). Because every vertex has at most two children,
\[
q\le2^L-1.
\]
The remaining vertices form disjoint rooted subtrees \(S_1,\ldots,S_t\), rooted at depth \(L\).

Construct histories as follows. Map every vertex of \(Q\) to the original root. In each \(S_i\), choose any history counted by \(B_{S_i}(L+1)\). These are valid independent choices: the subtree root has itself and its \(L\) original ancestors available, and the fixed images above it impose no further restriction.

Consequently, using (H) and \(\psi(1)=1\),
\[
\begin{aligned}
h(T)
&\ge\prod_{i=1}^{t}B_{S_i}(L+1)\\
&\ge\prod_{i=1}^{t}\lambda^{|S_i|}
=\lambda^{N-q}
\ge\lambda^{N-(2^L-1)}.
\end{aligned}
\]
The empty product covers trees having no vertex at depth \(L\).

Thus one may take
\[
\boxed{c(\lambda)=\lambda^{-(2^L-1)},
\qquad L=\lceil\lambda x_H\rceil.}
\]
The caterpillar upper bound completes the exponential-order conclusion exactly as in Step 3. **No simultaneous induction and no exponential profile are needed.**

For \(\lambda=3\), this uses \(L=27\). The program additionally verified (H) on all 8,861 shapes for \(28\le m\le34\), and verified the depth-cut product inequality for cut depths 1–4 on every enumerated shape. These finite checks support, but are not needed for, the proof.

**4. Primary-source and novelty check**

Search date: **2026-12-24 JST**; the final clock reading was **09:32:25 JST**.

**Rosenberg (2007).** The relevant general estimates are Theorem 3.14 and Corollaries 3.15–3.16, p. 373. For a matching tree with \(m\) leaves, the stated universal lower bound is
\[
h(T)\ge2^{m-2}.
\]
Theorem 3.18 concerns the maximum/minimum ratio and uses a bicaterpillar to bound the minimum from above. These results do not establish the uniform lower exponential rate 4. [Primary paper](https://web.stanford.edu/group/rosenberglab/papers/Rosenberg2007-JCB.pdf)

**Than–Ruths–Innan–Nakhleh (2007).** I read Section 5.1, pp. 530–532, together with the following discussion and conclusion. Theorems 2 and 3 establish correctness and quadratic running time of their counting algorithm for valid coalescent scenarios. This section contains no uniform asymptotic lower bound over matching binary shapes. The paper’s other exponential-count discussion concerns HGT scenarios. [Primary paper](https://www.cs.rice.edu/~nakhleh/Papers/recombcg06-jcb.pdf)

**Disanto–Rosenberg (2015), arXiv:1503.03560.** Section 3.4, especially Corollary 2 and its proof, uses a bicaterpillar to obtain an **upper bound** on \(h^-_m\), while lodgepoles supply a lower bound on \(h^+_m\). The discussion does not turn this into a lower bound of rate 4 on \(h^-_m\). [Primary paper](https://arxiv.org/pdf/1503.03560)

**Caterpillar-like families.** Rosenberg (2013) treats fixed seed trees of up to eight taxa. Disanto–Rosenberg’s general result, published in 2016, states
\[
h_n(t)\sim\beta_t\,\mathrm{Cat}(n),
\qquad \beta_t>0,
\]
where \(n\) counts leaves appended above a fixed seed \(t\). Their Section 3.1 also gives \(h_n(t)\ge\mathrm{Cat}(n+1)\). Neither statement supplies the requested bound in the **total** tree size uniformly over varying seeds. In particular, the displayed lower bound has index \(n+1\), not \(n+|t|-1\). [Rosenberg (2013)](https://rosenberglab.stanford.edu/papers/Rosenberg2013-TCBB.pdf), [Disanto–Rosenberg, Proposition 4 and Corollary 1](https://arxiv.org/pdf/1503.05791)

**Disanto–Rosenberg (2019), compact histories.** Section 3.3 explicitly distinguishes shapes minimizing compact histories from shapes minimizing ordinary histories. The paper’s \(27/8=3.375\) lower rate concerns the **mean** number of ordinary histories, through comparison with compact histories. Its rate-4 statements concern caterpillar and bicaterpillar families. These do not imply the uniform minimum result. [Primary paper, especially pp. 165 and 185](https://web.stanford.edu/group/rosenberglab/papers/DisantoRosenberg2019-JMathBiol.pdf)

**Lattice paths and ballot-type formulas.** Himwich–Rosenberg’s Lemma 7 identifies matching caterpillar histories with diagonal-constrained lattice paths; subsequent results treat roadblocks for nonmatching caterpillar pairs. Alimpiev–Rosenberg (2021) treats caterpillar species trees paired with \(p\)-pseudocaterpillar gene trees. The Catalan-triangle and trapezoid formulas in these papers concern those restricted settings, rather than arbitrary matching binary shapes. A universal injection of all \(\mathrm{Cat}(N)\) paths into matching histories is already impossible for the balanced four-leaf tree: it has 4 histories, versus \(\mathrm{Cat}(3)=5\). [Himwich–Rosenberg](https://arxiv.org/pdf/1901.04465), [Alimpiev–Rosenberg](https://arxiv.org/pdf/2103.13464)

**Later lattice work.** Lappo–Rosenberg (2024), Theorem 3, identifies maximal chains in their ancestral-configuration lattice with **labeled histories**, meaning temporal orderings of coalescences. Those are different from the coalescent histories counted here: a caterpillar has one labeled history but a Catalan number of matching coalescent histories. This result does not supply the missing lower bound. [Primary paper](https://arxiv.org/pdf/2111.10456)

**Transfer systems (2026).** Fargo–Hazel–Platt, Section 5, gives the counting recurrence and examples; Appendix A, Theorem A.3, identifies matching histories with rank-bounded monotone maps and transfer systems. I inspected these sections in the primary PDF. They do not state a uniform minimum-rate theorem. The order-preserving-map formulation in lines 8–9 should therefore be attributed as existing background. [Primary paper](https://arxiv.org/pdf/2609.32009)

**Recent maximum result.** I read the Markdown source of Parker’s paper. Its principal theorems concern maximum counts and stability, and its transfer-system discussion uses the same rank formulation. I found no corresponding uniform lower bound for the minimum. [Primary source](https://github.com/Mind37/matching-coalescent-histories/blob/main/paper/matching-histories.md)

Additional searches included the exact phrases and combinations

- `"matching coalescent histories" "minimum"`
- `"coalescent histories" "lower bound" "4"`
- `"coalescent histories" "uniform lower bound"`
- `"coalescent histories" "ballot"`
- `"coalescent histories" "ballot numbers"`
- `"coalescent histories" "lattice paths" "lower bound"`

I also inspected the relevant entries in the Rosenberg laboratory bibliography, searched GitHub repositories for `coalescent histories`, searched `the-omega-institute/trureturing` issues for the exact phrase `"coalescent histories"`, and searched all-state pull requests in `lefttosolve-bio/left-to-solve-biology` for `coalescent`. The latter two searches returned no matches. These were bounded searches, not an exhaustive examination of every citing paper or repository.

Some PMC pages returned a CAPTCHA; the relevant public author PDFs were obtained instead. The direct OEIS sequence-search endpoint was unavailable, so I do **not** treat the OEIS search as establishing absence.

The supported publication wording is:

> The previously stated general lower bound is \(2^{m-2}\). We prove a lower bound with exponential rate 4 uniformly over matching binary tree shapes. We found no earlier statement of this uniform result in the sources examined.

The exact minimizing shapes, their uniqueness beyond the computed range, and the sharper \(N^{3/5}\)-scale assertions mentioned in line 4 remain outside this theorem and this referee verdict.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about an earlier note (`WEAK.md`, not included), written before the text of [AMR-2026-025](../papers/min-coalescent-histories/paper.md). The result is Theorem 1 of the paper, which prints the shorter proof given in this report. The programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `2754dc1afe57714334102f536a0721511a21f0ae4de8e00bd09992baacd2fa25`.
