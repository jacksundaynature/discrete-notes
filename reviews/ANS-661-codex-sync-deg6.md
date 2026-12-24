# Review of the synchronous push&pull bound for maximum degree at most six

The maximum-degree-six theorem is **PROVED**, including the stated equality case, with one easily repaired overstatement in Section 6. The charging argument is valid. The main computational correction is that `local.py` does **not** enumerate every two-boundary configuration; an independent, complete extremum calculation nevertheless recovers its reported minima.

| Requested item | Verdict |
|---|---|
| 1. Probability bounds and substitution | **PROVED** |
| 2. Loss classification, T1–T3, and disjoint charging | **PROVED** |
| 3. Charging inequalities, especially T3 with two boundary vertices | **PROVED** |
| 4. Equality case | **PROVED**, with the clarification below |
| 5. Computations and controls | **GAP** in the claimed completeness of `local.py`; other test scopes are correctly supported by the code and saved outputs |
| 6. Degree-seven obstruction and absence of a conjecture counterexample | **PROVED** for the local obstruction; independently confirmed by exact computation for the complete graph example |

All references below are to the files of the note. “Numerical” explicitly includes exact rational computations.

**Item 1: the probability substitution is valid.**

At a fixed state \(S\), write \(q_v=\Pr(v\in H)\). For \(v\in B\), its pull and the pushes from its informed neighbours involve distinct callers. Thus, with \(d=d(v)\) and \(i=|N(v)\cap S|\),

\[
q_v
=1-\left(1-\frac{i}{d}\right)
  \prod_{u\in N(v)\cap S}\left(1-\frac1{d(u)}\right)
\ge 1-\left(1-\frac{i}{d}\right)\left(\frac56\right)^i.
\]

This proves `NOTE.md:23–27`.

