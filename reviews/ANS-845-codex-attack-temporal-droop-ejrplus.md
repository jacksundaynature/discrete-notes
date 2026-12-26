# Temporal Droop-EJR+ — existence, exchange bounds, and exact search

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is the source of Section 5 of [AMR-2026-113](../papers/temporal-droop-pav/paper.md). Its opening paragraph claims more than it proves: its Section 3.4 withdraws the claim for all n up to 12, and the proof that remains uses ordinary PAV only. In this copy this note is added. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `d9601f5c241148d7672d72859f2a1e018faa563a596736b98639130359990f3e`.

**PROVED.** Every instance admits a temporal Droop-EJR+ outcome if **\(n\le 9\)**, with arbitrarily many rounds, or if **\(n\le 12\) and \(\ell\le 12\)**, with arbitrarily many candidates. Existence also holds for **\(\ell\le 3\)** with arbitrarily many voters. The proof uses a modified harmonic score and, in one boundary case, a simultaneous change in four rounds.

**COMPUTED.** The exact SAT search found a satisfying outcome in every profile tested. The exhaustive runs covered 74,702,401 profiles after reductions and symmetry pruning. Additional samples reached 60 voters and 18 rounds.

**CONJECTURED.** Every finite instance admits such an outcome. I did not settle the unrestricted question. The assertion in my earlier progress update that the proof might cover all \(n\le12\) without a round bound relied on an incorrect estimate of the cost of removing approvals. The corrected estimate and the resulting ranges appear below.

## 1. Definition

Let \(N\) be the \(n\) voters, let \(C_r\ne\varnothing\) be the candidates in round \(r\in[\ell]\), and let \(A_r(c)\subseteq N\) be the approvers of \(c\in C_r\). Write \(W_r=A_r(o_r)\) for the supporters of the chosen candidate and \(u_i=|\{r:i\in W_r\}|\). Define

\[
h_r(S)=\max_{c\in C_r}|S\cap A_r(c)|.
\]

A group \(S\) is \((b,t)\)-cohesive if \(h_q(S)\ge b\) in at least \(t\) distinct rounds. The \(b\) supporters may change from round to round.

I use the temporal Droop entitlement

\[
D_n(b,t)=\left\lceil\frac{(t+1)b}{n}\right\rceil-1.
\]

Equivalently, level \(k\ge1\) is owed precisely when

\[
(t+1)b>nk,
\qquad\text{or equivalently}\qquad
b\ge \left\lfloor\frac{nk}{t+1}\right\rfloor+1.
\]

