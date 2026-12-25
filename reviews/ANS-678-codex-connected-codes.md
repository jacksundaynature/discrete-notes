# Referee report on a working note for AMR-2026-075

**Overall verdict: the hand theorem and corollary are PROVED. The frozen program `src/join.py` is WRONG in one ID branch; a repair is given below.** The error does not affect the written proof, which includes the restriction omitted by the program. There is also a bibliographic error in Section 8.

All references to `NOTE.md` and `src/` below refer to the frozen copy. The nine files listed in its `SHA256SUMS` still match their recorded hashes.

| Request item | Verdict |
|---|---|
| 1. DET:LD, Section 6 A3 | **PROVED**, including simultaneous exchanges, all pair classes, triangles and connectivity |
| 2. ID, Section 5 A | **PROVED**, provided the prescribed detector piece \(P\) is used |
| 3. Completeness of the cases | **PROVED** |
| 4. Lemmas 1 and 2 | **PROVED** |
| 5. Programs and tests | Predicates **CORRECT**; `join.py` **WRONG**, repair available; tests nonvacuous but missed the error |
| 6. Corollary and comparison with 064/058 | **PROVED**, with the qualifications below |
| 7. Literature | Bounded search completed; **GAP** in coverage; **WRONG** attribution of arXiv:1103.3756 |

Before reading Sections 2–6, I wrote a separate set-based predicate and searched small examples using unrestricted exchanges. Those searches found no counterexample to the theorem and reproduced the stated \(d=2\) ID examples. Subsequent proof checking was informed by the frozen note; this was not a wholly blind review.

## 1. Section 6 A3: PROVED

References: `NOTE.md:105–118`.

Write
\[
A_w=\{u,z\},\qquad A_{w'}=\{v,z'\}
\]
when the corresponding traces exist. All statements involving an absent repair are simply omitted.

### Choice of \(uv\), including a triangle

The two-element traces form a matching on the detectors: two such traces cannot intersect, since their two directed differences would both have size at most one.

Consequently, the edges of any cycle that are themselves two-element traces form a matching. A cycle of length \(r\ge3\) has at most \(\lfloor r/2\rfloor\) such edges. Thus an eligible edge \(uv\) always exists. For a triangle, at most one of its three edges is forbidden.

Because \(\{u,v\}\) is not a trace,
\[
z\ne v,\qquad z'\ne u.
\]
If both repairs occur, disjointness of the original two-element traces also gives \(w\ne w'\) and \(z\ne z'\).

### All added edges are new and distinct

The added edges are
\[
up,\ vl,\ wl,\ x_2u,\ w'p,\ x_3v.
\]
Each joins the original components \(K_1,K_2\), so none existed originally and none is a loop.

The DD edges \(up,vl\) differ from every added cross edge. Among the cross edges, equality would require an equality among the distinct detector endpoints \(u,v,l,p\), or the excluded equality \(w=w'\). The requirement \(x_2\ne x_3\) also ensures that two different large traces are modified.

Each of \(l,p\) has \(d-1\ge2\) non-detector neighbours. Therefore \(x_2\) can be chosen, and \(x_3\) can be chosen while avoiding \(x_2\).

Every exchange preserves degrees. Detector degrees inside \(H\), trace sizes, and hence the double-domination requirement are preserved.

### Detector–detector pairs

The changed open detector traces are
\[
\begin{aligned}
B_l'&=\{v\},& B_p'&=\{u\},\\
B_u'&=(B_u\setminus\{v\})\cup\{p\},&
B_v'&=(B_v\setminus\{u\})\cup\{l\}.
\end{aligned}
\]

These are all different:

- \(B_l',B_p'\) are different singletons in \(K_1\).
- Every unchanged detector trace in \(K_1\) has at least two elements, all in \(K_1\).
- Every unchanged detector trace in \(K_2\) is a singleton in \(K_2\).
- \(B_u',B_v'\) each meet both original components and have different \(K_2\) elements.

Thus the detector–detector condition holds.

### Two-element traces versus detectors

For a nonempty detector trace \(B\) and a two-element trace \(A\), the DET:LD detector–other condition fails exactly when \(B\subseteq A\). It therefore suffices to exclude containment.

The changed small traces are
\[
A_w'=\{z,l\},\qquad A_{w'}'=\{z',p\}.
\]
They remain disjoint from one another and from every unchanged two-element trace.

