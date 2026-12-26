# ANS-840: Lean fidelity review of report 101

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier version of [Awesome.lean](../papers/degeneracy-symmetric-difference-not-awesome/lean/Awesome.lean), which is not included. The published file contains all its lines in the same order, and additions, which are the subject of ANS-842; so the line numbers differ slightly. The line numbers of the text refer to version 1 of AMR-2026-101. The README of the Lean folder was changed afterwards. The program of the reviewer is not included. In this copy the request number in the title is replaced and a reference to a local file is removed. Nothing else was changed. SHA-256 of the original report: `1544a3339bdf286c2a67395e12c44cb22fefad1e09f08b074b80a94bfce2f54e`.

**Overall verdict: ADEQUATE for the principal mathematical statements.** I found no hidden weakening in the requested theorems. The differences from the original definitions are harmless, but their equivalence needs the explanations below. The README should clarify the status of Lemma 3’s monotonicity corollary and update its review metadata.

The reviewed `Awesome.lean` has SHA-256:

```text
c62cc38194ca2d139c13b32768960d111e4c728d10207c60dbad02cc05ff242f
```

Both files match their entries in `SHA256SUMS`.

I read the Lean definitions and theorem statements before examining their proofs. I also read the definitions directly in the original v3 PDF of [Awesome graph parameters](https://arxiv.org/abs/2511.05285v3), especially Sections 3.1–3.5, pp. 4–10, and Section 6, p. 29. Online retrieval failed; the saved original PDF was available and was read directly.

Below, **L** means a line of `Awesome.lean`, **R** a line of its README, and **P** a line of the supplied report’s `paper.md`.

## 1. Definitions and agreement with the original source

| Declaration | Lines | Verdict | Finding |
|---|---:|---|---|
| `FinGraph` | L30–35 | **ADEQUATE** | Finite simple graphs; empty vertex types are permitted. There is no implicit nonempty-graph restriction. |
| `FinGraph.ind` | L40–42 | **ADEQUATE** | The induced graph on the specified vertex set. |
| `omega`, `alphaOn` | L45–48 | **ADEQUATE** | Ordinary clique number and independence number of the induced graph, respectively. Both are zero on the null graph. |
| `Opt`, `Hyper` | L53–64 | **ADEQUATE** | Exactly the data of a **basic** hyperparameter: cardinality is fixed by `value`, rather than stored as a field. Both optimisation choices are available. |
| `optimum`, `Hyper.value`, `Hyper.alpha` | L67–76 | **ADEQUATE** | Correct nested extrema and correct replacement of cardinality by induced independence number. |
| `CliqueBounded` | L79–80 | **ADEQUATE** | The bound applies to every induced subgraph of every class member, with that induced subgraph’s own clique number. |
| `IsAwesome` | L83–84 | **DIFFERENT (harmless)** | Uses one implication and bounds class members directly. It is equivalent to the source definition for the reasons below. |
| `IsWeaklyAwesome` | L87–88 | **DIFFERENT (harmless)** | The same presentational differences, plus natural-number polynomial coefficients. None changes the property. |
| `nb`, `dgn` | L91, L98–100 | **DIFFERENT (harmless)** | Matches the canonical degeneracy hyperparameterisation in [1], Section 3.3, p. 8, with an explicit null-graph extension matching report 101. |
| `dif`, `sd` | L94–95, L131–134 | **ADEQUATE** | Exactly report 101’s chosen hyperparameterisation, including exclusion of both endpoints and the small-graph convention. |
| `small`, `sigma` | L700, L720–724 | **ADEQUATE** | Exactly the admissible sets and singleton outer family in P81–85. |

### Finiteness and isomorphisms

**PROVED.** The absence of an explicit finiteness field in `Hyper` is harmless. For finite `G.V`, `Finset G.V` is finite, hence its powerset and every family of hypergraphs over it are finite. The fields at L62–63 supply both required nonemptiness conditions. Consequently, the extrema used by `value` and `alpha` are attained; these are not problematic extrema over empty or unbounded sets.

The `iso` field at L64 supplies forward membership under every graph isomorphism. Applying it to the inverse isomorphism supplies reverse membership, giving the equality of transported families required in [1], Section 3.2, p. 6.

### The class and boundedness quantifiers

There are two distinctions worth making explicit.

First, [1], Section 3.1, defines graph classes to be closed under isomorphism, whereas Lean quantifies over arbitrary `Set FinGraph`. This is harmless: take isomorphism closure, using the isomorphism invariance supplied by `Hyper`.

Second, [1], p. 5, defines boundedness of a parameter on a class using **all induced subgraphs** of its members. The conclusions at L84 and L88 instead bound only the members themselves.

**PROVED.** These formulations nevertheless define the same universal properties. Given a collection \(\mathcal C\), let \(\widehat{\mathcal C}\) be its closure under induced subgraphs and isomorphisms. A clique bound for \(\mathcal C\) is also a clique bound for \(\widehat{\mathcal C}\), because an induced subgraph of an induced subgraph is isomorphic to an induced subgraph of the original graph. Applying the Lean predicate to \(\widehat{\mathcal C}\) therefore bounds the independence variant on every induced subgraph of every member of \(\mathcal C\). Conversely, the source property applied to isomorphism closure immediately gives the Lean conclusion.

This argument does not assume that the independence variant is monotone.

### Implication versus equivalence

The original definitions use equivalence between clique-boundedness and boundedness of the independence variant. Lean formalises only the direction from clique-boundedness to bounded independence variant.

**PROVED.** For basic hyperparameters, the reverse direction is automatic by [1, Proposition 3.4]. If the independence variant is bounded by \(m\) on the hereditary closure, Ramsey’s theorem bounds relevant hyperedges by

\[
R(p+1,m+1)-1,\qquad p=\omega(H).
\]

For fixed \(m\), this has a polynomial upper bound in \(p\). For `minmax`, use the hypergraph witnessing the independence bound; for `maxmin`, use a suitable hyperedge in each hypergraph. This proves the reverse implication in both cases.

Thus the one-direction definitions are mathematically equivalent to the source definitions. **The general Ramsey implication is not itself formalised in this file**, as R39 correctly discloses.

The source’s nondecreasing-binding-function formulation also causes no problem: replace an arbitrary natural-valued binding function by

\[
f^\uparrow(n)=\max_{0\le j\le n}f(j).
\]

## 2. Natural-number polynomial coefficients

**Verdict: DIFFERENT (harmless). R27 is correct.**

**PROVED.** Let

\[
p(x)=\sum_{i=0}^{d}a_i x^i
\]

be any real polynomial. Choose natural numbers

\[
b_i=\left\lceil\max(a_i,0)\right\rceil
\]

and put \(Q(x)=\sum_i b_i x^i\). Then \(p(n)\le Q(n)\) for every natural number \(n\).

Therefore, every class admitting a real-polynomial clique bound admits a natural-coefficient polynomial clique bound. Conversely, every natural-coefficient polynomial is a real polynomial. The collections of polynomially clique-bounded classes coincide.

Natural coefficients also ensure monotonicity on natural inputs, matching the monotonicity used in the report’s proof.

This equivalence is a mathematical justification of the encoding; it is not a separate theorem in `Awesome.lean`.

## 3. Symmetric-difference hyperparameterisation

**Verdict: ADEQUATE for exactly the choice stated in report 101.**

At L131–134, Lean uses `maxmin` and one hypergraph

\[
\{D_{G[S]}(x,y):x,y\in S,\ x\ne y\}
\]

for each \(S\) with \(|S|\ge2\). The definition of `dif` at L94–95 explicitly excludes \(x\) and \(y\) and requires adjacency to exactly one endpoint. This agrees with P17–23.

It is a maximum over induced subgraphs, as in the source’s scalar definition on p. 29. It is not the deletion-order parameter discussed separately in the report.

The source does not specify this hypermapping or its independence variant. Accordingly, `sd.alpha` must be understood relative to report 101’s choice. R28 accurately states this limitation.

For graphs with at most one vertex, the outer family is \(\{\{\emptyset\}\}\), making both values zero. This extends the source’s stated domain harmlessly and agrees exactly with P21–23.

## 4. Main theorem declarations and edge cases

| Declaration | Lines | Report statement | Verdict |
|---|---:|---|---|
| `exists_graph` | L649–650 | Theorem 1, P29–31 | **ADEQUATE** |
| `dgn_not_weaklyAwesome` | L672 | Corollary 2, degeneracy | **ADEQUATE** |
| `sd_not_weaklyAwesome` | L682 | Corollary 2, symmetric difference | **ADEQUATE** |
| `IsAwesome.weakly` | L691 | Supporting implication | **ADEQUATE** |
| `dgn_not_awesome` | L693 | Corollary 2, degeneracy | **ADEQUATE** |
| `sd_not_awesome` | L695 | Corollary 2, symmetric difference | **ADEQUATE** |
| `sigma_value` | L743 | Lemma 3’s value formula, P87 | **ADEQUATE** |
| `sigma_weaklyAwesome` | L823 | Theorem 4, weak awesomeness | **ADEQUATE** |
| `sigma_not_awesome` | L769 | Theorem 4, failure of awesomeness | **ADEQUATE** |
| `exists_weaklyAwesome_not_awesome` | L877–878 | Existence consequence of Theorem 4 | **ADEQUATE** |

### Theorem 1

The Lean statement requires one graph satisfying **both** independence lower bounds and **both** hereditary clique bounds. It does not replace the simultaneous witness by separate graphs.

Its differences from P29–31 strengthen or harmlessly extend the statement:

- Lean permits every \(k\in\mathbb N\), including \(k=0\), whereas the report starts at \(k=1\).
- Natural subtraction makes `k - 2` zero for \(k\le2\). Since the independence variant is nonnegative, this is equivalent to the report’s inequality in those cases.
- Lean requires the symmetric-difference bound for all induced subgraphs, including those with fewer than two vertices. Their symmetric-difference value is zero, so the extra cases hold automatically.

There is no hidden nonemptiness hypothesis on `G`. For the report’s \(k\ge1\), the positive degeneracy independence lower bound excludes null and singleton witnesses.

### Null graphs and zero values

The explicit fallback family for `dgn` at L100 makes both degeneracy values zero on the null graph. The fallback for `sd` at L134 makes both symmetric-difference values zero on null and singleton graphs.

Also,

\[
\sigma(\varnothing)=\min(0,2^0)=0,
\]

as required by `sigma_value`. The admissible family is nonempty because it contains the empty vertex set.

### Lemma 3’s monotonicity corollary

There is **no separate declaration** asserting that `sigma.value` is monotone under induced subgraphs.

**PROVED.** This corollary follows immediately from `sigma_value`, cardinality monotonicity, and `omega_ind_le` at L255–259:

\[
\begin{aligned}
\sigma(G[S])
&=\min\bigl(|S|,2^{\omega(G[S])}\bigr)\\
&\le \min\bigl(|V(G)|,2^{\omega(G)}\bigr)
=\sigma(G).
\end{aligned}
\]

Thus no mathematical gap remains, but the corollary is not separately stated and proved as a Lean theorem.

### The condition \(t\ge2\)

The condition at P97 belongs to the remark that \(\sigma\) is **not inheritable**. That remark is explicitly excluded from the formalisation by R39.

Theorem 4’s non-awesomeness witness only needs \(t\ge1\), as at P93. The definition `cliqueAndPoints` at L762–767 supplies the intended clique together with isolated vertices, and its use at L772 chooses \(t=m+1\). No missing \(t\ge2\) hypothesis weakens a requested declaration.

## 5. README accuracy

| README location | Verdict | Assessment |
|---|---|---|
| R3, R34–37: formalised results | **ADEQUATE**, with clarification | The principal statements are correctly identified. Mention that Lemma 3’s monotonicity corollary has no separate Lean declaration. |
| R5: no `sorry` or `native_decide` | **ADEQUATE** | Neither token occurs in the reviewed file. |
| R5, R58: axioms and compilation | **ADEQUATE as reported; not independently rerun** | L882–885 contain the four advertised `#print axioms` commands. I did not rerun Lean; the successful compilation and axiom output are supplied evidence from the request. |
| R15–28: definitions | **ADEQUATE** | The encoding descriptions are accurate. The class-closure and Ramsey explanations above would make the equivalence to [1] more explicit. |
| R39: exclusions | **ADEQUATE** | The other two examples, non-inheritability of \(\sigma\), the general converse implication, and the random construction are not formalised. |
| R43–45: proof differences | **ADEQUATE** | The full permutation group is used at L653–654; `exists_leaf` at L386–387 replaces the cycle argument; L825 and L867–874 use exponential domination to finish the polynomial argument. |
| R49–50: versions | **ADEQUATE to the extent checked** | The available Mathlib checkout’s HEAD matches the stated commit `0df444a360eaa60ab8c11dca51a86af692955474`. No compilation was performed in this review. |
| R7: review status | **DIFFERENT (harmless; metadata update needed)** | The statement that no other system has reviewed the file should be updated after incorporating this review. |
| R3: relative report link | **INADEQUATE in the supplied frozen bundle** | The target `../paper.md` is absent from that bundle. Restore the target or correct the link when packaging it. This does not affect mathematical fidelity. |

## Verification scope

**PROVED:** The equivalence arguments above explain the harmless definitional differences without assuming monotonicity of arbitrary hyperparameters.

**NUMERICAL:** An independent program written from the graph definitions checked all **1,100 labelled simple graphs with \(0\le |V|\le5\)** and their **33,867 induced vertex sets**. It found no failures in the \(\sigma\) value formula, null/singleton conventions, the inequalities between independence variants and cardinality values, or induced-subgraph monotonicity for the three concrete parameters. These finite checks do not establish the unboundedness results or verify Lean compilation.

**CONJECTURE/HEURISTIC:** None is needed for the fidelity verdict. No novelty claim is made.