The strict inequality matters at integer boundaries. The denominator uses the number \(t\) of witnessing rounds. This combines Definition 3.5 and Appendix Definition A.3 of [Phillips, Elkind, Teh and Wąs, *Strengthening Proportionality in Temporal Voting*](https://arxiv.org/pdf/2505.22513).

An outcome satisfies **temporal Droop-EJR+** if, for every \((b,t)\)-cohesive \(S\) and every round \(r\) with \(h_r(S)=|S|\), one has

\[
\boxed{\quad \max_{i\in S}u_i\ge D_n(b,t)
\quad\text{or}\quad S\subseteq W_r.\quad}
\]

I call \(r\) the **anchor** of a violation. We may always include it among the \(t\) witnessing rounds, replacing one of them if necessary. At the anchor use the candidate approved by all of \(S\).

## 2. PROVED — An exchange bound for arbitrary instances

Consider a separable score \(\sum_i f_i(u_i)\) with marginal values

\[
w_i(1)=a_i\in[1/2,1],\qquad w_i(j)=1/j\quad(j\ge2),
\qquad f_i(0)=0.
\]

Here \(f_i(u)=\sum_{j=1}^u w_i(j)\). Ordinary PAV has all \(a_i=1\). Take any outcome locally optimal under single-round changes. Write

\[
p_q=\sum_{i\in W_q}w_i(u_i).
\]

Each voter contributes at most one unit across all prices. For every candidate with approver set \(B\) in round \(q\), local optimality implies

\[
p_q\ge
\sum_{i\in B\setminus W_q}w_i(u_i+1)
+\sum_{i\in B\cap W_q}w_i(u_i).
\tag{1}
\]

This is the exact swap comparison after adding back the charge of the voters who keep their approval.

Suppose a violation has level \(k\ge2\), support \(b\), \(t\) rounds \(R\), and group size \(s=b+d\). Thus every \(i\in S\) has \(u_i\le k-1\). In each witness round choose \(b\) supporting voters in \(S\), using all \(s\) at the anchor. A selected supporter contributes at least \(1/k\) on the right of (1). A supporter who also approves the incumbent contributes at least \(1/(k-1)\) when \(k\ge3\). For \(k=2\) this last bound requires care if \(a_i<1\).

For **ordinary PAV**, the resulting necessary inequality is

\[
\boxed{\quad
nk\ \ge\ tb+d+
\frac{\max\{0,(k-1)s-(t-1)d\}}{k-1}.
\quad}
\tag{2}
\]

Here is a derivation that accounts for voters who have fewer than \(k-1\) approvals or approve winners outside \(R\). Let \(v_i\) be the number of approvals of \(i\) inside \(R\). Among these, at most \(d\) members of \(S\) per non-anchor round can be omitted from the selected supporters, and none at the anchor. Let \(z\) count approvals of members of \(S\) that are also selected support incidences. Then

\[
z\ge\sum_{i\in S}v_i-(t-1)d.
\]

For each \(i\in S\), its unspent unit in \(R\) is at least \(1-v_i/(k-1)\) **only if** its payment per approval is at most \(1/(k-1)\). That bound would be invalid for small \(u_i\). The following accounting avoids it.

Let \(m_i\) count the approvals of \(i\) in \(R\) omitted from the selected supports. For ordinary PAV, the sum of its unspent budget in \(R\) and its excess charge above \(1/k\) at selected overlaps is, for \(u_i>0\),

\[
1-\frac{v_i}{u_i}
 +(v_i-m_i)\left(\frac1{u_i}-\frac1k\right)
=1-\frac{m_i}{u_i}-\frac{v_i-m_i}{k}.
\]

This expression alone need not dominate \((k-1-m_i)/(k(k-1))\) if \(u_i<k-1\). We must also count the excess **gains** at rounds where \(i\) is a selected supporter and misses the winner. In particular, the anchor always gives this voter an incidence. If \(u_i\le k-2\), the anchor gain alone has excess at least \(1/[k(k-1)]\), which need not pay for all missing incidences when \(k>2\).

For this reason I use the following corrected version of the overlap bound, which suffices for the results below. Put

\[
R_0=\max\{0,(k-1)s-(t-1)d\}.
\]

For \(k\ge3\), a voter with \(u_i\le k-2\) contributes at least \(1/[k(k-1)]\) **per selected incidence**, including overlaps. A voter with \(u_i=k-1\) contributes that much extra per selected overlap, and any approval outside \(R\) frees \(1/(k-1)\) of budget. If \(m'_i\) denotes the number of non-anchor rounds omitting \(i\) from the selected supports, it follows that its excess plus unused budget is at least

\[
\frac{\max(0,k-1-m'_i)}{k(k-1)}.
\]

Indeed, in the first case it has \(t-m'_i\ge k-1-m'_i\) selected incidences. In the second case at least \(k-1-m'_i\) of its approvals are selected overlaps or outside \(R\). Summing and using \(\sum m'_i=(t-1)d\) proves (2) for \(k\ge3\), including the modified weights, since \(a_i\ge1/2\). For \(k=2\) and ordinary PAV, the same argument works directly. For the modified weights at \(k=2\) I give a separate argument below.

Two consequences for ordinary PAV are immediate.

* A violation requires \(d<b\), since \(nk\ge tb+d\) and \(nk<(t+1)b\).
* For \(k\ge2\), it requires \(t\ge2k\). Indeed the right side of (2) is
  \[
  tb+d+\max\left(0,b-\frac{t-k}{k-1}d\right).
  \]
  For \(t\le 2k-1\) this is at least \((t+1)b\).

At \(k=1\), the voters in \(S\) have no wins, so \(n-s\ge tb\) under ordinary PAV, contrary to strict Droop. This proves the asserted result for at most three rounds. More generally, for \(t\ge2k\), minimizing the last display over real \(d\ge0\) gives the guarantee

\[
nk\ge \left(t+\frac{k-1}{t-k}\right)b
\tag{3}
\]

for any violation at a one-round PAV optimum.

### Why the exchange bound stops short

For \(t\ge2k\), choose a multiple \(M\) of \(k\), \(s=(t-1)M\), \(d=(k-1)M\), and \(b=(t-k)M\). In the anchor the alternative has supporter set \(S\) of size \(s\). In each of the other \(t-1\) rounds its supporters are \(S\setminus P_q\), where \(|P_q|=d\) and each voter of \(S\) belongs to \(k-1\) of the \(P_q\). Cyclic intervals of \(k-1\) blocks among \(t-1\) blocks of size \(M\) work.

At the anchor the incumbent has \(s/k\) private voters. In each other round the incumbent has \(P_q\) and \((t-2k)M/k\) private voters. All private voters approve only their own incumbent. Everyone in \(S\) has utility \(k-1\). The anchor swap gains \(s/k\) and costs exactly that much. Every other swap gains \(b/k\) and costs \(d/(k-1)+(t-2k)M/k=b/k\). The population satisfies \(nk=tb+d\), so (3) is tight. Adding one private voter per round makes all these swaps strictly unfavorable while preserving the violation for sufficiently large \(M\).

Thus one-round optimality alone leaves a genuine gap. The construction concerns the rule, and supplies no obstruction to existence.

## 3. PROVED — Small-electorate existence

### 3.1 Equality cases for ordinary PAV

Choose a global PAV maximum, breaking ties by lexicographically maximizing the counts of voters at satisfaction \(0,1,2,\ldots\), in that order. For this tie-breaking rule, (2) must be **strict** in a violation with \(k\ge2\).

To see this, equality forces every contributing inequality to be tight. In particular all anchor supporters in \(S\) have \(u_i=k-1\). Here the possible excess from a lower utility requires a little care. If \(u_i<k-1\), its \(t-m'_i\) selected incidences each give the excess used in the proof, and \(t\ge k\) makes their number strictly larger than \(k-1-m'_i\) whenever the latter is nonnegative. Otherwise its anchor already gives strictly positive excess. Thus equality excludes such a voter. All winners approved by \(S\) lie in \(R\), since an outside approval would give strictly more slack than the overlap allowance. The swaps have no extra gaining voters and preserve the primary score.

Some swap must lose a voter with \(u_i<k\). Otherwise the total charges of losing outsiders are at most \(n-s\), and in the gain-versus-loss comparison the at most \((k-1)s\) retained approvals of \(S\) can each cancel only \(1/k\) of a potential gain. Hence

\[
k(n-s)\ge tb+d-(k-1)s,
\qquad kn\ge tb+d+s>(t+1)b,
\]

a contradiction. In that swap a loser moves from a level at most \(k-1\) to one at most \(k-2\), whereas all gainers move from \(k-1\) to \(k\). Taking the smallest initial satisfaction among losers shows that the tie-breaking vector improves. This excludes equality.

### 3.2 The finite arithmetic reduction

For a strict inequality in (2), \(d=0\) is impossible and \(1\le d\le b-2\). The latter follows from \(tb+d<nk<(t+1)b\) and integrality. Also

\[
(t-1)d>(k-1)(2d+1)
\]

is a valid weak-screening condition with the strict sign weakened to \(\ge\). Indeed the overlap term divided by \(k-1\) is strictly less than \(b-d-1\). Combining the weakened condition with \(tb+d<nk\) yields

\[
k\big((2d+1)b-dn\big)<(d+1)b-d^2.
\tag{4}
\]

For \(n\le9,\ b\ge3,\ 1\le d\le\min(n-b,b-2)\), the coefficient of \(k\) is positive except at \((n,b,d)=(9,3,1)\). In that exception strict Droop requires \(t\ge3k\), contradicting \(tb+d<nk\). In the positive cases the right side of (4) divided by the coefficient is at most \(5\). This small arithmetic check is also reproducible from the loops below. Hence \(k\le4\) and \(t\le12\) suffice to check for strict slack when \(n\le9\).

**COMPUTED — exact integer check.** For \(n\le12,\ t\le12\), the only rows with positive slack in (2) are

| \(n\) | \(k\) | \(t\) | \(b\) | \(s\) | Slack in units of \(nk\) |
|---:|---:|---:|---:|---:|---:|
| 10 | 2 | 6 | 3 | 4 | 1 |
| 12 | 2 | 4 | 5 | 7 | 1 |
| 12 | 2 | 4 | 5 | 8 | 1 |

The full reproducible arithmetic test is

```python
for n in range(1, 13):
    for k in range(2, 13):
        for t in range(k, 13):
            for b in range(1, n + 1):
                if (t + 1) * b <= n * k:
                    continue
                for s in range(b, n + 1):
                    d = s - b
                    R = max(0, (k - 1) * s - (t - 1) * d)
                    gap = (k - 1) * (n * k - t * b - d) - R
                    if gap > 0:
                        print(n, k, t, b, s, gap, k - 1)

for n in range(1, 10):
    for b in range(3, n + 1):
        for d in range(1, min(n - b, b - 2) + 1):
            D = (2*d + 1)*b - d*n
            if D <= 0:
                assert (n, b, d) == (9, 3, 1)
            else:
                assert (d + 1)*b - d*d <= 5*D
```

This proves the result for \(n\le9\) with arbitrary \(\ell\), and for \(n=11,\ \ell\le12\). The following argument treats \(n=10,12\).

### 3.3 A turnout-dependent harmonic rule

For \(n=10,12\), call a voter active in a round if she approves at least one candidate there. Set \(a_i=1\) if she is active in at least \(n\) rounds. Otherwise take \(a_i=4/5\) for \(n=10\) and \(a_i=5/6\) for \(n=12\). Maximize the modified score of Section 2, breaking ties by **maximum total satisfaction**. Throughout this subsection \(\ell\le12\).

For \(k=1\), if \(t\ge n\), it is possible that different supporters occur in each witnessing round. In this case the anchor group need not consist entirely of high-activity voters. For the ranges here, \(t\ge n\) and \(b\ge2\) already give \(a_{\min}tb+s>n\). When \(b=1\), a singleton anchor group active in \(t\ge n\) rounds has weight one. If \(b=1\) and \(s\ge2\), the bound \(a_{\min}t+s\ge n\) suffices, with equality possible at \(n=10,t=10,s=2\) or \(n=12,t=12,s=2\).

For \(t<n\), summing (1) gives \(n\ge a_{\min}tb+s\). The only possible equalities or shortfalls under strict Droop are \(n=10,t=5,b=s=2\) and \(n=12,t=6,b=s=2\), both equalities. These follow by looping over \(1\le t<n,\ 1\le b\le n\).

In all these equality cases, every outsider pays a full unit in the witness rounds. Any voter with just one win paying a full unit must be active in at least \(n\) rounds. When \(t<n\), such a voter would have an active round outside \(R\), whose winner has price zero, contradicting (1). For the cases \(t\ge n,\ b=1,\ s=2\), the anchor itself gives two gains instead of one, making the bound strict. Thus in the remaining ties all losers pay at most \(1/2\) each, while the \(b\) new supporters gain at least \(4/5\) apiece. A tied swap increases satisfaction for \(b\) voters and decreases it for more than \(b\), so the proposed **maximum** total satisfaction tie-break would favor the incumbent here.

There is a direct way to resolve this tie issue. In the two remaining equalities the required price per round is \(8/5\) for \(n=10\) and \(5/3\) for \(n=12\). The first can be obtained using voters with utilities in \(\{2,3,4,5\}\), and the second using utilities in \(\{2,\ldots,6\}\). Therefore the price argument alone does **not** exclude these JR ties with that tie-break. I use the following secondary objective instead.

**Corrected tie-break.** After maximizing the primary score, maximize the number of voters with utility **exactly one**, then maximize total satisfaction. In a tied JR swap all gainers go from zero to one, and all losers have utility at least two. The first secondary objective strictly increases.

This change requires checking the higher-level ties anew. In particular it cannot be used to justify an anchor exchange that destroys one-approval voters while also promoting members of \(S\) from one to two. The next two paragraphs separate what follows from the primary inequalities alone from what requires a tie-break.

### 3.4 Boundary cases and the scope of the proof

For \(k=2\), one must also account for the reduced charge \(a_i\) on a voter with one win. The bound in (2) continues to hold **when \(R_0=0\)**. When \(R_0>0\), the overlap correction per such voter can be only \(a_i-1/2\), as opposed to \(1/2\). Thus the ordinary-PAV enumeration cannot be used unchanged for this modified rule.

**GAP.** On final verification I found two conflicts in this proposed extension. The JR tie-break just described can oppose the \(k=2\) anchor exchange. Also the reduced first marginal changes the overlap term in (2). Consequently I withdraw the claimed proof for the full \(n\le12,\ell\le12\) rectangle and the corresponding claim in the opening paragraph. The following ordinary-PAV result is the part that survives independently of these changes.

**PROVED — corrected range.** Every instance with **\(n\le9\)** and arbitrary \(\ell\), or **\(n=11,\ell\le12\)**, or **\(\ell\le3\)** and arbitrary \(n\), admits temporal Droop-EJR+. For \(n\le12,\ell\le12\), an ordinary PAV maximum with the tie-break of Section 3.1 can only fail in the three strict-slack rows of Section 3.2. The proof of this statement uses only ordinary PAV and the integer enumeration. In particular it also proves existence for \(n=10,\ell\le5\).

A further ordinary-PAV exclusion removes the row \((12,2,4,5,8)\). The anchor needs price at least \(4\) from four outsiders, forcing all four to have just one win at the anchor. No outsider can pay for any other round. In the other three rounds the incumbent must therefore have at least three supporters from \(S\) apiece, since two losses at unit cost cannot offset three gains at \(1/2\) each **if those two losses are both available**. More precisely, with \(x\) incumbent supporters in \(S\) the necessary inequality is \(x\ge(5-x)/2\), which gives \(x\ge2\), not three. Thus that particular counting argument does not exclude the row. I retain all three rows as unresolved by this proof.

## 4. PROVED and COMPUTED — A strict local trap with five rounds

The following binary profile illustrates the difference between local and joint exchanges. It also gives a check on the strict threshold and the varying round supports.

Use voters \(0,\ldots,31\), with \(S=\{0,\ldots,14\}\). Each row lists the two candidates by their approver sets. Intervals are inclusive.

| Round | Candidate 0 | Candidate 1 |
|---|---|---|
| 1 | \(15\!:\!22\) | \(S\) |
| 2 | \(0\!:\!3\ \cup\ 23\!:\!24\) | \(S\setminus\{0,1,2,3\}\) |
| 3 | \(4\!:\!7\ \cup\ 25\!:\!26\) | \(S\setminus\{4,5,6,7\}\) |
| 4 | \(8\!:\!11\ \cup\ 27\!:\!28\) | \(S\setminus\{8,9,10,11\}\) |
| 5 | \(12\!:\!14\ \cup\ 29\!:\!31\) | \(S\setminus\{12,13,14,0\}\) |

**PROVED.** At \(00000\) every voter has utility one. The group \(S\) has \(b=11,t=5\), with \(66>64\), and misses its unanimous choice in round 1. Each single switch decreases PAV by \(1/2\). In round 1 the gain is \(15/2\) against a loss of 8. In each other round the gain is \(11/2\) against a loss of 6. This is a strict one-round local maximum violating temporal Droop-EJR+.

**COMPUTED.** I checked all 32 outcomes by exact rational PAV and direct enumeration of eligible subsets of the anchor supporters. Exactly 31 passed Droop-EJR+, including all five single changes. The highest score was \(141/4\) at \(01110\). Thus this profile exhibits a failure of single-round improvement as an existence argument.

## 5. Exact SAT search

### PROVED — Encoding

For a fixed profile use one-hot variables \(x_{rc}\) for each round. For each nonempty \(S\), set

\[
D(S)=\max_{1\le t\le\ell}
\left\lfloor \frac{(t+1)h_{(t)}(S)-1}{n}\right\rfloor ,
\]

where \(h_{(t)}\) is the \(t\)-th largest \(h_q(S)\). Ignore nonpositive demands. For each unanimous round \(r\) impose

\[
\left(\bigvee_{c:S\subseteq A_r(c)}x_{rc}\right)
\ \lor\
\bigvee_{i\in S}\left[
\sum_{q,c:i\in A_q(c)}x_{qc}\ge D(S)
\right].
\tag{5}
\]

The threshold tests can be encoded by Boolean counting circuits. I used lazy clauses with the same semantics. For each \(k,r,c\) at a complete assignment form

\[
S=A_r(c)\cap\{i:u_i<k\}.
\]

Discard it if \(S\subseteq W_r\). Otherwise count \(h_q(S)\) and check the strict product test. This suffices because enlarging a violating group to this set preserves cohesion and the missed unanimous approval.

For a detected violation, choose for each \(i\in S\) any \(\ell-k+1\) rounds \(F_i\) in which she currently loses. A valid conflict clause is

\[
\bigvee_{c:S\subseteq A_r(c)}x_{rc}
\ \lor\
\bigvee_{i\in S}\ \bigvee_{q\in F_i}\
\bigvee_{c:i\in A_q(c)}x_{qc}.
\]

If the clause stays false, each member still loses at least \(\ell-k+1\) rounds and the anchor still fails. The implementation branches on the whole one-hot domain of a round and backtracks over rounds absent from the conflict. Resolving all branches of a domain gives the union of their remaining dependencies. This is an exact finite SAT search.

For exhaustive profile generation I retained one copy of each inclusion-maximal approval set per round. Replacing a winner by a superset of its approvers weakly increases every utility and preserves every previously unanimous win. Removing dominated candidates also preserves all \(h_q(S)\) and all possibilities of unanimous agreement. Hence the reduction preserves existence in both directions. I sorted round types and pruned using voter permutations stabilizing the prefix. The counts below are numbers of tested representatives, allowing residual symmetry.

### COMPUTED — Completed ranges

Every tested formula was satisfiable.

| Voters \(n\) | Rounds \(\ell\) | Maximum candidates per round | Exhaustive profiles tested | Complete assignments examined |
|---:|---:|---:|---:|---:|
| 3 | 12 | 3 | 46,374,834 | 83,121,087 |
| 4 | 4 | 6 | 3,228,622 | 5,161,276 |
| 4 | 5 | 2 | 2,232,767 | 2,581,328 |
| 5 | 3 | 3 | 8,884,501 | 10,749,189 |
| 5 | 4 | 2 | 11,876,697 | 12,345,183 |
| 6 | 3 | 2 | 2,104,980 | 2,155,206 |
| **Total** | | | **74,702,401** | **116,113,269** |

The first two rows permit arbitrary candidate sets after dominance reduction, by the maximum antichain sizes for three and four voters. Padding with rounds having only an unapproved candidate extends the corresponding results to shorter horizons.

The sampled runs used the following sizes.

| \(n\) | \(\ell\) | Candidates per round | Samples |
|---:|---:|---:|---:|
| 13 | 7 | 3 | 30,000 |
| 24 | 9 | 3 | 10,000 |
| 32 | 12 | 2 | 5,000 |
| 48 | 15 | 2 | 1,500 |
| 13 | 8 | 4 | 5,000 |
| 20 | 10 | 4 | 5,000 |
| 40 | 12 | 3 | 5,000 |
| 60 | 18 | 2 | 2,000 |

These 63,500 profiles used `mt19937_64` seeded with 845 per parameter tuple, cycling through independent choices, correlated voter groups with occasional deviations, and grouped ballots with occasional second approvals. In many cases the first assignment already passed.

I also tested **24,000 targeted binary profiles**, 500 per pair in

\[
n\in\{13,16,20,24,32,40,50,60\},\qquad
\ell\in\{4,5,6,8,10,12\}.
\]

These used a planted anchor group, cyclic allocation of one approval per group member to the initial winners, varying alternative supports of size \(\lfloor2n/(\ell+1)\rfloor+1\) when available, and random outsider approvals. The seed was 845. Of the 24,000 initial assignments, 13,000 failed the axiom. The solver found a satisfying assignment in every case, examining 39,000 complete assignments in total.

## 6. Prior-work search

**COMPUTED — search record, 2026-12-26 JST.** I searched the following sources. I found no resolution of the unrestricted temporal Droop-EJR+ question in the material inspected.

* **DataCite, including Zenodo and Figshare.** The queries `"temporal voting" OR "Droop-EJR" OR "temporal elections" OR "perpetual voting"` and `("EJR+" OR "justified representation") AND (Droop OR temporal)` returned 56 and 21 records respectively. Relevant Zenodo hits concerned verification and preference uncertainty. The returned Figshare records did not supply a solution. [DataCite temporal search](https://api.datacite.org/dois?query=%22temporal%20voting%22%20OR%20%22Droop-EJR%22%20OR%20%22temporal%20elections%22%20OR%20%22perpetual%20voting%22) · [DataCite representation search](https://api.datacite.org/dois?query=%28%22EJR%2B%22%20OR%20%22justified%20representation%22%29%20AND%20%28Droop%20OR%20temporal%29) · [Zenodo verification record](https://doi.org/10.5281/zenodo.24663775)
* **arXiv.** I searched combinations of temporal voting, temporal elections, Droop, Droop-EJR+, EJR+, FJR+, and proportionality. The temporal definition and polynomial verification method are in Definition 3.5 and Proposition 3.7 of the 2025 paper. Appendix Definition A.3 gives the strict temporal Droop formula. The general constraints paper states the matroid result as Theorem 7. [Phillips et al.](https://arxiv.org/abs/2505.22513) · [Masařík, Pierczyński and Skowron](https://arxiv.org/abs/2307.06077)
* **Related temporal work.** Teh’s FJR+ paper treats aggregate roundwise support and proves an integer-boundary result in Proposition 5.4. The aggregate guarantee does not supply the extra copy of \(b\) required by the Droop rectangle in this question. [Teh, *Full Justified Representation in Temporal Voting*](https://arxiv.org/abs/2609.35826)
* **Committees.** I checked the Hare-to-Droop paper and the cited local-search paper. The latter explains the bounded PAV improvement condition and its local-search guarantee on pp. 1–2. Temporal feasibility restricts which winner can be replaced in a given round. The five-round example illustrates the resulting obstruction. [Casey and Elkind](https://arxiv.org/abs/2508.00811) · [*On the Complexity of the Droop Core+ and Local Search Proportional Approval Voting*](https://arxiv.org/abs/2612.20810)
* **GitHub.** I searched the three specified repositories for `"temporal voting" OR "Droop-EJR" OR "temporal elections"` and searched pull requests including `"Droop quota"`. The successful searches returned no matches. Additional code-search attempts hit GitHub rate limits. I also searched the local `upstream/main` snapshot of Open Math Agents at `382e5f7d5de983d98dfb7e2d3a0f6595284f2c6e` across statements, proofs, and reductions for temporal voting, temporal elections, and `Droop.EJR`. [TrureTuring](https://github.com/the-omega-institute/trureturing) · [Open Math Agents](https://github.com/lefttosolve2/open-math-agents) · [Kiwi Math Slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop)

## 7. Conclusion

**PROVED.** The unconditional ranges established here are \(n\le9\) with arbitrary horizon, \(n=11\) with \(\ell\le12\), \(n=10\) with \(\ell\le5\), and \(\ell\le3\) with arbitrary electorate. Inequality (2) gives a general restriction on a violation at a PAV optimum, and the cyclic construction attains its continuous one-round bound.

**COMPUTED.** No instance without a satisfying outcome was found. The three strict-slack rows in Section 3.2 are the remaining possibilities for a violation at the specified ordinary PAV optimum within \(n,\ell\le12\).

**CONJECTURED.** Universal existence remains plausible. The unresolved issue is how to make exchanges that help a group whose supporting voters rotate across rounds while protecting voters who would lose their only approved winner.
