# ANS-842 — Lean fidelity review of the additions to `Awesome.lean`

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about [Awesome.lean](../papers/degeneracy-symmetric-difference-not-awesome/lean/Awesome.lean), which is included unchanged, and about an earlier version of its README. The line numbers of the text refer to version 1 of AMR-2026-101. The two sentences of the README were corrected afterwards. The program of the reviewer is not included. In this copy the request number in the title is replaced. Nothing else was changed. SHA-256 of the original report: `b5e4d839415e771cf6b8a6baa239b748fc6526720a044431bea08934c2d38be6`.

**All seven requested theorems are ADEQUATE.** Together they cover every assertion of Theorem 5 and both awesomeness conclusions of §4.3. `IsInheritable` is **ADEQUATE**. `IsStronglyInheritable` is **DIFFERENT (harmless)** because it implements exactly the `maxmin` branch of the original definition, which is the branch applicable to \(\tau\).

The README’s list of omissions is accurate. Its opening sentence overstates the coverage of §4.3, and its description of the proof of Theorem 5 needs a small qualification.

## Scope and sources

I diffed the two frozen files. The original 885 lines are retained in order. The additions in the 1,450-line version are line 21, lines 881–1437, and lines 1444–1450. The SHA-256 of the reviewed `Awesome.lean` is `479df87fbd9d48bed733d5f845d4c88b149fab8614aa3f18a2630bf2b2e8db7f`. Both files in the new snapshot match `SHA256SUMS`.

