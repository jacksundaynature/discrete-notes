**ANS-838 — Referee report on cyclic sieving for packed tree labelings**

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the first draft of [AMR-2026-104](../papers/cyclic-sieving-packed-tree-labelings/paper.md). Afterwards Theorem 3 was restricted to nonempty forests, as the report asks. Theorem 7, on more general posets, and the program `posets.py` were added after the report. The statement of Theorem 7 and a proof are in the report, but the text of the proof in the paper and the program were not reviewed. The abstract and the statements on literature, computations, provenance and review were also changed. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `d86db600da75f10f784a2daa0fead1f3289b7669f0c2491a10f03ecb0f48a746`.

**Overall verdict:** Lemmas 5 and 6 and the substantive assertions of Theorems 2 and 3 are **CORRECT** for nonempty rooted forests. The proofs give the exact order of promotion, not merely an exponent annihilating it. The claimed correction to Table 1 is also **CORRECT**.

Theorem 3 needs an explicit convention excluding or separately treating the empty forest. The literature audit remains incomplete because DataCite access failed. I also found an additional multiplicity error in the cited source’s Proposition 2.6; the present paper’s proof does not depend on that erroneous formula.

No novelty claim is made in this report.

**Scope, version, and independence**

All line references below refer to the supplied `paper.md`, whose SHA-256 is

```text
5ded411e3ef12aae42d370780d33adb972b17977173a44f00b3fff2d5c8563f4
```

The package-level `SHA256SUMS` has SHA-256

```text
d0670cbe7b3ffc735d97f203435ce57d987ae7b03eeb06578c6a76f4de025f30
```

Thus the package matches the identifier in the request.

The independent programs were written without reading or importing the authors’ code. Promotion was implemented directly from its simultaneous cover-switching definition. However, the initial paper read included its printed proofs, so this was **not** a blind first-pass proof review. The arguments below state the mathematical checks explicitly.

**PROVED** denotes an argument given below; **COMPUTED** denotes an exact finite verification with its range stated. No conjectural assertion is needed for the main verdicts.

| Item and lines | Verdict | Basis |
|---|---|---|
| Lemma 4, lines 72–74 | **CORRECT** | Root-of-unity multinomial evaluation |
| Lemma 5: integral substitutions and annihilating exponent, lines 82–84 | **CORRECT** | **PROVED** |
| Lemma 5: exact order under the primitive-word hypothesis, line 84 | **CORRECT** | **PROVED** |
| Lemma 5: fixed-point calculation, line 86 | **CORRECT** | **PROVED** |
| Encoding and feasibility, line 90 | **CORRECT** | **PROVED** |
| Lemma 6(a), lines 92–94 | **CORRECT** | **PROVED**; valid for arbitrary disjoint posets |
| Lemma 6(b), lines 92–96 | **CORRECT** | **PROVED**; valid after adjoining a minimum to any nonempty finite poset |
| Theorem 2: full-support sector, lines 51 and 98 | **CORRECT** | Product action and rescaled product polynomial |
| Theorem 2: partial-support sector and its exact order, lines 52 and 98 | **CORRECT** | Lemma 5 plus a primitive support word |
| Theorem 2: assembly of sectors, lines 57 and 100 | **CORRECT** | Least common multiple and rescaled sum |
| Theorem 2: positivity and statistic, lines 60, 100, 108–114 | **CORRECT** | **PROVED** by the recursion |
| Theorem 3, lines 66 and 104 | **CORRECT** for nonempty forests; boundary clarification needed | **PROVED** below |
| Table correction, line 122 | **CORRECT** | **COMPUTED** independently |
| Discussion of naturalness, line 27 | **CORRECT** and appropriately qualified | Structural construction distinguished from existential CSP |
| Usual-polynomial counts, line 116 | **CORRECT** in the stated range | **COMPUTED** independently through nine tree vertices |
| Historical search account, line 136 | **GAP in independent verification** | DataCite retrieval failed; absence claims cannot be certified |

**Lemma 5: complete check — PROVED**

Write \(o\) for the order of \(\Phi\).

First,
\[
\Phi^M=1_W\times\prod_i\varphi_i^{m_i}.
\]
Every position has passed through the front once, so decoration \(i\) has advanced exactly \(m_i\) times. Because \(W\) and all \(X_i\) are nonempty, the order of this product permutation is
\[
L=\operatorname{lcm}_i\frac{d_i}{\gcd(d_i,m_i)}.
\]
Consequently \(\Phi^{ML}=1\).

