**Referee report**

All line references are to the submitted `NOTE.md`. The graph model is finite, simple, connected, and undirected, with independent rate-1 vertex clocks.

| Item | Verdict |
|---|---|
| 1. Tree bound, including Lemma T and equality | **PROVED / CORRECT** for \(n\ge3\) |
| 2. Pull-only bound and stated extremal graphs | **PROVED / CORRECT** |
| 3. Push&pull bound, including loss charging | **PROVED / CORRECT** |
| 4. Reduction to expected completion time and identification with \(\operatorname{ast}_a\) | **CORRECT**, with the distinctions below |
| 5. Computational checks | **PASS within the rerun ranges stated below** |

No theorem-level gap or counterexample was found. The charging argument is valid; its non-overlap justification is expanded below.

**1. Theorem 1: PROVED / CORRECT — lines 16–28.**

Root the tree at the starting vertex. Every admissible infection order respects the parent relation.

For a vertex \(u\) with children entering in order \(x_1,\ldots,x_c\), all edges from \(u\) to its remaining children are boundary edges immediately before each child enters. Consequently, the transition costs assigned to these children satisfy the bound in lines 16–17.

The sorting step is also correct. Among subsets of \(m\) child degrees, the sum of reciprocal degrees is smallest for the \(m\) largest degrees. Thus, writing \(D_1\ge\cdots\ge D_c\), their total assigned cost is at most
\[
S(d;D)=
\sum_{m=1}^{c}
\frac{1}{m/d+\sum_{i=1}^{m}D_i^{-1}}.
\]

Here is verification of every case of Lemma T.

For \(c=1\), the exact difference is
\[
\frac{D+1}{3}-\frac{2D}{D+2}
=
\frac{(D-1)(D-2)}{3(D+2)}.
\]
It is nonnegative for positive integral \(D\), with equality exactly at \(D=1,2\).

For \(c=2\), put \(a\ge b\ge1\) and \(q=2/3+1/a\). Increasing \(b\) from \(1\) changes the second summand by
\[
\frac{1}{q+1/b}-\frac{1}{q+1}
=
\frac{b-1}{(bq+1)(q+1)}.
\]
For \(b\ge2\), the denominator is at least \(35/9>3\), so this increase is strictly less than \((b-1)/3\). It therefore suffices to consider \(b=1\). In that case,
\[
\frac{a+3}{3}
-\frac{3a}{a+3}
-\frac{3a}{5a+3}
=
\frac{(a-3)(5a^2-6a-9)}
     {3(a+3)(5a+3)}.
\]
The numerator is \(20,1,0\) at \(a=1,2,3\), respectively, and is positive for every integer \(a\ge4\). Equality occurs exactly at \((a,b)=(3,1)\). Integrality is essential here, as the note states.

For \(c=3\), the concavity assertion in line 26 is correct. For
\[
f(D)=\frac{1}{a+\sum_i D_i^{-1}},\qquad a>0,
\]
write \(h=a+\sum_iD_i^{-1}\). Its second directional derivative is
\[
D^2f(D)[z,z]
=
\frac{2}{h^3}
\left[
\left(\sum_i\frac{z_i}{D_i^2}\right)^2
-h\sum_i\frac{z_i^2}{D_i^3}
\right]\le0
\]
by Cauchy–Schwarz. This applies to each summand of \(S\).

At \(p=(7/2,13/10,1)\), the tangent slopes are exactly
\[
\frac{6172361358736}{18784812881025},\qquad
\frac{26710821200}{83488057249},\qquad
\frac{132496}{1042441}.
\]
They are respectively less than \(329/1000,320/1000,128/1000\), hence less than \(1/3\). The tangent plane evaluated at \((1,1,1)\) equals
\[
\frac{7321765354138}{3756962576205}<\frac{39}{20}<2.
\]
Therefore, for every \(D_i\ge1\),
\[
S(D)\le S(p)+\nabla S(p)\cdot(D-p)
<2+\frac13\sum_i(D_i-1)
=\frac13\sum_i(D_i+1).
\]

For \(c\ge4\), the weighted Cauchy–Schwarz argument in line 27 gives
\[
S\le(c+1)C_c+\sum_{i=1}^{c}k_iD_i,
\]
where
\[
C_c=\sum_{m=1}^{c}\frac{m}{s_m^2},\qquad
k_i=e_i^2\sum_{m=i}^{c}s_m^{-2},
\]
and
\[
e_i=\frac{9i^2-9i+11}{10},\qquad
s_m=\frac{3m(m^2+6)}{10}.
\]
The weights sum to one because \(s_m=m+\sum_{i\le m}e_i\).

