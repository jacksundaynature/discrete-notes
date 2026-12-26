# ANS-769 — Cyclic sieving for standard labelings of every rooted tree

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is not a review. It is a research report, written before the text of [AMR-2026-104](../papers/cyclic-sieving-packed-tree-labelings/paper.md). Its Section 3 contains Theorem 1 there with its proof; the other sections are about other questions. The programs of the report are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `f9fe895b5a5f8bde55f67dbd10e209b9df47573999ca5df0f63aa4f68c0aca96`.

**PROVED.** A recursive product of Gaussian multinomials gives a cyclic-sieving polynomial for promotion on the standard labelings of every finite rooted tree. The construction answers the standard-labeling question in §6.2 of Kimble–Sagan–St. Dizier, *K-promotion on m-packed labelings of posets*, arXiv:2508.09305.

**COMPUTED.** Two separate exact implementations verify the construction for every rooted-tree isomorphism type with at most nine vertices: 486 tree types and 349,307 standard labelings.

No novelty is claimed. DataCite and native arXiv search were inaccessible; the searches below therefore do not establish priority. The result concerns bijective standard labelings, not the separate question about arbitrary \(m\)-packed labelings.

## 1. Eight candidates and their screening outcomes

### C1. Shellable atomic lattices without CL-shellings

> “Do there exist finite atomic lattices that are shellable but not CL-shellable?”

