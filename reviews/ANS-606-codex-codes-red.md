**Referee report**

**Overall verdict: Theorems D and E are PROVED**, with the proof details supplied below. Theorem D retains finite computational dependencies. I independently verified every construction case needed to bridge its general counting argument.

No counterexample or substantive mathematical gap was found. The supplied `run_checks.sh` did **not** complete in this review because of permission failures; its Python checks were subsequently run separately. The exact-search outputs were inspected and the search logic audited, but that C++ search was not rerun.

References below to line numbers mean the submitted `NOTE.md`, unless explicitly marked `[M]` for the `NOTE.md` of ANS-603.

| Item | Verdict |
|---|---|
| Lemma 1: \(2I\le R\) | **PROVED** |
| Lemma 1: excluded-pair count | **PROVED** |
| Lemma 1: \(s(d+1-s)\le3\delta/2\) | **PROVED** |
| Final obstruction and threshold arithmetic | **PROVED** |
| Section 2: \(M_0\), including odd \(X\) | **PROVED** |
| Section 2: four-set selection count | **PROVED** |
| Finite cases delegated to computation | **PROVED, computer-assisted** |
| Signature conditions and degree completion | **PROVED** |
| \(d=7,n=24\) example; exclusion at \(n=22\) | **PROVED** |
| Theorem D | **PROVED, with finite computational dependencies** |
| Theorem E: lower bound | **PROVED** |
| Theorem E: \(P<1\) case and inherited dependencies | **PROVED** |
| Theorem E: \(P=1\), including construction of \(M'\) | **PROVED** |
| Supplied runner as a completed validation | **GAP in execution only** |

**1. Lemma 1 — PROVED**

For lines 22–24, write \(h_u=\deg_H(u)\), let \(L\) be the number of leaves, and let \(B=\{u:h_u\ge3\}\). There are no isolated vertices because every detector signature has size at least two.

A leaf cannot have a neighbour of degree one: their closed signatures would coincide. It cannot have a neighbour of degree two: the two signatures would differ by one element. Consequently every leaf is attached to \(B\).

If \(i(u)\) counts the neighbours of \(u\) in \(B\), then
\[
L\le\sum_{u\in B}(h_u-i(u)).
\]
Therefore
\[
\begin{aligned}
R
&=\sum_u(2h_u-3)\\
&=-L+\#\{u:h_u=2\}
  +\sum_{u\in B}(2h_u-3)\\
&\ge \#\{u:h_u=2\}
  +\sum_{u\in B}(h_u-3+i(u))\\
&\ge\sum_{u\in B}i(u)=2I.
\end{aligned}
\]
This proves the assertion in line 24.

The excluded-pair count in line 26 is also correct. If \(uv\in E(H)\) has an endpoint \(u\) of degree at most two, then:

- when \(h_u=1\), the pair \(\{u,v\}\) equals \(N_S[u]\);
- when \(h_u=2\), it is contained in \(N_S[u]\), with one element missing.

Thus \(\{u,v\}\) cannot be a non-detector signature. These are distinct forbidden pairs, and their number is exactly \(e(H)-I\). Distinct two-element non-detector signatures consequently satisfy
\[
P\le\binom{s}{2}-e(H)+I.
\]

For lines 28–29, use \(x\le3(x-2)\) when \(x\ge3\):
\[
ds-2e(H)
\le2P+3X
\le s(s-1)-2e(H)+2I+3X.
\]
It follows that
\[
s(d+1-s)\le2I+3X
\le R+3X
\le\frac32(R+2X)=\frac32\delta.
\]
The last inequality uses \(R\ge0\), which already follows from \(R\ge2I\).

**2. Lower obstruction and threshold formula — PROVED**

The monotonicity assertion in line 31 is valid on admissible orders. At an exceptional RED order with ceiling slack one, moving to the next admissible order raises the ceiling; the extra exceptional correction therefore causes no downward step in \(F\).

For even \(d\), the last order with \(F(d,n)\le d\) is
\[
n_*=\left\lfloor\frac{d(2d+1)}4\right\rfloor,
\]
with slack zero or two.

For odd \(d\), the slack at the last such even order is respectively
\[
3,\ 5,\ 7,\ 9
\quad\text{for }d\equiv1,3,5,7\pmod8.
\]
In the last residue class, the later order with ceiling slack one is exceptional and already has \(F=d+1\).

At \(n_*\), the proposed size is \(s=d\), so Lemma 1 requires
\[
2d\le3\delta.
\]
This fails for every \(d\ge8\), with the residue-specific starting values stated in line 31. The next admissible order is exactly the threshold in Theorem D.

The additional exclusions in line 32 are correct:

- \(d=6,n=19\): \(s=6,\delta=2\), requiring \(6\le3\);
- \(d=7,n=22\): \(s=6,\delta=2\), requiring \(12\le3\).

I also independently checked the threshold arithmetic and strict obstruction for every \(8\le d\le2000\). That finite check supports, but is not needed for, the residue calculation above.

**3. Section 2: arithmetic and \(M_0\) — PROVED**

The choices in lines 36–43 give
\[
\delta=2X+r,\qquad s\equiv r\pmod4,\qquad 0\le X\le d+1.
\]
The first star contributes \(r\) to \(R\), and every remaining claw contributes zero.

The parity identity follows directly from
\[
\delta=2X+4e(H)-3s=(2d+1)s-4n:
\]
\[
ds\equiv X\pmod2.
\]
Hence \(X\) odd forces \(d,s\) odd, and then \(k=s-1-d\) is odd.

For even \(X\), the distance classes in line 44 have the required degree \(k\), including the antipodal matching when necessary. Their distances are at least four, so they avoid \(H\).

For odd \(X\), the long-distance part has degree \(k-1\), and all its distances are at least five. The remaining edges in line 45 form a matching on \(S\setminus T\):

- for \(r=1\), \(T=\{0,1,3\}\), leaving vertices \(2,4\) of the first star for the boundary matching;
- for \(r=3\), \(T=\{0,1,2\}\), with the additional edge \(\{4,5\}\).

The two edges assigned to each small star, together with the final boundary edge, cover every vertex outside \(T\) exactly once. Adding the triangle on \(T\) gives degree two there. All these short edges have distance at most four and avoid \(H\).

Thus \(M_0\) has degree \(k\) outside \(T\), degree \(k+1\) on \(T\), contains its triangle, and shares no edge with \(H\).

**4. Four-set selection and the finite cases — PROVED**

The bounds in line 48 are valid:
\[
|E(R)|\ge\frac{ds-3}{2}-(s-1),
\qquad
\Delta(R)\le d-1.
\]
The subtraction of \(3/2\) allows for the three additional degree units when \(X\) is odd.

For a selected edge \(e\), at most \(2d\) candidate edges intersect it. For each prohibited four-set, at most one candidate \(e'\) has \(e\cup e'\) equal to that set. Removing two edges per completed selection therefore gives the stated sufficient inequality.

The simplified condition
\[
s(d-2)>7d+7
\]
is conservative but sufficient. It holds for \(s\ge d+1\) when \(d\ge10\). For \(d=6,7,8,9\), it holds starting at \(s=13,12,11,11\), respectively.

Consequently the ranges left to computation are exactly the ranges listed in line 48, intersected with admissible values \(s=F(d,n)\). Their complete order coverage is:

| \(d\) | Detector counts needing computation | Corresponding orders \(n\) | Cases |
|---:|---|---|---:|
| 6 | \(7\le s\le12\) | \(20,\ldots,39\) | 20 |
| 7 | \(8\le s\le11\) | \(26,28,\ldots,40\) | 8 |
| 8 | \(9\le s\le10\) | \(35,\ldots,42\) | 8 |
| 9 | \(s=10\) | \(44,46\) | 2 |

I independently verified all **38** resulting graphs. The verifier uses the author’s constructor but does not import its validity predicate. It reconstructs adjacency and checks simplicity, regularity, domination and every pairwise RED separation condition directly. All passed.

There is no omitted family of small-\(s\) cases.

**5. Signatures and degree completion — PROVED**

The incidence accounting in line 50 is correct. Each selected matching contributes one incidence at each vertex of its four-set, so removing those edges and inserting the four-set preserves detector demands. On \(T\), its additional signature compensates for the additional \(M_0\)-degree. The slack identity then gives exactly \(n-s\) signatures.

The separation argument in lines 52–56 is complete:

- two-element signatures are distinct and avoid detector leaf signatures;
- every pair inside \(T\) lies in \(M_0\);
- a matching covering a four-set containing \(T\) would require an edge inside \(T\), which is unavailable in \(R\);
- a four-set covered by two \(R\)-edges cannot equal a star signature, because covering its centre would require an \(H\)-edge;
- the only possible four-set contained in the five-vertex star is its leaf set, which is explicitly excluded.

These checks exhaust equal signatures and signatures differing by one element.

For degree completion, residual degrees lie in
\[
a=d-4\le d-|A|\le d-2=b,
\]
and their sum is even. The Erdős–Gallai argument works when \(a\ge2\) and \(t=n-s\ge2b\). In the middle case \(a<k\le b=a+2\),
\[
(t-k)a\ge ba\ge2b\ge k(b-k+1),
\]
which supplies the required inequality.

Line 59 establishes the needed bound on \(t\). Thus the graph completion is valid.

**6. The \(d=7\) exception — PROVED**

The exclusion at \(n=22\) follows immediately from Lemma 1, as above. The example at \(n=24\) is valid. It also admits the following explicit description and degree completion.

Take detector graph
\[
E(H)=\{01,02,03,04,15,16\}.
\]
Its five leaf signatures are
\[
02,\ 03,\ 04,\ 15,\ 16.
\]
Use as non-detector signatures the other sixteen pairs of the seven detectors, together with
\[
Q=\{2,3,4,5,6\}.
\]
The two detector-centre signatures are
\[
\{0,1,2,3,4\},
\qquad
\{0,1,5,6\}.
\]

Thus all 21 two-element subsets occur exactly once among the vertex signatures. The only four-element signature is not contained in either five-element signature. All RED conditions follow.

Detector incidences are exactly \(7-\deg_H(u)\). The sixteen pair-signature vertices need residual degree five, while the \(Q\)-vertex needs residual degree two.

To complete these degrees, put a circulant with differences \(1,2,8\) on the sixteen pair vertices. It is 5-regular. Subdivide one of its cycle edges with the \(Q\)-vertex. The pair vertices retain degree five, and \(Q\) receives degree two.

This gives a simple 7-regular graph on 24 vertices with a seven-detector RED code. I independently checked this explicit completion as well.

Since \(F(7,24)=7\), and all admissible \(n\ge26\) have \(F(7,n)\ge8\), the result is
\[
n_0(7)=24.
\]

For the remaining small degrees, the reviewed results of [N] and [M] give:

| \(d\) | Last failing admissible order | \(F\) there | Actual minimum | \(n_0(d)\) |
|---:|---:|---:|---:|---:|
| 3 | 6 | 4 | 6 | 8 |
| 4 | 10 | 5 | 6 | 11 |
| 5 | 12 | 5 | 6 | 14 |
| 6 | 19 | 6 | \(>6\) | 20 |

This completes Theorem D under the stated convention that the threshold itself is admissible.

**7. Theorem E: lower bound and inherited dependencies — PROVED**

The lower-bound inequalities from [M], Lemma 1, yield the required linear error. For \(s>8\), they imply
\[
\begin{aligned}
\mathrm{DET}:&\quad
s>2d-\frac{41}{3}-\frac{128}{s-8},\\
\mathrm{ERR}:&\quad
s>2d-\frac{59}{5}-\frac{104}{s-8}.
\end{aligned}
\]

To turn this into a threshold obstruction, choose an admissible order nearest
\[
\frac qp(2d-32).
\]
Then \(F(d,n)=2d-32+O(1)\), which violates the relevant necessary inequality for sufficiently large \(d\). Its order is
\[
n=\frac23d^2-O(d).
\]
Therefore
\[
n_0(d)\ge\frac23d^2-O(d).
\]

The existing ANS-603 report establishes [M], Lemmas 1 and 2 and the constructions in Sections 2–4, with explanatory details rather than an unresolved mathematical gap. Its runner limitation does not invalidate those arguments.

The \(P<1\) branch in line 74 consequently applies as stated. In particular, the limiting density is fixed before the typicality parameters are selected.

The large-set selection also remains valid when merely \(s\ge2d\). At most
\[
4X/8\le d+1
\]
vertices are saturated at the membership cap of eight, leaving linearly many available vertices. Forbidden and previously used pairs exclude only constantly many further choices. Hence the same construction supplies
\[
\Delta(\Phi)\le33,\qquad g'(u)=d+O(1).
\]

**8. Theorem E: the \(P=1\) case — PROVED**

Along this branch,
\[
s-2d\longrightarrow\infty,
\qquad
s-2d=o(s).
\]
Consequently
\[
m(u)=s-1-2g'(u)=s-2d+O(1)
\]
has bounded spread, tends uniformly to infinity, and is \(o(s)\).

Set
\[
a_u=m(u)-\deg_\Phi(u).
\]
These target degrees have even sum and lie in
\[
m_0\le a_u\le m_0+C',
\qquad m_0\ge1,\qquad m_0=o(s).
\]

The switching proof in lines 78–79 works. The following details justify its two existence assertions.

Start with a multigraph of degrees \(a_u\), allowing loops, and minimize its number of loops. Write \(D=m_0+C'\). Its number of edges is at least \(sm_0/2>D\) for sufficiently large \(s\). Therefore a loop at \(u\) has an edge not incident with \(u\) available for the stated switch. The switch reduces the loop count, even if that other edge is itself a loop. The minimum is thus loop-free.

Next minimize the number of excess parallel copies plus the number of edge copies belonging to \(\Phi\). For a bad edge \(uv\), an auxiliary edge can be chosen outside the forbidden endpoint neighbourhoods. At most
\[
2(D+35)D
\]
edges are excluded. This is smaller than the available number because
\[
\frac{2(D+35)D}{sm_0/2}
=\frac{4(D+35)D}{sm_0}\longrightarrow0.
\]
The switch creates two distinct permitted nonedges and strictly decreases the chosen potential.

Thus the required simple graph \(M'\), avoiding \(\Phi\), exists.

Now
\[
\Gamma=K_s-\Phi-M'
\]
has degrees \(2g'(u)\). Its complement has maximum degree \(o(s)\). For every fixed \(h\) and every \(|A|\le h\),
\[
s-|A|\bigl(1+\Delta(\overline\Gamma)\bigr)
\le\left|\bigcap_{u\in A}N_\Gamma(u)\right|
\le s.
\]
Hence \(\Gamma\) is uniformly \((o(1),h,1)\)-typical.

Its degrees are even, and its edge count \(\sum_u g'(u)\) is divisible by three because the remaining signatures have size three. It is therefore \(K_3\)-divisible.

I checked that GKLO Theorem 1.1 explicitly permits density \(p=1\). Fixing its parameters at that density, the typicality error above eventually satisfies its hypotheses, so \(\Gamma\) has a triangle decomposition. [GKLO, Theorem 1.1, arXiv:1611.06827v3](https://arxiv.org/pdf/1611.06827v3)

The remaining construction is precisely the verified [M] construction. This contradicts the proposed counterexample sequence and proves
\[
n_0(d)\le\frac23d^2+O(d).
\]
Together with the lower bound, Theorem E follows.

**9. Verification record and execution limitation**

All **11** submitted checksum entries matched, both initially and at final verification.

The following supplied Python checks were reproduced:

| Check | Result |
|---|---|
| `red.py 6 24 24` | 2,700 cases; zero failures |
| `red.py 6 9 60` | 705 cases; zero failures |
| `red.py 25 45 6` | 1,653 cases; zero failures |
| `ineq.py` | 71 stored RED codes; zero violations |
| `d7.py` | Valid example; both rejection controls passed |

The construction ranges overlap; these counts are not counts of distinct instances.

The separate `independent_verify.py` additionally verified:

- all 38 finite construction cases required by Section 2;
- both independent completions of the \(d=7,n=24\) certificate;
- the threshold formula and obstruction for \(8\le d\le2000\);
- \(2I\le R\) and the excluded-pair assertion on all 3,662 admissible labelled detector graphs with \(s\le6\).

These are **numerical checks over the stated ranges**.

The attempted supplied runner stopped with:
```text
nice: setpriority: Operation not permitted
ld: open() failed, errno=13 for 'src/exact'
clang++: error: linker command failed
```
The copied submitted source directory was read-only. I did not change permissions or pursue an alternative compilation path. Accordingly, I do **not** claim that the runner completed or that `small67.txt` was computationally reproduced in this review.

The exact-search source is exhaustive for the submitted inputs, and its fixed arrays suffice for \(s\le7\). Its submitted outputs were inspected. Theorem D does not require rerunning those outputs: the relevant nonexistence statements follow from Lemma 1, and the necessary existence statements were independently verified above.

**Editorial clarifications**

Line 16 should say that Theorem D does not depend on [M], Theorems B or C; it still uses [M], Theorem A for the small-degree table. Lines 78–79 would benefit from explicitly including the switching estimates given above. Neither clarification changes either theorem.

No novelty claim is assessed in this report.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a third working note in Japanese, `NOTE.md`, and the files that came with it, written before version 2 of [AMR-2026-058](../papers/fault-tolerant-identifying-codes-orders/paper.md). The note is not included, and the line numbers refer to it. [M] is the note reviewed in [ANS-603](ANS-603-codex-codes-small.md). Theorem D of the note is Theorem 7 of the paper, and Theorem E is Theorem 8 (b). Lemma 1 is Lemma 9. The switching estimates that the report supplies are used in the proof of Lemma 13, and its description of the code with $d=7$ and $n=24$ is in Section 7. The programs of the review are not included. The request number was removed, a reference to another request was replaced by the number of its report, and the names of two folders and the word “frozen” were replaced; nothing else was changed. SHA-256 of the original report: `2e7308c1c541738f16a79b72bd4ff96587a3bfe9824aca08313600efa53cd758`.
