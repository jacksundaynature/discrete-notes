# Referee report on AMR-2026-127, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-127](../papers/compositional-graphoids-count/paper.md), which it calls version 1; the line numbers refer to it. Afterwards the case of countably infinite alphabets was added to the proof of Theorem 2, and two details were corrected; this was not reviewed again. The programs of the reviewer are not included; in this copy a link to one of them is replaced by its name. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `bf8a7a64ec1350500bd3311247708abebf2620650844cbf7bca775bf93e06279`.

**Theorem 1, Theorem 2 and Corollary 3 are CORRECT under the finite-alphabet convention of line 18.** Theorem 1 proves Boege’s Conjecture 5.1 with \(\varepsilon=1\). Theorem 2 excludes every \(\varepsilon>1\). There is a repairable scope gap if “discrete” includes countably infinite alphabets, and a factual error in the computational summary on line 82. Neither changes the conclusions.

I checked the frozen manifest and all five file hashes. Line references below refer to `paper.md` unless another file is named.

| Lines | Verdict | Finding |
|---|---|---|
| 13–18, 20–22 | **CORRECT** | The axioms, elementary count and conjecture agree with Boege. The finite-alphabet convention and \(C,S\) notation are the report’s own specifications. |
| 24, 34–50 | **CORRECT — PROVED** | Every family gives exactly the claimed CI structure, with a strictly positive finite law. |
| 26, 54–62 | **CORRECT — PROVED** | The entropy argument is uniform over all finite alphabets. |
| 9, 18, 54 | **GAP** if arbitrary countable alphabets are intended | Entropies can be infinite. A pointwise log-probability argument below repairs the proof. |
| 28, 64 | **CORRECT — PROVED** | The double logarithm is \(n+O(\log\log n)\). |
| 30, 68–74 | **CORRECT — PROVED** | The packing bound and ratio follow. The cited gaussoid bound has a smaller constant. Specify \(n\ge2\) in line 30. |
| 82 | **WRONG — COMPUTED** | The frozen program and output contain two complete \(n=4\) product checks. The text says three. |
| 91–95 | **CORRECT** as a qualified literature report | The general linear zero-pattern estimate has a published reference. The search below establishes no priority claim. |

## 1. Source, definitions and meaning of the conjecture