Line numbers below refer to the new `Awesome.lean`, its `README.md`, and the frozen report’s `paper.md`. I checked the original PDF of [1], including the version number on page 1, using the locally available copy. The relevant passages are §§3.1–3.2, Proposition 3.4, §3.5, §5.2.2, Lemma 5.14, and the definition preceding Question 6.5. The version-specific web links were inaccessible, but the [arXiv record for *Awesome graph parameters*](https://arxiv.org/abs/2511.05285) confirms v3. I did not rerun Lean. The build and axiom results are the coordinator’s.

## Verdicts by declaration

| Declaration | Lean lines | Verdict | Comparison |
|---|---:|---|---|
| `IsInheritable` | 1094–1096 | **ADEQUATE** | Both inequalities agree with [1], §5.2.2, p. 18, and report line 97. In particular, the independence inequality has **\(\rho(G-S)\)** on the right, exactly as in [1]. |
| `IsStronglyInheritable` | 1098–1101 | **DIFFERENT (harmless)** | Exactly the `maxmin` clause of [1], §5.2.2, p. 18, and report line 111. The explicit `ρ.opt = .maxmin` excludes the other branch of [1]. The docstring and README line 25 disclose the specialization. |
| `tau_mono` | 1086–1092 | **ADEQUATE** | For every \(S\subseteq T\subseteq V(G)\), it proves \(\tau(G[S])\le\tau(G[T])\). Taking \(T=V(G)\) gives report lines 107–109 up to the canonical isomorphism. Every nested pair is itself an induced-subgraph comparison. |
| `tau_stronglyInheritable` | 1109–1121 | **ADEQUATE** | `tau.opt` is `maxmin` at line 1054. The theorem supplies the required hypergraph after deletion and lifts every one of its edges in the direction required by [1] and report line 111. |
| `tau_inheritable` | 1123–1134 | **ADEQUATE** | Proves both inequalities for all \(G,S\), as asserted at report lines 107 and 111. The proof is direct and requires no general version of Lemma 5.14. |
| `tau_weaklyAwesome` | 1168–1312 | **ADEQUATE** | Gives a uniform bound on \(\alpha\text{-}\tau\) for each polynomially clique-bounded class, as required by report lines 107 and 115–119. The fixed threshold depends only on the polynomial. |
| `tau_not_awesome` | 1159–1166 | **ADEQUATE** | Negates awesomeness as required at report lines 107 and 113. Lines 1136–1157 supply a binding function for all graphs and an unbounded family of independence values. |
| `kappa_weaklyAwesome` | 1408–1436 | **ADEQUATE** | Proves the positive conclusion of report line 123 by bounding every eligible nonempty \(X\) uniformly. This avoids having to define the largest index \(T\). |
| `kappa_not_awesome` | 1395–1406 | **ADEQUATE** | Proves the negative conclusion of report line 123. Line 1386 gives the stated clique bound. Lines 1398–1406 use \(F_{m+1}\) to exceed any proposed bound \(m\). Only a lower bound on \(\alpha\text{-}\kappa(F_{m+1})\) is needed. |

## Why the definitions and statements agree

### The two hyperparameters

The underlying definitions at Lean lines 31–49 and 54–77 implement finite simple graphs, induced subgraphs and the two optimizations of [1], §3.2, pp. 6–7. The independence variant changes the weight to \(\alpha(G[X])\) while retaining the same optimization and family. Applying `Hyper.iso` to the inverse isomorphism gives the reverse inclusion needed for equality of families.

For \(\tau\), adjacency extended by equality is an equivalence relation precisely when `IsCluster` at line 983 holds. Indeed, symmetry comes from the simple graph, and line 983 supplies transitivity when the endpoints differ. Its equivalence classes are cliques with no edges between classes. Conversely, every disjoint union of cliques satisfies that condition. `Bad` at line 986 includes nonemptiness and the strict inequality \(|V|<2^\omega\). Thus the empty graph is good, and equality at the threshold is good. `hit` at line 1038 and `tau` at lines 1053–1065 give exactly the sets \(\mathcal M_J\) and their `maxmin` optimization from report lines 101–105. In particular, \(J\) itself is always feasible, including \(J=\varnothing\) (lines 1040–1043).

For \(\kappa\), `copies` at lines 932–939 makes distinct vertices adjacent exactly when their first coordinates agree. `full` at lines 1323–1324 admits the empty set or an **induced** copy of \(2^{t-1}K_t\) with \(t\ge1\). `kappa` at lines 1334–1346 uses `minmax` over the singleton family containing that hypergraph. Thus both weights take the maximum over precisely the sets in report line 123. The explicit lower bound on \(t\) excludes a spurious \(t=0\) witness, and the empty set gives both values zero on the null graph.

### Inheritability and strong inheritability

For each \(G,S\), [1], §5.2.2, p. 18, specializes \(\lambda\) to cardinality and independence. Lean lines 1095–1096 give exactly

\[
\rho(G)\le \rho(G-S)+|S|,
\qquad
(\alpha\text{-}\rho)(G)\le \rho(G-S)+\alpha(G[S]).
\]

For `maxmin`, the source requires
\[
\forall\mathcal H\in\mathcal F_G\quad
\exists\mathcal H'\in\mathcal F_{G-S}\quad
\mathcal H'\subseteq\{Y\setminus S:Y\in\mathcal H\}.
\]
Line 1101 maps \(X'\) along the subtype inclusion at line 195 so that the two sides of the equality live in \(V(G)\). This preserves the quantifier order and the direction of inclusion. The `minmax` clause of [1] starts with a hypergraph over \(G-S\) and requires the opposite inclusion for a suitable hypergraph over \(G\). Lean’s predicate would reject even a strongly inheritable `minmax` example such as the clique number in [1], Proposition 5.11. This explains the limited definition verdict. It causes no loss for \(\tau\).

For an independent check, take \(\mathcal H=\mathcal M_J\) and \(\mathcal H'=\mathcal M_{J\setminus S}\) in \(G-S\). After identifying surviving vertices with their originals, put \(Y=X'\cup(J\cap S)\). Then \(J\setminus Y=(J\setminus S)\setminus X'\) and \(Y\setminus S=X'\). Choosing an \(X'\) of minimum cardinality gives \(|X'|\le\tau(G-S)\). Every independent set in \(G[Y]\) has at most \(|X'|\) vertices outside \(S\) and at most \(\alpha(G[S])\) inside. This proves both bounds after maximizing over \(J\), precisely the argument implemented at lines 1103–1134.

### The class quantifiers in [1]

There are three differences of presentation in the inherited predicates at Lean lines 80–89. All are harmless for the seven theorems.

1. **Induced subgraphs and graph classes.** In [1], §3.1, pp. 4–6, a graph class is isomorphism-closed, and boundedness applies to every induced subgraph of every member. Lean allows any `Set FinGraph` and bounds `ρ.alpha` on its members. To derive the source conclusion, apply the Lean implication to the hereditary closure of the class. Its binding function still works because an induced subgraph of an induced subgraph is isomorphic to an induced subgraph of the original graph. Conversely, close any Lean set under isomorphism and apply the source implication. The parameter values are isomorphism-invariant, and the resulting bound covers the original members. This argument needs no monotonicity of \(\alpha\text{-}\rho\).
2. **Binding functions.** The source asks for a nondecreasing function. An arbitrary Lean witness \(f\) can be replaced by \(n\mapsto\max_{i\le n}f(i)\). For a polynomial \(\sum_i a_i x^i\), the natural coefficients \(\lceil |a_i|\rceil\) give a nondecreasing polynomial majorant on natural inputs. Conversely, `Polynomial ℕ` already gives an admissible polynomial. At clique number zero both examples have value zero.
3. **Implication versus equivalence.** [1], §3.5, p. 10, and the definition before Question 6.5, p. 29, use equivalences. Proposition 3.4, p. 9, supplies the reverse implication for every basic hyperparameter, even with a polynomial bound. Hence the forward implications in Lean suffice for the positive claims. For each negative claim the file exhibits the class of all graphs with a binding function and unbounded independence variant, directly refuting the equivalence. The README correctly identifies the general converse as external to the formalization.

### Proofs and the extent of §4.3

For `tau_weaklyAwesome`, set \(k=e+1\) and \(n=P(k)+1\), with \(nk\le2^e\) as in lines 1170–1179. If for some \(J\) every feasible deletion has independence number greater than \(2^e\), then \(G[J]\) is bad and has an independent set of size greater than \(2^e\), using the feasible deletion \(J\). A largest subset \(K\subseteq J\) with clique number at most \(e\) therefore has more than \(2^e\) vertices and is good. Consequently \(J\setminus K\) contains \(n\) independent vertices. Maximality of \(K\) puts each of them in a \(k\)-clique inside \(J\). The cluster property puts those cliques in distinct components. Their union has at most \(2^e\) vertices, and deleting fewer than \(n\) vertices leaves a \(k\)-clique, hence a bad graph. This forces \(\tau\ge n>P(k)\) on an induced subgraph of clique number \(k\). The bound \(2^e\) is uniform over the class. This verifies the change from report lines 115–119.

For \(\kappa\), `full_spec` at lines 1373–1381 computes \(|X|\) and \(\omega(G[X])\) for an individual copy. `kappa_le` at lines 1386–1393 proves the global upper bound. Lines 1414–1436 apply the polynomial hypothesis to \(G[X]\) itself, obtain \(t2^{t-1}\le P(t)\), bound \(t\), and use \(\alpha(G[X])\le |X|\). Lines 1400–1405 use one vertex per component for the lower bound on the counterexamples. These arguments establish the two requested conclusions without proving the exact formulas for general \(G\) or even stating the exact equality for \(\alpha\text{-}\kappa(F_t)\).

## README verdict

- **ADEQUATE — lines 24–26 and 41–42.** The definitions table identifies the `maxmin` restriction, and the theorem table lists exactly the five conclusions for \(\tau\) and two for \(\kappa\).
- **ADEQUATE — line 44.** The omissions are described accurately. In particular, `full_spec` and `kappa_le` do not establish the two formulas in terms of the largest \(T\) or their monotonicity. `tau_inheritable` proves the special case directly. The file also omits the general Lemma 5.14, Proposition 3.4, the remark about \(\sigma\), and the random construction.
- **Overbroad — line 3.** The phrase “the statements of Section 4.3” includes claims expressly excluded at line 44. Replace it with “the conclusions of Section 4.3 that \(\kappa\) is weakly awesome and is not awesome.”
- **Minor wording correction — line 51.** “Every vertex outside of K” needs the ambient set \(V(H)=J\). The Lean assertion at lines 1214–1232 concerns \(x\in J\setminus K\). A precise replacement is “Every vertex of \(V(H)\setminus K\) lies in a \(k\)-clique of \(H\).”

## Independent finite check

I enumerated all **1,100 labelled simple graphs on 0 through 5 vertices** from adjacency masks, recognizing cluster graphs by testing completeness of each connected component. For every vertex subset I checked monotonicity of \(\tau\), both inheritance inequalities, and the strong-inheritance inclusion for every \(J\). I also checked the two \(\kappa\) values on every induced subgraph against the possible nonempty witnesses in this range, \(F_1=K_1\) and \(F_2=2K_2\), including the null case separately. All checks passed. The unboundedness and polynomial assertions rest on the arguments above.