The substitution exponents are integers: writing \(g_i=\gcd(d_i,m_i)\), divisibility of \(L\) by \(d_i/g_i\) gives
\[
\frac{Lm_i}{d_i}
=\frac{L}{d_i/g_i}\frac{m_i}{g_i}\in\mathbb Z_{>0}.
\]

If a word has rotation period exactly \(M\), then \(\Phi^o=1\) forces \(M\mid o\). Therefore
\[
\operatorname{ord}(\Phi^M)
=\frac{o}{\gcd(o,M)}
=\frac{o}{M}.
\]
The left side is \(L\), proving \(o=ML\). This argument concerns the order of the whole permutation and does not assume that one decoration tuple realizes every component order simultaneously.

For the sieving assertion, fix \(p\ge0\) and put
\[
g=\gcd(M,p),\qquad \ell=M/g.
\]
A word fixed by rotation through \(p\) positions is a length-\(g\) block repeated \(\ell\) times. For a letter-count family \(c=(c_A)\), its number is
\[
\begin{cases}
g!/\prod_A(c_A/\ell)!,&\ell\mid c_A\text{ for every }A,\\
0,&\text{otherwise}.
\end{cases}
\]
Lemma 4 identifies the sum of these numbers with
\[
P(e^{2\pi ip/M}).
\]

When fixed words exist, each \(m_i\) is divisible by \(\ell\). During the first \(p\) positions of such a periodic word, decoration \(i\) advances
\[
k_i=\frac{p}{g}\frac{m_i}{\ell}
=\frac{pm_i}{M}
\]
times. This remains valid when \(p>M\), and includes \(p=0\).

With \(\zeta=e^{2\pi i/(ML)}\),
\[
(\zeta^p)^{Lm_i/d_i}=e^{2\pi i k_i/d_i}.
\]
Hence the \(i\)-th factor counts exactly the decorations fixed by \(\varphi_i^{k_i}\). The choices of decorations are independent.

If there are no fixed words, the word factor is zero and so is the fixed-point count. Otherwise multiplication gives the desired count. This verifies every case in line 86.

**Encoding and Lemma 6 — PROVED**

The encoding in line 90 is bijective. Given the support word and standardized labeling of each component, replace standardized label \(s\) by the \(s\)-th support position of that component. This reconstructs the original labeling uniquely.

The conditions
\[
m_i\le M,\qquad \sum_i m_i\ge M
\]
are necessary and sufficient for a nonempty support word. For sufficiency, place component \(1\) in \(m_1\) consecutive cyclic positions, then component \(2\) in the next \(m_2\) positions, and continue around the \(M\)-cycle. No component repeats a position because \(m_i\le M\), and every position is covered because the total length is at least \(M\).

For Lemma 6(a), consider a component with support \(S\).

- If \(1\notin S\), it acquires no holes. Its labels decrease by one and its standardization is unchanged.
- If \(1\in S\), stages corresponding to absent labels do nothing there. The remaining stages, in order, are precisely promotion of the standardized labeling. Its new support is
  \[
  \{s-1:s\in S,\ s\ne1\}\cup\{M\}.
  \]

Thus the support word rotates and exactly the indicated component decorations advance. No tree property is used.

For Lemma 6(b), the root is the unique element labeled \(1\). Every element labeled \(2\) covers the root: an intermediate element would require an integer label strictly between \(1\) and \(2\). At stage \(2\), the root receives \(2\), and precisely the elements labeled \(2\) become holes. The root is never involved again and finishes labeled \(1\).

After deleting the root and subtracting one, the remaining stages and final filling are exactly promotion on the smaller forest. This proves the asserted equivariance, including repeated occurrences of label \(2\).

**Theorem 2, including exact order — PROVED**

The induction can be organized without circularity: first establish the assertion for trees with \(n\) vertices using forests with \(n-1\) vertices; then establish it for forests with \(n\) vertices. A one-component forest uses the tree assertion just established.

The numbers \(m_i\) are invariant under promotion, so the encoding partitions the labeling set into invariant sectors.