**Source and location:** Roni Varshavsky, *Linear quotients, linear resolutions and the lcm-lattice*, arXiv:2507.23520v1, §5, Question 5.2. [Source](https://arxiv.org/html/2507.23520v1#S5).

**Exact scope.** Seek a finite lattice \(L\), every element of which is a join of atoms, whose proper-part order complex is shellable but which admits no recursive atom ordering. Such an ordering recursively orders the atoms of each \([a_j,\hat1]\), placing those covering earlier atoms first, and requires: whenever \(i<j\) and \(y\ge a_i,a_j\), there are \(k<j\) and \(z\) with \(a_j\lessdot z\le y\) and \(a_k<z\).

**Use and insufficient answers.** An answer would separate topological shellability from lexicographic shellability for lcm-lattices. A nonlattice example, or a shellable lattice lacking only an EL-labeling, would be insufficient.

**Outcome:** Attacked computationally; no counterexample found in the tested families. No later resolution was found in the returned search results.

### C2. UMEL-shellability and total nonnegativity under duality

> “If \(\mathrm{P}\) is a UMEL-shellable poset, is \(\mathrm{P}^{\ast}\) a TN-poset?”

**Source and location:** Basile Coron, Luis Ferroni and Shiyue Li, *Chow polynomials of rank-uniform labeled posets*, arXiv:2511.13819v2, §8.2, first implication of Question 8.9. [Source](https://arxiv.org/html/2511.13819v2#S8.SS2).

**Exact scope.** Quantification is over finite bounded graded posets. An EL-labeling has a unique weakly increasing, lexicographically first saturated chain in every interval. Number the distinct outgoing labels increasingly. Let \(\omega_s(i)\) count covers carrying label \(i\), and let \(d_s(t)\) count distinct labels above \(t\) strictly below \(\lambda(s,t)\). UMEL requires \(\omega_s(i)\) and \(d_s(t)\) to depend only on source rank and local label index, with the latter weakly increasing in that index. A TN-poset is lower rank-uniform with all minors of its lower Whitney matrix nonnegative.

**Use and insufficient answers.** This would give a combinatorial criterion for total nonnegativity. Checking a few minors or only matroid lattices would not settle the stated implication.

**Outcome:** Dropped. The Omega Institute’s trureturing repository reports a proof of the general forward implication. That proof was not independently audited here. [Reported resolution](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Poset/UMEL/DualWhitneyTotalNonnegativity.html).

### C3. Order-polynomial positivity for shifted skew shapes

> “The order polynomial of shifted skew shapes \(\lambda/\mu\) has nonnegative coefficients, i.e., \(|\lambda/\mu|!\cdot\Omega(Q_{\lambda/\mu};t)\in\mathbb Z_{\ge0}[t]\).”

**Source and location:** Luis Ferroni, Alejandro H. Morales and Greta Panova, *Skew shapes, Ehrhart positivity and beyond*, arXiv:2503.16403v3, §7.3, Conjecture 7.10, printed p.20. [Source](https://arxiv.org/pdf/2503.16403v3#page=20).

**Exact scope.** For every pair of strict partitions defining a shifted skew diagram, \(Q_{\lambda/\mu}\) is its cell poset, with row and column comparisons. Its order polynomial counts weakly order-preserving maps to \(\{1,\ldots,t\}\).

**Use and insufficient answers.** Positivity would supply further Ehrhart-positive order polytopes. Straight shifted shapes, bounded-size verification, or positivity only after replacing \(t\) by \(t+1\) would be insufficient.

**Outcome:** Dropped. Tomás Correia reports a proof covering all shifted skew shapes, dated 17 December 2026. This report was not independently audited here. [Reported resolution](https://www.tomdco.com/research/width2-shifted-cylindric-order-positivity).

### C4. Ehrhart nonnegativity for polygon face-lattice order polytopes

> “Is \(\mathcal{O}(\mathcal{L}(P_n))\) Ehrhart-nonnegative for every natural number \(n\geq3\)?”

**Source and location:** Teemu Lundström and Leonardo Saud Maia Leite, *Order polytopes of crown posets*, arXiv:2504.05123v5, §6, Question 6.5. [Source](https://arxiv.org/html/2504.05123#S6).

**Exact scope.** \(P_n\) is a convex \(n\)-gon; \(\mathcal L(P_n)\) includes both the empty and whole faces. For a poset \(P\),
\[
\mathcal O(P)=\{x\in[0,1]^P:x_u\le x_v\text{ whenever }u\le_Pv\}.
\]
The question asks whether every coefficient of its ordinary lattice-point-counting polynomial is nonnegative, for every \(n\ge3\).

**Use and insufficient answers.** This concerns positivity for polytopes built from face lattices. Positivity for the vertex–edge crown alone, or negativity of the unshifted order polynomial, would not answer it.

**Outcome:** Dropped. trureturing reports a 13-gon counterexample with linear Ehrhart coefficient
\[
-\frac{298495711}{35302608}.
\]
It was not recomputed here. [Reported resolution](https://the-omega-institute.github.io/trureturing-mdbook/Problems/crown-order-polytope-ehrhart-nonnegativity.html).

### C5. Complements of maximal sublattices in semidistributive lattices

> “The complements of maximal sublattices of (finite) SD lattices are also intervals.”

**Source and location:** K. Adaricheva, A. Mata, S. Silberger and A. Zamojska-Dzienio, *Conjecture on Maximal Sublattices of Finite Semidistributive Lattices and Beyond*, arXiv:2507.22682v3, §1.1, Hypothesis 1, printed p.2. [Source](https://arxiv.org/pdf/2507.22682v3#page=2).

**Exact scope.** A finite lattice is semidistributive when
\[
x\vee y=x\vee z\Longrightarrow x\vee(y\wedge z)=x\vee y
\]
and its dual both hold. For every maximal proper sublattice \(M<L\), the assertion demands \(a\le b\) with \(L\setminus M=[a,b]\).

**Use and insufficient answers.** This would describe how maximal sublattices sit inside finite semidistributive lattices. A counterexample satisfying only one semidistributive law would be insufficient.

**Outcome:** Dropped. GitHub user `nijv` submitted a 26-element counterexample in Left to Solve PR #62035; an independent review by `ricakristian11` reports checking its tables, maximality and noninterval complement. Neither computation was repeated here. [Submission](https://github.com/lefttosolve2/open-math-agents/pull/62035), [independent review](https://github.com/lefttosolve2/open-math-agents/issues/144536).

### C6. A cyclic-sieving \(q\)-analogue for standard tree labelings

> “Is there another \(q\)-analogue of (10) which will yield a CSP for all standard labelings of trees?”

**Source and location:** Jamie Kimble, Bruce E. Sagan and Avery St. Dizier, *K-promotion on m-packed labelings of posets*, arXiv:2508.09305v5, §6.2, printed p.21. [Source](https://arxiv.org/pdf/2508.09305v5#page=21).

**Exact scope.** For every fixed finite rooted tree, ordered upward from its minimum root, consider all increasing bijective labelings and their actual promotion action. Seek a nonnegative integer polynomial specializing at \(q=1\) to the tree hook-length count and evaluating at roots of unity to the corresponding fixed-point counts.

**Use and insufficient answers.** Such a formula determines the promotion orbit distribution. Special tree families, numerical root evaluations, or a polynomial defined by first enumerating the desired orbits would be too weak for this hunt.

**Outcome: PROVED.** The structural recursive product in §3 answers this question.

### C7. Bounded relative dimension of interval orders

> “Is the relative dimension bounded for the family of all interval orders?”

**Source and location:** Dominik Dürrschnabel, Jędrzej Hodor, Piotr Micek, Gerd Stumme and William T. Trotter, *Relative Dimension of Posets*, arXiv:2609.05166v1, §4, Question 1, printed p.9. [Source](https://arxiv.org/pdf/2609.05166v1#page=9).

**Exact scope.** An interval order represents elements by intervals, with \(x<y\) exactly when \(x\)’s right endpoint precedes \(y\)’s left endpoint. A local realizer consists of partial linear extensions covering every comparable pair and realizing both orders of every incomparable pair. Relative dimension minimizes
\[
\frac{\sum_{L\in\mathcal R}|L|}{|P|}.
\]
The question is whether one absolute constant bounds this minimum for every finite interval order.

**Use and insufficient answers.** This measures average representation cost. The source’s bound for canonical interval orders is insufficient because relative dimension is not monotone under taking subposets.

**Outcome:** Not selected for attack. No resolution was found in the returned results.

### C8. Whether free-arrangement numerical data determine chain polynomials

> “In particular, can one determine \(\chi^k\) from the polynomial degrees of the generators or the betti numbers of the Jacobian ideal?”

**Source and location:** Gary Lazzaro, Max Wakefield and Jason Weiss, *Chain characteristic polynomials of matroids*, arXiv:2508.04789v1, §4.4, Problem 4.4, printed p.16. [Source](https://arxiv.org/pdf/2508.04789v1#page=16).

**Exact scope.** For a rank-\(r\) matroid,
\[
\chi_M^k(t_1,\ldots,t_k)=
\sum_{A_1\subseteq\cdots\subseteq A_k\subseteq E}
\prod_{i=1}^k(-1)^{|A_i|}t_i^{\,r-r(A_i)}.
\]
For a free arrangement, the input data are its homogeneous logarithmic-derivation basis degrees or the graded Betti numbers of its Jacobian ideal. The determination question concerns all free arrangements and \(k>1\).

**Use and insufficient answers.** A positive answer would extend numerical consequences of Terao factorization. Matching ordinary characteristic polynomials without matching the proposed input data would be insufficient.

**Outcome:** Dropped. Jaime Nistal’s Conjecture Lab reports two free arrangements with equal exponents and graded Jacobian Betti data but different second chain polynomials. The report was not independently audited here. [Reported resolution](https://conjectures.nist.al/results/lww-free-arrangements-determination/).

## 2. Prior-work search and access limitations

The searches were conducted on **26 December 2026 JST**; the final recorded audit time was **11:11:12 JST**, read using `TZ=Asia/Tokyo date`.

For each candidate, topic-word web searches, arXiv-restricted searches and native GitHub issue searches were executed. Native arXiv search and the requested DataCite endpoint were attempted separately for every candidate:

| Candidate | DataCite topic query, with `sort=-created` | Native arXiv search | DataCite |
|---|---|---|---|
| C1 | `"shellable" "atomic" "CL-shellable"` | Inaccessible | Inaccessible |
| C2 | `"rank-uniform" "UMEL" "dual"` | Inaccessible | Inaccessible |
| C3 | `"shifted skew" "order polynomial"` | Inaccessible | Inaccessible |
| C4 | `"crown" "Ehrhart" "nonnegativity"` | Inaccessible | Inaccessible |
| C5 | `"semidistributive" "maximal sublattices"` | Inaccessible | Inaccessible |
| C6 | `"promotion" "trees" "sieving"` | Inaccessible | Inaccessible |
| C7 | `"relative dimension" "interval orders"` | Inaccessible | Inaccessible |
| C8 | `"chain characteristic" "free"` | Inaccessible | Inaccessible |

The DataCite request form was
`https://api.datacite.org/dois?query=…&sort=-created`.
These failures are not negative search results.

For C6, additional searches included:

- `"cyclic sieving" "rooted forests"` and `"cyclic sieving" "linear extensions" "trees"`;
- `"promotion" "trees" "q-multinomial"` and `"K-promotion" "q-analogue"`;
- `"K-promotion" "sieving" site:zenodo.org`;
- `site:oeis.org "rooted trees" "promotion"`;
- GitHub code search for `2508.09305` in `the-omega-institute/trureturing`;
- GitHub pull-request search for that identifier in `lefttosolve2/open-math-agents`.

No general polynomial answering C6 was found in those returned results. The search did locate Abuzzahab–Meyer’s 2005 REU report, which studies tree/forest promotion and the ordinary \(q\)-hook candidate. Its inspected conclusions concern special orbit structures and restricted cyclic-sieving statements. [Earlier report](https://www-users.cse.umn.edu/~reiner/REU/ForestsReport.pdf).

Bousquet-Mélou–Krattenthaler’s arXiv:2512.18656 concerns rerooting trees and tree-rooted maps, a different action from promotion on labelings of one fixed tree. [Paper](https://arxiv.org/abs/2512.18656).

Thus the result below is presented as a complete mathematical construction, **without a priority claim**.

## 3. PROVED: the recursive polynomial

### Definitions and statement

Let \(T\) be a finite nonempty rooted tree, with its root minimal. Write \(\mathcal E(T)\) for its increasing bijective labelings by \(\{1,\ldots,|T|\}\).

Vertices are fixed: even isomorphic child branches remain distinct subsets of \(T\). We do not quotient labelings by tree automorphisms.

Promotion \(\partial_T\) removes label \(1\), repeatedly slides the smallest child label into the vacancy, assigns \(|T|+1\) at the terminal leaf, and subtracts \(1\) from every label.

For positive integers summing to \(N\), write
\[
\begin{bmatrix}N\\n_1,\ldots,n_r\end{bmatrix}_q
=\frac{[N]_q!}{\prod_i[n_i]_q!},
\qquad [m]_q=1+q+\cdots+q^{m-1}.
\]

Define \(d_T\) and \(F_T(q)\) recursively.

- For a single vertex, put \(d_T=1\), \(F_T(q)=1\).
- If the root has one child subtree \(U\), put
  \[
  d_T=d_U,\qquad F_T(q)=F_U(q).
  \]
- If the root has child subtrees \(T_1,\ldots,T_r\), \(r\ge2\), put
  \[
  n_i=|T_i|,\quad N=\sum_i n_i=|T|-1,\quad d_i=d_{T_i},
  \]
  \[
  L=\operatorname{lcm}_i\frac{d_i}{\gcd(d_i,n_i)},
  \qquad
  a_i=\frac{Ln_i}{d_i},
  \qquad
  d_T=NL,
  \tag{1}
  \]
  and
  \[
  \boxed{
  F_T(q)=
  \begin{bmatrix}N\\n_1,\ldots,n_r\end{bmatrix}_{q^L}
  \prod_{i=1}^r F_{T_i}(q^{a_i}).
  }
  \tag{2}
  \]

The divisibility defining \(L\) ensures that every \(a_i\) is a positive integer.

**Theorem.** For every such \(T\):

1. \(d_T\) is the actual order of \(\partial_T\);
2. \(F_T(q)\in\mathbb Z_{\ge0}[q]\);
3. if \(h_v\) is the number of vertices in the subtree rooted at \(v\), then
   \[
   F_T(1)=|\mathcal E(T)|=\frac{|T|!}{\prod_{v\in T}h_v};
   \tag{3}
   \]
4. for every integer \(p\ge0\),
   \[
   F_T\!\left(e^{2\pi ip/d_T}\right)
   =|\operatorname{Fix}(\partial_T^p)|.
   \tag{4}
   \]

Consequently, (2) is a cyclic-sieving \(q\)-analogue of the tree hook-length formula, defined entirely from the tree’s recursive decomposition.

### Proof

We prove the assertions simultaneously by induction on \(|T|\).

#### A. Promotion as a decorated shuffle

Remove the root. A labeling of \(T\) determines:

- a word \(w=w_1\cdots w_N\), recording which child subtree contains each vertex in increasing label order after the root;
- a standardized labeling \(x_i\in\mathcal E(T_i)\) for each child subtree.

The word contains \(n_i\) copies of letter \(i\). Conversely, these data determine the original labeling uniquely.

Under this encoding, promotion acts by
\[
(w;x_1,\ldots,x_r)\longmapsto
(w_2\cdots w_Nw_1;\,
x_1,\ldots,\partial_{T_{w_1}}x_{w_1},\ldots,x_r).
\tag{5}
\]

To verify this directly, the root initially has label \(1\), and label \(2\) lies in subtree \(i=w_1\). The sliding path enters and stays in that subtree.

If its original label set is \(S_i\), its final label set is
\[
\{s-1:s\in S_i\setminus\{2\}\}\cup\{|T|\}.
\]
Every other subtree \(j\) receives \(\{s-1:s\in S_j\}\). This proves the word rotation in (5). Comparisons within subtree \(i\) are preserved by standardization, so its standardized update is precisely \(\partial_{T_i}\). All other standardized labelings stay unchanged.

For a unary root, this proves that deleting the root conjugates promotion to promotion on its only child subtree.

#### B. The actual order

Assume \(r\ge2\). After \(N\) applications of (5), the word returns and subtree \(i\) has been promoted \(n_i\) times. Hence
\[
\partial_T^N
=\mathrm{id}\times\prod_i\partial_{T_i}^{\,n_i}
\]
in the shuffle coordinates.

By induction, its order is
\[
\operatorname{lcm}_i
\operatorname{ord}(\partial_{T_i}^{\,n_i})
=
\operatorname{lcm}_i\frac{d_i}{\gcd(d_i,n_i)}
=L.
\tag{6}
\]

The word
\[
1^{n_1}2^{n_2}\cdots r^{n_r}
\]
has rotation period exactly \(N\): its cyclic transition from \(r\) to \(1\) occurs exactly once. Therefore \(N\) divides the order of \(\partial_T\). Together with (6), this gives
\[
\operatorname{ord}(\partial_T)=NL=d_T.
\]

The leaf and unary cases follow immediately.

#### C. Fixed points of a power

Fix \(p\ge0\), and put
\[
g=\gcd(N,p),\qquad \ell=N/g.
\]

A word is fixed by rotation through \(p\) positions exactly when it consists of \(\ell\) repetitions of a block of length \(g\). Therefore such words exist exactly when \(\ell\mid n_i\) for every \(i\), and their number is
\[
\frac{g!}{\prod_i(n_i/\ell)!}.
\tag{7}
\]

For any such fixed word, its first \(p\) letters in the infinite periodic extension contain exactly
\[
k_i=\frac{pn_i}{N}
\]
copies of \(i\). Indeed, \(p\) is a multiple of \(g\), and each length-\(g\) block contains \(n_i/\ell\) copies.

Writing \(f_T(p)=|\operatorname{Fix}(\partial_T^p)|\), equation (5) consequently gives
\[
f_T(p)=
\begin{cases}
0,&\text{if some }\ell\nmid n_i,\\[4pt]
\displaystyle
\frac{g!}{\prod_i(n_i/\ell)!}
\prod_i f_{T_i}\!\left(\frac{pn_i}{N}\right),
&\text{otherwise}.
\end{cases}
\tag{8}
\]

This includes \(p=0\), with \(g=N\) and \(\ell=1\).

#### D. Gaussian multinomials at roots of unity

Let \(\xi\) have order \(\ell\), where \(\ell\mid N\). Then
\[
\begin{bmatrix}N\\n_1,\ldots,n_r\end{bmatrix}_{\xi}
=
\begin{cases}
0,&\text{if some }\ell\nmid n_i,\\[4pt]
\displaystyle
\frac{(N/\ell)!}{\prod_i(n_i/\ell)!},
&\text{otherwise}.
\end{cases}
\tag{9}
\]

For completeness, use
\[
\begin{bmatrix}N\\n_1,\ldots,n_r\end{bmatrix}_{q}
=
\frac{\prod_{j=1}^{N}(1-q^j)}
{\prod_i\prod_{j=1}^{n_i}(1-q^j)}.
\]
The excess order of vanishing at \(\xi\) is
\[
\frac N\ell-\sum_i\left\lfloor\frac{n_i}{\ell}\right\rfloor
=
\frac1\ell\sum_i(n_i\bmod\ell).
\]
It is positive unless every remainder vanishes, proving the zero case.

When all remainders vanish, the nonzero residue factors cancel in blocks of length \(\ell\). The factors with indices divisible by \(\ell\), after taking limits, give the factorial ratio in (9). Evaluation at \(1\) gives the same conclusion for \(\ell=1\).

#### E. Cyclic sieving

Let
\[
\zeta=e^{2\pi i/(NL)}.
\]
The root \(\zeta^{pL}\) has order \(\ell=N/\gcd(N,p)\).

If some \(\ell\nmid n_i\), the Gaussian factor of (2) vanishes by (9), agreeing with (8).

Otherwise every \(k_i=pn_i/N\) is an integer, and
\[
(\zeta^p)^{a_i}
=
\exp\!\left(\frac{2\pi ip}{NL}\frac{Ln_i}{d_i}\right)
=
\exp\!\left(\frac{2\pi i k_i}{d_i}\right).
\]
The induction hypothesis evaluates the \(i\)-th subtree factor as \(f_{T_i}(k_i)\). Equation (9) evaluates the Gaussian factor as (7). Thus (2) equals (8), proving (4).

Again, leaves and unary roots are immediate.

#### F. Nonnegative coefficients and the hook specialization

Gaussian multinomials enumerate multiset words by inversion number. Thus (2), using products and substitutions by positive integral powers, lies in \(\mathbb Z_{\ge0}[q]\).

At \(q=1\),
\[
F_T(1)=\frac{N!}{\prod_i n_i!}\prod_iF_{T_i}(1).
\]
Induction gives
\[
F_T(1)
=
\frac{N!}{\prod_{v\ne\mathrm{root}}h_v}
=
\frac{|T|!}{\prod_{v\in T}h_v},
\]
since the root hook length is \(|T|\). This also counts labelings directly through the shuffle encoding.

All assertions follow. \(\square\)

### A statistic realizing the polynomial

The construction also provides an explicit statistic. Choose an order on the child branches and recursively define
\[
\operatorname{stat}_T(w;x_1,\ldots,x_r)
=
L\,\operatorname{inv}(w)
+\sum_i a_i\operatorname{stat}_{T_i}(x_i),
\tag{10}
\]
with value zero at a leaf and inheritance through unary roots. Then
\[
F_T(q)=\sum_{x\in\mathcal E(T)}q^{\operatorname{stat}_T(x)}.
\]

Its distribution is independent of the chosen ordering of child branches, because the Gaussian multinomial is symmetric in the child sizes.

This construction uses subtree sizes and recursively computed orders. It requires no promotion orbit enumeration.

### Example: the six-vertex comb

Take a root with child subtrees of sizes \(1\) and \(4\); the four-vertex subtree has child subtrees of sizes \(1\) and \(2\). Formula (2) gives
\[
d_T=15,\qquad
F_T(q)=[5]_{q^3}[3]_{q^4}.
\]
In particular,
\[
F_T(q)\equiv1+q+\cdots+q^{14}\pmod{q^{15}-1},
\]
consistent with one orbit of length \(15\).

## 4. COMPUTED: exhaustive small-case verification

The construction was tested before the proof was written, using two separate implementations.

| Vertices | Rooted-tree types | Standard labelings | Promotion orbits |
|---:|---:|---:|---:|
| 1 | 1 | 1 | 1 |
| 2 | 1 | 1 | 1 |
| 3 | 2 | 3 | 2 |
| 4 | 4 | 12 | 5 |
| 5 | 9 | 66 | 18 |
| 6 | 20 | 426 | 78 |
| 7 | 48 | 3,392 | 446 |
| 8 | 115 | 30,412 | 2,898 |
| 9 | 286 | 314,994 | 22,564 |
| **Total** | **486** | **349,307** | **26,013** |

**Checker A — `verify_tree_csp_a.py`.** Recursively generates unlabeled rooted trees, enumerates all standard labelings, implements sliding promotion directly, and builds Gaussian factors by dynamic programming.

**Checker B — `verify_tree_csp_b.py`.** Enumerates all 46,234 increasing parent vectors through nine vertices, implements promotion by successive adjacent incomparable swaps, and constructs polynomials independently by exact multiplication and division of geometric factors.

For a fixed tree \(T\), increasing parent vectors of its shape correspond to \(\mathcal E(T)/\operatorname{Aut}(T)\). The automorphism action on bijective labelings is free and commutes with promotion. Weighting each representative’s period by \(|\operatorname{Aut}(T)|\) therefore recovers the full period distribution used by Checker B.

Both checkers verify the actual promotion order and the exact polynomial congruence
\[
F_T(q)\equiv
\sum_{\text{orbits }O}
\sum_{j=0}^{|O|-1}q^{\,j d_T/|O|}
\pmod{q^{d_T}-1}.
\tag{11}
\]
This tests all \(d_T\)-th-root evaluations simultaneously, without floating-point arithmetic.

Reproduction commands, from the working folder:

```sh
python3 verify_tree_csp_a.py 9
python3 verify_tree_csp_b.py 9
```

Both completed with exit status \(0\). Results are saved in `tree_csp_a_results.json` and `tree_csp_b_results.json`. A separate proof/code review found no important mathematical gap; its clarification of the label-set argument is incorporated above.

All computations were sequential and single-threaded. OS resource accounting with `/usr/bin/time -l` encountered a denied `sysctl` operation and was abandoned; peak RSS was therefore not measured.

## 5. Other attack and remaining boundaries

**C1 — failed counterexample search.** I tested face lattices obtained by adjoining a greatest element to the face posets of shellable pure two-dimensional simplicial complexes. The exact recursive-atom-ordering search covered all **821 shellable nonempty triangle subfamilies on a fixed five-element ground set**, plus **400 generated shellable examples on each available ground set of sizes six, seven and eight**. The generated examples may repeat and need not use every available vertex. Every tested lattice admitted a recursive atom ordering. This only rules out these tested constructions; it does not answer C1. The program and output are `search_shellable_atomic.py` and `shellable_atomic_results.json`.

**C7 — not selected after scoping.** The tempting shortcut was to transfer the canonical interval-order bound to arbitrary induced suborders. Relative dimension lacks the required monotonicity, so that argument fails. No replacement proof or counterexample is claimed.

**C2–C5 and C8 — excluded before attack.** The cited prior resolution reports made them unsuitable as untouched targets. Their proofs were not independently validated here. The bounded searches and access failures are recorded in `search_log.json`.

**CONJECTURED:** No conjectural assumption is used in the theorem of §3.