I independently verified the finite certificates using exact rational arithmetic. Define
\[
\overline C=
\sum_{m=1}^{60}\frac{m}{s_m^2}
+\frac{25}{9\cdot60^4}.
\]
The integral tail bound gives \(C_\infty\le\overline C<31/100\).

For \(i=1,\ldots,8\), upper bounds for the infinite versions of \(k_i\), obtained using
\[
e_i^2\left(\sum_{m=i}^{60}s_m^{-2}
+\frac{20}{9\cdot60^5}\right),
\]
are strictly below
\[
\frac1{1000}(318,299,326,316,289,261,234,211).
\]
All are below \(1/3\). For \(i\ge9\), the note’s analytic estimate gives
\[
k_i\le9\left(\frac1{i^2}+\frac1{5i}\right)
\le\frac{14}{45}<\frac13.
\]

Since \(D_i\ge1\), it remains to prove
\[
g(c)=\frac{2c}{3}-(c+1)C_c-\sum_{m=1}^{c}t_m>0,
\qquad
t_m=s_m^{-2}\sum_{i=1}^{m}e_i^2.
\]
The base value is
\[
g(4)=\frac{7739341}{192099600}>\frac1{25}.
\]
The increment identity is
\[
g(m)-g(m-1)
=
\frac23-C_m-\frac{m^2}{s_m^2}-t_m.
\]
Using \(\overline C\), the lower estimates for \(m=5,6,7,8\) are all greater than \(87/1000\).

For the remaining range, \(e_i^2\le81i^4/100\) for \(i\ge2\), with an excess of \(2/5\) at \(i=1\). Hence
\[
t_m\le
9\left(\frac1{5m}+\frac1{2m^2}+\frac1{3m^3}\right)
+\frac{40}{9m^6}.
\]
This bound and \(m^2/s_m^2\) decrease with \(m\). Evaluating their bounds at \(m=9\), together with \(\overline C\), yields
\[
g(m)-g(m-1)>\frac{12}{125}=0.096
\qquad(m\ge9).
\]
Thus the induction proving \(g(c)>0\) is valid.

The program’s lower estimate here is approximately \(0.0963626866\). The displayed \(0.0964\) in line 27 is rounded; \(>0.096\) is a convenient rigorous replacement.

The root argument and final summation in lines 19–20 are correct. For root degree \(c\ge2\), the root inequality is strict. For root degree one, its child has degree \(D\ge2\), and
\[
\frac{D}{D+1}\le\frac D3,
\]
with equality exactly when \(D=2\). Summing gives
\[
\sum_{k=1}^{n-1}\frac1{A(S_k)}
\le
\frac13\sum_{x\ne v_1}(d(x)+1)
+\frac{d(v_1)-2}{3}
=n-\frac53.
\]

Equality forces the root to have degree one and its child degree two. The equality conditions for each subsequent degree-two vertex force its child to have degree one or two. Therefore no branching can occur, and the tree is a path started at an endpoint. Conversely, that path has cost
\[
\frac23+(n-3)+\frac23=n-\frac53.
\]

For precision, Lemma T’s equality statement should specify \(c\ge1\): a leaf has \(c=0\) and contributes the trivial equality \(0=0\). This does not affect the proof.

**2. Theorem 2: PROVED / CORRECT — lines 30–32.**

Let
\[
\Phi(S)=|B|+2|R|.
\]
When \(v\in B\) becomes informed, exactly its \(N(v)\) neighbours in \(R\) move into the boundary. Therefore
\[
\Phi(S)-\Phi(S\cup\{v\})=1+N(v).
\]

Writing \(k=|B|\), the inequalities in line 31 give
\[
q_v=\frac{i(v)}{i(v)+b(v)+N(v)}
\ge\frac1{1+b(v)+N(v)}
\ge\frac1{k+N(v)},
\]
and
\[
q_v(1+N(v))\ge\frac1k.
\]
Thus the expected decrease of \(\Phi\) per unit time is at least one.

