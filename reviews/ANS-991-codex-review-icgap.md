# ANS-991: review of a working note with Theorems 3 and 4 of AMR-2026-079, version 2 (identifying codes)

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note in English with Theorems 3 and 4 of version 2 of [AMR-2026-079](../papers/exact-range-fault-tolerant-locating-dominating/paper.md), which is not published; the line numbers refer to it. The corrections it asks for were made. The programs of the reviewer are not included. In this copy the title is replaced, and internal names of files or requests are replaced by descriptions. Apart from this, this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `db65529449b39643a43447d9b39e4c5485db5f9de15f8805fe2844f3a3999e47`.

**Theorem 1 — CORRECT, PROVED with a finite certificate check.** The span condition suffices. Both sets of constants work, including the hooked Langford case. I independently checked all 111 block certificates.

**Theorem 2 — CORRECT, computer-assisted.** The counting argument, the finite windows and the gap reduction are valid. The supplied logs cover the claimed degrees and orders. I reran the quick checks and independently verified the coverage arithmetic for every new degree. I did not rerun the hours-long search.

**Two corrections are needed in the description of the computations.** `table.py` accepts a missing final degree, and `out/run_checks.out` truncates both lists of values. Neither issue changes the ranges supported by the supplied files.

Line references below use `NOTE.md` and `src/` of the frozen note. I use **079** for AMR-2026-079, **077** for AMR-2026-077, and **n0** for the earlier working note that became AMR-2026-094. The manifest SHA-256 begins `03687aa6`, and all 35 listed files matched.

## 1. Theorem 1

| Item | Location | Verdict | Basis |
|---|---|---|---|
| Cyclic distances and disjointness of short and long pairs | `NOTE.md:15–16`, 079:180–182, 259–268 | **CORRECT** | **PROVED** |
| Degree and order thresholds, bounds on \(n_0\) | `NOTE.md:9–13,18` | **CORRECT** | **PROVED** |
| First block, remainder decomposition and type counts | `NOTE.md:17–18`, `ic2.py:6–39` | **CORRECT** | **PROVED** |
| Forbidden pairs and their distances | `NOTE.md:18`, `verify2.py:13–35` | **CORRECT** | **PROVED** generally, **COMPUTED** on the test graphs |
| Residual degrees, deficits, span and pair restrictions | `NOTE.md:19`, `verify2.py:9–45`, block JSON files | **CORRECT** | **COMPUTED** independently for all 111 types |
| Removal and enlargement of triples | `NOTE.md:18`, 079:79–83, 270 | **CORRECT** | **PROVED** |
| Whole-system checks and damaged controls | `NOTE.md:19`, `ic2.py:31–94` | **CORRECT** | **COMPUTED** for 480 systems, with qualifications below |

### Long triples and the constants — PROVED

Write \(d=3+3t+r\), \(0\le r\le2\). Then
\[
t\ge2D-1\quad\Longleftrightarrow\quad d\ge6D,
\qquad
2(D+3t)=2d+2D-6-2r.
\]
Thus \(s\ge2d+2D-5\) gives the strict inequality \(2(D+3t)<s\), including at \(r=0\). The two choices \((D,d_0,C)\) are \((13,78,21)\) and \((12,72,19)\).

Using Simpson’s theorem in the form quoted in 079:180–182, a translated triple \(\{i,i+x,i+z\}\) has differences \(x,z-x,z\). All three lie in \([D,D+3t]\), including the possible hooked endpoint \(D+3t\). Each is strictly below \(s/2\), so each equals the corresponding cyclic distance. The partition uses each difference once, and a difference below \(s/2\) develops into \(s\) distinct unordered pairs. This gives a partial triple system of \(ts\) triples with degree \(3t\) at every point.

For a block triple \(a<b<c\), every ordinary difference is at most \(c-a<D\). Its cyclic distance is at most that ordinary difference. Hence no block pair can occur in a long triple. Distinct blocks are disjoint. The only place in 079:268 that used the bound on the **whole block** therefore works with the span bound on each triple. Enlargement subsequently permits intersections of size two as required by 079:259,270.

Finally \(F(d,n)\ge pn/q\). Taking the first admissible order at or above \(q(2d+C)/p\) costs less than two additional vertices. This gives both bounds in `NOTE.md:12`.

### Blocks and forbidden pairs — PROVED