Neither contains \(B_l'=\{v\}\) or \(B_p'=\{u\}\). Unchanged detector traces in \(K_1\) have at least two elements in \(K_1\), whereas each changed small trace contains just one such element. Unchanged detector singletons in \(K_2\) contain neither \(l\) nor \(p\), since \(lp\) was a matching edge.

The only remaining possible containment is, for example,
\[
B_u'\subseteq \{z',p\}.
\]
Since \(B_u'\) has at least two elements, this forces
\[
B_u'=\{z',p\},\qquad B_u=\{v,z'\}=A_{w'}.
\]
That equality violated the original detector–other condition. The argument for \(B_v'\) is symmetric.

Unchanged two-element traces contain neither \(u\) nor \(v\) after the repairs, and lie wholly in \(K_1\); they therefore cannot contain any of the changed detector traces either.

### Large traces and all remaining pairs

The changed large traces have the form
\[
D_2'=(D_2\setminus\{l\})\cup\{u\},\qquad
D_3'=(D_3\setminus\{p\})\cup\{v\}.
\]
Each retains at least two elements in \(K_2\).

For detector–other pairs:

- An unchanged \(K_1\) detector trace has at least two \(K_1\) elements, so cannot be contained in either changed large trace.
- An unchanged \(K_2\) detector trace is a singleton; a large trace has at least two elements outside that singleton.
- Against \(B_l',B_p'\), either the singleton is absent or at least two elements remain outside it.
- Against \(B_u',B_v'\), the retained \(K_1\) detector neighbour, or the removed \(l,p\), prevents containment. Unchanged large traces in \(K_2\) also cannot contain these mixed detector traces.

For other–other pairs:

- A changed large trace meets any two-element trace in at most one element, and therefore has a directed difference of size at least two.
- An unchanged large trace meets either changed small trace in at most one element.
- Against an unchanged large trace, replacing \(l\) by the foreign element \(u\), or \(p\) by \(v\), cannot decrease either directed difference.
- Between \(D_2'\) and \(D_3'\), a directed difference loses at most one old element and gains the fresh element \(u\) or \(v\). Hence the originally qualifying directed difference remains at least two.

This covers every pair class.

### Connectivity

After deleting the specified edges, each remaining piece contains an endpoint of a deleted edge. The added edges connect the endpoint groups
\[
\{u,p,x_2,w'\},\qquad \{v,l,w,x_3\},
\]
with absent vertices omitted.

The path \(C-uv\) remains: it uses DD edges, whereas the other removed edges are cross edges. It joins \(u\) to \(v\), joining the two groups. Therefore all pieces of \(K_1\cup K_2\) lie in one component.

No repair is needed to the written A3 argument.

## 2. Section 5 A, ID replacement: PROVED

References: `NOTE.md:78–81`.

The essential restriction is the parenthetical instruction at line 81: **take \(u\) inside the detector piece \(P\)**. Then \(u\) has only detector neighbours, and at most one of those neighbours can have \(a<d\).

After the mixed exchange, the only potentially colliding unmixed set is
\[
T_u'=T_u\setminus\{v\}.
\]
Suppose this equals an unchanged \(T_t\).

Since \(u\in T_t\) and \(u\) has no non-detector neighbour, \(t\) is a detector. Moreover,
\[
t\in T_u,\qquad a_t=d-1.
\]
Thus \(t\) is the unique possible exceptional detector in \(P\).

There is another neighbour of \(t\) besides \(u\), because \(d-1\ge2\). That neighbour belongs to \(T_t\subseteq T_u\), so it is also adjacent to \(u\). Hence \(ut\) lies on a triangle and is not a bridge. It can replace the initially chosen \(uv\).

After this replacement, a second unchanged detector \(t'\) satisfying
\[
T_{t'}=T_u\setminus\{t\}
\]
would again have \(a_{t'}=d-1\). The unique possible such neighbour is \(t\), whose set is now changed and mixed between the components. Therefore no second collision occurs.

The other changed sets remain distinct:

- \(A_{x_2}'\) contains \(u\), retains a \(K_2\) element, and excludes \(y_2\).
- \(T_{y_2}'=\{y_2,t\}\).
- \(T_t'\) contains \(y_2\) and has size \(d\ge3\).

They are mixed sets, so cannot equal an unchanged set confined to one original component.

**This proof is correct. The program does not enforce its essential restriction; see Section 5 below.**

## 3. Completeness of Sections 3–6: PROVED

### Detector pieces and components contained in \(S\)

References: `NOTE.md:56–60`.

If every cross edge of a component is a bridge, deleting those edges and contracting the remaining pieces produces a tree.

A non-detector piece cannot be a leaf: every vertex in it needs a detector neighbour, so one boundary edge would force a single vertex of total degree one. Thus a leaf detector piece exists.

If there are no cross edges, domination implies that the whole component is contained in \(S\). This is already included in the argument.

Inside the resulting detector piece \(P\), all degrees are at least \(d-1\ge2\), and at most one detector is exceptional. A cycle exists. A cycle edge can be oriented with
\[
a_u=d,\qquad a_v\ge d-1.
\]
It is a genuine nonbridge edge of the original graph.

### RED and ERR

References: `NOTE.md:64–67`.

Every detector has a detector neighbour. If both components have nonbridge cross edges, Lemma 1 applies. Otherwise exchange the component names and use the detector piece in \(K_1\).

For RED:IC, the original DD edge \(xy\) satisfies \(a_x+a_y\ge4\). Orienting it with \(a_x\ge a_y\) gives
\[
a_u+a_y\ge3+1,\qquad a_v+a_x\ge2+2,
\]
as required by Lemma 2.

For ERR:IC, the original DD condition implies that at least one endpoint has \(a\ge3\); orient \(x\) accordingly. Together with \(a_u=d\ge3\), this supplies the required orientation.

The LD variants need no additional restriction.

### Ordinary LD and ID

References: `NOTE.md:71–88`.

If \(K_2\) has no DD edge, its detectors are independent. Assuming all its cross edges were bridges would give a contracted tree with no possible leaf: a detector singleton has \(d\ge3\) boundary edges, and a non-detector leaf piece is impossible as above. Thus the claimed nonbridge cross edge exists.

For ID, independence of the detectors also excludes non-detector singleton traces: \(\{y\}\) is already the closed trace of detector \(y\).

In the remaining ID cases:

- **B1:** a nontrivial \(H\)-component in \(K_2\) must have a cross edge, because \(K_2\) also contains an isolated detector and is connected.
- **B2:** the newly selected cross edge may be a bridge, but the original edge in the other component is not.
- **B3/B4:** when every non-detector trace in \(K_1\) is a singleton, the NN-induced graph has minimum degree \(d-1\ge2\). It contains a cycle and hence the required nonbridge NN edge.
- **B4:** the reduced trace in \(K_2\) has size \(d-1\), between the unchanged sizes \(1\) and \(d\); it cannot collide.

The singleton substitutions and exchanges of component names preserve a nonbridge edge on the other side. There is no omitted connectivity assumption.

### DET: the piece \(Q\)

References: `NOTE.md:92–104`.

Delete the good cross edges and contract the remaining pieces. When all good cross edges are bridges, this again gives a tree.

A leaf piece \(Q\) cannot contain a good non-detector: such a vertex alone contributes at least three deleted boundary edges. Hence \(Q\) contains detectors and only two-element non-detector traces.

Because those traces are disjoint, each detector has at most one neighbour of that type. Apart from the possible boundary detector \(q\),
\[
a\ge d-1;
\]
at \(q\),
\[
a_q\ge d-2.
\]

For \(d=3\), \(q\) may indeed have \(H\)-degree one. This does not invalidate the cycle argument. All \(H\)-degrees are positive, and at most one vertex has degree one. A finite forest without isolated vertices has at least two leaves in each component. Thus an \(H\)-component here cannot be a tree. A cycle exists, and its endpoints have \(H\)-degree at least two.

For DET:IC, the original condition on a DD edge supplies an endpoint of degree at least three. For DET:LD, if \(K_2\) has no edge whose two endpoints have degree at least two, its \(H\)-components are stars. Distinct detector traces exclude two leaves with the same neighbour, so these stars are single edges. Consequently \(H[K_2\cap S]\) is a matching.

The matching components have \(2(d-1)\ge4\) cross edges, and each non-detector has at least three. The contracted-tree argument supplies a nonbridge good cross edge in \(K_2\). This justifies A2 and leaves exactly A3 when \(K_1\) has no good cross edge.

## 4. Lemmas 1 and 2: PROVED

References: `NOTE.md:29–54`.

### Lemma 1

For the changed traces
\[
A_i'=(A_i\setminus\{y_i\})\cup\{y_{3-i}\},
\]
sizes are unchanged and \(A_1',A_2'\) are disjoint.

Against an unchanged set in the same original component, both directed differences cannot decrease: the replacement element lies outside that component.

Against a set in the opposite component:

- RED retains at least one foreign element; for IC and other–other pairs, the opposite set contributes at least one more.
- ERR retains at least two foreign elements; the required bounds survive.
- DET retains at least two foreign elements under the stated trace-size hypothesis.
- ID/LD need exactly the singleton precautions stated in the lemma.

For DET:LD, an original witness to \(B_u\not\subseteq A_i\) cannot disappear: the new element is outside the component containing \(B_u\). If instead the qualifying condition was \(|A_i\setminus B_u|\ge2\), the replacement inequality preserves it.

For ERR:LD detector–other pairs, the foreign elements used as witnesses survive the exclusion of the detector endpoint. The non-detector endpoint is not in any trace.

### Lemma 2

For newly adjacent detectors \(u,y\),
\[
|T_u'\setminus T_y'|=a_u-1,\qquad
|T_y'\setminus T_u'|=a_y-1.
\]
This gives precisely the RED/DET/ERR:IC restrictions in the statement.

The other changed IC pairs are either disjoint or have explicit distinct witnesses; comparison with unchanged sets uses the replacement inequality.

For ERR:LD detector–detector pairs, the exclusions of **both** endpoints deserve an explicit check. Choose
\[
r\in B_u\setminus\{v\}.
\]
Such an \(r\) exists because \(a_u\ge2\). It satisfies \(r\ne u,v\).

For a detector \(b\in K_2\), the only \(K_1\) element newly appearing in \(B_b'\) is \(v\), if \(b=x\), or \(u\), if \(b=y\). Thus \(r\notin B_b'\), and \(r\notin\{u,b\}\). This supplies a surviving witness. Against detectors in \(K_1\), the new element \(y\) supplies a witness and is neither excluded endpoint.

For ERR:LD detector–other pairs, same-component replacement preserves the difference after exclusion. Across components, the retained detector neighbours and the non-detector trace provide more than the required two surviving elements.

Thus the endpoint exclusions in ERR:LD have been handled correctly.

## 5. Programs: one genuine error, repaired

### 5.1 `src/codes.py`: CORRECT

The predicate agrees with the public definitions:

| Lines | Conditions |
|---|---|
| 5–8 | ID and ordinary LD |
| 9–15 | Domination and RED/DET/ERR:IC separation |
| 16 | ERR:LD, correctly excluding both \(u,v\) |
| 17–21 | RED:LD pair classes |
| 22–26 | DET:LD detector–detector, detector–other and other–other conditions |

An independent set-based implementation agreed with it in **270,936 comparisons**, covering every labelled simple graph of orders \(0\) through \(5\), every subset, and all eight kinds. Additional inputs brought the total to **290,576 comparisons**, with no disagreement.

These are numerical checks. The line-by-line comparison with the definitions supplies the correctness argument.

### 5.2 `src/join.py:31`: WRONG

Line 30 describes a detector piece, but line 31 actually permits
```python
if full(p[0]) and a(p[1])>=d-1 and nonbridge(N,*p)
```
anywhere in the component.

This does not ensure that \(u\) has at most one neighbour with \(a=d-1\). Consequently, the replacement at lines 40–42 can create a second collision.

#### Reproducible 98-vertex counterexample

There is a disconnected 5-regular graph on vertices \(0,\ldots,97\), with an ID code of size 90, for which the **unmodified** program with `join.R = random.Random(36)` returns:

```text
input:  98 vertices, degree 5, 2 components, valid ID code
case:   ID A2q
output: 98 vertices, degree 5, 1 component, invalid ID code
removed: (0,1), (90,93)
added:   (0,93), (1,90)
```

Originally,
\[
\begin{aligned}
T_0&=\{0,1,2,3,4,5\},\\
T_1&=\{0,1,3,4,5\},\\
T_2&=\{0,2,3,4,5\}.
\end{aligned}
\]
The program initially selects the edge \(02\), notices the collision with detector \(1\), and replaces that edge by \(01\). Afterwards,
\[
T_0'=T_2'=\{0,2,3,4,5\}.
\]

Here is a complete specification of the input.

1. **Detector core on \(0,\ldots,11\).** Add:
   - \(0i\) for \(1\le i\le5\);
   - \(ij\) for \(i\in\{1,2\}\), \(j\in\{3,4,5\}\);
   - \(39,3\,10,46,47,58,5\,11\);
   - all edges on \(\{6,\ldots,11\}\), except \(6\,11,79,8\,10\).

2. **A detector leaf gadget on local vertices \(0,\ldots,8\).** Its edges are:
   ```text
   02 06 07 08
   12 13 14 15 16
   23 24 25
   34 35 38
   46 47
   57 58
   67 68
   78
   ```
   Local vertex \(0\) has degree four; the others have degree five.

3. Add non-detector \(12\), adjacent to core vertex \(1\) and the roots of four leaf gadgets with offsets \(13,22,31,40\).

4. Add non-detector \(49\), adjacent to core vertex \(2\) and the roots of four leaf gadgets with offsets \(50,59,68,77\).

5. On vertices \(86,\ldots,97\), add \(K_{6,6}\) minus a perfect matching:
   \[
   (86+i)(92+j)\quad(0\le i,j<6,\ i\ne j).
   \]
   Its detectors are \(86,\ldots,91\).

The detector set consists of every vertex in \(0,\ldots,85\) except \(12,49\), together with \(86,\ldots,91\).

All cross edges in the first component are bridges. The second component has independent detectors. Thus this is exactly the branch at issue.

The graph and failure are retained in:

- `id_core_fixture.json`
- `programs_counterexample98.json`
- `programs_seed98.py`
- `programs_regression.py`

#### Repair

A simple sufficient repair is to add the missing local restriction:

```python
P = [
    p
    for p in (
        (u, v)
        for x, y in DD1
        for u, v in ((x, y), (y, x))
    )
    if full(p[0])
    and a(p[1]) >= d - 1
    and sum(a(t) < d for t in bits(N[p[0]])) <= 1
    and nonbridge(N, *p)
]
```

**Why the repair is proved sufficient:** the actual leaf piece from Lemma 3 supplies a candidate satisfying this restriction, so the list is nonempty. The uniqueness argument in Section 2 then applies. The other branches continue to satisfy their original sufficient conditions.

A repaired copy is retained as `programs_join_repaired.py`; the frozen source was not edited.

**Numerical verification:** the repaired implementation passed the 98-vertex fixture for every seed \(0,\ldots,199\). It also passed the complete supplied test runner, with 90,749 small pairs, 75,951 targeted/random pairs, no missing required case labels, and the cycle checks. The completed log ends with `ALL REPAIRED CHECKS PASSED`.

### 5.3 Remaining implementation and test coverage

The remaining branches agree with the proof. In particular:

- `join.py:55` excludes a detector edge that is itself a two-element trace.
- Lines 56–60 compute all A3 repairs from the original graph.
- Lines 59–60 require distinct repair non-detectors.
- `codes.py:47–52` checks that removed edges exist and added edges are new and loop-free.

The original supplied tests also passed, despite the counterexample:

| Test | Result |
|---|---:|
| Small component pairs | 90,749; zero failures |
| Targeted/random component pairs | 75,951; zero failures |
| Required case labels | None missing |
| Cubic A3 samples admitting no single exchange | 25 |

Their destructive controls broke 108 ID, 105 LD, 37 DET:IC and 142 DET:LD codes. Thus the checks are nonvacuous.

However, `test_small.py:20–25` generates representatives randomly until hardcoded isomorphism counts are reached, and lines 31–32 sample most code pairs. It does **not** test every disconnected graph/code pair. The counts used are consistent with [A002851](https://oeis.org/A002851), [A006820](https://oeis.org/A006820) and [A006821](https://oeis.org/A006821).

The targeted ID replacement tests are cubic (`test_cases.py:104–114,132–134`). They miss the higher-degree configuration above.

Also, `two.py:1` says “\(n\le16\)”, but lines 18–19 actually run only through **13**. The note correctly states 13; repair the docstring.

### 5.4 Separately written tests

The independent checks used a direct set predicate and a separate regular-graph generator.

- **All disconnected cubic graph representatives through order 10**, with every subset and all eight predicates: 347 valid-code joins.
- **Random regular inputs, \(d=3,\ldots,8\)**: 3,840 joins, including 960 inputs with three components.
- **Independent DET:LD A3 fixtures**: 600 joins covering zero, one and two repairs.

All **4,787 joins** passed independent checks of the code condition, symmetry, simplicity, regularity, vertex count and the reduction in component count. The graph-generation seed was `6782026`.

Additional triangle tests, both component orientations and seeds \(0,\ldots,199\), passed:

- 400 A3 joins with zero repairs;
- 400 A3 joins with two repairs, with every \(H\)-cycle a triangle.

To obtain nonvacuous independent coverage of every kind, I also enumerated every code on each of two cubes and searched unrestricted single exchanges:

| Kind | Codes per cube | Ordered pairs tested | Pairs without a valid connecting exchange |
|---|---:|---:|---:|
| ID | 149 | 22,201 | 0 |
| LD | 149 | 22,201 | 0 |
| RED:IC | 37 | 1,369 | 0 |
| DET:IC | 9 | 81 | 0 |
| ERR:IC | 9 | 81 | 0 |
| RED:LD | 37 | 1,369 | 0 |
| DET:LD | 21 | 441 | 0 |
| ERR:LD | 9 | 81 | 0 |

These numerical results support the checked cases; the theorem rests on the hand argument.

## 6. Corollary and earlier statements: PROVED

References: `NOTE.md:11–21`.

Repeatedly applying the theorem preserves the vertex set, \(d\), \(S\), and its kind, while reducing the number of components by one. It terminates at a connected graph.

For fixed \(d,n\), apply this to a minimum-size code whenever one exists. Restricting the collection of graphs cannot decrease the minimum, and the transformation supplies the reverse inequality. If no code exists, neither collection contains one. Equivalently, one may assign both empty minima the value \(+\infty\).

The comparison with the earlier papers is correct, with some additional scope qualifications:

- **AMR-2026-064:** `paper.md:13` allows disconnected graphs, and line 184 explicitly leaves connected attainment unexamined. The corollary supplies connected attainment wherever its minima are finite.
- **AMR-2026-058:** Theorem 1(b), line 34, already says **connected** for all sufficiently large admissible orders. Its principal cubic ranges and other constructions also establish connected attainment; Section 7, line 254, already treats connected redundant-code thresholds. The present theorem supplies the unrestricted arbitrary-code transformation and settles the remaining orders; those previously connected regimes should not be presented as new.
- **AMR-2026-072:** its displayed minimum over unrestricted regular graphs can now equally be taken over connected ones.

### The \(d=2\) examples

**Numerical, independently reproduced:**
\[
\gamma_{\rm ID}(C_5)=3,\quad
\gamma_{\rm ID}(C_6)=3,\quad
\gamma_{\rm ID}(C_8)=4,\quad
\gamma_{\rm ID}(C_{11})=7,\quad
\gamma_{\rm ID}(C_{13})=8.
\]
The separate program enumerated all subsets of these cycles.

The component codes combine into valid ID codes, giving
\[
\gamma_{\rm ID}(C_5\cup C_6)=6<7,\qquad
\gamma_{\rm ID}(C_5\cup C_8)=7<8.
\]
Since a connected finite simple 2-regular graph is a cycle, these are counterexamples to the connected-minimum corollary for \(d=2\).

The observations concerning the other seven kinds remain bounded computations through order 13, not all-order conclusions.

## 7. Literature: bounded search; attribution correction required

### A directly relevant earlier switch

AMR-2026-058 already contains a conditional code-preserving component-joining exchange: **Lemma 5, `paper.md:124–126`**. It treats RED/DET/ERR:IC using cross edges, a nonbridge condition, and large switched traces for DET:IC.

Thus similar exchanges were already used in this series. The present theorem removes those special hypotheses, includes all eight kinds, and applies to an arbitrary supplied code. Section 8 should explicitly cite that earlier lemma.

### Bibliographic error: WRONG

`NOTE.md:137` attributes arXiv:1103.3756 to “Foucaud–Klasing–Kosowski–Raspaud”.

Its authors are **Florent Foucaud and Guillem Perarnau**. The four names occur in the abstract as authors of the conjecture being discussed. Correct the attribution. The inspected results concern degree-dependent identifying-code bounds, high girth and random regular graphs. [Bounds for identifying codes in terms of degree parameters](https://arxiv.org/abs/1103.3756).

### Related external material inspected

- **Foucaud–Perarnau–Serra, _Random subgraphs make identification affordable_.** The inspected Theorem 3 obtains small identifying codes by deleting edges under large-degree hypotheses. It does not retain arbitrary \(S\) and regularity. [arXiv:1306.0819](https://arxiv.org/pdf/1306.0819).
- **Fazlollahi–Starobinski–Trachtenberg, _Connected Identifying Codes for Sensor Network Monitoring_.** “Connected” there requires \(G[S]\) to be connected. The inspected algorithm adds detectors in a fixed host graph, which is a different operation. [Paper](https://people.bu.edu/staro/WCNC_ConnectID.pdf).
- **trureturing issue #19618 and PR #19719.** The inspected descriptions concern a directly constructed connected cubic DET:IC family of density \(18/25\), rather than an arbitrary-code transformation. The construction and certificate were not independently audited here. [Issue](https://github.com/the-omega-institute/trureturing/issues/19618), [PR](https://github.com/the-omega-institute/trureturing/pull/19719).
- **Left to Solve PRs #91055, #91033, #91013 and #354219.** Inspected bodies concern infinite-grid identifying-code density problems, not this finite regular-graph theorem. [#91055](https://github.com/lefttosolve2/open-math-agents/pull/91055), [#91033](https://github.com/lefttosolve2/open-math-agents/pull/91033), [#91013](https://github.com/lefttosolve2/open-math-agents/pull/91013), [#354219](https://github.com/lefttosolve2/open-math-agents/pull/354219).
- **OEIS:** the returned text of A080804 concerns identifying collections of cube subgraphs and is a different problem. The regular-graph counting entries cited above support the small representative counts. [A080804](https://oeis.org/A080804).

No inspected external statement supplied the universal eight-kind theorem. This is a search observation, not a novelty conclusion.

### Sources not read

- **MathOverflow:** not fetched. AGENTS.md expressly prohibits fetching MathOverflow and the Stack Exchange API. The request to follow AGENTS.md therefore blocks that part of item 7.
- **Zenodo record 25513596:** neither its record page nor DOI was readable through the web tool. I cannot verify the characterization in `NOTE.md:137`. [Record](https://zenodo.org/records/25513596).
- **OEIS:** the exact-phrase search endpoint and A203567 were inaccessible. The original note’s characterization of A203567 was not independently verified.
- The inspected papers were not all read proof-by-proof. The broader underlying literature on the eight characterizations was not exhaustively audited.

### Search record

The main literature search ran **2026-12-25 19:16:40–19:18:29 JST**; supplementary verification was completed by **19:22:25 JST**. These times were read using `TZ=Asia/Tokyo date`.

The exact web queries were:

```text
"identifying codes" "regular graphs" "connected" switching
"locating-dominating" "regular" "edge" "switch"
site:github.com/the-omega-institute/trureturing "identifying"
site:github.com/lefttosolve2/open-math-agents "AMR-2026-064"
"identifying codes" "edge switching"
"locating-dominating" "switching"
site:arxiv.org "identifying" "regular" "connected" "codes"
site:zenodo.org "identifying codes" "regular"
"identifying codes" "2-switch"
"identifying codes" "edge exchange"
site:oeis.org "identifying code"
site:zenodo.org "locating-dominating"
site:oeis.org "identifying" "graph"
site:zenodo.org "identifying codes" "cubic"
site:github.com/the-omega-institute/trureturing/issues "identifying codes"
site:github.com/lefttosolve2/open-math-agents/pull "identifying"
"25513596" identifying codes
"identifying codes" "degree-preserving"
"locating-dominating" "edge exchange"
"identifying codes" "disconnected" "connected" regular
"identifying codes" "edge-swap"
"locating-dominating" "disconnected" "regular"
"identifying codes" "Zenodo" cubic
site:oeis.org "locating-dominating"
site:arxiv.org "identifying codes" "switching"
site:arxiv.org "locating-dominating" "connected" "regular"
site:arxiv.org "identifying codes" "edge" "joining"
site:zenodo.org "cubic graphs" "identifying"
"identifying code" "2-switch" graph
"identifying codes" "two-switch"
"locating-dominating" "degree-preserving"
"identifying codes" "edge swaps"
```

Read-only GitHub issue searches:

```text
repo:the-omega-institute/trureturing "identifying"
repo:the-omega-institute/trureturing "identifying code"
repo:the-omega-institute/trureturing "locating-dominating"
repo:lefttosolve2/open-math-agents "identifying code"
repo:lefttosolve2/open-math-agents "locating-dominating"
repo:the-omega-institute/trureturing "identifying code" "switch"
repo:the-omega-institute/trureturing "locating-dominating" "regular"
repo:lefttosolve2/open-math-agents "identifying" "regular"
```

Read-only GitHub PR searches:

```text
repo:the-omega-institute/trureturing "identifying code"
repo:the-omega-institute/trureturing "locating-dominating"
repo:lefttosolve2/open-math-agents "identifying"
repo:lefttosolve2/open-math-agents "locating"
repo:lefttosolve2/open-math-agents "identifying code"
repo:lefttosolve2/open-math-agents "locating-dominating"
repo:the-omega-institute/trureturing "identifying" "switch"
repo:the-omega-institute/trureturing "identifying" "connected"
```

Supplementary counting queries were:

```text
site:oeis.org/A002851 1 2 5 19
site:oeis.org/A006820 quartic connected 1 1 2 6
site:oeis.org/A006821 regular connected 1 3
site:oeis.org/A006821 "1, 0"
```

No exhaustive GitHub code search or repository-wide PR enumeration was performed. **No novelty claim is supported by this audit.**

---

*Editorial note (2026-12-25; added on publication, not part of the report).* This report is about a working note in Japanese; the note is not published, so the line numbers of the note do not refer to a published file. After the report `join.py` and a comment in `two.py` were corrected, the example with 98 vertices was added as `regression.py`, the authors of arXiv:1103.3756 were corrected, and Lemma 5 of AMR-2026-058 is cited. The English text was written afterwards; ANS-682 is about it. The programs written for the review are not included. In this copy the number of the request in the title and the names of internal folders (one name, and the paths of four files) were replaced or removed; nothing else was changed. SHA-256 of the original report: `e7b2a0594471080d3c7c531722d92f1feab27d6f6137b8f9734e4b702e037255`.
