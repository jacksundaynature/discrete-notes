**Referee report**

**Overall verdict:** Theorems B and C are **PROVED**, with the details supplied below. Theorem A is **PROVED by exhaustive finite computation**, subject to the ordinary reliance on the audited programs and compiler. I reproduced all 45 primary nonexistence results and independently verified all 31 new existence certificates.

There are two qualifications: the definition of \(n_0(d)\) needs an explicit parity convention, and the supplied checking script did not complete in this review because it attempted to overwrite a read-only JSON file. Neither affects the mathematical conclusions established below.

References to `NOTE.md` and `src/` mean the submission.

| Requested item | Verdict |
|---|---|
| Section 4, Lemma 2: quasirandom graphs with prescribed exact degrees | **PROVED**, with details below |
| Section 4: subsequence and fixed-density application of GKLO | **PROVED** |
| Section 2: absorption using sets of size \(z+1\) | **PROVED in the ranges used** |
| Section 3: constants and degree completion | **PROVED** |
| Theorem C: lower-bound inequalities and asymptotic deduction | **PROVED** |
| Theorem A: exhaustive search and independent checks | **PROVED, computer-assisted** |
| Definition and stated values of \(n_0(d)\) | **PROVED under the intended admissible-threshold convention; otherwise off by one for odd \(d\)** |
| Supplied runner as an end-to-end validation certificate | **GAP**, explained below |

**1. Lemma 2 — PROVED**

The statement in `NOTE.md`, lines 79–81, is correct. The switching argument works; its probability and perturbation estimates should be expanded.

Write \(t_{\min}=\min_u t(u)\) and
\[
p'=\frac{t_{\min}}s-s^{-1/3}.
\]
Since \(t_{\min}=Ps+o(s)\), we have \(p'\to P\), and \(p'\in(0,1)\) for sufficiently large \(s\).

