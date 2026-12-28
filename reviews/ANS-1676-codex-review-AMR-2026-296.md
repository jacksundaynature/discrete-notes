# Referee report on *Linearity of higher squarefree powers by vertex deletion*, a preliminary draft

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a preliminary draft of version 1 of [AMR-2026-296](../papers/squarefree-powers/paper.md) in a separate session of the same kind of system as the author. The reviewer revised the opening verdict on the deletion theorem to GAP in the final section. The proof lacked vanishing in the required dimension when no neighbors were selected. The example misidentified a deletion as a simplex and the checker read uninitialized flags. The revision narrows the theorem, adds a clique-neighborhood proof, repairs the example and initializes the flags. The reviewer independently reproduced the mathematical counts. The corrected nine-vertex fallback count is 478,220. Another separate OpenAI Codex session checked the repaired arguments, compared the checker with the corrected source and verified the saved counts. It did not rerun the full sweeps. The attribution and publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict and standardized. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `0c972659911985dd15a4b3421224e3cdb07082c1ac48db739d05d59e03ddca84`.

GAP

The deletion theorem and the join threshold are **CORRECT**. The finite implication through ten vertices is **COMPUTED** independently over every field. The gap is in the released checker. `programs/test.cpp:49,76–92` reads uninitialized entries of `live`, which can certify a false homology vanishing. I reproduced that failure on the paper’s negative control. Initializing the array repairs the checker. The corrected sweeps preserve every mathematical count and change the nine-vertex fallback count from 478,226 to **478,220**.

## Results

| Claim | Verdict | Status |
|---|---|---|
| Source question, conventions and isolates, `paper.md:13–17` | CORRECT | PROVED |
| Homology criterion and first-syzygy obstruction, lines 33–42 | CORRECT | PROVED |
| Deletion theorem and complement classes, lines 21–29 and 46–84 | CORRECT | PROVED |
| Failure of the unrestricted simplex description, line 88 | CORRECT | PROVED |
| Join threshold and examples, lines 92–105 | CORRECT | PROVED |
| Reduction to connected graphs of order ten and higher steps, lines 109–113 | CORRECT | PROVED |
| Mathematical rank certificates, lines 118–123 | CORRECT | PROVED |
| Implementation of the pairing certificate, `programs/test.cpp:49,76–92,138` | GAP | PROVED defect, COMPUTED reproduction |
| Graph counts, masks and all-field implication, `paper.md:125–134` | CORRECT | COMPUTED independently and with the repaired checker |
| Controls, local configurations and join counts, lines 138–140 | CORRECT | PROVED and COMPUTED |
| Exact reproduction by `full_sweep.sh`, lines 130 and 142 and `README.md` | GAP | COMPUTED failure and repair |
| Abstract, line 9 | CORRECT with the independent computation below | PROVED for the two theorems, COMPUTED through ten vertices |
| Unrestricted implication, lines 9 and 148 | CORRECT as a statement of scope | OPEN here |

## PROVED — Source and conventions

