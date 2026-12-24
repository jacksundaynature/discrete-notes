**Referee report**

All references to `NOTE.md` are to the submitted version unless explicitly stated otherwise. The graph setting is finite, simple, connected, and undirected.

| Request item | Verdict |
|---|---|
| 1. Theorem 4 and its expected-time consequence | **PROVED / CORRECT**, with the detailed justification below |
| 2. Exclusions, exhaustive enumeration, start condition, and equality | **CORRECT**; the abbreviated arguments can be completed |
| 3. Exact certificate checks | **PASS**: the requested checkers and negative controls were rerun |
| 4. Controls for Theorem 3’s loss assignment | **CORRECT and meaningful within their tested range**; an additional exact ownership audit passed |

No theorem-level gap or counterexample was found.

**1. Theorem 4: PROVED / CORRECT — `NOTE.md`, lines 6–16.**

The certificate establishes
\[
\sum_{k=1}^{n-1}\frac1{A(S_k)}\le n-\frac53
\]
for every admissible learning order in every connected graph of maximum degree at most three, for all \(n\ge3\).

The potential definition in lines 10–11 is correct. When \(v\) enters \(S\), precisely the states of \(v\) and its neighbours change. Consequently, every changing edge term has an endpoint in
\[
C=\{v\}\cup N(v).
\]
The states of vertices outside \(C\) remain unchanged, including vertices adjacent to several members of \(N(v)\).