This can be justified by finite backward induction without any stopping-time assumption. If \(F(S)\) denotes expected remaining time and \(A=\sum_vq_v\), then
\[
F(S)=\frac1A+\sum_{v\in B}\frac{q_v}{A}F(S\cup\{v\}).
\]
Assuming the bound at larger informed sets gives
\[
F(S)\le
\Phi(S)+
\frac{1-\sum_vq_v(1+N(v))}{A}
\le\Phi(S).
\]
The terminal case is \(F(V)=\Phi(V)=0\). Hence
\[
F(\{v_1\})\le2(n-1)-d(v_1)\le2n-3.
\]

The equality classification in line 32 is also correct. Equality in the final bound first requires \(d(v_1)=1\). Every reachable nonterminal state must then have drift exactly one: every admissible finite infection sequence has positive probability, so strict drift at a reachable state would make the expectation strictly smaller.

The equality conditions at a state are precisely
\[
b(v)=k-1,\qquad
i(v)=1\ \text{or}\ b(v)+N(v)=0,\qquad
k=1\ \text{or}\ N(v)=0.
\]

If \(k\ge2\), these conditions imply that \(B\) is a clique, no edge joins \(B\) to \(R\), and every boundary vertex has exactly one informed neighbour. Connectivity forces \(R=\varnothing\). If \(k\ge3\), after one boundary vertex enters, the remaining boundary has size at least two and informed degree two, contradicting equality. Thus such a state can have only \(k=2\).

Before that terminal pair, the boundary is a singleton. While uninformed vertices remain beyond it, equality requires exactly one informed neighbour. Its entry therefore either continues the path through one new boundary vertex or exposes the final two adjacent vertices. These possibilities give exactly:

- the path started at an endpoint;
- for \(n\ge4\), a path with the additional edge \(x_{n-2}x_n\), started at \(x_1\).

Both attain \(2n-3\). For the second graph, the successive expected waiting times sum to
\[
2(n-4)+3+1+1=2n-3.
\]

**3. Theorem 3: PROVED / CORRECT — lines 35–41.**

The potential and loss identity in line 35 are valid in expectation; the justification is given under item 4.

For \(k\ge2\),
\[
\frac{1+N/2}{k+N}\ge\frac1k,
\]
so the pull contribution alone gives drift at least one. Thus \(L\le0\).

For a singleton boundary \(B=\{v\}\) with \(i(v)\ge2\),
\[
L\le\frac{i+N}{i}-1-\frac N2
=\frac Ni-\frac N2\le0.
\]

It remains to consider \(i(v)=1\). Let \(u\) be its informed neighbour, \(\delta=d(u)\), and \(M=d(v)=N+1\). There is exactly one boundary edge, so
\[
A=\frac1\delta+\frac1M,
\qquad
L=\frac{\delta M}{\delta+M}-\frac M2-\frac12.
\]
With
\[
\kappa=\frac32-\sqrt2,
\]
the local bound follows from the exact identity
\[
\kappa\delta-
\left(\frac{\delta M}{\delta+M}-\frac M2\right)
=
\frac{(M-(\sqrt2-1)\delta)^2}{2(M+\delta)}
\ge0.
\]
Therefore
\[
L\le\kappa\delta-\frac12.
\]

The charging step in lines 38–40 does not double count. The following makes that explicit.

List all visited singleton-boundary states as
\[
S_1\subsetneq\cdots\subsetneq S_t,
\qquad B(S_j)=\{v_j\}.
\]
Put \(S_0=\varnothing\),
\[
D_j=S_j\setminus S_{j-1},\qquad m_j=|D_j|.
\]
These blocks are disjoint, and
\[
\sum_jm_j=|S_t|\le n-1.
\]
The first block includes the starting vertex; this causes no problem because the last singleton-boundary state still omits at least one vertex.

Consider a positive loss at \(S_j\). Its boundary vertex has a unique informed neighbour \(u\).

If \(j=1\), or \(u\ne v_{j-1}\), then \(u\) has no neighbour in \(S_{j-1}\). For \(j\ge2\), this follows because \(v_{j-1}\) was the unique vertex outside \(S_{j-1}\) adjacent to it, and \(v_{j-1}\) must have entered before the later state \(S_j\). Consequently, all neighbours of \(u\) belong to
\[
(D_j\setminus\{u\})\cup\{v_j\},
\]
so \(\delta\le m_j\). Charge this loss only to block \(D_j\).