For DET, choose the unique \(\ell\in[37,45]\) congruent to \(s\bmod9\). Then \((s-\ell)/9\ge15\) at the lower endpoint or above, and every integer at least six is a sum of threes and fours. This gives lengths 27 and 36. For ERR, take the unique \(\ell\in[31,45]\) congruent to \(s\bmod15\). The remainder is a nonnegative multiple of 15. The first block contains all exceptional positions, and \(\ell+e\) is divisible by three or five as appropriate. The implementation in `ic2.py:35–39` realizes precisely these decompositions.

For DET there are \(3\cdot2+3\cdot9\cdot2=60\) types. For ERR there are \(3+3\cdot15=48\) required types. The three additional regular length-30 types give 51 stored types. The residual degrees follow from \(d-3t=3+r\) by subtracting the degree in \(H\) and one for membership in a special pair. In particular, the first actual middle vertex gets the extra incidence when set aside, even when the first cycle edge is kept.

The distance calculation can be made uniform in \(s\). This matters because `verify2.py:13–24` takes only `g[:6]` for each type.

- **DET.** Every edge of \(H\) has cyclic length at most two in the listed order, including across the join. Two steps give at most four. Consecutive existing middle vertices are at most five positions apart, but for the special pairs one must account for the omitted middle vertices near the start. With no kept edge or just \(c_0c_1\) kept, consecutive listed middle vertices are three positions apart. With both edges kept, the first two are five positions apart, then all gaps are three. In a four-group the first middle vertex is paired with the third, giving at most eight. In a six-group the index jump of three starts at the **second** vertex, giving at most nine. Setting aside the first middle vertex also removes the exceptional gap from the pairing. Thus the bound is nine.
- **ERR.** In each group the offsets of \(a_i,b_i\) are \(0,1\). The two rail middle vertices occupy the last two positions. A two-step path through a rail middle vertex joins corresponding endpoints at most five positions apart. Through a rung middle vertex the distance is one. Through an original vertex, the incoming rail middle vertex is two positions before it and the outgoing one at most three after it. Its rung neighbour also lies in that interval. These calculations apply cyclically at the join. Thus the bound is five.

Both bounds are below \(D\). The maximum **number** of forbidden neighbours is at most seven. A degree-two vertex has at most six neighbours within two steps and at most one special partner. A degree-three vertex has at most one degree-three neighbour because the kept edges form a matching, so it has at most \(3+2+1+1=7\) neighbours within two steps. This also covers consecutive kept rungs in ERR.

For the finite reduction, a later block consists of complete ordinary groups. At either boundary, the neighbouring group can affect which vertices inside have a common neighbour. The incoming and outgoing subdivision vertices each meet just one endpoint on the other side, and the two incoming ERR rail vertices meet distinct endpoints. No outside vertex supplies an extra common neighbour to two vertices of the block. The same reasoning applies at the cyclic join. For DET, forbidding all pairs of middle vertices within three indices in the ordered middle list handles every grouping phase. My independent check used this stronger condition.

### The 111 certificates and controls — COMPUTED

I read the JSON directly, built the two graphs from abstract vertex labels with ordinary groups on both sides of the block, and tested disjointness of closed neighbourhoods for each proposed pair. I separately checked the type inventory, triple cardinality, index bounds, span, pair multiplicity, the stronger DET middle-pair restriction, and every degree after adding the missing incidences \(W\).

| Kind | Types | Triples | Largest span | Types with \(|W|=0,1,2\) | Failed |
|---|---:|---:|---:|---:|---:|
| DET | 60 | 1,338 | 12 | 24, 18, 18 | 0 |
| ERR | 51 | 957 | 11 | 22, 13, 16 | 0 |

All regular blocks had \(W=\varnothing\). Every block had at least one triple, so the empty-block shortcut in `verify2.py:43` never supplied a control success. The quick run reported 60 and 51 rejected controls. The mutation at `verify2.py:42` changes a vertex and hence the incidence vector. It demonstrates rejection of damaged data. It does not isolate the span test. Also, `verify2.py:33–39` assumes triple cardinality and valid deficit indices. Both properties hold in the supplied files by the independent check.

### Lemma 5 and completion — PROVED