Let \(A_C\) be the total rate of the distinct boundary edges meeting \(C\). This is the quantity called \(A'\) in line 12. Since its edges form a subset of all boundary edges,
\[
0<A_C\le A(S).
\]
The checked inequality therefore gives
\[
\Phi(S)-\Phi(S\cup\{v\})
\ge\frac1{A_C}\ge\frac1{A(S)}.
\]

The edge accounting in `v2/check_strict.py`, lines 31–42, is correct:

- Edges incident to \(v\) are counted once.
- Edges between neighbours of \(v\) are counted once through \(E\).
- Remaining edges incident to those neighbours are counted through their outer incidences.
- Edges between two informed vertices contribute zero before and after the step.

The terminal potential is zero. Summing the inequalities along an order thus gives
\[
\sum_{k=1}^{n-1}\frac1{A(S_k)}
\le\Phi(\{v_1\})-\Phi(V)
\le n-\frac53.
\]

For the stochastic protocol, conditional on the current informed set \(S\), the waiting time to the next infection has mean \(1/A(S)\). Hence
\[
\mathbb E[T]
=\mathbb E\!\left[\sum_{k=1}^{n-1}\frac1{A(S_k)}\right]
\le n-\frac53.
\]
This is an expectation identity, not an identity for the realised elapsed time.

**2. Exclusions and completeness: CORRECT — `NOTE.md`, lines 12–13; `cubic.py`, lines 13–29; `v2/check_strict.py`, lines 8–18.**

The required completeness statement is that every actual step has a represented configuration. It is unnecessary for every enumerated configuration to be realisable.

Here is an argument valid for arbitrary graph size.

Write
\[
U=N(v)\cap S,\qquad W=N(v)\setminus S,\qquad |U|=i,\quad d(v)=d.
\]
Admissibility gives \(1\le i\le d\le3\). Index \(U\) before \(W\).

The generator enumerates every subset \(E\) of pairs of neighbours having at least one endpoint in \(W\). These include all relevant triangles. Edges within \(U\) need not be recorded: they are informed–informed edges before and after the step and contribute neither to the potential difference nor to \(A_C\).

For \(u\in U\), suppose its state is \((s,o,e)\), and \(k\) of its neighbours in \(W\) occur in \(E\). Its remaining outside neighbours number
\[
o-1-k.
\]
Their states range over all outside states with at least one informed neighbour. This is exactly `optU(k)`.

For \(w\in W\), let \(a\) and \(b\) count its neighbours in \(U\) and \(W\), respectively, within \(E\). If its state is \((o,j,e)\), its remaining informed and outside neighbours number
\[
j-a,\qquad e-1-b-j.
\]
Thus
\[
a\le j\le e-1-b,
\]
which is exactly the range used by `optW(a,b)`.

The residual state lists also cover every actual incidence. An outside neighbour of an informed vertex has at least one informed neighbour; an outside neighbour of an outside vertex has fewer informed neighbours than its degree. An informed neighbour of an outside vertex has at least one outside neighbour.

When \(E=\varnothing\), permutation symmetry within \(U\) and within \(W\) justifies using multisets of neighbour options. When \(E\ne\varnothing\), the generator uses ordered products.

The exclusions are sound:

1. Every informed set reached by an admissible order is connected. If \(|S|\ge2\), each informed vertex has an informed neighbour, so state \((s,e,e)\) is impossible.
2. An informed outer neighbour of \(w\in W\) cannot have state \((s,e,e)\), even when \(|S|=1\). In that case it would be the unique informed vertex, which already belongs to \(U\), rather than being an outer neighbour.
3. If an element of \(U\) has state \((s,e,e)\), then \(S\) is a singleton. Consequently \(i=1\); its outside neighbours have exactly one informed neighbour; each \(w\in W\) has informed count determined by adjacency to that unique informed vertex; and all other outside vertices have informed count at most one.

These are precisely the restrictions in `ok`.

Identities between outer vertices are intentionally omitted. This is sound: such vertices have unchanged states, and the potential difference is additive over their incident edges. Several incidences may belong to one actual vertex without changing the computed difference or causing a boundary edge to be counted twice.

Thus the enumeration is a sound finite overapproximation covering every actual step. The \(n\le8\) coverage test supports the implementation; the argument above supplies completeness for all \(n\).

**The start condition is CORRECT — `NOTE.md`, line 14; `cubic.py`, lines 44–65.**

Let \(r=v_1\), \(W=N(r)\), and
\[
R=V\setminus(\{r\}\cup W).
\]
Every vertex in \(R\) initially has state \((o,0,d)\).

Summing condition (a) over \(y\in R\), and using condition (b) on edges within \(R\), yields
\[
\sum_{y\in R}f(o,0,d(y))
+\sum_{yz\in E(R)}g((o,0,d(y)),(o,0,d(z)))
\le
|R|-\sum_{\substack{yw\in E\\y\in R,\ w\in W}}
h(d(y),d(w)).
\]

Adding the remaining potential terms leaves exactly the expression tested by condition (c). Therefore
\[
\Phi(\{r\})
\le |R|+d(r)+1-\frac53
=n-\frac53.
\]

The start enumeration covers every degree choice, every edge among neighbours of \(r\), and every outer-neighbour degree. Shared outer vertices cause no problem because the displayed calculation counts incidences. Excluding \(d(r)=d(w)=1\) when \(r\) has one neighbour removes only the connected two-vertex graph.

**The equality induction is CORRECT — `NOTE.md`, line 16.**

Equality in the final bound forces equality in the start condition and in every step inequality.

The exact check finds only two tight start types. They force
\[
d(v_1)=1,\qquad d(v_2)=2,\qquad d(v_3)\in\{1,2\}.
\]

For the induction, suppose the informed vertices form a path prefix from \(v_1\), with earlier degrees already fixed to one at the root and two at internal vertices. There is a unique boundary vertex.

If that vertex has degree one, connectivity forces the process to terminate. Otherwise it has degree two, with one informed neighbour of degree one or two. Among the tight step configurations with these parameters, the only possibilities have:

- no edge among the neighbours;
- a next vertex of degree one or two with no informed neighbour before the step;
- if that next vertex has degree two, its remaining neighbour has degree one or two and informed count zero.

These conditions extend the path prefix and prevent the first appearance of a degree-three vertex. The other tight configurations, including those involving degree three, cannot be reached from a tight start along this induction.

Hence equality forces the entire graph to be a path, listed from an endpoint. Conversely, that order gives
\[
\frac23+(n-3)+\frac23=n-\frac53.
\]

The expected-time equality classification follows as well: every admissible order has positive probability, and equality of its cost is possible only for the endpoint-started path.

**3. Exact verification: PASS.**

I reran unmodified copies of the submitted checkers against the submitted certificate. The copied programs and certificate were subsequently checked for byte equality with their submitted originals.

The certificate contains 72 weights—15 vertex, 48 edge, and 9 budget weights—plus the scalar \(t=0\). Their common denominator is \(20160\). The certificate SHA-256 is
`6ba46d9ba362949a88dcae055e8ca593f197886bab45abc311613f361390d888`.

| Check | Actual range | Result |
|---|---|---|
| `check_strict.py` | 21,002 local configurations | 0 violations; 18 equalities |
| Budget and start conditions | All generated budget conditions; 1,654 start types | 0 violations; 2 tight starts |
| Real-step coverage | 305 supplied subcubic graphs, \(3\le n\le8\); 53,175 steps | 0 missing configurations |
| `check_start.py` | 3,067 ordered start configurations | 0 violations; 2 equalities |
| `verify_strict.py` | Those 305 graphs; 53,175 steps | 0 step or start violations |
| Additional tree verification | 121 subcubic trees among the first 700 supplied tree entries: 18 at \(n=9\), 37 at \(n=10\), 66 at \(n=11\); 31,108 steps | 0 step or start violations |

Negative controls reproduced:

| Mutation | Result |
|---|---|
| Increase \(f(s,1,2)\) by \(1/50\) | 18 local violations |
| Delete configurations with \(i=1,d=3,E\ne\varnothing\) | 6,119 uncovered real steps |
| Replace the start offset \(5/3\) by \(17/10\) | 3 start violations |
| Decrease \(f(o,0,3)\) by \(1/50\) | 99 graph-step violations; minimum slack \(-1/25\) |

I also wrote `independent.py`, which imports none of the author’s modules. It constructs singleton and nontrivial informed-set regimes directly from incidence budgets and evaluates the potential differences by explicit vertex and edge sums.

Its complete ordered enumeration checked **36,942 configurations**, with **0 violations**. This count is larger because it retains neighbour orderings that the supplied generator removes by symmetry. It also confirmed the tight transitions needed for the equality induction.

A separate exact graph calculation checked 144 constructed subcubic graphs at
\[
n\in\{3,4,5,8,9,12,20,50,100\},
\]
using seed 571 and one admissible order per graph: 3,232 steps, no violations. Its seven equality cases were all endpoint-started paths.

These are exact finite verification results. Completeness up to isomorphism of the supplied small-graph list was not independently certified and is not needed for the theorem’s proof.

The execution batch was sequential, with numerical-library thread counts set to one. Its instrumented peak resident memory was 76,578,816 bytes, approximately 73 MiB.

**4. Theorem 3 loss-assignment controls: CORRECT and meaningful — `NOTE.md`, lines 29–32; `charge.py`, lines 38–71.**

The rerun of `charge.py` reproduced `charge.out` byte for byte:

- 396 runs, with graphs of up to 93,031 vertices;
- 4,334 positive-loss states;
- no violations of the claimed local or total bounds;
- maximum observed positive-loss sum approximately \(0.9656\,\kappa(n-1)\), where \(\kappa=3/2-\sqrt2\).

The controls exercise the intended distinctions:

| Deliberately strengthened claim | Failures / tested |
|---|---:|
| \(\delta\le m_j-1\) in branch A | 361 / 361 |
| \(\delta\le m_j\) when the previous boundary vertex has informed count one | 821 / 821 |
| Charge only \(m_j\) in the borrowing branch | 2,537 / 3,152 |
| Total positive loss \(\le0.95\,\kappa(n-1)\) | 12 / 396 |
| Total positive loss \(\le0.97\,\kappa(n-1)\) | 0 / 396 |

Thus these tests detect omission of the extra degree contribution, omission of the preceding block, and a moderately excessive strengthening of the total bound. They improve substantially on the earlier samples described in the earlier note.

There is one limitation: `charge.py` computes local scalar budgets but does not explicitly record ownership of charged blocks. Its controls alone therefore do not verify the non-overlap argument.

I addressed that limitation with `audit_charge.py`. It uses the supplied graph builder but independently implements the trajectory, singleton-state records, exact rational losses, and block ownership. Comparisons with \(\kappa\) use rational squaring rather than floating-point tolerances.

For all 396 constructions it confirmed:

- all 4,334 positive losses and the three branch counts;
- every claimed degree and loss bound;
- that a borrowed preceding block corresponds to a nonpositive preceding loss;
- that no block receives two owners;
- the total bound and all control counts above.

The largest exact observed ratio was
\[
\frac{\sum L^+}{n-1}
=\frac{1089854}{13157543},
\]
attained in family A at \((n,m,J,\mathrm{fr})=(93031,3000,30,0.414)\).

The general non-overlap proof remains the one underlying the earlier note, lines 38–41: a block can be used by its own positive-loss state or borrowed by the following positive-loss state. Borrowing requires informed count at least two at the preceding state, which makes that preceding loss nonpositive. The two uses are therefore mutually exclusive. This agrees with the expanded argument in ANS-565.

The finite results give meaningful validation, without asserting that the observed maximum is optimal.

The independent programs and logs remain in the working folder: `independent.py`, `independent.out`, `audit_charge.py`, `audit_charge.out`, and the `rerun_*.out` files.

The sandbox denied the optional `nice` priority adjustment; that same invocation nevertheless continued and completed. No attempt was made to bypass the denied adjustment.

Final verification: **2026-12-24 18:55:46 JST**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note (`NOTE.md`) that was written before the text of [AMR-2026-049](../papers/push-pull-slowest-graph/paper.md); the note is not included, and the line numbers refer to it. Its Theorem 4 is Theorem 1.2 of the paper for maximum degree three only, with another certificate. In the paper this proof was replaced by the proof for maximum degree four in Section 6 (see [ANS-574](ANS-574-codex-pushpull-deg4.md)), so the programs and the certificate checked in items 1 to 3 are not included. Theorem 3 is Theorem 1.3 of the paper, and `charge.py` of item 4 is included, with changed comments and with an exit status that shows a failure. The earlier note is the one reviewed in [ANS-565](ANS-565-codex-pushpull.md). The programs and logs written for the review are not included. The request number and the names of internal folders were removed, and the word “frozen” was replaced; nothing else was changed. SHA-256 of the original report: `9c10fbf377f87a7498b92171d7157c202b47325b78b9d3ebb821e455d6d172ab`.