If all \(m_i=M\), the support word is unique. Promotion is the product of the component actions, with exact order
\[
\delta_{\mathbf m}=\operatorname{lcm}_i d_i.
\]
At a \(\delta_{\mathbf m}\)-th root corresponding to power \(p\),
\[
\prod_i F_i\!\left(
  \left(e^{2\pi ip/\delta_{\mathbf m}}\right)^{\delta_{\mathbf m}/d_i}
\right)
=\prod_i F_i(e^{2\pi ip/d_i}),
\]
which counts the fixed tuples.

Otherwise choose \(i\) with \(0<m_i<M\). In the cyclic construction above, place this component first. Its support is one proper nonempty cyclic interval. Such an interval has trivial rotational stabilizer, since it has a unique transition from absence to presence. Therefore the complete support word has \(M\) distinct rotations. Lemma 5 gives both the polynomial and the **exact** sector order \(ML\).

The order on the disjoint union of sectors is their least common multiple. Substituting \(q^{d_{E,M}/\delta_{\mathbf m}}\) in the sector polynomial aligns its root evaluations with the same power of promotion on the whole set. Summing gives the fixed-point count.

All substitutions have nonnegative integer exponents. Gaussian multinomials have nonnegative integer coefficients, and products, sums, and these substitutions preserve that property.

The statistic in lines 108–114 is also valid: use inversion number on support words, the recursively assigned component statistics, and the displayed integer scaling factors. At a tree root the statistic is inherited from root deletion. In the full-support sector, use
\[
\sum_i(\delta_{\mathbf m}/d_i)s(x_i),
\]
followed by the outer sector scaling.

**Theorem 3 and its boundary cases — PROVED**

For a nonempty poset, standardization together with the occupied-label subset gives a bijection
\[
\{f\in\operatorname{Inc}_Q(P):|\operatorname{im}f|=m\}
\longleftrightarrow
\binom{[Q]}m\times\mathcal L_m(P).
\]
Promotion rotates the binary support word and advances its packed decoration exactly when the first support bit is occupied.

For \(m<Q\), the occupied positions \(1,\ldots,m\) form a proper cyclic interval, so the support word has period \(Q\). Lemma 5 gives the exact order
\[
\delta_m=Q\,\frac d{\gcd(d,m)}
\]
and the polynomial in line 66. Its exponent satisfies
\[
Lm/d=m/\gcd(d,m)\in\mathbb Z_{>0}.
\]
For \(m=Q\), there is one support word and the sector is exactly the packed action. Least-common-multiple assembly proves the theorem.

This proof works for **any nonempty finite poset supplied with packed sieving polynomials**, not only forests.

There are two boundary conventions to state.

1. **Empty forest:** line 66 says, “Let \(E\) be a rooted forest,” without excluding \(E=\varnothing\). There is one map \(\varnothing\to[Q]\), fixed by promotion, but no positive packed-label sector. Thus the displayed sum is \(0\), whereas its value should be \(1\). If empty forests are admitted, this literal case is **WRONG**. Repair it by excluding the empty forest or separately assigning order \(1\) and polynomial \(1\).

2. **No increasing labelings:** for nonempty \(E\) with \(Q\) below its longest-chain cardinality, all sectors are absent. The formula is valid for the empty action using \(\operatorname{lcm}\varnothing=1\) and the zero polynomial. Alternatively restrict the theorem to nonempty labeling sets.

These repairs do not change any nonempty case.

**Independent exhaustive verification — COMPUTED**

The files retained in the working folder are:

- `independent_check.cpp`: forest generation, packed-label enumeration, direct promotion, orbit decomposition, and nonpacked enumeration.
- `independent_polynomials.py`: exact construction of the stated polynomials and comparison with independent orbit data.
- `independent_combs.cpp`: direct enumeration of the combs in Table 1.
- `general_poset_check.py`: extremum-conjugacy checks on arbitrary posets.
- `usual_hook_check.py`: verification of the usual-polynomial discussion.
- `run_independent_checks.py`: sequential reproduction of all checks.

Run:

```bash
python3 run_independent_checks.py
```

Forest shapes were generated recursively as multisets of rooted trees. Each shape uses distinguishable vertex positions, and labelings were not quotiented by automorphisms. Every packed labeling was generated by successively choosing a nonempty subset of the currently minimal remaining vertices as its next label fiber.

| Vertices | Forest shapes | Feasible \((E,m)\) cases | Packed labelings |
|---:|---:|---:|---:|
| 1 | 1 | 1 | 1 |
| 2 | 2 | 3 | 4 |
| 3 | 4 | 8 | 22 |
| 4 | 9 | 23 | 167 |
| 5 | 20 | 62 | 1,508 |
| 6 | 48 | 178 | 16,778 |
| 7 | 115 | 495 | 211,387 |
| 8 | 286 | 1,413 | 3,077,880 |
| **Total** | **485** | **2,183** | **3,307,747** |