Let \(X\) be the required number of four-sets, \(P\) the number of special pairs, \(N=n-s-P\), and \(\rho\) the first-block deficit. The slack formulas of 077:104–117 give \(0\le X\le d+3\). In the two cases they simplify to
\[
X_{\rm DET}=\frac{\delta-3(s\bmod2)-2e}{6},
\qquad
X_{\rm ERR}=\frac{\delta-2e}{5}.
\]
The choice of \(e\) makes these nonnegative integers. Before deletion the triple count is \(N+(X-\rho)/3\), since the total incidence count is \(3N+X-\rho\). Thus \(X\equiv\rho\bmod3\) and \(0\le\rho\le2\) imply \(X\ge\rho\).

For \(d\ge72\), already \(t\ge23\) and \(s\ge2d+19\). Consequently
\[
ts-\frac{d+3}{3}
\ \ge\ 23(2d+19)-\frac{d+3}{3}
\ >\ 14d+12.
\]
After deleting \((X-\rho)/3\) long triples there are \(X\) missing incidences. For each prescribed point, at most \(d\) triples contain it, at most \(7d\) meet a forbidden neighbour, and at most \(6(X-1)\) meet an earlier four-set in a pair when an enlargement is needed. The sum is at most \(14d+12\). A surviving long triple can therefore be chosen at each step. A short triple meets the original long triple in at most one point and gains at most one intersection upon enlargement. This verifies the application of 079, Lemma 5, including repeated missing points.

The remaining outside degrees lie in \([d-4,d-2]\), their sum is even by \(nd\) even, and there are more than enough vertices for 077:121. The trace comparisons in 077:123–129 and 079:83,259 apply. This proves Theorem 1 subject to the quoted Langford theorem and the finite certificates.

`ic2.py:41,47–51` samples deletions and enlargements from the combined triple list, so its examples can use short triples in these steps. The same avoidance count works on the combined partial triple system. `ic2.py:53–80` checks the traces, degree completion conditions and connectivity on the incidence structure. It leaves the outside edges implicit. The quick run passed all 60 orders for each of DET \(d=78,79,80,90\) and ERR \(d=72,73,74,84\). All eight altered systems failed separation.

## 2. Theorem 2

| Item | Location | Verdict | Basis |
|---|---|---|---|
| Earlier ranges, \(6\)–\(56\) DET and \(6\)–\(58\) ERR | `NOTE.md:25`, n0:31–38 | **CORRECT** | Inherited computer-assisted result reviewed in ANS-750 |
| Counting exclusion at \(N(d)\) | `NOTE.md:26,28`, `lower.py:2–9`, `exc_count.py:2–4` | **CORRECT** | **PROVED** with finite arithmetic reproduced |
| Window and disjoint-union extension | `NOTE.md:26`, `window.py:33–54` | **CORRECT** | **PROVED** reduction, **COMPUTED** systems |
| Gap and stopping condition | `NOTE.md:27`, `gap.py:7–21` | **CORRECT** | **PROVED** reduction, **COMPUTED** systems |
| System checker and graph completion | `NOTE.md:29`, `window.py:7–32`, `sys.cpp:17–32,54–55` | **CORRECT** for the supplied generator | **PROVED** checker logic, **COMPUTED** instances |
| Supplied degree coverage and reported \(L(d)\) | `table.py:5–25`, `out/win_*.txt`, `out/gap_*.txt` | **CORRECT** | **COMPUTED** independently from the log rows and arithmetic |
| Universal missing-log detection | `NOTE.md:29,38`, `table.py:12–25` | **WRONG** | Reproduced counterexample below |
| Complete lists in the saved quick output | `NOTE.md:25`, `run_checks.sh:14`, `out/run_checks.out:19,21` | **WRONG** if read as a claim that the file contains the lists in full | Both lines are truncated |

### Excluding \(N(d)\) — PROVED

Write \((p,q)=(18,6d+7)\) or \((15,5d+3)\), with exceptional initial slacks \(E=\{1\}\) or \(\{1,3\}\), respectively. Let \(h=1\) for even \(d\) and \(h=2\) for odd \(d\). For a cutoff \(c\), put
\[
b=h\left\lfloor\frac{qc}{ph}\right\rfloor.
\]
The last admissible order with \(F\le c\) is \(b-h\) if \(qc-pb\in E\), and \(b\) otherwise. Indeed, if the initial ceiling is below \(c\), a one-unit correction stays at most \(c\). If it equals \(c\) and is exceptional, going down one admissible step increases the slack at \(c\) by \(ph>3\), which suffices. This independently gives \(N\) at \(c=2d-1\) or \(2d\).

