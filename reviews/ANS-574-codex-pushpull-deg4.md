**Referee report**

The setting is finite, simple, connected, undirected graphs. References below are to the submitted directory.

| Requested item | Verdict |
|---|---|
| 1. Theorem 5, including equality and the expected-time consequence | **PROVED** |
| 2. Completeness of `deg.py Model`, transitions T1–T4, and the treatment of \(b\ge8\) | **PROVED / CORRECT**, with the detailed justification below |
| 3. Certificate: 331,017 Pareto points and 373 conditions | **PROVED by exact finite verification** using an independent program |

No theorem-level gap or counterexample was found. The proof combines the general arguments below with exhaustive integer verification of the certificate. The additional graph tests are finite numerical evidence, not the justification for completeness.

**1. Theorem 5: PROVED — `NOTE.md`, lines 6–7 and 26–31.**

Let
\[
S_k=\{v_1,\ldots,v_k\},\qquad
A(S)=\sum_{xy\in\partial S}
\left(\frac1{d(x)}+\frac1{d(y)}\right).
\]
Every admissible order has connected prefixes. Attach the initial class \(t(d(v_1),d(v_1))\), then update classes by T1–T4.

Normalize \(f(s,0,d)=0\), and omit edge terms with both endpoints informed. The potential is
\[
\Phi(S,c)=
\sum_x f(\operatorname{state}_S(x))
+\sum_{xy\not\subseteq S}
g(\operatorname{state}_S(x),\operatorname{state}_S(y))
+\chi(c),
\]
with \(\Phi(V)=0\).

