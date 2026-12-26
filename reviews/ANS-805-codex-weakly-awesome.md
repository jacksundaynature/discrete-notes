# A weakly awesome basic hyperparameter that is not awesome

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is not a review but an answer to a question. It is the source of Section 4.3 of [AMR-2026-101](../papers/degeneracy-symmetric-difference-not-awesome/paper.md). The programs and data of the author of this report are not included. In this copy this note is added. Nothing else was changed. SHA-256 of the original report: `72f72e3f749342af12f5472e29aee4154815552f71d58461de22fbbb962a7ccc`.

**PROVED.** Such a basic hyperparameter exists. The construction below is artificial but satisfies every axiom in arXiv:2511.05285v3. Both its cardinality value and its independence variant are monotone under induced subgraphs.

No novelty is claimed.

## 1. Definitions used

We use the definitions in *Awesome graph parameters*, arXiv:2511.05285v3, Sections 3.1–3.2 and 3.5, and the paragraph preceding Question 6.5:

- A hypergraph over \(G\) is a nonempty set of subsets of \(V(G)\).
- A hypermapping assigns each \(G\) a finite nonempty family \(\mathcal F_G\) of such hypergraphs, covariantly under every graph isomorphism.
- A basic hyperparameter is \(\rho=(\operatorname{card},\operatorname{opt},\mathcal F)\), where \(\operatorname{opt}\) is either \(\min\max\) or \(\max\min\). Its independence variant replaces \(|X|\) by \(\alpha(G[X])\), retaining the same optimization and hypermapping.
- Awesomeness means that clique-boundedness of \(\rho\) is equivalent to boundedness of \(\alpha\text{-}\rho\). Weak awesomeness replaces clique-boundedness by polynomial clique-boundedness.