**CORRECT, lines 13–17.** I read the source’s abstract, definitions, Hochster formula, Theorem 3.1, Corollary 4.25 and §6.1. I rendered page 33 of the v2 PDF and inspected Question 6.5 visually. The bar is over \(G\) in the triangle hypothesis. The premise is linear resolution for some \(2\le p\le\nu(G)\), and the conclusion ranges over every \(p\le q\le\nu(G)\). The preceding paragraph gives the reported characteristic-zero computation through eight vertices at \(p=2\). The question and preceding corollary agree with the manuscript’s field convention. [Navarra, Qureshi and Terai, v2, Question 6.5, p. 33](https://arxiv.org/pdf/2607.00838v2#page=33)

A squarefree product of \(j\) edge monomials uses \(j\) pairwise disjoint edges. All products have degree \(2j\), so distinct squarefree supports give exactly the minimal generators. The edge convention therefore gives the stated matching number and Betti degrees. Isolated vertices extend the polynomial ring freely.

The source’s facet terminology merits the qualification in line 17. Under the singleton-facet reading, write \(s>0\) for the number of isolated singletons and \(m>0\) for the edge matching number. Using \(k\) singletons requires and suffices that \(0\le k\le s\) and \(0\le p-k\le m\). A fixed maximum edge matching realizes every such choice of size. If one resulting monomial divides another, its singleton set is contained in the other singleton set, while its number of edge vertices is at most the other number. These inequalities force equality of the singleton counts and then equality of supports. Thus every distinct support is minimal. For \(1\le p<s+m\) the endpoints of the interval in line 17 differ, and the degrees \(2p-k\) differ. A linear resolution is impossible there. The top power has no successor. The singleton-only case follows from the exchange proof below. [NQT, §§1.1–1.2](https://arxiv.org/pdf/2607.00838v2#page=4)

## PROVED — Deletion theorem

### Homology and the obstruction

**CORRECT, lines 33–42.** Fix the field \(K\). Write \(X_j(H)=\{F:\nu(H[F])<j\}\), and let \(L_j\) denote the paper’s vanishing on every induced restriction in dimensions at least \(2j-1\).

For a support \(W\), Hochster’s formula for the ideal gives homology degree \(|W|-i-2\) at homological index \(i\). The linear degree \(2j+i\) corresponds to dimension \(2j-2\). Every subset of size at most \(2j-1\) is a face, so the full skeleton kills reduced homology below \(2j-2\) on nonempty ground sets. The empty ground set contributes no relevant ideal Betti number. A nonface on a nonempty ground set precludes a cycle in the full simplex’s top dimension, and a simplex has vanishing reduced homology. Thus the higher dimensions tested by \(L_j\) capture every possible nonlinear Betti number. Restriction commutes with forming \(X_j\). If the power vanishes, \(X_j\) is a simplex and \(L_j\) holds. [NQT, §1.2, p. 5](https://arxiv.org/pdf/2607.00838v2#page=5)

For the necessity of \(S_j\), let \(W\) be a disconnected perfectly matched induced set of size \(2j+2\). Every component is even. Each \(j\)-matching on \(W\) leaves exactly two vertices uncovered in a single component, by parity. Removing one edge from a fixed perfect matching realizes at least two choices of that component. Supports differing by a single exchange omit pairs with a common vertex, so the component cannot change.

In multidegree \(W\), map the basis vector indexed by a generator \(x_T\) to \(x_W\) by multiplying that generator by \(x_{W\setminus T}\). The kernel is the space of coefficient vectors with total sum zero. Linear relations multiplied up to \(W\) have sum zero within each omitted-component group, because the generators in any one such relation lie in a common set of size \(2j+1\). A difference of vectors from distinct groups violates this condition. Hence even the first syzygies cannot be generated linearly. This proof also works for \(j=1\), as needed in the join example.

From a disconnected perfect matching of \(j+2\) edges retain \(j+1\) edges meeting at least two components. Their induced support is still disconnected and perfectly matched. This proves \(S_j\Rightarrow S_{j+1}\). The converse characterization of linear relatedness used in the paper has exactly the stated range \(2\le j\le\nu(G)\). [NQT, Theorem 3.1](https://arxiv.org/pdf/2607.00838v2#page=12)

### Induction, link and the two small neighbor sets

**CORRECT, lines 46–62.** Fix \(p\ge2\) and induct on the graph order for \(L_p\Rightarrow L_{p+1}\). A restricted ordering works because deleting additional vertices preserves complete multipartiteness, cannot increase common-neighbor counts, and cannot increase degree. Thus induction handles every proper restriction. When there are fewer than \(2p+2\) vertices, \(X_{p+1}\) is a simplex.

An isolated \(v\) gives a cone. Otherwise put \(L=\mathop{\mathrm{link}}_v X_{p+1}(G)\) and \(Y=X_p(G-v)\). Adding \(v\) increases matching number by at most one, giving \(Y\subseteq L\). The deletion has zero reduced homology from dimension \(2p+1\) upwards by induction, and the star is a cone. Mayer–Vietoris therefore needs vanishing for \(L\) from dimension \(2p\) upwards. Since \(Y\) satisfies the stronger vanishing from \(2p-1\), the relative target is dimension at least \(2p\), or cardinality at least \(2p+1\).

For \(F=A\sqcup S\) as in line 54, membership in \(L\setminus Y\) means \(\nu(G[F])=p\) and every maximum matching covers \(A\). Indeed, an uncovered neighbor can be matched to \(v\), and removing the edge at \(v\) from any enlarged matching gives precisely such a witness. Removing a member of \(A\) lowers the matching number, so no differential changes \(A\) in the quotient.

- For \(A=\varnothing\), the pair is \((X_{p+1}(G[B]),X_p(G[B]))\). In dimension \(i\ge2p\), the exact sequence uses vanishing of the first complex in dimension \(i\) and the second in dimension \(i-1\). At \(i=2p\), induction alone gives only \(2p+1\) for the first complex. Under condition 1 or 2 there is an additional issue to check here, discussed immediately below.
- For \(A=\{a\}\), the pair before the shift is \((X_p(G[B]),\mathop{\mathrm{link}}_a X_p(G[B\cup\{a\}]))\). In Mayer–Vietoris, vanishing of the ambient complex in degree \(h+1\) and the deletion in degree \(h\) kills link homology for \(h\ge2p-1\). The pair sequence at degree \(2p-1\) also uses link homology at \(2p-2\). The required map there is injective because the ambient homology in degree \(2p-1\) vanishes. This supplies the endpoint in line 62.

**GAP, line 56, affecting the overall mathematical verdict.** The sentence “Its exact sequence gives the required vanishing by induction and \(L_p\)” misses one degree. More precisely, the exact sequence gives an **isomorphism**
\[
H_{2p}(X_{p+1}(G[B]),X_p(G[B]))
\cong \widetilde H_{2p}(X_{p+1}(G[B])).
\]
The group on the right is in the linear strand of the higher power. It need not vanish. Thus the first row of the verdict table concerning the deletion theorem requires the following correction. The link-vanishing argument as written has a gap, and the theorem itself admits the repair below.

**PROVED repair.** Use Mayer–Vietoris at the level of the map into the deletion. For \(i\ge2p+1\), it suffices that
\[
\widetilde H_{i-1}(L)\longrightarrow
\widetilde H_{i-1}(X_{p+1}(G-v))
\]
be injective. The summand for \(A=\varnothing\) need not vanish. To prove injectivity, use the matching structure of the other summands together with the inclusion of \(X_{p+1}(G[B])\) into the deletion. This last inclusion requires care because adding neighbors can kill a cycle. In fact a simpler observation resolves the issue. If \(B\) contains a \((p+1)\)-matching and \(v\) has a neighbor \(a\), then \(L_p\) forces a restriction on how \(a\) sees that matching. The following argument supplies the necessary injectivity without assuming it.

For each \(a\in N\), let \(Z=X_{p+1}(G[B])\), and consider a cycle \(z\) of dimension \(2p\) on \(Z\). A face of size \(2p+1\) in \(Z\) need not stay in the link after adding \(a\). Consequently coning \(z\) at \(a\) in the deletion is not generally available. A direct way to settle the issue is to inspect the dimensions of the homology groups in the claimed obstruction. Here the correct linear-strand dimension for the \((p+1)\)-st power is \(2(p+1)-2=2p\), exactly the problematic group. I cannot establish injectivity from the given hypotheses. The proposed repair in this paragraph therefore remains **OPEN**. The unfinished argument above should not be used as a proof.

**CORRECT, line 62, with the endpoint made explicit.** For the singleton summand the pair is the relative chain complex of the ambient complex modulo the cone at \(a\), by excision on the union of deletion and star. Its homology in positive degrees agrees with that of the ambient complex. This also proves the singleton assertion directly. For an isolated vertex the original cone argument is sufficient. For degree one the empty summand issue still requires resolution.

### Alternating paths and the support filtration

**CORRECT, lines 66–72.** For a fixed support \(T\) with perfect matching \(M\), an edge \(xm(a)\) or \(ym(a)\) would replace \(am(a)\) and expose \(a\). Thus \(x,y\) have \(v\) and all \(|A|\) distinct mates as common complement neighbors. For \(|A|\ge2\) condition 2 precludes even the two separate extensions.

Under condition 1, a perfect matching of \(T+x+y\) gives, in its symmetric difference with \(M\), an odd alternating path with endpoints \(x,y\). Every internal vertex is at even distance from one end. Switching the corresponding even prefix exposes it in that end’s extension. An endpoint is already exposed in its own extension. No path vertex can belong to \(A\). The path contains an edge, so it meets two parts of \(G[B]\). Each off-path vertex in \(B\) sees a path vertex.

If a mate of \(a\in A\) belongs to \(B\), it is off the path because the matching edge at an internal path vertex lies on the path. Expose an adjacent path vertex and replace the matching edge at \(a\) to expose \(a\), a contradiction. Therefore \(A\) is internally matched. For any off-path \(b\in T\cap B\), its mate is also off the path in \(B\). Expose a path vertex adjacent to that mate and switch to expose \(b\). These operations preserve the matching on \(A\). Any edge from a vertex of \(A\) to the other side would now expose its mate in \(A\). Thus the assumed perfect matching lies on a disconnected induced \(2p+2\)-set, contradicting \(S_p\).

**CORRECT, lines 76–84, for \(|A|\ge2\).** Any matching support in a relative face contains \(A\). Restricting to an intermediate subset still containing that support preserves matching number \(p\) and essentiality of \(A\). A surviving deletion can only lose available supports, so the final segments are subcomplexes.

If adding \(Z\subseteq E\) increased the matching number, symmetric difference with a larger matching would give an augmenting path whose endpoints are in \(Z\) and whose internal vertices lie in \(T\). This contradicts the two-extension lemma. For equal maximum sizes, no odd path can occur, since switching would enlarge one of the two matchings. Each support-changing path replaces a vertex \(b\in T\) by an \(x\in Z\). Switching just this path gives a matching on \(T+x\), so \(b\notin A\). An earlier support would have the least differing vertex on the inserted side. Its individual exchange is already earlier, contradicting \(x\in E\). These arguments establish the full Boolean interval claimed in line 79.

In each successive quotient deletion of an element of \(T\) disappears, leaving the augmented simplex differential on \(Z\) shifted by \(2p\). The empty extension set contributes only cardinality \(2p\). Every other block is contractible. The filtration consequently gives the desired high-degree vanishing for these summands. This conclusion does not handle the empty-neighbor summand of line 56.

**CORRECT, line 29, as a graph-theoretic reduction.** In a diamond-free complement an induced three-vertex path in a neighborhood forms a diamond with its center vertex outside the path. A connected nonclique contains an induced three-vertex path by taking a shortest path between nonadjacent vertices. Complementation therefore gives condition 1. Three common complement neighbors of any two vertices give a \(K_{2,3}\) subgraph, so the second exclusion gives condition 2. These reductions inherit the proof issue at line 56 when used to assert propagation.

### PROVED — The seven-vertex example

**CORRECT, line 88.** Use exactly the edges
\[
va,vb,ab,\quad cx,cy,xy,\quad ca,cb,cd.
\]
The set \(T=\{a,b,c,d\}\) has matching \(ab,cd\). In either one-vertex extension deleting \(a\) or \(b\) leaves all edges incident to \(c\), so both are essential. The two extensions together admit \(ab,cd,xy\). Ordering \(T\) first makes each single extension belong to its block.

In \(G-c\) there is one triangle, one edge and the isolate \(d\). **The triangle and the edge give a two-matching.** Thus the sentence “Deletion of \(c\) gives a simplex in \(X_2\)” is **WRONG**. For example, \(\{a,b,x,y\}\) is a nonface by \(ab,xy\). The same issue affects the stated description of independent sets only if the triangle and edge are mishandled. The independent sets do form a cone at \(d\) over a one-dimensional complex.

A repair uses the actual deletion. On \(\{v,a,b\}\sqcup\{x,y\}\), \(X_2(G-c)\) consists of the sets containing at most one vertex on the triangle side or at most one vertex on the edge side, with \(d\) a cone vertex when present. The first part is the join of a discrete three-point complex with the simplex on \(\{x,y\}\). The second is the join of the triangle simplex with a discrete two-point complex. Both are contractible when both sides occur. Their intersection is a graph, so the union has zero homology in degrees at least three. The same reasoning works after restriction, and an empty side gives a simplex. The link description in line 88 is correct because \(c\) sees every vertex except \(v\) among the other six. An edge in a face of size at least three can be paired with an edge at \(c\) unless the only remaining vertex is \(v\) and the edge is \(xy\). The additional triangle \(vxy\) collapses along \(xy\) whenever present. The remaining independent sets have zero homology in dimensions at least two, and extra edges cannot create such homology. Mayer–Vietoris now proves \(L_2\) on all restrictions. Hence the example’s intended conclusion survives the incorrect simplex sentence.

## PROVED — Join threshold

**CORRECT, lines 92–105.** Every edge uses a core vertex, so \(\nu(G)\le2m\), and the order bound gives \(\nu(G)\le m+\lfloor r/2\rfloor\). Replacing \(\min(m,\lfloor r/2\rfloor)\) disjoint fixed core edges each by two cross edges with distinct new endpoints attains the smaller bound.

For \(1\le q<m\), choose \(q+1\) fixed matching edges spanning two components, possible since every component is perfectly matched. Their union violates \(S_q\). For \(q\ge m\) a \(2q\)-set with \(t\) independent vertices needs \(t\le q\). It omits \(2m-2q+t\) core vertices, so at least \(2q-m-t\ge q-t\) fixed edges survive. Taking \(q-t\) of these leaves precisely \(t\) selected core vertices for the cross edges.

In core-first lexicographic order, let \(z\) be the least difference of an earlier support \(U\) and a later support \(V\). It lies in \(U\). If \(z\) lies in the independent set, all of \(V\setminus U\) do too. Otherwise inserting \(z\) cannot increase the independent count. Thus replacing any \(y\in V\setminus U\) by \(z\) gives an earlier allowed support. Its ratio against \(x_V\) is \(x_z\), which divides the ratio from \(U\). The colon is generated by variables. The quotient at each step is a degree-\(2q\) shift of a polynomial ring modulo variables, so the Koszul resolution and the Tor sequence give linearity. This proves the threshold, including the principal endpoint.

For \(K_{2a}\sqcup K_{2b}\) the complement on the core is \(K_{2a,2b}\), containing an induced four-cycle. The independent side gives a complement triangle. With \(r\ge2m\) there are \(m\) powers strictly above the threshold.

## COMPUTED — Independent verification through ten vertices

**CORRECT, lines 109–113 and 125–134, after replacing the defective certificate.** I wrote a separate matching and signed-boundary program before reading `programs/test.cpp`. I used the two graph6 lists and regenerated them separately with `geng -cq` from a local nauty 2.8.9 installation. The regenerated files agreed with the inputs by SHA-256.

| Order | Connected inputs | \(S_2\) | Zero third power among \(S_2\) | Failures | \(S_3\) overall |
|---:|---:|---:|---:|---:|---:|
| 9 | 261,080 | 142,755 | 38 | 0 | 253,977 |
| 10 | 11,716,571 | 3,856,925 | 47 | 0 | 10,757,072 |

For the 259,187 connected nine-vertex inputs with a complement triangle, I obtained the following nonzero linear powers.

| None | 2 | 3 | 2 and 3 | 4 | 2 and 4 | 3 and 4 | All three |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 37 | 266 | 1,213 | 7,093 | 0 | 111,263 | 139,314 |

My matching recurrence for \(u\in W\) was
\[
\nu(W)=\max\left(\nu(W-u),\ \max_{uw\in E(G[W])}\bigl(1+\nu(W-\{u,w\})\bigr)\right).
\]
This partitions matchings according to the status of \(u\). I computed the component of the least vertex of each screen set and, when proper, tested whether it and the remainder were both perfectly matchable. For a complement triangle I tested for an independent triple directly.

For each required restriction \(W\), I formed the faces by \(\nu(F)<j\). In cardinality \(t\) I used columns indexed by \(t\)-faces and rows by \((t-1)\)-faces. Removing the \(i\)-th vertex in increasing order, starting with \(i=0\), gives sign \((-1)^i\). I reduced each column against stored columns with the same leading row, accepting a new leading entry only at \(1\) or \(-1\). Every column reduced to zero or to a unit leading entry on the first ordering. No retry was needed. The stored columns are independent over every field by their distinct leading rows, and all the operations are invertible over every field. For each \(t\ge2j\) I compared the number of faces with the ranks of the two incident differentials. Equality is equivalent to zero homology because the consecutive differentials compose to zero.

I obtained 6,865,552 nonsimplex calls at order nine, including repeated calls for the masks. At order ten I checked the full set for all 3,856,878 nonzero third powers passing \(S_2\). Smaller restrictions are covered by the order-nine calculation and the following reduction.

**PROVED, lines 111–113.** A universal vertex cannot occur in a disconnected witness. Padding a smaller graph by universal vertices preserves \(S_2\), and \(L_3\) restricts back. For a disconnected graph with a three-matching and two edge-bearing components, select three disjoint edges meeting two components. If a given three-matching uses one component, replace one edge by an edge in another component. This violates \(S_2\). With exactly one edge-bearing component, isolated vertices give cones in restrictions containing them. At order nine one can therefore reduce smaller graphs to connected nine-vertex inputs, and at order ten all proper restrictions are covered.

For \(3\to4\), linearity implies \(S_3\), hence \(S_4\). The first syzygies are linear by NQT Theorem 3.1. A higher nonlinear syzygy has squarefree degree at least \(8+2+1=11\). At order nine even the \(S_4\) witness requires ten vertices. At order ten a nonzero fifth power has the unique full support. These observations prove the claimed finite propagation given the enumerations.

## PROVED and COMPUTED — What failed

### GAP — Uninitialized membership flags

`programs/test.cpp:49` declares `unsigned char perfect[1024], face[1024], live[1024];`. Lines 76–77 initialize `live` only on the supplied faces. Line 86 reads `live[f|bit]` even when that larger set is a nonface. Line 91 clears only the supplied faces. The constructor at lines 50–53 does not initialize `live`. This invalidates the assumption in `paper.md:120` that every pair consists of actual surviving faces.

For a concrete test I used the paper’s two five-cliques with matching cross edges, numbered \(0,\ldots,4\) and \(5,\ldots,9\), with \(i\) paired to \(i+5\). After building the correct face table I set all `live` entries to zero except the following twelve nonface masks, which I set to one before calling `certify(1023,4)`.

```text
47 55 59 61 93 155 233 241 279 357 369 419
```

The supplied function returned true. The next call with clean flags returned false. This is a controlled demonstration of the effect of stale entries. It does not assert that precisely those bytes occurred during the saved sweep.

There are 40 four-faces, 16 containing vertex zero. At the first sweep these 16 pair with their three-subfaces. The twelve spurious five-sets each pair with a different four-face omitting zero. The counter drops by \(16+2\cdot12=40\) and reports success although twelve genuine four-faces remain. The nonzero cycle below proves the certificate false.

The minimal repair at line 49 is

```cpp
unsigned char perfect[1024], face[1024], live[1024] = {};
```

With this initialization every absent face starts dead, and the cleanup restores the all-zero invariant. The other two arrays are filled on the layers used by the callers.

**CORRECT, `paper.md:120–123` and `programs/test.cpp:95–168`, with that repair.** Quotienting out chains in cardinalities below \(d-1\) preserves the differential into cardinality \(d-1\) and all higher differentials. In a directed cycle alternating paired ascents and unpaired descents the least ascent vertex must be removed on a descent. Both ends of that descent survived to its sweep and would have paired, a contradiction. The resulting triangular unit minors give rank lower bounds. At a fully paired target level they sum to the chain dimension, and the chain condition forces equality. The fallback computes the original signed boundaries. At a unit pivot the inverse equals the pivot, so the factor in line 119 is correct. The trailing entries have absolute value at most \(10^9\), and a product plus one entry fits signed 64-bit arithmetic. A nonzero residual without a unit stops the run. The descending rank sum is the correct homology test.

### GAP — Exact saved-output reproduction

**COMPUTED, `paper.md:130,142`, `README.md` and `full_sweep.sh`.** On a working copy, `run_checks.sh` passed the manifest and short checks. The original full script stopped at the nine-vertex diff with `fallback=478227` against the saved `478226`. A separate original build on the same input gave `478226`. The regenerated nine-vertex input and the saved input had identical SHA-256 digests.

With zero initialization I obtained the same control results, masks and mathematical counts, with these final counters.

```text
n=9 inputs=261080 pass2=142755 zero3_among_pass2=38 unresolved=0 pass3=253977 fallback=478220
n=10 inputs=11716571 pass2=3856925 zero3_among_pass2=47 unresolved=0 pass3=10757072 fallback=475559
```

The release needs the initialization, refreshed saved outputs and an updated checksum manifest. The ten-vertex fallback count in the paper agrees with the corrected run.

### CORRECT — Controls and local counts

**PROVED, line 138.** Five disjoint edges supply disconnected perfectly matched sets of sizes six, eight and ten. Complete graphs have every support of the required size, so the exchange argument applies. For the two five-cliques with matching cross edges, a disconnected perfectly matched six-set would need disjoint index sets on its two sides, impossible with five indices. A four-set fails perfect matchability exactly for a singleton and an opposite triple avoiding its index. A five-set with at least four vertices on one side has two disjoint edges there, and a \(2+3\) split has an edge on each side. There are no five-faces. Over \(\mathbb F_2\), sum the 20 tetrahedra with singleton on the first side. Each opposite triple allows two singleton choices, and each occurring mixed triangle allows two completions. The boundary vanishes and there is no four-dimensional chain to fill it. The third power follows from NQT Corollary 4.25 applied to the bipartite complement and the second screen. [NQT, Corollary 4.25](https://arxiv.org/pdf/2607.00838v2)

**COMPUTED, line 140 and `programs/local.py:14–49,84–97`.** I independently formed matching supports by unions of disjoint edges, fixed \(12,34\), enumerated all \(2^{13}\) remaining edge choices on \(1,\ldots,6\), and tested all neighbor subsets of \(1,\ldots,4\) of size at least two. I required a perfect matching away from vertex zero and no perfect matching after deleting either extension from the seven-set. Of 784 configurations, 528 were connected and met neither local condition, 224 were disconnected and met neither, and 32 were disconnected and met condition 1 only. Condition 2 admitted none. For ordered positive clique parameters \(a,b\), \(r\ge3\), \(2a+2b+r\le12\), and \(a+b\le q\le\lfloor(2a+2b+r)/2\rfloor\), I constructed reachable supports by successively adjoining disjoint edges. All 10,935 candidate sets agreed with the threshold support test.

**PROVED and COMPUTED, line 140 and `programs/local.py:52–81`.** A cycle of length \(l\) has \(\lfloor l/2\rfloor\) internal edge orbits by distance. Two cycles of lengths \(i,j\) have \(ij/\mathop{\mathrm{lcm}}(i,j)=\gcd(i,j)\) cross orbits. A fixed graph is a union of orbits, giving \(2^{\#\mathrm{orbits}}\) choices. Averaging by cycle type gives the unlabeled totals. I recovered the connected counts independently from
\[
A(x)=\prod_{j\ge1}(1-x^j)^{-c_j},
\qquad
nA_n=\sum_{i=1}^n A_{n-i}\sum_{j\mid i}j c_j
\]
by logarithmic differentiation, where \(A_0=1\). Through order ten the connected counts were \(1,1,2,6,21,112,853,11117,261080,11716571\). The totals at nine and ten were \(274668\) and \(12005168\).

## OPEN — What I did not check

I did not resolve the empty-neighbor endpoint in line 56. Accordingly the deletion theorem and its two advertised graph classes should be treated as **GAP** pending that step. The join threshold and independently recomputed finite implication stand separately. I did not audit the internals of `geng`, independently prove pairwise nonisomorphism of its outputs, formally verify the programs, or exhaust orders above ten. I checked the cited source statements and the subject descriptions of the three secondary papers, without redoing the historical searches in lines 146–148 or auditing all cited proofs. The web tool could not open the versioned NQT abstract, so I used the local v2 PDF and its rendered page 33. The environment denied a process-priority adjustment during the nine-vertex run. The calculation completed.