For ERR, at most \(\lfloor(s-1)/2\rfloor\) size-three traces through a point can share that point, because the remaining pairs must be disjoint. Thus at least \(r=d+1-\lfloor(s-1)/2\rfloor\) incidences per point come from sets of size at least four. Since \(x\le4(x-3)\) there, double counting gives \(4\delta\ge(5r-8)s\).

For DET the size-two traces form a matching. At a point their count \(a_2\le1\) and the size-three count \(a_3\) satisfy \(a_2+2a_3\le s-1\). Thus \(a_2+a_3\le\lfloor s/2\rfloor\). With at most \(\lfloor s/2\rfloor\) size-two traces globally, the same count gives
\[
4(\delta-s+6\lfloor s/2\rfloor)\ge6(d+1-\lfloor s/2\rfloor)s.
\]
In particular, the necessary bounds at \(N\) are \(2\delta\ge s\) for ERR and \(\delta\ge s\) for DET. These agree with n0:10–19 and `exc_count.py:2–4`.

At the next admissible order the slack evaluated at \(c\) is at most three, so at \(N\) it is at most \(2p+3\). For \(d\ge24\) this is less than \(q\), hence \(F(N)\ge c-1\). This suffices immediately for DET and for ERR from \(d=35\). I independently checked the finite arithmetic for every DET \(24\le d\le110\) and ERR \(24\le d\le120\). The minimum \(s-\delta\) for DET was 24 at \(d=25\), and the minimum \(s-2\delta\) for ERR was 20 at \(d=26\). Thus every new lower endpoint is excluded. Above \(N\) the counting inequalities give no further exclusion, as \(r\le1\) for ERR and the DET right side is covered already at \(\delta=0\) for \(s\ge2d\). Hence \(L=N+h\) in the new ranges.

### Windows, gaps and verification — PROVED reductions

In `window.py:37–46` the period \(n_1\) exceeds \(N\), is admissible, and satisfies \(pn_1=qs_1\). The ceiling shifts by \(s_1\) and the exceptional slack is invariant. Thus \(F(d,n+n_1)=F(d,n)+s_1\). The interval \((N,N+n_1]\) contains \(n_1\) itself. Every larger admissible order reduces into that window by subtracting copies of \(n_1\). Traces from distinct components are disjoint and meet the minimum-size requirements, so disjoint union gives the claimed extension.

`gap.py:11–19` tests all admissible orders above \(N\) until \(F\ge2d+C\). Even on consecutive integer orders \(F\) is nondecreasing. At an exceptional order the next increment \(p\) exceeds the exceptional slack, forcing the underlying ceiling to increase. Thus stopping on an inadmissible order is safe. Theorem 1 supplies the entire remaining tail.

`window.py:12–32` checks all pairs of traces sharing a point, which suffices since disjoint traces of the required sizes pass. It checks the detector degrees and the conditions for realizing the residual degrees outside the code. The graphs emitted by `sys.cpp:23–32,55` have simple edges and in-range labels. The parser assumes these generator properties. For a checker intended to accept arbitrary external certificates, explicit loop and index checks would be needed. The search heuristic is used only to find witnesses.

### Coverage — COMPUTED

I independently reconstructed the expected \(N\), slack-zero periods, gap endpoints and admissible counts for every new degree. All 116 degree rows agreed, with no duplicates and no reported misses. The gap endpoint printed by `gap.py:20` is the final integer in the gap, which can be odd for odd \(d\). The counts correctly apply admissibility.

| Kind | Method | Degrees | Systems in supplied logs | Range per degree |
|---|---|---:|---:|---:|
| DET | Window | 57–77 | 51,900 | 1,396–4,167 |
| DET | Gap | 78–110 | 16,658 | 281–778 |
| ERR | Window | 59–71 | 28,573 | 1,192–3,530 |
| ERR | Gap | 72–120 | 21,444 | 221–723 |

The logs thus report **118,575 systems**. The quick run regenerated **3,578** of them, covering all 1,396 and 1,192 window orders at DET 57 and ERR 59, and all 554 and 436 gap orders at DET 78 and ERR 72. It exited with status zero and printed `ALL CHECKS PASSED`. The other full-run rows are supported by the saved logs and the reviewed programs. The logs contain counts and missing lists, so checking those rows alone cannot revalidate each witness.