The local conditions verified below imply, at every step,
\[
\Phi(S_k,c_k)-\Phi(S_{k+1},c_{k+1})
\ge \frac1{A'_k}
\ge \frac1{A(S_k)}.
\]
The start and budget conditions give
\[
\Phi(S_1,c_1)\le n-\frac53.
\]
Consequently,
\[
\sum_{k=1}^{n-1}\frac1{A(S_k)}
\le \Phi(S_1,c_1)-\Phi(V)
\le n-\frac53.
\]

For the asynchronous push&pull protocol underlying the request, conditional on \(S\), the next infection has total rate \(A(S)\). Its conditional mean waiting time is therefore \(1/A(S)\). Applying the orderwise bound gives
\[
\mathbb E[T]
=\mathbb E\!\left[\sum_{k=1}^{n-1}\frac1{A(S_k)}\right]
\le n-\frac53.
\]
This is an expectation identity, not an identity for the realized elapsed time.

**2. Transitions T1–T4: CORRECT — `NOTE.md`, lines 17–25; `deg.py`, lines 33–37.**

When a vertex \(v\) of degree \(d\), with \(i\) informed neighbours, enters \(S\), it removes \(i\) boundary edges and adds \(d-i\). Thus
\[
b'=b+d-2i.
\]

Each claimed transition follows:

- **T1.** If \(b=1\), the entering vertex uses the unique boundary edge, so \(i=1\). Every remaining boundary edge is incident to \(v\), giving \(t(d-1,d)\). If \(d=1\), the new boundary is empty; connectedness implies that the process has finished.
- **T2.** In class \(t(o,e)\), an entering leaf removes one of the \(o\) edges from the single boundary source. The new class is \(t(o-1,e)\).
- **T3.** In class \(t(o,e)\), all informed neighbours of \(v\) must be the single boundary source. Simplicity gives \(i=1\). The new boundary has \(o+d-2\) edges, so \(g(o+d-2)\) is valid.
- **T4.** For a general class, the boundary-count identity gives \(g(b+d-2i)\), or termination if this count is zero.

A class \(g(b)\) need not assert that there are several boundary sources. It remains valid when the boundary happens to have one source. Thus no unrecorded transition to a more specific class is required.

**3. Completeness of the local enumeration: PROVED — `NOTE.md`, lines 27–28 and 43; `deg.py`, lines 12–28, 38–69.**

The required statement is that every actual step is represented. Enumerated configurations need not all be realizable.

Fix an actual step \(S\to S\cup\{v\}\), and write
\[
U=N(v)\cap S,\qquad W=N(v)\setminus S,
\qquad |U|=i,\quad d(v)=d.
\]
Then \(1\le i\le d\le4\). Index \(U\) before \(W\), and order the states within each group according to the generator’s state lists. Since every eligible edge mask is enumerated, this sorting loses no configuration.

For \(u\in U\), write its state as \((s,o,e)\). For \(w\in W\), write its state as \((o,j,f)\). Necessarily
\[
1\le o\le e\le4,\qquad 0\le j<f\le4.
\]
These are precisely the neighbour-state ranges in `deg.py`, line 13.

If \(|S|\ge2\), connectedness of \(G[S]\) gives every informed vertex an informed neighbour, so \(o<e\). If some \(u\in U\) has \(o=e\), then \(S\) is a singleton and \(i=1\). This justifies the exclusion in line 24 and the corresponding class restriction in line 63.

The mask \(E\) records all edges between neighbours of \(v\) having an endpoint in \(W\). Edges within \(U\) contribute neither a boundary rate nor a potential change: both endpoints remain informed. Their omission is therefore correct.

For \(u\in U\), let \(a_u\) count its neighbours in \(W\). Its remaining outside incidences number
\[
o-1-a_u.
\]
For \(w\in W\), let \(a_w\) and \(c_w\) count its neighbours in \(U\) and \(W\), respectively. Its remaining informed and outside incidences number
\[
j-a_w,\qquad f-1-j-c_w.
\]
Nonnegativity of these three quantities is exactly the filtering in lines 25 and 27 and the residual-count calculation in line 48. Every actual configuration satisfies it.

The remaining incidences are covered by `outer`, lines 51–59:

- An outside neighbour of \(u\in U\) has at least one informed neighbour.
- An informed neighbour of \(w\in W\) has an outside neighbour, namely \(w\). It also has an informed neighbour because \(G[S]\) is connected and this case requires \(|S|\ge2\).
- An outside neighbour of \(w\in W\) has at least one outside neighbour, namely \(w\), so its informed count is strictly below its degree.

These give exactly `YU`, `YI`, and `YO` in line 14.

An outer vertex may be shared by several incidences. Its state does not change, since it is outside \(\{v\}\cup N(v)\). Each incident edge contributes its own potential difference. Allowing independent state choices at different incidences enlarges the configuration set; it cannot omit a real step.

The restrictions for single-source classes are also necessary conditions on every real step. If the source is \(u\), then \(i=1\), and any \(w\in W\) has no informed neighbour except possibly \(u\). Hence its informed count equals its recorded adjacency to \(u\), as required in line 68. Every outside vertex has informed count at most one. If the entire boundary is the single edge \(uv\), an outer outside vertex has informed count zero. These are precisely the restrictions in lines 64–69 and `exact.py`, line 26.

Thus every actual step has an enumerated tuple, an allowed class, and represented outer choices, for arbitrary graph size.

**4. Potential and rate accounting: CORRECT — `deg.py`, lines 38–59; `NOTE.md`, lines 26–28.**

Only \(v\) and its neighbours change state. All changing edge terms are therefore accounted for by:

1. edges incident to \(v\);
2. recorded edges \(E\) between its neighbours;
3. remaining outer incidences.

These groups are disjoint and exhaustive for the relevant terms.

Let \(C=\{v\}\cup N(v)\), and let \(b_{\mathrm{loc}}\) count the distinct boundary edges meeting \(C\). The expression in `deg.py`, line 49, is
\[
b_{\mathrm{loc}}
=\sum_{u\in U}o_u+\sum_{w\in W}j_w-|E(U,W)|.
\]
The subtraction removes the double counting of \(U\)-\(W\) edges.

The enumerated local rate is exactly the sum over these distinct boundary edges. Every other boundary edge has rate at least \(1/2\), since both endpoint degrees are at most four. Therefore, in a general class,
\[
A_{\mathrm{loc}}+\frac12(b-b_{\mathrm{loc}})\le A(S).
\]
In a single-source class, every boundary edge meets \(U\subseteq C\), so the local rate is the full rate.

This establishes the required \(0<A'\le A(S)\).

**5. Combined treatment of \(b\ge8\): PROVED — `NOTE.md`, line 27; `deg.py`, lines 12, 15, 32, 63; `exact.py`, lines 34–35.**

Let the actual boundary count be \(B\ge8\). Since \(i\le d\le4\),
\[
B+d-2i\ge B-d\ge4.
\]
Thus both the old and new general-class terms equal \(\chi(g(4))\). Their difference is zero, including when the new boundary count is exactly four.

Also \(B\ge b_{\mathrm{loc}}\), so
\[
A(S)\ge A_{\mathrm{loc}}+\frac12(B-b_{\mathrm{loc}})
\ge A_{\mathrm{loc}}
+\frac12\max(0,8-b_{\mathrm{loc}}).
\]
The last expression is exactly the rate checked under the representative label \(g(8)\).

This covers \(b_{\mathrm{loc}}>8\) as well: the added term is then zero, and the local rate remains a valid lower bound. In particular, the representative does not assume that the actual boundary count equals eight.

The finite list \(g(1),\ldots,g(8)\), with the last label interpreted this way, covers all boundary counts.

**6. Pareto reduction: CORRECT — `NOTE.md`, line 28; `exact.py`, lines 12–16 and 21–40.**

Each outer choice adds a pair
\[
(\text{potential drop},\text{rate}).
\]
Coordinatewise domination is preserved under addition, so dominated intermediate pairs can be discarded during successive convolutions.

All final rates are positive. The exact checks establish that every retained minimal pair satisfies
\[
\Delta A'\ge1,
\]
and hence has positive drop. Any dominated pair has at least this positive drop and at least this positive rate, so it also satisfies the inequality.

This supplies the positivity justification implicit in the note’s monotonicity statement. Strict domination makes the final inequality strict. Merging choices with identical drop and rate is harmless, including for equality analysis based on the unchanged tuple.

**7. Start and budget conditions: PROVED — `NOTE.md`, line 29; `deg.py`, lines 70–94.**

Let the initial vertex be \(r\), let \(W=N(r)\), and put
\[
R=V\setminus(\{r\}\cup W).
\]
Initially, vertices in \(W\) have states \((o,1,e)\), and vertices in \(R\) have states \((o,0,d)\).

Apply the edge budget to every edge within \(R\). Apply the outer budget
\[
g((o,1,e),(o,0,d))\le h(d,e)+m(e)
\]
to every edge between \(W\) and \(R\). Grouping the resulting \(h\)-terms at each vertex of \(R\), the vertex budget bounds its contribution by one.

The remaining terms are exactly the explicit start expression: the root, its neighbours, edges among those neighbours, and one \(m(e)\) for each incidence from a neighbour into \(R\). Shared vertices in \(R\) cause no difficulty because their complete incident \(h\)-sum is grouped together.

The start condition therefore gives
\[
\Phi(\{r\},t(d(r),d(r)))
\le |R|+d(r)+1-\frac53
=n-\frac53.
\]

The excluded initial configuration consisting of two adjacent degree-one vertices is precisely the connected graph on two vertices, outside the assumption \(n\ge3\).

**8. Equality: PROVED — `NOTE.md`, lines 31–32.**

The independent exact computation found one tight start condition:
\[
d(v_1)=1,\qquad d(v_2)=2.
\]
It found nine tight local Pareto points. The relevant tuple types are:

| Current class | Entering vertex | Other outside neighbours of the entering vertex | Tight points |
|---|---:|---|---:|
| \(t(1,1)\) | degree 2 | one, informed count 0, degree 1 or 2 | 2 |
| \(t(1,2)\) | degree 1 | none; terminal step | 1 |
| \(t(1,2)\) | degree 2 | one, informed count 0, degree 1 or 2 | 2 |
| \(t(1,3)\) | degree 3 | two | 3 |
| \(t(2,3)\) | degree 1 | none | 1 |

Equality in the final theorem forces equality in the start bound and every step inequality. Starting from the tight start, the first tight step enters a degree-two vertex and produces class \(t(1,2)\). Thereafter, the tight tuples keep this class until termination and permit only vertices of degree at most two. The last two rows cannot occur on this equality trajectory.

Thus every vertex has degree at most two, and the graph has a leaf. Connectedness makes it a path, and the unique boundary edge forces the order to proceed from that end.

Conversely, for an endpoint-started path, the first and last boundary rates are \(3/2\), and the intervening rates are one. Hence
\[
\sum_{k=1}^{n-1}\frac1{A(S_k)}
=\frac23+(n-3)+\frac23
=n-\frac53.
\]
The same characterization holds for equality in expected time.

**9. Independent exact verification: PASS.**

I wrote `independent.py` in the working folder. It imports none of the supplied Python modules. It independently constructs the tuples, residual incidences, class restrictions, potential differences, rates, Pareto frontiers, and static conditions.

The certificate values scale to integers with denominator \(100800\); rates scale to integers with denominator \(12\). Every step check is therefore an integer comparison against
\[
100800\cdot12=1{,}209{,}600.
\]

| Exact computation | Result |
|---|---:|
| Local tuples | 20,446 |
| Allowed class–tuple pairs | 58,208 |
| Final Pareto points | 331,017 |
| Step violations | **0** |
| Step equalities | 9 |
| Static conditions | 373 |
| Static violations | **0** |
| Static equalities | 16 |

The 373 static conditions comprise 69 vertex budgets, 10 edge budgets, 12 outer budgets, and 282 start conditions.

As a negative control, decreasing \(f(o,0,4)\) by \(1/100\) produced **70 step violations**, reproducing the stated control count. Static violations remained zero.

The checked `cert4.json` has SHA-256:
```text
617f35f0c9175f38dbff20bc08428324e8a03ff2a1dc6d65dfd265d790796789
```

These computations establish all certificate inequalities exactly; they are not random samples or floating-point checks.

**10. Additional finite graph checks.**

I also wrote `graph_audit.py`, which evaluates the potential directly from actual graph vertices and edges.

- **Exhaustive finite check:** all 770 labeled connected graphs on \(3\le n\le5\), every start, and every reachable set/class transition: **67,308 steps, zero violations**.
- **Sampled finite check:** 1,000 generated connected graphs on \(10\le n\le80\), plus paths and cycles at eight sizes through \(n=100\), with three orders per graph: **132,345 steps, zero violations**.

Across both batches, **199,653 steps** passed. These included 117,448 steps with boundary count at least eight and 3,625 with local boundary count greater than eight. The largest observed boundary and local boundary counts were 68 and 12, respectively.

The graph checks verified both the lower-rate inequality and the full-rate inequality. All seven sampled orderwise equality cases were endpoint-started paths. These are exact finite results; the general completeness proof is in items 3–5.

All programs ran sequentially, using single-threaded standard-library Python. The largest measured peak resident memory was **17,055,744 bytes**, below 3 GB. The independent certificate run took approximately 1.26 seconds; the graph audit took approximately 14.31 seconds.

The sandbox denied the optional `nice` priority adjustment. The launched verification nevertheless completed at unchanged priority; no workaround was attempted.

Programs and complete outputs remain in the working folder as `independent.py`, `independent.out`, `control.out`, `graph_audit.py`, and `graph_audit.out`.

Final verification: **2026-12-24 19:10:43 JST**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note (`NOTE.md`) that was written before the text of [AMR-2026-049](../papers/push-pull-slowest-graph/paper.md); the note is not included, and the line numbers refer to it. Theorem 5 of the note is Theorem 1.2 of the paper, and its proof is Section 6. The certificate `cert4.json` is included unchanged as `certificate.json`. The programs `deg.py` and `exact.py` were rewritten as `configurations.py` and `check_certificate.py`; the rewritten programs were compared with them in [ANS-578](ANS-578-codex-049-confirm.md). The programs and logs written for the review are not included. The request number and the names of internal folders were removed, and the word “frozen” was replaced; nothing else was changed. SHA-256 of the original report: `539dfa717ceda77e18da788b19f420c89c6fade78e9394faa7fd6a72202b4d4a`.