Otherwise \(u=v_{j-1}\). Its neighbours lie among its \(i(v_{j-1})\) old informed neighbours, \(D_j\setminus\{u\}\), and \(v_j\). Hence
\[
\delta\le i(v_{j-1})+m_j.
\]

If \(i(v_{j-1})=1\), then
\[
L(S_j)\le\kappa m_j+\kappa-\frac12<\kappa m_j,
\]
so again only \(D_j\) is needed.

If \(i(v_{j-1})\ge2\), then \(L(S_{j-1})\le0\). Moreover, \(v_{j-1}\) has no neighbour in \(S_{j-2}\): otherwise it would equal the earlier unique boundary vertex \(v_{j-2}\), which has already entered \(S_{j-1}\). For \(j=2\), the assertion is immediate from \(S_0=\varnothing\). Thus
\[
i(v_{j-1})\le m_{j-1},
\]
and the loss can be charged to \(D_{j-1}\cup D_j\).

Each block \(D_h\) can therefore be used only by:

- the positive loss at \(S_h\); or
- the positive loss at \(S_{h+1}\), by borrowing its preceding block.

The second possibility requires \(i(v_h)\ge2\), which implies \(L(S_h)\le0\). The two uses are mutually exclusive. No other loss can use \(D_h\).

Therefore, on every admissible trajectory,
\[
\sum_S L(S)^+\le\kappa\sum_jm_j\le\kappa(n-1).
\]
Combining this with the expected potential identity gives
\[
a(G,v_1)
\le
\frac32(n-1)-\frac{d(v_1)}2+\kappa(n-1)
=
(3-\sqrt2)(n-1)-\frac{d(v_1)}2
<1.586n.
\]

An exact test example exercises the borrowing branch already at \(n=9\). Take a clique on six vertices, a vertex \(w\) adjacent to all six, and edges \(wv,vz\). Inform the six clique vertices first. The consecutive singleton-boundary states are
\[
S_1=K_6,\qquad S_2=K_6\cup\{w\},
\]
with boundary vertices \(w,v\), respectively. Here
\[
i(w)=6,\qquad L(S_1)=-\frac{25}{26},
\qquad L(S_2)=\frac1{18}>0.
\]
The second loss may borrow the first block precisely because the first loss is nonpositive.

**4. Expected completion time and \(\operatorname{ast}_a\): CORRECT.**

Let \(S_k\) be the informed set when exactly \(k\) vertices know the rumour. Poisson thinning and memorylessness imply that, conditional on \(S_k\), the waiting time until the next infection is exponential with rate \(A(S_k)\). Therefore
\[
\mathbb E[T]
=
\mathbb E\left[\sum_{k=1}^{n-1}\frac1{A(S_k)}\right].
\]
Thus the deterministic bound for every admissible order in Theorem 1 bounds the actual expected completion time. This is not a pathwise identity for the random elapsed time.

For a potential \(\Phi\), write
\[
D_\Phi(S)=
\sum_{v\in B}q_v\bigl(\Phi(S)-\Phi(S\cup\{v\})\bigr).
\]
The expected potential drop at the next infection is \(D_\Phi(S)/A(S)\). Since \(\Phi(V)=0\), telescoping in expectation gives
\[
\Phi(\{v_1\})
=
\mathbb E\sum_k\frac{D_\Phi(S_k)}{A(S_k)}.
\]
Consequently,
\[
\mathbb E[T]
=
\Phi(\{v_1\})
+
\mathbb E\sum_k\frac{1-D_\Phi(S_k)}{A(S_k)},
\]
which is exactly line 35. The expectation is essential; the corresponding equality need not hold for each deterministic infection order.