I checked the PDF identifying itself as arXiv:2504.11978v3, dated 7 May 2026. Line 20 reproduces Conjecture 5.1 accurately. [Boege, §5, p. 16](https://arxiv.org/pdf/2504.11978v3#page=16)

> **Conjecture 5.1.** The number of compositional graphoids which are representable by \(n\) discrete random variables is asymptotically \(2^{2^{\Omega(n^\varepsilon)}}\) for some \(\varepsilon>0\) (or even \(\varepsilon>1\)).

The abstract gives the definition in words. [Boege, p. 1](https://arxiv.org/pdf/2504.11978v3#page=1)

> They are semigraphoids which satisfy the Intersection and Composition properties.

Here are the defining displays transcribed with the source’s letters, with spacing and mathematical typography normalized. The four sets are disjoint. Boege identifies symmetric symbols and writes unions by juxtaposition. [Boege, §1, pp. 2–3](https://arxiv.org/pdf/2504.11978v3#page=2)

\[
\begin{array}{ll}
\text{Triviality}&[I\perp\!\!\!\perp\emptyset\mid L],\\
\text{Symmetry}&[I\perp\!\!\!\perp J\mid L]\iff[J\perp\!\!\!\perp I\mid L],\\
\text{Decomposition}&[I\perp\!\!\!\perp JK\mid L]\implies[I\perp\!\!\!\perp J\mid L],\\
\text{Weak union}&[I\perp\!\!\!\perp JK\mid L]\implies[I\perp\!\!\!\perp K\mid JL],\\
\text{Contraction}&[I\perp\!\!\!\perp J\mid L]\land[I\perp\!\!\!\perp K\mid JL]
\implies[I\perp\!\!\!\perp JK\mid L].
\end{array}
\]

The source’s equation (1) is

\[
[I\perp\!\!\!\perp JK\mid L]\iff
[I\perp\!\!\!\perp J\mid L]\land[I\perp\!\!\!\perp K\mid JL].
\]

The elementary displays in §2 read as follows. [Boege, p. 4](https://arxiv.org/pdf/2504.11978v3#page=4)

\[
\begin{array}{ll}
\text{Intersection}&
[i\perp\!\!\!\perp j\mid kL]\land[i\perp\!\!\!\perp k\mid jL]
\implies[i\perp\!\!\!\perp j\mid L]\land[i\perp\!\!\!\perp k\mid L],\\
\text{Composition}&
[i\perp\!\!\!\perp j\mid L]\land[i\perp\!\!\!\perp k\mid L]
\implies[i\perp\!\!\!\perp j\mid kL]\land[i\perp\!\!\!\perp k\mid jL].
\end{array}
\]

**Lines 13–16 — CORRECT.** Equation (1) and symmetry convert either pair of conclusions into the joint conclusion used in the report. Boege’s equation (2) gives the setwise-to-elementary equivalence used on lines 48, 54 and 70. [Boege, pp. 3–4](https://arxiv.org/pdf/2504.11978v3#page=3)

**Lines 18 and 22 — CORRECT with a source qualification.** The exact gloss in §5 is “probabilistic (i.e., representable by discrete random variables)”. The conjecture itself supplies the counting description. I found no separate definition of a function \(C(n)\), no fixed alphabet, and no explicit finite-only clause in v3. The finiteness specified in the notational conventions concerns the index set \(N\). Section 5 distinguishes counts on four labels from counts modulo permutations. Thus the labelled interpretation is well supported. The full set of valid CIs is the structure being counted. Counting laws or counting arbitrary subsets of true statements would give different problems. [Boege, pp. 3, 15–16](https://arxiv.org/pdf/2504.11978v3#page=15)

Arbitrary individual finite state spaces are allowed in the standard discrete CI convention. Boege, Bolt and Studený explicitly use an individual finite sample space for each variable and define the induced model by all valid elementary statements. Studený uses the same convention. This supports line 18, including alphabet sizes that grow with the construction. Attribute that convention explicitly. [Boege–Bolt–Studený, §2.1](https://arxiv.org/pdf/2402.14053#page=4) · [Studený, §II](https://staff.utia.cas.cz/studeny/FTP/CI-4-IEEE-2021.pdf#page=2)

**Lines 9, 20, 28 and 64 — CORRECT.** The conventional meaning is that for some fixed \(c>0\) and all sufficiently large \(n\),
\[
\log_2\log_2 C(n)\ge c n^\varepsilon.
\]
The \(\Omega\) in the exponent supplies a lower bound. It specifies neither an asymptotic equivalent nor a matching upper bound. For \(n\ge4\), \(n-2\ge n/2\), so Theorem 1 alone settles the existential conjecture. The optional strengthening is false. Even the elementary count \(C(n)\le2^M\) gives \(\log_2\log_2 C(n)\le n+O(\log n)\), sufficient to exclude every \(\varepsilon>1\). Theorem 2 gives the sharper error and the comparison needed in Corollary 3.

## 2. Theorem 1 — CORRECT, PROVED

| Lines | Independent check |
|---|---|
| 34 | Fix the labelled pair \(X,Y\). Recovering \(\mathcal F\) from the conditioning sets at which this pair is dependent suffices for injectivity. |
| 36–38 | There are \(1+|T|+r+1=n\) input bits. Recover the fair bits directly, recover \(E_\ell=M_{\ell-1}\oplus M_\ell\) along the chain, and recover \(E_{r+1}=M_r\oplus Y\oplus\bigoplus_{i\in T}Z_i\). Every input has positive probability. This includes \(r=0\). |
| 40 | For \(i\in T\setminus S\), condition on **all** inputs except \(Z_i\). These determine \(X,Z_S\), and \(Y\) is \(Z_i\) plus a fixed bit modulo two. Averaging gives a fair \(Y\) independent of \((X,Z_S)\). This also handles incomparable \(S,T\). |
| 41 | A strict superset of \(T\) contains a chain entry. Take the largest observed chain index \(\ell\). All observed variables and \(X\) are functions of the fair bits and the first \(\ell\) noises. The remaining noises are independent of this entire vector. The conditional law of \(Y\) therefore depends only on \(Z_S\). |
| 42–44 | Given \(Z_T\), both \(X\) and the parity-corrected output are fair. Their signed correlation is \(\prod_{\ell=1}^{r+1}\mathbb E(-1)^{E_\ell}=2^{-(r+1)}\). Their agreement probability is \((1+2^{-(r+1)})/2\). This proves conditional dependence in every stratum. |
| 46 | For a supported conditioning tuple \(k=(k_f)_f\), the conditional joint law is \(\prod_f p_f(i_f,j_f\mid k_f)\). Factorwise CI gives joint CI by multiplication. Conversely, marginalize product CI to factor \(f\) and extend any supported \(k_f\) by supported values of the other factors. This proves the converse for every relevant stratum. |
| 46 | A private pair has joint weights \(3,1,1,3\) and nonzero determinant \(8\). Other labels are constant in that factor. In each private factor at least one of \(X,Y\) is constant. Hence private factors remove all unwanted pairs and preserve every prescribed \(XY\) independence. |
| 46, 24 | Regrouping the active bits by label is a bijection of product alphabets. All active configurations have positive probability. A label with no bits has a singleton alphabet. In particular, for \(n=2,\mathcal F=\emptyset\) the empty product works. Independent private fair bits at individual labels can also remove singleton alphabets. |
| 48 | Decomposition and symmetry already force every crossing singleton pair to be independent given the original conditioning set. Thus each true nontrivial statement has precisely the two singleton sides \(X,Y\), in either order. The two premises of Intersection or Composition with three nonempty disjoint blocks would force two distinct crossing pairs. If a block is empty, triviality or the surviving premise gives the conclusion. The sentence “the only independent pair” is clearer as “the only **possible** independent pair,” since \(\mathcal F=2^R\) leaves none. |
| 50 | For distinct families take \(S\) in their symmetric difference. The statement \(X\perp Y\mid S\) distinguishes them. There are \(2^{2^{n-2}}\) choices. |

The private factors are essential to this proof of Composition. Checking only the distinguished pair in a product of special factors would leave the other pairs uncontrolled.

## 3. Independent exact audit — COMPUTED

I wrote and ran `exact_ci.py` (the reviewer's program, not included) independently of the frozen checker. It enumerates observed rows, weighting a row by \(3^e\), where \(e\) counts equal consecutive states along the chain ending at the parity-corrected output. This inverts the sampling construction. For each conditioning value it compares normalized rows of the joint contingency table using exact rational arithmetic. It tests every ordered disjoint \(I,J,K\) with \(I,J\ne\emptyset\), including nonsingleton sides.

For each family the program intersects the **computed full CI sets** of its factors, including every private factor. The product identity proved above justifies this exact representation of the complete law. It then compares the result with the claimed structure and tests the axioms over all assignments of labels to \(I,J,K,L\) or the unused set.

| \(n\) | Special + private factors available | Ordered nontrivial triples per law | Axiom assignments per family | Families tested | Distinct structures | Mismatches or axiom failures |
|---:|---:|---:|---:|---:|---:|---:|
| 4 | \(4+5\) | 110 | 625 | 16 | 16 | 0 |
| 5 | \(8+9\) | 570 | 3,125 | 256 | 256 | 0 |

The counts of families by number of true nontrivial CIs, identifying symmetric statements and starting at zero, were

- \(n=4\) — \(1,4,6,4,1\).
- \(n=5\) — \(1,8,28,56,70,56,28,8,1\).

I also directly materialized the \(n=4,\mathcal F=\emptyset\) law. Its 1,024 atoms gave the same eight ordered nontrivial statements as the factor computation. This direct check exposed a projection bug in my first checker for multivalued symbols. I corrected it to use tuples and reran both exhaustive ranges and the direct check successfully. The larger products were evaluated in factored form.

**Line 82 — WRONG as a description of the frozen computation.** The line says “three complete product laws including private factors”. `programs/verify.py`, lines 149–153, iterates over exactly two families, \(\{\emptyset,\{2,3\}\}\) and \(\{\{2\}\}\). `programs/verify.out` has two corresponding `D` rows with 262,144 and 16,384 states. Replace “three” with “two”. The separate direct check above supplies a third example for this review. The frozen output records two.

**Lines 78–81 and 83–87 — CORRECT as descriptions of the listed checks**, subject to the distinction on line 82. The \(n=5,6\) samples in the frozen code test the distinguished pair. The full-family \(n=4,5\) results above are independent computations. I inspected the frozen source and output and did not rerun the entire frozen suite.

## 4. Theorem 2 — CORRECT, PROVED

**Lines 18 and 54.** There are \(M=\binom n2 2^{n-2}\) unordered elementary statements. For finite alphabets all \(d=2^n-1\) nonempty marginal entropies are finite. With \(h_\emptyset=0\) the polynomial system whose zero patterns matter is
\[
f_{ijL}(h)=h_{iL}+h_{jL}-h_{ijL}-h_L,\qquad
i<j,\quad L\subseteq N\setminus\{i,j\}.
\]
Each value is the conditional mutual information, a weighted sum over positive-probability \(l\) of divergences between \(p_{ij\mid l}\) and \(p_{i\mid l}p_{j\mid l}\). It vanishes exactly for CI, including laws with zeros. Expanding \(I(\xi_I;\xi_J\mid\xi_K)\) by the chain rule in both arguments gives a sum of nonnegative elementary terms. Thus their zero pattern decides every setwise statement.

**Line 56.** Take a basis from the forms vanishing at \(h\). Its span lies in the kernel of evaluation at \(h\), and it contains every form vanishing there by construction. Consequently its closure among the \(M\) indexed forms is exactly \(Z\). Different bases for one pattern merely overcount. The empty basis works for \(Z=\emptyset\). This proves
\[
S(n)\le \sum_{k=0}^{d}\binom Mk .
\]
The dimension could be reduced by the \(n\) modular directions, but the displayed dimension suffices.

**Lines 58–60.** For \(n\ge4\), \(M/2^n=n(n-1)/8\ge3/2\). Put \(x=d/M\in(0,1]\). Then
\[
x^d\sum_{k=0}^d\binom Mk\le(1+x)^M\le e^d.
\]
Moreover
\[
\frac{eM}{d}
=\frac e8n(n-1)\frac{2^n}{2^n-1}
\le\frac{2e}{15}n(n-1)<n^2.
\]
Thus \(S(n)\le n^{2d}\le n^{2^{n+1}}\).

**Line 62.** The count is of zero patterns of homogeneous linear forms. It needs no bound on connected components, strict sign patterns or the complexity of the entropy region. A parametrization by joint cell probabilities would instead involve the quadratic equations \(p_{ijL}p_L-p_{iL}p_{jL}=0\) at all configurations, with alphabet-dependent numbers of cells and equations. The fixed list of entropy forms avoids that dependence. Its zero-pattern bound is the degree-one case of Rónyai–Babai–Ganapathy, Theorem 1.2. Warren and Milnor–Thom are unnecessary. [On the Number of Zero-Patterns of a Sequence of Polynomials](https://people.cs.uchicago.edu/~laci/papers/zero.pdf#page=3)

**Lines 28 and 64.** Taking two binary logarithms gives
\[
 n-2\le \log_2\log_2 C(n)\le n+1+\log_2\log_2 n.
\]
Division by \(n^\varepsilon\) makes the upper bound tend to zero for every \(\varepsilon>1\). This also verifies the abstract’s assertion about the best exponent.

### Repair for countably infinite alphabets

**Lines 9, 18 and 54 — GAP only under the broader interpretation of “discrete”.** Line 54 requires a real entropy vector. A countable distribution with probabilities proportional to \(1/(k\log^2 k)\), \(k\ge2\), can have infinite entropy. The following replacement proves the same upper bound even in this case.

For each positive joint atom \(x\), put \(g_x(U)=-\log p_U(x_U)\) and \(g_x(\emptyset)=0\). All entries are finite. Then
\[
i\perp j\mid L\quad\Longleftrightarrow\quad
f_{ijL}(g_x)=0\quad\text{for every positive joint atom }x.
\]
Indeed the equations give the conditional product identity on every positive cell of each positive conditioning stratum. On that support the joint law already sums to one, so the product of its marginals also assigns total mass one there. It vanishes on all missing cells. The converse follows by substitution.

Now use the common kernel of evaluation on **all** \(g_x\) in line 56. Every linear combination of forms vanishing on every \(g_x\) still vanishes on every \(g_x\). The same basis count follows. This repair requires no equivalence between finite and countable representability.

## 5. Corollary 3 — CORRECT, PROVED

**Lines 30 and 68.** A square has two free coordinates. Freeing one of the other \(n-2\) gives a containing 3-cube, with five other squares. Greedy deletion therefore removes at most \(1+5(n-2)=5n-9\) squares per selection. For \(n\ge2\),
\[
|P|\ge\frac{M}{5n-9}
=\frac{n2^n}{40}\frac{5(n-1)}{5n-9}
\ge\frac{n2^n}{40}.
\]
This includes the single square at \(n=2\). Add \(n\ge2\) on line 30. If read at \(n=1\), the literal bound is **WRONG**, since \(A(1)=1<2^{1/20}\).

**Line 70.** For distinct \(i,i'\in I\) and \(j\in J\), the required faces \(ij\mid K\) and \(i'j\mid K\) share the 3-cube with free coordinates \(i,i',j\) and base \(K\). Symmetry handles \(|J|\ge2\). Thus every nontrivial true statement is elementary. With singleton nonempty blocks, the premises of contraction, Intersection and Composition each use two squares in the same 3-cube. With a larger block, at least one premise is already false. Decomposition and weak union have a false joint antecedent. Empty blocks reduce to triviality or identity. Each \(Q\) is recovered from its elementary statements. This proves the claimed injection.

**Line 72.** The difference of logarithms is bounded by
\[
2^n(2\log_2 n-n/40)\longrightarrow-\infty .
\]
Thus even \(S(n)/A(n)\to0\) as a numerical ratio, and in particular \(C(n)/A(n)\to0\).

**Lines 9, 74 and 101.** Boege–Kahle, Theorem 3.12, gives for \(n\ge5\)
\[
|G_n|\ge 2^{(n/3)2^{n-6}}=2^{n2^n/192}.
\]
Their axioms (G1)–(G3) include the elementary semigraphoid, Intersection and Composition rules. The labelled gaussoids therefore supply a lower bound for \(A(n)\). The report correctly credits the order of this lower bound. **The constant \(1/40\) comes from line 68**, and exceeds \(1/192\). Boege’s observation about the combinatorial construction supplies no nonrepresentability proof for each individual example. The counting argument proves a vanishing proportion, also within the gaussoids by the same comparison. [Boege–Kahle, Theorem 3.12, p. 1054](https://www.kybernetika.cz/content/2020/6/1045/paper.pdf#page=10) · [Boege, §5](https://arxiv.org/pdf/2504.11978v3#page=16)

## 6. Prior-work audit

Searches conducted **26 December 2026 JST**. These are findings from the records inspected. Coverage is incomplete.

- **Lines 54–62 and 91.** I searched Matúš, Studený and Šimeček with “number of probabilistic CI structures”, “upper bound”, “conditional independence structures”, “structural semigraphoids”, “elementary imsets”, “faces”, and “zero-patterns”. The entropy/linear-form encoding is established in the CI literature. The general zero-pattern theorem gives the displayed binomial sum directly. Studený’s four-variable paper attributes the count \(18{,}478\) to computations connected with Šimeček’s thesis. I found no explicit general-\(n\) statement of this precise \(S(n)\) estimate in the sources inspected. I verified the attribution of the cycle-matroid lower bound through Boege §5, without independently checking the full text of Studený’s book §3.6 or Šimeček’s thesis. [Boege–Bolt–Studený, §§3.2 and 8](https://arxiv.org/pdf/2402.14053) · [Studený, Remark 3 and discussion of four-variable counts](https://staff.utia.cas.cz/studeny/FTP/CI-4-IEEE-2021.pdf) · [Rónyai–Babai–Ganapathy, Theorem 1.2](https://people.cs.uchicago.edu/~laci/papers/zero.pdf#page=3)
- **DataCite, line 93.** Returned metadata totals were 8 for `"compositional graphoids"`, 3 for the singular phrase, 70 for `"conditional independence structures"`, 9 for `graphoid*` with Boege, discrete random variables or representability, 0 for `"2504.11978"` and 5 for `"realizable gaussoids"`. The creator query `"He, Zixuan"` with `graphoid*`, `gaussoid*` or `"conditional independence"` returned 38 records. The narrower author query with `"compositional graphoids"`, `"2504.11978"` or `Boege` returned 6. The two cited counting records address Gaussian patterns over fields. Their cubic logarithmic growth concerns a different representation class. [DataCite topic query](https://api.datacite.org/dois?query=%22compositional%20graphoids%22) · [He, Zixuan](https://doi.org/10.5281/zenodo.24766871) · [DannyExperiments](https://doi.org/10.5281/zenodo.24565878)
- **Citations of Boege.** OpenAlex returned one citing work, *Polyhedral Aspects of Maxoids*. I checked its discussion of counting on a graph and Proposition 4.6 on compositional graphoids. I found no resolution of the discrete counting conjecture there. OpenCitations returned an empty list for the arXiv DOI. Semantic Scholar returned HTTP 429, so I could not independently reproduce the report’s Semantic Scholar query. [OpenAlex citing works](https://api.openalex.org/works?filter=cites:W4417521533) · [Polyhedral Aspects of Maxoids](https://arxiv.org/pdf/2504.21068) · [OpenCitations](https://api.opencitations.net/index/v2/citations/doi:10.48550/arxiv.2504.11978)
- **GitHub.** I searched indexed default-branch code for `2504.11978`, `graphoid`, `graphoids`, `compositional graphoid(s)` and Boege/Intersection terms. I searched issues and PRs by identifier and topic, with separate issue searches including comments in unsolved-science. I also searched the local `upstream/main` of open-math-agents by identifier, topic and Boege conjecture wording. A code-search request initially returned HTTP 429 and the later plural search succeeded. The graphoid hit in open-math-swarm was a catalogue entry for the self-adhesivity paper. I found no matching solution in the returned material. The broad conditional-independence query was capped at 30 results. [trureturing](https://github.com/the-omega-institute/trureturing) · [open-math-agents](https://github.com/lefttosolve2/open-math-agents) · [kiwi-math-slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop) · [open-math-swarm](https://github.com/AccelerateHumanity/open-math-swarm) · [unsolved-science issues](https://github.com/Okidoki9903/unsolved-science/issues) · [formal-papers-2025](https://github.com/google-deepmind/formal-papers-2025) · [formal-papers-2026](https://github.com/google-deepmind/formal-papers-2026)

**Editorial disposition.** Correct the count on line 82, state \(n\ge2\) on line 30, and distinguish the report’s finite-state convention from Boege’s exact wording on line 18. Adding the common-kernel argument after line 56 covers the broader discrete interpretation. The three mathematical results stand.