Every feasible \(m\) was checked; infeasible positive \(m\) have no labeling, and \(m>|E|\) is impossible.

For every case, the recursively predicted order equaled the least common multiple of the independently enumerated orbit sizes. The polynomial comparison used exact integer arithmetic:
\[
F(q)\equiv
\sum_{s\mid d}a_s\sum_{j=0}^{s-1}q^{jd/s}
\pmod{q^d-1},
\]
where \(a_s\) is the independently computed number of \(s\)-cycles.

This congruence verifies evaluations at **every** \(d\)-th root of unity. No floating-point tolerance was used.

For Theorem 3, all nonempty rooted forests with at most four vertices and \(1\le Q\le7\) were checked whenever increasing labelings existed: **94 cases and 12,012 labelings**, all passing.

Additional checks gave:

- The usual \(q\)-hook polynomial for \(C_3\) was rejected as a negative control.
- The usual-polynomial success counts through nine tree vertices were exactly
  \[
  1,1,2,4,8,15,26,46,74,
  \]
  confirming line 116.
- Standard labelings of eight-vertex forests totaled **314,994**, agreeing with the corresponding nine-vertex rooted-tree count in line 128.
- Both minimum- and maximum-adjunction conjugacies passed on **20,119 packed labelings** across all **407 naturally labeled posets** with one through five vertices.

The final sequential run passed on **2026-12-26 at 11:49 JST**. Every subprocess took less than one second in that run. Peak child-process resident memory, including compilation, was **153,518,080 bytes**. No `nice`, `ps`, parallel computation, or Lean process was used.

**Table 1 correction — CORRECT, COMPUTED**

For \(C_4\), \(m=6\), independent enumeration gives
\[
|\mathcal L_6(C_4)|=130,\qquad
a_{15}=2,\quad a_{40}=1,\quad a_{60}=1.
\]
Indeed,
\[
2\cdot15+40+60=130,
\qquad
\operatorname{lcm}(15,40,60)=120.
\]