In the paper,
\[
a(G,v)=\mathbb E[\operatorname{ST}_a(G,v)],
\qquad
\operatorname{ast}_a(G)=\max_v a(G,v).
\]
Thus “average” averages over the protocol randomness and then takes the worst starting vertex; it does not mean a uniformly random start. These definitions appear on page 4 of the [paper](https://arxiv.org/pdf/1411.0948).

Since Theorems 1 and 3 hold for every start, they give the stated bounds for \(\operatorname{ast}_a\). In particular, Theorem 3 implies
\[
\operatorname{ast}_a(G)
\le(3-\sqrt2)(n-1)-\frac{\delta(G)}2.
\]
Theorem 2 concerns the pull-only expectation, a different quantity; the usual coupling makes it an upper bound for push&pull as well. None of these statements concerns the paper’s guaranteed spread time.

**5. Checks rerun and independent computations.**

The checks below completed without mathematical violations.

| Check | Actual range | Result |
|---|---|---|
| Independent exact Lemma T certificates | Tangent plane; coefficients \(i=1,\ldots,8\); \(g(4)\); increments \(5,\ldots,8\); analytic-tail certificates | All passed |
| Independent exact Lemma T enumeration | \((c,\max D)=(1,200),(2,120),(3,40),(4,20),(5,14),(6,10)\); 41,368 degree tuples | No violations; exactly the stated equality cases |
| Independent graph generation and exact recurrences | Every connected labeled graph on \(2\le n\le5\) | All drift, expectation, equality, and applicable tree-order checks passed |
| Independent exact recurrences on supplied graph6 lists | 112 graphs on 6 vertices and 853 on 7 vertices | All checks passed |
| Independent charging tests | 35 constructed graph/order cases, \(9\le n\le221\), including up to ten positive borrowing events on one trajectory | Degree bounds and interval ownership passed |
| Original `verifyT.py` | Default exact finite certificates | Reproduced |
| Original `treecheck.py` | 4,000 generated trees, \(3\le n\le40\) | All six violation counts zero; 363 equalities, all endpoint-started paths |
| Original `loss.cpp`, random mode | 6,000 block chains, three orders each; 2,596,359 visited nonterminal states | All four violation counts zero; 8,953 positive-loss states |

The exact graph computations covered 91,435 nonterminal connected states. They used the recurrence
\[
F(S)=
\frac{1+\sum_vq_vF(S\cup\{v\})}{\sum_vq_v}
\]
for both protocols. For trees, a separate recurrence maximized \(\sum1/A\) over all admissible continuations. All starts were checked. Completeness up to isomorphism of the supplied \(n=6,7\) lists was not independently certified.

Negative controls were effective:

- Replacing \(1/3\) by \(8/25\) failed the independent coefficient, \(g(4)\), and tangent-slope certificates.
- Replacing the pull potential weight \(2\) by \(1.95\) produced drift failures in 2,160 tested states.

The small exhaustive graph tests had no positive-loss states, so they do not substantiate the charging argument by themselves. The explicit positive-loss constructions and the ownership proof above address that limitation.

The original random loss run reproduced
\[
\max\frac{\sum L^+}{n-1}\approx0.06456,
\]
attained among its samples at \(n=393\). This is numerical evidence, not an optimality claim. I did not rerun the original exhaustive \(n=8\) graph check, the complete tree collections for \(n=9,\ldots,13\), or the exploratory LP programs.

The independent programs and logs are `check_lemma.py`, `check_lemma.out`, `check_graphs.py`, and `check_graphs.out`. Original-program rerun logs are `rerun_verifyT.out`, `rerun_treecheck.out`, and `rerun_loss_random.out`. All checks were single threaded and used small state tables; peak resident memory was not instrumented.

The sandbox rejected the optional `nice` priority change with `Operation not permitted`. The utility nevertheless continued and produced the completed random-check output above. No fallback invocation bypassing the denied priority change was made.

Final log verification: **2026-12-24 18:22:55 JST**.

The known overlap with the cited paper is its endpoint-path formula \(\operatorname{ast}_a(P_n)=n-5/3\) in §2.3 and its pull-based \(4n\) upper bound in Theorem 1 and §3.2. See [Acan–Collevecchio–Mehrabian–Wormald](https://arxiv.org/pdf/1411.0948). No novelty or priority assessment is made.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note (`NOTE.md`) that was written before the text of [AMR-2026-049](../papers/push-pull-slowest-graph/paper.md); the note is not included, and the line numbers refer to it. Theorems 1, 2 and 3 of the note are Theorems 1.1, 1.4 and 1.3 of the paper, and Lemma T is Lemma 3.1. The programs `verifyT.py`, `treecheck.py` and `loss.cpp` are included as `lemma_exact.py`, `tree_check.py` and `loss.cpp`, with changed comments and with an exit status that shows a failure. The programs and logs written for the review are not included. The request number was removed, and the word “frozen” was replaced; nothing else was changed. SHA-256 of the original report: `824a57b9954f7e5704fd5a0bcd1bd417866d5ac04c5ecdd32ca4ae5934a12abb`.