Start with \(G(s,p')\), then delete its edges belonging to \(\Phi\). With probability tending to one, simultaneously:

- every degree is \(p's+O(s^{0.6})\);
- for every \(A\subseteq S\) with \(|A|\le k\), its common neighbourhood has size
  \[
  (1+o(1))P^{|A|}s;
  \]
- for every distinct \(u,v\), there are at least \(\kappa s^2\) ordered pairs \((x,y)\), with all four vertices distinct, such that \(xy\) is an edge and \(ux,vy\) are nonedges.

For the last assertion, condition on the edges incident with \(u\) or \(v\). Their respective nonneighbour sets have sizes \((1-P+o(1))s\). Edges between these sets remain independent Bernoulli variables, with weights at most two when counting ordered pairs. Their expected count is
\[
\bigl(P(1-P)^2+o(1)\bigr)s^2.
\]
Concentration and a union bound over \(u,v\) give the assertion. Deleting a bounded-degree graph changes degrees by \(O(1)\), common-neighbourhood counts by \(O(k)\), and these ordered-pair counts by \(O(s)\).

The deficits
\[
a_u=t(u)-\deg(u)
\]
therefore satisfy
\[
\tfrac12s^{2/3}\le a_u\le2s^{2/3}
\]
for large \(s\). Their sum is even. Also \(\max a_u\le\frac12\sum_u a_u\), so the deficit tokens can be paired with distinct endpoints \(u,v\). This pairing may use the same unordered pair repeatedly, which causes no difficulty.

For each such pair, use
\[
xy\longmapsto ux,\;vy.
\]
Choose \(x,y\notin\{u,v\}\), with \(xy\) currently present and \(ux,vy\) currently absent and outside \(\Phi\). This increases the degrees of \(u,v\) by one and leaves the degrees of \(x,y\) unchanged.

There are \(O(s^{5/3})\) switches. Excluding vertices already used \(s^{3/4}\) times as helpers excludes only
\[
O(s^{5/3-3/4})=O(s^{11/12})=o(s)
\]
vertices. Each vertex participates as a deficit endpoint only \(O(s^{2/3})\) times. Consequently its neighbourhood changes by at most \(O(s^{3/4})\).

For any fixed \(u,v\), these changes destroy only \(o(s^2)\) candidate ordered pairs. Saturated helpers and the forbidden conditions also exclude only \(o(s^2)\) pairs. Thus a permitted switch remains available throughout.

Finally, for \(|A|\le k\), switching changes its common-neighbourhood count by at most
\[
O(k s^{3/4})=o(s).
\]
The final graph has exactly the required degrees, avoids \(\Phi\), and retains the asserted typicality.

This proves Lemma 2. In particular, the bound on helper usage in line 81 controls the required **per-vertex** perturbation, not merely the total number of changed edges.

**2. Fixed \(P\) and the GKLO application — PROVED**

The subsequence argument in `NOTE.md`, line 75, supplies a fixed
\[
P\in(0,1).
\]

Indeed, a counterexample cannot have \(s\ge42d\): the construction from Section 3 then works, and in the asymptotic range the residual graph has sufficiently many vertices. This bounds \(s/d\) above. The hypothesis
\[
n\ge(c+\varepsilon)d^2
\]
bounds \(s/d\) away from \(1\) for RED and from \(2\) for DET and ERR. Hence the limits of \(d/s\), respectively \(2d/s\), are positive and strictly below one.

The large-set construction leaves
\[
|g'(u)-d|\le12.
\]
Thus, along the selected subsequence,
\[
\max_u|g'(u)-Ps|=o(s)
\]
for RED, and
\[
\max_u|2g'(u)-Ps|=o(s)
\]
for DET and ERR. The target-degree spreads are bounded by 24, so Lemma 2 applies with a constant also covering \(\Delta(\Phi)\le33\).

For DET and ERR:

- the required degrees \(2g'(u)\) are even;
- \(\sum_u g'(u)\) is divisible by three, because the remaining rows all have size three;
- the graph \(\Gamma\) therefore has even degrees and a number of edges divisible by three.

These are precisely the \(K_3\)-divisibility conditions.

I checked the cited result in **arXiv:1611.06827v3**. Theorem 1.1 guarantees an \((F,\lambda)\)-design in a sufficiently large, suitably typical, \((F,\lambda)\)-divisible hypergraph. Its allowed typicality error is a positive constant once the density \(P>0\) and \(f,r\) are fixed. [GKLO, Theorem 1.1](https://arxiv.org/pdf/1611.06827v3)

Choose \(f=3\), \(r=2\), \(F=K_3\), and \(\lambda=1\). Fix the theorem’s \(h\), typicality tolerance, size threshold, and \(\gamma>0\) **after selecting \(P\)**. Apply Lemma 2 with \(k=h\). Its uniform relative error tends to zero, so eventually it lies below that fixed tolerance. Also \(s\to\infty\) and \(1\le\gamma s\).

All hypotheses are met. There is no need for a theorem uniform over varying densities: the density used in the application is the fixed subsequential limit \(P\). For graphs, the theorem’s common-neighbourhood definition of typicality agrees exactly with Lemma 2.

**3. Absorbing the remainder — PROVED**

The arithmetic in `NOTE.md`, lines 49–53, is correct. The construction must be understood in the large-\(s\) ranges used in Sections 3 and 4; it is not a construction for every small \(n\).

For RED, the selected residue satisfies
\[
r\equiv s\pmod4,\qquad \delta-r\ge0,\qquad
X=\frac{\delta-r}{2}\in\mathbb Z_{\ge0}.
\]
When both \(d,\delta\) are odd, excluding \(\delta=1\) ensures nonnegativity. The stars have the required vertex count and slack contribution \(r\).

For DET, put \(\eta=s\bmod2\). Then
\[
e_0=\frac{\delta-3\eta}{2},\qquad
e\equiv e_0\pmod3,\qquad
X=\frac{e_0-e}{3}.
\]
The exceptional-slack exclusion makes \(e_0\ge0\). Moreover,
\[
s+e\equiv0\pmod3,\qquad
\delta=3\eta+2e+6X.
\]
There are \(h-e\) middle detectors. Reserving
\[
j=\left\lfloor\frac{h-e}{2}\right\rfloor
\]
pairs gives
\[
n_2=h+j,\qquad s-2n_2=\eta,
\]
as required.

For ERR,
\[
X_0=\delta\bmod2,\qquad
e_0=\frac{\delta-5X_0}{2}\ge0.
\]
Taking \(e\equiv e_0\pmod5\) yields
\[
s+e\equiv0\pmod5,\qquad
h=\frac{2(s+e)}5\in2\mathbb Z,\qquad
\delta=2e+5X.
\]

Let \(R\) be the number of freely assigned rows, excluding the reserved DET pairs, and let \(T=\sum_u g(u)\). Direct counting gives
\[
T=zR+X.
\]
Consequently, assigning \(X\) rows size \(z+1\) and all remaining rows size \(z\) gives exactly the prescribed incidence total.

The exact totals are
\[
\begin{array}{c|c}
\text{Kind}&T\\ \hline
\mathrm{RED}&(d-\tfrac32)s-\tfrac r2\\
\mathrm{DET}&(d-\tfrac73)s+\tfrac23e+\eta\\
\mathrm{ERR}&(d-\tfrac{12}5)s-\tfrac25e.
\end{array}
\]
Also \(X\le2d+2\). In both ranges actually used, \(R\) is much larger than \(X\), so there are enough rows to enlarge.

The forbidden-degree bound in line 56 is valid. In a subcubic component, distance at most two accounts for at most nine other vertices. A DET middle detector has at most six such neighbours and at most one reserved partner. A vertex of either star has at most four forbidden partners.

For the large sets in Section 4, the cap of eight memberships also works. During RED placement, at most
\[
3X/8\le3d/4+O(1)
\]
vertices are saturated, while \(s\ge(1+\eta')d\). For DET and ERR, at most
\[
4X/8\le d+O(1)
\]
are saturated, while \(s\ge(2+\eta')d\). Thus linearly many vertices remain available. Each additional choice excludes only constantly many vertices through forbidden or previously used pairs.

For sufficiently large \(d\), the cap also respects the original capacities \(g(u)\). Adding the large-set pairs raises the forbidden degree by at most \(8\cdot3\), giving 33.

**4. Section 3 and the constant 23 — PROVED**

The revised switching count in `NOTE.md`, lines 62–68, is valid.

Current rows contribute at most \(3(d-1)\) neighbours to \(\Gamma\), so
\[
\Delta(\Gamma)\le\beta=3d+6.
\]
For a bad membership \((A,x)\):

- condition (i) excludes at most \(3(\beta+1)(d-1)\) memberships;
- condition (ii) excludes at most \(4(\beta+1)(d-1)\) memberships.

Thus fewer than
\[
7(3d+7)(d-1)
\]
memberships need be excluded.

These conditions ensure that every newly created pair is permitted and previously absent. They also prevent repeated entries. The two changed rows cannot create the same new pair with each other, since \(x\) leaves one row and \(z\) leaves the other.

The preliminary removal of repeated entries needs only \(z\notin A\) and \(x\notin B\). Its excluded-membership count is at most \(8(d-1)\). Hence the two-stage minimization inherited from [N] remains valid with the improved counts.

The incidence totals above imply
\[
T\ge(d-\tfrac{12}5)s-2
\]
for all three types. For \(d\ge6\),
\[
\frac{d-1}{d-12/5}\le\frac{25}{18}.
\]
Therefore
\[
s\ge\frac{25}{18}(21d+49)+1
\]
ensures the strict inequality needed for switching. This sufficient bound is at most \(42d\), since their difference is
\[
\frac{231d-1243}{18}>0\qquad(d\ge6).
\]

The conversion from \(n\) to \(s\) is also correct:
\[
42q/p=
\begin{cases}
21d+10.5,&\mathrm{RED},\\
14d+49/3,&\mathrm{DET},\\
14d+42/5,&\mathrm{ERR}.
\end{cases}
\]
Each is at most \(23d\) for \(d\ge6\).

The residual-degree argument in line 70 is correct. Every non-detector needs a degree between
\[
a=d-4\ge2,\qquad b=d-2=a+2.
\]
The sum is even. If their number \(t\ge2b\), the three stated Erdős–Gallai cases establish graphicality. In particular, for \(a<k\le b\),
\[
(t-k)a\ge ba\ge2b\ge k(b-k+1).
\]
The required bound on \(t=n-s\) follows immediately in the present range; for example, \(p/q<1/2\) and \(s<pn/q+2\) give \(t>n/2-2\).

Connectivity follows as in [N]: \(H\) is connected for DET and ERR; RED components can be joined using the nonbridge incidence-edge argument and gluing.

Thus Theorem B is **PROVED**.

**5. Theorem C’s lower bound — PROVED**

The inequalities in `NOTE.md`, lines 33–41, are correct.

Since \(\delta<2q\),
\[
pn>q(s-2).
\]

For RED, \(X<q\), and there are at least \(n-s-X\) distinct two-element non-detector signatures. Hence
\[
\frac{q(s-2)}4-q<s+\binom{s}{2},
\]
which gives
\[
q(s-6)<2s(s+1).
\]

For DET, \(X<q/3\), and there are at least \(n-\frac32s-X\) three-element non-detector signatures. Two such signatures cannot share two elements, so their pairs are disjoint and their number is at most \(\binom{s}{2}/3\). Therefore
\[
\frac{q(s-2)}{18}-\frac q3
<\frac32s+\frac{s(s-1)}6,
\]
giving
\[
q(s-8)<3s(s+8).
\]

For ERR, \(X<2q/5\), and the same pair-packing argument gives
\[
\frac{q(s-2)}{15}-\frac{2q}5
<s+\frac{s(s-1)}6.
\]
Thus
\[
q(s-8)<\frac52s(s+5).
\]

To make line 43’s choice of \(s=F(d,n)\) fully explicit, fix \(\alpha<1\) for RED or \(\alpha<2\) for DET and ERR. Choose an admissible integer \(n_d\) nearest to
\[
(q/p)\alpha d.
\]
Then
\[
F(d,n_d)=\alpha d+O(1).
\]
This avoids any assumption that every integer detector count occurs as a value of \(F\).

Substituting \(s=\alpha d+O(1)\), the necessary inequalities fail for sufficiently large \(d\). Their limiting leading-term conditions would require
\[
\alpha\ge1\quad\text{for RED},\qquad
\alpha\ge2\quad\text{for DET and ERR}.
\]
Therefore \(m(d,n_d)>F(d,n_d)\). Letting \(\alpha\) approach the respective boundary gives
\[
\liminf_{d\to\infty}\frac{n_0(d)}{d^2}
\ge
\begin{cases}
1/2,&\mathrm{RED},\\
2/3,&\mathrm{DET},\mathrm{ERR}.
\end{cases}
\]

Together with the upper construction, this proves Theorem C.

**6. Theorem A: search logic — PROVED, computer-assisted**

The reduction in `NOTE.md`, line 89, is valid. Enlarging \(S\) can only increase domination counts and the relevant directed or symmetric differences. Thus nonexistence at size \(m-1\), together with a size-\(m\) certificate, proves minimality. Nonexistence at \(s=n\) proves that no code exists.

The principal search is exhaustive for the inputs used:

- `exact.cpp`, lines 40–45, generates every detector graph of maximum degree at most \(d\), up to isomorphism, by successive edge additions.
- Hashing does not decide isomorphism. A graph is discarded only after the explicit adjacency-preserving bijection test in lines 18–19 succeeds. Hash collisions therefore cannot discard a nonisomorphic graph.
- Lines 42 and 48 impose precisely the detector–detector and detector–non-detector conditions.
- Lines 24–38 exhaust the compatible signature families. Choosing a detector of positive remaining demand is safe: every completion contains a signature covering it. The loop considers each possible first selected signature covering that detector.
- At a terminal state, the incidence demands are met. The residual degrees \(d-|A_i|\) are tested by Erdős–Gallai, exactly the condition for completing the graph on non-detectors.

The fixed arrays suffice for every submitted exclusion, where \(s\le9\). The program should not be presented as an unrestricted-size solver without changing those arrays.

The independent graph enumeration in `brute.cpp`, lines 8–13, is also exhaustive. Fixing \(N(0)=\{1,\ldots,d\}\) loses no isomorphism class, and all detector subsets are examined. Disconnected regular graphs are included.

For `second.py`, the structural restrictions are legitimate consequences of the slack identities:

- RED components have at least four vertices and contribution \(4e-3t\ge0\).
- DET low detectors attach only to high detectors; each high detector has at most one leaf.
- Distinct degree-two low detectors cannot use the same pair of high neighbours.
- The budget used in lines 60–63 is a valid lower bound on the slack.
- The inclusion/exclusion recursion in lines 103–121 is exhaustive, and terminal residual graphicality is checked independently by Havel–Hakimi.

I found no omitted case or unsound pruning rule.

**7. Numerical verification performed**

The finite ranges here are \(d=4,\ 5\le n\le12\), and \(d=5,\ n=6,8,\ldots,18\).

- All **19 manifest entries** matched their submitted SHA-256 values. They still matched at the final verification.
- The supplied runner reproduced all **45 primary nonexistence outputs**, including the graph counts and search-node counts.
- It reproduced the complete `brute.cpp` log: 13 normalized graph-enumeration runs, independently settling the 27 table entries with \(n\le10\).
- A separate checker written from the closed-neighbourhood definitions verified all **31 new certificates** and all **289 certificates from [N]**, including simplicity, regularity, connectedness, domination and separation.
- Removing each detector individually from the new certificates gave **226 rejection controls**, all successful.
- The primary exact search found all **10 selected positive controls**.
- The secondary search reproduced its **13 positive controls** and **17 of the 18 nonexistence cases** above \(n=10\).
- The documented slow Python case, DET \(d=5,n=18,s=9\), was not rerun. Its log was inspected. The same nonexistence result was reproduced by the primary C++ search.
- `step1.py` reported **1,725 cases, zero failures**, and largest observed forbidden degree seven.
- The necessary-inequality checks covered **320 certificates**, including **312 with slack below \(2q\)**, with zero violations. My separate checker also asserted the intermediate counting inequalities.

These are finite numerical checks; they do not replace the universal arguments above.

The resulting tables are:

| \(d=4\) | \(n=5\) | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| RED | — | 6 | 7 | 6 | 5 | 6 | 5 | 6 |
| DET | — | — | — | — | 8 | 7 | 7 | 8 |
| ERR | — | — | — | — | 8 | 7 | 8 | 9 |

| \(d=5\) | \(n=6\) | 8 | 10 | 12 | 14 | 16 | 18 |
|---|---:|---:|---:|---:|---:|---:|---:|
| RED | — | 8 | 5 | 6 | 6 | 6 | 7 |
| DET | — | — | 8 | 7 | 8 | 9 | 10 |
| ERR | — | — | 8 | 7 | 9 | 9 | 10 |

Here “—” means no code exists. Combined with [N], these settle every admissible order for \(d=3,4,5\).

**8. Runner limitation — GAP in end-to-end validation**

The runner stopped at `src/witness.py`, line 36:
```text
PermissionError: [Errno 13] Permission denied: 'data/minima.json'
```
It attempted to rewrite the read-only copied certificate file. I did not change its permissions or overwrite it. The earlier exhaustive-search comparisons had already succeeded. I continued with the remaining read-only checks and the separate certificate verifier.

Accordingly, I do **not** report that the supplied runner completed or printed `ALL CHECKS PASSED` during this review.

There are also two limitations in its success criterion:

- `necessary.py` and `step1.py` print failure counters without returning a failing exit status; `run_checks.sh`, line 8, does not enforce that those counters are zero.
- Line 9 checks the saved secondary-search log rather than rerunning that search.

The actual counters were zero, and the separate verification described above supplies the missing evidence.

**9. Threshold convention and required clarification**

`NOTE.md`, line 5, defines \(n_0(d)\) as a least threshold, while line 24 says to count only even orders for odd \(d\). State explicitly whether **the threshold itself must be admissible**.

Under the intended convention that \(n_0(d)\) is even when \(d\) is odd, the claimed values are correct:

| Kind | \(d=3\) | \(d=4\) | \(d=5\) |
|---|---:|---:|---:|
| RED | 8 | 11 | 14 |
| DET | 10 | 11 | 20 |
| ERR | 8 | 13 | 16 |

If instead \(n_0(d)\) is the least arbitrary integer such that equality holds at every admissible \(n\ge n_0(d)\), the odd-degree entries are one smaller:

| Kind | \(d=3\) | \(d=5\) |
|---|---:|---:|
| RED | 7 | 13 |
| DET | 9 | 19 |
| ERR | 7 | 15 |

Thus the displayed threshold values are **WRONG under that literal alternative reading**, but correct under the convention already indicated in line 24.

This does not affect Theorem C. Theorem B also survives the admissible-threshold convention: for \(d\ge6\), the strict margins in its estimates already give \(s\ge42d\) at \(n=23d^2-1\), so rounding to admissible thresholds causes no loss.

The substantive results need no replacement construction. The revisions needed are an explicit threshold convention, expanded justification of Lemma 2 and the fixed-\(P\) application, and accurate reporting of what the checking runner actually executes.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a second working note in Japanese, `NOTE.md`, and the files that came with it, written before version 2 of [AMR-2026-058](../papers/fault-tolerant-identifying-codes-orders/paper.md). The note is not included, and the line and section numbers refer to it. Theorem A of the note is the part of Theorem 3 with small $n$; Theorem B is the bound $n_0(d)\le23d^2$, for which Theorem 8 (a) has the constant 17 for two of the three kinds of codes; Theorem C is Theorem 8 (b) with an error term $o(d^2)$, together with a statement on RED:IC that Theorem 7 replaces. Lemma 1 of the note is, for these two kinds of codes, Lemma 10, and Lemma 2 is Lemma 12. The paper states the convention for $n_0(d)$ with odd $d$ that the report asks for. The script `run_checks.sh` of the paper does not write into the folder `data`. The programs of the review are not included. The request number was removed and the word “frozen” was removed or replaced; nothing else was changed. SHA-256 of the original report: `b0fa7927aad7ade40035dc4e0149d2adc86644f50d33920aedcaa40a4e1fbd24`.