All class properties include all induced subgraphs of graphs in the class. Thus we may always pass to the hereditary closure. [Source: version 3, pp. 5–7, 10, 29](https://arxiv.org/pdf/2511.05285v3).

## 2. Construction

For each integer \(t\geq1\), let
\[
F_t:=2^{t-1}K_t,
\]
the disjoint union of \(2^{t-1}\) copies of \(K_t\). Consequently,
\[
|V(F_t)|=t2^{t-1},\qquad
\omega(F_t)=t,\qquad
\alpha(F_t)=2^{t-1}.                                      \tag{1}
\]

For every finite graph \(G\), define
\[
\mathcal H_G
:=
\{\varnothing\}
\;\cup\;
\bigl\{X\subseteq V(G):
G[X]\cong F_t\text{ for some integer }t\geq1\bigr\}.
\]
Set
\[
\mathcal F_G:=\{\mathcal H_G\},
\qquad
\rho:=(\operatorname{card},\min\max,\mathcal F).
\]

Since the outer family has one member, the two associated values are simply
\[
\rho(G)=\max_{X\in\mathcal H_G}|X|,
\qquad
a(G):=(\alpha\text{-}\rho)(G)
=\max_{X\in\mathcal H_G}\alpha(G[X]).                       \tag{2}
\]

Thus \(\rho\) measures the largest order of an induced subgraph belonging to the explicitly prescribed family \(\{F_t:t\geq1\}\), with value zero if none exists.

## 3. Every basic-hyperparameter axiom is satisfied

**PROVED.**

1. **The annotated parameter is cardinality.**  
   We use \(\operatorname{card}(G,X)=|X|\), which is integer-valued and invariant under every annotated graph isomorphism.

2. **The optimization is permitted.**  
   We use \(\min\max\).

3. **Each \(\mathcal H_G\) is a hypergraph over \(G\).**  
   Every member is a subset of \(V(G)\). It is nonempty because it contains \(\varnothing\). Empty hyperedges are permitted by the paper’s definition.

4. **Each \(\mathcal F_G\) is finite and nonempty.**  
   It is the singleton family \(\{\mathcal H_G\}\). Moreover, \(\mathcal H_G\subseteq 2^{V(G)}\), so its maxima are over finite nonempty sets.

5. **The hypermapping has the required covariance.**  
   Let \(f:G\to G'\) be any isomorphism. For every \(X\subseteq V(G)\),
   \[
   G[X]\cong G'[f(X)].
   \]
   Therefore
   \[
   X\in\mathcal H_G\iff f(X)\in\mathcal H_{G'}.
   \]
   The reverse direction also follows by applying \(f^{-1}\). Hence
   \[
   \mathcal H_{G'}=\{f(X):X\in\mathcal H_G\},
   \]
   which gives exactly the covariance required of \(\mathcal F\).

6. **The independence variant uses the same hypermapping.**  
   Equation (2) replaces cardinality by the invariant annotated parameter \(\alpha(G[X])\), without changing \(\operatorname{opt}\) or \(\mathcal F\).

For the empty graph, \(\mathcal H_G=\{\varnothing\}\), and both values in (2) are zero. For every nonempty graph, singleton sets are admissible because \(F_1=K_1\).

These checks establish that \(\rho\) is a basic hyperparameter under the exact stated definitions.

## 4. Exact values and induced-subgraph monotonicity

**PROVED.** For a nonempty graph \(G\), put
\[
T(G):=\max\{t\geq1:F_t\text{ is an induced subgraph of }G\}.
\]
This maximum exists: \(t=1\) is available, and an induced \(F_t\) requires \(t2^{t-1}\leq |V(G)|\).

Both \(t2^{t-1}\) and \(2^{t-1}\) increase strictly with \(t\). Equations (1)–(2) therefore give
\[
\boxed{\rho(G)=T(G)2^{T(G)-1},\qquad
a(G)=2^{T(G)-1}.}                                        \tag{3}
\]

If \(H\) is an induced subgraph of \(G\), every admissible subset of \(V(H)\) is also admissible in \(G\), with the same induced graph. Consequently,
\[
\rho(H)\leq\rho(G),\qquad a(H)\leq a(G).                  \tag{4}
\]

In particular, the construction does not depend on nonmonotone behavior.

## 5. The hyperparameter is weakly awesome

**PROVED.** We prove the required equivalence for an arbitrary graph class \(\mathcal C\). Write \(\overline{\mathcal C}\) for its hereditary closure.

### Bounded independence variant implies polynomial clique-boundedness

Suppose \(a(G)\leq M\) for every \(G\in\overline{\mathcal C}\), choosing \(M\geq1\). For nonempty \(G\), equation (3) gives
\[
T(G)\leq 1+\log_2 M,
\]
and hence
\[
\rho(G)=T(G)a(G)
\leq M(1+\log_2 M).
\]
The empty graph has value zero.

Thus \(\rho\) is actually bounded on \(\overline{\mathcal C}\), so a constant polynomial is a clique-binding function.

### Polynomial clique-boundedness implies bounded independence variant

Suppose a polynomial \(p\) satisfies
\[
\rho(H)\leq p(\omega(H))
\qquad\text{for every }H\in\overline{\mathcal C}.           \tag{5}
\]

Whenever a nonempty \(G\in\overline{\mathcal C}\) has \(T(G)=t\), it contains an induced \(F_t\). Therefore \(F_t\in\overline{\mathcal C}\).

We have \(T(F_t)=t\): the graph contains itself, while any induced \(F_s\) would require \(s\leq\omega(F_t)=t\). Applying (3) and then (5),
\[
t2^{t-1}=\rho(F_t)\leq p(\omega(F_t))=p(t).               \tag{6}
\]

Only finitely many positive integers satisfy (6). Indeed, for suitable \(C>0\) and integer \(d\geq0\),
\[
|p(t)|\leq Ct^d\quad(t\geq1),
\]
whereas
\[
\frac{t2^{t-1}}{Ct^d}\longrightarrow\infty.
\]

Consequently \(T(G)\) is bounded throughout \(\overline{\mathcal C}\). Equation (3) now bounds \(a(G)\) there.

Both implications hold for every graph class. Hence **\(\rho\) is weakly awesome**. \(\square\)

## 6. The hyperparameter is not awesome

**PROVED.** Every graph class has clique-bounded \(\rho\).

For a nonempty graph \(G\), an induced \(F_{T(G)}\) contains a clique of order \(T(G)\). Thus
\[
T(G)\leq\omega(G).
\]
Using (3) and the increasing function \(t\mapsto t2^{t-1}\),
\[
\boxed{\rho(G)\leq
\omega(G)\,2^{\omega(G)-1}.}                              \tag{7}
\]
Define the right-hand binding function to be zero at clique number zero. It is nondecreasing, and (7) holds for every graph, including every induced subgraph.

However, equation (3) gives
\[
a(F_t)=2^{t-1}\longrightarrow\infty.
\]
Thus the class of all graphs has clique-bounded \(\rho\) and unbounded \(\alpha\text{-}\rho\). This disproves awesomeness.

The hereditary class of all disjoint unions of cliques already witnesses the same failure, since it contains every \(F_t\). \(\square\)

## 7. Naturality and scope

This is an **artificial example**. The prescribed exponential relationship between clique order and number of components is chosen to separate arbitrary binding functions from polynomial ones. No claim is made that \(\rho\) is a previously studied or especially useful graph parameter.

Nevertheless, its definition is a fixed induced-subgraph maximization problem. It uses ordinary cardinality, is defined on every finite graph, is isomorphism-invariant, and is monotone under induced subgraphs. The independence variant is obtained by the paper’s prescribed replacement of the annotated parameter.

Writing \(\mathcal P_\rho\) for polynomial clique-boundedness, the proofs establish the stronger description
\[
\boxed{
\mathcal B_\rho
=
\mathcal B_{\alpha\text{-}\rho}
=
\mathcal P_\rho
\subsetneq
\mathcal C_\rho
=
\{\text{all graph classes}\}.
}
\]

## 8. Finite verification and earlier-answer search

**COMPUTED.** A direct subset-enumeration program checked the value formulas (3) and the bound (7) on:

- all **1,100 labeled graphs** of orders \(0\) through \(5\);
- all **272 isomorphism types of disjoint unions of cliques** of orders \(0\) through \(12\).

For the second collection, the program also compared direct enumeration with the independent criterion
\[
F_t\leq_{\mathrm{ind}} K_{s_1}\sqcup\cdots\sqcup K_{s_r}
\iff
|\{i:s_i\geq t\}|\geq2^{t-1}.
\]
All checks passed. These finite checks are supplementary; the existence result follows from the proofs above.

**Earlier-answer search.** On **2026-12-26 JST**, before constructing the example, I searched topic phrases including `"weakly awesome" hyperparameter` and `"weakly awesome" "not awesome"`. Subsequent searches included construction, answer, and solution terms, and searches restricted to arXiv, OEIS, GitHub’s `the-omega-institute/trureturing`, and `lefttosolve2/open-math-agents`. The searches located the source paper but no earlier answer to this existence question. These were limited web-index searches, not exhaustive repository or literature audits.

**CONJECTURED.** None. The existence claim above is proved, and no novelty is claimed.