The source’s Table 1 prints these orbit multiplicities but gives order \(60\). Thus line 122 correctly identifies an inconsistent order entry. [KSS, Table 1](https://arxiv.org/html/2508.09305v5#S6.SS1)

I also recomputed all **18 feasible comb rows** for \(C_3,\ldots,C_6\), totaling **131,004 packed labelings**. Every orbit multiset matched Table 1. Every order matched except that same entry.

| Comb | Feasible \(m\), in increasing order | Independently computed orders |
|---|---|---|
| \(C_3\) | \(4,5,6\) | \(6,24,15\) |
| \(C_4\) | \(5,6,7,8\) | \(12,120,720,35\) |
| \(C_5\) | \(6,7,8,9,10\) | \(60,360,5040,40320,315\) |
| \(C_6\) | \(7,8,9,10,11,12\) | \(60,2520,20160,362880,403200,693\) |

**Natural \(q\)-analogue versus orbit polynomial — CORRECT**

Line 27 accurately states the existential issue. For an orbit of size \(s\mid d\),
\[
1+q^{d/s}+\cdots+q^{(s-1)d/s}
\]
evaluates to \(s\) when the corresponding power fixes that orbit and to \(0\) otherwise. Summing over orbits always produces a CSP polynomial.

The present construction supplies more information than that existence argument:

- It computes orders and polynomials recursively from the poset structure.
- It does not require an orbit decomposition.
- Its nonnegative coefficients and recursively defined statistic are explicit.
- Its evaluations determine the orbit multiplicities.

The use of subtree orders is not circular: those orders are outputs of smaller recursive instances. However, this dependence makes the construction different from a direct hook-product formula. An explicit statistic alone does not establish a compelling notion of naturalness, and the paper appropriately leaves that judgment open.

The congruence qualification is exact: two integer polynomials agree at all \(d\)-th roots precisely when they are congruent modulo \(q^d-1\). The paper therefore answers the existential polynomial question without establishing a preferred canonical analogue or the requested characterization for the usual hook polynomial.

**Generalization beyond trees — CORRECT, PROVED**

Here is an exact statement.

Let \(P_1,\ldots,P_r\) be nonempty finite posets. Suppose that, for every feasible packed-label number \(m\), an exact promotion order \(d_{P_i,m}\) and a polynomial
\[
F_{P_i,m}(q)\in\mathbb Z_{\ge0}[q]
\]
sieving its packed promotion action are supplied.

Then:

1. **Disjoint union.** For \(P=\bigsqcup_iP_i\), the formulas of Theorem 2, with \(P_i\) in place of the component trees, give exact orders and nonnegative sieving polynomials for every feasible packed-label number.

2. **Adjoining a minimum.** If \(P^{-}\) is obtained from nonempty \(P\) by adjoining a new minimum, then
   \[
   d_{P^{-},m+1}=d_{P,m},\qquad
   F_{P^{-},m+1}=F_{P,m}.
   \]

3. **Adjoining a maximum.** If \(P^{+}\) is obtained by adjoining a new maximum, then
   \[
   d_{P^{+},m+1}=d_{P,m},\qquad
   F_{P^{+},m+1}=F_{P,m}.
   \]

4. **Nonpacked labelings.** Given the packed data of any nonempty finite poset, Theorem 3 supplies exact orders and sieving polynomials for all its nonempty increasing-labeling sets.

For disjoint union, the support-word encoding and Lemma 6(a) use only that no cover crosses between components. The primitive-word construction likewise depends only on support sizes. Thus the proof of Theorem 2 applies verbatim.

Minimum adjunction is the argument for Lemma 6(b).

For maximum adjunction, the new maximum uniquely receives label \(m+1\). Delete it and retain the other labels. Up through stage \(m\), switching agrees with promotion on \(P\). Its remaining holes are maximal in \(P\). At stage \(m+1\), the adjoined maximum fills all these holes and itself becomes a hole. After decrementing and filling, its label is again \(m+1\), while the restriction to \(P\) is exactly its promoted labeling. This proves equivariance.

Consequently the structural construction works for the class generated from a singleton by disjoint unions and adjoining global minima or maxima. This class includes nonforests, such as the four-element diamond.

Two qualifications matter:

- This does **not** provide a decomposition or structural recursion for every finite poset.
- Disjoint union of posets does **not** simply multiply packed polynomials. For example, two singleton components with two packed labels give a two-cycle, requiring \(1+q\), whereas the component polynomials are both \(1\).

For nonpacked labelings, adjoining an extremum also does not preserve the same action at fixed \(Q\). One should first use packed equivariance and then apply Theorem 3.

**Additional source error relevant to line 132 — PROVED and COMPUTED**

The paper correctly describes the full-support product mechanism. However, [KSS, Proposition 2.6](https://arxiv.org/html/2508.09305v5#S2) omits multiplicities in its printed orbit-multiset formula.

The product of a \(c\)-cycle and a \(d\)-cycle consists of
\[
\gcd(c,d)
\]
cycles of length \(\operatorname{lcm}(c,d)\), not necessarily one.

A concrete example satisfies that proposition’s hypotheses. Let \(P\) consist of a root, a three-vertex chain above it, and one additional leaf above the root. A four-packed labeling forces labels \(1,2,3,4\) on the long chain; the additional leaf may have label \(2,3,\) or \(4\). Promotion cycles these three possibilities. Thus
\[
o_4(P)=\{\!\{3\}\!\}.
\]

Take two copies of \(P\) and adjoin a common new minimum. Its five-packed labeling set has nine elements. Promotion is the product of two three-cycles, giving
\[
o_5(P\widehat\cup P)=\{\!\{3,3,3\}\!\},
\]
whereas the source’s displayed formula gives only one occurrence of \(3\).

The independent program also returned nine labelings and three three-cycles.

This error does **not** affect Theorem 2 here: its proof correctly uses the product action and fixed-point products. The literature discussion should avoid endorsing the source’s literal multiplicity formula without this correction.

**Prior-work audit and limitations**

The searches were performed on **2026-12-26 JST**. They are a bounded literature audit, not evidence establishing priority.

| Source | Material inspected | Relevance and limit |
|---|---|---|
| Rhoades | Abstract of [*Cyclic sieving, promotion, and representation theory*](https://arxiv.org/abs/1005.2568) | Establishes promotion CSPs for rectangular tableaux. The inspected abstract does not supply the forest recursion reviewed here. |
| Striker–Williams | Abstract of [*Promotion and Rowmotion*](https://arxiv.org/abs/1108.1172) | Gives equivariant correspondences and rotation models in specified settings; relevant methodological background. |
| Abuzzahab–Meyer | Introduction, Conjecture 3.1, standardized-action discussion, and conclusion of [their 2005 report](https://www-users.cse.umn.edu/~reiner/REU/ForestsReport.pdf#page=6) | Confirms the forest-of-chains conjecture and that their investigated polynomial is the usual hook analogue. The present Gaussian-multinomial specialization proves that CSP. |
| Dilks–Striker–Vorland | Abstract of [*Rowmotion and Increasing Labeling Promotion*](https://arxiv.org/abs/1710.07179) | Provides the arbitrary-poset increasing-labeling framework and connections with rowmotion. |
| Mandel–Pechenik | Abstract and indexed text of §§5–6 of [*Orbits of Plane Partitions of Exceptional Lie Type*](https://arxiv.org/abs/1712.09180) | Explicitly studies how nonpacked promotion is controlled by gapless labelings. This supports the paper’s acknowledgment of that antecedent. |
| Dangwal et al. | Abstract of [*Rowmotion on Rooted Trees*](https://www.mat.univie.ac.at/~slc/wpapers/s88sagan.html) | Concerns rowmotion on antichains and ideals, not the identical packed-promotion problem. |
| Berget–Eu–Reiner | Abstract of [*Constructions for cyclic sieving phenomena*](https://arxiv.org/abs/1004.0747) | Relevant general precedent for building CSPs from existing CSPs. I did not check whether a result there directly subsumes Lemma 5. |
| Bousquet-Mélou–Krattenthaler | Abstract of [*Cyclic sieving phenomena for trees and tree-rooted maps*](https://arxiv.org/abs/2512.18656) | Studies rerooting plane trees and maps, a different action and labeling problem. |

The Abuzzahab–Meyer PDF’s indexed text was accessible, but downloading and page screenshots failed. I verified its forest-of-chains assertion; I did not separately certify the precise promotion-versus-inverse convention sentence in line 118. That distinction does not affect fixed-point counts.

**DataCite, Zenodo, and figshare.** I attempted these DataCite API queries:

```text
"cyclic sieving" AND promotion
"cyclic sieving" AND ("rooted tree" OR "rooted trees"
                     OR forest OR "increasing labelings"
                     OR "linear extensions")
"K-promotion"
```

The web tool could not retrieve the API response, and command-line attempts failed with DNS errors. **No DataCite records were retrieved.** The attempted queries and errors are retained in `datacite_summary.json`.

Indexed searches included:

```text
site:commons.datacite.org "cyclic sieving" promotion
site:commons.datacite.org "cyclic sieving" "rooted tree"
site:figshare.com "cyclic sieving" promotion
site:figshare.com "cyclic sieving" "tree"
site:figshare.com "K-promotion"
site:zenodo.org "cyclic sieving" promotion trees
site:zenodo.org "cyclic sieving" "forest"
site:zenodo.org "cyclic sieving" "increasing labelings"
```

These did not establish a directly matching result. Search surfaced the distinct rectangular-tableau record [*Rectangular promotion with a fixed number of cyclic descents*](https://zenodo.org/records/24800640). The cited zigzag record `24807752` could not be retrieved. These limitations leave the historical DataCite search account in line 136 independently unverified.

**GitHub.** Searches included:

- Global code search for `2508.09305`.
- `"cyclic sieving" "promotion"` and `"packed labelings"` in `the-omega-institute/trureturing`.
- `"cyclic sieving" "tree"` in `lefttosolve2/open-math-agents`.
- All-state pull-request searches for `2508.09305` and for promotion/tree terms in that repository.
- An issue search for promotion/packed terms in `the-omega-institute/trureturing`.

No returned result inspected supplied the reviewed recursion. Global results included unrelated material and arXiv feed copies. These search results do not justify an absence or novelty claim.

**Required revisions**

The mathematical construction can stand with the following limited revisions:

1. State the empty-forest convention in Theorem 3 and the empty-labeling-set convention.
2. Qualify the reference to KSS Proposition 2.6 to account for its missing orbit multiplicities.
3. Keep the present qualification about naturalness; do not turn the literature searches into a priority claim.
4. If line 136 is intended as a reproducible audit, retain query results or metadata supporting its historical search counts.

For nonempty forests, the requested main results are **PROVED correct** and pass the complete independent finite checks described above.