If \(v\) has \(t'\le t\) uninformed neighbours, its failure probability is at most

\[
\frac{t'}{t'+i}\left(\frac56\right)^i
\le \frac{t}{t+1}\frac56.
\]

Consequently \(q_v\ge m(t)\), as claimed in `NOTE.md:29–35`.

The boundary infection events need not be independent. The required joint inequality nevertheless holds. For \(A\subseteq B\), put \(j_u=|N(u)\cap A|\). Independence of callers gives

\[
\Pr(H\cap A=\varnothing)
=
\prod_{v\in A}\left(1-\frac{i(v)}{d(v)}\right)
\prod_{u\in S}\left(1-\frac{j_u}{d(u)}\right).
\]

Since

\[
1-\frac je\le\left(1-\frac1e\right)^j
\qquad(0\le j\le e),
\]

this is at most \(\prod_{v\in A}(1-q_v)\). Therefore

\[
\Pr(H\cap A\ne\varnothing)
\ge 1-\prod_{v\in A}(1-q_v).
\]

The coverage expressions subsequently used are increasing in each \(q_v\), so substituting the marginal lower bounds is legitimate.

One qualification makes the last sentence of `NOTE.md:35` more precise: the T3 calculation with two boundary vertices also involves the denominator \(p\). That substitution is justified by the explicit sign split in `NOTE.md:116`, as verified below; it should not be justified by marginal monotonicity alone.

**Item 2: the loss classification and charging are valid.**

For a singleton boundary, `NOTE.md:39–51` gives the correct formula

\[
L=\frac1p-1-\frac N3.
\]

If \(i\ge2\) and \(N\ge1\), then

\[
1-p\le\frac{N}{N+2}\frac{25}{36}
<\frac{N}{N+3},
\]

so \(L<0\). If \(N=0\), then \(p=1\) and \(L=0\).

For \(i=1\), let \(u\) be the informed neighbour, \(h=d(u)\), and \(M=d(v)\). Then

\[
L=\lambda(h,M)=\frac{Mh}{M+h-1}-\frac{M+2}{3}.
\]

The useful exact identity is

\[
\frac{h-2}{6}-\lambda(h,M)
=
\frac{(M-h+1)(2M-h-2)}{6(M+h-1)}.
\]

For integer \(M\) and \(2\le h\le6\), the numerator is nonnegative. For \(h=1\), \(L=-(M-1)/3\). Hence a positive loss requires a singleton boundary, exactly one informed neighbour, and \(h\ge3\), and satisfies \(L\le(h-2)/6\).

The claim \(D>1\) for \(|B|\ge2\), needed here, is also correct (`NOTE.md:55–63`). The displayed cases exhaust all possibilities. In the equal-neighbourhood cases, the joint inequality proved above supplies the coverage bound; boundary infection independence is unnecessary. Every displayed lower bound is strictly greater than \(1\).

Here is an explicit verification of the predecessor classification in `NOTE.md:67–78`:

| Type | Necessary structure at the paying state \(X\) | Transition pattern |
|---|---|---|
| T1 | \(u\in B(X)\); only \(u\) has neighbours in \(R(X)\), and its sole such neighbour is \(v\) | Either \(X\to C\), infecting all of \(B(X)\), or \(X\to Y\to C\), first infecting \(B(X)\setminus\{u\}\) |
| T2 | \(u\in X\), \(v\in B(X)\); \(v\) has no neighbour in \(B(X)\), and no other boundary vertex has a neighbour in \(R(X)\) | \(X\to C\), infecting \(B(X)\setminus\{v\}\) |
| T3 | \(u\in R(X)\); exactly \(h-1\) boundary vertices neighbour \(u\), and every edge from \(B(X)\) into \(R(X)\) ends at \(u\) | \(X\to Y\to C\), first infecting all of \(B(X)\) |

These conclusions follow because an uninfected boundary vertex remains on the boundary, while a neighbour in \(R(X)\) of a newly infected vertex becomes a boundary vertex.

If the immediate predecessor \(Y\) has singleton boundary, that boundary must be \(\{u\}\). At \(Y\), the vertex \(u\) has \(h-1\ge2\) informed neighbours and only \(v\) uninformed, so \(Y\) has no loss. Its predecessor cannot also have singleton boundary: that would leave \(u\) with only one informed neighbour at \(Y\). Thus the donor \(X\) exists and has at least two boundary vertices.

Disjointness (`NOTE.md:80`) is correct. A donor lies one or two positions before its loss in the compressed course. If it pays the immediately following loss, it cannot also pay a loss two positions later: the intervening state in a two-step charge must have no loss. Donors themselves have at least two boundary vertices and therefore cannot be loss states. The charged pairs are consequently disjoint.

**Item 3: all three charging inequalities hold.**

Write \(G(X)=-L(X)\) for a gain. Whenever \(D(X)\ge1\),

\[
G(X)=\frac{D(X)-1}{p(X)}\ge D(X)-1.
\]

For T1, the lower bound in `NOTE.md:88–104` is valid. I independently checked all sixteen entries of its table using rational arithmetic. The smallest table margin over \((h-2)/6\), for each \(h\), is

| \(h\) | Smallest T1 margin |
|---:|---:|
| 3 | \(1/108\) |
| 4 | \(1/18\) |
| 5 | \(5/72\) |
| 6 | \(26/729\) |

For \(k\ge6\), the stated bound \(101/108>2/3\) handles the tail.

For T2 (`NOTE.md:106–112`), the other boundary vertices contribute at least \(1\) to the expected number infected. Therefore

\[
G(X)\ge
\frac{M+2}{3}\frac{M+h-1}{Mh}
\ge\frac{(M+2)(M+5)}{18M}
\ge\frac{7+2\sqrt{10}}{18}
>\frac23.
\]

The dependence on \(h\) has the claimed direction, and the last estimate follows from \(M+10/M\ge2\sqrt{10}\).

For T3 with \(k=2\), necessarily \(h=3\), and both boundary vertices neighbour \(u\). Put

\[
\sigma=q_1+q_2,\qquad p=\Pr(H\ne\varnothing).
\]

Here reaching \(u\) is exactly the event \(H\ne\varnothing\), so

\[
G(X)=\frac{\sigma+p/3-1}{p}
=\frac13-\frac{1-\sigma}{p}.
\]

If \(\sigma\ge1\), this is at least \(1/3\). Otherwise,

\[
\sigma\ge\frac89,\qquad
p\ge1-\left(\frac59\right)^2=\frac{56}{81},
\]

and hence

\[
G(X)\ge
\frac13-\frac{1/9}{56/81}
=\frac{29}{168}
=\frac16+\frac1{168}.
\]

The denominator substitution has the correct direction because \(1-\sigma>0\). Thus the smallest claimed margin, \(1/168\), is valid.

For \(k\ge3\), the bound in `NOTE.md:117` follows from the marginal and joint probability inequalities:

\[
G(X)\ge
k\,m(k)-1+
\frac13\left[1-(1-m(k))^{h-1}\right],
\]

using the uniform bound \(11/36\) where appropriate for larger \(k\). The listed small cases and the large-\(k\) estimates are correct.

**Item 4: the equality case is valid, but one sentence is literally false.**

At `NOTE.md:121`, the sentence translated as

> “Therefore, whichever part is taken, the sum is at most zero”

is **FALSE** if “part” means an arbitrary subcollection of states.

For example, take the five-vertex tree with edges

\[
au,\quad bu,\quad uv,\quad vw
\]

and start at \(a\). The state \(C=\{a,u,b\}\) is reachable with positive probability and has

\[
B(C)=\{v\},\qquad L(C)=\lambda(3,2)=\frac16>0.
\]

An independent exact transition calculation confirmed this example.

The repair is immediate: replace that sentence by

> “The sum over the whole course is nonpositive. It remains nonpositive after removing an unpaired state whose contribution is nonpositive.”

That is precisely what the subsequent argument needs.

If \(d(s)\ge2\), the initial state has strictly negative \(L\). Either it is unpaired or its charged pair has strictly negative total. Thus the whole course sum is strictly negative.

If \(d(s)=1\), let \(M\) be its neighbour’s degree. The initial state is unpaired and contributes

\[
L(\{s\})=-\frac{M-1}{3}\le-\frac13.
\]

Removing it leaves complete charged pairs and unpaired nonpositive states. Therefore

\[
\sum L(S)\le\frac{d(s)-2}{3},
\]

and the potential identity proves the theorem.

For equality, necessarily \(d(s)=1\) and \(M=2\). Every positive-probability compressed course must have zero remaining slack. A charged pair has strictly negative total, and an unpaired state with at least two boundary vertices also has strictly negative \(L\). Consequently every nonterminal state on every such course has singleton boundary.

Take one complete course and list the infection order as \(s=x_0,x_1,\ldots,x_{n-1}\). A nonconsecutive edge \(x_i x_j\), \(j\ge i+2\), would create an additional boundary vertex after \(x_i\) became informed. Thus no such edge exists. Connectivity then forces exactly the path edges \(x_i x_{i+1}\), with \(s\) an endpoint.

Conversely, the two end edges of a path take one round each, and each remaining edge has mean waiting time \(4/3\). This gives \(2+\frac43(n-3)=\frac43n-2\), including \(n=3\).

**Item 5: the computational evidence is useful, with a local-enumeration correction.**

The graph file contains 12,111 distinct graph6 strings, all connected, with counts by order

\[
2,\ 6,\ 21,\ 112,\ 853,\ 11117
\qquad(n=3,\ldots,8).
\]

It gives 95,714 starting vertices. It is byte-identical to the data in the previously reviewed AMR-2026-069 snapshot. I did not independently regenerate the complete catalogue up to isomorphism.

The programs test the following:

- `courses.py:18–31` correctly computes exact avoidance probabilities, obtains exact infection-set probabilities by subset inversion, and maximizes \(\sum L(S)\) over positive-probability compressed courses. It tests a **stronger pathwise sufficient condition**, without relying on the proposed charging classification. It does not directly compute \(\mathbb E T_s\).
- `charge.py:53–82` checks the local classification and gain inequalities, and also computes the maximum course sum. Thus it tests both charging and the stronger sufficient condition. It does not separately implement the global disjointness proof.
- `bounds.py` and `local.py` test local inequalities and configurations, rather than the theorem directly.

The saved full-range outputs support the stated zero-failure counts: 12,111 graphs, 95,714 starts, 3,916 loss-state instances, and 54,004 charging instances. The degree-seven subcollection contains 1,044 graphs. State and charging counts in `charge.py` are instances across graph/start runs, not counts of distinct subsets or pairs globally.

The random generator produces connected chains of small blocks. Its sample is nonuniform, it uses one random start per generated graph, and it does not guarantee distinct isomorphism classes. For each selected start, the program explores reachable transitions rather than merely sampling courses. The saved 6,000-run output reports 134,730 charging instances and no failures. These are floating-point checks, not exact certificates.

There is a genuine coverage error in `local.py:35–38`: it allows either no shared informed neighbour or **one** shared informed neighbour. It omits configurations with two or more. Such configurations are reachable—for example, take informed adjacent vertices \(a,b\), both joined to each of two uninformed vertices \(v_1,v_2\).

Accordingly, “all configurations” in `NOTE.md:142` needs correction.

I repaired this check independently. For fixed boundary degrees, informed-neighbour counts, boundary adjacency, and overlap in \(R\), both \(D\) and \(p\) are affine in the reciprocal degree of each informed caller separately. Therefore \(D\), and the linear-fractional expression \((D-1)/p\), attain their extrema at reciprocal-degree endpoints:

- exclusive informed neighbours: degrees \(1\) or \(6\);
- shared informed neighbours: degrees \(2\) or \(6\).

Enumerating all endpoint multiplicities, including every possible number of shared informed neighbours, gives **24,070 exact configurations**. The resulting minima are still

\[
\min D=\frac{272}{243},\qquad
\min\frac{D-1}{p}=\frac{29}{168}.
\]

Both are attained in the degree-six tight example. Thus the reported values survive the coverage repair.

The controls have the following interpretation:

- Fresh runs of `bounds.py 6 7` and `bounds.py 7` both exited with the expected failure status and reproduced the saved outputs. The lowered push-probability control has six failed strict inequalities, including two zero margins.
- A fresh `charge.py tight 7` run reproduced its saved output and eight failed gain comparisons.
- The saved degree-seven random run reports 927 failed gain comparisons. Although its command permits maximum degrees \(7\) through \(9\), this generator produces maximum degree at most \(7\); its accepted graphs therefore all have maximum degree \(7\).
- The \(0.47\) course-bound control detects only the eight path endpoints in its actual range \(3\le n\le6\). The smallest nonpath course slack there is \(17/36>0.47\), independently confirmed. The full-range saved minimum is \(11/24\). This is a limited control, as the note acknowledges.

I did **not** complete a fresh execution of the supplied long \(n\le8\) run. The sandbox rejected lowering priority with `nice`; that run was stopped rather than repeated without the required priority reduction. The original long-run times, memory figures, and repeat-run claim were not independently reproduced.

**Independent numerical verification, including nine vertices.**

I wrote `independent.py`, which constructs transition probabilities directly from the callers’ independent neighbour choices by OR-convolution. It uses neither subset inversion nor the charging classification. With integer transition multiplicities \(c_H\) and denominator \(Q\), it computes

\[
E(S)=
\frac{Q+\sum_{H\ne\varnothing}c_H E(S\cup H)}
     {Q-c_\varnothing}
\]

in rational arithmetic. It also independently computes the maximum course sum.

As a transition check, I compared this construction against explicit enumeration of every caller’s neighbour choice for 550 connected states on graphs with at most five vertices: 89,392 call vectors, with no disagreement.

| Independent exact run | Graphs | Starts | Nonterminal connected states | Failures |
|---|---:|---:|---:|---:|
| Supplied catalogue, \(3\le n\le7\) | 994 | 6,778 | 76,444 | 0 |
| Selected nine-vertex graphs | 28 | 252 | 6,714 | 0 |
| Tight examples, degrees 6 and 7 | 2 | 25 | 3,003 | 0 |

“Failures” covers both the expected-time bound and the maximum-course sufficient condition.

The nine-vertex sample consists of eight named graphs—\(P_9,C_9,K_9,K_{1,8},K_{3,6},K_{4,5}\), two cliques joined by a bridge, and a triangle with a tail—plus eight Prüfer-generated trees and twelve connected random graphs of maximum degree at most six. The seed is `6612026`. These are distinct labelled graphs, not necessarily distinct isomorphism classes; 26 have maximum degree at most six.

For all 252 starts, \(\mathbb E T_s\le10\). Equality occurs only at the endpoints of the two labelled path instances. The smallest positive expected-time slack in this sample is \(35/66\), attained by the triangle-with-tail example.

The nine-vertex run took **1.009 seconds** and had measured peak resident memory **14,778,368 bytes**, approximately **14.09 MiB**, well below 1.3 GB. Measurements use `perf_counter` and Darwin’s process resource accounting. The independent \(n\le7\) run took 4.519 seconds with approximately 15.11 MiB peak resident memory.

The programs, exact results, and a SHA-256 manifest of all 24 files of the note remain in the working folder of the reviewer. The hashes were unchanged at the final check. No literature search or novelty claim was made in this review.

**Item 6: the degree-seven example breaks this pairing, not the conjectured bound.**

Use hubs \(U,V\), six common neighbours \(z_1,\ldots,z_6\), and vertices \(a,b,w,x,y\). Add the edges

\[
Uz_i,\ Vz_i\quad(1\le i\le6),
\qquad Ua,\ Vb,\ ab,\ aw,\ bw,\ wx,\ xy.
\]

This is the stated thirteen-vertex graph, with maximum degree seven.

Let

\[
X=\{U,V,z_1,\ldots,z_6\},\quad
Y=X\cup\{a,b\},\quad
C=Y\cup\{w\}.
\]

These states occur consecutively with positive probability. At \(X\), the two boundary vertices have independent infection probability \(3/7\), giving

\[
p(X)=\frac{33}{49},\qquad
D(X)=\frac{53}{49},\qquad
G(X)=\frac4{33}.
\]

At \(C\),

\[
L(C)=\lambda(3,2)=\frac16.
\]

Therefore

\[
\frac{G(X)}{L(C)}=\frac8{11}=0.727272\ldots,
\]

so the prescribed \(X\)-only payment fails by \(1/22\). For the corresponding degree-six graph, the exact gain is \(29/168\), and the ratio is \(29/28\), as claimed in `NOTE.md:132`.

This is specifically an obstruction to that payment rule. Indeed, the intervening state already has gain \(G(Y)=11/69\), which would cover this local deficit if included.

The independent exact computation over all thirteen starts gives

\[
\max_s\left[
W(s)-\frac{d(s)-2}{3}
\right]
=
-\frac{10860271}{2125062}
\approx-5.110566656.
\]

It also gives \(\max_s\mathbb E T_s\approx7.600372602\), below the conjectured bound \(46/3\). Thus the claim in `NOTE.md:133` is confirmed: this graph is not a counterexample to Conjecture 1.4.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese with the proof of what is now Theorem 5 of AMR-2026-069; the line numbers are those of the note. Its programs `bounds.py`, `courses.py` and `charge.py` are now `degree6_bounds.py`, `degree6_courses.py` and `degree6_charge.py`; `local.py` of the note was replaced by the new program `degree6_local.py`, which lists all cases. In this copy a title was added, the file name was changed and two descriptions of folders were replaced. After the report `courses.py` was corrected: it had used floating-point numbers for some sets, which the report does not mention; the results are the same. The program `independent.py` of the reviewer is not included. SHA-256 of the original report: `19ebe2144d9f3375aa680e19f9e5dea824538da96128a93cc11e4b0d9312aba1`.