As a separate spot check, I regenerated eight systems with the supplied C++ search, parsed them independently, constructed the outside edges by Havel–Hakimi, and checked simplicity and degree \(d\) at every vertex. I then computed the closed traces from the completed graphs. For DET I checked disjointness of the families obtained by deleting zero or one element from each trace. For ERR I checked disjointness of the radius-one Hamming balls. These tests are equivalent to the respective separation conditions. All eight passed.

| Kind | \(d\) | Orders \(n\) | Code sizes \(s\) |
|---|---:|---:|---:|
| DET | 57 | 2,192 and 2,792 | 114 and 144 |
| ERR | 59 | 2,346 and 2,384 | 119 and 120 |
| DET | 110 | 8,116 and 8,893 | 220 and 240 |
| ERR | 120 | 9,649 and 10,371 | 241 and 258 |

### Log validation and printed values

**WRONG — `NOTE.md:38`**, “`table.py` reads the logs and exits with status 1 if one is missing or shows a missing system.” The upper limit is inferred by `top=max(G)` at `table.py:21`. I removed just the `ERR d 120` row from a scratch copy of `gap_ERR2.txt`. The program printed `ERR n0(d)=L(d) for 59 <= d <= 119 True` and exited **0**. It also accepted a changed DET 110 count of zero with `missing []`. A separate control with a nonempty missing list at DET 80 did return **1**. `window.py:52` can also break on its time limit without marking unattempted degrees as failures.

**Repair.** Supply expected upper endpoints 110 and 120 independently of the logs. Require exactly one row per expected degree, check the period or gap endpoint and system count, and fail on early termination. The supplied logs pass these stronger coverage checks. This defect affects the assurance claimed for the driver in `NOTE.md:29,38`.

**WRONG as a file reference — `NOTE.md:25`**, “The values are printed by src/table.py (out/run_checks.out).” Direct invocation prints the complete new lists. `run_checks.sh:14` applies `cut -c1-200`, so `out/run_checks.out:19,21` both end mid-tuple. Save the uncut table or point readers to `python3 src/table.py out` for the new values and the earlier note for the base ranges.

## 3. Exploratory claims and limits

**CORRECT as search observations — `NOTE.md:21`, `out/span_search.txt:4–7`.** The reported smaller-defect searches left some types unsolved. The four runs logged as failing on all 51 types are specifically **ERR:IC**, \(A=15,J=1\), with 20,000 steps and eight seeds. The stated span ceiling follows for the perfect construction from \(D+3t'-1<s/2\). The hooked construction using the same strict half-circle condition loses one further unit, as `explore/span2.py:1–12` indicates.

**GAP in the explanation — `NOTE.md:21`**, “the local structure would have to be perfect (every pair at distance < D covered exactly once).” The sentence needs a specification of which pairs are counted. For the stated ERR prism order there is a direct obstruction at \(s=2d+1\), slack zero. Here \(e=X=0\). At a subdivision vertex the required local degree is \(r+1+3j\). The two endpoints and their four other subdivision neighbours give six distinct forbidden partners, all within distance five. If \(D\ge6\), the perfect-sequence ceiling \(D\le4+r+3j\) leaves at most
\[
2(D-1)-6\le 2r+6j
\]
available partners, while the local triples need \(2r+2+6j\). For \(D<6\), the six forbidden partners need not all be short, so that subtraction requires care. For this order a rail middle vertex on an ordinary rung interval has forbidden offsets \(-3,-2,-1,1,2,3\) for the \(a\)-rail **up to the endpoint offsets in the five-vertex ordering**. More directly, the \(a\)-rail middle at position \(5i+3\) has endpoints at offsets \(-3,2\) and their other middle neighbours at offsets \(-5,-1,4,5\). At \(D=4\) or \(5\) the preceding six-partner argument alone therefore does not establish impossibility. The reported search failures are consistent with the note’s heuristic. I would remove the unqualified perfect-coverage sentence or supply a separate count for the intended local model. This point is outside both theorem proofs.

**CONJECTURE — `NOTE.md:33`.** The remaining intervals follow from the cutoff defining \(N\) and Theorem 1. The assertion for all larger degrees remains open in this argument.
